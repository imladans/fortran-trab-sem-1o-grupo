! ============================================================
! Programa 1: Noções Gerais - Principais Comandos em Fortran
! ============================================================
PROGRAM nocoes_gerais
    IMPLICIT NONE

    ! --- Declaração de variáveis ---
    INTEGER :: i, n
    REAL    :: x, y, soma
    LOGICAL :: flag
    CHARACTER(LEN=50) :: nome

    ! --- Entrada e Saída ---
    PRINT *, "=== Noções Gerais de Fortran ==="
    PRINT *, "Digite seu nome:"
    READ  *, nome
    PRINT *, "Olá, ", TRIM(nome), "!"

    ! --- Atribuição e operações aritméticas ---
    x = 10.5
    y = 3.2
    soma = x + y
    PRINT *, "x =", x, "  y =", y
    PRINT *, "x + y =", soma
    PRINT *, "x - y =", x - y
    PRINT *, "x * y =", x * y
    PRINT *, "x / y =", x / y
    PRINT *, "x ** 2 =", x ** 2

    ! --- Estrutura condicional IF ---
    flag = (x > y)
    IF (flag) THEN
        PRINT *, "x é maior que y"
    ELSE
        PRINT *, "x não é maior que y"
    END IF

    ! --- Estrutura de repetição DO ---
    PRINT *, "Contando de 1 a 5:"
    DO i = 1, 5
        PRINT *, "  i =", i
    END DO

    ! --- DO WHILE ---
    n = 1
    PRINT *, "Potências de 2 menores que 100:"
    DO WHILE (n < 100)
        PRINT *, " ", n
        n = n * 2
    END DO

    ! --- Funções intrínsecas comuns ---
    PRINT *, "ABS(-7.5)  =", ABS(-7.5)
    PRINT *, "SQRT(16.0) =", SQRT(16.0)
    PRINT *, "MOD(10, 3) =", MOD(10, 3)
    PRINT *, "MAX(3,7,2) =", MAX(3, 7, 2)
    PRINT *, "MIN(3,7,2) =", MIN(3, 7, 2)

    PRINT *, "=== Fim do Programa 1 ==="
END PROGRAM nocoes_gerais
