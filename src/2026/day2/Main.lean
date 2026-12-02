
def distance (position instruction n : Nat): Nat :=
  (instruction + n - position % n - 1) % n + 1

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let waypoint := "roygbv".toList
    let n := waypoint.length
    let instructions := file.toList.filterMap (waypoint.idxOf? ·)

    let totalDistance := instructions.foldl
      (fun position instruction => position + distance position instruction n) 0

    IO.println s!"Total distance: {totalDistance}"
  | _ => IO.println "Usage: lean --run Main.lean <filename>"
