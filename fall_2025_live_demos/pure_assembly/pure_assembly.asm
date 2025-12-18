; Program Name: "". This program demonstrates.  Copyright (C) 2025  Dianella Sy

; This program is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License  
; version 3 as published by the Free Software Foundation.                                                                    
; This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied         
; warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.      
; A copy of the GNU General Public License v3 is available here: <https://www.gnu.org/licenses/>.

; Author Information:
; Name:
; CWID:
; Section: CPSC 240-#
; Email: @csu.fullerton.edu

; Program Information:
; Name:
; Languages:
; Start Date:
; Completion Date:

; Program's Purpose:
; The "" will teach.

; Project Information:
; Files: 
; Developing Computer: 
; Status:

; Translator Information:
; Linux:


; Declaration Section
global _start
extern multiply
extern stringtof

; segment .data is where initalized data is declared
segment .data

; Define standard constants
LF           equ 10 ; line feed
NULL         equ 0  ; end of string
EXIT_SUCCESS equ 0  ; success code
STDIN        equ 0  ; standard input
STDOUT       equ 1  ; standard output
SYS_read     equ 0  ; read
SYS_write    equ 1  ; write
SYS_exit     equ 60 ; terminate

hello_world db "Hello World!", 10, 0
msg1 db "Please enter the first float number: ", NULL
msg2 db "Please enter the second float number: ", NULL

; segment .bss is where uninitialized data is declared
segment .bss   

num1 resq 1
num2 resq 1


; segment .text is the code 
segment .text

_start:
push rbp
mov rbp, rsp
push rbx
push rcx
push rdx
push rdi
push rsi
push r8
push r9
push r10
push r11
push r12
push r13
push r14
push r15
pushf
; output hello_world message
mov rax, STDOUT
mov rdi, STDOUT
mov rsi, hello_world
mov rdx, 14
syscall
;end block

; output msg1 message
mov rax, STDOUT
mov rdi, STDOUT
mov rsi, msg1
mov rdx, 38
syscall
;end block

; Receive a 
mov rax, STDIN
mov rdi, STDIN
mov rsi, num1
syscall
;end block

; output msg1 message
mov rax, STDOUT
mov rdi, STDOUT
mov rsi, num1
mov rdx, 8
mov rcx, LF
syscall
;end block

; output msg2 message
mov rax, STDOUT
mov rdi, STDOUT
mov rsi, msg2
mov rdx, 39
syscall
;end block

; Receive a 
mov rax, STDIN
mov rdi, STDIN
mov rsi, num2
syscall
;end block

; output msg1 message
mov rax, STDOUT
mov rdi, STDOUT
mov rsi, num2
mov rdx, 8
mov rcx, LF
syscall
;end block

;change the num1 from string to float
mov rax, 0
mov rdi, num1
call stringtof
;end block

;change the num2 from string to float
mov rax, 0
mov rdi, num1
call stringtof
;end block

;multiply the two nums
movsd xmm0, [num1]
movsd xmm1, [num2]
call multiply
;end block

movsd xmm15, xmm0

mov rax, STDOUT
mov rdi, STDOUT
movsd [rsi], xmm15
mov rdx, 8
mov rcx, LF
syscall


;return call
mov rax, 60
mov rdi, 0
syscall
;end block

popf
pop r15
pop r14
pop r13
pop r12
pop r11
pop r10
pop r9
pop r8
pop rsi
pop rdi
pop rdx
pop rcx
pop rbx
pop rbp
ret