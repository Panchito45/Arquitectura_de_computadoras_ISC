#include <avr/io.h>

.section .text
.global main

main:
    ; =========================================================
    ; 1. CONFIGURACIÓN DE PUERTOS
    ; =========================================================
    ; Configurar PB0, PB1 y PB2 como SALIDAS (LEDs del péndulo)
    sbi _SFR_IO_ADDR(DDRB), PB0
    sbi _SFR_IO_ADDR(DDRB), PB1
    sbi _SFR_IO_ADDR(DDRB), PB2

    ; Configurar PC4 y PC5 como ENTRADAS (Switches)
    cbi _SFR_IO_ADDR(DDRC), PC4
    cbi _SFR_IO_ADDR(DDRC), PC5

    ; Habilitar Pull-ups internas en PC4 y PC5
    ; (Estado por defecto = 1 / Switch activado a GND = 0)
    sbi _SFR_IO_ADDR(PORTC), PC4
    sbi _SFR_IO_ADDR(PORTC), PC5

MAIN_LOOP:
    ; --- Paso 1: Enciende LED 1 (PB0) ---
    ldi r16, (1 << PB0)
    out _SFR_IO_ADDR(PORTB), r16
    rcall DELAY_DINAMICO

    ; --- Paso 2: Enciende LED 2 (PB1) ---
    ldi r16, (1 << PB1)
    out _SFR_IO_ADDR(PORTB), r16
    rcall DELAY_DINAMICO

    ; --- Paso 3: Enciende LED 3 (PB2) ---
    ldi r16, (1 << PB2)
    out _SFR_IO_ADDR(PORTB), r16
    rcall DELAY_DINAMICO

    ; --- Paso 4: Enciende LED 2 de regreso (PB1) ---
    ldi r16, (1 << PB1)
    out _SFR_IO_ADDR(PORTB), r16
    rcall DELAY_DINAMICO

    rjmp MAIN_LOOP


; =========================================================
; SUBRUTINA DE RETARDO ADAPTATIVO POR SWITCHES
; =========================================================
DELAY_DINAMICO:
    ; Valor de retardo por defecto (Velocidad media)
    ldi r18, 0x15

    ; --- Verificar Switch Lento en PC4 ---
    ; sbic salta la siguiente línea si el pin lee un 0 (switch a GND)
    sbic _SFR_IO_ADDR(PINC), PC4
    rjmp CHECAR_RAPIDO
    ldi r18, 0x45                   ; Retardo largo -> Secuencia Lenta

CHECAR_RAPIDO:
    ; --- Verificar Switch Rápido en PC5 ---
    sbic _SFR_IO_ADDR(PINC), PC5
    rjmp INICIAR_DELAY
    ldi r18, 0x04                   ; Retardo corto -> Secuencia Rápida

INICIAR_DELAY:
DELAY1:
    ldi r19, 0xFF
DELAY2:
    ldi r20, 0xFF
DELAY3:
    subi r20, 1
    brne DELAY3
    subi r19, 1
    brne DELAY2
    subi r18, 1
    brne DELAY1
    ret