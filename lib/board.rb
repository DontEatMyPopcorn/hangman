# frozen_string_literal: true

# The board represents the state of the answer, letters, and hangman.
class Board
  def initialize
    puts 'beep boop intialized Board.'
    @options = ('a'..'z').to_a
    @hangman = Array.new(18)
    initialize_hangman
    show_board
  end

  def show_board
    puts '||=======================================||'
    puts "||      A B C D E F G      ||      #{@hangman[17]}  ||"
    puts "||       H I J K L M       ||   #{@hangman[14]}#{@hangman[15]}    #{@hangman[16]} ||"
    puts "||      N O P Q R S T      ||  #{@hangman[10]}#{@hangman[11]}#{@hangman[12]}    #{@hangman[13]} ||"
    puts "||       U V W X Y Z       || #{@hangman[8]}   #{@hangman[9]} ||"
    puts "||                         || #{@hangman[6]}   #{@hangman[7]} ||"
    puts "||                         ||  #{@hangman[4]}    #{@hangman[5]} ||"
    puts "|| _ _ C _ E _ _ _ _ _ _ _ ||#{@hangman[1]}#{@hangman[2]}#{@hangman[3]} ||"
    puts "||     *                   || #{@hangman[0]}     ||"
    puts '||=======================================||'
  end

  private

  def initialize_hangman
    @hangman[0] = '      '
    @hangman[1] = '  '
    @hangman[2] = '    '
    @hangman[3] = '     '
    @hangman[4] = '    '
    @hangman[5] = ' '
    @hangman[6] = '      '
    @hangman[7] = ' '
    @hangman[8] = '      '
    @hangman[9] = ' '
    @hangman[10] = ' '
    @hangman[11] = '  '
    @hangman[12] = ' '
    @hangman[13] = ' '
    @hangman[14] = '  '
    @hangman[15] = ' '
    @hangman[16] = ' '
    @hangman[17] = '    '
  end
end
