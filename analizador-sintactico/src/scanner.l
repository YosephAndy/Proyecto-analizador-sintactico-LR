%{
/*
 * Analizador Léxico con Flex
 * Proyecto: Analizador Sintáctico LR
 * Descripción: Define los tokens y reglas léxicas del lenguaje
 */

#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Contador de líneas para reportes de error */
int yylineno = 1;

/* Función para reportar errores léxicos */
void lex_error(const char* msg);
%}

/* Opciones de Flex */
%option noyywrap
%option yylineno

/* Definiciones de patrones */
DIGITO          [0-9]
LETRA           [a-zA-Z_]
IDENTIFICADOR   {LETRA}({LETRA}|{DIGITO})*
ENTERO          {DIGITO}+
FLOTANTE        {DIGITO}+\.{DIGITO}+
ESPACIO         [ \t]+
NUEVA_LINEA     \n

%%

    /* ========== COMENTARIOS ========== */
"//".*                  { /* Comentario de línea - ignorar */ }
"/*"([^*]|\*+[^*/])*\*+"/"  { /* Comentario de bloque - ignorar */ }

    /* ========== PALABRAS RESERVADAS ========== */
"int"           { return INT; }
"float"         { return FLOAT; }
"string"        { return STRING; }
"if"            { return IF; }
"else"          { return ELSE; }
"while"         { return WHILE; }
"for"           { return FOR; }
"function"      { return FUNCTION; }
"return"        { return RETURN; }
"print"         { return PRINT; }
"read"          { return READ; }

    /* ========== OPERADORES RELACIONALES ========== */
"<="            { return LE; }
">="            { return GE; }
"=="            { return EQ; }
"!="            { return NE; }
"<"             { return LT; }
">"             { return GT; }

    /* ========== OPERADORES LÓGICOS ========== */
"&&"            { return AND; }
"||"            { return OR; }
"!"             { return NOT; }

    /* ========== OPERADORES ARITMÉTICOS ========== */
"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return MULT; }
"/"             { return DIV; }
"%"             { return MOD; }

    /* ========== OPERADOR DE ASIGNACIÓN ========== */
"="             { return ASSIGN; }

    /* ========== DELIMITADORES ========== */
"("             { return LPAREN; }
")"             { return RPAREN; }
"{"             { return LBRACE; }
"}"             { return RBRACE; }
";"             { return SEMICOLON; }
","             { return COMMA; }

    /* ========== LITERALES ========== */
{ENTERO}        { 
                    yylval.int_val = atoi(yytext); 
                    return NUM_ENTERO; 
                }

{FLOTANTE}      { 
                    yylval.float_val = atof(yytext); 
                    return NUM_FLOTANTE; 
                }

\"([^\\\"]|\\.)*\"  { 
                    yylval.str_val = strdup(yytext); 
                    return CADENA; 
                }

    /* ========== IDENTIFICADORES ========== */
{IDENTIFICADOR} { 
                    yylval.str_val = strdup(yytext); 
                    return ID; 
                }

    /* ========== ESPACIOS EN BLANCO ========== */
{ESPACIO}       { /* Ignorar espacios y tabuladores */ }
{NUEVA_LINEA}   { /* Incrementar contador de líneas */ }

    /* ========== CARACTERES NO RECONOCIDOS ========== */
.               { 
                    char msg[100];
                    sprintf(msg, "Carácter no reconocido: '%s'", yytext);
                    lex_error(msg);
                }

%%

/*
 * Función para reportar errores léxicos
 */
void lex_error(const char* msg) {
    fprintf(stderr, "Error léxico en línea %d: %s\n", yylineno, msg);
}
