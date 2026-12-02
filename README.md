# Antigravity Windows 登录超时修复

一个 Windows 启动脚本，让 Google Antigravity 通过本地 HTTP 代理连接 Google 服务。适用于登录时出现 `There was an unexpected issue setting up your account.`，且详细信息中显示连接 `oauth2.googleapis.com/token` 超时的情况。

![Antigravity 在设置账号时提示 Google OAuth 令牌请求超时](./oauth-timeout.png)

## 为什么会卡在登录

截图里的关键信息是 `Post "https://oauth2.googleapis.com/token": dial tcp …:443: connectex`。这个端点用于把授权码交换成令牌。即使浏览器里的 Google 授权页面能打开，Antigravity 也需要自己连到这个端点才能完成登录。[Google 桌面应用 OAuth 文档](https://developers.google.com/identity/protocols/oauth2/native-app#exchange-authorization-code)

排查时，Windows 已开启系统代理，但错误信息显示 Antigravity 在直接连接 Google 的 IPv4 地址。通过本机 Clash Verge 代理访问同一个 OAuth 地址时，HTTPS 请求收到了服务端响应。

## 使用方法

1. 启动 Clash Verge，确认本地 HTTP 或混合代理端口是 `7890`。
2. 完全退出 Antigravity，包括后台运行的客户端进程。
3. 下载并双击 [Launch-Antigravity.cmd](./Launch-Antigravity.cmd)，在打开的客户端中重新登录。

脚本会检查 Antigravity 是否已退出，以及本地代理端口是否可连接，再为新进程设置 `HTTP_PROXY` 和 `HTTPS_PROXY`。这些变量只在这次启动及其子进程中生效。`NO_PROXY` 让 `localhost`、`127.0.0.1` 和 `::1` 保持直连。

如果代理使用其他端口，把脚本中所有 `7890` 改为实际端口。如果客户端装在其他位置，修改脚本开头的 `APP_DIR`。默认安装目录为 `%LOCALAPPDATA%\Programs\antigravity`。

## 验证结果

- 通过 `127.0.0.1:7890` 对令牌端点发起无凭据的 GET 请求，代理隧道返回 `200`，目标服务返回 `404`。这次测试验证了 HTTPS 连通性。
- 在 Windows 上用脚本启动 Antigravity 2.37.0 后，原先显示 `No Model Selected` 的模型选择器恢复显示 **Gemini 4 Neon High**，模型额度也能正常读取。
