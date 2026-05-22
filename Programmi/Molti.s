;moltiplica 9x3
MOLTI  FILL    4
       MOV     R1, #9
       MOV     R2, #3
       MOV     R3, #0

CICLO  CMP     R2, #0
       BEQ     FINE

       ADD     R3, R3,R1
       SUB     R2,R2, #1

       B       CICLO

FINE   LDR     R4, =MOLTI
       STR     R3, [R4]