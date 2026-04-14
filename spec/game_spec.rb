require 'spec_helper'

RSpec.describe Game do
  # Suppress stdout noise from display/puts in all examples
  before { allow($stdout).to receive(:write) }

  # Helper to build a Game with stubbed player name input
  def build_game(name1: 'Alice', name2: 'Bob')
    allow($stdin).to receive(:gets).and_return("#{name1}\n", "#{name2}\n")
    Game.new
  end

  subject(:game) { build_game }

  describe '#switch_player' do
    it 'switches from player 1 to player 2' do
      player1 = game.instance_variable_get(:@players)[0]
      player2 = game.instance_variable_get(:@players)[1]
      expect { game.switch_player }
        .to change { game.instance_variable_get(:@current_player) }
        .from(player1).to(player2)
    end

    it 'switches back from player 2 to player 1' do
      player1 = game.instance_variable_get(:@players)[0]
      player2 = game.instance_variable_get(:@players)[1]
      game.switch_player
      expect { game.switch_player }
        .to change { game.instance_variable_get(:@current_player) }
        .from(player2).to(player1)
    end
  end

  describe '#take_turn' do
    it 'places the marker on the board for a valid move' do
      board = game.instance_variable_get(:@board)
      current = game.instance_variable_get(:@current_player)
      allow(current).to receive(:get_move).and_return('5')

      game.take_turn

      expect(board.valid_move?('5')).to be false
    end

    it 'retries when the first input is invalid, then places on valid input' do
      board = game.instance_variable_get(:@board)
      current = game.instance_variable_get(:@current_player)
      allow(current).to receive(:get_move).and_return('0', '5')

      game.take_turn

      expect(board.valid_move?('5')).to be false
    end
  end

  describe '#game_over?' do
    it 'returns false when the board has no winner and is not full' do
      expect(game.game_over?).to be false
    end

    it 'returns true when the current player has won' do
      board = game.instance_variable_get(:@board)
      current = game.instance_variable_get(:@current_player)
      [1, 2, 3].each { |pos| board.place_marker(pos.to_s, current.marker) }
      expect(game.game_over?).to be true
    end

    it 'returns true when the board is full with no winner' do
      board = game.instance_variable_get(:@board)
      # X O X / O X O / O X O — no winner, board full
      %w[X O X O X O O X O].each_with_index do |marker, i|
        board.place_marker((i + 1).to_s, marker)
      end
      expect(game.game_over?).to be true
    end
  end

  describe '#play' do
    it 'announces the winner when X wins in three moves' do
      game = build_game
      players = game.instance_variable_get(:@players)
      # X takes 1,2,3 — O takes 4,5 (interleaved)
      allow(players[0]).to receive(:get_move).and_return('1', '2', '3')
      allow(players[1]).to receive(:get_move).and_return('4', '5')

      expect { game.play }.to output(/Alice.*獲勝|獲勝/).to_stdout
    end

    it 'announces a draw when all nine cells are filled with no winner' do
      game = build_game
      players = game.instance_variable_get(:@players)
      # X: 1,3,5,7,9  O: 2,4,6,8  → but this gives X a win on diagonal
      # Safe draw sequence: X:1 O:2 X:3 O:4 X:8 O:5 X:6 O:9 X:7
      allow(players[0]).to receive(:get_move).and_return('1', '3', '8', '6', '7')
      allow(players[1]).to receive(:get_move).and_return('2', '4', '5', '9')

      expect { game.play }.to output(/平局/).to_stdout
    end
  end
end
