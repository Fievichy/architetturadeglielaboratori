; Data la lista sommare tutti i numeri compresi tra 10 e 20
LISTA     DCD     30,10,23,1,17,8,19,10
DIM       EQU     8
COSTANTE  EQU     10
COSTANTE1 EQU     20
INDIRIZZO FILL    4

          LDR     R1, =LISTA
          MOV     R2, #DIM
          MOV     R3, #0

CICLO     CMP     R2, #0
          BEQ     FINE

          LDR     R4, [R1], #4
          SUBS    R2,R2,#1

          CMP     R4, #COSTANTE
          BLT     CICLO

          CMP     R4, #COSTANTE1
          BGT     CICLO

          ADDS    R3,R3,R4

          B       CICLO

FINE      LDR     R5, =INDIRIZZO
          STR     R3, [R5]