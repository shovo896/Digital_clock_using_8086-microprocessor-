
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
                   
; add your code here   
;Digital clock 
HH DB 12 
MM DB 59
SS DB 59 
DATA ENDS 

;CODE SEGMENT 

CODE SEGMENT 
ASSUME CS:CODE ,DS:DATA 



START:
    MOV AX,DATA 
    MOV DS ,AX 
    
MAIN LOOP:
    ;DISPLAY TIME 
    CALL DISPLAY_TIME 
    
    
    CALL DISPLAY_1SEC 
    
    ; 1 INCREMENT SECONDS 
    
    INC SS 
    CMP SS,60 
    JL SKIP_MIN 
    MOV SS,0 
    INC MM 
    
    
SKIP_MIN :
    CMP MM,60 
    JL SKIP_HOUR 
    MOV MM,0
    INC HH 
    
SKIP_HOUR:
    CMP HH,24
    JL CONTINUE 
    MOV HH,0
    
CONTINUE:
    JMP MAIN_LOOP 
    
    
    
    
 ;SUBORDINATE DISPLAY TIME 
 DISPALY_TIME PROC 
    MOV AH,0
    MOV AL,0
    INT 10H 
    ;DISPLAY 10H
    
    MOV AL,AH 
    CALL PRINT+_TWO_DIGITS 
    
    
    ;PRINT ':'
    
    MOV DL,':'
    MOV AH,02H
    INT 21H 
    
    MOV AL,MM 
    CALL PRINT_TWO_DIGITS 
    
    
    MOV DL,':'
    MOV AH,02H 
    
    INT 21H 
    
    
    ;DISPLAY SS 
    MOV AL,SS 
    CALL PRINT_TWO_DIGITS 
    
    
    MOV DL,0DH 
    MOV AH,02H 
    INT 21H 
    
    MOV DL ,0DH 
    MOV AH,02H 
    INT 21H  
    RET
 DISPLAY_TIME ENDP 
 
 
 PRINT_TWO_DIGITS PROC 
    MOV AH,0 
    MOV BL,10 
    DIV BL 
    ADD AL,30H 
    MOV DL,AL 
    MOV AH,02H 
    INT 21H 
    MOV AL,AH 
    ADD AL,30H 
    MOV DL,AL 
    INT 21H 
    RET 
PRINT_TWO_DIGITS ENDP 
 
 DELAY_1SEC PROC 
    MOV CX,0FFFFH 
D1:
  NOP 
  LOOP D1
  RET 
DELAY_1SEC ENDP 
 
 
 
 
CODE ENDS 
END START 
    
    





