(*
Pattern matching strutturale
*)
(* Take *)

fun take 0 _ = []
  | take _ [] = []
  | take n (x::xs) = x :: take (n-1) xs;

(* Drop *)
fun drop _ [] = []
  | drop 0 x = x
  | drop n (x::xs) = drop (n-1) xs;

(*
Curry and Uncurry

Implementare le funzioni di conversione:
• val curry = fn : ('a * 'b -> 'c) -> 'a -> 'b -> 'c
• val uncurry = fn : ('a -> 'b -> 'c) -> 'a * 'b -> 'c
curry converte una funzione che accetta una coppia in una
funzione curried; uncurry fa l’inverso.
Esempio: (curry (fn (a, b) => a + b)) 3 4 = 7
(uncurry (fn a => fn b => a * b)) (3, 4) = 12
*)

fun curry f = fn x => fn y => f (x, y);
fun uncurry f = fn (x, y) => (f x) y;

(*
Implementare la funzione: val sumEvenSquares = fn : int list -> int
che calcola la somma dei quadrati dei soli numeri pari
presenti nella lista.
Vincolo: Non usare la ricorsione esplicita; comporre insieme i
combinatori map, filter e foldr (o foldl).
Esempio: sumEvenSquares [1, 2, 3, 4, 5] = 20
(2
2 + 4
2 = 4 + 16 = 20)
*)
val isEven = (fn x => x mod 2 = 0);
val square = (fn x => x * x);

fun sumEvenSquares xs = (List.foldr (op +) 0 o (List.map square o (List.filter isEven))) xs;

(*
  Implementare la funzione: val partition = fn : ('a -> bool) -> 'a list -> 'a list * 'a list
  Dato un predicato p e una lista xs, restituisce la coppia (yes, no)
  dove yes contiene gli elementi per cui p è vero e no quelli per cui è
  falso, preservando l’ordine relativo.
  Esempio: partition (fn x => x > 0) [~2, 3, ~1, 5, 0]
  produce ([3, 5], [~2, ~1, 0]).
*)

fun partition p [] = ([], [])
  | partition p (x::xs) =
    let
      val (yes, no) = partition p xs
    in
      if p x then (x::yes, no)
      else (yes, x::no)
    end;

(*
  Implementare la funzione: val sum_two_largest = fn : (int ->
  int) -> int * int * int -> int
  Riceve una funzione f e una terna (a, b, c). Individua i due
  numeri maggiori, applica ad entrambi f e ne restituisce la somma.
  Vincolo: Usare let ... in ... end per definire funzioni
  ausiliarie locali (max) ed evitare duplicazioni.
  Esempio: sum_two_largest (fn x => x * x) (1, 2, 3) = 13.
*)

fun sum_two_largest f (a, b, c) =
  let
    fun greater (a, b) = if a > b then a else b
    val (m1, m2) =
      if a >= b andalso a >= c then (a, greater (b, c))
      else if b >= a andalso b >= c then (b, greater (a, c))
      else (c, greater (a, b))
  in
    f m1 + f m2
  end;
