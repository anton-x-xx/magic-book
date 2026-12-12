# 开发交接与当前状态

更新：2026-12-12

## 伊蕾娜版 3.50

- 开发分支为 `codex/elaina-3.50`，发布标签为 `elaina-v3.50`。APK 使用此前交付的同签名测试包，内置柯林斯 COBUILD Overhaul V2.30。
- 网页层以 3.35 原始 APK 和累计补丁恢复。3.50 原生改动与构建入口在 [android/src/3.50](android/src/3.50/README.md)。
- 核验原 APK 的包名、版本、签名及内置 MDX SHA-256，并从已发布的 3.41 基线复现 3.50 的改动。系统朗读已做模拟测试，真机结果以实际安装为准。
- 安装包 SHA-256 为 `ede930a81fecee9a948d0312409275ed4c31a93d73d07e3fa272249023d379bb`。

## 已核验的远程状态
- 仓库：anton-x-xx/magic-book，main。
- 当前已发布 Android 3.35（versionCode 65）。
- APK：android/magic-wordbook-3.35.apk；SHA-256：`e8e8688de5861bb991dee8fc9cb1157a600ce9660853decf25c520c5af71f603`。发布元数据已更新至 android/latest.json。
- 签名证书（APK v2）：SHA-256 `121eb47c4a7bd474242854f1cd089181b0e05191f743c977237020c5c677b068`（`CN=Magic Wordbook Android`）。已与 3.28（v2/v3 证书 `b6103102e2c7f9f0704daf2257685559c435c90b87a8ea493a4e8feaded733c2`）比对：证书不一致且 3.35 无 v3 密钥轮换记录，不能从 3.28 直接覆盖安装；维护者已确认切换为新签名证书发布。
- 网页层源码恢复：运行 `python android/src/3.35/build.py` 提取原始 APK 网页并应用仓库中的 `webview.patch`（若有）；脚本拒绝覆盖不同的本地 HTML。
- 隐私与许可核验：对比 3.28 与 3.35 APK 全部文件，仅 `AndroidManifest.xml` 与 `assets/index.html` 及签名信息变化；`assets/licenses/`（`GPL-3.txt`、`meSpeak-README.md`）完整保留，未发现个人数据、签名密钥或未授权词典文件。
- 历史发布版本 3.28（versionCode 58，SHA-256 `cf17409747058445058e61c20376818ac10e2778c5b12480578da190c9bd1257`）及其源码工具（android/src/3.28/README.md）仍保留在仓库中。

## 历史版本与当前缺口
- 3.29/3.30：连续查词保留输入、历史词回填、完全返回首页后清空；3.30 曾因原密钥问题仅生成未签名包。
- 3.34：历史交付记录称已实现模糊词/短语搜索、小型无边框发音图标、个人内容可点击和编辑（上述能力均已在 3.35 网页层差异比对中核实存在）。
- 3.35 原生 Java/Kotlin 工程尚未恢复，AndroidManifest 修改或原生端变更仍需反编译/重建或从原始工程恢复；MDX 词典导入与短语查词的 Android 真机测试尚未在本会话执行。

## 下一步（优先级顺序）
1. 在真机上完成 3.35 的 MDX 词典导入、短语查词、备份恢复与昼夜模式回归测试。
2. 如有需要，恢复或重建原生 Android 工程（Gradle/Java/Kotlin），以便后续递增 `versionCode` 和维护原生能力。
3. 后续任务按 AGENTS.md 更新交接记录，包括提交、测试和未解决问题。

## 当前变更
将已核验的原始 `android/magic-wordbook-3.35.apk`（versionCode 65）同步至仓库，提取验证网页层源码，检查隐私与分发许可，更新 `android/latest.json`、`README.md`、`android/src/3.35/README.md`、`CHANGELOG.md` 和 `PROGRESS.md` 完成 3.35 新密钥发布。

## 2026-12-05：跨 AI 交接修复
- 统一以 3.35 网页层为开发基线。修改后用 `--save-patch` 生成从原 APK 到当前网页的累计补丁，审查后将 `webview.patch` 与本文件一起提交并推送开发分支；换 AI 时从同一分支恢复。
- 使用仓库原始 3.35 APK 运行交接回归测试，验证网页编辑不被覆盖、补丁恢复逐字节一致、重打包保留编辑且不修改原 APK。未签名，未做真机测试；发布文件与下载入口未变。

## 2026-12-08：3.41 个人词本滑动翻页测试包
- GitHub 开发分支为 `codex/wordbook-swipe-pagination`。3.41 测试包路径为 `android/magic-wordbook-3.41-test.apk`。正式安装包与自动更新入口仍使用 3.35。
- 本次以已核验的 3.40 测试 APK 为网页工作起点。累计补丁仍以仓库原始 3.35 APK 为基线，包含 3.36 至 3.40 已交付的搜索与排序、短语释义和词典义项目录改动。
- 个人词本列表内左滑下一页、右滑上一页，页码显示在列表顶部，翻页后页面滚动到列表开头。第一页和最后一页停在边界。
- Chromium 手机视口触屏测试覆盖双向翻页、首尾边界、单页、竖滚动、下拉查词、搜索页码重置、返回按钮和背诵词书按钮。补丁恢复和重打包回归通过。
- 3.41 测试 APK 验证 ZIP、对齐、APK v2 签名和内容摘要，包名与证书和 3.40 一致，versionCode 71。尚未验证 Android 真机覆盖安装。
- 测试包 SHA-256：`e06b3615ec20692e54246d71252a4a6d3d0d0585a815798e37fd85870b3a3cc1`。
