.orig x3000
.sub DIV
.sub MOD
.sub PRINTDEC
MAIN
JSR PRINTDEC
JSR PRINTDEC
HALT





;;;;;for testing!
; start of program
;	.orig x3000
;	.sub DIV
;MAIN
;	LD R1, X ;For testing only
;	LD R2, Y ;For testing only
;	JSR DIV
;	JSR DIV
;	HALT ;Run until you see the halt message
;X	.fill 1234 ;Change for testing
;Y .fill 400 ;Change for testing
;When you run the above you should see the number 3 in R0.
;You should also see the number 7 in R2 and the number 2 in R2

; divides R1 and R2 and puts result in R0
DIV
	; save registers 1,2
	ST R1,DIV_SR1
	ST R2,DIV_SR2
	
	
	;before loop code
	;turn R2 negative
	AND R0,R0,#0 ;;; check, sets R0 to 0
	NOT R2,R2
	ADD R2,R2,#1
	
	;;;;PRECONDITIONS
	
	; Larger number / number =0
	ADD R0,R1,R2
	BRN DIV_LARGER_DIVISOR ;;;;needs to set R0 as 0
	; x / 0 = -1
	ADD R0,R2,#0 ; checks if R2 = 0
	BRZ DIV_DIVIDE_ZERO ;;;; needs to set R0 as -1
	
	; x / 1 = x
	ADD R0,R2,#1 ; checks if R2 = -1 (R2 IS OPPOSITE ALREADY)
	BRZ DIV_DIVIDE_ONE ;;;; needs to set R0 as R1
	
	
	;set R0 back to 0
	AND R0,R0,#0
	
DIV_TOP
	ADD R0,R0,#1
	ADD R1,R1,R2
	BRZP DIV_TOP
	; once R1 is negative, decrement R0 for true quotient
	ADD R0,R0,#-1
	BRNZP DIV_BOTTOM

; Sets R0 PRECONDITIONS end values
DIV_LARGER_DIVISOR
	AND R0,R0,#0
	BRNZP DIV_BOTTOM
		
DIV_DIVIDE_ZERO
	AND R0,R0,#0
	ADD R0,R0,#-1
	BRNZP DIV_BOTTOM

DIV_DIVIDE_ONE
	AND R0,R0,#0
	ADD R0,R0,R1
	BRNZP DIV_BOTTOM
;


DIV_BOTTOM	
		
DIV_END		

; restore registers 1,2
	LD R1,DIV_SR1
	LD R2,DIV_SR2
	RET
	

DIV_SR1 .fill 0
DIV_SR2 .fill 0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

MOD
	; save registers 1,2
	ST R1,MOD_SR1
	ST R2,MOD_SR2
	
	
	;before loop code
	;turn R2 negative
	AND R0,R0,#0 ;;; check, sets R0 to 0
	NOT R2,R2
	ADD R2,R2,#1
	
	;;;;PRECONDITIONS
	
	; number / larger number = number
	ADD R0,R1,R2
	BRN MOD_LARGER_DIVISOR ;;;;needs to set R0 as R1
	;x % x = 0
	BRZ MOD_MOD_SAME
	; x % 0 = -1
	ADD R0,R2,#0 ; checks if R2 = 0
	BRZ MOD_MOD_ZERO ;;;; needs to set R0 as -1
	
	; x % 1 = 0
	ADD R0,R2,#1 ; checks if R2 = -1 (R2 IS OPPOSITE ALREADY)
	BRZ MOD_MOD_ONE ;;;; needs to set R0 as 0
	
	
	
	
	
	;set R0 back to 0
	AND R0,R0,#0
	
MOD_TOP
	;ADD R0,R0,#1 ;;; Don't need to keep counter for MOD
	ADD R1,R1,R2
	BRZP MOD_TOP
	;; backtrack one step backwards to get remainder
	;set R2 back positive
	NOT R2,R2
	ADD R2,R2,#1
	; add back to R1 to get remainder
	ADD R0,R1,R2
	
	
	
	BRNZP MOD_BOTTOM

; Sets R0 PRECONDITIONS end values
MOD_LARGER_DIVISOR
	AND R0,R0,#0
	ADD R0,R0,R1
	BRNZP MOD_BOTTOM
		
MOD_MOD_ZERO
	AND R0,R0,#0
	ADD R0,R0,#-1
	BRNZP MOD_BOTTOM

MOD_MOD_ONE
	AND R0,R0,#0
	BRNZP MOD_BOTTOM
;
MOD_MOD_SAME
	AND R0,R0,#0
	BRNZP MOD_BOTTOM

MOD_BOTTOM	
		
MOD_END		

; restore registers 1,2
	LD R1,MOD_SR1
	LD R2,MOD_SR2
	RET
	

MOD_SR1 .fill 0
MOD_SR2 .fill 0
;SUB1 DIV(R1,R2) ;Returns integer division R1/R2 -> R0



;INSERT PRECONDITIONS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



PRINTDEC
	; save registers 1,2,3,4,5
	ST R0,PRINTDEC_SR0
	ST R1,PRINTDEC_SR1
	ST R2,PRINTDEC_SR2
	ST R3,PRINTDEC_SR3
	ST R4,PRINTDEC_SR4
	ST R5,PRINTDEC_SR5
	ST R7,PRINTDEC_SR7
	;R5 <- 0
	;R3 <- 10000
	;R4 <- R0
	;R1 <- R0
	;R2 <- R3
	;{
	AND R5,R5,#0
	
	LD R3, PRINTDEC_N10000 
	ADD R4,R0,R5
	ADD R1,R0,R5
	ADD R2,R3,R5
	;}
	
	;R0 1234
	;R1 12345
	;R2 10
	;R3 10
	;R4 12345
	;R5 0
	
	
	; checks if R0 is 0
	ADD R0,R0,#0
	BRNP PRINTDEC_TOP
	LD R2, PRINTDEC_N48
	ADD R0,R0,R2 ; turns to ascii character
	OUT
	BRNZP PRINTDEC_END
	
PRINTDEC_TOP
	JSR DIV
	ADD R0,R0,#0
	BRZ PRINTDEC_SMALLER_DIVIDEND
	ADD R1,R0,R5		; R1 <- R0
	
	AND R2,R2,#0		; 
	ADD R2,R2,#10		;R2 <- 10
	JSR MOD
	LD R2, PRINTDEC_N48
	ADD R0,R0,R2 ; turns to ascii character
	OUT
PRINTDEC_SMALLER_DIVIDEND
	;shrink divisor
	ADD R1,R3,R5		;R1 <- R3
	
	AND R2,R2,#0		
	ADD R2,R2,#10		;R2 <- 10
	
	JSR DIV
	
	ADD R3,R0,R5
	ADD R1,R4,R5
	ADD R2,R3,R5
	; end shrink divisor

	
	;ADD R0,R2,#-1
	BRP PRINTDEC_TOP
	
	PRINTDEC_END		

; restore registers 0,1,2,3,4,5
	LD R0,PRINTDEC_SR0
	LD R1,PRINTDEC_SR1
	LD R2,PRINTDEC_SR2
	LD R3,PRINTDEC_SR3
	LD R4,PRINTDEC_SR4
	LD R5,PRINTDEC_SR5
	LD R7,PRINTDEC_SR7
	RET
	
PRINTDEC_N10000 .fill 10000
PRINTDEC_N48 .fill 48


PRINTDEC_SR0 .fill 0
PRINTDEC_SR1 .fill 0
PRINTDEC_SR2 .fill 0
PRINTDEC_SR3 .fill 10000
PRINTDEC_SR4 .fill 0
PRINTDEC_SR5 .fill 0
PRINTDEC_SR7 .fill 0