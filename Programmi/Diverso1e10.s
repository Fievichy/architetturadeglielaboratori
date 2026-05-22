;Data la lista contare tutti i numeri diversi da 1 e 10
LISTA     DCD     10,20,12,12,5,1,5,1
DIM       EQU     8
COSTANTE  EQU     1
COSTANTE2 EQU     10
INDIRIZZO FILL    4

          LDR     R1, =LISTA
          MOV     R2, #DIM
          MOV     R4, #0

CICLO     CMP     R2, #0
          BEQ     FINE

          LDR     R3, [R1], #4
          SUBS    R2, R2,#1

          CMP     R3, #COSTANTE
          BEQ     CICLO

          CMP     R3, #COSTANTE2
          BEQ     CICLO

          ADDS    R4, R4, #1

          B       CICLO

FINE      LDR     R5, =INDIRIZZO
          STR     R4, [R5]

