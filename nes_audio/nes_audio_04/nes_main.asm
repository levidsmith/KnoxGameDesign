; Original template code from NerdyNights tutorial
; https://nerdy-nights.nes.science/
; Modified NES audio demo 2026 Levi D. Smith for Knox Game Design 
  .inesprg 1   ; 1x 16KB PRG code
  .ineschr 1   ; 1x  8KB CHR data
  .inesmap 0   ; mapper 0 = NROM, no bank swapping
  .inesmir 1   ; background mirroring
  
;;;;;;;;;;;;;;;

  .bank 0
  .org $C000 

  .include "nes_init.asm"

Forever:
  JMP Forever     ;jump back to Forever, infinite loop

  .include "nes_audio.asm"
  .include "nes_nmi.asm"

;;;;;;;;;;;;;;  
  
  
  
  .bank 1
  .org $E000

  .include "nes_data.asm"

  .org $FFFA     ;first of the three vectors starts here
  .dw NMI        ;when an NMI happens (once per frame if enabled) the 
                   ;processor will jump to the label NMI:
  .dw RESET      ;when the processor first turns on or is reset, it will jump
                   ;to the label RESET:
  .dw 0          ;external interrupt IRQ is not used in this tutorial
  
  
;;;;;;;;;;;;;;  
  
  
  .bank 2
  .org $0000
  .incbin "alphanum.chr"   ;includes 8KB graphics file from SMB1
