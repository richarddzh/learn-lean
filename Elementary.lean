module

public import Mathlib.Basic.Real.Basic

namespace LearnLean.Elementary

/-- Elementary geometry facts used below. `right A O B` requires a
nondegenerate triangle with a right angle at O; angles are undirected. -/
public structure Geometry (Point : Type*) where
  d : Point → Point → ℝ
  angle : Point → Point → Point → ℝ
  between : Point → Point → Point → Prop
  right : Point → Point → Point → Prop
  length_symm : ∀ A B, d B A = d A B
  right_symm : ∀ {A O B}, right A O B → right B O A
  between_symm : ∀ {A H B}, between A H B → between B H A
  segment_add : ∀ {A H B}, between A H B → d A H + d H B = d A B
  same_angle : ∀ {A H B O}, between A H B → right A O B →
    angle O A B = angle H A O
  altitude : ∀ {A O B}, right A O B →
    ∃ H, between A H B ∧ right A H O ∧ right B H O
  /-- AA for two right triangles, with corresponding sides cross-multiplied. -/
  aa : ∀ {A O B X Y Z}, right A O B → right X Y Z →
    angle O A B = angle Y X Z → d A O * d X Z = d X Y * d A B

variable {Point : Type*} (g : Geometry Point) {A O B H : Point}

public theorem leg_sq (t : g.right A O B) (inside : g.between A H B)
    (small : g.right A H O) : g.d A O ^ 2 = g.d A H * g.d A B := by
  rw [sq]
  exact g.aa t small (g.same_angle inside t)

public theorem pythagoras (t : g.right A O B) :
    g.d A B ^ 2 = g.d A O ^ 2 + g.d B O ^ 2 := by
  obtain ⟨H, inside, left, right⟩ := g.altitude t
  have ha := leg_sq g t inside left
  have hb := leg_sq g (g.right_symm t) (g.between_symm inside) right
  rw [g.length_symm A B, g.length_symm H B] at hb
  rw [ha, hb, ← add_mul, g.segment_add inside, sq]

end LearnLean.Elementary

#print axioms LearnLean.Elementary.pythagoras
