;Data la lista contare tutti i numeri minori di 5, pari a 5 e maggiori di 5
LISTA    DCD     1,2,3,4,5,6,7,8,9,10,11,12,13
DIM      EQU     13
COSTANTE EQU     5
MIN      FILL    4
MAG      FILL    4
UGU      FILL    4

         LDR     R1, =LISTA
         MOV     R2, #DIM
         MOV     R4, #0
         MOV     R5,#0
         MOV     R6,#0

CICLO    CMP     R2, #0
         BEQ     FINE

         LDR     R3, [R1], #4
         SUB     R2, R2, #1

         CMP     R3, #COSTANTE
         BGT     MAGGIORE

         BLT     MINORE

         ADDS    R6, R6, #1

         B       CICLO

MAGGIORE ADDS    R4, R4, #1
         B       CICLO

MINORE   ADDS    R5, R5,#1
         B       CICLO

FINE     LDR     R7, =MIN
         LDR     R8, =MAG
         LDR     R9,= UGU
         STR     R4, [R8]
         STR     R5, [R7]
         STR     R6, [R9]

