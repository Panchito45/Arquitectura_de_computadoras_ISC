#include <avr/io.h>
#include <util/delay.h>
#include <stdint.h>


void mostrar_resultado(uint8_t valor) {

    // Apagar los 4 LEDs antes de colocar el nuevo resultado
    PORTB &= ~((1 << PORTB0) | (1 << PORTB1) | (1 << PORTB2));
    PORTD &= ~(1 << PORTD7);

    // bit 3 -> LED 1 -> PB0 -> valor 8
    if (valor & (1 << 3)) {
        PORTB |= (1 << PORTB0);
    }

    // bit 2 -> LED 2 -> PB1 -> valor 4
    if (valor & (1 << 2)) {
        PORTB |= (1 << PORTB1);
    }

    // bit 1 -> LED 3 -> PB2 -> valor 2
    if (valor & (1 << 1)) {
        PORTB |= (1 << PORTB2);
    }

    // bit 0 -> LED 4 -> PD7 -> valor 1
    if (valor & (1 << 0)) {
        PORTD |= (1 << PORTD7);
    }
}


int main(void) {

    uint8_t lecturaC;
    uint8_t lecturaD;

    uint8_t nibble1;
    uint8_t nibble2;

    uint8_t resultado;


    // =========================================================
    // CONFIGURACION DE ENTRADAS
    // =========================================================

    // PC0 - PC5 como entradas
    DDRC &= ~((1 << DDC0) |
              (1 << DDC1) |
              (1 << DDC2) |
              (1 << DDC3) |
              (1 << DDC4) |
              (1 << DDC5));

    // PD0 y PD1 como entradas
    DDRD &= ~((1 << DDD0) |
              (1 << DDD1));


    // Pull-up internos para los DIP switches
    PORTC |= ((1 << PORTC0) |
              (1 << PORTC1) |
              (1 << PORTC2) |
              (1 << PORTC3) |
              (1 << PORTC4) |
              (1 << PORTC5));

    PORTD |= ((1 << PORTD0) |
              (1 << PORTD1));


    // =========================================================
    // CONFIGURACION DE SALIDAS
    // =========================================================

    // PB0, PB1 y PB2 como salidas
    DDRB |= ((1 << DDB0) |
             (1 << DDB1) |
             (1 << DDB2));

    // PD7 como salida
    DDRD |= (1 << DDD7);


    // LEDs inicialmente apagados
    PORTB &= ~((1 << PORTB0) |
               (1 << PORTB1) |
               (1 << PORTB2));

    PORTD &= ~(1 << PORTD7);


    while (1) {

        // =====================================================
        // LEER LOS 8 DIP SWITCHES
        // =====================================================

        // Se invierten porque estamos usando pull-up:
        // DIP ON  -> queremos 1
        // DIP OFF -> queremos 0

        lecturaC = (uint8_t)(~PINC);
        lecturaD = (uint8_t)(~PIND);


        // =====================================================
        // FORMAR NIBBLE 1
        //
        // DIP 1 -> PC5 -> bit 3 -> 8
        // DIP 2 -> PC4 -> bit 2 -> 4
        // DIP 3 -> PC3 -> bit 1 -> 2
        // DIP 4 -> PC2 -> bit 0 -> 1
        // =====================================================

        nibble1 = (lecturaC >> 2) & 0x0F;


        // =====================================================
        // FORMAR NIBBLE 2
        //
        // DIP 5 -> PC1 -> bit 3 -> 8
        // DIP 6 -> PC0 -> bit 2 -> 4
        // DIP 7 -> PD0 -> bit 1 -> 2
        // DIP 8 -> PD1 -> bit 0 -> 1
        // =====================================================

        nibble2 = 0;

        if (lecturaC & (1 << PINC1)) {
            nibble2 |= (1 << 3);
        }

        if (lecturaC & (1 << PINC0)) {
            nibble2 |= (1 << 2);
        }

        if (lecturaD & (1 << PIND0)) {
            nibble2 |= (1 << 1);
        }

        if (lecturaD & (1 << PIND1)) {
            nibble2 |= (1 << 0);
        }


        // =====================================================
        // AND
        // =====================================================

        resultado = nibble1 & nibble2;

        mostrar_resultado(resultado);

        _delay_ms(500);


        // =====================================================
        // OR
        // =====================================================

        resultado = nibble1 | nibble2;

        mostrar_resultado(resultado);

        _delay_ms(500);


        // =====================================================
        // XOR
        // =====================================================

        resultado = nibble1 ^ nibble2;

        mostrar_resultado(resultado);

        _delay_ms(500);
    }


    return 0;
}