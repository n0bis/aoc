def weight : Char -> Nat
  | 'o' => 1
  | 'y' => 2
  | 'g' => 3
  | 'b' => 4
  | 'v' => 5
  | 'r' => 6
  | _   => 6

def sortInstructions (instructions : List Char) : List Char :=
  instructions.mergeSort (fun a b => weight a >= weight b)

def distance (position instruction n : Nat): Nat :=
  (instruction + n - position % n - 1) % n + 1

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let waypoint := "roygbv".toList
    let n := waypoint.length
    let instructions := (sortInstructions file.toList).filterMap (waypoint.idxOf? ·)

    let totalDistance := instructions.foldl
      (fun position instruction => position + distance position instruction n) 0

    IO.println s!"Total distance: {totalDistance}"
  | _ => IO.println "Usage: lean --run Main.lean <filename>"
