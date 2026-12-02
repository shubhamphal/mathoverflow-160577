module

public import Mathlib.GroupTheory.PGroup

@[expose] public section

namespace Mathoverflow160577

open scoped Pointwise

/-- The normal core of `A` inside `B`, viewed as a normal subgroup of `B`. -/
def core {G : Type} [Group G] (A B : Subgroup G) : Subgroup B :=
  (A.subgroupOf B).normalCore

/-- The normal core `core A B` is normal in `B`. -/
instance core_normal {G : Type} [Group G] (A B : Subgroup G) : (core A B).Normal :=
  Subgroup.normalCore_normal _

/-- The image of `A` in the reduced quotient `B ⧸ core A B`. -/
def img {G : Type} [Group G] (A B : Subgroup G) : Subgroup (B ⧸ core A B) :=
  (A.subgroupOf B).map (QuotientGroup.mk' (core A B))

/-- Equivalence of subgroup inclusions `(A <= B) ~ (C <= D)` via an isomorphism of their reduced
quotients mapping `img A B` onto `img C D`. -/
def IncEquiv {G : Type} [Group G] (A B C D : Subgroup G) : Prop :=
  ∃ e : (B ⧸ core A B) ≃* (D ⧸ core C D), (img A B).map e.toMonoidHom = img C D

/-- A subgroup `H` of `G` defines a homogeneous single-chain (`HSC`) inclusion `H <= G` if the
subgroups containing `H` form a chain and any two covering pairs above `H` are `IncEquiv`. -/
def HSC {G : Type} [Group G] (H : Subgroup G) : Prop :=
  IsChain (· ≤ ·) {K : Subgroup G | H ≤ K} ∧
    ∀ A B C D : Subgroup G, H ≤ A → A ⋖ B → H ≤ C → C ⋖ D → IncEquiv A B C D

theorem hsc_sup_normalCore_eq :
    ∀ (G : Type) [Group G] [Finite G] (H : Subgroup G), HSC H →
      ∀ K : Subgroup G, H < K → H ⊔ K.normalCore = K := by
  sorry

theorem hsc_normalCore_strictMono :
    ∀ (G : Type) [Group G] [Finite G] (H : Subgroup G), HSC H →
      ∀ K₁ K₂ : Subgroup G, H ≤ K₁ → K₁ < K₂ → K₁.normalCore < K₂.normalCore := by
  sorry

theorem hsc_pairwise_double_coset_comm :
    ∀ (G : Type) [Group G] [Finite G] (H : Subgroup G), HSC H →
      ∀ K₁ K₂ : Subgroup G, H ≤ K₁ → H ≤ K₂ →
        ∀ g : G, (K₁ : Set G) * {g} * (K₂ : Set G) = (K₂ : Set G) * {g} * (K₁ : Set G) := by
  sorry

theorem mathoverflow_160577 :
    ∀ (G : Type) [Group G] [Finite G] (H : Subgroup G), HSC H →
      ∀ K : Subgroup G, H < K → K < ⊤ →
        ∀ g : G, (H : Set G) * {g} * (K : Set G) = (K : Set G) * {g} * (H : Set G) := by
  sorry

end Mathoverflow160577

end
