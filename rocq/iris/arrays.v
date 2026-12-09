From iris.heap_lang Require Import lang notation proofmode lib.spin_lock.
(* Require Import List. *)
(* Search replicate. *)

Section Proofs.
  Context `{!heapGS Σ}.
  
  Definition copy_to : val :=
    rec: "copy_to"
    "src"  (* Location to copy from *)
    "dst"  (* Location to copy to *)
    "len"  (* Number of elements to copy *)
      :=
      if: "len" = #0 then #()
      else
        "dst" <- !"src";;
        "copy_to" ("src" +ₗ #1) ("dst" +ₗ #1) ("len" - #1).

  Definition copy : val := λ: "src" "len",
    let: "dst" := AllocN "len" #() in
    copy_to "src" "dst" "len";;
    "dst".

  Lemma copy_to_spec l1 l2 vs1 vs2 :
    {{{ l1 ↦∗ vs1 ∗ l2 ↦∗ vs2 ∗ ⌜length vs1 = length vs2⌝}}}
      copy_to #l1 #l2 #(length vs1)
    {{{ RET #(); l1 ↦∗ vs1 ∗ l2 ↦∗ vs1 }}}.
  Proof.
    iIntros "%Φ (H1 & H2 & %H) Post".
    (* iIntros (Φ) "(? & ? & %H) Post". *)
    iLöb as "IH" forall (l1 l2 vs1 vs2 H).
    destruct vs1 as [|v1 vs1].
    Undo.
    destruct vs1 as [|v1 vs1], vs2 as [|v2 vs2] => //; wp_rec.
    - wp_pures.
      rewrite !array_nil.
      iModIntro.
      by iApply "Post".
    - wp_pures.
      rewrite !array_cons.
      iDestruct "H1" as "(Hl1 & H1)".
      iDestruct "H2" as "(Hl2 & H2)".
      wp_load. wp_store.
      wp_pures.
      rewrite Nat2Z.inj_succ.
      rewrite Z.sub_1_r.
      rewrite Z.pred_succ.
      wp_apply ("IH" with "[] H1 H2").
      + by injection H. 
      + iIntros "[H1 H2]".
        iApply "Post".
        by iFrame.
    Qed.

  Lemma copy_spec l1 vs :
    {{{ l1 ↦∗ vs ∗ ⌜0 < length vs⌝ }}}
      copy #l1 #(length vs)
    {{{ (l2 : loc), RET #l2; l1 ↦∗ vs ∗ l2 ↦∗ vs }}}.
  Proof.
    iIntros "%Φ (H1 & %H) Post".
    wp_lam. wp_pures.
    wp_alloc l1' as "Hl1'"; first by apply (Nat2Z.inj_lt 0).
    rewrite Nat2Z.id.
    wp_pures.
    wp_apply (copy_to_spec with "[$H1 $Hl1']").
    - iPureIntro.
      symmetry.
      by apply length_replicate.
    - iIntros "(H1 & H2)".
      wp_seq. iModIntro. iApply "Post".
      by iFrame.
  Qed.
End Proofs.
