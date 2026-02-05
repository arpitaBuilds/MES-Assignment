ORG 0000H              ; Program start address

MOV A,#0AH             ; A = 10 (decimal)
MOV B,#64H             ; B = 100 (decimal)
MUL AB                 ; A:B = 10 × 100 = 1000 (03E8H)

MOV R0,#06H            ; R0 = 6
ADD A,R0               ; A = 1000 + 6 = 1006 (03EEH)

HERE: SJMP HERE        ; Stop execution (infinite loop)

END
