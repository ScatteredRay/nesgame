.segment "INESHDR"
.byte "N", "E", "S", $1A
.byte $02 ; Size of PRG Rom / 16kb
.byte $01 ; Size of CHG Rom / 8kb
.byte $00
.byte $08 ; nes 2.0 format

ppuctrl2000 = $2000
ppumask2001 = $2001
ppustatus2002 = $2002
ppuaddr2006 = $2006
ppudata2007 = $2007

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

stx ppuctrl2000 ; disable NMI
stx ppumask2001 ; disable rendering
stx $4010 ; disable DMC IRQ

;TODO: Mapper setup goes here? NROM doesn't have any bankswitching to setup.

bit ppustatus2002 ; reading PPUStatus clears it
@waitvblank: ; @label has scope till next label
bit ppustatus2002
bpl @waitvblank
; We have about 30k cycles before the second vblank? The nesdev init code clears memory.

jsr initppu

@waitvblank2:
bit ppustatus2002
bpl @waitvblank2

begin:
ldx #$1e
stx ppumask2001 ; all rendering
jmp begin
brk

initppu:

initpalletebg:
ldx #>$3F00 ; hibyte
stx ppuaddr2006
ldx #<$3F00 ; lobyte
stx ppuaddr2006
ldx #0
@loop:
lda palettebg,x
sta ppudata2007
inx
cpx #(palettebg_end-palettebg)
bne @loop

initpalletefg:
ldx #>$3F10 ; hibyte
stx ppuaddr2006
ldx #<$3F10 ; lobyte
stx ppuaddr2006
ldx #0
@loop:
lda palettebg,x
sta ppudata2007
inx
cpx #(palettefg_end-palettefg)
bne @loop
rts

rts

;clear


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

.segment "RODATA"

palettebg:
.byte $0d, $01, $03, $1C ; 0
.byte $0d, $01, $03, $1C ; 1
.byte $0d, $01, $03, $1C ; 2
.byte $0d, $01, $04, $1C ; 3
palettebg_end:

palettefg:
.byte $0d, $01, $03, $1C ; 0
.byte $0d, $01, $03, $1C ; 1
.byte $0d, $01, $03, $1C ; 2
.byte $0d, $01, $03, $1C ; 3
palettefg_end:

.segment "VECTORS"
.word nmi
.word reset
.word irq

.segment "CHR"
