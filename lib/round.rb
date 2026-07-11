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

    check_for_win
  end

  private

  def retreive_user_input
    puts 'Last chance...' if @round_number == 8
    puts 'Guess a letter:'
    @input = gets.chomp.upcase
    @board.reveal_pointer.fill(' ')
    puts "\n\n\n\n\n\n\n\n\n"
  end

  def check_user_input
    puts "You chose #{@input}..."
    if @board.options.include?(@input)
      @board.options[@board.options.index(@input)] = ' '
      check_answer
    else
      puts 'You already tried that!'
      @board.update_board(@round_number)
      @fail = true
      @lose = true if @round_number == 8
    end
  end

  def check_answer
    if @board.secret_word.include?(@input)
      @board.secret_word.each_with_index do |letter, index|
        next unless letter == @input

        @board.revealed_word[index] = letter
        @board.reveal_pointer[index] = '*'
        puts 'Right!'
      end
      @board.show_board
    else
      puts 'Wrong...'
      @board.update_board(@round_number)
      @fail = true
      @lose = true if @round_number == 8
    end
  end

  def check_for_win
    return unless @board.revealed_word.join.rstrip == @board.static_secret_word

    @win = true
  end
  # to finish the game use these
  # @win = true
  # @lose = true
end
