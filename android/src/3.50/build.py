#!/usr/bin/env python3
"""Build Elaina 3.50 from the verified 3.41 APK, current source patches and the supplied MDX."""
import argparse
from copy import copy
from hashlib import file_digest
from pathlib import Path
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZIP_STORED, ZipFile

HERE = Path(__file__).resolve().parent
BASE = HERE.parents[1] / 'magic-wordbook-3.41-test.apk'
BASE_SHA256 = 'e06b3615ec20692e54246d71252a4a6d3d0d0585a815798e37fd85870b3a3cc1'
MDX_SHA256 = '2300431a0a1b748248fe8382b2917e550dbb0563c0ab6a60c1a563db71a7dafa'
MANIFEST = 'AndroidManifest.xml'
INDEX = 'assets/index.html'


def update_version(data):
    def u32(offset):
        return struct.unpack_from('<I', data, offset)[0]

    pool = 8
    kind, header, size, count, styles, flags, start, _ = struct.unpack_from('<HH6I', data, pool)
    if kind != 1 or styles or flags:
        raise ValueError('Unexpected manifest string pool')

    locations, strings = [], []
    for i in range(count):
        pos = pool + start + u32(pool + header + 4 * i)
        length = struct.unpack_from('<H', data, pos)[0]
        locations.append(pos + 2)
        strings.append(data[pos + 2:pos + 2 + 2 * length].decode('utf-16le'))

    cursor = pool + size
    while cursor < len(data):
        tag, _, length = struct.unpack_from('<HHI', data, cursor)
        if length < 8:
            raise ValueError('Invalid manifest chunk')
        if tag == 0x102 and strings[u32(cursor + 20)] == 'manifest':
            break
        cursor += length
    else:
        raise ValueError('Missing manifest element')

    start, stride, count = struct.unpack_from('<HHH', data, cursor + 24)
    attributes = {}
    for i in range(count):
        pos = cursor + 16 + start + i * stride
        attributes[strings[u32(pos + 4)]] = pos + 16
    version = u32(attributes['versionName'])
    package = strings[u32(attributes['package'])]
    if (package, strings[version], u32(attributes['versionCode'])) != ('app.elaina.wordbook', '3.41', 71):
        raise ValueError('Expected the 3.41 Android test build')
    updated = bytearray(data)
    struct.pack_into('<I', updated, attributes['versionCode'], 80)
    offset = locations[version]
    updated[offset:offset + 8] = '3.50'.encode('utf-16le')
    return updated


def run(*args, cwd=None):
    subprocess.run(args, check=True, cwd=cwd)


def build(args, work):
    if args.html:
        html = args.html
    else:
        html = work / 'webview' / 'index.html'
        run(sys.executable, HERE.parent / '3.35' / 'build.py', '--out', html.parent)

    skeleton, decoded, reassembled = work / 'dex.apk', work / 'decoded', work / 'native.apk'
    with ZipFile(BASE) as base, ZipFile(skeleton, 'w') as target:
        for item in base.infolist():
            if item.filename.startswith('classes') and item.filename.endswith('.dex'):
                target.writestr(item, base.read(item))
    run('java', '-jar', args.apktool, 'd', '-r', skeleton, '-o', decoded)
    run('git', 'apply', HERE / 'native-hooks.patch', cwd=decoded)
    shutil.copytree(HERE / 'smali', decoded / 'smali_classes5')
    run('java', '-jar', args.apktool, 'b', decoded, '-o', reassembled)

    unsigned = work / 'unsigned.apk'
    with ZipFile(BASE) as base, ZipFile(reassembled) as native, ZipFile(unsigned, 'w') as output:
        replacements = {
            INDEX: html.read_bytes(),
            MANIFEST: update_version(base.read(MANIFEST)),
            'classes.dex': native.read('classes.dex'),
            'classes2.dex': native.read('classes2.dex'),
        }
        for item in base.infolist():
            if item.filename.upper().startswith('META-INF/') and item.filename.upper().endswith(
                    ('.SF', '.RSA', '.DSA', '.EC', 'MANIFEST.MF')):
                continue
            entry = copy(item)
            entry.extra = b''
            content = replacements[item.filename] if item.filename in replacements else base.read(item)
            output.writestr(entry, content)
        output.writestr('classes5.dex', native.read('classes5.dex'))
        output.write(args.collins_mdx, 'assets/dictionaries/collins.mdx', compress_type=ZIP_STORED)
    run(args.zipalign, '-P', '16', '4', unsigned, args.output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('apktool', 'zipalign', 'collins-mdx', 'output'):
        parser.add_argument('--' + name, type=lambda value: Path(value).resolve(), required=True)
    parser.add_argument('--html', type=lambda value: Path(value).resolve(), help='Use an edited WebView index')
    args = parser.parse_args()
    with BASE.open('rb') as stream:
        if file_digest(stream, 'sha256').hexdigest() != BASE_SHA256:
            parser.error('Unexpected base 3.41 APK')
    with args.collins_mdx.open('rb') as stream:
        if file_digest(stream, 'sha256').hexdigest() != MDX_SHA256:
            parser.error('Expected the Collins COBUILD Overhaul V2.30 MDX used in 3.50')
    with TemporaryDirectory(prefix='elaina-350-') as temp:
        build(args, Path(temp))
    print('Aligned unsigned APK:', args.output)


if __name__ == '__main__':
    main()
