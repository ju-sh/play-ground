#[derive(Debug)]
enum List<T>{
    Nil,
    Cons(T, Box<List<T>>),
}

fn main() {
  let list: List<i32> = List::Cons(1, Box::new(List::Cons(2, Box::new(List::Nil))));
  println!("{:?}", list);
}
