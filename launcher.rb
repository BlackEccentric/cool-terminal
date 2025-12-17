#Imports
require 'ruby2d'
require_relative './lib/assets/scripts/controllers/lexer_controller.rb'

#variables
$last_y = 0
$input_x = 0
mouse_input = false
$selection_square = nil
$isSelection = false
$istyping = false
$backspaced = false
$istyping2 = false
$isShifting = false 
$background_random = false
$isCaps = false
$asking_for_input = true
tick = 0
isBlink = false

# Offsets
$input_text_offset = 50
$text_offset = 5

#text variables
$new_text = ""
$global_new_text_object = nil
$ask_for_input_text = nil
$lines = 1
$text_array = []
$shift_text_hash = {"1" => "!", "2" => "@", "3" => "#", "4" => "$", "5" => "%", "6" => "^", "7" => "&", "8" => "*", "9" => "(", "0" => ")", "[" => "{", "]" => "}", "/" => "?", "," => "<", "." => ">", ";" => ":", "=" => "+"}
$caps_text_hash = {"q" => "Q", "w" => "W", "e" => "E", "r" => "R", "t" => "T", "y" => "Y", "u" => "U", "i" => "I", "o" => "O", "p" => "P", "a" => "A", "s" => "S", "d" => "D", "f" => "F", "g" => "G", "h" => "H", "j" => "J", "k" => "K", "l" => "L", "z" => "Z", "x" => "X", "c" => "C", "v" => "V",  "b" => "B", "n" => "N", "m" => "M"}

#settings
$default_text_sizes = 15

# set window attr
set title: "Cow - Terminal"
set width: 1000
set height: 600

#functions
def create_new_input()
    input_text = Text.new(
        "Input >",
        x: 5,
        y: $last_y + 30,
        color: 'green',
        size: 15,
        font: 'lib/assets/fonts/terminalfonttest1.ttf'
    )

    $last_y = input_text.y
    $input_x = input_text.x
    $ask_for_input_text = input_text
end

def showError(error)
    error_text = Text.new(
        error,
        x: 5,
        y: $last_y + 15,
        color: 'red',
        size: 15,
        font: 'lib/assets/fonts/terminalfonttest1.ttf'
    )

    $last_y = error_text.y
end

def showMessage(message)
    message_text = Text.new(
        message.to_s,
        x: 5,
        y: $last_y + 15,
        color: 'green',
        size: 15,
        font: 'lib/assets/fonts/terminalfonttest1.ttf'
    )

    $last_y = message_text.y
end

def clearAll
    clear()

    activation()
end

def user_type(event)
    if event.key != "space" && event.key != "backspace" && event.key != "return" && $selection_square != nil
        #create required variables

        #create new text
        if $new_text == ""
            new_text_object = Text.new(
                event.key,
                x: $input_x + $input_text_offset,
                y: $last_y + 1,
                size: $default_text_sizes,
                font: 'lib/assets/fonts/terminalfonttest1.ttf',
                color: 'green'
            )
            if $isShifting == false
                if $isCaps == false
                    $new_text = "#{$new_text}" + "#{event.key}"
                end
            else
                if $shift_text_hash[event.key] != nil
                   $new_text = "#{$new_text}" + $shift_text_hash[event.key] 
                else
                    $new_text = "#{$new_text}" + "#{event.key}"
                end
            end

            if $isCaps
                if $caps_text_hash[event.key] != nil
                    $new_text = $caps_text_hash[event.key]
                else
                    $new_text = "#{event.key}"
                end
            end
            $global_new_text_object = new_text_object
        elsif $new_text != ""

            if $isShifting == false
                if $isCaps == false
                    $new_text = "#{$new_text}" + "#{event.key}"
                end
            else
                if $shift_text_hash[event.key] != nil
                   $new_text = "#{$new_text}" + $shift_text_hash[event.key] 
                else
                    $new_text = "#{$new_text}" + "#{event.key}"
                end
            end

            if $isCaps
                if $caps_text_hash[event.key] != nil
                    $new_text = $new_text + $caps_text_hash[event.key]
                else
                    $new_text = $new_text + "#{event.key}"
                end
            end

            $global_new_text_object.text = $new_text

            $selection_square.x = $global_new_text_object.x + $global_new_text_object.width
        end
    elsif event.key == "backspace" && $global_new_text_object != nil
        $new_text.slice!(-1)

        $backspaced = true

        $global_new_text_object.text = $new_text

        $selection_square.x = $global_new_text_object.x + $global_new_text_object.width
    elsif event.key == "space" && $global_new_text_object != nil
        $new_text = $new_text + " "

        $global_new_text_object.text = $new_text

        $selection_square.x = $global_new_text_object.x + $global_new_text_object.width
    

    elsif event.key == "return" && $global_new_text_object != nil && $new_text != ""
        $asking_for_input = false

        success, message = createTokens($global_new_text_object.text, "irb", nil)

        if success
            if message != nil
                showMessage(message)
            end
        else
            showError(message)
        end

        create_new_input()

        $asking_for_input = true

        $new_text = ""

        $global_new_text_object = nil

        $selection_square.y = $ask_for_input_text.y + 3
        $selection_square.x = $ask_for_input_text.x + $input_text_offset
    elsif $global_new_text_object == nil
        new_text_object = Text.new(
            "",
            x: $input_x + $input_text_offset,
            y: $last_y + 1,
            size: $default_text_sizes,
            font: 'lib/assets/fonts/terminalfonttest1.ttf',
            color: 'green'
        )

        $global_new_text_object = new_text_object
    end
end

def activation
    #some checks
    if $selection_square != nil
        $selection_square.remove
    end
    if $ask_for_input_text != nil
        $ask_for_input_text.remove
    end
    if $global_new_text_object != nil
        $global_new_text_object.remove
    end

    #reset values
    $last_y = 0
    $input_x = 0
    mouse_input = false
    $selection_square = nil
    $global_new_text_object = nil
    $ask_for_input_text = nil

    input_text = Text.new(
        "This program is made by BlackEccentric. All Copyrights reserved @2021",
        x: 5,
        y: 5,
        color: 'green',
        size: 15,
        font: 'lib/assets/fonts/terminalfonttest1.ttf'
    )

    create_new_input()

    $selection_square = Square.new(
        y: $ask_for_input_text.y + 3,
        x: $ask_for_input_text.x + $input_text_offset,
        size: 15,
        color: 'green'
    )
end

#events
on :key_down do |event|
    # A key was pressed
    if $asking_for_input == true && event.key != "right shift" && event.key != "left shift" && event.key != "backspace" && event.key != "capslock"
        $istyping = true
        user_type(event)
    elsif event.key == "backspace"
        if $backspaced == false
            user_type(event)
            sleep(0.1)
        end
    elsif event.key == "left shift"
        $isShifting = true
    elsif event.key == "right shift"
        $isShifting = true
    elsif event.key == "capslock"
        if $isCaps == false
            $isCaps = true 
        elsif $isCaps == true
            $isCaps = false
        end
    end
end

on :key_up do |event|
    # A key was released
    $istyping = false
    if event.key == "backspace"
        $backspaced = false
    end
    if event.key == "right shift"
        $isShifting = false
    elsif event.key == "left shift"
        $isShifting = false
    end
end

on :key_held do |event|
    if event.key == "backspace" && $backspaced == true
        user_type(event)
    end
    sleep(0.08)
end

# activation
activation()

update do
    if tick % 60 == 0
        if $background_random
            set background: 'random'
        end
        if $istyping == false
            if isBlink == false
                $selection_square.remove

                isBlink = true
            else
                $selection_square.add

                isBlink = false
            end
        else
            $selection_square.add
        end
    end
    tick += 1
end

show