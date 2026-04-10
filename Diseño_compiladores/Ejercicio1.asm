.model small
.stack 100h

.data
    mensaje db 'Resultado: $'

.code
start:
    mov ax, @data
    mov ds, ax

    mov al, 5           ; AL = 5
    call funcion        ; resultado en AL = 15

    ; Guardamos resultado en BL
    mov bl, al          ; BL = 15

    ; Mostrar mensaje "Resultado: "
    mov dx, offset mensaje
    mov ah, 09h
    int 21h

    ; Imprimir decena manualmente
    ; 15 / 10 = 1 decena
    mov dl, '0'         ; DL = caracter '0' = 48
    add dl, 1           ; DL = '1'  (la decena de 15 es 1)
    mov ah, 02h
    int 21h

    ; Imprimir unidad manualmente
    ; 15 mod 10 = 5 unidad
    mov dl, '0'         ; DL = caracter '0' = 48
    add dl, 5           ; DL = '5'  (la unidad de 15 es 5)
    mov ah, 02h
    int 21h

    mov ax, 4C00h
    int 21h

funcion proc
    cmp al, 10
    jg et1
    add al, 10          ; 5 + 10 = 15
    ret
et1:
    add al, 8
    ret
funcion endp

end start