(*
Tipi di dato algebrici perimeter, area
*)

datatype shape =
  Circle of real | Rectangle of real * real | Triangle of real * real * real

fun perimeter (Circle r) = Math.pi * 2.0 * r
  | perimeter (Rectangle (base, altezza)) = 2.0 * (base + altezza)
  | perimeter (Triangle (a, b, c))  = a + b + c;

fun area (Circle r) = Math.pi * 2.0 * Math.pow(r, 2.0)
  | area (Rectangle (b, h)) = b * h
  | area (Triangle (a, b, c)) =
  let
    val s = (perimeter (Triangle (a, b, c))) / 2.0
  in
    Math.sqrt(s * (s-a) * (s-b) * (s-c))
  end;

(*
  Espressioni, eccezioni e option
  expr = Const of int | Var of string | Add | Div e fai eccezioni come Unbound Var of String e divByzero

  Fare anche le funzioni evalExn (string * int) list -> expr -> int (solleva le eccezioni in caso di variabile assente o div per zero)
  eval (string * int) list -> expr -> int option (invoca evaExn e converte le eccezioni in NONE con Handle)
*)

datatype expr = Const of int
  | Var of string
  | Add of expr * expr
  | Div of expr * expr;

type store = (string * int) list;
exception UnboundVal;
exception DivByZero;

fun findAndReturn [] _ = raise UnboundVal
  | findAndReturn store var =
  case List.find (fn (x, _) => x = var) store of
    SOME (_, value) => value
  | NONE => raise UnboundVal;

fun evalExn store (Const i) = i
  | evalExn store (Var name) = findAndReturn store name
  | evalExn store (Add (a, b)) = (evalExn store a) + (evalExn store b)
  | evalExn store (Div (a, b)) = if (evalExn store b) = 0
  then raise DivByZero else (evalExn store a) div (evalExn store b);

fun eval mem expr = (SOME (evalExn mem expr)) handle UnboundVal => NONE | DivByZero => NONE;


(*
val makeCounter = fn : int -> (unit -> int) * (unit -> unit)
Restituisce (inc, reset) su una ref privata inizializzata a init:
• inc () incrementa di 1 e ritorna il nuovo valore;
• reset () ripristina init (makeCounter 10: 11, 12, reset (), 11).
*)

fun makeCounter init =
  let
    val count = ref init
    fun inc () = (count := !count + 1; count)
    fun reset () = (count := init)
  in
    (inc, reset)
  end;


(*
MiniStore funzionale

structure MiniStore con type 'v store = (string * 'v) list e empty = []
lookup
update
alloc
*)

load "Int";

structure MiniStore = struct
  (* A store of generics *)
  type 'v store = (string * 'v) list
  val empty = []

  (* Exceptions *)
  exception UnboundVal;
  exception DivByZero;

  (* Functions *)
  (*
    Tries to find the variable.
    If it finds it, return SOME value otherwise NONE
  *)
  fun lookup (store, toLook) =
    case (List.find (fn (x, _) => x = toLook) store) of
      SOME (_, value) => SOME value
    | NONE => NONE;

  fun lookup ([], l) = NONE
    | lookup ( (l',v')::pairs, l) =
      if l = l' then SOME v' else lookup (pairs, l)

  (*
    Tries to update the variable
    If the variables is found, append new variable shadowing the previous one
    Otherwise return the same store.
  *)
  fun update ([], _, _) = NONE
    | update (store, toLook, new) =
    case lookup (store, toLook) of
      SOME value => SOME ((toLook, new) :: store) (* Shadowing? *)
    | NONE => SOME store

  (*
    Create a local ref counter.
    Inside alloc create the string that changes incrementally "l*"
    And then append the new allocation with the new value
  *)
  local
    val counter = ref 0
  in
    fun alloc (store, i) =
      let
        val loc = "l" ^ Int.toString (!counter)
      in
        counter := !counter + 1;
        (loc, (loc, i) :: store)
      end
  end;
end;

(*
Memoizzazione
val memoize = fn : (''a -> 'b) -> ''a -> 'b
Data una funzione f restituisce una nuova funzione che salva in una ref privata le coppie
(argomento, risultato) già calcolate. Se chiamata di nuovo sullo stesso input, resitituisce
il valore della cache senza invocare f
*)

(*
fun curry f = fn x => fn y => f (x, y);
fun uncurry f = fn (x, y) => (f x) y;
*)

fun memoize f =
  let
    (* Salvare il risultato della funzione in qualche posto *)
    val cache = ref NONE
  in
    (* Se la cache contiene qualcosa allora ritorna res *)
    (* Altrimenti valuta f x e salva la nuova cache *)
    fn x => case !cache of
      SOME (arg, res) => if x = arg then res else
        let
          val res = f x (* Calcola f una sola volta *)
        in
          cache := SOME (x, res);
          res
        end
    | NONE =>
      let
        val res = f x (* Calcola f una sola volta *)
      in
        cache := SOME (x, res);
        res
    end
  end;
