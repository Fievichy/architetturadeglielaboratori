; Calcolare la media della lista
LISTA     DCD     5, 22, 8, 14, 18, 30
DIM       EQU     6
INDIRIZZO FILL    4

          LDR     R1, =LISTA
          MOV     R2, #DIM
          MOV     R4, #0
          MOV     R6, #0


CICLO     CMP     R2, #0
          BEQ     DIVIDI

          LDR     R3, [R1], #4
          SUB     R2,R2, #1

          ADD     R4, R4, R3

          B       CICLO

DIVIDI    CMP     R4,#DIM
          BLE     FINE

          SUB     R4, R4, #DIM
          ADD     R6, R6, #1
          B       DIVIDI

FINE      LDR     R5, =INDIRIZZO
          STR     R6, [R5]


