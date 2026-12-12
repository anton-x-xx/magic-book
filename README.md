# Magic Book · 魔法单词本

魔法主题英语学习网页及 Android 应用。

## 伊蕾娜版 3.50

3.50 内置柯林斯离线词典，发音使用 Android 系统朗读。安装包沿用原应用签名。

[下载 3.50 APK](https://github.com/anton-x-xx/magic-book/releases/download/elaina-v3.50/magic-wordbook-3.50-test.apk) · [查看开发与构建说明](android/src/3.50/README.md)

## 3.41 测试版与反重力接手

**3.41 测试版**（versionCode 71，2026-12-08）加入个人单词本横滑翻页。从右往左滑看下一页，从左往右滑看上一页。版本同时包含个人本搜索与排序、短语释义及词条义项跳转等前几次测试版改动。

[下载 3.41 测试 APK](https://github.com/anton-x-xx/magic-book/raw/refs/heads/codex/wordbook-swipe-pagination/android/magic-wordbook-3.41-test.apk) · [开发进度与验证记录](PROGRESS.md#2026-12-08341-个人词本滑动翻页测试包)

用 Antigravity 打开本仓库时，从 `codex/wordbook-swipe-pagination` 分支接手。先读 [AGENTS.md](AGENTS.md) 和 [PROGRESS.md](PROGRESS.md)，再从仓库根目录运行：

```sh
python android/src/3.35/build.py
```

编辑生成的 `android/src/3.35/build/index.html`。改完运行 `python android/src/3.35/build.py --save-patch`，提交更新后的 `android/src/3.35/webview.patch` 和交接记录。补丁从仓库原始 3.35 APK 恢复到当前分支的网页层版本。

## 下载与构建

当前 GitHub 已发布 Android 3.35（versionCode 65）。

[下载 Android 3.35 APK](https://github.com/anton-x-xx/magic-book/raw/refs/heads/main/android/magic-wordbook-3.35.apk)

> **升级提示（更换签名证书）**：自 3.35 起使用新签名证书（SHA-256：`121eb47c4a7bd474242854f1cd089181b0e05191f743c977237020c5c677b068`），与 3.28 证书（`b6103102…`）不兼容，无法直接覆盖安装。3.28 及更早版本用户升级前请务必先在应用内导出 JSON 备份，卸载旧版后再安装 3.35 并恢复数据。

[Android 3.35 网页层源码恢复与重打包方法](android/src/3.35/README.md)。在仓库根目录运行 `python android/src/3.35/build.py`，可从原始 APK 提取完整可编辑 HTML（`android/src/3.35/build/index.html`）并支持重打包为未签名 APK。

历史版本 [Android 3.28 APK](https://github.com/anton-x-xx/magic-book/raw/refs/heads/main/android/magic-wordbook-3.28.apk)（versionCode 58）及 [3.28 源码构建方法](android/src/3.28/README.md) 仍保留在仓库中。签名密钥由维护者私下保管。

## AI 协作与项目记忆

- [AGENTS.md](AGENTS.md)：跨 AI 开发与发布规则。
- [REQUIREMENTS.md](REQUIREMENTS.md)：产品需求和回归验收。
- [PROGRESS.md](PROGRESS.md)：当前状态、已知问题和下一步。
- [CHANGELOG.md](CHANGELOG.md)：版本历史。

使用 Codex 或 Antigravity 打开本仓库时，先要求读取以上文件及当前 git 状态。每次开发完成后更新相应文档；多代理并行使用独立分支或 worktree。仓库公开，禁止上传签名密钥、个人数据和未授权词典资源。
