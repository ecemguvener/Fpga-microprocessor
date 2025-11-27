TRAFFIC EQU &FFF      ; traffic lights on the board
KEYPAD  EQU &FF2      ; keypad buttons

ORG &000
JMP START             ; jump to the start of the program

ORG &010
START
    ; turn on the RED light
    LDA RED
    STA TRAFFIC

    ; wait a little so the player sees it
D1
    LDA DEL
D1L
    SUB ONE
    JNE D1L

    ; turn the lights off
    LDA ZERO
    STA TRAFFIC

    ; wait until the player presses ANY key
WAIT
    LDA KEYPAD        ; read keypad
    SUB ZERO          ; check if it’s not zero
    JNE CHECK         ; if a key is pressed → go check it
    JMP WAIT          ; otherwise keep waiting

CHECK
    ; check if the key pressed is the correct one
    SUB CORRECTKEY
    JNE WRONG         ; if not equal → wrong key
    JMP RIGHT         ; otherwise → correct key

RIGHT
    ; flash green to show the pressed key is correct, yayyy
    LDA GREEN
    STA TRAFFIC

RDL ;Delays for right user key inputs 
    LDA DEL
RDL2
    SUB ONE
    JNE RDL2          ; small delay for flash
    JMP START         ; start again going back to the start by looping back 

WRONG
    ; flash amber to show the pressed key is wrong!!
    LDA AMBER
    STA TRAFFIC

WDL ; Delays for wrong key
    LDA DEL
WDL2
    SUB ONE
    JNE WDL2          ; small delay for flash
    JMP START         ; restart game

ORG &100
ZERO        DEFW 0
ONE         DEFW 1
DEL         DEFW &00FF     ; delay length

RED         DEFW &0080     ; red light pattern
GREEN       DEFW &0020     ; green light pattern
AMBER       DEFW &0040     ; amber light pattern

; change this to the REAL keypad value you want
; press a key → look at KEYPAD in Bennett → put value here
CORRECTKEY  DEFW &0002     ; example: key “1”
