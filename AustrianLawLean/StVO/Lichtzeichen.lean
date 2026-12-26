import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Ampel und Verkehrsposten (§§ 36 bis 41 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 36 (`NOR40245678`) in Kraft ab
1. Oktober 2022, § 37 (`NOR12155411`) in Kraft ab 1. Oktober 1994, § 38 (`NOR40261450`) in Kraft ab 1. Juli 2024, § 39 (`NOR12146631`) in Kraft ab
1. Jänner 1977, § 40 (`NOR12146632`) in Kraft ab 1. Juli 1983, § 41 (`NOR12146633`) in Kraft ab 1. Jänner 1977.

* **Rot** heißt anhalten, ohne Ausnahme für den, der nicht mehr bremsen kann. **Gelb** heißt ebenfalls anhalten, aber wer nicht mehr sicher anhalten kann, muss weiterfahren.
* **Grün blinkend** ist noch „Freie Fahrt“: Es kündigt nur das Ende an.
* **Gelb blinkend** heißt „Vorsicht“; dann gelten Verkehrszeichen und Rechtsregel.
* **Angehalten wird** vor der Haltelinie, sonst vor dem Schutzweg oder der Radfahrerüberfahrt, sonst vor der Kreuzung, sonst vor der Ampel.
* **Fahrräder** dürfen bei Rot nur dort rechts abbiegen oder an einer T-Kreuzung geradeaus fahren, wo eine Verordnung es erlaubt und eine Tafel es anzeigt, und erst nach dem Anhalten.
* **Reihenfolge:** Das Zeichen eines Polizisten geht der Ampel vor, die Ampel den Verkehrszeichen und Bodenmarkierungen.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §36“ bis „StVO §41“ und nach § 38 Abs 1, 4, 5 und 7; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **OGH RS0075243** (`ECLI:AT:OGH0002:1968:RS0075243`): Bei Gelb »besteht nicht unter allen Umständen die Pflicht, das Fahrzeug anzuhalten«.
* **OGH 2 Ob 87/90** (Dokumentnummer `JJR_19910116_OGH0002_0020OB00087_9000000_001`): Für Rot gibt es keine »Ausnahme, wie sie im § 38 Abs 2 StVO normiert ist«. Wer bei Rot fährt, kann sich auch nicht auf einen Vorrang berufen.
* **OGH 8 Ob 193/78** (Dokumentnummer `JJR_19781205_OGH0002_0080OB00193_7800000_001`): Bei Grünblinken muss man noch nicht so fahren, dass man bei Gelb anhalten kann.
* **OGH RS0075300** (`ECLI:AT:OGH0002:1975:RS0075300`), aus 2 Ob 5/75: Wer bei Grün eingefahren ist und auf der Kreuzung aufgehalten wurde, »darf zwar selbst dann, wenn für ihn bereits Rotlicht gilt, weiterfahren, muss aber besonders vorsichtig fahren«.
* **OGH RS0075345** (`ECLI:AT:OGH0002:1970:RS0075345`): »Grünes Licht bedeutet kein absolutes Gebot«; die Verkehrslage ist weiter zu beobachten.
* **OGH RS0124318** (`ECLI:AT:OGH0002:2008:RS0124318`) und **RS0073353** (`ECLI:AT:OGH0002:1991:RS0073353`): Wer bei Grün abbiegt, darf Fußgänger und Radfahrer, die ebenfalls Grün haben, weder behindern noch gefährden, auch nicht den Radfahrer auf dem Radfahrstreifen neben ihm.
* **VwGH 86/03/0136** (`ECLI:AT:VWGH:1987:1986030136.X01`): Gibt es mehrere Fahrstreifen, zählt »allein die für seinen Fahrstreifen geltende Regelung«.
* **VwGH 89/03/0047** (Dokumentnummer `JWR_1989030047_19900425X02`): Ist jemand bei Rot eingefahren, kommt es nicht darauf an, wie weit er beim Umschalten entfernt war.
* **OGH 8 Ob 173/81** (Dokumentnummer `JJR_19810910_OGH0002_0080OB00173_8100000_001`): Solange die Ampel anderes als gelbes Blinken zeigt, ist die Kreuzung durch Lichtzeichen geregelt. Winkt ein Polizist bei Rot durch, ist das ein Hilfszeichen; befolgen darf man es nur, wenn niemand gefährdet wird.
* **VwGH 2130/79** (Dokumentnummer `JWR_1979002130_19791130X02`): Hilfszeichen dürfen auch das Einbiegen nach links erlauben.
* **VwGH 2000/02/0298** (Dokumentnummer `JWR_2000020298_20010420X04`): Ein Vorgehen des Lichtzeichens setzt einen Widerspruch zum Verkehrszeichen voraus.

## Befunde

* **Gelb verpflichtet auch zum Weiterfahren** (`gelb_oder_rot`): Kann man nicht mehr sicher anhalten, muss man bei Gelb fahren. Bei Rot gibt es das nicht.
* **Der erhobene Arm wirkt wie Gelb, der quer gehaltene wie Rot** (`armzeichen_beispiele`): Nur beim erhobenen Arm auf einer Kreuzung sagt das Gesetz, dass man durchfährt, wenn man nicht mehr anhalten kann.
* **Auch wenn der Posten die Arme senkt, geht der Gegenverkehr vor** (`vorrang_beim_posten`): Wer in der freien Richtung links abbiegt, muss entgegenkommende Fahrzeuge vorlassen, die geradeaus fahren oder nach rechts einbiegen.
* **Wie lange Gelb vor Rot leuchtet, sagt § 38 nicht** (`phasen_beispiele`): Zwei Sekunden schreibt er nur für das Gelb vor, das dem Rot folgt oder mit ihm gemeinsam leuchtet.
* **Der Polizist kann über Rot winken** (`rangfolge_der_zeichen`): Man muss aber nur folgen, wenn niemand gefährdet und nichts beschädigt wird.

## Auslegung

* **Quer gehaltener Arm:** Das Modell überträgt die Ausnahme des Abs 1 (nicht mehr anhalten können) nicht auf Abs 2 und 3, weil sie dort fehlt; Rechtsprechung dazu wurde nicht gefunden.
* **Andere Fahrtrichtungen:** Wo § 37 für eine Richtung nichts sagt, gibt `armzeichen` kein Ergebnis (`none`); `mussAnhalten` und `mussWartenBeimPosten` antworten dann mit `offen`.
* **Gesenkte Arme (Abs 6):** Gesperrt sind nur die Richtungen vor Brust und Rücken. Das Modell liest daraus, dass für die freien Richtungen die Regeln des Abs 5 weitergelten.
* **Gelbblinken:** Es regelt den Verkehr nicht im Sinn des § 36 Abs 4 (8 Ob 173/81).

## Zeitlicher Bereich

* **Zuflussregelung seit 1. Juli 2024** (§ 38 Abs 6a): `amTag` ist Eingabe von `gruenendeRichtig` und `gelbMitRotRichtig`. Ältere Fassungen rechnet das Modell sonst nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p36/abs2: Wie Verkehrsposten die Zeichen zu geben haben; Vorgabe an die Organe ohne eigene Folge für Straßenbenützer.
* @nicht-modelliert p36/abs3: Einstellung automatischer Ampeln; ebenso.
* @nicht-modelliert p39/abs1: Reihenfolge der Lichter an der Ampel; Beschreibung ohne eigene Folge.
* Gelbes Licht für die Straßenbahn (§ 53 Abs 1 Z 10a): in `StVO.Verkehrszeichen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 41 StVO | `gelb_oder_rot`, `vorrang_beim_posten`, `rad_bei_rot_beispiele`, `abbiegen_bei_gruen_beispiele`, `rangfolge_der_zeichen`

namespace AustrianLawLean.StVO.Lichtzeichen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Bedeutung der Lichter (§ 38) -/

/-- Was die Ampel zeigt. -/
inductive Licht where
  | rot
  | rotUndGelb
  | gelb
  | gelbBlinkend
  | gruen
  | gruenBlinkend
  deriving DecidableEq, Repr

/-- Was ein Zeichen bedeutet. -/
inductive Bedeutung where
  | halt
  | vorsicht
  | freieFahrt
  /-- Nur Armzeichen: Geschwindigkeit verringern (§ 37 Abs 7). -/
  | langsamer
  deriving DecidableEq, Repr

/-- § 38 Abs 1, 2a, 3, 4, 5 und 6: Bedeutung des Lichts. Leuchtende oder schwarz eingezeichnete Pfeile bedeuten dasselbe, aber nur für ihre Richtung (Abs 7,
    `lichtFuerRichtung`); Fußgänger-, Rad- und Busampeln ebenso (Abs 8).
    * @key p38/abs1/satz1
    * @key p38/abs2a
    * @key p38/abs3
    * @key p38/abs4/satz1
    * @key p38/abs5/satz1
    * @key p38/abs6/satz2
    * @key p38/abs8 -/
def Licht.bedeutung : Licht → Bedeutung
  | .rot | .rotUndGelb | .gelb => .halt
  | .gelbBlinkend => .vorsicht
  | .gruen | .gruenBlinkend => .freieFahrt

/-- § 38 Abs 7: Welches Licht gilt für die Richtung, in die jemand fahren will? Zeigt die Ampel für diese Richtung oder diesen Fahrstreifen ein eigenes Zeichen, dieses, sonst das
    allgemeine.
    * @key p38/abs7 -/
def lichtFuerRichtung (eigenesZeichen : Option Licht) (allgemein : Licht) : Licht := eigenesZeichen.getD allgemein

/-- § 38 Abs 1, 2, 4 und 5: Darf der Lenker eines Fahrzeugs in die Kreuzung einfahren? Bei Rot nie; bei Gelb nur, wenn ein sicheres Anhalten nicht mehr möglich ist (dann muss
    er weiterfahren); bei Grün, wenn die Verkehrslage es zulässt; bei Gelbblinken nach den allgemeinen Regeln, hier ebenso an die Verkehrslage geknüpft. Straßenbahn, Einsatzfahrzeug
    und Rad mit Zusatztafel haben eigene Regeln.
    * @key p38/abs2/satz2
    * @key p38/abs4/satz2
    * @key p38/abs5/satz2 -/
def darfEinfahren (l : Licht) (sicherAnhaltenMoeglich verkehrslageErlaubt : Wertung) : Wertung :=
  match l with
  | .rot | .rotUndGelb => nein
  | .gelb => nicht sicherAnhaltenMoeglich
  | .gelbBlinkend | .gruen | .gruenBlinkend => verkehrslageErlaubt

/-- § 38 Abs 2 Satz 1: Muss der Lenker, der beim Umschalten schon auf der Kreuzung ist, sie so rasch wie möglich verlassen? Das Gesetz ordnet es für Gelb an; für Rot leitet es der OGH
    ebenso ab (RS0075300 aus 2 Ob 5/75: Er darf weiterfahren, muss aber auf den Querverkehr achten).
    * @key p38/abs2/satz1 -/
def mussKreuzungRaeumen (l : Licht) (bereitsAufKreuzung : Bool) : Bool := bereitsAufKreuzung && l.bedeutung == .halt

/-- Befund: Bei Gelb muss anhalten, wer sicher anhalten kann; wer es nicht mehr kann, muss fahren. Bei Rot hilft das nicht. Bei Grünblinken darf man noch einfahren. -/
theorem gelb_oder_rot :
    darfEinfahren .gelb ja ja = nein ∧ darfEinfahren .gelb nein ja = ja ∧ darfEinfahren .gelb offen ja = offen ∧
    darfEinfahren .rot nein ja = nein ∧ darfEinfahren .rotUndGelb nein ja = nein ∧
    darfEinfahren .gruenBlinkend ja ja = ja ∧ darfEinfahren .gruen ja nein = nein ∧ darfEinfahren .gelbBlinkend ja ja = ja ∧
    Licht.bedeutung .gelbBlinkend = .vorsicht ∧ Licht.bedeutung .gruenBlinkend = .freieFahrt ∧ Licht.bedeutung .rotUndGelb = .halt ∧
    lichtFuerRichtung (some .rot) .gruen = .rot ∧ lichtFuerRichtung none .gruen = .gruen ∧ lichtFuerRichtung (some .gruen) .rot = .gruen ∧
    mussKreuzungRaeumen .gelb true = true ∧ mussKreuzungRaeumen .gelb false = false ∧ mussKreuzungRaeumen .gruen true = false := by
  decide

/-- Wo anzuhalten ist. -/
inductive Haltestelle where
  | haltelinie
  /-- Vor der ersten Querungshilfe: Schutzweg oder Radfahrerüberfahrt. -/
  | querungshilfe
  | kreuzung
  | lichtzeichen
  deriving DecidableEq, Repr

/-- § 38 Abs 1 lit a bis d: Wo muss der Lenker bei Gelb oder Rot anhalten?
    * @key p38/abs1/satz2
    * @key p38/abs1/lita
    * @key p38/abs1/litb
    * @key p38/abs1/litc
    * @key p38/abs1/litd -/
def anhaltestelle (haltelinie querungshilfe kreuzung : Bool) : Haltestelle :=
  if haltelinie then .haltelinie else if querungshilfe then .querungshilfe else if kreuzung then .kreuzung else .lichtzeichen

/-- Befund: Die Haltelinie geht vor; ohne sie zählt der Schutzweg, ohne ihn die Kreuzung, bei einer Ampel außerhalb der Kreuzung die Ampel selbst. -/
theorem anhaltestelle_beispiele :
    anhaltestelle true true true = .haltelinie ∧ anhaltestelle false true true = .querungshilfe ∧ anhaltestelle false false true = .kreuzung ∧
    anhaltestelle false false false = .lichtzeichen := by
  decide

/-! ## Abbiegen bei Grün oder Gelb (§ 38 Abs 2 und 4) -/

/-- Wohin der Lenker fahren will. -/
inductive Richtung where
  | geradeaus
  | rechts
  | links
  deriving DecidableEq, Repr

/-- Mit wem er zusammentrifft; alle mit Grün. -/
inductive Anderer where
  /-- Entgegenkommend und geradeaus fahrend. -/
  | entgegenGeradeaus
  /-- Entgegenkommend und nach rechts einbiegend. -/
  | entgegenRechts
  /-- Entgegenkommend und nach links einbiegend. -/
  | entgegenLinks
  /-- Fußgänger oder Radfahrer, die die Fahrbahn nach den für sie geltenden Regeln überqueren. -/
  | querenderFussgaengerOderRad
  /-- Benützer eines freigegebenen Fahrstreifens, etwa ein Radfahrer auf dem Radfahrstreifen daneben. -/
  | freigegebenerFahrstreifen
  /-- Fahrzeug von der Hauptfahrbahn, während der Lenker selbst aus einer Nebenfahrbahn kommt. -/
  | vonHauptfahrbahn
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Satz 3 und 4, Abs 4 Satz 3 bis 5: Muss der Lenker dem anderen den Vorrang lassen? Fußgänger, Radfahrer und Benützer freigegebener Fahrstreifen darf er beim Einbiegen
    weder gefährden noch behindern.
    * @key p38/abs2/satz3
    * @key p38/abs2/satz4
    * @key p38/abs4/satz3
    * @key p38/abs4/satz4
    * @key p38/abs4/satz5 -/
def mussWarten : Richtung → Anderer → Bool
  | _, .vonHauptfahrbahn => true
  | .links, .entgegenGeradeaus | .links, .entgegenRechts => true
  | .links, .querenderFussgaengerOderRad | .rechts, .querenderFussgaengerOderRad => true
  | .links, .freigegebenerFahrstreifen | .rechts, .freigegebenerFahrstreifen => true
  | _, _ => false

/-- Befund: Wer bei Grün abbiegt, muss Fußgänger und Radfahrer vorlassen; wer links abbiegt, auch den Gegenverkehr. Zwei Linksabbieger müssen nach § 38 nicht aufeinander warten. -/
theorem abbiegen_bei_gruen_beispiele :
    mussWarten .rechts .querenderFussgaengerOderRad = true ∧ mussWarten .rechts .freigegebenerFahrstreifen = true ∧ mussWarten .rechts .entgegenGeradeaus = false ∧
    mussWarten .links .entgegenGeradeaus = true ∧ mussWarten .links .entgegenRechts = true ∧ mussWarten .links .entgegenLinks = false ∧
    mussWarten .links .querenderFussgaengerOderRad = true ∧ mussWarten .links .freigegebenerFahrstreifen = true ∧
    mussWarten .geradeaus .entgegenRechts = false ∧ mussWarten .geradeaus .querenderFussgaengerOderRad = false ∧ mussWarten .geradeaus .vonHauptfahrbahn = true := by
  decide

/-! ## Rad bei Rot (§ 38 Abs 5a und 5b) -/

/-- Eine Stelle, an der ein Radfahrer bei Rot weiterfahren will. -/
structure RadBeiRot where
  /-- Eine Verordnung erlaubt es an dieser Kreuzung für diese Fahrtroute. -/
  verordnung : Bool
  /-- Neben dem Rotlicht hängt die Zusatztafel nach § 54 Abs 5 lit n. -/
  zusatztafel : Bool
  richtung : Richtung
  /-- Von rechts kann kein Fahrzeugverkehr kreuzen (T-Kreuzung). -/
  tKreuzung : Bool
  /-- Der Radfahrer hat vorher angehalten. -/
  angehalten : Bool
  /-- Eine Behinderung oder Gefährdung anderer ist zu erwarten. -/
  behinderungZuErwarten : Wertung
  deriving DecidableEq, Repr

/-- § 38 Abs 5a: Darf der Lenker eines Fahrrads trotz Rot fahren? Nur nach rechts oder, an einer T-Kreuzung, geradeaus.
    * @key p38/abs5a/satz1
    * @key p38/abs5a/z1
    * @key p38/abs5a/z2
    * @key p38/abs5a/z3
    * @key p38/abs5b/satz2
    * @key p38/abs5b/satz3 -/
def radDarfBeiRot (r : RadBeiRot) : Wertung :=
  und (ofBool (r.verordnung && r.zusatztafel && r.angehalten && (r.richtung == .rechts || (r.richtung == .geradeaus && r.tKreuzung)))) (nicht r.behinderungZuErwarten)

/-- § 38 Abs 5b Satz 1: Darf die Behörde eine solche Verordnung erlassen? Nur ohne Bedenken aus Gründen der Verkehrssicherheit, nach dem Stand der Technik.
    * @key p38/abs5b/satz1 -/
def radVerordnungZulaessig (bedenkenVerkehrssicherheit : Wertung) : Wertung := nicht bedenkenVerkehrssicherheit

/-- Rechts abbiegen mit Tafel, nach dem Anhalten, niemand im Weg. -/
def rechtsMitTafel : RadBeiRot :=
  { verordnung := true, zusatztafel := true, richtung := .rechts, tKreuzung := false, angehalten := true, behinderungZuErwarten := nein }

/-- Befund: Ohne Tafel darf das Rad bei Rot nicht rechts abbiegen. Mit Tafel darf es das nur nach dem Anhalten; links nie. -/
theorem rad_bei_rot_beispiele :
    radDarfBeiRot rechtsMitTafel = ja ∧ radDarfBeiRot { rechtsMitTafel with zusatztafel := false } = nein ∧
    radDarfBeiRot { rechtsMitTafel with verordnung := false } = nein ∧ radDarfBeiRot { rechtsMitTafel with angehalten := false } = nein ∧
    radDarfBeiRot { rechtsMitTafel with behinderungZuErwarten := ja } = nein ∧ radDarfBeiRot { rechtsMitTafel with behinderungZuErwarten := offen } = offen ∧
    radDarfBeiRot { rechtsMitTafel with richtung := .geradeaus } = nein ∧ radDarfBeiRot { rechtsMitTafel with richtung := .geradeaus, tKreuzung := true } = ja ∧
    radDarfBeiRot { rechtsMitTafel with richtung := .links, tKreuzung := true } = nein ∧
    radVerordnungZulaessig nein = ja ∧ radVerordnungZulaessig ja = nein ∧ darfEinfahren .rot nein ja = nein := by
  decide

/-! ## Ablauf der Phasen und besondere Lichtzeichen (§ 38 Abs 2b, 6, 6a, 9, 10) -/

/-- § 38 Abs 6a: Darf die Ampel von den üblichen Phasen abweichen? Nur bei einer Zuflussregelung, die mit Zusatztafel angekündigt ist, seit 1. Juli 2024.
    * @key p38/abs6a/satz1
    * @key p38/abs6a/satz2 -/
def zuflussregelungGilt (amTag : Datum) (zuflussregelung angekuendigt : Bool) : Bool := zuflussregelung && angekuendigt && (⟨2024, 7, 1⟩ : Datum).le amTag

/-- § 38 Abs 6 Satz 1 und Abs 6a: Endet Grün richtig? Mit viermaligem Blinken, je eine halbe Sekunde hell und dunkel; bei der Zuflussregelung ist das Blinken entbehrlich.
    * @key p38/abs6/satz1 -/
def gruenendeRichtig (zuflussregelungWirksam : Bool) (malGeblinkt hellMs dunkelMs : Nat) : Bool :=
  (malGeblinkt == 4 && hellMs == 500 && dunkelMs == 500) || (zuflussregelungWirksam && malGeblinkt == 0)

/-- § 38 Abs 2b und 6a: Dauert Gelb, das dem Rot folgt oder gemeinsam mit ihm leuchtet, richtig lang? Zwei Sekunden. Nur das Gelb, das bei einer Zuflussregelung
    gemeinsam mit Rot leuchtet (`gemeinsamMitRot`), darf auch eine Sekunde dauern; zulässig sind dort beide Werte, weil Abs 6a die Abweichung nur erlaubt.
    * @key p38/abs2b -/
def gelbMitRotRichtig (zuflussregelungWirksam gemeinsamMitRot : Bool) (sekunden : Nat) : Bool := sekunden == 2 || (zuflussregelungWirksam && gemeinsamMitRot && sekunden == 1)

/-- Befund: Grün blinkt viermal, Gelb mit Rot dauert zwei Sekunden. An angekündigten Zuflussampeln darf Gelb mit Rot seit Juli 2024 kürzer sein; Gelb, das dem Rot folgt, nicht. -/
theorem phasen_beispiele :
    gruenendeRichtig false 4 500 500 = true ∧ gruenendeRichtig false 3 500 500 = false ∧ gruenendeRichtig false 4 400 500 = false ∧ gruenendeRichtig false 4 500 400 = false ∧
    gruenendeRichtig false 0 0 0 = false ∧ gruenendeRichtig true 0 0 0 = true ∧ gruenendeRichtig true 4 500 500 = true ∧
    gelbMitRotRichtig false true 2 = true ∧ gelbMitRotRichtig false true 1 = false ∧ gelbMitRotRichtig true true 1 = true ∧ gelbMitRotRichtig true true 3 = false ∧
    gelbMitRotRichtig true true 2 = true ∧ gelbMitRotRichtig true false 1 = false ∧ gelbMitRotRichtig true false 2 = true ∧
    zuflussregelungGilt ⟨2024, 7, 1⟩ true true = true ∧ zuflussregelungGilt ⟨2024, 6, 30⟩ true true = false ∧ zuflussregelungGilt ⟨2026, 12, 26⟩ true false = false ∧
    zuflussregelungGilt ⟨2026, 12, 26⟩ false true = false := by
  decide

/-- Lichtzeichen über einem einzelnen Fahrstreifen. -/
inductive Fahrstreifenzeichen where
  /-- Rotes Licht am Grenzübergang oder an der Mautstelle (Abs 9). -/
  | grenzeOderMautRot
  /-- Grünes Licht dort. -/
  | grenzeOderMautGruen
  /-- Rote gekreuzte Schrägbalken (Abs 10). -/
  | rotesKreuz
  /-- Grüner Pfeil nach unten. -/
  | gruenerPfeil
  /-- Gelb blinkender Pfeil schräg nach unten. -/
  | gelberSchraegpfeil
  deriving DecidableEq, Repr

/-- Was für den Fahrstreifen gilt. -/
inductive Fahrstreifenregel where
  | gesperrt
  | gestattet
  /-- Dieser Fahrstreifen ist zur Abfertigung zu benützen. -/
  | zuBenuetzen
  /-- Ehestmöglich in der angezeigten Richtung verlassen. -/
  | verlassen
  deriving DecidableEq, Repr

/-- § 38 Abs 9 und 10: Bedeutung der Zeichen über dem Fahrstreifen.
    * @key p38/abs9
    * @key p38/abs10 -/
def Fahrstreifenzeichen.regel : Fahrstreifenzeichen → Fahrstreifenregel
  | .grenzeOderMautRot | .rotesKreuz => .gesperrt
  | .grenzeOderMautGruen => .zuBenuetzen
  | .gruenerPfeil => .gestattet
  | .gelberSchraegpfeil => .verlassen

/-- § 39 Abs 2 Satz 3 und 4: Hängt die Ampel in zulässiger Höhe (Zentimeter)? Am Rand 2 m bis 3,50 m, über der Fahrbahn ab 4,50 m; mehr als 5,50 m nur in Ausnahmefällen. Ein zusätzliches Signal (`zusaetzlich`) darf auch an anderer
    Stelle hängen; für dieses gelten die Maße hier nicht.
    * @key p39/abs2 -/
def hoeheZulaessig (zusaetzlich ueberDerFahrbahn ausnahmefall : Bool) (cm : Nat) : Bool :=
  if zusaetzlich then true else if ueberDerFahrbahn then decide (450 ≤ cm) && (decide (cm ≤ 550) || ausnahmefall) else decide (200 ≤ cm) && decide (cm ≤ 350)

/-- Befund: Das rote Kreuz sperrt den Fahrstreifen, der gelbe Pfeil verlangt, ihn zu verlassen. Am Rand gibt es für die Höhe keine Ausnahme nach oben, über der Fahrbahn schon. Für zusätzliche Signale gelten die Maße nicht. -/
theorem fahrstreifen_und_hoehe_beispiele :
    Fahrstreifenzeichen.regel .rotesKreuz = .gesperrt ∧ Fahrstreifenzeichen.regel .gelberSchraegpfeil = .verlassen ∧ Fahrstreifenzeichen.regel .gruenerPfeil = .gestattet ∧
    Fahrstreifenzeichen.regel .grenzeOderMautRot = .gesperrt ∧ Fahrstreifenzeichen.regel .grenzeOderMautGruen = .zuBenuetzen ∧
    hoeheZulaessig false false false 200 = true ∧ hoeheZulaessig false false false 199 = false ∧ hoeheZulaessig false false false 350 = true ∧ hoeheZulaessig false false true 351 = false ∧
    hoeheZulaessig false true false 450 = true ∧ hoeheZulaessig false true true 449 = false ∧ hoeheZulaessig false true false 550 = true ∧ hoeheZulaessig false true false 551 = false ∧
    hoeheZulaessig false true true 551 = true ∧ hoeheZulaessig true false false 100 = true := by
  decide

/-! ## Armzeichen (§ 37) und Signalscheiben (§ 40) -/

/-- Zeichen des Verkehrspostens auf der Fahrbahn. -/
inductive Armzeichen where
  /-- Ein Arm senkrecht nach oben (Abs 1). -/
  | armNachOben
  /-- Ein Arm quer zu einer Fahrtrichtung (Abs 2). -/
  | einArmQuer
  /-- Beide Arme quer zu beiden Fahrtrichtungen (Abs 3). -/
  | beideArmeQuer
  /-- Ein Arm oder beide parallel zu den Fahrtrichtungen (Abs 5). -/
  | armParallel
  /-- Arme nach einem Zeichen gemäß Abs 3 oder 5 wieder gesenkt (Abs 6). -/
  | gesenkt
  /-- Arm auf und ab bewegt (Abs 7). -/
  | aufUndAb
  deriving DecidableEq, Repr

/-- Woher der Lenker kommt. -/
inductive Anfahrt where
  /-- In der Richtung, auf die sich das Zeichen bezieht. -/
  | gemeinteRichtung
  /-- Senkrecht zu Brust oder Rücken des Postens. -/
  | brustOderRuecken
  /-- Aus einer Richtung, zu der das Gesetz bei diesem Zeichen nichts sagt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 37 Abs 1 bis 3 und 5 bis 7: Was bedeutet das Zeichen für den Lenker? `none`: Das Gesetz sagt für diese Richtung nichts. Sind die Arme parallel zur einen Fahrtrichtung, stehen sie quer
    zu der, die auf Brust und Rücken führt; dort gilt deshalb „Halt“ (Abs 3).
    * @key p37/abs1/satz1
    * @key p37/abs2/satz1
    * @key p37/abs2/satz3
    * @key p37/abs3/satz1
    * @key p37/abs5/satz1
    * @key p37/abs6
    * @key p37/abs7 -/
def armzeichen : Armzeichen → Anfahrt → Option Bedeutung
  | .armNachOben, _ => some .halt
  | .einArmQuer, .gemeinteRichtung | .einArmQuer, .brustOderRuecken => some .halt
  | .beideArmeQuer, .gemeinteRichtung | .beideArmeQuer, .brustOderRuecken => some .halt
  | .armParallel, .gemeinteRichtung => some .freieFahrt
  | .armParallel, .brustOderRuecken => some .halt
  | .gesenkt, .brustOderRuecken => some .halt
  | .aufUndAb, _ => some .langsamer
  | _, _ => none

/-- § 37 Abs 1 Satz 2 und 3, Abs 2 und 3: Muss der Lenker eines herannahenden Fahrzeugs anhalten? Gibt der Posten das Zeichen mit erhobenem Arm auf einer Kreuzung (`aufKreuzung`), nicht, wenn es nicht mehr möglich ist;
    dann muss er durchfahren. Außerhalb der Kreuzung und bei quer gehaltenen Armen kennt das Gesetz diese Ausnahme nicht. `offen`, wo § 37 für die Richtung nichts sagt.
    * @key p37/abs1/satz2
    * @key p37/abs1/satz3
    * @key p37/abs2/satz2
    * @key p37/abs3/satz2 -/
def mussAnhalten (z : Armzeichen) (a : Anfahrt) (aufKreuzung : Bool) (anhaltenMoeglich : Wertung) : Wertung :=
  match armzeichen z a with
  | some .halt => if z == .armNachOben && aufKreuzung then anhaltenMoeglich else ja
  | some _ => nein
  | none => offen

/-- § 37 Abs 1 Satz 4: Muss der Lenker die Kreuzung so rasch verlassen, wie es möglich und erlaubt ist? Ja, wenn er beim erhobenen Arm schon auf ihr ist. Bei den anderen Zeichen sagt § 37 dazu nichts (`offen`).
    * @key p37/abs1/satz4 -/
def kreuzungVerlassen (z : Armzeichen) (bereitsAufKreuzung : Bool) : Wertung :=
  if !bereitsAufKreuzung then nein else if z == .armNachOben then ja else offen

/-- § 37 Abs 1 Satz 5 und 6, Abs 5 Satz 2 bis 5: Muss der Lenker, der fahren darf, den anderen vorlassen? In der freien Richtung (Arme parallel oder danach gesenkt, Abs 6) gilt dieselbe Reihenfolge wie bei der grünen Ampel. Abweichung: Fußgänger,
    Radfahrer und Benützer der freigegebenen Fahrbahn dürfen beim Einbiegen nach Abs 5 „nicht behindert werden“; von Gefährdung spricht Abs 5 nicht eigens. Beim erhobenen Arm nennt Abs 1 nur Gegenverkehr und Hauptfahrbahn; für
    Fußgänger, Radfahrer und Fahrstreifen bleibt es `offen`, ebenso bei quer gehaltenen und bei auf und ab bewegten Armen. `nein` heißt nur, dass § 37 hier keinen Vorrang anordnet.
    * @key p37/abs1/satz5
    * @key p37/abs1/satz6
    * @key p37/abs5/satz2
    * @key p37/abs5/satz3
    * @key p37/abs5/satz4
    * @key p37/abs5/satz5 -/
def mussWartenBeimPosten (z : Armzeichen) (r : Richtung) (a : Anderer) : Wertung :=
  match z, a with
  | .armNachOben, .querenderFussgaengerOderRad | .armNachOben, .freigegebenerFahrstreifen => offen
  | .armNachOben, _ | .armParallel, _ | .gesenkt, _ => ofBool (mussWarten r a)
  | .einArmQuer, _ | .beideArmeQuer, _ | .aufUndAb, _ => offen

/-- Befund: Wer in der freien Richtung links abbiegt, muss den Gegenverkehr vorlassen, der geradeaus fährt oder nach rechts einbiegt, auch wenn der Posten die Arme schon gesenkt hat. Fußgänger und Radfahrer darf er nicht behindern. Beim
    erhobenen Arm sagt § 37 über sie nichts. -/
theorem vorrang_beim_posten :
    mussWartenBeimPosten .gesenkt .links .entgegenGeradeaus = ja ∧ mussWartenBeimPosten .gesenkt .links .entgegenRechts = ja ∧ mussWartenBeimPosten .gesenkt .rechts .querenderFussgaengerOderRad = ja ∧
    mussWartenBeimPosten .gesenkt .rechts .entgegenGeradeaus = nein ∧ mussWartenBeimPosten .armParallel .links .entgegenGeradeaus = ja ∧ mussWartenBeimPosten .armParallel .rechts .querenderFussgaengerOderRad = ja ∧
    mussWartenBeimPosten .armParallel .geradeaus .vonHauptfahrbahn = ja ∧ mussWartenBeimPosten .armNachOben .links .entgegenGeradeaus = ja ∧ mussWartenBeimPosten .armNachOben .rechts .querenderFussgaengerOderRad = offen ∧
    mussWartenBeimPosten .armNachOben .rechts .freigegebenerFahrstreifen = offen ∧ mussWartenBeimPosten .einArmQuer .links .entgegenGeradeaus = offen ∧
    mussWartenBeimPosten .beideArmeQuer .links .entgegenGeradeaus = offen ∧ mussWartenBeimPosten .aufUndAb .links .entgegenGeradeaus = offen := by
  decide

/-- § 37 Abs 4: Muss der Posten das Einbiegen nach rechts durch Hilfszeichen gestatten? Bei quer gehaltenen Armen, wenn die Verkehrslage es zulässt.
    * @key p37/abs4 -/
def rechtsGestatten (z : Armzeichen) (verkehrslageErlaubt : Wertung) : Wertung := und (ofBool (z == .einArmQuer || z == .beideArmeQuer)) verkehrslageErlaubt

/-- Farbe der Signalscheibe. -/
inductive Scheibe where
  | rot
  | gruen
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Bedeutung der roten und grünen Scheibe, etwa an der Baustelle: „Halt“ und „Freie Fahrt“. Verwendet werden darf sie, wenn die Regelung vorübergehend erforderlich ist
    (`voruebergehendErforderlich`).
    * @key p40/abs1 -/
def scheibe (voruebergehendErforderlich : Wertung) (s : Scheibe) : Wertung × Bedeutung :=
  (voruebergehendErforderlich, match s with | .rot => .halt | .gruen => .freieFahrt)

/-- § 40 Abs 2: Darf das Bauunternehmen den Verkehr mit Scheiben regeln? Nur im Auftrag der Behörde (`vonBehoerdeBeauftragt`), wenn nur ein Fahrstreifen befahrbar ist und keine erheblichen Bedenken bestehen.
    * @key p40/abs2 -/
def unternehmenDarfRegeln (nurEinFahrstreifen vonBehoerdeBeauftragt : Bool) (erheblicheBedenken : Wertung) : Wertung := und (ofBool (nurEinFahrstreifen && vonBehoerdeBeauftragt)) (nicht erheblicheBedenken)

/-- Befund: Beim erhobenen Arm auf der Kreuzung fährt durch, wer nicht mehr anhalten kann; beim quer gehaltenen Arm sagt das Gesetz das nicht. Sind die Arme ausgebreitet, haben die Seiten freie Fahrt, vor Brust und
    Rücken ist gesperrt, auch wenn der Posten die Arme wieder senkt. -/
theorem armzeichen_beispiele :
    armzeichen .armNachOben .andere = some .halt ∧ armzeichen .armParallel .gemeinteRichtung = some .freieFahrt ∧ armzeichen .armParallel .brustOderRuecken = some .halt ∧
    armzeichen .gesenkt .brustOderRuecken = some .halt ∧ armzeichen .gesenkt .gemeinteRichtung = none ∧ armzeichen .aufUndAb .andere = some .langsamer ∧
    armzeichen .einArmQuer .gemeinteRichtung = some .halt ∧ armzeichen .einArmQuer .brustOderRuecken = some .halt ∧ armzeichen .einArmQuer .andere = none ∧
    armzeichen .beideArmeQuer .gemeinteRichtung = some .halt ∧ armzeichen .beideArmeQuer .brustOderRuecken = some .halt ∧ armzeichen .beideArmeQuer .andere = none ∧
    armzeichen .armParallel .andere = none ∧
    mussAnhalten .armNachOben .gemeinteRichtung true nein = nein ∧ mussAnhalten .armNachOben .gemeinteRichtung true ja = ja ∧ mussAnhalten .armNachOben .gemeinteRichtung false nein = ja ∧
    mussAnhalten .einArmQuer .gemeinteRichtung true nein = ja ∧ mussAnhalten .beideArmeQuer .gemeinteRichtung true nein = ja ∧ mussAnhalten .armParallel .gemeinteRichtung true ja = nein ∧
    mussAnhalten .einArmQuer .andere true ja = offen ∧ mussAnhalten .gesenkt .gemeinteRichtung true ja = offen ∧ mussAnhalten .aufUndAb .gemeinteRichtung true ja = nein ∧
    kreuzungVerlassen .armNachOben true = ja ∧ kreuzungVerlassen .armNachOben false = nein ∧ kreuzungVerlassen .einArmQuer true = offen ∧
    rechtsGestatten .einArmQuer ja = ja ∧ rechtsGestatten .beideArmeQuer ja = ja ∧ rechtsGestatten .einArmQuer nein = nein ∧ rechtsGestatten .armNachOben ja = nein ∧
    scheibe ja .rot = (ja, .halt) ∧ scheibe ja .gruen = (ja, .freieFahrt) ∧
    unternehmenDarfRegeln true true nein = ja ∧ unternehmenDarfRegeln true false nein = nein ∧ unternehmenDarfRegeln false true nein = nein ∧ unternehmenDarfRegeln true true ja = nein := by
  decide

/-! ## Rangfolge und Hilfszeichen (§ 36 Abs 1 und 4, § 41) -/

/-- § 36 Abs 1: Darf die Behörde an der Stelle eine Regelung durch Lichtzeichen anordnen? Sieht man sie von einer Haupt- oder Nebenbahn aus, nur nach der Feststellung der Eisenbahnbehörde, dass keine
    Bedenken bestehen. Ob der Verkehr eine Regelung erfordert, ist Eingabe.
    * @key p36/abs1 -/
def lichtregelungZulaessig (erforderlich : Wertung) (vonBahnSichtbar eisenbahnbehoerdeOhneBedenken : Bool) : Wertung :=
  und erforderlich (ofBool (!vonBahnSichtbar || eisenbahnbehoerdeOhneBedenken))

/-- § 41 Abs 1 und 2: Darf das Organ ein Hilfszeichen geben, das von Ampel oder Armzeichen abweicht? Organe der Straßenaufsicht; am Grenzübergang auch die Organe der Grenzabfertigung.
    * @key p41/abs1/satz1
    * @key p41/abs1/satz2
    * @key p41/abs2/satz1
    * @key p41/abs2/lita
    * @key p41/abs2/litb -/
def hilfszeichenErlaubt (strassenaufsicht grenzorganAmGrenzuebergang verkehrGeregelt : Bool) (erforderlich gefahrlosBefolgbar : Wertung) : Wertung :=
  und (ofBool ((strassenaufsicht || grenzorganAmGrenzuebergang) && verkehrGeregelt)) (und erforderlich gefahrlosBefolgbar)

/-- Welches Zeichen gilt. -/
inductive Massgeblich where
  | hilfszeichen
  /-- Armzeichen oder Ampel. -/
  | armOderLicht
  | verkehrszeichen
  deriving DecidableEq, Repr

/-- § 36 Abs 4 und § 41 Abs 3: Welchem Zeichen muss der Straßenbenützer folgen, wenn sie einander widersprechen? Dem Hilfszeichen, wenn es ihm gegeben wird und gefahrlos befolgt werden kann (`none`, wenn
    offen ist, ob es das ist); sonst Armzeichen oder Ampel, wenn sie den Verkehr regeln (nicht bei Gelbblinken); sonst Verkehrszeichen und Bodenmarkierungen.
    * @key p36/abs4
    * @key p41/abs3 -/
def massgeblich (hilfszeichenGegeben : Bool) (gefahrlosBefolgbar : Wertung) (armOderLichtRegelt : Bool) : Option Massgeblich :=
  let sonst := if armOderLichtRegelt then Massgeblich.armOderLicht else .verkehrszeichen
  if hilfszeichenGegeben then
    match gefahrlosBefolgbar with
    | ja => some .hilfszeichen
    | nein => some sonst
    | offen => none
  else some sonst

/-- § 38 Abs 3: Regelt dieses Licht den Verkehr? Gelbblinken nicht. -/
def Licht.regelt (l : Licht) : Bool := l != .gelbBlinkend

/-- Befund: Winkt der Polizist bei Rot, gilt sein Zeichen, aber nur, wenn man ohne Gefahr folgen kann. Blinkt die Ampel gelb, gelten die Verkehrszeichen. -/
theorem rangfolge_der_zeichen :
    massgeblich true ja (Licht.regelt .rot) = some .hilfszeichen ∧ massgeblich true nein (Licht.regelt .rot) = some .armOderLicht ∧
    massgeblich true offen (Licht.regelt .rot) = none ∧ massgeblich false ja (Licht.regelt .gruen) = some .armOderLicht ∧
    massgeblich false ja (Licht.regelt .gelbBlinkend) = some .verkehrszeichen ∧
    hilfszeichenErlaubt true false true ja ja = ja ∧ hilfszeichenErlaubt false true true ja ja = ja ∧ hilfszeichenErlaubt false false true ja ja = nein ∧
    hilfszeichenErlaubt true false false ja ja = nein ∧ hilfszeichenErlaubt true false true nein ja = nein ∧ hilfszeichenErlaubt true false true ja nein = nein ∧
    lichtregelungZulaessig ja false false = ja ∧ lichtregelungZulaessig ja true false = nein ∧ lichtregelungZulaessig ja true true = ja ∧ lichtregelungZulaessig nein true true = nein := by
  decide

end AustrianLawLean.StVO.Lichtzeichen
