;Custom code 2026 Levi D. Smith <developer@levidsmith.com> for Knox Game Design

controller_state_a .rs 1
controller_state_b .rs 1

LatchController:
  LDA #$01
  STA $4016
  LDA #$00
  STA $4016       ; tell both the controllers to latch buttons


ReadA:
  LDA $4016       ; player 1 - A
  AND #%00000001  ; only look at bit 0
  BEQ ReleasedA   

;Check if A is already pressed
  LDA #$01
  CMP controller_state_a
  BEQ ReadADone

PressedA:
  JSR APressed

  LDA #$01
  STA controller_state_a
  JMP ReadADone

ReleasedA:
  LDA #$00
  STA controller_state_a
  JMP ReadADone

ReadADone:        ; handling this button is done


ReadB:
  LDA $4016       ; player 1 - B
  AND #%00000001  ; only look at bit 0
  BEQ ReleasedB   

;Check if B is already pressed
  LDA #$01
  CMP controller_state_b
  BEQ ReadBDone

PressedB:
  JSR BPressed

  LDA #$01
  STA controller_state_b
  JMP ReadBDone

ReleasedB:
  LDA #$00
  STA controller_state_b
  JMP ReadBDone

ReadBDone:        ; handling this button is done

  JMP ControllerDone

APressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'A' tile to background
  LDA #$0A
  STA $2007

;Play C4 note
  JSR PlayC4Note
  
  RTS

BPressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'B' tile to background
  LDA #$0B
  STA $2007

;Play C5 note
  JSR PlayC5Note

  RTS


ControllerDone:
