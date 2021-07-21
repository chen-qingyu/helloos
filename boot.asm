    org 0x7c00

start:
    mov ax, cs
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00

    ; clear screen
    mov ax, 0x0600
    int 0x10

    ; set focus
    mov ax, 0x0200
    mov bx, 0x0000
    mov dx, 0x0000

    ; display
    mov ax, 0x1301
    mov bx, 0x000f
    mov cx, strlen ; string length
    mov dx, ds
    mov es, dx
    mov dx, 0x0000
    mov bp, StartBootMessage
    int 0x10

    ; reset floppy
    xor ah, ah
    xor dl, dl
    int 0x13

    hlt

StartBootMessage:
    string db "Start boot HelloOS."
    strlen equ ($-string)

    times 510 - ($ - $$) db 0x00
    db 0x55
    db 0xaa
