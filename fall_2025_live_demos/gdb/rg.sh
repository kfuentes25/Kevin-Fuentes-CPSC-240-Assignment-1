#!/bin/bash

# Author: 
# Program Name: 
# Purpose: 

echo "Assemble the X86 file gdb_practice.asm"
nasm -f elf64 -o gdb_practice.o gdb_practice.asm -gdwarf

echo "Compile the C file main.c"
gcc  -m64 -Wall -no-pie -o main.o -std=c2x -c main.c -g

echo "Link the two object files gdb_practice.o main.o to create an executable file"
gcc -m64 -no-pie -o go.out gdb_practice.o main.o -std=c2x -Wall -z noexecstack -lm -g

echo "Next ""GDB Practice"" will run"
gdb go.out