%option noyywrap noinput nounput never-interactive

%{
#include <stdio.h>
#include "greenscript.tab.h"

/* Estado partilhado pelo scanner, yyerror() e main(). */
int linha_atual = 1;
int erros_lexicais = 0;
int erros_sintaticos = 0;
int fim_de_ficheiro = 0;

static void registar_erro_lexico(void)
{
    printf("Erro lexical na linha %d: lexema '%s'\n", linha_atual, yytext);
    erros_lexicais++;
}
%}

ID_ESTUFA             EST-[A-Z]{2}[0-9]{2}
ID_ESTUFA_INVALIDO    EST-[A-Za-z0-9_]*
SEQUENCIA_INVALIDA    [A-Za-z0-9_]+
NUMERO_INTEIRO        0|[1-9][0-9]*
CARACTER_UTF8         [\xC2-\xF4][\x80-\xBF]+
QUEBRA_DE_LINHA       \r\n|\n|\r

%%

"#"[^\r\n]*                 { /* comentário */ }
[ \t\f\v]+                 { /* separadores horizontais */ }
{QUEBRA_DE_LINHA}           { linha_atual++; }

"PROGRAMA"                  { return T_PROGRAMA; }
"LIGAR"                     { return T_LIGAR; }
"DESLIGAR"                  { return T_DESLIGAR; }
"ABRIR"                     { return T_ABRIR; }
"FECHAR"                    { return T_FECHAR; }
"PARAR"                     { return T_PARAR; }
"REGAR"                     { return T_REGAR; }
"AQUECER"                   { return T_AQUECER; }
"ESPERAR"                   { return T_ESPERAR; }
"REPETIR"                   { return T_REPETIR; }
"SE"                        { return T_SE; }
"SENAO"                     { return T_SENAO; }
"HUMIDADE"                  { return T_HUMIDADE; }

{ID_ESTUFA}                 { return ID_ESTUFA; }
{ID_ESTUFA_INVALIDO}        { registar_erro_lexico(); }
{NUMERO_INTEIRO}            { return NUM_INT; }

"("                         { return ABRE_PAR; }
")"                         { return FECHA_PAR; }
"{"                         { return CHAV_ESQ; }
"}"                         { return CHAV_DIR; }
","                         { return VIRGULA; }
";"                         { return PONTOVIRG; }

"<="                        { return OPERACAO_MENOR_IGUAL; }
">="                        { return OPERACAO_MAIOR_IGUAL; }
"=="                        { return OPERACAO_IGUAL; }
"!="                        { return OPERACAO_DIFERENTE; }
"<"                         { return OPERACAO_MENOR; }
">"                         { return OPERACAO_MAIOR; }

"+"                         { return OPERACAO_MAIS; }
"-"                         { return OPERACAO_MENOS; }
"*"                         { return OPERACAO_VEZES; }

{SEQUENCIA_INVALIDA}        { registar_erro_lexico(); }
{CARACTER_UTF8}             { registar_erro_lexico(); }
.                           { registar_erro_lexico(); }

<<EOF>>                     {
                                fim_de_ficheiro = 1;
                                return 0;
                            }

%%

extern int yyparse(void);
extern int yylex_destroy(void);
extern void yyrestart(FILE *entrada);

void yyerror(const char *mensagem)
{
    (void)mensagem;
    erros_sintaticos++;
    if (fim_de_ficheiro) {
        printf("Erro sintático na linha %d: fim do ficheiro\n", linha_atual);
    } else {
        printf("Erro sintático na linha %d, lexema '%s'\n",
               linha_atual, yytext);
    }
}

int main(int argc, char **argv)
{
    int resultado_parser = 1;

    if (argc != 2) {
        fprintf(stderr, "Uso: %s <ficheiro>\n", argv[0]);
        return 2;
    }

    yyin = fopen(argv[1], "rb");
    if (yyin == NULL) {
        perror("Erro ao abrir o ficheiro");
        return 2;
    }

    while (yylex() != 0) {
        /* Os tokens são descartados nesta passagem. */
    }

    if (erros_lexicais == 0) {
        rewind(yyin);
        yyrestart(yyin);
        linha_atual = 1;
        fim_de_ficheiro = 0;
        resultado_parser = yyparse();
    }

    fclose(yyin);
    yylex_destroy();

    if (resultado_parser == 0 && erros_lexicais == 0 && erros_sintaticos == 0) {
        puts("Análise concluída: ficheiro lexical e sintaticamente válido");
        return 0;
    }

    printf("Ficheiro inválido (erros lexicais: %d; erros sintáticos: %d).\n",
           erros_lexicais, erros_sintaticos);
    return 1;
}