! ============================================================
! Programa 2: Classificar Lexemas da Classe de Identificadores
!             em Fortran (regras da própria linguagem)
! ============================================================
PROGRAM classificar_identificadores
    IMPLICIT NONE

    CHARACTER(LEN=100) :: lexema
    LOGICAL :: valido

    PRINT *, "=== Classificador de Identificadores Fortran ==="
    PRINT *, "(Digite 'sair' para encerrar)"

    DO
        PRINT *, ""
        PRINT *, "Digite um lexema:"
        READ  *, lexema
        lexema = ADJUSTL(lexema)

        IF (TRIM(lexema) == "sair") EXIT

        valido = eh_identificador(TRIM(lexema))

        IF (valido) THEN
            PRINT *, "'" // TRIM(lexema) // "' => IDENTIFICADOR VÁLIDO"
        ELSE
            PRINT *, "'" // TRIM(lexema) // "' => NÃO é um identificador válido"
        END IF
    END DO

    PRINT *, "=== Fim do Programa 2 ==="

CONTAINS

    ! --------------------------------------------------------
    ! Função: verifica se a string é um identificador Fortran
    ! Regras: começa com letra; demais caracteres são letras,
    !         dígitos ou underscore; comprimento entre 1 e 63.
    ! --------------------------------------------------------
    FUNCTION eh_identificador(s) RESULT(ok)
        CHARACTER(LEN=*), INTENT(IN) :: s
        LOGICAL :: ok
        INTEGER :: i, n
        CHARACTER :: c

        ok = .FALSE.
        n = LEN_TRIM(s)

        ! Deve ter pelo menos 1 e no máximo 63 caracteres
        IF (n < 1 .OR. n > 63) RETURN

        ! Primeiro caractere deve ser uma letra
        c = s(1:1)
        IF (.NOT. eh_letra(c)) RETURN

        ! Demais caracteres: letra, dígito ou underscore
        DO i = 2, n
            c = s(i:i)
            IF (.NOT. (eh_letra(c) .OR. eh_digito(c) .OR. c == '_')) RETURN
        END DO

        ! Não pode ser uma palavra reservada do Fortran
        IF (eh_palavra_reservada(s(1:n))) RETURN

        ok = .TRUE.
    END FUNCTION eh_identificador

    FUNCTION eh_letra(c) RESULT(r)
        CHARACTER, INTENT(IN) :: c
        LOGICAL :: r
        r = (c >= 'a' .AND. c <= 'z') .OR. (c >= 'A' .AND. c <= 'Z')
    END FUNCTION eh_letra

    FUNCTION eh_digito(c) RESULT(r)
        CHARACTER, INTENT(IN) :: c
        LOGICAL :: r
        r = (c >= '0' .AND. c <= '9')
    END FUNCTION eh_digito

    FUNCTION eh_palavra_reservada(s) RESULT(r)
        CHARACTER(LEN=*), INTENT(IN) :: s
        LOGICAL :: r
        CHARACTER(LEN=20) :: lower_s
        INTEGER :: i
        ! Converte para minúsculas para comparação
        lower_s = ''
        DO i = 1, LEN_TRIM(s)
            IF (s(i:i) >= 'A' .AND. s(i:i) <= 'Z') THEN
                lower_s(i:i) = CHAR(ICHAR(s(i:i)) + 32)
            ELSE
                lower_s(i:i) = s(i:i)
            END IF
        END DO
        r = (TRIM(lower_s) == 'program'  .OR. TRIM(lower_s) == 'end'      .OR. &
             TRIM(lower_s) == 'if'       .OR. TRIM(lower_s) == 'then'     .OR. &
             TRIM(lower_s) == 'else'     .OR. TRIM(lower_s) == 'do'       .OR. &
             TRIM(lower_s) == 'while'    .OR. TRIM(lower_s) == 'integer'  .OR. &
             TRIM(lower_s) == 'real'     .OR. TRIM(lower_s) == 'logical'  .OR. &
             TRIM(lower_s) == 'print'    .OR. TRIM(lower_s) == 'read'     .OR. &
             TRIM(lower_s) == 'write'    .OR. TRIM(lower_s) == 'function' .OR. &
             TRIM(lower_s) == 'subroutine' .OR. TRIM(lower_s) == 'return' .OR. &
             TRIM(lower_s) == 'implicit' .OR. TRIM(lower_s) == 'none'     .OR. &
             TRIM(lower_s) == 'call'     .OR. TRIM(lower_s) == 'use'      .OR. &
             TRIM(lower_s) == 'module'   .OR. TRIM(lower_s) == 'contains' .OR. &
             TRIM(lower_s) == 'exit'     .OR. TRIM(lower_s) == 'cycle'    .OR. &
             TRIM(lower_s) == 'stop'     .OR. TRIM(lower_s) == 'open'     .OR. &
             TRIM(lower_s) == 'close'    .OR. TRIM(lower_s) == 'character')
    END FUNCTION eh_palavra_reservada

END PROGRAM classificar_identificadores
