# frozen_string_literal: true

# The round collects user input and evaluates the results.
class Round
  attr_reader :win, :lose

  def initialize(round_number)
    @round_number = round_number
    puts "Round #{@round_number} conducted.."
    return unless @round_number == 3

    @win = true
  end

  # to finish the game use these
  # @win = true
  # @lose = true
end
