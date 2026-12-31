import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UG.Pruefungsverfahren
import AustrianLawLean.UG.Pruefungen

/-!
# Noten, Gesamtnote, Nichtigkeit und Zeugnisse (§§ 72 bis 75 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 72
(`NOR40261572`), § 72a (`NOR40232371`), § 73 (`NOR40261573`), § 74 (`NOR40232366`), § 75 (`NOR40196476`). Die
Wirkungsdauer der Fortsetzungsmeldung nach § 62 Abs 3 (`NOR40269710`) ist für § 73 Abs 3 mitgelesen.

Zitate:
* **§ 72 Abs 2 Satz 1 UG:** „Der positive Erfolg von Prüfungen und wissenschaftlichen sowie künstlerischen Arbeiten ist
  mit „sehr gut“ (1), „gut“ (2), „befriedigend“ (3) oder „genügend“ (4), der negative Erfolg ist mit „nicht genügend“
  (5) zu beurteilen.“
* **§ 72 Abs 3 UG:** „Prüfungen, die aus mehreren Fächern oder Teilen bestehen, sind nur dann positiv zu beurteilen, wenn
  jedes Fach oder jeder Teil positiv beurteilt wurde.“
* **§ 72a Abs 1 UG (Auszug):** „[…] eine nach ECTS-Anrechnungspunkten gewichtete Gesamtnote zu berechnen und auf zwei
  Kommastellen gerundet darzustellen, wobei aufzurunden ist, wenn die Tausendstelstelle mindestens den Wert 5 hat.“
* **§ 72a Abs 2 Z 1 und 2 UG:** „die Noten aller für das betreffende Studium vorgeschriebenen Prüfungsfächer und
  gegebenenfalls Bachelorarbeiten sowie die Note der Diplomarbeit bzw. der Masterarbeit addiert werden,“ und „der gemäß
  Z 1 errechnete Wert durch die Anzahl der Prüfungsfächer, im Fall eines Diplom- oder Masterstudiums vermehrt um die
  Zahl 1, dividiert wird“.
* **§ 73 Abs 1 UG (Auszug):** „[…] die Beurteilung mit Bescheid für nichtig zu erklären, wenn 1. bei einer Prüfung die
  Anmeldung zu dieser Prüfung erschlichen wurde oder 2. bei einer Prüfung oder einer wissenschaftlichen oder
  künstlerischen Arbeit die Beurteilung […] erschlichen wurde.“
* **§ 73 Abs 3 UG:** „Prüfungen, die außerhalb des Wirkungsbereiches einer Fortsetzungsmeldung abgelegt wurden, und
  Beurteilungen wissenschaftlicher sowie künstlerischer Arbeiten, die außerhalb des Wirkungsbereiches einer
  Fortsetzungsmeldung erfolgten, sind absolut nichtig. Eine Anrechnung auf die Gesamtzahl der Wiederholungen erfolgt
  nicht.“
* **§ 74 Abs 4 Satz 1 UG:** „Die Zeugnisse sind unverzüglich, längstens jedoch innerhalb von vier Wochen nach Erbringung
  der zu beurteilenden Leistung auszustellen.“
* **§ 74 Abs 6 UG (Auszug):** „[…] ab dem zweiten Studienjahr auf Antrag der oder des Studierenden einen
  Studienerfolgsnachweis auszustellen, sofern sie oder er im vorausgegangenen Studienjahr positiv beurteilte Prüfungen
  im Umfang von mindestens 16 ECTS-Anrechnungspunkten oder 8 Semesterwochenstunden abgelegt hat.“
* **§ 75 Abs 3 UG:** „Zulassungsprüfungen sind unbeschränkt wiederholbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die studienrechtlichen Bestimmungen in der Fassung BGBl. I Nr. 93/2021 gelten ab dem Studienjahr 2022/23 (§ 143 Abs 76);
§ 72 Abs 4 in der heutigen Fassung trat am 1. Oktober 2024 in Kraft (§ 143 Abs 94 Z 2). § 73 Abs 1 Z 2 nennt seit der
Fassung BGBl. I Nr. 50/2024 das schwerwiegende Fehlverhalten im Sinne des HS-QSG, davor Plagiat und Vortäuschen von
Leistungen; der Tatbestand ‚die Beurteilung erschlichen‘ steht in beiden Fassungen.

## Befunde

* **Ein nicht bestandener Teil lässt die ganze Prüfung durchfallen (`ein_negativer_teil_genuegt`).**
* **Gesamtnote für Italien beim Bachelor (`italien_bachelor_arbeit_unklar`):** Nach dem Wortlaut werden die
  Bachelorarbeiten in der Summe mitgezählt, im Nenner aber nicht (Z 2 nennt nur die Prüfungsfächer und beim Diplom- oder
  Masterstudium „vermehrt um die Zahl 1“). Die Lesart „mit Arbeit“ und die Lesart „ohne Arbeit“ ergeben verschiedene
  Zahlen; das Modell gibt dann keine aus.
* **Zeugnis längstens nach vier Wochen (`zeugnis_nach_vier_wochen`).**

## Annahmen

* Die Noten sind Zahlen von 1 bis 5; „mit Erfolg teilgenommen“ hat keine Zahl.
* Ob eine Anmeldung oder Beurteilung erschlichen wurde, ist eine Wertung.
* Die Rundung in § 72a rechnet in Ganzzahlen auf Hundertstel.

## Nicht modelliert

* @nicht-modelliert 20002128/p72/abs1: Grundsatz, wodurch der Studienerfolg festzustellen ist, ohne eigene Voraussetzung.
* @nicht-modelliert 20002128/p72/abs4/satz1: Zuständigkeit und Grundlage der Beurteilung von Praktika, Verfahrensregel.
* @nicht-modelliert 20002128/p72/abs4/satz3: Sinngemäße Geltung von Bestimmungen des BDG 1979, die nicht gelesen sind.
* @nicht-modelliert 20002128/p74/abs1/satz1: Beurkundung durch Zeugnis, ohne Voraussetzung.
* @nicht-modelliert 20002128/p74/abs1/satz2: Zulässigkeit von Sammelzeugnissen.
* @nicht-modelliert 20002128/p74/abs4/satz2: Fremdsprachige Übersetzung, Formvorschrift.
* @nicht-modelliert 20002128/p74/abs4/satz3: Anmerkung zur Aufhebung, kein Normtext.
* @nicht-modelliert 20002128/p74/abs7: Vermerk im Zeugnis über modifizierte Anforderungen; setzt den Bescheid nach § 58 Abs 11 voraus.
* @nicht-modelliert 20002128/p75/abs1: Heranziehung von Prüfern und Wahl der Methode, Organisation.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72 bis 75 UG | `ein_negativer_teil_genuegt`, `italien_bachelor_arbeit_unklar`, `zeugnis_nach_vier_wochen`, `zulassungspruefung_ohne_hoechstzahl`

namespace AustrianLawLean.UG.Beurteilung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.UG.Pruefungsverfahren (Antrittsart antrittZaehlt)
open AustrianLawLean.UG.Pruefungen (Satzung zulaessigeAntritte)

/-! ## Noten (§ 72) -/

/-- § 72 Abs 2 Satz 1: Die Note ist positiv (1 bis 4) oder negativ (5). Andere Zahlen (Zwischenbeurteilungen sind
    nach Satz 2 unzulässig) sind keine Note (`none`).
    * @key 20002128/p72/abs2/satz1
    * @key 20002128/p72/abs2/satz2 -/
def positiv (note : Nat) : Option Bool :=
  if 1 ≤ note && note ≤ 4 then some true else if note = 5 then some false else none

/-- § 72 Abs 2 Satz 3: Ist die Notenskala unmöglich oder unzweckmäßig, lautet die Beurteilung „mit Erfolg“ oder
    „ohne Erfolg teilgenommen“. Ergebnis: ob die Skala durch die Teilnahmeformel zu ersetzen ist.
    * @key 20002128/p72/abs2/satz3 -/
def teilnahmeformel (skalaUnmoeglich skalaUnzweckmaessig : Wertung) : Wertung :=
  Wertung.oder skalaUnmoeglich skalaUnzweckmaessig

/-- § 72 Abs 3: Eine Prüfung aus mehreren Fächern oder Teilen ist „nur dann“ positiv, wenn jeder positiv ist. Ein
    negativer Teil ergibt daher `nein`; sind alle positiv, folgt daraus allein noch nichts (`offen`).
    * @key 20002128/p72/abs3 -/
def gesamtPositiv (teile : List Bool) : Wertung := if teile.contains false then .nein else .offen

/-- § 72 Abs 4 Satz 2: Recht auf eine schriftliche Stellungnahme, wenn die schriftliche Leistungsbeschreibung eines
    Praktikums der pädagogisch-praktischen Studien voraussichtlich zu einer negativen Beurteilung führt. Sonst sagt Satz
    2 nichts (`offen`).
    * @key 20002128/p72/abs4/satz2 -/
def stellungnahme (paedPraktikum : Bool) (voraussichtlichNegativ : Wertung) : Wertung :=
  if paedPraktikum && voraussichtlichNegativ = .ja then .ja else .offen

/-! ## Gesamtnote (§ 72a) -/

/-- Note eines Fachs oder einer Arbeit mit ihren ECTS-Anrechnungspunkten. -/
structure Fachnote where
  note : Nat
  ects : Nat
  deriving DecidableEq, Repr

/-- Rundung auf Hundertstel: aufrunden, wenn die Tausendstelstelle mindestens 5 ist. -/
def hundertstel (zaehler nenner : Nat) : Nat := (zaehler * 1000 / nenner + 5) / 10

/-- Nur positive Noten (1 bis 4) mit Gewicht gehen ein. -/
def gueltigeFachnote (f : Fachnote) : Bool := 1 ≤ f.note && f.note ≤ 4 && 0 < f.ects

/-- § 72a Abs 1: nach ECTS gewichtete Gesamtnote in Hundertsteln, auf Antrag von Absolventinnen und Absolventen eines
    ordentlichen Studiums (`ordentlich`), wenn ein Notendurchschnitt vorzuweisen ist. Ohne Antrag, ohne Erfordernis,
    ohne ordentliches Studium, ohne Noten oder mit einer Note außerhalb von 1 bis 4 gibt es keine Zahl.
    * @key 20002128/p72a/abs1 -/
def gewichteteGesamtnote (antrag ordentlich durchschnittVerlangt : Bool) (l : List Fachnote) : Option Nat :=
  if !antrag || !ordentlich || !durchschnittVerlangt || l.isEmpty || !l.all gueltigeFachnote then none
  else some (hundertstel (l.foldr (fun f s => f.note * f.ects + s) 0) (l.foldr (fun f s => f.ects + s) 0))

/-- Studienart für die Italien-Formel (§ 72a Abs 2 Z 2). -/
inductive Studienart where
  | bachelor
  | diplomOderMaster
  deriving DecidableEq, Repr

/-- § 72a Abs 2: Gesamtnote nach dem Abkommen mit Italien in Hundertsteln: Summe der Fächernoten, gegebenenfalls
    Bachelorarbeiten und der Diplom- oder Masterarbeit, geteilt durch die Zahl der Fächer, bei Diplom und Master um 1
    vermehrt. Bei einem Bachelorstudium mit Noten eigener Bachelorarbeiten gibt es keine Zahl (siehe Befunde). Beim
    Diplom oder Master ist genau eine Note der Arbeit nötig, Bachelorarbeiten gibt es dort nicht.
    * @key 20002128/p72a/abs2/satz1
    * @key 20002128/p72a/abs2/z1
    * @key 20002128/p72a/abs2/z2
    * @key 20002128/p72a/abs2/z3 -/
def italienGesamtnote (art : Studienart) (faecher arbeiten : List Nat) : Option Nat :=
  if faecher.isEmpty || !(faecher.all fun n => 1 ≤ n && n ≤ 4) || !(arbeiten.all fun n => 1 ≤ n && n ≤ 4) then none
  else match art with
    | .bachelor => if arbeiten.isEmpty then some (hundertstel faecher.sum faecher.length) else none
    | .diplomOderMaster =>
        if arbeiten.length = 1 then some (hundertstel (faecher.sum + arbeiten.sum) (faecher.length + 1)) else none

/-! ## Nichtigkeit (§ 73) -/

/-- Womit beurteilt wurde. -/
inductive Gegenstand where
  | pruefung
  | arbeit
  deriving DecidableEq, Repr

/-- § 73 Abs 1: Die Beurteilung ist mit Bescheid für nichtig zu erklären, wenn sie erschlichen wurde; bei einer
    Prüfung auch, wenn die Anmeldung erschlichen wurde.
    * @key 20002128/p73/abs1/satz1
    * @key 20002128/p73/abs1/z1
    * @key 20002128/p73/abs1/z2 -/
def nichtigZuErklaeren (g : Gegenstand) (anmeldungErschlichen beurteilungErschlichen : Wertung) : Wertung :=
  match g with
  | .pruefung => Wertung.oder anmeldungErschlichen beurteilungErschlichen
  | .arbeit => beurteilungErschlichen

/-- Folge für den Antritt nach § 73. -/
inductive Nichtigkeit where
  /-- § 73 Abs 3: außerhalb einer Fortsetzungsmeldung, absolut nichtig, nicht anzurechnen. -/
  | absolut
  /-- § 73 Abs 1 und 2: mit Bescheid für nichtig zu erklären, anzurechnen. -/
  | mitBescheid
  /-- Keiner der Gründe steht fest. -/
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 73: Welche Nichtigkeit greift. `innerhalbMeldung`: die Prüfung oder Beurteilung liegt im Wirkungsbereich einer
    Fortsetzungsmeldung (§ 62 Abs 3). Außerhalb ist sie absolut nichtig, unabhängig von einem Erschleichen.
    * @key 20002128/p73/abs3/satz1 -/
def nichtigkeit (g : Gegenstand) (innerhalbMeldung : Bool) (anmeldungErschlichen beurteilungErschlichen : Wertung) :
    Nichtigkeit :=
  if !innerhalbMeldung then .absolut
  else match nichtigZuErklaeren g anmeldungErschlichen beurteilungErschlichen with
    | .ja => .mitBescheid
    | .nein => .keinGrund
    | .offen => .offen

/-- Antrittsart der Prüfung, die nach § 73 nichtig ist; ohne Nichtigkeit zählt sie als gewöhnlicher Antritt. -/
def antrittsart : Nichtigkeit → Option Antrittsart
  | .absolut => some .ausserhalbFortsetzung
  | .mitBescheid => some .nichtigErschlichen
  | .keinGrund => some .regulaer
  | .offen => none

/-! ## Zeugnisse (§ 74) -/

/-- § 74 Abs 4 Satz 1: Die Höchstfrist von vier Wochen nach der Leistung ist gewahrt. `ja` bis zum 28. Tag, an einem
    freien Ende danach `offen`, dann `nein`. Ob schon vorher „unverzüglich“ versäumt wurde, sagt die Funktion nicht.
    * @key 20002128/p74/abs4/satz1 -/
def zeugnisHoechstfrist (leistung ausstellung : Datum) : Wertung :=
  if Datum.lt ausstellung leistung then .offen
  else rechtzeitigMitOderOhneVerschiebung (leistung.plusTage 28) ausstellung

/-- Art der Leistung, nach der sich der Aussteller richtet. -/
inductive Leistungsart where
  | einzelpruefung
  | arbeit
  | kommissionell
  | studienabschluss
  deriving DecidableEq, Repr

/-- Wer das Zeugnis auszustellen hat. -/
inductive Aussteller where
  | pruefer
  | beurteiler
  | vorsitz
  | studienrechtlichesOrgan
  deriving DecidableEq, Repr

/-- § 74 Abs 3.
    * @key 20002128/p74/abs3 -/
def aussteller : Leistungsart → Aussteller
  | .einzelpruefung => .pruefer
  | .arbeit => .beurteiler
  | .kommissionell => .vorsitz
  | .studienabschluss => .studienrechtlichesOrgan

/-- Angaben nach § 74 Abs 2. -/
inductive Zeugnisangabe where
  | universitaet
  | matrikelnummer
  | name
  | geburtsdatum
  | studium
  | pruefungUndBeurteilung
  | thema
  | prueferUndDatum
  | ausstellerName
  deriving DecidableEq, Repr

/-- § 74 Abs 2: die Angaben, die jedes Zeugnis jedenfalls braucht. Z 6 gilt für Prüfungen, Z 7 für Arbeiten.
    * @key 20002128/p74/abs2/satz1
    * @key 20002128/p74/abs2/z1
    * @key 20002128/p74/abs2/z2
    * @key 20002128/p74/abs2/z3
    * @key 20002128/p74/abs2/z4
    * @key 20002128/p74/abs2/z5
    * @key 20002128/p74/abs2/z6
    * @key 20002128/p74/abs2/z7
    * @key 20002128/p74/abs2/z8
    * @key 20002128/p74/abs2/z9 -/
def pflichtangaben (g : Gegenstand) : List Zeugnisangabe :=
  [.universitaet, .matrikelnummer, .name, .geburtsdatum, .studium] ++
    (match g with | .pruefung => [.pruefungUndBeurteilung, .prueferUndDatum] | .arbeit => [.thema, .prueferUndDatum]) ++
    [.ausstellerName]

/-- § 74 Abs 6: Studienerfolgsnachweis für eine ausländische Studierende oder einen ausländischen Studierenden: auf
    Antrag, ab dem zweiten Studienjahr, wenn im vorausgegangenen Studienjahr mindestens 16 ECTS oder 8
    Semesterwochenstunden positiv abgelegt wurden.
    * @key 20002128/p74/abs6 -/
def erfolgsnachweisGeschuldet (auslaendisch antrag : Bool) (studienjahr vorjahrEcts vorjahrWochenstunden : Nat) : Bool :=
  auslaendisch && antrag && decide (2 ≤ studienjahr) && (decide (16 ≤ vorjahrEcts) || decide (8 ≤ vorjahrWochenstunden))

/-! ## Zulassungs- und Ergänzungsprüfungen (§ 75) -/

/-- § 75 Abs 2: Gibt es zur Vorbereitung auf eine Ergänzungsprüfung einen Universitätslehrgang, gilt dessen positiver
    Abschluss als Ergänzungsprüfung.
    * @key 20002128/p75/abs2 -/
def ergaenzungBestanden (pruefungBestanden lehrgangEingerichtet lehrgangAbgeschlossen : Bool) : Bool :=
  pruefungBestanden || (lehrgangEingerichtet && lehrgangAbgeschlossen)

/-- Art der Prüfung für die Zahl der Antritte. -/
inductive Pruefungsart where
  | zulassungspruefung
  | studienpruefung
  deriving DecidableEq, Repr

/-- § 75 Abs 3: Zulassungsprüfungen sind unbeschränkt wiederholbar (`none`). Für Studienprüfungen gilt § 77 mit der
    Satzung: die Zahl der zulässigen Antritte rechnet `UG.Pruefungen.zulaessigeAntritte` (§ 77 Abs 2: Mindestrecht auf
    drei Wiederholungen, weitere nach der Satzung, eine für die letzte Prüfung).
    * @key 20002128/p75/abs3 -/
def antritteHoechstens (art : Pruefungsart) (s : Satzung) (letztePruefung : Bool) : Option Nat :=
  match art with
  | .zulassungspruefung => none
  | .studienpruefung => some (zulaessigeAntritte s letztePruefung)

/-! ## Sätze und Beispiele -/

/-- Befund: Ein negativer Teil genügt für die negative Gesamtbeurteilung. -/
theorem ein_negativer_teil_genuegt (a b : List Bool) : gesamtPositiv (a ++ false :: b) = .nein := by
  simp [gesamtPositiv]

/-- Befund: Die Zulassungsprüfung hat keine Höchstzahl; bei Studienprüfungen hängt sie von der Satzung ab (ohne
    weitere Wiederholungen vier Antritte, mit zwei weiteren sechs). -/
theorem zulassungspruefung_ohne_hoechstzahl (s : Satzung) (l : Bool) :
    antritteHoechstens .zulassungspruefung s l = none ∧
    antritteHoechstens .studienpruefung {} false = some 4 ∧
    antritteHoechstens .studienpruefung { weitere := 2 } false = some 6 := by
  refine ⟨rfl, ?_, ?_⟩ <;> decide

/-- Befund: Beim Bachelor mit eigener Note der Bachelorarbeit gibt es keine Zahl, weil die beiden Lesarten
    (Bachelorarbeit mit in die Summe, Nenner nur die Fächer: 2,67; oder ohne die Arbeit: 2,33) verschieden sind; beim
    Master rechnet das Gesetz. -/
theorem italien_bachelor_arbeit_unklar :
    italienGesamtnote .bachelor [2, 2, 3] [1] = none ∧
    hundertstel ([2, 2, 3].sum + [1].sum) [2, 2, 3].length = 267 ∧ hundertstel [2, 2, 3].sum [2, 2, 3].length = 233 ∧
    italienGesamtnote .bachelor [2, 2, 3] [] = some 233 ∧ italienGesamtnote .diplomOderMaster [2, 2, 3] [1] = some 200 := by
  decide

/-- Befund: Nach vier Wochen (und dem freien Ende) ist die Höchstfrist für das Zeugnis versäumt. -/
theorem zeugnis_nach_vier_wochen :
    zeugnisHoechstfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ zeugnisHoechstfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- Beispiele zur Note und zur Teilnahmeformel. -/
example :
    positiv 0 = none ∧ positiv 1 = some true ∧ positiv 4 = some true ∧ positiv 5 = some false ∧ positiv 6 = none ∧
    teilnahmeformel .ja .nein = .ja ∧ teilnahmeformel .nein .ja = .ja ∧ teilnahmeformel .nein .nein = .nein ∧
    teilnahmeformel .offen .nein = .offen ∧ gesamtPositiv [] = .offen ∧ gesamtPositiv [true, true] = .offen ∧
    gesamtPositiv [true, false] = .nein ∧
    stellungnahme true .ja = .ja ∧ stellungnahme true .nein = .offen ∧ stellungnahme false .ja = .offen ∧
    stellungnahme true .offen = .offen := by
  decide

/-- Beispiele zur gewichteten Gesamtnote: (1·6 + 3·3) / 9 = 1,666…, gerundet 1,67; (1·1 + 2·7) / 8 = 1,875,
    gerundet 1,88. -/
example :
    gewichteteGesamtnote true true true [⟨1, 6⟩, ⟨3, 3⟩] = some 167 ∧ gewichteteGesamtnote true true true [⟨1, 1⟩, ⟨2, 7⟩] = some 188 ∧
    gewichteteGesamtnote false true true [⟨1, 6⟩] = none ∧ gewichteteGesamtnote true true false [⟨1, 6⟩] = none ∧
    gewichteteGesamtnote true true true [] = none ∧ gewichteteGesamtnote true false true [⟨1, 6⟩] = none ∧
    gewichteteGesamtnote true true true [⟨5, 6⟩] = none ∧
    gewichteteGesamtnote true true true [⟨1, 0⟩] = none ∧ gewichteteGesamtnote true true true [⟨4, 6⟩] = some 400 ∧
    italienGesamtnote .diplomOderMaster [2] [] = none ∧ italienGesamtnote .diplomOderMaster [] [1] = none ∧
    italienGesamtnote .bachelor [5] [] = none ∧ italienGesamtnote .diplomOderMaster [1] [5] = none ∧
    italienGesamtnote .diplomOderMaster [0, 1] [1] = none ∧ italienGesamtnote .diplomOderMaster [1] [1, 1] = none ∧
    italienGesamtnote .bachelor [1, 2, 2] [] = some 167 := by
  decide

/-- Beispiele zur Nichtigkeit. -/
example :
    nichtigZuErklaeren .pruefung .ja .nein = .ja ∧ nichtigZuErklaeren .pruefung .nein .ja = .ja ∧
    nichtigZuErklaeren .arbeit .ja .nein = .nein ∧ nichtigZuErklaeren .arbeit .nein .ja = .ja ∧
    nichtigkeit .pruefung false .nein .nein = .absolut ∧ nichtigkeit .pruefung true .ja .nein = .mitBescheid ∧
    nichtigkeit .pruefung true .nein .nein = .keinGrund ∧ nichtigkeit .arbeit true .nein .offen = .offen ∧
    antrittsart .absolut = some .ausserhalbFortsetzung ∧ antrittsart .mitBescheid = some .nichtigErschlichen ∧
    antrittsart .keinGrund = some .regulaer ∧ antrittsart .offen = none ∧
    (antrittsart .mitBescheid).map antrittZaehlt = some true ∧ (antrittsart .absolut).map antrittZaehlt = some false := by
  decide

/-- Beispiele zum Zeugnis: Ende am Sonntag (31. Jänner 2027) bis Montag offen; vor der Leistung offen. -/
example :
    zeugnisHoechstfrist ⟨2027, 1, 3⟩ ⟨2027, 1, 31⟩ = .ja ∧ zeugnisHoechstfrist ⟨2027, 1, 3⟩ ⟨2027, 2, 1⟩ = .offen ∧
    zeugnisHoechstfrist ⟨2027, 1, 3⟩ ⟨2027, 1, 2⟩ = .offen ∧ zeugnisHoechstfrist ⟨2027, 1, 3⟩ ⟨2027, 1, 3⟩ = .ja := by
  decide +kernel

/-- Beispiele zu Aussteller und Pflichtangaben. -/
example :
    aussteller .einzelpruefung = .pruefer ∧ aussteller .arbeit = .beurteiler ∧ aussteller .kommissionell = .vorsitz ∧
    aussteller .studienabschluss = .studienrechtlichesOrgan ∧
    pflichtangaben .pruefung = [.universitaet, .matrikelnummer, .name, .geburtsdatum, .studium, .pruefungUndBeurteilung,
      .prueferUndDatum, .ausstellerName] ∧
    pflichtangaben .arbeit = [.universitaet, .matrikelnummer, .name, .geburtsdatum, .studium, .thema, .prueferUndDatum,
      .ausstellerName] := by
  decide

/-- Beispiele zum Studienerfolgsnachweis und zur Ergänzungsprüfung. -/
example :
    erfolgsnachweisGeschuldet true true 2 16 0 = true ∧ erfolgsnachweisGeschuldet true true 2 0 8 = true ∧
    erfolgsnachweisGeschuldet true true 2 15 7 = false ∧ erfolgsnachweisGeschuldet true true 1 30 20 = false ∧
    erfolgsnachweisGeschuldet false true 2 30 20 = false ∧ erfolgsnachweisGeschuldet true false 2 30 20 = false ∧
    ergaenzungBestanden true false false = true ∧ ergaenzungBestanden false true true = true ∧
    ergaenzungBestanden false true false = false ∧ ergaenzungBestanden false false true = false := by
  decide

/-- Randbeispiele: Rundung, Note 0, und die Grenzen 1 und 4 der Italien-Formel. -/
example :
    hundertstel 1004 1000 = 100 ∧ gueltigeFachnote ⟨0, 5⟩ = false ∧
    italienGesamtnote .bachelor [4] [] = some 400 ∧ italienGesamtnote .bachelor [0] [] = none ∧
    italienGesamtnote .diplomOderMaster [1] [4] = some 250 ∧ italienGesamtnote .diplomOderMaster [1] [1] = some 100 ∧
    italienGesamtnote .diplomOderMaster [1] [0] = none ∧ italienGesamtnote .diplomOderMaster [1] [5] = none := by
  decide

end AustrianLawLean.UG.Beurteilung
