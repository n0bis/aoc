import Std.Data.HashMap

def frequencies (input : String) : Std.HashMap Int Nat :=
  input.split Char.isWhitespace
    |> Std.Iter.filterMap String.Slice.toInt?
    |> Std.Iter.fold (fun counts x =>
        counts.insert x (counts.getD x 0 + 1)) {}

def commonProduct
    (compare : Nat → Nat → Bool)
    (counts : Std.HashMap Int Nat) : Int :=
  counts.toList
    |> (fun xs =>
        xs.mergeSort (fun (_, a) (_, b) => compare a b))
    |> List.take 3
    |> List.map Prod.fst
    |> List.foldl (· * ·) 1

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let counts := frequencies file
    let mostCommon := commonProduct (· > ·) counts
    let leastCommon := commonProduct (· < ·) counts
    IO.println s!"Most common product: {mostCommon}"
    IO.println s!"Least common product: {leastCommon}"
  | _ => IO.println "Usage: lean --run Main.lean <filename>"
