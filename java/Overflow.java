/** The line from the old java.util.Arrays.binarySearch. Run: java Overflow.java */
public class Overflow {
    public static void main(String[] args) {
        int low = 1_200_000_000, high = 1_400_000_000;

        int broken = (low + high) / 2;
        int fixed = low + (high - low) / 2;

        System.out.println("(low + high) / 2       = " + broken);
        System.out.println("low + (high - low) / 2 = " + fixed);

        int[] a = new int[3];
        System.out.println(a[broken]);
    }
}
