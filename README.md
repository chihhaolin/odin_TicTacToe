# Tic Tac Toe 井字遊戲

兩人對戰的井字遊戲，提供 CLI 與網頁兩種玩法。

## 環境需求

- Ruby 3.x
- Bundler

## 安裝

```bash
bundle install
```

## 玩法

### CLI

```bash
ruby main.rb
```

依提示輸入兩位玩家名字，接著輪流輸入位置編號（1–9）落子：

```
 1 | 2 | 3
-----------
 4 | 5 | 6
-----------
 7 | 8 | 9
```

### 網頁

```bash
ruby app.rb
```

開啟瀏覽器前往 `http://localhost:4567`，輸入玩家名字後開始遊戲，點擊格子落子。

## 測試

```bash
bundle exec rspec            # 執行全部測試
bundle exec rspec spec/board_spec.rb          # 單一檔案
bundle exec rspec spec/board_spec.rb:42       # 單一行號
```

## 專案結構

```
├── main.rb          # CLI 入口
├── app.rb           # Sinatra 網頁伺服器
├── lib/
│   ├── board.rb     # 棋盤邏輯（落子、判勝、序列化）
│   ├── player.rb    # 玩家（名字、標記、讀取輸入）
│   └── game.rb      # CLI 遊戲迴圈
├── views/
│   └── index.erb    # 網頁唯一頁面
├── public/
│   └── style.css    # 棋盤樣式
└── spec/            # RSpec 測試
```
