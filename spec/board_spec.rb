require 'spec_helper'

RSpec.describe Board do
  subject(:board) { described_class.new }

  describe '#valid_move?' do
    it 'returns true for an empty cell within range' do
      expect(board.valid_move?('5')).to be true
    end

    it 'returns false for an occupied cell' do
      board.place_marker('5', 'X')
      expect(board.valid_move?('5')).to be false
    end

    it 'returns false for position 0' do
      expect(board.valid_move?('0')).to be false
    end

    it 'returns false for position 10' do
      expect(board.valid_move?('10')).to be false
    end

    it 'returns false for a negative number' do
      expect(board.valid_move?('-1')).to be false
    end

    it 'returns false for a non-numeric string' do
      expect(board.valid_move?('abc')).to be false
    end
  end

  describe '#place_marker' do
    it 'places the marker on a valid cell and returns true' do
      result = board.place_marker('3', 'X')
      expect(result).to be true
    end

    it 'returns false and leaves the cell unchanged when already occupied' do
      board.place_marker('3', 'X')
      result = board.place_marker('3', 'O')
      expect(result).to be false
    end
  end

  describe '#winner?' do
    context 'when X completes a row' do
      it 'returns true for top row [1,2,3]' do
        [1, 2, 3].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end

      it 'returns true for middle row [4,5,6]' do
        [4, 5, 6].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end

      it 'returns true for bottom row [7,8,9]' do
        [7, 8, 9].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end
    end

    context 'when X completes a column' do
      it 'returns true for left column [1,4,7]' do
        [1, 4, 7].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end

      it 'returns true for middle column [2,5,8]' do
        [2, 5, 8].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end

      it 'returns true for right column [3,6,9]' do
        [3, 6, 9].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end
    end

    context 'when X completes a diagonal' do
      it 'returns true for diagonal [1,5,9]' do
        [1, 5, 9].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end

      it 'returns true for diagonal [3,5,7]' do
        [3, 5, 7].each { |pos| board.place_marker(pos.to_s, 'X') }
        expect(board.winner?('X')).to be true
      end
    end

    it 'returns false when checking X but O completed a row' do
      [1, 2, 3].each { |pos| board.place_marker(pos.to_s, 'O') }
      expect(board.winner?('X')).to be false
    end

    it 'returns false when no one has won' do
      expect(board.winner?('X')).to be false
    end
  end

  describe '#full?' do
    it 'returns false when the board has empty cells' do
      expect(board.full?).to be false
    end

    it 'returns true when all cells are filled' do
      # X O X
      # O X O
      # O X O
      markers = %w[X O X O X O O X O]
      markers.each_with_index { |marker, i| board.place_marker((i + 1).to_s, marker) }
      expect(board.full?).to be true
    end
  end

  describe '#display' do
    it 'outputs the initial board with numbers 1-9' do
      expect { board.display }.to output(
        " 1 | 2 | 3\n-----------\n 4 | 5 | 6\n-----------\n 7 | 8 | 9\n"
      ).to_stdout
    end

    it 'reflects placed markers in the output' do
      board.place_marker('5', 'X')
      expect { board.display }.to output(/X/).to_stdout
    end
  end
end
