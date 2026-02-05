ORG 0000H

MOV R0,#40H        ; Read pointer
MOV R1,#40H        ; Write pointer
MOV R7,#20H        ; 32 bytes (40H–5FH)

SCAN:
    MOV A,@R0
    CJNE A,#0FFH,KEEP
    SJMP NEXT

KEEP:
    MOV @R1,A
    INC R1

NEXT:
    INC R0
    DJNZ R7,SCAN

MOV A,#00H

FILL:
    CJNE R1,#60H,STORE
    SJMP END

STORE:
    MOV @R1,A
    INC R1
    SJMP FILL

END:
SJMP END
END
