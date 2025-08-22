.data
bienvenida1: .asciz "\x1b[38;5;208m ___    _   _  ___    ___    _____         _  _   _  _____  ___   \n"
bienvenida2: .asciz "(  _`\\ ( ) ( )(  _`\\ (  _`\\ (  _  )/'\\_/`\\(_)( ) ( )(  _  )(  _`\\ \n"
bienvenida3: .asciz "| (_) )| | | || (_(_)| ( (_)| (_) ||     || || `\\| || (_) || (_(_)\n"
bienvenida4: .asciz "|  _ <'| | | |`\\__ \\ | |  _ |  _  || (_) || || , ` ||  _  |`\\__ \\ \n"
bienvenida5: .asciz "| (_) )| (_) |( )_) || (_( )| | | || | | || || |`\\ || | | |( )_) |\n"
bienvenida6: .asciz "(____/'(_____)`\\____)(____/'(_) (_)(_) (_)(_)(_) (_)(_) (_)`\\____)\x1b[0m\n"

           
mensaje_comienzo_juego: .asciz "\x1b[38;5;46m ____  ____  _      _  _____ _      ____  ____    ____  _____       _  _     _____ _____ ____ \n"
            		.asciz "/   _\\/  _ \\/ \\__/|/ \\/  __// \\  /|/_   \\/  _ \\  /  _ \\/  __/      / |/ \\ /\\/  __//  __//  _ \\ \n"
            		.asciz "|  /  | / \\|| |\\/||| ||  \\  | |\\ || /   /| / \\|  | | \\||  \\        | || | |||  \\  | |  _| / \\|\n"
            		.asciz "|  \\_ | \\_/|| |  ||| ||  /_ | | \\||/   /_| \\_/|  | |_/||  /_    /\\_| || \\_/||  /_ | |_//| \\_/|\n"
            		.asciz "\\____/\\____/\\_/  \\|\\_/\\____\\\\_/  \\|\\____/\\____/  \\____/\\____\\   \\____/\\____/\\____/\\____/\\____/\n"
            		.asciz "\x1b[0m" // Reinicia los colores de la terminal

longitud_cartel_comienzo = .-mensaje_comienzo_juego

instruccion:     .asciz "EN ESTE JUEGO TENDRAS QUE DESCUBRIR TODAS LAS CASILLAS QUE NO TENGAN MINAS, SINO PODRIAS EXPLOTAR\n"

ayuda:           .asciz "PARA ELEGIR LAS CASILLAS INGRESA EL VALOR DE LA COLUMNA Y FILA CORRESPONDIENTE\n"

pedir_su_nombre: .asciz "INGRESE SU NOMBRE:\n"
espacio_nombre:  .space 10

elegir_nivel:    .asciz "\nELIJA EL NIVEL:\n1: Facil\n2: Intermedio\n3: Dificil\n"
espacio_nivel:   .space 1

elegir_tamanio:  .asciz "\nELIJA EL TAMANIO DEL MAPA:\n1: 8x8\n2: 12x12\n"
espacio_tamanio: .space 1

mensaje_minas_restante: .asciz " \x1b[35m Casillas restantes para ganar:\x1b[0m "

tamanio_mapa:    .byte 0
nivel_mapa:      .byte 0

nombre_usuario:  .space 10

mensaje_error_nombre: .asciz "\x1b[31mERROR\x1b[0m: SOLO SE PERMITEN LETRAS EN EL NOMBRE. INTENTE NUEVAMENTE.\n"
mensaje_error_opcion: .asciz "\x1b[31mERROR\x1b[0m: ESA OPCION NO EXISTA. INTENTE DE NUEVO.\n"

matriz: .ascii "    1   2   3   4   5   6   7   8  \n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "1 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "2 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "3 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "4 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "5 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "6 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "7 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"
	.ascii "8 | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+\n"

longitud = .-matriz

matriz1:.ascii "    1   2   3   4   5   6   7   8   9   10  11  12 \n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "1 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "2 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "3 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "4 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "5 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "6 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "7 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "8 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "9 | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "10| ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "11| ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	.ascii "12| ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? | ? |\n"
	.ascii "  +---+---+---+---+---+---+---+---+---+---+---+---+\n"
	

longitud1= .-matriz1


matriz_bombas:.ascii "00000000"
	      .ascii "00000000"
	      .ascii "00000000"
	      .ascii "00000000"
	      .ascii "00000000"
	      .ascii "00000000"
	      .ascii "00000000"
	      .ascii "00000000"	

longitud_bombas = .-matriz_bombas

matriz_bombas1:.ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"
	       .ascii "000000000000"

longitud_bombas1= .-matriz_bombas1
	      
largo_matriz: .byte 0

columna: .asciz "Dame la columna a jugar:\n"

error_columna: .asciz  "\x1b[31mERROR\x1b[0m: Columna fuera de rango, ingrese nuevamente\n"

fila: .asciz "Dame la fila a jugar:\n"

error_fila: .asciz "\x1b[31mERROR\x1b[0m: Fila fuera de rango, ingrese nuevamente\n"

caracter:    .skip 2

tiempoInicio: .skip 8

tiempoFinal: .skip 8

archivo_ranking: .asciz "rkg.txt"
buffer_ranking: .space 1000 //espacio para leer el archivo
ranking: .space 100
separador_ranking: .asciz "\x1b[33m---------------------Ranking---------------------\x1b[0m\n"
tiempo_juego: .word 0


mensaje_ganador: .asciz "\x1b[38;5;226m $$$$$$\\                                            $$\\               \n"
		 .asciz "$$  __$$\\                                           $$ |              \n"
		 .asciz "$$ /  \\__| $$$$$$\\  $$$$$$$\\   $$$$$$\   $$$$$$$\\ $$$$$$\\    $$$$$$\\  \n"
		 .asciz "$$ |$$$$\\  \\____$$\\ $$  __$$\\  \\____$$\\ $$  _____|\\_$$  _|  $$  __$$\\ \n"
		 .asciz "$$ |\\_$$ | $$$$$$$ |$$ |  $$ | $$$$$$$ |\\$$$$$$\\    $$ |    $$$$$$$$ |\n"
		 .asciz "$$ |  $$ |$$  __$$ |$$ |  $$ |$$  __$$ | \\____$$\\   $$ |$$\\ $$   ____|\n"
		 .asciz "\\$$$$$$  |\\$$$$$$$ |$$ |  $$ |\\$$$$$$$ |$$$$$$$  |  \$$$$  |\\$$$$$$$\\ \n"
    		 .asciz " \\______/  \\_______|\\__|  \\__| \\_______|\\_______/    \\____/  \_______|\n"
		 .asciz "\x1b[0m"

longitud_cartel_ganador = .-mensaje_ganador
                                                   
mensaje_de_salto_de_linea: .asciz "\n"


mensaje_casilla_repetida: .asciz "\x1b[31mERROR\x1b[0m: CASILLA JUGADA ANTERIORMENTE.\n"


buffer: .space 12

mensaje_error_reintento: .asciz "\x1b[31mERROR\x1b[0m:!!!! Caracter incorrecto!!!!, introduca nuevamente\n"
mensaje_reintento: .asciz "Queres jugar otra vez?\x1b[38;5;46m si \x1b[0m o \x1b[38;5;196m no \x1b[0m(s/n)\n"
espacio_reintento: .space 1

mensaje_perdiste: .asciz "\x1b[38;5;196m ___                                 _____                     \n"
		  .asciz "(  _`\\                             (  _  )                    \n"
		  .asciz "| ( (_)   _ _   ___ ___     __     | ( ) | _   _    __   _ __ \n"
		  .asciz "| |___  /'_` )/' _ ` _ `\\ /'__`\\   | | | |( ) ( ) /'__`\\( '__)\n"
		  .asciz "| (_, )( (_| || ( ) ( ) |(  ___/   | (_) || \\_/ |(  ___/| |   \n"
		  .asciz "(____/'`\\__,_)(_) (_) (_)`\\____)   (_____)`\\___/'`\\____)(_)   \x1b[0m\n"

longitud_cartel_perdedor = .-mensaje_perdiste

semilla: .byte 0
.text

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

mostrar_bienvenida:
.fnstart
	push {lr}

	ldr r0, =bienvenida1
	bl print
	ldr r0, =bienvenida2
	bl print
	ldr r0, =bienvenida3
	bl print
	ldr r0, =bienvenida4
	bl print
	ldr r0, =bienvenida5
	bl print
	ldr r0, =bienvenida6
	bl print

	ldr r0, =instruccion
	bl print

	ldr r0, =ayuda
	bl print

	pop {lr}
	bx lr
.fnend


pedir_por_pantalla:
    push {r7, lr}
    mov r2, r1
    mov r1, r0
    mov r0, #0
    mov r7, #3
    svc 0
    pop {r7, lr}
    bx lr

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////


pedir_nombre:
.fnstart
	push {lr}

pedir_nombre_loop:
    ldr r0, =pedir_su_nombre
    bl print

    ldr r0, =espacio_nombre
    mov r1, #10
    bl pedir_por_pantalla

    bl validar_nombre
    cmp r0, #0
    beq mostrar_error_nombre

    // Nombre valido  salir del loop
    b copiar_nombre_valido

mostrar_error_nombre:
    ldr r0, =mensaje_error_nombre
    bl print
    b pedir_nombre_loop

copiar_nombre_valido:
    // Guardar nombre valido
    ldr r0, =espacio_nombre
    ldr r1, =nombre_usuario
    mov r2, #10

copiar_nombre:
    ldrb r3, [r0], #1
    strb r3, [r1], #1
    subs r2, r2, #1
    bne copiar_nombre
    //carga el nombre en r6
    ldr r6,=nombre_usuario

	pop {lr}
	bx lr
.fnend


validar_nombre:
    push {r4-r7, lr}

    ldr r4, =espacio_nombre
    mov r5, #10          // contador de caracteres

verificar_loop:
    ldrb r6, [r4], #1    // cargar byte y avanzar

    cmp r6, #10          // si es \n, lo salteamos
    beq verificar_siguiente

    // Si es 0, terminamos
    cmp r6, #0
    beq nombre_valido

    // Verificamos si esta entre 'A' y 'Z'
    cmp r6, #'A'
    blt error_nombre
    cmp r6, #'Z'
    ble verificar_siguiente

    // Verificamos si esta entre 'a' y 'z'
    cmp r6, #'a'
    blt error_nombre
    cmp r6, #'z'
    bgt error_nombre

verificar_siguiente:
    subs r5, r5, #1
    bne verificar_loop

nombre_valido:
    mov r0, #1   // valido
    pop {r4-r7, lr}
    bx lr

error_nombre:
    mov r0, #0   // invalido
    pop {r4-r7, lr}
    bx lr

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
print:
.fnstart
    push {r1, r2, r7, lr}
    mov r1, r0
    mov r2, #0

longitud_string:
    ldrb r3, [r1, r2]
    cmp r3, #0
    beq escritura_string
    add r2, r2, #1
    b longitud_string

escritura_string:
    mov r7, #4
    mov r0, #1
    svc 0
    pop {r1, r2, r7, lr}
    bx lr
.fnend
/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
pedir_nivel:
.fnstart
	push {lr}

pedir_nivel_loop:
    ldr r0, =elegir_nivel
    bl print

    ldr r0, =espacio_nivel
    mov r1, #2
    bl pedir_por_pantalla

    ldr r0, =espacio_nivel
    ldrb r1, [r0]
    sub r1, r1, #'0'

    cmp r1, #1
    blt mostrar_error_opcion_nivel
    cmp r1, #3
    bgt mostrar_error_opcion_nivel

    // Valor valido
    ldr r2, =nivel_mapa
    str r1, [r2]
    //carga la dificultad en r7
    mov r7, r1 

    pop {lr}
    bx lr
.fnend

mostrar_error_opcion_nivel:
.fnstart
    ldr r0, =mensaje_error_opcion
    bl print
    b pedir_nivel_loop
.fnend


/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

pedir_tamanio:
.fnstart
	push {lr}

pedir_tamanio_loop:
    ldr r0, =elegir_tamanio
    bl print

    ldr r0, =espacio_tamanio
    mov r1, #2
    bl pedir_por_pantalla

    ldr r0, =espacio_tamanio
    ldrb r1, [r0]
    sub r1, r1, #'0'

    cmp r1, #1
    blt mostrar_error_opcion_tamanio
    cmp r1, #2
    bgt mostrar_error_opcion_tamanio

    // Guardar el valor en tamanio_mapa
    ldr r2, =tamanio_mapa
    str r1, [r2]

    // Actualiza largo_matriz
    ldr r2, =largo_matriz
    cmp r1, #1
    moveq r3, #8
    cmp r1, #2
    moveq r3, #12
    strb r3, [r2]
    

    pop  {lr}
    bx lr

.fnend

mostrar_error_opcion_tamanio:
.fnstart

    ldr r0, =mensaje_error_opcion
    bl print
    b pedir_tamanio_loop

.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

configurar_juego:
.fnstart
	push {lr}

//-- configuracion de dificultad----

	ldr r0,=espacio_nivel
	ldrb r1,[r0]
	cmp r1,#0x31
	moveq r12,#10
	cmp r1,#0x32
	moveq r12,#20
	cmp r1,#0x33
	moveq r12,#25
	mov r11,#0

//-----configuracion de minas aleatorias---------

	bl configurar_matriz_bomba
	bl ingresar_minas_aleatorias

	pop {lr}
	bx lr
.fnend
/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

ingresar_minas_aleatorias:
.fnstart
	push {lr}
	bl cantidad_minas_a_generar
	mov r0,#0
ciclo_minas:
	cmp r0,r1

	beq fin_ciclo_minas
	bl generar_random
	add r0, r0, #1
	
	b ciclo_minas

fin_ciclo_minas:
	pop {lr}
	bx lr
.fnend

/////////////////////////////////////////////////////////

generar_random:
.fnstart
    push {r0-r3,r6, r7, lr}
	bl configurar_matriz_bomba
	sub r3, r2, #1
	mov r6,r1

reintentar:
    mov r7, #384            // syscall getrandom
    ldr r0, =semilla        // puntero al buffer
    mov r1, #4              // 4 bytes
    mov r2, #0              // flags
    swi 0                   // llamar al sistema

    ldr r0, =semilla        // cargar el numero generado
    ldrb r0, [r0]            // r0 <- valor aleatorio

    // AcÃ¡ verificÃ¡s si estÃ¡ dentro del rango 0-64
    cmp r0, r3
    bgt reintentar          // si es mayor a 64, volver a generar
    bl posicion_bomba
    cmp r4,#1
    beq reintentar         // si ya hay mina en esa posicion, volve a generar


    mov r2,#'*'
    strb r2,[r6,r0]
    pop {r0-r3,r6, r7, lr}
    bx lr

.fnend


posicion_bomba:
.fnstart
	push {r0,r1,r2,lr}
	ldr r1,=matriz_bombas
	ldrb r2,[r1,r0]
	mov r4,#'*'
	cmp r2,r4
	moveq r4,#1
	pop {r0,r1,r2,lr}
	bx lr
.fnend
/////////////////////////////////////////////////////////

cantidad_minas_a_generar:
	.fnstart
	push {r0,lr}
	ldr r0,=espacio_nivel
	mov r1,$longitud_bombas
	ldrb r2,[r0]
	bl ciez_porciento
	bl cuarto_porciento
	bl mitad_porciento
	pop {r0,lr}
	bx lr
	.fnend

ciez_porciento:
	.fnstart
	push {r0,r2,r3,lr}
	cmp r2,#0x31
	bne fin_ciez
	mov r0,#20
	mov r2,#100
	mul r3,r1,r0
	udiv r1,r3,r2
	add r1,r1,#1

fin_ciez:
	pop {r0,r2,r3, lr}
	bx lr
	.fnend

cuarto_porciento:
	.fnstart
	push {r0,r2,r3,lr}
	cmp r2,#0x32
	bne fin_cuarto
	mov r0,#30
	mov r2,#100
	mul r3,r1,r0
	udiv r1,r3,r2
	add r1,r1,#1

fin_cuarto:
	pop {r0,r2,r3, lr}
	bx lr
	.fnend

mitad_porciento:
	.fnstart
	push {r0,r2,r3,lr}
	cmp r2,#0x33
	bne fin_mitad
	mov r0,#50
	mov r2,#100
	mul r3,r1,r0
	udiv r1,r3,r2

fin_mitad:
	pop {r0,r2,r3,lr}
	bx lr
	.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////


configurar:
.fnstart
	push {r4,lr}
	ldr r0, =tamanio_mapa
	ldrb r1, [r0]
	cmp r1, #1
	ldreq r1, =matriz      
 	moveq r2, $longitud
	cmp r1,#2 
	ldreq r1, =matriz1      
	moveq r2, $longitud1
	ldr r4,=largo_matriz
	ldrb r3,[r4]


	pop {r4,lr}
	bx lr
.fnend


/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

configurar_matriz_bomba:
.fnstart
	push {r4,lr}
	ldr r0, =tamanio_mapa
	ldrb r1, [r0]
	cmp r1, #1
	ldreq r1, =matriz_bombas     
 	moveq r2, $longitud_bombas
	cmp r1,#2 
	ldreq r1, =matriz_bombas1    
	moveq r2, $longitud_bombas1
	ldr r4,=largo_matriz
	ldrb r3,[r4]


	pop {r4,lr}
	bx lr
.fnend


/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////


mostrar_mapa:
	push {r0,r1,r2,lr}   /* editar en caso de ya poner en los registros la direccion y la longitud */
	.fnstart
	   	
	mov r0,#1
	mov r7,#4
	swi 0
	
	pop {r0,r1,r2,lr}
	bx lr
	.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////


pedir_columna_y_fila:
.fnstart
	push {lr}
	bl pedir_columna
	bl pedir_fila
	pop {lr}
	bx lr
.fnend


////////////////////////////////////////////////////////

pedir_columna:
.fnstart
	push {r0-r3,lr}

pedir_columna_loop:
    ldr r0, =columna
    bl print

    ldr r0, =caracter
    mov r1, #3              // leer hasta 2 caracteres + null
    bl pedir_por_pantalla         // lee una cadena como '8' o '12'

    ldr r1, =caracter
    ldrb r2, [r1]           // primer carÃ¡cter
    cmp r2, #'0'
    blt mostrar_error_columna
    cmp r2, #'9'
    bgt mostrar_error_columna
    sub r2, r2, #'0'        // convertir a numero
    mov r4, r2              // r4 = acumulador

    ldrb r2, [r1, #1]       // segundo caracter
    cmp r2, #'0'    
    blt validar_columna     // si es menor que '0', no es di­gito
    cmp r2, #'9'
    bgt validar_columna

    cmp r2, #'0'
    blt mostrar_error_columna
    cmp r2, #'9'
    bgt mostrar_error_columna
    sub r2, r2, #'0'

    // r4 = r4 * 10 + r2
    mov r3, #10
    mov r5,r4
    mul r4, r5, r3
    add r4, r4, r2

validar_columna:
    cmp r4, #1
    blt mostrar_error_columna

    ldr r3, =largo_matriz
    ldrb r3, [r3]
    cmp r4, r3
    bgt mostrar_error_columna

    sub r4, r4, #1         // columna valida (base 0)

    pop {r0-r3,lr}
    bx lr
.fnend

mostrar_error_columna:
.fnstart
    ldr r0, =error_columna
    bl print
    b pedir_columna_loop
.fnend

/////////////////////////////////////////////////////////

pedir_fila:
.fnstart
	push {r0-r4,lr}
pedir_fila_loop:
    ldr r0, =fila
    bl print
    ldr r0, =caracter
    mov r1, #3              // leer hasta 2 caracteres + null
    bl pedir_por_pantalla        // lee una cadena como '8' o '12'
    ldr r1, =caracter
    ldrb r2, [r1]           // primer caracter
    cmp r2, #'0'
    blt mostrar_error_fila
    cmp r2, #'9'
    bgt mostrar_error_fila
    sub r2, r2, #'0'        // convertir a numero
    mov r4, r2              // r4 = acumulador
    ldrb r2, [r1, #1]       // segundo caracter
    cmp r2, #'0'
    blt validar_fila        // si es menor que '0', no es di­gito
    cmp r2, #'9'
    bgt validar_fila
    sub r2, r2, #'0'
    
// r4 = r4 * 10 + r2
    mov r3, #10
    mov r5, r4
    mul r4, r5, r3
    add r4, r4, r2

validar_fila:
    cmp r4, #1
    blt mostrar_error_fila
    ldr r3, =largo_matriz
    ldrb r3, [r3]
    cmp r4, r3
    bgt mostrar_error_fila
    sub r5, r4, #1          // fila valida (base 0)

    pop {r0-r4,lr}
    bx lr

.fnend

mostrar_error_fila:
.fnstart
    ldr r0, =error_fila
    bl print
    b pedir_fila_loop
.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

verificar_celda_repetida:
.fnstart
	push {lr}
	bl buscar_elemento_en_posicion
	cmp r7,#'?'
	bne repetida
	pop {lr}
	bx lr
.fnend


buscar_elemento_en_posicion:
.fnstart
	push {r0,r1,r2,r3,r4,r5,lr}
	ldr r0,=espacio_tamanio
	ldrb r1,[r0]
	mov r2,#0
	cmp r1,#0x31
	ldreq r0,=matriz
	addeq r0,r0,#76
	moveq r1, #72
	cmp r1,#0x32
	ldreq r0,=matriz1
	addeq r0,r0,#108
	moveq r1, #104


ciclo_elemental:
	cmp r2,r5
	beq final_busqueda
	add r0,r0,r1
	add r2,r2,#1
	b ciclo_elemental


final_busqueda:
	mov r3, #4
    	mul r4, r3  // Columna * 4 (espaciado visual)
	ldrb r7,[r0,r4]
	pop {r0,r1,r2,r3,r4,r5,lr}
	bx lr
.fnend



repetida:
	.fnstart
	ldr r0,=mensaje_casilla_repetida
	bl print
	pop {r0,r1,r2,r3,r4,r5,lr}
	b ciclo_juego
	.fnend


/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

verificar_mina:
	.fnstart
	push {r1,r2,r3,r4,r5,lr}
	mov r6,#0   // r6 va a cambiar a 1 en caso que sea bomba
	
	mul r5 , r3, r5  //multiplo las filas por la cantidad de elementos
	add r5 , r4, r5	 // suma las columnas para estar en la posicion deseada
	ldrb r2 ,[r1,r5]
	cmp r2,#'*'   // compara si es bomba
	moveq r6,#1
	pop {r1,r2,r3,r4,r5,lr}
	bx lr
	.fnend	

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////


calcular_minas_cercanas:
.fnstart
    push {r1,r2,r3,r4,r5,r10-r12,lr}
    mov r7,#0

    mov r10, r4     // columna original
    mov r11, r5     // fila original


    ldr r12,=largo_matriz
    ldrb r12,[r12]
    sub r12,r12,#1

    bl izquierda
    bl derecha
    bl arriba
    bl abajo

    pop {r1,r2,r3,r4,r5,r10-r12,lr}
    bx lr
.fnend

izquierda:
    .fnstart
    push {r4, r5, r6, lr}
    cmp r10, #0
    beq sin_izquierda
    sub r4, r10, #1
    mov r5, r11
    bl verificar_mina
    add r7, r7, r6
sin_izquierda:
    pop {r4, r5, r6, lr}
    bx lr
    .fnend

derecha:
    .fnstart
    push {r4, r5, r6, lr}
    cmp r10, r12
    beq sin_derecha
    add r4, r10, #1
    mov r5, r11
    bl verificar_mina
    add r7, r7, r6
sin_derecha:
    pop {r4, r5, r6, lr}
    bx lr
    .fnend

arriba:
    .fnstart
    push {r4, r5, r6, lr}
    cmp r11, #0
    beq sin_arriba
    mov r4, r10
    sub r5, r11, #1
    bl verificar_mina
    add r7, r7, r6
sin_arriba:
    pop {r4, r5, r6, lr}
    bx lr
    .fnend

abajo:
    .fnstart
    push {r4, r5, r6, lr}
    cmp r11, r12
    beq sin_abajo
    mov r4, r10
    add r5, r11, #1
    bl verificar_mina
    add r7, r7, r6
sin_abajo:
    pop {r4, r5, r6, lr}
    bx lr
    .fnend



/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

modificar_matriz:
    .fnstart
    push {r0, r3-r6, lr}
    ldr r6, =tamanio_mapa
    ldrb r6, [r6]
    cmp r6, #1
    beq usar_matriz_8x8
    ldr r0, =matriz1
    mov r6, #104  // Longitud de li­nea para 12x12
    b ajustar_fila

usar_matriz_8x8:
    ldr r0, =matriz
    mov r6, #72   // Longitud de li­nea para 8x8

ajustar_fila:
    add r0, r0, r6
    add r0, r0, #4  // Ajuste visual
    mov r3, #0

siguiente:
    cmp r5, r3
    beq modificar
    add r0, r0, r6
    add r3, r3, #1
    b siguiente

modificar:
    mov r3, #4
    mul r4, r3  // Columna * 4 (espaciado visual)
    strb r2, [r0, r4]
    pop {r0, r3-r6, lr}
    bx lr
    .fnend

/////////////////////////////////////////////////////////
//r1= matriz_bomba  r2=longitud_bomba  r3=largo_matriz
//r4= columna  r5=fila r6=contador 
////////////////////////////////////////////////////////

mostrar_minas:
.fnstart
    push {r4-r8, lr}

    bl configurar_matriz_bomba  @ Asumo que esto llena la matriz de bombas

    mov r4, #0      @ columna
    mov r5, #0      @ fila
    mov r6, #0      @ índice lineal (0 a 63)
    mov r7, #'*'    @ carácter de mina
    mov r3, r2      @ copiar tamaño total (64) para comparación

ciclo_mostrar_minas:
    cmp r6, r3
    beq fin_mostrar_minas

    ldrb r8, [r1, r6]       @ leer valor en matriz fuente (bombas)
    cmp r8, r7
    beq modificar_en_posicion

continuar_siguiente:
    add r4, r4, #1
    cmp r4, #8
    movge r4, #0
    addge r5, r5, #1
    add r6, r6, #1
    b ciclo_mostrar_minas

modificar_en_posicion:
    push {r0, r1, r2, lr}   @ guardamos argumentos que podrían cambiar
    mov r2, r7              @ valor = '*'
    bl modificar_matriz           @ modificar(r4, r5, r2)
    pop {r0, r1, r2, lr}
    b continuar_siguiente

fin_mostrar_minas:
    pop {r4-r8, lr}
    bx lr
.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////
perdiste:
.fnstart

	ldr r0, =mensaje_de_salto_de_linea
        bl print

	ldr r1, =mensaje_perdiste
	mov r2, $longitud_cartel_perdedor
	mov r7, #4
    	mov r0, #1
	svc 0

	ldr r0, =mensaje_de_salto_de_linea
        bl print


	bl mostrar_minas
	bl configurar
	bl mostrar_mapa

	ldr r0, =mensaje_de_salto_de_linea
        bl print

	bl jugar_otra_vez

.fnend

jugar_otra_vez:
.fnstart

	ldr r0,=mensaje_reintento
	bl print

    	ldr r0, =espacio_reintento
    	mov r1, #2
    	bl pedir_por_pantalla

	ldr r0,=espacio_reintento
	ldrb r1,[r0]

verificar_s_o_n:
	cmp r1,#'S'
	beq reintento
	cmp r1,#'s'
	beq reintento
	cmp r1,#'N'
	beq terminar
	cmp r1,#'n'
	beq terminar
	ldr r0,=mensaje_error_reintento
	bl print
	b jugar_otra_vez
.fnend
	

terminar:
    mov r7, #1
    swi 0

reintento:
.fnstart
	bl configurar_matriz_bomba
	bl redibujar_matriz_bomba

	bl configurar
	bl redibujar_matriz

	b main
.fnend

redibujar_matriz_bomba:
.fnstart
	push {lr}
	mov r3,#0
	mov r4,#0x30

ciclo_redibujado_bomba:
	cmp r2,r3
	beq fin_redibujado_bomba
	strb r4,[r1,r3]
	add r3,r3,#1
	b ciclo_redibujado_bomba

fin_redibujado_bomba:
	pop {lr}
	bx lr
.fnend

redibujar_matriz:
.fnstart
	push {lr}
	mov r7,#'?'
	ldr r0, =tamanio_mapa
	ldrb r4, [r0]
	cmp r4,#1
	addeq r1,r1,#76
	moveq r4,#72
	cmp r4,#2
	addeq r1,r1,#108
	moveq r4,#104
//fila
	mov r5,#0
//columna
	mov r6,#0
	mov r8,#0
	
ciclo_redibujado:
	cmp r5,r3
	beq fin_redibujar
	strb r7,[r1,r8]
	add r8,#4
	add r6,#1
	cmp r6,r3
	moveq r6,#0
	moveq r8,#0
	addeq r5,#1
	addeq r1,r1,r4

	b ciclo_redibujado
	

fin_redibujar:
	pop {lr}
	bx lr
.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

ganaste:
.fnstart
	bl calcular_tiempo_de_juego  // R3 = tiempo total
	ldr r1,=tiempo_juego
	str r3,[r1]
        mov r0, r3

	bl leer_y_guardar_en_buffer                		
	bl grabar_nombre_ranking

	ldr r0, =mensaje_de_salto_de_linea
        bl print

	ldr r1, =mensaje_ganador
	mov r2, $longitud_cartel_ganador
	mov r7, #4
    	mov r0, #1
	svc 0

	ldr r0,=mensaje_de_salto_de_linea
	bl print

	ldr r0,=separador_ranking
	bl print
	
	bl leer_y_guardar_en_buffer
	bl leer_ranking

	ldr r0, =mensaje_de_salto_de_linea
        bl print

	b terminar
.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

empezo_el_juego:
.fnstart
	push {r0-r2,lr}

	ldr r1, =mensaje_comienzo_juego
	mov r2, $longitud_cartel_comienzo
	mov r7, #4
    	mov r0, #1
	swi 0

	ldr r0,=mensaje_de_salto_de_linea
	bl print

	pop {r0-r2,lr}
	bx lr
.fnend


/////////////////////////////////////////////////////////
leer_y_guardar_en_buffer:
.fnstart
    push {r4-r6, lr}

    // Abrir archivo
    mov r7, #5
    ldr r0, =archivo_ranking
    mov r1, #0   
    mov r2, #0
    swi 0
    cmp r0, #0
    blt error_leer
    mov r6, r0  // fd

    //lee el archivo completo
    mov r7, #3
    mov r0, r6
    ldr r1, =buffer_ranking
    mov r2, #1000
    swi 0
    mov r4, r0  // bytes leídos

    // cierra archivo
    mov r0, r6
    mov r7, #6
    swi 0

    // agrega 0 al final del buffer
    ldr r1, =buffer_ranking
    add r1, r1, r4
    mov r0, #0
    strb r0, [r1]

    pop {r4-r6, lr}
    bx lr

error_leer:
    pop {r4-r6, lr}
    bx lr
.fnend

////////////////////////////////////////////////////////
leer_ranking:
.fnstart
    push {r4-r6, lr}

    ldr r5, =buffer_ranking   // puntero actual
    mov r6, #0                // contador de líneas

mostrar_caracter:
    ldrb r0, [r5]
    cmp r0, #0
    beq fin_mostrar

    // Mostrar 1 caracter
    mov r1, r5
    mov r2, #1
    mov r7, #4
    mov r0, #1
    svc 0

    // Si es \n, sumar línea
    ldrb r0, [r5]
    cmp r0, #10
    addeq r6, r6, #1
    cmp r6, #3
    beq fin_mostrar

    add r5, r5, #1
    b mostrar_caracter

fin_mostrar:
    pop {r4-r6, lr}
    bx lr
.fnend
/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

grabar_nombre_ranking:
    .fnstart
    push {r4-r7, lr}
    
    bl copiar_espacio_nombre_a_ranking

    // Guardar contenido viejo (buffer_ranking)
    ldr r4, =buffer_ranking  // puntero al contenido viejo
    mov r5, #0               // contador de bytes viejos

    // Contar cuántos bytes hay en buffer_ranking
contar_bytes_viejos:
    ldrb r6, [r4, r5]
    cmp r6, #0
    beq abrir_archivo
    add r5, r5, #1
    b contar_bytes_viejos

abrir_archivo:
    // Abrir archivo 
    mov r7, #5
    ldr r0, =archivo_ranking
    mov r1, #577              
    mov r2, #438              
    swi 0
    cmp r0, #0
    blt error_archivo
    mov r6, r0 //guarda el descriptor

    // Escribir el nuevo registro
    mov r0, r6
    ldr r1, =ranking
    mov r2, #0
calcular_largo:
    ldrb r3, [r1, r2]
    cmp r3, #0
    beq escribir_buffer
    add r2, r2, #1
    b calcular_largo

escribir_buffer:
    mov r7, #4
    swi 0

    // Escribir lo viejo debajo
    cmp r5, #0
    beq cerrar_archivo   // si no había contenido viejo, saltar

    mov r7, #4
    mov r0, r6
    ldr r1, =buffer_ranking
    mov r2, r5
    swi 0

cerrar_archivo:
    // Cerrar archivo
    mov r0, r6
    mov r7, #6
    swi 0

    pop {r4-r7, lr}
    bx lr

error_archivo:
    pop {r4-r7, lr}
    bx lr
    .fnend

////////////////////////////////////////////////////////

copiar_espacio_nombre_a_ranking:
    .fnstart
    push {r4-r7, lr}

    // 1. Limpiar el buffer ranking
    ldr r2, =ranking      // inicio del buffer
    mov r3, #0
    mov r4, #32           // tamaño del buffer, ajustar si es distinto

limpiar_buffer:
    strb r3, [r2], #1
    subs r4, r4, #1
    bne limpiar_buffer

    // 2. Reiniciar punteros
    ldr r1, =espacio_nombre  // origen
    ldr r2, =ranking         // destino

copiar_loop:
    ldrb r4, [r1], #1
    cmp r4, #10              // quitar '\n'
    beq copiar_loop
    strb r4, [r2], #1
    cmp r4, #0
    bne copiar_loop

    // 3. Volver una posición para sobrescribir el 0 con un espacio
    sub r2, r2, #1
    mov r4, #' '
    strb r4, [r2], #1

    // 4. Convertir el valor numérico en R0 a texto en R1 = puntero actual (R2)
    ldr r0,=tiempo_juego
    ldr r0, [r0]
    mov r1, r2
    bl convertir_entero_a_cadena

    pop {r4-r7, lr}
    bx lr
    .fnend


////////////////////////////////////////////////////////

// Convierte un número (en R0) a string en R1 
convertir_entero_a_cadena:
    push {r2-r5, lr}
    //extrae centenas
    mov r2, r0          // r2 = número original
    mov r3, #100
    udiv r4, r2, r3     // centenas
    strb r4, [r1]
    add r1, r1, #1
    mul r5, r4, r3
    sub r2, r2, r5
    //extrae decenas
    mov r3, #10
    udiv r4, r2, r3     // decenas
    strb r4, [r1]
    add r1, r1, #1
    mul r5, r4, r3
    sub r2, r2, r5

    strb r2, [r1]       // unidades
    add r1, r1, #1
    //agrega una 's' al final del valor obtenido
    mov r0, #'s'
    strb r0, [r1]
    add r1, r1, #1

    mov r0, #10         // salto de línea
    strb r0, [r1]
    add r1, r1, #1

    mov r0, #0
    strb r0, [r1]

    // Convertir ASCII
    sub r1, r1, #5  //retrocede al incio de la cadena numerica
    ldrb r2, [r1]
    add r2, r2, #'0' //convierte ASCII
    strb r2, [r1] //guarda
    //repite con los demas valores
    ldrb r2, [r1, #1]
    add r2, r2, #'0'
    strb r2, [r1, #1]
    ldrb r2, [r1, #2]
    add r2, r2, #'0'
    strb r2, [r1, #2]

    pop {r2-r5, lr}
    bx lr
/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

// guarda el tiempo inicial en la etiqueta tiempo inicial
// en los primero bit del byte [0...3] guarda los segundo
// en los ultimos bit dek byte [4..7] furada os microsegundos
//
calcular_tiempo_Inicio:
.fnstart
    push {r0,r1,lr}
    ldr r0, =tiempoInicio     //etiqueta definida en .data con 8 spaces
    mov r1, #0
    mov r7, #78             // syscall de gettimeofday
    swi 0

    pop {r0,r1,lr}
    bx lr
.fnend

// realiza lo mismo que calcular_tiempo_Incial pero pensado para el final del juego 
// con el adicional que calcula el tiempo de juego del usuario y desando el resultado en r2
// OPCIONAL: SI EN NECESARIO GUARDAR EN UN ETIQUETA
//
// R2 RESULTADO DE TIEMPO DE JUEGO
//
calcular_tiempo_de_juego:
.fnstart
    push {r0,r1,lr}
    ldr r0, =tiempoFinal    //etiqueta definida en .data con 8 spaces
    mov r1, #0
    mov r7, #78             // syscall de gettimeofday
    swi 0

    ldr r1,=tiempoInicio
    ldr r2,[r1]
    ldr r1, =tiempoFinal
    ldr r3, [r1]
    sub r3, r3, r2

    pop {r0,r1,lr}
    bx lr
.fnend


/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

pasar_ascii_a_numero:
    push {r2-r5, lr}

    mov r2, #0
    mov r3, #10

convertir_loop:
    ldrb r4, [r0], #1
    cmp r4, #0
    beq fin_conversion

    // Convertir el carácter ASCII a su valor numérico
    sub r4, r4, #'0'

    // Multiplicar el resultado actual por 10 y añadir el nuevo dígito
    mul r2, r3
    add r2, r2, r4

    b convertir_loop

fin_conversion:
    mov r0, r2              // Mover el resultado a r0 para retornarlo
    pop {r2-r5, lr}
    bx lr

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

convertir_minas:
.fnstart
	push {r0,r1,lr}
	mov r0,r7
	ldr r1,=buffer
	bl numero_a_ascii
	ldr r0,=buffer
	ldrb r2,[r0]
	pop {r0,r1,lr}
	bx lr
.fnend
////////////////////////////////////////////////////////


numero_a_ascii:
.fnstart
    push {r2-r7, lr}

    cmp r0, #0
    bne convertir

    @ Caso especial: número 0
    mov r2, #'0'
    strb r2, [r1]
    mov r2, #0
    strb r2, [r1, #1]
    b fin

convertir:
    mov r2, r1           @ r2: inicio del buffer
    add r1, r1, #10      @ r1: final temporal del buffer (para escribir al revés)
    mov r3, #0           @ contador de dígitos

loop_dividir:
    mov r4, #10
    udiv r5, r0, r4      @ r5 = cociente
    mls r6, r5, r4, r0  @ r6 = r0 - (r5 * 10) ? resto
    add r6, r6, #'0'     @ convertir a ASCII
    sub r1, r1, #1
    strb r6, [r1]        @ escribir carácter
    mov r0, r5           @ actualizar número
    cmp r0, #0
    bne loop_dividir

@ Copiar los caracteres del final temporal al inicio real del buffer
copiar_ascii:
    ldrb r3, [r1], #1
    strb r3, [r2], #1
    cmp r3, #0
    bne copiar_ascii

fin:
    pop {r2-r7, lr}
    bx lr
.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////

casillas_restantes:
.fnstart
   push {r0,lr}
   sub r0,r12,r11
   ldr r1,=buffer
   bl numero_a_ascii

   ldr r0,=mensaje_minas_restante
   bl print
   ldr r0,=buffer
   bl print
   ldr r0,=mensaje_de_salto_de_linea
   bl print

  
   pop {r0,lr}
   bx lr
.fnend

/////////////////////////////////////////////////////////

////////////////////////////////////////////////////////


.global main


main:

	bl mostrar_bienvenida

	bl pedir_nombre

	bl pedir_nivel

	bl pedir_tamanio

	bl configurar_juego
	
	bl calcular_tiempo_Inicio
	
	// mostrar mensaje de empezo el juego
	bl empezo_el_juego

ciclo_juego:

	cmp r11,r12
	beq ganaste

	//cantidad de casilla necesaria para ganar
	bl casillas_restantes

	bl configurar
		
	bl mostrar_mapa

	bl pedir_columna_y_fila

	bl verificar_celda_repetida

	bl configurar_matriz_bomba

	//es mina?
	bl verificar_mina
	// si es mina , pierde
	cmp r6, #1
	beq perdiste

	bl calcular_minas_cercanas

	bl convertir_minas

	bl modificar_matriz

	add r11,r11,#1

	b ciclo_juego

