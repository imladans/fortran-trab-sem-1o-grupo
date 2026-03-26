! ============================================================
! Programa 3: Primeiros 11 Números da Sequência de Fibonacci
! ============================================================
PROGRAM fibonacci
    IMPLICIT NONE

    INTEGER, PARAMETER :: N = 11
    INTEGER :: fib(N)
    INTEGER :: i

    ! Condições iniciais
    fib(1) = 0
    fib(2) = 1

    ! Calcula os próximos termos
    DO i = 3, N
        fib(i) = fib(i-1) + fib(i-2)
    END DO

    ! Exibe os resultados
    PRINT *, "=== Sequência de Fibonacci (primeiros", N, "termos) ==="
    DO i = 1, N
        PRINT '(A, I2, A, I6)', "  F(", i, ") = ", fib(i)
    END DO

    PRINT *, "=== Fim do Programa 3 ==="
END PROGRAM fibonacci
