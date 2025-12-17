class SyntaxError
    
end

class FileError

end

class ArgumentError

end

class TypeError

end

module ErrorModule
    def determineError(line, match, issuer, lineCount, command_matched)
        if command_matched == ""
            error = line + " does not match anything (SyntaxError)"
            errorType = SyntaxError.new
        else
            if command_matched == "settings"
                error = line + " arguments do not match. Check Cow's README (ArgumentError)"
                errorType = ArgumentError.new
            end
            if command_matched == "variableAssignment"
                error = line + " arguments do not match. Check Cow's README (ArgumentError)"
                errorType = ArgumentError.new
            end
            if command_matched == "echo"
                error = "Expected string as argument. Check Cow's README (TypeError)"
                errorType = TypeError.new
            end
            if command_matched == "cd"
                error = line + " file path given is invalid. Check Cow's README (FileError)"
                errorType = FileError.new
            end
            if command_matched == "run"
                error = line + ". File either doesn't exist or the path given is invalid. Check Cow's README (FileError)"
                errorType = FileError.new
            end
        end

        if issuer != "irb"
            error = "At line #{lineCount}: " + error
            return error, errorType
        else
            return error, errorType
        end
    end
end