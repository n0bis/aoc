

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let waypoint := "roygbv".toList
    let n := waypoint.length
    let instructions := 'r' :: file.toList
    let mut totalDistance := 0
    for (a, b) in instructions.zip instructions.tail do
      let i := waypoint.findIdx (· == a)
      let j := waypoint.findIdx (· == b)
      let distance := (j + n - i) % n
      let distance := if a == b then 6 else distance
      totalDistance := totalDistance + distance
    IO.println s!"Total distance: {totalDistance}"
  | _ => IO.println "Usage: lean --run Main.lean <filename>"
