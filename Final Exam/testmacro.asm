; Author Information:
; Name: Kevin Fuentes
; CWID: 885809459
; Section: CPSC 240-13
; Email: kevinfuentes0015@csu.fullerton.edu

global testmacro
extern printf
extern fgets
extern atof
extern stdin
extern input_array
extern outputarray

%include "harmonic.inc"
%include "data.inc"





segment .data
first db "Please enter some floating point real numbers.  Each number is separated by a newline.  Please do not enter 0.0.  After the last number  enter newline followed by control+d.", 10, 0
second db "This is your array: ", 10, 0
third db "The harmonic sum of this set of numbers has been computed to be: %lf", 10, 0
fourth db "Do you have another set of numbers to test (y or n)?", 10, 0

one dq 1.0

segment .bss
array_storage resq 64
array_size resq 1
harmonic_result resq 1



segment .text

testmacro:
backup

;print first message
mov rax, 0
mov rdi, first
call printf
;end block

; Call input_array to get user input
mov rax, 0
mov rdi, array_storage
mov rsi, 63
call input_array
;end block

;store size of array
mov [array_size], rax
;end block

;print second message
mov rax, 0
mov rdi, second
call printf
;end block

;output array 
mov rax, 0
mov rdi, array_storage
mov rsi, [array_size]
call outputarray
;end block

;compute harmonic sum
harmonic_sum rdi, rsi, xmm12
;end block

movsd [harmonic_result], xmm12

;print harmonic sum
mov rax, 0
mov rdi, third
movsd xmm0, [harmonic_result]
call printf
;end block

restore
ret
