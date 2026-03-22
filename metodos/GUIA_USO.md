# Métodos Numéricos - Guía de Uso

## Archivos implementados

### 1. Serie de Taylor (`taylor.m`)
Aproxima la función e^x usando series de Taylor.

**Características:**
- Aproxima e^x en x=1 por defecto
- Muestra convergencia con hasta 10 términos
- Calcula errores absolutos y relativos
- Genera gráficas de convergencia

**Uso:**
```matlab
taylor()
```

### 2. Método de Bisección (`biseccion.m`)
Encuentra raíces de ecuaciones usando el método de bisección.

**Características:**
- Función ejemplo: f(x) = x² - 4 (raíz en x=2)
- Intervalo: [0, 3]
- Tolerancia: 1e-6
- Muestra tabla de iteraciones
- Genera gráfica de la función y la raíz

**Uso:**
```matlab
biseccion()
```

### 3. Método de Newton-Raphson (`newton_raphson.m`)
Encuentra raíces usando el método de Newton-Raphson.

**Características:**
- Función ejemplo: f(x) = x² - 4
- Punto inicial: x₀ = 3
- Tolerancia: 1e-6
- Muestra proceso iterativo con tangentes
- Convergencia más rápida que bisección

**Uso:**
```matlab
newton_raphson()
```

### 4. Comparación de métodos (`comparacion_raices.m`)
Compara bisección vs Newton-Raphson.

**Características:**
- Función de prueba: f(x) = x³ - x - 2
- Compara número de iteraciones
- Muestra velocidad de convergencia
- Gráficas comparativas de error

**Uso:**
```matlab
comparacion_raices()
```

### 5. Script principal (`main.m`)
Menú interactivo para ejecutar todos los métodos.

**Uso:**
```matlab
main()
```

## Modificar las funciones

Para usar tus propias funciones, edita los archivos:

### En `biseccion.m`:
```matlab
% Línea 9-10: Cambia la función
f = @(x) tu_funcion_aqui;

% Línea 13-14: Cambia el intervalo
a = limite_inferior;
b = limite_superior;
```

### En `newton_raphson.m`:
```matlab
% Línea 9-11: Cambia función y derivada
f = @(x) tu_funcion;
df = @(x) tu_derivada;

% Línea 14: Cambia punto inicial
x0 = tu_punto_inicial;
```

### En `taylor.m`:
```matlab
% Línea 9: Cambia el punto de evaluación
x = tu_valor;

% Para aproximar otras funciones, modifica el cálculo
% de términos en la línea 21-23
```

## Ejemplos adicionales

### Ejemplo 1: Encontrar √5 usando bisección
```matlab
f = @(x) x^2 - 5;
% Intervalo [2, 3], raíz ≈ 2.236
```

### Ejemplo 2: Resolver x³ - 2x - 5 = 0
```matlab
f = @(x) x^3 - 2*x - 5;
df = @(x) 3*x^2 - 2;
% Punto inicial x0 = 2
```

## Resultados esperados

### Serie de Taylor (e¹):
- Con 10 términos: error < 0.00001%
- Valor aproximado: 2.71828183

### Bisección (x² - 4 = 0):
- Raíz aproximada: 2.000000
- Iteraciones: ~20

### Newton-Raphson (x² - 4 = 0):
- Raíz aproximada: 2.000000
- Iteraciones: ~5

## Notas

- Todos los métodos generan gráficas automáticamente
- Los resultados se muestran en la ventana de comandos
- Para modificar tolerancias, busca la variable `tol` en cada archivo
- Para cambiar iteraciones máximas, busca `max_iter`
