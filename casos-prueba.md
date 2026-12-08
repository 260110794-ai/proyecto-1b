# Casos de prueba: Problema 2 (Modulo Geometrico-Vectorial)

Los resultados esperados se calcularon a mano antes de ejecutar el programa. Se comparan con 2 decimales, que es la precision con la que el programa muestra los resultados; se acepta una diferencia menor a 0.005 por redondeo.

Formato de cada resultado: incremento en X, incremento en Y, magnitud.

| Caso | Entradas | Calculo manual | Esperado | Obtenido | Coincide |
| --- | --- | --- | --- | --- | --- |
| 1 | (0, 0) -> (3, 4) | dx = 3-0 = 3; dy = 4-0 = 4; raiz(9+16) = raiz(25) = 5 | 3.00, 4.00, 5.00 | 3.00, 4.00, 5.00 | Si |
| 2 | (25, 92) -> (35.4, 55.6) | dx = 35.4-25 = 10.4; dy = 55.6-92 = -36.4; raiz(108.16+1324.96) = raiz(1433.12) = 37.86 | 10.40, -36.40, 37.86 | 10.40, -36.40, 37.86 | Si |
| 3 | (1, 1) -> (1, 1) | dx = 0; dy = 0; raiz(0) = 0 (mismo punto) | 0.00, 0.00, 0.00 | 0.00, 0.00, 0.00 | Si |
| 4 | (-2, -3) -> (4, 5) | dx = 4-(-2) = 6; dy = 5-(-3) = 8; raiz(36+64) = 10 | 6.00, 8.00, 10.00 | 6.00, 8.00, 10.00 | Si |
| 5 | (0, 0) -> (5, 0) | dx = 5; dy = 0; raiz(25) = 5 (vector horizontal) | 5.00, 0.00, 5.00 | 5.00, 0.00, 5.00 | Si |
| 6 | (0, 0) -> (0, -7) | dx = 0; dy = -7; raiz(49) = 7 (vector vertical hacia abajo) | 0.00, -7.00, 7.00 | 0.00, -7.00, 7.00 | Si |
| 7 | (-5, -5) -> (-8, -9) | dx = -8-(-5) = -3; dy = -9-(-5) = -4; raiz(9+16) = 5 | -3.00, -4.00, 5.00 | -3.00, -4.00, 5.00 | Si |
| 8 | (1.5, 2.5) -> (4.5, 6.5) | dx = 3; dy = 4; raiz(25) = 5 (decimales) | 3.00, 4.00, 5.00 | 3.00, 4.00, 5.00 | Si |
| 9 | (10, 10) -> (0, 0) | dx = -10; dy = -10; raiz(200) = 14.14 | -10.00, -10.00, 14.14 | -10.00, -10.00, 14.14 | Si |
| 10 | (100, 200) -> (-50, -100) | dx = -50-100 = -150; dy = -100-200 = -300; raiz(22500+90000) = raiz(112500) = 335.41 | -150.00, -300.00, 335.41 | -150.00, -300.00, 335.41 | Si |

**Resumen:** 10 de 10 casos coinciden.

Los casos incluyen triangulos conocidos (3-4-5 y 6-8-10), puntos iguales, vectores horizontal y vertical, coordenadas negativas, decimales y valores grandes.

## Correcciones
Ningun caso fallo en la ejecucion final. Durante la depuracion se corrigio que los mensajes de captura del programa original nombraban mal las coordenadas (el orden pedido era x1, y1, x2, y2 pero los textos decian "x2 del punto inicial" para y1, etc.), y el resultado mostraba "Punto inicial P1: 35.40", que en realidad era una coordenada y no un punto. Ahora los mensajes piden x1, y1, x2 y y2 en ese orden y los resultados muestran cada punto completo como (x, y).
