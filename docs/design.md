# Tic Tac Toe — Design Plan

## Code Structure

```
odin_TicTacToe/
├── lib/
│   ├── board.rb
│   ├── player.rb
│   └── game.rb
├── spec/
│   ├── board_spec.rb
│   ├── player_spec.rb
│   ├── game_spec.rb
│   └── spec_helper.rb
├── main.rb
└── docs/
    ├── TicTacToe.md
    └── design.md
```

---

## Class Design

### `Board`

**State**
- `@cells` — Array (長度 9)，初始值 `["1","2",...,"9"]`

**Methods**
| Method | 說明 |
|--------|------|
| `display` | 印出 3x3 棋盤 |
| `place_marker(position, marker)` | 放置標記，回傳 `true`/`false` |
| `valid_move?(position)` | 格子存在且尚未被佔用 |
| `winner?(marker)` | 比對 8 組 win conditions |
| `full?` | 所有格子皆被佔用 |

**Win Conditions（index-based）**
```ruby
WIN_CONDITIONS = [
  [0,1,2], [3,4,5], [6,7,8],  # rows
  [0,3,6], [1,4,7], [2,5,8],  # columns
  [0,4,8], [2,4,6]            # diagonals
]
```

---

### `Player`

**State**
- `@name` — 玩家名稱
- `@marker` — `"X"` 或 `"O"`

**Methods**
| Method | 說明 |
|--------|------|
| `get_move` | 提示輸入並回傳輸入字串（只讀取，不驗證） |

---

### `Game`

**State**
- `@board` — Board instance
- `@players` — `[player1, player2]`
- `@current_player` — 目前輪到的 Player

**Methods**
| Method | 說明 |
|--------|------|
| `play` | 主遊戲迴圈 |
| `switch_player` | 切換 current_player |
| `take_turn` | 執行一回合（輸入 → 驗證 → 放置） |
| `game_over?` | 判斷是否有贏家或平局 |

---

## Interaction Flow

```
歡迎訊息
→ 輸入 Player 1 名字
→ 輸入 Player 2 名字
→ 遊戲開始

[每回合]
顯示棋盤
"Alice (X), 請輸入位置 (1-9):"
  → 輸入無效 → "無效，請重試" → 重新輸入
  → 輸入有效 → 放置標記
    → 有贏家 → 顯示棋盤 → "Alice 獲勝！" → 結束
    → 平局   → 顯示棋盤 → "平局！" → 結束
    → 否則   → 換 Bob，繼續下一回合
```

---

## RSpec 測試計畫

### `board_spec.rb`

#### `#valid_move?`
- 格子在 1–9 範圍內且尚未被佔用 → 回傳 `true`
- 格子已被佔用（已放置 marker）→ 回傳 `false`
- 輸入超出範圍（0、10、負數）→ 回傳 `false`
- 輸入非數字字串（`"abc"`）→ 回傳 `false`

#### `#place_marker`
- 有效位置放置後，cells 對應位置等於該 marker → 回傳 `true`
- 無效位置（已佔用）→ cells 不變 → 回傳 `false`

#### `#winner?`
- 模擬 X 完成一列（如 1,2,3）→ `winner?("X")` 回傳 `true`
- 模擬 X 完成一行（如 1,4,7）→ `winner?("X")` 回傳 `true`
- 模擬 X 完成對角線（如 1,5,9）→ `winner?("X")` 回傳 `true`
- O 完成條件時 `winner?("X")` 回傳 `false`
- 棋盤無人獲勝 → 回傳 `false`

#### `#full?`
- 所有 9 格都被填滿 → 回傳 `true`
- 仍有空格 → 回傳 `false`

#### `#display`
- 輸出包含初始數字 `1` 到 `9`（使用 `expect { board.display }.to output(...).to_stdout`）
- 放置 marker 後輸出反映更新後的格子

---

### `player_spec.rb`

#### `#initialize`
- `name` 和 `marker` 屬性正確設定

#### `#get_move`
- stub `$stdin` / 使用 `allow(player).to receive(:gets).and_return("5\n")`
- 回傳使用者輸入的字串（chomp 後）

---

### `game_spec.rb`

#### `#switch_player`
- 從 player1 切換 → current_player 變成 player2
- 從 player2 切換 → current_player 變回 player1

#### `#take_turn`
- 輸入有效位置 → board 對應格子被更新
- 輸入無效位置後再輸入有效位置 → 最終成功放置（需 stub player 連續回傳兩個值）

#### `#game_over?`
- board 有贏家 → 回傳 `true`
- board 已滿且無贏家 → 回傳 `true`
- board 未滿且無贏家 → 回傳 `false`

#### `#play` (integration-level)
- stub 所有輸入讓 X 在前三步獲勝 → 輸出包含獲勝訊息
- stub 輸入讓九格填滿無人獲勝 → 輸出包含平局訊息

---

## Design Decisions

| 決策 | 原因 |
|------|------|
| Board 用 1D array（index 0–8）| 簡單，win condition 直接用 index 比對 |
| Win condition 硬編碼 8 組 | 只有 8 組，清晰易讀不需動態計算 |
| 驗證邏輯在 Game 層呼叫 Board 方法 | Board 只判斷狀態，Game 控制重試流程 |
| `Player#get_move` 只負責讀取輸入 | 單一職責，Board 才是驗證的權威 |

---

## Web Interface Plan（Sinatra）

### 增加的目錄結構

```
odin_TicTacToe/
├── app.rb                  # Sinatra 主程式（新增）
├── main.rb                 # CLI 入口（保留不動）
├── Gemfile                 # 新增 sinatra、rack-session、puma
├── lib/
│   ├── board.rb            # 新增 to_a / from_a（其餘不動）
│   ├── player.rb           # 不動
│   └── game.rb             # 不動（web 不使用 Game class）
├── views/
│   └── index.erb           # 唯一 HTML 頁面（新增）
├── public/
│   └── style.css           # 棋盤樣式（新增）
└── spec/                   # 不動
```

### 架構決策

| 決策 | 原因 |
|------|------|
| 不修改 `Game` class | `Game#play` 是同步迴圈，不適合 web；改由 routes 直接操作 `Board` |
| 遊戲狀態存 session | 跨 request 保存 cells、current_marker、names、status |
| 唯一頁面 + form POST | 不需 JavaScript，PRG pattern 避免重複送出 |
| 選用 Sinatra 而非 Rails | 輕量，與現有純 Ruby 程式碼整合最簡單 |

### `lib/board.rb` 新增方法

```ruby
def to_a
  @cells.dup
end

def self.from_a(cells)
  board = new
  board.instance_variable_set(:@cells, cells)
  board
end
```

### Gemfile 新增

```ruby
gem 'sinatra',        '~> 4.0'
gem 'sinatra-contrib', '~> 4.0'
gem 'rack-session',   '~> 2.0'
gem 'puma',           '~> 6.0'
```

### Routes（`app.rb`）

| Method | Path | 功能 |
|--------|------|------|
| `GET /` | 依 session 狀態顯示名字輸入畫面或棋盤 |
| `POST /new` | 接收玩家名字，初始化 session，redirect `/` |
| `POST /move` | 接收 position，更新棋盤，檢查勝負，redirect `/` |
| `POST /reset` | 清除 session，redirect `/` |

Session 結構：

```ruby
session[:cells]          # Array[9]，棋盤狀態
session[:current_marker] # "X" or "O"
session[:names]          # { "X" => "Alice", "O" => "Bob" }
session[:status]         # "playing" | "X_wins" | "O_wins" | "draw"
```

### Web Interaction Flow

```
GET / → session 為空
  → 顯示輸入玩家名字表單
  → POST /new → 初始化 session → redirect GET /

GET / → status == "playing"
  → 顯示棋盤（9 個按鈕）+ 目前輪到誰
  → 點格子 → POST /move
    → 有贏家 → status = "X_wins" / "O_wins" → redirect GET /
    → 平局   → status = "draw" → redirect GET /
    → 否則   → 切換 current_marker → redirect GET /

GET / → status != "playing"
  → 顯示結果訊息 + 「再玩一次」按鈕
  → POST /reset → 清除 session → redirect GET /
```

### 執行方式

```bash
bundle install
ruby app.rb
# 開啟瀏覽器 http://localhost:4567
```

### 驗證步驟

1. `bundle install` 無錯誤
2. `ruby app.rb` 啟動，瀏覽器開 `http://localhost:4567` 看到輸入名字畫面
3. 輸入兩個玩家名字 → 進入棋盤，顯示目前輪到誰
4. 輪流點格子 → 棋盤正確更新
5. 已佔用格子的按鈕為 disabled，無法點擊
6. 完成橫/直/斜線 → 顯示贏家
7. 九格填滿無贏家 → 顯示平局
8. 點「再玩一次」→ 回到輸入名字畫面
9. `bundle exec rspec` 仍全部通過（Board/Player/Game 未破壞）
