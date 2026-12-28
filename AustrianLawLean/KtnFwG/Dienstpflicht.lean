import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Feuerwehrgesetz 2021: Aufnahme 15 bis 60, Ende der aktiven Mitgliedschaft mit 65, Überstellung in die Reserve auf Wunsch (Aufgabe des Kommandanten) ab 55

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Feuerwehrgesetz 2021 (K-FWG 2021, Gesetz vom 18. März 2021 über das Feuerwehrwesen in Kärnten;
Gesetzesnummer 20000381), Gesamtfassung abgerufen am 15. Dezember 2026, letzte Änderung LGBl. Nr. 53/2025.
§ 6 `LKT40020510` (gültig ab 1. August 2025), § 8 `LKT40015519` (gültig ab 1. April 2021), § 9 `LKT40015520`
(gültig ab 1. April 2021).

**§ 8 Abs 1 Z 3 K-FWG 2021 (Auszug; Aufnahme auf Probe):** „… das 15. Lebensjahr vollendet und das 60. Lebensjahr noch nicht überschritten hat.“
**§ 9 Abs 1 K-FWG 2021 (Auszug):** „Die aktive Mitgliedschaft in einer Feuerwehr endet jedenfalls mit dem Ablauf des
Jahres, in dem das Mitglied das 65. Lebensjahr vollendet. Mit seiner Zustimmung gilt das Mitglied der Feuerwehr danach
bis zum Ablauf des Jahres, in dem es das 70. Lebensjahr vollendet, als Mitglied der Reserve.“
**§ 6 Abs 3 Z 7 K-FWG 2021 (Auszug; Aufgabe des Ortsfeuerwehrkommandanten):** „… über Wunsch eines aktiven Mitgliedes, das das 55. Lebensjahr vollendet hat, die
Überstellung in die Gruppe der Mitglieder der Reserve …“

Modelliert werden die Altersgrenzen der Aufnahme, das Ende der aktiven Mitgliedschaft (Kalenderjahr) und die
Überstellung auf Wunsch. Die übrigen Voraussetzungen und das Verfahren sind nicht modelliert.

## Lesarten

* **„das 60. Lebensjahr noch nicht überschritten“ (offen):** Der Wortlaut trägt zwei Lesarten. Wer das 60. Lebensjahr
  als Zeitraum bis zum 60. Geburtstag liest, schließt das Alter 60 aus (Ende vor Vollendung des 60. Lebensjahres); wer es als Lebensalter von 60 Jahren
  liest, schließt es ein und erst das Alter 61 aus. Das Modell entscheidet das nicht: Für das Alter 60 liefert
  `ktnAufnahme` die Wertung `.offen`, für 15 bis 59 `.ja`, sonst `.nein`.
* **Ende der aktiven Mitgliedschaft (Lesart):** Wie in Oberösterreich rechnet das Modell mit Kalenderjahren: aktiv bis
  zum Ablauf des Jahres `g + 65`, nicht mehr im Jahr `g + 66`.
* **Überstellung auf Wunsch (Anwendung):** Das Modell prüft nur das Alter 55; die übrige Voraussetzung (Bereitschaft
  oder körperliche oder geistige Fähigkeit) ist eine Tatsache und wird nicht erhoben.

## Nicht modelliert

* Die Reserve mit Zustimmung bis zum Ablauf des Jahres des 70. Lebensjahres (§ 9 Abs 1): `KtnFwG.Funktionen`.
* Die Datenschutzbestimmung des § 71 über die Löschung von Daten (die dort genannte Altersgrenze 60 betrifft die
  Datenlöschung, nicht die Mitgliedschaft): nicht modelliert. Ruhen, Ende und Ausschluss (§ 10): `KtnFwG.Mitglieder`.
* Überstellung von Amts wegen: nicht modelliert.

## Rechtsprechung

Keine gefundene Entscheidung des VwGH oder LVwG Ktn zu § 6, § 8 oder § 9 K-FWG 2021 (Suche im RIS am 15. Dezember 2026).
Das Modell folgt dem Wortlaut.

## Befunde

* **Aufnahme-Fenster 15 bis 60 (`ktn_grenzen`):** `ktnAufnahme 14 = .nein`, `ktnAufnahme 15 = .ja`,
  `ktnAufnahme 59 = .ja`, `ktnAufnahme 60 = .offen`, `ktnAufnahme 61 = .nein`. Die obere Grenze ist offen (Lesarten oben).
* **Überstellung in die Reserve auf Wunsch ab 55 (`ktn_reserve_grenze`):** Die Altersvoraussetzung ist mit 54 nicht erfüllt, mit 55 erfüllt;
  die Überstellung ist eine Aufgabe des Ortsfeuerwehrkommandanten, kein Anspruch.
* **Ende der aktiven Mitgliedschaft (`ktn_aktiv_grenze`):** Im Jahr `g + 65` ist die Altersgrenze des Endes noch nicht erreicht, im Jahr `g + 66` ist sie erreicht.
  Ob die Person Mitglied ist, sagt das nicht.
-/

-- Modultabelle: §§ 6 Abs 3 Z 7, 8 Abs 1 Z 3, 9 Abs 1 K-FWG 2021 (Aufnahme 15 bis 60, Überstellung in die Reserve auf Wunsch als Aufgabe des Kommandanten ab 55, Ende der aktiven Mitgliedschaft im Jahr des 65.) | `ktn_grenzen`, `ktn_reserve_grenze`, `ktn_aktiv_grenze`

namespace AustrianLawLean.KtnFwG.Dienstpflicht

open AustrianLawLean.Grundlagen.Wertung

/-- § 8 Abs 1 Z 3 K-FWG 2021, nur die Altersvoraussetzung der Aufnahme auf Probe (ganze Jahre): unter 15 `.nein`,
15 bis 59 `.ja`, 60 `.offen` (ob „das 60. Lebensjahr noch nicht überschritten“ das Alter 60 einschließt, ist offen;
siehe Dateikopf), ab 61 `.nein`. -/
def ktnAufnahme (alter : Nat) : Wertung :=
  if alter < 15 then .nein
  else if alter < 60 then .ja
  else if alter = 60 then .offen
  else .nein

/-- § 6 Abs 3 Z 7 K-FWG 2021 (Aufgabe des Ortsfeuerwehrkommandanten, kein Anspruch; `false` unter 55 ist ein Umkehrschluss, die Stelle regelt andere Wege nicht aus): Überstellung in die Reserve auf Wunsch eines Mitglieds ab vollendetem 55. Lebensjahr. -/
def ktnReserveAufWunsch (alter : Nat) : Bool := decide (55 ≤ alter)

/-- § 9 Abs 1 K-FWG 2021: Das Ende der aktiven Mitgliedschaft mit dem Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wird,
ist im Jahr `jahr` noch nicht erreicht (Lesart: Kalenderjahre, `geburtsjahr` ist das Geburtsjahr; nur die obere Grenze, `true` auch
für Jahre vor der Geburt: das sagt nichts darüber, ob die Person Mitglied ist). -/
def ktnEndeNichtErreicht (geburtsjahr jahr : Nat) : Bool := decide (jahr ≤ geburtsjahr + 65)

/-- Grenzen der Altersvoraussetzung beidseitig: 14 nein, 15 und 59 ja, 60 offen, 61 nein. -/
theorem ktn_grenzen :
    ktnAufnahme 14 = .nein ∧ ktnAufnahme 15 = .ja ∧ ktnAufnahme 59 = .ja ∧ ktnAufnahme 60 = .offen ∧
    ktnAufnahme 61 = .nein := by
  decide

/-- Für jedes Alter: offen genau beim Alter 60; sonst ist die Altersvoraussetzung entschieden. -/
theorem ktnAufnahme_offen_gdw (a : Nat) : ktnAufnahme a = .offen ↔ a = 60 := by
  unfold ktnAufnahme
  by_cases h1 : a < 15
  · simp [h1]; omega
  · by_cases h2 : a < 60
    · simp [h1, h2]; omega
    · by_cases h3 : a = 60
      · simp [h3]
      · simp [h1, h2, h3]

/-- Grenze beidseitig: mit 54 Jahren ist die Altersvoraussetzung des § 6 Abs 3 Z 7 nicht erfüllt, mit 55 erfüllt. -/
theorem ktn_reserve_grenze : ktnReserveAufWunsch 54 = false ∧ ktnReserveAufWunsch 55 = true := by
  decide

/-- Grenze beidseitig (Geburtsjahr 1960): im Jahr 2025 (`g + 65`) ist das Ende der aktiven Mitgliedschaft nicht erreicht, 2026 erreicht (§ 9 Abs 1). -/
theorem ktn_aktiv_grenze : ktnEndeNichtErreicht 1960 2025 = true ∧ ktnEndeNichtErreicht 1960 2026 = false := by
  decide

example : ktnAufnahme 30 = .ja := by decide
example : ktnReserveAufWunsch 60 = true := by decide

end AustrianLawLean.KtnFwG.Dienstpflicht
