# Android 3.35 网页层恢复工具

维护者已提供原始测试 APK，实际核验 versionName=3.35、versionCode=65、package=app.elaina.wordbook。ZIP 完整性和 APK v2 签名及内容摘要验证通过。原 APK SHA-256：

`e8e8688de5861bb991dee8fc9cb1157a600ce9660853decf25c520c5af71f603`

签名证书 SHA-256：`121eb47c4a7bd474242854f1cd089181b0e05191f743c977237020c5c677b068`。经与 3.28（v2/v3 证书 SHA-256：`b6103102e2c7f9f0704daf2257685559c435c90b87a8ea493a4e8feaded733c2`）比对，证书不一致且 3.35 无 v3 密钥轮换记录，无法从 3.28 直接覆盖安装。经维护者确认，3.35 及后续版本统一切换为该新签名证书发布。

原始 APK 已保存为 `android/magic-wordbook-3.35.apk`。在仓库根目录运行：

```sh
python android/src/3.35/build.py
```

也可指定本地原始 APK：`python android/src/3.35/build.py --apk /path/to/magic-wordbook-3.35-test.apk`。

输出 build/index.html 是从 APK 原样提取的完整 HTML、JS、CSS 与内嵌资源，SHA-256 为 b04c64c1bc8e24611997c8bf7ed1aecc96652866f48eafff99806c39ab1a29b9。修改该文件后运行：

```sh
python android/src/3.35/build.py --html android/src/3.35/build/index.html --out android/src/3.35/build-edited
```

该命令使用原 APK 外壳重新打包，产物未签名、未 zipalign，需使用 Android SDK 工具处理和原密钥签名后测试。它不会自动递增 AndroidManifest 版本号；正式新版本须另行正确更新版本元数据。本工具并非原始 Gradle/Java/Kotlin 工程，原生 DEX 仅复用。

2026-12-04 实际测试：原 APK 提取及使用原 HTML 重打包通过；全部 ZIP 成员内容逐一比较一致；已与 3.28 核对签名差异并确认包内无个人数据与未授权词典资源。未做 Android 真机测试（含 MDX 真机测试）。原 APK 不得以重打包后的未签名文件替代。
