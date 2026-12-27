From Stdlib Require Import ssreflect.
From Stdlib Require Import Classical.

Lemma NOrNAndN: forall p q: Prop,
  ~(p \/ q) -> ~p /\ ~q.
Proof.
  unfold not.
  move => p q H.
  split => [Hp | Hq]; apply H.
  - exact: or_introl Hp.
  - apply or_intror.
    exact: Hq.
Qed.

Lemma NAndNNOr: forall p q: Prop,
  ~p /\ ~q -> ~(p \/ q).
Proof.
  unfold not.
  by move => p q [Hnp Hnq]; case.
Qed.

Lemma NOrNNAnd: forall p q: Prop,
  ~p \/ ~q -> ~(p /\ q).
Proof.
  move => p q HnpOrnq [Hp Hq].
  by case: HnpOrnq => [Hnp | Hnq].
Qed.

Lemma NAndNOrN: forall p q: Prop,
  ~(p /\ q) -> ~p \/ ~q.
Proof.
  move => p q Hnpq.
  by case: (classic p) => [Hp | Hnp];
      [right | left];
      move => ?; apply Hnpq.
Qed.

Theorem demorgan: forall p q: Prop,
  (~(p \/ q) <-> ~p /\ ~q)
  /\
  (~(p /\ q) <-> ~p \/ ~q).
Proof.
  move => p q.
  split; split.
  - apply NOrNAndN.
  - apply NAndNNOr.
  - apply NAndNOrN.
  - apply NOrNNAnd.
Qed.

