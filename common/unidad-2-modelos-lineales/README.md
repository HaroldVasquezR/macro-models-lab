# Unidad 2. Modelos lineales e IS–LM

Curso Práctico de Modelos Macroeconómicos Computacionales — INTEC  
Harold Vásquez, Ph.D. · Versión simplificada 1.1

## Trabajo en clase

Seleccione `scripts/` como carpeta actual en MATLAB u Octave. Abra el archivo de la parte correspondiente y pulse **Ejecutar**, o escriba su nombre en la consola:

```matlab
metodos_lineales
islm_cerrado
islm_abierto
```

Ejecute una parte a la vez. Los scripts muestran los parámetros, las matrices, la solución y los gráficos; las variables quedan en el espacio de trabajo. Para cambiar un parámetro, edite su valor en el archivo y vuelva a ejecutarlo desde el principio.

| Material | Ubicación | Tiempo de clase |
|---|---|---:|
| Métodos lineales | `present/Parte_1_Metodos_Lineales.pdf` | 4 horas |
| IS–LM cerrado | `present/Parte_2_ISLM_Cerrado.pdf` | 2 horas |
| IS–LM abierto | `present/Parte_3_ISLM_Abierto.pdf` | 2 horas |
| Práctica | `practicas/Practica_02_ISLM_Abierto.pdf` | Trabajo independiente |

## Práctica

Seleccione `practicas/` como carpeta actual. Complete `practica_02.m` siguiendo el enunciado. La plantilla declara los parámetros y deja pendientes los cálculos que debe realizar el estudiante.

## Función de Jacobi

`scripts/jacobi.m` es la única función auxiliar. Uso: `[x,iter,convergio] = jacobi(A,d,x0,tol,maxit)`. Una cuarta salida opcional contiene el historial de residuos. El modelo abierto usa un sistema reducido equivalente para aplicar Jacobi y después comprueba las once ecuaciones originales.

Los cálculos requieren funciones básicas de MATLAB/Octave, sin paquetes adicionales. Las figuras aparecen en pantalla; su exportación es opcional. La ejecución nativa de esta versión sigue pendiente; las ecuaciones y las cifras de referencia fueron contrastadas por cálculo independiente.

Los ejemplos son ilustrativos y no constituyen estimaciones ni pronósticos para República Dominicana o Estados Unidos. Las soluciones docentes, fuentes LaTeX y lecturas de terceros se conservan en el material interno del curso.
