# Analizador Sintáctico LR con Flex y Yacc/Bison

Este proyecto implementa un analizador sintáctico para un lenguaje de programación simplificado utilizando las herramientas **Flex** (para análisis léxico) y **Bison** (para análisis sintáctico).

## 📋 Descripción

El analizador es capaz de reconocer y validar la estructura sintáctica de programas escritos en un lenguaje similar a C/Java. Genera un árbol de análisis implícito mediante mensajes de traza indentados y reporta errores sintácticos con precisión.

### Características del Lenguaje
- **Variables**: Tipos `int`, `float`, `string`.
- **Control de Flujo**: `if`, `else`, `while`, `for`.
- **Funciones**: Declaración y llamadas con parámetros.
- **Operaciones**: Aritméticas, lógicas y relacionales.
- **E/S**: `print`, `read`.
- **Comentarios**: De línea (`//`) y de bloque (`/* ... */`).

## 🚀 Requisitos Previo

Para compilar y ejecutar este proyecto en Ubuntu/Debian, necesitas instalar:

```bash
sudo apt update
sudo apt install flex bison build-essential make
```

## 🛠️ Compilación

El proyecto incluye un `Makefile` para facilitar la gestión.

| Comando | Descripción |
|---------|-------------|
| `make` | Compila todo el proyecto y genera el ejecutable `parser`. |
| `make clean` | Elimina archivos objeto y ejecutables generados. |
| `make test` | Ejecuta todas las pruebas (válidas, errores y avanzadas). |

## 📖 Uso

### Modo Archivo
Para analizar un archivo de código fuente:

```bash
./parser archivo_entrada.txt
```

### Modo Interactivo
Para escribir código directamente en la terminal (presiona `Ctrl+D` para terminar):

```bash
./parser
```

### Ejemplos

**Entrada (`tests/test_valid.txt`):**
```c
int x = 10;
if (x > 5) {
    print("Mayor");
}
```

**Salida:**
```text
  Variable declarada e inicializada: x
✓ Estructura if reconocida
✓ Análisis sintáctico completado exitosamente.
  Total de construcciones válidas: 2
```

## 📂 Estructura del Proyecto

```
.
├── Makefile              # Script de automatización
├── README.md             # Esta documentación
├── TESTING.md            # Guía detallada de pruebas
├── src/
│   ├── main.c           # Punto de entrada
│   ├── parser.y         # Gramática (Bison)
│   └── scanner.l        # Reglas léxicas (Flex)
└── tests/
    ├── test_valid.txt    # Pruebas de éxito
    ├── test_errors.txt   # Pruebas de manejo de errores
    └── test_advanced.txt # Pruebas complejas
```

## ✒️ Autores
Desarrollado como proyecto de laboratorio para la asignatura de Compiladores.
