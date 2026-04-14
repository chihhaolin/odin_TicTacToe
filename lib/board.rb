class Board
  WIN_CONDITIONS = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
  ].freeze

  def initialize
    @cells = (1..9).map(&:to_s)
  end

  def display
    puts " #{@cells[0]} | #{@cells[1]} | #{@cells[2]}"
    puts "-----------"
    puts " #{@cells[3]} | #{@cells[4]} | #{@cells[5]}"
    puts "-----------"
    puts " #{@cells[6]} | #{@cells[7]} | #{@cells[8]}"
  end

  def valid_move?(position)
    index = position.to_i - 1
    return false unless (0..8).include?(index)
    return false unless position.to_s == position.to_s.strip.to_i.to_s

    @cells[index] == index.succ.to_s
  end

  def place_marker(position, marker)
    return false unless valid_move?(position)

    @cells[position.to_i - 1] = marker
    true
  end

  def winner?(marker)
    WIN_CONDITIONS.any? do |combo|
      combo.all? { |i| @cells[i] == marker }
    end
  end

  def full?
    @cells.none? { |cell| cell.match?(/\d/) }
  end

  def to_a
    @cells.dup
  end

  def self.from_a(cells)
    board = new
    board.instance_variable_set(:@cells, cells)
    board
  end
end
