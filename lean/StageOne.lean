import Std
set_option Elab.async false

/-! ## CubeHOneWidePoly -/

namespace CubeWidePoly
set_option maxHeartbeats 8000000
set_option maxRecDepth 6000
variable {M P R m p r : Int}

def U (m p r : Int) := 4*m*p*p*r+2*(p+1)*(r+p)
def W (m p r : Int) := ((8*m+7)*p*r+(8*m+8)*p^2)+((4*m-1)*p-4*m)*8*r*(m*p+1)
def F (m p r : Int) := (W m p r)^2*U m p r*p-
  256*m^2*r*(m*p+1)*(p-1)^2*(U m p r-(p-1)*(p*r))^2
def G (m p : Int) := 4*m^2*(p-1)^2*(4*m*p-(p-1))^2-((4*m-1)*p-4*m)^2*(m*p+1)*(4*m*p)

private theorem upper (hR : 0 < R) (hP : 0 < P) (hM : 0 < M) :
    0 < F (M+1) (P+20*(M+1)) (R+(P+20*(M+1))) := by
  have e : F (M+1) (P+20*(M+1)) (R+(P+20*(M+1))) = ((((((((((((256*M+704)*M+640)*M+192)*P+((((28672*M+105984)*M+146368)*M+89508)*M+20452))*P+(((((1331200*M+6173696)*M+11425536)*M+10548624)*M+4859296)*M+893714))*P+((((((32768000*M+182599680)*M+423104512)*M+521817472)*M+361292160)*M+133159680)*M+20412162))*P+(((((((450560000*M+2928230400)*M+8138424320)*M+12538058240)*M+11562704896)*M+6382316096)*M+1952091512)*M+255175992))*P+((((((((3276800000*M+24297472000)*M+78622310400)*M+144977331200)*M+166583690240)*M+122096992256)*M+55724011872)*M+14471110336)*M+1636093280))*P+(((((((((9830400000*M+81756160000)*M+301244416000)*M+645220864000)*M+884888166400)*M+805381982720)*M+486100434560)*M+187432766336)*M+41841279872)*M+4112923776))*R+((((((((((2304*M+6336)*M+5760)*M+1728)*P+((((316416*M+1180416)*M+1647104)*M+1018444)*M+235340))*P+(((((18616320*M+87704576)*M+165170176)*M+155418272)*M+73063200)*M+13726824))*P+((((((608256000*M+3462041600)*M+8211755008)*M+10390022720)*M+7396161344)*M+2808600256)*M+444492200))*P+(((((((11919360000*M+79529984000)*M+227540336640)*M+361876618240)*M+345527041024)*M+198081496064)*M+63131040384)*M+8629679744))*P+((((((((140083200000*M+1072046080000)*M+3591844659200)*M+6881860326400)*M+8247456855040)*M+6331162306560)*M+3040317161216)*M+835084186112)*M+100451023616))*P+(((((((((914227200000*M+7892992000000)*M+30309318656000)*M+67948561408000)*M+98010955980800)*M+94335687833600)*M+60590732707840)*M+25043304780800)*M+6044411924480)*M+649100446720))*P+((((((((((2555904000000*M+24572723200000)*M+106393108480000)*M+273206302720000)*M+460807370752000)*M+533450598400000)*M+429268709222400)*M+237109478707200)*M+86039278387200)*M+18521470054400)*M+1796202240000)))*R+(((((((((((3840*M+10560)*M+9600)*M+2880)*P+((((608256*M+2273536)*M+3179712)*M+1971372)*M+456940))*P+(((((42147840*M+199179264)*M+376440064)*M+355649040)*M+167958336)*M+31717978))*P+((((((1668710400*M+9534689280)*M+22714373120)*M+28879886528)*M+20669965760)*M+7896586224)*M+1258112794))*P+(((((((41287680000*M+276711424000)*M+795596288000)*M+1272199532800)*M+1222010183680)*M+705166490464)*M+226373906856)*M+31190611272))*P+((((((((653721600000*M+5027389440000)*M+16934553600000)*M+32636675712000)*M+39363595494400)*M+30428486435328)*M+14723312878144)*M+4077538187904)*M+494906202688))*P+(((((((((6468403200000*M+56138956800000)*M+216809267200000)*M+489070128640000)*M+710194911232000)*M+688538985326080)*M+445720759614720)*M+185791885599488)*M+45254804539136)*M+4908189420288))*P+((((((((((36569088000000*M+353537228800000)*M+1539931340800000)*M+3980048230400000)*M+6759926056960000)*M+7884419583897600)*M+6395883583808000)*M+3563489996728320)*M+1305140044712960)*M+283771791144960)*M+27816716689920))*P+(((((((((((90439680000000*M+963772416000000)*M+4674043904000000)*M+13618120089600000)*M+26487131340800000)*M+36113175880704000)*M+35222006699264000)*M+24576004882483200)*M+12023053024972800)*M+3927958434099200)*M+771332986316800)*M+68975932467200)))*R+((((((((((((1792*M+4928)*M+4480)*M+1344)*P+((((320512*M+1199104)*M+1678976)*M+1042436)*M+242052))*P+(((((25477120*M+120571904)*M+228271104)*M+216109440)*M+102309824)*M+19376900))*P+((((((1181286400*M+6761717760)*M+16141901824)*M+20572879360)*M+14765420544)*M+5658968240)*M+904956788))*P+(((((((35209216000*M+236452249600)*M+681415393280)*M+1092476129280)*M+1052491615232)*M+609383552576)*M+196368817504)*M+27173110560))*P+((((((((699596800000*M+5392056320000)*M+18207842304000)*M+35187597568000)*M+42571164723200)*M+33021039528704)*M+16038944685760)*M+4460875822208)*M+544020725952))*P+(((((((((9266790400000*M+80614195200000)*M+312139939840000)*M+706130309120000)*M+1028634707968000)*M+1000739979832320)*M+650305689605120)*M+272215358137344)*M+66614750788608)*M+7262036312064))*P+((((((((((78905344000000*M+764693708800000)*M+3339773542400000)*M+8657204838400000)*M+14751070044160000)*M+17265192031129600)*M+14059216270003200)*M+7865864422871040)*M+2894040753489920)*M+632377958891520)*M+62327006039040))*P+(((((((((((391905280000000*M+4186898432000000)*M+20361235660800000)*M+59501182976000000)*M+116105016934400000)*M+158857467312128000)*M+155528169544704000)*M+108967387361484800)*M+53547499326259200)*M+17578936618188800)*M+3470131412787200)*M+312085459148800))*P+((((((((((((865075200000000*M+10100408320000000)*M+54126575616000000)*M+176049770496000000)*M+387109926502400000)*M+606281880739840000)*M+693554231592960000)*M+583938665418752000)*M+359163548661760000)*M+157399754014720000)*M+46656033372160000)*M+8399541227520000)*M+694629271552000))) := by
    unfold F W U; grind -lia -linarith -mbtc
  rw [e]
  exact (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hR) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)))) hR) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)))) hR) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))))

private theorem lower (hP : 0 < P) (hM : 0 < M) :
    0 < G (M+1) (P+20*(M+1)) := by
  have e : G (M+1) (P+20*(M+1)) = (((((16*M+28)*M+12)*P+(((992*M+2728)*M+2480)*M+744))*P+((((20480*M+76768)*M+107408)*M+66432)*M+15312))*P+(((((140800*M+668160)*M+1264320)*M+1192004)*M+559688)*M+104644)) := by
    unfold G; grind -lia -linarith -mbtc
  rw [e]
  exact (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide))) hP) (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (Int.add_pos (Int.mul_pos (by decide) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)) hM) (by decide)))

theorem positive (hm : 1 < m) (hp : 20*m < p) (hr : p < r) :
    0 < F m p r ∧ 0 < G m p := by
  have hi := upper (show 0 < r-p by omega) (show 0 < p-20*m by omega) (show 0 < m-1 by omega)
  have lo := lower (show 0 < p-20*m by omega) (show 0 < m-1 by omega)
  rw [show m-1+1=m by omega,show p-20*m+20*m=p by omega,show r-p+p=r by omega] at hi
  rw [show m-1+1=m by omega,show p-20*m+20*m=p by omega] at lo
  exact ⟨hi,lo⟩
#print axioms positive
end CubeWidePoly

/-! ## CubeHOneNSPoly -/

/-! Integer polynomial positivity certificates. Each equality is checked by
the ring solver and all remaining terms are manifestly positive. -/
namespace CubeNSPoly
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
local macro "allposit" : tactic => `(tactic| (repeat' first | assumption | apply Int.add_pos | apply Int.mul_pos | apply Int.pow_pos | decide))
variable {M P U V m p u v : Int}

def scale (m p v : Int) := 4*m*p*v
def center (m p u v : Int) := (16*m^2-2)*p*v-(4*m+1)*p*u
def pt (m p u v d : Int) := (4*m-1)*p*scale m p v-center m p u v-4*m*d*v
def xa (m p u v j : Int) := 4*m*p*p*v+2*(p+j)*u
def expr (m p u v j d : Int) := pt m p u v d ^ 2*(m*p+1)*xa m p u v j*(p*v) -
  4*m^2*(scale m p v)^2*(p-1)^2*(xa m p u v j-(p-1)*(p*v))^2

private theorem negExpr (hU : 0 < U) (hV : 0 < V) (hM : 0 < M) (hP : 0 < P) :
    0 < -(expr (M+2) (P+30) U (U+V) 0 (1)) := by
  have e : -(expr (M+2) (P+30) U (U+V) 0 (1)) = (((((((((((((((512*P+91648)*P+6835200)*P+271872000)*P+6082560000)*P+72576000000)*P+360806400000)*M+((((((4672*P+836992)*P+62476032)*P+2487075840)*P+55689292800)*P+665024256000)*P+3308843520000))*M+((((((16672*P+2989568)*P+223357760)*P+8899698848)*P+199459552320)*P+2384051529600)*P+11872646496000))*M+((((((28940*P+5194848)*P+388523232)*P+15496753792)*P+347670348448)*P+4159812324480)*P+20737136995200))*M+((((((24240*P+4356474)*P+326215884)*P+13027236160)*P+292617460672)*P+3505297780320)*P+17495087284800))*M+((((((7728*P+1390964)*P+104310790)*P+4171736336)*P+93843084112)*P+1125800459520)*P+5627092456800))*U+((((((((((((2560*P+458240)*P+34176000)*P+1359360000)*P+30412800000)*P+362880000000)*P+1804032000000)*M+((((((24320*P+4355968)*P+325072128)*P+12937743360)*P+289630771200)*P+3457914624000)*P+17201134080000))*M+((((((91264*P+16356992)*P+1221462016)*P+48645072800)*P+1089691905600)*P+13018189104000)*P+64799140320000))*M+((((((168968*P+30304720)*P+2264577792)*P+90249568448)*P+2023054283424)*P+24185242131840)*P+120465769449600))*M+((((((154144*P+27666718)*P+2068989892)*P+82516072240)*P+1851065344416)*P+22145421252960)*P+110386236974400))*M+((((((55328*P+9938684)*P+743842654)*P+29690074288)*P+666565833936)*P+7980908290560)*P+39813363410400))*V))*U+(((((((((((((4608*P+824832)*P+61516800)*P+2446848000)*P+54743040000)*P+653184000000)*P+3247257600000)*M+((((((44864*P+8034176)*P+599458048)*P+23853941760)*P+533911219200)*P+6373257984000)*P+31697671680000))*M+((((((173216*P+31033248)*P+2316537856)*P+92221949472)*P+2065073590080)*P+24661478678400)*P+122708564064000))*M+((((((331548*P+59427824)*P+4438180832)*P+176767196416)*P+3960075464544)*P+47313638605440)*P+235526700585600))*M+((((((314608*P+56419324)*P+4215572360)*P+167983072592)*P+3765116068896)*P+45006067215360)*P+224147244038400))*M+((((((118384*P+21241144)*P+1587933040)*P+63309019296)*P+1419716600256)*P+16979166236160)*P+84605668646400))*V)*V))*U+((((((((((((((3584*P+641536)*P+47846400)*P+1903104000)*P+42577920000)*P+508032000000)*P+2525644800000)*M+((((((35456*P+6348416)*P+473603840)*P+18842956800)*P+421687296000)*P+5032869120000)*P+25027315200000))*M+((((((139328*P+24953824)*P+1862125504)*P+74107763936)*P+1658918312640)*P+19804725763200)*P+98511070752000))*M+((((((271952*P+48721088)*P+3636752448)*P+144774578496)*P+3241725805408)*P+38711645969280)*P+192609721123200))*M+((((((263744*P+47264840)*P+3529106224)*P+140530940384)*P+3147628224832)*P+37598899845120)*P+187127177932800))*M+((((((101696*P+18230416)*P+1361630040)*P+54237696512)*P+1215196389952)*P+14520139134720)*P+72287621308800))*V)*V)*V))*U+(((((((((((((((1024*P+183296)*P+13670400)*P+543744000)*P+12165120000)*P+145152000000)*P+721612800000)*M+((((((10240*P+1833216)*P+136741888)*P+5439682560)*P+121717555200)*P+1452501504000)*P+7221934080000))*M+((((((40704*P+7288000)*P+543691904)*P+21631188416)*P+484077075840)*P+5777384659200)*P+28729000512000))*M+((((((80432*P+14403136)*P+1074626176)*P+42760196736)*P+957034275840)*P+11423437171200)*P+56811652992000))*M+((((((79040*P+14155760)*P+1056307872)*P+42036703872)*P+940960039680)*P+11232956102400)*P+55871083584000))*M+((((((30912*P+5536992)*P+413228864)*P+16447015168)*P+368202539520)*P+4396080729600)*P+21868223616000))*V)*V)*V)*V)) := by
    unfold expr pt xa center scale; grind -lia -linarith -mbtc
  rw [e]
  allposit

private theorem posExpr (hU : 0 < U) (hV : 0 < V) (hM : 0 < M) (hP : 0 < P) :
    0 < (expr (M+2) (P+30) U (U+V) 1 (-2)) := by
  have e : (expr (M+2) (P+30) U (U+V) 1 (-2)) = (((((((((((((((512*P+92160)*P+6911488)*P+276418560)*P+6218035200)*P+74594304000)*P+372833280000)*M+((((((5184*P+934400)*P+70170304)*P+2810196224)*P+63300418304)*P+760395325440)*P+3805619097600))*M+((((((21248*P+3834592)*P+288316576)*P+11560579328)*P+260719266688)*P+3135642823680)*P+15711953587200))*M+((((((43956*P+7941328)*P+597743776)*P+23993536448)*P+541695041728)*P+6521888302208)*P+32714483447040))*M+((((((45776*P+8278214)*P+623707798)*P+25060044528)*P+566321266640)*P+6824972057312)*P+34267803819360))*M+((((((19152*P+3466572)*P+261415870)*P+10512834402)*P+237787032228)*P+2868228008792)*P+14414077012560))*U+((((((((((((2048*P+368128)*P+27569664)*P+1101127680)*P+24736665600)*P+296358912000)*P+1479306240000)*M+((((((20224*P+3640320)*P+273005824)*P+10918778112)*P+245623379968)*P+2946694087680)*P+14728552243200))*M+((((((80864*P+14574432)*P+1094419296)*P+43826982528)*P+987163263872)*P+11857748574720)*P+59343259852800))*M+((((((163384*P+29482320)*P+2216488880)*P+88865133728)*P+2003932864960)*P+24098901072384)*P+120743511563520))*M+((((((166496*P+30076130)*P+2263542310)*P+90847735376)*P+2050796382448)*P+24688257213216)*P+123824931245280))*M+((((((68320*P+12353412)*P+930619574)*P+37386437114)*P+844766866324)*P+10179283165176)*P+51102894001680))*V))*U+(((((((((((((3072*P+551424)*P+41240064)*P+1644871680)*P+36901785600)*P+441510912000)*P+2200919040000)*M+((((((29632*P+5326080)*P+398859904)*P+15929747712)*P+357846612224)*P+4287069143040)*P+21398805273600))*M+((((((115648*P+20814016)*P+1560757440)*P+62414664448)*P+1403890741120)*P+16840367577600)*P+84164970816000))*M+((((((228132*P+41110080)*P+3086508432)*P+123581563680)*P+2783112985856)*P+33425289471744)*P+167254102321920))*M+((((((227216*P+40992836)*P+3081266408)*P+123513080224)*P+2784729917216)*P+33482357493696)*P+167726625684480))*M+((((((91280*P+16485768)*P+1240482224)*P+49777155552)*P+1123445339264)*P+13521744158976)*P+67805160295680))*V)*V))*U+((((((((((((((2048*P+367104)*P+27417088)*P+1092034560)*P+24465715200)*P+292322304000)*P+1455252480000)*M+((((((19328*P+3468800)*P+259383552)*P+10343945984)*P+232024757760)*P+2775637324800)*P+13834430208000))*M+((((((73696*P+13243072)*P+991518464)*P+39590406784)*P+889159944576)*P+10649927669760)*P+53147172902400))*M+((((((141936*P+25538304)*P+1914493888)*P+76539971136)*P+1721150084864)*P+20640560528768)*P+103130354077440))*M+((((((138048*P+24869688)*P+1866668984)*P+74719011008)*P+1682231033088)*P+20197944536192)*P+101038252882560))*M+((((((54208*P+9777264)*P+734720120)*P+29443362888)*P+663648089488)*P+7977185732192)*P+39949675402560))*V)*V)*V))*U+(((((((((((((((512*P+91648)*P+6835200)*P+271872000)*P+6082560000)*P+72576000000)*P+360806400000)*M+((((((4736*P+848640)*P+63359168)*P+2522780160)*P+56501107200)*P+674866944000)*P+3358558080000))*M+((((((17664*P+3168896)*P+236863744)*P+9442145536)*P+211713200640)*P+2531665843200)*P+12613508352000))*M+((((((33232*P+5969216)*P+446730560)*P+17830004736)*P+400274922240)*P+4792283827200)*P+23905279872000))*M+((((((31552*P+5674768)*P+425237088)*P+16993621632)*P+381976231680)*P+4578872198400)*P+22868754624000))*M+((((((12096*P+2178336)*P+163441600)*P+6539810048)*P+147182584320)*P+1766496729600)*P+8833332096000))*V)*V)*V)*V)) := by
    unfold expr pt xa center scale; grind -lia -linarith -mbtc
  rw [e]
  allposit

def D (m u v : Int) := (16*m^2-2)*v-(4*m+1)*u
def gLo (m p u v : Int) := (m*p+1)*(D m u v*p-8*m*v)^2-m*p^2*(p*(D m u v)^2-144*m^3*v^2)
def gHi (m p u v : Int) := m*p^2*(p*(D m u v)^2+656*m^3*v^2)-(m*p+1)*(D m u v*p+4*m*v)^2

private theorem gl (hU : 0 < U) (hV : 0 < V) (hM : 0 < M) (hP : 0 < P) :
    0 < gLo (M+2) (P+30) U (U+V) := by
  have e : gLo (M+2) (P+30) U (U+V) = ((((((((144*P+8640)*P+129600)*M+((1088*P+65088)*P+973440))*M+((3040*P+181312)*P+2703424))*M+((3736*P+222160)*P+3302656))*M+((1721*P+102076)*P+1513636))*U+(((((((288*P+17280)*P+259200)*M+((2240*P+134016)*P+2004480))*M+((6448*P+384640)*P+5736128))*M+((8144*P+484368)*P+7201952))*M+((3820*P+226544)*P+3358832))*V))*U+((((((((144*P+8640)*P+129600)*M+((1152*P+68928)*P+1031040))*M+((3424*P+204288)*P+3047104))*M+((4480*P+266528)*P+3964096))*M+((2180*P+129328)*P+1918096))*V)*V)) := by
    unfold gLo D; grind -lia -linarith -mbtc
  rw [e]
  allposit

private theorem gh (hU : 0 < U) (hV : 0 < V) (hM : 0 < M) (hP : 0 < P) :
    0 < gHi (M+2) (P+30) U (U+V) := by
  have e : gHi (M+2) (P+30) U (U+V) = ((((((((272*P+16320)*P+244800)*M+((2336*P+140016)*P+2098080))*M+((7592*P+454688)*P+6807824))*M+((11016*P+659384)*P+9867056))*M+((5991*P+358484)*P+5362556))*U+(((((((544*P+32640)*P+489600)*M+((4512*P+270432)*P+4052160))*M+((14216*P+851264)*P+12743488))*M+((20112*P+1203432)*P+18002032))*M+((10740*P+642304)*P+9602992))*V))*U+((((((((272*P+16320)*P+244800)*M+((2176*P+130416)*P+1954080))*M+((6608*P+395616)*P+5921264))*M+((9024*P+539728)*P+8070176))*M+((4668*P+278960)*P+4167536))*V)*V)) := by
    unfold gHi D; grind -lia -linarith -mbtc
  rw [e]
  allposit

private theorem pt1 (hU : 0 < U) (hV : 0 < V) (hM : 0 < M) (hP : 0 < P) :
    0 < pt (M+2) (P+30) U (U+V) 1 := by
  have e : pt (M+2) (P+30) U (U+V) 1 = (((((16*P+944)*P+13920)*M+((60*P+3540)*P+52196))*M+((56*P+3307)*P+48802))*U+(((((16*P+944)*P+13920)*M+((60*P+3536)*P+52076))*M+((56*P+3298)*P+48532))*V)) := by
    unfold pt scale center; grind -lia -linarith -mbtc
  rw [e]
  allposit

private theorem l1 (hU : 0 < U) (hV : 0 < V) (hM : 0 < M) (hP : 0 < P) :
    0 < D (M+2) U (U+V)*(P+30)-8*(M+2)*(U+V) := by
  have e : D (M+2) U (U+V)*(P+30)-8*(M+2)*(U+V) = ((((16*P+480)*M+(60*P+1792))*M+(53*P+1574))*U+((((16*P+480)*M+(64*P+1912))*M+(62*P+1844))*V)) := by
    unfold D; grind -lia -linarith -mbtc
  rw [e]
  allposit

theorem envelope (hm : 2 < m) (hp : 30 < p) (hu : 0 < u) (hv : u < v) :
    0 < gLo m p u v ∧ 0 < gHi m p u v ∧ 0 < pt m p u v 1 ∧ 0 < D m u v*p-8*m*v := by
  have l := gl hu (show 0 < v-u by omega) (show 0 < m-2 by omega) (show 0 < p-30 by omega)
  have h := gh hu (show 0 < v-u by omega) (show 0 < m-2 by omega) (show 0 < p-30 by omega)
  have k := pt1 hu (show 0 < v-u by omega) (show 0 < m-2 by omega) (show 0 < p-30 by omega)
  have r := l1 hu (show 0 < v-u by omega) (show 0 < m-2 by omega) (show 0 < p-30 by omega)
  rw [show u+(v-u)=v by omega,show m-2+2=m by omega,show p-30+30=p by omega] at l h k r
  exact ⟨l,h,k,r⟩

#print axioms envelope
theorem approach (hm : 2 < m) (hp : 30 < p) (hu : 0 < u) (hv : u < v) :
    expr m p u v 0 1 < 0 ∧ 0 < expr m p u v 1 (-2) := by
  have n := negExpr hu (show 0 < v-u by omega) (show 0 < m-2 by omega) (show 0 < p-30 by omega)
  have z := posExpr hu (show 0 < v-u by omega) (show 0 < m-2 by omega) (show 0 < p-30 by omega)
  rw [show u+(v-u)=v by omega,show m-2+2=m by omega,show p-30+30=p by omega] at n z
  omega

#print axioms approach
end CubeNSPoly

/-! ## CubeNorm -/

/-!
# Integral identities on a multiplicative cube

Fix one direction p. The other two directions are q, r. Write c, d, e, f, g, h
for integer square roots at q, r, pq, pr, qr, pqr, all with shift +1.
Every identity below holds over the integers, with no size cutoff.
We work with formal coefficients of X subject to X² = p, even when p is square.
-/
namespace CubeNorm

/-- Coefficient of 1 in -(e + cX)(f + dX)(h - gX). -/
def E (p c d e f g h : Int) : Int :=
  p * g * (e*d + c*f) - h * (e*f + p*c*d)

/-- Coefficient of X in the same product. -/
def F (p c d e f g h : Int) : Int :=
  g * (e*f + p*c*d) - h * (e*d + c*f)

/-- Numerator of the rational gap I_p = J / (p-1). -/
def J (c d e f : Int) : Int := c*f - d*e

private theorem norm_pair (p x y z t : Int) :
    (x*z + p*y*t)^2 - p*(x*t + y*z)^2 =
    (x^2 - p*y^2)*(z^2 - p*t^2) := by
  grind

private theorem norm_twist (p x y g h : Int) :
    (p*g*y - h*x)^2 - p*(g*x - h*y)^2 =
    (x^2 - p*y^2)*(h^2 - p*g^2) := by
  grind

variable {m p q r c d e f g h : Int}

/-- Exact norm identity. No real radicals appear. -/
theorem norm
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1)
    (hg : g^2 = m*q*r + 1) (hh : h^2 = m*p*q*r + 1) :
    (E p c d e f g h)^2 - p*(F p c d e f g h)^2 = -((p-1)^3) := by
  unfold E F
  rw [norm_twist, norm_pair]
  rw [hc, hd, he, hf, hg, hh]
  grind

theorem first_factor
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1) :
    J c d e f * (e*f + p*c*d) = (p-1)*(d*f - c*e) := by
  unfold J
  calc
    _ = c*e*(f^2 - p*d^2) - d*f*(e^2 - p*c^2) := by grind
    _ = _ := by rw [hc, hd, he, hf]; grind

theorem second_factor
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1) :
    J c d e f * (e*d + c*f) = m*(p-1)*(r-q) := by
  unfold J
  calc
    _ = c^2*f^2 - d^2*e^2 := by grind
    _ = _ := by rw [hc, hd, he, hf]; grind

theorem numerator_mul_F (g h : Int)
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1) :
    J c d e f * F p c d e f g h =
    (p-1) * (g*(d*f-c*e) - m*h*(r-q)) := by
  unfold F
  calc
    _ = g * (J c d e f * (e*f + p*c*d)) - h * (J c d e f * (e*d + c*f)) := by grind
    _ = _ := by rw [first_factor hc hd he hf, second_factor hc hd he hf]; grind

/-- Equivalently, I_p times gcd(p-1,F) is integral when p ≠ 1. -/
theorem denominator (g h : Int)
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1) :
    p-1 ∣ J c d e f * (Int.gcd (p-1) (F p c d e f g h) : Int) := by
  apply Int.dvd_mul_gcd_iff_dvd_mul.mpr
  exact ⟨_, numerator_mul_F g h hc hd he hf⟩


/-- A common divisor of p-1 and F also divides E. -/
theorem dvd_E_of_norm {P X Y D : Int}
    (hn : X^2 - P*Y^2 = -((P-1)^3))
    (hdP : D ∣ P-1) (hdY : D ∣ Y) : D ∣ X := by
  have dY : D^2 ∣ Y^2 := (Int.pow_dvd_pow_iff (by decide)).mpr hdY
  have dP : D^2 ∣ (P-1)^2 := (Int.pow_dvd_pow_iff (by decide)).mpr hdP
  apply (Int.pow_dvd_pow_iff (n := 2) (by decide)).mp
  rw [show X^2 = P*Y^2 - (P-1)^2*(P-1) by grind]
  exact Int.dvd_sub (Int.dvd_mul_of_dvd_right dY) (Int.dvd_mul_of_dvd_left dP)

theorem gcd_dvd_E
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1)
    (hg : g^2 = m*q*r + 1) (hh : h^2 = m*p*q*r + 1) :
    (Int.gcd (p-1) (F p c d e f g h) : Int) ∣ E p c d e f g h :=
  dvd_E_of_norm (norm hc hd he hf hg hh) (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)

#print axioms norm
#print axioms first_factor
#print axioms second_factor
#print axioms numerator_mul_F
#print axioms denominator
#print axioms gcd_dvd_E
end CubeNorm

/-! ## CubeCongruence -/

/-!
# Exact quotients and congruences for a multiplicative cube

Take b² = mp+1 and x = E_p, y = F_p from CubeNorm.  We use Euclidean
division in the definitions. The proofs first show that both divisions are
exact.  The congruences are then proved by factoring polynomial differences,
so no coprimality between m and gcd(p-1,y) is needed.
-/
namespace CubeCongruence

def L (m p b x : Int) : Int := (4*m-1)*p*b - 4*m*x

def N (m p b x : Int) : Int := ((L m p b x)^2 - 16*m^2) / p

def H (a p y : Int) : Int := p - 4*a*((p-1)*a - y)

def Z (m a p b x y : Int) : Int :=
  (8*m+6)*H a p y + 8 - 16*m^2 + (N m p b x - p) / m

/-- Polynomial form of (N-p)/m. -/
def Q (m p b x y : Int) : Int :=
  16*m*(y^2-p^2+3*p-3) - 8*(4*m-1)*b*x + (16*m-8)*p + (4*m-1)^2*p^2

def Nstar (m : Int) : Int := 16*m^3 - 8*m^2 - 7*m + 1

variable {m p b x y D : Int}

theorem expand
    (hb : b^2 = m*p+1) (hn : x^2 - p*y^2 = -((p-1)^3)) :
    (L m p b x)^2 - 16*m^2 = p * (p + m*Q m p b x y) := by
  have hx : x^2 = p*y^2 - (p-1)^3 := by omega
  unfold L Q
  calc
    _ = (4*m-1)^2*p^2*b^2 - 8*m*(4*m-1)*p*b*x + 16*m^2*(x^2-1) := by grind
    _ = _ := by rw [hb, hx]; grind

theorem exact_N
    (hp : p ≠ 0) (hb : b^2 = m*p+1) (hn : x^2 - p*y^2 = -((p-1)^3)) :
    N m p b x = p + m*Q m p b x y := by
  unfold N
  rw [expand hb hn, Int.mul_ediv_cancel_left _ hp]

theorem exact_Q
    (hm : m ≠ 0) (hp : p ≠ 0) (hb : b^2 = m*p+1) (hn : x^2 - p*y^2 = -((p-1)^3)) :
    (N m p b x - p) / m = Q m p b x y := by
  rw [exact_N hp hb hn, show p + m*Q m p b x y - p = m*Q m p b x y by omega, Int.mul_ediv_cancel_left _ hm]

theorem exact_divisions
    (hp : p ≠ 0) (hb : b^2 = m*p+1) (hn : x^2 - p*y^2 = -((p-1)^3)) :
    p ∣ (L m p b x)^2 - 16*m^2 ∧ m ∣ N m p b x - p := by
  refine ⟨⟨_, expand hb hn⟩, ⟨Q m p b x y, ?_⟩⟩
  rw [exact_N hp hb hn, show p + m*Q m p b x y - p = m*Q m p b x y by omega]

theorem H_mod (a : Int) (hp : D ∣ p-1) (hy : D ∣ y) : D ∣ H a p y - 1 := by
  unfold H
  rw [show p - 4*a*((p-1)*a - y) - 1 = (p-1) - 4*a*((p-1)*a - y) by grind]
  exact Int.dvd_sub hp
    (Int.dvd_mul_of_dvd_right (Int.dvd_sub (Int.dvd_mul_of_dvd_left hp) hy))

theorem Q_mod (m b : Int) (hp : D ∣ p-1) (hx : D ∣ x) (hy : D ∣ y) :
    D ∣ Q m p b x y - (16*m^2 - 8*m - 7) := by
  have split : Q m p b x y - (16*m^2 - 8*m - 7) =
      (p-1) * (16*m*(2-p) + (16*m-8) + (4*m-1)^2*(p+1))
      + (16*m*y*y - 8*(4*m-1)*b*x) := by unfold Q; grind
  rw [split]
  exact Int.dvd_add (Int.dvd_mul_of_dvd_left hp)
    (Int.dvd_sub (Int.dvd_mul_of_dvd_right hy) (Int.dvd_mul_of_dvd_right hx))

theorem congruences (a : Int)
    (hm : m ≠ 0) (hp : p ≠ 0) (hb : b^2 = m*p+1) (hn : x^2 - p*y^2 = -((p-1)^3))
    (hdp : D ∣ p-1) (hdy : D ∣ y) :
    D ∣ H a p y - 1 ∧ D ∣ (N m p b x - p) / m - (16*m^2 - 8*m - 7) ∧
    D ∣ Z m a p b x y - 7 ∧ D ∣ N m p b x - Nstar m := by
  have hdx := CubeNorm.dvd_E_of_norm hn hdp hdy
  have hH := H_mod a hdp hdy
  have hQ := Q_mod m b hdp hdx hdy
  refine ⟨hH, ?_, ?_, ?_⟩
  · rw [exact_Q hm hp hb hn]
    exact hQ
  · have hZ : Z m a p b x y - 7 =
        (8*m+6)*(H a p y - 1) + (Q m p b x y - (16*m^2 - 8*m - 7)) := by
      unfold Z
      rw [exact_Q hm hp hb hn]
      grind
    rw [hZ]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_right hH) hQ
  · have hN : N m p b x - Nstar m =
        (p-1) + m*(Q m p b x y - (16*m^2 - 8*m - 7)) := by
      unfold Nstar
      rw [exact_N hp hb hn]
      grind
    rw [hN]
    exact Int.dvd_add hdp (Int.dvd_mul_of_dvd_right hQ)

/-- From seven square conditions to both exact divisions and all four
    congruences. The omitted condition a² = m+1 is unnecessary here. -/
theorem from_cube {q r c d e f g h : Int} (a : Int)
    (hm : m ≠ 0) (hp : p ≠ 0) (hb : b^2 = m*p + 1)
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1)
    (hg : g^2 = m*q*r + 1) (hh : h^2 = m*p*q*r + 1) :
    let X := CubeNorm.E p c d e f g h
    let Y := CubeNorm.F p c d e f g h
    let k := (Int.gcd (p-1) Y : Int)
    (p ∣ (L m p b X)^2 - 16*m^2 ∧ m ∣ N m p b X - p) ∧
    k ∣ H a p Y - 1 ∧ k ∣ (N m p b X - p) / m - (16*m^2 - 8*m - 7) ∧
    k ∣ Z m a p b X Y - 7 ∧ k ∣ N m p b X - Nstar m := by
  have hn := CubeNorm.norm hc hd he hf hg hh
  exact ⟨exact_divisions hp hb hn, congruences a hm hp hb hn
    (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)⟩

#print axioms exact_N
#print axioms exact_Q
#print axioms exact_divisions
#print axioms congruences
#print axioms from_cube
end CubeCongruence

/-! ## CubeGap -/

/-!
An integer-only part of the multiplicative Hilbert cube argument.
The proof does not assume a finite upper bound on ANY generator or on the base.
The sign convention is b²=mp+1, c²=mq+1, d²=mr+1,
e²=mpq+1, f²=mpr+1 and g²=mqr+1.
-/
namespace CubeGap

private theorem sq_lt_forces_lt {x y : Int} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hs : x^2 < y^2) : x < y := by
  apply Classical.byContradiction
  intro h
  have h' : y ≤ x := by omega
  have t := Int.mul_le_mul_of_nonneg_right h' hy
  have u := Int.mul_le_mul_of_nonneg_left h' hx
  have eqx : x^2 = x*x := by grind
  have eqy : y^2 = y*y := by grind
  omega

/-- Descent by multiplication with the conjugate of a + √m.
We use only ∣x∣ and the positive denominator y. -/
theorem noRationalSquare (a m x y : Int) (ha : 2 ≤ a) (hm : a^2 = m+1)
    (hy : 0 < y) (he : x^2 = m*y^2) : False := by
  let u : Int := x.natAbs
  have hu : 0 ≤ u := by unfold u; omega
  have heu : u^2 = m*y^2 := by
    unfold u
    rcases Int.natAbs_eq x with e | e <;> grind
  have h1 : 0 < a*y := Int.mul_pos (by omega) hy
  have h2 : 0 < (a-1)*y := Int.mul_pos (by omega) hy
  have hyy : 0 < y^2 := by have := Int.mul_pos hy hy; grind
  have hlt : u < a*y := by
    apply sq_lt_forces_lt hu (by omega)
    have eq : (a*y)^2 = m*y^2 + y^2 := by grind
    omega
  have hgt : (a-1)*y < u := by
    apply sq_lt_forces_lt (by omega) hu
    have hpos := Int.mul_pos (show 0 < 2*a-2 by omega) hyy
    have eq : ((a-1)*y)^2 + (2*a-2)*y^2 = m*y^2 := by grind
    omega
  have hdec : a*y-u < y := by
    have eq : (a-1)*y = a*y-y := by grind
    omega
  have he' : (a*u-m*y)^2 = m*(a*y-u)^2 := by grind
  exact noRationalSquare a m (a*u-m*y) (a*y-u) ha hm (by omega) he'
termination_by y.toNat
decreasing_by omega


open CubeNorm
/-- The positive denominator used in the manuscript. -/
def den (p c d e f g h : Int) : Int := (Int.gcd (p-1) (F p c d e f g h) : Int)

theorem den_pos {p : Int} (c d e f g h : Int) (hp : 1 < p) :
    0 < den p c d e f g h := by
  unfold den
  have ht := Int.gcd_pos_of_ne_zero_left (F p c d e f g h) (show p-1 ≠ 0 by omega)
  omega

/-- Multiply I_p by the gcd. The resulting X is an integer and positive. -/
theorem scaled {m p q r c d e f : Int} (g h : Int)
    (hm : 0 < m) (hp : 1 < p) (hr : q < r)
    (cp : 0 < c) (dp : 0 < d) (ep : 0 < e) (fp : 0 < f)
    (hc : c^2 = m*q+1) (hd : d^2 = m*r+1)
    (he : e^2 = m*p*q+1) (hf : f^2 = m*p*r+1) :
    let u := den p c d e f g h
    ∃ X : Int, 0 < X ∧ J c d e f*u = (p-1)*X ∧
      X*(2*(d*e)*u+(p-1)*X) = m*(r-q)*u^2 := by
  intro u
  have hu : 0 < u := den_pos _ _ _ _ _ _ hp
  obtain ⟨X,hX⟩ := denominator g h hc hd he hf
  change J c d e f*u = (p-1)*X at hX
  have hJ := second_factor hc hd he hf
  have hs : 0 < e*d+c*f := Int.add_pos (Int.mul_pos ep dp) (Int.mul_pos cp fp)
  have hjp : 0 < J c d e f := by
    apply Int.pos_of_mul_pos_left _ hs
    rw [hJ]
    exact Int.mul_pos (Int.mul_pos hm (by omega)) (by omega)
  have hxp : 0 < X := Int.pos_of_mul_pos_right (by rw [← hX]; exact Int.mul_pos hjp hu)
      (show 0 < p-1 by omega)
  refine ⟨X,hxp,hX,?_⟩
  apply Int.eq_of_mul_eq_mul_left (show p-1 ≠ 0 by omega)
  calc
    _ = (J c d e f*u)*(2*(d*e)*u+J c d e f*u) := by rw [hX]; grind
    _ = (J c d e f*(e*d+c*f))*u^2 := by unfold J; grind
    _ = _ := by rw [hJ]; grind

/-- Clearing denominators in the difference of the two quadratic equations. -/
theorem cross {m p q r T u v X Y : Int}
    (hx : X*(2*T*u+(p-1)*X) = m*(r-q)*u^2)
    (hy : Y*(2*T*v+(q-1)*Y) = m*(r-p)*v^2) :
    (Y*u-X*v)*(2*T*u*v+(q-1)*(Y*u+X*v)) = (q-p)*(m*u^2-X^2)*v^2 := by
  calc
    _ = (Y*(2*T*v+(q-1)*Y))*u^2 -
        (X*(2*T*u+(p-1)*X))*v^2 - (q-p)*X^2*v^2 := by grind
    _ = _ := by rw [hy, hx]; grind

theorem distinct {a m p q r T u v X Y : Int} (ha : 2 ≤ a) (ham : a^2 = m+1)
    (hu : 0 < u) (hv : 0 < v) (hne : q ≠ p)
    (hx : X*(2*T*u+(p-1)*X) = m*(r-q)*u^2)
    (hy : Y*(2*T*v+(q-1)*Y) = m*(r-p)*v^2) :
    Y*u-X*v ≠ 0 := by
  have h₁ : q-p ≠ 0 := by omega
  have h₂ : m*u^2-X^2 ≠ 0 := by
    intro e
    exact noRationalSquare a m X u ha ham hu (by omega)
  have h₃ : v^2 ≠ 0 := by have := Int.mul_pos hv hv; grind
  intro h
  have he := cross hx hy
  rw [h, Int.zero_mul] at he
  exact Int.mul_ne_zero (Int.mul_ne_zero h₁ h₂) h₃ he.symm

#print axioms scaled
#print axioms distinct

/-- T denotes d*e. k and l will be the smaller and larger generators. -/
theorem ratioBounds {m p q r k l T u X : Int}
    (hm : 0 < m) (hp : 1 < p) (hq : 0 < q) (hr : 0 < r)
    (ht : 0 < T) (hu : 0 < u) (hX : 0 < X)
    (hT : m^2*k*l*r < T^2)
    (hx : X*(2*T*u+(p-1)*X) = m*(r-q)*u^2) :
    2*m*k*l*X < T*u ∧ 4*k*l*X^2 < u^2*r := by
  have hmr := Int.mul_pos hm hr
  have hu2 := Int.mul_pos hu hu
  have hpx := Int.mul_pos (show 0 < p-1 by omega) hX
  have hA : 2*T*X < m*r*u := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hu)
    have h1 := Int.mul_pos hX hpx
    have h2 := Int.mul_pos (Int.mul_pos hm hq) hu2
    have eq : m*r*u*u = 2*T*X*u + X*((p-1)*X) + m*q*(u*u) := by grind
    omega
  have hB : 2*m*k*l*X < T*u := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hmr)
    calc
      _ = (m^2*k*l*r)*(2*X) := by grind
      _ < T^2*(2*X) := Int.mul_lt_mul_of_pos_right hT (by omega)
      _ = (2*T*X)*T := by grind
      _ < (m*r*u)*T := Int.mul_lt_mul_of_pos_right hA ht
      _ = _ := by grind
  refine ⟨hB,?_⟩
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hm)
  calc
    _ = 2*m*k*l*X*(2*X) := by grind
    _ < T*u*(2*X) := Int.mul_lt_mul_of_pos_right hB (by omega)
    _ = 2*T*X*u := by grind
    _ < m*r*u*u := Int.mul_lt_mul_of_pos_right hA hu
    _ = _ := by grind

/-- With r ≤ 100mkl and m ≥ 25, no real square root is needed. -/
theorem numeratorCap {m k l r u X : Int}
    (hm : 25 ≤ m) (hk : 0 < k) (hl : 0 < l) (hu : 0 < u) (hX : 0 < X)
    (rho : r ≤ 100*m*k*l) (hs : 4*k*l*X^2 < u^2*r) :
    X < m*u := by
  have hum := Int.mul_pos (show 0 < m by omega) hu
  have hu2 : 0 < u^2 := by have := Int.mul_pos hu hu; grind
  apply sq_lt_forces_lt (by omega) (by omega)
  have hkm := Int.mul_pos (show 0 < 4*k by omega) hl
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hkm)
  calc
    _ < u^2*r := hs
    _ ≤ u^2*(100*m*k*l) := Int.mul_le_mul_of_nonneg_left rho (Int.le_of_lt hu2)
    _ = (4*k*l)*(m*u^2)*25 := by grind
    _ ≤ (4*k*l)*(m*u^2)*m := Int.mul_le_mul_of_nonneg_left hm
      (Int.le_of_lt (Int.mul_pos hkm (Int.mul_pos (by omega) hu2)))
    _ = _ := by grind

private theorem capAbs {m u X : Int} (hm : 0 < m) (hu : 0 < u) (hX : 0 < X)
    (hcap : X < m*u) : ((m*u^2-X^2).natAbs : Int) ≤ m*u^2*X := by
  have h1 := Int.mul_nonneg (Int.le_of_lt hX) (show 0 ≤ m*u-X by omega)
  have h2 := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos (Int.mul_pos hm hu) hX))
      (show 0 ≤ u-1 by omega)
  have h3 := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos (Int.mul_pos hm hu) hu))
      (show 0 ≤ X-1 by omega)
  have h4 := Int.mul_pos hX hX
  have h5 := Int.mul_pos (Int.mul_pos hm hu) hu
  have he1 : X*(m*u-X) + m*u*X*(u-1) = m*u^2*X-X^2 := by grind
  have he2 : m*u*u*(X-1) = m*u^2*X-m*u^2 := by grind
  have he3 : m*u^2 = m*u*u := by grind
  have he4 : X^2 = X*X := by grind
  omega

#print axioms ratioBounds
#print axioms numeratorCap

private theorem squeeze {D B t L G A V : Int}
    (hD : D ≠ 0) (hB : 0 < B) (hL : 0 < L)
    (ht : (t.natAbs : Int) ≤ L) (hg : (G.natAbs : Int) ≤ A)
    (hV : 0 < V) (he : D*B = t*G*V) : B ≤ L*A*V := by
  have e := congrArg (fun n : Int => (n.natAbs : Int)) he
  rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_mul] at e
  simp only [Int.natCast_mul, Int.natAbs_of_nonneg (Int.le_of_lt hB),
    Int.natAbs_of_nonneg (Int.le_of_lt hV)] at e
  calc
    B = 1*B := by grind
    _ ≤ (D.natAbs : Int)*B := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    _ = _ := e
    _ ≤ L*A*V := Int.mul_le_mul_of_nonneg_right
        (Int.mul_le_mul ht hg (by omega) (by omega)) (by omega)

theorem forcedGap {a m p q r k l T u v X Y : Int}
    (ha : 2 ≤ a) (ham : a^2 = m+1) (hm : 25 ≤ m)
    (hp : 1 < p) (hq : 1 < q) (hr : 0 < r) (hk : 0 < k) (hl : 0 < l)
    (hne : q ≠ p) (hdiff : ((q-p).natAbs : Int) ≤ l)
    (ht : 0 < T) (hu : 0 < u) (hv : 0 < v) (hX : 0 < X) (hY : 0 < Y)
    (hT : m^2*k*l*r < T^2) (rho : r ≤ 100*m*k*l)
    (hx : X*(2*T*u+(p-1)*X) = m*(r-q)*u^2)
    (hy : Y*(2*T*v+(q-1)*Y) = m*(r-p)*v^2) :
    4*k < u^2*v ∧ 4*k*l < u^2*r := by
  have hm0 : 0 < m := by omega
  obtain ⟨h1,h2⟩ := ratioBounds hm0 hp (by omega) hr ht hu hX hT hx
  have h3 := numeratorCap hm hk hl hu hX rho h2
  have h4 := capAbs hm0 hu hX h3
  have h5 := distinct ha ham hu hv hne hx hy
  have h6 := Int.mul_pos (show 0 < q-1 by omega)
    (Int.add_pos (Int.mul_pos hY hu) (Int.mul_pos hX hv))
  have h7 := Int.mul_pos (Int.mul_pos (show 0 < 2*T by omega) hu) hv
  have hv2 : 0 < v^2 := by have := Int.mul_pos hv hv; grind
  have h8 := squeeze h5 (Int.add_pos h7 h6) hl hdiff h4 hv2 (cross hx hy)
  constructor
  · have hpos := Int.mul_pos (Int.mul_pos (Int.mul_pos hm0 hl) hX) hv
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hpos)
    calc
      _ = 2*m*k*l*X*(2*v) := by grind
      _ < T*u*(2*v) := Int.mul_lt_mul_of_pos_right h1 (by omega)
      _ = 2*T*u*v := by grind
      _ ≤ l*(m*u^2*X)*v^2 := by omega
      _ = _ := by grind
  · have hx2 : 1 ≤ X^2 := by have := Int.mul_pos hX hX; grind
    have he := Int.mul_le_mul_of_nonneg_left hx2
      (Int.le_of_lt (Int.mul_pos (show 0 < 4*k by omega) hl))
    rw [Int.mul_one] at he
    omega

#print axioms forcedGap

/-- Integer form of the two gap bounds. The height bound on r is an explicit
hypothesis. The proof never assumes a lower bound on p beyond p > 1. The
coefficient at h cancels from the denominator lemmas, so h may be arbitrary. -/
theorem from_cube {a m p q r b c d e f g : Int} (h : Int)
    (ha : 2 ≤ a) (ham : a^2 = m+1) (hm : 25 ≤ m)
    (hp : 1 < p) (hpq : p < q) (hqr : q < r)
    (bp : 0 < b) (cp : 0 < c) (dp : 0 < d)
    (ep : 0 < e) (fp : 0 < f) (gp : 0 < g)
    (hb : b^2 = m*p+1) (hc : c^2 = m*q+1) (hd : d^2 = m*r+1)
    (he : e^2 = m*p*q+1) (hf : f^2 = m*p*r+1) (hg : g^2 = m*q*r+1)
    (rho : r ≤ 100*m*p*q) :
    let u := den p c d e f g h
    let v := den q b d e g f h
    4*p < u^2*v ∧ 4*p < v^2*u ∧ 4*p*q < u^2*r ∧ 4*p*q < v^2*r := by
  intro u v
  have hm0 : 0 < m := by omega
  have hp0 : 0 < p := by omega
  have hq0 : 0 < q := by omega
  have hq : 1 < q := by omega
  have hr : 0 < r := by omega
  have hu : 0 < u := den_pos _ _ _ _ _ _ hp
  have hv : 0 < v := den_pos _ _ _ _ _ _ hq
  obtain ⟨X,hX,_,hx⟩ := scaled g h hm0 hp hqr cp dp ep fp hc hd he hf
  have he' : e^2 = m*q*p+1 := by grind
  obtain ⟨Y,hY,_,hy⟩ := scaled f h hm0 hq (by omega) bp dp ep gp hb hd he' hg
  have hT : m^2*p*q*r < (d*e)^2 := by
    have h1 := Int.mul_pos hm0 hr
    have h2 := Int.mul_pos (Int.mul_pos hm0 hp0) hq0
    have e1 : (d*e)^2 = m^2*p*q*r+m*r+m*p*q+1 := by
      rw [show (d*e)^2 = d^2*e^2 by grind, hd, he]
      grind
    omega
  have ht := Int.mul_pos dp ep
  have left := forcedGap ha ham hm hp hq hr hp0 hq0 (by omega) (by omega)
    ht hu hv hX hY hT rho hx hy
  have right := forcedGap ha ham hm hq hp hr hp0 hq0 (by omega) (by omega)
    ht hv hu hY hX hT rho hy hx
  exact ⟨left.1,right.1,left.2,right.2⟩

#print axioms noRationalSquare
#print axioms from_cube

end CubeGap


/-! ## CubeInterval -/
/-!
No square roots or approximations. For 1 < p < q < r, a cube forces the
integer F into an interval of length less than one. This module proves the
squared, denominator-free form and uniqueness.
-/
namespace CubeInterval
open CubeNorm
set_option maxHeartbeats 900000
local macro "posit" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

private theorem sqn (x : Int) : 0 ≤ x^2 := by
  by_cases h : 0 < x
  · exact Int.le_of_lt (Int.pow_pos h)
  by_cases g : x = 0
  · simp [g]
  rw [show x^2 = (-x)^2 by grind]
  exact Int.le_of_lt (Int.pow_pos (by omega))

private theorem sq_lt {x y : Int} (hx : 0 ≤ x) (h : x < y) : x^2 < y^2 := by
  have k := Int.mul_self_lt_mul_self hx h
  rw [show x^2=x*x by grind,show y^2=y*y by grind]
  exact k

variable {m p q r c d e f g h : Int}

theorem boundB (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f)
    (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    let B := e*d+c*f
    4*m*p*g^2 < B^2 ∧ p*B^2 < (4*m*p+4)*h^2 := by
  intro B
  have hmp : 0 < m*p := by posit
  have hde : m*p*g^2 < (e*d)^2 := by
    have h1 : 0 < m*p*(q-1) := by posit
    have h2 : 0 < m*r := by posit
    have eq : (e*d)^2 = m*p*g^2 + m*p*(q-1) + m*r + 1 := by
      rw [show (e*d)^2=e^2*d^2 by grind,he,hd,hg]
      grind
    omega
  have hcf : m*p*g^2 < (c*f)^2 := by
    have h1 : 0 < m*p*(r-1) := by posit
    have h2 : 0 < m*q := by posit
    have eq : (c*f)^2 = m*p*g^2 + m*p*(r-1) + m*q + 1 := by
      rw [show (c*f)^2=c^2*f^2 by grind,hc,hf,hg]
      grind
    omega
  constructor
  · have hlow : ∀ t : Int, m*p*g^2 < t^2 → 0 < t → 2*t ≤ B → 4*m*p*g^2 < B^2 := by
      intro t ht htp htb
      have k := Int.mul_self_le_mul_self (show 0 ≤ 2*t by omega) htb
      rw [show 2*t*(2*t)=4*t^2 by grind,show B*B=B^2 by grind] at k
      rw [show 4*m*p*g^2=4*(m*p*g^2) by grind]
      omega
    by_cases w : e*d ≤ c*f
    · exact hlow _ hde (by posit) (by unfold B; omega)
    · exact hlow _ hcf (by posit) (by unfold B; omega)
  · have eq : (4*m*p+4)*h^2-p*B^2 = p*(e*d-c*f)^2 +
        2*m*p*(q*(r-p-1)+r*(q-p-1))+4*p*(m-1)+4 := by
      have heq : B^2 = 2*(e^2*d^2+c^2*f^2)-(e*d-c*f)^2 := by unfold B; grind
      rw [heq,he,hd,hc,hf,hh]
      grind
    have k1 := Int.mul_nonneg (show 0 ≤ p by omega) (sqn (e*d-c*f))
    have k2 := Int.mul_nonneg (show 0 ≤ r by omega) (show 0 ≤ q-p-1 by omega)
    have k3 : 0 < q*(r-p-1) := by posit
    have k4 : 0 < 2*m*p*(q*(r-p-1)+r*(q-p-1)) := by posit
    have k5 := Int.mul_nonneg (show 0 ≤ 4*p by omega) (show 0 ≤ m-1 by omega)
    omega

private theorem transferLo {A X Y n L : Int}
    (ha : n < A) (hn : 0 < n) (hy : 0 < Y)
    (hx : A*Y < X) (he : n^2*(X+n*Y)^2 < L*X*Y) :
    n^2*(A+n)^2 < L*A := by
  have ho : 0 < A := by omega
  have hx0 : 0 < X := Int.lt_trans (by posit) hx
  have k : n^2*Y < A*X := by
    calc
      _ < A^2*Y := Int.mul_lt_mul_of_pos_right (sq_lt (by omega) ha) hy
      _ = A*(A*Y) := by grind
      _ < _ := Int.mul_lt_mul_of_pos_left hx ho
  have hpos : 0 < n^2*(X-A*Y)*(A*X-n^2*Y) := by posit
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hx0 hy))
  calc
    _ = A*(n^2*(X+n*Y)^2)-n^2*(X-A*Y)*(A*X-n^2*Y) := by grind
    _ < A*(n^2*(X+n*Y)^2) := by omega
    _ < A*(L*X*Y) := Int.mul_lt_mul_of_pos_left he ho
    _ = _ := by grind

private theorem transferHi {A X Y n L : Int}
    (ha : n < A) (hn : 0 < n) (hy : 0 < Y)
    (hx0 : n*Y < X) (hx : X < A*Y) (he : L*X*Y ≤ n^2*(X+n*Y)^2) :
    L*A < n^2*(A+n)^2 := by
  have ho : 0 < A := by omega
  have hp : 0 < X := Int.lt_trans (by posit) hx0
  have k : n^2*Y < A*X := by
    calc
      _ = n*(n*Y) := by grind
      _ < n*X := Int.mul_lt_mul_of_pos_left hx0 hn
      _ < _ := Int.mul_lt_mul_of_pos_right ha hp
  have hpos : 0 < n^2*(A*Y-X)*(A*X-n^2*Y) := by posit
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hp hy))
  calc
    _ = A*(L*X*Y) := by grind
    _ ≤ A*(n^2*(X+n*Y)^2) := Int.mul_le_mul_of_nonneg_left he (by omega)
    _ < A*(n^2*(X+n*Y)^2)+n^2*(A*Y-X)*(A*X-n^2*Y) := by omega
    _ = _ := by grind

private theorem lowerF {B E F n A : Int} (hn : 0 < n) (ha : n < A) (pg : 0 < g)
    (pf : 0 < F) (hh : A*g^2 < B^2) (norm : E^2 = p*F^2-n^3)
    (rel : 2*B*g*E = n*(B^2-n*g^2)+F^2) :
    n^2*(A+n)^2 < 4*p*F^2*A := by
  have hnB := Int.lt_trans (Int.mul_lt_mul_of_pos_right ha (Int.pow_pos pg)) hh
  have ft : 0 < F^2 := by posit
  have ng : 0 < n*(B^2-n*g^2) := by posit
  have e1 := sq_lt (Int.le_of_lt ng) (show n*(B^2-n*g^2) < 2*B*g*E by omega)
  apply transferLo ha hn (Int.pow_pos pg) hh
  have e2 : (2*B*g*E)^2 - (n*(B^2-n*g^2))^2 =
      4*p*F^2*B^2*g^2-n^2*(B^2+n*g^2)^2 := by
    rw [show (2*B*g*E)^2 = 4*B^2*g^2*E^2 by grind,norm]
    grind
  omega

theorem upperF {B E F n A : Int} (hn : 0 < n) (ha : n < A) (ph : 0 < h)
    (hp : 0 < p) (pb : 0 < B) (pf : 0 < F) (hx0 : n*h^2 < p*B^2)
    (hx : p*B^2 < A*h^2) (rel : 2*p*B*h*F = n*(p*B^2+n*h^2)-E^2) :
    4*p*F^2*A < n^2*(A+n)^2 := by
  apply transferHi ha hn (Int.pow_pos ph) hx0 hx
  have h0 := sqn E
  have he := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < 2*p*B*h*F by posit))
    (show 2*p*B*h*F ≤ n*(p*B^2+n*h^2) by omega)
  rw [show 2*p*B*h*F*(2*p*B*h*F)=4*p*F^2*(p*B^2)*h^2 by grind,
      show n*(p*B^2+n*h^2)*(n*(p*B^2+n*h^2))=n^2*(p*B^2+n*h^2)^2 by grind] at he
  exact he

theorem relations {A B : Int} (hp : 1 < p) (pg : 0 < g) (ph : 0 < h)
    (pa : 0 < A) (pb : 0 < B) (hn : A^2-p*B^2=(p-1)^2)
    (hk : p*g^2-h^2 = p-1) :
    let x := p*g*B-h*A
    let y := g*A-h*B
    0 < y ∧ 2*B*g*x = (p-1)*(B^2-(p-1)*g^2)+y^2 ∧
    2*p*B*h*y = (p-1)*(p*B^2+(p-1)*h^2)-x^2 := by
  intro x y
  have z : y*(g*A+h*B) = g^2*(A^2-p*B^2)+(p*g^2-h^2)*B^2 := by unfold y; grind
  have l : y^2-2*B*g*x = g^2*(A^2-p*B^2)-(p*g^2-h^2)*B^2 := by unfold x y; grind
  have u : x^2+2*p*B*h*y = p*B^2*(p*g^2-h^2)+h^2*(A^2-p*B^2) := by unfold x y; grind
  rw [hn,hk] at z l u
  refine ⟨Int.pos_of_mul_pos_left ?_ (Int.add_pos (Int.mul_pos pg pa) (Int.mul_pos ph pb)),?_,?_⟩
  · rw [z]
    exact Int.add_pos (by posit) (by posit)
  · grind
  · grind

private theorem shrink {A n L : Int} (ha : 0 < A) (hn : 0 < n)
    (hi : L*(A+4) < n^2*(A+4+n)^2) :
    L*A < n^2*(A+n+2)^2 := by
  have h1 : 0 < n^2 := by posit
  have han := Int.mul_pos ha hn
  have h2 : 0 < n^2*(4*(A*n+n^2+4*n+A+4)) := by posit
  have iden : n^2*(A+n+2)^2*(A+4) = n^2*(A+4+n)^2*A + n^2*(4*(A*n+n^2+4*n+A+4)) := by grind
  apply Int.lt_of_mul_lt_mul_right _ (show 0 ≤ A+4 by omega)
  rw [iden, show L*A*(A+4)=L*(A+4)*A by grind]
  have := Int.mul_lt_mul_of_pos_right hi ha
  omega

def window (m p F : Int) : Prop :=
  0 < F ∧ ((p-1)*((4*m+1)*p-1))^2 < 16*m*p^2*F^2 ∧
  16*m*p^2*F^2 < ((p-1)*((4*m+1)*p+1))^2

/-- The exact integer interval, obtained from six shifted-square hypotheses. -/
theorem from_cube (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    window m p (F p c d e f g h) := by
  let A := e*f+p*c*d
  let B := e*d+c*f
  let x := E p c d e f g h
  let y := F p c d e f g h
  have hp0 : 0 < p := by omega
  have hn : 0 < p-1 := by omega
  have pa : 0 < A := Int.add_pos (by posit) (by posit)
  have pb : 0 < B := Int.add_pos (by posit) (by posit)
  have hAB : A^2-p*B^2=(p-1)^2 := by
    calc
      _ = (e^2-p*c^2)*(f^2-p*d^2) := by unfold A B; grind
      _ = _ := by rw [he,hf,hc,hd]; grind
  have hk : p*g^2-h^2=p-1 := by rw [hg,hh]; grind
  obtain ⟨py,h1,h2⟩ := relations hp pg ph pa pb hAB hk
  change 0 < y at py
  change 2*B*g*x=(p-1)*(B^2-(p-1)*g^2)+y^2 at h1
  change 2*p*B*h*y=(p-1)*(p*B^2+(p-1)*h^2)-x^2 at h2
  obtain ⟨bl,bu⟩ := boundB hm hp hq hr pc pd pe pf hc hd he hf hg hh
  change 4*m*p*g^2 < B^2 at bl
  change p*B^2 < (4*m*p+4)*h^2 at bu
  have hm' := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m by omega) (Int.le_of_lt hp0)
  have he1 : 4*m*p=4*(m*p) := by grind
  have hA : p-1 < 4*m*p := by omega
  have hxy : x^2=p*y^2-(p-1)^3 := by
    have e1 := norm hc hd he hf hg hh
    unfold x y
    omega
  have b0 : (p-1)*h^2 < p*B^2 := by
    calc
      _ < (p-1)*(p*g^2) := Int.mul_lt_mul_of_pos_left (by omega) hn
      _ = p*((p-1)*g^2) := by grind
      _ < _ := Int.mul_lt_mul_of_pos_left
        (Int.lt_trans (Int.mul_lt_mul_of_pos_right hA (Int.pow_pos pg)) bl) hp0
  have left := lowerF hn hA pg py bl hxy h1
  have right := shrink (show 0 < 4*m*p by posit) hn
    (upperF hn (by omega) ph hp0 pb py b0 bu h2)
  have e1 : 16*m*p^2*y^2=4*p*y^2*(4*m*p) := by grind
  change 0 < y ∧ _ < 16*m*p^2*y^2 ∧ 16*m*p^2*y^2 < _
  rw [e1,show ((p-1)*((4*m+1)*p-1))^2=(p-1)^2*(4*m*p+(p-1))^2 by grind,
    show ((p-1)*((4*m+1)*p+1))^2=(p-1)^2*(4*m*p+(p-1)+2)^2 by grind]
  exact ⟨py,left,right⟩

#print axioms from_cube

theorem next_square {S T j x : Int} (hx : 0 < x) (hs : 0 < S)
    (h : T^2 < S*x^2) (hj : j^2 < S) :
    (T+j)^2 < S*(x+1)^2 := by
  have k : j*T < S*x := by
    have e : (j*T)^2 < (S*x)^2 := by
      calc
        _ = T^2*j^2 := by grind
        _ ≤ T^2*S := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hj) (sqn T)
        _ < S*x^2*S := Int.mul_lt_mul_of_pos_right h hs
        _ = _ := by grind
    by_cases w : S*x ≤ j*T
    · have a := Int.mul_self_le_mul_self (Int.le_of_lt (Int.mul_pos hs hx)) w
      rw [show (j*T)^2=j*T*(j*T) by grind,show (S*x)^2=S*x*(S*x) by grind] at e
      omega
    · omega
  rw [show (T+j)^2=T^2+2*(j*T)+j^2 by grind,
    show S*(x+1)^2=S*x^2+2*(S*x)+S by grind]
  omega

/-- A certificate may propose f by testing the two adjacent squares. -/
theorem bracket {y : Int} (hm : 0 < m) (hp : 1 < p) (hw : window m p y) :
    16*m*p^2*(y-1)^2 ≤ ((p-1)*((4*m+1)*p-1))^2 ∧
    ((p-1)*((4*m+1)*p-1))^2 < 16*m*p^2*y^2 := by
  obtain ⟨py,l,u⟩ := hw
  refine ⟨?_,l⟩
  apply Classical.byContradiction
  intro bad
  have h : ((p-1)*((4*m+1)*p-1))^2 < 16*m*p^2*(y-1)^2 := by omega
  have h1 := sqn ((p-1)*((4*m+1)*p-1))
  have h2 : 0 < y-1 := by
    by_cases z : y=1
    · rw [z] at h
      simp at h
      omega
    · omega
  have h3 : (2*(p-1))^2 < 16*m*p^2 := by
    have h4 := sq_lt (show 0 ≤ p-1 by omega) (show p-1 < p by omega)
    have h5 := Int.mul_le_mul_of_nonneg_right (show 4 ≤ 16*m by omega) (sqn p)
    rw [show (2*(p-1))^2=4*(p-1)^2 by grind]
    omega
  have e := next_square h2 (by posit) h h3
  rw [show (p-1)*((4*m+1)*p-1)+2*(p-1)=(p-1)*((4*m+1)*p+1) by grind,
    show y-1+1=y by omega] at e
  omega

theorem unique {x y : Int} (hm : 0 < m) (hp : 1 < p)
    (hx : window m p x) (hy : window m p y) : x = y := by
  have aux : ∀ i j : Int, window m p i → window m p j → i ≤ j := by
    intro i j hi hj
    have hl := (bracket hm hp hi).1
    have hu := hj.2.1
    by_cases w : j ≤ i-1
    · have k := Int.mul_self_le_mul_self (Int.le_of_lt hj.1) w
      have k2 := Int.mul_le_mul_of_nonneg_left k (Int.le_of_lt (show 0 < 16*m*p^2 by posit))
      rw [show j*j=j^2 by grind, show (i-1)*(i-1)=(i-1)^2 by grind] at k2
      omega
    · omega
  exact Int.le_antisymm (aux x y hx hy) (aux y x hy hx)

#print axioms bracket
#print axioms unique

end CubeInterval


/-! ## CubeHOne -/

/-!
Sharp uniform lower bound in the H=1 branch, using integer arithmetic only.
No order, positivity, or nonvanishing assumptions on the signed square roots
b and x are needed.
-/
namespace CubeHOne

set_option maxHeartbeats 600000
local macro "hpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

variable {m a p b x y X L z : Int}

/-- Eliminate the norm quotient to obtain two positive factors.
Use x/d with its sign forgotten. -/
private theorem setup (hp : 1 < p) (ha2 : a^2=m+1)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) (hh : CubeCongruence.H a p y = 1) :
    a ∣ p-1 ∧ ∃ Y : Int, 0 ≤ Y ∧
      ((4*a^2-1)*b)^2-(a*Y)^2 = (8*a^2-1)*(p-1) := by
  let d := (p-1)*a - y
  unfold CubeCongruence.H at hh
  have hd : p-1 = 4*a*d := by unfold d; omega
  have hd' : d ≠ 0 := by
    intro e
    rw [e, Int.mul_zero] at hd
    omega
  have fy : y = (4*a^2-1)*d := by
    have e : y=(p-1)*a-d := by unfold d; omega
    calc
      _ = (p-1)*a-d := e
      _ = _ := by rw [hd]; grind
  obtain ⟨u,hu⟩ := CubeNorm.dvd_E_of_norm hn
    (show d ∣ p-1 from ⟨4*a, by rw [hd,Int.mul_comm d]⟩)
    (show d ∣ y from ⟨4*a^2-1, by rw [fy,Int.mul_comm d]⟩)
  have he : u^2 = p*(4*a^2-1)^2 - 16*a^2*(p-1) := by
    apply Int.eq_of_mul_eq_mul_left (Int.mul_ne_zero hd' hd')
    calc
      _ = x^2 := by rw [hu]; grind
      _ = p*y^2 - (p-1)^3 := by omega
      _ = _ := by rw [fy,hd]; grind
  refine ⟨⟨4*d,by rw [hd]; grind⟩,u.natAbs,by omega,?_⟩
  have eabs : (u.natAbs : Int)^2 = u^2 := by
    rcases Int.natAbs_eq u with k|k <;> grind
  calc
    _ = (4*a^2-1)^2*b^2 - a^2*((u.natAbs : Int)^2) := by grind
    _ = _ := by rw [eabs,he,hb,ha2]; grind

/-- The identity at z = 4(p−1) − (4X−5)L. -/
private theorem identity (h : ((8*X-1)*(p-1)+L)^2 =
    4*(4*X-1)^2*L*((X-1)*p+1)) (hz : z=4*(p-1)-(4*X-5)*L) :
    z*((4*X+3)*L+4*(8*X-1)^2*(p-1))=(4*X-1)^2*L*(64*X-L) := by
  calc
    _ = (4*X-1)^2*L*(64*X-L)
        +16*(((8*X-1)*(p-1)+L)^2 - 4*(4*X-1)^2*L*((X-1)*p+1)) := by
          rw [hz]; grind
    _ = _ := by rw [h]; grind

private theorem lowerL (ha : 5 ≤ a) (hX : 25 ≤ X) (hp : 1 < p) (hl : 0 < L)
    (hz : z=4*(p-1)-(4*X-5)*L) (hd : a ∣ z)
    (he : z*((4*X+3)*L+4*(8*X-1)^2*(p-1))=(4*X-1)^2*L*(64*X-L)) :
    64*X ≤ L := by
  apply Classical.byContradiction
  intro c
  have p1 : 0 < (4*X+3)*L := by hpos
  have p2 : 0 < 4*(8*X-1)^2*(p-1) := by hpos
  have p3 : 0 < (4*X-1)^2*L*(64*X-L) := by hpos
  have hzp : 0 < z := Int.pos_of_mul_pos_left (by rw [he]; exact p3)
    (show 0 < (4*X+3)*L+4*(8*X-1)^2*(p-1) by omega)
  have hza := Int.le_of_dvd hzp hd
  have ht : 0 < 32*X^2-168*X+5 := by
    have hx : 0 < X*(32*X-168) := by hpos
    rw [show X*(32*X-168)=32*X^2-168*X by grind] at hx
    omega
  have h4 : 0 < 2*(4*X-1)*(32*X^2-168*X+5)*L := by hpos
  have h5 : 0 < 5*(8*X-1)^2*z := by hpos
  have h6 : 0 < (4*X-1)^2*L*L := by hpos
  have h7 := Int.mul_le_mul_of_nonneg_right (show 5 ≤ z by omega)
    (show 0 ≤ (4*X+3)*L+4*(8*X-1)^2*(p-1) by omega)
  have eq : 5*((4*X+3)*L+4*(8*X-1)^2*(p-1)) =
      (4*X-1)^2*L*(64*X-L) + 2*(4*X-1)*(32*X^2-168*X+5)*L +
        5*(8*X-1)^2*z + (4*X-1)^2*L*L := by
    rw [hz]; grind
  omega

/-- The difference e = (4a²-1)b-aY is at least 8a when b is the
positive square root and Y is the absolute quotient. -/
private theorem gap {Y : Int} (ha : 5 ≤ a) (hp : 1 < p) (hb0 : a ≤ b) (hY : 0 ≤ Y)
    (hb : b^2=(a^2-1)*p+1) (hdiv : a ∣ p-1)
    (h : ((4*a^2-1)*b)^2-(a*Y)^2=(8*a^2-1)*(p-1)) :
    8*a ≤ (4*a^2-1)*b-a*Y := by
  let e := (4*a^2-1)*b-a*Y
  have ha2 : 25 ≤ a^2 := by
    have k := Int.mul_self_le_mul_self (show (0:Int) ≤ 5 by decide) ha
    rw [show a^2=a*a by grind]; omega
  have hA : 0 < (4*a^2-1)*b := by hpos
  have hB : 0 < (8*a^2-1)*(p-1) := by hpos
  have hy := Int.mul_nonneg (show 0 ≤ a by omega) hY
  have epos : 0 < e := by
    apply Int.pos_of_mul_pos_left _ (show 0 < (4*a^2-1)*b+a*Y by omega)
    rw [show e*((4*a^2-1)*b+a*Y)=((4*a^2-1)*b)^2-(a*Y)^2 by unfold e; grind,h]
    exact hB
  have ediv : a ∣ e^2 := by
    have hd : a ∣ b^2 := by
      rw [hb,show (a^2-1)*p+1=a*(a*p)-(p-1) by grind]
      exact Int.dvd_sub ⟨a*p,rfl⟩ hdiv
    rw [show e^2=(4*a^2-1)^2*b^2+a*(Y*(a*Y-2*(4*a^2-1)*b)) by unfold e; grind]
    exact Int.dvd_add (Int.dvd_mul_of_dvd_right hd) ⟨_,rfl⟩
  have h0 : (8*a^2-1)*(p-1)+e^2=2*(4*a^2-1)*b*e := by
    rw [← h]; unfold e; grind
  have h1 : ((8*a^2-1)*(p-1)+e^2)^2=4*(4*a^2-1)^2*e^2*((a^2-1)*p+1) := by
    rw [h0,← hb]; grind
  let z := 4*(p-1)-(4*a^2-5)*e^2
  have dz : a ∣ z := Int.dvd_sub (Int.dvd_mul_of_dvd_right hdiv) (Int.dvd_mul_of_dvd_right ediv)
  have l := lowerL ha ha2 hp (show 0 < e^2 by hpos) rfl dz (identity h1 rfl)
  by_cases he : e < 8*a
  · have k := Int.mul_self_lt_mul_self (Int.le_of_lt epos) he
    rw [show 8*a*(8*a)=64*a^2 by grind,show e*e=e^2 by grind] at k
    omega
  · exact Int.le_of_not_gt he

private theorem sharpAux {Y : Int} (ha : 5 ≤ a) (hp : 1 < p) (hb0 : a ≤ b) (hY : 0 ≤ Y)
    (hb : b^2=(a^2-1)*p+1) (hdiv : a ∣ p-1)
    (h : ((4*a^2-1)*b)^2-(a*Y)^2=(8*a^2-1)*(p-1)) :
    1+16*a^2*(4*a^2-5) ≤ p := by
  have he := gap ha hp hb0 hY hb hdiv h
  have ha2 : 25 ≤ a^2 := by
    have k := Int.mul_self_le_mul_self (show (0:Int) ≤ 5 by decide) ha
    rw [show a^2=a*a by grind]; omega
  have hy := Int.mul_nonneg (show 0 ≤ a by omega) hY
  have hs : 0 ≤ ((4*a^2-1)*b)^2 - (a*Y)^2 - 8*a*(2*(4*a^2-1)*b-8*a) := by
    rw [show ((4*a^2-1)*b)^2 - (a*Y)^2 - 8*a*(2*(4*a^2-1)*b-8*a) =
      ((4*a^2-1)*b-a*Y-8*a)*((4*a^2-1)*b+a*Y-8*a) by grind]
    exact Int.mul_nonneg (by omega) (by omega)
  rw [h] at hs
  have hpos1 : 0 < (8*a^2-1)*b-7*a := by
    have hm := Int.mul_le_mul_of_nonneg_right (show 8 ≤ 8*a^2-1 by omega) (show 0 ≤ b by omega)
    omega
  have hpos2 : a*(8*a^2-9) ≤ b := by
    have heq : (a^2-1)*((8*a^2-1)*(p-1)-8*a*(2*(4*a^2-1)*b-8*a)) =
        (b-a*(8*a^2-9))*((8*a^2-1)*b-7*a) := by
      calc
        _ = (8*a^2-1)*(b^2-a^2) - (a^2-1)*8*a*(2*(4*a^2-1)*b-8*a) := by rw [hb]; grind
        _ = _ := by grind
    have k := Int.mul_nonneg (show 0 ≤ a^2-1 by omega) hs
    rw [heq] at k
    have := Int.nonneg_of_mul_nonneg_left k hpos1
    omega
  have m0 : 0 < a^2-1 := by omega
  apply Int.le_of_mul_le_mul_left _ m0
  have sb := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < a*(8*a^2-9) by hpos)) hpos2
  rw [show a*(8*a^2-9)*(a*(8*a^2-9))=(a^2-1)*(1+16*a^2*(4*a^2-5))+1 by grind,
      show b*b=b^2 by grind,hb] at sb
  omega

/-- The exact lower bound from the H=1 branch.
The two square equations alone attain equality, so further improvements
require using additional cube conditions. -/
theorem sharp (ha : 5 ≤ a) (hp : 1 < p) (ha2 : a^2=m+1)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) (hh : CubeCongruence.H a p y = 1) :
    1+16*a^2*(4*a^2-5) ≤ p := by
  obtain ⟨hdiv,Y,hY,h⟩ := setup hp ha2 hb hn hh
  have hs : (b.natAbs : Int)^2=b^2 := by rcases Int.natAbs_eq b with k | k <;> grind
  have hs' : ((4*a^2-1)*(b.natAbs : Int))^2-(a*Y)^2=(8*a^2-1)*(p-1) := by
    rw [← h, show ((4*a^2-1)*(b.natAbs : Int))^2=(4*a^2-1)^2*((b.natAbs : Int)^2) by grind, hs]
    grind
  have haL : a ≤ (b.natAbs : Int) := by
    have k := Int.mul_self_le_mul_self (show (0:Int) ≤ 5 by decide) ha
    rw [show a*a=a^2 by grind] at k
    have hmp := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p by omega) (show 0 ≤ m by omega)
    rw [Int.mul_one] at hmp
    by_cases hlt : (b.natAbs : Int) < a
    · have e := Int.mul_self_lt_mul_self (show 0 ≤ (b.natAbs : Int) by omega) hlt
      rw [show (b.natAbs : Int)*b.natAbs=(b.natAbs : Int)^2 by grind,
          show a*a=a^2 by grind] at e
      omega
    · omega
  exact sharpAux ha hp haL hY (by rw [hs,hb,ha2]; grind) hdiv hs'

theorem bound64 (ha : 5 ≤ a) (hp : 1 < p) (ha2 : a^2=m+1)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) (hh : CubeCongruence.H a p y = 1) :
    64*m^2 < p := by
  have hs := sharp ha hp ha2 hb hn hh
  have haL := Int.mul_self_le_mul_self (show (0:Int) ≤ 5 by decide) ha
  rw [show a*a=a^2 by grind] at haL
  rw [ha2,show 1+16*(m+1)*(4*(m+1)-5)=64*m^2+48*m-15 by grind] at hs
  omega

theorem bound (ha : 5 ≤ a) (hp : 1 < p) (ha2 : a^2=m+1)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) (hh : CubeCongruence.H a p y = 1) :
    4*m^2 < p := by
  have hs := bound64 ha hp ha2 hb hn hh
  omega

theorem from_cube {q r c d e f g h : Int}
    (ha : 5 ≤ a) (hp : 1 < p) (ha2 : a^2=m+1)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1)
    (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (hH : CubeCongruence.H a p (CubeNorm.F p c d e f g h) = 1) :
    64*m^2 < p := bound64 ha hp ha2 hb (CubeNorm.norm hc hd he hf hg hh) hH

#print axioms sharp
#print axioms bound64
#print axioms bound
#print axioms from_cube

end CubeHOne

/-! ## CubeHSmall -/

/-! A purely integral bound for the first generator. -/
namespace CubeHSmall
open CubeNorm CubeCongruence
set_option maxHeartbeats 1000000
local macro "hpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

variable {a m p q r c d e f g h y : Int}

private theorem sq_le {x z : Int} (hx : 0 ≤ x) (hz : x ≤ z) : x^2 ≤ z^2 := by
  have k := Int.mul_self_le_mul_self hx hz
  rw [show x^2=x*x by grind,show z^2=z*z by grind]
  exact k

private theorem reH (ha : a^2=m+1) (p y : Int) :
    H a p y = 4*a*y-(4*m+3)*(p-1)+1 := by
  unfold H
  have eq : a*a=m+1 := by grind
  grind

theorem H_pos (hm : 3 ≤ m) (hp : 5*m < p) (pa : 0 < a)
    (ha : a^2=m+1) (hw : CubeInterval.window m p y) :
    0 < H a p y := by
  obtain ⟨py,hlo,_⟩ := hw
  have h1 := Int.mul_lt_mul_of_pos_left hlo (show 0 < m+1 by omega)
  rw [show (m+1)*(16*m*p^2*y^2) = m*p^2*(4*a*y)^2 by
    rw [show (4*a*y)^2=16*a^2*y^2 by grind,ha]; grind] at h1
  have k1 : 0 < p*(p-1)^2*(p-4*m-2) := by hpos
  have k2 : 0 < (m+1)*(p-1)^2 := by hpos
  have k3 : 0 < m*p*(2*(4*m+3)*(p-1)-p) := by
    have t := Int.mul_le_mul_of_nonneg_right (show 2 ≤ 2*(4*m+3) by omega)
      (show 0 ≤ p-1 by omega)
    hpos
  have e1 : (m+1)*((p-1)*((4*m+1)*p-1))^2 =
      m*p^2*((4*m+3)*(p-1)-1)^2 + p*(p-1)^2*(p-4*m-2)
      + (m+1)*(p-1)^2 + m*p*(2*(4*m+3)*(p-1)-p) := by grind
  rw [reH ha]
  apply Classical.byContradiction
  intro bad
  have w1 := sq_le (Int.le_of_lt (show 0 < 4*a*y by hpos))
    (show 4*a*y ≤ (4*m+3)*(p-1)-1 by omega)
  have w2 := Int.mul_le_mul_of_nonneg_left w1 (Int.le_of_lt (show 0 < m*p^2 by hpos))
  omega

private theorem capH {t : Int} (hm : 3 ≤ m) (hp : 5*m < p) (hm2 : p ≤ 4*m^2)
    (ht : t=3 ∨ t=4) (ha : a^2=m+1)
    (hu : 4*p*y^2*(4*m*p+t) < (p-1)^2*(4*m*p+t+(p-1))^2) :
    H a p y < t-1 := by
  have f1 : 0 < (4*m+3)*(p-1) := by hpos
  have f2 : 0 < 4*m*p := by hpos
  have f3 : 0 < (4*m+3) := by omega
  have h0 := Int.mul_lt_mul_of_pos_left hu (show 0 < 4*(m+1) by omega)
  rw [show 4*(m+1)*(4*p*y^2*(4*m*p+t))=p*(4*m*p+t)*(4*a*y)^2 by
    rw [show (4*a*y)^2=16*a^2*y^2 by grind,ha]; grind] at h0
  rw [reH ha]
  apply Classical.byContradiction
  intro bad
  have he := sq_le (show 0 ≤ (4*m+3)*(p-1)+(t-2) by omega)
    (show (4*m+3)*(p-1)+(t-2) ≤ 4*a*y by omega)
  have w := Int.mul_le_mul_of_nonneg_left he
    (Int.le_of_lt (show 0 < p*(4*m*p+t) by hpos))
  let K := 16*m^2*(t-2) + 8*m*(t-1) + t + 8 - 4*p
  have hk : 16*m ≤ K := by
    unfold K
    rcases ht with ht|ht <;> rw [ht] <;> omega
  have kz : 0 < p*K-4*(m+1)*(t-1)^2 := by
    have w1 := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ p by omega)
    have w2 := Int.mul_le_mul_of_nonneg_right (show 4 ≤ p by omega) (show 0 ≤ 16*m by omega)
    rcases ht with ht|ht <;> rw [ht] <;> omega
  have k1 : 0 < (p-1)^2*(p*K-4*(m+1)*(t-1)^2) := by hpos
  have k2 : 0 < 8*m*(t-2)*(4*m+3)*(p-1)*p := by hpos
  have k3 : 0 < p*(4*m*p+t)*(t-2)^2 := by hpos
  have k4 : 0 < 2*t*(t-2)*(4*m+3)*p*(p-1) := by hpos
  have id : p*(4*m*p+t)*((4*m+3)*(p-1)+(t-2))^2 =
      4*(m+1)*((p-1)^2*(4*m*p+t+(p-1))^2) +
      (p-1)^2*(p*K-4*(m+1)*(t-1)^2) +
      8*m*(t-2)*(4*m+3)*(p-1)*p +
      p*(4*m*p+t)*(t-2)^2 + 2*t*(t-2)*(4*m+3)*p*(p-1) := by
    unfold K
    grind
  omega

theorem upper_three (hm : 0 < m) (hp : 1 < p) (hq : p < q)
    (big : 4*p*q < r) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hh : h^2=m*p*q*r+1) :
    p*(e*d+c*f)^2 < (4*m*p+3)*h^2 := by
  have p0 : 0 < 4*p*q := by hpos
  have h1 := Int.mul_le_mul_of_nonneg_right (show 2*(p+1) ≤ 4*p by omega) (show 0 ≤ q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show p+1 ≤ q by omega) (show 0 ≤ r by omega)
  have h3 := Int.mul_lt_mul_of_pos_left (show 2*(p+1)*q < r by omega) (show 0 < q by omega)
  have k : 0 < 3*q*r-2*(p+1)*(q+r) := by
    have h4 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ q by omega)
      (Int.le_of_lt (show 0 < 2*(p+1)*q by hpos))
    rw [show 3*q*r-2*(p+1)*(q+r)=3*(q*r)-2*(p+1)*q-2*((p+1)*r) by grind]
    omega
  have eq : (4*m*p+3)*h^2 - p*(e*d+c*f)^2 = p*(e*d-c*f)^2 +
      m*p*(3*q*r-2*(p+1)*(q+r))+4*p*(m-1)+3 := by
    rw [show (e*d+c*f)^2 = 2*(e^2*d^2+c^2*f^2)-(e*d-c*f)^2 by grind,
      he,hd,hc,hf,hh]
    grind
  have k1 : 0 ≤ (e*d-c*f)^2 := by
    by_cases h : e*d-c*f ≥ 0
    · simpa using sq_le (x:=0) (by omega) h
    · rw [show (e*d-c*f)^2=(c*f-e*d)^2 by grind]
      exact Int.le_of_lt (Int.pow_pos (by omega))
  have k2 := Int.mul_nonneg (show 0 ≤ p by omega) k1
  have k3 : 0 < m*p*(3*q*r-2*(p+1)*(q+r)) := by hpos
  have k4 := Int.mul_nonneg (show 0 ≤ 4*p by omega) (show 0 ≤ m-1 by omega)
  omega

theorem large_r
    (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f)
    (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1)
    (hh : H a p (F p c d e f g h) = 2) :
    4*p*q < r := by
  let u := CubeGap.den p c d e f g h
  have hup : 0 < u := CubeGap.den_pos _ _ _ _ _ _ hp
  have huv : u ∣ H a p (F p c d e f g h)-1 :=
    H_mod _ (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  rw [hh] at huv
  have hu := Int.le_of_dvd (show (0:Int) < 2-1 by decide) huv
  obtain ⟨X,hX,_,hx⟩ := CubeGap.scaled g h hm hp hr pc pd pe pf hc hd he hf
  have hT : m^2*p*q*r < (d*e)^2 := by
    have ht : 0 < m*r := by hpos
    have hz : 0 < m*p*q := by hpos
    rw [show (d*e)^2=d^2*e^2 by grind,hd,he,
      show (m*r+1)*(m*p*q+1)=m^2*p*q*r+m*r+m*p*q+1 by grind]
    omega
  have h2 := (CubeGap.ratioBounds hm hp (by omega) (by omega) (Int.mul_pos pd pe)
    hup hX hT hx).2
  rw [show u=1 by omega] at h2
  have h3 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ X^2 by
    have t : 0 < X^2 := Int.pow_pos hX; omega)
      (Int.le_of_lt (show 0 < 4*p*q by hpos))
  simp only [Int.one_pow, Int.one_mul] at h2
  omega

theorem from_cube {b : Int}
    (pa : 5 ≤ a) (hm : 3 ≤ m) (hp : 5*m < p) (hq : p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    4*m^2 < p := by
  have hp1 : 1 < p := by omega
  have hp0 : 0 < p := by omega
  have hm0 : 0 < m := by omega
  have hw := CubeInterval.from_cube hm0 hp1 hq hr pc pd pe pf pg ph hc hd he hf hg hh
  have hlo := H_pos hm hp (by omega) ha hw
  by_cases hOne : H a p (F p c d e f g h) = 1
  · exact CubeHOne.bound pa hp1 ha hb (norm hc hd he hf hg hh) hOne
  apply Classical.byContradiction
  intro hsm
  have hm2 : p ≤ 4*m^2 := by omega
  let A := e*f+p*c*d
  let B := e*d+c*f
  have pA : 0 < A := Int.add_pos (by hpos) (by hpos)
  have pB : 0 < B := Int.add_pos (by hpos) (by hpos)
  have hAB : A^2-p*B^2=(p-1)^2 := by
    calc
      _ = (e^2-p*c^2)*(f^2-p*d^2) := by unfold A B; grind
      _ = _ := by rw [he,hf,hc,hd]; grind
  have hk : p*g^2-h^2=p-1 := by rw [hg,hh]; grind
  obtain ⟨py,_,hu⟩ := CubeInterval.relations hp1 pg ph pA pB hAB hk
  obtain ⟨bl,bu⟩ := CubeInterval.boundB hm0 hp1 hq hr pc pd pe pf hc hd he hf hg hh
  change 4*m*p*g^2 < B^2 at bl
  have hm' := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m by omega) (Int.le_of_lt hp0)
  have he1 : 4*m*p=4*(m*p) := by grind
  have hA : p-1 < 4*m*p := by omega
  have b0 : (p-1)*h^2 < p*B^2 := by
    calc
      _ < (p-1)*(p*g^2) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      _ = p*((p-1)*g^2) := by grind
      _ < _ := Int.mul_lt_mul_of_pos_left
        (Int.lt_trans (Int.mul_lt_mul_of_pos_right hA (Int.pow_pos pg)) bl) hp0
  have cap : ∀ t : Int, (t=3 ∨ t=4) → p*B^2 < (4*m*p+t)*h^2 →
      H a p (F p c d e f g h) < t-1 := by
    intro t ht htb
    exact capH hm hp hm2 ht ha
      (CubeInterval.upperF (by omega) (by omega) ph hp0 pB py b0 htb hu)
  have hi := cap 4 (Or.inr rfl) bu
  have ht : H a p (F p c d e f g h) = 2 := by omega
  have big := large_r hm0 hp1 hq hr pc pd pe pf hc hd he hf ht
  have hfin := cap 3 (Or.inl rfl) (upper_three hm0 hp1 hq big hc hd he hf hh)
  omega

#print axioms H_pos
#print axioms from_cube

end CubeHSmall

/-! ## CubeZDirect -/

/-!
A direct identity for Z. No Taylor expansion is needed here.
-/
namespace CubeZDirect
open CubeCongruence
set_option maxHeartbeats 1400000
local macro "zpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m a p b x y w z Y : Int}

def defect (m p b x : Int) := b * (4*m*b-L m p b x)

/-- Clear the quotients by the exact norm equations. -/
theorem direct (hm : m ≠ 0) (hp : p ≠ 0)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) :
    let w := defect m p b x
    let z := Z m a p b x y
    let Y := H a p y - 1
    p*m^2*((p-1)*z+Y^2) =
     w^2+((6*m-2)*p-8*m)*w+p*(m^2+8*m-(6*m-1)*p) := by
  dsimp only [Z, defect, L, H]
  rw [exact_Q hm hp hb hn]
  unfold Q
  grind

theorem linear (hm : m ≠ 0) (hp : p ≠ 0)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) :
    m*(8*m+6)*(H a p y-1) =
      p-1 - (N m p b x - Nstar m) + m*(Z m a p b x y-7) := by
  unfold Z Nstar
  rw [exact_Q hm hp hb hn, exact_N hp hb hn]
  grind

theorem balance (hp : p ≠ 0)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3)) :
    p*(N m p b x - Nstar m) =
      p*(8*m^2+7*m-1) - 8*m*defect m p b x + (4*m*b - L m p b x)^2 := by
  have t : (L m p b x)^2-16*m^2=p*N m p b x := by
    rw [exact_N hp hb hn,expand hb hn]
  unfold defect Nstar
  grind

#print axioms direct

private theorem force (hm : 100 ≤ m) (hp : 4*m^2 < p)
    (hw : 0 < w) (hw' : 10*w < 9*p)
    (he : p*m^2*((p-1)*z+Y^2) =
     w^2+((6*m-2)*p-8*m)*w+p*(m^2+8*m-(6*m-1)*p)) :
    z < 0 ∧ 9*p < 10*Y^2 := by
  have m100 := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind,show m*100=100*m by grind] at m100
  have hpp : 0 < p := by omega
  have ww := Int.mul_self_lt_mul_self (Int.le_of_lt hw) (show w < p by omega)
  rw [show w*w=w^2 by grind,show p*p=p^2 by grind] at ww
  have mp := Int.mul_le_mul_of_nonneg_left (show 100 ≤ p by omega) (show 0 ≤ m by omega)
  have t : 0 < (6*m-2)*p-8*m := by
    have u := Int.mul_le_mul_of_nonneg_right (show 1 ≤ 6*m-2 by omega) (show 0 ≤ p by omega)
    omega
  have h1 := Int.mul_lt_mul_of_pos_left hw' (show 0 < 6*m*p by zpos)
  have h2 : 0 < (2*p+8*m)*w := by zpos
  have h3 := Int.mul_lt_mul_of_pos_left (show m^2+8*m < p by omega) hpp
  have h4 := Int.mul_le_mul_of_nonneg_left hm (Int.le_of_lt (show 0 < p^2 by zpos))
  rw [show p*p=p^2 by grind] at h3
  rw [show p^2*100=100*p^2 by grind,show p^2*m=m*p^2 by grind] at h4
  rw [show 6*m*p*(10*w)=10*((6*m-2)*p-8*m)*w+10*((2*p+8*m)*w) by grind,
    show 6*m*p*(9*p)=54*(m*p^2) by grind,
    show 10*((6*m-2)*p-8*m)*w=10*(((6*m-2)*p-8*m)*w) by grind] at h1
  have eq : p*(m^2+8*m-(6*m-1)*p)=p*(m^2+8*m)-6*(m*p^2)+p^2 := by grind
  have t1 := Int.mul_pos t hw
  have t2 : 0 < p*(m^2+8*m) := by zpos
  have t3 : 0 < w^2 := by zpos
  have mn : p*m^2*((p-1)*z+Y^2) < 0 := by omega
  have pl : -6*(m*p^2) < p*m^2*((p-1)*z+Y^2) := by omega
  have hn : (p-1)*z+Y^2 < 0 := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < p*m^2 by zpos))
    rw [Int.mul_zero]
    exact mn
  have hz : z < 0 := by
    apply Classical.byContradiction
    intro bad
    have k := Int.mul_nonneg (show 0 ≤ p-1 by omega) (show 0 ≤ z by omega)
    have k' : 0 ≤ Y^2 := by
      by_cases a : Y=0
      · simp [a]
      by_cases b : 0 < Y
      · exact Int.le_of_lt (Int.pow_pos b)
      rw [show Y^2=(-Y)^2 by grind]
      exact Int.le_of_lt (Int.pow_pos (by omega))
    omega
  refine ⟨hz,?_⟩
  have h5 := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) (show 0 ≤ p-1 by omega)
  have hp100 : 100 ≤ p := by omega
  have h6 : -6*p < m*((p-1)*z+Y^2) := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < p*m by zpos))
    rw [show p*m*(-6*p)= -6*(m*p^2) by grind,← Int.mul_assoc (p*m) m,show p*m*m=p*m^2 by grind]
    exact pl
  have hh := Int.mul_le_mul_of_nonpos_right hm (show (p-1)*z+Y^2 ≤ 0 by omega)
  omega

private theorem accelerate (hm : 100 ≤ m) (hp : 0 < p)
    (hY : 0 ≤ Y) (hy : m*(8*m+6)*Y < p) (hy2 : 9*p < 10*Y^2) :
    56*m^4 < p := by
  have m2 : 0 < m^2 := by zpos
  have ym := Int.mul_le_mul_of_nonneg_right (show 8*m^2 ≤ m*(8*m+6) by
    rw [show m*(8*m+6)=8*m^2+6*m by grind]; omega) hY
  have ht := Int.mul_self_lt_mul_self
    (Int.mul_nonneg (show 0 ≤ 8*m^2 by omega) hY) (Int.lt_of_le_of_lt ym hy)
  rw [show 8*m^2*Y*(8*m^2*Y)=64*(m^4*Y^2) by grind] at ht
  have ht' := Int.mul_lt_mul_of_pos_left hy2 (show 0 < m^4 by zpos)
  rw [show m^4*(9*p)=9*(m^4*p) by grind,show m^4*(10*Y^2)=10*(m^4*Y^2) by grind] at ht'
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hp)
  rw [show 56*m^4*p=56*(m^4*p) by grind]
  have : 0 < m^4*p := by zpos
  omega

theorem large (hm : 100 ≤ m) (hp : 4*m^2 < p)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hY : 1 ≤ H a p y)
    (hw : 0 < defect m p b x) (hw' : 10*defect m p b x < 9*p) :
    Z m a p b x y < 0 ∧ 56*m^4 < p := by
  have hp0 : 0 < p := by omega
  have h := direct (by omega) (by omega) ha hb hn
  obtain ⟨hz,hy⟩ := force hm hp hw hw' h
  have bal := balance (by omega) hb hn
  have h1 := Int.mul_lt_mul_of_pos_left (show defect m p b x < p by omega)
    (show 0 < 8*m by omega)
  have sq : ∀ n : Int, 0 ≤ n^2 := by
    intro n
    by_cases h : n ≤ 0
    · rw [show n^2=n*n by grind]; exact Int.mul_nonneg_of_nonpos_of_nonpos h h
    exact Int.le_of_lt (Int.pow_pos (by omega))
  have h2 := sq (4*m*b-L m p b x)
  have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ m by omega) (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at t
  have h3 := Int.mul_le_mul_of_nonneg_left (show 8*m ≤ 8*m^2+7*m-1 by omega) (Int.le_of_lt hp0)
  rw [Int.mul_comm p (8*m)] at h3
  have h4 : 0 < N m p b x - Nstar m := Int.pos_of_mul_pos_right (by omega) hp0
  have h5 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ m by omega)
    (show Z m a p b x y - 7 ≤ 0 by omega)
  have h6 := linear (a:=a) (by omega) (by omega) hb hn
  exact ⟨hz,accelerate hm hp0 (by omega) (by omega) hy⟩

#print axioms large

end CubeZDirect

/-! ## CubeHOneNE -/

/-! Two-sided bounds for E², with 0 < p(q+r)/(qr) < 1. -/
namespace CubeNE
set_option maxHeartbeats 900000
local macro "nepos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {X Y A B n k p q r m u v c d e f g h : Int}

private theorem transfer
    (hy : 0 < Y) (hb : 0 < B) (hx : n*Y < X)
    (ha : n*B < A) (hn : 0 < n) (ht : A*Y < B*X) :
    (A-n*B)^2*X*Y < (X-n*Y)^2*A*B := by
  have hxa := Int.mul_lt_mul ha (Int.le_of_lt hx) (show 0 < n*Y by nepos)
    (Int.le_of_lt (Int.lt_trans (by nepos) ha))
  have hx' : 0 < X*A-n^2*Y*B := by
    rw [show n*B*(n*Y) = n^2*Y*B by grind,Int.mul_comm A X] at hxa
    omega
  have z : 0 < (B*X-A*Y)*(X*A-n^2*Y*B) := by nepos
  have eq : (X-n*Y)^2*A*B - (A-n*B)^2*X*Y = (B*X-A*Y)*(X*A-n^2*Y*B) := by grind
  omega

private theorem lower
    (hy : 0 < Y) (hb : 0 < B) (hx : n*Y < X)
    (ha : n*B < A) (hn : 0 < n) (ht : A*Y < B*X)
    (hk : n^2*(X-n*Y)^2 < k*X*Y) :
    n^2*(A-n*B)^2 < k*A*B := by
  have hp := Int.mul_lt_mul_of_pos_left (transfer hy hb hx ha hn ht) (show 0 < n^2 by nepos)
  have hpA : 0 < A := Int.lt_trans (by nepos) ha
  have hpX : 0 < X := Int.lt_trans (by nepos) hx
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hpX hy))
  calc
    _ = n^2*((A-n*B)^2*X*Y) := by grind
    _ < n^2*((X-n*Y)^2*A*B) := hp
    _ = n^2*(X-n*Y)^2*(A*B) := by grind
    _ < k*X*Y*(A*B) := Int.mul_lt_mul_of_pos_right hk (by nepos)
    _ = _ := by grind

private theorem upper
    (hy : 0 < Y) (hb : 0 < B) (hx : n*Y < X)
    (ha : n*B < A) (hn : 0 < n) (ht : X*B < Y*A)
    (hk : k*X*Y ≤ n^2*(X-n*Y)^2) :
    k*A*B < n^2*(A-n*B)^2 := by
  have hp := Int.mul_lt_mul_of_pos_left (transfer hb hy ha hx hn ht) (show 0 < n^2 by nepos)
  have hpA : 0 < A := Int.lt_trans (by nepos) ha
  have hpX : 0 < X := Int.lt_trans (by nepos) hx
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hpX hy))
  calc
    _ = k*X*Y*(A*B) := by grind
    _ ≤ n^2*(X-n*Y)^2*(A*B) := Int.mul_le_mul_of_nonneg_right hk (Int.le_of_lt (by nepos))
    _ = n^2*((X-n*Y)^2*A*B) := by grind
    _ < n^2*((A-n*B)^2*X*Y) := hp
    _ = _ := by grind
private theorem relations {A B : Int} (hp : 1 < p) (pg : 0 < g) (ph : 0 < h)
    (pa : 0 < A) (pb : 0 < B) (hn : A^2-p*B^2=(p-1)^2)
    (hk : p*g^2-h^2 = p-1) :
    let x := p*g*B-h*A
    let y := g*A-h*B
    0 < y ∧ 2*B*g*x = (p-1)*(B^2-(p-1)*g^2)+y^2 ∧
    2*p*B*h*y = (p-1)*(p*B^2+(p-1)*h^2)-x^2 := by
  intro x y
  have z : y*(g*A+h*B) = g^2*(A^2-p*B^2)+(p*g^2-h^2)*B^2 := by unfold y; grind
  have l : y^2-2*B*g*x = g^2*(A^2-p*B^2)-(p*g^2-h^2)*B^2 := by unfold x y; grind
  have u : x^2+2*p*B*h*y = p*B^2*(p*g^2-h^2)+h^2*(A^2-p*B^2) := by unfold x y; grind
  rw [hn,hk] at z l u
  refine ⟨Int.pos_of_mul_pos_left ?_ (Int.add_pos (Int.mul_pos pg pa) (Int.mul_pos ph pb)),?_,?_⟩
  · rw [z]
    exact Int.add_pos (by nepos) (by nepos)
  · grind
  · grind


private theorem localBound
    (hp : 1 < p) (pg : 0 < g) (ph : 0 < h)
    (pa : 0 < A) (pb : 0 < B) (hn : A^2-p*B^2=(p-1)^2)
    (hk : p*g^2-h^2 = p-1) (hB : (p-1)*g^2 < B^2) :
    let x := p*g*B-h*A
    0 < x ∧ (p-1)^2*(B^2-(p-1)*g^2)^2 < 4*x^2*B^2*g^2 ∧
    4*x^2*(p*B^2)*h^2 ≤ (p-1)^2*(p*B^2-(p-1)*h^2)^2 := by
  intro x
  let y := g*A-h*B
  obtain ⟨py,l,t⟩ := relations hp pg ph pa pb hn hk
  change 0 < y at py
  change 2*B*g*x = (p-1)*(B^2-(p-1)*g^2)+y^2 at l
  change 2*p*B*h*y = (p-1)*(p*B^2+(p-1)*h^2)-x^2 at t
  have nn : x^2-p*y^2 = (A^2-p*B^2)*(h^2-p*g^2) := by unfold x y; grind
  rw [hn,show h^2-p*g^2= -(p-1) by omega] at nn
  have h1 : (p-1)*(B^2-(p-1)*g^2) < 2*B*g*x := by
    have y2 : 0 < y^2 := by nepos
    omega
  have p1 : 0 < (p-1)*(B^2-(p-1)*g^2) := by nepos
  have h2 : 2*p*B*h*y ≤ (p-1)*(p*B^2+(p-1)*h^2) := by have := Int.sq_nonneg x; omega
  refine ⟨Int.pos_of_mul_pos_right (Int.lt_trans p1 h1) (by nepos),?_,?_⟩
  · have e1 := Int.mul_self_lt_mul_self (Int.le_of_lt p1) h1
    rw [show (p-1)*(B^2-(p-1)*g^2)*((p-1)*(B^2-(p-1)*g^2)) =
      (p-1)^2*(B^2-(p-1)*g^2)^2 by grind,show 2*B*g*x*(2*B*g*x)=4*x^2*B^2*g^2 by grind] at e1
    exact e1
  · have e2 := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < 2*p*B*h*y by nepos)) h2
    have w : (p-1)^2*(p*B^2-(p-1)*h^2)^2-4*x^2*(p*B^2)*h^2 =
        (p-1)*(p*B^2+(p-1)*h^2)*((p-1)*(p*B^2+(p-1)*h^2))-2*p*B*h*y*(2*p*B*h*y) := by
      rw [show x^2=p*y^2+(p-1)^2*(-(p-1)) by omega]
      grind
    omega

private theorem Jsmall {J : Int} (hm : 0 < m) (hp : 1 < p) (hq : 2*p < q) (hr : q < r)
    (hj : J*B=m*(p-1)*(r-q)) (hb : 4*m^2*p*q*r < B^2) : J^2 < r := by
  have hl : m*(p-1)*(r-q) < m*p*r := by
    have hl' := Int.mul_lt_mul (show p-1 < p by omega) (show r-q ≤ r by omega) (by omega) (by omega)
    rw [Int.mul_assoc,Int.mul_assoc m p r]
    exact Int.mul_lt_mul_of_pos_left hl' hm
  have hc : 0 < 4*m^2*p*q*r := by nepos
  have he := Int.mul_self_lt_mul_self (Int.le_of_lt (show 0 < m*(p-1)*(r-q) by nepos)) hl
  apply Int.lt_of_mul_lt_mul_right _ (show 0 ≤ B^2 by omega)
  calc
    _ = (J*B)*(J*B) := by grind
    _ < m*p*r*(m*p*r) := by rw [hj]; exact he
    _ = m^2*p*r^2*p := by grind
    _ < m^2*p*r^2*(4*q) := Int.mul_lt_mul_of_pos_left (by omega) (by nepos)
    _ = r*(4*m^2*p*q*r) := by grind
    _ < _ := Int.mul_lt_mul_of_pos_left hb (by omega)

private theorem bBounds (hm : 2 < m) (hp : 30 < p) (hq : 2*p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g)
    (hc : c^2 = m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (hu : u=p*(q+r)) (hv : v=q*r) (huv : u < v) :
    let A := 4*m*p*p*v+2*p*u
    let B := e*d+c*f
    (p-1)*g^2 < B^2 ∧
    A*g^2 < p*v*B^2 ∧ (p*B^2)*(p*v)<h^2*(A+2*u) := by
  intro A B
  let J := c*f-d*e
  have hj : J*B=m*(p-1)*(r-q) := CubeNorm.second_factor hc hd he hf
  have ep : 0 < e*d := by nepos
  have hde : m*p*g^2 < (e*d)^2 := by
    have h1 : 0 < m*p*(q-1) := by nepos
    have h2 : 0 < m*r := by nepos
    have eq : (e*d)^2 = m*p*g^2 + m*p*(q-1) + m*r + 1 := by
      rw [show (e*d)^2=e^2*d^2 by grind,he,hd,hg]
      grind
    omega
  have pB : 0 < B := Int.add_pos ep (by nepos)
  have jp : 0 < J := Int.pos_of_mul_pos_left (by rw [hj]; nepos) pB
  have hB : 4*m*p*g^2 < B^2 := by
    have k : 2*(e*d) < B := by
      unfold B; unfold J at jp; rw [Int.mul_comm d e] at jp; omega
    have j := Int.mul_self_lt_mul_self (show 0 ≤ 2*(e*d) by omega) k
    rw [show 2*(e*d)*(2*(e*d)) = 4*(e*d)^2 by grind,show B*B=B^2 by grind] at j
    rw [show 4*m*p*g^2=4*(m*p*g^2) by grind]; omega
  have k1 : 0 < m*p := by nepos
  have hB0 : 4*m^2*p*q*r < B^2 := by
    rw [hg,show 4*m*p*(m*q*r+1)=4*m^2*p*q*r+4*(m*p) by grind] at hB
    omega
  have js := Jsmall (by omega) (by omega) hq hr hj hB0
  have eB : B^2 = 4*m^2*p*q*r+2*m*(p+1)*(q+r)+4-J^2 := by
    have eq : B^2+J^2=2*(e^2*d^2+c^2*f^2) := by unfold B J; grind
    rw [he,hd,hc,hf] at eq
    grind
  have pu : 0 < u := by rw [hu]; nepos
  have pv : 0 < v := by omega
  refine ⟨?_,?_,?_⟩
  · have h1 := Int.mul_lt_mul_of_pos_right (show 1 < 4*m by omega) (show 0 < p by omega)
    rw [Int.one_mul] at h1
    exact Int.lt_trans (Int.mul_lt_mul_of_pos_right (show p-1 < 4*m*p by omega)
      (Int.pow_pos pg)) hB
  · have k2 : 0 < 2*m*(q-2*p) := by nepos
    have k3 := Int.mul_lt_mul_of_pos_right (show 1 < 2*m by omega) (show 0 < r by omega)
    rw [Int.one_mul] at k3
    have k4 : 0 < 2*m*(q-2*p)+2*m*r-J^2 := by omega
    have k5 := Int.mul_pos pv k4
    have k6 : 0 < p*(v*(2*m*(q-2*p)+2*m*r-J^2)+4*v-2*u) := by nepos
    have eq : p*v*B^2 - A*g^2 = p*(v*(2*m*(q-2*p)+2*m*r-J^2)+4*v-2*u) := by
      unfold A; rw [eB,hg,hu,hv]; grind
    omega
  · have k2 : 0 < p^2*v*J^2 := by nepos
    have k3 : 0 < 4*p^2*v*(m-1) := by nepos
    have k4 : 0 < 2*(p+1)*u := by nepos
    have eq : h^2*(A+2*u)-(p*B^2)*(p*v)=p^2*v*J^2+4*p^2*v*(m-1)+2*(p+1)*u := by
      unfold A; rw [eB,hh,hu,hv]; grind
    omega

theorem bounds
    (hm : 2 < m) (hp : 30 < p) (hq : 2*p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hc : c^2 = m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (hu : u=p*(q+r)) (hv : v=q*r) (huv : u < v) :
    let x := CubeNorm.E p c d e f g h
    let a := 4*m*p*p*v+2*p*u
    let a' := 4*m*p*p*v+2*(p+1)*u
    0 < x ∧ (p-1)^2*(a-(p-1)*(p*v))^2 < 4*x^2*a*(p*v) ∧
    4*x^2*a'*(p*v) < (p-1)^2*(a'-(p-1)*(p*v))^2 := by
  intro x a a'
  let A := e*f+p*c*d
  let B := e*d+c*f
  have pA : 0 < A := Int.add_pos (by nepos) (by nepos)
  have pB : 0 < B := Int.add_pos (by nepos) (by nepos)
  have hAB : A^2-p*B^2=(p-1)^2 := by
    calc
      _ = (e^2-p*c^2)*(f^2-p*d^2) := by unfold A B; grind
      _ = _ := by rw [he,hf,hc,hd]; grind
  have hk : p*g^2-h^2=p-1 := by rw [hg,hh]; grind
  obtain ⟨hL,hM,hR⟩ := bBounds hm hp hq hr pc pd pe pf pg hc hd he hf hg hh hu hv huv
  change (p-1)*g^2 < B^2 at hL
  change a*g^2 < p*v*B^2 at hM
  change p*B^2*(p*v)<h^2*(a+2*u) at hR
  have hp1 : 1 < p := by omega
  obtain ⟨px,lo,hi⟩ := localBound hp1 pg ph pA pB hAB hk hL
  have pu : 0 < u := by rw [hu]; nepos
  have pv : 0 < v := by omega
  have pvp : 0 < p*v := by nepos
  have ppg : 0 < p-1 := by omega
  have h4 : (p-1)*(p*v)<a := by
    have hh1 : 0 < 2*p*u := by nepos
    have hmp := Int.mul_lt_mul_of_pos_right (show 1 < 4*m by omega) (show 0 < p by omega)
    rw [Int.one_mul] at hmp
    have hmp' := Int.mul_lt_mul_of_pos_right (show p-1 < 4*m*p by omega) pvp
    rw [show 4*m*p*(p*v)=4*m*p*p*v by grind] at hmp'
    unfold a
    omega
  have h5 : (p-1)*h^2 < p*B^2 := by
    calc
      _ < (p-1)*(p*g^2) := Int.mul_lt_mul_of_pos_left (by omega) ppg
      _ = p*((p-1)*g^2) := by grind
      _ < _ := Int.mul_lt_mul_of_pos_left hL (by omega)
  rw [show a'=a+2*u by unfold a a'; grind]
  exact ⟨px, lower (Int.pow_pos pg) pvp hL h4 ppg hM lo,
    upper (Int.pow_pos ph) pvp h5 (by omega) ppg hR hi⟩

#print axioms bounds

end CubeNE


/-! ## CubeHOneNPoly -/
namespace CubeNPoly
export CubeNSPoly (scale center pt xa expr D gLo gHi envelope approach)
end CubeNPoly

/-! ## CubeHOneNBounds -/

/-! A uniform integer error bound for N_p and a narrow bound for L_p. -/
namespace CubeNBounds
open CubeNPoly
set_option maxHeartbeats 1000000
local macro "nbpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

variable {m p q r u v b c d e f g h x L N K C : Int}

private theorem root_lt {X Y k : Int} (hy : 0 < Y) (hk : 0 < k)
    (hs : X^2*k < Y^2*k) : X < Y := by
  have h := Int.lt_of_mul_lt_mul_right hs (Int.le_of_lt hk)
  by_cases w : Y ≤ X
  · have z := Int.mul_self_le_mul_self (Int.le_of_lt hy) w
    rw [show X^2=X*X by grind,show Y^2=Y*Y by grind] at h
    omega
  · omega

private theorem lowE (hm : 2 < m) (hp : 30 < p) (hu : 0 < u) (hv : u < v)
    (hx : 0 < x) (hb : b^2=m*p+1)
    (he : (p-1)^2*(xa m p u v 0-(p-1)*(p*v))^2 < 4*x^2*xa m p u v 0*(p*v)) :
    pt m p u v 1*b < 4*m*scale m p v*x := by
  have h1 := (approach hm hp hu hv).1
  unfold expr at h1
  have ts : 0 < scale m p v := by unfold scale; nbpos
  have px : 0 < xa m p u v 0 := Int.add_pos (by nbpos) (by nbpos)
  apply root_lt (by nbpos) (show 0 < xa m p u v 0*(p*v) by nbpos)
  calc
    _ = pt m p u v 1 ^ 2*(m*p+1)*xa m p u v 0*(p*v) := by rw [←hb]; grind
    _ < 4*m^2*(scale m p v)^2*(p-1)^2*(xa m p u v 0-(p-1)*(p*v))^2 := by omega
    _ = 4*m^2*(scale m p v)^2*((p-1)^2*(xa m p u v 0-(p-1)*(p*v))^2) := by grind
    _ < 4*m^2*(scale m p v)^2*(4*x^2*xa m p u v 0*(p*v)) := Int.mul_lt_mul_of_pos_left he (by nbpos)
    _ = _ := by grind

private theorem highE (hm : 2 < m) (hp : 30 < p) (hu : 0 < u) (hv : u < v)
    (pb : 0 < b) (hb : b^2=m*p+1)
    (he : 4*x^2*xa m p u v 1*(p*v) < (p-1)^2*(xa m p u v 1-(p-1)*(p*v))^2) :
    4*m*scale m p v*x < pt m p u v (-2)*b := by
  have h1 := (approach hm hp hu hv).2
  unfold expr at h1
  have ts : 0 < scale m p v := by unfold scale; nbpos
  have px : 0 < xa m p u v 1 := Int.add_pos (by nbpos) (by nbpos)
  have pc := (envelope hm hp hu hv).2.2.1
  have pcc : 0 < pt m p u v (-2) := by
    have p1 : 0 < m*v := by nbpos
    rw [show pt m p u v (-2)=pt m p u v 1+12*(m*v) by unfold pt;grind]
    omega
  apply root_lt (by nbpos) (show 0 < xa m p u v 1*(p*v) by nbpos)
  calc
    _ = 4*m^2*(scale m p v)^2*(4*x^2*xa m p u v 1*(p*v)) := by grind
    _ < 4*m^2*(scale m p v)^2*((p-1)^2*(xa m p u v 1-(p-1)*(p*v))^2) :=
      Int.mul_lt_mul_of_pos_left he (by nbpos)
    _ = 4*m^2*(scale m p v)^2*(p-1)^2*(xa m p u v 1-(p-1)*(p*v))^2 := by grind
    _ < pt m p u v (-2) ^ 2*(m*p+1)*xa m p u v 1*(p*v) := by omega
    _ = _ := by rw [←hb]; grind

private theorem loN (hm : 2 < m) (hp : 30 < p) (hu : 0 < u) (hv : u < v)
    (pb : 0 < b) (hb : b^2=m*p+1)
    (h : (D m u v*p-8*m*v)*b < 4*m*p*v*L) :
    p*(D m u v)^2-144*m^3*v^2 < 16*m*v^2*L^2 := by
  obtain ⟨h1,_,_,h4⟩ := envelope hm hp hu hv
  unfold gLo at h1
  have h2 := Int.mul_self_lt_mul_self (Int.le_of_lt (Int.mul_pos h4 pb)) h
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < m*p^2 by nbpos))
  calc
    _ < (m*p+1)*(D m u v*p-8*m*v)^2 := by omega
    _ = (D m u v*p-8*m*v)*b*((D m u v*p-8*m*v)*b) := by rw [← hb]; grind
    _ < _ := h2
    _ = _ := by grind

private theorem hiN (hm : 2 < m) (hp : 30 < p) (hu : 0 < u) (hv : u < v)
    (hL : 0 < L) (hb : b^2=m*p+1)
    (h : 4*m*p*v*L < (D m u v*p+4*m*v)*b) :
    16*m*v^2*L^2 < p*(D m u v)^2+656*m^3*v^2 := by
  have h1 := (envelope hm hp hu hv).2.1
  unfold gHi at h1
  have h2 := Int.mul_self_lt_mul_self (Int.le_of_lt (show 0 < 4*m*p*v*L by nbpos)) h
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < m*p^2 by nbpos))
  calc
    _ = 4*m*p*v*L*(4*m*p*v*L) := by grind
    _ < _ := h2
    _ = (m*p+1)*(D m u v*p+4*m*v)^2 := by rw [← hb]; grind
    _ < _ := by omega

/-- For t=u/v=p/q+p/r<1, R=L/b lies between
4m-1/(2m)-(1+1/(4m))t-2/p and 4m-1/(2m)-(1+1/(4m))t+1/p.
The error in N is less than 25m²/p. No large absolute cutoff is assumed. -/
theorem from_cube
    (hm : 2 < m) (hp : 30 < p) (hq : 2*p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (hu : u=p*(q+r)) (hv : v=q*r) (huv : u < v) :
    let x := CubeNorm.E p c d e f g h
    let L := CubeCongruence.L m p b x
    let D := CubeNPoly.D m u v
    let N := CubeCongruence.N m p b x
    (D*p-8*m*v)*b < 4*m*p*v*L ∧ 4*m*p*v*L < (D*p+4*m*v)*b ∧ 0 < L ∧
    -400*m^3*v^2 < p*(16*m*v^2*N-D^2) ∧ p*(16*m*v^2*N-D^2) < 400*m^3*v^2 := by
  intro x L C N
  have pu : 0 < u := by rw [hu]; nbpos
  have pv : 0 < v := by omega
  obtain ⟨px,h1,h2⟩ := CubeNE.bounds hm hp hq hr pc pd pe pf pg ph hc hd he hf hg hh hu hv huv
  have he1 := lowE hm hp pu huv px hb (by unfold xa; simpa only [Int.add_zero] using h1)
  have he2 := highE (x:=x) hm hp pu huv pb hb h2
  have e1 : pt m p u v 1*b-4*m*scale m p v*x = 4*m*p*v*L-(C*p+4*m*v)*b := by
    unfold pt scale center L C D CubeCongruence.L
    grind
  have e2 : pt m p u v (-2)*b - 4*m*scale m p v*x = 4*m*p*v*L-(C*p-8*m*v)*b := by
    unfold pt scale center L C D CubeCongruence.L
    grind
  change pt m p u v 1*b < 4*m*scale m p v*x at he1
  have left : (C*p-8*m*v)*b < 4*m*p*v*L := by omega
  have right : 4*m*p*v*L < (C*p+4*m*v)*b := by omega
  have k : 0 < C*p-8*m*v := (envelope hm hp pu huv).2.2.2
  have pl : 0 < L := Int.pos_of_mul_pos_right (Int.lt_trans (Int.mul_pos k pb) left) (by nbpos)
  have lo := loN hm hp pu huv pb hb left
  have hi := hiN hm hp pu huv pl hb right
  change p*C^2-144*m^3*v^2 < 16*m*v^2*L^2 at lo
  change 16*m*v^2*L^2 < p*C^2+656*m^3*v^2 at hi
  have hdiv : p ∣ L^2-16*m^2 := (CubeCongruence.exact_divisions
     (show p ≠ 0 by omega) hb (CubeNorm.norm hc hd he hf hg hh)).1
  have eN : p*N=L^2-16*m^2 := Int.mul_ediv_cancel_of_dvd hdiv
  have eq : p*(16*m*v^2*N-C^2) = 16*m*v^2*L^2-p*C^2-256*(m^3*v^2) := by
    rw [show p*(16*m*v^2*N-C^2)=16*m*v^2*(p*N)-p*C^2 by grind,eN]
    grind
  rw [show 144*m^3*v^2=144*(m^3*v^2) by grind] at lo
  rw [show 656*m^3*v^2=656*(m^3*v^2) by grind] at hi
  rw [show -400*m^3*v^2= -400*(m^3*v^2) by grind,show 400*m^3*v^2=400*(m^3*v^2) by grind]
  exact ⟨left,right,pl,by omega,by omega⟩

#print axioms from_cube

theorem small_aux (hm : 3 ≤ m) (pm : 400*m < p) (pb : 0 < b) (hb : b^2=m*p+1)
    (pu : 0 < u) (ht : 4*m*u < v)
    (left : (D m u v*p-8*m*v)*b < 4*m*p*v*L)
    (right : 4*m*p*v*L < (D m u v*p+4*m*v)*b) :
    0 < b*(4*m*b-L) ∧ 10*(b*(4*m*b-L)) < 9*p := by
  have ht1 := Int.mul_le_mul_of_nonneg_right (show 12 ≤ 4*m by omega) (Int.le_of_lt pu)
  have pv : 0 < v := by omega
  have hscale : 0 < 4*m*p*v := by nbpos
  have h1 : 0 < 2*p*v+(4*m+1)*p*u-4*m*v := by
    have k : 0 < (4*m+1)*p*u := by nbpos
    have b0 := Int.mul_lt_mul_of_pos_right (show 4*m < 2*p by omega) pv
    omega
  have h2 : 2*(2*p*v+(4*m+1)*p*u+8*m*v) < 7*p*v := by
    have q1 := Int.mul_lt_mul_of_pos_left
      (show 4*(4*m*u+u) < 5*v by omega) (show 0 < p by omega)
    have q2 := Int.mul_lt_mul_of_pos_right (show 32*m < p by omega) pv
    have e1 : p*(4*(4*m*u+u))=4*((4*m+1)*p*u) := by grind
    have e2 : p*(5*v)=5*(p*v) := by grind
    have e3 : 32*m*v=4*(8*m*v) := by grind
    rw [show 2*p*v=2*(p*v) by grind,show 7*p*v=7*(p*v) by grind]
    omega
  have h3 : 0 < 4*m*b-L := by
    have hl := Int.mul_pos h1 pb
    have heq : (2*p*v+(4*m+1)*p*u-4*m*v)*b =
        4*m*p*v*(4*m*b)-(D m u v*p+4*m*v)*b := by unfold D; grind
    have hlt : 4*m*p*v*L < 4*m*p*v*(4*m*b) := by omega
    have := Int.lt_of_mul_lt_mul_left hlt (Int.le_of_lt hscale)
    omega
  refine ⟨Int.mul_pos pb h3,?_⟩
  have h4 : 2*(4*m*p*v)*(4*m*b-L) < 7*p*v*b := by
    have k := Int.mul_lt_mul_of_pos_right h2 pb
    have eq : 2*(4*m*p*v)*(4*m*b-L) =
        2*(2*p*v+(4*m+1)*p*u+8*m*v)*b-2*(4*m*p*v*L-(D m u v*p-8*m*v)*b) := by
      unfold D; grind
    omega
  have h5 : 8*m*(4*m*b-L) < 7*b := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (show 0 < p*v by nbpos))
    rw [show 8*m*(4*m*b-L)*(p*v)=2*(4*m*p*v)*(4*m*b-L) by grind,
        show 7*b*(p*v)=7*p*v*b by grind]
    exact h4
  have mp := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m by omega) (show 0 ≤ p by omega)
  rw [Int.one_mul] at mp
  have h6 := Int.mul_lt_mul_of_pos_right h5 pb
  rw [show 7*b*b=7*b^2 by grind,hb,show 8*m*(4*m*b-L)*b=8*(m*(b*(4*m*b-L))) by grind] at h6
  apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ m by omega)
  rw [show m*(10*(b*(4*m*b-L)))=10*(m*(b*(4*m*b-L))) by grind,show m*(9*p)=9*(m*p) by grind]
  omega

theorem small_x
    (hm : 100 ≤ m) (hp : 4*m^2 < p) (hq : 8*m*p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    let x := CubeNorm.E p c d e f g h
    let L := CubeCongruence.L m p b x
    0 < b*(4*m*b-L) ∧ 10*(b*(4*m*b-L)) < 9*p := by
  intro x L
  have hm2 := Int.mul_self_le_mul_self (show (0:Int) ≤ 100 by decide) hm
  rw [show m*m=m^2 by grind] at hm2
  have hq1 := Int.mul_lt_mul_of_pos_right (show 2 < 8*m by omega) (show 0 < p by omega)
  have hq2 : 2*p < q := by omega
  have hr0 : 0 < r := by omega
  have hq0 : 0 < q := by omega
  have pu : 0 < p*(q+r) := by nbpos
  have ht : 4*m*(p*(q+r)) < q*r := by
    have t1 := Int.mul_lt_mul_of_pos_right hq hr0
    have t2 := Int.mul_lt_mul_of_pos_right (show 8*m*p < r by omega) hq0
    rw [Int.mul_comm r q] at t2
    rw [show 8*m*p*r=2*(4*m*p*r) by grind] at t1
    rw [show 8*m*p*q=2*(4*m*p*q) by grind] at t2
    rw [show 4*m*(p*(q+r))=4*m*p*q+4*m*p*r by grind]
    omega
  have huv := Int.lt_trans (show p*(q+r) < 4*m*(p*(q+r)) by
    have := Int.mul_lt_mul_of_pos_right (show 1 < 4*m by omega) pu
    rw [Int.one_mul] at this;exact this) ht
  have res := from_cube (by omega) (by omega) hq2 hr pb pc pd pe pf pg ph hb hc hd he hf hg hh rfl rfl huv
  have hm1 := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ m by omega)
  rw [show m*100=100*m by grind,show m*m=m^2 by grind] at hm1
  have pm : 400*m < p := by omega
  exact small_aux (by omega) pm pb hb pu ht res.1 res.2.1

#print axioms small_x

end CubeNBounds


/-! ## CubeHeight -/

/-!
# Height reduction for a multiplicative cube

All calculations use signed integers. If r is at least 100mpq, the
generators must satisfy one of two specific separation conditions.
No approximate real-number operations are used.
-/
namespace CubeHeight
set_option maxHeartbeats 1200000
local macro "posh" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

variable {m p q r P S M X D Y j k L A B W : Int}

private theorem sql {x y : Int} (hx : 0 < x) (h : x < y) : x^2 < y^2 := by
  have u := Int.mul_self_lt_mul_self (Int.le_of_lt hx) h
  rw [show x^2=x*x by grind,show y^2=y*y by grind]
  exact u

/-- First reduction on the four vertices with common factor mr. -/
theorem face {d f g h : Int}
    (hM : 0 < M) (hp : 1 < p) (hq : 1 < q)
    (hdp : 0 < d) (hfp : 0 < f) (hgp : 0 < g) (hhp : 0 < h)
    (hd : d^2=M+1) (hf : f^2=M*p+1) (hg : g^2=M*q+1) (hh : h^2=M*(p*q)+1)
    (hP : P = p*q) (hS : S = p+q) (hsize : S+3 < P) :
    let D := d*h-f*g
    let Y := d*h+f*g
    0 < D ∧ 0 < Y ∧ D*Y=M*(P-S+1) ∧
    4*P*M^2 < Y^2 ∧ Y^2 < 4*P*M^2+4*P*M := by
  intro D Y
  have hY : 0 < Y := Int.add_pos (by posh) (by posh)
  have he : D*Y=M*(P-S+1) := by
    calc
      _ = d^2*h^2-f^2*g^2 := by unfold D Y; grind
      _ = _ := by rw [hd,hf,hg,hh,hP,hS]; grind
  have hD : 0 < D := Int.pos_of_mul_pos_left (by rw [he]; posh) hY
  refine ⟨hD,hY,he,?_,?_⟩
  · have hlt : 2*(f*g) < Y := by unfold D at hD; unfold Y; omega
    have h1 := sql (by posh) hlt
    have h2 : (2*(f*g))^2 = 4*P*M^2 + 4*(M*S) + 4 := by
      rw [show (2*(f*g))^2=4*f^2*g^2 by grind,hf,hg,hP,hS]
      grind
    have h3 : 0 < M*S := by posh
    omega
  · have h1 : Y^2 + D^2 = 4*P*M^2 + 2*(P+S+1)*M + 4 := by
      calc
        _ = 2*(d^2*h^2+f^2*g^2) := by unfold Y D; grind
        _ = _ := by rw [hd,hf,hg,hh,hP,hS]; grind
    have h2 := Int.mul_le_mul_of_nonneg_right (show 2*(P+S+1)+4 ≤ 4*P by omega) (Int.le_of_lt hM)
    rw [Int.add_mul] at h2
    have h3 : 0 < D^2 := by posh
    omega

private theorem defect (hM : 0 < M) (hS : 1 < S) (hs : S+3 < P)
    (hd : 0 < D) (he : D*Y=M*(P-S+1))
    (hl : 4*P*M^2 < Y^2) (hu : Y^2 < 4*P*M^2+4*P*M)
    (hL : L = (P-S+1)^2-4*P*D^2) :
    0 < L ∧ L*M < P^2 := by
  have hd2 : 0 < D^2 := Int.pow_pos hd
  have hm2 : 0 < M^2 := Int.pow_pos hM
  have ee : L*M^2 = D^2*(Y^2-4*P*M^2) := by
    rw [hL]
    calc
      _ = (M*(P-S+1))^2-4*P*D^2*M^2 := by grind
      _ = _ := by rw [← he]; grind
  have lp : 0 < L := Int.pos_of_mul_pos_left (by rw [ee]; posh) hm2
  have h1 : (P-S+1)^2 < P^2 := sql (by omega) (by omega)
  have h2 : 4*P*D^2 < P^2 := by omega
  refine ⟨lp,Int.lt_of_mul_lt_mul_right ?_ (Int.le_of_lt hM)⟩
  calc
    _ = L*M^2 := by grind
    _ = D^2*(Y^2-4*P*M^2) := ee
    _ < D^2*(4*P*M) := Int.mul_lt_mul_of_pos_left (by omega) hd2
    _ = 4*P*D^2*M := by grind
    _ < _ := Int.mul_lt_mul_of_pos_right h2 hM

/-- Use j=V-2; it need not be divisible by 4m until W vanishes. -/
def J (P S D : Int) := 4*D^2-P+2*S-6
def alpha (m P S j : Int) := 8*m^2*(P-S+1)+4*m*(S-4)-(4*m+1)*j
def beta (m S j : Int) := 8*m*S*(2*m+1)-j*(4*m+1)^2-4*m*(20*m+9)

/-- Denominator-cleared form of identity (W1). -/
theorem identity (hX : X^2 = m^2*P+m*S+1) (hj : j=J P S D)
    (hL : L = (P-S+1)^2-4*P*D^2)
    (hA : A=alpha m P S j) (hB : B=beta m S j)
    (hW : W=A-16*m*X*D) :
    W*(A+16*m*X*D) = 16*m^2*(2*m+1)^2*L - (j-4*m)*B := by
  rw [hW,show (A-16*m*X*D)*(A+16*m*X*D) = A^2-256*m^2*X^2*D^2 by grind,
      hX,hA,hB,hj,hL]
  unfold alpha beta J
  grind

/-- Link with the original W written in terms of the unshifted variables. -/
theorem original {e : Int} (hX : X^2=m^2*P+m*S+1) (he : e^2=m*P+1) :
    alpha m P S (J P S D)-16*m*X*D =
      2*((2*m+1)^2*e^2-4*m*(X+D)^2)-(2*m+1)*(J P S D+2) := by
  rw [show (X+D)^2=X^2+2*X*D+D^2 by grind,hX,he]
  unfold alpha J
  grind

private theorem size (hm : 3 ≤ m) (hp : 40*m < p) (hq : p < q)
    (hP : P = p*q) (hS : S = p+q) :
    50*S < P ∧ 20*m*S < P := by
  have h1 : 0 < p := by omega
  have h2 : 0 < q := by omega
  have pa := Int.mul_lt_mul_of_pos_right hp h2
  have pb := Int.mul_lt_mul_of_pos_right (show 40*m < q by omega) h1
  have qa := Int.mul_lt_mul_of_pos_right (show 100 < p by omega) h2
  have qb := Int.mul_lt_mul_of_pos_right (show 100 < q by omega) h1
  rw [show 40*m*q=40*(m*q) by grind,← hP] at pa
  rw [show 40*m*p=40*(m*p) by grind,Int.mul_comm q p,← hP] at pb
  rw [← hP] at qa
  rw [Int.mul_comm q p,← hP] at qb
  rw [show 20*m*S=20*(m*p)+20*(m*q) by grind]
  omega

private theorem from_large_r (hm : 3 ≤ m) (hP : 0 < P)
    (hL : 0 < L) (hsmall : L*(m*r) < P^2) (hr : 100*m*P ≤ r) :
    100*m^2*L < P := by
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hP)
  calc
    _ = L*(m*(100*m*P)) := by grind
    _ ≤ L*(m*r) := Int.mul_le_mul_of_nonneg_left
      (Int.mul_le_mul_of_nonneg_left hr (by omega)) (by omega)
    _ < P^2 := hsmall
    _ = _ := by grind

private theorem j_bounds (hm : 3 ≤ m) (hp : 40*m < p) (hq : p < q)
    (hP : P=p*q) (hS : S=p+q) (hJ : j=J P S D)
    (hL : L = (P-S+1)^2-4*P*D^2) (hLp : 0 < L) (hsmall : 100*m^2*L < P) :
    0 ≤ j ∧ j*p < q ∧ q < (j+3)*p := by
  have h1 : 0 < p := by omega
  have h2 : 0 < q := by omega
  have h3 : 0 < S := by omega
  have h4 : 0 < P := by rw [hP]; posh
  have h5 : 0 < m^2 := by posh
  have h6 := Int.mul_le_mul_of_nonneg_right (show 2 ≤ 100*m^2 by omega) (Int.le_of_lt hLp)
  have h7 := (size hm hp hq hP hS).1
  have eid : j*P + L + 2*S = (q-p)^2+1 := by
    rw [hJ,hL,hP,hS]
    unfold J
    grind
  have hd : 0 < (q-p)^2 := by posh
  have hj : 0 ≤ j := by
    apply Int.le_of_mul_le_mul_right _ h4
    rw [Int.zero_mul]
    by_cases g : j < 0
    · have t := Int.mul_le_mul_of_nonneg_right (show j ≤ -1 by omega) (by omega : 0 ≤ P)
      omega
    · exact Int.mul_nonneg (by omega) (by omega)
  have hlo : j*p < q := by
    have hqq := sql (show 0 < q-p by omega) (show q-p < q by omega)
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt h2)
    rw [show j*p*q=j*P by grind,show q*q=q^2 by grind]
    omega
  have hhi : q < (j+3)*p := by
    have id1 : (q-p)^2 = q^2 + p^2 - 2*P := by rw [hP]; grind
    have hp0 : 0 < p^2 := by posh
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt h2)
    rw [show (j+3)*p*q=j*P+3*P by grind, show q*q=q^2 by grind]
    omega
  exact ⟨hj,hlo,hhi⟩

private theorem alpha_bound
    (hm : 3 ≤ m) (hS : 100 < S) (hsize : 50*S < P)
    (hj : 0 ≤ j) (hs : j < S) (hA : A=alpha m P S j) :
    6*m^2*P < A := by
  have hm2 : 0 < m^2 := by posh
  have hmm := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m by omega) (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at hmm
  have t1 := Int.mul_le_mul_of_nonneg_right (show 4*m+1 ≤ 5*m^2 by omega) hj
  have t2 := Int.mul_lt_mul_of_pos_left hs (show 0 < 5*m^2 by omega)
  have t3 := Int.mul_lt_mul_of_pos_left hsize hm2
  have hmS : 0 < m^2*S := by posh
  have t4 : 0 < 4*m*(S-4) := by posh
  have e : A-6*m^2*P = 2*(m^2*P)-8*(m^2*S)+8*m^2+4*m*(S-4)-(4*m+1)*j := by
    rw [hA]
    unfold alpha
    grind
  rw [show 5*m^2*S = 5*(m^2*S) by grind] at t2
  rw [show m^2*(50*S) = 50*(m^2*S) by grind] at t3
  omega

private theorem beta_bound (hm : 3 ≤ m) (hS : 100 < S)
    (hj : 0 ≤ j) (hs : 100*j < S) (hB : B=beta m S j) :
    0 < B ∧ B < 20*m^2*S := by
  have hm2 : 0 < m^2 := by posh
  have hmS : 0 < m^2*S := by posh
  have h1 : 0 < 4*m*(20*m+9) := by posh
  have h2 : 4*m*(20*m+9) ≤ 100*m^2 := by
    have := Int.mul_le_mul_of_nonneg_left (show 20*m+9 ≤ 25*m by omega) (show 0 ≤ 4*m by omega)
    rw [show 4*m*(25*m)=100*m^2 by grind] at this
    exact this
  have h3 := Int.mul_lt_mul_of_pos_left hS hm2
  rw [show m^2*100 = 100*m^2 by grind] at h3
  have h4 : 0 ≤ j*(4*m+1)^2 := Int.mul_nonneg hj (Int.le_of_lt (by posh))
  have h5 := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt
    (sql (show 0 < 4*m+1 by omega) (show 4*m+1 < 5*m by omega))) hj
  have h6 := Int.mul_lt_mul_of_pos_left (show 25*j < S by omega) hm2
  rw [show m^2*(25*j)=j*(5*m)^2 by grind] at h6
  have h7 := Int.mul_lt_mul_of_pos_right (show 8*(2*m+1) < 20*m by omega) (show 0 < m*S by posh)
  rw [show 8*(2*m+1)*(m*S)=8*m*S*(2*m+1) by grind,show 20*m*(m*S)=20*m^2*S by grind] at h7
  have h8 : 0 < 8*m*S := by posh
  have h9 : 8*m*S*(2*m+1)=16*(m^2*S)+8*m*S := by grind
  rw [hB]
  unfold beta
  omega

private theorem not_positive (hm : 3 ≤ m) (hP : 0 < P)
    (hx : 0 < X) (hd : 0 < D) (hL : 0 < L)
    (hsmall : 100*m^2*L < P)
    (hsize : 20*m*S < P)
    (ha : 6*m^2*P < A) (hb : 0 < B) (hb' : B < 20*m^2*S) (hj : 0 ≤ j)
    (he : W*(A+16*m*X*D) = 16*m^2*(2*m+1)^2*L - (j-4*m)*B) :
    W ≤ 0 := by
  apply Classical.byContradiction
  intro hw
  have h0 : 0 < 16*m*X*D := by posh
  have h1 : 0 < m^2*P := by posh
  have h2 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ W by omega)
    (show 0 ≤ A+16*m*X*D by rw [show 6*m^2*P=6*(m^2*P) by grind] at ha; omega)
  have h3 := sql (show 0 < 4*(2*m+1) by omega) (show 4*(2*m+1) < 10*m by omega)
  rw [show (4*(2*m+1))^2=16*(2*m+1)^2 by grind,show (10*m)^2=100*m^2 by grind] at h3
  have h4 : 16*m^2*(2*m+1)^2*L < m^2*P := by
    calc
      _ = m^2*(16*(2*m+1)^2*L) := by grind
      _ < m^2*(100*m^2*L) := Int.mul_lt_mul_of_pos_left (Int.mul_lt_mul_of_pos_right h3 hL) (by posh)
      _ < _ := Int.mul_lt_mul_of_pos_left hsmall (by posh)
  have h5 : 4*m*B < 4*(m^2*P) := by
    calc
      _ < 4*m*(20*m^2*S) := Int.mul_lt_mul_of_pos_left hb' (by posh)
      _ = (4*m^2)*(20*m*S) := by grind
      _ < (4*m^2)*P := Int.mul_lt_mul_of_pos_left hsize (by posh)
      _ = _ := by grind
  have h6 := Int.mul_nonneg hj (Int.le_of_lt hb)
  rw [Int.sub_mul] at he
  rw [show 6*m^2*P=6*(m^2*P) by grind] at ha
  omega

private theorem negative (hm : 3 ≤ m) (hp : 40*m < p) (hq : p < q) (hP : P=p*q)
    (hS : S=p+q) (hx : 0 < X) (hd : 0 < D) (hL : 0 < L)
    (ha : 6*m^2*P < A) (hb : 0 < B) (hb' : B < 20*m^2*S)
    (hj : 0 ≤ j) (hjp : j*p < q)
    (he : W*(A+16*m*X*D) = 16*m^2*(2*m+1)^2*L - (j-4*m)*B) (hw : W < 0) :
    p^2 < 8*q := by
  have h0 : 0 < 16*m*X*D := by posh
  have h1 : 0 < 6*m^2*P := by rw [hP]; posh
  have h2 := Int.mul_le_mul_of_nonneg_right (show W ≤ -1 by omega)
    (show 0 ≤ A+16*m*X*D by omega)
  have h3 : 0 < 16*m^2*(2*m+1)^2*L := by posh
  have h4 : 0 < 4*m*B := by posh
  rw [Int.sub_mul] at he
  have h5 : 6*m^2*P < j*B := by omega
  have h6 : 6*m^2*P < 40*m^2*(j*q) := by
    calc
      _ < j*B := h5
      _ ≤ j*(20*m^2*S) := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hb') hj
      _ ≤ j*(20*m^2*(2*q)) := Int.mul_le_mul_of_nonneg_left
        (Int.mul_le_mul_of_nonneg_left (by omega) (Int.le_of_lt (by posh))) hj
      _ = _ := by grind
  rw [show 6*m^2*P= m^2*q*(6*p) by rw [hP]; grind,
    show 40*m^2*(j*q)= m^2*q*(40*j) by grind] at h6
  have h7 := Int.lt_of_mul_lt_mul_left h6 (Int.le_of_lt (by posh))
  have h8 := Int.mul_lt_mul_of_pos_right (show p < 8*j by omega) (show 0 < p by omega)
  rw [show p*p=p^2 by grind,show 8*j*p=8*(j*p) by grind] at h8
  omega

private theorem div_zero (hm : 3 ≤ m) (hL : 0 < L) (hb : 0 < B)
    (hA : A=alpha m P S j) (hB : B=beta m S j)
    (hW : A-16*m*X*D=0)
    (he : 0 = 16*m^2*(2*m+1)^2*L - (j-4*m)*B) :
    ∃ k : Int, 1 < k ∧ j=4*m*k ∧ 2*m+1 ∣ (k-1)^2 := by
  have hj : 4*m < j := by
    have ht : 0 < 16*m^2*(2*m+1)^2*L := by posh
    have hg := Int.pos_of_mul_pos_left (show 0 < (j-4*m)*B by omega) hb
    omega
  have hd : 4*m ∣ j := by
    refine ⟨2*m*(P-S+1)+(S-4)-j-4*X*D, ?_⟩
    have t : A-16*m*X*D = 4*m*(2*m*(P-S+1)+(S-4)-j-4*X*D)-j := by
      rw [hA]
      unfold alpha
      grind
    omega
  obtain ⟨k,hk⟩ := hd
  have hk1 := Int.lt_of_mul_lt_mul_left
    (show 4*m*1 < 4*m*k by omega) (by omega)
  refine ⟨k,hk1,hk,?_⟩
  have hid : (2*m+1)^2*L = (k-1)*(2*S*(2*m+1)-k*(4*m+1)^2-20*m-9) := by
    have hh : 0 < m^2 := by posh
    apply Int.eq_of_mul_eq_mul_left (show 16*m^2 ≠ 0 by omega)
    have t : 16*m^2*((2*m+1)^2*L) -
        16*m^2*((k-1)*(2*S*(2*m+1)-k*(4*m+1)^2-20*m-9)) =
        16*m^2*(2*m+1)^2*L - (j-4*m)*B := by
      rw [hB,hk]
      unfold beta
      grind
    omega
  have factor : (2*m+1)^2*L =
      (k-1)*((2*m+1)*(2*S-8*m*k-10)-(k-1)) := by rw [hid]; grind
  refine ⟨(k-1)*(2*S-8*m*k-10)-(2*m+1)*L,?_⟩
  rw [show (2*m+1)*((k-1)*(2*S-8*m*k-10)-(2*m+1)*L)=
    (k-1)*((2*m+1)*(2*S-8*m*k-10))-(2*m+1)^2*L by grind,factor]
  grind

/-- Sharp alternative if the requested height bound fails. -/
theorem dichotomy {b c d f g h : Int}
    (hm : 3 ≤ m) (hp : 40*m < p) (hq : p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (bad : 100*m*p*q ≤ r) :
    p^2 < 8*q ∨ ∃ k : Int, 1 < k ∧ 2*m+1 ∣ (k-1)^2 ∧
       4*m*k*p < q ∧ q < (4*m*k+3)*p := by
  let P := p*q
  let S := p+q
  let D := d*h-f*g
  let X := b*c
  let j := J P S D
  let L := (P-S+1)^2 - 4*P*D^2
  let A := alpha m P S j
  let B := beta m S j
  let W := A-16*m*X*D
  have ps : 100 < S := by unfold S; omega
  have pp : 0 < P := by unfold P; posh
  have px : 0 < X := by unfold X; posh
  have hX : X^2=m^2*P+m*S+1 := by
    rw [show X^2=b^2*c^2 by unfold X; grind,hb,hc]
    unfold P S
    grind
  obtain ⟨hsm, hsm'⟩ := size hm hp hq (show P=p*q from rfl) (show S=p+q from rfl)
  have mR : 0 < m*r := by posh
  obtain ⟨pD,_,mulD,lo,hi⟩ := face mR (show 1 < p by omega) (show 1 < q by omega)
    pd pf pg ph hd (show f^2=m*r*p+1 by rw [hf]; grind) (show g^2=m*r*q+1 by rw [hg]; grind)
    (show h^2=m*r*(p*q)+1 by rw [hh]; grind) (show P=p*q from rfl) (show S=p+q from rfl) (by omega)
  obtain ⟨lp,ls⟩ := defect mR (show 1 < S by omega) (by omega) pD mulD lo hi (show L=_ from rfl)
  have lbound := from_large_r hm pp lp ls (show 100*m*P ≤ r by unfold P; grind)
  obtain ⟨jp,jlo,jhi⟩ := j_bounds hm hp hq (show P=p*q from rfl) (show S=p+q from rfl)
    (show j=J P S D from rfl) rfl lp lbound
  have jsm : 100*j < S := by
    have := Int.mul_le_mul_of_nonneg_left (show 100 ≤ p by omega) jp
    rw [Int.mul_comm j 100] at this
    unfold S
    omega
  have ab := alpha_bound hm ps hsm jp (by omega) (show A=alpha m P S j from rfl)
  obtain ⟨bp,bu⟩ := beta_bound hm ps jp jsm (show B=beta m S j from rfl)
  have he := identity hX (show j=J P S D from rfl) (show L=_ from rfl)
    (show A=alpha m P S j from rfl) (show B=beta m S j from rfl) (show W=_ from rfl)
  have wn := not_positive hm pp px pD lp lbound hsm' ab bp bu jp he
  by_cases hn : W < 0
  · exact Or.inl (negative hm hp hq rfl rfl px pD lp ab bp bu jp jlo he hn)
  · have wz : W=0 := by omega
    rw [wz,Int.zero_mul] at he
    obtain ⟨k,hk,hjk,dk⟩ := div_zero hm lp bp (show A=alpha m P S j from rfl) rfl wz he
    refine Or.inr ⟨k,hk,dk,?_,?_⟩
    · rw [← hjk]; exact jlo
    · rw [← hjk]; exact jhi

#print axioms identity
#print axioms original
#print axioms dichotomy

end CubeHeight


/-! ## CubeHeightPell -/

/-!
# Excluding n=0 by an elementary Pell descent
Only the norm equation and b²=mp+1 are needed, with m>1 and p>0.
-/
namespace CubeHeightPell
open CubeCongruence
set_option maxHeartbeats 700000
local macro "pospe" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

private theorem sl {x y : Int} (hx : 0 ≤ x) (h : x < y) : x^2 < y^2 := by
  have t := Int.mul_self_lt_mul_self hx h
  rw [show x^2=x*x by grind, show y^2=y*y by grind]
  exact t

/-- For x² − (a²−1)y² = 1 the y-coordinates alternate between
    0 mod 2a and ±1 mod (2a)². Here the second alternative is expressed
    by a divisibility condition on the preceding coordinate a*y-x. -/
theorem pell (a x y : Int) (ha : 1 < a) (hx : 0 < x) (hy : 0 ≤ y)
    (he : x^2-(a^2-1)*y^2=1) : 2*a ∣ y ∨ 2*a ∣ a*y-x := by
  by_cases hy0 : y=0
  · left; rw [hy0]; exact Int.dvd_zero _
  have hy' : 0 < y := by omega
  have hay : 0 < a*y := by pospe
  have hnext : 0 ≤ a*y-x := by
    apply Classical.byContradiction
    intro h
    have hz := sl (Int.le_of_lt hay) (show a*y < x by omega)
    have hy2 : 0 < y^2 := by pospe
    have ee : (a*y)^2 = x^2 + y^2 - 1 := by
      rw [show x^2=1+(a^2-1)*y^2 by omega]
      grind
    omega
  have hlt : a*y-x < y := by
    apply Classical.byContradiction
    intro h
    have z := Int.mul_self_le_mul_self (Int.le_of_lt hx) (show x ≤ a*y-y by omega)
    have he1 : x*x = (a*y-y)*(a*y-y) + 2*(a-1)*y^2+1 := by
      rw [show x*x=x^2 by grind,show x^2=1+(a^2-1)*y^2 by omega]
      grind
    have hh : 0 < 2*(a-1)*y^2 := by pospe
    omega
  have hx' : 0 < a*x-(a^2-1)*y := by
    apply Int.pos_of_mul_pos_left _ hy'
    have eq : (a*x-(a^2-1)*y)*y = x*(a*y-x) + (x^2-(a^2-1)*y^2) := by grind
    have := Int.mul_nonneg (Int.le_of_lt hx) hnext
    omega
  have he' : (a*x-(a^2-1)*y)^2-(a^2-1)*(a*y-x)^2=1 := by
    calc
      _ = x^2-(a^2-1)*y^2 := by grind
      _ = _ := he
  rcases pell a (a*x-(a^2-1)*y) (a*y-x) ha hx' hnext he' with h₁|h₂
  · exact Or.inr h₁
  · obtain ⟨z, hz⟩ := h₂
    left
    refine ⟨a*y-x-z,?_⟩
    calc
      _ = 2*a*(a*y-x) - (a*(a*y-x)-(a*x-(a^2-1)*y)) := by grind
      _ = _ := by rw [hz]; grind
termination_by y.toNat
decreasing_by omega

variable {m p b e f : Int}

private theorem power_dvd {x : Int} (hm : 1 < m)
    (hb : b^2=m*p+1) (bp : 0 < b)
    (he : x^2-((2*m)^2-1)*b^2=1) : 16*m ∣ p := by
  have hm2 : (2*m)^2 > 1 := by
    have t := sl (show (0:Int) ≤ 1 by omega) (show 1 < 2*m by omega)
    simp at t
    exact t
  have hp : 0 < ((2*m)^2-1)*b^2 := by pospe
  have hn : x ≠ 0 := by
    intro h
    rw [h] at he
    simp at he
    omega
  let z : Int := x.natAbs
  have hz : 0 < z := by unfold z; omega
  have hz2 : z^2=x^2 := by unfold z; rcases Int.natAbs_eq x with h|h <;> grind
  rcases pell (2*m) z b (by omega) hz (by omega) (by rw [hz2,he]) with h₁ | h₂
  · obtain ⟨t,ht⟩ := h₁
    have hh : m ∣ 1 := by
      refine ⟨16*m*t^2-p,?_⟩
      calc
        _ = b^2-m*p := by omega
        _ = _ := by rw [ht]; grind
    have := Int.le_of_dvd (show (0:Int) < 1 by omega) hh
    omega
  · obtain ⟨t,ht⟩ := h₂
    have heq : z = 2*m*b-2*(2*m)*t := by omega
    refine ⟨t*(b-t),?_⟩
    apply Int.eq_of_mul_eq_mul_left (show m ≠ 0 by omega)
    calc
      _ = b^2-1 := by omega
      _ = (2*m)^2*b^2-z^2 := by
          rw [hz2,show x^2=1+((2*m)^2-1)*b^2 by omega]
          grind
      _ = _ := by rw [heq]; grind

/-- Paper 2, the exceptional value of N, without any asymptotic assumptions. -/
theorem nonzero (hm : 1 < m) (hp : 0 < p) (bp : 0 < b)
    (hb : b^2=m*p+1) (hn : e^2-p*f^2= -((p-1)^3)) :
    16*m^3-4*m-N m p b e ≠ 0 := by
  intro h
  have he := expand hb hn
  have hx := exact_N (by omega) hb hn
  have hn' : p + m*Q m p b e f = 16*m^3-4*m := by omega
  rw [hn'] at he
  have ht : (L m p b e)^2=4*(1+((2*m)^2-1)*b^2) := by
    calc
      _ = 16*m^2+p*(16*m^3-4*m) := by omega
      _ = _ := by rw [hb]; grind
  have d2 : (2:Int)^2 ∣ (L m p b e)^2 := ⟨_,ht⟩
  obtain ⟨x, hxx⟩ := (Int.pow_dvd_pow_iff (by decide : (2:Nat) ≠ 0)).mp d2
  have hx1 : x^2-((2*m)^2-1)*b^2=1 := by
    rw [hxx, show (2*x)^2=4*x^2 by grind] at ht
    omega
  obtain ⟨z,hz⟩ := power_dvd hm hb bp hx1
  have h8 : 8 ∣ Q m p b e f := by
    unfold Q
    refine ⟨2*m*(f^2-p^2+3*p-3) - (4*m-1)*b*e + (2*m-1)*p + (4*m-1)^2*2*m*z*p,?_⟩
    rw [hz]
    grind
  obtain ⟨y, hy⟩ := h8
  have imp : 4*m*(4*m^2-1)=4*m*(4*z+2*y) := by
    calc
      _ = 16*m^3-4*m := by grind
      _ = p + m*Q m p b e f := hn'.symm
      _ = _ := by rw [hy,hz]; grind
  have := Int.eq_of_mul_eq_mul_left (show 4*m ≠ 0 by omega) imp
  omega

#print axioms pell
#print axioms nonzero

end CubeHeightPell


/-! ## CubeHeightClose -/
/-!
# Closing both exceptional branches for sufficiently large p

The sole additional estimate is an explicit approximation of N_p,
written as two integer inequalities with cleared denominators.
-/
namespace CubeHeightClose
set_option maxHeartbeats 800000
local macro "poshc" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

variable {m p q r n k u v N D Z : Int}

private theorem approx (hm : 100 ≤ m) (hp : 2000*m^3 < p)
    (hu : 0 < u) (hv : 60*m*u < v)
    (hn : n=16*m^3-4*m-N)
    (hd : D=(16*m^2-2)*v-(4*m+1)*u)
    (h₁ : -(400*m^3*v^2) < (16*m*v^2*N-D^2)*p)
    (h₂ : (16*m*v^2*N-D^2)*p < 400*m^3*v^2) :
    let Z := (4*m*n+1)*v-4*m*(8*m^2+2*m)*u;
    -v < 8*Z ∧ 8*Z < v := by
  intro Z
  have m3 : 0 < 2000*m^3 := by poshc
  have pp : 0 < p := by omega
  have hu0 : 0 < 60*m*u := by poshc
  have pv : 0 < v := by omega
  let x := (4*m+1)*u
  let T := 16*m*v^2*N-D^2
  have px : 0 < x := by unfold x; poshc
  have sx : 14*x < v := by
    have h := Int.mul_lt_mul_of_pos_right (show 14*(4*m+1) < 60*m by omega) hu
    rw [Int.mul_assoc] at h
    exact Int.lt_trans h hv
  have su : 196*(x^2) < v^2 := by
    have h := Int.mul_self_lt_mul_self (show 0 ≤ 14*x by omega) sx
    rw [show 14*x*(14*x)=196*x^2 by grind,show v*v=v^2 by grind] at h
    exact h
  have sz := Int.mul_lt_mul_of_pos_right sx pv
  rw [show 14*x*v=14*(x*v) by grind,show v*v=v^2 by grind] at sz
  have h3 := Int.mul_lt_mul_of_pos_right hp (show 0 < v^2 by poshc)
  rw [show 2000*m^3*v^2=5*(400*m^3*v^2) by grind,Int.mul_comm p (v^2)] at h3
  change -(400*m^3*v^2)< T*p at h₁
  change T*p < 400*m^3*v^2 at h₂
  have t₁ : -v^2 < 5*T := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pp)
    rw [Int.neg_mul,Int.mul_assoc]
    omega
  have t₂ : 5*T < v^2 := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pp)
    rw [Int.mul_assoc]
    omega
  have eq : T = -(4*(Z*v)+4*(x*v)+x^2) := by
    unfold T Z x
    rw [hd,hn]
    grind
  have zx : 0 < x*v := by poshc
  have x2 : 0 < x^2 := by poshc
  constructor
  · apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [Int.neg_mul, show v*v=v^2 by grind, Int.mul_assoc]
    omega
  · apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [show v*v=v^2 by grind, Int.mul_assoc]
    omega

private theorem n_positive (hm : 100 ≤ m) (hu : 0 < u) (hv : 0 < v)
    (hn : n ≠ 0)
    (hl : -v < 8*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u))
    (hh : 8*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u) < v) :
    0 < n ∧ v < 9*m^2*u := by
  have m2 : 0 < m^2 := by poshc
  have t : 0 < 4*m*(8*m^2+2*m)*u := by poshc
  have pn : 0 < n := by
    by_cases h : n < 0
    · have h₁ := Int.mul_le_mul_of_nonneg_left (show n ≤ -1 by omega) (show 0 ≤ 4*m by omega)
      have h₂ := Int.mul_le_mul_of_nonneg_right (show 4*m*n+1 ≤ -1 by omega) (Int.le_of_lt hv)
      omega
    · omega
  refine ⟨pn,?_⟩
  have t₁ := Int.mul_le_mul_of_nonneg_left (show 1 ≤ n by omega) (show 0 ≤ 4*m by omega)
  have t₂ := Int.mul_le_mul_of_nonneg_right (show 4*m+1 ≤ 4*m*n+1 by omega) (Int.le_of_lt hv)
  rw [Int.add_mul,Int.one_mul] at t₂
  have h₂ : 8*m^2+2*m ≤ 9*m^2 := by
    have h := Int.mul_le_mul_of_nonneg_left (show 2 ≤ m by omega) (show 0 ≤ m by omega)
    rw [show m*m=m^2 by grind,Int.mul_comm m 2] at h
    omega
  have h₃ := Int.mul_le_mul_of_nonneg_right
    (Int.mul_le_mul_of_nonneg_left h₂ (show 0 ≤ 4*m by omega)) (Int.le_of_lt hu)
  rw [Int.mul_assoc (4*m) (9*m^2) u] at h₃
  apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ 4*m by omega)
  omega

/-- The two alternatives obtained by the height identity. -/
def Alt (m p q : Int) : Prop :=
    p^2 < 8*q ∨ ∃ k : Int, 1 < k ∧ 2*m+1 ∣ (k-1)^2 ∧
       4*m*k*p < q ∧ q < (4*m*k+3)*p

theorem separated (hm : 100 ≤ m) (hp : 512*m < p) (ha : Alt m p q) :
    64*m*p < q := by
  rcases ha with hb|⟨k,hk,hd,hq,_⟩
  · have h := Int.mul_lt_mul_of_pos_right hp (show 0 < p by omega)
    rw [show 512*m*p=8*(64*m*p) by grind,show p*p=p^2 by grind] at h
    omega
  · have hl := Int.le_of_dvd (show 0 < (k-1)^2 by poshc) hd
    have hk' : 16 ≤ k := by
      by_cases hi : k < 16
      · have h := Int.mul_self_le_mul_self (show 0 ≤ k-1 by omega) (show k-1 ≤ 14 by omega)
        rw [show (k-1)*(k-1)=(k-1)^2 by grind] at h
        omega
      · omega
    have hz := Int.mul_le_mul_of_nonneg_right
      (Int.mul_le_mul_of_nonneg_left hk' (show 0 ≤ 4*m by omega)) (show 0 ≤ p by omega)
    rw [show 4*m*16=64*m by grind] at hz
    omega

private theorem smallU (hm : 100 ≤ m) (hp : 512*m < p)
    (hq : 64*m*p < q) (hr : 100*m*p*q ≤ r)
    (hu : u=p*(q+r)) (hv : v=q*r) : 60*m*u < v := by
  have pq : 0 < q := by
    have h : 0 < 64*m*p := by poshc
    omega
  have mpos : 0 < m*p := by poshc
  have r1 := Int.mul_le_mul_of_nonneg_right (show 16 ≤ 100*m*p by
      rw [show 100*m*p=100*(m*p) by grind]; omega) (Int.le_of_lt pq)
  have r2 : 0 < r := by omega
  have t := Int.mul_lt_mul_of_pos_right hq r2
  have s := Int.mul_le_mul_of_nonneg_left (show 60*q ≤ 4*r by omega) (Int.le_of_lt mpos)
  rw [show 64*m*p*r=64*(m*p*r) by grind, ← hv] at t
  rw [show m*p*(60*q)=60*(m*p*q) by grind,show m*p*(4*r)=4*(m*p*r) by grind] at s
  rw [show 60*m*u=60*(m*p*q)+60*(m*p*r) by rw [hu]; grind]
  omega

private theorem close_to_k (hm : 100 ≤ m) (hp : 512*m < p) (hq : p < q)
    (hr : q < r) (hR : 100*m*p*q ≤ r)
    (hu : u=p*(q+r)) (hv : v=q*r) (hs : v < 9*m^2*u)
    (hk : 1 < k) (h1 : 4*m*k*p < q) (h2 : q < (4*m*k+3)*p) :
    k < 3*m ∧ v-3*u < 4*m*k*u ∧ 4*m*k*u < v+u := by
  have pu : 0 < u := by rw [hu]; poshc
  have hkut : 2*m*k*u < v := by
    calc
      _ = 2*m*k*p*(q+r) := by rw [hu]; grind
      _ < 2*m*k*p*(2*r) := Int.mul_lt_mul_of_pos_left (by omega) (by poshc)
      _ = 4*m*k*p*r := by grind
      _ < q*r := Int.mul_lt_mul_of_pos_right h1 (by omega)
      _ = _ := hv.symm
  have kl := Int.lt_of_mul_lt_mul_right (Int.lt_trans hkut hs) (Int.le_of_lt pu)
  rw [show 2*m*k=m*(2*k) by grind,show 9*m^2=m*(9*m) by grind] at kl
  have kk := Int.lt_of_mul_lt_mul_left kl (show 0 ≤ m by omega)
  have p4 : 0 < 4*m*k := by poshc
  have hs1 : v < (4*m*k+3)*u := by
    calc
      _ = q*r := hv
      _ < (4*m*k+3)*p*r := Int.mul_lt_mul_of_pos_right h2 (by omega)
      _ < (4*m*k+3)*p*(q+r) := Int.mul_lt_mul_of_pos_left (by omega) (by poshc)
      _ = _ := by rw [hu]; grind
  have hs2 : 4*m*k*q < r := by
    have h := Int.mul_lt_mul_of_pos_right
      (Int.mul_lt_mul_of_pos_left (show k < 25*p by omega) (show 0 < 4*m by omega))
      (show 0 < q by omega)
    rw [show 4*m*(25*p)=100*m*p by grind] at h
    omega
  have hs3 : 4*m*k*u < v+u := by
    have t := Int.mul_lt_mul_of_pos_left hs2 (show 0 < p by omega)
    have s := Int.mul_lt_mul_of_pos_right h1 (show 0 < r by omega)
    have pq : 0 < p*q := by poshc
    rw [show 4*m*k*u=p*(4*m*k*q)+4*m*k*p*r by rw [hu]; grind,hv,hu,Int.mul_add p]
    omega
  have hs4 : 4*m*k < 9*m^2+1 := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pu)
    rw [Int.add_mul,Int.one_mul]
    omega
  have hs5 : m*(4*k) < m*(10*m) := by
    have m2 : 0 < m^2 := by poshc
    rw [show m*(4*k)=4*m*k by grind,show m*(10*m)=10*m^2 by grind]
    omega
  have hs6 := Int.lt_of_mul_lt_mul_left hs5 (show 0 ≤ m by omega)
  rw [Int.add_mul] at hs1
  exact ⟨by omega,by omega,hs3⟩

private theorem contradiction (hm : 100 ≤ m)
    (hu : 0 < u) (hv : 60*m*u < v)
    (hk : 1 < k) (hd : 2*m+1 ∣ (k-1)^2)
    (hk3 : k < 3*m) (kl : v-3*u < 4*m*k*u) (kh : 4*m*k*u < v+u)
    (hl : -v < 8*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u))
    (hh : 8*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u) < v) : False := by
  let T := 8*m^2+2*m
  let Z := (4*m*n+1)*v-4*m*T*u
  let G := 4*m*(n*k-2*m)+k-2*m
  have m2 : 0 < m^2 := by poshc
  have hu0 : 0 < 60*m*u := by poshc
  have pv : 0 < v := by omega
  have pT : 0 < T := by unfold T; omega
  have tB : 24*T*u < 4*(m*v) := by
    have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ m by omega) (show 0 ≤ m by omega)
    rw [show m*m=m^2 by grind,Int.mul_one] at h
    calc
      _ ≤ 240*m^2*u := by
          apply Int.mul_le_mul_of_nonneg_right _ (Int.le_of_lt hu)
          unfold T
          omega
      _ = 4*m*(60*m*u) := by grind
      _ < 4*m*v := Int.mul_lt_mul_of_pos_left hv (by omega)
      _ = _ := by grind
  have idg : 8*(G*v) = k*(8*Z)+8*T*(4*m*k*u-v) := by
    unfold G Z T
    grind
  have e1 := Int.mul_lt_mul_of_pos_left (show -v < 8*Z from hl) (show 0 < k by omega)
  have e2 := Int.mul_lt_mul_of_pos_left (show 8*Z < v from hh) (show 0 < k by omega)
  have e3 := Int.mul_lt_mul_of_pos_right hk3 pv
  rw [show 3*m*v=3*(m*v) by grind] at e3
  rw [Int.mul_neg] at e1
  have e4 := Int.mul_lt_mul_of_pos_left (show -(3*u) < 4*m*k*u-v by omega) (show 0 < 8*T by omega)
  have e5 := Int.mul_lt_mul_of_pos_left (show 4*m*k*u-v < 3*u by omega) (show 0 < 8*T by omega)
  rw [show 8*T * -(3*u)=-(24*T*u) by grind] at e4
  rw [show 8*T*(3*u)=24*T*u by grind] at e5
  have e6 : -m < G := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [Int.neg_mul]
    omega
  have e7 : G < m := Int.lt_of_mul_lt_mul_right (by omega) (Int.le_of_lt pv)
  unfold G at e6 e7
  have nk : n*k=2*m := by
    by_cases l : n*k < 2*m
    · have t := Int.mul_le_mul_of_nonneg_left (show n*k-2*m ≤ -1 by omega) (show 0 ≤ 4*m by omega)
      omega
    · by_cases h : 2*m < n*k
      · have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ n*k-2*m by omega) (show 0 ≤ 4*m by omega)
        omega
      · omega
  rw [nk, Int.sub_self, Int.mul_zero] at e6
  have e8 : n = 1 := by
    by_cases l : n ≤ 0
    · have u1 := Int.mul_nonpos_of_nonpos_of_nonneg l (show 0 ≤ k by omega)
      omega
    · by_cases h : 2 ≤ n
      · have u2 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ k by omega)
        omega
      · omega
  rw [e8,Int.one_mul] at nk
  rw [nk] at hd
  have dvd : 2*m+1 ∣ 4 := by
    have he : 4=(2*m-1)^2-(2*m+1)*(2*m-3) := by grind
    rw [he]
    exact Int.dvd_sub hd (Int.dvd_mul_right _ _)
  have imp := Int.le_of_dvd (show (0:Int) < 4 by omega) dvd
  omega

private theorem fail_big_q (hm : 100 ≤ m) (hp : 2000*m^3 < p) (hq : p < q) (hr : q < r)
    (hu : u=p*(q+r)) (hv : v=q*r) (hs : v < 9*m^2*u) (h : p^2 < 8*q) : False := by
  have m2 : 0 < m^2 := by poshc
  have m3 : 0 < 2000*m^3 := by poshc
  have h2 : 144*m^2 < p := by
    have hs2 := Int.mul_lt_mul_of_pos_right (show 144 < 2000*m by omega) m2
    rw [show 2000*m*m^2=2000*m^3 by grind] at hs2
    omega
  have hu0 : 0 < u := by rw [hu]; poshc
  have h3 : p*u < 16*v := by
    calc
      _ = p^2*(q+r) := by rw [hu]; grind
      _ < (8*q)*(q+r) := Int.mul_lt_mul_of_pos_right h (by omega)
      _ < (8*q)*(2*r) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      _ = _ := by rw [hv]; grind
  have hz := Int.mul_lt_mul_of_pos_right h2 hu0
  rw [show 144*m^2*u=16*(9*m^2*u) by grind] at hz
  omega

/-- No analytic hypotheses remain in the high-p range. -/
theorem high_p {b c d e f g h : Int}
    (hm : 100 ≤ m) (hp : 2000*m^3 < p) (hq : p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    r < 100*m*p*q := by
  have hp1 : 512*m < p := by
    have m2 : 0 < m^2 := by poshc
    have h0 := Int.mul_lt_mul_of_pos_right (show 512 < 2000*m^2 by omega) (show 0 < m by omega)
    rw [show 2000*m^2*m=2000*m^3 by grind] at h0
    omega
  apply Classical.byContradiction
  intro bad
  have hR : 100*m*p*q ≤ r := by omega
  have ha : Alt m p q := CubeHeight.dichotomy (by omega) (by omega) hq hr
    pb pc pd pf pg ph hb hc hd hf hg hh hR
  have sep := separated hm hp1 ha
  have sep2 := Int.mul_lt_mul_of_pos_right (show 2 < 64*m by omega) (show 0 < p by omega)
  let u := p*(q+r)
  let v := q*r
  have pu : 0 < u := by unfold u; poshc
  have pv : 0 < v := by unfold v; poshc
  have uv : 60*m*u < v := smallU hm hp1 sep hR rfl rfl
  have uv1 : u < v := by
    have hz := Int.mul_lt_mul_of_pos_right (show 1 < 60*m by omega) pu
    omega
  have nbound := CubeNBounds.from_cube (by omega) (by omega) (by omega) hr
    pb pc pd pe pf pg ph hb hc hd he hf hg hh (show u=p*(q+r) from rfl) (show v=q*r from rfl) uv1
  let x := CubeNorm.E p c d e f g h
  let D := CubeNPoly.D m u v
  let N := CubeCongruence.N m p b x
  let n := 16*m^3-4*m-N
  have nz : n ≠ 0 := CubeHeightPell.nonzero (by omega) (by omega) pb hb (CubeNorm.norm hc hd he hf hg hh)
  have n1 : -400*m^3*v^2 < p*(16*m*v^2*N-D^2) := nbound.2.2.2.1
  have n2 : p*(16*m*v^2*N-D^2) < 400*m^3*v^2 := nbound.2.2.2.2
  rw [show -400*m^3*v^2= -(400*m^3*v^2) by grind] at n1
  rw [Int.mul_comm p] at n1 n2
  obtain ⟨l1,l2⟩ := approx hm hp pu uv (show n=16*m^3-4*m-N from rfl) (show D=_ from rfl) n1 n2
  have small := (n_positive hm pu pv nz l1 l2).2
  rcases ha with hq1 | ⟨k,hk,dk,kl,kh⟩
  · exact fail_big_q hm hp hq hr rfl rfl small hq1
  · obtain ⟨k3,t1,t2⟩ := close_to_k hm hp1 hq hr hR rfl rfl small hk kl kh
    exact contradiction hm pu uv hk dk k3 t1 t2 l1 l2

/-- The implication q>8mp → p>20m⁴ suffices to remove the high-p restriction. -/
theorem from_cube {b c d e f g h : Int}
    (hm : 100 ≤ m) (hp : 4*m^2 < p) (hq : p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (jump : 8*m*p < q → 20*m^4 < p) : r < 100*m*p*q := by
  have t := Int.mul_lt_mul_of_pos_right (show 64 < 4*m by omega) (show 0 < m by omega)
  rw [show 4*m*m=4*m^2 by grind] at t
  by_cases bad : 100*m*p*q ≤ r
  · have w : 8*m*p < q := by
      rcases CubeHeight.dichotomy (by omega) (by omega) hq hr
        pb pc pd pf pg ph hb hc hd hf hg hh bad with big | ⟨k,hk,_,kl,_⟩
      · have h1 := Int.mul_lt_mul_of_pos_right (show 64*m < p by omega) (show 0 < p by omega)
        rw [show 64*m*p=8*(8*m*p) by grind,show p*p=p^2 by grind] at h1
        omega
      · have hz := Int.mul_le_mul_of_nonneg_right
          (Int.mul_le_mul_of_nonneg_left (show 2 ≤ k by omega) (show 0 ≤ 4*m by omega)) (show 0 ≤ p by omega)
        rw [show 4*m*2=8*m by grind] at hz
        omega
    have h4 := jump w
    have h3 := Int.mul_le_mul_of_nonneg_right (show 2000 ≤ 20*m by omega)
      (Int.le_of_lt (show 0 < m^3 by poshc))
    rw [show 20*m*m^3=20*m^4 by grind] at h3
    exact high_p hm (by omega) hq hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
  · omega

#print axioms high_p
#print axioms from_cube

end CubeHeightClose


/-! ## CubeHeightSmall -/

/-! The remaining height obstruction at the nine bases below 100. -/
namespace CubeHeightSmall
open CubeCongruence CubeZDirect
set_option maxHeartbeats 1200000
local macro "zpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m a p b x y w z Y q r n k u v D N : Int}

private theorem force (hm : 24 ≤ m) (hp : 4*m^2 < p)
    (hw : 0 < w) (hw' : 10*w < 9*p)
    (he : p*m^2*((p-1)*z+Y^2) =
     w^2+((6*m-2)*p-8*m)*w+p*(m^2+8*m-(6*m-1)*p)) :
    z < 0 ∧ 2*p < 3*Y^2 := by
  have m100 := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind,show m*24=24*m by grind] at m100
  have hpp : 0 < p := by omega
  have ww := Int.mul_self_lt_mul_self (Int.le_of_lt hw) (show w < p by omega)
  rw [show w*w=w^2 by grind,show p*p=p^2 by grind] at ww
  have mp := Int.mul_le_mul_of_nonneg_left (show 100 ≤ p by omega) (show 0 ≤ m by omega)
  have t : 0 < (6*m-2)*p-8*m := by
    have u := Int.mul_le_mul_of_nonneg_right (show 1 ≤ 6*m-2 by omega) (show 0 ≤ p by omega)
    omega
  have h1 := Int.mul_lt_mul_of_pos_left hw' (show 0 < 6*m*p by zpos)
  have h2 : 0 < (2*p+8*m)*w := by zpos
  have h3 := Int.mul_lt_mul_of_pos_left (show m^2+8*m < p by omega) hpp
  have h4 := Int.mul_le_mul_of_nonneg_left hm (Int.le_of_lt (show 0 < p^2 by zpos))
  rw [show p*p=p^2 by grind] at h3
  rw [show p^2*24=24*p^2 by grind,show p^2*m=m*p^2 by grind] at h4
  rw [show 6*m*p*(10*w)=10*((6*m-2)*p-8*m)*w+10*((2*p+8*m)*w) by grind,
    show 6*m*p*(9*p)=54*(m*p^2) by grind,
    show 10*((6*m-2)*p-8*m)*w=10*(((6*m-2)*p-8*m)*w) by grind] at h1
  have eq : p*(m^2+8*m-(6*m-1)*p)=p*(m^2+8*m)-6*(m*p^2)+p^2 := by grind
  have t1 := Int.mul_pos t hw
  have t2 : 0 < p*(m^2+8*m) := by zpos
  have t3 : 0 < w^2 := by zpos
  have mn : p*m^2*((p-1)*z+Y^2) < 0 := by omega
  have pl : -6*(m*p^2) < p*m^2*((p-1)*z+Y^2) := by omega
  have hn : (p-1)*z+Y^2 < 0 := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < p*m^2 by zpos))
    rw [Int.mul_zero]
    exact mn
  have hz : z < 0 := by
    apply Classical.byContradiction
    intro bad
    have k := Int.mul_nonneg (show 0 ≤ p-1 by omega) (show 0 ≤ z by omega)
    have k' : 0 ≤ Y^2 := by
      by_cases a : Y=0
      · simp [a]
      by_cases b : 0 < Y
      · exact Int.le_of_lt (Int.pow_pos b)
      rw [show Y^2=(-Y)^2 by grind]
      exact Int.le_of_lt (Int.pow_pos (by omega))
    omega
  refine ⟨hz,?_⟩
  have h5 := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) (show 0 ≤ p-1 by omega)
  have hp100 : 100 ≤ p := by omega
  have h6 : -6*p < m*((p-1)*z+Y^2) := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < p*m by zpos))
    rw [show p*m*(-6*p)= -6*(m*p^2) by grind,← Int.mul_assoc (p*m) m,show p*m*m=p*m^2 by grind]
    exact pl
  have hh := Int.mul_le_mul_of_nonpos_right hm (show (p-1)*z+Y^2 ≤ 0 by omega)
  omega

private theorem accelerate (hm : 24 ≤ m) (hp : 0 < p)
    (hY : 0 ≤ Y) (hy : m*(8*m+6)*Y < p) (hy2 : 2*p < 3*Y^2) :
    40*m^4 < p := by
  have m2 : 0 < m^2 := by zpos
  have ym := Int.mul_le_mul_of_nonneg_right (show 8*m^2 ≤ m*(8*m+6) by
    rw [show m*(8*m+6)=8*m^2+6*m by grind]; omega) hY
  have ht := Int.mul_self_lt_mul_self
    (Int.mul_nonneg (show 0 ≤ 8*m^2 by omega) hY) (Int.lt_of_le_of_lt ym hy)
  rw [show 8*m^2*Y*(8*m^2*Y)=64*(m^4*Y^2) by grind] at ht
  have ht' := Int.mul_lt_mul_of_pos_left hy2 (show 0 < m^4 by zpos)
  rw [show m^4*(2*p)=2*(m^4*p) by grind,show m^4*(3*Y^2)=3*(m^4*Y^2) by grind] at ht'
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hp)
  rw [show 40*m^4*p=40*(m^4*p) by grind]
  have : 0 < m^4*p := by zpos
  omega

theorem large (hm : 24 ≤ m) (hp : 4*m^2 < p)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hY : 1 ≤ H a p y)
    (hw : 0 < defect m p b x) (hw' : 10*defect m p b x < 9*p) :
    Z m a p b x y < 0 ∧ 40*m^4 < p := by
  have hp0 : 0 < p := by omega
  have h := direct (by omega) (by omega) ha hb hn
  obtain ⟨hz,hy⟩ := force hm hp hw hw' h
  have bal := balance (by omega) hb hn
  have h1 := Int.mul_lt_mul_of_pos_left (show defect m p b x < p by omega)
    (show 0 < 8*m by omega)
  have sq : ∀ n : Int, 0 ≤ n^2 := by
    intro n
    by_cases h : n ≤ 0
    · rw [show n^2=n*n by grind]; exact Int.mul_nonneg_of_nonpos_of_nonpos h h
    exact Int.le_of_lt (Int.pow_pos (by omega))
  have h2 := sq (4*m*b-L m p b x)
  have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ m by omega) (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at t
  have h3 := Int.mul_le_mul_of_nonneg_left (show 8*m ≤ 8*m^2+7*m-1 by omega) (Int.le_of_lt hp0)
  rw [Int.mul_comm p (8*m)] at h3
  have h4 : 0 < N m p b x - Nstar m := Int.pos_of_mul_pos_right (by omega) hp0
  have h5 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ m by omega)
    (show Z m a p b x y - 7 ≤ 0 by omega)
  have h6 := linear (a:=a) (by omega) (by omega) hb hn
  exact ⟨hz,accelerate hm hp0 (by omega) (by omega) hy⟩


#print axioms large

private def base (m : Int) : Prop :=
  m=3 ∨ m=8 ∨ m=15 ∨ m=24 ∨ m=35 ∨ m=48 ∨ m=63 ∨ m=80 ∨ m=99

private theorem bases (pa : 0 < a) (ha : a^2=m+1) (hm : 3 ≤ m) (hm' : m < 100) :
    base m := by
  have ha2 : a ≤ 10 := by
    by_cases h : 11 ≤ a
    · have t := Int.mul_self_le_mul_self (show (0:Int) ≤ 11 by decide) h
      rw [show a*a=a^2 by grind] at t
      omega
    · omega
  have l : a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 := by omega
  unfold base
  rcases l with t|t|t|t|t|t|t|t|t|t <;> rw [t] at ha <;> norm_cast at ha <;> omega

private def exceptions (m k : Int) : Prop :=
  2*m+2 ≤ k ∨ (m=24 ∧ (k=8 ∨ k=15 ∨ k=22 ∨ k=29 ∨ k=36 ∨ k=43))

private theorem residues (hb : base m) (hk : 1 < k) (hd : 2*m+1 ∣ (k-1)^2) :
    exceptions m k := by
  by_cases w : 2*m+2 ≤ k
  · exact Or.inl w
  have m99 : m ≤ 99 := by unfold base at hb; omega
  let i : Fin 201 := ⟨k.toNat, by omega⟩
  have hc : ∀ i : Fin 201, let t : Int := i.val
      1 < t → 2*m+1 ∣ (t-1)^2 → exceptions m t := by
    unfold exceptions
    rcases hb with t|t|t|t|t|t|t|t|t <;> rw [t] <;> decide +kernel
  have ht : (i.val : Int) = k := by unfold i; simp; omega
  have t := hc i
  dsimp only at t
  rw [ht] at t
  exact t hk hd

private def δ (m : Int) := if m=15 then (7:Int) else if m=3 then 1 else 2

private theorem ordinary (hb : base m) (hk : 2*m+2 ≤ k) (hn : 0 < n)
    (upper : (2*(4*m*n+1)-δ m)*(4*m*k-1) < 8*m*(8*m^2+2*m)) : False := by
  have hm : 3 ≤ m := by unfold base at hb; omega
  have h1 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ n by omega) (show 0 ≤ 4*m by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ 4*m by omega)
  rw [Int.mul_one] at h1
  have h3 : 8*m*(8*m^2+2*m) ≤ (8*m+2-δ m)*(4*m*(2*m+2)-1) := by
    rcases hb with t|t|t|t|t|t|t|t|t <;> rw [t] <;> decide
  have hδ : δ m ≤ 7 := by unfold δ; grind
  have h4 := Int.mul_le_mul (show 8*m+2-δ m ≤ 2*(4*m*n+1)-δ m by omega)
    (show 4*m*(2*m+2)-1 ≤ 4*m*k-1 by omega) (by
      have t := Int.mul_le_mul_of_nonneg_left (show 1 ≤ 2*m+2 by omega) (show 0 ≤ 4*m by omega)
      omega) (by omega)
  omega

private theorem scale (hb : base m) (hp : 100000 < p) (boost : 24 ≤ m → 40*m^4 < p) :
    400*m^3 < 2*δ m*p ∧ 192*m^2 < p ∧ (m=24 → 400*m^3 < p) := by
  by_cases hm : 24 ≤ m
  · have hm1 : 400*m^3 ≤ 40*m^4 ∧ 192*m^2 ≤ 40*m^4 := by
      rcases hb with t|t|t|t|t|t|t|t|t <;> rw [t] at hm ⊢ <;> first | decide | omega
    have hδ : δ m=2 := by unfold δ; grind
    have h := boost hm
    rw [hδ]
    omega
  · have hsub : m=3 ∨ m=8 ∨ m=15 := by unfold base at hb; omega
    rcases hsub with t|t|t <;> rw [t] <;> simp [δ] <;> omega

private theorem approx (hm : 3 ≤ m) (hp : 100000 < p)
    (hδ : 400*m^3 < 2*δ m*p) (he : m=24 → 400*m^3 < p)
    (hu : 0 < u) (hv : 16*m*u < v)
    (hn : n=16*m^3-4*m-N)
    (hd : D=(16*m^2-2)*v-(4*m+1)*u)
    (h₁ : -(400*m^3*v^2) < (16*m*v^2*N-D^2)*p)
    (h₂ : (16*m*v^2*N-D^2)*p < 400*m^3*v^2) :
    let Z := (4*m*n+1)*v-4*m*(8*m^2+2*m)*u;
    -4*v < Z ∧ 2*Z < δ m*v ∧ (m=24 → -v < Z) := by
  intro Z
  have m3 : 0 < 2000*m^3 := by zpos
  have pp : 0 < p := by omega
  have hu0 : 0 < 16*m*u := by zpos
  have pv : 0 < v := by omega
  let x := (4*m+1)*u
  let T := 16*m*v^2*N-D^2
  have px : 0 < x := by unfold x; zpos
  have sx : 3*x < v := by
    have h := Int.mul_lt_mul_of_pos_right (show 3*(4*m+1) < 16*m by omega) hu
    rw [Int.mul_assoc] at h
    exact Int.lt_trans h hv
  have su : 9*(x^2) < v^2 := by
    have h := Int.mul_self_lt_mul_self (show 0 ≤ 3*x by omega) sx
    rw [show 3*x*(3*x)=9*x^2 by grind,show v*v=v^2 by grind] at h
    exact h
  have sz := Int.mul_lt_mul_of_pos_right sx pv
  rw [show 3*x*v=3*(x*v) by grind,show v*v=v^2 by grind] at sz
  have h3 := Int.mul_lt_mul_of_pos_right hδ (show 0 < v^2 by zpos)
  rw [show 2*δ m*p*v^2=2*(δ m*v^2)*p by grind] at h3
  change -(400*m^3*v^2)< T*p at h₁
  change T*p < 400*m^3*v^2 at h₂
  have t₁ : -(2*(δ m*v^2)) < T := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pp)
    rw [Int.neg_mul]
    omega
  have t₂ : T < 2*(δ m*v^2) := Int.lt_of_mul_lt_mul_right (by omega) (Int.le_of_lt pp)
  have eq : T = -(4*(Z*v)+4*(x*v)+x^2) := by
    unfold T Z x
    rw [hd,hn]
    grind
  have zx : 0 < x*v := by zpos
  have x2 : 0 < x^2 := by zpos
  have lim := Int.mul_le_mul_of_nonneg_right (show δ m ≤ 7 by unfold δ; grind)
    (Int.le_of_lt (show 0 < v^2 by zpos))
  refine ⟨?_,?_,?_⟩
  · apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [Int.mul_assoc, show v*v=v^2 by grind]
    omega
  · apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [Int.mul_assoc,Int.mul_assoc,show v*v=v^2 by grind]
    omega
  · intro h24
    have h4 := Int.mul_lt_mul_of_pos_right (he h24) (show 0 < v^2 by zpos)
    rw [Int.mul_comm p (v^2)] at h4
    have h5 := Int.lt_of_mul_lt_mul_right (Int.lt_trans h₂ h4) (Int.le_of_lt pp)
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [Int.neg_mul,show v*v=v^2 by grind]
    omega

private theorem n_positive (hm : 3 ≤ m) (hb : base m) (hu : 0 < u) (hv : 0 < v)
    (hn : n ≠ 0)
    (hl : -4*v < ((4*m*n+1)*v-4*m*(8*m^2+2*m)*u))
    (hh : 2*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u) < δ m*v) :
    0 < n ∧ 2*v < 17*m^2*u := by
  have m2 : 0 < m^2 := by zpos
  have t : 0 < 4*m*(8*m^2+2*m)*u := by zpos
  have pn : 0 < n := by
    by_cases h : n < 0
    · have h₁ := Int.mul_le_mul_of_nonneg_left (show n ≤ -1 by omega) (show 0 ≤ 4*m by omega)
      have h₂ := Int.mul_le_mul_of_nonneg_right (show 4*m*n+1 ≤ -4 by omega) (Int.le_of_lt hv)
      omega
    · omega
  refine ⟨pn,?_⟩
  have t₁ := Int.mul_le_mul_of_nonneg_left (show 1 ≤ n by omega) (show 0 ≤ 4*m by omega)
  have t₂ := Int.mul_le_mul_of_nonneg_right (show 4*m+1 ≤ 4*m*n+1 by omega) (Int.le_of_lt hv)
  have h₂ : 16*m*(8*m^2+2*m) ≤ (8*m+2-δ m)*(17*m^2) := by
    rcases hb with t|t|t|t|t|t|t|t|t <;> rw [t] <;> decide
  have h₃ := Int.mul_le_mul_of_nonneg_right h₂ (Int.le_of_lt hu)
  rw [Int.mul_assoc (8*m+2-δ m) (17*m^2) u,
    show 16*m*(8*m^2+2*m)*u=4*(4*m*(8*m^2+2*m)*u) by grind] at h₃
  have hδ : δ m ≤ 7 := by unfold δ; grind
  apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ 8*m+2-δ m by omega)
  rw [show (8*m+2-δ m)*(2*v)=4*((4*m+1)*v)-2*(δ m*v) by grind]
  omega

private theorem separated (hm : 3 ≤ m) (hb : base m) (hp : 512*m < p) (ha : CubeHeightClose.Alt m p q) :
    32*m*p < q := by
  rcases ha with h|⟨k,hk,hd,hq,_⟩
  · have t := Int.mul_lt_mul_of_pos_right hp (show 0 < p by omega)
    rw [show 512*m*p=16*(32*m*p) by grind,show p*p=p^2 by grind] at t
    have p1 : 0 < 32*m*p := by zpos
    omega
  · have h := residues hb hk hd
    unfold exceptions at h
    have hk' : 8 ≤ k := by omega
    have hz := Int.mul_le_mul_of_nonneg_right
      (Int.mul_le_mul_of_nonneg_left hk' (show 0 ≤ 4*m by omega)) (show 0 ≤ p by omega)
    rw [show 4*m*8=32*m by grind] at hz
    omega

private theorem smallU (hm : 3 ≤ m) (hp : 512*m < p)
    (hq : 32*m*p < q) (hr : q < r)
    (hu : u=p*(q+r)) (hv : v=q*r) : 16*m*u < v := by
  have pq : 0 < q := Int.lt_trans (by zpos) hq
  have t := Int.mul_lt_mul_of_pos_right hq (show 0 < r by omega)
  calc
    _ = 16*m*p*(q+r) := by rw [hu]; grind
    _ < 16*m*p*(2*r) := Int.mul_lt_mul_of_pos_left (by omega) (by zpos)
    _ = 32*m*p*r := by grind
    _ < _ := by rw [hv]; exact t

private theorem close_to_k (hm : 3 ≤ m) (hp : 512*m < p) (hq : p < q)
    (hr : q < r) (hR : 100*m*p*q ≤ r)
    (hu : u=p*(q+r)) (hv : v=q*r) (hs : v < 12*m^2*u)
    (hk : 1 < k) (h1 : 4*m*k*p < q) (h2 : q < (4*m*k+3)*p) :
    v-3*u < 4*m*k*u ∧ 4*m*k*u < v+u := by
  have pu : 0 < u := by rw [hu]; zpos
  have hkut : 2*m*k*u < v := by
    calc
      _ = 2*m*k*p*(q+r) := by rw [hu]; grind
      _ < 2*m*k*p*(2*r) := Int.mul_lt_mul_of_pos_left (by omega) (by zpos)
      _ = 4*m*k*p*r := by grind
      _ < q*r := Int.mul_lt_mul_of_pos_right h1 (by omega)
      _ = _ := hv.symm
  have kl := Int.lt_of_mul_lt_mul_right (Int.lt_trans hkut hs) (Int.le_of_lt pu)
  rw [show 2*m*k=m*(2*k) by grind,show 12*m^2=m*(12*m) by grind] at kl
  have kk := Int.lt_of_mul_lt_mul_left kl (show 0 ≤ m by omega)
  have p4 : 0 < 4*m*k := by zpos
  have hs1 : v < (4*m*k+3)*u := by
    calc
      _ = q*r := hv
      _ < (4*m*k+3)*p*r := Int.mul_lt_mul_of_pos_right h2 (by omega)
      _ < (4*m*k+3)*p*(q+r) := Int.mul_lt_mul_of_pos_left (by omega) (by zpos)
      _ = _ := by rw [hu]; grind
  have hs2 : 4*m*k*q < r := by
    have h := Int.mul_lt_mul_of_pos_right
      (Int.mul_lt_mul_of_pos_left (show k < 25*p by omega) (show 0 < 4*m by omega))
      (show 0 < q by omega)
    rw [show 4*m*(25*p)=100*m*p by grind] at h
    omega
  have hs3 : 4*m*k*u < v+u := by
    have t := Int.mul_lt_mul_of_pos_left hs2 (show 0 < p by omega)
    have s := Int.mul_lt_mul_of_pos_right h1 (show 0 < r by omega)
    have pq : 0 < p*q := by zpos
    rw [show 4*m*k*u=p*(4*m*k*q)+4*m*k*p*r by rw [hu]; grind,hv,hu,Int.mul_add p]
    omega
  rw [Int.add_mul] at hs1
  exact ⟨by omega,hs3⟩

private theorem fail_big_q (hp : 100000 < p) (h2 : 192*m^2 < p) (hq : p < q) (hr : q < r)
    (hu : u=p*(q+r)) (hv : v=q*r) (hs : v < 12*m^2*u) (h : p^2 < 8*q) : False := by
  have hu0 : 0 < u := by rw [hu]; zpos
  have h3 : p*u < 16*v := by
    calc
      _ = p^2*(q+r) := by rw [hu]; grind
      _ < (8*q)*(q+r) := Int.mul_lt_mul_of_pos_right h (by omega)
      _ < (8*q)*(2*r) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      _ = _ := by rw [hv]; grind
  have hz := Int.mul_lt_mul_of_pos_right h2 hu0
  rw [show 192*m^2*u=16*(12*m^2*u) by grind] at hz
  omega


private theorem contradiction (hm : 3 ≤ m) (hb : base m)
    (hu : 0 < u) (hn : 0 < n)
    (hk : 1 < k) (hd : 2*m+1 ∣ (k-1)^2)
    (kl : v-3*u < 4*m*k*u) (kh : 4*m*k*u < v+u)
    (hh : 2*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u) < δ m*v)
    (hl : m=24 → -v < ((4*m*n+1)*v-4*m*(8*m^2+2*m)*u)) : False := by
  have h₁ := Int.mul_le_mul_of_nonneg_left (show 1 ≤ n by omega) (show 0 ≤ 4*m by omega)
  have h₂ : δ m ≤ 7 := by unfold δ; grind
  have upper : (2*(4*m*n+1)-δ m)*(4*m*k-1) < 8*m*(8*m^2+2*m) := by
    have t₁ : (4*m*k-1)*u < v := by rw [Int.sub_mul,Int.one_mul]; omega
    have t₂ := Int.mul_lt_mul_of_pos_left t₁ (show 0 < 2*(4*m*n+1)-δ m by omega)
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hu)
    rw [Int.mul_assoc (2*(4*m*n+1)-δ m) (4*m*k-1) u,
      show 8*m*(8*m^2+2*m)*u=2*(4*m*(8*m^2+2*m)*u) by grind]
    rw [show (2*(4*m*n+1)-δ m)*v=2*((4*m*n+1)*v)-δ m*v by grind] at t₂
    omega
  rcases residues hb hk hd with nh | ⟨h24,hk24⟩
  · exact ordinary hb nh hn upper
  have lower : 4*m*(8*m^2+2*m) < (4*m*n+2)*(4*m*k+3) := by
    have h := hl h24
    have t₁ : v < (4*m*k+3)*u := by rw [Int.add_mul]; omega
    have t₂ := Int.mul_lt_mul_of_pos_left t₁ (show 0 < 4*m*n+2 by omega)
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hu)
    rw [Int.mul_assoc (4*m*n+2) (4*m*k+3) u]
    rw [show (4*m*n+2)*v=(4*m*n+1)*v+v by grind] at t₂
    omega
  rcases hk24 with t|t|t|t|t|t <;> rw [h24,t] at lower upper <;> simp [δ] at lower upper <;> omega

/-- At all small bases the only cutoff needed is p>100000. -/
theorem bounds {b c d e f g h : Int}
    (hm : 3 ≤ m) (hm' : m < 100) (hp : 100000 < p) (hq : p < q) (hr : q < r)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    q < 17*m^2*p ∧ r < 100*m*p*q := by
  have hp1 : 512*m < p := by omega
  have hbase := bases pa ha hm hm'
  have badalt : 100*m*p*q ≤ r → CubeHeightClose.Alt m p q :=
    CubeHeight.dichotomy (by omega) (by omega) hq hr pb pc pd pf pg ph hb hc hd hf hg hh
  by_cases hsmall : q ≤ 32*m*p
  · have h1 : 32*m < 17*m^2 := by
      rcases hbase with t|t|t|t|t|t|t|t|t <;> rw [t] <;> decide
    have uq := Int.mul_lt_mul_of_pos_right h1 (show 0 < p by omega)
    refine ⟨by omega,?_⟩
    by_cases hR : 100*m*p*q ≤ r
    · have := separated hm hbase hp1 (badalt hR)
      omega
    · omega
  have sep : 32*m*p < q := by omega
  have sep2 := Int.mul_lt_mul_of_pos_right (show 2 < 32*m by omega) (show 0 < p by omega)
  let u := p*(q+r)
  let v := q*r
  have pu : 0 < u := by unfold u; zpos
  have pv : 0 < v := by unfold v; zpos
  have uv : 16*m*u < v := smallU hm hp1 sep hr rfl rfl
  have uv1 : u < v := by
    have hz := Int.mul_lt_mul_of_pos_right (show 1 < 16*m by omega) pu
    omega
  have nbound := CubeNBounds.from_cube (by omega) (by omega) (by omega) hr
    pb pc pd pe pf pg ph hb hc hd he hf hg hh (show u=p*(q+r) from rfl) (show v=q*r from rfl) uv1
  have boost : 24 ≤ m → 40*m^4 < p := by
    intro h24
    have hp2 : 4*m^2 < p := by
      have t := Int.mul_self_le_mul_self (show 0 ≤ m by omega) (show m ≤ 100 by omega)
      rw [show m*m=m^2 by grind] at t
      omega
    have uv4 := Int.lt_trans (Int.mul_lt_mul_of_pos_right (show 4*m < 16*m by omega) pu) uv
    obtain ⟨hw1,hw2⟩ := CubeNBounds.small_aux hm (by omega) pb hb pu uv4 nbound.1 nbound.2.1
    have hw := CubeInterval.from_cube (by omega) (by omega) hq hr pc pd pe pf pg ph hc hd he hf hg hh
    have hY := CubeHSmall.H_pos hm (by omega) pa ha hw
    exact (large h24 hp2 ha hb (CubeNorm.norm hc hd he hf hg hh) (by omega) hw1 hw2).2
  obtain ⟨hδ,hsc,h24⟩ := scale hbase hp boost
  let x := CubeNorm.E p c d e f g h
  let D := CubeNPoly.D m u v
  let N := CubeCongruence.N m p b x
  let n := 16*m^3-4*m-N
  have nz : n ≠ 0 := CubeHeightPell.nonzero (by omega) (by omega) pb hb (CubeNorm.norm hc hd he hf hg hh)
  have n1 : -400*m^3*v^2 < p*(16*m*v^2*N-D^2) := nbound.2.2.2.1
  have n2 : p*(16*m*v^2*N-D^2) < 400*m^3*v^2 := nbound.2.2.2.2
  rw [show -400*m^3*v^2= -(400*m^3*v^2) by grind] at n1
  rw [Int.mul_comm p] at n1 n2
  obtain ⟨l1,l2,l3⟩ := approx hm hp hδ h24 pu uv (show n=16*m^3-4*m-N from rfl) (show D=_ from rfl) n1 n2
  obtain ⟨pn,small2⟩ := n_positive hm hbase pu pv nz l1 l2
  have m2 : 0 < m^2 := by zpos
  have uq : q < 17*m^2*p := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (show 0 < 2*r by omega))
    calc
      _ = 2*v := by unfold v; grind
      _ < 17*m^2*u := small2
      _ < 17*m^2*(p*(2*r)) := Int.mul_lt_mul_of_pos_left
        (Int.mul_lt_mul_of_pos_left (by omega) (by omega)) (by omega)
      _ = _ := by grind
  refine ⟨uq,?_⟩
  apply Classical.byContradiction
  intro bad
  have hR : 100*m*p*q ≤ r := by omega
  have ht := badalt hR
  have small : v < 12*m^2*u := by
    have h0 : 0 < m^2*u := by zpos
    rw [show 17*m^2*u=17*(m^2*u) by grind] at small2
    rw [show 12*m^2*u=12*(m^2*u) by grind]
    omega
  rcases ht with hq1 | ⟨k,hk,dk,kl,kh⟩
  · exact fail_big_q hp hsc hq hr rfl rfl small hq1
  · obtain ⟨t1,t2⟩ := close_to_k hm hp1 hq hr hR rfl rfl small hk kl kh
    exact contradiction hm hbase pu pn hk dk t1 t2 l2 l3


theorem from_cube {b c d e f g h : Int}
    (hm : 3 ≤ m) (hm' : m < 100) (hp : 100000 < p) (hq : p < q) (hr : q < r)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    r < 100*m*p*q :=
  (bounds hm hm' hp hq hr pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh).2

#print axioms bounds
#print axioms from_cube

end CubeHeightSmall


/-! ## CubeK -/

/-!
# Arithmetic of the K argument

The equation for K is unconditional on the eight square identities.  The
size estimates below explicitly assume the two inequalities on K.  Establishing
them from the square roots is a separate step.
-/
namespace CubeK

def K (p a b x y : Int) : Int := p*a*y - b*x - (p-1)^2

def W (a b x y : Int) : Int := b*y - a*x

variable {m p a b x y k w : Int}

theorem identity
    (ha : a^2 = m+1) (hb : b^2 = m*p+1) (hn : x^2 - p*y^2 = -((p-1)^3)) :
    p*(W a b x y)^2 = K p a b x y * (K p a b x y + 2*(p-1)^2) := by
  have hT : (p*a*y - b*x)^2 - p*(b*y - a*x)^2 = (p-1)^4 := by
    calc
      _ = (b^2 - p*a^2)*(x^2 - p*y^2) := by grind
      _ = _ := by rw [ha, hb, hn]; grind
  unfold K W
  grind

theorem small_dvd (heq : p*w^2 = k*(k + 2*(p-1)^2)) : p ∣ k*(k+2) := by
  exact ⟨w^2 - 2*k*(p-2), by grind⟩

theorem lower (hp : 0 < p) (hm : 0 < m)
    (heq : p*w^2 = k*(k + 2*(p-1)^2)) (hk : 0 < k) (hs : 32*m^2*k < p^2) :
    5*m < p ∧ (4*m)^4 < p^3 := by
  have hm2 : 0 < m^2 := Int.pow_pos hm
  have hpm : 5*m < p := by
    have h1 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ k by omega)
      (show 0 ≤ 32*m^2 by omega)
    have h2 : (5*m)^2 < p^2 := by
      rw [show (5*m)^2 = 25*m^2 by grind]
      omega
    by_cases h : p < 5*m
    · have hf := Int.mul_self_lt_mul_self (Int.le_of_lt hp) h
      rw [show p^2 = p*p by grind, show (5*m)^2 = (5*m)*(5*m) by grind] at h2
      omega
    · by_cases hEq : p = 5*m
      · rw [hEq] at h2
        omega
      · omega
  have hpk : p ≤ 3*k^2 := by
    have h0 := Int.le_of_dvd (Int.mul_pos hk (show 0 < k+2 by omega)) (small_dvd heq)
    have h1 := Int.mul_le_mul_of_nonneg_left (show k+2 ≤ 3*k by omega) (Int.le_of_lt hk)
    rw [show k*(3*k) = 3*k^2 by grind] at h1
    omega
  have h4 : 0 < m^4 := Int.pow_pos hm
  have h3 := Int.mul_le_mul_of_nonneg_left hpk (Int.le_of_lt h4)
  have h4k := Int.mul_self_lt_mul_self
    (Int.le_of_lt (Int.mul_pos (show 0 < 32*m^2 by omega) hk)) hs
  rw [show 32*m^2*k*(32*m^2*k) = 1024*(m^4*k^2) by grind,
      show p^2*p^2 = p*p^3 by grind] at h4k
  rw [show m^4*(3*k^2) = 3*(m^4*k^2) by grind] at h3
  refine ⟨hpm, Int.lt_of_mul_lt_mul_left ?_ (Int.le_of_lt hp)⟩
  rw [show p*(4*m)^4 = 256*(m^4*p) by grind]
  have hpos := Int.mul_pos h4 (show 0 < k^2 from Int.pow_pos hk)
  omega

theorem from_cube {q r c d e f g h : Int}
    (hm : 0 < m) (hp : 0 < p)
    (ha : a^2 = m + 1) (hb : b^2 = m*p + 1)
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1)
    (hg : g^2 = m*q*r + 1) (hh : h^2 = m*p*q*r + 1) :
    let X := CubeNorm.E p c d e f g h
    let Y := CubeNorm.F p c d e f g h
    let k := K p a b X Y
    p*(W a b X Y)^2 = k*(k + 2*(p-1)^2) ∧
    p ∣ k*(k+2) ∧
    (0 < k → 32*m^2*k < p^2 → 5*m < p ∧ (4*m)^4 < p^3) := by
  have heq := identity ha hb (CubeNorm.norm hc hd he hf hg hh)
  exact ⟨heq, small_dvd heq, lower hp hm heq⟩

#print axioms identity
#print axioms small_dvd
#print axioms lower
#print axioms from_cube
end CubeK

/-! ## CubeKBounds -/

/-! # K without real estimates
Compare two faces t=1 and t=r using integer sums D and differences T.
The conclusion has no assumptions on K and no finite search. -/
namespace CubeKBounds
open CubeK CubeNorm
set_option maxHeartbeats 1000000

macro "posk" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

private theorem sql {x y : Int} (hx : 0 < x) (h : x < y) : x^2 < y^2 := by
  have u := Int.mul_self_lt_mul_self (Int.le_of_lt hx) h
  rw [show x^2=x*x by grind,show y^2=y*y by grind]
  exact u

private theorem sqr {x y : Int} (hy : 0 < y) (h : x^2 < y^2) : x < y := by
  apply Classical.byContradiction
  intro e
  have u := Int.mul_self_le_mul_self (Int.le_of_lt hy) (show y ≤ x by omega)
  rw [show x^2=x*x by grind,show y^2=y*y by grind] at h
  omega

private theorem sqn (x : Int) : 0 ≤ x^2 := by
  by_cases h : 0 < x
  · exact Int.le_of_lt (Int.pow_pos h)
  by_cases g : x = 0
  · simp [g]
  rw [show x^2 = (-x)^2 by grind]
  exact Int.le_of_lt (Int.pow_pos (by omega))

def S (p a b c e : Int) := p*a*c - b*e
def T (a b c e : Int) := a*e - b*c
def D (a b c e : Int) := a*e + b*c

variable {m p q r a b c d e f g h : Int}

private theorem face (hm : 0 < m) (hp : 1 < p) (hq : 1 < q)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pe : 0 < e)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (he : e^2=m*p*q+1) :
    0 < S p a b c e ∧ 0 < T a b c e ∧ 0 < D a b c e ∧
    T a b c e * D a b c e = m*(p-1)*(q-1) ∧
    (S p a b c e)^2 = (p-1)^2 + p*(T a b c e)^2 ∧
    4*m^2*(p*q) < (D a b c e)^2 := by
  have sp : 0 < S p a b c e := by
    unfold S
    have e1 : (b*e)^2 < (p*a*c)^2 := by
      have t : (p*a*c)^2 - (b*e)^2 = (p-1)*(m*p + m*p*q + p+1) := by
        rw [show (p*a*c)^2 = p^2*a^2*c^2 by grind,show (b*e)^2=b^2*e^2 by grind,ha,hb,hc,he]
        grind
      have z : 0 < (p-1)*(m*p+m*p*q+p+1) := by
        have mp : 0 < m*p := by posk
        have mpq : 0 < m*p*q := by posk
        posk
      omega
    have := sqr (by posk) e1
    omega
  have dp : 0 < D a b c e := Int.add_pos (Int.mul_pos pa pe) (Int.mul_pos pb pc)
  have td : T a b c e * D a b c e = m*(p-1)*(q-1) := by
    unfold T D
    rw [show (a*e-b*c)*(a*e+b*c) = a^2*e^2 - b^2*c^2 by grind,ha,hb,hc,he]
    grind
  have tp : 0 < T a b c e := Int.pos_of_mul_pos_left (by rw [td]; posk) dp
  refine ⟨sp,tp,dp,td,?_,?_⟩
  · unfold S T
    have n : (p*a*c-b*e)^2 - p*(a*e-b*c)^2 = (p*a^2-b^2)*(p*c^2-e^2) := by grind
    rw [ha,hb,hc,he] at n
    grind
  · have low : m^2*(p*q) < (b*c)^2 := by
      rw [show (b*c)^2 = b^2*c^2 by grind,hb,hc,
        show (m*p+1)*(m*q+1) = m^2*(p*q)+m*p+m*q+1 by grind]
      have hm1 : 0 < m*p := by posk
      have hm2 : 0 < m*q := by posk
      omega
    have e1 : 2*(b*c)<D a b c e := by unfold T at tp; unfold D; omega
    have h1 := sql (by posk) e1
    rw [show (2*(b*c))^2 = 4*(b*c)^2 by grind] at h1
    rw [show 4*m^2*(p*q) = 4*(m^2*(p*q)) by grind]
    omega

private theorem D_upper (hp : 1 < p) (hq : 1 < q)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (he : e^2=m*p*q+1) :
    4*(p*q)*(D a b c e)^2 ≤ (4*m*(p*q)+(p+1)*(q+1))^2 := by
  have eq : (4*m*(p*q)+(p+1)*(q+1))^2 - 4*(p*q)*(D a b c e)^2 =
      4*(p*q)*(a*e-b*c)^2 + ((p-1)^2*(q+1)^2 + 4*p*(q-1)^2) := by
    have hh : (D a b c e)^2 + (a*e-b*c)^2 = 2*(a^2*e^2+b^2*c^2) := by unfold D; grind
    rw [ha,hb,hc,he] at hh
    rw [show (D a b c e)^2 = 2*((m+1)*(m*p*q+1)+(m*p+1)*(m*q+1)) - (a*e-b*c)^2 by omega]
    grind
  have z1 := Int.mul_nonneg (Int.le_of_lt (show 0 < 4*(p*q) by posk)) (sqn (a*e-b*c))
  have z2 : 0 < (p-1)^2*(q+1)^2 := by posk
  have z3 : 0 < 4*p*(q-1)^2 := by posk
  omega


private theorem compare {x y u v : Int} (hr : 1 < r)
    (hx : 0 < x) (hy : 0 < y)
    (hx' : u^2 = (x^2-1)*r+1) (hy' : v^2 = (y^2-1)*r+1) :
    u*v < r*(x*y) := by
  apply sqr (by posk)
  have h1 : 0 < x^2+y^2-1 := by
    have xx : 0 < x^2 := by posk
    have yy : 0 < y^2 := by posk
    omega
  have h2 : 0 < (r-1)*(r*(x^2+y^2-1)+1) := by
    have z : 0 < r*(x^2+y^2-1) := by posk
    posk
  have eq : (r*(x*y))^2-(u*v)^2 = (r-1)*(r*(x^2+y^2-1)+1) := by
    rw [show (u*v)^2=u^2*v^2 by grind, hx',hy']
    grind
  omega

variable {s t u v x y k : Int}

private theorem ratio (hm : 0 < m) (hp : 1 < p) (hq : 1 < q)
    (ht : 0 < t) (hx : 0 < x) (hy : 0 < y)
    (hD : y < r*x) (he : v*y = r*x*t)
    (hL : 4*(m*r)^2*(p*q) < y^2)
    (hU : 4*(p*q)*x^2 ≤ (4*m*(p*q)+(p+1)*(q+1))^2) :
    t < v ∧ 4*m*(q-1)*(p-1)*(v-t) < p*(q+1)*t := by
  have tv : t < v := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hy)
    rw [he, Int.mul_comm t y]
    exact Int.mul_lt_mul_of_pos_right hD ht
  have A : 0 < 4*m*(p*q) := by posk
  have B : 0 < (p+1)*(q+1) := by posk
  have C := Int.add_pos A B
  have dc : 4*m*(p*q)*(r*x) < (4*m*(p*q)+(p+1)*(q+1))*y := by
    apply sqr (Int.mul_pos C hy)
    calc
      _ = 4*(m*r)^2*(p*q)*(4*(p*q)*x^2) := by grind
      _ < y^2*(4*m*(p*q)+(p+1)*(q+1))^2 := Int.mul_lt_mul hL hU (by posk) (Int.le_of_lt (by posk))
      _ = _ := by grind
  have f : 4*m*(p*q)*(v-t) < (p+1)*(q+1)*t := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hy)
    calc
      _ = 4*m*(p*q)*(r*x)*t - 4*m*(p*q)*y*t := by
        rw [show 4*m*(p*q)*(v-t)*y = 4*m*(p*q)*(v*y) - 4*m*(p*q)*y*t by grind,he]
        grind
      _ < (4*m*(p*q)+(p+1)*(q+1))*y*t - 4*m*(p*q)*y*t := by
        have := Int.mul_lt_mul_of_pos_right dc ht
        omega
      _ = _ := by grind
  refine ⟨tv, Int.lt_of_mul_lt_mul_left ?_ (Int.le_of_lt (show 0 < p*q by posk))⟩
  calc
    _ = (q-1)*(p-1)*(4*m*(p*q)*(v-t)) := by grind
    _ < (q-1)*(p-1)*((p+1)*(q+1)*t) := Int.mul_lt_mul_of_pos_left f (by posk)
    _ < p*q*(p*(q+1)*t) := by
      have z : 0 < (p^2+q-1)*(q+1)*t := by
        have pp : 0 < p^2 := by posk
        posk
      have eq : p*q*(p*(q+1)*t) - (q-1)*(p-1)*((p+1)*(q+1)*t) =
          (p^2+q-1)*(q+1)*t := by grind
      omega

private theorem slope (hm : 0 < m) (ht : 0 < t) (htx : t*x = m*(p-1)*(q-1))
    (hs : s^2 = (p-1)^2+p*t^2) (hl : 4*m^2*(p*q) < x^2) :
    p*((q+1)*t)^2 < (q-1)^2*s^2 := by
  have e1 : 4*(p*q)*t^2 < (p-1)^2*(q-1)^2 := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < m^2 by posk))
    calc
      _ = 4*m^2*(p*q)*t^2 := by grind
      _ < x^2*t^2 := Int.mul_lt_mul_of_pos_right hl (by posk)
      _ = (t*x)^2 := by grind
      _ = _ := by rw [htx]; grind
  have eq : (q-1)^2*s^2 - p*((q+1)*t)^2 =
      (p-1)^2*(q-1)^2 - 4*(p*q)*t^2 := by rw [hs]; grind
  omega


private theorem bound (hm : 0 < m) (hp : 1 < p) (hq : 1 < q)
    (hs : 0 < s) (hu : 0 < u) (ht : 0 < t) (htv : t < v)
    (hsq : s^2 = (p-1)^2+p*t^2) (huq : u^2 = (p-1)^2+p*v^2)
    (hk : k = s*u - p*t*v - (p-1)^2)
    (hsl : p*((q+1)*t)^2 < (q-1)^2*s^2)
    (hrr : 4*m*(q-1)*(p-1)*(v-t) < p*(q+1)*t) :
    0 < k ∧ 32*m^2*k < p^2 := by
  have e1 : (s*u)^2 - (p*t*v+(p-1)^2)^2 = p*(p-1)^2*(v-t)^2 := by
    rw [show (s*u)^2 = s^2*u^2 by grind,hsq,huq]
    grind
  have kp : 0 < k := by
    have z : 0 < p*(p-1)^2*(v-t)^2 := by posk
    have gt := sqr (Int.mul_pos hs hu) (show (p*t*v+(p-1)^2)^2 < (s*u)^2 by omega)
    omega
  have e2 : 2*k*s^2 < p*(p-1)^2*(v-t)^2 := by
    have z : 0 < k^2 + 2*k*p*t*(v-t) := Int.add_pos (by posk) (by posk)
    have e3 : p*(p-1)^2*(v-t)^2 = 2*k*s^2 + (k^2 + 2*k*p*t*(v-t)) := by
      rw [← e1,hsq,hk]
      grind
    omega
  have rr := sql (by posk) hrr
  refine ⟨kp, Int.lt_of_mul_lt_mul_right ?_ (Int.le_of_lt (show 0 < p*((q+1)*t)^2 by posk))⟩
  calc
    _ < 32*m^2*k*((q-1)^2*s^2) := Int.mul_lt_mul_of_pos_left hsl (by posk)
    _ = 16*m^2*(q-1)^2*(2*k*s^2) := by grind
    _ < 16*m^2*(q-1)^2*(p*(p-1)^2*(v-t)^2) := Int.mul_lt_mul_of_pos_left e2 (by posk)
    _ = p*(4*m*(q-1)*(p-1)*(v-t))^2 := by grind
    _ < p*(p*(q+1)*t)^2 := Int.mul_lt_mul_of_pos_left rr (by omega)
    _ = _ := by grind

/-- The two bounds on K and both resulting growth conditions.
    Only p, q, r > 1 are needed, in any order. -/
theorem all_bounds
    (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d)
    (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2 = m + 1) (hb : b^2 = m*p + 1)
    (hc : c^2 = m*q + 1) (hd : d^2 = m*r + 1)
    (he : e^2 = m*p*q + 1) (hf : f^2 = m*p*r + 1)
    (hg : g^2 = m*q*r + 1) (hh : h^2 = m*p*q*r + 1) :
    let k := K p a b (E p c d e f g h) (F p c d e f g h)
    0 < k ∧ 32*m^2*k < p^2 ∧ 5*m < p ∧ (4*m)^4 < p^3 := by
  obtain ⟨sp,tp,xp,tx,ss,xlo⟩ := face hm hp hq pa pb pc pe ha hb hc he
  obtain ⟨up,_,yp,vy,uu,ylo⟩ := face (show 0 < m*r by posk) hp hq pd pf pg ph hd
    (show f^2=m*r*p+1 by rw [hf]; grind) (show g^2=m*r*q+1 by rw [hg]; grind)
    (show h^2=m*r*p*q+1 by rw [hh]; grind)
  have hD : D d f g h < r * D a b c e := by
    unfold D
    rw [Int.mul_add]
    exact Int.add_lt_add
      (compare (u := d) (v := h) hr pa pe (by rw [hd,ha]; grind) (by rw [hh,he]; grind))
      (compare (u := f) (v := g) hr pb pc (by rw [hf,hb]; grind) (by rw [hg,hc]; grind))
  have hv : T d f g h * D d f g h = r * D a b c e * T a b c e := by
    rw [vy,show r * D a b c e * T a b c e = r*(T a b c e * D a b c e) by grind,tx]
    grind
  obtain ⟨tv,rr⟩ := ratio hm hp hq tp xp yp hD hv ylo (D_upper hp hq ha hb hc he)
  have hk : K p a b (E p c d e f g h) (F p c d e f g h) =
      S p a b c e * S p d f g h - p * T a b c e * T d f g h - (p-1)^2 := by
    unfold K E F S T
    grind
  obtain ⟨kp,ks⟩ := bound hm hp hq sp up tp tv ss uu hk (slope hm tp tx ss xlo) rr
  exact ⟨kp,ks,lower (by omega) hm (identity ha hb (norm hc hd he hf hg hh)) kp ks⟩

#print axioms all_bounds
end CubeKBounds


/-! ## CubeNatural -/

/-! # Direct formulation in natural numbers -/
namespace CubeNatural

/-- n+1 is a square. -/
def step (n : Nat) := ∃ a : Nat, a^2 = n+1

/-- All eight shifted vertices are squares.  No order on the directions is imposed. -/
def Cube (m p q r : Nat) :=
  step m ∧ step (m*p) ∧ step (m*q) ∧ step (m*r) ∧
  step (m*p*q) ∧ step (m*p*r) ∧ step (m*q*r) ∧ step (m*p*q*r)

private theorem root {n : Nat} (h : step n) : ∃ x : Int, 0 < x ∧ x^2 = (n : Int)+1 := by
  obtain ⟨a,ha⟩ := h
  have hn : a ≠ 0 := by
    intro z
    rw [z] at ha
    simp at ha
  exact ⟨a, by omega, by rw [← Int.natCast_pow,ha]; simp⟩

variable {m p q r : Nat}

/-- Both growth bounds for the first generator, with all variables unbounded. -/
theorem growth (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    (cube : Cube m p q r) : 5*m < p ∧ (4*m)^4 < p^3 := by
  obtain ⟨am,bm,cm,dm,em,fm,gm,hm'⟩ := cube
  obtain ⟨a,pa,ha⟩ := root am
  obtain ⟨b,pb,hb⟩ := root bm
  obtain ⟨c,pc,hc⟩ := root cm
  obtain ⟨d,pd,hd⟩ := root dm
  obtain ⟨e,pe,he⟩ := root em
  obtain ⟨f,pf,hf⟩ := root fm
  obtain ⟨g,pg,hg⟩ := root gm
  obtain ⟨h,ph,hh⟩ := root hm'
  simp only [Int.natCast_mul] at hb hc hd he hf hg hh
  have res := CubeKBounds.all_bounds (m := m) (p := p) (q := q) (r := r)
    (by omega) (by omega) (by omega) (by omega) pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
  constructor
  · apply Int.ofNat_lt.mp
    simpa using res.2.2.1
  · apply Int.ofNat_lt.mp
    simpa using res.2.2.2

/-- A uniform obstruction. Any of the three generators that violates one of
    the inequalities rules out the entire cube. -/
theorem every_direction (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    (cube : Cube m p q r) :
    (5*m < p ∧ (4*m)^4 < p^3) ∧ (5*m < q ∧ (4*m)^4 < q^3) ∧
    (5*m < r ∧ (4*m)^4 < r^3) := by
  refine ⟨growth hm hp hq hr cube, growth hm hq hp hr ?_, growth hm hr hp hq ?_⟩
  · unfold Cube at *
    simp only [Nat.mul_comm, Nat.mul_left_comm] at *
    grind
  · unfold Cube at *
    simp only [Nat.mul_comm, Nat.mul_left_comm] at *
    grind

#print axioms growth
#print axioms every_direction
end CubeNatural

/-! ## CubeCut -/

/-! Bounds on a = sqrt(m+1) for the two finite audit ranges.
These results establish the outer limits and make no claims about the search. -/
namespace CubeNatural

variable {m p q r a P A : Nat}

theorem cut (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    (cube : Cube m p q r) (ha : a^2 = m+1) (hP : p ≤ P)
    (hA : P^3 ≤ (4*((A+1)^2-1))^4) : a ≤ A := by
  have h1 := (growth hm hp hq hr cube).2
  have h2 := Nat.pow_le_pow_left hP 3
  apply Classical.byContradiction
  intro e
  have h3 := Nat.pow_le_pow_left (show A+1 ≤ a by omega) 2
  have h4 := Nat.pow_le_pow_left (show 4*((A+1)^2-1) ≤ 4*m by omega) 4
  omega

theorem cut16 (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    (cube : Cube m p q r) (ha : a^2 = m+1) (hP : p ≤ 10^16) : a ≤ 500000 :=
  cut hm hp hq hr cube ha hP (by decide +kernel)

theorem cut18 (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : 1 < r)
    (cube : Cube m p q r) (ha : a^2 = m+1) (hP : p ≤ 10^18) : a ≤ 2811706 :=
  cut hm hp hq hr cube ha hP (by decide +kernel)

#print axioms cut16
#print axioms cut18
end CubeNatural

/-! ## CubeAudit -/

/-!
Uniform projection and a small, kernel-checked finite instance.
No bound is placed on the two larger generators.
-/
namespace CubeNatural
namespace Audit
def S (m p : Nat) := 16*m*p^2
def L (m p : Nat) := ((p-1)*((4*m+1)*p-1))^2
def U (m p : Nat) := ((p-1)*((4*m+1)*p+1))^2

def test (m p : Nat) : Bool :=
  let y := Nat.sqrt (L m p / S m p) + 1
  let z := p*y^2 - (p-1)^3
  decide (U m p ≤ S m p*y^2) || decide (z.sqrt^2 ≠ z)

def good (P m b : Nat) : Bool :=
  let t := b^2-1
  let p := t/m
  (t%m != 0) || decide (p ≤ 5*m) || decide (P < p) || test m p

def allBelow (f : Nat → Bool) (start : Nat) : Nat → Bool
  | 0 => true
  | n+1 => f (start+n) && allBelow f start n

def row (P a : Nat) : Bool :=
  let m := a^2-1
  allBelow (fun k => allBelow (good P m) (128*k) 128) 0 ((m*P+1).sqrt/128+1)


theorem covered {f : Nat → Bool} {s t i : Nat} (h : allBelow f s t = true)
    (h₁ : s ≤ i) (h₂ : i < s+t) : f i = true := by
  induction t with
  | zero => omega
  | succ t ih =>
    rw [allBelow, Bool.and_eq_true] at h
    by_cases e : i = s+t
    · rw [e]; exact h.1
    · exact ih h.2 (by omega)

private theorem le_root {n k : Nat} (h : k^2 ≤ n) : k ≤ n.sqrt := by
  have t : n < (n.sqrt+1)*(n.sqrt+1) := Nat.lt_succ_sqrt n
  by_cases z : n.sqrt+1 ≤ k
  · have a := Nat.mul_le_mul z z
    rw [Nat.pow_two] at h
    omega
  · omega

private theorem lt_root {n k : Nat} (h : n < k^2) : n.sqrt < k := by
  have t := Nat.sqrt_le n
  by_cases z : k ≤ n.sqrt
  · have a := Nat.mul_le_mul z z
    rw [Nat.pow_two] at h
    omega
  · omega

theorem floorEq {S₀ L₀ y : Nat} (hs : 0 < S₀)
    (lo : S₀*(y-1)^2 ≤ L₀) (hi : L₀ < S₀*y^2) :
    Nat.sqrt (L₀/S₀) + 1 = y := by
  rw [Nat.mul_comm S₀] at lo hi
  have l := le_root ((Nat.le_div_iff_mul_le hs).mpr lo)
  have u := lt_root ((Nat.div_lt_iff_lt_mul hs).mpr hi)
  omega

theorem squareOk (x : Nat) : (Nat.sqrt (x^2))^2 = x^2 := by
  have e := le_root (n:=x^2) (k:=x) (Nat.le_refl _)
  have h := Nat.mul_le_mul e e
  have g := Nat.sqrt_le (x^2)
  rw [Nat.pow_two x] at g h ⊢
  rw [Nat.pow_two]
  omega

/-- Every true cube fails the Boolean exclusion test. -/
theorem test_sound {m p : Nat} {X Y : Int}
    (hm : 0 < m) (hp : 1 < p) (hw : CubeInterval.window m p Y)
    (hn : X^2-(p:Int)*Y^2 = -(((p:Int)-1)^3)) : test m p = false := by
  let y := Y.natAbs
  have py : 0 < Y := hw.1
  have hy : (y : Int) = Y := Int.natAbs_of_nonneg (by omega)
  have hx : (X.natAbs : Int)^2 = X^2 := by rcases Int.natAbs_eq X with e | e <;> grind
  have br := CubeInterval.bracket (by omega) (by omega) hw
  have e1 : 1 ≤ (4*m+1)*p := by
    have k := Nat.mul_le_mul_right p (show 1 ≤ 4*m+1 by omega)
    omega
  have hs : 0 < S m p := Nat.mul_pos (Nat.mul_pos (by decide) hm) (Nat.pow_pos (by omega))
  have ls : (L m p : Int) = (((p:Int)-1)*((4*(m:Int)+1)*p-1))^2 := by
    unfold L
    simp only [Int.natCast_pow, Int.natCast_mul, Int.natCast_sub (show 1 ≤ p by omega),
      Int.natCast_sub e1, Int.natCast_add, Int.natCast_one]
    rfl
  have lo : S m p*(y-1)^2 ≤ L m p := by
    apply Int.ofNat_le.mp
    rw [ls,Int.natCast_mul,Int.natCast_pow,Int.natCast_sub (show 1 ≤ y by omega),hy]
    unfold S
    simp only [Int.natCast_mul,Int.natCast_pow,Int.natCast_one]
    exact br.1
  have hi : L m p < S m p*y^2 := by
    apply Int.ofNat_lt.mp
    rw [ls,Int.natCast_mul,Int.natCast_pow,hy]
    unfold S
    simp only [Int.natCast_mul,Int.natCast_pow]
    exact br.2
  have hu : S m p*y^2 < U m p := by
    apply Int.ofNat_lt.mp
    unfold S U
    simp only [Int.natCast_mul,Int.natCast_pow,hy,Int.natCast_add,
      Int.natCast_sub (show 1 ≤ p by omega),Int.natCast_one]
    exact hw.2.2
  have he : X.natAbs^2 + (p-1)^3 = p*y^2 := by
    apply Int.ofNat_inj.mp
    rw [Int.natCast_add,Int.natCast_mul,Int.natCast_pow,Int.natCast_pow,Int.natCast_pow,
      Int.natCast_sub (show 1 ≤ p by omega),Int.natCast_one,hy,hx]
    omega
  have ee : p*y^2-(p-1)^3 = X.natAbs^2 := by omega
  unfold test
  rw [floorEq hs lo hi]
  simp [ee, squareOk, Nat.not_le.mpr hu]

#print axioms test_sound

private theorem natRoot {n : Nat} (h : step n) : ∃ x : Int, 0 < x ∧ x^2 = (n : Int)+1 := by
  obtain ⟨a,ha⟩ := h
  have hn : a ≠ 0 := by
    intro z
    rw [z] at ha
    simp at ha
  exact ⟨a, by omega, by rw [← Int.natCast_pow,ha]; simp⟩

theorem cubeFailsTest {m p q r : Nat} (hm : 0 < m) (hp : 1 < p)
    (hq : p < q) (hr : q < r) (cube : Cube m p q r) : test m p = false := by
  obtain ⟨_,_,cm,dm,em,fm,gm,hm'⟩ := cube
  obtain ⟨c,pc,hc⟩ := natRoot cm
  obtain ⟨d,pd,hd⟩ := natRoot dm
  obtain ⟨e,pe,he⟩ := natRoot em
  obtain ⟨f,pf,hf⟩ := natRoot fm
  obtain ⟨g,pg,hg⟩ := natRoot gm
  obtain ⟨h,ph,hh⟩ := natRoot hm'
  simp only [Int.natCast_mul] at hc hd he hf hg hh
  have hw := CubeInterval.from_cube (by omega) (by omega) (by omega) (by omega)
    pc pd pe pf pg ph hc hd he hf hg hh
  exact test_sound hm hp hw (CubeNorm.norm hc hd he hf hg hh)

/-- A verified finite test of (a,b) implies a statement without any upper
    limit on q or r. P and A may be replaced by other proven cutoffs. -/
theorem reduce {P A m p q r : Nat}
    (bound : P^3 ≤ (4*((A+1)^2-1))^4)
    (audit : allBelow (row P) 2 (A-1) = true)
    (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (cube : Cube m p q r) : P < p := by
  apply Classical.byContradiction
  intro bad
  have hP : p ≤ P := by omega
  obtain ⟨a,ha⟩ := cube.1
  obtain ⟨b,hb⟩ := cube.2.1
  have ab := cut hm hp (by omega) (by omega) cube ha hP bound
  have aa : 2 ≤ a := by
    by_cases h : a ≤ 1
    · have th := Nat.pow_le_pow_left h 2
      omega
    · omega
  have bb := le_root (n:=m*P+1) (k:=b) (by have := Nat.mul_le_mul_left m hP; omega)
  have hrow := covered audit aa (by omega)
  unfold row at hrow
  rw [show a^2-1=m by omega] at hrow
  have hblock := covered (i:=b/128) hrow (by omega) (by omega)
  have hg := covered (i:=b) hblock (by omega) (by omega)
  have he : b^2-1 = m*p := by omega
  have hdiv := Nat.div_eq_of_eq_mul_right hm he
  have hmod := Nat.mod_eq_zero_of_dvd (show m ∣ b^2-1 from ⟨p,he⟩)
  have h5 := (growth hm hp (by omega) (by omega) cube).1
  have reject := cubeFailsTest hm hp hq hr cube
  simp [good, hdiv, hmod, reject, Nat.not_le.mpr h5, Nat.not_lt.mpr hP] at hg

#print axioms cubeFailsTest
#print axioms reduce

end Audit
end CubeNatural


/-! ## Cube100k -/

/-! Main end-to-end result, including a kernel-checked finite calculation. -/
namespace CubeNatural
namespace Audit
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 2000

private theorem combine {f : Nat → Bool} {s a b : Nat}
    (hl : allBelow f s a = true) (hr : allBelow f (s+a) b = true) :
    allBelow f s (a+b) = true := by
  induction b with
  | zero => exact hl
  | succ b ih =>
    rw [allBelow, Bool.and_eq_true] at hr
    rw [Nat.add_succ, allBelow, Bool.and_eq_true, ← Nat.add_assoc s a b]
    exact ⟨hr.1, ih hr.2⟩

private theorem c0 : allBelow (row 100000) 2 3 = true := by decide +kernel
private theorem c1 : allBelow (row 100000) 5 3 = true := by decide +kernel
private theorem c2 : allBelow (row 100000) 8 3 = true := by decide +kernel
private theorem c3 : allBelow (row 100000) 11 3 = true := by decide +kernel
private theorem c4 : allBelow (row 100000) 14 3 = true := by decide +kernel
private theorem c5 : allBelow (row 100000) 17 3 = true := by decide +kernel
private theorem c6 : allBelow (row 100000) 20 3 = true := by decide +kernel
private theorem c7 : allBelow (row 100000) 23 3 = true := by decide +kernel
private theorem c8 : allBelow (row 100000) 26 3 = true := by decide +kernel
private theorem c9 : allBelow (row 100000) 29 3 = true := by decide +kernel
private theorem c10 : allBelow (row 100000) 32 3 = true := by decide +kernel
private theorem c11 : allBelow (row 100000) 35 3 = true := by decide +kernel

theorem checked : allBelow (row 100000) 2 36 = true :=
  (combine (combine (combine c0 (combine c1 c2)) (combine c3 (combine c4 c5))) (combine (combine c6 (combine c7 c8)) (combine c9 (combine c10 c11))))
#print axioms checked

end Audit

/-- For every positive base and every ordered triple of distinct generators,
    with no upper bound on any parameter, the least generator must exceed 100000. -/
theorem least_gt_100000 {m p q r : Nat}
    (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (cube : Cube m p q r) : 100000 < p :=
  Audit.reduce (P:=100000) (A:=37) (by decide +kernel) Audit.checked hm hp hq hr cube

/-- The example at dimension two. -/
theorem dimension_two : step 3 ∧ step (3*5) ∧ step (3*8) ∧ step (3*5*8) :=
  ⟨⟨2,rfl⟩, ⟨4,rfl⟩, ⟨5,rfl⟩, ⟨11,rfl⟩⟩

#print axioms least_gt_100000
#print axioms dimension_two
end CubeNatural


/-! ## CubeSizes -/

/-! # From the eight natural square equations to size bounds -/
namespace CubeNatural
set_option maxHeartbeats 1200000

private theorem posRoot {n : Nat} (h : step n) : ∃ x : Int, 0 < x ∧ x^2 = (n : Int)+1 := by
  obtain ⟨a,ha⟩ := h
  have hn : a ≠ 0 := by
    intro z
    rw [z] at ha
    simp at ha
  exact ⟨a, by omega, by rw [← Int.natCast_pow,ha]; simp⟩

theorem reduce_bounds {m p q r a b c d e f g h : Int}
    (hm : 0 < m) (hp : 5*m < p) (hp0 : 100000 < p) (hq : p < q) (hr : q < r)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    3 ≤ m ∧ 4*m^2 < p ∧ 40*m < p ∧
    (100 ≤ m → (8*m*p < q → 56*m^4 < p) ∧ r < 100*m*p*q ∧
     ∃ u v : Int, u=CubeGap.den p c d e f g h ∧ v=CubeGap.den q b d e g f h ∧
       4*p < u^2*v ∧ 4*p < v^2*u ∧ 4*p*q < u^2*r ∧ 4*p*q < v^2*r) := by
  have ha2 : 2 ≤ a := by
    by_cases hs : a ≤ 1
    · have h1 := Int.mul_self_le_mul_self (Int.le_of_lt pa) hs
      rw [show a*a = a^2 by grind] at h1
      omega
    omega
  have hm3 : 3 ≤ m := by
    have h1 := Int.mul_self_le_mul_self (show (0:Int)≤2 by decide) ha2
    rw [show a*a = a^2 by grind] at h1
    omega
  have h4 : 4*m^2 < p := by
    by_cases h5 : 5 ≤ a
    · exact CubeHSmall.from_cube h5 hm3 hp hq hr pc pd pe pf pg ph ha hb hc hd he hf hg hh
    have h1 := Int.mul_self_le_mul_self (Int.le_of_lt pa) (show a ≤ 4 by omega)
    rw [show a*a = a^2 by grind] at h1
    have h2 := Int.mul_self_le_mul_self (Int.le_of_lt hm) (show m ≤ 15 by omega)
    rw [show m*m = m^2 by grind] at h2
    omega
  have h40 : 40*m < p := by
    by_cases h10 : 10 ≤ m
    · have h2 := Int.mul_le_mul_of_nonneg_right h10 (Int.le_of_lt hm)
      rw [show m*m = m^2 by grind] at h2
      omega
    omega
  refine ⟨hm3, h4, h40, ?_⟩
  intro hm100
  have jump : 8*m*p < q → 56*m^4 < p := by
    intro hbig
    have hw := CubeInterval.from_cube hm (by omega) hq hr pc pd pe pf pg ph hc hd he hf hg hh
    have hY := CubeHSmall.H_pos hm3 hp pa ha hw
    obtain ⟨hw1, hw2⟩ := CubeNBounds.small_x hm100 h4 hbig hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
    exact (CubeZDirect.large hm100 h4 ha hb (CubeNorm.norm hc hd he hf hg hh)
      (by omega) hw1 hw2).2
  have hhgt := CubeHeightClose.from_cube hm100 h4 hq hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
    (fun ht => by have := jump ht; omega)
  exact ⟨jump,hhgt,_,_,rfl,rfl,CubeGap.from_cube h ha2 ha (by omega) (by omega)
    hq hr pb pc pd pe pf pg hb hc hd he hf hg (Int.le_of_lt hhgt)⟩

theorem sizes {m p q r : Nat} (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (cube : Cube m p q r) :
    3 ≤ m ∧ 100000 < p ∧ 4*m^2 < p ∧ 40*m < p ∧
    (100 ≤ m → (8*m*p < q → 56*m^4 < p) ∧ r < 100*m*p*q) := by
  have h100 := least_gt_100000 hm hp hq hr cube
  have h5 := (growth hm hp (by omega) (by omega) cube).1
  obtain ⟨am,bm,cm,dm,em,fm,gm,hm'⟩ := cube
  obtain ⟨a,pa,ha⟩ := posRoot am
  obtain ⟨b,pb,hb⟩ := posRoot bm
  obtain ⟨c,pc,hc⟩ := posRoot cm
  obtain ⟨d,pd,hd⟩ := posRoot dm
  obtain ⟨e,pe,he⟩ := posRoot em
  obtain ⟨f,pf,hf⟩ := posRoot fm
  obtain ⟨g,pg,hg⟩ := posRoot gm
  obtain ⟨h,ph,hh⟩ := posRoot hm'
  simp only [Int.natCast_mul] at hb hc hd he hf hg hh
  obtain ⟨hm3,h4,h40,hu⟩ := reduce_bounds (m:=m) (p:=p) (q:=q) (r:=r) (by omega)
    (by omega) (by omega) (by omega) (by omega) pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
  refine ⟨by omega,h100,Int.ofNat_lt.mp (by simpa using h4),by omega,?_⟩
  intro hm100
  obtain ⟨jump,height,_⟩ := hu (by omega)
  constructor
  · intro hbig
    apply Int.ofNat_lt.mp
    simpa using jump (by simpa using Int.ofNat_lt.mpr hbig)
  · apply Int.ofNat_lt.mp
    simpa using height

#print axioms sizes
end CubeNatural

/-! ## CubeYLower -/

namespace CubeYLower
open CubeNorm CubeCongruence
set_option maxHeartbeats 1200000
local macro "posit" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q r a b c d e f g h x y : Int}

private theorem sq_lt {x y : Int} (hx : 0 ≤ x) (h : x < y) : x^2 < y^2 := by
  have k := Int.mul_self_lt_mul_self hx h
  rw [show x^2=x*x by grind,show y^2=y*y by grind]
  exact k

private theorem transferLo {A X Y n L : Int}
    (ha : n < A) (hn : 0 < n) (hy : 0 < Y)
    (hx : A*Y < X) (he : n^2*(X+n*Y)^2 < L*X*Y) :
    n^2*(A+n)^2 < L*A := by
  have ho : 0 < A := by omega
  have hx0 : 0 < X := Int.lt_trans (by posit) hx
  have k : n^2*Y < A*X := by
    calc
      _ < A^2*Y := Int.mul_lt_mul_of_pos_right (sq_lt (by omega) ha) hy
      _ = A*(A*Y) := by grind
      _ < _ := Int.mul_lt_mul_of_pos_left hx ho
  have hpos : 0 < n^2*(X-A*Y)*(A*X-n^2*Y) := by posit
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hx0 hy))
  calc
    _ = A*(n^2*(X+n*Y)^2)-n^2*(X-A*Y)*(A*X-n^2*Y) := by grind
    _ < A*(n^2*(X+n*Y)^2) := by omega
    _ < A*(L*X*Y) := Int.mul_lt_mul_of_pos_left he ho
    _ = _ := by grind

private theorem lowerF {B E F n A : Int} (hn : 0 < n) (ha : n < A) (pg : 0 < g)
    (pf : 0 < F) (hh : A*g^2 < B^2) (norm : E^2 = p*F^2-n^3)
    (rel : 2*B*g*E = n*(B^2-n*g^2)+F^2) :
    n^2*(A+n)^2 < 4*p*F^2*A := by
  have hnB := Int.lt_trans (Int.mul_lt_mul_of_pos_right ha (Int.pow_pos pg)) hh
  have ft : 0 < F^2 := by posit
  have ng : 0 < n*(B^2-n*g^2) := by posit
  have e1 := sq_lt (Int.le_of_lt ng) (show n*(B^2-n*g^2) < 2*B*g*E by omega)
  apply transferLo ha hn (Int.pow_pos pg) hh
  have e2 : (2*B*g*E)^2 - (n*(B^2-n*g^2))^2 =
      4*p*F^2*B^2*g^2-n^2*(B^2+n*g^2)^2 := by
    rw [show (2*B*g*E)^2 = 4*B^2*g^2*E^2 by grind,norm]
    grind
  omega

private theorem boundBL (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f)
    (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) :
    let B := e*d+c*f
    4*m*p*g^2 < B^2 := by
  intro B
  have hmp : 0 < m*p := by posit
  have hde : m*p*g^2 < (e*d)^2 := by
    have h1 : 0 < m*p*(q-1) := by posit
    have h2 : 0 < m*r := by posit
    have eq : (e*d)^2 = m*p*g^2 + m*p*(q-1) + m*r + 1 := by
      rw [show (e*d)^2=e^2*d^2 by grind,he,hd,hg]
      grind
    omega
  have hcf : m*p*g^2 < (c*f)^2 := by
    have h1 : 0 < m*p*(r-1) := by posit
    have h2 : 0 < m*q := by posit
    have eq : (c*f)^2 = m*p*g^2 + m*p*(r-1) + m*q + 1 := by
      rw [show (c*f)^2=c^2*f^2 by grind,hc,hf,hg]
      grind
    omega
  have hlow : ∀ t : Int, m*p*g^2 < t^2 → 0 < t → 2*t ≤ B → 4*m*p*g^2 < B^2 := by
    intro t ht htp htb
    have k := Int.mul_self_le_mul_self (show 0 ≤ 2*t by omega) htb
    rw [show 2*t*(2*t)=4*t^2 by grind,show B*B=B^2 by grind] at k
    rw [show 4*m*p*g^2=4*(m*p*g^2) by grind]
    omega
  by_cases w : e*d ≤ c*f
  · exact hlow _ hde (by posit) (by unfold B; omega)
  · exact hlow _ hcf (by posit) (by unfold B; omega)

theorem lower (hm : 0 < m) (hp : 1 < p) (hq : 1 < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    0 < F p c d e f g h ∧ ((p-1)*((4*m+1)*p-1))^2 < 16*m*p^2*(F p c d e f g h)^2 := by
  let A := e*f+p*c*d
  let B := e*d+c*f
  let x := E p c d e f g h
  let y := F p c d e f g h
  have hp0 : 0 < p := by omega
  have hn : 0 < p-1 := by omega
  have pa : 0 < A := Int.add_pos (by posit) (by posit)
  have pb : 0 < B := Int.add_pos (by posit) (by posit)
  have hAB : A^2-p*B^2=(p-1)^2 := by
    calc
      _ = (e^2-p*c^2)*(f^2-p*d^2) := by unfold A B; grind
      _ = _ := by rw [he,hf,hc,hd]; grind
  have hk : p*g^2-h^2=p-1 := by rw [hg,hh]; grind
  obtain ⟨py,h1,h2⟩ := CubeInterval.relations hp pg ph pa pb hAB hk
  change 0 < y at py
  change 2*B*g*x=(p-1)*(B^2-(p-1)*g^2)+y^2 at h1
  change 2*p*B*h*y=(p-1)*(p*B^2+(p-1)*h^2)-x^2 at h2
  have bl := boundBL hm hp hq hr pc pd pe pf hc hd he hf hg
  change 4*m*p*g^2 < B^2 at bl
  have hm' := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m by omega) (Int.le_of_lt hp0)
  have he1 : 4*m*p=4*(m*p) := by grind
  have hA : p-1 < 4*m*p := by omega
  have hxy : x^2=p*y^2-(p-1)^3 := by
    have e1 := norm hc hd he hf hg hh
    unfold x y
    omega
  have left := lowerF hn hA pg py bl hxy h1
  refine ⟨py,?_⟩
  change _ < 16*m*p^2*y^2
  rw [show 16*m*p^2*y^2=4*p*y^2*(4*m*p) by grind,
    show ((p-1)*((4*m+1)*p-1))^2=(p-1)^2*(4*m*p+(p-1))^2 by grind]
  exact left

private theorem sq_le {x z : Int} (hx : 0 ≤ x) (hz : x ≤ z) : x^2 ≤ z^2 := by
  have k := Int.mul_self_le_mul_self hx hz
  rw [show x^2=x*x by grind,show z^2=z*z by grind]
  exact k

private theorem reH (ha : a^2=m+1) (p y : Int) :
    H a p y = 4*a*y-(4*m+3)*(p-1)+1 := by
  unfold H
  have eq : a*a=m+1 := by grind
  grind

private theorem H_pos (hm : 3 ≤ m) (hp : 5*m < p) (pa : 0 < a)
    (ha : a^2=m+1) (hw : 0 < y ∧ ((p-1)*((4*m+1)*p-1))^2 < 16*m*p^2*y^2) :
    0 < H a p y := by
  obtain ⟨py,hlo⟩ := hw
  have h1 := Int.mul_lt_mul_of_pos_left hlo (show 0 < m+1 by omega)
  rw [show (m+1)*(16*m*p^2*y^2) = m*p^2*(4*a*y)^2 by
    rw [show (4*a*y)^2=16*a^2*y^2 by grind,ha]; grind] at h1
  have k1 : 0 < p*(p-1)^2*(p-4*m-2) := by posit
  have k2 : 0 < (m+1)*(p-1)^2 := by posit
  have k3 : 0 < m*p*(2*(4*m+3)*(p-1)-p) := by
    have t := Int.mul_le_mul_of_nonneg_right (show 2 ≤ 2*(4*m+3) by omega)
      (show 0 ≤ p-1 by omega)
    posit
  have e1 : (m+1)*((p-1)*((4*m+1)*p-1))^2 =
      m*p^2*((4*m+3)*(p-1)-1)^2 + p*(p-1)^2*(p-4*m-2)
      + (m+1)*(p-1)^2 + m*p*(2*(4*m+3)*(p-1)-p) := by grind
  rw [reH ha]
  apply Classical.byContradiction
  intro bad
  have w1 := sq_le (Int.le_of_lt (show 0 < 4*a*y by posit))
    (show 4*a*y ≤ (4*m+3)*(p-1)-1 by omega)
  have w2 := Int.mul_le_mul_of_nonneg_left w1 (Int.le_of_lt (show 0 < m*p^2 by posit))
  omega

theorem Y_pos (hm : 100 ≤ m) (hp : 4*m^2 < p) (pa : 0 < a)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hw : 0 < y ∧ ((p-1)*((4*m+1)*p-1))^2 < 16*m*p^2*y^2) :
    0 < H a p y - 1 := by
  have hm' := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt (show 0 < m by omega))
  rw [show m*m=m^2 by grind] at hm'
  have h0 := H_pos (by omega) (by omega) pa ha hw
  by_cases hY : H a p y = 1
  · have ha5 : 5 ≤ a := by
      by_cases lt : a ≤ 4
      · have := sq_le (Int.le_of_lt pa) lt
        omega
      omega
    have h64 := CubeHOne.bound64 ha5 (by omega) ha hb hn hY
    obtain ⟨py,hlo⟩ := hw
    have h1 := Int.mul_lt_mul_of_pos_left hlo (show 0 < m+1 by omega)
    rw [show (m+1)*(16*m*p^2*y^2) = m*p^2*(4*a*y)^2 by
      rw [show (4*a*y)^2=16*a^2*y^2 by grind,ha]; grind] at h1
    rw [reH ha] at hY
    rw [show 4*a*y=(4*m+3)*(p-1) by omega] at h1
    have h2 : 0 < (p-1)^2*(p*(p-8*m^2-10*m-2)+(m+1)) :=
      Int.mul_pos (by posit) (Int.add_pos (by posit) (by omega))
    have t : (m+1)*((p-1)*((4*m+1)*p-1))^2 =
      m*p^2*((4*m+3)*(p-1))^2+(p-1)^2*(p*(p-8*m^2-10*m-2)+(m+1)) := by grind
    omega
  omega

#print axioms Y_pos
end CubeYLower

/-! ## CubeHOneY -/

/-! Uniform upper bound on H_i-1 without assuming that i is the least generator. -/
namespace CubeYBound
open CubeNorm
set_option maxHeartbeats 900000
local macro "ypos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q r a c d e f g h : Int}

private theorem sqn (x : Int) : 0 ≤ x^2 := by
  by_cases h : 0 < x
  · exact Int.le_of_lt (Int.pow_pos h)
  by_cases g : x = 0
  · simp [g]
  rw [show x^2 = (-x)^2 by grind]
  exact Int.le_of_lt (Int.pow_pos (by omega))

private theorem transferHi {A X Y n L N : Int} (hN : 0 < N)
    (ha : n < A) (hn : 0 < n) (hy : 0 < Y)
    (hx0 : n*Y < X) (hx : X < A*Y) (he : L*X*Y ≤ N^2*(X+n*Y)^2) :
    L*A < N^2*(A+n)^2 := by
  have ho : 0 < A := by omega
  have hp : 0 < X := Int.lt_trans (by ypos) hx0
  have k : n^2*Y < A*X := by
    calc
      _ = n*(n*Y) := by grind
      _ < n*X := Int.mul_lt_mul_of_pos_left hx0 hn
      _ < _ := Int.mul_lt_mul_of_pos_right ha hp
  have hpos : 0 < N^2*(A*Y-X)*(A*X-n^2*Y) := by ypos
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hp hy))
  calc
    _ = A*(L*X*Y) := by grind
    _ ≤ A*(N^2*(X+n*Y)^2) := Int.mul_le_mul_of_nonneg_left he (by omega)
    _ < A*(N^2*(X+n*Y)^2)+N^2*(A*Y-X)*(A*X-n^2*Y) := by omega
    _ = _ := by grind

private theorem relations {A B : Int} (hp : 1 < p) (pg : 0 < g) (ph : 0 < h)
    (pa : 0 < A) (pb : 0 < B) (hn : A^2-p*B^2=(p-1)^2)
    (hk : p*g^2-h^2 = p-1) :
    let x := p*g*B-h*A
    let y := g*A-h*B
    0 < y ∧ 2*B*g*x = (p-1)*(B^2-(p-1)*g^2)+y^2 ∧
    2*p*B*h*y = (p-1)*(p*B^2+(p-1)*h^2)-x^2 := by
  intro x y
  have z : y*(g*A+h*B) = g^2*(A^2-p*B^2)+(p*g^2-h^2)*B^2 := by unfold y; grind
  have l : y^2-2*B*g*x = g^2*(A^2-p*B^2)-(p*g^2-h^2)*B^2 := by unfold x y; grind
  have u : x^2+2*p*B*h*y = p*B^2*(p*g^2-h^2)+h^2*(A^2-p*B^2) := by unfold x y; grind
  rw [hn,hk] at z l u
  refine ⟨Int.pos_of_mul_pos_left ?_ (Int.add_pos (Int.mul_pos pg pa) (Int.mul_pos ph pb)),?_,?_⟩
  · rw [z]
    exact Int.add_pos (by ypos) (by ypos)
  · grind
  · grind


private theorem f_upper {B E F n A : Int} (hn : 0 < n) (ph : 0 < h)
    (hp : 0 < p) (pb : 0 < B) (pf : 0 < F) (hx0 : n*h^2 < p*B^2)
    (hq : 0 < q) (ha : n*q<A)
    (hx : p*B^2*q < A*h^2) (rel : 2*p*B*h*F = n*(p*B^2+n*h^2)-E^2) :
    4*p*F^2*q*A < n^2*(A+n*q)^2 := by
  have h0 := sqn E
  have he := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < 2*p*B*h*F by ypos))
    (show 2*p*B*h*F ≤ n*(p*B^2+n*h^2) by omega)
  rw [show 2*p*B*h*F*(2*p*B*h*F)=4*p*F^2*(p*B^2)*h^2 by grind,
      show n*(p*B^2+n*h^2)*(n*(p*B^2+n*h^2))=n^2*(p*B^2+n*h^2)^2 by grind] at he
  have x0 := Int.mul_lt_mul_of_pos_right hx0 hq
  rw [show n*h^2*q=n*q*h^2 by grind] at x0
  apply transferHi (by ypos) ha (by ypos) (Int.pow_pos ph) x0 hx
  calc
    _ = 4*p*F^2*(p*B^2)*h^2*q^2 := by grind
    _ ≤ n^2*(p*B^2+n*h^2)^2*q^2 := Int.mul_le_mul_of_nonneg_right he (sqn q)
    _ = _ := by grind

private theorem compare (hm : 1 ≤ m) (hq : 1 < q) :
    4*(m+1)*64*m^4*q*((4*m+1)*q+5)^2 <
    (4*m*q+5)*(8*m^2*(4*m+3)*q+q+24*m^2)^2 := by
  have e1 :
      (4*m*q+5)*(8*m^2*(4*m+3)*q+q+24*m^2)^2-4*(m+1)*64*m^4*q*((4*m+1)*q+5)^2 =
      192*q^3*m^3 + 4*q^3*m + 512*q^2*m^5*(2*m-1) + 320*q^2*m^4 + 512*q^2*m^3 +
      240*q^2*m^2 + 5*q^2 + 128*q*m^4*(28*m-5) + 240*q*m^2 + 2880*m^4 := by grind
  apply Int.sub_pos.mp
  rw [e1]
  have h1 : 0 < 2*m-1 := by omega
  have h2 : 0 < 28*m-5 := by omega
  repeat' first | assumption | apply Int.add_pos | apply Int.mul_pos | apply Int.pow_pos | omega

private theorem to_y {F : Int} (hm : 1 ≤ m) (hp : 4 ≤ p) (hq : 1 < q)
    (ha : a^2=m+1) (hF : 4*p*F^2*q*(p*(4*m*q+5)) <
      (p-1)^2*(p*(4*m*q+5)+(p-1)*q)^2) :
    8*m^2*q*(CubeCongruence.H a p F-1) < (p-1)*(q+24*m^2) := by
  let T := 8*m^2*(4*m+3)*q+q+24*m^2
  let D := 4*m*q+5
  let W := (4*m+1)*q+5
  have t0 : 0 < T := by unfold T; repeat' first | apply Int.add_pos | apply Int.mul_pos | apply Int.pow_pos | omega
  have d0 : 0 < D := by unfold D; repeat' first | apply Int.add_pos | apply Int.mul_pos | omega
  have hl : 0 < p*D+(p-1)*q := Int.add_pos (by ypos) (by ypos)
  have e1 : p*D+(p-1)*q < p*W := by
    rw [show p*W=p*D+(p-1)*q+q by unfold D W; grind]
    omega
  have e2 := Int.mul_self_lt_mul_self (Int.le_of_lt hl) e1
  rw [show (p*D+(p-1)*q)*(p*D+(p-1)*q)=(p*D+(p-1)*q)^2 by grind,
    show p*W*(p*W)=(p*W)^2 by grind] at e2
  have h : 4*F^2*q*D < (p-1)^2*W^2 := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < p^2 by ypos))
    calc
      _ = 4*p*F^2*q*(p*D) := by grind
      _ < _ := hF
      _ < (p-1)^2*(p*W)^2 := Int.mul_lt_mul_of_pos_left e2 (by ypos)
      _ = _ := by grind
  have t := compare hm hq
  change 4*(m+1)*64*m^4*q*W^2 < D*T^2 at t
  have hs : (8*m^2*q*(4*a*F))^2 < ((p-1)*T)^2 := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt d0)
    calc
      _ = 4*(m+1)*64*m^4*q*(4*F^2*q*D) := by rw [←ha]; grind
      _ < 4*(m+1)*64*m^4*q*((p-1)^2*W^2) := Int.mul_lt_mul_of_pos_left h (by ypos)
      _ = 4*(m+1)*64*m^4*q*W^2*(p-1)^2 := by grind
      _ < D*T^2*(p-1)^2 := Int.mul_lt_mul_of_pos_right t (by ypos)
      _ = _ := by grind
  have ha1 : 8*m^2*q*(4*a*F) < (p-1)*T := by
    by_cases e : (p-1)*T ≤ 8*m^2*q*(4*a*F)
    · have k := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < (p-1)*T by ypos)) e
      rw [show ((p-1)*T)^2 = (p-1)*T*((p-1)*T) by grind,
        show (8*m^2*q*(4*a*F))^2=8*m^2*q*(4*a*F)*(8*m^2*q*(4*a*F)) by grind] at hs
      omega
    · omega
  have e : 8*m^2*q*(CubeCongruence.H a p F-1)-(p-1)*(q+24*m^2) =
      8*m^2*q*(4*a*F)-(p-1)*T := by unfold CubeCongruence.H T; grind
  omega

theorem upper (hm : 1 ≤ m) (hp : 4 ≤ p) (hq : 1 < q) (hr : q ≤ r)
    (_pa : 0 < a) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    8*m^2*q*(CubeCongruence.H a p (CubeNorm.F p c d e f g h)-1) < (p-1)*(q+24*m^2) := by
  let A := e*f+p*c*d
  let B := e*d+c*f
  have pA : 0 < A := Int.add_pos (by ypos) (by ypos)
  have pB : 0 < B := Int.add_pos (by ypos) (by ypos)
  have hAB : A^2-p*B^2=(p-1)^2 := by
    calc
      _ = (e^2-p*c^2)*(f^2-p*d^2) := by unfold A B; grind
      _ = _ := by rw [he,hf,hc,hd]; grind
  have hk : p*g^2-h^2=p-1 := by rw [hg,hh]; grind
  obtain ⟨py,_,ht⟩ := relations (by omega) pg ph pA pB hAB hk
  have hx0 : (p-1)*h^2 < p*B^2 := by
    have t1 := Int.mul_le_mul_of_nonneg_left (show 0 ≤ m-1 by omega) (show 0 ≤ m*p*q*r by
      exact Int.le_of_lt (by ypos))
    have t2 : 0 < m*p*q := by ypos
    have t3 : 0 < m*r := by ypos
    have t4 : 0 ≤ m*p*q*r*(m-1) := by simpa using t1
    have t5 : h^2 < (e*d)^2 := by
      rw [show (e*d)^2=e^2*d^2 by grind,he,hd,hh,
        show (m*p*q+1)*(m*r+1)=m*p*q*r+1+m*p*q*r*(m-1)+m*p*q+m*r by grind]
      omega
    have ef : 0 < c*f := by ypos
    have b1 := Int.mul_self_lt_mul_self (Int.le_of_lt (show 0 < e*d by ypos))
      (show e*d < B by unfold B; omega)
    rw [show e*d*(e*d)=(e*d)^2 by grind,show B*B=B^2 by grind] at b1
    exact Int.mul_lt_mul (by omega) (by omega) (by ypos) (by omega)
  have hxa : (p-1)*q < p*(4*m*q+5) := by
    have k := Int.mul_lt_mul_of_pos_right (show 1 < 4*m by omega) (show 0 < q by omega)
    rw [Int.one_mul] at k
    exact Int.mul_lt_mul (by omega) (by omega) (by omega) (by omega)
  have hx : p*B^2*q < p*(4*m*q+5)*h^2 := by
    have s1 := Int.mul_nonneg (Int.le_of_lt (show 0 < p*q by ypos)) (Int.sq_nonneg (e*d-c*f))
    have s2 := Int.mul_nonneg (Int.le_of_lt (show 0 < 2*m*p*q*(p+1) by ypos))
        (show 0 ≤ r-q by omega)
    have s3 := Int.mul_nonneg (Int.le_of_lt (show 0 < 4*p*q by ypos)) (show 0 ≤ m-1 by omega)
    have s4 := Int.mul_nonneg (show 0 ≤ p-4 by omega) (Int.sq_nonneg h)
    have e1 : B^2 = 2*(e^2*d^2+c^2*f^2)-(e*d-c*f)^2 := by unfold B; grind
    have eq : p*(4*m*q+5)*h^2-p*B^2*q =
        p*q*(e*d-c*f)^2 + 2*m*p*q*(p+1)*(r-q) + 4*p*q*(m-1) + 4*(p+1)+(p-4)*h^2 := by
      rw [e1,he,hd,hc,hf,hh]
      grind
    omega
  exact to_y hm hp hq ha (f_upper (by omega) ph (by omega) pB py hx0 (by omega) hxa hx ht)

#print axioms upper

end CubeYBound


/-! ## CubeHOneW -/
/-!
# Closing both exceptional branches for sufficiently large p

The sole additional estimate is an explicit approximation of N_p,
written as two integer inequalities with cleared denominators.
-/
namespace CubeNW
set_option maxHeartbeats 800000
local macro "posnw" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

variable {m p q r n k u v N D Z : Int}

private theorem approx (hm : 100 ≤ m) (hp : 2000*m^3 < p)
    (hu : 0 < u) (hv : 60*m*u < v)
    (hn : n=16*m^3-4*m-N)
    (hd : D=(16*m^2-2)*v-(4*m+1)*u)
    (h₁ : -(400*m^3*v^2) < (16*m*v^2*N-D^2)*p)
    (h₂ : (16*m*v^2*N-D^2)*p < 400*m^3*v^2) :
    let Z := (4*m*n+1)*v-4*m*(8*m^2+2*m)*u;
    -v < 8*Z ∧ 8*Z < v := by
  intro Z
  have m3 : 0 < 2000*m^3 := by posnw
  have pp : 0 < p := by omega
  have hu0 : 0 < 60*m*u := by posnw
  have pv : 0 < v := by omega
  let x := (4*m+1)*u
  let T := 16*m*v^2*N-D^2
  have px : 0 < x := by unfold x; posnw
  have sx : 14*x < v := by
    have h := Int.mul_lt_mul_of_pos_right (show 14*(4*m+1) < 60*m by omega) hu
    rw [Int.mul_assoc] at h
    exact Int.lt_trans h hv
  have su : 196*(x^2) < v^2 := by
    have h := Int.mul_self_lt_mul_self (show 0 ≤ 14*x by omega) sx
    rw [show 14*x*(14*x)=196*x^2 by grind,show v*v=v^2 by grind] at h
    exact h
  have sz := Int.mul_lt_mul_of_pos_right sx pv
  rw [show 14*x*v=14*(x*v) by grind,show v*v=v^2 by grind] at sz
  have h3 := Int.mul_lt_mul_of_pos_right hp (show 0 < v^2 by posnw)
  rw [show 2000*m^3*v^2=5*(400*m^3*v^2) by grind,Int.mul_comm p (v^2)] at h3
  change -(400*m^3*v^2)< T*p at h₁
  change T*p < 400*m^3*v^2 at h₂
  have t₁ : -v^2 < 5*T := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pp)
    rw [Int.neg_mul,Int.mul_assoc]
    omega
  have t₂ : 5*T < v^2 := by
    apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pp)
    rw [Int.mul_assoc]
    omega
  have eq : T = -(4*(Z*v)+4*(x*v)+x^2) := by
    unfold T Z x
    rw [hd,hn]
    grind
  have zx : 0 < x*v := by posnw
  have x2 : 0 < x^2 := by posnw
  constructor
  · apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [Int.neg_mul, show v*v=v^2 by grind, Int.mul_assoc]
    omega
  · apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt pv)
    rw [show v*v=v^2 by grind, Int.mul_assoc]
    omega

private theorem n_positive (hm : 100 ≤ m) (hu : 0 < u) (hv : 0 < v)
    (hn : n ≠ 0)
    (hl : -v < 8*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u))
    (hh : 8*((4*m*n+1)*v-4*m*(8*m^2+2*m)*u) < v) :
    0 < n ∧ v < (8*m^2+2*m)*u := by
  have m2 : 0 < m^2 := by posnw
  have t : 0 < 4*m*(8*m^2+2*m)*u := by posnw
  have pn : 0 < n := by
    by_cases h : n < 0
    · have h₁ := Int.mul_le_mul_of_nonneg_left (show n ≤ -1 by omega) (show 0 ≤ 4*m by omega)
      have h₂ := Int.mul_le_mul_of_nonneg_right (show 4*m*n+1 ≤ -1 by omega) (Int.le_of_lt hv)
      omega
    · omega
  refine ⟨pn,?_⟩

  have h₁ := Int.mul_le_mul_of_nonneg_left (show 1 ≤ n by omega) (show 0 ≤ 4*m by omega)
  have h₂ := Int.mul_le_mul_of_nonneg_right (show 4*m+1 ≤ 4*m*n+1 by omega) (Int.le_of_lt hv)
  rw [Int.add_mul,Int.one_mul] at h₂
  apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ 4*m by omega)
  rw [← Int.mul_assoc]
  omega

variable {b c d e f g h : Int}
theorem upper_q (hm : 100 ≤ m) (hp : 2000*m^3 < p) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    q < 17*m^2*p := by
  apply Classical.byContradiction
  intro bad
  have hm3 : 0 < m^3 := by posnw
  have m2 := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ m by omega)
  rw [show m*100=100*m by grind,show m*m=m^2 by grind] at m2
  have pp : 30 < p := by omega
  have qbig := Int.mul_lt_mul_of_pos_right (show 120*m < 17*m^2 by omega) (show 0 < p by omega)
  have qsm := Int.mul_lt_mul_of_pos_right (show 2 < 120*m by omega) (show 0 < p by omega)
  have hq2 : 2*p < q := by omega
  have hr0 : 0 < r := by omega
  have hq0 : 0 < q := by omega
  have pu : 0 < p*(q+r) := by posnw
  have ht : 60*m*(p*(q+r)) < q*r := by
    calc
      _ = 60*m*p*(q+r) := by grind
      _ < 60*m*p*(2*r) := Int.mul_lt_mul_of_pos_left (by omega) (by posnw)
      _ = 120*m*p*r := by grind
      _ < _ := Int.mul_lt_mul_of_pos_right (by omega) hr0
  have huv := Int.lt_trans (show p*(q+r) < 60*m*(p*(q+r)) by
    have := Int.mul_lt_mul_of_pos_right (show 1 < 60*m by omega) pu
    rw [Int.one_mul] at this;exact this) ht
  have res := CubeNBounds.from_cube (by omega) pp hq2 hr pb pc pd pe pf pg ph hb hc hd he hf hg hh rfl rfl huv
  have hl := res.2.2.2.1
  have hi := res.2.2.2.2
  rw [Int.mul_comm p (_-_), show -400*m^3*(q*r)^2= -(400*m^3*(q*r)^2) by grind] at hl
  rw [Int.mul_comm p (_-_)] at hi
  obtain ⟨sl,sh⟩ := approx hm hp pu ht rfl rfl hl hi
  have nn := CubeHeightPell.nonzero (show 1 < m by omega) (by omega) pb hb (CubeNorm.norm hc hd he hf hg hh)
  have nt := (n_positive hm pu (show 0 < q*r by posnw) nn sl sh).2
  apply bad
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt hr0)
  calc
    _ < _ := nt
    _ < (8*m^2+2*m)*(p*(2*r)) := Int.mul_lt_mul_of_pos_left
      (Int.mul_lt_mul_of_pos_left (by omega) (by omega)) (by omega)
    _ = (16*m^2+4*m)*(p*r) := by grind
    _ < 17*m^2*(p*r) := Int.mul_lt_mul_of_pos_right (by omega) (by posnw)
    _ = _ := by grind

#print axioms upper_q
end CubeNW


/-! ## CubeBootstrap -/

namespace CubeBootstrap
set_option maxHeartbeats 1300000
open CubeNorm CubeCongruence CubeGap
local macro "bpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q r a b c d e f g h u v y : Int}

theorem data (hm : 100 ≤ m) (hp : 4*m^2 < p) (hq : 4*m^2 < q) (hr : q < r)
    (pa : 0 < a) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    let u := den p c d e f g h
    let Y := H a p (F p c d e f g h) - 1
    0 < u ∧ u ≤ Y ∧ 8*m^2*q*Y < (p-1)*(q+24*m^2) := by
  intro u Y
  have hm2 : 0 < m^2 := by bpos
  have hu := den_pos c d e f g h (show 1 < p by omega)
  have hl := CubeYLower.lower (by omega) (by omega) (by omega) hr pc pd pe pf pg ph hc hd he hf hg hh
  have hy := CubeYLower.Y_pos hm hp pa ha hb (norm hc hd he hf hg hh) hl
  have hdY : u ∣ Y := H_mod _ (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  exact ⟨hu,Int.le_of_dvd hy hdY, CubeYBound.upper (by omega) (by omega) (by omega)
    (by omega) pa pc pd pe pf pg ph ha hc hd he hf hg hh⟩

theorem upper_p (hm : 0 < m) (hp : 1 < p) (hq : p < q)
    (hy : 8*m^2*q*y < (p-1)*(q+24*m^2)) : 8*m^2*y < p+24*m^2 := by
  apply Int.lt_of_mul_lt_mul_right _ (show 0 ≤ q by omega)
  have h1 := Int.mul_lt_mul_of_pos_left (show p-1 < q by omega) (show 0 < 24*m^2 by bpos)
  rw [show 8*m^2*q*y=8*m^2*y*q by grind,show (p-1)*(q+24*m^2)=p*q-q+24*m^2*(p-1) by grind] at hy
  rw [show (p+24*m^2)*q=p*q+24*m^2*q by grind]
  omega

theorem upper_q (hm : 0 < m) (hp : 1 < p) (hl : q ≤ 8*m*p)
    (hv : v ≤ y) (hy : 8*m^2*p*y < (q-1)*(p+24*m^2)) : m*v < p+24*m^2 := by
  have h1 := Int.mul_lt_mul_of_pos_right (show q-1 < 8*m*p by omega)
    (Int.add_pos (show 0 < p by omega) (show 0 < 24*m^2 by bpos))
  have h2 := Int.mul_le_mul_of_nonneg_left hv (Int.le_of_lt (show 0 < 8*m^2*p by bpos))
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < 8*m*p by bpos))
  rw [show 8*m*p*(m*v)=8*m^2*p*v by grind]
  omega

theorem grow (hm : 100 ≤ m) (hp : 4*m^2 < p) (hu : 0 < u)
    (ub : 8*m^2*u < p+24*m^2) (vb : m*v < p+24*m^2) (hg : 4*p < u^2*v) :
    100*m^2 < p ∧ 15 < u := by
  have m2 : 0 < m^2 := by bpos
  have h0 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ 4*p by omega)
  have h1 := Int.mul_lt_mul_of_pos_left hg (show 0 < m by omega)
  have h2 := Int.mul_lt_mul_of_pos_left vb (show 0 < u^2 by bpos)
  rw [show m*(u^2*v)=u^2*(m*v) by grind] at h1
  have h3 : 400*p < u^2*(p+24*m^2) := by omega
  have h8 : 8 ≤ u := by
    by_cases h : u ≤ 7
    · have k := Int.mul_self_le_mul_self (Int.le_of_lt hu) h
      rw [show u*u=u^2 by grind] at k
      have t := Int.mul_le_mul_of_nonneg_right (show u^2 ≤ 49 by omega) (show 0 ≤ p+24*m^2 by omega)
      omega
    omega
  have hp40 : 40*m^2 < p := by
    have t := Int.mul_le_mul_of_nonneg_left h8 (show 0 ≤ 8*m^2 by omega)
    omega
  have h16 : 16 ≤ u := by
    by_cases h : u ≤ 15
    · have k := Int.mul_self_le_mul_self (Int.le_of_lt hu) h
      rw [show u*u=u^2 by grind] at k
      have t := Int.mul_le_mul_of_nonneg_right (show u^2 ≤ 225 by omega) (show 0 ≤ p+24*m^2 by omega)
      omega
    omega
  have t := Int.mul_le_mul_of_nonneg_left h16 (show 0 ≤ 8*m^2 by omega)
  omega

theorem bootstrap (hm : 100 ≤ m) (hp : 4*m^2 < p) (hq : p < q) (hr : q < r)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d)
    (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (jump : 8*m*p < q → 56*m^4 < p)
    (gap : 4*p < (den p c d e f g h)^2 * den q b d e g f h) :
    let u := den p c d e f g h
    let Y := H a p (F p c d e f g h) - 1
    100*m^2 < p ∧ q < 17*m^2*p ∧ (15 < u ∨ 56*m^4 < p) ∧
    0 < Y ∧ 8*m^2*Y < p+24*m^2 ∧ m^2*Y < p-1 := by
  intro u Y
  have m2 : 0 < m^2 := by bpos
  obtain ⟨hu,huY,hy⟩ := data hm hp (by omega) hr pa pc pd pe pf pg ph ha hb hc hd he hf hg hh
  have hyb := upper_p (by omega) (by omega) hq hy
  have ht : 100*m^2 < p ∧ q < 17*m^2*p ∧ (15 < u ∨ 56*m^4 < p) := by
    by_cases hlarge : 8*m*p < q
    · have j := jump hlarge
      have t := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt (show 0 < m^3 by bpos))
      have t' := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt m2)
      rw [show m*m^3=m^4 by grind] at t
      rw [show m*m^2=m^3 by grind] at t'
      exact ⟨by omega, CubeNW.upper_q hm (by omega) hr pb pc pd pe pf pg ph hb hc hd he hf hg hh,Or.inr j⟩
    have he' : e^2=m*q*p+1 := by grind
    have hh' : h^2=m*q*p*r+1 := by grind
    obtain ⟨_,hvY,hyq⟩ := data hm (by omega) hp (show p < r by omega)
      pa pb pd pe pg pf ph ha hc hb hd he' hg hf hh'
    have vb := upper_q (by omega) (by omega) (by omega) hvY hyq
    have tub := Int.mul_le_mul_of_nonneg_left huY (show 0 ≤ 8*m^2 by omega)
    obtain ⟨t1,t2⟩ := grow hm hp hu (Int.lt_of_le_of_lt tub hyb) vb gap
    have t := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
    rw [show m*m=m^2 by grind] at t
    have t' := Int.mul_lt_mul_of_pos_right (show 8*m < 17*m^2 by omega) (show 0 < p by omega)
    exact ⟨t1,by omega,Or.inl t2⟩
  change 8*m^2*Y < p+24*m^2 at hyb
  rw [show 8*m^2*Y=8*(m^2*Y) by grind] at hyb
  have hY : 0 < Y := Int.lt_of_lt_of_le hu huY
  refine ⟨ht.1,ht.2.1,ht.2.2,hY,?_,?_⟩
  · rw [show 8*m^2*Y=8*(m^2*Y) by grind]
    omega
  · omega

#print axioms bootstrap

end CubeBootstrap

/-! ## CubeSeven -/

/-! An arithmetic exclusion of Z = 7. -/
namespace CubeSeven
open CubeCongruence CubeZDirect
set_option maxHeartbeats 1400000
local macro "spos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {a b m p x y w Y d D v V r q : Int}

theorem factors (hm : m ≠ 0) (hp : p ≠ 0)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hz : Z m a p b x y = 7) :
    let V := (4*m-1)*b - L m p b x
    let v := b*V
    let Y := H a p y-1
    let D := N m p b x-Nstar m
    p*m^2*Y^2 = (v-(p-1))*(v+(8*m-1)*(p-1)) ∧
    p*D = (8*m-1)*(p-1)-2*(4*m-1)*v+V^2 ∧
    (p-1)*D = (m+1)*V^2-m^2*Y^2 ∧
    p-1 = m*(8*m+6)*Y+D := by
  intro V v Y D
  have id := direct hm hp ha hb hn
  have ba := balance hp hb hn
  have li := linear (a:=a) hm hp hb hn
  have hw : defect m p b x = v+m*p+1 := by unfold v V defect; grind
  change p*m^2*((p-1)*Z m a p b x y+Y^2) = _ at id
  rw [hw,hz] at id
  rw [hw,show 4*m*b-L m p b x = V+b by unfold V; grind] at ba
  rw [hz] at li
  change p*D = _ at ba
  change m*(8*m+6)*Y = p-1-D + _ at li
  have hV : v^2=(m*p+1)*V^2 := by rw [← hb,show v^2=b^2*V^2 by unfold v; grind]
  have hv : v=b*V := rfl
  have h1 : p*m^2*Y^2 = (v-(p-1))*(v+(8*m-1)*(p-1))  := by
    rw [show p*m^2*Y^2=p*m^2*((p-1)*7+Y^2)-p*m^2*((p-1)*7) by grind,id]
    grind
  have h2 : p*D = (8*m-1)*(p-1)-2*(4*m-1)*v+V^2 := by rw [ba]; unfold v; grind
  refine ⟨h1,h2,?_,by grind⟩
  apply Int.eq_of_mul_eq_mul_left hp
  rw [show p*((p-1)*D)=(p-1)*(p*D) by grind,h2,show p*((m+1)*V^2-m^2*Y^2)=(m*p+1)*V^2+(p-1)*V^2-p*m^2*Y^2 by grind,← hV,h1]
  grind

private theorem positive_shift (hm : 100 ≤ m) (hp : 100*m^2 < p)
    (hy : 0 < Y) (hw : 0 < v+m*p+1) (hu : v+m*p+1 ≤ (2*m+2)*p)
    (h1 : p*m^2*Y^2 = (v-(p-1))*(v+(8*m-1)*(p-1))) :
    p-1 < v ∧ m*Y^2 < 10*(v-(p-1)) := by
  have hm2 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at hm2
  have hmp := Int.mul_lt_mul_of_pos_right (show 2 < m by omega) (show 0 < p by omega)
  have he : (8*m-1)*(p-1) = 8*(m*p)-p-8*m+1 := by grind
  have hh : 0 < v+(8*m-1)*(p-1) := by omega
  have ht : p-1 < v := by
    by_cases h : v ≤ p-1
    · have h' := Int.mul_le_mul_of_nonneg_right (show v-(p-1) ≤ 0 by omega) (Int.le_of_lt hh)
      rw [Int.zero_mul] at h'
      have h0 : 0 < p*m^2*Y^2 := by spos
      omega
    omega
  have ht2 : v+(8*m-1)*(p-1) < 10*(m*p) := by
    rw [show (2*m+2)*p=2*(m*p)+2*p by grind] at hu
    omega
  refine ⟨ht,?_⟩
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt (show 0 < m*p by spos))
  calc
    _ = p*m^2*Y^2 := by grind
    _ = _ := h1
    _ < (v-(p-1))*(10*(m*p)) := Int.mul_lt_mul_of_pos_left ht2 (by omega)
    _ = _ := by grind

private theorem saturate (hm : 0 < m) (hp : 0 < p) (hq : p < q) (hr : q < r)
    (hd : 0 < d) (hy : 0 < Y) (hdY : d ∣ Y)
    (hgap : 4*p*q < d^2*r) (ht : m*Y^2 < 10*(v-(p-1)))
    (hcap : 3*(v-(p-1))*r ≤ 4*m*p^2) : d=Y := by
  have h0 := Int.mul_lt_mul_of_pos_left hq hp
  have h1 := Int.mul_lt_mul_of_pos_left (show 4*p^2 < d^2*r by
    rw [show p*p=p^2 by grind] at h0
    rw [show 4*p*q=4*(p*q) by grind] at hgap
    omega) hm
  rw [show m*(4*p^2)=4*m*p^2 by grind,show m*(d^2*r)=m*d^2*r by grind] at h1
  have h2 := Int.lt_of_mul_lt_mul_right (Int.lt_of_le_of_lt hcap h1) (show 0 ≤ r by omega)
  by_cases eq : d=Y
  · exact eq
  obtain ⟨k,hk⟩ := hdY
  have h3 : 2 ≤ k := by
    by_cases hs : k ≤ 0
    · have := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt hd)
      rw [Int.mul_zero] at this
      omega
    by_cases h : k=1
    · rw [h,Int.mul_one] at hk
      omega
    omega
  have h4 := Int.mul_le_mul_of_nonneg_left h3 (Int.le_of_lt hd)
  rw [← hk,Int.mul_comm d] at h4
  have h5 := Int.mul_self_le_mul_self (show 0 ≤ 2*d by omega) h4
  rw [show 2*d*(2*d)=4*d^2 by grind,show Y*Y=Y^2 by grind] at h5
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (Int.le_of_lt hm)
  rw [show m*(4*d^2)=4*(m*d^2) by grind] at h6
  have h7 : 0 < m*d^2 := by spos
  omega

private theorem vanish (hm : 100 ≤ m) (hp : 100*m^2 < p)
    (hy : 0 < Y) (hy' : m^2*Y < p-1)
    (hD : Y ∣ D) (ht : p-1 < v) (hu : v+m*p+1 ≤ (2*m+2)*p)
    (hV : v^2=(m*p+1)*V^2)
    (h2 : p*D=(8*m-1)*(p-1)-2*(4*m-1)*v+V^2)
    (h3 : (p-1)*D=(m+1)*V^2-m^2*Y^2)
    (h4 : p-1=m*(8*m+6)*Y+D) : D=0 := by
  have hm2 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at hm2
  have hmp := Int.mul_lt_mul_of_pos_right (show 2 < m by omega) (show 0 < p by omega)
  rw [show (2*m+2)*p=2*(m*p)+2*p by grind] at hu
  have hv : V^2 < 2*v := by
    apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ m*p+1 by omega)
    calc
      _ = v*v := by rw [←hV]; simp [Int.pow_succ]
      _ < (2*(m*p+1))*v := Int.mul_lt_mul_of_pos_right (by omega) (by omega)
      _ = _ := by grind
  have hD3 : D < 3 := by
    have ht' := Int.mul_lt_mul_of_pos_left ht (show 0 < 8*m-4 by omega)
    rw [show (8*m-1)*(p-1)-2*(4*m-1)*v+V^2 =
      3*(p-1)+(8*m-4)*(p-1)-(8*m-4)*v+(V^2-2*v) by grind] at h2
    apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ p by omega)
    omega
  have hD4 : -Y < D := by
    have t := Int.mul_lt_mul_of_pos_right hy' hy
    rw [show m^2*Y*Y=m^2*Y^2 by grind] at t
    have w : 0 ≤ V^2 := by
      by_cases t : 0 < V
      · exact Int.le_of_lt (Int.pow_pos t)
      by_cases g : V = 0
      · simp [g]
      rw [show V^2 = (-V)^2 by grind]
      exact Int.le_of_lt (Int.pow_pos (by omega))
    have z := Int.mul_nonneg (show 0 ≤ m+1 by omega) w
    apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ p-1 by omega)
    rw [Int.mul_neg]
    omega
  have hY : 3 < Y := by
    by_cases hs : Y ≤ 3
    · have t := Int.mul_le_mul_of_nonneg_left hs (Int.le_of_lt (show 0 < m*(8*m+6) by spos))
      rw [show m*(8*m+6)*3=24*m^2+18*m by grind] at t
      omega
    omega
  by_cases h : D < 0
  · have := Int.le_of_dvd (show 0 < -D by omega) (Int.dvd_neg.mpr hD)
    omega
  by_cases h' : 0 < D
  · have := Int.le_of_dvd h' hD
    omega
  omega

private theorem impossible (ha : a^2=m+1) (pa : 1 < a)
    (hy : 0 < Y) (hY : H a p y-1=Y) (hdy : Y ∣ y)
    (h4 : p-1=m*(8*m+6)*Y) : False := by
  obtain ⟨k,hk⟩ := hdy
  unfold H at hY
  let A := m*(8*m+6)
  have e : 1 = A-4*a*(A*a-k) := by
    apply Int.eq_of_mul_eq_mul_right (show Y ≠ 0 by omega)
    rw [Int.one_mul,show (A-4*a*(A*a-k))*Y=A*Y-4*a*(A*Y*a-Y*k) by grind]
    change p-1=A*Y at h4
    rw [←h4,←hk]
    omega
  have hdiv : a ∣ 1 := by
    refine ⟨4*(A*a-k)-a*(8*m-2),?_⟩
    rw [show a*(4*(A*a-k)-a*(8*m-2))=4*a*(A*a-k)-a^2*(8*m-2) by grind,ha]
    have he : (m+1)*(8*m-2)=A-2 := by unfold A; grind
    omega
  have := Int.le_of_dvd (show (0:Int) < 1 by decide) hdiv
  omega

theorem exclude (hm : 100 ≤ m) (hp : 100*m^2 < p) (hq : p < q) (hr : q < r)
    (pa : 1 < a) (ha : a^2=m+1) (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hd : 0 < d) (hdp : d ∣ p-1) (hdy : d ∣ y)
    (hy : 0 < H a p y-1) (hy' : m^2*(H a p y-1) < p-1)
    (hgap : 4*p*q < d^2*r)
    (hw : 0 < defect m p b x) (hu : defect m p b x ≤ (2*m+2)*p)
    (hcap : 3*(defect m p b x-(m+1)*p)*r ≤ 4*m*p^2) :
    Z m a p b x y ≠ 7 := by
  intro hz
  have hm0 : 0 < m := by omega
  have hp0 : 0 < p := by have h : 0<m^2 := Int.pow_pos hm0; omega
  let V := (4*m-1)*b - L m p b x
  let v := b*V
  have hv : defect m p b x = v+m*p+1 := by unfold v V defect; grind
  rw [hv] at hw hu hcap
  rw [show v+m*p+1-(m+1)*p=v-(p-1) by grind] at hcap
  obtain ⟨h1,h2,h3,h4⟩ := factors (by omega) (by omega) ha hb hn hz
  obtain ⟨h5,h6⟩ := positive_shift hm hp hy hw hu h1
  obtain ⟨hdY,_,_,hdD⟩ := congruences a (by omega) (by omega) hb hn hdp hdy
  have hs := saturate hm0 hp0 hq hr hd hy hdY hgap h6 hcap
  rw [hs] at hdD hdy
  have hV : v^2=(m*p+1)*V^2 := by rw [←hb,show v^2=b^2*V^2 by unfold v;grind]
  have h0 := vanish hm hp hy hy' hdD h5 hu hV h2 h3 h4
  rw [h0,Int.add_zero] at h4
  exact impossible ha pa hy rfl hdy h4

#print axioms factors
#print axioms exclude

end CubeSeven

/-! ## CubeZCap -/

/-! Bounds on a divisor of z − 7 from the direct identity. -/

namespace CubeZCap
set_option maxHeartbeats 1000000
local macro "zpc" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

private theorem interval {m p w T : Int}
    (hm : 100 ≤ m) (hp : 100*m^2 < p) (hw : 0 < w) (hu : w < (2*m+2)*p)
    (he : p*m^2*T = w^2+((6*m-2)*p-8*m)*w+p*(m^2+8*m-(6*m-1)*p)) :
    -(p-1) < T ∧ T < (p-1)*17 := by
  have hm2 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at hm2
  have ha : 0 < (6*m-2)*p-8*m := by
    have h := Int.mul_lt_mul_of_pos_right (show 1 < 6*m-2 by omega) (show 0 < p by omega)
    rw [Int.one_mul] at h
    omega
  have hpm : 0 < p*m^2 := by zpc
  constructor
  · have h1 : 0 < w*(w+((6*m-2)*p-8*m)) := by zpc
    have h2 : 0 < (m^2-6*m+1)*p := by zpc
    have h3 : 0 < p*((m^2-6*m+1)*p+8*m) := by zpc
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hpm)
    apply Int.sub_pos.mp
    rw [he]
    calc
      _ = w*(w+((6*m-2)*p-8*m))+p*((m^2-6*m+1)*p+8*m) := by grind
      _ > 0 := by omega
  · have h1 : 0 < ((2*m+2)*p-w)*((2*m+2)*p+w+((6*m-2)*p-8*m)) := by zpc
    have h2 := Int.mul_lt_mul_of_pos_right (show 1 < m^2-10*m-1 by omega) (show 0 < p by omega)
    rw [Int.one_mul] at h2
    have h3 : 0 < p*((m^2-10*m-1)*p-2*m^2+8*m) := by zpc
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hpm)
    apply Int.sub_pos.mp
    rw [he]
    calc
      _ = ((2*m+2)*p-w)*((2*m+2)*p+w+((6*m-2)*p-8*m))+
          p*((m^2-10*m-1)*p-2*m^2+8*m) := by grind
      _ > 0 := by omega

private theorem square_bound {m p Y : Int} (hm : 100 ≤ m) (hp : 100*m^2 < p)
    (hy : 0 < Y) (hy' : 8*m^2*Y < p+24*m^2) :
    64*m^4*Y^2 < (p-1)*(128*m^4+p) := by
  have hm2 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at hm2
  have hm4 := Int.mul_le_mul_of_nonneg_right (show 100 ≤ m^2 by omega) (show 0 ≤ m^2 by omega)
  rw [show m^2*m^2=m^4 by grind] at hm4
  have hy1 : 0 < 8*m^2*Y := by zpc
  have hy2 := Int.mul_lt_mul hy' (Int.le_of_lt hy') hy1 (show 0 ≤ p+24*m^2 by omega)
  have h3 := Int.mul_lt_mul_of_pos_right (show 100 < p by omega)
    (show 0 < 128*m^4-48*m^2-1 by omega)
  have h4 : 0 < p*(128*m^4-48*m^2-1)-704*m^4 := by omega
  calc
    _ = 8*m^2*Y*(8*m^2*Y) := by grind
    _ < (p+24*m^2)*(p+24*m^2) := hy2
    _ < (p-1)*(128*m^4+p) := by
      apply Int.sub_pos.mp
      rw [show (p-1)*(128*m^4+p)-(p+24*m^2)*(p+24*m^2) = p*(128*m^4-48*m^2-1)-704*m^4 by grind]
      exact h4

theorem cap {m p Y w z d : Int} (hm : 100 ≤ m) (hp : 100*m^2 < p)
    (hy : 0 < Y) (hy' : 8*m^2*Y < p+24*m^2) (hw : 0 < w) (hu : w < (2*m+2)*p)
    (he : p*m^2*((p-1)*z+Y^2) = w^2+((6*m-2)*p-8*m)*w+p*(m^2+8*m-(6*m-1)*p))
    (hz : z ≠ 7) (hd : 0 < d) (hdz : d ∣ z-7) : 64*m^4*d ≤ 640*m^4 + p := by
  obtain ⟨hl,hr⟩ := interval hm hp hw hu he
  have h2 : 0 < m^2 := by zpc
  have h4 : 0 < 64*m^4 := by zpc
  have hp' : 0 < p-1 := by omega
  by_cases h : 7 < z
  · have hy2 : 0 < Y^2 := by zpc
    have hz' : z < 17 := Int.lt_of_mul_lt_mul_left
      (show (p-1)*z < (p-1)*17 by omega) (Int.le_of_lt hp')
    have hd' := Int.le_of_dvd (show 0 < z-7 by omega) hdz
    have hu' := Int.mul_lt_mul' (Int.le_refl _) (show d < 10 by omega) (Int.le_of_lt hd) h4
    rw [show 64*m^4*10 = 640*m^4 by grind] at hu'
    omega
  · have hd' := Int.le_of_dvd (show 0 < -(z-7) by omega) (Int.dvd_neg.mpr hdz)
    have h1 := Int.mul_le_mul_of_nonneg_left (show d-8 ≤ -1-z by omega) (Int.le_of_lt hp')
    rw [show (p-1)*(-1-z) = -(p-1)-(p-1)*z by grind] at h1
    have h3 : (p-1)*(d-8) < Y^2 := by omega
    have h5 := Int.lt_trans (Int.mul_lt_mul_of_pos_left h3 h4) (square_bound hm hp hy hy')
    apply Int.le_of_mul_le_mul_left _ hp'
    calc
      _ = 64*m^4*((p-1)*(d-8))+(p-1)*(512*m^4) := by grind
      _ ≤ (p-1)*(128*m^4+p)+(p-1)*(512*m^4) := Int.add_le_add_right (Int.le_of_lt h5) _
      _ = _ := by grind

#print axioms cap
end CubeZCap

/-! ## CubeHOneWide -/

/-! Two-sided bounds for E², for all p < q < r. -/
namespace CubeWide
set_option maxHeartbeats 900000
local macro "widepos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {X Y A B n k p q r m u v c d e f g h : Int}

private theorem transfer
    (hy : 0 < Y) (hb : 0 < B) (hx : n*Y < X)
    (ha : n*B < A) (hn : 0 < n) (ht : A*Y < B*X) :
    (A-n*B)^2*X*Y < (X-n*Y)^2*A*B := by
  have hxa := Int.mul_lt_mul ha (Int.le_of_lt hx) (show 0 < n*Y by widepos)
    (Int.le_of_lt (Int.lt_trans (by widepos) ha))
  have hx' : 0 < X*A-n^2*Y*B := by
    rw [show n*B*(n*Y) = n^2*Y*B by grind,Int.mul_comm A X] at hxa
    omega
  have z : 0 < (B*X-A*Y)*(X*A-n^2*Y*B) := by widepos
  have eq : (X-n*Y)^2*A*B - (A-n*B)^2*X*Y = (B*X-A*Y)*(X*A-n^2*Y*B) := by grind
  omega

private theorem upper
    (hy : 0 < Y) (hb : 0 < B) (hx : n*Y < X)
    (ha : n*B < A) (hn : 0 < n) (ht : X*B < Y*A)
    (hk : k*X*Y ≤ n^2*(X-n*Y)^2) :
    k*A*B < n^2*(A-n*B)^2 := by
  have hp := Int.mul_lt_mul_of_pos_left (transfer hb hy ha hx hn ht) (show 0 < n^2 by widepos)
  have hpA : 0 < A := Int.lt_trans (by widepos) ha
  have hpX : 0 < X := Int.lt_trans (by widepos) hx
  apply Int.lt_of_mul_lt_mul_right _ (Int.le_of_lt (Int.mul_pos hpX hy))
  calc
    _ = k*X*Y*(A*B) := by grind
    _ ≤ n^2*(X-n*Y)^2*(A*B) := Int.mul_le_mul_of_nonneg_right hk (Int.le_of_lt (by widepos))
    _ = n^2*((X-n*Y)^2*A*B) := by grind
    _ < n^2*((A-n*B)^2*X*Y) := hp
    _ = _ := by grind
private theorem relations {A B : Int} (hp : 1 < p) (pg : 0 < g) (ph : 0 < h)
    (pa : 0 < A) (pb : 0 < B) (hn : A^2-p*B^2=(p-1)^2)
    (hk : p*g^2-h^2 = p-1) :
    let x := p*g*B-h*A
    let y := g*A-h*B
    0 < y ∧ 2*B*g*x = (p-1)*(B^2-(p-1)*g^2)+y^2 ∧
    2*p*B*h*y = (p-1)*(p*B^2+(p-1)*h^2)-x^2 := by
  intro x y
  have z : y*(g*A+h*B) = g^2*(A^2-p*B^2)+(p*g^2-h^2)*B^2 := by unfold y; grind
  have l : y^2-2*B*g*x = g^2*(A^2-p*B^2)-(p*g^2-h^2)*B^2 := by unfold x y; grind
  have u : x^2+2*p*B*h*y = p*B^2*(p*g^2-h^2)+h^2*(A^2-p*B^2) := by unfold x y; grind
  rw [hn,hk] at z l u
  refine ⟨Int.pos_of_mul_pos_left ?_ (Int.add_pos (Int.mul_pos pg pa) (Int.mul_pos ph pb)),?_,?_⟩
  · rw [z]
    exact Int.add_pos (by widepos) (by widepos)
  · grind
  · grind


private theorem localBound
    (hp : 1 < p) (pg : 0 < g) (ph : 0 < h)
    (pa : 0 < A) (pb : 0 < B) (hn : A^2-p*B^2=(p-1)^2)
    (hk : p*g^2-h^2 = p-1) (hB : (p-1)*g^2 < B^2) :
    let x := p*g*B-h*A
    0 < x ∧ (p-1)^2*(B^2-(p-1)*g^2)^2 < 4*x^2*B^2*g^2 ∧
    4*x^2*(p*B^2)*h^2 ≤ (p-1)^2*(p*B^2-(p-1)*h^2)^2 := by
  intro x
  let y := g*A-h*B
  obtain ⟨py,l,t⟩ := relations hp pg ph pa pb hn hk
  change 0 < y at py
  change 2*B*g*x = (p-1)*(B^2-(p-1)*g^2)+y^2 at l
  change 2*p*B*h*y = (p-1)*(p*B^2+(p-1)*h^2)-x^2 at t
  have nn : x^2-p*y^2 = (A^2-p*B^2)*(h^2-p*g^2) := by unfold x y; grind
  rw [hn,show h^2-p*g^2= -(p-1) by omega] at nn
  have h1 : (p-1)*(B^2-(p-1)*g^2) < 2*B*g*x := by
    have y2 : 0 < y^2 := by widepos
    omega
  have p1 : 0 < (p-1)*(B^2-(p-1)*g^2) := by widepos
  have h2 : 2*p*B*h*y ≤ (p-1)*(p*B^2+(p-1)*h^2) := by have := Int.sq_nonneg x; omega
  refine ⟨Int.pos_of_mul_pos_right (Int.lt_trans p1 h1) (by widepos),?_,?_⟩
  · have e1 := Int.mul_self_lt_mul_self (Int.le_of_lt p1) h1
    rw [show (p-1)*(B^2-(p-1)*g^2)*((p-1)*(B^2-(p-1)*g^2)) =
      (p-1)^2*(B^2-(p-1)*g^2)^2 by grind,show 2*B*g*x*(2*B*g*x)=4*x^2*B^2*g^2 by grind] at e1
    exact e1
  · have e2 := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < 2*p*B*h*y by widepos)) h2
    have w : (p-1)^2*(p*B^2-(p-1)*h^2)^2-4*x^2*(p*B^2)*h^2 =
        (p-1)*(p*B^2+(p-1)*h^2)*((p-1)*(p*B^2+(p-1)*h^2))-2*p*B*h*y*(2*p*B*h*y) := by
      rw [show x^2=p*y^2+(p-1)^2*(-(p-1)) by omega]
      grind
    omega

open CubeWidePoly
variable {b x : Int}

private theorem upperE (hm : 1 < m) (hp : 20*m < p) (hq : p < q) (hr : q < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hc : c^2 = m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    let x := CubeNorm.E p c d e f g h
    0 < x ∧ 4*x^2*U m p r*(p*r) < (p-1)^2*(U m p r-(p-1)*(p*r))^2 := by
  intro x
  let A := e*f+p*c*d
  let B := e*d+c*f
  have pA : 0 < A := Int.add_pos (by widepos) (by widepos)
  have pB : 0 < B := Int.add_pos (by widepos) (by widepos)
  have hAB : A^2-p*B^2=(p-1)^2 := by
    calc
      _ = (e^2-p*c^2)*(f^2-p*d^2) := by unfold A B; grind
      _ = _ := by rw [he,hf,hc,hd]; grind
  have hk : p*g^2-h^2=p-1 := by rw [hg,hh]; grind
  have hs : (p-1)*g^2 < B^2 := by
    have h1 : 0 < m*p*(q-1) := by widepos
    have h2 : 0 < m*r := by widepos
    have eq : (e*d)^2 = m*p*g^2 + m*p*(q-1) + m*r + 1 := by
      rw [show (e*d)^2=e^2*d^2 by grind,he,hd,hg]
      grind
    have t1 := Int.mul_lt_mul_of_pos_right hm (show 0 < p by omega)
    rw [Int.one_mul] at t1
    have t2 := Int.mul_lt_mul_of_pos_right (show p-1 < m*p by omega) (show 0 < g^2 by widepos)
    have h3 : 0 < c*f := by widepos
    have t3 := Int.mul_self_lt_mul_self (Int.le_of_lt (Int.mul_pos pe pd)) (show e*d < B by unfold B; omega)
    rw [show e*d*(e*d)=(e*d)^2 by grind,show B*B=B^2 by grind] at t3
    omega
  obtain ⟨px,_,ht⟩ := localBound (by omega) pg ph pA pB hAB hk hs
  have hs' : (p-1)*h^2 < p*B^2 := by
    calc
      _ < (p-1)*(p*g^2) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      _ = p*((p-1)*g^2) := by grind
      _ < _ := Int.mul_lt_mul_of_pos_left hs (by omega)
  have hu : (p-1)*(p*r) < U m p r := by
    have t1 := Int.mul_lt_mul_of_pos_right (show 1 < 4*m by omega) (show 0 < p by omega)
    rw [Int.one_mul] at t1
    have t2 := Int.mul_lt_mul_of_pos_right (show p-1 < 4*m*p by omega) (show 0 < p*r by widepos)
    rw [show 4*m*p*(p*r)=4*m*p*p*r by grind] at t2
    have t3 : 0 < 2*(p+1)*(r+p) := by widepos
    unfold U
    omega
  have hb : p*B^2*(p*r) < h^2*U m p r := by
    have k1 := Int.mul_nonneg (Int.le_of_lt (show 0 < p^2*r by widepos)) (Int.sq_nonneg (e*d-c*f))
    have k2 : 0 < 2*m*p*r^2*(p+1)*(q-p) := by widepos
    have k3 : 0 < 4*p^2*r*(m-1) := by widepos
    have k4 : 0 < 2*(p+1)*(r+p) := by widepos
    have eq : h^2*U m p r-p*B^2*(p*r) =
        p^2*r*(e*d-c*f)^2+2*m*p*r^2*(p+1)*(q-p)+4*p^2*r*(m-1)+2*(p+1)*(r+p) := by
      have eqB : B^2=2*(e^2*d^2+c^2*f^2)-(e*d-c*f)^2 := by unfold B; grind
      unfold U
      rw [eqB,he,hd,hc,hf,hh]; grind
    omega
  exact ⟨px,upper (Int.pow_pos ph) (by widepos) hs' hu (by omega) hb ht⟩

private theorem root_lt {x y k : Int} (hy : 0 < y) (hk : 0 < k)
    (hs : x^2*k < y^2*k) : x < y := by
  have h := Int.lt_of_mul_lt_mul_right hs (Int.le_of_lt hk)
  by_cases w : y ≤ x
  · have z := Int.mul_self_le_mul_self (Int.le_of_lt hy) w
    rw [show x^2=x*x by grind,show y^2=y*y by grind] at h
    omega
  · omega

private theorem down {y : Int} (hm : 1 < m) (hp : 20*m < p) (hr : p < r)
    (hb : b^2=m*p+1) (px : 0 < x) (hn : x^2-p*y^2= -((p-1)^3))
    (hw : CubeInterval.window m p y) :
    ((4*m-1)*p-4*m)*b < 4*m*x := by
  have h1 := hw.2.1
  have h2 := (positive hm hp hr).2
  unfold G at h2
  have hx : (p-1)^2*(4*m*p-(p-1))^2 < 4*x^2*(4*m*p) := by
    have eq : 4*x^2*(4*m*p)-(p-1)^2*(4*m*p-(p-1))^2 =
        16*m*p^2*y^2-((p-1)*((4*m+1)*p-1))^2 := by
      rw [show x^2=p*y^2-(p-1)^3 by omega]; grind
    omega
  apply root_lt (by widepos) (show 0 < 4*m*p by widepos)
  calc
    _ = ((4*m-1)*p-4*m)^2*(m*p+1)*(4*m*p) := by rw [← hb]; grind
    _ < 4*m^2*(p-1)^2*(4*m*p-(p-1))^2 := by omega
    _ = 4*m^2*((p-1)^2*(4*m*p-(p-1))^2) := by grind
    _ < 4*m^2*(4*x^2*(4*m*p)) := Int.mul_lt_mul_of_pos_left hx (by widepos)
    _ = _ := by grind

private theorem up (hm : 1 < m) (hp : 20*m < p) (hr : p < r)
    (hb : b^2=m*p+1)
    (hx : 4*x^2*U m p r*(p*r) < (p-1)^2*(U m p r-(p-1)*(p*r))^2) :
    32*m*r*x*b < W m p r := by
  have h1 := (positive hm hp hr).1
  unfold CubeWidePoly.F at h1
  have k1 : 0 < (4*m-1)*p-4*m := by
    have z := Int.mul_le_mul_of_nonneg_right (show 1 ≤ 4*m-1 by omega) (show 0 ≤ p by omega)
    rw [Int.one_mul] at z; omega
  have mp : 0 < m*p := by widepos
  have k2 : 0 < W m p r := Int.add_pos (Int.add_pos (by widepos) (by widepos)) (by widepos)
  have ku : 0 < U m p r := Int.add_pos (by widepos) (by widepos)
  apply root_lt k2 (show 0 < U m p r*p by widepos)
  calc
    _ = 256*m^2*r*(m*p+1)*(4*x^2*U m p r*(p*r)) := by rw [←hb]; grind
    _ < 256*m^2*r*(m*p+1)*((p-1)^2*(U m p r-(p-1)*(p*r))^2) :=
      Int.mul_lt_mul_of_pos_left hx (by widepos)
    _ = 256*m^2*r*(m*p+1)*(p-1)^2*(U m p r-(p-1)*(p*r))^2 := by grind
    _ < (W m p r)^2*U m p r*p := by omega
    _ = _ := by grind

theorem sharp (hm : 1 < m) (hp : 20*m < p) (hq : p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    let x := CubeNorm.E p c d e f g h
    let w := b*(4*m*b-CubeCongruence.L m p b x)
    0 < w ∧ 8*r*w < (8*m+7)*p*r+(8*m+8)*p^2 := by
  intro x w
  obtain ⟨px,hx⟩ := upperE hm hp hq hr pc pd pe pf pg ph hc hd he hf hg hh
  have hw := CubeInterval.from_cube (by omega) (by omega) hq hr pc pd pe pf pg ph hc hd he hf hg hh
  have hn := CubeNorm.norm hc hd he hf hg hh
  have hl := down hm hp (show p < r by omega) hb px hn hw
  have hu := up hm hp (show p < r by omega) hb hx
  change ((4*m-1)*p-4*m)*b < 4*m*x at hl
  change 32*m*r*x*b < W m p r at hu
  have l : w = b*(4*m*x-((4*m-1)*p-4*m)*b) := by unfold w CubeCongruence.L; grind
  have e1 : W m p r-32*m*r*x*b=(8*m+7)*p*r+(8*m+8)*p^2-8*r*w := by
    rw [l]; unfold W; rw [←hb]; grind
  exact ⟨by rw [l]; exact Int.mul_pos pb (by omega),by omega⟩

theorem from_cube (hm : 100 ≤ m) (hp : 100*m^2 < p) (hq : p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    let x := CubeNorm.E p c d e f g h
    let w := b*(4*m*b-CubeCongruence.L m p b x)
    0 < w ∧ w < (2*m+2)*p ∧ 120*r*w < 15*(8*m+7)*p*r+124*m*p^2 := by
  intro x w
  have m2 := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ m by omega)
  rw [show m*100=100*m by grind,show m*m=m^2 by grind] at m2
  have hp1 : 20*m < p := by omega
  obtain ⟨hw,hi⟩ := sharp (by omega) hp1 hq hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
  change 8*r*w < (8*m+7)*p*r+(8*m+8)*p^2 at hi
  have t := Int.mul_lt_mul_of_pos_left (show p < r by omega) (show 0 < p by omega)
  rw [show p*p=p^2 by grind] at t
  have lt := Int.mul_lt_mul_of_pos_left t (show 0 < 8*m+8 by omega)
  have hpr : 0 < p*r := by widepos
  have hge := Int.mul_le_mul_of_nonneg_right (show 15*(8*m+8) ≤ 124*m by omega) (Int.sq_nonneg p)
  refine ⟨hw,?_,?_⟩
  · apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ 8*r by omega)
    rw [show 8*r*((2*m+2)*p)=(8*m+7)*p*r+(8*m+8)*(p*r)+p*r by grind]
    omega
  · rw [show 120*r*w=15*(8*r*w) by grind,
        show 15*(8*m+7)*p*r=15*((8*m+7)*p*r) by grind]
    rw [show 15*(8*m+8)*p^2=15*((8*m+8)*p^2) by grind] at hge
    omega

#print axioms sharp
#print axioms from_cube

end CubeWide


/-! ## CubeFourth -/

/-! # An unconditional quartic lower bound in the large-base range. -/
namespace CubeFourth
open CubeNorm CubeCongruence CubeGap CubeZDirect
set_option maxHeartbeats 1300000
local macro "fpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q r a b c d e f g h u v w : Int}

private theorem sharp (hm : 0 < m) (hp : 0 < p) (hr : 0 < r)
    (hw : 120*r*w < 15*(8*m+7)*p*r+124*m*p^2) :
    3*(w-(m+1)*p)*r ≤ 4*m*p^2 := by
  have h : 0 < p*r := by fpos
  have h1 : 0 < m*p^2 := by fpos
  rw [show 120*r*w=120*(w*r) by grind,
      show 15*(8*m+7)*p*r=120*(m*p*r)+105*(p*r) by grind,
      show 124*m*p^2=124*(m*p^2) by grind] at hw
  rw [show 3*(w-(m+1)*p)*r=3*(w*r)-3*(m*p*r)-3*(p*r) by grind,show 4*m*p^2=4*(m*p^2) by grind]
  omega

theorem large (hm : 100 ≤ m) (hp : 4*m^2 < p) (hq : p < q) (hr : q < r)
    (pa : 1 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d)
    (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (jump : 8*m*p < q → 56*m^4 < p)
    (gap : 4*p < (den p c d e f g h)^2 * den q b d e g f h)
    (gap' : 4*p*q < (den p c d e f g h)^2*r) :
    let u := den p c d e f g h
    let x := E p c d e f g h
    let y := F p c d e f g h
    56*m^4 < p ∧ q < 17*m^2*p ∧ Z m a p b x y ≠ 7 ∧
    64*m^4*u ≤ 640*m^4+p ∧ 4*p*q*(64*m^4)^2 < (640*m^4+p)^2*r := by
  intro u x y
  have hm2 : 0 < m^2 := by fpos
  obtain ⟨hp100,hq17,hdis,hy,hy',hy0⟩ := CubeBootstrap.bootstrap hm hp hq hr (by omega)
    pb pc pd pe pf pg ph ha hb hc hd he hf hg hh jump gap
  obtain ⟨hw,hu,hcap⟩ := CubeWide.from_cube hm hp100 hq hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hn := norm hc hd he hf hg hh
  have hd0 : 0 < u := den_pos _ _ _ _ _ _ (by omega)
  have hdp : u ∣ p-1 := Int.gcd_dvd_left _ _
  have hdy : u ∣ y := Int.gcd_dvd_right _ _
  have hz := CubeSeven.exclude hm hp100 hq hr pa ha hb hn hd0 hdp hdy hy hy0 gap'
    hw (Int.le_of_lt hu) (sharp (by omega) (by omega) (by omega) hcap)
  have hdZ := (congruences a (by omega) (by omega) hb hn hdp hdy).2.2.1
  have hD := CubeZCap.cap hm hp100 hy hy' hw hu (direct (by omega) (by omega) ha hb hn) hz hd0 hdZ
  have hm4 : 0 < m^4 := by fpos
  refine ⟨?_,hq17,hz,hD,?_⟩
  · rcases hdis with hh'|hh'
    · have h1 := Int.mul_le_mul_of_nonneg_left (show 16 ≤ u by exact hh') (show 0 ≤ 64*m^4 by omega)
      omega
    exact hh'
  have h1 := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < 64*m^4*u by fpos)) hD
  rw [show 64*m^4*u*(64*m^4*u)=u^2*(64*m^4)^2 by grind,
      show (640*m^4+p)*(640*m^4+p)=(640*m^4+p)^2 by grind] at h1
  calc
    _ < u^2*r*(64*m^4)^2 := Int.mul_lt_mul_of_pos_right gap' (by fpos)
    _ = u^2*(64*m^4)^2*r := by grind
    _ ≤ _ := Int.mul_le_mul_of_nonneg_right h1 (by omega)

#print axioms large
end CubeFourth
