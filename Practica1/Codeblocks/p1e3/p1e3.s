.global main

.data
numero: .word 5                 @ Variable en memoria con el valor 5

.text
main:
    ldr r1, =numero             @ r1 = '5'
    ldr r1, [r1]                @ r1 = 5
    mov r2, #10                 @ r2 = 10
    add r3, r1, r2              @ r3 = r1+r2
    sub r4, r3, #2              @ r4 = r3 - 2
    mul r5, r4, r1              @ r5 = r4 * 2
    eor r6, r5, r2              @ r6 = r5^r2
    cmp r6, #50                 @ r6 50?
    ble menor                   @ r6 <= 50
mayor:                          @ Rama mayor
    mov r0, r6                  @ r0 = r6
    b fin                       @ ir a fin
menor:
    mov r0, #0                  @ Si fue menor o igual, devolvemos 0 como código de salida
fin:
    mov r7, #1                  @ llamada al sistema para sys_exit (1)
    svc 0
