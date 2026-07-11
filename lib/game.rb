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
  end

  def initialize_word
    loop do
      library = File.readlines('google-10000-english-no-swears.txt').map(&:chomp)
      @secret_word = library.sample.upcase
      break if @secret_word.length >= 5
    end
  end

  def conduct_game
    loop do
      @current_round = Round.new(@round, @board)
      break if game_over?

      @round += 1 if @current_round.fail == true
    end
    finish_the_game
  end

  def start_new_game
    File.open('introduction.txt') do |file|
      file.each_line do |line|
        puts line
        sleep 0.2
      end
    end
    sleep 1
    initialize_word
    @board = Board.new(@secret_word)
    @round = 1
    conduct_game
  end

  def game_over?
    return false unless @current_round.win || @current_round.lose

    true
  end

  def finish_the_game
    puts "The word was #{@board.static_secret_word}!"
    if @current_round.win
      puts 'You Win!'
    elsif @current_round.lose
      puts 'You Lose!'
    else
      puts 'Error? no win or lose?'
    end
  end
end
