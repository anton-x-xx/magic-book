# Android 3.35 网页层恢复工具

维护者已提供原始测试 APK，实际核验 versionName=3.35、versionCode=65、package=app.elaina.wordbook。ZIP 完整性和 APK v2 签名及内容摘要验证通过。原 APK SHA-256：

`e8e8688de5861bb991dee8fc9cb1157a600ce9660853decf25c520c5af71f603`

签名证书 SHA-256：`121eb47c4a7bd474242854f1cd089181b0e05191f743c977237020c5c677b068`。经与 3.28（v2/v3 证书 SHA-256：`b6103102e2c7f9f0704daf2257685559c435c90b87a8ea493a4e8feaded733c2`）比对，证书不一致且 3.35 无 v3 密钥轮换记录，无法从 3.28 直接覆盖安装。经维护者确认，3.35 及后续版本统一切换为该新签名证书发布。

## Codex / 反重力交接流程

依赖 Python 3.8+ 和 Git 2.29+。使用仓库里的原始 APK `android/magic-wordbook-3.35.apk`，脚本会核对它的 SHA-256。也可用 `--apk` 明确指定相同的原始 APK。

1. **接手**：确认没有遗漏本地改动，拉取相同开发分支。从仓库根目录运行：

   ```sh
   python android/src/3.35/build.py
   ```

   脚本提取原网页，并应用仓库里的 `android/src/3.35/webview.patch`（若有），生成本地工作文件 `android/src/3.35/build/index.html`。若目标已存在且内容不同，脚本会停止，不覆盖；先备份旧文件，或用 `--out` 换一个空目录。若已有改动只留在这个目录，先保存副本，再查看已有补丁，合并后再保存。

2. **交手**：编辑工作文件，检查未加入私人数据、签名信息或未授权资源，然后运行：

   ```sh
   python android/src/3.35/build.py --save-patch
   ```

   这会生成相对于原始 APK 的**累计** Git 二进制补丁，自动回放确认能逐字节还原。只把生成的 `android/src/3.35/webview.patch` 和交接记录 `PROGRESS.md`（以及其他实际改动）加入 Git、提交并推送开发分支，然后告诉下一位 AI 分支和提交号。**不要强制加入 `build/` 或 `build-edited/`。** 没有网页改动时无需提交补丁；如果有意还原到原始网页并删除了旧补丁，记得暂存删除。多个分支同时修改网页时，不要直接选一方的二进制补丁覆盖另一方；先合并两边的网页改动，再生成累计补丁。工作文件不在默认位置时，加 `--html` 指定路径。

3. **需要测试包时**（交接本身无需打包）：

   ```sh
   python android/src/3.35/build.py --html android/src/3.35/build/index.html --out android/src/3.35/build-edited
   ```

   该命令沿用原 APK 外壳，只生成未签名、未 zipalign 的本地产物，不会覆盖工作 HTML 或原始 APK。安装测试前仍需 zipalign 和签名；正式新版本须另行正确更新版本元数据。本工具不是原始 Gradle/Java/Kotlin 工程，原生 DEX 仅复用。

交接回归验证：`python android/src/3.35/test_handoff.py`。测试仅使用临时目录和原始 APK，不签名、不发布。

2026-12-04 实际测试：原 APK 提取及使用原 HTML 重打包通过；全部 ZIP 成员内容逐一比较一致；已与 3.28 核对签名差异并确认包内无个人数据与未授权词典资源。未做 Android 真机测试（含 MDX 真机测试）。原 APK 不得以重打包后的未签名文件替代。
