import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Landtage: Fristenrechnung der Geschäftsordnungen (gemeinsame Bausteine)

Keine Rechtsauskunft. Siehe README.

Gemeinsame Bausteine für die Fristen der Geschäftsordnungen der Landtage von Kärnten, Salzburg und Steiermark
(`KLTGO.Anfragen`, `SLTGOG.Anfragen`, `StmkLTGO.Anfragen`). Einzelne Tagesfristen nehmen freie Tage
ausdrücklich aus (§ 24a Abs 3 K-LTGO, § 71 Abs 1 GeoLT: Samstage, Sonn- und Feiertage; §§ 24 Abs 1 und 52 Abs 4 K-LTGO: Tage
ohne Dienstbetrieb). Wo eine Geschäftsordnung das nicht tut, sagt sie nicht, ob sich ein Ende am Samstag, Sonntag oder Feiertag
verschiebt. Ob § 903 ABGB, Art 5 des Europäischen Fristenübereinkommens oder § 33 AVG
auf die Verfahren eines Landtages anzuwenden sind, ist nicht belegt; die Bausteine entscheiden es nicht.

## Geltungsbeginn

Die Bausteine setzen keine Norm um; jedes Fachmodul prüft den Beginn seiner Fassung selbst.

## Befunde

* **Ein Ende am Wochenende ist nicht entschieden (`handlung_am_sonntag_offen`):** Bis zum rechnerischen Tag ist die Handlung
  rechtzeitig, nach dem nächsten Werktag nicht mehr, dazwischen antwortet das Modell `offen`.

## Nicht modelliert

* Die Hemmung der Fristen im Frühjahr 2020 (COVID-19-VwBG) ist nicht modelliert: Sie betrifft Verfahren vor Verwaltungsbehörden und
  Verwaltungsgerichten, nicht die Geschäftsbehandlung eines Landtages (Lesart).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Fristenrechnung der Landtags-Geschäftsordnungen (Werktage, offenes Wochenendende) | `handlung_am_sonntag_offen`

namespace AustrianLawLean.Landtag.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag wtNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ist eine Handlung am Tag `tag` rechtzeitig, wenn die Frist rechnerisch am Tag `rechnerisch` endet? Bis dahin `ja`; fällt
    das Ende auf einen Samstag, Sonntag oder Feiertag, ist die Zeit bis zum nächsten Werktag `offen`; danach `nein`. Auch ein Ende
    am Karfreitag bleibt bis zum nächsten Werktag `offen` (die Voreinstellung des Feiertagskalenders). Beim Zählen von
    Werktagen (`arbeitsfrei`) ist der Karfreitag dagegen ein Werktag. -/
def rechtzeitig (rechnerisch tag : Tag) : Wertung :=
  (Ende.aus rechnerisch (Regel.art5.ende argKalender rechnerisch).spaet).rechtzeitig tag

/-- Samstag, Sonntag oder gesetzlicher Feiertag nach § 7 Abs 2 ARG (ohne Karfreitag und 24. Dezember). -/
def arbeitsfrei (t : Tag) : Bool := decide (5 ≤ wtNr t) || anerkannterFeiertag argKalender t

/-- Der `n`-te Tag nach `start`, wenn nur Tage zählen, für die `zaehlt` gilt; `brennstoff` begrenzt die Suche. -/
def vorwaerts (zaehlt : Tag → Bool) : Nat → Nat → Tag → Tag
  | 0, _, t => t
  | _, 0, t => t
  | b + 1, n + 1, t =>
    if zaehlt (t + 1) then vorwaerts zaehlt b n (t + 1) else vorwaerts zaehlt b (n + 1) (t + 1)

/-- Der `n`-te zählende Tag vor `start` (rückwärts). -/
def rueckwaerts (zaehlt : Tag → Bool) : Nat → Nat → Tag → Tag
  | 0, _, t => t
  | _, 0, t => t
  | b + 1, n + 1, t =>
    if zaehlt (t - 1) then rueckwaerts zaehlt b n (t - 1) else rueckwaerts zaehlt b (n + 1) (t - 1)

/-- Der `n`-te Tag nach `start` ohne Samstage, Sonntage und Feiertage. -/
def werktagNach (n : Nat) (start : Tag) : Tag := vorwaerts (fun t => !arbeitsfrei t) (3 * n + 30) n start

/-- Der `n`-te Tag vor `start` ohne Samstage, Sonntage und Feiertage. -/
def werktagVor (n : Nat) (start : Tag) : Tag := rueckwaerts (fun t => !arbeitsfrei t) (3 * n + 30) n start

/-- Der letzte Tag bis einschließlich `t`, der kein Samstag, Sonntag oder Feiertag ist. -/
def letzterWerktagBis (t : Tag) : Tag := if arbeitsfrei t then werktagVor 1 t else t

/-- Sonntag oder Feiertag: die Tage, die auch dann nicht zählen, wenn der Samstag als Werktag gilt. -/
def sonnOderFeiertag (t : Tag) : Bool := wtNr t == 6 || anerkannterFeiertag argKalender t

/-- Der `n`-te Tag nach `start`, wenn der Samstag als Werktag zählt. -/
def werktagNachMitSamstag (n : Nat) (start : Tag) : Tag := vorwaerts (fun t => !sonnOderFeiertag t) (3 * n + 30) n start

/-- Der `n`-te Tag vor `start`, wenn der Samstag als Werktag zählt. -/
def werktagVorMitSamstag (n : Nat) (start : Tag) : Tag := rueckwaerts (fun t => !sonnOderFeiertag t) (3 * n + 30) n start

/-- Spätestens `n` Monate vor `x`: Bis zum gleichen Tag des Zielmonats `ja`. Ist `x` der letzte Tag seines Monats, sind die
    späteren Tage des Zielmonats `offen` (gleiche Tageszahl oder Monatsende); sonst `nein`. -/
def monateVorher (x : Datum) (n : Nat) (t : Datum) : Wertung :=
  let z := monateZurueck x n
  if t.toTag ≤ z.toTag then .ja
  else if x.tag == Datum.tageImMonat x.jahr x.monat && t.jahr == z.jahr && t.monat == z.monat then .offen
  else .nein

/-- Zwei Monate vor dem 30. September 2026: bis 30. Juli `ja`, am 31. Juli `offen`, am 1. August `nein`. -/
theorem monatsende_zurueck_offen :
    monateVorher ⟨2026, 9, 30⟩ 2 ⟨2026, 7, 30⟩ = .ja ∧ monateVorher ⟨2026, 9, 30⟩ 2 ⟨2026, 7, 31⟩ = .offen ∧
    monateVorher ⟨2026, 9, 30⟩ 2 ⟨2026, 8, 1⟩ = .nein := by
  decide +kernel

/-- Ein rechnerisches Ende am Sonntag, dem 1. März 2026: bis dahin rechtzeitig, am Montag `offen`, am Dienstag nicht mehr. -/
theorem handlung_am_sonntag_offen :
    rechtzeitig (Datum.toTag ⟨2026, 3, 1⟩) (Datum.toTag ⟨2026, 3, 1⟩) = .ja ∧
    rechtzeitig (Datum.toTag ⟨2026, 3, 1⟩) (Datum.toTag ⟨2026, 3, 2⟩) = .offen ∧
    rechtzeitig (Datum.toTag ⟨2026, 3, 1⟩) (Datum.toTag ⟨2026, 3, 3⟩) = .nein := by
  decide +kernel

-- Beispiele: fünf Werktage ab Mittwoch, dem 25. März 2026 (ohne Samstag der 1. April, mit Samstag der 31. März).
example : werktagNach 5 (Datum.toTag ⟨2026, 3, 25⟩) = Datum.toTag ⟨2026, 4, 1⟩ := by decide +kernel
example : werktagNachMitSamstag 5 (Datum.toTag ⟨2026, 3, 25⟩) = Datum.toTag ⟨2026, 3, 31⟩ := by decide +kernel
-- Acht Tage ohne Samstag, Sonntag und Feiertag über Ostern und 1. Mai 2026.
example : werktagNach 8 (Datum.toTag ⟨2026, 4, 2⟩) = Datum.toTag ⟨2026, 4, 15⟩ := by decide +kernel
example : werktagVor 3 (Datum.toTag ⟨2026, 3, 26⟩) = Datum.toTag ⟨2026, 3, 23⟩ := by decide +kernel
example : werktagVorMitSamstag 3 (Datum.toTag ⟨2026, 3, 24⟩) = Datum.toTag ⟨2026, 3, 20⟩ := by decide +kernel

end AustrianLawLean.Landtag.Fristen
