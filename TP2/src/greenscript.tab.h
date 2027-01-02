/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_YY_SRC_GREENSCRIPT_TAB_H_INCLUDED
# define YY_YY_SRC_GREENSCRIPT_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    T_PROGRAMA = 258,              /* T_PROGRAMA  */
    T_LIGAR = 259,                 /* T_LIGAR  */
    T_DESLIGAR = 260,              /* T_DESLIGAR  */
    T_ABRIR = 261,                 /* T_ABRIR  */
    T_FECHAR = 262,                /* T_FECHAR  */
    T_PARAR = 263,                 /* T_PARAR  */
    T_REGAR = 264,                 /* T_REGAR  */
    T_AQUECER = 265,               /* T_AQUECER  */
    T_ESPERAR = 266,               /* T_ESPERAR  */
    T_REPETIR = 267,               /* T_REPETIR  */
    T_HUMIDADE = 268,              /* T_HUMIDADE  */
    T_SE = 269,                    /* T_SE  */
    ID_ESTUFA = 270,               /* ID_ESTUFA  */
    NUM_INT = 271,                 /* NUM_INT  */
    ABRE_PAR = 272,                /* ABRE_PAR  */
    FECHA_PAR = 273,               /* FECHA_PAR  */
    CHAV_ESQ = 274,                /* CHAV_ESQ  */
    CHAV_DIR = 275,                /* CHAV_DIR  */
    VIRGULA = 276,                 /* VIRGULA  */
    PONTOVIRG = 277,               /* PONTOVIRG  */
    OPERACAO_MENOR = 278,          /* OPERACAO_MENOR  */
    OPERACAO_MENOR_IGUAL = 279,    /* OPERACAO_MENOR_IGUAL  */
    OPERACAO_MAIOR = 280,          /* OPERACAO_MAIOR  */
    OPERACAO_MAIOR_IGUAL = 281,    /* OPERACAO_MAIOR_IGUAL  */
    OPERACAO_IGUAL = 282,          /* OPERACAO_IGUAL  */
    OPERACAO_DIFERENTE = 283,      /* OPERACAO_DIFERENTE  */
    OPERACAO_MAIS = 284,           /* OPERACAO_MAIS  */
    OPERACAO_MENOS = 285,          /* OPERACAO_MENOS  */
    OPERACAO_VEZES = 286,          /* OPERACAO_VEZES  */
    MENOS_SENAO = 287,             /* MENOS_SENAO  */
    T_SENAO = 288                  /* T_SENAO  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef int YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_SRC_GREENSCRIPT_TAB_H_INCLUDED  */
