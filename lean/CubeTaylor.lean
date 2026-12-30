import Std
/-!
# Integer Taylor brackets used in the polynomial certificate
For 0 < x the expression under the normalized radical is (x+1)/x.
The polynomial P x k divided by (4*x)^k is its Taylor approximation.
No real or rational operations occur in the statement or proof.
-/
namespace CubeTaylor
set_option maxHeartbeats 2500000
set_option maxRecDepth 5000
set_option Elab.async false

def coeff : Nat → Int
  | 0 => 1
  | 1 => 2
  | 2 => -2
  | 3 => 4
  | 4 => -10
  | 5 => 28
  | 6 => -84
  | 7 => 264
  | 8 => -858
  | 9 => 2860
  | 10 => -9724
  | 11 => 33592
  | 12 => -117572
  | 13 => 416024
  | 14 => -1485800
  | 15 => 5348880
  | 16 => -19389690
  | 17 => 70715340
  | 18 => -259289580
  | 19 => 955277400
  | 20 => -3534526380
  | 21 => 13128240840
  | 22 => -48932534040
  | 23 => 182965127280
  | 24 => -686119227300
  | _ => 0

def P (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => 4*x*P x n + coeff (n+1)

/-- All prefixes of the coefficient list have positive sum. -/
private def test : List Int → Int → Bool
  | [], a => decide (0 < a)
  | b::bs, a => decide (0 ≤ a) && test bs (a+b)

private def ev (x : Int) : List Int → Int → Int
  | [], a => a
  | b::bs, a => ev x bs (x*a+b)

private theorem sound (x : Int) (hx : 0 < x) (L : List Int) (a b : Int)
    (hab : a ≤ b) (hw : test L a) : 0 < ev x L b := by
  induction L generalizing a b with
  | nil =>
    simp [test] at hw
    simp [ev]
    omega
  | cons u L ih =>
    simp only [test,Bool.and_eq_true,decide_eq_true_eq] at hw
    rw [ev]
    have h := Int.mul_le_mul_of_nonneg_right (show 1 ≤ x by omega) (show 0 ≤ b by omega)
    rw [Int.one_mul] at h
    exact ih (a+u) _ (by omega) hw.2

def Bracket (x : Int) (n : Nat) : Prop :=
  0 < P x n ∧
  0 < (-1 : Int)^n * ((x+1)*((4*x)^n)^2 - x*(P x n)^2)

private theorem k0 (x : Int) (hx : 0 < x) : Bracket x 0 := by
  constructor
  · rw [show P x 0 = ev x [1] 0 by
      simp only [ev, P] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^0 * ((x+1)*((4*x)^0)^2 - x*(P x 0)^2) = ev x [1] 0 by
      simp only [ev, P] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k1 (x : Int) (hx : 0 < x) : Bracket x 1 := by
  constructor
  · rw [show P x 1 = ev x [4, 2] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^1 * ((x+1)*((4*x)^1)^2 - x*(P x 1)^2) = ev x [4, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k2 (x : Int) (hx : 0 < x) : Bracket x 2 := by
  constructor
  · rw [show P x 2 = ev x [16, 8, -2] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^2 * ((x+1)*((4*x)^2)^2 - x*(P x 2)^2) = ev x [32, -4, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k3 (x : Int) (hx : 0 < x) : Bracket x 3 := by
  constructor
  · rw [show P x 3 = ev x [64, 32, -8, 4] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^3 * ((x+1)*((4*x)^3)^2 - x*(P x 3)^2) = ev x [320, -64, 16, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k4 (x : Int) (hx : 0 < x) : Bracket x 4 := by
  constructor
  · rw [show P x 4 = ev x [256, 128, -32, 16, -10] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^4 * ((x+1)*((4*x)^4)^2 - x*(P x 4)^2) = ev x [3584, -896, 320, -100, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k5 (x : Int) (hx : 0 < x) : Bracket x 5 := by
  constructor
  · rw [show P x 5 = ev x [1024, 512, -128, 64, -40, 28] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^5 * ((x+1)*((4*x)^5)^2 - x*(P x 5)^2) = ev x [43008, -12288, 5184, -2240, 784, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k6 (x : Int) (hx : 0 < x) : Bracket x 6 := by
  constructor
  · rw [show P x 6 = ev x [4096, 2048, -512, 256, -160, 112, -84] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^6 * ((x+1)*((4*x)^6)^2 - x*(P x 6)^2) = ev x [540672, -168960, 78848, -39424, 18816, -7056, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k7 (x : Int) (hx : 0 < x) : Bracket x 7 := by
  constructor
  · rw [show P x 7 = ev x [16384, 8192, -2048, 1024, -640, 448, -336, 264] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^7 * ((x+1)*((4*x)^7)^2 - x*(P x 7)^2) = ev x [7028736, -2342912, 1171456, -638976, 349440, -177408, 69696, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k8 (x : Int) (hx : 0 < x) : Bracket x 8 := by
  constructor
  · rw [show P x 8 = ev x [65536, 32768, -8192, 4096, -2560, 1792, -1344, 1056, -858] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^8 * ((x+1)*((4*x)^8)^2 - x*(P x 8)^2) = ev x [93716480, -32800768, 17252352, -9984000, 5913600, -3421440, 1812096, -736164, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k9 (x : Int) (hx : 0 < x) : Bracket x 9 := by
  constructor
  · rw [show P x 9 = ev x [262144, 131072, -32768, 16384, -10240, 7168, -5376, 4224, -3432, 2860] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^9 * ((x+1)*((4*x)^9)^2 - x*(P x 9)^2) = ev x [1274544128, -463470592, 253460480, -153190400, 95744000, -59744256, 35939904, -19631040, 8179600, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k10 (x : Int) (hx : 0 < x) : Bracket x 10 := by
  constructor
  · rw [show P x 10 = ev x [1048576, 524288, -131072, 65536, -40960, 28672, -21504, 16896, -13728, 11440, -9724] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^10 * ((x+1)*((4*x)^10)^2 - x*(P x 10)^2) = ev x [17611882496, -6604455936, 3725590528, -2328494080, 1513521152, -993248256, 642690048, -397855744, 222485120, -94556176, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k11 (x : Int) (hx : 0 < x) : Bracket x 11 := by
  constructor
  · rw [show P x 11 = ev x [4194304, 2097152, -524288, 262144, -163840, 114688, -86016, 67584, -54912, 45760, -38896, 33592] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^11 * ((x+1)*((4*x)^11)^2 - x*(P x 11)^2) = ev x [246566354944, -94833213440, 54867787776, -35223764992, 23597170688, -16061939712, 10906255360, -7248969728, 4587238656, -2613188864, 1128422464, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k12 (x : Int) (hx : 0 < x) : Bracket x 12 := by
  constructor
  · rw [show P x 12 = ev x [16777216, 8388608, -2097152, 1048576, -655360, 458752, -344064, 270336, -219648, 183040, -155584, 134368, -117572] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^12 * ((x+1)*((4*x)^12)^2 - x*(P x 12)^2) = ev x [3489862254592, -1371017314304, 810146594816, -531658702848, 364863815680, -255404670976, 179551404032, -125044727808, 84851779584, -54639403520, 31595828992, -13823175184, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k13 (x : Int) (hx : 0 < x) : Bracket x 13 := by
  constructor
  · rw [show P x 13 = ev x [67108864, 33554432, -8388608, 4194304, -2621440, 1835008, -1376256, 1081344, -878592, 732160, -622336, 537472, -470288, 416024] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^13 * ((x+1)*((4*x)^13)^2 - x*(P x 13)^2) = ev x [49855175065600, -19942070026240, 11996401500160, -8018984960000, 5613289472000, -4017933516800, 2900445757440, -2088659189760, 1483422720000, -1023346688000, 668373305600, -391302189824, 173075968576, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k14 (x : Int) (hx : 0 < x) : Bracket x 14 := by
  constructor
  · rw [show P x 14 = ev x [268435456, 134217728, -33554432, 16777216, -10485760, 7340032, -5505024, 4325376, -3514368, 2928640, -2489344, 2149888, -1881152, 1664096, -1485800] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^14 * ((x+1)*((4*x)^14)^2 - x*(P x 14)^2) = ev x [717914520944640, -291652774133760, 178158934425600, -120972115968000, 86098575360000, -62765861437440, 46271834357760, -34178059468800, 25076293632000, -18091307520000, 12649442217984, -8359246780416, 4945027673600, -2207601640000, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k15 (x : Int) (hx : 0 < x) : Bracket x 15 := by
  constructor
  · rw [show P x 15 = ev x [1073741824, 536870912, -134217728, 67108864, -41943040, 29360128, -22020096, 17301504, -14057472, 11714560, -9957376, 8599552, -7524608, 6656384, -5943200, 5348880] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^15 * ((x+1)*((4*x)^15)^2 - x*(P x 15)^2) = ev x [10409760553697280, -4286371992698880, 2653468376432640, -1826273781350400, 1318341385912320, -975915051909120, 731936288931840, -551604159774720, 414780471705600, -308912694165504, 225743891890176, -159616893255680, 106530024739840, -63578927232000, 28610517254400, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k16 (x : Int) (hx : 0 < x) : Bracket x 16 := by
  constructor
  · rw [show P x 16 = ev x [4294967296, 2147483648, -536870912, 268435456, -167772160, 117440512, -88080384, 69206016, -56229888, 46858240, -39829504, 34398208, -30098432, 26625536, -23772800, 21395520, -19389690] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^16 * ((x+1)*((4*x)^16)^2 - x*(P x 16)^2) = ev x [151860036312760320, -63275015130316800, 39630141055303680, -27599562520657920, 20168911072788480, -15126683304591360, 11509432949145600, -8817047741399040, 6759736601739264, -5156465741070336, 3887811471441920, -2871678927769600, 2049784613959680, -1379662720934400, 829705000377600, -375960078296100, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k17 (x : Int) (hx : 0 < x) : Bracket x 17 := by
  constructor
  · rw [show P x 17 = ev x [17179869184, 8589934592, -2147483648, 1073741824, -671088640, 469762048, -352321536, 276824064, -224919552, 187432960, -159318016, 137592832, -120393728, 106502144, -95091200, 85582080, -77558760, 70715340] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^17 * ((x+1)*((4*x)^17)^2 - x*(P x 17)^2) = ev x [2227280532587151360, -937802329510379520, 593453036643287040, -417615099860090880, 308465698760294400, -233980001601454080, 180224179474268160, -139966310812483584, 109012222844338176, -84737438882201600, 65406710637199360, -49823920642129920, 37137274182328320, -26724093084057600, 18119293022952000, -10969188166756800, 5000659311315600, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k18 (x : Int) (hx : 0 < x) : Bracket x 18 := by
  constructor
  · rw [show P x 18 = ev x [68719476736, 34359738368, -8589934592, 4294967296, -2684354560, 1879048192, -1409286144, 1107296256, -899678208, 749731840, -637272064, 550371328, -481574912, 426008576, -380364800, 342328320, -310235040, 282861360, -259289580] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^18 * ((x+1)*((4*x)^18)^2 - x*(P x 18)^2) = ev x [32823081532863283200, -13949809651466895360, 8909122130348605440, -6327501513031680000, 4718115258630144000, -3614413296343449600, 2813681735307362304, -2210749934884356096, 1744594329927680000, -1376983381835776000, 1082593831236403200, -843931100259287040, 648504658839797760, -487157946844800000, 353031343297920000, -240891975426816000, 146686006465257600, -67231086296576400, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k19 (x : Int) (hx : 0 < x) : Bracket x 19 := by
  constructor
  · rw [show P x 19 = ev x [274877906944, 137438953472, -34359738368, 17179869184, -10737418240, 7516192768, -5637144576, 4429185024, -3598712832, 2998927360, -2549088256, 2201485312, -1926299648, 1704034304, -1521459200, 1369313280, -1240940160, 1131445440, -1037158320, 955277400] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^19 * ((x+1)*((4*x)^19)^2 - x*(P x 19)^2) = ev x [485781606686376591360, -208192117151304253440, 134063105741370163200, -96004270096121856000, 72190710912122880000, -55788981392888561664, 43834199665841012736, -34789047353842073600, 27761349171871744000, -22191674102906880000, 17708955934119690240, -14056375580161474560, 11050178068388659200, -8555332670330880000, 6470419666636800000, -4717860282644889600, 3237385897075334400, -1981547806635936000, 912554910950760000, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k20 (x : Int) (hx : 0 < x) : Bracket x 20 := by
  constructor
  · rw [show P x 20 = ev x [1099511627776, 549755813888, -137438953472, 68719476736, -42949672960, 30064771072, -22548578304, 17716740096, -14394851328, 11995709440, -10196353024, 8805941248, -7705198592, 6816137216, -6085836800, 5477253120, -4963760640, 4525781760, -4148633280, 3821109600, -3534526380] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^20 * ((x+1)*((4*x)^20)^2 - x*(P x 20)^2) = ev x [7217326727911880785920, -3116572905234675793920, 2021849928224326287360, -1458664878772951449600, 1105153155211506745344, -860744284347423522816, 681865328135304642560, -545939550259935969280, 439865088571500134400, -355421852432156590080, 287151672566155837440, -231271304467344261120, 185068956324597596160, -146547816094138368000, 114204755807472844800, -86887260205376716800, 63697754947860633600, -43927786113424012800, 27011625364142496000, -12492876730915904400, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k21 (x : Int) (hx : 0 < x) : Bracket x 21 := by
  constructor
  · rw [show P x 21 = ev x [4398046511104, 2199023255552, -549755813888, 274877906944, -171798691840, 120259084288, -90194313216, 70866960384, -57579405312, 47982837760, -40785412096, 35223764992, -30820794368, 27264548864, -24343347200, 21909012480, -19855042560, 18103127040, -16594533120, 15284438400, -14138105520, 13128240840] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^21 * ((x+1)*((4*x)^21)^2 - x*(P x 21)^2) = ev x [107603780307049858990080, -46784252307412982169600, 30555964788279103979520, -22193279688329033416704, 16929488993020224208896, -13278030582760960163840, 10595749851198757273600, -8549674017863824834560, 6946610139514357678080, -5665308186568367800320, 4625193011690581524480, -3770348923880000716800, 3060636185267294699520, -2466446742706244812800, 1965449748094038835200, -1540487640398030438400, 1178169001291256832000, -867900060679713177600, 601201604533342982400, -371216908575786873600, 172350707553043905600, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k22 (x : Int) (hx : 0 < x) : Bracket x 22 := by
  constructor
  · rw [show P x 22 = ev x [17592186044416, 8796093022208, -2199023255552, 1099511627776, -687194767360, 481036337152, -360777252864, 283467841536, -230317621248, 191931351040, -163141648384, 140895059968, -123283177472, 109058195456, -97373388800, 87636049920, -79420170240, 72412508160, -66378132480, 61137753600, -56552422080, 52512963360, -48932534040] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^22 * ((x+1)*((4*x)^22)^2 - x*(P x 22)^2) = ev x [1609378279375006586634240, -704102997226565381652480, 462696255320314393657344, -338124186580229749211136, 259525143208509675929600, -204839488032430851358720, 164536383896232489123840, -133685811915688897413120, 109428305721309863608320, -89968956712832886374400, 74114287417984014090240, -61035295520692717486080, 50136135606283303649280, -40976649293596930867200, 33224310238051565568000, -26623164388122899251200, 20973056011797366374400, -16115326126711946956800, 11922720955534855065600, -8292117957796797696000, 5139184734308945548800, -2394392887575758721600, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k23 (x : Int) (hx : 0 < x) : Bracket x 23 := by
  constructor
  · rw [show P x 23 = ev x [70368744177664, 35184372088832, -8796093022208, 4398046511104, -2748779069440, 1924145348608, -1443109011456, 1133871366144, -921270484992, 767725404160, -652566593536, 563580239872, -493132709888, 436232781824, -389493555200, 350544199680, -317680680960, 289650032640, -265512529920, 244551014400, -226209688320, 210051853440, -195730136160, 182965127280] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^23 * ((x+1)*((4*x)^23)^2 - x*(P x 23)^2) = ev x [24140674190625098799513600, -10621896643875043471785984, 7019365264658682574012416, -5158263715945533931520000, 3981534805745459003392000, -3160659390259643862220800, 2553890828302391244226560, -2087973634632695037296640, 1720437259981773864960000, -1424622458377724755968000, 1182795788972430301593600, -982630347761711327477760, 815257161597824154992640, -674116439612640460800000, 554245358433400258560000, -451817868641244807168000, 363836928204658660147200, -287922602951052897484800, 222162502277046988800000, -165003924579818987520000, 115174614401311151232000, -71623578550092260889600, 33476237800586600198400, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

private theorem k24 (x : Int) (hx : 0 < x) : Bracket x 24 := by
  constructor
  · rw [show P x 24 = ev x [281474976710656, 140737488355328, -35184372088832, 17592186044416, -10995116277760, 7696581394432, -5772436045824, 4535485464576, -3685081939968, 3070901616640, -2610266374144, 2254320959488, -1972530839552, 1744931127296, -1557974220800, 1402176798720, -1270722723840, 1158600130560, -1062050119680, 978204057600, -904838753280, 840207413760, -782920544640, 731860509120, -686119227300] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)
  · rw [show (-1 : Int)^24 * ((x+1)*((4*x)^24)^2 - x*(P x 24)^2) = ev x [363075739827001485944684544, -160591192615789118783225856, 106672893645753641703833600, -78792478261068030803968000, 61132095202552782520320000, -48783411971637120451215360, 39631345718893653880995840, -32583807306084440132812800, 27007968622690311340032000, -22506640518908592783360000, 18815551473807583566888960, -15750897256482863516221440, 13180324627306346289561600, -11005837871991635312640000, 9153206821611424972800000, -7565125438061842740019200, 6196637299875858992332800, -5011986051370180067328000, 3982392017561577185280000, -3084448362884116300800000, 2298942179802961349529600, -1609973483060769516518400, 1004287134017598005952000, -470759594070749065290000, 0] 0 by
      simp only [ev, P, coeff] <;> grind -lia -linarith -mbtc]
    exact sound x hx _ 0 0 (by decide) (by decide +kernel)

theorem brackets (x : Int) (hx : 0 < x) (n : Nat) (hn : n ≤ 24) : Bracket x n := by
  have h : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 ∨ n=20 ∨ n=21 ∨ n=22 ∨ n=23 ∨ n=24 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst n
  · exact k0 x hx
  · exact k1 x hx
  · exact k2 x hx
  · exact k3 x hx
  · exact k4 x hx
  · exact k5 x hx
  · exact k6 x hx
  · exact k7 x hx
  · exact k8 x hx
  · exact k9 x hx
  · exact k10 x hx
  · exact k11 x hx
  · exact k12 x hx
  · exact k13 x hx
  · exact k14 x hx
  · exact k15 x hx
  · exact k16 x hx
  · exact k17 x hx
  · exact k18 x hx
  · exact k19 x hx
  · exact k20 x hx
  · exact k21 x hx
  · exact k22 x hx
  · exact k23 x hx
  · exact k24 x hx

#print axioms brackets
end CubeTaylor
