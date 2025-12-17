# Cow Programming Language
This is a toy programming language powered by ruby and ruby2d. This is a fun part-time project

## Setup
Download the zip file and extract it. In your terminal `cd` into the "Cow" folder. Run `bundle install` Your basically set after that. Run the built-in terminal by running `ruby launcher.rb` in your terminal.

## Syntaxes
## exit
Exits the program. No explanation required!

## clear
Clears the terminal.

## settings
#### Arguments
1. `background random`
2. `background black` - default
3. `background blue`

There are only 3 options right now. In the future you will be able to change font sizes and font color.

## moo
This is basically just print() for python.
#### Argument
The argument must be a string or a variable. Strings must be `''`.
### Example
`moo 'Hello, World!'`

## Variables
This is simple but there is only 2 datatypes right now. That is string and integer.
### Example
1. `a = 'Hi'`
2. `moo a`
### `.length`
This is a built in function. It basically tells the number of characters in a string.
#### Example
`a = 'Hi'
a.length`

Output:
1. `Successfully created variable!`
2. `2`

## run
This will only work in the terminal. This serves a sort of IDE-like function. It will go through every line of a .txt file and run it against the above. 
#### Argument
Either must be an absolute path or a shortened path from using the `cd` function.
#### Example
`run C:/Users/User/Testing/readthis.txt`

## cd
This may work in a .txt file but it'll most likely work in the terminal. This is exactly what you think it is.
#### Argument
The argument must be a path to a folder. No / in the end
#### Example
`cd C:/Users/User/Testing/readthis.txt`
and `run readthis.txt`

Allows for shortened path when running commands that involves paths.
## Simple math operations
This is exactly what it sounds like.
#### Arguments
The first "argument" should either be a variable or a number. The second MUST be a number. Variable-variable math operations are not implemented
#### Example
1. `a = 3`
2. `a -= 3`

The middle syntax MUST be a operation.
### Operations
#### +=
This math operation is for variables. It won't work with standard numbers. Example: `a += 3`. It will assign the result of the operation to the variable
#### -=
This math operation is also for variables. It also won't work with standard numbers. Example: `a -= 3`. It will assign the result of the operation to the variable
#### +
This math operation is for standard numbers and variables. Example: `3 - 3` `a + 3`. This operation will not assign anything to variables.
#### +
This math operation is for standard numbers and variables. Example: `3 - 3` `a - 3`. This operation will not assign anything to variables.

The output/results of these operations should be obvious

# Notes
Thats about it. Thank you for reading this. As I said, it's just a toy programming language. Goodluck and be on your way.

# Going to add
1. Math operations' error implementation.
2. If statements(IDE-only)
