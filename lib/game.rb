# frozen_string_literal: true

# The game coordinate the start/end of the game and interating through rounds.
class Game
  def initialize
    game_introduction
  end

  private

  def game_introduction
    # FUTURE: Load game or start new. For now, just start new.
    start_new_game
    loop do
      Round.new(@round)
      @round += 1
      break if game_over?
    end
  end

  def start_new_game
    File.open('introduction.txt') do |file|
      file.each_line do |line|
        puts line
        sleep 0.2
      end
    end
    @board = Board.new
    @round = 1
  end

  def game_over?
    return false unless @round == 4

    true
  end
end
