Lemma NOrNAndN: forall p q: Prop,
   ~(p \/ q) -> ~p /\ ~q.
Proof.
  unfold not.
  intros p q H.
  split.
  - intro Hp.
    apply H.
    exact (or_introl Hp).
  - intro Hq.
    apply H.
    exact (or_intror Hq).
Qed.

Lemma NAndNNOr: forall p q: Prop,
  ~p /\ ~q -> ~(p \/ q).
Proof.
  unfold not.
  intros p q H.
  destruct H as [Hnp Hnq].
  intro H.
  destruct H.
  - apply Hnp.
    exact H.
  - exact (Hnq H).
Qed.


Lemma NOrNNAnd: forall p q: Prop,
  ~p \/ ~q -> ~(p /\ q).
Proof.
  intros p q H.
  intro Hpq.
  destruct Hpq as [Hp Hq].
  destruct H.
  - exact (H Hp).
  - exact (H Hq).
Qed.


From Stdlib Require Import Classical.

Lemma NAndNOrN: forall p q: Prop,
  ~(p /\ q) -> ~p \/ ~q.
Proof.
  unfold not.
  intros p q H.
  pose proof classic p as Hporq.
  destruct Hporq as [Hp | Hq].
  - right.
    intro Hq.
    exact (H (conj Hp Hq)).
  - left.
    exact Hq.
Qed.

Theorem demorgan: forall p q: Prop,
  (~(p \/ q) <-> ~p /\ ~q)
  /\
  (~(p /\ q) <-> ~p \/ ~q).
Proof.
  intros p q.
  split.
  - split.
    + apply NOrNAndN.
    + apply NAndNNOr.
  - split.
    + apply NAndNOrN.
    + apply NOrNNAnd.
Qed.

