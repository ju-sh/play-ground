/*
Rust type system is sound but not complete. So it will reject some
valid programs.

Made after attending Prof. Suresh Jaganathan's lecture at PL Winter
school 2026
*/

fn main() {
    let mut v = vec![1, 2, 3, 4, 5, 6];

    {
        // Mutable borrow on index 1
        let x = &mut v[1];

        // Mutable borrow on index 4. So, no conflict with `x`.
        let y = &mut v[4];

        /* Still error */
        // *x += 1;
        // *y += 1;
    }

    /*
    error[E0499]: cannot borrow `v` as mutable more than once at a time
      --> /home/famubu/rust/borrow_valid-but-incorrect.rs:8:18
       |
     5 |     let x = &mut v[1];
       |                  - first mutable borrow occurs here
    ...
     8 |     let y = &mut v[4];
       |                  ^ second mutable borrow occurs here
    ...
    11 |     *x += 1;
       |     ------- first borrow later used here
       |
       = help: use `.split_at_mut(position)` to obtain two mutable non-overlapping sub-slices
        */

    {
        // Solution
        /*
        Split into two mutable parts.
         - left: vec[0:2]
         - right: vec[2:]

        */
        let (left, right) = v.split_at_mut(2);

        // Mutable borrow on index 1
        let x = &mut left[1];

        // Mutable borrow on index 4. So, no conflict with `x`.
        let y = &mut right[2];

        *x += 1;
        *y += 1;
    }
}
