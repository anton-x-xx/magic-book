# 伊蕾娜版 3.50

[下载安装包](https://github.com/anton-x-xx/magic-book/releases/download/elaina-v3.50/magic-wordbook-3.50-test.apk)。包名为 `app.elaina.wordbook`，versionCode 80。APK SHA-256 为 `ede930a81fecee9a948d0312409275ed4c31a93d73d07e3fa272249023d379bb`。

## 恢复和编辑网页层

```sh
python android/src/3.35/build.py
```

编辑 `android/src/3.35/build/index.html` 后，通过 `python android/src/3.35/build.py --save-patch` 更新累计补丁。系统朗读与内置词典的 Android 资源拦截位于本目录的原生字节码和挂接补丁中。

## 构建 APK

需要 Python 3.11、Git、Java、Apktool 2.11.1 和 Android SDK Build Tools。传入原构建使用的 Collins COBUILD Overhaul V2.30 MDX。

```sh
python android/src/3.50/build.py \
  --apktool /path/to/apktool.jar \
  --zipalign /path/to/zipalign \
  --collins-mdx '/path/to/CollinsCOBUILDOverhaul V 2-30.mdx' \
  --output /path/to/magic-wordbook-3.50-unsigned.apk
```

使用维护者的原签名密钥签名。证书 SHA-256 为 `121eb47c4a7bd474242854f1cd089181b0e05191f743c977237020c5c677b068`。
