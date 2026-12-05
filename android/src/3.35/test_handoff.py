"""End-to-end handoff test using the repository's original 3.35 APK."""
import hashlib
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
APK = HERE.parents[1] / 'magic-wordbook-3.35.apk'
ASSET = 'assets/index.html'


class WebViewHandoffTest(unittest.TestCase):
    def test_cross_checkout_handoff(self):
        apk_hash = hashlib.sha256(APK.read_bytes()).hexdigest()
        with ZipFile(APK) as archive:
            original = archive.read(ASSET)
            manifest = archive.read('AndroidManifest.xml')
        edited = original + b'\n<!-- test: handoff round trip -->\n'

        with TemporaryDirectory() as temp:
            first = Path(temp) / 'first'
            second = Path(temp) / 'second'
            for checkout in (first, second):
                checkout.mkdir()
                shutil.copyfile(HERE / 'build.py', checkout / 'build.py')

            def run(checkout, *args, fails=False):
                result = subprocess.run(
                    [sys.executable, str(checkout / 'build.py'), '--apk', str(APK), *args],
                    capture_output=True, text=True, encoding='utf-8', errors='replace',
                )
                if fails:
                    self.assertNotEqual(result.returncode, 0, result.stdout)
                else:
                    self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
                return result

            run(first)
            local_html = first / 'build' / 'index.html'
            self.assertEqual(local_html.read_bytes(), original)
            local_html.write_bytes(edited)
            result = run(first, fails=True)
            self.assertIn('nothing was overwritten', result.stderr)
            self.assertEqual(local_html.read_bytes(), edited)

            run(first, '--save-patch')
            patch = first / 'webview.patch'
            self.assertTrue(patch.read_bytes().startswith(b'diff --git a/index.html b/index.html'))
            self.assertLess(patch.stat().st_size, len(edited))
            shutil.copyfile(patch, second / patch.name)

            run(second)
            restored = second / 'build' / 'index.html'
            self.assertEqual(restored.read_bytes(), edited)
            run(second)  # Idempotent when the existing file is already current.
            run(second, '--html', str(restored), '--out', str(restored.parent))
            self.assertEqual(restored.read_bytes(), edited)
            with ZipFile(restored.parent / 'magic-wordbook-3.35-unsigned.apk') as archive:
                self.assertIsNone(archive.testzip())
                self.assertEqual(archive.read(ASSET), edited)
                self.assertEqual(archive.read('AndroidManifest.xml'), manifest)

            (second / patch.name).write_bytes(b'not a valid patch')
            blocked = second / 'fresh'
            run(second, '--out', str(blocked), fails=True)
            self.assertFalse((blocked / 'index.html').exists())

            local_html.write_bytes(original)
            run(first, '--save-patch')
            self.assertFalse(patch.exists())

        self.assertEqual(hashlib.sha256(APK.read_bytes()).hexdigest(), apk_hash)


if __name__ == '__main__':
    unittest.main()
