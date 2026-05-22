; Trovare il valore minimo della LISTA maggiore di 20
LISTA     DCD     10, 25, 50, 18, 21
DIM       EQU     5
COSTANTE  EQU     20

          LDR     R1, =LISTA
          MOV     R2, #DIM
          MOV     R5, #52

CICLO     
          CMP     R2, #0
          BEQ     FINE

          LDR     R4, [R1], #4
          SUB     R2, R2, #1


          CMP     R4, #COSTANTE
          BLE     CICLO


          CMP     R4, R5
          BGE     CICLO

          MOV     R5, R4
          B       CICLO

FINE      
          LDR     R3, =INDIRIZZO
          STR     R5, [R3]

INDIRIZZO FILL    4

