/*
Made during Prof. Manas Thakur's talk during PL Winter school 2026
 */
public class Loop {
    public static void main(String[] args) {
        long sum = 0;
        for(int i=0; i<2000000; ++i) {
            sum += i%8; 
        }

        // Avoid compiler optimizing `sum` away
        System.out.println("Msg: " + sum);
    }
}

/*
$ javac Loop.java

$ # No JIT
$ time java -Xint Loop.java
Msg: 7000000

real    0m0.825s
user    0m0.771s
sys     0m0.056s

$ # With JIT
$ time java Loop.java
Msg: 7000000

real    0m0.468s
user    0m0.882s
sys     0m0.076s
*/
