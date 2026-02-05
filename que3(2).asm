ORG 0000H

MOV R0,30H     ; R0 = contents of 30H (40H)
MOV A,@R0      ; Indirect addressing
MOV R2,A       ; Store result

HERE: SJMP HERE
END
