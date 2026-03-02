	.text
	.global _start
_start: mov r0, #1            @ r0 <-- 5
	mov r1, #0x01         @ r1 <-- 1 en Hexa
	subs r3, r0, r1       @ r3 = r0-r1
	beq igual             @ Rama condicional llammada igual (eq es igual)
	bne diferente	      @ Rama condicional llamada diferente (ne es no igual)
igual:	mov r0, #1            @ r0 <- 1
	ldr r1,=texto1        @ r1 = texto1
	mov r2, #30           @ r2 <- 30
	mov r7, #4            @ r7 <- 4
	svc 0                 @ Privilegios para el programa
	b fin                 @ Rama para el fin del programa
diferente: mov r0, #1         @ Inicio de la rama diferente, r0 <- 1
	ldr r1,=texto2        @ r1 <- texto2 
	mov r2, #33           @ r2 <- 33
	mov r7,#4             @ r7 <- 4
	svc 0                 @ Privilegios para el programa
fin: 	mov r0,r3	      @ Inicio de la rama fin r0 <- r3
	mov r7, #1            @ r7 <- 1
	svc 0                 @ Privilegios para el programa
	.data                 @ Definicion de datos
texto1: .ascii "Datos iguales... resultado = " @ Impresion en pantalla si los datos son iguales
texto2: .ascii "Datos diferentes ... resultado = " @ Impresion en pantalla si los datos son diferentes
