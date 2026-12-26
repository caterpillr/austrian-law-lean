import AustrianLawLean.BAO.Beschwerdewirkung254
import AustrianLawLean.BAO.Fristen

/-!
# Beschwerdevorentscheidung, Vorlageantrag, Vorlage und Akten (§§ 262 bis 267 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 262 (`NOR40263547`) – Abs 5 in dieser
Fassung seit 20. Juli 2024 –, § 263 (`NOR40145098`) – bis 31. Dezember 2026; ab 1. Jänner 2027 ändert sich in
Abs 1 lit b nur der Verweis auf § 86 Abs 1 –, § 264 (`NOR40189978`) – seit 1. Jänner 2017 –, § 265
(`NOR40145100`), § 266 (`NOR40145101`), § 267 (`NOR40145102`). Frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 262 Abs 5 BAO:** „Die Erlassung einer Beschwerdevorentscheidung hat auch zu unterbleiben, wenn 1. sich
  die Beschwerde gegen die Zurückweisung einer Streitbeilegungsbeschwerde gemäß § 15 Abs. 2 EU-BStbG richtet,
  2. sich die Beschwerde dagegen richtet, dass kein Zugang zum schiedsgerichtlichen Verfahren gemäß § 18
  Abs. 1 EU-BStbG gewährt worden ist oder 3. sich die Beschwerde dagegen richtet, dass der Antrag auf
  Einsetzung eines Schiedsgerichts gemäß § 33 Abs. 1 EU-BStbG als nicht zulässig oder nicht fristgerecht
  eingebracht gewertet worden ist.“
* **§ 263 Abs 1 und 3 BAO:** „so ist der angefochtene Bescheid nach jeder Richtung abzuändern, aufzuheben
  oder die Bescheidbeschwerde als unbegründet abzuweisen.“ „Eine Beschwerdevorentscheidung wirkt wie ein
  Beschluss (§ 278) bzw. ein Erkenntnis (§ 279) über die Beschwerde.“
* **§ 264 Abs 2 und 3 BAO:** „Zur Einbringung eines Vorlageantrages ist befugt a) der Beschwerdeführer, ferner
  b) jeder, dem gegenüber die Beschwerdevorentscheidung wirkt.“ „Bei Zurücknahme des Antrages gilt die
  Bescheidbeschwerde wieder als durch die Beschwerdevorentscheidung erledigt; dies gilt, wenn solche Anträge
  von mehreren hiezu Befugten gestellt wurden, nur für den Fall der Zurücknahme aller dieser Anträge.“
* **§ 264 Abs 5 und 7 BAO:** „Die Zurückweisung nicht zulässiger oder nicht fristgerecht eingebrachter
  Vorlageanträge obliegt dem Verwaltungsgericht.“ „Durch die Aufhebung einer Beschwerdevorentscheidung
  scheidet der Vorlageantrag aus dem Rechtsbestand aus.“
* **§ 265 Abs 1 und 6 BAO:** „Die Abgabenbehörde hat die Bescheidbeschwerde, über die keine
  Beschwerdevorentscheidung zu erlassen ist oder über die infolge eines Vorlageantrages vom Verwaltungsgericht
  zu entscheiden ist, nach Durchführung der etwa noch erforderlichen Ermittlungen ohne unnötigen Aufschub dem
  Verwaltungsgericht vorzulegen.“ „Diese Pflicht besteht ab Verständigung (Abs. 4) auch für den
  Beschwerdeführer.“
* **§ 266 Abs 4 BAO:** „kann das Verwaltungsgericht nach erfolgloser Aufforderung unter Setzung einer
  angemessenen Nachfrist auf Grund der Behauptungen des Beschwerdeführers erkennen.“
* **§ 267 BAO:** „Ist ein Bescheid von mehreren Beschwerdeführern angefochten oder sind gegen einen Bescheid
  mehrere Bescheidbeschwerden eingebracht, so sind diese Beschwerden zu einem gemeinsamen Verfahren zu
  verbinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Frühjahr 2020:** Die Frist für den Vorlageantrag (§ 264) läuft vor der Abgabenbehörde und war nach § 323c
Abs 1 BAO unterbrochen, wenn das Verfahren anhängig war (`vorlageantragEnde323c`, siehe
`BAO.Beschwerdewirkung254.letzterTag323c`). Ob die zwei
Monate des § 264 Abs 6 eine solche Frist sind, ist offen.

## Rechtsprechung

Abfrage am 26. Dezember 2026 beim VwGH, Rechtssätze, Norm ohne Absatzangabe: §262 44 Treffer, §263 37,
§264 33, §265 23, §266 3, §267 1. Nicht alle Treffer sind gelesen; angeführt sind die folgenden.
* **VwGH Fr 2021/16/0005** (ECLI:AT:VWGH:2022:FR2021160005.F01): »Die in § 262 Abs. 2 lit. a und lit. b BAO angeführten Voraussetzungen für das Unterbleiben einer Beschwerdevorentscheidung müssen kumulativ erfüllt sein« (deckt `BAO.Beschwerde.bveStatus`).
* **VwGH Ra 2020/13/0041** (ECLI:AT:VWGH:2022:RA2020130041.L01): »Ist die Beschwerdevorentscheidung - von den in § 262 Abs. 2 bis 4 BAO normierten Ausnahmen abgesehen - noch nicht erlassen, besteht auch keine Entscheidungspflicht des BFG über ihm vorgelegte Beschwerden« (Entscheidungspflicht, siehe `BAO.Saeumnisbeschwerde283.entscheidungsfristStart`).
* **VwGH Ra 2021/15/0072** (ECLI:AT:VWGH:2022:RA2021150072.L01): »Wird nach dem Ergehen der Beschwerdevorentscheidung iSd § 262 BAO rechtzeitig ein Vorlageantrag eingebracht, gilt die Beschwerde gemäß § 264 Abs. 3 BAO wiederum als unerledigt.« Die Beschwerdevorentscheidung »tritt mit dem Ergehen der abschließenden meritorischen Beschwerdeerledigung des VwG aus dem Rechtsbestand« (`beschwerdeUnerledigt`).
* **VwGH Ra 2019/13/0091** (ECLI:AT:VWGH:2019:RA2019130091.L02): »Durch einen rechtzeitigen Vorlageantrag wird die Wirksamkeit der Beschwerdevorentscheidung nicht berührt« (`bveWirksam`).

## Spannungen

Keine belegte Spannung.

## Befunde

* **Nach Zurücknahme lebt die Vorentscheidung erst wieder auf, wenn alle zurücknehmen
  (`bao262_vorlageantrag_mehrere`).**
* **Ein rechtzeitiger Vorlageantrag beim Verwaltungsgericht reicht (`bao262_einbringung_beispiele`).**
* **Drei Fälle mit Auslandsbezug ohne Vorentscheidung (`bao262_abs5_vor_antrag`).**

**Annahmen:** Die Frist für den Vorlageantrag ist die Monatsfrist des § 245 (§ 264 Abs 4 lit a); Vorlage,
Ermittlungen und Zurechnung sind Eingaben. § 262 Abs 1 bis 4 rechnet `BAO.Beschwerde.bveStatus`.

## Nicht modelliert

* Inhalt von Vorentscheidung, Vorlageantrag und Vorlagebericht über die Aufzählungen hinaus.

@nicht-modelliert 10003940/p263/abs2: Hinweispflicht, ohne eigene Rechtsfolge im Gesetz.
@nicht-modelliert 10003940/p264/abs1/satz2: Inhaltliches Erfordernis des Antrags, seine Folge (Mängelbehebung, § 85) ist nicht Gegenstand.
@nicht-modelliert 10003940/p264/abs6/satz3: Inhalt der Vorlageerinnerung, ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 262 bis 267 BAO, VwGH Ra 2021/15/0072, Fr 2021/16/0005 | `bao262_vorlageantrag_mehrere`, `bao262_abs5_vor_antrag`, `bao262_einbringung_beispiele`, `bao262_akten_folge_nur_nach_nachfrist`

namespace AustrianLawLean.BAO.Vorlage262

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Beschwerdevorentscheidung (§§ 262, 263) -/

/-- Die Fälle des § 262 Abs 5 (EU-BStbG). -/
inductive Streitbeilegung where
  /-- Z 1: Zurückweisung einer Streitbeilegungsbeschwerde (§ 15 Abs 2 EU-BStbG). -/
  | zurueckweisung
  /-- Z 2: kein Zugang zum schiedsgerichtlichen Verfahren (§ 18 Abs 1 EU-BStbG). -/
  | keinZugang
  /-- Z 3: Antrag auf Einsetzung eines Schiedsgerichts als nicht zulässig oder nicht fristgerecht gewertet
      (§ 33 Abs 1 EU-BStbG). -/
  | keinSchiedsgericht
  deriving DecidableEq, Repr

/-- Ob eine Beschwerdevorentscheidung unterbleibt. -/
inductive Vorentscheidung where
  /-- Wegen § 262 Abs 5. -/
  | unterbleibtStreitbeilegung
  /-- Sonst nach § 262 Abs 1 bis 4. -/
  | nachAbsEinsBisVier (b : Beschwerde.Bve)
  deriving DecidableEq, Repr

/-- § 262 Abs 1 bis 5 BAO: die Abs 1 bis 4 aus `Beschwerde.bveStatus`, Abs 5 geht vor.
    * @key 10003940/p262/abs5/satz1
    * @key 10003940/p262/abs5/z1
    * @key 10003940/p262/abs5/z2
    * @key 10003940/p262/abs5/z3 -/
def vorentscheidung (abs5 : Option Streitbeilegung) (antragKeineBve vorgelegtBinnenDreiMonaten
    nurNormenkritik bmfBescheid : Bool) : Vorentscheidung :=
  match abs5 with
  | some _ => .unterbleibtStreitbeilegung
  | none => .nachAbsEinsBisVier
      (Beschwerde.bveStatus antragKeineBve vorgelegtBinnenDreiMonaten nurNormenkritik bmfBescheid)

/-- § 262 Abs 5: Jeder der drei Fälle schließt die Vorentscheidung aus, auch ohne Antrag; ohne sie bleibt
    die Pflicht.
    * @key 10003940/p262/abs5/satz1 -/
theorem bao262_abs5_vor_antrag :
    vorentscheidung (some .zurueckweisung) false false false false = .unterbleibtStreitbeilegung ∧
    vorentscheidung (some .keinZugang) false false false false = .unterbleibtStreitbeilegung ∧
    vorentscheidung (some .keinSchiedsgericht) false false false false = .unterbleibtStreitbeilegung ∧
    vorentscheidung none false false false false = .nachAbsEinsBisVier .zuErlassen := by
  decide

/-- Die Erledigung in der Beschwerdevorentscheidung (§ 263 Abs 1). -/
inductive Erledigung where
  | zurueckweisen
  | gegenstandslos
  /-- Abändern, aufheben oder als unbegründet abweisen. -/
  | inDerSache
  deriving DecidableEq, Repr

/-- § 263 Abs 1 BAO: `zurueckzuweisen` nach § 260, `zurueckgenommenOderGegenstandslos` nach § 85 Abs 2,
    § 86a Abs 1, § 256 Abs 3 oder § 261; sonst Sachentscheidung.
    * @key 10003940/p263/abs1/satz1
    * @key 10003940/p263/abs1/lita
    * @key 10003940/p263/abs1/litb
    * @key 10003940/p263/abs1/s1 -/
def erledigung263 (zurueckzuweisen zurueckgenommenOderGegenstandslos : Bool) : Erledigung :=
  if zurueckzuweisen then .zurueckweisen
  else if zurueckgenommenOderGegenstandslos then .gegenstandslos
  else .inDerSache

/-- § 263 Abs 1: die drei Ausgänge; die Zurückweisung geht vor.
    * @key 10003940/p263/abs1/s1 -/
theorem bao262_erledigung263_beispiele :
    erledigung263 true true = .zurueckweisen ∧ erledigung263 false true = .gegenstandslos ∧
    erledigung263 false false = .inDerSache := by decide

/-- § 263 Abs 3 BAO: Welcher Entscheidung gleicht die Vorentscheidung: dem Beschluss (§ 278) oder dem
    Erkenntnis (§ 279)? Zurückweisung und Gegenstandslosigkeit wie ein Beschluss, die Sachentscheidung wie
    ein Erkenntnis (Zuordnung nach §§ 278, 279).
    * @key 10003940/p263/abs3 -/
def wirktWie : Erledigung → Nat
  | .inDerSache => 279
  | _ => 278

/-- § 263 Abs 3.
    * @key 10003940/p263/abs3 -/
theorem bao262_wirktWie_beispiele : wirktWie .inDerSache = 279 ∧ wirktWie .zurueckweisen = 278 := by decide

/-- § 263 Abs 4 BAO: § 281 Abs 2 gilt für Vorentscheidungen nur, soweit sich aus der Bindung der §§ 278
    Abs 3 oder 279 Abs 3 nichts anderes ergibt.
    * @key 10003940/p263/abs4 -/
def abs281Zwei_in_bve (beschwerdeDesHaftungspflichtigen bindungVerlangtAnderes : Bool) : Bool :=
  beschwerdeDesHaftungspflichtigen && !bindungVerlangtAnderes

/-- § 263 Abs 4.
    * @key 10003940/p263/abs4 -/
theorem bao_abs4_grenze : abs281Zwei_in_bve true true = false ∧ abs281Zwei_in_bve true false = true ∧
    abs281Zwei_in_bve false false = false := by decide

/-- § 262 Abs 2: ohne Fall des Abs 5 gelten Abs 1 bis 4; Antrag und Vorlage müssen zusammentreffen.
    * @key 10003940/p262/abs5/satz1 -/
theorem bao_ohne_auslandsfall :
    vorentscheidung none true true false false = .nachAbsEinsBisVier .unterbleibtAntragUndVorlage ∧
    vorentscheidung none false true false false = .nachAbsEinsBisVier .zuErlassen ∧
    vorentscheidung none true false false false = .nachAbsEinsBisVier .zuErlassen := by decide

/-! ## Vorlageantrag (§ 264) -/

/-- § 264 Abs 2 BAO: Befugt zum Vorlageantrag.
    * @key 10003940/p264/abs2/satz1
    * @key 10003940/p264/abs2/lita
    * @key 10003940/p264/abs2/litb -/
def vorlageantragBefugt (istBeschwerdefuehrer bveWirktGegen : Bool) : Bool :=
  istBeschwerdefuehrer || bveWirktGegen

/-- § 264 Abs 2.
    * @key 10003940/p264/abs2/litb -/
theorem bao_befugt_beispiele :
    vorlageantragBefugt true false = true ∧ vorlageantragBefugt false true = true ∧
    vorlageantragBefugt false false = false := by decide

/-- Ein Vorlageantrag. -/
structure Antrag where
  rechtzeitig : Bool
  zurueckgenommen : Bool

/-- § 264 Abs 3 BAO: Ist die Beschwerde wieder unerledigt? Ein rechtzeitiger, nicht zurückgenommener Antrag
    genügt; erst wenn alle zurückgenommen sind, ist sie wieder durch die Vorentscheidung erledigt.
    * @key 10003940/p264/abs3/satz1
    * @key 10003940/p264/abs3/satz3 -/
def beschwerdeUnerledigt (antraege : List Antrag) : Bool := antraege.any (fun a => a.rechtzeitig && !a.zurueckgenommen)

/-- § 264 Abs 3: mehrere Antragsteller.
    * @key 10003940/p264/abs3/satz3 -/
theorem bao262_vorlageantrag_mehrere :
    beschwerdeUnerledigt [⟨true, true⟩, ⟨true, false⟩] = true ∧
    beschwerdeUnerledigt [⟨true, true⟩, ⟨true, true⟩] = false ∧
    beschwerdeUnerledigt [⟨false, false⟩] = false ∧ beschwerdeUnerledigt [] = false := by decide

/-- § 264 Abs 3 Satz 2 BAO: Die Vorentscheidung bleibt wirksam, auch wenn ein Antrag eingebracht ist.
    * @key 10003940/p264/abs3/satz2 -/
def bveWirksam (_antraege : List Antrag) (abschliessendEntschieden : Bool) : Bool := !abschliessendEntschieden

/-- § 264 Abs 3 Satz 2: Der Vorlageantrag berührt die Wirksamkeit nicht.
    * @key 10003940/p264/abs3/satz2 -/
theorem bao262_vorlageantrag_laesst_bve (a : List Antrag) : bveWirksam a false = bveWirksam [] false ∧
    bveWirksam a false = true ∧ bveWirksam a true = false := by
  exact ⟨rfl, rfl, rfl⟩

/-- § 264 Abs 4 lit c bis e BAO: Verzicht, Zurücknahme und Zurückweisung gelten auch für den Vorlageantrag;
    die Zurückweisung folgt `Beschwerdewirkung254.zurueckweisung260` und obliegt nach Abs 5 dem
    Verwaltungsgericht.
    * @key 10003940/p264/abs4/satz1
    * @key 10003940/p264/abs4/litc
    * @key 10003940/p264/abs4/litd
    * @key 10003940/p264/abs4/lite
    * @key 10003940/p264/abs5 -/
def vorlageantragZurueckweisen (v : Beschwerdewirkung254.Verzicht) (verzichtet : Bool)
    (zulaessig : Wertung) (ausgang : Beschwerde.Ausgang) : Beschwerdewirkung254.Zurueckweisung :=
  Beschwerdewirkung254.zurueckweisung260 (verzichtet && Beschwerdewirkung254.verzichtWirksam v) zulaessig ausgang

/-- § 264 Abs 4 und 5: ein wirksamer Verzicht macht den Antrag unzulässig, ein unwirksamer nicht.
    * @key 10003940/p264/abs4/litc -/
theorem bao262_vorlageantrag_verzicht :
    vorlageantragZurueckweisen Beschwerdewirkung254.musterVerzicht true .ja .rechtzeitig = .unzulaessig ∧
    vorlageantragZurueckweisen { Beschwerdewirkung254.musterVerzicht with hoeheBekannt := false } true .ja
      .rechtzeitig = .keine ∧
    vorlageantragZurueckweisen Beschwerdewirkung254.musterVerzicht false .ja .verspaetet = .verspaetet := by
  decide

/-- § 264 Abs 4 lit f BAO: Vor dem Verwaltungsgericht unterbleibt die Verhandlung nach § 274 Abs 3 Z 1 und 2
    auch bei einem Vorlageantrag: wenn er zurückzuweisen ist (Z 1) oder als zurückgenommen oder gegenstandslos
    zu erklären (Z 2).
    * @key 10003940/p264/abs4/litf -/
def vorlageantragVerhandlungEntbehrlich (zurueckzuweisen zurueckgenommenOderGegenstandslos : Bool) : Bool :=
  zurueckzuweisen || zurueckgenommenOderGegenstandslos

/-- § 264 Abs 4 lit f.
    * @key 10003940/p264/abs4/litf -/
theorem bao_entbehrlich_beispiele :
    vorlageantragVerhandlungEntbehrlich true false = true ∧ vorlageantragVerhandlungEntbehrlich false true = true ∧
    vorlageantragVerhandlungEntbehrlich false false = false := by decide

/-- § 264 Abs 7 BAO: Wird die Beschwerdevorentscheidung aufgehoben, scheidet der Vorlageantrag aus.
    * @key 10003940/p264/abs7 -/
def antragBesteht (eingebracht bveAufgehoben : Bool) : Bool := eingebracht && !bveAufgehoben

/-- § 264 Abs 7.
    * @key 10003940/p264/abs7 -/
theorem bao262_antragBesteht_beispiele : antragBesteht true true = false ∧ antragBesteht true false = true ∧
    antragBesteht false false = false := by decide

/-- § 264 Abs 1 und § 323c Abs 1 BAO: Ende der Vorlageantragsfrist ab Bekanntgabe der Vorentscheidung im
    Frühjahr 2020 (`none`: offen). -/
def vorlageantragEnde323c (anhaengig : Bool) (bekanntgabeBve : Tag) : Option Tag :=
  Beschwerdewirkung254.monatsfrist323c anhaengig bekanntgabeBve

/-- Bekanntgabe am 25. Februar 2020: ohne Unterbrechung 25. März; unterbrochen, ab 1. Mai neu bis 2. Juni. -/
theorem bao262_vorlageantrag323c_beispiel :
    vorlageantragEnde323c true (tagNr 2020 2 25) = some (tagNr 2020 6 2) ∧
    vorlageantragEnde323c false (tagNr 2020 2 25) = some (tagNr 2020 3 25) := by
  decide +kernel

/-- Wo der Vorlageantrag eingebracht wird. -/
inductive Einbringungsstelle264 where
  /-- Bei der Abgabenbehörde, die den Bescheid erlassen hat. -/
  | bescheidbehoerde
  /-- Bei der neu zuständig gewordenen Abgabenbehörde. -/
  | neuZustaendige
  /-- Bei der im Bescheid angegebenen Behörde, wenn die Angabe fehlt oder falsch ist (§ 93 Abs 6). -/
  | imBescheidAngegebene
  | verwaltungsgericht
  | anderswo
  deriving DecidableEq, Repr

/-- § 264 Abs 4 lit b mit § 249 Abs 1 und § 93 Abs 6 BAO: Ist der Vorlageantrag rechtzeitig eingebracht?
    Auch beim Verwaltungsgericht (§ 249 Abs 1 Satz 3); an anderer Stelle ist das hier nicht geregelt.
    * @key 10003940/p264/abs4/litb -/
def vorlageantragEinbringung (ort : Einbringungsstelle264) (amTag fristende : Tag) : Wertung :=
  if fristende < amTag then .nein
  else match ort with
    | .anderswo => .offen
    | _ => .ja

/-- § 264 Abs 4 lit b.
    * @key 10003940/p264/abs4/litb -/
theorem bao262_einbringung_beispiele :
    vorlageantragEinbringung .verwaltungsgericht 100 100 = .ja ∧
    vorlageantragEinbringung .bescheidbehoerde 101 100 = .nein ∧
    vorlageantragEinbringung .imBescheidAngegebene 99 100 = .ja ∧
    vorlageantragEinbringung .neuZustaendige 100 100 = .ja ∧
    vorlageantragEinbringung .anderswo 99 100 = .offen := by decide

/-! ## Vorlage und Akten (§§ 265 bis 267) -/

/-- § 265 Abs 1 BAO: Ist die Beschwerde dem Verwaltungsgericht vorzulegen?
    * @key 10003940/p265/abs1 -/
def vorzulegen (keineVorentscheidungZuErlassen vorlageantrag : Bool) : Bool :=
  keineVorentscheidungZuErlassen || vorlageantrag

/-- § 265 Abs 1.
    * @key 10003940/p265/abs1 -/
theorem bao262_vorzulegen_beispiele : vorzulegen true false = true ∧ vorzulegen false true = true ∧
    vorzulegen false false = false := by decide

/-- § 265 Abs 2 BAO: die Ablichtungen, die eine Vorlage jedenfalls umfassen muss. `vorentscheidung`,
    `vorlageantragDa` und `beitritte`: ob es sie gibt.
    * @key 10003940/p265/abs2 -/
def vorlageVollstaendig (bescheid bveDa vorlageantragDa beitritte : Bool)
    (bveVorgelegt antragVorgelegt beitritteVorgelegt : Bool) : Bool :=
  bescheid && (!bveDa || bveVorgelegt) && (!vorlageantragDa || antragVorgelegt) &&
    (!beitritte || beitritteVorgelegt)

/-- § 265 Abs 2.
    * @key 10003940/p265/abs2 -/
theorem bao_aktenvorlage_beispiele :
    vorlageVollstaendig true false false false false false false = true ∧
    vorlageVollstaendig true true false false false false false = false ∧
    vorlageVollstaendig true false true false false false false = false ∧
    vorlageVollstaendig true false false true false false false = false ∧
    vorlageVollstaendig false false false false false false false = false := by decide

/-- § 265 Abs 3 BAO: Mindestinhalt des Vorlageberichts.
    * @key 10003940/p265/abs3 -/
def vorlageberichtVollstaendig (sachverhalt beweismittel stellungnahme : Bool) : Bool :=
  sachverhalt && beweismittel && stellungnahme

/-- § 265 Abs 3.
    * @key 10003940/p265/abs3 -/
theorem bao_bericht_beispiele : vorlageberichtVollstaendig true true true = true ∧
    vorlageberichtVollstaendig true true false = false ∧ vorlageberichtVollstaendig false true true = false ∧
    vorlageberichtVollstaendig true false true = false := by decide

/-- § 265 Abs 4 und 5 BAO: Die Parteien sind samt Ausfertigung des Berichts zu verständigen; die
    bescheiderlassende Behörde ist selbst Partei.
    * @key 10003940/p265/abs4
    * @key 10003940/p265/abs5 -/
def parteiVorGericht (istPartei78 istBescheidbehoerde : Bool) : Bool := istPartei78 || istBescheidbehoerde

/-- § 265 Abs 5.
    * @key 10003940/p265/abs5 -/
theorem bao_parteistellung_vwg_beispiele : parteiVorGericht false true = true ∧ parteiVorGericht false false = false := by
  decide

/-- § 265 Abs 6 BAO: Besteht die Pflicht, Änderungen mitzuteilen? Für die Behörde ab der Vorlage, für den
    Beschwerdeführer ab der Verständigung.
    * @key 10003940/p265/abs6/satz1
    * @key 10003940/p265/abs6/satz2 -/
def mitteilungspflicht (istBehoerde vorgelegt verstaendigt : Bool) : Bool :=
  if istBehoerde then vorgelegt else verstaendigt

/-- § 265 Abs 6.
    * @key 10003940/p265/abs6/satz2 -/
theorem bao_pflicht_beispiele :
    mitteilungspflicht true true false = true ∧ mitteilungspflicht false true false = false ∧
    mitteilungspflicht false false true = true := by decide

/-- § 266 Abs 1 bis 3 BAO: Akten samt Aktenverzeichnis, gleichzeitig mit der Vorlage (soweit nichts anderes
    angeordnet); eine Ausfertigung des Verzeichnisses an die Parteien; Ablichtungen mit Zustimmung des
    Gerichts; lesbare Wiedergaben von Datenträgern auf Verlangen.
    * @key 10003940/p266/abs1/satz1
    * @key 10003940/p266/abs1/satz2
    * @key 10003940/p266/abs2
    * @key 10003940/p266/abs3 -/
def aktenvorlageInOrdnung (gleichzeitigOderAngeordnet verzeichnisAnParteien : Bool)
    (ablichtungen zustimmungGericht nurDatentraeger verlangt wiedergaben : Bool) : Bool :=
  gleichzeitigOderAngeordnet && verzeichnisAnParteien && (!ablichtungen || zustimmungGericht) &&
    (!(nurDatentraeger && verlangt) || wiedergaben)

/-- § 266 Abs 1 bis 3.
    * @key 10003940/p266/abs2 -/
theorem bao_akten_beispiele :
    aktenvorlageInOrdnung true true false false false false false = true ∧
    aktenvorlageInOrdnung true true true false false false false = false ∧
    aktenvorlageInOrdnung true true true true false false false = true ∧
    aktenvorlageInOrdnung true true false false true true false = false ∧
    aktenvorlageInOrdnung true true false false true false false = true ∧
    aktenvorlageInOrdnung false true false false false false false = false := by decide

/-- § 266 Abs 4 BAO: Darf das Gericht auf Grund der Behauptungen des Beschwerdeführers erkennen? Erst nach
    erfolgloser Aufforderung mit angemessener Nachfrist; ob es das tut, ist Ermessen.
    * @key 10003940/p266/abs4 -/
def aufBehauptungenErkennbar (unterlassen aufgefordertMitNachfrist fristErfolglos : Bool) : Bool :=
  unterlassen && aufgefordertMitNachfrist && fristErfolglos

/-- § 266 Abs 4.
    * @key 10003940/p266/abs4 -/
theorem bao262_akten_folge_nur_nach_nachfrist :
    aufBehauptungenErkennbar true true true = true ∧ aufBehauptungenErkennbar true false true = false ∧
    aufBehauptungenErkennbar true true false = false ∧ aufBehauptungenErkennbar false true true = false := by
  decide

/-- § 267 BAO: Sind die Beschwerden zu verbinden (mehrere Beschwerdeführer oder mehrere Beschwerden gegen
    einen Bescheid)?
    * @key 10003940/p267/t1/satz1 -/
def zuVerbinden (beschwerdefuehrer beschwerden : Nat) : Bool := decide (1 < beschwerdefuehrer) || decide (1 < beschwerden)

/-- § 267 Satz 2 BAO: Ist auch nur über eine Beschwerde nach § 272 Abs 2 der Senat zuständig, entscheidet er
    über alle.
    * @key 10003940/p267/t1/satz2 -/
def senatFuerAlle (senatJeBeschwerde : List Bool) : Bool := senatJeBeschwerde.any id

/-- § 267.
    * @key 10003940/p267/t1/satz1
    * @key 10003940/p267/t1/satz2 -/
theorem bao_verbindung_beispiele :
    zuVerbinden 2 1 = true ∧ zuVerbinden 1 2 = true ∧ zuVerbinden 1 1 = false ∧
    senatFuerAlle [false, true] = true ∧ senatFuerAlle [false, false] = false := by decide

end AustrianLawLean.BAO.Vorlage262
