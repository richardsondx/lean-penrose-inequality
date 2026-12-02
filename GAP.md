# GAP, lean-penrose-inequality

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: A smooth asymptotically flat 3-manifold with nonnegative scalar curvature gives the recorded data: one ADM mass and one outermost minimal surface area. Source: open in Lean. Mathlib holds no ADM mass or minimal surface API today.
- G2: The Riemannian Penrose inequality at field level: the area of the outermost minimal surface is at most 16 * pi * M^2. Source: Huisken and Ilmanen, The inverse mean curvature flow and the Riemannian Penrose inequality, J. Differential Geom. 59 (2001), Main Theorem; Bray, Proof of the Riemannian Penrose inequality using the positive mass theorem, J. Differential Geom. 59 (2001), Main Theorem. Status: stated in Lean as RiemannianPenroseStatement, not proved.
- G3: The spacetime Penrose inequality at field level, the statement class of PC-000023. Source: Penrose, Naked singularities, Ann. New York Acad. Sci. 224 (1973). Status: stated in Lean as SpacetimePenroseStatement, not proved. The general case is open in mathematics.
- G4: The Hawking mass at field level, with its mean curvature term, and the Geroch monotonicity of the Hawking mass under inverse mean curvature flow. Source: Geroch, Energy extraction, Ann. New York Acad. Sci. 224 (1973); Huisken and Ilmanen (2001), Section 3. Status: open in Lean. The recorded minimal surface form is defined in this pilot, the flow is not built.
- G5: Rigidity at field level: equality in the Riemannian Penrose inequality forces the manifold to be Schwarzschild outside the horizon. Source: Bray (2001); Huisken and Ilmanen (2001), rigidity part. Status: open in Lean. The Schwarzschild saturation case is proved at recorded level, the rigidity step is not proved.
- G6: The positive mass theorem at field level, the base fact under the Penrose inequality: the ADM mass of the class is nonnegative. Source: Schoen and Yau (1979); Witten (1981). Status: open in Lean.
- G7: A spacetime initial data set under the dominant energy condition gives the recorded data: one ADM mass and one horizon area. Source: open in Lean. Mathlib holds no initial data set or apparent horizon API today. Status: stated in Lean only through the `SpacetimeAdmissible` parameter of SpacetimePenroseStatement, not built.
- G8: The standard spacetime form bounds the least area needed to enclose the outermost apparent horizon. The recorded form bounds the recorded apparent horizon area itself, so the recorded form is stronger and is not the standard claim. Source: Penrose, Naked singularities, Ann. New York Acad. Sci. 224 (1973). Status: open. The recorded stronger form is marked open, and no step from the recorded area to the least enclosing area is proved.

## Non-claims

- This library states the Penrose problems and proves consequences of the inequality at recorded level.
- It does not solve PC-000023.
- It does not prove the Riemannian Penrose inequality.
