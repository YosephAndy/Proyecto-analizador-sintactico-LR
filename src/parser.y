%{
/*
 * Analizador Sintáctico con Yacc/Bison
 * Proyecto: Analizador Sintáctico LR
 * Descripción: Define la gramática y reglas de producción del lenguaje
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Declaraciones externas */
extern int yylex();
extern int yylineno;
extern char* yytext;
extern FILE* yyin;

/* Función de manejo de errores */
void yyerror(const char* msg);

/* Contadores de estadísticas */
int error_count = 0;
int success_count = 0;

/* Nivel de indentación para mensajes */
int indent_level = 0;

/* Función auxiliar para imprimir con indentación */
void print_indent(const char* msg);
void increase_indent();
void decrease_indent();
%}

/* Definición de tipos de datos para valores semánticos */
%union {
    int int_val;
    float float_val;
    char* str_val;
}

/* Declaración de tokens */
%token <str_val> ID CADENA
%token <int_val> NUM_ENTERO
%token <float_val> NUM_FLOTANTE

/* Palabras reservadas */
%token INT FLOAT STRING
%token IF ELSE WHILE FOR
%token FUNCTION RETURN
%token PRINT READ

/* Operadores relacionales */
%token LE GE EQ NE LT GT

/* Operadores lógicos */
%token AND OR NOT

/* Operadores aritméticos */
%token PLUS MINUS MULT DIV MOD

/* Operador de asignación */
%token ASSIGN

/* Delimitadores */
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON COMMA

/* Precedencia y asociatividad de operadores */
%left OR
%left AND
%left EQ NE
%left LT GT LE GE
%left PLUS MINUS
%left MULT DIV MOD
%right NOT
%right ASSIGN

/* Símbolo inicial */
%start programa

%%

/* ========== PROGRAMA ========== */
programa:
    declaraciones {
        printf("\n✓ Análisis sintáctico completado exitosamente.\n");
        printf("  Total de construcciones válidas: %d\n", success_count);
        if (error_count > 0) {
            printf("  Total de errores encontrados: %d\n", error_count);
        }
    }
    ;

/* ========== DECLARACIONES ========== */
declaraciones:
    declaracion declaraciones
    | /* epsilon */
    ;

declaracion:
    declaracion_variable {
        success_count++;
        print_indent("✓ Declaración de variable reconocida");
    }
    | declaracion_funcion {
        success_count++;
        print_indent("✓ Declaración de función reconocida");
    }
    | sentencia {
        success_count++;
    }
    | error SEMICOLON {
        yyerrok;
        error_count++;
    }
    ;

/* ========== DECLARACIÓN DE VARIABLES ========== */
declaracion_variable:
    tipo ID SEMICOLON {
        printf("  Variable declarada: %s\n", $2);
        free($2);
    }
    | tipo ID ASSIGN expresion SEMICOLON {
        printf("  Variable declarada e inicializada: %s\n", $2);
        free($2);
    }
    ;

tipo:
    INT     { printf("  Tipo: int\n"); }
    | FLOAT { printf("  Tipo: float\n"); }
    | STRING { printf("  Tipo: string\n"); }
    ;

/* ========== DECLARACIÓN DE FUNCIONES ========== */
declaracion_funcion:
    FUNCTION ID LPAREN parametros RPAREN LBRACE {
        increase_indent();
        printf("  Función declarada: %s\n", $2);
        free($2);
    } sentencias RBRACE {
        decrease_indent();
    }
    ;

parametros:
    lista_parametros
    | /* epsilon */
    ;

lista_parametros:
    tipo ID {
        printf("  Parámetro: %s\n", $2);
        free($2);
    }
    | tipo ID COMMA lista_parametros {
        printf("  Parámetro: %s\n", $2);
        free($2);
    }
    ;

/* ========== SENTENCIAS ========== */
sentencias:
    sentencia sentencias
    | /* epsilon */
    ;

sentencia:
    asignacion {
        print_indent("✓ Asignación reconocida");
    }
    | estructura_control {
        success_count++;
    }
    | llamada_funcion SEMICOLON {
        print_indent("✓ Llamada a función reconocida");
    }
    | RETURN expresion SEMICOLON {
        print_indent("✓ Sentencia return reconocida");
    }
    | PRINT LPAREN expresion RPAREN SEMICOLON {
        print_indent("✓ Sentencia print reconocida");
    }
    | READ LPAREN ID RPAREN SEMICOLON {
        print_indent("✓ Sentencia read reconocida");
        free($3);
    }
    | error SEMICOLON {
        yyerrok;
        error_count++;
    }
    ;

/* ========== ASIGNACIÓN ========== */
asignacion:
    ID ASSIGN expresion SEMICOLON {
        printf("  Asignación a: %s\n", $1);
        free($1);
    }
    ;

/* ========== ESTRUCTURAS DE CONTROL ========== */
estructura_control:
    IF LPAREN expresion RPAREN LBRACE {
        increase_indent();
        print_indent("✓ Estructura if reconocida");
    } sentencias RBRACE {
        decrease_indent();
    }
    | IF LPAREN expresion RPAREN LBRACE {
        increase_indent();
        print_indent("✓ Estructura if-else reconocida");
    } sentencias RBRACE ELSE LBRACE sentencias RBRACE {
        decrease_indent();
    }
    | WHILE LPAREN expresion RPAREN LBRACE {
        increase_indent();
        print_indent("✓ Estructura while reconocida");
    } sentencias RBRACE {
        decrease_indent();
    }
    | FOR LPAREN asignacion expresion SEMICOLON ID ASSIGN expresion RPAREN LBRACE {
        increase_indent();
        print_indent("✓ Estructura for reconocida");
        free($6);
    } sentencias RBRACE {
        decrease_indent();
    }
    ;

/* ========== EXPRESIONES ========== */
expresion:
    expresion_logica
    ;

expresion_logica:
    expresion_relacional
    | expresion_logica AND expresion_relacional {
        print_indent("  Operador lógico: &&");
    }
    | expresion_logica OR expresion_relacional {
        print_indent("  Operador lógico: ||");
    }
    | NOT expresion_logica {
        print_indent("  Operador lógico: !");
    }
    ;

expresion_relacional:
    expresion_aritmetica
    | expresion_aritmetica LT expresion_aritmetica {
        print_indent("  Operador relacional: <");
    }
    | expresion_aritmetica GT expresion_aritmetica {
        print_indent("  Operador relacional: >");
    }
    | expresion_aritmetica LE expresion_aritmetica {
        print_indent("  Operador relacional: <=");
    }
    | expresion_aritmetica GE expresion_aritmetica {
        print_indent("  Operador relacional: >=");
    }
    | expresion_aritmetica EQ expresion_aritmetica {
        print_indent("  Operador relacional: ==");
    }
    | expresion_aritmetica NE expresion_aritmetica {
        print_indent("  Operador relacional: !=");
    }
    ;

expresion_aritmetica:
    termino
    | expresion_aritmetica PLUS termino {
        print_indent("  Operador aritmético: +");
    }
    | expresion_aritmetica MINUS termino {
        print_indent("  Operador aritmético: -");
    }
    ;

termino:
    factor
    | termino MULT factor {
        print_indent("  Operador aritmético: *");
    }
    | termino DIV factor {
        print_indent("  Operador aritmético: /");
    }
    | termino MOD factor {
        print_indent("  Operador aritmético: %");
    }
    ;

factor:
    LPAREN expresion RPAREN
    | ID {
        printf("  Identificador: %s\n", $1);
        free($1);
    }
    | NUM_ENTERO {
        printf("  Número entero: %d\n", $1);
    }
    | NUM_FLOTANTE {
        printf("  Número flotante: %.2f\n", $1);
    }
    | CADENA {
        printf("  Cadena: %s\n", $1);
        free($1);
    }
    | llamada_funcion
    ;

/* ========== LLAMADA A FUNCIÓN ========== */
llamada_funcion:
    ID LPAREN argumentos RPAREN {
        printf("  Llamada a función: %s\n", $1);
        free($1);
    }
    ;

argumentos:
    lista_argumentos
    | /* epsilon */
    ;

lista_argumentos:
    expresion
    | expresion COMMA lista_argumentos
    ;

%%

/* ========== FUNCIONES AUXILIARES ========== */

/*
 * Función de manejo de errores sintácticos
 */
void yyerror(const char* msg) {
    fprintf(stderr, "\n❌ Error sintáctico en línea %d: %s\n", yylineno, msg);
    fprintf(stderr, "   Cerca de: '%s'\n", yytext);
    error_count++;
}

/*
 * Función para imprimir con indentación
 */
void print_indent(const char* msg) {
    for (int i = 0; i < indent_level; i++) {
        printf("  ");
    }
    printf("%s\n", msg);
}

/*
 * Incrementar nivel de indentación
 */
void increase_indent() {
    indent_level++;
}

/*
 * Decrementar nivel de indentación
 */
void decrease_indent() {
    if (indent_level > 0) {
        indent_level--;
    }
}
