# Simple UNIX-Style Shell in C++

A beginner-friendly implementation of a UNIX-style shell written in C++. This project is designed to teach the fundamentals of shell programming, system command execution, and user interaction in C++.

## Overview

This shell provides a simple interactive command-line interface that allows users to execute system commands, much like bash or zsh. It's designed with extensive comments and documentation to help beginners understand how shells work.

## Features

### Core Features
- **Interactive Command Loop**: Runs continuously until user types "exit"
- **Whitespace Trimming**: Automatically removes leading/trailing whitespace from commands
- **Case-Insensitive Commands**: "exit", "EXIT", and "Exit" all work the same way
- **Empty Line Handling**: Pressing Enter with no command does nothing (no error)
- **System Command Pass-Through**: Executes any system command via `system()`
- **Help System**: Built-in help command to display available features

### Supported Commands

The shell supports any command available on your system, including:
- `ls` - List files and directories
- `pwd` - Print working directory
- `cat` - Display file contents
- `echo` - Print text
- `cd` - Change directory (on Unix-like systems)
- `mkdir` - Create directories
- `rm` - Remove files
- `grep` - Search in files
- `help` - Display help information
- `exit` - Exit the shell

And any other command installed on your system!

## Project Structure

```
UNIX PROJECT/
├── src/
│   └── shell.cpp          # Main shell implementation (2400+ lines with comments)
├── include/               # Directory for header files (if needed for expansion)
├── Makefile              # Build automation
└── README.md             # This file
```

## Code Architecture

### Main Components

1. **Utility Functions**
   - `trimWhitespace()` - Removes leading/trailing spaces
   - `toLower()` - Converts strings to lowercase
   - `isEmptyCommand()` - Checks if command is empty
   - `isExitCommand()` - Checks if user typed "exit"
   - `isHelpCommand()` - Checks if user typed "help"

2. **Display Functions**
   - `displayWelcomeMessage()` - Shows startup banner
   - `displayHelpMessage()` - Shows available commands
   - `displayGoodbyeMessage()` - Shows exit message
   - `displayDebugInfo()` - Shows debug information (optional)

3. **Core Functions**
   - `executeCommand()` - Executes the command using `system()`
   - `main()` - Main program loop

### Key Design Principles

- **No Classes**: Uses simple functions for easy understanding
- **No Threads**: Single-threaded for simplicity
- **Simple Parsing**: No complex argument parsing, just passes to system
- **Extensive Comments**: Every section is documented
- **Beginner-Friendly**: Clear variable names and straightforward logic

## How It Works

### The Main Loop

```
1. Display welcome message
2. Loop:
   - Display prompt ("> ")
   - Read user input
   - Check if it's "exit"
   - If not exit, execute the command
   - Repeat
3. Display goodbye message
```

### Command Execution Flow

```
executeCommand() is called with user input
│
├─ Trim whitespace from command
├─ Check if command is empty → do nothing if true
├─ Check if command is "help" → display help if true
│
└─ Call system(trimmedCommand.c_str())
   │
   └─ OS shell executes the command
      └─ Output displayed directly to console
```

## Compilation

### Requirements
- C++ compiler (g++, clang++, or MSVC)
- Make utility (or manual compilation)
- C++11 standard library

### Using Make

On Linux/Mac/Unix or Windows with Make/Git Bash:

```bash
# Compile the shell
make

# Compile and run the shell
make run

# Clean compiled files
make clean

# Rebuild from scratch
make rebuild

# Show help
make help
```

### Manual Compilation

If you don't have Make installed:

```bash
# On Linux/Mac/Unix with g++
g++ -std=c++11 -Wall -Wextra -O2 -g -o shell src/shell.cpp

# On Windows with MSVC
cl /std:c++latest /W4 /O2 /Zi src/shell.cpp

# Then run
./shell
```

## Usage Examples

### Starting the Shell

```
$ make run
Running shell...
Type 'exit' to quit

========================================
  Simple UNIX-Style Shell in C++
========================================

Welcome to the shell! Type 'help' for commands.
Type 'exit' to quit.

>
```

### Example Commands

```
> ls
file1.txt
file2.cpp
directory1

> pwd
/home/user/projects

> echo Hello from the shell!
Hello from the shell!

> cat file.txt
Content of file.txt appears here

> help
========================================
           HELP INFORMATION
========================================

Available Commands:
  exit     - Exit the shell
  help     - Display this help message
  pwd      - Print working directory
  ls       - List files and directories
  echo     - Print text to console
  cat      - Display file contents

> exit
========================================
         Thank you for using
       Simple UNIX-Style Shell!
========================================
```

## Understanding the Code

### String Trimming Example

```cpp
// Input: "   ls -la   "
// After trimming: "ls -la"

// The function:
// 1. Finds first non-space character (index 3)
// 2. Finds last non-space character (index 10)
// 3. Extracts substring between them
// 4. Returns trimmed result
```

### Command Execution Example

```cpp
// User types: "ls -la"
// 1. Shell reads input
// 2. Checks if it's exit → No
// 3. Checks if it's help → No
// 4. Calls: system("ls -la")
// 5. OS shell executes command
// 6. Output appears on screen
// 7. Shell returns to prompt
```

### Main Loop Example

```cpp
while (true) {
    cout << "> ";              // Show prompt
    getline(cin, userInput);   // Read input
    
    if (isExitCommand(...))    // Check for exit
        break;                 // Exit loop
    
    executeCommand(userInput); // Run command
}
```

## Learning Outcomes

By studying this code, you'll learn:

1. **C++ Basics**
   - String manipulation
   - Control flow (loops, conditionals)
   - Function definition and calling
   - Input/output operations

2. **System Programming**
   - How shells work
   - System command execution
   - Process interaction with OS

3. **Code Organization**
   - Function design
   - Code documentation
   - Meaningful naming conventions
   - Separation of concerns

4. **User Interaction**
   - Interactive programs
   - Input validation
   - User feedback and prompts

## Customization Ideas

### Easy Modifications
1. Change the prompt from "> " to something else
2. Add more welcome/help text
3. Modify the colors or formatting (on systems supporting ANSI codes)

### Intermediate Enhancements
1. Add command history (store previous commands)
2. Implement built-in commands (cd, mkdir, rm, etc.)
3. Add output redirection support
4. Parse arguments more carefully

### Advanced Features
1. Command piping (|)
2. Output redirection (>, >>)
3. Environment variables
4. Script execution
5. Alias support

## Debugging

### Enable Debug Mode

To see debug messages, edit `shell.cpp` and change:

```cpp
const bool SHOW_DEBUG_INFO = false;  // Change to true
```

Then recompile:

```bash
make rebuild
make run
```

This will show messages like:
```
[DEBUG] Shell program starting
[DEBUG] Entering main command loop
[DEBUG] User input received: 'ls'
[DEBUG] Executing command: ls
```

## Troubleshooting

### Issue: "command not found"
**Cause**: The shell is passing the command to the OS, which doesn't recognize it
**Solution**: Make sure the command exists on your system

### Issue: Empty line shows error
**Cause**: In your modified version, you removed the empty check
**Solution**: The original code handles this with `isEmptyCommand()`

### Issue: Compilation fails
**Cause**: Compiler doesn't support C++11 or Make isn't installed
**Solution**: 
- Update compiler: `sudo apt-get install g++`
- Or compile manually: `g++ -std=c++11 -o shell src/shell.cpp`

### Issue: "help" command doesn't work
**Cause**: You modified `isHelpCommand()` and broke it
**Solution**: Restore the original function from the source file

## System Compatibility

### Linux/Unix/Mac
- ✅ Full support
- Command: `make run`
- All shell commands should work

### Windows
- ✅ Works with compatible commands
- Use Windows commands instead of Unix commands
- Example: `dir` instead of `ls`
- Command: `make run` (if Make installed) or `shell.exe`

### Windows 10/11 (with WSL)
- ✅ Full support with all Unix commands
- WSL (Windows Subsystem for Linux) provides full bash compatibility

## Performance

- **Startup Time**: < 100ms
- **Command Execution**: Depends on the command itself
- **Memory Usage**: Very minimal (~1MB at runtime)
- **CPU Usage**: Minimal when idle, scales with command

## Limitations

- No job control (backgrounding with &)
- No signal handling (Ctrl+C doesn't interrupt commands cleanly)
- No environment variable expansion
- No wildcard expansion (handled by OS shell instead)
- No command aliasing
- No script support

These are intentional simplifications to keep the shell beginner-friendly.

## Further Reading

### Related Topics
- Bash shell source code
- POSIX shell standards
- System calls (fork, exec, wait)
- Process management
- File I/O operations

### Books
- "Advanced Programming in the UNIX Environment"
- "The Linux Programming Interface"
- "C++ Primer"

## License

This educational project is provided as-is for learning purposes. Feel free to modify, extend, and redistribute as needed for educational use.

## Author

Shell Development Team - November 2025

## Contact & Support

For questions or improvements, consider:
1. Reviewing the extensive comments in the source code
2. Modifying the functions to understand how they work
3. Adding new features to extend functionality
4. Sharing your improvements with others

---

**Happy Learning!** 🚀

This shell is designed to be a stepping stone toward understanding real shells like bash, zsh, and others. Use it as a learning tool and don't hesitate to modify and experiment with the code!
