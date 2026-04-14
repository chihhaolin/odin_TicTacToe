class Player
  attr_reader :name, :marker

  def initialize(name, marker)
    @name = name
    @marker = marker
  end

  def get_move
    print "#{@name} (#{@marker}), 請輸入位置 (1-9): "
    $stdin.gets.chomp
  end
end
