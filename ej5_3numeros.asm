section .data
  numero1: db -10
  numero2: dw -9
  numero3: dd -120
  msgPos: db "Son todos positivos", 10, 0
  largoPos EQU $ - msgPos 
  msgNeg: db "Son todos negativos", 10, 0 
  largoNeg EQU $ - msgNeg
  msgPosNeg: db "Hay positivos y negativos", 10, 0 
  largoPosNeg EQU $ - msgPosNeg
                               
global _start
section .text

  _start:                

    ; En las etiquetas numero1, numero2 y numero3 se encuentran los tres numeros a comparar

    call tresNumeros

    ; Exit
    mov rax, 1     ; funcion 1 
    mov rbx, 0     ; codigo    
    int 0x80                   

tresNumeros:
  ; COMPLETAR
mov bl, [numero1]         ; 8 bits signed en BL (no sobrescribe AL para numero2)
mov al, [numero2]         ; bajo 8 bits en AL
mov ah, [numero2 + 1]     ; alto 8 bits en AH (AX = 16 bits signed)
mov edx, [numero3]        ; 32 bits signed en EDX (OK)
mov eax, 0                ; contador negativos
mov ebp, 0                ; contador positivos (reemplaza esp)

.numero1:
	cmp bl, 0
	jl .negativo1
	inc ebp
	jmp .numero2

.numero2:
	cmp ax, 0
	jl .negativo2
	inc ebp
	jmp .numero3

.numero3:
	cmp edx, 0
	jl .negativo3
	inc ebp
	jmp .tipo
.negativo1:
  inc eax
  jmp .numero2
  
.negativo2:
  inc eax
  jmp .numero3
	
.negativo3:
  inc eax
  jmp .tipo
  
.tipo:
	cmp ebp, 3
	je .positivo
	cmp eax, 3
	je .negativo
	jmp .ambos
.positivo:
    mov eax, 4        ; syscall write
    mov ebx, 1        ; stdout
    mov ecx, msgPos   ; mensaje
    mov edx, largoPos ; longitud
    int 0x80
    jmp fin
.negativo:
	mov eax, 4
	mov ebx, 1
	mov ecx, msgNeg
	mov edx, largoNeg
	int 0x80
	jmp fin

.ambos:
    mov eax, 4
    mov ebx, 1
    mov ecx, msgPosNeg
    mov edx, largoPosNeg
    int 0x80
    jmp fin

fin:
  ret
