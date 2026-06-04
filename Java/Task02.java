import java.util.Scanner;

public class Task02 {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("Enter first number: ");
        double a = scanner.nextDouble();
        System.out.print("Enter second number: ");
        double b = scanner.nextDouble();
        System.out.print("Choose operation (+ - * /): ");
        String op = scanner.next();
        double result = 0;
        switch (op) { case "+": result = a + b; break; case "-": result = a - b; break; case "*": result = a * b; break; case "/": result = b != 0 ? a / b : Double.NaN; break; default: System.out.println("Unknown operation"); return; }
        System.out.println("Result: " + result);
    }
}