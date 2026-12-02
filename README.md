# Finite Homogeneous Single-Chain Group Inclusions Are Dedekind (MathOverflow 160577)

Complete, self-contained, Classification-free Lean 4 resolution of the finite group-subgroup
question in [MathOverflow question 160577](https://mathoverflow.net/questions/160577) (*"Are the
homogeneous single chain subfactors, Dedekind?"*, posed by Sebastien Palcoux on March 16, 2014;
edited April 3, 2014), together with a standalone AMS LaTeX paper.

## Main Results

Let $G$ be a finite group and $H \le G$ a subgroup. The inclusion $H \le G$ is called *homogeneous
single chain* (`Mathoverflow160577.HSC H`) if the intermediate subgroup interval
$[H, G] = \{K \le G : H \le K\}$ is totally ordered by inclusion and any two covering steps
$A \lessdot B$ and $C \lessdot D$ in $[H, G]$ have isomorphic reduced inclusions
$(A / \mathrm{core}_B(A) \le B / \mathrm{core}_B(A)) \cong (C / \mathrm{core}_D(C) \le D / \mathrm{core}_D(C))$
(`Mathoverflow160577.IncEquiv A B C D`). Palcoux asked whether every finite HSC group inclusion is
*Dedekind*, meaning that every strict intermediate subgroup $H < K < G$ satisfies Teruya's
double-coset normality relation $H g K = K g H$ for all $g \in G$ (the general question for
non-group-subgroup irreducible finite-index HSC subfactors remains open). We answer the finite
group-subgroup question affirmatively via a stronger global normal-core factorization:

1. **`Mathoverflow160577.hsc_sup_normalCore_eq`**: For every finite HSC inclusion $H \le G$ and
   every subgroup $K \le G$ with $H < K$, one has $H \vee \mathrm{core}_G(K) = K$. The proof is
   entirely independent of the Classification of Finite Simple Groups, combining an elementary
   semisimple decomposition and Baer's dichotomy for non-abelian minimal normal subgroups with
   Clifford-Mackey descent and $p$-torsion central-extension splitting for abelian minimal normal
   subgroups.
2. **`Mathoverflow160577.hsc_normalCore_strictMono`**: Global normal cores grow strictly along the
   chain: whenever $H \le K_1 < K_2 \le G$, one has $\mathrm{core}_G(K_1) < \mathrm{core}_G(K_2)$.
3. **`Mathoverflow160577.hsc_pairwise_double_coset_comm`**: Every pair of intermediate subgroups
   $K_1, K_2 \in [H, G]$ satisfies $K_1 g K_2 = K_2 g K_1$ for all $g \in G$.
4. **`Mathoverflow160577.mathoverflow_160577`**: Every strict intermediate subgroup $H < K < G$
   satisfies $H g K = K g H$ for all $g \in G$, resolving the finite group-subgroup question of
   MathOverflow 160577 in the affirmative.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and
the single Mathlib import `Mathlib.GroupTheory.PGroup`.

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (58 lines).
- `Solution.lean` — re-exports `Mathoverflow160577` for mechanical verification by `lake comparator`.
- `Mathoverflow160577.lean` — complete self-contained Lean 4 formalization (5,139 lines).
- `paper/mathoverflow_160577.tex`, `paper/mathoverflow_160577.pdf` — standalone 12-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (4 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
