.orig x3000
.sub FINDLAST
.sub FINDCHAR
.sub STRCAT
.sub TOUPPER
JSR TOUPPER
JSR TOUPPER ;Yes call it twice.
PUTS
HALT


FINDLAST

	ST R1,FL_SR1
	ST R2,FL_SR2
	ST R3,FL_SR3
	; remove R2 contents
	AND R2,R2,#0
FINDLAST_LOOP
	;load R0 value into R3
	LDR R3,R0,#0
	; create loop that goes until it hits NULL
	; check if R3 is NULL
	AND R1,R1,#0
	ADD R1,R1,R3
	BRZ FINDLAST_BOT
	;clear R2
	AND R2,R2,#0
	;R2<-R1
	ADD R2,R1,#0
	;increment R0 by 1 (to check next char)
	ADD R0,R0,#1
	BRNZP FINDLAST_LOOP
	;decrement R0 by 1 (go back 1)
	
	
FINDLAST_BOT
	

	ADD R0,R0,#-1
	
FINDLAST_END
	
	LD R1,FL_SR1
	LD R2,FL_SR2
	LD R3,FL_SR3
	RET
	
	FL_SR1 .fill 0
	FL_SR2 .fill 0
	FL_SR3 .fill 0


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

FINDCHAR

	ST R1,FC_SR1
	ST R2,FC_SR2
	ST R3,FC_SR3
	ST R4,FC_SR4
	
	;R0 char LOCKED, made negative for easy check
	;R1 string address LOCKED
	;R2 string char value holder
	;R3 counter
	;R4 junk
	

	NOT R0,R0
	ADD R0,R0,#1
	
	AND R3,R3,#0
	ADD R3,R3,#-1
	;must check if empty string (-1)
	;if char not found, (-1)
	; loop comparing each char in string until selected char found
	
FINDCHAR_LOOP
	ADD R3,R3,#1
	AND R2,R2,#0
	
	LDR R2,R1,#0 ; put current string val into R2
	
	ADD R4,R2,R0 ; checks if same value
		
	BRZ FINDCHAR_BOT ; check if the same
	
	ADD R2,R2,#0 ; checks if R2 is null (end)
	BRZ FINDCHAR_INVALID ;check if not found
	
	ADD R1,R1,#1
	BRNZP FINDCHAR_LOOP
	
	
FINDCHAR_BOT

	AND R0,R0,#0
	ADD R0,R0,R3
	BRNZP FINDCHAR_END
	
FINDCHAR_INVALID
	AND R0,R0,#0
	ADD R0,R0,#-1
	BRNZP FINDCHAR_END

FINDCHAR_END
	
	LD R1,FC_SR1
	LD R2,FC_SR2
	LD R3,FC_SR3
	LD R4,FC_SR4
	
	RET
	
	FC_SR1 .fill 0
  FC_SR2 .fill 0
  FC_SR3 .fill 0
	FC_SR4 .fill 0
	
	;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
STRCAT

	ST R1,SC_SR1
	ST R2,SC_SR2
	ST R3,SC_SR3
	ST R4,SC_SR4
	ST R7,SC_SR7
	
	;R0 holds address str1
	;R1 holds address str2
	;R2 goes through str addresses
	;R3 holds value of current str
	;R4 0
	
	AND R2,R2,#0
	AND R3,R3,#0
	AND R4,R4,#0
	; find end of str1
	ADD R2,R2,R0
	JSR FINDLAST
	
	ADD R3,R2,R4 ;R3 <- R2
	ADD R2,R0,R4 ;R2 <- R0
	ADD R0,R3,R4 ;R0 <- R3
	; R1 has str2
	; R2 has end of str1
	
STR_LOOP

	ADD R2,R2,#1
	LDR R3,R1,#0
	STR R3,R2,#0
	
	 
	ADD R1,R1,#1

	ADD R3,R3,#0
	BRZ STRCAT_BOT
	
	
	BRNZP STR_LOOP
	;check if 0
	
	; overwrite null with beginning of str2
	; loop through str2 until null
	; add null
	
	;make sure still works with empty strs
	;make sure to append 0 at end

STRCAT_BOT
	ADD R2,R2,#1
	STR R4,R2,#0
; add a null 

STRCAT_END

	LD R1,SC_SR1
	LD R2,SC_SR2
	LD R3,SC_SR3
	LD R4,SC_SR4
	LD R7,SC_SR7
	
	RET
	
	SC_SR1 .fill 0
	SC_SR2 .fill 0
	SC_SR3 .fill 0
	SC_SR4 .fill 0
	SC_SR7 .fill 0
	
	;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
	TOUPPER
	
	ST R1,TU_SR1
	ST R2,TU_SR2
	ST R3,TU_SR3
	ST R4,TU_SR4
	ST R5,TU_SR5
	ST R6,TU_SR6
	
	; R0 initial string
	; R1 string current char 
	; R2 value from string
	; R3 calculations/junk
	; R4 AND mask (DF, 1101 1111)
	; 
	
	AND R1,R1,#0
	AND R2,R2,#0
	AND R3,R3,#0
	LD R4,TU_MASK
	LD R5,TU_N97
	LD R6,TU_N122
	
	ADD R1,R1,R0 ; where to start string current

	
TU_LOOP
	LDR R2,R1,#0
	
	;check if >96, <123 (if not, loop, try again)
	ADD R3,R2,R5
	BRN TU_SKIP
	
	ADD R3,R2,R6
	BRP TU_SKIP
	
	;mask 
	AND R2,R2,R4
	STR R2,R1,#0
	
TU_SKIP
	
	ADD R1,R1,#1
	LDR R3,R1,#0
	ADD R3,R3,#0
	BRZ TU_BOT
	
	BRNZP TU_LOOP
	


	; if ascii value < 97, loop back
	; if value > 122, loop back
	
	; flip "6th bit" (AND 1101 1111) 
	;subtract 32 (to make make uppercase)
	; store in place of lowercase char
	;loop back
	
	TU_BOT
	
	TU_END	
	
	LD R1,TU_SR1
	LD R2,TU_SR2
	LD R3,TU_SR3
	LD R4,TU_SR4
	LD R5,TU_SR5
	LD R6,TU_SR6
	
	RET
	
	TU_SR1 .fill 0
	TU_SR2 .fill 0
	TU_SR3 .fill 0
	TU_SR4 .fill 0
	TU_SR5 .fill 0
	TU_SR6 .fill 0
	
	TU_MASK .fill 0xDF
	TU_N97 .fill -97
	TU_N122 .fill -122