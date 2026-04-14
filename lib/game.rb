require_relative 'board'
require_relative 'player'

class Game
  def initialize
    @board = Board.new
    @players = setup_players
    @current_player = @players[0]
  end

  def play
    puts "\n遊戲開始！\n"

    loop do
      @board.display
      take_turn

      if @board.winner?(@current_player.marker)
        @board.display
        puts "\n#{@current_player.name} (#{@current_player.marker}) 獲勝！"
        break
      elsif @board.full?
        @board.display
        puts "\n平局！"
        break
      end

      switch_player
    end
  end

  def switch_player
    @current_player = @current_player == @players[0] ? @players[1] : @players[0]
  end

  def take_turn
    loop do
      position = @current_player.get_move
      break if @board.place_marker(position, @current_player.marker)

      puts "無效的位置，請重試。"
    end
  end

  def game_over?
    @board.winner?(@current_player.marker) || @board.full?
  end

  private

  def setup_players
    print "請輸入 Player 1 的名字: "
    name1 = $stdin.gets.chomp
    print "請輸入 Player 2 的名字: "
    name2 = $stdin.gets.chomp
    [Player.new(name1, 'X'), Player.new(name2, 'O')]
  end
end
