; Cercare nella LISTA il primo elemento uguale
; a 10 e salvare il suo indirizzo in
; INDIRIZZO. Se il valore non viene trovato,
; salvare -1.
LISTA     DCD     1,24,12,8,10,1,4,21,3,1,5,1
DIM       EQU     12
COSTANTE  EQU     10
INDIRIZZO FILL    4

          MOV     R1, #LISTA
          MOV     R2, #DIM
          MOV     R3, #INDIRIZZO

CICLO     LDR     R4, [R1]
          CMP     R4, #COSTANTE
          BEQ     ESCI
          SUBS    R2, R2, #1
          BGT     CICLO

          MOV     R1, #-1
ESCI      STR     R1, [R3]


