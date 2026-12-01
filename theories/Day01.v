(** * Advent of Types — Day 01

    Challenge:
    Given [distribute : A × (B + C) → (A × B) + (A × C)]:
    1. Implement the function.
    2. Implement its inverse.
    3. Prove that both compositions yield the identity.
    4. Identify the mathematical law behind this isomorphism. *)

From Stdlib Require Import Unicode.Utf8 Program.Basics.
Open Scope program_scope.

Infix "×" := prod (at level 40, left associativity) : type_scope.

Section Distributivity.
  Context {A B C : Type}.

  (* 1. Implement the function. *)
  Definition distribute (p : A × (B + C)) : (A × B) + (A × C) :=
    match p with
    | (a, inl b) => inl (a, b)
    | (a, inr c) => inr (a, c)
    end.

  (* 2. Implement its inverse. *)
  Definition factor (s : (A × B) + (A × C)) : A × (B + C) :=
    match s with
    | inl (a, b) => (a, inl b)
    | inr (a, c) => (a, inr c)
    end.

  (* 3. Prove that both compositions yield the identity (pointwise). *)
  Lemma distribute_factor : ∀ s : (A × B) + (A × C),
    (distribute ∘ factor) s = id s.
  Proof.
    intros [[a b] | [a c]]; reflexivity.
  Qed.

  Lemma factor_distribute : ∀ p : A × (B + C),
    (factor ∘ distribute) p = id p.
  Proof.
    intros [a [b | c]]; reflexivity.
  Qed.
End Distributivity.

(** 4. Mathematical law:
    Left distributivity of product (multiplication) over sum (addition)
    in the commutative semiring (rig) of algebraic data types:
      [A × (B + C) ≅ (A × B) + (A × C)]  (i.e. a · (b + c) ≅ a · b + a · c).

    Under Curry–Howard, this is distributivity of conjunction over
    disjunction: A ∧ (B ∨ C) ↔ (A ∧ B) ∨ (A ∧ C).
    Categorically, [Type] is bicartesian closed, so (A × –) ⊣ (A → –)
    is a left adjoint and therefore preserves coproducts. *)
#[universes(polymorphic)]
Record Iso (A B : Type) : Type := {
  to      : A → B;
  from    : B → A;
  from_to : ∀ a, (from ∘ to) a = id a;
  to_from : ∀ b, (to ∘ from) b = id b;
}.

Arguments to {A B} _ _.
Arguments from {A B} _ _.
Arguments from_to {A B} _ _.
Arguments to_from {A B} _ _.

Infix "≅" := Iso (at level 70, no associativity) : type_scope.

Definition left_distributivity (A B C : Type)
  : A × (B + C) ≅ (A × B) + (A × C) := {|
  to      := distribute;
  from    := factor;
  from_to := factor_distribute;
  to_from := distribute_factor;
|}.
