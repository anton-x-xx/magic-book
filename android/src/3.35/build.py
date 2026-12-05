#!/usr/bin/env python3
"""Recover and edit the WebView layer of the original Android 3.35 APK.

This is not a Gradle project or recovered Java/Kotlin source.
"""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile

EXPECTED = 'e8e8688de5861bb991dee8fc9cb1157a600ce9660853decf25c520c5af71f603'
HERE = Path(__file__).resolve().parent
DEFAULT_APK = HERE.parents[1] / 'magic-wordbook-3.35.apk'
PATCH = HERE / 'webview.patch'
ASSET = 'assets/index.html'


def git(cwd, *args, data=None):
    # Isolate the temporary index from the checkout's Git state.
    env = {key: value for key, value in os.environ.items() if key not in {
        'GIT_DIR', 'GIT_WORK_TREE', 'GIT_INDEX_FILE', 'GIT_COMMON_DIR',
        'GIT_OBJECT_DIRECTORY', 'GIT_ALTERNATE_OBJECT_DIRECTORIES',
    }}
    try:
        result = subprocess.run(
            ['git', *args], cwd=cwd, env=env, input=data,
            stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True,
        )
    except FileNotFoundError as exc:
        raise ValueError('Git is required to create or apply webview.patch.') from exc
    except subprocess.CalledProcessError as exc:
        raise ValueError(exc.stderr.decode(errors='replace').strip() or 'Git patch operation failed.') from exc
    return result.stdout


def seed_patch_repo(path, original):
    # Binary patches avoid dragging a whole minified/base64 line into a text diff.
    git(path, 'init', '-q', '--object-format=sha1')
    (path / '.gitattributes').write_bytes(b'index.html -text -diff\n')
    html = path / 'index.html'
    html.write_bytes(original)
    git(path, 'add', '--', 'index.html')
    return html


def make_patch(original, edited):
    if original == edited:
        return b''
    with TemporaryDirectory() as temp:
        path = Path(temp)
        html = seed_patch_repo(path, original)
        html.write_bytes(edited)
        return git(path, 'diff', '--binary', '--full-index', '--no-ext-diff',
                   '--no-textconv', '--no-color', '--src-prefix=a/', '--dst-prefix=b/', '--', 'index.html')


def restore_html(original, patch):
    header = b'diff --git a/index.html b/index.html\n'
    if (not patch.startswith(header) or b'\nGIT binary patch\n' not in patch
            or patch.count(b'diff --git ') != 1):
        raise ValueError('webview.patch must be a Git binary patch for index.html only.')
    with TemporaryDirectory() as temp:
        path = Path(temp)
        html = seed_patch_repo(path, original)
        git(path, 'apply', '--index', '--include=index.html', '-', data=patch)
        return html.read_bytes()


def extract_safely(target, content):
    try:
        with target.open('xb') as stream:
            stream.write(content)
    except FileExistsError:
        if target.read_bytes() != content:
            raise ValueError(f'{target} already differs. Back it up or choose a fresh --out; nothing was overwritten.')


def repack(src, target, replacement):
    with ZipFile(target, 'w') as dst:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/') and info.filename.upper().endswith(('.SF', '.RSA', '.DSA', '.EC', 'MANIFEST.MF')):
                continue
            dst.writestr(info, replacement if info.filename == ASSET else src.read(info.filename))
    with ZipFile(target) as dst:
        if dst.testzip() is not None or dst.read(ASSET) != replacement:
            raise ValueError('Repacked APK verification failed.')
    print('Unsigned APK:', target)
    print('Run Android SDK zipalign and apksigner with the original key before installing.')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apk', type=Path, default=DEFAULT_APK)
    parser.add_argument('--out', type=Path, default=HERE / 'build')
    parser.add_argument('--html', type=Path, help='Edited HTML to repack, or source for --save-patch.')
    parser.add_argument('--save-patch', action='store_true',
                        help='Save cumulative edits to tracked webview.patch, without building an APK.')
    args = parser.parse_args()
    try:
        actual = hashlib.sha256(args.apk.read_bytes()).hexdigest()
        if actual != EXPECTED:
            raise ValueError('Unexpected base APK SHA-256: ' + actual)
        with ZipFile(args.apk) as src:
            if src.testzip() is not None:
                raise ValueError('Base APK ZIP integrity failed.')
            original = src.read(ASSET)
            local_html = args.out / 'index.html'
            if args.save_patch:
                current = (args.html or local_html).read_bytes()
                patch = make_patch(original, current)
                if patch:
                    # Verify replay before replacing the shared patch.
                    if restore_html(original, patch) != current:
                        raise ValueError('Patch replay did not reproduce the edited HTML.')
                    PATCH.write_bytes(patch)
                    print('Stage and commit the WebView patch:', PATCH)
                else:
                    PATCH.unlink(missing_ok=True)
                    print('No WebView changes. If webview.patch was tracked, stage its removal.')
            elif args.html:
                replacement = args.html.read_bytes()
                args.out.mkdir(parents=True, exist_ok=True)
                repack(src, args.out / 'magic-wordbook-3.35-unsigned.apk', replacement)
            else:
                content = restore_html(original, PATCH.read_bytes()) if PATCH.exists() else original
                args.out.mkdir(parents=True, exist_ok=True)
                extract_safely(local_html, content)
                print('Editable HTML:', local_html)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))


if __name__ == '__main__':
    main()
