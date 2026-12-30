import Std
/-!
Eight-form obstruction. Coordinates are in the order 1,p,q,pq,r,pr,qr.
The increasing row order is 0,1,2,3,4,7,8,9 in the original numbering.
All determinants expand along the first remaining column.
-/
namespace EightMinors
set_option maxHeartbeats 5000000
set_option maxRecDepth 4000
set_option Elab.async false

structure Row where
  x0 : Int
  x1 : Int
  x2 : Int
  x3 : Int
  x4 : Int
  x5 : Int
  x6 : Int
  deriving DecidableEq

def ev (p q r : Int) (x : Row) : Int :=
  x.x0 + x.x1*p + x.x2*q + x.x3*(p*q) + x.x4*r + x.x5*(p*r) + x.x6*(q*r)
def pureRow (z : Int) : Row := ⟨z,0,0,0,0,0,0⟩
def add (x y : Row) : Row := ⟨x.x0+y.x0,x.x1+y.x1,x.x2+y.x2,x.x3+y.x3,x.x4+y.x4,x.x5+y.x5,x.x6+y.x6⟩
def scale (t : Int) (x : Row) : Row := ⟨t*x.x0,t*x.x1,t*x.x2,t*x.x3,t*x.x4,t*x.x5,t*x.x6⟩

theorem ev_add (p q r : Int) (x y : Row) :
    ev p q r (add x y) = ev p q r x + ev p q r y := by
  simp only [ev,add]
  grind
theorem ev_scale (p q r t : Int) (x : Row) :
    ev p q r (scale t x) = t * ev p q r x := by
  simp only [ev,scale]
  grind

def igcd (x y : Int) : Int := ↑(Int.gcd x y)
theorem combine {n x y : Int} (h : n ∣ x) (k : n ∣ y) : n ∣ igcd x y :=
  Int.dvd_coe_gcd h k

def det1 (a : Row) : Int := a.x6
def det2 (a b : Row) : Int :=
  (det1 b) * a.x5 +
  (-(det1 a)) * b.x5
def det3 (a b c : Row) : Int :=
  (det2 b c) * a.x4 +
  (-(det2 a c)) * b.x4 +
  (det2 a b) * c.x4
def det4 (a b c d : Row) : Int :=
  (det3 b c d) * a.x3 +
  (-(det3 a c d)) * b.x3 +
  (det3 a b d) * c.x3 +
  (-(det3 a b c)) * d.x3
def det5 (a b c d e : Row) : Int :=
  (det4 b c d e) * a.x2 +
  (-(det4 a c d e)) * b.x2 +
  (det4 a b d e) * c.x2 +
  (-(det4 a b c e)) * d.x2 +
  (det4 a b c d) * e.x2
def det6 (a b c d e f : Row) : Int :=
  (det5 b c d e f) * a.x1 +
  (-(det5 a c d e f)) * b.x1 +
  (det5 a b d e f) * c.x1 +
  (-(det5 a b c e f)) * d.x1 +
  (det5 a b c d f) * e.x1 +
  (-(det5 a b c d e)) * f.x1
def det7 (a b c d e f g : Row) : Int :=
  (det6 b c d e f g) * a.x0 +
  (-(det6 a c d e f g)) * b.x0 +
  (det6 a b d e f g) * c.x0 +
  (-(det6 a b c e f g)) * d.x0 +
  (det6 a b c d f g) * e.x0 +
  (-(det6 a b c d e g)) * f.x0 +
  (det6 a b c d e f) * g.x0

/-- Determinantal divisors before and after dropping column zero. -/
def delta6 (a b c d e f g h : Row) : Int :=
  (igcd (igcd (igcd (igcd (det6 a b c d e f) (igcd (det6 a b c d e g) (det6 a b c d e h))) (igcd (igcd (det6 a b c d f g) (det6 a b c d f h)) (igcd (det6 a b c d g h) (det6 a b c e f g)))) (igcd (igcd (det6 a b c e f h) (igcd (det6 a b c e g h) (det6 a b c f g h))) (igcd (igcd (det6 a b d e f g) (det6 a b d e f h)) (igcd (det6 a b d e g h) (det6 a b d f g h))))) (igcd (igcd (igcd (det6 a b e f g h) (igcd (det6 a c d e f g) (det6 a c d e f h))) (igcd (igcd (det6 a c d e g h) (det6 a c d f g h)) (igcd (det6 a c e f g h) (det6 a d e f g h)))) (igcd (igcd (det6 b c d e f g) (igcd (det6 b c d e f h) (det6 b c d e g h))) (igcd (igcd (det6 b c d f g h) (det6 b c e f g h)) (igcd (det6 b d e f g h) (det6 c d e f g h))))))
def delta7 (a b c d e f g h : Row) : Int :=
  (igcd (igcd (igcd (det7 a b c d e f g) (det7 a b c d e f h)) (igcd (det7 a b c d e g h) (det7 a b c d f g h))) (igcd (igcd (det7 a b c e f g h) (det7 a b d e f g h)) (igcd (det7 a c d e f g h) (det7 b c d e f g h))))

/-- The signed first-column cofactors, each divided in the integers. -/
def normalized (dlt : Int) (a b c d e f g : Row) : Row :=
  (add (add (scale ((det6 b c d e f g) / dlt) a) (add (scale ((-(det6 a c d e f g)) / dlt) b) (scale ((det6 a b d e f g) / dlt) c))) (add (add (scale ((-(det6 a b c e f g)) / dlt) d) (scale ((det6 a b c d f g) / dlt) e)) (add (scale ((-(det6 a b c d e g)) / dlt) f) (scale ((det6 a b c d e f) / dlt) g))))

private theorem add_dvd {p q r n : Int} {x y : Row}
    (h : n ∣ ev p q r x) (k : n ∣ ev p q r y) : n ∣ ev p q r (add x y) := by
  rw [ev_add]
  exact Int.dvd_add h k

private theorem scale_dvd {p q r n : Int} {x : Row}
    (t : Int) (h : n ∣ ev p q r x) : n ∣ ev p q r (scale t x) := by
  rw [ev_scale]
  exact Int.dvd_mul_of_dvd_right h

/-- A normalized cofactor combination forces divisibility by dlt*n. -/
theorem block {p q r n dlt : Int} {a b c d e f g : Row}
    (hid0 : scale dlt (normalized dlt a b c d e f g) = pureRow (det7 a b c d e f g))
    (ha : n ∣ ev p q r a)
    (hb : n ∣ ev p q r b)
    (hc : n ∣ ev p q r c)
    (hd : n ∣ ev p q r d)
    (he : n ∣ ev p q r e)
    (hf : n ∣ ev p q r f)
    (hg : n ∣ ev p q r g)
    : dlt*n ∣ det7 a b c d e f g := by
  have hn : n ∣ ev p q r (normalized dlt a b c d e f g) := by
    unfold normalized
    exact (add_dvd (add_dvd (scale_dvd _ ha) (add_dvd (scale_dvd _ hb) (scale_dvd _ hc))) (add_dvd (add_dvd (scale_dvd _ hd) (scale_dvd _ he)) (add_dvd (scale_dvd _ hf) (scale_dvd _ hg))))

  have hid := congrArg (ev p q r) hid0
  rw [ev_scale] at hid
  simp only [ev, pureRow, Int.zero_mul, Int.add_zero] at hid
  rw [← hid]
  exact Int.mul_dvd_mul (Int.dvd_refl dlt) hn

/-- Each cofactor is a signed six-row minor, so the common factor is removed
in the integers. We also check the resulting row identity coefficient by coefficient. -/
structure Certified (dlt : Int) (a b c d e f g h : Row) : Prop where
  pos : 0 < dlt
  six : delta6 a b c d e f g h = dlt
  equal : delta7 a b c d e f g h = delta6 a b c d e f g h
  at0 : scale dlt (normalized dlt b c d e f g h) = pureRow (det7 b c d e f g h)
  at1 : scale dlt (normalized dlt a c d e f g h) = pureRow (det7 a c d e f g h)
  at2 : scale dlt (normalized dlt a b d e f g h) = pureRow (det7 a b d e f g h)
  at3 : scale dlt (normalized dlt a b c e f g h) = pureRow (det7 a b c e f g h)
  at4 : scale dlt (normalized dlt a b c d f g h) = pureRow (det7 a b c d f g h)
  at5 : scale dlt (normalized dlt a b c d e g h) = pureRow (det7 a b c d e g h)
  at6 : scale dlt (normalized dlt a b c d e f h) = pureRow (det7 a b c d e f h)
  at7 : scale dlt (normalized dlt a b c d e f g) = pureRow (det7 a b c d e f g)

/-- An arbitrary common integer divisor of the eight evaluations divides one. -/
theorem obstruction {p q r n dlt : Int} {a b c d e f g h : Row}
    (cert : Certified dlt a b c d e f g h)
    (ha : n ∣ ev p q r a)
    (hb : n ∣ ev p q r b)
    (hc : n ∣ ev p q r c)
    (hd : n ∣ ev p q r d)
    (he : n ∣ ev p q r e)
    (hf : n ∣ ev p q r f)
    (hg : n ∣ ev p q r g)
    (hh : n ∣ ev p q r h)
    : n ∣ 1 := by
  have hd : dlt*n ∣ delta7 a b c d e f g h := by
    unfold delta7
    exact (combine (combine (combine (block cert.at7 ha hb hc hd he hf hg) (block cert.at6 ha hb hc hd he hf hh)) (combine (block cert.at5 ha hb hc hd he hg hh) (block cert.at4 ha hb hc hd hf hg hh))) (combine (combine (block cert.at3 ha hb hc he hf hg hh) (block cert.at2 ha hb hd he hf hg hh)) (combine (block cert.at1 ha hc hd he hf hg hh) (block cert.at0 hb hc hd he hf hg hh))))

  rw [cert.equal,cert.six] at hd
  exact Int.dvd_of_mul_dvd_mul_left (Int.ne_of_gt cert.pos)
    (show dlt*n ∣ dlt*1 by simpa only [Int.mul_one] using hd)


-- Signs ++++
def b0_0 : Row := ⟨267,-199,-456,331,70,16,-4⟩
def b0_1 : Row := ⟨-981,-101,656,574,-7,12,1⟩
def b0_2 : Row := ⟨-3494,207,1127,-220,28,-5,4⟩
def b0_3 : Row := ⟨-3680,327,330,221,102,8,-7⟩
def b0_4 : Row := ⟨1331,-171,80,-185,23,2,-4⟩
def b0_5 : Row := ⟨-967,-136,836,-602,-73,15,0⟩
def b0_6 : Row := ⟨6615,-918,-1032,511,-72,14,-2⟩
def b0_7 : Row := ⟨-84,364,288,-127,-73,-1,3⟩
theorem checked0 : Certified 1 b0_0 b0_1 b0_2 b0_3 b0_4 b0_5 b0_6 b0_7 := by
  constructor <;> decide +kernel
-- Signs +++-
def b1_0 : Row := ⟨23511,1629,6570,369,-22,16,-4⟩
def b1_1 : Row := ⟨50237,4307,11388,1132,-85,12,1⟩
def b1_2 : Row := ⟨37660,1379,4959,-92,36,-5,4⟩
def b1_3 : Row := ⟨36830,6171,2896,531,138,8,-7⟩
def b1_4 : Row := ⟨16551,-2647,-682,-331,47,2,-4⟩
def b1_5 : Row := ⟨-27353,-4440,1954,-746,-173,15,0⟩
def b1_6 : Row := ⟨9815,-3406,4782,497,-208,14,-2⟩
def b1_7 : Row := ⟨3790,1660,-822,-169,-115,-1,3⟩
theorem checked1 : Certified 1 b1_0 b1_1 b1_2 b1_3 b1_4 b1_5 b1_6 b1_7 := by
  constructor <;> decide +kernel
-- Signs ++-+
def b2_0 : Row := ⟨-12325,-18463,-4814,-2529,130,80,-4⟩
def b2_1 : Row := ⟨9937,-16929,-5716,-4306,15,60,1⟩
def b2_2 : Row := ⟨3724,-14465,-1297,-1608,8,-25,4⟩
def b2_3 : Row := ⟨11706,1093,-1812,-779,90,40,-7⟩
def b2_4 : Row := ⟨-11041,-13261,204,443,23,10,-4⟩
def b2_5 : Row := ⟨-2675,-7176,358,-1088,-33,75,0⟩
def b2_6 : Row := ⟨-17531,-21728,-4290,-2113,24,70,-2⟩
def b2_7 : Row := ⟨3436,5238,938,489,-51,-5,3⟩
theorem checked2 : Certified 5 b2_0 b2_1 b2_2 b2_3 b2_4 b2_5 b2_6 b2_7 := by
  constructor <;> decide +kernel
-- Signs ++--
def b3_0 : Row := ⟨16951,-17871,2276,-2491,6,80,-4⟩
def b3_1 : Row := ⟨15215,-16361,5000,-3748,-55,60,1⟩
def b3_2 : Row := ⟨9846,-12321,2471,-1480,48,-25,4⟩
def b3_3 : Row := ⟨-4296,-987,866,-469,70,40,-7⟩
def b3_4 : Row := ⟨9067,-9393,-494,297,15,10,-4⟩
def b3_5 : Row := ⟨4823,-5296,1476,-1232,-133,75,0⟩
def b3_6 : Row := ⟨21817,-17696,1556,-2127,-128,70,-2⟩
def b3_7 : Row := ⟨-4422,4990,-220,447,-69,-5,3⟩
theorem checked3 : Certified 5 b3_0 b3_1 b3_2 b3_3 b3_4 b3_5 b3_6 b3_7 := by
  constructor <;> decide +kernel
-- Signs +-++
def b4_0 : Row := ⟨5915,-3347,17806,767,50,16,-20⟩
def b4_1 : Row := ⟨22309,-4203,9302,-636,-29,12,5⟩
def b4_2 : Row := ⟨12788,163,-16559,-720,44,-5,20⟩
def b4_3 : Row := ⟨-1538,-3383,-11198,-2115,30,8,-35⟩
def b4_4 : Row := ⟨-7245,1041,-12606,1269,-1,2,-20⟩
def b4_5 : Row := ⟨33019,3764,14372,1296,-93,15,0⟩
def b4_6 : Row := ⟨-641,-2418,23238,2975,-40,14,-10⟩
def b4_7 : Row := ⟨-10142,-422,-5562,-583,-35,-1,15⟩
theorem checked4 : Certified 5 b4_0 b4_1 b4_2 b4_3 b4_4 b4_5 b4_6 b4_7 := by
  constructor <;> decide +kernel
-- Signs +-+-
def b5_0 : Row := ⟨-23437,-1775,15444,805,86,16,-20⟩
def b5_1 : Row := ⟨-8709,13,4910,-78,-11,12,5⟩
def b5_2 : Row := ⟨23766,1415,-17143,-592,12,-5,20⟩
def b5_3 : Row := ⟨1752,2333,-11464,-1805,130,8,-35⟩
def b5_4 : Row := ⟨11059,-1467,-10820,1123,39,2,-20⟩
def b5_5 : Row := ⟨-3703,-780,12818,1152,-73,15,0⟩
def b5_6 : Row := ⟨-27945,-5130,21304,2961,-64,14,-10⟩
def b5_7 : Row := ⟨3936,890,-5052,-625,-85,-1,15⟩
theorem checked5 : Certified 5 b5_0 b5_1 b5_2 b5_3 b5_4 b5_5 b5_6 b5_7 := by
  constructor <;> decide +kernel
-- Signs +--+
def b6_0 : Row := ⟨30167,-13615,19456,-1865,22,80,-20⟩
def b6_1 : Row := ⟨51787,-13371,8914,-2168,-59,60,5⟩
def b6_2 : Row := ⟨43954,-13549,-16295,-1340,32,-25,20⟩
def b6_3 : Row := ⟨7116,271,-11924,-1255,98,40,-35⟩
def b6_4 : Row := ⟨11359,-10713,-11114,1021,31,10,-20⟩
def b6_5 : Row := ⟨61355,-4084,16074,-54,-133,75,0⟩
def b6_6 : Row := ⟨5105,-14704,25116,267,-120,70,-10⟩
def b6_7 : Row := ⟨38,5768,-5252,-219,-81,-5,15⟩
theorem checked6 : Certified 25 b6_0 b6_1 b6_2 b6_3 b6_4 b6_5 b6_6 b6_7 := by
  constructor <;> decide +kernel
-- Signs +---
def b7_0 : Row := ⟨47567,-13279,17158,-1827,26,80,-20⟩
def b7_1 : Row := ⟨57021,-12995,4506,-1610,-33,60,5⟩
def b7_2 : Row := ⟨14444,-11325,-16943,-1212,32,-25,20⟩
def b7_3 : Row := ⟨8870,-1937,-12078,-945,142,40,-35⟩
def b7_4 : Row := ⟨-4057,-6877,-9264,875,39,10,-20⟩
def b7_5 : Row := ⟨33989,-2444,14520,-198,-113,75,0⟩
def b7_6 : Row := ⟨31421,-10896,23214,253,-160,70,-10⟩
def b7_7 : Row := ⟨2112,5536,-4790,-261,-107,-5,15⟩
theorem checked7 : Certified 25 b7_0 b7_1 b7_2 b7_3 b7_4 b7_5 b7_6 b7_7 := by
  constructor <;> decide +kernel
-- Signs -+++
def b8_0 : Row := ⟨48727,-1971,-5428,501,112,-80,20⟩
def b8_1 : Row := ⟨110711,-8841,-7158,-124,-453,-60,-5⟩
def b8_2 : Row := ⟨47962,-7349,-3541,-476,-268,25,-20⟩
def b8_3 : Row := ⟨72224,-7181,-4484,-31,372,-40,35⟩
def b8_4 : Row := ⟨27977,-85,70,-181,307,-10,20⟩
def b8_5 : Row := ⟨-43571,-4604,-540,-488,-347,-75,0⟩
def b8_6 : Row := ⟨40587,3228,-1588,445,40,-70,10⟩
def b8_7 : Row := ⟨-794,-1972,-230,-59,-193,5,-15⟩
theorem checked8 : Certified 25 b8_0 b8_1 b8_2 b8_3 b8_4 b8_5 b8_6 b8_7 := by
  constructor <;> decide +kernel
-- Signs -++-
def b9_0 : Row := ⟨-27609,3177,-6722,539,404,-80,20⟩
def b9_1 : Row := ⟨7213,435,-7806,434,-115,-60,-5⟩
def b9_2 : Row := ⟨-41988,-6013,-4865,-348,-292,25,-20⟩
def b9_3 : Row := ⟨5170,-5029,518,279,440,-40,35⟩
def b9_4 : Row := ⟨-2623,3,-2456,-327,267,-10,20⟩
def b9_5 : Row := ⟨-25345,-5880,-2466,-632,33,-75,0⟩
def b9_6 : Row := ⟨10171,10400,-7858,431,288,-70,10⟩
def b9_7 : Row := ⟨-9224,-2604,132,-101,-171,5,-15⟩
theorem checked9 : Certified 25 b9_0 b9_1 b9_2 b9_3 b9_4 b9_5 b9_6 b9_7 := by
  constructor <;> decide +kernel
-- Signs -+-+
def b10_0 : Row := ⟨187711,-9679,-2998,-1939,-212,-16,20⟩
def b10_1 : Row := ⟨175317,-4401,-5482,-2664,-847,-12,-5⟩
def b10_2 : Row := ⟨191124,-7269,-1557,-748,-256,5,-20⟩
def b10_3 : Row := ⟨120246,-2655,-10118,-919,328,-8,35⟩
def b10_4 : Row := ⟨92369,-9123,1554,643,371,-2,20⟩
def b10_5 : Row := ⟨-106259,2140,870,-978,-787,-15,0⟩
def b10_6 : Row := ⟨100233,-8246,5406,-931,-248,-14,10⟩
def b10_7 : Row := ⟨11062,3662,-652,445,-235,1,-15⟩
theorem checked10 : Certified 5 b10_0 b10_1 b10_2 b10_3 b10_4 b10_5 b10_6 b10_7 := by
  constructor <;> decide +kernel
-- Signs -+--
def b11_0 : Row := ⟨72383,-7375,-4228,-1901,48,-16,20⟩
def b11_1 : Row := ⟨76719,387,-6146,-2106,-501,-12,-5⟩
def b11_2 : Row := ⟨45854,-8585,-2945,-620,-248,5,-20⟩
def b11_3 : Row := ⟨59920,-1659,-5004,-609,340,-8,35⟩
def b11_4 : Row := ⟨40129,-7371,-908,497,299,-2,20⟩
def b11_5 : Row := ⟨-77181,3616,-1056,-1122,-407,-15,0⟩
def b11_6 : Row := ⟨59453,-2378,-832,-945,-16,-14,10⟩
def b11_7 : Row := ⟨-12012,1150,-338,403,-189,1,-15⟩
theorem checked11 : Certified 5 b11_0 b11_1 b11_2 b11_3 b11_4 b11_5 b11_6 b11_7 := by
  constructor <;> decide +kernel
-- Signs --++
def b12_0 : Row := ⟨152807,-5827,6338,669,-292,-80,4⟩
def b12_1 : Row := ⟨133257,-15383,1836,-1442,-891,-60,-1⟩
def b12_2 : Row := ⟨200952,-6737,-12111,-1580,-220,25,-4⟩
def b12_3 : Row := ⟨116330,-9439,-8376,-1239,268,-40,7⟩
def b12_4 : Row := ⟨99289,-1537,-9232,493,347,-10,4⟩
def b12_5 : Row := ⟨-90177,-2640,9916,838,-847,-75,0⟩
def b12_6 : Row := ⟨43259,-3380,9718,1605,-312,-70,2⟩
def b12_7 : Row := ⟨424,-430,-3304,-571,-219,5,-3⟩
theorem checked12 : Certified 5 b12_0 b12_1 b12_2 b12_3 b12_4 b12_5 b12_6 b12_7 := by
  constructor <;> decide +kernel
-- Signs --+-
def b13_0 : Row := ⟨40075,-935,-1824,707,128,-80,4⟩
def b13_1 : Row := ⟨63931,-6299,104,-884,-457,-60,-1⟩
def b13_2 : Row := ⟨67674,-5321,-11155,-1452,-284,25,-4⟩
def b13_3 : Row := ⟨66352,-7415,-5534,-929,400,-40,7⟩
def b13_4 : Row := ⟨43789,-1481,-8034,347,323,-10,4⟩
def b13_5 : Row := ⟨-56447,-4156,5294,694,-347,-75,0⟩
def b13_6 : Row := ⟨12747,3568,3188,1591,48,-70,2⟩
def b13_7 : Row := ⟨-9234,-1046,-1994,-613,-205,5,-3⟩
theorem checked13 : Certified 5 b13_0 b13_1 b13_2 b13_3 b13_4 b13_5 b13_6 b13_7 := by
  constructor <;> decide +kernel
-- Signs ---+
def b14_0 : Row := ⟨31027,-7563,512,-1543,64,-16,4⟩
def b14_1 : Row := ⟨53951,-1747,-152,-634,-505,-12,-1⟩
def b14_2 : Row := ⟨80758,-9233,-11599,-1084,-264,5,-4⟩
def b14_3 : Row := ⟨53628,-1313,-6058,-267,368,-8,7⟩
def b14_4 : Row := ⟨47697,-6775,-8060,441,315,-2,4⟩
def b14_5 : Row := ⟨-57429,1680,6514,-516,-407,-15,0⟩
def b14_6 : Row := ⟨4637,-2994,4672,145,-8,-14,2⟩
def b14_7 : Row := ⟨-7372,1672,-2338,-319,-201,1,-3⟩
theorem checked14 : Certified 1 b14_0 b14_1 b14_2 b14_3 b14_4 b14_5 b14_6 b14_7 := by
  constructor <;> decide +kernel
-- Signs ----
def b15_0 : Row := ⟨-20649,-5515,-7586,-1505,452,-16,4⟩
def b15_1 : Row := ⟨-347,2849,-1900,-76,-63,-12,-1⟩
def b15_2 : Row := ⟨-35824,-10469,-10707,-956,-296,5,-4⟩
def b15_3 : Row := ⟨-2646,-445,-3104,43,444,-8,7⟩
def b15_4 : Row := ⟨-12179,-5055,-6798,295,259,-2,4⟩
def b15_5 : Row := ⟨-3583,2916,1892,-660,93,-15,0⟩
def b15_6 : Row := ⟨6737,2650,-1826,131,336,-14,2⟩
def b15_7 : Row := ⟨-13546,-824,-1076,-361,-163,1,-3⟩
theorem checked15 : Certified 1 b15_0 b15_1 b15_2 b15_3 b15_4 b15_5 b15_6 b15_7 := by
  constructor <;> decide +kernel

#print axioms obstruction
#print axioms checked0
end EightMinors
