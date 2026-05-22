; Data una Lista quanti sono compresi tra 10 e 50 
LISTA     DCD     5, 15, 30, 55, 50
DIM       EQU     5
RISULTATO DCD     0
COSTANTE  EQU     10
COSTANTE2 EQU     50

          LDR     R1, =LISTA
          MOV     R2, #DIM
          MOV     R3, #0 ;CONTATORE

CICLO     CMP     R2, #0
          BEQ     FINE

          LDR     R4, [R1], #4
          SUB     R2, R2, #1
          CMP     R4, #COSTANTE
          BLT     CICLO

          CMP     R4, #COSTANTE2
          BGT     CICLO

          ADD     R3, R3, #1

          B       CICLO

FINE      

          LDR     R4, =RISULTATO
          STR     R3, [R4]

