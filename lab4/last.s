;My programs current functionality is:
;Phase 1: In this phase the coe code only uses 1 key that interacts with the board via if the key pressed is correct it flashes green traffic lights but if its wrong such as any other key pressed other than 1 it outputs/flashes red and amber on the board(Right side of the board traffic lights).

;Phase 2: In this phase I have added 2 types of sounds which indicates memory game winning and losing cases. 

;Phase 3: Added all the characters needed to display winning: WON and losing: LOST

;Phase 4: Added a 3,2,1 counter every time the user loses and wins also in the start too which gets displayed on the digits.

;Phase 5: Adding reset so that it clear all digits, turn off all lights, stop any beep and jump back to start. 

;Phase 6: Added loops to make the countdown values delayed. 

;Phase 7: Added the traffic sequence red -> amber -> green.

;Phase 8: Finally made the winning condition and traffic sequence work together. The sequence is red -> amber -> green. The winning condition is that when red pressed the user wins because the red traffic light indicates that the cars are stopped so the pedestrians can cross. So pressing the keypad means pedestrians crossing. When the sequence is amber or green the pedestrians shouldn't cross as they will get run over. So when the user pressed the keypad they lose and LOST will be displayed. 

;Phase 9:

TRAFFIC EQU &FFF      ; traffic lights on the board
KEYPAD  EQU &FF2      ; keypad buttons
BUZZER  EQU &FFD      ; buzzer control
BUSY    EQU &FF3      ; buzzer busy flag

ORG &000
JMP START             ; jump to the start of the program

ORG &010
START


;THIS IS THE COUNTDOWN FOR THE GAME TO START. 3,2,1 START

; COUNTDOWN 3
LDA ZERO
STA DIGIT2
STA DIGIT3
STA DIGIT4
LDA THREE
STA DIGIT1

LDA BIGDELAY
LOOPINNER1
SUB ONE ;sub 1 until it's 0. 
JNE LOOPINNER1

LDA BIGDELAY
LOOPINNER2
SUB ONE
JNE LOOPINNER2

LDA BIGDELAY
LOOPINNER3
SUB ONE
JNE LOOPINNER3


; COUNTDOWN 2
LDA TWO
STA DIGIT1

LDA BIGDELAY
LOOPINNER4
SUB ONE
JNE LOOPINNER4

LDA BIGDELAY
LOOPINNER5
SUB ONE
JNE LOOPINNER5

LDA BIGDELAY
LOOPINNER6
SUB ONE
JNE LOOPINNER6


; COUNTDOWN 1
LDA ONE_CHAR
STA DIGIT1

LDA BIGDELAY
LOOPINNER7
SUB ONE
JNE LOOPINNER7

LDA BIGDELAY
LOOPINNER8
SUB ONE
JNE LOOPINNER8 

LDA BIGDELAY
LOOPINNER9
SUB ONE
JNE LOOPINNER9


; TRAFFIC LIGHT TIMING GAME STARTS HERE 
; RED → AMBER → GREEN
; Player must press ONLY during RED

;RED LIGHTS
LDA RED
STA TRAFFIC
LDA BIGDELAY
RED_WAIT
    ; check for key press during RED
    LDA KEYPAD
    SUB ZERO
    JNE RIGHT     ; pressed during RED = WIN!
    
    LDA BIGDELAY
    SUB ONE
    STA BIGDELAY
    JNE RED_WAIT


;AMBER LIGHTS
LDA AMBER
STA TRAFFIC
LDA BIGDELAY
AMBER_WAIT
    ; check for key press during AMBER
    LDA KEYPAD
    SUB ZERO
    JNE WRONG     ; pressed during AMBER = LOSE!
    
    LDA BIGDELAY
    SUB ONE
    STA BIGDELAY
    JNE AMBER_WAIT


;GREEN LIGHTS
LDA GREEN
STA TRAFFIC
; Wait for user to press ANY key during GREEN = LOSE
GREENWAIT
    LDA KEYPAD
    SUB ZERO
    JNE WRONG          ; key pressed during GREEN = LOSE!
    
    ; Check for reset button (SW-A)
    LDA &FF0           ; read simple buttons
    SUB ZERO           ; is it zero (not pressed)?
    JEQ GREENWAIT      ; if zero, keep waiting
    JMP START          ; if NOT zero (pressed), restart
    
; turn on the RED light
LDA RED
STA TRAFFIC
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
    SUB ZERO          ; check if it's not zero
    JNE CHECK         ; if a key is pressed → go check it
    
    ;Reset 
    LDA &FF0           ; read simple buttons
    SUB ONE            ; is bit 0 (SW-A) = 1 ?
    JNE WAIT           ; if not pressed, keep waiting
    JMP RESET          ; if pressed → reset everything
    
    
    JMP WAIT          ; otherwise keep waiting
RESET
    ; clear all 7-segment digits
    LDA ZERO
    STA DIGIT1
    STA DIGIT2
    STA DIGIT3
    STA DIGIT4
   

    ; turn off traffic lights
    STA TRAFFIC

    ; (optional) stop buzzer if playing
    STA BUZZER

    JMP START        ; return to start of program
    
CHECK
    ; check if the key pressed is the correct one
    SUB CORRECTKEY
    JNE WRONG         ; if not equal → wrong key
    JMP RIGHT         ;In this phase the coe code only uses 1 key that interacts with the board via if the key pressed is correct it flashes green traffic lights but if its wrong such as any other key pressed other than 1 it outputs/flashes red and amber on the board(Right side of the board traffic lights). otherwise → correct key

RIGHT
    ; flash green to show the pressed key is correct, yayyy
    LDA GREEN
    STA TRAFFIC

;Resetting the digits so avoid getting overwritten. 
    LDA ZERO
    STA DIGIT1
    STA DIGIT2
    STA DIGIT3
    STA DIGIT4

    ;Displaying WON on the digits when it's right 
    LDA W
    STA DIGIT1
    LDA O
    STA DIGIT2
    LDA N
    STA DIGIT3

    ; play winning beep
WINBEEP_WAIT ; Waiting for buzzer to be free , loads win beep which then sends it to buzzer and waits until sound ednss.

    LDA BUSY          ; wait until buzzer not busy
    SUB ZERO
    JNE WINBEEP_WAIT
    LDA WINBEEP       ; load winning sound
    STA BUZZER        ; play it
WINPLAY
    LDA BUSY          ; wait for buzzer to finish
    SUB ZERO
    JNE WINPLAY

RDL ;Delays for right user key inputs 
    LDA DEL
RDL2
    SUB ONE
    JNE RDL2          ; small delay for flash
    JMP START         ; start again going back to the start by looping back 

WRONG
    ; flash amber to show the pressed key is wrong!!
    LDA RED
    STA TRAFFIC

;Resetting the digits so avoid getting overwritten. 

    LDA ZERO
    STA DIGIT1
    STA DIGIT2
    STA DIGIT3
    STA DIGIT4

    ;Displaying LOST on the digits when it's right 
    LDA L
    STA DIGIT1
    LDA O
    STA DIGIT2
    LDA S
    STA DIGIT3
    LDA T
    STA DIGIT4

    ; play fail beep
FAIL_WAIT
    LDA BUSY          ; wait until buzzer ready
    SUB ZERO
    JNE FAIL_WAIT
    LDA FAILBEEP      ; load fail sound
    STA BUZZER        ; play it, storing it 
FAILPLAY
    LDA BUSY          ; wait until done
    SUB ZERO
    JNE FAILPLAY

WDL ; Delays for wrong key
    LDA DEL
WDL2
    SUB ONE
    JNE WDL2          ; small delay for flash
    JMP START         ; restart game



ORG &100

THREE DEFW 0X4F ;Using in the countdowns
TWO DEFW 0X5B ;Using in the countdowns
ONE_CHAR    DEFW 0X06 ;Using in the countdowns
BIGDELAY	DEFW 	&FFFF ; bigger delay then DEL 
ZERO        DEFW 0
ONE         DEFW 1
DEL         DEFW &FFFF     ; delay length

RED         DEFW &048C     ; red light pattern
GREEN       DEFW &0131     ; green light pattern
AMBER       DEFW &2042     ; amber light pattern which I havent used yest.

; WIN CASE YAY High-pitched BEEP (mode=1, duration=4, octave=6, note=5)
WINBEEP     DEFW &8465     ; (1<<15) + (4<<8) + (6<<4) + 5
; LOST CASE Lower BEEP more like a boop sound   (mode=1, duration=4, octave=4, note=1)
FAILBEEP    DEFW &8441     ; (1<<15) + (4<<8) + (4<<4) + 1

CORRECTKEY  DEFW &0002     ; example: key "1"


;To show digits on LED:
;Digits are from Digit 5, 4, 3, 2, 1
;BINARY IS FROM RIGHT TO LEFT !!!!!!

;To make the word WON
;Character  W: 
;f + e + d + i + l + b + c
;binary: 0001001000111110
;hex: 0x123E
;Saved it as digit 1 for readability! 
DIGIT1 EQU &FFA
W DEFW 0x123E

;Character O:
; a + f + e + d + b + c
;binary: 000000000111111
;hex: 0x3F
DIGIT2 EQU &FF9
O DEFW 0x3F

;Character N:
;f + e + h + m + b + c
;binary: 0110000100110110 (Adding dp as will indicate .,period.)
;hex: 0x6136
DIGIT3 EQU &FF8
N DEFW 0x6136

;To make the word LOST
;Character L:
;f + e + d
;binary:0000000000111000 
;hexX: 0x0038
L DEFW 0x0038

;Character O: 
; a + f + e + d + b + c
;binary: 000000000111111
;hex: 0x3F

;Character S:
;a + f + g1 + g2 + c + d 
;binary: 000000011101101
;hex: 0xED
S DEFW 0xED

;Character T:
;a + i + l 
;binary: 0101001000000001(Adding dp as will indicate .,period.)
;hex: 0x5201
DIGIT4 EQU &FF7
T DEFW 0x5201
