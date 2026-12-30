# My ChatGPT — iPad 原生客户端第一阶段

这是一个使用 SwiftUI 编写的 iPadOS 原生项目，最低部署版本为 iPadOS 16.0。

## 当前版本包含
- 原生 SwiftUI 聊天界面，适配 iPad 分栏布局
- 新建、切换和删除本地对话
- 本地保存聊天内容（UserDefaults）
- 不调用 OpenAI API，不产生 API 调用费用
- 不使用网页视图或网页套壳

## 当前版本不包含
- 不会生成真正的 AI 回复
- 不支持 ChatGPT 账号登录或同步官方聊天记录
- 不包含图片上传、语音或云端同步

这是有意设置的第一阶段边界：在没有 API 预算、也没有官方第三方 ChatGPT 账号接入能力的情况下，不会伪装成官方 ChatGPT 服务。

## 云端构建准备
1. 将整个项目上传到你自己的 GitHub 仓库。
2. 使用支持 iOS 的 macOS 云端构建服务打开 `MyChatGPT.xcodeproj`。
3. Scheme 选择 `MyChatGPT`，目标设备选择 iPad。
4. 设置 Apple 开发者签名和 Bundle Identifier。
5. 首先构建并验证 iPadOS 16 模拟器/真机兼容性，再配置 TestFlight。

注意：TestFlight 分发需要 Apple Developer Program 会员资格。云端构建服务的免费额度和签名能力以其当前政策为准。

## 安全
不要把 Apple ID 密码、App 专用密码、证书私钥或 API 密钥提交到 GitHub。
