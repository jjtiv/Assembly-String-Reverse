;Jonas Tividor - WO95697, Ava Chaloshteri - EZ25577,- Project 4
;This program stores an array of 10 strings and displays various actions the user can perform to these strings.
;S - Prints all the messages to the screen
;r - allows user to select to replace a single string if conditions are met
;e - encrypts the next string, either a reverse or weave instruction
;P - prints the amount of characters, letters, digits, puncuation, and special characters to the screen
;q - ends the program

;external functions!
extern printf
extern scanf
extern display
extern printStatsFunc
extern readNew
extern deconstruct
extern weave
extern reverse
extern printThis
extern time
extern rand
extern doEasterEgg

section .data
;each message to be stored. Needed 10 variables because everything was changing.
originalMsg: db "This is the original message.", 0
originalMsg1: db "This is the original message.", 0
originalMsg2: db "This is the original message.", 0
originalMsg3: db "This is the original message.", 0
originalMsg4: db "This is the original message.", 0
originalMsg5: db "This is the original message.", 0
originalMsg6: db "This is the original message.", 0
originalMsg7: db "This is the original message.", 0
originalMsg8: db "This is the original message.", 0
originalMsg9: db "This is the original message.", 0
;tracks which string was modified so the deconstructor can deallocate
changedLst:   db "0000000000", 0

;various strings and formatting
menu:        db "Encryption menu options:", 10, "s - show current messages", 10, "r - read new message", 10, "e - transform", 10, "p - print stats", 10, "q - quit program", 10, 0
selectFmt:   db "%sc", 0
errorMsg:    db 10, "Invalid option. Please select again.", 10, 0
prompt:      db "Enter option letter -> ", 0
selectStr:   db "%d", 0
selStrPrmt:  db "What string do you want to see? " , 0
readInPrmt:  db "Enter new message: ", 10, 0
readInFmt:   db "%s", 10, 0
readInQst:   db "Which string would you like to replace? ", 0
nextStr:     db "0", 0
revPrmt:     db "Enter a number to reverse at: ", 0
zCount:      db 0
EEMsg:       db "This is the easter egg.", 10, 0


section .bss
;arr is the array
arr:         resq 10
selection:   resq 1
numString:   resq 1
reversal:    resq 1
seed:        resb 1

section .text

global main
main:
push rbp
xor r8, r8
xor r10, r10

;moves each message into respective place in the array
init:
mov qword[arr+r8], originalMsg
add r8, 8
mov qword[arr+r8], originalMsg1
add r8, 8
mov qword[arr+r8], originalMsg2
add r8, 8
mov qword[arr+r8], originalMsg3
add r8, 8
mov qword[arr+r8], originalMsg4
add r8, 8
mov qword[arr+r8], originalMsg5
add r8, 8
mov qword[arr+r8], originalMsg6
add r8, 8
mov qword[arr+r8], originalMsg7
add r8, 8
mov qword[arr+r8], originalMsg8
add r8, 8
mov qword[arr+r8], originalMsg9
add r8, 8
xor r8, r8

;starts the menu display
menuDisplay:
mov rdi, menu
xor rax, rax
call printf

mov rdi, prompt
xor rax, rax
call printf

;user selection
mov rdi, selectFmt
mov rsi, selection
mov rax, 0
call scanf

;checks which letter the user selected
verify:
xor r8, r8
mov r8, [selection]
cmp r8, "s"
je show
cmp r8, "S"
je show

cmp r8, "r"
je read
cmp r8, "R"
je read

cmp r8, "e"
je transform
cmp r8, "E"
je transform

cmp r8, "p"
je printStats
cmp r8, "P"
je printStats

cmp r8, "q"
je exit
cmp r8, "Q"
je exit

cmp r8, "z"
je easterEgg
cmp r8, "Z"
je easterEgg

;flows into error if nothing matches and repromts
error:
mov rdi, errorMsg
xor rax, rax
call printf
jmp menuDisplay

;clears zCount which is the easter egg, and just calls display in the C file
show:
xor r8, r8
mov [zCount], r8
mov rdi, arr
xor rax, rax
call display
jmp menuDisplay

;passes both selection and arr into C file to allow for direct access
read:
xor r8, r8
mov [zCount], r8
mov rdi, readInQst
xor rax, rax
call printf

mov rdi, selectStr
mov rsi, numString
mov rax, 0
call scanf

mov rdi, arr
mov rsi, [numString]
xor rdx, rdx
mov rdx, changedLst
xor rax, rax
call readNew
jmp menuDisplay

;first creates a random number and checks whether it is greater or less than 150
transform:
xor r8, r8
mov [zCount], r8
mov rax, 228
mov rdi, 0
syscall
add rax, [seed]
mov [seed], rax

mov rax, 318
mov rdi, seed
mov rsi, 4
mov rdx, 0
syscall

;150 is a random number chosen. I think my logic is off so I was getting a range from like 100-200.
xor r9, r9
movzx r9, byte[seed]
cmp r9, 150
jge weaveRun
jmp reverseRun

;is a C function
weaveRun:
mov rdi, arr
movzx rsi, byte[nextStr]
sub rsi, 48
call weave
jmp contTransform

;is a NASM function
reverseRun:
xor rdi, rdi
mov rdi, revPrmt
call printThis

mov rdi, selectStr
mov rsi, reversal
mov rax, 0
call scanf

xor r10, r10
movzx r10, byte[nextStr]
sub r10, 48
imul r10, 8
mov rdi, [arr + r10]
movzx rsi, byte[reversal]
call reverse

;Updates the next string to be modified
contTransform:
xor r10, r10
movzx r10, byte[nextStr]
add r10, 1
mov [nextStr], r10

;Checks if a reset is needed so the strings loop
cmp r10, 58
je reset
jmp rerun

;resets flag variables
reset:
xor r10, r10
mov r10, 48
mov [nextStr], r10
rerun:
jmp menuDisplay

;Pretty much ripped from show, displays the stats from a C file
printStats:
xor r8, r8
mov [zCount], r8
mov rdi, selStrPrmt
xor rax, rax
call printf

mov rdi, selectStr
mov rsi, numString
mov rax, 0
call scanf

mov rdi, arr
mov rsi, [numString]
xor rax, rax
call printStatsFunc
jmp menuDisplay

;Verifies the easteregg
easterEgg:
xor r8, r8
movzx r8, byte[zCount]
add r8, 1
mov [zCount], r8
cmp r8, 4
je EEPrint
jmp error

;Prints the easter egg
EEPrint:
xor r8, r8
mov [zCount], r8
;mov rdi, EEMsg
;xor rax, rax
call doEasterEgg
jmp menuDisplay

;ends the program after deallocating dynamic memory
exit:
xor rsi, rsi
mov rdi, arr
mov rsi, changedLst
call deconstruct

pop rbp
mov rax, 0
ret
