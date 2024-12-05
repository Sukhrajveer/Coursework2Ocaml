(** CW2, QUESTION 2 **)

(* a (2 marks) *)

type bexp = (*In this part we are defining all the parts of boolean expression *)
| Const of bool  (* Representing Constants = true and false *)
| Var of string   (* Representing Variables = eg; "x","y" *)
| Not  of bexp   (* Representing Not = eg; (Not x) *)
| And of bexp * bexp(* Representing And = eg;(x and y) *)
| Or of bexp * bexp(* Representing Or = eg; (x or y)*)
(* b (3 marks) *)
(*Defining the expression for undefined  Variable*)
exception UndefinedVariable

type env = (string * bool) list

(* eval : bexp -> env -> bool *)
(*We have to create a helper function to find the value in the enviorment *)
let rec find_var env var =
  match env with 
  | [] -> raise(UndefinedVariable)
  | (v,value) :: rest ->
    if v = var then value
  else find_var rest var 

  (*Define the function to evaluate*)
  let rec eval (expr: bexp) (env : env) : bool =
    match expr with 
    | Const b -> b
    | Var v -> find env v
    | Not e -> not (eval e env) 
    | And (e1, e2) -> (eval e1 env) && (eval e2 env) 
    | Or (e1, e2) -> (eval e1 env) || (eval e2 env) 
  
(* c (4 marks) *)
let rec append xs ys =
  match xs with
  | [] -> ys
  | x :: xs -> x :: append xs ys

  (**)
  let rec contain list x =
    match list with 
    | [] -> false 
    | y :: ys -> if x = y then true else contain ys xs

    (**)
    let rec remove_duplicates list =
      match list with
    | [] -> []
    | x :: xs -> if contains xs x then remove_duplicates xs 
    else x :: remove_duplicates xs

(* varsOf : bexp -> string list *)
let rec varsOf expr =
  match expr with 
  | Const_ -> []
  | Var v -> [v] 
  | Not e -> varsOf e 
  | And (e1,e2) ->
    remove_duplicates (concat (varsOf e1) (varsOf e2))
  | Or (e1,e2) ->
    remove_duplicates (concat (varsOf e1) (varsOf e2))

(* d (4 marks) *)

(* allEnvs : string list -> env list *)
let allEnvs = failwith "Not implemented"

(* e (2 marks) *)

(* isAlwaysTrue : bexp -> bool *)
let isAlwaysTrue = failwith "Not implemented"

(* f (5 marks) *)

(* simplify : bexp -> env -> bexp *)
let simplify = failwith "Not implemented"
