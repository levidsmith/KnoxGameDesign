;Custom code 2026 Levi D. Smith <developer@levidsmith.com> for Knox Game Design

controller_state_a .rs 1
controller_state_b .rs 1
controller_state_start .rs 1
controller_state_up .rs 1
controller_state_down .rs 1
controller_state_left .rs 1
controller_state_right .rs 1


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

;Ignore Select
  LDA $4016


; Check Start press
ReadStart:
  LDA $4016
  AND #%00000001
  BEQ ReleasedStart   

;Check if Start is already pressed
  LDA #$01
  CMP controller_state_start
  BEQ ReadStartDone

PressedStart:
  JSR StartPressed

  LDA #$01
  STA controller_state_start
  JMP ReadStartDone

ReleasedStart:
  LDA #$00
  STA controller_state_start
  JMP ReadStartDone

ReadStartDone:        ; handling this button is done


; Check Up press
ReadUp:
  LDA $4016
  AND #%00000001
  BEQ ReleasedUp   

;Check if Up is already pressed
  LDA #$01
  CMP controller_state_up
  BEQ ReadUpDone

PressedUp:
  JSR UpPressed

  LDA #$01
  STA controller_state_up
  JMP ReadUpDone

ReleasedUp:
  LDA #$00
  STA controller_state_up
  JMP ReadUpDone

ReadUpDone:        ; handling this button is done

ReadDown:
  LDA $4016       ; 
  AND #%00000001  ; 
  BEQ ReleasedDown   

;Check if Down is already pressed
  LDA #$01
  CMP controller_state_down
  BEQ ReadDownDone

PressedDown:
  JSR DownPressed

  LDA #$01
  STA controller_state_down
  JMP ReadDownDone

ReleasedDown:
  LDA #$00
  STA controller_state_down
  JMP ReadDownDone

ReadDownDone:        ; handling this button is done

ReadLeft:
  LDA $4016
  AND #%00000001
  BEQ ReleasedLeft   

;Check if Left is already pressed
  LDA #$01
  CMP controller_state_left
  BEQ ReadLeftDone

PressedLeft:
  JSR LeftPressed

  LDA #$01
  STA controller_state_left
  JMP ReadLeftDone

ReleasedLeft:
  LDA #$00
  STA controller_state_left
  JMP ReadLeftDone

ReadLeftDone:        ; handling this button is done


ReadRight:
  LDA $4016
  AND #%00000001
  BEQ ReleasedRight   

;Check if Right is already pressed
  LDA #$01
  CMP controller_state_right
  BEQ ReadRightDone

PressedRight:
  JSR RightPressed

  LDA #$01
  STA controller_state_right
  JMP ReadRightDone

ReleasedRight:
  LDA #$00
  STA controller_state_right
  JMP ReadRightDone

ReadRightDone:        ; handling this button is done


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

;Set note type to pulse
  LDA #$00
  STA note_type

  JSR PlayNote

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

;Set note type to triangle 
  LDA #$01
  STA note_type

  JSR PlayNote

  RTS

StartPressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'T' tile to background
  LDA #$1D
  STA $2007

;Set note type to noise 
  LDA #$02
  STA note_type

  JSR PlayNote

  RTS


UpPressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'U' tile to background
  LDA #$1E
  STA $2007

;Check note_index bounds
  LDA note_index
  CMP #$07
  BEQ UpPressedDone

;Increase note index by one
  LDA note_index 
  CLC
  ADC #$01 
  STA note_index 

UpPressedDone:
  RTS

DownPressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'D' tile to background
  LDA #$0D
  STA $2007

;Check note_index bounds
  LDA note_index
  CMP #$00
  BEQ DownPressedDone
 
;Decrease note index by one
  DEC note_index

DownPressedDone:
  RTS

LeftPressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'L' tile to background
  LDA #$15
  STA $2007

  LDA #%00000000  ; set noise mode bit to 0
  STA noise_mode

LeftPressedDone:
  RTS


RightPressed:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$82
  STA $2006             ; write the low byte of $2000 address

;Write 'R' tile to background
  LDA #$1B
  STA $2007

  LDA #%10000000  ; set noise mode bit to 1
  STA noise_mode

RightPressedDone:
  RTS


ControllerDone:

DisplayNoteIndex:
;Set PPU to read
  LDA $2002             ; read PPU status to reset the high/low latch
  LDA #$20
  STA $2006             ; write the high byte of $2000 address
  LDA #$84
  STA $2006             ; write the low byte of $2000 address

;Write note_index value to background

DisplayC4:
  LDA note_index 
  CMP #$00
  BNE DisplayC4Done

  LDA #$0C
  STA $2007
  LDA #$04
  STA $2007
DisplayC4Done:

DisplayD4:
  LDA note_index 
  CMP #$01
  BNE DisplayD4Done

  LDA #$0D
  STA $2007
  LDA #$04
  STA $2007
DisplayD4Done:

DisplayE4:
  LDA note_index 
  CMP #$02
  BNE DisplayE4Done

  LDA #$0E
  STA $2007
  LDA #$04
  STA $2007
DisplayE4Done:

DisplayF4:
  LDA note_index 
  CMP #$03
  BNE DisplayF4Done

  LDA #$0F
  STA $2007
  LDA #$04
  STA $2007
DisplayF4Done:

DisplayG4:
  LDA note_index 
  CMP #$04
  BNE DisplayG4Done

  LDA #$10
  STA $2007
  LDA #$04
  STA $2007
DisplayG4Done:

DisplayA4:
  LDA note_index 
  CMP #$05
  BNE DisplayA4Done

  LDA #$0A
  STA $2007
  LDA #$04
  STA $2007
DisplayA4Done:

DisplayB4:
  LDA note_index 
  CMP #$06
  BNE DisplayB4Done

  LDA #$0B
  STA $2007
  LDA #$04
  STA $2007
DisplayB4Done:

DisplayC5:
  LDA note_index 
  CMP #$07
  BNE DisplayC5Done

  LDA #$0C
  STA $2007
  LDA #$05
  STA $2007
DisplayC5Done:


