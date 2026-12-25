import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: verpflichtendes Kinderbetreuungsjahr (§§ 10, 36 bis 38)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, Fassung ab 14. 9. 2026 (LGBl. Nr. 95/2019, zuletzt geändert durch
LGBl. Nr. 83/2026), abgerufen am 25. 12. 2026, CC BY 4.0. Gekürzte Stellen sind mit „[…]“ markiert.

§ 10, Dokumentnummer LST40036574: „Das Betriebsjahr beginnt am zweiten Montag im September und endet am Sonntag vor dem
zweiten Montag im September des Folgejahres.“

§ 36 Abs 1, Dokumentnummer LST40036585: „Die Eltern (Erziehungsberechtigten) sind verpflichtet, dafür Sorge zu tragen, dass
ihr Kind, das seinen Hauptwohnsitz in der Steiermark hat und das zwischen dem 1. September des Vorjahres und dem 31. August
des laufenden Kalenderjahres das 5. Lebensjahr vollendet, im darauffolgenden Kinderbetreuungsjahr eine der institutionellen
Kinderbildungs- und -betreuungseinrichtungen gemäß Abs. 2 besucht.“

§ 36 Abs 3, Dokumentnummer LST40036585: „[…] Sie sind verpflichtet, bis spätestens 15. März vor Beginn der
Besuchspflicht 1. der Hauptwohnsitzgemeinde des Kindes bekanntzugeben, welche Kinderbildungs- und -betreuungseinrichtung
das Kind besuchen wird, oder 2. bei der Hauptwohnsitzgemeinde einen Antrag auf Zuweisung eines Platzes zu stellen.“

§ 37 Abs 1 Z 1, Dokumentnummer LST40036586: „Ausgenommen von der Verpflichtung zum Besuch einer institutionellen
Kinderbildungs- und -betreuungseinrichtung sind: 1. Kinder, die die Volksschule nach § 7 Schulpflichtgesetz 1985, BGBl.
Nr. 76/1985, vorzeitig besuchen; […]“

§ 37 Abs 3, Dokumentnummer LST40036586: „Um eine Ausnahme gemäß Abs. 1 Z 2 bis 4 in Anspruch zu nehmen, haben die Eltern
(Erziehungsberechtigten) einen Antrag an die für den Hauptwohnsitz des Kindes zuständige Bezirksverwaltungsbehörde zu stellen.
[…] Der Antrag ist bis spätestens 31. Dezember vor Beginn des verpflichtenden Kinderbetreuungsjahres bei der
Hauptwohnsitzgemeinde des Kindes einzubringen […].“

§ 38 Abs 1, Dokumentnummer LST40025115: „Die gemäß § 36 verpflichteten Eltern (Erziehungsberechtigten) haben dafür Sorge zu
tragen, dass ihr Kind die Einrichtung an fünf Tagen pro Woche für insgesamt 20 Stunden besucht.“

## Geltungsbeginn

* § 36 Abs 3 und § 37 Abs 2 lauten seit 14. 9. 2026 „bis spätestens 15. März“. Vorher hieß es „bis spätestens 30. April“
  (§ 36 Abs 3 in LST40025113, gültig vom 14. 9. 2020 bis 13. 9. 2026; § 37 Abs 2 in LST40025114, Fassung vor 14. 9. 2026).
  Das Modell nennt die Frist nach dem Beginnjahr: für Betriebsjahre ab 2027 gilt der 15. März, für 2026 und früher der
  30. April (`bekanntgabeFrist`). Ob die Änderung auch für Betriebsjahre galt, die vor dem 14. 9. 2026 begonnen haben,
  sagt der Änderungsbefehl nicht; Übergangsbestimmungen zu diesem Punkt sind in § 68c und § 69a Abs 11 nicht zu finden
  (§ 68c betrifft Betriebe).
* § 10 Abs 1 (Ganzjahresbetrieb) ist in der Fassung vom 13. 9. 2026 (LST40025087) mit dem Beginn am zweiten Montag im
  September gleich; geändert hat die Novelle vor allem die Jahresbetriebe, die nach der Novelle nicht mehr genannt sind.
* Modelliert ist die Fassung ab 14. 9. 2026, für Besuchspflichten, die in einem Betriebsjahr ab 2026 beginnen. Frühere
  Fassungen sind außer § 36 Abs 3 und § 37 Abs 2 nicht verglichen.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (RIS, Gate): Norm „Kinderbildungs- und -betreuungsgesetz“, Justiz 0, Vwgh 0, Lvwg 2 Treffer,
beide zum OÖ KBBG (siehe `SbgKBBG/Besuchspflicht.lean`, Rubrik Rechtsprechung). Zu §§ 36 bis 38 keine Entscheidung im
RIS gefunden. Vfgh nicht abgefragt.

## Lesart

* **Das Kinderbetreuungsjahr nach dem Fenster.** § 36 Abs 1 nennt das Fenster „zwischen dem 1. September des Vorjahres und dem 31. August des
  laufenden Kalenderjahres“ und das „im darauffolgenden Kinderbetreuungsjahr“. Das Modell liest das laufende Kalenderjahr als das
  Jahr, in dem das Fenster endet; die Pflicht beginnt dann mit dem Betriebsjahr im September dieses Jahres (`fensterJahr`).
  Der Sinn ist der Besuch in dem Jahr, das der Schulpflicht vorangeht. Die Gegenlesart (Beginn ein Jahr später) würde Kinder in die
  Schulzeit verlegen; das Modell folgt ihr nicht.
* **Vollendung am Vortag des Geburtstags** wie in `Grundlagen/Lebensalter.lean` (VwGH 95/08/0240): Das fünfte Lebensjahr ist mit
  Ablauf des Vortags des fünften Geburtstags vollendet, das Fenster richtet sich nach diesem Tag. Die Lesart ist dieselbe
  wie in `SbgKBBG/Besuchspflicht.lean`, Abs 1; § 22 Salzburg hat dort die Grenze „bis zum 31. August“ ausdrücklich.
* **Umfang.** „an fünf Tagen pro Woche für insgesamt 20 Stunden“: fünf Tage und 20 Stunden erfüllen ihn. Weniger Tage
  oder Stunden erfüllen ihn nicht. Sechs Tage oder mehr als 20 Stunden: `offen` (Lesart, ob „fünf Tage“ und „20 Stunden“
  genau gemeint sind).
* **Frist „bis spätestens 15. März“** wird als Datum ohne Verschiebung gerechnet (offen, ob § 33 AVG oder § 903 ABGB
  gilt; das Modell verschiebt nicht).

## Befunde

* **Am 1. September geborene Kinder beginnen im Jahr 2025.** Die Vollendung am 31. August 2025 liegt im Fenster 2025
  (`fensterJahr`); ein am 2. September 2020 geborenes Kind vollendet erst am 1. 9. 2025 und beginnt 2026. Die Grenze entspricht
  Grenze des Salzburger Abs 1 (`SbgKBBG.Besuchspflicht.beginnNachAbs1`); anders als dort gibt es in der Steiermark keinen
  Wortlaut, der daneben eine zweite Jahreszahl nennt.
* **Zwei Fristen, zwei Fassungen.** Die Bekanntgabefrist der Steiermark ist seit 14. 9. 2026 der 15. März, vorher der
  30. April (`bekanntgabeFrist`). Für das Betriebsjahr 2026 gilt nach dem Modell der 30. April 2026.
* **Die Ausnahme nach § 37 Abs 1 Z 2 bis 6 nimmt das Kind nur mit Bescheid aus** (Abs 3 bis 5); ohne Bescheid bleibt
  die Pflicht. Das Modell führt die Bewilligung als Tatsache (`ausnahmeBewilligt`).

## Nicht modelliert

* § 36 Abs 2 (anerkannte Einrichtungen, Praxiskindergärten), Abs 3 Satz 3 (spätere Antragstellung), § 37 Abs 1 Z 2 bis 6 im
  Einzelnen (Behinderung, Entfernung, Tageseltern mit 20 Wochenstunden, häusliche Erziehung und Sprachförderbedarf).
* § 37 Abs 2 (Anzeige bei vorzeitigem Schulbesuch): die Anzeige ist Pflicht ohne genannte Folge; das Modell macht sie nicht
  zur Voraussetzung (Ordnungsvorschrift).
* § 38 Abs 2 (Fernbleiben, Urlaub bis fünf Wochen, ärztliche Bestätigung) und § 10 Abs 2 (Jahresbetrieb, nicht mehr im Gesetz).
* Schulfreie Tage und Ferien nach § 36 Abs 1 Satz 2 (Schulzeit-Ausführungsgesetz): nicht gezählt.
* Kosten, Förderung, Folgen eines Verstoßes und Übergangsbestimmungen außer § 68c und § 69a (nur gelesen, nicht angewendet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 36 bis 38 StKBBG 2019 (Steiermark): Kinderbetreuungsjahr nach dem Fenster 1. 9. bis 31. 8., Umfang fünf Tage mit 20 Stunden, Fristen 15. März (seit 14. 9. 2026) und 31. Dezember | `fensterJahr`, `pflicht`, `umfang`, `bekanntgabeFrist`, `betriebsjahrBeginn`

namespace AustrianLawLean.StmkKBBG.Besuchspflicht

open AustrianLawLean.Grundlagen

/-- Die Tatsachen, aus denen § 36 Abs 1 und § 37 die Pflicht ableiten. Jedes Feld ist Pflicht; es gibt bewusst keine
Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz in der Steiermark (§ 36 Abs 1). -/
  hauptwohnsitzSteiermark : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Vorzeitiger Besuch der Volksschule (§ 37 Abs 1 Z 1; befreit ohne Bescheid). -/
  vorzeitigVolksschule : Bool
  /-- Eine Ausnahme nach § 37 Abs 1 Z 2 bis 6 ist durch Bescheid bewilligt (Abs 3 bis 5). -/
  ausnahmeBewilligt : Bool

/-- Ergebnis der Frage, ob und in welchem Kinderbetreuungsjahr die Pflicht beginnt. -/
inductive Pflicht where
  /-- Keine Pflicht: Hauptwohnsitz fehlt, Ausnahme nach § 37 Abs 1 Z 1 oder bewilligte Ausnahme (feststehend). -/
  | nichtPflichtig
  /-- Die Pflicht beginnt im Betriebsjahr, das im September des Jahres `j` beginnt (Lesart im Kopf). -/
  | beginntIn (j : Nat)
  /-- Für den Stichtag gilt eine Fassung, die dieses Modell nicht erfasst (vor `fassungAb`). -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 36 Abs 1 („zwischen dem 1. September des Vorjahres und dem 31. August des laufenden Kalenderjahres“): das Jahr `j`,
dessen Fenster `[1. 9. (j-1); 31. 8. j]` den Tag enthält, mit dem das fünfte Lebensjahr vollendet ist (Ablauf des Vortags
des fünften Geburtstags, wie in `Grundlagen/Lebensalter.lean`). Liegt dieser Tag bis einschließlich 31. August, ist das
Fenster sein Jahr, sonst das folgende Jahr. -/
def fensterJahr (geburt : Datum) : Nat :=
  let letzter := Datum.vortag (Datum.geburtstag geburt 5)
  if Datum.le letzter ⟨letzter.jahr, 8, 31⟩ then letzter.jahr else letzter.jahr + 1

/-- Die Pflicht nach § 36 Abs 1 und § 37 (Lesart im Kopf). -/
def pflicht (k : Kind) : Pflicht :=
  if !k.hauptwohnsitzSteiermark || k.vorzeitigVolksschule || k.ausnahmeBewilligt then .nichtPflichtig
  else .beginntIn (fensterJahr k.geburt)

/-- Erste Fassung, die dieses Modell erfasst: § 36 Abs 1 in der Fassung vom 14. 9. 2020 (LST40025113, gleicher Wortlaut wie
heute). Für einen Stichtag davor gibt es keine Aussage des Modells. -/
def fassungAb : Datum := ⟨2020, 9, 14⟩

/-- Die Pflicht am Stichtag `stichtag` (der Tag, an dem die Frage beantwortet wird): vor `fassungAb` `nichtModelliert`,
sonst `pflicht`. -/
def pflichtZum (stichtag : Datum) (k : Kind) : Pflicht :=
  if Datum.lt stichtag fassungAb then .nichtModelliert else pflicht k

/-- § 10 Satz 1: der zweite Montag im September des Jahres `j`. Der erste Montag ist `1 + (7 - Wochentag) mod 7` (Montag = 0). -/
def betriebsjahrBeginn (j : Nat) : Datum :=
  let erster := 1 + (7 - Datum.wochentag ⟨j, 9, 1⟩) % 7
  ⟨j, 9, erster + 7⟩

/-- Ergebnis für den Umfang nach § 38 Abs 1 (fünf Tage, insgesamt 20 Stunden). -/
inductive Umfang where
  | erfuellt
  | nichtErfuellt
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 1: `tage` Tage mit insgesamt `stunden` Stunden in der Woche. Weniger als fünf Tage oder weniger als 20
Stunden erfüllen den Umfang nicht; genau fünf Tage mit 20 Stunden erfüllen ihn; alles andere ist `offen` (Lesart im Kopf). -/
def umfang (tage stunden : Nat) : Umfang :=
  if tage < 5 ∨ stunden < 20 then .nichtErfuellt
  else if tage = 5 ∧ stunden = 20 then .erfuellt
  else .offen

/-- § 36 Abs 3 und § 37 Abs 2 in der Fassung ab 14. 9. 2026 (15. März); für Betriebsjahre bis 2026 die frühere Fassung
(30. April). Nur für das Betriebsjahr `j`: Frist vor Beginn des Betriebsjahres (Kopf, Geltungsbeginn). -/
def bekanntgabeFrist (j : Nat) : Datum :=
  if j ≤ 2026 then ⟨j, 4, 30⟩ else ⟨j, 3, 15⟩

/-- § 37 Abs 3 bis 5: Antrag „bis spätestens 31. Dezember vor Beginn des verpflichtenden Kinderbetreuungsjahres“. -/
def antragsfrist (j : Nat) : Datum :=
  ⟨j - 1, 12, 31⟩

/-! ## Muster -/

/-- Muster: am 1. September 2020 geboren, Hauptwohnsitz in der Steiermark, keine Ausnahme. Ein Muster, keine Feststellung
über ein reales Kind. -/
def musterKind : Kind :=
  ⟨true, ⟨2020, 9, 1⟩, false, false⟩

/-! ## Grenzen und Beispiele (Stichproben, keine allgemeinen Beweise) -/

/-- Die Grenze am 1. September: der 31. 8. 2020 und der 1. 9. 2020 gehören zum Fenster 2025 (Vollendung mit Ablauf des 30. bzw.
31. 8. 2025), der 2. 9. 2020 erst zum Fenster 2026. -/
theorem grenze_31_august :
    fensterJahr ⟨2020, 8, 31⟩ = 2025 ∧ fensterJahr ⟨2020, 9, 1⟩ = 2025 ∧ fensterJahr ⟨2020, 9, 2⟩ = 2026 := by
  decide

/-- Der zweite Montag im September: 2025 der 8. September, 2026 der 14. September (die Novelle trat am 14. 9. 2026 in Kraft). -/
theorem betriebsjahr_beginn :
    betriebsjahrBeginn 2025 = ⟨2025, 9, 8⟩ ∧ betriebsjahrBeginn 2026 = ⟨2026, 9, 14⟩ := by
  decide

/-- Das Muster (Geburt 1. 9. 2020) ist ab dem Betriebsjahr 2025 pflichtig, mit einer Ausnahme nach § 37 Abs 1 Z 1 oder bewilligt nach Abs 3 bis 5
nicht. -/
theorem muster_pflichtig :
    pflicht musterKind = .beginntIn 2025 ∧
    pflicht { musterKind with vorzeitigVolksschule := true } = .nichtPflichtig ∧
    pflicht { musterKind with ausnahmeBewilligt := true } = .nichtPflichtig := by
  decide

/-- Umfang: fünf Tage mit 20 Stunden erfüllen ihn; vier Tage oder 19 Stunden nicht; sechs Tage ist `offen`. -/
theorem umfang_grenzen :
    umfang 5 20 = .erfuellt ∧ umfang 4 20 = .nichtErfuellt ∧ umfang 5 19 = .nichtErfuellt ∧ umfang 6 20 = .offen := by
  decide

/-- Bekanntgabefrist: 2026 gilt noch der 30. April, ab Betriebsjahr 2027 der 15. März. -/
theorem frist_wechsel :
    bekanntgabeFrist 2026 = ⟨2026, 4, 30⟩ ∧ bekanntgabeFrist 2027 = ⟨2027, 3, 15⟩ := by
  decide

/-- Antragsfrist für das Betriebsjahr 2027: 31. Dezember 2026. -/
theorem antragsfrist_beispiel : antragsfrist 2027 = ⟨2026, 12, 31⟩ := by
  decide

/-! ## Sätze -/

/-- Eine Ausnahme nach § 37 Abs 1 Z 1 oder eine bewilligte Ausnahme nach Abs 3 bis 5 nimmt das Kind aus der Pflicht, unabhängig
von Geburtstag und Hauptwohnsitz (ausgewiesen: folgt aus der Definition von `pflicht`). -/
theorem ausnahme_nichtPflichtig (k : Kind) (h : k.vorzeitigVolksschule = true ∨ k.ausnahmeBewilligt = true) :
    pflicht k = .nichtPflichtig := by
  unfold pflicht
  rcases h with h | h <;> simp [h]

end AustrianLawLean.StmkKBBG.Besuchspflicht
