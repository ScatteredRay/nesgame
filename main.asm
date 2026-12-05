.segment "HEADER"
.byte "N", "E", "S", $1A
.byte $02 ; Size of PRG Rom / 16kb
.byte $01 ; Size of CHG Rom / 8kb
.byte $00
.byte $09 ; nes 2.0 format

.segment "STARTUP"
start:
lda #$01
reset: ; Execution starts at reset
lda #$02
irq:
lda #$03
nmi:
lda #$05
lda #$08
lda #$0F
adc #01
brk

.segment "VECTORS"
.word nmi
.word reset
.word irq

.segment "CHARS"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"