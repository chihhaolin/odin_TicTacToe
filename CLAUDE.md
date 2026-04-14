# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Install dependencies
bundle install

# Run all tests
bundle exec rspec

# Run a single spec file
bundle exec rspec spec/board_spec.rb

# Run a single example by line number
bundle exec rspec spec/board_spec.rb:42

# Start CLI game
ruby main.rb

# Start web server (http://localhost:4567)
ruby app.rb
```

## Architecture

This project has **two separate interfaces** over shared core logic:

- **CLI** (`main.rb` → `Game`) — synchronous loop, reads from `$stdin`
- **Web** (`app.rb` → `Board` directly) — Sinatra + Rack::Session::Cookie; `Game` class is intentionally not used here because its `play` loop is synchronous and incompatible with HTTP request/response

### Core classes (`lib/`)

- **`Board`** — owns `@cells` (9-element Array, initially `["1"..."9"]`). Empty cells hold their position number as a string; occupied cells hold `"X"` or `"O"`. Exposes `to_a` / `Board.from_a` for session serialization. `valid_move?` is the validation authority — `Game` and routes defer to it.
- **`Player`** — holds `name` and `marker`; `get_move` only reads input, never validates.
- **`Game`** — orchestrates CLI play: setup → loop(display → take_turn → check) → end.

### Web session structure

```ruby
session[:cells]          # Array[9] — board state
session[:current_marker] # "X" or "O"
session[:names]          # { "X" => name1, "O" => name2 }
session[:status]         # "playing" | "X_wins" | "O_wins" | "draw"
```

Routes follow PRG (Post/Redirect/Get): all `POST` actions mutate session then redirect to `GET /`, which renders `views/index.erb` based on session state.
