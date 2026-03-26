! ============================================================
! Programa 4: Converter Expressão Aritmética em Instruções
!             de 3 Endereços (Three-Address Code)
!
! Suporta: +  -  *  /  com precedência correta via shunting-yard
! Entrada:  expressão como string  (ex: x = a+b*d-c)
! Saída:    instruções de 3 endereços
! ============================================================
PROGRAM tres_enderecos
    IMPLICIT NONE

    CHARACTER(LEN=200) :: expr
    CHARACTER(LEN=200) :: lhs, rhs

    PRINT *, "=== Gerador de Código de 3 Endereços ==="
    PRINT *, "Digite a expressão (ex: x = a+b*d-c):"
    READ '(A)', expr
    expr = ADJUSTL(expr)

    ! Separa lado esquerdo e direito do '='
    CALL split_assignment(TRIM(expr), lhs, rhs)

    IF (LEN_TRIM(lhs) == 0) THEN
        PRINT *, "ERRO: expressão deve conter '=' (ex: x = a+b*d-c)"
        STOP
    END IF

    PRINT *, ""
    PRINT *, "Instruções de 3 endereços:"
    CALL gerar_3end(TRIM(lhs), TRIM(rhs))

    PRINT *, ""
    PRINT *, "=== Fim do Programa 4 ==="

CONTAINS

    ! ----------------------------------------------------------
    ! Separa "lhs = rhs" nos dois lados
    ! ----------------------------------------------------------
    SUBROUTINE split_assignment(s, l, r)
        CHARACTER(LEN=*),  INTENT(IN)  :: s
        CHARACTER(LEN=200), INTENT(OUT) :: l, r
        INTEGER :: pos
        pos = INDEX(s, '=')
        IF (pos == 0) THEN
            l = ''; r = s
        ELSE
            l = ADJUSTL(s(1:pos-1))
            r = ADJUSTL(s(pos+1:))
        END IF
        ! remove espaços internos do rhs
        CALL remove_spaces(r)
        CALL remove_spaces(l)
    END SUBROUTINE split_assignment

    SUBROUTINE remove_spaces(s)
        CHARACTER(LEN=200), INTENT(INOUT) :: s
        CHARACTER(LEN=200) :: tmp
        INTEGER :: i, j
        j = 0; tmp = ''
        DO i = 1, LEN_TRIM(s)
            IF (s(i:i) /= ' ') THEN
                j = j + 1
                tmp(j:j) = s(i:i)
            END IF
        END DO
        s = tmp(1:j)
    END SUBROUTINE remove_spaces

    ! ----------------------------------------------------------
    ! Tokenização da expressão RHS
    ! ----------------------------------------------------------
    SUBROUTINE tokenizar(s, tokens, tipos, ntok)
        CHARACTER(LEN=200), INTENT(IN)  :: s
        CHARACTER(LEN=20),  INTENT(OUT) :: tokens(100)
        INTEGER,            INTENT(OUT) :: tipos(100)   ! 1=operando 2=operador 3=( 4=)
        INTEGER,            INTENT(OUT) :: ntok
        INTEGER :: i, j, n
        CHARACTER :: c
        n = LEN_TRIM(s); ntok = 0; i = 1
        DO WHILE (i <= n)
            c = s(i:i)
            IF (c == '+' .OR. c == '-' .OR. c == '*' .OR. c == '/') THEN
                ntok = ntok + 1
                tokens(ntok) = c; tipos(ntok) = 2; i = i + 1
            ELSE IF (c == '(') THEN
                ntok = ntok + 1; tokens(ntok) = '('; tipos(ntok) = 3; i = i + 1
            ELSE IF (c == ')') THEN
                ntok = ntok + 1; tokens(ntok) = ')'; tipos(ntok) = 4; i = i + 1
            ELSE
                ! operando: lê letras/dígitos
                j = i
                DO WHILE (j <= n)
                    c = s(j:j)
                    IF (c == '+' .OR. c == '-' .OR. c == '*' .OR. &
                        c == '/' .OR. c == '(' .OR. c == ')') EXIT
                    j = j + 1
                END DO
                ntok = ntok + 1
                tokens(ntok) = s(i:j-1); tipos(ntok) = 1; i = j
            END IF
        END DO
    END SUBROUTINE tokenizar

    INTEGER FUNCTION prec(op)
        CHARACTER(LEN=*), INTENT(IN) :: op
        IF (op == '*' .OR. op == '/') THEN; prec = 2
        ELSE IF (op == '+' .OR. op == '-') THEN; prec = 1
        ELSE; prec = 0; END IF
    END FUNCTION prec

    ! ----------------------------------------------------------
    ! Algoritmo Shunting-Yard → gera 3-endereços
    ! ----------------------------------------------------------
    SUBROUTINE gerar_3end(lhs_name, rhs)
        CHARACTER(LEN=*), INTENT(IN) :: lhs_name, rhs
        CHARACTER(LEN=20) :: tokens(100), tipos_tok(100)
        CHARACTER(LEN=20) :: op_stack(100), val_stack(100)
        INTEGER           :: tipos(100)
        INTEGER           :: ntok, top_op, top_val, tc, i
        CHARACTER(LEN=20) :: tok, op, a, b, tmp
        LOGICAL           :: ultimo_foi_operador

        CALL tokenizar(rhs, tokens, tipos, ntok)

        top_op = 0; top_val = 0; tc = 0
        ultimo_foi_operador = .TRUE.   ! para detectar unário

        DO i = 1, ntok
            tok = TRIM(tokens(i))

            IF (tipos(i) == 1) THEN
                ! Operando → empilha no val_stack
                top_val = top_val + 1
                val_stack(top_val) = tok
                ultimo_foi_operador = .FALSE.

            ELSE IF (tipos(i) == 2) THEN
                ! Operador binário
                DO WHILE (top_op > 0 .AND. op_stack(top_op) /= '(' .AND. &
                          prec(TRIM(op_stack(top_op))) >= prec(tok))
                    CALL reduzir(op_stack, top_op, val_stack, top_val, tc, lhs_name, ntok, i)
                END DO
                top_op = top_op + 1; op_stack(top_op) = tok
                ultimo_foi_operador = .TRUE.

            ELSE IF (tipos(i) == 3) THEN
                top_op = top_op + 1; op_stack(top_op) = '('
                ultimo_foi_operador = .TRUE.

            ELSE IF (tipos(i) == 4) THEN
                DO WHILE (top_op > 0 .AND. op_stack(top_op) /= '(')
                    CALL reduzir(op_stack, top_op, val_stack, top_val, tc, lhs_name, ntok, i)
                END DO
                IF (top_op > 0) top_op = top_op - 1   ! descarta '('
                ultimo_foi_operador = .FALSE.
            END IF
        END DO

        DO WHILE (top_op > 0)
            CALL reduzir(op_stack, top_op, val_stack, top_val, tc, lhs_name, ntok, ntok+1)
        END DO
    END SUBROUTINE gerar_3end

    ! ----------------------------------------------------------
    ! Reduz topo da pilha → imprime instrução de 3 endereços
    ! ----------------------------------------------------------
    SUBROUTINE reduzir(op_stack, top_op, val_stack, top_val, tc, lhs, ntok, i_cur)
        CHARACTER(LEN=20), INTENT(INOUT) :: op_stack(100), val_stack(100)
        INTEGER,           INTENT(INOUT) :: top_op, top_val, tc
        CHARACTER(LEN=*),  INTENT(IN)    :: lhs
        INTEGER,           INTENT(IN)    :: ntok, i_cur
        CHARACTER(LEN=20) :: op, a, b, dest

        op = TRIM(op_stack(top_op)); top_op = top_op - 1
        b  = TRIM(val_stack(top_val)); top_val = top_val - 1
        a  = TRIM(val_stack(top_val)); top_val = top_val - 1

        tc = tc + 1

        ! Última instrução usa o nome da variável original (lhs)
        IF (top_op == 0 .AND. top_val == 0) THEN
            dest = lhs
        ELSE
            WRITE(dest, '(A,I0)') 't', tc
        END IF

        PRINT '(4X, A, " = ", A, A, A)', TRIM(dest), TRIM(a), TRIM(op), TRIM(b)

        top_val = top_val + 1
        val_stack(top_val) = dest
    END SUBROUTINE reduzir

END PROGRAM tres_enderecos
