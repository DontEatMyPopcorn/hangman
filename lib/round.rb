# frozen_string_literal: true

# The round collects user input and evaluates the results.
class Round
  attr_reader :win, :lose, :fail

  def initialize(round_number, board)
    @round_number = round_number
    @board = board
    @fail = false
    input = gets.chomp.upcase
    puts "input: #{input}"
    if @board.options.include?(input)
      @board.options[@board.options.index(input)] = ' '
    else
      puts 'round fail!'
      @fail = true
    end

    @board.update_board(@round_number)
    puts "Round #{@round_number} conducted.."

    return unless @round_number == 8

    @lose = true
  end

  # to finish the game use these
  # @win = true
  # @lose = true
end
