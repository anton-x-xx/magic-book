# Magic Book · 魔法单词本

魔法主题英语学习网页及 Android 应用。

## 下载与构建

当前 GitHub 已发布 Android 3.28（versionCode 58）。

[下载 Android 3.28 APK](https://github.com/anton-x-xx/magic-book/raw/refs/heads/main/android/magic-wordbook-3.28.apk)

[Android 3.28 源代码与构建方法](android/src/3.28/README.md)。在仓库根目录运行 `python3 android/src/3.28/build.py`，生成 HTML 与未签名 APK。覆盖安装需要原签名，由维护者私下保管。

历史测试版 3.35 尚待恢复原始安装包及源码，当前不是 GitHub 发布版本。详见开发进度。

## AI 协作与项目记忆

- [AGENTS.md](AGENTS.md)：跨 AI 开发与发布规则。
- [REQUIREMENTS.md](REQUIREMENTS.md)：产品需求和回归验收。
- [PROGRESS.md](PROGRESS.md)：当前状态、已知问题和下一步。
- [CHANGELOG.md](CHANGELOG.md)：版本历史。

使用 Codex 或 Antigravity 打开本仓库时，先要求读取以上文件及当前 git 状态。每次开发完成后更新相应文档；多代理并行使用独立分支或 worktree。仓库公开，禁止上传签名密钥、个人数据和未授权词典资源。
