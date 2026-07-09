# frozen_string_literal: true

# The round collects user input and evaluates the results.
class Round
  def initialize(round_number)
    @round_number = round_number
    puts "Round #{@round_number} conducted.."
  end
end
