; Scorrere l’array ARRAY applicando:
; - moltiplicazione per 2 agli elementi in posizione dispari
; - divisione per 2 agli elementi in posizione pari
; Sommare tutti i valori ottenuti 
ARRAY     DCD     10, 20, 30, 40, 50, 60, 70, 80
TOTALE    DCD     0

          LDR     R1, =ARRAY
          MOV     R2,#0 //contatore
          MOV     R10,#0

CICLO     LDR     R5, [R1], #4
          ADD     R2,R2,#1
          ANDS    R6, R2, #1
          LSLNE   R5,R5,#1
          LSREQ   R5,R5,#1
          ADD     R10,R10,R5

CONTROLLO CMP     R2,#8
          BNE     CICLO

          LDR     R7, =TOTALE
          STR     R10, [R7]
