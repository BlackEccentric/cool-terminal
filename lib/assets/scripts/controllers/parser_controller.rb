#Imports
require_relative '../modules/error_module.rb'
include ErrorModule

# variables
$current_path = nil

#class
class String
    def numeric?
      Float(self) != nil rescue false
    end
end

class Variable
    @@instances = []
    attr_accessor :type, :name, :value

    def initialize(type, name, value)
        @type = type
        @name = name
        @value = value

        @@instances << self
    end

    def self.clear
        @@instances.clear
    end

    def self.all
        @@instances
    end

    def length 
        count = 0

        self.value.split("").each do |str|
            count += 1
        end

        return count
    end
end

#functions
def console(function, line)
    if function == "exit"
        close
        exit
    elsif function == "clear"
        clearAll()

        return  true, "Successfully cleared the console!"
    elsif function == "settings"
        $settings_prefixes.each_with_index do |val, index|
            puts line
            if line.include? "settings " + val
                puts line
                if val == "background"
                    puts line
                   $settings_background_input.each_with_index do |val, index|
                        if line == "settings background " + val
                            if val == "random"
                                $background_random = true

                                return true, "Successfully set background to " + val
                            else
                                set background: val

                                return true, "Successfully set background to " + val
                            end
                        end
                    end
                    
                end

            end
        end

        return false, "Invalid input for settings. Options are random and black" 
    end
end

def separateLine(line)
    line = line + " " 

    words = []
    word = ""
    count = 0
    stringCount = 0

    line.split('').each do |str|
        if str == "'"
            stringCount += 1
        end 
        if str != " " && str != "." && stringCount == 0
           word = "#{word}" + "#{str}"
        elsif stringCount == 1 && stringCount != 2
            word = "#{word}" + "#{str}"
        elsif stringCount == 2
            word = "#{word}" + "'"
            stringCount = 0
        elsif stringCount == 0
            words.push word
            count += 1
            word = ""
        end
    end
    return words, count
end

def built_in_commands(line, seperated_array, function, count)
    if function == "moo"
        if count > 2
            return false, "Argument errors: Expected 1 argument not 2"
        elsif getType(seperated_array[1]) == "string"
            new_word = seperated_array[1].delete("'")

            return true, new_word
        elsif getType(seperated_array[1]) != "string"
            puts $variable_hash
            if $variable_hash["#{seperated_array[1]}"]
                puts $variable_hash["#{seperated_array[1]}"].value
                return true, $variable_hash["#{seperated_array[1]}"].value
            end
            return false, "Argument errors: Expected argument to be string."
        end
    end
    if function == "cd"
        if count == 2
            puts seperated_array[1]
            if (File.exist?(seperated_array[1]))
                puts "exist?"
                $current_path = seperated_array[1]
                return true, "Directory successfully changed to #{$current_path}"
            else
                if seperated_array[1] == "none"
                    $current_path = nil
                    return true, "Directory successfully changed to #{$current_path}"
                end
            end
            return false, "Directory does not exist!"
        end
        return false, "Directory is entered wrong! Make sure that the path entered does not direct to a file!"
    end
end

def getType(item)
    stringcount = 0
    hasChar = false

    item.split('').each do |str|
        if str == "'"
            stringcount += 1
        end
        if stringcount == 0
            if str.to_i && hasChar == false
                return "integer"
            else
                hasChar = true
            end
        end
    end

    if stringcount == 2
        return "string"
    elsif stringcount == 1
        return false
    elsif stringcount == 3
        return false
    end
    return false
end

def variableAssignment(line)
    seperated_line, count = separateLine(line)
    variablename = nil
    variablevalue = nil
    variabletype = nil
    isvalue = false
    success = false

    puts seperated_line[1]
    if seperated_line[1] == "="
        command_matched = "variableAssignment"
        seperated_line.each_with_index do |item|
            if item != "="
                if isvalue
                    variabletype = getType(item)

                    if variabletype == false
                        return false, "Invalid value!"
                    end

                    if variabletype != "string"
                        variablevalue = item
                    else
                        new_item = item.delete("'")

                        variablevalue = new_item
                    end
                else
                    variablename = item
                end
            else
                isvalue = true
            end
        end
    end


    if variabletype != nil && variablename != nil
        success = true
        variable = Variable.new(variabletype, variablename, variablevalue)
        puts variable.value
        $variable_hash[variable.name] = variable
    end

    puts variabletype

    if success == true
        return true, "Successfully created or changed variable!"
    else
        return false, "Unsuccessful variable operation"
    end

end

def format(hash)
    output = Hash.new
    hash.each do |key, value|
        puts key
      output[key] = value
    end
    output
end

def runProgram(line)
    seperated_line, count = separateLine(line)
    if seperated_line[0] == "run" && count == 3 && seperated_line[2] == "txt"
        command_matched = "run"
        begin
            if $current_path == nil
                content = File.open("#{seperated_line[1]}.#{seperated_line[2]}", "r")
            else
                puts "#{$current_path}"
                content = File.open("#{$current_path}/#{seperated_line[1]}.#{seperated_line[2]}", "r")
            end
        rescue
           return false, "Processed but error"
        else
            count = 0

            content.each_line do |line|
                count += 1
                success, message = createTokens(line.strip, "File", count)
 
                if success
                    if message != nil
                        showMessage(message)
                    end
                else
                    showError(message)
                end
            end

            return true, "Processed"
        end
    end
    
    return false, "Invalid Input!"
end

