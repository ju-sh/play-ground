From iris.heap_lang Require Import proofmode notation.

(* https://gitlab.mpi-sws.org/iris/tutorial-popl21/-/blob/master/exercises/ex_02_sumlist.v *)

(* Add up all elements in a list *)
(* where list is a linked list *)
Definition sum_list : val :=
  rec: "sum_list" "l" :=
    match: "l" with
      NONE => #0
    | SOME "p" =>
        let: "x" := Fst !"p" in
        let: "l" := Snd !"p" in  (* Looks like shadowing will be proper *)
        "x" + "sum_list" "l"
    end.

(* incr all elements in a list by a number [n] in-place *)
Definition inc_list : val :=
  rec: "inc_list" "n" "l" :=
    match: "l" with
      NONE => #()
    | SOME "p" =>
        let: "x" := Fst !"p" in
        let: "l" := Snd !"p" in
        (* ("x" + "n", "inc_list" "l") *)
        "p" <- ("x" + "n", "l");;
        "inc_list" "n" "l"
    end.

Definition sum_inc_list : val := λ: "n" "l",
    "inc_list" "n" "l";;
    "sum_list" "l".

Definition map_list : val :=
  rec: "map_list" "f" "l" :=
    match: "l" with
      NONE => #()
    | SOME "p" =>
        let: "x" := Fst !"p" in
        let: "l" := Snd !"p" in
        "p" <- ("f" "x", "l");;
        "map_list" "f" "l"
    end.

Section Proof.
  Context `{!heapGS Σ}.

  (* [Z] is integer type *)
  Fixpoint is_list (l : list Z) (v : val) : iProp Σ :=
    match l with
    | [] => ⌜ v = NONEV ⌝
    | x :: l' => ∃ p : loc,
        ⌜ v = SOMEV #p ⌝ ∗
        ∃ v' : val,
          p ↦ (#x, v') ∗
          is_list l' v'
    end.
  (*
     [] then v = NONEV
     x :: l' then

     +----+. 
     |    | \------ l'
     | #x | / 
     |    |/  
     +----+  
   *)

  Definition sum_list_coq (l : list Z) : Z :=
    fold_right Z.add Z0 l.


  Lemma sum_list_spec l v :
    {{{ is_list l v }}}
      sum_list v
    {{{ RET #(sum_list_coq l); is_list l v }}}.
  Proof.
    iIntros (Φ) "Hl Post".
    iInduction l as [|x l] "IH" forall (v Φ) => /=.
    - iDestruct "Hl" as %->.
      wp_rec. wp_match.
      (* iSimpl in "Post". *)
      by iApply "Post".
    - iDestruct "Hl" as (p) "[-> Hl]".
    (* - iDestruct "Hl" as (p) "[v Hl]". *)
      iDestruct "Hl" as (v) "[Hp Hl]".
      wp_rec. wp_match.
      (* wp_load. wp_proj. wp_let. *)
      (* wp_load. wp_proj. wp_let. *)
      do 2 wp_load.
      wp_proj.  wp_let.
      wp_apply ("IH" with "Hl").
      iIntros "Hl".
      wp_op.
      iApply "Post".
      iExists p.
      iSplitR => //.
      iExists v.
      by iFrame.
Restart.
  (* Again, but with Löb induction *)
  iIntros (Φ) "Hl Post".
  iLöb as "IH" forall (l v Φ); simpl.
  destruct l as [|x l] => /=; wp_rec.
  - iDestruct "Hl" as %->. 
    wp_match.
    by iApply "Post".
  - iDestruct "Hl" as (p -> v) "[Hp Hl]".
    wp_match.
    wp_load.  wp_load.
    wp_proj.
    wp_let.
    wp_apply ("IH" with "Hl").
    iIntros "Hl".
    wp_op.
    iApply "Post".
    by iFrame.
    (* Looks like [iFrame] automatically instantiates the existentially
     * quantified vars with appropriate vals *)
  Qed.

  Lemma inc_list_spec n l v :
  {{{ is_list l v }}}
    inc_list #n v
  {{{ RET #(); is_list (map (Z.add n) l) v }}}.
  Proof.
    (* Via normal induction *)
    iIntros (Φ) "Hl Post".
    iInduction l as [|x l] "IH" forall (v Φ) => /=.
    - iDestruct "Hl" as %->.
      wp_rec. wp_let. wp_match.
      by iApply "Post".
    - iDestruct "Hl" as (p) "[-> Hl]".
      iDestruct "Hl" as (v) "[Hp Hl]".
      wp_rec. wp_let. wp_match.
      wp_load. wp_load.
      wp_proj.  wp_let.
      wp_store.
      rewrite Z.add_comm.
      wp_apply ("IH" with "Hl").
      iIntros "Hl".
      iApply "Post".
      by iFrame.  (* ✓ *)
  Restart.
    (* Via Löb induction *)
    iIntros (Φ) "Hl Post".
    iLöb as "IH" forall (l v Φ).
    destruct l as [|x l] => /=; wp_rec.
    - wp_let.
      iDestruct "Hl" as %->.
      wp_match.
      by iApply "Post".
    - wp_let.
      iDestruct "Hl" as (p -> v') "[Hp Hl]".
      wp_match.
      wp_load.  wp_load. 
      wp_proj.  wp_let.
      wp_store.
      wp_apply ("IH" with "Hl").
      iIntros "Hl".
      iApply "Post".
      rewrite (Z.add_comm n x).
      by iFrame.  (* ✓ *)
  Qed.











  Lemma sum_inc_list_spec n l v :
  {{{ is_list l v }}}
    sum_inc_list #n v
  {{{ RET #(sum_list_coq (map (Z.add n) l)); is_list (map (Z.add n) l) v }}}.
(* SOLUTION *) Proof.
  iIntros (Φ) "Hl Post". wp_lam. wp_let.
  wp_apply (inc_list_spec_induction with "Hl"); iIntros "Hl /="; wp_seq.
  wp_apply (sum_list_spec_induction with "Hl"); auto.
Qed.




  Lemma sum_inc_list_spec n l v :
    {{{ is_list l v }}}
      sum_inc_list #n v
    {{{ RET #(sum_list_coq (map (Z.add n) l)); is_list (map (Z.add n) l) v }}}.
  Proof.
    iIntros (Φ) "Hl Post".
    wp_rec. wp_let.
    wp_apply (inc_list_spec with "Hl"); iIntros "Hl /="; wp_seq.

    wp_apply (inc_list_spec with "Hl"); iIntros "Hl /="; wp_seq.

    wp_apply (in

    wp_seq.
    iApply (swap_spec with "[$Hx $Hy]").
  Qed.


End Proof.
