.model small
.stack 100h

.data
    mensaje db 'Resultado: $'

.code
start:
    mov ax, @data
    mov ds, ax

    mov al, 5           ; li $a0, 5
    call f1             ; jal f1

    ; Mostrar mensaje
    push ax             ; Guardamos resultado
    mov dx, offset mensaje
    mov ah, 09h
    int 21h
    pop ax              ; Recuperamos resultado

    ; Imprimir resultado (15)
    mov bl, al          ; Guardamos resultado en BL
    mov ah, 0
    mov al, bl
    mov cl, 10
    div cl              ; AL = decena, AH = unidad
    mov ch, ah          ; Guardamos unidad en CH

    add al, 48
    mov dl, al
    mov ah, 02h
    int 21h

    add ch, 48
    mov dl, ch
    mov ah, 02h
    int 21h

    mov ax, 4C00h
    int 21h

; --- FUNCION f1 ---
; Recibe valor en AL
; Si AL <= 10 calcula la suma 5+4+3+2+1
; Si AL > 10 devuelve 0
f1 proc
    cmp al, 10          ; if ($a0 <= 10)
    jg et1              ; Si es mayor salta a et1

    mov bl, al          ; $t0 = $a0 (BL = 5)
    mov cl, 0           ; $t1 = 0   (CL = acumulador)

bucle:
    cmp bl, 0           ; while ($t0 > 0)
    je fin              ; Si BL = 0 salta a fin
    add cl, bl          ; $t1 = $t1 + $t0
    sub bl, 1           ; $t0 = $t0 - 1
    jmp bucle           ; b bucle

fin:
    mov al, cl          ; return $t1 (equivale a move $v0, $t1)
    ret

et1:
    mov al, 0           ; return 0 (equivale a li $v0, 0)
    ret
f1 endp

end start