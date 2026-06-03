import java.util.*;
public class java {
    static int add(int a, int b) {
        return a + b;
    }
    static double add(double a, double b) {
        return a + b;
    }
    static int add(int a, int b, int c) {
        return a + b + c;
    }
    static int fibonacci(int n) {
        if (n <= 1)
            return n;
        return fibonacci(n - 1) + fibonacci(n - 2);
    }
        public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Hello, World!");
        System.out.print("Enter two numbers: ");
        double a = sc.nextDouble();
        double b = sc.nextDouble();
        System.out.println("Addition = " + (a + b));
        System.out.println("Subtraction = " + (a - b));
        System.out.println("Multiplication = " + (a * b));
        if (b != 0)
            System.out.println("Division = " + (a / b));
        System.out.print("Enter integer: ");
        int num = sc.nextInt();
        if (num % 2 == 0)
            System.out.println("Even");
        else
            System.out.println("Odd");
        System.out.print("Enter year: ");
        int year = sc.nextInt();
        if ((year % 4 == 0 && year % 100 != 0) || year % 400 == 0)
            System.out.println("Leap Year");
        else
            System.out.println("Not Leap Year");
        System.out.print("Enter number: ");
        int tableNum = sc.nextInt();
        for (int i = 1; i <= 10; i++) {
            System.out.println(tableNum + " x " + i + " = " + (tableNum * i));
        }
        int i = 10;
        float f = 10.5f;
        double d = 20.55;
        char ch = 'A';
        boolean flag = true;
        System.out.println(i);
        System.out.println(f);
        System.out.println(d);
        System.out.println(ch);
        System.out.println(flag);
        double value = 15.75;
        int intValue = (int) value;
        System.out.println("Double to Int = " + intValue);
        int x = 50;
        double doubleValue = x;
        System.out.println("Int to Double = " + doubleValue);
        int result = 10 + 5 * 2;
        System.out.println("Result = " + result);
        System.out.print("Enter Marks: ");
        int marks = sc.nextInt();
        if (marks >= 90)
            System.out.println("Grade A");
        else if (marks >= 80)
            System.out.println("Grade B");
        else if (marks >= 70)
            System.out.println("Grade C");
        else if (marks >= 60)
            System.out.println("Grade D");
        else
            System.out.println("Grade F");
        System.out.print("Enter number for factorial: ");
        int n = sc.nextInt();
        long fact = 1;
        for (int j = 1; j <= n; j++)
            fact *= j;
        System.out.println("Factorial = " + fact);
        System.out.println(add(10, 20));
        System.out.println(add(10.5, 20.5));
        System.out.println(add(10, 20, 30));
        System.out.print("Enter Fibonacci position: ");
        int fib = sc.nextInt();
        System.out.println("Fibonacci = " + fibonacci(fib));
        System.out.print("Enter array size: ");
        int size = sc.nextInt();
        int[] arr = new int[size];
        int sum = 0;
        for (int j = 0; j < size; j++) {
            arr[j] = sc.nextInt();
            sum += arr[j];
        }
        System.out.println("Sum = " + sum);
        System.out.println("Average = " + (double) sum / size);
        sc.nextLine();
        System.out.print("Enter String: ");
        String str = sc.nextLine();
        String reversed = new StringBuilder(str).reverse().toString();
        System.out.println("Reversed = " + reversed);
        String cleaned = str.replaceAll("[^a-zA-Z0-9]", "").toLowerCase();
        if (cleaned.equals(new StringBuilder(cleaned).reverse().toString()))
            System.out.println("Palindrome");
        else
            System.out.println("Not Palindrome");
        ArrayList<String> students = new ArrayList<>();
        students.add("John");
        students.add("David");
        students.add("Alice");
        System.out.println(students);
        HashMap<Integer, String> map = new HashMap<>();
        map.put(101, "John");
        map.put(102, "David");
        System.out.println("Student 101 = " + map.get(101));
        List<String> names = new ArrayList<>();
        names.add("Zara");
        names.add("John");
        names.add("Alice");
        Collections.sort(names, (s1, s2) -> s1.compareTo(s2));
        System.out.println(names);
        List<Integer> numbers =
                Arrays.asList(1,2,3,4,5,6,7,8,9,10);
        numbers.stream()
                .filter(k -> k % 2 == 0)
                .forEach(System.out::println);
                class Car {
                    String make;
                    String model;
                    int year;
                    Car(String make, String model, int year) {
                        this.make = make;
                        this.model = model;
                        this.year = year;
                    }
                    void displayDetails() {
                        System.out.println("Car: " + make + " " + model + " " + year);
                    }
                }
                class Animal {
                    void makeSound() {
                        System.out.println("Animal Sound");
                    }
                }
                class Dog extends Animal {
                    @Override
                    void makeSound() {
                        System.out.println("Bark");
                    }
                }
                interface Playable {
                    void play();
                }
                class Guitar implements Playable {
                    public void play() {
                        System.out.println("Playing Guitar");
                    }
                }
                class Piano implements Playable {
                    public void play() {
                        System.out.println("Playing Piano");
                    }
                }
                class InvalidAgeException extends Exception {
                    InvalidAgeException(String msg) {
                        super(msg);
                    }
                }
        sc.close();
    }
}