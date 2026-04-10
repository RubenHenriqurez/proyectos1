.model small
.stack 100h

.data
    ; Vector con los 6 valores originales
    v dw 7, 8, 3, 4, 5, 6
    ; Mensajes
    msg db 'Vector resultante: $'
    espacio db ' $'

.code
start:
    mov ax, @data
    mov ds, ax

    ; Mostrar mensaje inicial
    mov dx, offset msg
    mov ah, 09h
    int 21h

    ; Llamar a SumarValor
    ; $a0 = direccion del vector = offset v
    ; $a1 = numero de elementos  = 6
    ; $a2 = valor a sumar        = 5
    mov si, offset v    ; SI = direccion inicio vector (equivale a la $a0, v)
    mov cx, 6           ; CX = numero de elementos    (equivale a li $a1, 6)
    mov bx, 5           ; BX = valor a sumar          (equivale a li $a2, 5)
    call SumarValor

    ; Imprimir el vector resultante
    mov si, offset v
    mov cx, 6

imprimir:
    mov ax, [si]        ; Cargar elemento del vector

    ; Imprimir numero de dos digitos
    mov dx, 0
    mov bl, 10
    div bl              ; AL = decena, AH = unidad
    mov ch, ah          ; Guardamos unidad en CH

    add al, 48
    mov dl, al
    mov ah, 02h
    int 21h

    add ch, 48
    mov dl, ch
    mov ah, 02h
    int 21h

    ; Imprimir espacio entre numeros
    push cx
    mov dx, offset espacio
    mov ah, 09h
    int 21h
    pop cx

    add si, 2           ; Avanzar al siguiente elemento del vector
    dec cx
    jnz imprimir

    mov ax, 4C00h
    int 21h

; --- FUNCION SumarValor ---
; SI = direccion del vector
; CX = numero de elementos
; BX = valor a sumar
SumarValor proc
    push si             ; Guardamos registros
    push cx

bucle:
    mov ax, [si]        ; Cargar elemento (equivale a lw $t2, ($t1))
    add ax, bx          ; Sumar el valor  (equivale a add $t2, $t2, $a2)
    mov [si], ax        ; Guardar resultado (equivale a sw $t2, ($t1))
    add si, 2           ; Avanzar al siguiente elemento (equivale a addi $t1,$t1,4)
    dec cx              ; Decrementar contador (equivale a addi $t0,$t0,1)
    jnz bucle           ; Si no es cero continuar (equivale a b bucle)

    pop cx              ; Restauramos registros
    pop si
    ret                 ; Equivale a jr $ra
SumarValor endp

end start