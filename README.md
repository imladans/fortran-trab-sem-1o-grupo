# Trabalho Fortran — Compilação e Execução

## Pré-requisitos
- **gfortran** instalado (`sudo apt install gfortran` no Linux/WSL ou via MinGW no Windows)
- Extensão **Modern Fortran** (ekibun.fortran) no VS Code (recomendada pelo workspace)

---

## Compilar e executar cada programa

```bash
# Programa 1 — Noções Gerais
gfortran 1_nocoes_gerais.f90 -o prog1 && ./1_nocoes_gerais

# Programa 2 — Classificador de Identificadores
gfortran 2_identificadores.f90 -o prog2 && ./2_identificadores

# Programa 3 — Fibonacci
gfortran 3_fibonacci.f90 -o prog3 && ./3_fibonacci

# Programa 4 — Código de 3 Endereços
gfortran 4_tres_enderecos.f90 -o prog4 && ./4_tres_enderecos
```

## ⌨️ Atalhos para executar Tasks no VS Code

### 🍎 macOS
- Executar task: `Shift + Cmd + B`
- Abrir lista de tasks: `Cmd + Shift + P` → digite "Tasks: Run Task"

---

### 🪟 Windows
- Executar task: `Ctrl + Shift + B`
- Abrir lista de tasks: `Ctrl + Shift + P` → digite "Tasks: Run Task"

---

### 🐧 Linux
- Executar task: `Ctrl + Shift + B`
- Abrir lista de tasks: `Ctrl + Shift + P` → digite "Tasks: Run Task"

---

## Exemplo de uso — Programa 4

```
Digite a expressão (ex: x = a+b*d-c):
x = a+b*d-c

Instruções de 3 endereços:
    t1 = b*d
    x = a+t1-c
```

> O programa respeita precedência de operadores (`*` e `/` antes de `+` e `-`)
> e suporta parênteses para agrupamento.

---

## Descrição dos programas

| Arquivo | Descrição |
|---|---|
| `1_nocoes_gerais.f90` | Demonstra os principais comandos Fortran: variáveis, I/O, IF, DO, DO WHILE, funções intrínsecas |
| `2_identificadores.f90` | Lê lexemas interativamente e classifica se são identificadores Fortran válidos |
| `3_fibonacci.f90` | Gera os primeiros 11 termos da sequência de Fibonacci |
| `4_tres_enderecos.f90` | Converte expressão aritmética em instruções de 3 endereços usando Shunting-Yard |