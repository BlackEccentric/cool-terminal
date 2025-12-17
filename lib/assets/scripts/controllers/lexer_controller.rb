#Imports
require_relative './parser_controller.rb'
require_relative '../modules/error_module.rb'

include ErrorModule

#variable
$settings_prefixes = ["background"]
$settings_background_input = ["random", "black", "blue"]
$console_commands = ["exit", "clear", "settings"]
$cow_built_in_commands = ["echo", "cd"]
$variable_commands = ["length"]
$math_operations = ["+=", "-=", "+", "-"]
$variable_hash = {}

#functions

def createTokens(line, isFile, lineCount)
    match = false
    command_matched = ""

    $console_commands.each_with_index do |val, index|
        if line.include? val
            command_matched = val
            success, message = console(val, line)

            if success
                match = true
            else
                match = false
            end
        end
    end

    $variable_hash.each_with_index do |val, index|
        if line.include? val[0]
            if match
                return false, nil
            end
            command_matched = "variableAssignment"
            count = 0
            command = nil
            $variable_commands.each do |v|
                if line.include? v 
                    count += 1
                    command = v
                end
            end

            if count < 2 && command != nil # if there is only 1 command
                if line.include? "."
                    seperated_array, count = separateLine(line)
                    comparision = seperated_array[1].delete(' ')
                    
                    if comparision == "length"
                        match = true
                        return true, val[1].length
                    end
                end
            end
        end
    end

    $cow_built_in_commands.each_with_index do |val, index|
        if line.include? val
            seperated_array, count = separateLine(line)

            if seperated_array[0] == val
                command_matched = val
                success, message = built_in_commands(line, seperated_array, val, count)

                if success
                    showMessage(message)
                    match = true
                end
            end
        end
    end

    $math_operations.each_with_index do |operation, index|
        seperated_line, count = separateLine(line)

        if seperated_line[1] == operation
            if operation == "+="
                if $variable_hash["#{seperated_line[0]}"]
                    if $variable_hash["#{seperated_line[0]}"].value.numeric? && seperated_line[2].numeric?
                        $variable_hash["#{seperated_line[0]}"].value = $variable_hash["#{seperated_line[0]}"].value.to_i + seperated_line[2].to_i
                        showMessage($variable_hash["#{seperated_line[0]}"].value)
                        match = true
                    end
                end
            end
            if operation == "-="
                if $variable_hash["#{seperated_line[0]}"]
                    if $variable_hash["#{seperated_line[0]}"].value.numeric? && seperated_line[2].numeric?
                        $variable_hash["#{seperated_line[0]}"].value = $variable_hash["#{seperated_line[0]}"].value.to_i - seperated_line[2].to_i
                        showMessage($variable_hash["#{seperated_line[0]}"].value)
                        match = true
                    end
                end
            end
            if operation == "+"
                if $variable_hash["#{seperated_line[0]}"]
                    if $variable_hash["#{seperated_line[0]}"].value.numeric? && seperated_line[2].numeric?
                        showMessage(seperated_line[0].to_i + seperated_line[2].to_i)
                        match = true
                    end
                else
                    if seperated_line[0].numeric? && seperated_line[2].numeric?
                        showMessage(seperated_line[0].to_i + seperated_line[2].to_i)
                        match = true
                    end
                end
            end
            if operation == "-"
                if $variable_hash["#{seperated_line[0]}"]
                    if $variable_hash["#{seperated_line[0]}"].numeric? && seperated_line[2].numeric?
                        showMessage(seperated_line[0].to_i - seperated_line[2].to_i)
                        match = true
                    end
                else
                    if seperated_line[0].numeric? && seperated_line[2].numeric?
                        showMessage(seperated_line[0].to_i - seperated_line[2].to_i)
                        match = true
                    end
                end
            end
        end
    end

    if match == false
        vsuccess, vmessage = variableAssignment(line)
    end

    if vsuccess
        match = true
        showMessage(vmessage)
    end

    if isFile == "irb"
        rsuccess, rmessage = runProgram(line)

        if rsuccess
            match = true
        end      
    end

    if match == false
        error, errorType = determineError(line, match, isFile, lineCount, command_matched)
        return false, error
    else
        return true, nil
    end  
end