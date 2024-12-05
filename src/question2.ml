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
  | [] -> raise(UndefinedVariable)(*if empty raise exception*) if empty raise exception
  | (v,value) :: rest -> (*check current value in the pair *)
    if v = var then value (*if a match return value *)
  else find_var rest var (*otherwise continue searching *)

  (*Define the function to evaluate*)
  let rec eval (expr: bexp) (env : env) : bool =
    match expr with 
    | Const b -> b (*If const return boolean*)
    | Var v -> find_var env v (*if var , find its value *)
    | Not e -> not (eval e env) (* if a not evaluate the value and negate it  *)
    | And (e1, e2) -> (eval e1 env) && (eval e2 env) (*If and evaluate both*)
    | Or (e1, e2) -> (eval e1 env) || (eval e2 env) (*If or evaluate both*)
  
(* c (4 marks) *)

  (**)
  (*check if the value of x exists in the given list*)
  let rec contains list x =
    match list with 
    | [] -> false (*if empty then false *)
    | y :: ys -> if x = y then true else contains ys x
(*if matches return true else  check recursively the rest of the list*)
    
    let rec remove_duplicates list =(*This function to remove duplicates from the list *)
      match list with
    | [] -> []
    | x :: xs -> if contains xs x then remove_duplicates xs (* If is a duplicate, skip it and process the tail. *)
    else x :: remove_duplicates xs
(*if u nique include in the result  and process the tail*)
(* varsOf : bexp -> string list *)
let rec varsOf expr =
  match expr with 
  | Const _ -> []
  | Var v -> [v] 
  | Not e -> varsOf e 
  | And (e1,e2) ->
    remove_duplicates ( (varsOf e1) @ (varsOf e2))
  | Or (e1,e2) ->
    remove_duplicates (
       (varsOf e1) @ (varsOf e2))

(* d (4 marks) *)

(* allEnvs : string list -> env list *)
(*allEnvs funcion to generate all possible environments for a given list of variables
where each variable maps to either `true` or `false`. *)
let rec allEnvs  (vars: string list) : env list =
match vars with
| [] -> [[]] (*If empty there is only empty enviorment*)
| v::vs -> (*Split recursive into hed and tail*)
  let s = allEnvs vs in(*generate all eviorment for tail*)

(* extend_envs adds the current variable `v` with true and false to each environment in `s`. *)
  let rec extend_envs envs acc =
    
    match envs with 
    | [] -> acc(*If no more process the return accumilated result  *)
    | e :: rest ->
      ```ocaml
(* Creates two new environments for each `e`: one with `v = true` and one with `v = false`. *)
      extend_envs rest (((v,true) ::e)::((v,false)::e)::acc)
    in 
    extend_envs s []  (* Execute an additional function utilising the environments `s` and an empty accumulator. *)

(* e (2 marks) *)

(* isAlwaysTrue : bexp -> bool *)
(*checks if bool is always true for given enviorment *)
let isAlwaysTrue expr  = 
(*extract the list of vars *)
let vars = varsOf expr in
(*all possible outcomes *)
let envs = allEnvs vars in
(*recursive function to check all if expr is true in all oof the enviorment *)
let rec check_all envs =
  match envs with 
  | [] -> true (* if there id no more elements in the enviormrnt to check return true *)
  | env :: rest ->
    if eval expr env then check_all rest (* eval expr in current enviiormrnt *)
    else false (* if false return false *)
  in
  check_all envs 
(* here we will check all enviorments *)
(* f (5 marks) *)

(* Exception raised when a variable is not found in the environment *)
exception UndefinedVariable

(* Find the value of a variable in the environment *)
(*From this we get value of x from the enviormrnt *)
(*undefined variable is raised if not found*)
let rec find_var x env =
  match env with
  | [] -> raise UndefinedVariable
  | (y, v) :: xs -> if x = y then v else find_var x xs
(*simplify reduces the boolean expression based on the eviormrnt it is in*)
  let rec simplify (exp : bexp) (env : env) : bexp =
    match exp with
    | Const b -> Const b(* the constant remains unchanged which is b *)
    | Var x -> (
        try
          if find_var x env then Const true else Const false
        with UndefinedVariable -> Var x(*Leave the undefined variable as it is *)
      )
    | Not e -> (
        match simplify e env with
        | Const true -> Const false(*b here we are going to simplify nt true to false *)
        | Const false -> Const true(* and alternately not false to true *)
        | e' -> Not e'(*if constant if not*)
      )
    | And (e1, e2) -> (
        match (simplify e1 env, simplify e2 env) with
        | (Const false, _) | (_, Const false) -> Const false(* and with false is always false*)
        | (Const true, e') | (e', Const true) -> e' (*And with true is going to simplify to other expression*)
        | (e1', e2') -> And (e1', e2')(*If not fully satisfies keep as and *)
      )
    | Or (e1, e2) -> (
        match (simplify e1 env, simplify e2 env) with
        | (Const true, _) | (_, Const true) -> Const true(*If or with true it is always true *)
        | (Const false, e') | (e', Const false) -> e'(*Or with false simplifies to another expression*)
        | (e1', e2') -> Or (e1', e2')(*if not fully satisfies remain as or *)
      )
  (*simplify is the test case for this part *)
      simplify (And (Var "x", Or (Var "y", Not (Var "x")))) [("x", true); ("y", false)];;  (*This is how you can run it *)
