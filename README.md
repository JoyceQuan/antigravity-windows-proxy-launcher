# Antigravity Windows 登录超时修复

如果 Google Antigravity 登录时提示 `There was an unexpected issue setting up your account.`，且详细错误显示连接 `oauth2.googleapis.com/token` 超时，可用这个 Windows 脚本通过本地 HTTP 代理启动 Antigravity，再重新登录。

![Antigravity 在设置账号时提示 Google OAuth 令牌请求超时](./oauth-timeout.png)

## 使用方法

1. 打开 Clash，在设置里查看正在使用的 **HTTP 代理端口**或**混合端口**。
2. 下载 [Launch-Antigravity.cmd](./Launch-Antigravity.cmd)。`7890` 只是脚本默认值。用记事本把脚本中所有 `7890` 改成你在 Clash 里看到的端口，然后保存。如果端口本来就是 `7890`，可直接使用。
3. 保持 Clash 运行，完全退出 Antigravity，再双击脚本启动并重新登录。

如果 Antigravity 安装在其他位置，修改脚本开头的 `APP_DIR`。
