section .data
  arreglo: dd -10, 2, -8, -7, -1, -1, -9, -2, 4, 12
  msgPos: db "Positivo", 10, 0
  largoPos EQU $ - msgPos 
  msgNeg: db "Negativo", 10, 0 
  largoNeg EQU $ - msgNeg
global _start
section .text

  _start:                

    ; En la etiqueta arreglo se encuentran los 10 numeros a sumar.
    ; dejar el resultado en eax

    call sumarArreglo
    
    cmp eax,0
    jl negativo
positivo:
    mov eax, 4        ; syscall write
    mov ebx, 1        ; stdout
    mov ecx, msgPos   ; mensaje
    mov edx, largoPos ; longitud
    int 0x80
    jmp fin
negativo:
    mov eax, 4
    mov ebx, 1
    mov ecx, msgNeg
    mov edx, largoNeg
    int 0x80
	
fin:
    mov eax, 1        ; syscall exit
    mov ebx, 0
    int 0x80                


sumarArreglo:

  push ebx
  mov ebx, 0
  mov ecx, 10
  xor eax, eax
  
ciclo:
	cmp ebx, ecx
	jz end
	add eax, [arreglo + 4*ebx]
	inc ebx
	jmp ciclo
end:
	POP ebx
	ret
