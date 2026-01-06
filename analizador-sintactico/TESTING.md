# Guía de Pruebas (TESTING.md)

Este documento detalla cómo realizar las pruebas del Analizador Sintáctico LR para validar su correcto funcionamiento, robustez y manejo de errores.

## 🧪 Prerrequisitos

Asegúrate de haber compilado el proyecto exitosamente:
```bash
make clean
make
```

Esto generará el ejecutable `parser` en el directorio actual.

---

## 1. Pruebas Automatizadas

El proyecto incluye un comando para ejecutar todas las pruebas de una sola vez:

```bash
make test
```

Esto ejecutará secuencialmente:
1. Pruebas válidas (`make test-valid`)
2. Pruebas de errores (`make test-errors`)
3. Pruebas avanzadas (`make test-advanced`)

---

## 2. Pruebas Manuales y Depuración

Puedes probar archivos individuales o escribir código interactivamente.

### 2.1 Caso de Prueba: Estructuras Básicas

**Archivo:** `tests/test_valid.txt`
**Comando:** `./parser tests/test_valid.txt`

**Qué verificar:**
- El mensaje final debe ser "✅ ANÁLISIS COMPLETADO SIN ERRORES".
- No debe haber mensajes que empiecen con "❌ Error sintáctico".
- Verifica que se identifiquen las declaraciones de variables y funciones.

### 2.2 Caso de Prueba: Manejo de Errores

**Archivo:** `tests/test_errors.txt`
**Comando:** `./parser tests/test_errors.txt`

**Qué verificar:**
- El analizador **NO** debe detenerse en el primer error (gracias a la recuperación de errores).
- Al final debe reportar "❌ ANÁLISIS COMPLETADO CON X ERROR(ES)".
- Revisa que los errores reportados coincidan con las líneas problemáticas (ej. falta de punto y coma, paréntesis desbalanceados).

### 2.3 Caso de Prueba: Programas Complejos

**Archivo:** `tests/test_advanced.txt`
**Comando:** `./parser tests/test_advanced.txt`

**Qué verificar:**
- Este archivo contiene funciones recursivas y lógica anidada.
- Debe analizarse exitosamente sin errores.
- Observa la indentación en la salida para verificar que las estructuras anidadas (como `if` dentro de `while`) se están parseando en la jerarquía correcta.

---

## 3. Pruebas Interactivas (Paso a Paso)

Puedes usar el modo interactivo para probar casos pequeños rápidamente.

**Ejecutar:**
```bash
./parser
```

**Prueba 1: Declaración simple**
Entrada:
```c
int edad = 20;
```
Salida esperada:
```
  Variable declarada e inicializada: edad
```

**Prueba 2: Error intencional**
Entrada:
```c
if (x > 10 { print(x); }
```
Salida esperada:
```
❌ Error sintáctico en línea X: syntax error
   Cerca de: '{'
```

_(Nota: El mensaje exacto "syntax error" es generado por Bison por defecto cuando no se especifica uno más detallado, pero nuestro `yyerror` lo captura y formatea)._

---

## 4. Interpretación de Resultados

- **Mensajes con `✓`**: Indican que una estructura gramatical completa (sentencia, declaración) ha sido reconocida y reducida correctamente.
- **Mensajes indentados**: Indican el contenido de una estructura (ej. parámetros dentro de una función, sentencias dentro de un `if`).
- **Resumen Final**: Muestra el conteo total de construcciones exitosas y errores.

## 5. Preguntas Frecuentes de Evaluación

**P: ¿Cómo maneja el analizador los comentarios?**
R: El analizador léxico (`scanner.l`) detecta `//` y `/* ... */` y los ignora, por lo que no llegan al analizador sintáctico.

**P: ¿Qué pasa si olvido un punto y coma?**
R: Se activará la regla de error:
```yacc
| error SEMICOLON { yyerrok; error_count++; }
```
Esto permite reportar el error, descartar tokens hasta el siguiente punto y coma, y continuar analizando el resto del programa.

**P: ¿Soporta funciones anidadas?**
R: No, la gramática define funciones solo a nivel global (`declaracion_funcion`), no dentro de otras funciones.

---

## checklist de Entrega

Antes de la presentación o entrega, verifica:
- [ ] `make` compila sin advertencias (warnings).
- [ ] `make test` ejecuta sin fallos de segmentación (segfaults).
- [ ] El código está comentado.
- [ ] Los archivos fuente están en `src/`.
- [ ] `README.md` incluye instrucciones claras.
