section .data
  arreglo: dw 10, 0, 39, 2, 8, 17, 51, 28, 2, 3, 20, 39, 52, 34, 12, 1
                               
global _start
section .text

  _start:                

    ; En la etiqueta arreglo se encuentran los 16 numeros a comparar.
    ; dejar el resultado en eax

    call mayor

    ; Imprimo el valor en rax
    mov rdi, rax ; paso como parametro rax como rdi
    call printHex

    ; Exit
    mov rax, 1     ; funcion 1 
    mov rbx, 0     ; codigo    
    int 0x80
; ---------------------------------------------
; 
; 
; ---------------------------------------------
mayor:
    push rbx        ; guardamos registros usados
    push rcx
    push rdx

    mov rcx, 16     ; cantidad de elementos
    mov rbx, 0      ; índice
    xor eax, eax
    mov rdi, arreglo ; puntero al inicio del arreglo
  
.ciclo:
	
    mov dx, [rdi + rbx*2] ; cargo el elemento actual en bx (16 bits)
    cmp eax, edx           ; comparo con el mayor actual
    jge .siguiente         ; si eax >= bx, no cambio
    mov eax, edx 
    
.siguiente:
    inc rbx                ; siguiente índice
    cmp rbx, rcx
    jl .ciclo

    pop rdx
    pop rcx
    pop rbx
    ret

; ---------------------------------------------
; printHex toma como parametro un valor en rdi
; e imprime dicho valor en hexadecimal
; ---------------------------------------------

printHex:
  push rbx
  push r12
  push r13
  push r14
  push r15
  push rbp
  mov rcx, 15
  mov rbx, hexachars
  .ciclo:
    mov rax, rdi
    and rax, 0xF
    mov dl, [rbx+rax]
    mov [number+rcx], dl
    dec rcx
    shr rdi, 4
    cmp rcx, -1
    jnz .ciclo
  mov rax, 4      ; funcion 4
  mov rbx, 1      ; stdout
  mov rcx, number ; mensaje
  mov rdx, 17     ; longitud
  int 0x80
  pop rbp
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
ret

section .rodata
  hexachars: db "0123456789ABCDEF"

section .data
  number:    db "0000000000000000",10
