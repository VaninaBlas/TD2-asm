section .data                  
  msg: DB 'Vanina', 10     
  largo EQU $ - msg            
                               
global _start                
section .text

  _start:                

    call nombre

    mov rax, 1     ; funcion 1 
    mov rbx, 0     ; codigo    
    int 0x80                   

nombre:
	mov rax, 4 ; funcion 4
	mov rbx, 1 ; stdout
	mov rcx, msg ; mensaje
	mov rdx, largo ; longitud
	int 0x80
ret
