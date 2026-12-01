import Std

def mostCommon (numbers : List Int) : List Int :=
  numbers
    |> (fun xs => xs.mergeSort (fun a b => decide (a <= b)))
    |> List.splitBy (. == .)
    |> List.filterMap (fun group =>
      group.head?.map (fun head => (head, group.length)))
    |> (fun xs => xs.mergeSort (fun a b => decide (a.2 >= b.2)))
    |> List.take 3
    |> List.map Prod.fst

def leastCommon (numbers : List Int) : List Int :=
  numbers
    |> (fun xs => xs.mergeSort (fun a b => decide (a <= b)))
    |> List.splitBy (. == .)
    |> List.filterMap (fun group =>
      group.head?.map (fun head => (head, group.length)))
    |> (fun xs => xs.mergeSort (fun a b => decide (a.2 <= b.2)))
    |> List.take 3
    |> List.map Prod.fst

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let lines := file.splitOn "\n"
    let numbers := lines.filterMap (fun line => line.trimAscii.toInt?)
    let common := (mostCommon numbers).foldl (· * ·) 1
    let leastCommonNums := (leastCommon numbers).foldl (· * ·) 1
    IO.println s!"Most common numbers: {common}"
    IO.println s!"Least common numbers: {leastCommonNums}"
  | _ => IO.println "Usage: day1 <filename>"
