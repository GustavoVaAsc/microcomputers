.data
num1:      .word 0xFFFFFFFF      @ Primer número de 32 bits (máximo valor posible)
num2:      .word 0x00000005      @ Segundo número de 32 bits
resultado: .word 0x00000000      @ Espacio en memoria para los 32 bits bajos de la suma
acarreo:   .word 0x00000000      @ Espacio en memoria para guardar el bit de acarreo

        .text
        .global _start
_start:
        ldr r0, =num1            @ r0 apunta a la dirección de num1
        ldr r1, [r0]             @ r1 carga el valor de num1
        ldr r0, =num2            @ r0 apunta a la dirección de num2
        ldr r2, [r0]             @ r2 carga el valor de num2

        adds r3, r1, r2          @ r3 = r1 + r2. La 's' actualiza la bandera de Acarreo (C)

        mov r4, #0               @ Limpiamos r4 poniéndolo en 0
        adc r4, r4, #0           @ Suma con acarreo: r4 = 0 + 0 + bit de acarreo

        ldr r0, =resultado       @ r0 apunta a la dirección de la variable 'resultado'
        str r3, [r0]             @ str (store) guarda el valor de r3 en esa memoria

        ldr r0, =acarreo         @ r0 apunta a la dirección de la variable 'acarreo'
        str r4, [r0]             @ Guarda el valor del acarreo en r4
        mov r0, #0           
        mov r7, #1               @ Llamada al sistema sys_exit (1)
        svc 0                    @ Pide privilegios al kernel del sistema
