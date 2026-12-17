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

fun is_normal_type (TInt) = true
  | is_normal_type (TBool) = true
  | is_normal_type (TUnit) = true
  | is_normal_type (TRef _) = true
  | is_normal_type _ = false;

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
  | reduce (If (e1, e2, e3), store) =
    if is_value e1 then
      (case e of
        Boolean b => if b then SOME (e2, store) else SOME (e3, store)
      | _ => NONE)
    else
      (case reduce(e1, store) of
        SOME (e1', store') => SOME (If (e1', e2, e3), store')
      | NONE => NONE)
  | reduce (Seq (e1, e2), store) =
    if is_value e1 then
      (case e1 of
        Skip => SOME (e2, store)
      | _ => NONE (* e1 cannot be reduced further *))
    else
    (case reduce(e1, store) of
      SOME (e1', store') => SOME (Seq (e1', e2), store')
    | NONE => NONE)
  | reduce (While (e1, e2), store) = SOME (If (e1, Seq(e2, While(e1, e2)), Skip), store)
  | reduce (Ref e, s) = if is_value e then (
    let val l = Ministore.alloc(s, e) in SOME (Loc l, (l,e) :: s) end
    ) else (
      case reduce (e, s) of
        SOME (e',s') => SOME (Ref e', s')
      | NONE => NONE
    )
  | reduce (Deref e, s) = if is_value e then
    case e of
      Loc l => (let val v = Ministore.lookup(s, l) in SOME (v, s) end)
    | _ => raise Fail "You can't deref a non location"
  else (
    case reduce (e, s) of
      SOME (e',s') => SOME (Deref e', s')
    | NONE => NONE
  )
  | reduce (Assign (e1, e2), s) =
    if is_value e1 andalso is_value e2 then
      case e1 of
        Loc l1 => (
        let
          val s' = (case Ministore.update(s, l1, e2) of
            SOME store => store
          | NONE => NONE)
        in
            SOME (Skip, s')
        end )
      | _ => raise Fail "You can't deref a non location"
    else if is_value e2 then
      (case reduce (e1, s) of
        SOME (e1',s') => SOME (Assign (e1', e2), s')
      | NONE => NONE)
    else
      (case reduce(e2, s) of
        SOME (e2',s') => SOME (Assign (e1, e2'), s')
      | NONE => NONE);

(*
  Well typed programs don't go wrong
*)

(*
typeEnv store di tipi di locs
fun infertype' : typeEnv -> expr -> type_L1 option
*)
(*
  Farlo per i tipi base, operatori, controllo, loc, lref, assign etc
*)


fun infertype' (_, Integer _) = SOME TInt
  | infertype' (_, Boolean _) = SOME TBool
  | infertype' (_, Skip) = SOME TUnit
  | infertype (te, Loc l) = Ministore.lookup(te, l)
  | infertype' (_, Op (lhs, oper, rhs)) =
    (case oper of
      And =>
      (case (lhs, rhs) of
        (TBool, TBool) => SOME TBool
      | (_, _) => NONE)
    | Or =>
      (case (lhs, rhs) of
        (TBool, TBool) => SOME TBool
      | (_, _) => NONE)
    | Eq =>
      (case (lhs, rhs) of
        (TInt, TInt) => SOME TBool
      | (TBool, TBool) => SOME TBool
      | (_, _) => NONE)
    | LT =>
      (case (lhs, rhs) of
        (TInt, TInt) => SOME TBool
      | (_, _) => NONE)
    | GT =>
      (case (lhs, rhs) of
        (TInt, TInt) => SOME TBool
      | (_, _) => NONE)
    | _ =>
      (case (lhs, rhs) of
        (TInt, TInt) => SOME TInt
      | (_, _) => NONE))
  | infertype' (te, If (e1, e2, e3)) = (
    case (infertype (te, e1), infertype (te, e2), infertype(te, e3)) of
    (SOME TBool, SOME t2, SOME t3) => if t2 = t3 then t2 else NONE (*Entrambi i branches devono essere dello stesso tipo*)
    |  _ => NONE)
  | infertype' (te, Seq (e1, e2)) = (
    (case (infertype' (te, e1), infertype' (te, e2)) of
      (SOME TUnit, SOME TUnit) => TUnit
    | _ => NONE)
  )
