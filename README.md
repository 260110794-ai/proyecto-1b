# Problema 2: Modulo Geometrico-Vectorial

## Enunciado y proposito
En graficos por computadora y modelado de redes se representan desplazamientos y distancias entre nodos con coordenadas en un plano cartesiano 2D. Se necesita calcular la variacion de posicion y la magnitud del vector entre un punto A y un punto B, para usarla en un sistema de navegacion/GPS.

## Entradas y salidas
| Entrada | Tipo de dato | Valores validos |
| --- | --- | --- |
| x1, y1: punto inicial | decimal (double) | cualquier numero real |
| x2, y2: punto final | decimal (double) | cualquier numero real |

**Salidas:** incremento en X, incremento en Y y magnitud del vector (distancia entre los puntos), con dos decimales.

## Procedimiento de solucion
1. incrementoX = x2 - x1
2. incrementoY = y2 - y1
3. magnitud = raiz( incrementoX^2 + incrementoY^2 )  (teorema de Pitagoras)

Pseudocodigo:

```
leer x1, y1, x2, y2
incrementoX = x2 - x1
incrementoY = y2 - y1
magnitud = RC(incrementoX^2 + incrementoY^2)
mostrar incrementoX, incrementoY, magnitud
```

## Partes principales del programa
- Lectura de las cuatro coordenadas con `Scanner`.
- Calculo de los incrementos.
- Calculo de la magnitud con `Math.sqrt` y `Math.pow`.
- Salida con dos decimales.

## Compilar y ejecutar
Desde la carpeta `problemas/problema-2/src`:

```
javac Problema2.java
java Problema2
```

Introduce los datos en este orden: x1, y1, x2, y2 (con punto decimal).

## Ejemplo explicado
Entrada: x1 = 25, y1 = 92, x2 = 35.4, y2 = 55.6  
Calculo: dx = 35.4 - 25 = 10.4; dy = 55.6 - 92 = -36.4; magnitud = raiz(10.4^2 + 36.4^2) = raiz(1433.12) = 37.86  
Salida:

```
Incremento en X: 10.40
Incremento en Y: -36.40
Magnitud del vector: 37.86
```

## Pruebas
[Casos de prueba](pruebas/casos-prueba.md)
