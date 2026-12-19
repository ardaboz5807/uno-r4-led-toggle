.syntax unified
.cpu cortex-m4
.thumb
.text

@ r0 holds the register address, r1 its value, and r2 the bit mask.
@ ORR sets bits. MVN followed by AND clears them without changing the rest.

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
  @ PWPR is an 8-bit register, so use byte loads and stores.
  ldr r0, =0x40040D03

  @ Clear B0WI (bit 7) so we can change PFSWE.
  ldrb r1, [r0]
  mov r2, #128
  mvn r2, r2
  and r1, r2
  strb r1, [r0]

  @ Set PFSWE (bit 6) to allow pin configuration writes.
  ldrb r1, [r0]
  mov r2, #64
  orr r1, r2
  strb r1, [r0]

  bx lr

.thumb_func
gpioauswaehlen:
  @ D12 (P110): clear PMR (bit 16) to use the pin as GPIO.
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #65536
  mvn r2, r2
  and r1, r2
  str r1, [r0]

  bx lr

.thumb_func
ledauswaehlen:
  @ Set PDR (bit 2) to make D12 an output.
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #4
  orr r1, r2
  str r1, [r0]

  bx lr

.thumb_func
ledan:
  @ Set PODR (bit 0) to drive D12 high and turn the LED on.
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #1
  orr r1, r2
  str r1, [r0]

  bx lr

.thumb_func
ledaus:
  @ Clear PODR to drive D12 low and turn the LED off.
  ldr r0, =0x40040868
  ldr r1, [r0]
  mov r2, #1
  mvn r2, r2
  and r1, r2
  str r1, [r0]

  bx lr

.thumb_func
tasteauswaehlen:
  @ D10 (P112): clear PMR and PDR (bits 16 and 2) for GPIO input.
  ldr r0, =0x40040870
  ldr r1, [r0]

  ldr r2, =65540
  mvn r2, r2
  and r1, r2

  @ Enable the internal pull-up (PCR, bit 4).
  mov r2, #16
  orr r1, r2

  str r1, [r0]
  bx lr

.thumb_func
knopflesen:
  @ Read PIDR (bit 1). Pressing the button connects D10 to GND.
  ldr r0, =0x40040870
  ldr r1, [r0]
  mov r2, #2
  and r1, r2
  cmp r1, #2
  beq nichtdruck       @ High means released.
  bne druck            @ Low means pressed.

druck:
  mov r0, #1           @ Return 1 to C for a press.
  b end

nichtdruck:
  mov r0, #0           @ Return 0 when released.

end:
  bx lr
