.model small          ; Modelo de memoria pequeño (ideal para programas simples)
.stack 100h           ; Reserva espacio para la pila (stack)

.data
    ; Definimos cada línea de texto que se va a mostrar
    ; El '$' al final le indica a DOS dónde termina el texto
    linea1 db 'Ruben Henriquez', 13, 10, '$'
    ; 13, 10 = salto de línea (Enter), para que el siguiente texto aparezca abajo
    linea2 db 'Cursando la asignatura: Diseno de Compiladores', '$'

.code
start:
    ; Apuntamos el registro DS al segmento de datos (.data)
    mov ax, @data
    mov ds, ax

    ; ------- Mostrar línea 1: el nombre -------
    mov dx, offset linea1   ; DX apunta a donde está guardado linea1
    mov ah, 09h             ; Función 09h de DOS = imprimir cadena de texto
    int 21h                 ; Llamada al sistema DOS para ejecutar la función

    ; ------- Mostrar línea 2: la asignatura -------
    mov dx, offset linea2   ; DX ahora apunta a linea2
    mov ah, 09h             ; Misma función de impresión
    int 21h                 ; Ejecuta e imprime linea2

    ; ------- Cerrar el programa limpiamente -------
    mov ax, 4C00h           ; Función 4Ch de DOS = terminar programa, código 0 = éxito
    int 21h                 ; Ejecuta el cierre
end start