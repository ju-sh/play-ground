/*
Made during Prof. Manas Thakur's talk during PL Winter school 2026
 */

public class BytecodeDisp {
    public static int arith(int a, int b, int c) {
        return a + b*c;
    }
    public static void main(String[] args) {
        //System.out.println("Msg: Hello");
        arith(2,3,4);
    }
}


/*
fam@ubu:~/gits/show-playground/java$ javac BytecodeDisp.java; javap -c BytecodeDisp
Compiled from "BytecodeDisp.java"
public class BytecodeDisp {
  public BytecodeDisp();
    Code:
       0: aload_0
       1: invokespecial #1                  // Method java/lang/Object."<init>":()V
       4: return

  public static int arith(int, int, int);
    Code:
       0: iload_0
       1: iload_1
       2: iload_2
       3: imul
       4: iadd
       5: ireturn

  public static void main(java.lang.String[]);
    Code:
       0: iconst_2
       1: iconst_3
       2: iconst_4
       3: invokestatic  #7                  // Method arith:(III)I
       6: pop
       7: return
}
*/
