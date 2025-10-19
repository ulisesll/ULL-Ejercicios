				TITLE Programa para evaluar la expresión E = (4 * A * B) - (C * C)
				PAGE 60, 132

Include Macros.inc

; Prototipos de funciones del sistema operativo
GetStdHandle	PROTO	Flujo:DWORD
ReadConsoleW	PROTO	Flujo:DWORD, Cadena:DWORD, Caracteres:DWORD, CaracteresLeidos:DWORD, ReservadoParaUsoFuturo:DWORD
WriteConsoleW	PROTO	Flujo:DWORD, Cadena:DWORD, Caracteres:DWORD, CaracteresEscritos:DWORD, ReservadoParaUsoFuturo:DWORD

				.DATA
E				QWORD	?			; Variable para almacenar el resultado de la expresión
A				QWORD	?			; Variable para almacenar el valor de A
B				QWORD	?			; Variable para almacenar el valor de B
C				QWORD	?			; Variable para almacenar el valor de C
MenEnt01		WORD	'P', 'r', 'o', 'p', 'o', 'r', 'c', 'i', 'o', 'n', 'e', ' ', 'e', 'l', ' ', 'v', 'a', 'l', 'o', 'r', ' ', 'd', 'e', ' ', 'A', ':', ' '
MenEnt02		WORD	'P', 'r', 'o', 'p', 'o', 'r', 'c', 'i', 'o', 'n', 'e', ' ', 'e', 'l', ' ', 'v', 'a', 'l', 'o', 'r', ' ', 'd', 'e', ' ', 'B', ':', ' '
MenEnt03		WORD	'P', 'r', 'o', 'p', 'o', 'r', 'c', 'i', 'o', 'n', 'e', ' ', 'e', 'l', ' ', 'v', 'a', 'l', 'o', 'r', ' ', 'd', 'e', ' ', 'C', ':', ' '
MenSal01		WORD	'E', 'l', ' ', 'v', 'a', 'l', 'o', 'r', ' ', 'd', 'e', ' ', 'E', ' ', 'e', 's', ':', ' '

; Variables requeridas por las funciones del sistema operativo
ManejadorE		QWORD	?
ManejadorS		QWORD	?
Caracteres		QWORD	?
Texto			WORD	13 DUP(?)
SaltoLinea		WORD	13, 10	; Retorno de carro y nueva línea

STD_OUTPUT		EQU		-11		; Constante para la salida estándar (Consola)
STD_INPUT		EQU		-10		; Constante para la entrada estándar (Consola)

				.CODE
Principal		PROC
				; Reservar espacio en la pila (tercera unidad)
				SUB		RSP, 40

				; Obtener los manejadores de entrada y salida estándar
				MOV		RCX, STD_INPUT			; Primer argumento: entrada estándar
				CALL	GetStdHandle
				MOV		ManejadorE, RAX
				MOV		RCX, STD_OUTPUT			; Primer argumento: salida estándar
				CALL	GetStdHandle
				MOV		ManejadorS, RAX

				; Solicitar el valor de A
				MOV		RCX, ManejadorS			; Primer argumento: Manejador de la salida estándar
				LEA		RDX, MenEnt01			; Segundo argumento: Dirección del mensaje
				MOV		R8, LENGTHOF MenEnt01	; Tercer argumento: Número de caracteres a escribir
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres escritos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	WriteConsoleW
				POP		R10						; Limpiar la pila
				; Leer el valor de A
				MOV		RCX, ManejadorE			; Primer argumento: Manejador de la entrada estándar
				LEA		RDX, Texto				; Segundo argumento: Dirección de la variable a leer
				MOV		R8, LENGTHOF Texto		; Tercer argumento: Número de caracteres a leer
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres leídos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	ReadConsoleW
				POP		R10						; Limpiar la pila
				; Convertir el valor leído a número y almacenarlo en A
				MacroCadenaAEntero	Texto, A

				; Solicitar el valor de B
				MOV		RCX, ManejadorS			; Primer argumento: Manejador de la salida estándar
				LEA		RDX, MenEnt02			; Segundo argumento: Dirección del mensaje
				MOV		R8, LENGTHOF MenEnt02	; Tercer argumento: Número de caracteres a escribir
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres escritos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	WriteConsoleW
				POP		R10						; Limpiar la pila
				; Leer el valor de B
				MOV		RCX, ManejadorE			; Primer argumento: Manejador de la entrada estándar
				LEA		RDX, Texto				; Segundo argumento: Dirección de la variable a leer
				MOV		R8, LENGTHOF Texto		; Tercer argumento: Número de caracteres a leer
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres leídos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	ReadConsoleW
				POP		R10						; Limpiar la pila
				; Convertir el valor leído a número y almacenarlo en B
				MacroCadenaAEntero	Texto, B

				; Solicitar el valor de C
				MOV		RCX, ManejadorS			; Primer argumento: Manejador de la salida estándar
				LEA		RDX, MenEnt03			; Segundo argumento: Dirección del mensaje
				MOV		R8, LENGTHOF MenEnt03	; Tercer argumento: Número de caracteres a escribir
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres escritos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	WriteConsoleW
				POP		R10						; Limpiar la pila
				; Leer el valor de C
				MOV		RCX, ManejadorE			; Primer argumento: Manejador de la entrada estándar
				LEA		RDX, Texto				; Segundo argumento: Dirección de la variable a leer
				MOV		R8, LENGTHOF Texto		; Tercer argumento: Número de caracteres a leer
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres leídos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	ReadConsoleW
				POP		R10						; Limpiar la pila
				; Convertir el valor leído a número y almacenarlo en C
				MacroCadenaAEntero	Texto, C

				; Calcular  E= (4 * A * B) - (C * C)

				; Multiplicar 4 * A
				MOV		RAX, 4					; Cargar el valor 4 en RAX
				IMUL	A						; Multiplicar RAX por A (RAX = 4 * A)
				; Multiplicar el resultado por B
				IMUL	B						; Multiplicar RAX por B (RAX = 4 * A * B)

				; Guardar el resultado temporalmente en RBX
				MOV		RBX, RAX				; RBX = 4 * A * B

				; Calcular C * C
				MOV		RAX, C					; Cargar el valor de C en RAX
				IMUL	C						; Multiplicar RAX por C (RAX = C * C)

				; Restar (C * C) del resultado anterior (4 * A * B)
				SUB		RBX, RAX				; RBX = (4 * A * B) - (C * C)

				; Almacenar el resultado final en E
				MOV		E, RBX					; E = (4 * A * B) - (C * C)

				; Mostrar el resultado en la pantalla
				MOV		RCX, ManejadorS			; Primer argumento: Manejador de la salida estándar
				LEA		RDX, MenSal01			; Segundo argumento: Dirección del mensaje
				MOV		R8, LENGTHOF MenSal01	; Tercer argumento: Número de caracteres a escribir
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres escritos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	WriteConsoleW
				POP		R10						; Limpiar la pila
				; Convertir el valor de E a cadena y almacenarlo en Texto
				MacroEnteroACadena	E, Texto, Caracteres
				; Mostrar el valor de E en la pantalla
				MOV		RCX, ManejadorS			; Primer argumento: Manejador de la salida estándar
				LEA		RDX, Texto				; Segundo argumento: Dirección del mensaje
				MOV		R8, LENGTHOF Texto		; Tercer argumento: Número de caracteres a escribir
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres escritos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	WriteConsoleW
				POP		R10						; Limpiar la pila

				;Mostrar un salto de línea en la pantalla
				MOV		RCX, ManejadorS			; Primer argumento: Manejador de la salida estándar
				LEA		RDX, SaltoLinea			; Segundo argumento: Dirección del mensaje
				MOV		R8, LENGTHOF SaltoLinea	; Tercer argumento: Número de caracteres a escribir
				LEA		R9, Caracteres			; Cuarto argumento: Dirección para almacenar el número de caracteres escritos
				MOV		R10, 0
				PUSH	R10						; Quinto argumento: Reservado para uso futuro
				CALL	WriteConsoleW
				POP		R10						; Limpiar la pila

				; Recuperar el espacio de la pila
				ADD		RSP, 40

				MOV		RAX, 0					; Código de salida 0
				RET								; Retornar al sistema operativo
Principal		ENDP
				END