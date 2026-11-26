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

  Fare amnche le funzioni evalExn (string * int) list -> expr -> int (solleva le eccezioni in caso di variabile assente o div per zero)
  eval (string * int) list -> expr -> int option (invoca evaExn e converte le eccezioni in NONE con Handle)
*)

datatype expr = Const of int
  | Var of string
  | Add of expr * expr
  | Div of expr * expr;

type store = (string * int) list;
exception UnboundVal;
exception DivByZero;

fun evalExn (store (Const i)) = i
  |


(*
val makeCounter = fn : int -> (unit -> int) * (unit -> unit)
Restituisce (inc, reset) su una ref privata inizializata a init
*)

(*
MiniStore funzionale

structure MiniStore con type 'v store = (string * 'v) list e empty = []
lookup
update
alloc
*)

(*
Memoizzazione
val memoize = fn(''a -> '')
Data una funzione f restituisce una nuova funzione che salva in una ref privata le coppie (argomento, risultato) già calcolate
Se chiamata di nuovo sullo stesso input, resitituisce il valore della cache senza invocare f
*)
