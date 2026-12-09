(* https://github.com/logsem/iris-tutorial/blob/master/exercises/specifications.v *)
(* https://gitlab.mpi-sws.org/iris/tutorial-popl21/-/blob/master/exercises/ex_01_swap.v *)

From iris.heap_lang Require Import proofmode notation.

(* [swap] is a heaplang value *)
(* I guess [x] and [y] are references *)
Definition swap : val := λ: "x" "y",
  let: "tmp" := !"x" in  (* Save /value/ of x in [tmp] *)
  "x" <- !"y";;          (* Copy /value/ of [y] to [x] *)
  "y" <- "tmp".          (* Copy /ref/ to [tmp] to [y] ?? *)


(* xyz becomes zxy *)
Definition rotate_r : val := λ: "x" "y" "z",
  swap "y" "z";;
  swap "x" "y".

(* xyz becomes yzx *)
Definition rotate_l : val := λ: "x" "y" "z",
  swap "x" "y";;
  swap "y" "z".


Section Proof.
  Context `{!heapGS Σ}.

  Lemma swap_spec (x y : loc) (v1 v2 : val) :
    {{{ x ↦ v1 ∗ y ↦ v2 }}} swap #x #y {{{ RET #(); x ↦ v2 ∗ y ↦ v1 }}}.
  Proof.
    (* iIntros "%Φ [Hx Hy] Post". *)
    iIntros (Φ) "[Hx Hy] Post".
    (* Now the goal has become a weakest precondition *)

    rewrite /swap.
    wp_lam.
    wp_let.
    wp_load.
    wp_let.
    wp_load.
    wp_store.
    wp_store.
    (* iModIntro. *)
    iApply "Post".
    by iSplitL "Hx". (* ✓ *)
  Restart.
    iIntros (Φ) "[? ?] Post".
    wp_lam. wp_load. wp_load.
    wp_store. wp_store.
    iApply "Post".
    by iFrame.
  Qed.

  
  Lemma rotate_r_spec x y z v1 v2 v3 :
    {{{ x ↦ v1 ∗ y ↦ v2 ∗ z ↦ v3 }}}
      rotate_r #x #y #z
    {{{ RET #(); x ↦ v3 ∗ y ↦ v1 ∗ z ↦ v2 }}}.
  Proof.
    iIntros (Φ) "[Hx [Hy Hz]] HΦ".
    rewrite /rotate_r.
    wp_lam.
    wp_let. wp_let.
    wp_bind (swap _ _).
    iApply (swap_spec with "[Hy Hz]").
    { iFrame. }
    iNext.
    iIntros "[Hy Hz] /=".
    wp_seq.
    iApply (swap_spec with "[$Hx $Hy]").
    iNext.
    iIntros "[Hx Hy]".
    iApply "HΦ".
    iFrame. (* ✓ *)
  Restart.
    iIntros (Φ) "[Hx [Hy Hz]] HΦ".
    rewrite /rotate_r.
    wp_lam.  wp_let. wp_let.
    wp_bind (swap _ _).
    iApply (swap_spec with "[Hy Hz]"); first by iFrame.
    iNext.
    iIntros "[Hy Hz]".
    wp_seq.
    iApply (swap_spec with "[$Hx $Hy]").
    iNext.
    iIntros "[Hx Hy]".
    iApply "HΦ".
    iFrame. (* ✓ *)
  Restart.
    iIntros (Φ) "[Hx [Hy Hz]] HΦ".
    rewrite /rotate_r.
    wp_lam.  wp_let. wp_let.
    wp_apply (swap_spec with "[$Hy $Hz]").
    iIntros "[Hy Hz]".
    wp_seq.
    wp_apply (swap_spec with "[$Hx $Hy]").
    iIntros "[??]".
    iApply "HΦ".
    by iFrame.
  Qed.

  Lemma rotate_l_spec x y z v1 v2 v3 :
    {{{ x ↦ v1 ∗ y ↦ v2 ∗ z ↦ v3 }}}
      rotate_l #x #y #z
    {{{ RET #(); x ↦ v2 ∗ y ↦ v3 ∗ z ↦ v1 }}}.
  Proof.
    (* Using [wp_apply] *)
    iIntros (Φ) "[Hx [Hy Hz]] HΦ".
    rewrite /rotate_l.
    wp_lam. wp_let. wp_let.
    wp_apply (swap_spec with "[$Hx $Hy]").
    iIntros "[Hx Hy]".
    wp_seq.
    wp_apply (swap_spec with "[$Hy $Hz]").
    iIntros "[Hy Hz]".
    iApply "HΦ".
    iFrame. (* ✓ *)
  Restart.
    iIntros (Φ) "(Hx & Hy & Hz) HΦ".
    rewrite /rotate_l.
    wp_lam. do 2 wp_let.
    wp_bind (swap _ _).
  Abort.
End Proof.

(* Import for using [par] *)
From iris.heap_lang Require Import lib.par.

Definition parallel_add2 : expr :=
  let: "r" := ref #0 in
  ( FAA "r" #2 ) ||| ( FAA "r" #2 );;
  !"r".



(* From iris.algebra Require Import excl_auth frac_auth numbers. *)
(* From iris.base_logic.lib Require Import invariants. *)
(* From iris.heap_lang Require Import lib.par proofmode notation. *)

(* Definition try_acquire : val := λ: "l", *)
(*   CAS "l" #false #true. *)

(*   Definition parallel_add : expr := *)
(*   let: "r" := ref #0 in *)
(*   ( FAA "r" #2 ) *)
(*   ||| *)
(*   ( FAA "r" #2 ) *)
(*   ;; *)
(*   !"r". *)


