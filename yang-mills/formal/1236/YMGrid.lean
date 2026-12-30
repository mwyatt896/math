import YMGauge

namespace YMGrid
inductive Vertex where
  | bl | bm | br | tl | tm | tr
inductive Edge where
  | bottomL | bottomR | topL | topR | west | shared | east
open Vertex Edge

def src : Edge → Vertex
  | bottomL | west => bl
  | bottomR | shared => bm
  | topL => tl
  | topR => tm
  | east => br

def dst : Edge → Vertex
  | bottomL => bm
  | bottomR => br
  | topL | shared => tm
  | topR | east => tr
  | west => tl

variable {G : Type*} [Group G]
/-- Both counterclockwise words start at the bottom middle vertex. -/
def left (U : Edge → G) := U shared * (U topL)⁻¹ * (U west)⁻¹ * U bottomL
def right (U : Edge → G) := U bottomR * U east * (U topR)⁻¹ * (U shared)⁻¹
def rectangle (U : Edge → G) :=
  U bottomR * U east * (U topR)⁻¹ * (U topL)⁻¹ * (U west)⁻¹ * U bottomL

theorem cancel_shared (U : Edge → G) :
    right U * left U = rectangle U := by
  simp [right, left, rectangle, mul_assoc]

theorem common_conjugation (g : Vertex → G) (U : Edge → G) :
    let W := YMGauge.gauge src dst g U
    left W = g bm * left U * (g bm)⁻¹ ∧
    right W = g bm * right U * (g bm)⁻¹ ∧
    rectangle W = g bm * rectangle U * (g bm)⁻¹ := by
  simp [YMGauge.gauge, src, dst, left, right, rectangle, mul_assoc]

theorem trace_invariant {R : Type*} (read : G → R)
    (hc : ∀ x y, read (x * y * x⁻¹) = read y) (g : Vertex → G) (U : Edge → G) :
    let W := YMGauge.gauge src dst g U
    read (left W) = read (left U) ∧ read (right W) = read (right U) ∧
      read (rectangle W) = read (rectangle U) := by
  obtain ⟨hl, hr, hx⟩ := common_conjugation g U
  exact ⟨(congrArg read hl).trans (hc _ _), (congrArg read hr).trans (hc _ _),
    (congrArg read hx).trans (hc _ _)⟩

#print axioms cancel_shared
#print axioms common_conjugation
#print axioms trace_invariant
end YMGrid
