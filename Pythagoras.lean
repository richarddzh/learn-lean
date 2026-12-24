module

public import Mathlib.Geometry.Euclidean.Angle.Unoriented.Affine

open Real InnerProductGeometry
open scoped EuclideanGeometry RealInnerProductSpace

namespace LearnLean

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

public theorem pythagoras (A O B : V) (h : ∠ A O B = π / 2) :
    dist A B ^ 2 = dist A O ^ 2 + dist B O ^ 2 := by
  have hperp : ⟪A - O, B - O⟫ = 0 :=
    (inner_eq_zero_iff_angle_eq_pi_div_two (A - O) (B - O)).mpr h
  rw [dist_eq_norm, dist_eq_norm, dist_eq_norm]
  rw [← sub_sub_sub_cancel_right A B O]
  rw [norm_sub_sq_real]
  rw [hperp, mul_zero, sub_zero]

end LearnLean

#print axioms LearnLean.pythagoras
