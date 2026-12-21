;Custom code 2026 Levi D. Smith <developer@levidsmith.com> for Knox Game Design
PlayC4Note:
  LDA #$01
  STA $4015       ; Enable pulse channel 1

  LDA #%10011111  ; 50% duty, constant volume, volume 15
  STA $4000       ; volume and duty

  LDA #$AB        ; timer low byte
  STA $4002  

  LDA #$01
  STA $4003       ; timer high bits and length

  RTS

PlayC5Note:
  LDA #$01
  STA $4015       ; Enable pulse channel 1

  LDA #%10011111  ; 50% duty, constant volume, volume 15
  STA $4000       ; volume and duty

  LDA #$D5        ; timer low byte
  STA $4002  

  LDA #$00
  STA $4003       ; timer high bits and length

  RTS
