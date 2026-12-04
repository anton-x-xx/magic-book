# Magic Book · 魔法单词本

魔法主题英语学习网页及 Android 应用。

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
