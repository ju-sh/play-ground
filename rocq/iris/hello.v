From iris.base_logic Require Import iprop.
From iris.proofmode Require Import proofmode.

Section proofs.
  Context {Σ: gFunctors}.

  Lemma asm (P: iProp Σ): P ⊢ P. 
  Proof.
    iIntros "P".
    iExact "P".
  Qed.

  (* I notation scope *)
  Definition and_success (P Q: iProp Σ): iProp Σ := (P ∧ Q)%I.

  Lemma sep_comm (P Q: iProp Σ): (P ∗ Q)%I ⊢ (Q ∗ P)%I. 
  Proof.
    iIntros "[HP HQ]".
    iSplitL "HQ".
    - iApply "HQ".
    - iApply "HP".
  Qed.

  Lemma modus_ponens (P Q: iProp Σ): P -∗ (P -∗ Q) -∗ Q.
  Proof.
    iIntros "HP HPQ".
    iApply "HPQ".
    iApply "HP".
  Qed.

  Fail Lemma modus_ponens' (P Q: iProp Σ) (H: P -∗ Q) (HP: P): Q.

  Lemma sep_assoc_1 (P Q R : iProp Σ) : P ∗ Q ∗ R ⊢ (P ∗ Q) ∗ R.
  Proof.
    iIntros "[HP [HQ HR]]".
    iSplitL "HP HQ".
    - iSplitL "HP".
      + iApply "HP".
      + iApply "HQ".
    - iApply "HR".
  Qed.

  Lemma sep_comm_v2 (P Q : iProp Σ) : P ∗ Q ⊢ Q ∗ P.
  Proof.
    iIntros "[HP HQ]".
    iFrame.
  Qed.

  Lemma wand_adj_1 (P Q R : iProp Σ) : (P -∗ Q -∗ R) ∗ P ∗ Q ⊢ R.
  Proof.
    iIntros "[HPQR [HP HQ]]".
    Undo.
    iIntros "(H & HP & HQ)".
    iApply ("H" with "[HP] [HQ]").
    - iApply "HP".
    - iApply "HQ".
  Qed.

  Lemma wand_adj (P Q R : iProp Σ) : (P -∗ Q -∗ R) ⊣⊢ (P ∗ Q -∗ R).
  Proof.
    iSplit.
    - iIntros "H".
      iIntros "(HP & HQ)".
      iApply ("H" with "[HP] [HQ]").
      + iApply "HP".
      + iApply "HQ".
    - iIntros "H".
      rewrite -bi.wand_curry.
      iIntros "HP HQ".
      by iApply ("H" with "[HP] [HQ]").
  Qed.
End proofs.

