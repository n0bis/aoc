import Std

abbrev Point := Int × Int

def treePositions (input : String) : Std.HashSet Point :=
  let rows := (input.splitOn "\n").zipIdx
  rows.foldl (fun cells (row, y) =>
    row.toList.zipIdx.foldl (fun cells (c, x) =>
      if c == '#' then cells.insert (x, y) else cells) cells) {}

def formsSquare (grid : Std.HashSet Point) (p1 p2 : Point) : Bool :=
  let left := min p1.1 p2.1
  let right := max p1.1 p2.1
  let side := right - left
  p1.2 == p2.2 && side != 0 &&
    grid.contains (left, p1.2 + side) &&
    grid.contains (right, p1.2 + side)

def formsRotatedSquare (grid : Std.HashSet Point) (p1 p2 : Point) : Bool :=
  let (a, b) := if p1.1 < p2.1 then (p1, p2) else (p2, p1)

  if a.1 < b.1 && a.2 <= b.2 then
    let dx := b.1 - a.1
    let dy := b.2 - a.2
    let orthogonal : Point := (-dy, dx)
    let x : Point := (a.1 + orthogonal.1, a.2 + orthogonal.2)
    let y : Point := (b.1 + orthogonal.1, b.2 + orthogonal.2)
    grid.contains x && grid.contains y
  else false

def countSquares
  (grid : Std.HashSet Point)
  (check : Std.HashSet Point → Point → Point → Bool) : Nat :=
  let (_, total) := grid.toList.foldl
    (fun (state : List Point × Nat) point =>
      let (seen, total) := state
      let total := seen.foldl (fun count previous =>
        if check grid previous point then count + 1 else count
      ) total

      (point :: seen, total))
    ([], 0)

  total

def main (args : List String) : IO Unit := do
  match args with
  | [filename] =>
    let file <- IO.FS.readFile filename
    let grid := treePositions file
    IO.println s!"Squares: {countSquares grid formsSquare}"
    IO.println s!"Rotated Squares: {countSquares grid formsRotatedSquare}"
  | _ => IO.println "Usage: lean --run Main.lean <filename>"
