import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Familienhärteausgleich (§§ 38a, 38b FLAG 1967)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10008220. § 38a (`NOR40231913`), § 38b (`NOR12095431`).

Zitate:
* **§ 38a Abs 1:** „Der Bundesminister für Umwelt, Jugend und Familie kann Familien sowie werdenden Müttern, die durch ein
  besonderes Ereignis unverschuldet in Not geraten sind, finanzielle Zuwendungen zur Milderung oder Beseitigung der
  Notsituation gewähren.“
* **§ 38a Abs 2 Satz 1 und 3:** „Als Familien sind Eltern (Großeltern, Adoptiveltern, Pflegeeltern) oder Elternteile mit
  Kindern zu verstehen, für die ihnen Familienbeihilfe gewährt wird.“ „Zuwendungen können auch Kindern gewährt werden, die für
  sich selbst Anspruch auf Familienbeihilfe haben.“
* **§ 38a Abs 3:** „Empfänger von Zuwendungen können nur österreichische Staatsbürger, Personen mit Staatsangehörigkeit zu
  einem EU-Mitgliedsland, Staatenlose mit ausschließlichem Wohnsitz im Bundesgebiet, Flüchtlinge gemäß Asylgesetz 2005 in der
  geltenden Fassung, die voraussichtlich dauerhaft im Bundesgebiet bleiben werden, sowie Drittstaatsangehörige sein.“
* **§ 38a Abs 4:** „Auf die Gewährung von Zuwendungen besteht kein Rechtsanspruch.“
* **§ 38a Abs 9 (Teil):** „Mit diesen Mitteln sollen Eltern, die mit Stichtag 28. Februar arbeitslos gemäß § 12 AlVG waren und
  Arbeitslosengeld oder Notstandshilfe bezogen haben, für ihre Kinder eine finanzielle Unterstützung zur Bewältigung von
  Mehraufwendungen aufgrund der Pandemiefolgen erhalten können. Anspruchsberechtigt sind Eltern mit Hauptwohnsitz in
  Österreich, wenn zumindest für ein Kind im Haushalt Familienbeihilfe bezogen wird. Ausgenommen sind Eltern, die Sozialhilfe
  oder Mindestsicherung beziehen. Als Zuwendung werden gewährt: 50 Euro pro Kind und Monat für maximal drei Monate.“
* **§ 38a Abs 14:** „Zuwendungen gemäß Abs. 9 und 11 können nicht an Personen gewährt werden, die eine Zuwendung aus dem Fonds
  gemäß Abs. 5 erhalten haben.“
* **§ 38b lit a (Teil):** „hiebei soll die Laufzeit zehn Jahre und die tilgungsfreie Zeit drei Jahre nicht überschreiten. Die
  Höhe der Zinsen soll höchstens 4 vH betragen“
* **§ 38b lit b (Teil):** „hiebei soll der Zinsen- und Annuitätenzuschuß 50 vH des Bruttozinssatzes bzw. der Annuitäten nicht
  übersteigen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 38a Abs 3 und 5 bis 8 (BGBl. I Nr. 23/2020) und Abs 9 bis 14 (BGBl. I Nr. 28/2020) gelten seit dem Tag nach ihrer
Kundmachung (§ 55 Abs 44 und 46); der Stichtag „28. Februar“ in Abs 9 meint nach dem Zusammenhang das Jahr 2020 (**Lesart**,
der Wortlaut nennt kein Jahr). Die COVID-Zuwendung nach Abs 9 ist eine abgeschlossene Maßnahme. Abs 1 bis 4 beschreiben die
geltende Fassung (`NOR40231913`, laut RIS in Kraft seit 1. April 2021; `pruefen` gibt davor `none`); frühere Fassungen des
Abs 3 sind nicht gelesen.

## Rechtsprechung

Abfrage: `ris.py judikatur "FamLAG 1967 §38a" --gericht Vwgh`: 0 Treffer.

## Befunde

* **Nie ein Anspruch (§ 38a Abs 4):** Auch wenn alle Voraussetzungen vorliegen, „kann“ der Bundesminister gewähren; das
  Ergebnis hat deshalb keinen Ausgang „Anspruch“.
* **Die Einschränkung beim Flüchtling steht neben den Drittstaatsangehörigen:** Ein Flüchtling mit Staatsangehörigkeit
  außerhalb der EU ohne Dauerbleibeaussicht fällt nach dem Wortsinn unter „Drittstaatsangehörige“, nach der Flüchtlingsklausel
  nicht; das Modell gibt `offen`.
* **§ 38b ist eine Sollgrenze:** Ein Darlehen über zehn Jahre hinaus ist damit nicht unzulässig; das Modell meldet nur die
  Abweichung.

## Nicht modelliert

* § 38a Abs 5 bis 8, 10 bis 13 (Mittel, Richtlinien, Länder), § 38a Abs 2 Satz 2 (gemeinsame Gewährung), § 38c (Richtlinien).
* Die Richtlinien nach § 38c und Abs 6 (nähere Voraussetzungen, Höhe); sie sind Verwaltungsverordnungen.

* @nicht-modelliert 10008220/p38a/abs5: Bereitstellung der Mittel; eine abgeschlossene COVID-19-Maßnahme ohne Voraussetzung je Familie.
* @nicht-modelliert 10008220/p38a/abs6: Ermächtigung zur Richtlinie (Antragstellung bis 30. Juni 2021 abgelaufen).
* @nicht-modelliert 10008220/p38a/abs7: Erweiterung auf subsidiär Schutzberechtigte für die abgelaufene COVID-19-Zuwendung nach der Richtlinie.
* @nicht-modelliert 10008220/p38a/abs8: Betrauung der Länder.
* @nicht-modelliert 10008220/p38a/abs10: Ermächtigung zur Richtlinie.
* @nicht-modelliert 10008220/p38a/abs11: Verwendung der Restmittel für Bezieher von Sozialhilfe; ohne Höhe.
* @nicht-modelliert 10008220/p38a/abs12: Ermächtigung zur Richtlinie.
* @nicht-modelliert 10008220/p38a/abs13: Betrauung der Länder, Nichtanrechnung auf andere Leistungen.
* @nicht-modelliert 10008220/p38b/litc: Sonstige Geldzuwendungen ohne Grenze.
* @nicht-modelliert 10008220/p38b/t1: Einleitung zur Aufzählung der Zuwendungsarten.
* @nicht-modelliert 10008220/p38a/abs2/satz2: Die Zuwendung kann beiden Elternteilen gemeinsam gewährt werden: Befugnis ohne Voraussetzung über den gemeinsamen Haushalt hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38a, 38b FLAG 1967 | `covid_hoechstens_150_je_kind`

namespace AustrianLawLean.FLAG.Haerteausgleich

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Staatsangehörigkeit und der Status nach § 38a Abs 3. -/
inductive Staat where
  | oesterreich
  | euMitglied
  /-- Staatsangehörigkeit eines Staates außerhalb der EU (auch als Flüchtling). -/
  | drittstaat (fluechtling dauerhaft : Bool)
  /-- Staatenlos. -/
  | staatenlos (nurWohnsitzImInland fluechtling dauerhaft : Bool)
  deriving DecidableEq, Repr

/-- § 38a Abs 3: Kann jemand Empfänger sein? Für Flüchtlinge mit Staatsangehörigkeit außerhalb der EU, die nicht voraussichtlich
    dauerhaft bleiben, ist es offen: Die Flüchtlingsklausel schließt sie nicht ein, „Drittstaatsangehörige“ nach dem Wortsinn
    schon.

    @key 10008220/p38a/abs3 -/
def empfaengerKreis : Staat → Wertung
  | .oesterreich => .ja
  | .euMitglied => .ja
  | .drittstaat fluechtling dauerhaft => if fluechtling && !dauerhaft then .offen else .ja
  | .staatenlos nurInland fluechtling dauerhaft => if nurInland || (fluechtling && dauerhaft) then .ja else .nein

/-- Die Familie nach § 38a Abs 2 oder die werdende Mutter nach Abs 1. -/
inductive Gruppe where
  /-- Eltern (Großeltern, Adoptiv- oder Pflegeeltern) oder ein Elternteil mit Kind, für das ihnen Familienbeihilfe gewährt wird. -/
  | familie
  | werdendeMutter
  /-- Kind mit eigenem Anspruch auf Familienbeihilfe. -/
  | kindMitEigenemAnspruch
  | andere
  deriving DecidableEq, Repr

/-- Eingaben zum Härtefall. Die Wertungen haben keine Voreinstellung außer `offen`. -/
structure Fall where
  gruppe : Gruppe
  staat : Staat
  /-- Ein besonderes Ereignis hat die Not verursacht. -/
  besonderesEreignis : Wertung := .offen
  unverschuldet : Wertung := .offen
  inNot : Wertung := .offen

/-- Ergebnis. Es gibt bewusst keinen Ausgang „Anspruch“ (Abs 4). -/
inductive Ergebnis where
  | ausgeschlossen
  /-- Die Voraussetzungen liegen vor; die Gewährung steht im Ermessen. -/
  | gewaehrungMoeglich
  | offen
  deriving DecidableEq, Repr

/-- Ab diesem Tag gilt die modellierte Fassung des § 38a (`NOR40231913`, in Kraft seit 1. April 2021). -/
def abFassung : Datum := ⟨2021, 4, 1⟩

/-- § 38a Abs 1 bis 4: Kommt am `stichtag` eine Zuwendung in Frage? `none` vor dem 1. April 2021.

    @key 10008220/p38a/abs1
    @key 10008220/p38a/abs2/satz1
    @key 10008220/p38a/abs2/satz3
    @key 10008220/p38a/abs4 -/
def pruefenHeute (f : Fall) : Ergebnis :=
  if f.gruppe = .andere || empfaengerKreis f.staat = .nein then .ausgeschlossen
  else if f.besonderesEreignis = .nein || f.unverschuldet = .nein || f.inNot = .nein then .ausgeschlossen
  else if empfaengerKreis f.staat = .ja && f.besonderesEreignis = .ja && f.unverschuldet = .ja && f.inNot = .ja then .gewaehrungMoeglich
  else .offen

/-- Wie `pruefenHeute`, mit dem Stichtag der modellierten Fassung. -/
def pruefen (stichtag : Datum) (f : Fall) : Option Ergebnis :=
  if Datum.lt stichtag abFassung then none else some (pruefenHeute f)

/-- § 38a Abs 9 und 14: COVID-19-Zuwendung für arbeitslose Eltern in Cent. `none`, wenn eine Voraussetzung fehlt (der Text
    Absatz spricht von „Anspruchsberechtigt sind Eltern …“; das Modell rechnet nur die Höhe). Monate über drei zählen nicht.

    @key 10008220/p38a/abs9
    @key 10008220/p38a/abs14 -/
def covidCent (arbeitslosAm28Februar2020MitLeistung hauptwohnsitzInland familienbeihilfeImHaushalt sozialhilfe
    ausFondsAbs5 : Bool) (kinder monate : Nat) : Option Nat :=
  if arbeitslosAm28Februar2020MitLeistung && hauptwohnsitzInland && familienbeihilfeImHaushalt && !sozialhilfe && !ausFondsAbs5
  then some (5000 * kinder * min monate 3) else none

/-- § 38b lit a: Entspricht ein begünstigtes Darlehen den Sollgrenzen (höchstens zehn Jahre Laufzeit, drei tilgungsfreie
    Jahre, 4 % Zinsen; Zinsen in Hundertstelprozent)? `false` heißt nur: weicht ab, nicht: unzulässig.

    @key 10008220/p38b/lita -/
def darlehenImSoll (laufzeitMonate tilgungsfreiMonate zinsBasispunkte : Nat) : Bool :=
  decide (laufzeitMonate ≤ 120) && decide (tilgungsfreiMonate ≤ 36) && decide (zinsBasispunkte ≤ 400)

/-- § 38b lit b: Liegt ein Zinsen- oder Annuitätenzuschuss im Soll (höchstens die Hälfte)?

    @key 10008220/p38b/litb -/
def zuschussImSoll (zuschussCent bruttoCent : Nat) : Bool := decide (2 * zuschussCent ≤ bruttoCent)

/-! ## Sätze -/

/-- § 38a Abs 3 (offene Lesart): Flüchtling aus einem Drittstaat ohne Dauerbleibeaussicht. Ausgewiesen: Entfaltung. -/
theorem fluechtling_als_drittstaat : empfaengerKreis (.drittstaat true false) = .offen := rfl

/-- § 38a Abs 9: höchstens 150 € je Kind. -/
theorem covid_hoechstens_150_je_kind (a b c d e : Bool) (k m v : Nat) (h : covidCent a b c d e k m = some v) :
    v ≤ 15000 * k := by
  unfold covidCent at h
  split at h
  · simp only [Option.some.injEq] at h
    have hm : min m 3 ≤ 3 := Nat.min_le_right _ _
    have := Nat.mul_le_mul_left (5000 * k) hm
    omega
  · cases h

/-! ## Beispiele -/

/-- Muster: Familie aus Österreich mit festgestellter unverschuldeter Not. -/
def musterFall : Fall := ⟨.familie, .oesterreich, .ja, .ja, .ja⟩

example : pruefenHeute musterFall = .gewaehrungMoeglich := by decide
example : pruefen ⟨2021, 4, 1⟩ musterFall = some .gewaehrungMoeglich ∧ pruefen ⟨2021, 3, 31⟩ musterFall = none := by decide
example : pruefenHeute { musterFall with unverschuldet := .offen } = .offen := by decide
example : pruefenHeute { musterFall with unverschuldet := .nein } = .ausgeschlossen ∧
    pruefenHeute { musterFall with inNot := .nein } = .ausgeschlossen ∧
    pruefenHeute { musterFall with besonderesEreignis := .nein } = .ausgeschlossen := by decide
example : pruefenHeute { musterFall with gruppe := .andere } = .ausgeschlossen ∧
    pruefenHeute { musterFall with gruppe := .werdendeMutter } = .gewaehrungMoeglich ∧
    pruefenHeute { musterFall with staat := .staatenlos false false false } = .ausgeschlossen := by decide
example : empfaengerKreis (.staatenlos true false false) = .ja ∧ empfaengerKreis (.staatenlos false true true) = .ja ∧
    empfaengerKreis (.staatenlos false true false) = .nein ∧ empfaengerKreis (.drittstaat true true) = .ja ∧
    empfaengerKreis (.drittstaat false false) = .ja := by decide
example : pruefenHeute { musterFall with staat := .drittstaat true false } = .offen := by decide
example : covidCent true true true false false 2 3 = some 30000 ∧ covidCent true true true false false 2 5 = some 30000 ∧
    covidCent true true true false true 2 3 = none ∧ covidCent true true true true false 2 3 = none ∧
    covidCent false true true false false 2 3 = none ∧ covidCent true false true false false 2 3 = none ∧
    covidCent true true false false false 2 3 = none := by decide
example : darlehenImSoll 120 36 400 = true ∧ darlehenImSoll 121 36 400 = false ∧ darlehenImSoll 120 37 400 = false ∧
    darlehenImSoll 120 36 401 = false := by decide
example : zuschussImSoll 500 1000 = true ∧ zuschussImSoll 501 1000 = false := by decide

end AustrianLawLean.FLAG.Haerteausgleich
