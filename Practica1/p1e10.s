.text
        .global _start

_start: mov r1, #0        @ r1 = 0 (este es j)
        mov r0, #0        @ r0 = 0 (este es i)
        mov r2, #50       @ r2 = 50 (limite)

loop:   cmp r0, r2        @ Compara r0 con r2
        bgt fin           @ Si r0 >= iremos al final
        add r1, r1, #2    @ r1 = r1 + 2 (j = j + 2)
        add r0, r0, #1    @ r0 = r0 + 1 (i++)
        b loop            @ Regreso a loop

fin:    mov r0, #0        
        mov r7, #1        @ llamada al sistema sys_exit.
        svc 0             @ Ejecuta la llamada al kernel para terminar
