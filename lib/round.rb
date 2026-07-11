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

  def retreive_user_input
    @input = gets.chomp.upcase
    puts "input: #{@input}"
  end

  def check_user_input
    if @board.options.include?(@input)
      @board.options[@board.options.index(@input)] = ' '
      @board.show_board
    else
      puts 'round fail!'
      @board.update_board(@round_number)
      @fail = true
    end
  end
  # to finish the game use these
  # @win = true
  # @lose = true
end
