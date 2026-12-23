;Custom code 2026 Levi D. Smith <developer@levidsmith.com> for Knox Game Design

note_index .rs 1
note_type .rs 1  
current_note_low .rs 1
current_note_high .rs 1

noise_mode .rs 1

PlayNote:

NoteC4:
  LDA note_index
  CMP #$00
  BNE NoteC4Done
  LDA #$AB
  STA current_note_low
  LDA #$01
  STA current_note_high
NoteC4Done:

NoteD4:
  LDA note_index
  CMP #$01
  BNE NoteD4Done
  LDA #$7C
  STA current_note_low
  LDA #$01
  STA current_note_high
NoteD4Done:

NoteE4:
  LDA note_index
  CMP #$02
  BNE NoteE4Done
  LDA #$52
  STA current_note_low
  LDA #$01
  STA current_note_high
NoteE4Done:

NoteF4:
  LDA note_index
  CMP #$03
  BNE NoteF4Done
  LDA #$3F
  STA current_note_low
  LDA #$01
  STA current_note_high
NoteF4Done:

NoteG4:
  LDA note_index
  CMP #$04
  BNE NoteG4Done
  LDA #$1C
  STA current_note_low
  LDA #$01
  STA current_note_high
NoteG4Done:

NoteA4:
  LDA note_index
  CMP #$05
  BNE NoteA4Done
  LDA #$FD
  STA current_note_low
  LDA #$00
  STA current_note_high
NoteA4Done:

NoteB4:
  LDA note_index
  CMP #$06
  BNE NoteB4Done
  LDA #$E1
  STA current_note_low
  LDA #$00
  STA current_note_high
NoteB4Done:

NoteC5:
  LDA note_index
  CMP #$07
  BNE NoteC5Done
  LDA #$D5
  STA current_note_low
  LDA #$00
  STA current_note_high
NoteC5Done:

; Switch to pulse or triangle based on note_type value 
  LDA note_type
  CMP #$00
  BEQ PlayPulseNote

  LDA note_type
  CMP #$01
  BEQ PlayTriangleNote

  LDA note_type
  CMP #$02
  BEQ PlayNoise

  RTS

PlayPulseNote:
  LDA #$01
  STA $4015       ; Enable pulse channel 1

  LDA #%10011111  ; 50% duty, constant volume, volume 15
  STA $4000       ; volume and duty

  LDA current_note_low        ; timer low byte
  STA $4002  

  LDA current_note_high 
  STA $4003       ; timer high bits and length

  RTS

PlayTriangleNote:
  LDA #%00000100
  STA $4015              ; Enable triangle channel 

  LDA #%01111111         ; linear counter flag and reload value
  STA $4008  

  LDA current_note_low   ; timer low byte
  STA $400A  

  LDA current_note_high 
  STA $400B              ; timer high bits and length

  RTS

PlayNoise:
  LDA #%00001000
  STA $4015              ; Enable noise channel 

  LDA #%00011111         ; length counter and volume
  STA $400C  

  LDA note_index         ; period based on selected index
  ORA noise_mode         ; noise mode (00000000 or 10000000) 
  STA $400E  

  LDA #%11111000         ; length counter load value
  STA $400F  

  RTS


