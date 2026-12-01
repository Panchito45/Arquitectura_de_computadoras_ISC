#define F_CPU 16000000UL
#include <avr/io.h>
#include <stdint.h>

void UART_init(void) {
    uint16_t ubrr = 103; // 9600 baudios con F_CPU = 16 MHz (U2X0 = 0)
    UCSR0A = 0;
    UBRR0H = (uint8_t)(ubrr >> 8);
    UBRR0L = (uint8_t)ubrr;
    UCSR0B = (1 << RXEN0) | (1 << TXEN0);
    UCSR0C = (1 << UCSZ01) | (1 << UCSZ00); // 8 bits de datos, sin paridad, 1 bit de paro (8N1)
}

void UART_transmit(uint8_t data) {
    while (!(UCSR0A & (1 << UDRE0))) {

    }
    UDR0 = data;
}

uint8_t UART_receive(void) {
    while (!(UCSR0A & (1 << RXC0))) {
       
    }
    return UDR0;
}

int main(void) {
    UART_init();

    while (1) {
        uint8_t dato = UART_receive();
        UART_transmit(dato);
    }
}