/*
 * Programa Principal del Analizador Sintáctico
 * Proyecto: Analizador Sintáctico LR con Flex y Yacc/Bison
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Declaraciones externas del parser */
extern int yyparse();
extern FILE* yyin;
extern int yylineno;
extern int error_count;

/* Prototipos de funciones */
void print_header();
void print_usage(const char* program_name);
void print_footer(int errors);

int main(int argc, char* argv[]) {
    FILE* input_file = NULL;
    int parse_result;
    
    print_header();
    
    /* Verificar argumentos de línea de comandos */
    if (argc > 2) {
        fprintf(stderr, "Error: Demasiados argumentos.\n\n");
        print_usage(argv[0]);
        return 1;
    }
    
    /* Abrir archivo de entrada si se proporciona */
    if (argc == 2) {
        input_file = fopen(argv[1], "r");
        if (!input_file) {
            fprintf(stderr, "Error: No se pudo abrir el archivo '%s'\n", argv[1]);
            perror("Razón");
            return 1;
        }
        yyin = input_file;
        printf("📄 Analizando archivo: %s\n", argv[1]);
    } else {
        printf("📝 Modo interactivo: Ingrese el código (Ctrl+D para finalizar)\n");
        yyin = stdin;
    }
    
    printf("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n\n");
    
    /* Ejecutar el análisis sintáctico */
    parse_result = yyparse();
    
    /* Cerrar archivo si se abrió */
    if (input_file) {
        fclose(input_file);
    }
    
    /* Imprimir resumen final */
    print_footer(error_count);
    
    /* Retornar código de salida apropiado */
    return (error_count > 0 || parse_result != 0) ? 1 : 0;
}

/*
 * Imprimir encabezado del programa
 */
void print_header() {
    printf("\n");
    printf("╔════════════════════════════════════════════════════╗\n");
    printf("║   ANALIZADOR SINTÁCTICO LR                         ║\n");
    printf("║   Implementado con Flex y Yacc/Bison               ║\n");
    printf("╚════════════════════════════════════════════════════╝\n");
    printf("\n");
}

/*
 * Imprimir instrucciones de uso
 */
void print_usage(const char* program_name) {
    printf("Uso: %s [archivo]\n\n", program_name);
    printf("Opciones:\n");
    printf("  archivo    Archivo de código fuente a analizar\n");
    printf("             Si no se proporciona, lee desde stdin\n\n");
    printf("Ejemplos:\n");
    printf("  %s programa.txt        Analizar archivo\n", program_name);
    printf("  %s < programa.txt      Analizar desde stdin\n", program_name);
    printf("  echo 'int x;' | %s    Analizar texto directo\n", program_name);
    printf("\n");
}

/*
 * Imprimir pie de página con resumen
 */
void print_footer(int errors) {
    printf("\n");
    printf("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");
    
    if (errors == 0) {
        printf("✅ ANÁLISIS COMPLETADO SIN ERRORES\n");
    } else {
        printf("❌ ANÁLISIS COMPLETADO CON %d ERROR(ES)\n", errors);
    }
    
    printf("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");
    printf("\n");
}
