.text
        .global _start

_start: mov r0, #5        @ r0 = 5
        mov r1, #1        @ r1 = 1

loop:   cmp r0, #1        @ Compara r0 con 1
        ble fin           @ Si r0 <= 1 ve al fin
        mul r2, r1, r0    @ r2 = r1 * r0
        mov r1, r2        @ r1 = r2
        subs r0, r0, #1   @ r0 = r0 - 1
        b loop            @ Salto de regreso al loop.

fin:    mov r0, r1        @ Guardamos el resultado en r0 para verlo al ejecutar
        mov r7, #1        @ Prepara r7 con 1 para indicar la llamada al sistema sys_exit.
        svc 0             @ finalizar el programa.
