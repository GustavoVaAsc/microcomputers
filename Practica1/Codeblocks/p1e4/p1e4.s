	.text
	.global main
main: mov r1, #0x19    @asignacion inmediata a registro r1
 	mov r2, #53	 @asignacion de valor 53 decimal a registro r2
	add r3, r2, r1   @r3 <-- r2 + r1
	lsr r3, r3, #1 @ divide entre 2
	mov r0, r3	 @r0 <-- r3
	mov r7, #1	 @r7 <-- 1
	svc 0            @ pide privilegios al kernel del sistema
    .data
