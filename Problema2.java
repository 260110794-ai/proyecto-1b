/*
 * Problema 2: Modulo Geometrico-Vectorial
 * Proposito: calcular la variacion de posicion y la magnitud del vector entre
 *            dos puntos de un plano cartesiano 2D (distancia entre A y B).
 * Entradas:  x1, y1 = coordenadas del punto inicial (numeros reales)
 *            x2, y2 = coordenadas del punto final (numeros reales)
 * Salidas:   incremento en X, incremento en Y y magnitud del vector.
 */
import java.util.Locale;
import java.util.Scanner;

public class Problema2 {
    public static void main(String[] args) {
        Scanner entrada = new Scanner(System.in).useLocale(Locale.US);

        System.out.println("=================================");
        System.out.println(" MODULO GEOMETRICO-VECTORIAL");
        System.out.println("=================================");

        // Lectura de las coordenadas de los dos puntos
        System.out.print("Ingrese x1 del punto inicial: ");
        double x1 = entrada.nextDouble();
        System.out.print("Ingrese y1 del punto inicial: ");
        double y1 = entrada.nextDouble();
        System.out.print("Ingrese x2 del punto final: ");
        double x2 = entrada.nextDouble();
        System.out.print("Ingrese y2 del punto final: ");
        double y2 = entrada.nextDouble();

        // Incrementos (variacion de posicion)
        double incrementoX = x2 - x1;
        double incrementoY = y2 - y1;

        // Magnitud del vector: raiz de la suma de los cuadrados de los incrementos
        double magnitud = Math.sqrt(Math.pow(incrementoX, 2) + Math.pow(incrementoY, 2));

        System.out.println("========== RESULTADOS ==========");
        System.out.printf(Locale.US, "Punto inicial P1: (%.2f, %.2f)%n", x1, y1);
        System.out.printf(Locale.US, "Punto final P2: (%.2f, %.2f)%n", x2, y2);
        System.out.printf(Locale.US, "Incremento en X: %.2f%n", incrementoX);
        System.out.printf(Locale.US, "Incremento en Y: %.2f%n", incrementoY);
        System.out.printf(Locale.US, "Magnitud del vector: %.2f%n", magnitud);
        System.out.println("================================");

        entrada.close();
    }
}
