import Mathlib.Basic.Real.Basic

abbrev SphereCoordinates := ℝ × ℝ × ℝ

def circlePairing (u v : SphereCoordinates) : ℝ :=
  u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

def onUnitSphere (x : SphereCoordinates) : Prop :=
  circlePairing x x = 1

def simpleGreatCircles {n : ℕ} (a : Fin n → SphereCoordinates) : Prop :=
  (∀ i, onUnitSphere (a i)) ∧
  (∀ i j, i ≠ j → ∃ x, onUnitSphere x ∧
    circlePairing (a i) x = 0 ∧ circlePairing (a j) x ≠ 0) ∧
  (∀ i j k, i ≠ j → i ≠ k → j ≠ k → ∀ x, onUnitSphere x →
    circlePairing (a i) x = 0 → circlePairing (a j) x = 0 →
    circlePairing (a k) x ≠ 0)

def crossingPoint {n : ℕ} (a : Fin n → SphereCoordinates)
    (x : SphereCoordinates) : Prop :=
  onUnitSphere x ∧ ∃ i j, i ≠ j ∧
    circlePairing (a i) x = 0 ∧ circlePairing (a j) x = 0

def consecutiveOnCircle {n : ℕ} (a : Fin n → SphereCoordinates)
    (x y : SphereCoordinates) : Prop :=
  x ≠ y ∧
  (∃ i, circlePairing (a i) x = 0 ∧ circlePairing (a i) y = 0) ∧
  (∀ k, 0 ≤ circlePairing (a k) x * circlePairing (a k) y)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (a : Fin n → SphereCoordinates), simpleGreatCircles a →
    ∃ color : SphereCoordinates → Fin 3,
      ∀ x y, crossingPoint a x → crossingPoint a y →
        consecutiveOnCircle a x y → color x ≠ color y
