; Calcolare la somma degli elementi in posizione pari e la sottrazione degli elementi in posizione dispari
; dell’array array
ARRAY       DCD     1,2,3,4,5,6,7,8
RISULTATO_P DCD     0
RISULTATO_D DCD     0

            LDR     R1, =ARRAY
            MOV     R2,#0 // contatore
            MOV     R3,#0 //somma pari
            MOV     R4,#0 //sottrazione dispari

CICLO       LDR     R5, [R1], #4
            ADD     R2, R2, #1
            ANDS    R6, R2, #1
            SUBNE   R4, R4, R5
            ADDEQ   R3,R3,R5

CONTROLLO   CMP     R2,#8
            BNE     CICLO

            LDR     R7, =RISULTATO_P
            LDR     R8, =RISULTATO_D
            STR     R3, [R7]
            STR     R4, [R8]



