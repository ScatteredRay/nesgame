.segment "INESHDR"
.byte "N", "E", "S", $1A
.byte $02 ; Size of PRG Rom / 16kb
.byte $01 ; Size of CHG Rom / 8kb
.byte $00
.byte $08 ; nes 2.0 format

ppustatus2002 = $2002

.segment "CODE"
init:
; https://www.nesdev.org/wiki/Init_code
sei
cld

ldx #$40
stx $4017 ; APU frame IRQ

ldx #$ff
txs ; I guess this is supposed to store #$01FF somehow

;inx ; quicker way to set to 0
ldx #$00

stx $2000 ; disable NMI
stx $2001 ; disable rendering
stx $4010 ; disable DMC IRQ

;TODO: Mapper setup goes here?

bit ppustatus2002 ; reading PPUStatus clears it
@waitvblank: ; @label has scope till next label
bit ppustatus2002
bpl @waitvblank
; We have about 30k cycles before the second vblank? The nesdev init code clears memory.
@waitvblank2:
bit ppustatus2002
bpl @waitvblank2

brk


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
jmp init
brk

.segment "VECTORS"
.word nmi
.word reset
.word irq

.segment "CHR"
