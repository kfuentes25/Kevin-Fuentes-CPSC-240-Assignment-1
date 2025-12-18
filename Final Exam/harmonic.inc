; Author Information:
; Name: Kevin Fuentes
; CWID: 885809459
; Section: CPSC 240-13
; Email: kevinfuentes0015@csu.fullerton.edu

%macro harmonic_sum 3
    mov r15, %1        ; rdi = pointer to the array
    mov r14, %2        ; rsi = size of the array 
    xor r13, r13        ; rax = index counter
    xorpd xmm15, xmm15  ; xmm15 = 0.0 (to hold the sum)
    mov rbx, 1
    cvtsi2sd xmm11, rbx
    harmonic_loop: 
        ;block to check if we reached the end of the array.
        cmp r13, r14
        jge harmonic_end
        ;end block
        ;block to compute the harmonic sum
        movsd xmm13, xmm11 ; load 1.0 into xmm13
        movsd xmm14, [r15 + r13*8]
        divsd xmm13, xmm14
        addsd xmm13, xmm13
        inc r13
        jmp harmonic_loop
        ;end block
    harmonic_end:
    movsd %3, xmm15
%endmacro