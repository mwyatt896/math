import Lean
namespace H50Disc
open Lean.Grind
variable {K : Type} [CommRing K]
set_option maxHeartbeats 50000000
set_option maxRecDepth 65000

def f (a b c x : K) := x^6+8*x^5-a*x^4-b*x^3+c*x^2+8*x-1
def df (a b c x : K) := 6*x^5+40*x^4-4*a*x^3-3*b*x^2+2*c*x+8

theorem rotate (a b c i x : K) (hi : i^2 = -1) :
    -((i*x)^6+8*i*(i*x)^5+a*(i*x)^4+i*b*(i*x)^3+c*(i*x)^2+8*i*(i*x)+1)
    = f a b c x := by
  unfold f
  grind

def b00 (_a _b c : K) : K := (64) + (2)*c
def b01 (_a b c : K) : K := (8)*c + (-3)*b
def b02 (a b _c : K) : K := (-8)*b + (-4)*a
def b03 (a _b _c : K) : K := (40) + (-8)*a
def b04 (_a _b _c : K) : K := (70)
def b05 (_a _b _c : K) : K := (8)
def b11 (a b c : K) : K := (2)*c^2 + (16)*b + (-4)*a
def b12 (a b c : K) : K := (40) + (-2)*b*c + (24)*a
def b13 (a _b c : K) : K := (-250) + (-2)*a*c
def b14 (_a _b c : K) : K := (-40) + (16)*c
def b15 (_a _b c : K) : K := (2)*c
def b22 (a b c : K) : K := (-250) + (3)*b^2 + (2)*a*c
def b23 (a b c : K) : K := (-40) + (-24)*c + (3)*a*b
def b24 (_a b c : K) : K := (-4)*c + (-24)*b
def b25 (_a b _c : K) : K := (-3)*b
def b33 (a b c : K) : K := (-4)*c + (16)*b + (4)*a^2
def b34 (a b _c : K) : K := (3)*b + (-32)*a
def b35 (a _b _c : K) : K := (-4)*a
def b44 (a _b _c : K) : K := (320) + (2)*a
def b45 (_a _b _c : K) : K := (40)
def b55 (_a _b _c : K) : K := (6)

def kernel (a b c x y : K) :=
  b00 a b c * x^0 * y^0 +
  b01 a b c * x^0 * y^1 +
  b02 a b c * x^0 * y^2 +
  b03 a b c * x^0 * y^3 +
  b04 a b c * x^0 * y^4 +
  b05 a b c * x^0 * y^5 +
  b01 a b c * x^1 * y^0 +
  b11 a b c * x^1 * y^1 +
  b12 a b c * x^1 * y^2 +
  b13 a b c * x^1 * y^3 +
  b14 a b c * x^1 * y^4 +
  b15 a b c * x^1 * y^5 +
  b02 a b c * x^2 * y^0 +
  b12 a b c * x^2 * y^1 +
  b22 a b c * x^2 * y^2 +
  b23 a b c * x^2 * y^3 +
  b24 a b c * x^2 * y^4 +
  b25 a b c * x^2 * y^5 +
  b03 a b c * x^3 * y^0 +
  b13 a b c * x^3 * y^1 +
  b23 a b c * x^3 * y^2 +
  b33 a b c * x^3 * y^3 +
  b34 a b c * x^3 * y^4 +
  b35 a b c * x^3 * y^5 +
  b04 a b c * x^4 * y^0 +
  b14 a b c * x^4 * y^1 +
  b24 a b c * x^4 * y^2 +
  b34 a b c * x^4 * y^3 +
  b44 a b c * x^4 * y^4 +
  b45 a b c * x^4 * y^5 +
  b05 a b c * x^5 * y^0 +
  b15 a b c * x^5 * y^1 +
  b25 a b c * x^5 * y^2 +
  b35 a b c * x^5 * y^3 +
  b45 a b c * x^5 * y^4 +
  b55 a b c * x^5 * y^5

theorem bezout (a b c x y : K) :
    (x-y)*kernel a b c x y = f a b c x * df a b c y - f a b c y * df a b c x := by
  unfold kernel f df
  unfold b00 b01 b02 b03 b04 b05 b11 b12 b13 b14 b15 b22 b23 b24 b25 b33 b34 b35 b44 b45 b55
  grind

def m0 (a b c : K) := b05 a b c
def m1 (a b c : K) := b15 a b c
def m2 (a b c : K) := b25 a b c
def m3 (a b c : K) := b35 a b c
def m4 (a b c : K) := b45 a b c
def m5 (a b c : K) := b55 a b c
def m01 (a b c : K) := b04 a b c * m1 a b c - b14 a b c * m0 a b c
def m02 (a b c : K) := b04 a b c * m2 a b c - b24 a b c * m0 a b c
def m03 (a b c : K) := b04 a b c * m3 a b c - b34 a b c * m0 a b c
def m04 (a b c : K) := b04 a b c * m4 a b c - b44 a b c * m0 a b c
def m05 (a b c : K) := b04 a b c * m5 a b c - b45 a b c * m0 a b c
def m12 (a b c : K) := b14 a b c * m2 a b c - b24 a b c * m1 a b c
def m13 (a b c : K) := b14 a b c * m3 a b c - b34 a b c * m1 a b c
def m14 (a b c : K) := b14 a b c * m4 a b c - b44 a b c * m1 a b c
def m15 (a b c : K) := b14 a b c * m5 a b c - b45 a b c * m1 a b c
def m23 (a b c : K) := b24 a b c * m3 a b c - b34 a b c * m2 a b c
def m24 (a b c : K) := b24 a b c * m4 a b c - b44 a b c * m2 a b c
def m25 (a b c : K) := b24 a b c * m5 a b c - b45 a b c * m2 a b c
def m34 (a b c : K) := b34 a b c * m4 a b c - b44 a b c * m3 a b c
def m35 (a b c : K) := b34 a b c * m5 a b c - b45 a b c * m3 a b c
def m45 (a b c : K) := b44 a b c * m5 a b c - b45 a b c * m4 a b c
def m012 (a b c : K) := b03 a b c * m12 a b c - b13 a b c * m02 a b c + b23 a b c * m01 a b c
def m013 (a b c : K) := b03 a b c * m13 a b c - b13 a b c * m03 a b c + b33 a b c * m01 a b c
def m014 (a b c : K) := b03 a b c * m14 a b c - b13 a b c * m04 a b c + b34 a b c * m01 a b c
def m015 (a b c : K) := b03 a b c * m15 a b c - b13 a b c * m05 a b c + b35 a b c * m01 a b c
def m023 (a b c : K) := b03 a b c * m23 a b c - b23 a b c * m03 a b c + b33 a b c * m02 a b c
def m024 (a b c : K) := b03 a b c * m24 a b c - b23 a b c * m04 a b c + b34 a b c * m02 a b c
def m025 (a b c : K) := b03 a b c * m25 a b c - b23 a b c * m05 a b c + b35 a b c * m02 a b c
def m034 (a b c : K) := b03 a b c * m34 a b c - b33 a b c * m04 a b c + b34 a b c * m03 a b c
def m035 (a b c : K) := b03 a b c * m35 a b c - b33 a b c * m05 a b c + b35 a b c * m03 a b c
def m045 (a b c : K) := b03 a b c * m45 a b c - b34 a b c * m05 a b c + b35 a b c * m04 a b c
def m123 (a b c : K) := b13 a b c * m23 a b c - b23 a b c * m13 a b c + b33 a b c * m12 a b c
def m124 (a b c : K) := b13 a b c * m24 a b c - b23 a b c * m14 a b c + b34 a b c * m12 a b c
def m125 (a b c : K) := b13 a b c * m25 a b c - b23 a b c * m15 a b c + b35 a b c * m12 a b c
def m134 (a b c : K) := b13 a b c * m34 a b c - b33 a b c * m14 a b c + b34 a b c * m13 a b c
def m135 (a b c : K) := b13 a b c * m35 a b c - b33 a b c * m15 a b c + b35 a b c * m13 a b c
def m145 (a b c : K) := b13 a b c * m45 a b c - b34 a b c * m15 a b c + b35 a b c * m14 a b c
def m234 (a b c : K) := b23 a b c * m34 a b c - b33 a b c * m24 a b c + b34 a b c * m23 a b c
def m235 (a b c : K) := b23 a b c * m35 a b c - b33 a b c * m25 a b c + b35 a b c * m23 a b c
def m245 (a b c : K) := b23 a b c * m45 a b c - b34 a b c * m25 a b c + b35 a b c * m24 a b c
def m345 (a b c : K) := b33 a b c * m45 a b c - b34 a b c * m35 a b c + b35 a b c * m34 a b c
def m0123 (a b c : K) := b02 a b c * m123 a b c - b12 a b c * m023 a b c + b22 a b c * m013 a b c - b23 a b c * m012 a b c
def m0124 (a b c : K) := b02 a b c * m124 a b c - b12 a b c * m024 a b c + b22 a b c * m014 a b c - b24 a b c * m012 a b c
def m0125 (a b c : K) := b02 a b c * m125 a b c - b12 a b c * m025 a b c + b22 a b c * m015 a b c - b25 a b c * m012 a b c
def m0134 (a b c : K) := b02 a b c * m134 a b c - b12 a b c * m034 a b c + b23 a b c * m014 a b c - b24 a b c * m013 a b c
def m0135 (a b c : K) := b02 a b c * m135 a b c - b12 a b c * m035 a b c + b23 a b c * m015 a b c - b25 a b c * m013 a b c
def m0145 (a b c : K) := b02 a b c * m145 a b c - b12 a b c * m045 a b c + b24 a b c * m015 a b c - b25 a b c * m014 a b c
def m0234 (a b c : K) := b02 a b c * m234 a b c - b22 a b c * m034 a b c + b23 a b c * m024 a b c - b24 a b c * m023 a b c
def m0235 (a b c : K) := b02 a b c * m235 a b c - b22 a b c * m035 a b c + b23 a b c * m025 a b c - b25 a b c * m023 a b c
def m0245 (a b c : K) := b02 a b c * m245 a b c - b22 a b c * m045 a b c + b24 a b c * m025 a b c - b25 a b c * m024 a b c
def m0345 (a b c : K) := b02 a b c * m345 a b c - b23 a b c * m045 a b c + b24 a b c * m035 a b c - b25 a b c * m034 a b c
def m1234 (a b c : K) := b12 a b c * m234 a b c - b22 a b c * m134 a b c + b23 a b c * m124 a b c - b24 a b c * m123 a b c
def m1235 (a b c : K) := b12 a b c * m235 a b c - b22 a b c * m135 a b c + b23 a b c * m125 a b c - b25 a b c * m123 a b c
def m1245 (a b c : K) := b12 a b c * m245 a b c - b22 a b c * m145 a b c + b24 a b c * m125 a b c - b25 a b c * m124 a b c
def m1345 (a b c : K) := b12 a b c * m345 a b c - b23 a b c * m145 a b c + b24 a b c * m135 a b c - b25 a b c * m134 a b c
def m2345 (a b c : K) := b22 a b c * m345 a b c - b23 a b c * m245 a b c + b24 a b c * m235 a b c - b25 a b c * m234 a b c
def m01234 (a b c : K) := b01 a b c * m1234 a b c - b11 a b c * m0234 a b c + b12 a b c * m0134 a b c - b13 a b c * m0124 a b c + b14 a b c * m0123 a b c
def m01235 (a b c : K) := b01 a b c * m1235 a b c - b11 a b c * m0235 a b c + b12 a b c * m0135 a b c - b13 a b c * m0125 a b c + b15 a b c * m0123 a b c
def m01245 (a b c : K) := b01 a b c * m1245 a b c - b11 a b c * m0245 a b c + b12 a b c * m0145 a b c - b14 a b c * m0125 a b c + b15 a b c * m0124 a b c
def m01345 (a b c : K) := b01 a b c * m1345 a b c - b11 a b c * m0345 a b c + b13 a b c * m0145 a b c - b14 a b c * m0135 a b c + b15 a b c * m0134 a b c
def m02345 (a b c : K) := b01 a b c * m2345 a b c - b12 a b c * m0345 a b c + b13 a b c * m0245 a b c - b14 a b c * m0235 a b c + b15 a b c * m0234 a b c
def m12345 (a b c : K) := b11 a b c * m2345 a b c - b12 a b c * m1345 a b c + b13 a b c * m1245 a b c - b14 a b c * m1235 a b c + b15 a b c * m1234 a b c
def m012345 (a b c : K) := b00 a b c * m12345 a b c - b01 a b c * m02345 a b c + b02 a b c * m01345 a b c - b03 a b c * m01245 a b c + b04 a b c * m01235 a b c - b05 a b c * m01234 a b c

def symmetric (s b t : K) :=
  (271255400000) +
  (4729120000)*t +
  (1584000)*t^2 +
  (-44800)*t^3 +
  (64)*t^4 +
  (-8268800000)*b +
  (510336000)*b*t +
  (1996800)*b*t^2 +
  (-5120)*b*t^3 +
  (-2030770000)*b^2 +
  (-3797200)*b^2*t +
  (129040)*b^2*t^2 +
  (16)*b^2*t^3 +
  (57600000)*b^3 +
  (-703360)*b^3*t +
  (-1152)*b^3*t^2 +
  (3798700)*b^4 +
  (29052)*b^4*t +
  (-110592)*b^5 +
  (729)*b^6 +
  (25840000000)*s +
  (347712000)*s*t +
  (2560)*s*t^3 +
  (-847040000)*s*b +
  (29619200)*s*b*t +
  (-58880)*s*b*t^2 +
  (-127712000)*s*b^2 +
  (991040)*s*b^2*t +
  (1984)*s*b^2*t^2 +
  (1060800)*s*b^3 +
  (-37824)*s*b^3*t +
  (305280)*s*b^4 +
  (324)*s*b^4*t +
  (-3888)*s*b^5 +
  (509440000)*s^2 +
  (33075200)*s^2*t +
  (148480)*s^2*t^2 +
  (-332480000)*s^2*b +
  (-1745920)*s^2*b*t +
  (2560)*s^2*b*t^2 +
  (8179200)*s^2*b^2 +
  (-3072)*s^2*b^2*t +
  (29120)*s^2*b^3 +
  (576)*s^2*b^3*t +
  (-1728)*s^2*b^4 +
  (-11840000)*s^3 +
  (1489920)*s^3*t +
  (-512)*s^3*t^2 +
  (-19763200)*s^3*b +
  (6144)*s^3*b*t +
  (252480)*s^3*b^2 +
  (-576)*s^3*b^2*t +
  (8192)*s^3*b^3 +
  (-108)*s^3*b^4 +
  (-7680000)*s^4 +
  (-43008)*s^4*t +
  (153600)*s^4*b +
  (-1536)*s^4*b^2 +
  (-425984)*s^5 +
  (6144)*s^5*b +
  (1024)*s^6

theorem expand (a b c : K) : m012345 a b c = symmetric (a+c) b (a*c) := by
  unfold m012345
  unfold m01234 m01235 m01245 m01345 m02345 m12345
  unfold m0123 m0124 m0125 m0134 m0135 m0145 m0234 m0235 m0245 m0345 m1234 m1235 m1245 m1345 m2345
  unfold m012 m013 m014 m015 m023 m024 m025 m034 m035 m045 m123 m124 m125 m134 m135 m145 m234 m235 m245 m345
  unfold m01 m02 m03 m04 m05 m12 m13 m14 m15 m23 m24 m25 m34 m35 m45
  unfold m0 m1 m2 m3 m4 m5
  unfold symmetric b00 b01 b02 b03 b04 b05 b11 b12 b13 b14 b15 b22 b23 b24 b25 b33 b34 b35 b44 b45 b55
  grind

def homogeneous (s b t d : K) :=
  (271255400000)*d^6 +
  (4729120000)*t*d^5 +
  (1584000)*t^2*d^4 +
  (-44800)*t^3*d^3 +
  (64)*t^4*d^2 +
  (-8268800000)*b*d^6 +
  (510336000)*b*t*d^5 +
  (1996800)*b*t^2*d^4 +
  (-5120)*b*t^3*d^3 +
  (-2030770000)*b^2*d^6 +
  (-3797200)*b^2*t*d^5 +
  (129040)*b^2*t^2*d^4 +
  (16)*b^2*t^3*d^3 +
  (57600000)*b^3*d^6 +
  (-703360)*b^3*t*d^5 +
  (-1152)*b^3*t^2*d^4 +
  (3798700)*b^4*d^6 +
  (29052)*b^4*t*d^5 +
  (-110592)*b^5*d^6 +
  (729)*b^6*d^6 +
  (25840000000)*s*d^6 +
  (347712000)*s*t*d^5 +
  (2560)*s*t^3*d^3 +
  (-847040000)*s*b*d^6 +
  (29619200)*s*b*t*d^5 +
  (-58880)*s*b*t^2*d^4 +
  (-127712000)*s*b^2*d^6 +
  (991040)*s*b^2*t*d^5 +
  (1984)*s*b^2*t^2*d^4 +
  (1060800)*s*b^3*d^6 +
  (-37824)*s*b^3*t*d^5 +
  (305280)*s*b^4*d^6 +
  (324)*s*b^4*t*d^5 +
  (-3888)*s*b^5*d^6 +
  (509440000)*s^2*d^6 +
  (33075200)*s^2*t*d^5 +
  (148480)*s^2*t^2*d^4 +
  (-332480000)*s^2*b*d^6 +
  (-1745920)*s^2*b*t*d^5 +
  (2560)*s^2*b*t^2*d^4 +
  (8179200)*s^2*b^2*d^6 +
  (-3072)*s^2*b^2*t*d^5 +
  (29120)*s^2*b^3*d^6 +
  (576)*s^2*b^3*t*d^5 +
  (-1728)*s^2*b^4*d^6 +
  (-11840000)*s^3*d^6 +
  (1489920)*s^3*t*d^5 +
  (-512)*s^3*t^2*d^4 +
  (-19763200)*s^3*b*d^6 +
  (6144)*s^3*b*t*d^5 +
  (252480)*s^3*b^2*d^6 +
  (-576)*s^3*b^2*t*d^5 +
  (8192)*s^3*b^3*d^6 +
  (-108)*s^3*b^4*d^6 +
  (-7680000)*s^4*d^6 +
  (-43008)*s^4*t*d^5 +
  (153600)*s^4*b*d^6 +
  (-1536)*s^4*b^2*d^6 +
  (-425984)*s^5*d^6 +
  (6144)*s^5*b*d^6 +
  (1024)*s^6*d^6

theorem homogenize (s b t d : K) :
    d^6 * symmetric s b t = homogeneous s b (d*t) d := by
  unfold homogeneous symmetric
  grind

def den (s b : K) := b+4*s+20
def num (s b : K) := (b-64)*s^2+(16*b-1420)*s+9*b^2-160*b-7900

def root (s b : K) : K :=
    (13785600000) +
    (2128960000)*b^1 +
    (108508000)*b^2 +
    (1023400)*b^3 +
    (-87380)*b^4 +
    (-2902)*b^5 +
    (-27)*b^6 +
    (7028480000)*s^1 +
    (810880000)*s^1*b^1 +
    (25608800)*s^1*b^2 +
    (-228320)*s^1*b^3 +
    (-23884)*s^1*b^4 +
    (-306)*s^1*b^5 +
    (1293568000)*s^2 +
    (104422400)*s^2*b^1 +
    (1528000)*s^2*b^2 +
    (-54352)*s^2*b^3 +
    (-1244)*s^2*b^4 +
    (111308800)*s^3 +
    (5857280)*s^3*b^1 +
    (4544)*s^3*b^2 +
    (-2400)*s^3*b^3 +
    (-4)*s^3*b^4 +
    (5447680)*s^4 +
    (154112)*s^4*b^1 +
    (-2080)*s^4*b^2 +
    (-24)*s^4*b^3 +
    (161792)*s^5 +
    (1024)*s^5*b^1 +
    (-32)*s^5*b^2 +
    (2048)*s^6

theorem substitute (s b : K) : homogeneous s b (num s b) (den s b) = (root s b)^2 := by
  unfold homogeneous num den root
  grind

theorem square_on_cubic (a b c : K)
    (hc : den (a+c) b * (a*c) = num (a+c) b) :
    den (a+c) b ^ 6 * m012345 a b c = root (a+c) b ^ 2 := by
  rw [expand, homogenize, hc, substitute]

theorem oriented (a b c i invD : K)
    (hc : den (a+c) b * (a*c) = num (a+c) b)
    (hi : i^2 = -1) (hn : invD * den (a+c) b = 1) :
    -(m012345 a b c) = (i * invD^3 * root (a+c) b)^2 := by
  have h := square_on_cubic a b c hc
  calc
    _ = -(invD * den (a+c) b)^6 * m012345 a b c := by rw [hn]; grind
    _ = -(invD^6) * (den (a+c) b ^ 6 * m012345 a b c) := by grind
    _ = _ := by rw [h]; grind


def globalRoot (s b t : K) : K :=
  (2055000) + (4000)*t + (8)*t^2 + (34900)*b + (-1930)*b^2 + (-27)*b^3 + (495200)*s + (1600)*s*t + (-8140)*s*b + (18)*s*b^2 + (30000)*s^2 + (16)*s^2*t + (-452)*s^2*b + (288)*s^3 + (-4)*s^3*b

def factor (s b t : K) : K :=
  (500224000) + (216000)*t + (5440)*t^2 + (9072400)*b + (-119920)*b*t + (-16)*b*t^2 + (-206720)*b^2 + (576)*b^2*t + (-23868)*b^3 + (164444800)*s + (581440)*s*t + (64)*s*t^2 + (-3700480)*s*b + (-3680)*s*b*t + (29472)*s*b^2 + (-324)*s*b^3 + (12973120)*s^2 + (12736)*s^2*t + (-223216)*s^2*b + (-16)*s^2*b*t + (288)*s^2*b^2 + (248256)*s^3 + (64)*s^3*t + (-3360)*s^3*b + (1280)*s^4 + (-16)*s^4*b

theorem global_factor (s b t : K) :
    symmetric s b t = globalRoot s b t ^ 2 + (num s b - den s b * t) * factor s b t := by
  unfold symmetric globalRoot num den factor
  grind

theorem no_denominator (a b c i : K)
    (hc : den (a+c) b * (a*c) = num (a+c) b)
    (hi : i^2 = -1) :
    -(m012345 a b c) = (i * globalRoot (a+c) b (a*c))^2 := by
  rw [expand,global_factor,hc]
  grind

theorem agree (s b t : K) (hc : den s b * t = num s b) :
    den s b ^ 3 * globalRoot s b t = root s b := by
  have h : den s b ^ 3 * globalRoot s b t =
      8*den s b*(den s b * t)^2 + (4000+1600*s+16*s^2)*den s b ^2*(den s b * t)
      + den s b ^3 * globalRoot s b 0 := by
    unfold globalRoot
    grind
  rw [h, hc]
  unfold den num root globalRoot
  grind
end H50Disc
#print axioms H50Disc.rotate
#print axioms H50Disc.bezout
#print axioms H50Disc.expand
#print axioms H50Disc.homogenize
#print axioms H50Disc.substitute
#print axioms H50Disc.square_on_cubic
#print axioms H50Disc.oriented
#print axioms H50Disc.global_factor
#print axioms H50Disc.no_denominator
#print axioms H50Disc.agree
