.text
        .global main
main:   mov R0, #0        @ R0 = 0
        mov r1, #9        @ r1 = 9
        mov r2, #0        @ r2 = 0

loop1:  add r0, r0, #1    @ r0 = r0 + 1
        cmp r1, r0        @ Compara r1 con r0
        bne loop1         @ Si NO son iguales regresa al inicio del loop1

loop2:  add r0, r0, #-1   @ r0 = r0 - 1
        cmp r2, r0        @ Compara r2 con r0
        beq loop1         @ Si SON iguales accede al loop 1
        b loop2           @ Si no son iguales regresa al inicio del loop2
