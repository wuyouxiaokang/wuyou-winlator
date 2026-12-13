# 无忧 Winlator（无忧win虚拟机）

> **非官方修改版**。本项目基于开源项目 [Winlator](https://github.com/brunodev85/winlator)
> 进行二次开发，与上游作者无隶属关系，不代表上游立场。

在 Android 上通过 Wine + Box86/Box64 运行 Windows 应用程序的修改版本，
在上游基础上增加了中文本地化、UI 增强与虚拟键盘接入。

---

## 一、协议与合规声明（重要）

| 项目 | 说明 |
|---|---|
| 上游项目 | [brunodev85/winlator](https://github.com/brunodev85/winlator) |
| 上游许可证 | **GNU Lesser General Public License v2.1（LGPL-2.1）** |
| 本项目许可证 | **LGPL-2.1**（与上游一致，见 [LICENSE](LICENSE)） |
| 原始版权 | Copyright (c) BrunoSX / brunodev85 及其贡献者 |
| 修改者 | wuyouxiaokang &lt;3266636647@qq.com&gt; |
| 包名 | `com.wuyou.wl`（12 字符，与上游 `com.winlator` 等长，native 层路径可原位替换） |
| 修改日期 | 2026-11-25 起（最近更新 2026-12-13） |

### 我们履行的 LGPL-2.1 义务

1. **修改过的原有源文件**：全部以 LGPL-2.1 公开，文件头部附有「已修改」声明与日期
2. **完整对应源代码（Corresponding Source）**：见本仓库 `source/` 目录，
   包含构建本分发二进制所需的全部源码与二进制资源：
   `smali/`（3226 类）、`java-new/`（Java 源码）、`res/`（全部资源）、
   `assets/`（Wine/Box64/Mesa/DXVK 等 25 个运行时压缩包，290MB）、
   `lib/`（35 个预编译 .so，14MB）、`kotlin/`（元数据）。
   > `source/assets/rootfs_patches.tzst`（126MB）因 GitHub 单文件 100MB 上限，
   > 拆为 `.part00`/`.part01`；构建前运行 `source/tools/join_assets.sh` 即可无损拼回
   > （拼接后 md5 与原始一致，已验证）。
3. **构建环境与脚本**：见 [BUILDING.md](BUILDING.md)，说明所需工具链与复现步骤
4. **原 LICENSE 全文**：原样保留于 [LICENSE](LICENSE)，未作任何修改
5. **第三方组件**：汇总见 [THIRD-PARTY-LICENSES.md](THIRD-PARTY-LICENSES.md)
6. **可替换性**：源码完整公开，任何人可自行修改并重新构建 APK 替换本版本

### 用户权利

依据 LGPL-2.1，你有权：

- 获取本程序的完整源代码（本仓库即提供）
- 修改源码并重新编译
- 将修改后的版本用于个人用途，或按 LGPL-2.1 条款再分发

---

## 二、二改内容

### 1. 中文本地化
- 简体 / 繁体完整字符串（取自上游繁体与简体资源，共 470 条）
- 应用内语言切换（设置 → 语言，切换后自动重启生效）
- 容器内 Wine 环境变量强制 `zh_CN.UTF-8`
- 中文字体注入（WenQuanYi Micro Hei / 微软雅黑）与注册表字体替换

### 2. UI 增强
- 18 个界面转场动画（`wl_*` 系列）
- 列表错峰入场动画
- 启动闪屏、入口横幅、容器 HUD 组件
- 使用教程界面（首次启动可查看）

### 3. 虚拟键盘接入
- 鼠标移到输入框（X11 光标变为 I-beam）时弹窗询问是否调出键盘
- 菜单 →「键盘」手动调出
- 右下角悬浮球调出
- 文本经 `InputConnection` 采集后，通过 X11 keysym 注入容器

### 4. 其他
- 首次启动免责与开源声明弹窗
- 崩溃日志落盘（便于反馈问题）
- 容器桌面中文快捷方式（浏览器 / 应用商店 / 记事本 / 任务管理器等）

---

## 三、已知问题

> 诚实声明：虚拟键盘的**文本注入**部分尚未完全稳定，正在修复。

| 问题 | 现象 | 状态 |
|---|---|---|
| 键盘输入字符丢失 | 只输入第一个字，后续字符未进入容器 | 修复中 |
| 输入流向错误窗口 | 文字进入文件管理器而非目标窗口 | 修复中（焦点跟随） |
| 关闭键盘后仍输入 | 键盘关闭但仍在接收输入 | 已部分修复 |
| 中文候选串泄漏 | 拼音组合过程被误发 | 已修复（组合态过滤） |

**临时应对**：先点击目标窗口内部使其获得焦点，再调出键盘输入。

---

## 四、目录结构

```
.
├── LICENSE                      # LGPL-2.1 全文（原样保留）
├── README.md                    # 本文件
├── BUILDING.md                  # 构建环境与复现步骤
├── CHANGES.md                   # 修改清单（逐文件）
├── THIRD-PARTY-LICENSES.md      # 第三方组件许可证汇总
├── NOTICE                       # 权属声明
└── source/
    ├── smali/                   # 完整反编译源码（3213 个文件）
    ├── java-new/                # 本项目新增的 Java 源码
    ├── res/                     # 资源文件
    ├── AndroidManifest.xml
    └── tools/                   # 构建与校验脚本
```

---

## 五、源码说明

由于上游在 v11.1.0 之后不再提供完整应用源码，本项目的对应源代码形态为：

- `source/smali/`：基于发布版 APK 反编译得到的**完整 smali 源码**，
  这是构建本分发包所需的等价源代码，可直接汇编回 dex
- `source/java-new/`：本项目新增的独立文件（以 Java 编写，便于阅读与维护）
- `res/`、`AndroidManifest.xml`：资源与清单，均为构建所需

任何人可依据 [BUILDING.md](BUILDING.md) 从这些源码完整重建出功能相同的 APK。

---

## 六、反馈

- 邮箱：**3266636647@qq.com**
- 提交 Issue 时请附上日志：
  - 崩溃日志：`/sdcard/Android/data/com.winlator/files/wuyou-crash.txt`
  - 键盘诊断：`/sdcard/Download/wuyou_send.txt`、`wuyou_inject.txt`

---

## 七、免责声明

1. 本软件按「现状」提供，不附带任何明示或暗示担保。
2. 虚拟机环境可能被部分游戏厂商判定为异常，**因使用本软件导致的账号封禁等后果由使用者自行承担**。
3. 请勿连续快速点击多个应用，可能导致容器卡死。
4. 本项目为个人学习与本地化用途的修改版，请遵守当地法律法规。
