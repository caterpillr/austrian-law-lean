/-!
# Salzburger Feuerwehrgesetz 2018: Altersgrenzen der Feuerwehrjugend, der Eignung für den aktiven Dienst und der Überstellung mit 70

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Feuerwehrgesetz 2018 (Gesetzesnummer 20001154), Gesamtfassung abgerufen am 22. Dezember 2026.
§ 5 Abs 3 und 6 `LSB40020766` und § 7 Abs 1 `LSB40020768`.

**§ 5 Abs 3 (Wortlaut, Auszug):** „Die Mitgliedschaft zur Feuerwehrjugend beginnt auf Grund einer schriftlichen
Beitrittserklärung frühestens ab dem vollendeten 10. Lebensjahr mit der Aufnahme in die Feuerwehr durch den
Ortsfeuerwehrkommandanten bzw die Ortsfeuerwehrkommandantin.“

**§ 7 Abs 1 lit a (Wortlaut):** „Für den aktiven Feuerwehrdienst ist eine Person geeignet, wenn sie a) mindestens das
15. und noch nicht das 70. Lebensjahr vollendet hat;“

**§ 5 Abs 6 lit a (Wortlaut):** „Ein aktives Mitglied ist in die nicht aktive Mitgliedschaft zu überstellen, wenn es a) das
70. Lebensjahr vollendet hat;“

Modelliert werden die drei Altersgrenzen (ganze Vollendungsjahre). Körperliche und geistige Eignung, ärztliches Gutachten,
Verlässlichkeit und die Ausnahmen in § 5 Abs 6 lit b und c sind Tatsachen oder Voraussetzungen, die das Modell nicht prüft.

## Lesarten

* **Vollendung statt Geburtstag (Lesart):** Alle drei Stellen stellen auf „vollendet“ Lebensjahre ab. Das Modell nimmt ganze
  Jahre an und keinen Tag im Geburtsjahr.
* **Überstellung und Eignung (Anwendung):** § 7 Abs 1 lit a (Eignung nur bis zur Vollendung des 70. Lebensjahres) und § 5 Abs 6 lit a
  (Überstellung mit der Vollendung des 70. Lebensjahres) nennen dieselbe Grenze. Das Modell prüft, dass beide an derselben Stelle
  liegen.

## Nicht modelliert

* § 5 Abs 6 lit b und c (Überstellung bei Verlust der körperlichen Eignung nach Unfall oder nach zehn Jahren, auf Antrag nach
  25 Jahren): nicht modelliert; die Zeiten sind Dienstzeiten, die das Modell nicht erhebt.
* § 5 Abs 2 bis 5 und 7 bis 8 (Beitrittserklärung, Aufnahme, Austritt, Ausschluss): nicht modelliert.
* § 7 Abs 1 lit b bis d und Abs 2, 3 (körperliche und geistige Eignung, Verlässlichkeit, Strafregisterbescheinigung, ärztliches
  Gutachten): Tatsachen, nicht modelliert.
* § 31 Abs 4 (Ausübung einer Funktion bis zum vollendeten 65. Lebensjahr, mit Ausnahmen für Verwaltungstätigkeiten auf Ortsebene):
  nicht modelliert. Der Text sagt nicht eindeutig, ob bei Vollendung des 65. Lebensjahres die Funktion noch möglich ist, und die
  Ausnahme ist im Modell nicht abgebildet.

## Rechtsprechung

Keine Entscheidung des VwGH oder LVwG Sbg zu § 5 Abs 3, § 5 Abs 6 oder § 7 Abs 1 in der RIS-Suche am 22. Dezember 2026 gefunden
(Suchworte ‚Feuerwehr Dienstpflicht Lebensjahr‘, ‚Feuerwehr Mitgliedschaft Lebensjahr‘). Das Modell folgt dem Wortlaut.

## Befunde

* **Feuerwehrjugend ab 10 (`sbg_jugend_10`):** Mit 9 Jahren ist die Mitgliedschaft in der Feuerwehrjugend nicht möglich, mit 10 möglich (§ 5 Abs 3).
* **Eignung von 15 bis 69 (`sbg_eignung_grenzen`):** Mit 14 Jahren ist die Eignung für den aktiven Dienst nicht gegeben, mit 15 erfüllt das Altersmerkmal, mit 69 ebenso, mit 70 nicht mehr (§ 7 Abs 1 lit a; die übrigen Voraussetzungen prüft das Modell nicht).
* **Überstellung mit 70 (`sbg_ueberstellung_70`):** Mit 69 Jahren ist die Überstellung nicht fällig, mit 70 Jahren fällig (§ 5 Abs 6 lit a). Ab 70 ist die Eignung nicht mehr gegeben, so dass beide Grenzen an derselben Stelle liegen (`sbg_eignung_endet_mit_ueberstellung`).
-/

-- Modultabelle: § 5 Abs 3 und 6, § 7 Abs 1 Salzburger Feuerwehrgesetz 2018 (Feuerwehrjugend ab 10, Eignung 15 bis 69, Überstellung mit 70) | `sbg_jugend_10`, `sbg_eignung_grenzen`, `sbg_ueberstellung_70`, `sbg_eignung_endet_mit_ueberstellung`

namespace AustrianLawLean.SbgFwG.Dienstpflicht

/-- § 5 Abs 3 Salzburger FwG 2018: Mitgliedschaft in der Feuerwehrjugend frühestens ab dem vollendeten 10. Lebensjahr (ganze Jahre). -/
def sbgJugendAlter (alter : Nat) : Bool := decide (10 ≤ alter)

/-- § 7 Abs 1 lit a Salzburger FwG 2018: Altersvoraussetzung für den aktiven Feuerwehrdienst, mindestens 15 und noch nicht 70 Jahre (ganze Jahre). -/
def sbgEignungAlter (alter : Nat) : Bool := decide (15 ≤ alter ∧ alter < 70)

/-- § 5 Abs 6 lit a Salzburger FwG 2018: Überstellung in die nicht aktive Mitgliedschaft mit der Vollendung des 70. Lebensjahres (ganze Jahre). -/
def sbgUeberstellungFaellig (alter : Nat) : Bool := decide (70 ≤ alter)

/-- Grenze unten: mit 9 Jahren ist die Feuerwehrjugend nicht möglich, mit 10 möglich (§ 5 Abs 3). -/
theorem sbg_jugend_10 : sbgJugendAlter 9 = false ∧ sbgJugendAlter 10 = true := by
  decide

/-- Grenzen der Eignung: mit 14 nicht geeignet, mit 15 geeignet; mit 69 geeignet, mit 70 nicht mehr (§ 7 Abs 1 lit a). -/
theorem sbg_eignung_grenzen :
    sbgEignungAlter 14 = false ∧ sbgEignungAlter 15 = true ∧ sbgEignungAlter 69 = true ∧ sbgEignungAlter 70 = false := by
  decide

/-- Überstellung mit der Vollendung des 70. Lebensjahres (§ 5 Abs 6 lit a): mit 69 nicht fällig, mit 70 fällig. -/
theorem sbg_ueberstellung_70 : sbgUeberstellungFaellig 69 = false ∧ sbgUeberstellungFaellig 70 = true := by
  decide

/-- Beide Grenzen liegen an derselben Stelle: Ab 70 ist die Eignung für den aktiven Dienst nicht gegeben, und ab 70 ist die Überstellung fällig. -/
theorem sbg_eignung_endet_mit_ueberstellung (a : Nat) (h : 15 ≤ a) :
    sbgUeberstellungFaellig a = true ↔ sbgEignungAlter a = false := by
  unfold sbgUeberstellungFaellig sbgEignungAlter
  simp only [decide_eq_true_eq, decide_eq_false_iff_not]
  omega

example : sbgEignungAlter 30 = true := by decide
example : sbgUeberstellungFaellig 80 = true := by decide

end AustrianLawLean.SbgFwG.Dienstpflicht
