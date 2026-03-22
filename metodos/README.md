# Proyecto Final - Análisis Numérico

## Información General

**Autores**

- Oscar Leandro Agudelo Franco  
  oscarl.agudelof@uqvirtual.edu.co
- Walter Granada  
  walterj.granadab@uqvirtual.edu.co

**Docente**  
Pedro Elías Martínez Álvarez

**Institución**  
Universidad del Quindío  
Facultad de Ingeniería  
Programa Ingeniería de Sistemas y Computación  
Armenia, 2026

---

## Contenido

1. [Introducción](#1-introducción)
2. [Objetivos](#2-objetivos)
3. [Aproximación por Series de Taylor](#3-aproximación-por-series-de-taylor)
	- 3.1 Descripción del problema
	- 3.2 Implementación del método numérico
	- 3.3 Validación del resultado
	- 3.4 Análisis y conclusiones
4. [Métodos de Búsqueda de Raíces de Ecuaciones](#4-métodos-de-búsqueda-de-raíces-de-ecuaciones)
	- 4.1 Descripción del problema
	- 4.2 Implementación del método numérico
	- 4.3 Validación del resultado
	- 4.4 Análisis y conclusiones
5. [Análisis de Regresión para Modelado Predictivo](#5-análisis-de-regresión-para-modelado-predictivo)
	- 5.1 Descripción del problema
	- 5.2 Implementación del método numérico
	- 5.3 Validación del resultado
	- 5.4 Análisis y conclusiones
6. [Interpolación Polinómica para Datos Experimentales](#6-interpolación-polinómica-para-datos-experimentales)
	- 6.1 Descripción del problema
	- 6.2 Implementación del método numérico
	- 6.3 Validación del resultado
	- 6.4 Análisis y conclusiones
7. [Integración Numérica de Datos Irregulares](#7-integración-numérica-de-datos-irregulares)
	- 7.1 Descripción del problema
	- 7.2 Implementación del método numérico
	- 7.3 Validación del resultado
	- 7.4 Análisis y conclusiones
8. [Solución Numérica de EDOs](#8-solución-numérica-de-edos)
	- 8.1 Descripción del problema
	- 8.2 Implementación del método numérico
	- 8.3 Validación del resultado
	- 8.4 Análisis y conclusiones
9. [Uso de IA](#9-uso-de-ia)
10. [Referencias bibliográficas](#10-referencias-bibliográficas)

---

## 1. Introducción

En el ámbito de la ingeniería, la resolución de problemas complejos a menudo se enfrenta a la limitación de no contar con soluciones analíticas exactas o de lidiar con datos experimentales cuya naturaleza es intrínsecamente discreta. Ante este escenario, el cálculo numérico surge como una herramienta indispensable, permitiendo transformar modelos matemáticos continuos en algoritmos computacionales capaces de proporcionar soluciones aproximadas con un alto grado de precisión.

El propósito general de este proyecto es implementar y validar diversos algoritmos numéricos para abordar problemas fundamentales en la práctica profesional, tales como la linealización de sistemas, la localización de raíces, el modelado predictivo y la integración de variables físicas. La importancia de este trabajo radica en la capacidad del ingeniero para no solo ejecutar estos métodos, sino para analizar críticamente la convergencia, la estabilidad y el error de truncamiento asociado a cada técnica, garantizando así la fiabilidad de los resultados obtenidos.

La metodología se fundamenta en un enfoque comparativo y computacional. Para cada unidad temática, se seleccionará un caso de estudio real o un conjunto de datos experimentales. Los algoritmos serán desarrollados e implementados utilizando el software MATLAB, lo que permitirá la generación de gráficas comparativas y el cálculo de errores relativos y absolutos. Se priorizará el análisis de la sensibilidad de los métodos ante cambios en los parámetros iniciales y el tamaño del paso (h).

El informe se organiza de manera secuencial, partiendo desde el análisis de funciones individuales hasta la resolución de sistemas dinámicos:

- Fundamentos de aproximación: desarrollo de la Serie de Taylor.
- Búsqueda de raíces: comparativa entre Bisección y Newton-Raphson.
- Modelado de datos: análisis de regresión e interpolación polinómica.
- Cálculo numérico aplicado: integración de curvas y solución de EDOs.
- Conclusiones: síntesis de hallazgos y recomendaciones técnicas.

## Ejecución rápida

1. Abrir MATLAB/Octave en la carpeta del proyecto.  
2. Ejecutar `main` para ver el menú.  
3. Opción 6 abre una GUI simple para ingresar parámetros y correr Taylor, Bisección o Newton-Raphson con tus datos.  
4. Opción 7 ejecuta el ejemplo aplicado de decaimiento de contaminante con tablas y gráficas.

## 2. Objetivos

### Objetivo general

Desarrollar e implementar algoritmos computacionales basados en métodos numéricos para la resolución de problemas de ingeniería, evaluando su precisión, eficiencia y aplicabilidad en el modelado de fenómenos reales mediante el uso de herramientas de software especializado (MATLAB).

### Objetivos específicos

- Aproximar funciones no lineales mediante Series de Taylor, evaluando el impacto del orden de expansión en la precisión del modelo.
- Contrastar la eficiencia y rapidez de convergencia entre métodos cerrados (Bisección) y abiertos (Newton-Raphson) en la búsqueda de raíces.
- Modelar comportamientos de datos experimentales a través de técnicas de regresión y de interpolación (Lagrange y Newton), seleccionando el ajuste óptimo para predicciones futuras.
- Estimar magnitudes físicas mediante la integración numérica y la resolución de ecuaciones diferenciales ordinarias (EDO) empleando esquemas de Euler y Runge-Kutta.

## 3. Aproximación por Series de Taylor

### 3.1 Descripción del problema

Las Series de Taylor permiten aproximar funciones complejas con polinomios, especialmente cuando evaluar la función exacta es costoso o poco práctico. Muchos procesos reales tienen una tasa de cambio proporcional a su valor actual (medicina, química, ambiente). Caso de interés social: disminución de contaminante en un tanque de agua con modelo \( \frac{dC}{dt} = -k C \) y solución \( C(t) = C_0 e^{-k t} \). Con \(C_0 = 100\) mg/L y \(k = 0.4\ \text{h}^{-1}\), se aproxima en \(0 \le t \le 5\) h para analizar el error al truncar la serie en distintos órdenes.

### 3.2 Implementación del método numérico

- General: `src/taylor/taylor.m` calcula \(e^x\) sumando términos \(x^n/n!\), reporta aproximación, error y gráfica de convergencia. Ejecutable desde `main` (opción 1) o llamando `taylor`.
- Caso contaminante: `src/taylor/taylor_contaminante.m` usa la serie de Maclaurin de \(e^{-0.4 t}\) y truncamientos \(N = [1,2,4,6,8]\). Grafica \(C(t)\) exacta y aproximaciones, muestra tabla de errores en \(t = 0.5,1,2,3,4,5\) y error absoluto en escala semilog. Ejecutable desde `main` (opción 7) o llamando `taylor_contaminante`.

### 3.3 Validación del resultado

Se compara cada polinomio con la solución exacta: \(e^x\) para el caso general y \(C(t) = 100 e^{-0.4 t}\) para el contaminante. Se reportan tablas de error absoluto en puntos específicos y gráficas de error en escala semilog para visualizar el truncamiento.

### 3.4 Análisis y conclusiones

Los polinomios de orden bajo son precisos solo cerca del punto de expansión. Al aumentar el orden (N=6,8) la aproximación sigue la solución exacta en un intervalo más amplio, confirmando la naturaleza local de la serie de Taylor y su utilidad práctica para estimar tiempos de depuración en el ejemplo ambiental.

## 4. Métodos de Búsqueda de Raíces de Ecuaciones

### 4.1 Descripción del problema

Localizar raíces reales de funciones continuas. Se emplea el caso \(f(x) = x^2 - 4\), cuya raíz positiva es \(x = 2\).

### 4.2 Implementación del método numérico

`src/raices/biseccion.m` aplica el método de intervalos con cambio de signo en \([0, 3]\) hasta cumplir la tolerancia. `src/raices/newton_raphson.m` usa la derivada \(2x\) y actualiza \(x_{n+1} = x_n - f(x_n)/f'(x_n)\). Ambos pueden correrse desde `main` (opciones 2 y 3, o la opción 5 para verlos seguidos).

### 4.3 Validación del resultado

Cada script reporta la raíz aproximada, el valor de \(f(\text{raíz})\) y las iteraciones. El resultado coincide con la solución analítica \(x = 2\) y cumple la tolerancia establecida.

### 4.4 Análisis y conclusiones

Bisección es más lenta pero garantiza convergencia si existe cambio de signo. Newton-Raphson converge en pocas iteraciones cuando la semilla es razonable y la derivada está disponible; en el ejemplo es más rápido, aunque depende de una buena elección de \(x_0\).

## 5. Análisis de Regresión para Modelado Predictivo

### 5.1 Descripción del problema

_Pendiente de desarrollo._

### 5.2 Implementación del método numérico

_Pendiente de desarrollo._

### 5.3 Validación del resultado

_Pendiente de desarrollo._

### 5.4 Análisis y conclusiones

_Pendiente de desarrollo._

## 6. Interpolación Polinómica para Datos Experimentales

### 6.1 Descripción del problema

_Pendiente de desarrollo._

### 6.2 Implementación del método numérico

_Pendiente de desarrollo._

### 6.3 Validación del resultado

_Pendiente de desarrollo._

### 6.4 Análisis y conclusiones

_Pendiente de desarrollo._

## 7. Integración Numérica de Datos Irregulares

### 7.1 Descripción del problema

_Pendiente de desarrollo._

### 7.2 Implementación del método numérico

_Pendiente de desarrollo._

### 7.3 Validación del resultado

_Pendiente de desarrollo._

### 7.4 Análisis y conclusiones

_Pendiente de desarrollo._

## 8. Solución Numérica de EDOs

### 8.1 Descripción del problema

_Pendiente de desarrollo._

### 8.2 Implementación del método numérico

_Pendiente de desarrollo._

### 8.3 Validación del resultado

_Pendiente de desarrollo._

### 8.4 Análisis y conclusiones

_Pendiente de desarrollo._

## 9. Uso de IA

- Sección utilizada: introducción.
- Herramienta: Gemini 3.
- Propósito: mejorar la coherencia del documento.

## 10. Referencias bibliográficas

_Pendiente de consolidación de fuentes._
