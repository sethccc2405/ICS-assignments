	.orig x3000
	.sub GETALPHA ; You must declare each of your subroutines after .orig.
	LEA R0, PROMPT
	PUTS
	JSR GETALPHA ; EACH CALL TO GETALPHA GETS ONE CHARACTER
	JSR GETALPHA ;Calling it again gets a second character.
	HALT
PROMPT .stringz "Enter two letters: " ; Note there MUST be a single space after the :
;Your GETALPHA routine should follow.

GETALPHA

  ;save registers: R7, R2, R1
	
	ST R1, GA_SR1
	ST R2, GA_SR2
	ST R3, GA_SR3
	ST R4, GA_SR4
	ST R5, GA_SR5
	ST R6, GA_SR6
	ST R7, GA_SR7


	
	;Load constants
	LD R2, GA_N95 ; R1 <- negative underscore
	
	LD R3, GA_N65 ; 
	LD R4, GA_N90 ;
	LD R5, GA_N97 ;
	LD R6, GA_N122 ;
	
	
	
TOP
	GETC
	
	;Check for newline
	ADD R1, R0, #-10 
	BRZ END 
	
	;check for underscore
	ADD R1, R0, R2
	BRZ PRINT
	
	;check for < A
	;if R0 < A go back to top.
	ADD R1, R0, R3
	BRN	TOP
	;check for <= Z
	;if R0 <= Z branch to PRINT.
	ADD R1, R0, R4
	BRNZ PRINT
	;check for < a
	;if R0 < a go back to top.
	ADD R1, R0, R5
	BRN TOP
	
	;check for <= z
	;if R0 > z branch to top.
	ADD R1, R0, R6
	BRP TOP
	;
	
	
PRINT
	OUT

END
	
	
	
	;restore registers
	LD R1, GA_SR1
	LD R2, GA_SR2
	LD R3, GA_SR3
	LD R4, GA_SR4
	LD R5, GA_SR5
	LD R6, GA_SR6
	LD R7, GA_SR7
	
	RET
GA_SR1 .fill 0
GA_SR2 .fill 0
GA_SR3 .fill 0
GA_SR4 .fill 0
GA_SR5 .fill 0
GA_SR6 .fill 0
GA_SR7 .fill 0

GA_N95 .fill -95

GA_N65 .fill -65
GA_N90 .fill -90
GA_N97 .fill -97
GA_N122 .fill -122