.text
        .global main
main:   mov r0, #1        @ r1=1
        mov r1, #0        @ r1=0

loop:   lsl r0, r0, #1    @ r0 = r0 >> 1
        add r1, r1, #1    @ r1 = r1 + 1
        cmp r1, #32       @ r1 comparado con 32?
        blt loop          @ si es menor que 32 regresa al inicio de loop

end:    mov r7, #1
        svc 0             @ Ejecuta la llamada al supervisor (Kernel) para terminar
