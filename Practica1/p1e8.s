.data
@ Primer número de 64 bits (0xFFFFFFFFFFFFFFFF)
num1_baja: .word 0xFFFFFFFF  @ Parte baja 
num1_alta: .word 0xFFFFFFFF  @ Parte alta 
@ Segundo número de 64 bits (0x0000000000000005)
num2_baja: .word 0x00000005  @ Parte baja 
num2_alta: .word 0x00000000  @ Parte alta 
@ Espacios en memoria para el resultado
res_baja:  .word 0x00000000  @ Resultado de la parte baja
res_alta:  .word 0x00000000  @ Resultado de la parte alta
acarreo:   .word 0x00000000  @ Acarreo final (bit 65)

        .text
        .global _start
_start:
        ldr r0, =num1_baja
        ldr r1, [r0]             @ r1 = num1_baja
        ldr r0, =num2_baja
        ldr r2, [r0]             @ r2 = num2_baja

        adds r3, r1, r2          @ Suma r1 + r2 y activamos el carry si el entero se desborda

        ldr r0, =num1_alta
        ldr r4, [r0]             @ r4 = num1_alta
        ldr r0, =num2_alta
        ldr r5, [r0]             @ r5 = num2_alta

        adcs r6, r4, r5          @ r6 = r4 + r5 + Bandera_CARRY. 
                                 @ Activamos el carry por si el entero se vuelve a desbordar

        mov r8, #0               @ r8 = 0
        adc r8, r8, #0           @ r8 = 0 + 0 + Bandera_C final

        ldr r0, =res_baja
        str r3, [r0]             @ Guardar parte baja
        
        ldr r0, =res_alta
        str r6, [r0]             @ Guardar parte alta
        
        ldr r0, =acarreo
        str r8, [r0]             @ Guardar acarreo final

        mov r0, #0
        mov r7, #1               @ Llamada sys_exit (1)
        svc 0                    @ Interrupción al Kernel
