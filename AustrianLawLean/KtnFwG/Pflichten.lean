import AustrianLawLean.KtnFwG.Mitglieder

/-!
# Kärntner Feuerwehrgesetz 2021: Kosten der Hilfeleistung, Verdienstentgang, Strafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Feuerwehrgesetz 2021 (LGBl. Nr. 32/2021; Gesetzesnummer 20000381), Gesamtfassung abgerufen am
25. Dezember 2026, letzte Änderung LGBl. Nr. 53/2025. Dokumente: § 28 `LKT40020518`, § 31 `LKT40020520`,
§ 72 `LKT40015583`.

## Geltungsbeginn

§§ 28 und 31 gelten in der modellierten Fassung seit 1. August 2025 (LGBl. Nr. 53/2025); davor geben die Funktionen mit
Stichtag `none`, die übrigen haben keinen Stichtag. Der neue § 28 gilt für Hilfeleistungen nach dem Inkrafttreten (Art. II Abs 4 zu
LGBl. Nr. 53/2025). § 28 wurde
dabei wesentlich geändert: bis 31. Juli 2025 war die Hilfeleistung nach § 23 Abs 3 von der betroffenen Gemeinde zu
ersetzen (außer durch Stützpunktfeuerwehren), und das Ausrücken ohne hinreichenden Grund stand nicht im Text. § 72 gilt
seit 1. April 2021.

Verglichen am 25. Dezember 2026 mit den Fassungen vom 31. Juli 2025: Die Funktionen ohne Stichtag bilden Regeln ab, die
seit dem 1. April 2021 unverändert sind. Das frühere Gesetz (1990) ist nicht modelliert.

**§ 28 Abs 5 K-FWG 2021 (Auszug):** „Wer ohne hinreichenden Grund das Ausrücken der Feuerwehr veranlasst, hat die Kosten
des Einsatzes und der dabei der Feuerwehr entstandenen Schäden unter Bedachtnahme auf § 1304 ABGB zu ersetzen. Die
Gemeinde kann in berücksichtigungswürdigen Fällen von der Geltendmachung der Ersatzpflicht absehen.“
**§ 31 Abs 2 K-FWG 2021 (Auszug):** „… ist ein Auslagenersatz zu leisten, der pro Tag zwischen mindestens 35 und höchstens
50 Euro betragen darf.“

## Nicht modelliert

* § 28 Abs 7 (Tarifordnung), § 29 (Kosten der Ausrüstung), § 43 (Aufbringung der Mittel), § 55 (Brandverhütungsstelle).
* Die Höhe des Auslagenersatzes (Verordnung der Landesregierung), die Höhe der Ersatzansprüche und die Kürzung nach
  § 1304 ABGB (Wertung).

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Kärntner Feuerwehrgesetz‘
oder ‚K-FWG‘: VwGH 4, LVwG 5, ordentliche Gerichte 1, VfGH 0 Treffer). Die Treffer betreffen den Ausschluss aus der
Feuerwehr (`KtnFwG.Mitglieder`), die Bauordnung und andere Fragen; keine legt §§ 28, 31 oder 72 aus. Das Modell folgt dem
Wortlaut.

## Befunde

* **Rahmen des Auslagenersatzes (`auslagen_grenzen`):** ein Tagessatz unter 35 oder über 50 Euro ist nicht zulässig.
-/

-- Modultabelle: §§ 28, 31, 72 K-FWG 2021 (Kosten der Hilfeleistung, Verdienstentgang, Auslagenersatz, Strafrahmen) | `auslagen_grenzen`

namespace AustrianLawLean.KtnFwG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnFwG.Mitglieder

/-- Art des Einsatzmittels (§ 28 Abs 2). -/
inductive Einsatzart where
  | hubschrauberOderFlugzeug
  | sonstige
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Ist die Hilfeleistung nach § 23 unentgeltlich? Nur der Einsatz von Hubschraubern und Flugzeugen
ist ausgenommen. Ansprüche nach Abs 5 bestehen daneben (`schadenersatzBleibt`). -/
def unentgeltlich (art : Einsatzart) (einsatz : Datum) : Option Bool :=
  if Datum.lt einsatz giltAbNovelle2025 then none else some (decide (art = .sonstige))

structure Verursachung where
  /-- Brand, Anlass oder Kostenerhöhung auf ein Verschulden zurückzuführen (§ 28 Abs 5 Satz 1). -/
  verschulden : Wertung := .offen
  /-- Ausrücken ohne hinreichenden Grund veranlasst (Satz 2). -/
  ohneHinreichendenGrund : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 28 Abs 5 Satz 1: Ersatzansprüche wegen Verschuldens bleiben neben der Unentgeltlichkeit bestehen. -/
def schadenersatzBleibt (v : Verursachung) : Wertung := v.verschulden

/-- § 28 Abs 5 Satz 2: Pflicht zum Kostenersatz ohne hinreichenden Grund (gibt nach dem Stichtag diese Wertung zurück, ausgewiesen); das Absehen ist eine Befugnis der Gemeinde.
`nein` betrifft nur diesen Satz; Ansprüche wegen Verschuldens bestehen daneben (`schadenersatzBleibt`). -/
def kostenersatzPflicht (v : Verursachung) (einsatz : Datum) : Option Wertung :=
  if Datum.lt einsatz giltAbNovelle2025 then none else some v.ohneHinreichendenGrund

/-- § 28 Abs 5 Satz 3: die Gemeinde kann in berücksichtigungswürdigen Fällen absehen (Befugnis). Vor dem 1. August 2025
`none`. -/
def absehenMoeglich (beruecksichtigungswuerdig : Wertung) (einsatz : Datum) : Option Wertung :=
  if Datum.lt einsatz giltAbNovelle2025 then none else some beruecksichtigungswuerdig

/-- § 28 Abs 6: Entgelt für technische und persönliche Leistungen außerhalb der Hilfeleistung; die Freiwillige
Feuerwehr darf sie nur in ihrem Gemeindegebiet erbringen, außer die örtlich zuständige ist außerstande. -/
def leistungErlaubt (imEigenenGemeindegebiet oertlicheAusserstande : Bool) : Bool :=
  imEigenenGemeindegebiet || oertlicheAusserstande

/-- § 31 Abs 1: Verdienstentgang ersetzt die Gemeinde des Einsatzes, soweit nicht Bund, Land oder Gemeinden ihn tragen
(`vollAnderweitigGetragen`: ganz getragen; bei teilweiser Deckung bleibt ein Anspruch auf den Rest, also `false`);
für Betriebsfeuerwehren nur bei Einsatz außerhalb des Betriebes. Nur im Fall von Einsätzen und auf Antrag. -/
def verdienstentgangAnspruch (freiwilligeFeuerwehr betriebsfeuerwehrAusserhalb einsatz antrag
    vollAnderweitigGetragen : Bool) : Bool :=
  (freiwilligeFeuerwehr || betriebsfeuerwehrAusserhalb) && einsatz && antrag && !vollAnderweitigGetragen

/-- § 31 Abs 2: Ein festgelegter Tagessatz (in Cent) des Auslagenersatzes für die Teilnahme an Schulungsveranstaltungen
liegt im Rahmen von 35 bis 50 Euro. -/
def auslagensatzZulaessig (centProTag : Nat) : Bool := decide (3500 ≤ centProTag) && decide (centProTag ≤ 5000)

/-- § 72 Abs 1: Geldstrafe bis 1500 Euro (in Cent), nur wenn die Tat nicht nach anderen Verwaltungsstrafbestimmungen
mit strengerer Strafe bedroht ist (`none`). -/
def hoechststrafe (strengereStrafeAnderswo : Bool) (tat : Datum) : Option Nat :=
  if Datum.lt tat giltAb then none else if strengereStrafeAnderswo then none else some 150000

/-! ## Sätze -/

/-- Unentgeltlich ist alles außer Hubschrauber und Flugzeug; vor dem 1. August 2025 sagt das Modell nichts. -/
theorem unentgeltlich_beispiele :
    unentgeltlich .sonstige ⟨2026, 1, 1⟩ = some true ∧ unentgeltlich .hubschrauberOderFlugzeug ⟨2026, 1, 1⟩ = some false ∧
    unentgeltlich .sonstige ⟨2025, 7, 31⟩ = none := by decide

/-- Ausgewiesen: seit 1. August 2025 gibt die Funktion die Wertung zum grundlosen Ausrücken weiter, davor `none`. -/
theorem fehlalarm_neu_alt :
    kostenersatzPflicht ⟨.nein, .ja⟩ ⟨2025, 8, 1⟩ = some .ja ∧
    kostenersatzPflicht ⟨.nein, .ja⟩ ⟨2025, 7, 31⟩ = none ∧
    kostenersatzPflicht ⟨.ja, .nein⟩ ⟨2026, 1, 1⟩ = some .nein := by decide

example : schadenersatzBleibt ⟨.ja, .nein⟩ = .ja ∧ absehenMoeglich .offen ⟨2027, 1, 1⟩ = some .offen ∧ absehenMoeglich .ja ⟨2025, 7, 31⟩ = none ∧
    leistungErlaubt false false = false ∧ leistungErlaubt false true = true := by decide

example : verdienstentgangAnspruch true false true true false = true ∧
    verdienstentgangAnspruch false false true true false = false ∧
    verdienstentgangAnspruch false true true true false = true ∧
    verdienstentgangAnspruch true false true false false = false ∧
    verdienstentgangAnspruch true false true true true = false := by decide

/-- Ein Tagessatz von 34,99 oder 50,01 Euro liegt außerhalb des Rahmens. -/
theorem auslagen_grenzen :
    auslagensatzZulaessig 3499 = false ∧ auslagensatzZulaessig 3500 = true ∧ auslagensatzZulaessig 5000 = true ∧
    auslagensatzZulaessig 5001 = false := by decide

example : hoechststrafe false ⟨2026, 1, 1⟩ = some 150000 ∧ hoechststrafe true ⟨2026, 1, 1⟩ = none ∧
    hoechststrafe false ⟨2021, 3, 31⟩ = none := by decide

end AustrianLawLean.KtnFwG.Pflichten
