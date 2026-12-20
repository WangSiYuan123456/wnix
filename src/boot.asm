; 主引导扇区的代码
[org 0x7c00]

mov ax, 3
int 0x10

mov ax, 0
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7c00

; mov ax, 0xb800
; mov ds, ax
; mov byte [0], 'H'
; mov byte [2], 'e'
; mov byte [4], 'l'
; mov byte [6], 'l'
; mov byte [8], 'o'
; mov byte [10], ' '
; mov byte [12], 'W'
; mov byte [14], 'o'
; mov byte [16], 'r'
; mov byte [18], 'l'
; mov byte [20], 'd'



xchg bx, bx


mov si, booting
call print

jmp $

; 字符串打印函数
print:
    mov ah, 0x0e
.next:
    mov al, [si]
    cmp al, 0
    jz .done
    inc si
    int 0x10
    jmp .next 
.done:
    ret


booting:
    db "Booting wnix ... ...", 13, 10, 0

times 510 - ($ - $$) db 0

db 0x55, 0xaa