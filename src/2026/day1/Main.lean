import Std

def countNumbers (numbers : List Int) : Std.HashMap Int Nat :=
  numbers.foldl
    (fun counts n => counts.insert n (counts.getD n 0 + 1))
    {}

def topThree (numbers : Std.HashMap Int Nat) (before : (Int × Nat) -> (Int × Nat) -> Bool) : List Int := Id.run do
  let mut best : List (Int × Nat) := []
  for num in numbers do
    best := ((num :: best).mergeSort before).take 3
  return best.map Prod.fst

def mostCommon (numbers : Std.HashMap Int Nat) : List Int :=
  topThree numbers (fun a b => decide (a.2 >= b.2))

def leastCommon (numbers : Std.HashMap Int Nat) : List Int :=
  topThree numbers (fun a b => decide (a.2 <= b.2))

def product (numbers : List Int) : Int :=
  numbers.foldl (· * ·) 1

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let numbers := file.splitOn "\n"
      |> .filterMap (fun line => line.trimAscii.toInt?)
    let counts := countNumbers numbers
    IO.println s!"Most common product: {product (mostCommon counts)}"
    IO.println s!"Least common product: {product (leastCommon counts)}"
  | _ => IO.println "Usage: lean --run Main.lean <filename>"
