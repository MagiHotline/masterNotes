load "Int"
use "es3.sml"

datatype oper = Plus | Minus | Times | Div | Mod | Eq | LT | GT | And | Or;

datatype expr =
 Integer of int | Boolean of bool | Skip | Loc of string
 | Op of expr * oper * expr | Not of expr
 | If of expr * expr * expr | Seq of expr * expr | While of expr * expr
 | Ref of expr | Deref of expr | Assign of expr * expr;

type store = expr MiniStore.store; (* (string * expr) list *)

datatype type_L1 = TInt | TBool | TUnit | TRef of type_L1;
type typeEnv = (string * type_L1) list;

fun is_value (Integer _) = true
  | is_value (Boolean _) = true
  | is_value (Skip) = true
  | is_value (Loc _) = true
  | is_value _ = false;

exception Fail of string;

fun apply_operator (Integer n1, Plus, Integer n2) = Integer (n1 + n2)
 | apply_operator (Integer n1, Minus, Integer n2) = Integer (n1 - n2)
 | apply_operator (Integer n1, Times, Integer n2) = Integer (n1 * n2)
 | apply_operator (Integer n1, Div, Integer n2) = Integer (n1 div n2)
 | apply_operator (Integer n1, Mod, Integer n2) = Integer (n1 mod n2)
 | apply_operator (Integer n1, Eq, Integer n2) = Bool(n1 = n2)
 | apply_operator (Integer n1, LT, Integer n2) = Bool(n1 < n2)
 | apply_operator (Integer n1, GT, Integer n2) = Bool(n1 > n2)
 | apply_operator (Integer n1, And, Integer n2) = Bool(n1 andalso n2)
 | apply_operator (Integer n1, Or, Integer n2) = Bool(n1 orelse n2)
 | apply_operator _ = raise Fail "Tipi incompatibili";

fun reduce (Integer, _) = NONE
  | reduce (Boolean, _) = NONE
  | reduce (Skip, _) = NONE
  | reduce (Loc, _) = NONE
  | reduce (Op (lhs, operator, rhs), store) = if is_value(lhs) andalso is_value(rhs)
                                              then SOME(apply_operator(Op (lhs, operator rhs), s))
                                              else if is_value(lhs) then
                                                  case reduce(lhs, store) of
                                                    SOME (lhs', store') => SOME (Op (lhs', operator, rhs), store')
                                                    | NONE => NONE
                                              else case reduce(rhs, store) of
                                                SOME (rhs', store) => SOME (Op (rhs', operator, rhs), store')
                                                | NONE => NONE
  | reduce (Not (Boolean b)) = if is_value(b) then SOME (not b) else reduce(b, store)
  | reduce (If (e1, e2, e3), s) = if is_value(e1) then case e1 of
                              Boolean true => reduce(e2, s)
                              Boolean false => reduce(e3, s)
                              else case reduce(e1, s) of

                              | NONE




(*
Task: Aggiungere a reduce i tre casi di controllo:
‣ If (e1, e2, e3): gestisci Boolean true / Boolean false, altrimenti
riduci e1;
‣ Seq (e1, e2): se e1 è Skip ritorna SOME (e2, s), altrimenti riduci e1;
‣ While (e1, e2): applica la riscrittura unfolding.
• Suggerimento: non valutare e2 o e3 prima che e1 sia un booleano (If
è lazy sui rami).
*)
