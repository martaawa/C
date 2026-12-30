# GreenScript - Trabalhos Praticos TP1 e TP2

Projeto de Compiladores sobre a linguagem GreenScript. O TP1 trata da analise lexical e o TP2 da analise sintatica.

## Trabalho realizado 

### 1. Expressões regulares
Foram definidas expressões regulares para reconhecer os elementos da linguagem GreenScript:

- Palavras reservadas
- Identificadores de estufa
- Números inteiros
- Delimitadores
- Operadores relacionais
- Espaços, tabulações e mudanças de linha
- Comentários

### 2. Autómato Finito Determinístico (DFA)
Foi construído um DFA para reconhecer identificadores de estufa com o formato:

`EST-[A-Z][A-Z][0-9][0-9]`

O autómato inclui um estado inicial, um estado final e um estado de erro para sequências inválidas.

### DFA Construído

<img width="1099" height="605" alt="DFAFUNDOBRANCO drawio" src="https://github.com/user-attachments/assets/1ea261ff-4bb2-4013-9571-e6b9911a2530" />

### 3. Analisador lexical em FLEX

Foi implementado um analisador lexical em FLEX no ficheiro `TP1/relatorio/src/greenscript.l`.

O programa permite:

- Ler um ficheiro de entrada passado como argumento.
- Reconhecer palavras reservadas, identificadores de estufa, números inteiros, operadores e delimitadores.
- Apresentar os tokens com o número da linha, categoria e lexema.
- Ignorar espaços, tabulações, mudanças de linha e comentários.
- Identificar erros lexicais sem interromper a análise.

Apresentar o total de tokens e erros lexicais no final.

### Compilação e execução

Para compilar e executar o analisador lexical no Ubuntu ou WSL, é necessário ter o FLEX e o GCC instalados.

### Instalacao

```bash
sudo apt update
sudo apt install flex gcc libfl-dev
```

### Compilação

Na pasta principal do projeto, executar:

```bash
cd TP1/relatorio
flex -o src/lex.yy.c src/greenscript.l
gcc -Wall -Wextra src/lex.yy.c -o greenscript -lfl
```

### Execução

```bash
./greenscript caminho/do/ficheiro.txt
```

O programa recebe o caminho do ficheiro a analisar como argumento.

Foram realizados dois testes iniciais para verificar o funcionamento do analisador.

### Testes realizados

Entrada:

`LIGAR(EST-AA01);`

Resultado:

```text
1 LIGAR          LIGAR
1 ABRE_PAR       (
1 ID_ESTUFA      EST-AA01
1 FECHA_PAR      )
1 PONTO_VIRG     ;
Tokens: 5 | Erros lexicais: 0
```

### Teste 2 — Erros lexicais e continuação da análise

Entrada:

```text
LIGARX
EST-AA001
REGAR(2,15);
```

Resultado:

```text
Erro lexical na linha 1: LIGARX
Erro lexical na linha 2: EST-AA001
4 REGAR          REGAR
4 ABRE_PAR       (
4 INTEIRO       2
4 VIRGULA        ,
4 INTEIRO       15
4 FECHA_PAR      )
4 PONTO_VIRG     ;
Tokens: 7 | Erros lexicais: 2
```

Os testes confirmaram que o programa reconhece tokens válidos, identifica erros lexicais, ignora comentários e continua a análise após encontrar erros.

## Ficheiros

- `TP1/relatorio/expressoes_regulares.md` — Expressoes regulares utilizadas na analise lexical.
- `TP1/relatorio/DFA_estufa.drawio` — Diagrama editavel do DFA.
- `TP1/relatorio/src/greenscript.l` — Implementacao do analisador lexical em FLEX.


### Testes

Foram preparados nove ficheiros.

| Ficheiro | O que verifica | Totais esperados (tokens/erros) |
|---|---|---:|
| `01_comandos_simples.txt` | Comandos simples, comentário, identificador válido e delimitadores. | 33/0 |
| `02_espera_repeticao_condicao.txt` | `ESPERAR` e `REPETIR` com condição `SE`/`SENAO`. | 37/0 |
| `03_operadores_relacionais.txt` | Os seis operadores relacionais, sem espaços junto aos números. | 68/0 |
| `04_tokens_sem_sintaxe.txt` | Tokens válidos em comandos incompletos, incluindo `LIGAR()`. | 13/0 |
| `05_erros_lexicais_identificadores.txt` | Caracteres malformados, `@` e continuação da análise após erros. | 2/6 |
| `06_erros_lexicais_operadores.txt` | `=` e `!` isolados, `+`, `*` e operadores compostos. | 3/7 |
| `07_apenas_comentarios_e_separadores.txt` | Comentários, espaços, tabulações e linhas vazias. | 0/0 |
| `08_vazio.txt` | Ficheiro vazio e fim imediato da entrada. | 0/0 |
| `09_linhas_lf_crlf.txt` | Contagem de linhas com LF e CRLF. | 13/0 |

## TP2 - Analise sintatica

O analisador sintatico e descrito em `TP2/src/greenscript.y`, usando Bison. A gramatica aceita um ou mais programas. Cada programa e associado a um identificador de estufa e contem uma lista nao vazia de instrucoes. Os blocos de repeticao e decisao tambem tem de conter instrucoes.

As expressoes aritmeticas aceitam numeros inteiros, parenteses e os operadores `+`, `-` e `*`. A multiplicacao tem precedencia sobre a adicao e a subtracao; estas partilham precedencia. Os tres operadores associam a esquerda. Nao existem operadores unarios. As instrucoes incluem comandos simples, repeticao e decisoes com `SE` e `SENAO`; `SENAO` associa-se ao `SE` mais proximo.

### Gramatica (EBNF)

```ebnf
programa_principal = programa_estufa, { programa_estufa } ;
programa_estufa = T_PROGRAMA, ID_ESTUFA, CHAV_ESQ, lista_instrucoes, CHAV_DIR ;
lista_instrucoes = passo_estufa, { passo_estufa } ;
bloco_estufa = CHAV_ESQ, lista_instrucoes, CHAV_DIR ;
passo_estufa = acao_simples | laco_repetir | decisao_estufa ;

expr_aritmetica = termo, { (OPERACAO_MAIS | OPERACAO_MENOS), termo } ;
termo = fator, { OPERACAO_VEZES, fator } ;
fator = NUM_INT | ABRE_PAR, expr_aritmetica, FECHA_PAR ;

acao_simples = T_LIGAR, ABRE_PAR, ID_ESTUFA, FECHA_PAR, PONTOVIRG
			 | T_DESLIGAR, ABRE_PAR, FECHA_PAR, PONTOVIRG
			 | T_ABRIR, ABRE_PAR, FECHA_PAR, PONTOVIRG
			 | T_FECHAR, ABRE_PAR, FECHA_PAR, PONTOVIRG
			 | T_PARAR, ABRE_PAR, FECHA_PAR, PONTOVIRG
			 | T_REGAR, ABRE_PAR, expr_aritmetica, VIRGULA, expr_aritmetica, FECHA_PAR, PONTOVIRG
			 | T_AQUECER, ABRE_PAR, expr_aritmetica, FECHA_PAR, PONTOVIRG
			 | T_ESPERAR, ABRE_PAR, expr_aritmetica, FECHA_PAR, PONTOVIRG ;

laco_repetir = T_REPETIR, ABRE_PAR, expr_aritmetica, FECHA_PAR, bloco_estufa ;
decisao_estufa = T_SE, ABRE_PAR, leitura_solo, FECHA_PAR, bloco_estufa,
				 [ T_SENAO, bloco_estufa ] ;
leitura_solo = T_HUMIDADE, ABRE_PAR, NUM_INT, FECHA_PAR, comp_sensor, expr_aritmetica ;
comp_sensor = OPERACAO_MENOR | OPERACAO_MENOR_IGUAL | OPERACAO_MAIOR
			| OPERACAO_MAIOR_IGUAL | OPERACAO_IGUAL | OPERACAO_DIFERENTE ;
```

### Testes TP2

Os testes sintaticos verificam repeticoes aninhadas, decisoes com e sem `SENAO`, condicoes dentro de repeticoes, argumentos incorretos, `SENAO` isolado, condicoes malformadas, programas multiplos, expressoes aritmeticas e blocos vazios. Os ficheiros de entrada estao em `TP2/testes/`; cada um tem um ficheiro `.esperado` correspondente com `VALIDO` ou `INVALIDO`.

Para gerar o parser Bison a partir da pasta `TP2`:

```bash
bison -Wcounterexamples -d -o src/greenscript.tab.c src/greenscript.y
```

## Analisador lexical e integração

O ficheiro `src/greenscript.l` contém o scanner Flex, a função `yyerror()` e o `main()`. O scanner devolve os tokens declarados na gramática Bison, reconhece os comandos e palavras reservadas, identificadores de estufa no formato `EST-[A-Z]{2}[0-9]{2}`, inteiros, delimitadores e operadores relacionais e aritméticos.

O hífen é reconhecido como subtração entre identificadores válidos, mesmo sem espaços. Identificadores malformados, sequências alfanuméricas inválidas e caracteres desconhecidos são reportados como erros lexicais. O diagnóstico indica a linha e o lexema; um erro sintático no fim da entrada indica o fim do ficheiro.

`main()` percorre primeiro todo o ficheiro para registar erros lexicais. Se não encontrar nenhum, reinicia o scanner e chama `yyparse()`. O programa termina com código `0` para um ficheiro válido, `1` para um ficheiro inválido e `2` para erro de utilização ou abertura.

O diretorio TP2 neste repositorio ainda nao inclui o lexer Flex nem o programa principal necessarios para compilar e executar o analisador completo.
