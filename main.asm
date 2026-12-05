.segment "INESHDR"
.byte "N", "E", "S", $1A
.byte $02 ; Size of PRG Rom / 16kb
.byte $01 ; Size of CHG Rom / 8kb
.byte $00
.byte $08 ; nes 2.0 format

.segment "CODE"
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

.segment "CHR"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"
.byte "I", "N", "D", "Y"