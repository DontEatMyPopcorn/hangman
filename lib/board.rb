# frozen_string_literal: true

LOCATION_DROP = 0
LOCATION_EYES = 11
LOCATION_FEET = 2
LOCATION_LEGS = 4
LOCATION_HANDS = 6
LOCATION_ARMS = 8
LOCATION_HEAD_ARRAY = [10, 11, 12, 14].freeze
LOCATION_ROPE = 15
LOCATION_POLE_ARRAY = [17, 16, 13, 9, 7, 5, 3, 2, 1].freeze

HANGMAN_DROP = '/    \\'
HANGMAN_EYES_ALIVE = 'OO'
HANGMAN_EYES_KILL = 'XX'
HANGMAN_FEET = '()()'
HANGMAN_LEGS = '()()'
HANGMAN_HANDS = '()  ()'
HANGMAN_ARMS = '()  ()'
HANGMAN_HEAD_ARRAY = ['|', '__', '|', '__'].freeze
HANGMAN_ROPE = '|'
HANGMAN_POLE_ARRAY = ['____', '|', '|', '|', '|', '|', '____|_', '____', '__'].freeze
# ||=======================================||
# ||      A B C D E F G      ||      HHHH  ||
# ||       H I J K L M       ||   EEF    G ||
# ||      N O P Q R S T      ||  ABBC    D ||
# ||       U V W X Y Z       || 888888   9 ||
# ||                         || 666666   7 ||
# ||                         ||  4444    5 ||
# || _ _ C _ E _ _ _ _ _ _ _ ||11222233333 ||
# ||     *                   || 000000     ||
# ||=======================================||

# The board represents the state of the answer, letters, and hangman.
class Board
  attr_accessor :options, :secret_word, :revealed_word, :reveal_pointer, :static_secret_word

  def initialize(secret_word)
    @secret_word = secret_word.chars
    puts 'SECRET WORD:'
    puts @secret_word
    @static_secret_word = secret_word
    initialize_secret_word
    puts 'beep boop intialized Board.'
    @options = ('A'..'Z').to_a
    @hangman = Array.new(18)
    initialize_hangman
    show_board
  end

  def initialize_secret_word
    @revealed_word = Array.new(@static_secret_word.length, '_')
    loop do
      break if @revealed_word.length == 13

      @revealed_word.push(' ')
    end
    @reveal_pointer = Array.new(@static_secret_word.length, ' ')
    loop do
      break if @reveal_pointer.length == 13

      @reveal_pointer.push(' ')
    end
  end

  def show_board
    puts '||=======================================||'
    puts "||      #{@options[0]} #{@options[1]} #{@options[2]} #{@options[3]} #{@options[4]} #{@options[5]} #{@options[6]}      ||      #{@hangman[17]}  ||"
    puts "||       #{@options[7]} #{@options[8]} #{@options[9]} #{@options[10]} #{@options[11]} #{@options[12]}       ||   #{@hangman[14]}#{@hangman[15]}    #{@hangman[16]} ||"
    puts "||      #{@options[13]} #{@options[14]} #{@options[15]} #{@options[16]} #{@options[17]} #{@options[18]} #{@options[19]}      ||  #{@hangman[10]}#{@hangman[11]}#{@hangman[12]}    #{@hangman[13]} ||"
    puts "||       #{@options[20]} #{@options[21]} #{@options[22]} #{@options[23]} #{@options[24]} #{@options[25]}       || #{@hangman[8]}   #{@hangman[9]} ||"
    puts "||                         || #{@hangman[6]}   #{@hangman[7]} ||"
    puts "||                         ||  #{@hangman[4]}    #{@hangman[5]} ||"
    puts "|| #{@revealed_word[0]} #{@revealed_word[1]} #{@revealed_word[2]} #{@revealed_word[3]} #{@revealed_word[4]} #{@revealed_word[5]} #{@revealed_word[6]} #{@revealed_word[7]} #{@revealed_word[8]} #{@revealed_word[9]} #{@revealed_word[10]} #{@revealed_word[11]} ||#{@hangman[1]}#{@hangman[2]}#{@hangman[3]}||"
    puts "|| #{@reveal_pointer[0]} #{@reveal_pointer[1]} #{@reveal_pointer[2]} #{@reveal_pointer[3]} #{@reveal_pointer[4]} #{@reveal_pointer[5]} #{@reveal_pointer[6]} #{@reveal_pointer[7]} #{@reveal_pointer[8]} #{@reveal_pointer[9]} #{@reveal_pointer[10]} #{@reveal_pointer[11]} || #{@hangman[0]}     ||"
    puts '||                         ||            ||'
    puts '||=======================================||'
  end

  def show_kill_board
    puts '||=======================================||'
    puts "||      #{@options[0]} #{@options[1]} #{@options[2]} #{@options[3]} #{@options[4]} #{@options[5]} #{@options[6]}      ||      ____  ||"
    puts "||       #{@options[7]} #{@options[8]} #{@options[9]} #{@options[10]} #{@options[11]} #{@options[12]}       ||     |    | ||"
    puts "||      #{@options[13]} #{@options[14]} #{@options[15]} #{@options[16]} #{@options[17]} #{@options[18]} #{@options[19]}      ||   __|    | ||"
    puts "||       #{@options[20]} #{@options[21]} #{@options[22]} #{@options[23]} #{@options[24]} #{@options[25]}       ||  |xx|    | ||"
    puts '||                         || ()  ()   | ||'
    puts '||                         || ()  ()   | ||'
    puts "|| #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} #{@revealed_word[0]} ||__()()____|_||"
    puts "|| #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} #{@reveal_pointer[0]} || /()()\\     ||"
    puts '||                         ||            ||'
    puts '||=======================================||'
  end

  def update_board(step)
    case step
    when 1
      show_pole
    when 2
      show_rope
    when 3
      show_head
    when 4
      show_arms
    when 5
      show_hands
    when 6
      show_legs
    when 7
      show_feet
    when 8
      show_kill
    end
  end

  private

  def show_pole
    puts 'step 1'
    puts 'show pole'
    @hangman.each_with_index do |_value, key|
      @hangman[key] = HANGMAN_POLE_ARRAY[LOCATION_POLE_ARRAY.index(key)] if LOCATION_POLE_ARRAY.include?(key)
    end
    show_board
  end

  def show_rope
    puts 'step 2'
    puts 'show rope'
    @hangman[LOCATION_ROPE] = HANGMAN_ROPE
    show_board
  end

  def show_head
    puts 'step 3'
    puts 'show head'
    @hangman.each_with_index do |_value, key|
      @hangman[key] = HANGMAN_HEAD_ARRAY[LOCATION_HEAD_ARRAY.index(key)] if LOCATION_HEAD_ARRAY.include?(key)
    end
    @hangman[LOCATION_EYES] = HANGMAN_EYES_ALIVE
    show_board
  end

  def show_arms
    puts 'step 4'
    puts 'show arms'
    @hangman[LOCATION_ARMS] = HANGMAN_ARMS
    show_board
  end

  def show_hands
    puts 'step 5'
    puts 'show hands'
    @hangman[LOCATION_HANDS] = HANGMAN_HANDS
    show_board
  end

  def show_legs
    puts 'step 6'
    puts 'show legs'
    @hangman[LOCATION_LEGS] = HANGMAN_LEGS
    show_board
  end

  def show_feet
    puts 'step 7'
    puts 'show feet'
    @hangman[LOCATION_FEET] = HANGMAN_FEET
    show_board
  end

  def show_kill
    puts 'step 8'
    puts 'show kill'
    show_kill_board

    # Replace with show_kill_board
    # @hangman[LOCATION_DROP] = HANGMAN_DROP
    # @hangman[LOCATION_EYES] = HANGMAN_EYES
    # show_board
  end

  def initialize_hangman
    @hangman[0] = '      '
    @hangman[1] = '  '
    @hangman[2] = '    '
    @hangman[3] = '      '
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
