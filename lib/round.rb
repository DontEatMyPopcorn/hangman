# frozen_string_literal: true

# The round collects user input and evaluates the results.
class Round
  attr_reader :win, :lose, :fail

  def initialize(round_number, board)
    @round_number = round_number
    @board = board
    @fail = false
    retreive_user_input

    check_user_input

    puts "Round #{@round_number} conducted.."

    return unless @round_number == 8

    @lose = true
  end

  private

  def retreive_user_input
    @input = gets.chomp.upcase
    puts "input: #{@input}"
  end

  def check_user_input
    if @board.options.include?(@input)
      @board.options[@board.options.index(@input)] = ' '
      check_answer
    else
      puts 'you already tried that!'
      puts 'round fail!'
      @board.update_board(@round_number)
      @fail = true
    end
  end

  def check_answer
    puts "i can't check your answer yet."
    # success:
    @board.show_board
    # or fail:
    # puts 'you already tried that!'
    # puts 'round fail!'
    # @board.update_board(@round_number)
    # @fail = true
  end
  # to finish the game use these
  # @win = true
  # @lose = true
end
