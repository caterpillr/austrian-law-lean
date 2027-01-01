import AustrianLawLean.BDG.Anlage1Schema
import AustrianLawLean.BDG.Anlage1Verwaltung
import AustrianLawLean.BDG.Schulaufsicht

/-!
# Bundesbeamte: Ernennungserfordernisse an Universitäten, Pädagogischen Hochschulen und Schulen (Anlage 1 Z 19 bis 29 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: Anl 1 Z 19 (`NOR40047492`), Z 20 (`NOR40047493`), Z 21 und 21a (`NOR40060990`), Z 22a bis 22c
(`NOR40246022`), Z 23 (`NOR40250430`), Z 24 (`NOR40250431`), Z 25 (`NOR40206418`), Z 26 (`NOR40265587`), Z 27 (`NOR40206420`),
Z 28 (`NOR40212036`), Z 29 (`NOR40212037`).

Personenkreis: Beamtinnen und Beamte des Bundes an Universitäten, Pädagogischen Hochschulen, Schulen, im
Schulqualitätsmanagement und in der Fachinspektion. Landeslehrpersonen richten sich nach dem LDG 1984, Vertragslehrpersonen
nach dem VBG; für sie sagt das Modell nichts.

Zitate:
* **Z 22b Abs 2:** „eine entsprechend der Ausschreibung vorgesehene Lehr- oder Berufspraxis“
* **Z 28 lit b:** „eine mindestens fünfjährige erfolgreiche Lehr- oder Schulleitungspraxis an einer Schule, deren Schulart im
  Schulorganisationsgesetz – SchOG, BGBl. Nr. 242/1962, im Bundessportakademiengesetz, BGBl. Nr. 140/1974, oder im Land- und
  forstwirtschaftlichen Bundesschulgesetz, BGBl. Nr. 175/1966, geregelt ist, oder an einer vergleichbaren Schule in einem
  Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum, der Türkischen Republik oder der Schweizerischen
  Eidgenossenschaft;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

### Z 23.1 Abs 7 verlangt das Unterrichtspraktikum nach einem Gesetz, das nicht mehr gilt
* **Art:** Wortlaut
* **Wortlaut:** Lehrpersonen allgemein bildender Gegenstände brauchen zusätzlich die „erfolgreiche Absolvierung des
  Unterrichtspraktikums nach den Bestimmungen des Unterrichtspraktikumsgesetzes, BGBl. Nr. 145/1988“.
* **Rechtsprechung:** keine abgefragt. Das Unterrichtspraktikumsgesetz ist im RIS zum 1. Jänner 2027 nicht mehr geführt.
* **Modell:** Wer das Praktikum nicht nachweist, erhält offen, nicht nein.

**Wortlautfragen**
* Z 23.1 Abs 2 verlangt von Lehrpersonen fachlich-theoretischer Gegenstände eine zweijährige Berufspraxis und sagt nicht, ob sie
  zum Erfordernis des Abs 1 hinzutritt oder es ersetzt. Das Modell gibt Ja mit beidem, offen mit der Praxis allein.
* Z 22b Abs 2 verlangt die „entsprechend der Ausschreibung“ vorgesehene Praxis; sie ist die Beurteilung Eignung.

## Annahmen und Lesarten

* „Soweit diese in dem zu besetzenden Fach möglich und sinnvoll ist“ (Z 19.1 lit f, Z 19.3 lit f): Das Merkmal deckt auch
  den Fall, dass eine Praxis nicht möglich ist.
* Z 21a.1 (Lehramt) und 21a.3, 21a.4: Das Diplom in Z 21a.3 lit a und 21a.4 lit a ist das Merkmal anderes Studium des Fachgebiets.
* „Mehrjährig“ (Z 29.1 lit b) ist eine Beurteilung.

## Nicht modelliert

* Z 23.1 Abs 6 (Absolventen der Universität für Bodenkultur an land- und forstwirtschaftlichen Schulen), Z 23.2 bis 23.6,
  Z 24.4, Z 25.2 bis 25.5, Z 26.1 lit d und e, Z 26.4 und 26.6 (Praxisschulen, Bildungsanstalten, Blinden- und
  Gehörloseninstitut, Erzieher): für diese Verwendungen gibt das Modell offen.
* Z 23.1 Abs 8 (außer Kraft) und Z 26.5 (aufgehoben).

**Mutation:** `tools/mutiere.py`: 221 gültige Mutanten. Es überleben Änderungen an der Testliste `alle` und das Vertauschen
der beiden Jahreszahlen in `evaluation` (nur ihre Summe zählt). Die Wortlaut-Tabelle hält die Werte fest; sie prüft den
Text nicht selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 Z 19 bis 29 BDG (Universitäten, Pädagogische Hochschulen, Lehrpersonen, Schulqualitätsmanagement, Fachinspektion) | `bdg_anlage_universitaet_beispiele`, `bdg_anlage_ph_beispiele`, `bdg_anlage_lehrer_beispiele`, `bdg_anlage_sqm_beispiele`, `bdg_anlage_lehrdienst_wortlaut`

namespace AustrianLawLean.BDG.Anlage1LehrDienst

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BDG.Anlage1Schema
open AustrianLawLean.BDG.Anlage1Verwaltung (hochschule matura lehrberuf)

/-! ## Universitäten (Z 19 bis 21a) -/

/-- Z 19.1 bis 19.4: Universitätsprofessoren (§ 154 lit a), wissenschaftlich (`allgemein`) oder künstlerisch (`kunstfach`,
    an Universitäten der Künste; dort kann auch die künstlerische Eignung die Hochschulbildung ersetzen). -/
def univProf : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich (weg [.hochschulbildung]) (zusaetzlich (weg [.lehrbefugnis] ++ weg [.lehrbefugnisGleichwertig])
      (weg [.paedagogischeEignung, .fuehrungEinrichtung, .internationaleForschung, .ausseruniPraxisOderNichtMoeglich])))
  | .kunstfach => some (zusaetzlich (weg [.hochschulbildung] ++ weg [.kuenstlerischeEignung]) (weg
      [.kuenstlerischeLeistung, .paedagogischeEignung, .fuehrungEinrichtung, .internationaleForschung,
       .ausseruniPraxisOderNichtMoeglich]))
  | _ => none

/-- Z 20: Universitätsdozenten: Hochschulbildung und Lehrbefugnis. -/
def univDoz : Sonder → Option Erfordernis
  | .allgemein => some (weg [.hochschulbildung, .lehrbefugnis])
  | _ => none

/-- Z 21.1: Universitätsassistent im zeitlich begrenzten Dienstverhältnis. -/
def univAss : Sonder → Option Erfordernis
  | .allgemein => some (weg [.hochschulbildung] ++ weg [.bachelor])
  | .kunstfach => some (weg [.hochschulbildung] ++ weg [.bachelor] ++ weg [.kuenstlerischeEignung])
  | _ => none

/-- Z 21.2 und 21.3: Anrechenbare Monate auf die vier Jahre: Vollzeit ganz (aa, bb), mindestens halbe Beschäftigung halb (cc),
    außeruniversitäre Tätigkeiten höchstens zwei Jahre (dd). Gezählt wird, was nach dem Doktorat (bei Fachärzten nach der
    Facharztausbildung) liegt. -/
def anrechenbar (assistent vollVertrag halbVertrag ausserUni : Nat) : Nat :=
  assistent + vollVertrag + halbVertrag / 2 + min ausserUni 24

/-- Z 21.2: Umwandlung in ein Dienstverhältnis auf unbestimmte Zeit: Doktorat (oder gleichwertige künstlerische Eignung) und
    vier Jahre. -/
def umwandlung (doktorat kunstFeststellung : Bool) (monate : Nat) : Bool := (doktorat || kunstFeststellung) && 48 ≤ monate

/-- Z 21.3: Fachärzte: Doktorat der Heilkunde, Facharztausbildung und vier Jahre. -/
def umwandlungFacharzt (doktoratHeilkunde facharzt : Bool) (monate : Nat) : Bool := doktoratHeilkunde && facharzt && 48 ≤ monate

/-- Z 21.4 und 21.6: Definitivstellung verlangt die bescheidmäßige Feststellung der Leistung (lit a), der Lehre (lit b) und der
    Organisation (lit c); a und b gelten durch Lehrbefugnis oder Qualifikation nach Z 20 lit b als erfüllt. -/
def feststellung214 (leistung lehre verwaltung lehrbefugnis : Bool) : Bool :=
  (lehrbefugnis || (leistung && lehre)) && verwaltung

/-- Z 21a: Lehrer an Universitäten; Religionslehrer brauchen zusätzlich die kirchliche Befähigung. -/
def univLehrer : Sonder → Option Erfordernis
  | .allgemein => some (weg [.lehramtDiplom])
  | .kunstfach => some (weg [.lehramtDiplom] ++ weg [.kuenstlerischeLeistung])
  | .religion => some (zusaetzlich (weg [.lehramtDiplom] ++ weg [.anderesStudiumFachgebiet]) (weg [.kirchlicheBefaehigung]))
  | .lebendeFremdsprache => some (weg [.lehramtDiplom] ++ [[.m .anderesStudiumFachgebiet, .zeit .berufspraxis 48, .m .paedagogischeEignung]])
  | .keinLehramtVorgesehen => some (weg [.lehramtDiplom] ++ [[.m .anderesStudiumFachgebiet, .zeit .lehrpraxis 48]])
  | _ => none

/-- Beispiele zu den Universitäten. -/
theorem bdg_anlage_universitaet_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen⟩
    let uv : List Merkmal := [.paedagogischeEignung, .fuehrungEinrichtung, .internationaleForschung, .ausseruniPraxisOderNichtMoeglich]
    pruefe (univProf .allgemein) (p ([.hochschulbildung, .lehrbefugnisGleichwertig] ++ uv) []) = .ja ∧
    pruefe (univProf .allgemein) (p ([.hochschulbildung] ++ uv) []) = .nein ∧
    pruefe (univProf .kunstfach) (p ([.kuenstlerischeEignung, .kuenstlerischeLeistung] ++ uv) []) = .ja ∧
    pruefe (univProf .kunstfach) (p ([.kuenstlerischeEignung] ++ uv) []) = .nein ∧ pruefe (univProf .sport) (p [] []) = .offen ∧
    pruefe (univDoz .allgemein) (p [.hochschulbildung, .lehrbefugnis] []) = .ja ∧
    pruefe (univDoz .allgemein) (p [.hochschulbildung] []) = .nein ∧ pruefe (univDoz .sport) (p [] []) = .offen ∧
    pruefe (univAss .allgemein) (p [.kuenstlerischeEignung] []) = .nein ∧
    pruefe (univAss .kunstfach) (p [.kuenstlerischeEignung] []) = .ja ∧ pruefe (univAss .sport) (p [] []) = .offen ∧
    anrechenbar 24 12 12 30 = 24 + 12 + 6 + 24 ∧ anrechenbar 0 0 0 23 = 23 ∧
    umwandlung true false 48 = true ∧ umwandlung false true 48 = true ∧ umwandlung true false 47 = false ∧
    umwandlung false false 60 = false ∧ umwandlungFacharzt true true 48 = true ∧ umwandlungFacharzt true false 48 = false ∧
    umwandlungFacharzt false true 48 = false ∧ umwandlungFacharzt true true 47 = false ∧
    feststellung214 true true true false = true ∧ feststellung214 false false true true = true ∧
    feststellung214 true false true false = false ∧ feststellung214 true true false true = false ∧
    pruefe (univLehrer .allgemein) (p [.lehramtDiplom] []) = .ja ∧
    pruefe (univLehrer .kunstfach) (p [.kuenstlerischeLeistung] []) = .ja ∧
    pruefe (univLehrer .religion) (p [.lehramtDiplom] []) = .nein ∧
    pruefe (univLehrer .religion) (p [.anderesStudiumFachgebiet, .kirchlicheBefaehigung] []) = .ja ∧
    pruefe (univLehrer .lebendeFremdsprache)
      (p [.anderesStudiumFachgebiet, .paedagogischeEignung] [(.berufspraxis, 48)]) = .ja ∧
    pruefe (univLehrer .lebendeFremdsprache)
      (p [.anderesStudiumFachgebiet, .paedagogischeEignung] [(.berufspraxis, 47)]) = .nein ∧
    pruefe (univLehrer .keinLehramtVorgesehen) (p [.anderesStudiumFachgebiet] [(.lehrpraxis, 48)]) = .ja ∧
    pruefe (univLehrer .keinLehramtVorgesehen) (p [.anderesStudiumFachgebiet] [(.lehrpraxis, 47)]) = .nein ∧
    pruefe (univLehrer .sport) (p [] []) = .offen := by decide

/-! ## Pädagogische Hochschulen (Z 22a bis 22c) -/

/-- Z 22a: PH 1: Hochschulbildung und Lehrbefugnis, oder Doktorat, vier Jahre Hochschullehrperson (Universitätslehrer
    angerechnet) und Publikationen. -/
def ph1 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.hochschulbildung, .lehrbefugnis] ++
      [[.m .doktorat, .zeit .hochschullehrperson 48, .m .wissenschaftlichePublikationen]])
  | _ => none

/-- Z 22b: PH 2: Diplom oder Master, oder Bachelor mit 60 ECTS Hochschuldidaktik; dazu die Praxis der Ausschreibung und
    Publikationen. -/
def ph2 : Sonder → Option Erfordernis
  | .allgemein => some (zusaetzlich (weg [.hochschulbildung] ++ weg [.bachelor, .didaktikLehrgang60])
      [[.eignung, .m .wissenschaftlichePublikationen]])
  | _ => none

/-- Z 22c: PH 3: Bachelor oder Diplom einer Pädagogischen Akademie nach dem Akademien-Studiengesetz. -/
def ph3 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.bachelorEducation] ++ weg [.akademiediplom])
  | _ => none

/-- Beispiele zu den Hochschulen. -/
theorem bdg_anlage_ph_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) (e : Wertung) : Person := ⟨m, z, e⟩
    pruefe (ph1 .allgemein) (p [.hochschulbildung, .lehrbefugnis] [] .nein) = .ja ∧
    pruefe (ph1 .allgemein) (p [.doktorat, .wissenschaftlichePublikationen] [(.hochschullehrperson, 48)] .nein) = .ja ∧
    pruefe (ph1 .allgemein) (p [.doktorat, .wissenschaftlichePublikationen] [(.hochschullehrperson, 47)] .nein) = .nein ∧
    pruefe (ph2 .allgemein) (p [.hochschulbildung, .wissenschaftlichePublikationen] [] .ja) = .ja ∧
    pruefe (ph2 .allgemein) (p [.bachelor, .wissenschaftlichePublikationen] [] .ja) = .nein ∧
    pruefe (ph2 .allgemein) (p [.bachelor, .didaktikLehrgang60, .wissenschaftlichePublikationen] [] .offen) = .offen ∧
    pruefe (ph3 .allgemein) (p [.akademiediplom] [] .nein) = .ja ∧ pruefe (ph3 .allgemein) (p [.bachelor] [] .ja) = .nein ∧
    pruefe (ph1 .sport) (p [] [] .ja) = .offen ∧ pruefe (ph2 .sport) (p [] [] .ja) = .offen ∧
    pruefe (ph3 .sport) (p [] [] .ja) = .offen := by decide

/-! ## Lehrpersonen an Schulen (Z 23 bis 27) -/

/-- Z 23.1: L 1 an mittleren und höheren Schulen. -/
def l1 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.lehramtZweiFaecher])
  | .wirtschaftspaedagogik => some ([[.m .lehramtZweiFaecher, .m .wirtschaftspaedagogikPraxis]]
      ++ [[.m .wirtschaftspaedagogikPraxis, .offen]])
  | .haushaltsoekonomie => some [[.m .lehramtZweiFaecher, .zeit .berufspraxis 12]]
  | .religion => some (weg [.anderesStudiumFachgebiet] ++ weg [.lehramtZweiFaecher])
  | .keinLehramtVorgesehen => some (weg [.lehramtZweiFaecher] ++ [[.m .keinLehramtOderMintHtl, .m .hochschulbildung,
      .zeit .berufsOderLehrpraxis 48]])
  | .allgemeinbildend => some ([[.m .lehramtZweiFaecher, .m .unterrichtspraktikum], [.m .lehramtZweiFaecher, .offen]])
  | _ => none

/-- Z 24: L 2a 2 (Sonderschulen, land- und forstwirtschaftliche Schulen, gewerblicher Fachunterricht, Religion, Musik,
    Bildnerische Erziehung). -/
def l2a2 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.bachelorEducation] ++ weg [.akademiediplom])
  | .sozialfach => some (weg [.bachelorEducation] ++ weg [.akademiediplom] ++ [[.m .bachelor, .zeit .berufspraxis 48]])
  | .haushaltsoekonomie => some (zusaetzlich (weg [.bachelorEducation] ++ weg [.akademiediplom])
      [[.zeit .berufspraxis 12]])
  | .religion => some (weg [.matura, .lehrbefaehigungVergleichbar] ++ weg [.theologieStudium])
  | .musikfach => some (weg [.matura, .musikLehrbefaehigung] ++ weg [.matura, .bachelorMusik] ++ weg [.matura, .masterMusik])
  | .bildnerisch => some (weg [.matura, .kunststudium])
  | _ => none

/-- Z 25.1: L 2a 1. -/
def l2a1 : Sonder → Option Erfordernis
  | .sozialfach => some [[.m .sozialakademie, .zeit .berufspraxis 24]]
  | .pflegeSonderausbildung => some [[.m .pflegeSonderausbildung, .zeit .berufspraxis 24]]
  | .bildnerisch => some (weg [.kunststudium])
  | .musikfach => some (weg [.matura, .bachelorMusik] ++ weg [.bachelorMusik, .musikLehrbefaehigung] ++ weg [.masterMusik])
  | .kindergartenPraxis => some [[.m .kindergartenReife, .m .zusatzpruefungDidaktik, .zeit .berufsOderLehrpraxis 48]]
  | _ => none

/-- Z 26: L 2b 1. -/
def l2b1 : Sonder → Option Erfordernis
  | .musikfach => some (weg [.masterMusik] ++ weg [.bachelorMusik] ++ weg [.musikLehrbefaehigung])
  | .sozialfach => some [[.m .sozialfachAusbildung, .zeit .sechsjahreBerufspraxis 72]]
  | .bildnerisch => some ([[.zeit .sechsjahreBerufspraxis 72]] ++ [[.m .erzieherReife, .zeit .berufsOderLehrpraxis 24]])
  | .fachpraktisch => some [[.m .matura, .zeit .sechsjahreBerufspraxis 72]]
  | .landForstFachunterricht => some [[.m .lehrberufLandForst, .zeit .sechsjahreBerufspraxis 72]]
  | .religion => some (weg [.matura])
  | .sport => some (weg [.leibeserzieherPruefung] ++ weg [.sportlehrer])
  | _ => none

/-- Z 27: L 3. -/
def l3 : Sonder → Option Erfordernis
  | .allgemein => some (weg [.befaehigungLehrerEinschlaegig])
  | .werkerziehung => some (weg [.befaehigungLehrerEinschlaegig] ++ [[.m .einschlaegigeAusbildung, .zeit .berufsOderLehrpraxis 48]])
  | .bundessportakademie => some (weg [.befaehigungLehrerEinschlaegig] ++
      [[.m .einschlaegigeAusbildung, .zeit .berufspraxis 48]])
  | .landForstPraktisch => some (weg [.befaehigungLehrerEinschlaegig] ++ [[.m .mittlereSchule, .zeit .berufspraxis 36]])
  | .religion => some (weg [.kirchlicheBefaehigung])
  | _ => none

/-- Beispiele zu den Lehrpersonen. -/
theorem bdg_anlage_lehrer_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen⟩
    pruefe (l1 .allgemein) (p [.lehramtZweiFaecher] []) = .ja ∧ pruefe (l1 .allgemein) (p [.hochschulbildung] []) = .nein ∧
    pruefe (l1 .wirtschaftspaedagogik) (p [.lehramtZweiFaecher, .wirtschaftspaedagogikPraxis] []) = .ja ∧
    pruefe (l1 .wirtschaftspaedagogik) (p [.wirtschaftspaedagogikPraxis] []) = .offen ∧
    pruefe (l1 .wirtschaftspaedagogik) (p [.lehramtZweiFaecher] []) = .nein ∧
    pruefe (l1 .haushaltsoekonomie) (p [.lehramtZweiFaecher] [(.berufspraxis, 12)]) = .ja ∧
    pruefe (l1 .haushaltsoekonomie) (p [.lehramtZweiFaecher] [(.berufspraxis, 11)]) = .nein ∧
    pruefe (l1 .religion) (p [.anderesStudiumFachgebiet] []) = .ja ∧
    pruefe (l1 .keinLehramtVorgesehen)
      (p [.keinLehramtOderMintHtl, .hochschulbildung] [(.berufsOderLehrpraxis, 48)]) = .ja ∧
    pruefe (l1 .keinLehramtVorgesehen) (p [.hochschulbildung] [(.berufsOderLehrpraxis, 48)]) = .nein ∧
    pruefe (l1 .allgemeinbildend) (p [.lehramtZweiFaecher, .unterrichtspraktikum] []) = .ja ∧
    pruefe (l1 .allgemeinbildend) (p [.lehramtZweiFaecher] []) = .offen ∧
    pruefe (l1 .allgemeinbildend) (p [.unterrichtspraktikum] []) = .nein ∧
    pruefe (l2a2 .allgemein) (p [.akademiediplom] []) = .ja ∧
    pruefe (l2a2 .sozialfach) (p [.bachelor] [(.berufspraxis, 48)]) = .ja ∧
    pruefe (l2a2 .sozialfach) (p [.bachelor] [(.berufspraxis, 47)]) = .nein ∧
    pruefe (l2a2 .haushaltsoekonomie) (p [.bachelorEducation] [(.berufspraxis, 12)]) = .ja ∧
    pruefe (l2a2 .haushaltsoekonomie) (p [.bachelorEducation] []) = .nein ∧
    pruefe (l2a2 .religion) (p [.matura, .lehrbefaehigungVergleichbar] []) = .ja ∧
    pruefe (l2a2 .religion) (p [.lehrbefaehigungVergleichbar] []) = .nein ∧
    pruefe (l2a2 .musikfach) (p [.matura, .masterMusik] []) = .ja ∧ pruefe (l2a2 .musikfach) (p [.masterMusik] []) = .nein ∧
    pruefe (l2a2 .bildnerisch) (p [.matura, .kunststudium] []) = .ja ∧ pruefe (l2a2 .bildnerisch) (p [.kunststudium] []) = .nein ∧
    pruefe (l2a1 .sozialfach) (p [.sozialakademie] [(.berufspraxis, 24)]) = .ja ∧
    pruefe (l2a1 .pflegeSonderausbildung) (p [.pflegeSonderausbildung] [(.berufspraxis, 23)]) = .nein ∧
    pruefe (l2a1 .bildnerisch) (p [.kunststudium] []) = .ja ∧
    pruefe (l2a1 .musikfach) (p [.bachelorMusik, .musikLehrbefaehigung] []) = .ja ∧
    pruefe (l2a1 .musikfach) (p [.bachelorMusik] []) = .nein ∧
    pruefe (l2a1 .kindergartenPraxis) (p [.kindergartenReife, .zusatzpruefungDidaktik] [(.berufsOderLehrpraxis, 48)]) = .ja ∧
    pruefe (l2b1 .musikfach) (p [.musikLehrbefaehigung] []) = .ja ∧
    pruefe (l2b1 .sozialfach) (p [.sozialfachAusbildung] [(.sechsjahreBerufspraxis, 72)]) = .ja ∧
    pruefe (l2b1 .bildnerisch) (p [] [(.sechsjahreBerufspraxis, 71)]) = .nein ∧
    pruefe (l2b1 .bildnerisch) (p [.erzieherReife] [(.berufsOderLehrpraxis, 24)]) = .ja ∧
    pruefe (l2b1 .fachpraktisch) (p [.matura] [(.sechsjahreBerufspraxis, 72)]) = .ja ∧
    pruefe (l2b1 .landForstFachunterricht) (p [.lehrberufLandForst] [(.sechsjahreBerufspraxis, 72)]) = .ja ∧
    pruefe (l2b1 .religion) (p [.matura] []) = .ja ∧ pruefe (l2b1 .sport) (p [.sportlehrer] []) = .ja ∧
    pruefe (l3 .allgemein) (p [] []) = .nein ∧
    pruefe (l3 .werkerziehung) (p [.einschlaegigeAusbildung] [(.berufsOderLehrpraxis, 48)]) = .ja ∧
    pruefe (l3 .bundessportakademie) (p [.einschlaegigeAusbildung] [(.berufspraxis, 47)]) = .nein ∧
    pruefe (l3 .landForstPraktisch) (p [.mittlereSchule] [(.berufspraxis, 36)]) = .ja ∧
    pruefe (l3 .religion) (p [.kirchlicheBefaehigung] []) = .ja ∧ pruefe (l3 .sport) (p [] []) = .offen ∧
    pruefe (l1 .sport) (p [] []) = .offen ∧ pruefe (l2a2 .sport) (p [] []) = .offen ∧ pruefe (l2a1 .sport) (p [] []) = .offen ∧
    pruefe (l2b1 .kunstfach) (p [] []) = .offen := by decide

/-! ## Schulqualitätsmanagement und Fachinspektion (Z 28, 29) -/

/-- Z 28 lit a: die Erfordernisse der Z 23 oder 24 (L 1 und L 2a 2, allgemein) oder der Anlage zum LDG 1984. -/
def lehrerausbildung : Erfordernis := (l1 .allgemein).getD [] ++ (l2a2 .allgemein).getD [] ++ weg [.ldgAnlageZ1Oder2]

/-- Z 28 lit c: im Minderheitenschulwesen zusätzlich die Erfordernisse der Minderheiten-Schulgesetze. -/
def minderheiten (minderheitenSchulwesen : Bool) : Erfordernis := if minderheitenSchulwesen then weg [.minderheitenErfordernisse] else [[]]

/-- Z 28: SQM: Lehrerausbildung, fünf Jahre Lehr- oder Schulleitungspraxis und Minderheitenschulwesen. -/
def sqm (minderheitenSchulwesen : Bool) : Erfordernis :=
  zusaetzlich (zusaetzlich lehrerausbildung [[.zeit .lehrpraxis 60]]) (minderheiten minderheitenSchulwesen)

/-- § 227b Abs 10: Schulevaluation: Z 28 mit zehn statt fünf Jahren Praxis (gerechnet in
    `BDG.Schulaufsicht.evaluationPraxisErfuellt`); Praxis in SQM, SI und Zentrallehranstalten zählt. -/
def evaluation (minderheitenSchulwesen : Bool) (lehrJahre aufsichtJahre : Nat) (p : Person) : Wertung :=
  if Schulaufsicht.evaluationPraxisErfuellt lehrJahre aufsichtJahre then
    wert p (zusaetzlich lehrerausbildung (minderheiten minderheitenSchulwesen))
  else .nein

/-- Z 29.1: FI 1: facheinschlägige Hochschulbildung und mehrjährige Unterrichtstätigkeit. -/
def fi1 (minderheitenSchulwesen : Bool) : Erfordernis :=
  zusaetzlich (zusaetzlich (weg [.hochschulbildung] ++ weg [.bachelor]) (weg [.mehrjaehrigeUnterrichtstaetigkeit]))
    (minderheiten minderheitenSchulwesen)

/-- Z 29.2: FI 2: die Erfordernisse für die Verwendung als Lehrperson. -/
def fi2 (minderheitenSchulwesen : Bool) : Erfordernis :=
  zusaetzlich (weg [.lehrpersonErfordernisse]) (minderheiten minderheitenSchulwesen)

/-- Beispiele zu Z 28 und 29 und § 227b Abs 10. -/
theorem bdg_anlage_sqm_beispiele :
    let p (m : List Merkmal) (z : List (Zeitart × Nat)) : Person := ⟨m, z, .offen⟩
    wert (p [.lehramtZweiFaecher] [(.lehrpraxis, 60)]) (sqm false) = .ja ∧
    wert (p [.akademiediplom] [(.lehrpraxis, 60)]) (sqm false) = .ja ∧
    wert (p [.ldgAnlageZ1Oder2] [(.lehrpraxis, 59)]) (sqm false) = .nein ∧
    wert (p [.ldgAnlageZ1Oder2] [(.lehrpraxis, 60)]) (sqm true) = .nein ∧
    wert (p [.ldgAnlageZ1Oder2, .minderheitenErfordernisse] [(.lehrpraxis, 60)]) (sqm true) = .ja ∧
    evaluation false 10 0 (p [.lehramtZweiFaecher] []) = .ja ∧ evaluation false 9 0 (p [.lehramtZweiFaecher] []) = .nein ∧
    evaluation false 6 4 (p [.lehramtZweiFaecher] []) = .ja ∧ evaluation false 10 0 (p [] []) = .nein ∧
    evaluation true 10 0 (p [.lehramtZweiFaecher] []) = .nein ∧
    wert (p [.bachelor, .mehrjaehrigeUnterrichtstaetigkeit] []) (fi1 false) = .ja ∧
    wert (p [.hochschulbildung] []) (fi1 false) = .nein ∧
    wert (p [.lehrpersonErfordernisse] []) (fi2 false) = .ja ∧ wert (p [.lehrpersonErfordernisse] []) (fi2 true) = .nein := by decide

/-- Die Sonderfälle, über die die Anlage unterscheidet (für die Wortlaut-Tabelle). -/
private def alle : List Sonder :=
  [.allgemein, .apotheker false, .apotheker true, .arzt false, .arzt true, .seelsorger false, .seelsorger true,
    .finanzprokuratur 0, .finanzprokuratur 1, .finanzprokuratur 2, .finanzprokuratur 3, .verkehrsleiter 0,
    .verkehrsleiter 1, .verkehrsleiter 2, .verkehrsleiter 3, .verkehrsleiter 4, .verkehrsleiter 5, .verkehrsleiter
    6, .verkehrsleiter 7, .verkehrsleiter 8, .dienstklasse 0, .dienstklasse 1, .dienstklasse 2, .dienstklasse 3,
    .dienstklasse 4, .dienstklasse 5, .dienstklasse 6, .dienstklasse 7, .dienstklasse 8, .auswaertigerDienst,
    .rechtskundig, .arbeitsmarktverwaltung, .arbeitsinspektion, .graveur, .kellereiinspektor, .landwirtschaft,
    .rechnungsdienst, .reitschule, .sozialerBetreuungsdienst, .staatsdruckerei, .verkehrsArbeitsinspektion,
    .veterinaer, .medizinischTechnisch, .ptaDienst, .ptaTechnik, .badebetrieb, .militaerLuftfahrt,
    .ehemaligerExekutivdienst, .gebaeudeaufsichtLeiter, .kraftfahrerPraesidentschaft, .kraftfahrerBezuegeG,
    .schifffahrtsaufsicht, .spezialarbeiter, .spezialarbeiterSchifffahrt, .strassenmeister, .technischerDienst,
    .verhandlungsschriftfuehrer, .geraetekommandant, .kapitaenWasserbau, .leitenderFacharbeiterWasserbau,
    .wirtschaftsdienst, .gebaeudeaufsicht, .berufskraftfahrer, .facharbeiter, .leitenderFacharbeiter,
    .munitionsfacharbeiter, .facharbeiterSchifffahrt, .spezialarbeiterWasserbau, .hilfsdienstHoehererArt,
    .kraftwagenlenker, .militaerhundefuehrer, .spezialfahrzeug, .strassenwaerter, .taucher, .kurierPraesidentschaft,
    .hoehereMilitaerischeFuehrung, .intendanzdienst, .militaerfachlicherDienst, .musikoffizier,
    .sanitaetsunteroffizier, .garageWerkmeister, .unteroffiziersfunktion, .funktionsgruppe12,
    .allgemeinerVerwaltungsdienst, .sondervertragGrenzdienst, .dienststufeUeberGrundstufe, .kunstfach, .facharzt,
    .religion, .lebendeFremdsprache, .keinLehramtVorgesehen, .wirtschaftspaedagogik, .haushaltsoekonomie,
    .allgemeinbildend, .sozialfach, .pflegeSonderausbildung, .musikfach, .bildnerisch, .kindergartenPraxis, .sport,
    .fachpraktisch, .landForstFachunterricht, .pflichtschulPraxisschule, .bundessportakademie, .landForstPraktisch,
    .werkerziehung, .pt2Gehoben, .mitLehrberuf, .fernmeldebauOderPostautowerkstaette, .oberin, .staendigeVertretung,
    .lehrhebamme, .kinderpflege, .psychiatrisch, .sanitaetshilfsdienst, .pflegehilfe]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
/-- Wortlaut-Tabelle: alle Wege jeder Verwendung, Ziffer für Ziffer. Eine Verwendung, die hier fehlt, ist offen. -/
theorem bdg_anlage_lehrdienst_wortlaut :
    alle.filterMap (fun s => (univProf s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .m .lehrbefugnis, .m .paedagogischeEignung, .m .fuehrungEinrichtung, .m
        .internationaleForschung, .m .ausseruniPraxisOderNichtMoeglich], [.m .hochschulbildung, .m
        .lehrbefugnisGleichwertig, .m .paedagogischeEignung, .m .fuehrungEinrichtung, .m .internationaleForschung, .m
        .ausseruniPraxisOderNichtMoeglich]]), (.kunstfach, [[.m .hochschulbildung, .m .kuenstlerischeLeistung, .m
        .paedagogischeEignung, .m .fuehrungEinrichtung, .m .internationaleForschung, .m
        .ausseruniPraxisOderNichtMoeglich], [.m .kuenstlerischeEignung, .m .kuenstlerischeLeistung, .m
        .paedagogischeEignung, .m .fuehrungEinrichtung, .m .internationaleForschung, .m
        .ausseruniPraxisOderNichtMoeglich]])] ∧
    alle.filterMap (fun s => (univDoz s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .m .lehrbefugnis]])] ∧
    alle.filterMap (fun s => (univAss s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung], [.m .bachelor]]), (.kunstfach, [[.m .hochschulbildung], [.m .bachelor],
        [.m .kuenstlerischeEignung]])] ∧
    alle.filterMap (fun s => (univLehrer s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .lehramtDiplom]]), (.kunstfach, [[.m .lehramtDiplom], [.m .kuenstlerischeLeistung]]),
        (.religion, [[.m .lehramtDiplom, .m .kirchlicheBefaehigung], [.m .anderesStudiumFachgebiet, .m
        .kirchlicheBefaehigung]]), (.lebendeFremdsprache, [[.m .lehramtDiplom], [.m .anderesStudiumFachgebiet, .zeit
        .berufspraxis 48, .m .paedagogischeEignung]]), (.keinLehramtVorgesehen, [[.m .lehramtDiplom], [.m
        .anderesStudiumFachgebiet, .zeit .lehrpraxis 48]])] ∧
    alle.filterMap (fun s => (ph1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .m .lehrbefugnis], [.m .doktorat, .zeit .hochschullehrperson 48, .m
        .wissenschaftlichePublikationen]])] ∧
    alle.filterMap (fun s => (ph2 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .hochschulbildung, .eignung, .m .wissenschaftlichePublikationen], [.m .bachelor, .m
        .didaktikLehrgang60, .eignung, .m .wissenschaftlichePublikationen]])] ∧
    alle.filterMap (fun s => (ph3 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .bachelorEducation], [.m .akademiediplom]])] ∧
    alle.filterMap (fun s => (l1 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .lehramtZweiFaecher]]), (.religion, [[.m .anderesStudiumFachgebiet], [.m
        .lehramtZweiFaecher]]), (.keinLehramtVorgesehen, [[.m .lehramtZweiFaecher], [.m .keinLehramtOderMintHtl, .m
        .hochschulbildung, .zeit .berufsOderLehrpraxis 48]]), (.wirtschaftspaedagogik, [[.m .lehramtZweiFaecher, .m
        .wirtschaftspaedagogikPraxis], [.m .wirtschaftspaedagogikPraxis, .offen]]), (.haushaltsoekonomie, [[.m
        .lehramtZweiFaecher, .zeit .berufspraxis 12]]), (.allgemeinbildend, [[.m .lehramtZweiFaecher, .m
        .unterrichtspraktikum], [.m .lehramtZweiFaecher, .offen]])] ∧
    alle.filterMap (fun s => (l2a2 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .bachelorEducation], [.m .akademiediplom]]), (.religion, [[.m .matura, .m
        .lehrbefaehigungVergleichbar], [.m .theologieStudium]]), (.haushaltsoekonomie, [[.m .bachelorEducation, .zeit
        .berufspraxis 12], [.m .akademiediplom, .zeit .berufspraxis 12]]), (.sozialfach, [[.m .bachelorEducation], [.m
        .akademiediplom], [.m .bachelor, .zeit .berufspraxis 48]]), (.musikfach, [[.m .matura, .m
        .musikLehrbefaehigung], [.m .matura, .m .bachelorMusik], [.m .matura, .m .masterMusik]]), (.bildnerisch, [[.m
        .matura, .m .kunststudium]])] ∧
    alle.filterMap (fun s => (l2a1 s).map (fun e => (s, e))) =
      [(.sozialfach, [[.m .sozialakademie, .zeit .berufspraxis 24]]), (.pflegeSonderausbildung, [[.m
        .pflegeSonderausbildung, .zeit .berufspraxis 24]]), (.musikfach, [[.m .matura, .m .bachelorMusik], [.m
        .bachelorMusik, .m .musikLehrbefaehigung], [.m .masterMusik]]), (.bildnerisch, [[.m .kunststudium]]),
        (.kindergartenPraxis, [[.m .kindergartenReife, .m .zusatzpruefungDidaktik, .zeit .berufsOderLehrpraxis 48]])] ∧
    alle.filterMap (fun s => (l2b1 s).map (fun e => (s, e))) =
      [(.religion, [[.m .matura]]), (.sozialfach, [[.m .sozialfachAusbildung, .zeit .sechsjahreBerufspraxis 72]]),
        (.musikfach, [[.m .masterMusik], [.m .bachelorMusik], [.m .musikLehrbefaehigung]]), (.bildnerisch, [[.zeit
        .sechsjahreBerufspraxis 72], [.m .erzieherReife, .zeit .berufsOderLehrpraxis 24]]), (.sport, [[.m
        .leibeserzieherPruefung], [.m .sportlehrer]]), (.fachpraktisch, [[.m .matura, .zeit .sechsjahreBerufspraxis
        72]]), (.landForstFachunterricht, [[.m .lehrberufLandForst, .zeit .sechsjahreBerufspraxis 72]])] ∧
    alle.filterMap (fun s => (l3 s).map (fun e => (s, e))) =
      [(.allgemein, [[.m .befaehigungLehrerEinschlaegig]]), (.religion, [[.m .kirchlicheBefaehigung]]),
        (.bundessportakademie, [[.m .befaehigungLehrerEinschlaegig], [.m .einschlaegigeAusbildung, .zeit .berufspraxis
        48]]), (.landForstPraktisch, [[.m .befaehigungLehrerEinschlaegig], [.m .mittlereSchule, .zeit .berufspraxis
        36]]), (.werkerziehung, [[.m .befaehigungLehrerEinschlaegig], [.m .einschlaegigeAusbildung, .zeit
        .berufsOderLehrpraxis 48]])] ∧
    lehrerausbildung = [[.m .lehramtZweiFaecher], [.m .bachelorEducation], [.m .akademiediplom], [.m .ldgAnlageZ1Oder2]] ∧
    minderheiten true = [[.m .minderheitenErfordernisse]] ∧
    minderheiten false = [[]] ∧
    sqm true = [[.m .lehramtZweiFaecher, .zeit .lehrpraxis 60, .m .minderheitenErfordernisse], [.m .bachelorEducation,
        .zeit .lehrpraxis 60, .m .minderheitenErfordernisse], [.m .akademiediplom, .zeit .lehrpraxis 60, .m
        .minderheitenErfordernisse], [.m .ldgAnlageZ1Oder2, .zeit .lehrpraxis 60, .m .minderheitenErfordernisse]] ∧
    sqm false = [[.m .lehramtZweiFaecher, .zeit .lehrpraxis 60], [.m .bachelorEducation, .zeit .lehrpraxis 60], [.m
        .akademiediplom, .zeit .lehrpraxis 60], [.m .ldgAnlageZ1Oder2, .zeit .lehrpraxis 60]] ∧
    fi1 true = [[.m .hochschulbildung, .m .mehrjaehrigeUnterrichtstaetigkeit, .m .minderheitenErfordernisse], [.m
        .bachelor, .m .mehrjaehrigeUnterrichtstaetigkeit, .m .minderheitenErfordernisse]] ∧
    fi1 false = [[.m .hochschulbildung, .m .mehrjaehrigeUnterrichtstaetigkeit], [.m .bachelor, .m
        .mehrjaehrigeUnterrichtstaetigkeit]] ∧
    fi2 true = [[.m .lehrpersonErfordernisse, .m .minderheitenErfordernisse]] ∧
    fi2 false = [[.m .lehrpersonErfordernisse]] := by
  repeat' apply And.intro
  all_goals rfl

end AustrianLawLean.BDG.Anlage1LehrDienst
