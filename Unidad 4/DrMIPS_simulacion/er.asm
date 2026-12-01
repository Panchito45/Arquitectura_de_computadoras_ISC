
# Inicializacion de registros
add $1, $0, $0      # $1 = 0 (termino anterior)
li  $2, 1           # $2 = 1 (termino actual)
li  $3, 5           # $3 = 5 (termino que queremos calcular)
li  $4, 1           # $4 = 1 (decremento)

# Comprobar si n = 0
beq $3, $0, zero

# Bucle principal
loop:
beq $3, $4, out     # Si n = 1, termina

add $5, $1, $2      # $5 = termino anterior + actual
add $1, $2, $0      # Actualizar termino anterior
add $2, $5, $0      # Actualizar termino actual

sub $3, $3, $4      # Decrementar contador
beq $0, $0, loop    # Regresar al bucle

# Caso especial: F(0) = 0
zero:
add $2, $0, $0

out:
