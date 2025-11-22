# ============================================================================
# MAKEFILE FOR SIMPLE UNIX-STYLE SHELL
# ============================================================================
#
# This Makefile automates the compilation and execution of the shell program
# 
# Makefile Syntax:
#   target: dependencies
#       command to build target
#
# Usage:
#   make          - Compiles the shell
#   make run      - Compiles and runs the shell
#   make clean    - Removes compiled files
#   make rebuild  - Cleans and recompiles
#
# ============================================================================

# Compiler to use for compilation
# g++ is the GNU C++ compiler (most common on Linux/Unix)
# cl.exe is the Microsoft C++ compiler (for Windows)
CXX = g++

# Compiler flags (options that control compilation behavior)
# -std=c++11      : Use C++11 standard (widely compatible)
# -Wall           : Enable all common warnings
# -Wextra         : Enable extra warnings
# -O2             : Optimization level 2 (good balance of speed and compile time)
# -g              : Include debugging symbols (for debugging with gdb)
CXXFLAGS = -std=c++11 -Wall -Wextra -O2 -g

# Directories
# SRCDIR          : Where source files are located
# INCDIR          : Where header files are located
# OBJDIR          : Where compiled object files will be stored
# BINDIR          : Where the final executable will be placed
SRCDIR = src
INCDIR = include
OBJDIR = obj
BINDIR = bin

# Source and object files
# SOURCES         : List of C++ source files to compile
# OBJECTS         : List of object files to create (one per source file)
SOURCES = $(SRCDIR)/shell.cpp
OBJECTS = $(OBJDIR)/shell.o

# Output executable name
# The final compiled program will be named shell (or shell.exe on Windows)
EXECUTABLE = $(BINDIR)/shell

# ============================================================================
# PHONY TARGETS (not actual files, just labels for commands)
# ============================================================================

.PHONY: all run clean rebuild help

# ============================================================================
# DEFAULT TARGET (runs when you just type "make")
# ============================================================================

# all: Compiles the shell program
all: directories $(EXECUTABLE)

# ============================================================================
# CREATE NECESSARY DIRECTORIES
# ============================================================================

# directories: Creates obj and bin directories if they don't exist
# @ symbol suppresses output of the command itself
directories:
	@mkdir -p $(OBJDIR) $(BINDIR)

# ============================================================================
# BUILD RULES
# ============================================================================

# $(EXECUTABLE): Links the object files into the final executable
# Dependencies: All object files must exist before linking
# Command: Links objects together to create the executable
$(EXECUTABLE): $(OBJECTS)
	@echo "Linking executable: $(EXECUTABLE)"
	$(CXX) $(CXXFLAGS) -o $@ $^
	@echo "Build complete! Run with: make run"

# $(OBJDIR)/%.o: Compiles each .cpp file into an object file
# $(SRCDIR)/%.cpp: The corresponding source file
# $<: Automatic variable for the first dependency (source file)
# $@: Automatic variable for the target (object file)
# Command: Compiles the source file to create an object file
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp
	@echo "Compiling: $<"
	$(CXX) $(CXXFLAGS) -I$(INCDIR) -c $< -o $@

# ============================================================================
# CONVENIENCE TARGETS
# ============================================================================

# run: Compiles and runs the shell
run: all
	@echo ""
	@echo "Running shell..."
	@echo "Type 'exit' to quit"
	@echo ""
	$(EXECUTABLE)

# clean: Removes all compiled files and directories
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean complete!"

# rebuild: Cleans everything and recompiles from scratch
rebuild: clean all
	@echo "Rebuild complete!"

# help: Displays this help message
help:
	@echo "Available targets:"
	@echo "  make          - Compile the shell"
	@echo "  make run      - Compile and run the shell"
	@echo "  make clean    - Remove compiled files"
	@echo "  make rebuild  - Clean and recompile"
	@echo "  make help     - Show this help message"

# ============================================================================
# END OF MAKEFILE
# ============================================================================
