#!/usr/bin/env python3
"""Recover and edit the WebView layer of the original Android 3.35 APK.
This is not a Gradle project or recovered Java/Kotlin source.
"""
import argparse
import hashlib
from pathlib import Path
from zipfile import ZipFile

EXPECTED = 'e8e8688de5861bb991dee8fc9cb1157a600ce9660853decf25c520c5af71f603'
HERE = Path(__file__).resolve().parent
DEFAULT_APK = HERE.parents[1] / 'magic-wordbook-3.35.apk'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apk', type=Path, default=DEFAULT_APK)
    parser.add_argument('--out', type=Path, default=HERE / 'build')
    parser.add_argument('--html', type=Path, help='Edited HTML to repack; without this, only extract original source.')
    args = parser.parse_args()
    actual = hashlib.sha256(args.apk.read_bytes()).hexdigest()
    if actual != EXPECTED:
        parser.error('Unexpected base APK SHA-256: ' + actual)
    replacement = args.html.read_bytes() if args.html else None
    args.out.mkdir(parents=True, exist_ok=True)
    with ZipFile(args.apk) as src:
        if src.testzip() is not None:
            raise ValueError('Base APK ZIP integrity failed')
        original = src.read('assets/index.html')
        (args.out / 'index.html').write_bytes(original)
        if args.html:
            target = args.out / 'magic-wordbook-3.35-unsigned.apk'
            with ZipFile(target, 'w') as dst:
                for info in src.infolist():
                    if info.filename.upper().startswith('META-INF/') and info.filename.upper().endswith(('.SF', '.RSA', '.DSA', '.EC', 'MANIFEST.MF')):
                        continue
                    dst.writestr(info, replacement if info.filename == 'assets/index.html' else src.read(info.filename))
            with ZipFile(target) as dst:
                assert dst.testzip() is None
                assert dst.read('assets/index.html') == replacement
            print('Unsigned APK:', target)
            print('Run Android SDK zipalign and apksigner with the original key before installing.')
    print('Recovered editable HTML:', args.out / 'index.html')


if __name__ == '__main__':
    main()
