# Antigravity Gallery Themes

> **世界名画动态主题合集（Antigravity UI Theme Bundle）**  
> 7 幅公共领域博物馆超清名画 · 8 套明暗预设（含《喜鹊》深浅双模式）· 60 帧无缝循环动态 WebP + 边缘飘动微粒 + WCAG AA 护眼半透阅读罩

![Gallery Preview](docs/gallery-preview.jpg)

---

## 一键安装 / Quick Install

安装后即可在 Antigravity 中直接应用，**无需安装 Python、ffmpeg 或任何编译环境**。

### 方式 1：Git 一行安装（推荐，后续 `git pull` 即可更新）

**Windows (PowerShell):**
```powershell
git clone https://github.com/dai430261-del/antigravity-gallery-themes.git "$HOME\.gemini\config\plugins\gallery-themes"
```

**macOS / Linux:**
```bash
git clone https://github.com/dai430261-del/antigravity-gallery-themes.git "$HOME/.gemini/config/plugins/gallery-themes"
```

### 方式 2：免 Git 一行脚本安装

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/dai430261-del/antigravity-gallery-themes/main/install.ps1 | iex
```

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/dai430261-del/antigravity-gallery-themes/main/install.sh | bash
```

### 方式 3：手动下载 ZIP
1. 点击仓库右上角 **Code → Download ZIP**。
2. 解压后将文件夹重命名为 `gallery-themes`，放到：
   - Windows: `%USERPROFILE%\.gemini\config\plugins\gallery-themes`
   - macOS / Linux: `~/.gemini/config/plugins/gallery-themes`

---

## 启用方法 / How to Apply

1. 打开 **Antigravity** 客户端。
2. 进入 **Plugins（插件） → Gallery Themes**，选择你喜欢的画作卡片点击 **Apply**（如果刚安装列表尚未刷新，刷新界面或重启一次客户端即可）。
3. 之后随时可在 **Settings > Appearance > Preset** 中一键切换 8 套预设或切回 `Default`。

---

## 收录画作一览 / Included Themes (7 Masterpieces · 8 Presets)

| 主题预设 (`label`) | 原画作 / 艺术家与年份 | 馆藏出处 (Public Domain) | 模式 | 界面主色调 | 首页 & 对话微动效果 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Almond Blossom** | 《盛开的杏花》· 梵高 (1890) | Van Gogh Museum | Dark | 深松石青 `#162F36` + 青瓷 `#84CBC5` | 暖/青呼吸光影 + 慢飘杏花瓣与花粉 |
| **Starry Night Over the Rhône** | 《罗纳河上的星夜》· 梵高 (1888) | Musée d'Orsay | Dark | 普鲁士靛蓝 `#13223A` + 星金 `#E8C66A` | 错峰闪烁星辰 + 河面金色波纹 + 四角星芒 |
| **Ship in a Storm** | 《暴风雨中的船》· 艾瓦佐夫斯基 (1850s) | Public Domain Scan | Dark | 雾海青蓝 `#244150` + 碧浪 `#7ED6CB` | 碧绿透光巨浪流转 + 云隙天光 + 迎风海沫 |
| **The Ninth Wave** | 《第九浪》· 艾瓦佐夫斯基 (1850) | State Russian Museum | Dark | 晨曦琥珀 `#443522` + 暖阳 `#F5C77A` | 朝阳呼吸光晕 + 碧浪波光 + 暖金浪沫 |
| **The Starry Night** | 《星月夜》· 梵高 (1889) | MoMA | Dark | 钴蓝夜空 `#203358` + 星月金 `#F5CF6B` | 三区错峰闪烁星月 + 旋涡夜空微光 + 星尘 |
| **The Great Wave** | 《神奈川冲浪里》· 葛饰北斋 (c. 1831) | The Met Museum | Dark | 普鲁士蓝 `#243A54` + 和纸金 `#E8C994` | 和纸天光呼吸 + 巨浪波光 + 浮世绘米白飞沫 |
| **The Magpie** | 《喜鹊》· 莫奈 (1868–1869) | Musée d'Orsay | **Dark + Light** | 银灰冬雾 `#62676E` / 暖雪纸 `#EFECE6` | 冬阳柔光 + 轻盈三层雪花与冰晶 |

---

## 设计亮点 / Design Highlights

- **全界面色系融合（告别黑边割裂）**：每套主题的左侧任务栏（`sidebar`）、顶部/底部底色（`background`）与半透卡片（`card`）均直接从画作主色调吸色并做明度平衡，确保首页底部原生渐变和左右分栏和谐统一。
- **双画布分工**：
  - **首页（Home）**：`1920 × 1080`、60 帧 12fps 无缝循环动态 `.webp`（严格 `≤ 4 MiB`），针对首页底部原生渐变做了中下部柔和提亮补偿。
  - **对话页（Chat）**：`2560px` 静态高清原画铺底 + `chatColumn` 同色系左右渐隐毛玻璃阅读罩（`#readingVeil`）与边缘防拉伸飘动微粒，兼顾原画质感与长时间代码阅读。
- **WCAG AA 可读性保障**：所有主题均通过最坏情况叠加对比度检验（正文与按钮 `≥ 4.5:1`，代码、链接与注释 `≥ 3.0:1`），SVG 动画完整支持 `prefers-reduced-motion: reduce`。

---

## 版权与开源协议 / Attribution & License

- 本仓库中的主题配置 JSON、SVG 动画叠加层、安装脚本及文档采用 [MIT License](LICENSE) 开源。
- 所收录的 7 幅美术作品原作及高分辨率馆藏影像均属于全球**公共领域（Public Domain）**，致谢阿姆斯特丹梵高博物馆、奥赛博物馆、纽约现代艺术博物馆（MoMA）、俄罗斯国家博物馆及大都会艺术博物馆（The Met）的开放馆藏数字资源。
