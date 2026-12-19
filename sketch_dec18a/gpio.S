.syntax unified
.cpu cortex-m4
.thumb
.text

.global schutz
.global gpioauswaehlen
.global ledauswaehlen
.global ledan
.global ledaus
.global knopflesen
.global tasteauswaehlen
.global blinkenanaus

.thumb_func
schutz:
  ldr r0, =0x40040D03
  
  @Bit 7 auf 0 setzen (BOWI)
  ldrb r1, [r0]
  mov r2, #128
  mvn r2, r2
  and r1, r2
  strb r1, [r0]

  @Bit 6 auf 1 setzen (PFSWE)
  ldrb r1, [r0]
  mov r2, #64
  orr r1, r2
  strb r1, [r0]
  @Schreibschutz aufgehoben

  bx lr

.thumb_func
gpioauswaehlen:
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #65536
  mvn r2, r2
  and r1, r2
  str r1, [r0]

  bx lr

.thumb_func
ledauswaehlen:
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #4
  orr r1, r2
  str r1, [r0]

  bx lr

.thumb_func
ledan:
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #1
  orr r1, r2
  str r1, [r0]

  bx lr

.thumb_func
ledaus:
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #1
  mvn r2, r2
  and r1, r2
  str r1, [r0] 

  bx lr  


.thumb_func
tasteauswaehlen:
  ldr r0, =0x40040870
  ldr r1, [r0]

  ldr r2, =65540
  mvn r2, r2
  and r1, r2

  @ Bit 4 setzen (Pull-up)
  mov r2, #16
  orr r1, r2

  str r1, [r0]
  bx lr

.thumb_func
knopflesen:
  ldr r0, =0x40040870
  ldr r1, [r0]
  mov r2, #2
  and r1, r2
  cmp r1, #2
  beq nichtdruck
  bne druck

druck:
  mov r0, #1
  b end

nichtdruck:
  mov r0, #0

end:
  bx lr    
