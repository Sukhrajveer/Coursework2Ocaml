(** CW2, QUESTION 1 **)

type pos = int * int
type move = NE | NW | SE | SW

(* a (4 marks) *)
(* This function checks weather the rules are valid  based on the rues we are provided with*)
(* isValidSeq : pos -> pos list -> move list -> bool *)

let next_step (x,y) = function
| NE -> (x +1 , y+1)
| SE -> (x +1, y-1)
| NW -> (x -1 , y+1)
| SW -> (x -1 , y-1)


let rec exists (x, y) = function
| [] -> false 
| (a, b) :: xs -> (x = a && y = b) || exists (x,y) xs 


let is_opp (x,y) ys =
  exists (x,y) ys 

  let rec filter f  = function
  | [] -> []
  | x::xs -> if x = f then filter f xs else x :: filter f xs 

  let in_bounds (x,y) =
    x >= 1 &&  x <= 8 && y >= 1 && y <= 8




    let rec isValidSeq (pos:pos) (xs : pos list)(ms : move list) : bool =
      match ms with
      | [] -> true 
      | m:: ms' ->
        let n = next_step pos m in 
        let l = next_step n m in 
        if in_bounds n && in_bounds l && is_opp n xs && not (exists l xs) then 
          let xs' = filter n xs in
        isValidSeq l xs' ms'
else 
  false 

(* b (6 marks) *)

type pos = int* int ;;
type mov = NE | NW | SE | SW;;

let next(x,y) = function 
| NE -> (x +1 , y+1)
| SE -> (x +1, y-1)
| NW -> (x -1 , y+1)
| SW -> (x -1 , y-1);;

let rec exists (x,y) = function 
| [] -> []
| (a,b) :: xs -> (x = a && y = b) || exists (x,y) xs

let is_opp (x,y) ys =
  exists (x,y) ys;;

  let rec filter f ys =
    match 1st with
    |[] -> []
    | x :: xs-> if x then x :: filter f xs else filter f xs 

    let rec map f = function
    | []->[]
    |x::xs -> (f x) :: (map f xs);;

    let rec flatten = function
    | [] -> []
    | x::xs -> x @(flatten xs);;

    let rec remove_pos (px,py) = function
    | [] -> []
    | (x,y) :: xs ->
      if (px = x && py = y) then remove_pos (px,py) xs 
      else (x,y) :: remove_pos (px,py) xs 


    

(* allMoves : pos -> pos list -> move list list *)
let allMoves p ps = failwith "not implemented"
