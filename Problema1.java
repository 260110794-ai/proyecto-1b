/*
 * Problema 1: Modulo Financiero-Logico
 * Proposito: determinar la tasa de impuesto aplicable a la compra de equipo
 *            informatico segun dos condiciones logicas.
 * Entradas:  p = comprador es estudiante acreditado (1 = verdadero, 0 = falso)
 *            q = equipo pertenece al catalogo educativo (1 = verdadero, 0 = falso)
 *            precio = precio del equipo antes de impuesto (numero >= 0)
 * Salidas:   tasa de impuesto (0%, 8% o 16%), monto del impuesto y total a pagar.
 */
import java.util.Locale;
import java.util.Scanner;

public class Problema1 {
    public static void main(String[] args) {
        Scanner entrada = new Scanner(System.in).useLocale(Locale.US);

        System.out.println("===============================");
        System.out.println("===== MODULO FINANCIERO =====");
        System.out.println("===============================");

        System.out.print("Es estudiante acreditado? (1 = verdadero, 0 = falso): ");
        int valorP = entrada.nextInt();
        System.out.print("El equipo es del catalogo educativo? (1 = verdadero, 0 = falso): ");
        int valorQ = entrada.nextInt();
        System.out.print("Ingrese el precio del equipo: ");
        double precio = entrada.nextDouble();

        // Validacion de datos de entrada
        if ((valorP != 0 && valorP != 1) || (valorQ != 0 && valorQ != 1) || precio < 0) {
            System.out.println("Datos invalidos: p y q deben ser 0 o 1 y el precio no puede ser negativo.");
            return;
        }

        boolean estudiante = (valorP == 1);
        boolean equipoEducativo = (valorQ == 1);

        // Si ambas condiciones se cumplen (p AND q) no hay impuesto.
        // Si se cumple solo una (equivale a p XOR q) la tasa es 8%.
        // Si no se cumple ninguna (NOT (p OR q)) la tasa es 16%.
        double tasa;
        if (estudiante && equipoEducativo) {
            tasa = 0.0;
        } else if (estudiante || equipoEducativo) {
            tasa = 0.08;
        } else {
            tasa = 0.16;
        }

        double impuesto = precio * tasa;
        double total = precio + impuesto;

        System.out.println("======== RESULTADOS ========");
        System.out.printf(Locale.US, "Tasa de impuesto: %.0f%%%n", tasa * 100);
        System.out.printf(Locale.US, "Monto del impuesto: $%.2f%n", impuesto);
        System.out.printf(Locale.US, "Total a pagar: $%.2f%n", total);
        System.out.println("============================");

        entrada.close();
    }
}
