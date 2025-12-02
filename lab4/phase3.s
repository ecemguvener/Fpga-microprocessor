;My programs current functionality is:
;Phase 1: In this phase the coe code only uses 1 key that interacts with the board via if the key pressed is correct it flashes green traffic lights but if its wrong such as any other key pressed other than 1 it outputs/flashes red and amber on the board(Right side of the board traffic lights).

;Phase 2: In this phase I have added 2 types of sounds which indicates memory game winning and losing cases. 

;Phase 3 
TRAFFIC EQU &FFF      ; traffic lights on the board
KEYPAD  EQU &FF2      ; keypad buttons
BUZZER  EQU &FFD      ; buzzer control
BUSY    EQU &FF3      ; buzzer busy flag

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
    SUB ZERO          ; check if it's not zero
    JNE CHECK         ; if a key is pressed → go check it
    JMP WAIT          ; otherwise keep waiting

CHECK
    ; check if the key pressed is the correct one
    SUB CORRECTKEY
    JNE WRONG         ; if not equal → wrong key
    JMP RIGHT         ;In this phase the coe code only uses 1 key that interacts with the board via if the key pressed is correct it flashes green traffic lights but if its wrong such as any other key pressed other than 1 it outputs/flashes red and amber on the board(Right side of the board traffic lights). otherwise → correct key

RIGHT
    ; flash green to show the pressed key is correct, yayyy
    LDA GREEN
    STA TRAFFIC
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
ZERO        DEFW 0
ONE         DEFW 1
DEL         DEFW &00FF     ; delay length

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

;To make the word WON
;Character  W: 
;f + e + d + i + l + b + c
;binary: 
NUMBER 001001000111110
;011111000100100S
;hex: 0x3E24
DIGIT1 EQU &FFA
W DEFW 0x3E24

;Character O:
; a + f + e + d + b + c
;111111000000000
;hex: 0x7E00
DIGIT2 EQU &FF9
O DEFW 0x7E00


;Character N:
;f + e + h + m + b + c
;binary: 011011001000011(Adding dp as will indicate .,period.)
;hex: 0x3643

DIGIT3 EQU &FF7
N DEFW 0x3643

;To make the word LOST
;Character L:
;f + e + d
;binary: 000111000000000
;hexX: 0x0E00

;Character O: 
; a + f + e + d + b + c
;binary: 011111000100100
;hex: 0x3E24

;Character S:
;a + f + g1 + g2 + c + d 
;binary: 101101110000000
;hex: 0x5B80

;Character T:
;a + i + l 
;binary: 100000000100101(Adding dp as will indicate .,period.)
;hex: 0x20121
