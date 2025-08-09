;This File is the reveres function for main.asm

extern printf
extern scanf

section .data

section .bss
counted:   resb 1

section .text
global reverse

reverse:
countText:
xor r15, r15
xor r9, r9
mov r10, rdi

;loop that counts the length of the string incase it was dynamically allocated.
loop:
movzx r9, byte[r10]
cmp r9, 0
je done
inc r10
inc r15
jmp loop

;Updates variables
done:
mov [counted], r15b
xor r15, r15
movzx r15, byte[counted]

;preps the variables for the first half reversal
firstHalfReverse:
xor r10, r10
xor r11, r11
xor r9, r9
mov r11, rdi
mov r10, r11
add r10, rsi
sub r10, 1

;loops through the string updating each letter as it goes
FHRLoop:
cmp r11, r10
jae secondHalfReverse

xor r12, r12
xor r13, r13
mov r12, [r11]
mov r13, [r10]
mov [r11], r13b
mov [r10], r12b
add r11, 1
sub r10, 1
jmp FHRLoop

;preps for second half reversal
secondHalfReverse:
xor r10, r10
xor r11, r11
xor r9, r9
mov r11, rdi
mov r10, r11
add r11, rsi
movzx r9, byte[counted]
add r10, r9
sub r10, 1

;loops through the string updating each letter as it goes
SHRLoop:
cmp r11, r10
jae FINALLY

xor r12, r12
xor r13, r13
mov r12, [r11]
mov r13, [r10]
mov [r11], r13b
mov [r10], r12b
add r11, 1
sub r10, 1
jmp SHRLoop

;I was losing my mind
FINALLY:


ret