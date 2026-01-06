# ============================================
# Makefile para Analizador Sintáctico LR
# Implementado con Flex y Yacc/Bison
# ============================================

# Compilador y flags
CC = gcc
CFLAGS = -Wall -g
FLEX = flex
BISON = bison

# Directorios
SRC_DIR = src
TEST_DIR = tests
BUILD_DIR = build

# Archivos fuente
SCANNER = $(SRC_DIR)/scanner.l
PARSER = $(SRC_DIR)/parser.y
MAIN = $(SRC_DIR)/main.c

# Archivos generados
SCANNER_C = $(BUILD_DIR)/lex.yy.c
PARSER_C = $(BUILD_DIR)/parser.tab.c
PARSER_H = $(BUILD_DIR)/parser.tab.h

# Ejecutable
TARGET = parser

# Archivos de prueba
TEST_VALID = $(TEST_DIR)/test_valid.txt
TEST_ERRORS = $(TEST_DIR)/test_errors.txt
TEST_ADVANCED = $(TEST_DIR)/test_advanced.txt

# ============================================
# Reglas principales
# ============================================

.PHONY: all clean test test-valid test-errors test-advanced help

all: $(TARGET)

# Compilar el analizador completo
$(TARGET): $(PARSER_C) $(SCANNER_C) $(MAIN)
	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
	@echo "🔨 Compilando analizador sintáctico..."
	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -o $(TARGET) $(MAIN) $(PARSER_C) $(SCANNER_C) -lfl
	@echo "✅ Compilación exitosa: ./$(TARGET)"
	@echo ""

# Generar el parser con Bison
$(PARSER_C): $(PARSER)
	@echo "📝 Generando analizador sintáctico con Bison..."
	@mkdir -p $(BUILD_DIR)
	$(BISON) -d -o $(PARSER_C) $(PARSER)
	@echo "✅ Parser generado"

# Generar el scanner con Flex
$(SCANNER_C): $(SCANNER)
	@echo "📝 Generando analizador léxico con Flex..."
	@mkdir -p $(BUILD_DIR)
	$(FLEX) -o $(SCANNER_C) $(SCANNER)
	@echo "✅ Scanner generado"

# ============================================
# Reglas de prueba
# ============================================

test: test-valid test-errors test-advanced

test-valid: $(TARGET)
	@echo ""
	@echo "╔════════════════════════════════════════════════════╗"
	@echo "║         EJECUTANDO PRUEBAS VÁLIDAS                 ║"
	@echo "╚════════════════════════════════════════════════════╝"
	@echo ""
	@./$(TARGET) $(TEST_VALID)
	@echo ""

test-errors: $(TARGET)
	@echo ""
	@echo "╔════════════════════════════════════════════════════╗"
	@echo "║         EJECUTANDO PRUEBAS CON ERRORES             ║"
	@echo "╚════════════════════════════════════════════════════╝"
	@echo ""
	@./$(TARGET) $(TEST_ERRORS) || true
	@echo ""

test-advanced: $(TARGET)
	@echo ""
	@echo "╔════════════════════════════════════════════════════╗"
	@echo "║         EJECUTANDO PRUEBAS AVANZADAS               ║"
	@echo "╚════════════════════════════════════════════════════╝"
	@echo ""
	@./$(TARGET) $(TEST_ADVANCED)
	@echo ""

# ============================================
# Reglas de limpieza
# ============================================

clean:
	@echo "🧹 Limpiando archivos generados..."
	rm -rf $(BUILD_DIR)
	rm -f $(TARGET)
	rm -f *.output
	@echo "✅ Limpieza completada"

# ============================================
# Ayuda
# ============================================

help:
	@echo ""
	@echo "╔════════════════════════════════════════════════════╗"
	@echo "║   ANALIZADOR SINTÁCTICO LR - MAKEFILE              ║"
	@echo "╚════════════════════════════════════════════════════╝"
	@echo ""
	@echo "Comandos disponibles:"
	@echo ""
	@echo "  make              - Compilar el proyecto"
	@echo "  make all          - Compilar el proyecto"
	@echo "  make clean        - Limpiar archivos generados"
	@echo "  make test         - Ejecutar todas las pruebas"
	@echo "  make test-valid   - Ejecutar pruebas válidas"
	@echo "  make test-errors  - Ejecutar pruebas con errores"
	@echo "  make test-advanced- Ejecutar pruebas avanzadas"
	@echo "  make help         - Mostrar esta ayuda"
	@echo ""
	@echo "Uso del analizador:"
	@echo ""
	@echo "  ./parser archivo.txt    - Analizar un archivo"
	@echo "  ./parser                - Modo interactivo"
	@echo ""
