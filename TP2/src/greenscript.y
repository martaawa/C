/* Fragmento de gramatica Bison - responsabilidade do Alex (TP2 GreenScript) */


%token T_PROGRAMA
%token T_LIGAR T_DESLIGAR T_ABRIR T_FECHAR T_PARAR
%token T_REGAR T_AQUECER T_ESPERAR
%token T_REPETIR T_HUMIDADE T_SE T_SENAO

%code {
    int yylex(void);
    void yyerror(const char *mensagem);
}

%token ID_ESTUFA NUM_INT
%token ABRE_PAR FECHA_PAR CHAV_ESQ CHAV_DIR VIRGULA PONTOVIRG
%token OPERACAO_MENOR OPERACAO_MENOR_IGUAL OPERACAO_MAIOR
%token OPERACAO_MAIOR_IGUAL OPERACAO_IGUAL OPERACAO_DIFERENTE

%left OPERACAO_MAIS OPERACAO_MENOS
%left OPERACAO_VEZES

%start programa_principal

%%

/* Ponto de ligacao com as regras de blocos e expressoes aritmeticas. */
passo_estufa
    : acao_simples
    | laco_repetir
    | decisao_estufa
    ;

acao_simples
    : T_LIGAR ABRE_PAR ID_ESTUFA FECHA_PAR PONTOVIRG
    | T_DESLIGAR ABRE_PAR FECHA_PAR PONTOVIRG
    | T_ABRIR ABRE_PAR FECHA_PAR PONTOVIRG
    | T_FECHAR ABRE_PAR FECHA_PAR PONTOVIRG
    | T_PARAR ABRE_PAR FECHA_PAR PONTOVIRG
    | T_REGAR ABRE_PAR expr_aritmetica VIRGULA expr_aritmetica FECHA_PAR PONTOVIRG
    | T_AQUECER ABRE_PAR expr_aritmetica FECHA_PAR PONTOVIRG
    | T_ESPERAR ABRE_PAR expr_aritmetica FECHA_PAR PONTOVIRG
    ;

laco_repetir
    : T_REPETIR ABRE_PAR expr_aritmetica FECHA_PAR bloco_estufa
    ;

decisao_estufa
    : T_SE ABRE_PAR leitura_solo FECHA_PAR bloco_estufa
    | T_SE ABRE_PAR leitura_solo FECHA_PAR bloco_estufa T_SENAO bloco_estufa
    ;

leitura_solo
    : T_HUMIDADE ABRE_PAR NUM_INT FECHA_PAR comp_sensor expr_aritmetica
    ;

comp_sensor
    : OPERACAO_MENOR
    | OPERACAO_MENOR_IGUAL
    | OPERACAO_MAIOR
    | OPERACAO_MAIOR_IGUAL
    | OPERACAO_IGUAL
    | OPERACAO_DIFERENTE
    ;

programa_principal
    : programa_estufa
    | programa_principal programa_estufa
    ;

programa_estufa
    : T_PROGRAMA ID_ESTUFA CHAV_ESQ lista_instrucoes CHAV_DIR
    ;

lista_instrucoes
    : passo_estufa
    | lista_instrucoes passo_estufa
    ;

bloco_estufa
    : CHAV_ESQ lista_instrucoes CHAV_DIR
    ;

expr_aritmetica
    : expr_aritmetica OPERACAO_MAIS expr_aritmetica
    | expr_aritmetica OPERACAO_MENOS expr_aritmetica
    | expr_aritmetica OPERACAO_VEZES expr_aritmetica
    | ABRE_PAR expr_aritmetica FECHA_PAR
    | NUM_INT
    ;

%%