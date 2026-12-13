<a id="top"></a>

<div align="center">

# 🧀 Cheese Dash — Cat & Mouse Maze Game 🐭🐱

**A pastel, cozy SwiftUI maze chase game featuring hand-crafted `Canvas` vector characters.**

[![Swift](https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white)](https://swift.org)
[![SwiftUI](https://img.shields.io/badge/SwiftUI-007AFF?style=for-the-badge&logo=swift&logoColor=white)](https://developer.apple.com/xcode/swiftui/)
[![Platform](https://img.shields.io/badge/Platform-iOS-lightgrey?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white)](https://developer.apple.com/xcode/)
[![Art Style](https://img.shields.io/badge/Graphics-Pure%20SwiftUI%20Canvas-F5D685?style=for-the-badge)](#english)

<br />

**[🇺🇸 English](#english)** &nbsp;|&nbsp; **[🇹🇼 繁體中文](#chinese)**

</div>

---

<div align="center">

### 🎬 Gameplay Preview / 遊戲操作預覽

<img src="assets/demo.gif" width="280" alt="Cheese Dash Gameplay Demo" />

*Navigate the 10×10 loop maze, collect all the cheese, and outsmart three mischievous cats!*

</div>

---

<a id="english"></a>

## 🇺🇸 English

> 🔀 Language: **English** | [切換至繁體中文](#chinese)

### ✨ Highlights

- 🎨 **100% Code-Drawn Chibi Characters** — Zero external image assets! The little mouse and three distinct cats are drawn purely with SwiftUI `Canvas` & `Path` in [`CuteCharacterViews.swift`](%236-game/CuteCharacterViews.swift).
- 🧁 **Soft Pastel Palette** — Low-saturation cream, oat-milk tea, Morandi blue, and caramel tones defined in [`CutePalette`](%236-game/GameModels.swift) for a warm, relaxing visual feel.
- 🌀 **Loop-Friendly 10×10 Maze** — Thoughtfully designed corridors with alternate routes so you can always loop around chasing cats without getting trapped in unfair dead ends.
- 🧠 **Smart-ish Cat AI** — Every second, each of the 3 cats has a **20% chance** to actively chase the mouse (using Manhattan distance) and an **80% chance** to wander around randomly.
- ⏱️ **Real-Time HUD & Result Summary** — Track remaining hearts, score, and elapsed time live, ending with either a Victory or Game Over summary screen.

---

### 🎮 How to Play

1. **Move the Mouse** 🐭 — Use the on-screen **4-way D-pad** (`↑` `↓` `←` `→`) to move around the 10×10 maze.
2. **Collect Cheese** 🧀 — Eat **every** small and big cheese on the board to win!
3. **Avoid the Three Cats** 🐱 — Three cats patrol from the corners and move **1 step every second**:
   - 🟠 **Orange Tabby** *(Caramel Tabby)*
   - 🐈‍⬛ **Black Cat** *(Golden-Eyed)*
   - 🐄 **Calico Cat** *(Cream Calico)*
4. **Watch Your Hearts** ❤️ — You start with **3 hearts**. Getting caught costs **1 heart** and **30 points** (minimum 0), and sends you back to the top-left start `(1, 1)`. Losing all 3 hearts ends the game.

| Item / Event | Effect | Notes |
| :--- | :---: | :--- |
| 🟡 **Small Cheese** | `+10 pts` | Clears the tile upon collection |
| 🟠 **Big Cheese** | `+50 pts` | Bonus cheese placed at strategic corners |
| 🐾 **Caught by a Cat** | `-1 ❤️` & `-30 pts` | Respawns mouse at `(1, 1)` if hearts > 0 |
| 🏆 **All Cheese Eaten** | **Victory!** | Displays total score & completion time |

---

### 🎨 Pastel Color Palette

| Role | Color Name | RGB | Preview |
| :--- | :--- | :--- | :---: |
| Background | Warm Cream | `(0.98, 0.96, 0.92)` | ![Warm Cream](https://img.shields.io/badge/%20-FAF5EB?style=flat-square) |
| Card | Milk White | `(1.00, 0.99, 0.97)` | ![Milk White](https://img.shields.io/badge/%20-FFFCF7?style=flat-square) |
| Wall | Oat Milk Tea | `(0.84, 0.77, 0.69)` | ![Oat Milk Tea](https://img.shields.io/badge/%20-D6C4B0?style=flat-square) |
| Buttons | Baby Morandi Blue | `(0.65, 0.78, 0.86)` | ![Morandi Blue](https://img.shields.io/badge/%20-A6C7DB?style=flat-square) |
| Hearts / Alert | Peach Pink | `(0.92, 0.55, 0.55)` | ![Peach Pink](https://img.shields.io/badge/%20-EB8C8C?style=flat-square) |
| Small Cheese | Butter Yellow | `(0.96, 0.84, 0.52)` | ![Butter Yellow](https://img.shields.io/badge/%20-F5D685?style=flat-square) |
| Big Cheese | Caramel Pudding | `(0.94, 0.70, 0.48)` | ![Caramel Pudding](https://img.shields.io/badge/%20-F0B37A?style=flat-square) |

---

### 📁 Project Structure

```text
#6-game/
├── README.md
├── assets/
│   └── demo.gif                  # App gameplay recording
├── #6-game.xcodeproj/            # Xcode project configuration
└── #6-game/
    ├── MyApp.swift               # App entry point (@main)
    ├── ContentView.swift         # Main game loop, D-pad, cat AI & collision logic
    ├── GameModels.swift          # CellType, GameState & CutePalette definitions
    ├── MazeBoardView.swift       # 10×10 maze grid & entity rendering
    ├── CuteCharacterViews.swift  # SwiftUI Canvas illustrations (mouse & 3 cat styles)
    ├── GameResultView.swift      # Victory & Game Over summary screen
    └── Assets.xcassets/          # Accent color & app assets
```

---

### 🚀 Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/olivia20-rt/-6-game.git
   ```
2. Open `#6-game.xcodeproj` in **Xcode**.
3. Select an **iOS Simulator** (e.g., iPhone) and press **`⌘R`** to build and play!

<div align="right">

[⬆️ Back to Top](#top)

</div>

---

<a id="chinese"></a>

## 🇹🇼 繁體中文

> 🔀 語言切換：[Switch to English](#english) | **繁體中文**

### ✨ 專案特色

- 🎨 **100% 純程式手繪 Q 版角色** — 不依賴任何外部圖片素材！小老鼠與三隻不同花色的貓咪大頭皆使用 SwiftUI `Canvas` 與 `Path` 繪製（見 [`CuteCharacterViews.swift`](%236-game/CuteCharacterViews.swift)）。
- 🧁 **低飽和奶油可愛色票** — 採用溫柔奶油白、淺奶茶燕麥、寶寶莫蘭迪藍與焦糖布丁橘，定義於 [`CutePalette`](%236-game/GameModels.swift)，視覺柔和療癒。
- 🌀 **10×10 環狀迷宮設計** — 精心設計多條連通走道與繞行路線，玩家能靈活繞開貓咪，不會被無解死路逼死。
- 🧠 **半聰明貓咪追蹤 AI** — 每秒三隻貓咪會各自移動一步：有 **20% 機率** 朝著距離老鼠最近的方向追擊（曼哈頓距離），以及 **80% 機率** 悠閒隨機散步。
- ⏱️ **即時狀態列與結算畫面** — 畫面上方即時顯示愛心數量、分數與經過秒數，過關或失敗後呈現專屬結算卡片與「再玩一次」按鈕。

---

### 🎮 遊戲玩法

1. **移動小老鼠** 🐭 — 點擊畫面下方的 **四方向控制鍵**（`↑` `↓` `←` `→`），在 10×10 迷宮中穿梭。
2. **吃光所有起司** 🧀 — 收集地圖上所有的小起司與大起司即可獲勝過關！
3. **躲避三隻貓咪** 🐱 — 三隻不同花色的貓咪會從角落出發，**每秒移動一格**：
   - 🟠 **焦糖橘虎斑貓**（`orangeTabby`）
   - 🐈‍⬛ **呆萌大眼黑貓**（`blackCat`）
   - 🐄 **奶油三花貓**（`calico`）
4. **守護愛心生命** ❤️ — 開局共有 **3 顆愛心**。若不幸撞到貓咪，會扣除 **1 顆愛心** 與 **30 分**（最低為 0 分）並被送回左上角起點 `(1, 1)`；愛心歸零即遊戲結束。

| 物件 / 事件 | 效果 | 說明 |
| :--- | :---: | :--- |
| 🟡 **小起司** | `+10 分` | 吃掉後該格變回空地 |
| 🟠 **大起司** | `+50 分` | 分布在迷宮關鍵轉角的高分獎勵 |
| 🐾 **碰到貓咪** | `-1 ❤️` & `-30 分` | 若還有愛心會傳送回起點 `(1, 1)` |
| 🏆 **吃光全部起司** | **過關勝利！** | 顯示總得分與花費時間並可再玩一次 |

---

### 🎨 可愛風色票系統

| 用途 | 色彩名稱 | RGB 數值 | 色票預覽 |
| :--- | :--- | :--- | :---: |
| 背景色 | 溫柔奶油白 | `(0.98, 0.96, 0.92)` | ![溫柔奶油白](https://img.shields.io/badge/%20-FAF5EB?style=flat-square) |
| 卡片底色 | 牛奶卡片白 | `(1.00, 0.99, 0.97)` | ![牛奶卡片白](https://img.shields.io/badge/%20-FFFCF7?style=flat-square) |
| 迷宮牆壁 | 淺奶茶燕麥 | `(0.84, 0.77, 0.69)` | ![淺奶茶燕麥](https://img.shields.io/badge/%20-D6C4B0?style=flat-square) |
| 方向按鈕 | 寶寶莫蘭迪藍 | `(0.65, 0.78, 0.86)` | ![寶寶莫蘭迪藍](https://img.shields.io/badge/%20-A6C7DB?style=flat-square) |
| 愛心 / 警示 | 蜜桃粉紅 | `(0.92, 0.55, 0.55)` | ![蜜桃粉紅](https://img.shields.io/badge/%20-EB8C8C?style=flat-square) |
| 小起司 | 奶油起司黃 | `(0.96, 0.84, 0.52)` | ![奶油起司黃](https://img.shields.io/badge/%20-F5D685?style=flat-square) |
| 大起司 | 焦糖布丁橘 | `(0.94, 0.70, 0.48)` | ![焦糖布丁橘](https://img.shields.io/badge/%20-F0B37A?style=flat-square) |

---

### 📁 專案架構

```text
#6-game/
├── README.md
├── assets/
│   └── demo.gif                  # App 操作示範動圖
├── #6-game.xcodeproj/            # Xcode 專案設定檔
└── #6-game/
    ├── MyApp.swift               # App 進入點 (@main)
    ├── ContentView.swift         # 遊戲主畫面、方向控制、貓咪 AI 與碰撞邏輯
    ├── GameModels.swift          # 格子狀態 CellType、GameState 與 CutePalette 色票
    ├── MazeBoardView.swift       # 10×10 迷宮地圖與角色渲染
    ├── CuteCharacterViews.swift  # SwiftUI Canvas Q 版老鼠與三花色貓咪繪製
    ├── GameResultView.swift      # 勝利／失敗結算畫面
    └── Assets.xcassets/          # App 主題色與資源檔
```

---

### 🚀 執行方式

1. 下載本專案：
   ```bash
   git clone https://github.com/olivia20-rt/-6-game.git
   ```
2. 使用 **Xcode** 開啟 `#6-game.xcodeproj`。
3. 選擇任意 **iOS 模擬器**（例如 iPhone）並按下 **`⌘R`** 即可編譯遊玩！

<div align="right">

[⬆️ 回到頂部](#top)

</div>
