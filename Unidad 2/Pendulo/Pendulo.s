; ===================================================
; Pendulo con ATmega328P
; ===================================================

.include "m328pdef.inc"  

.org 0x0000
    rjmp reset

reset:
    ; Configurar la pila (Stack Pointer)
    ldi r16, low(RAMEND)
    out SPL, r16
    ldi r16, high(RAMEND)
    out SPH, r16
    rjmp main

main:
    ; ----- Configurar PB0, PB1 y PB2 como salida -----
    sbi _SFR_IO_ADDR(DDRB), 0  
    sbi _SFR_IO_ADDR(DDRB), 1  
    sbi _SFR_IO_ADDR(DDRB), 2  

MAIN_LOOP:
    ; ----- Encender LED (PB0) -----
    sbi _SFR_IO_ADDR(PORTB), 0 
    rcall DELAY                

    ; ----- Apagar LED (PB0) -----
    cbi _SFR_IO_ADDR(PORTB), 0 
    rcall DELAY                

    ; ----- Encender LED (PB1) -----
    sbi _SFR_IO_ADDR(PORTB), 1 
    rcall DELAY                

    ; ----- Apagar LED (PB1) -----
    cbi _SFR_IO_ADDR(PORTB), 1 
    rcall DELAY                

    ; ----- Encender LED (PB2) -----
    sbi _SFR_IO_ADDR(PORTB), 2 
    rcall DELAY                

    ; ----- Apagar LED (PB2) -----
    cbi _SFR_IO_ADDR(PORTB), 2 
    rcall DELAY                

    ; ----- Encender LED (PB1) -----
    sbi _SFR_IO_ADDR(PORTB), 1 
    rcall DELAY                

    ; ----- Apagar LED (PB1) -----
    cbi _SFR_IO_ADDR(PORTB), 1 
    rcall DELAY                

    rjmp MAIN_LOOP             

; ===================================================
; Rutina de Retardo (Delay)
; ===================================================
DELAY:
    ldi R18, 0x10              
DELAY1:
    ldi R19, 0xFF              
DELAY2:
    ldi R20, 0xFF              
DELAY3:
    subi R20, 1                
    brne DELAY3                
    subi R19, 1                
    brne DELAY2                
    subi R18, 1                
    brne DELAY1                
    ret                        