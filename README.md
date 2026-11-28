# BiliHarness

<div align="center">
    <img width="160" height="160" src="assets/images/logo/logo.png">
</div>

<div align="center">

中文第三方 BiliBili 客户端 · **基于 PiliPala / PiliPlus 修改** · GPL-3.0

</div>

> ⚠️ 本项目是 [PiliPala](https://github.com/guozhigq/pilipala) 与其分支 [PiliPlus](https://github.com/bggRGjQaUbCoE/PiliPlus)（GPL-3.0）的二次修改版，基于 **PiliPlus v2.2.1** 源码重新编译，本仓库包含全部修改后的源代码。仅用于学习交流，请支持正版。

## 相对上游 PiliPlus 2.2.1 的修改

| 修改 | 说明 |
|---|---|
| 🎨 国际版蓝主题 | 默认主题色由绿色改为 B 站国际版品牌蓝 `#00A1D6`（设置 → 外观 → 主题色可改回任意颜色） |
| 🔤 字体缩小 | 全局字体缩放默认 0.92（原 1.0），设置 → 外观 → 字体中可自由调节（范围 0.85–1.6） |
| ⚡ 超分降耗 | 番剧画质增强（Anime4K 超分）两档链路均精简为：Clamp_Highlights + AutoDownscalePre_x2 + **单个最小官方 CNN（Upscale_CNN_x2_S）**，不再加载 Restore/Upscale 的 M/VL 重型卷积（上游"画质"档含 VL，中低端手机卡顿的主因）；同时修复着色器缓存不随版本更新的问题（复制逻辑改为强制覆盖） |
| ✂️ 品牌切割 | 应用图标、App 内 logo、**启动画面（splash）**、桌面快捷方式图标全部换为 BiliHarness 品牌（橙红播放键）；关于页"Source Code / Commit / 问题反馈"入口指向本项目仓库（仓库未发布前禁用并注明"基于 PiliPlus 2.2.1（GPL-3.0）"），不再指向上游 |
| 🏷️ 应用名 | 显示名改为 BiliHarness（包名保持 `com.example.piliplus` 不变） |
| 🔄 更新检查 | 启动时的「发现新版本」检查改为指向**本项目**仓库，不再检查上游 PiliPlus 的 releases（首次推送仓库后，把 `lib/common/constants.dart` 与 `lib/http/api.dart` 中的 `YOUR_USERNAME` 替换为真实用户名并重新构建即可生效） |

## 构建方法

- Flutter **3.47.9**（见 `.fvmrc`）、JDK 17、Android SDK（compileSdk 37）
- 在 `android/` 下放置 `key.properties` 与签名文件后（此文件不入库）：

```bash
flutter pub get
flutter build apk --release --split-per-abi
```

不配置签名时构建产物使用 debug 签名，仅可用于测试。

## 致谢与许可

- 上游项目：[PiliPala（guozhigq/pilipala）](https://github.com/guozhigq/pilipala) · [PiliPlus（bggRGjQaUbCoE/PiliPlus）](https://github.com/bggRGjQaUbCoE/PiliPlus)
- 本仓库的一切修改在 **GPL-3.0** 协议下开源（见 [LICENSE](LICENSE)）
- Anime4K：[bloc97/Anime4K](https://github.com/bloc97/Anime4K)（协议见 `assets/shaders/LICENSE`）
- 感谢所有上游贡献者，上游的详细功能介绍见 [UPSTREAM_README.md](UPSTREAM_README.md)
