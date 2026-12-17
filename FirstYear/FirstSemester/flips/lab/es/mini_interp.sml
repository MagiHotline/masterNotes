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
 | apply_operator (Integer n1, Eq, Integer n2) = Boolean (n1 = n2)
 | apply_operator (Integer n1, LT, Integer n2) = Boolean (n1 < n2)
 | apply_operator (Integer n1, GT, Integer n2) = Boolean (n1 > n2)
 | apply_operator (Boolean n1, And, Boolean n2) = Boolean (n1 andalso n2)
 | apply_operator (Boolean n1, Or, Boolean n2) = Boolean (n1 orelse n2)
 | apply_operator _ = raise Fail "Tipi incompatibili";

fun reduce (Integer _, _) = NONE
  | reduce (Boolean _, _) = NONE
  | reduce (Skip, _) = NONE
  | reduce (Loc _, _) = NONE
  | reduce (Op (lhs, operator, rhs), store) =
    if is_value lhs andalso is_value rhs then
        SOME (apply_operator (lhs, operator, rhs), store)
    else if is_value lhs then
        (case reduce (rhs, store) of
            SOME (rhs', store') => SOME (Op (lhs, operator, rhs'), store')
          | NONE => NONE)
    else
        (case reduce (lhs, store) of
            SOME (lhs', store') => SOME (Op (lhs', operator, rhs), store')
          | NONE => NONE)
  | reduce (Not e, store) =
    if is_value e then
      (case e of
        Boolean b => SOME (Boolean (not b), store)
      | _ => NONE)
    else
      (case reduce(e, store) of
        SOME (e', store') => SOME (Not e', store')
      | NONE => NONE)
  (* If, Seq, While*)
  | reduce (If (e1, e2, e3), store) =
    (* If e is a value then ...*)
    if is_value e1 then
      (* We need to check if b is a Boolean and also if its true or false *)
      (case e of
        Boolean b => if b then SOME (e2, store) else SOME (e3, store)
      | _ => NONE)
    else
      (case reduce(e1, store) of
        SOME (e1', store') => SOME (If (e1', e2, e3), store')
      | NONE => NONE)
  | reduce (Seq (e1, e2), store) =
    (* If e1 is skip, then return e2, if not reduce until its not skip *)
    if is_value e1 then
      (case e1 of
        Skip => SOME (e2, store)
      | _ => NONE (* e1 cannot be reduced further *))
    else
      (* If e1 is not a value reduce it *)
    (case reduce(e1, store) of
      SOME (e1', store') => SOME (Seq (e1', e2), store')
    | NONE => NONE)
  | reduce (While (e1, e2), store) = SOME (If (e1, Seq(e2, While(e1, e2)), Skip), store)
