/-!
# Kärntner Feuerwehrgesetz 2021: Aufnahme 15 bis 60, Ende der aktiven Mitgliedschaft mit 65, Reserve auf Wunsch ab 55

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Feuerwehrgesetz 2021 (K-FWG 2021, Gesetz vom 18. März 2021 über das Feuerwehrwesen in Kärnten;
Gesetzesnummer 20000381), Gesamtfassung abgerufen am 15. Dezember 2026, letzte Änderung LGBl. Nr. 53/2025.
§ 6 `LKT40020510` (gültig ab 1. August 2025), § 8 `LKT40015519` (gültig ab 1. April 2021), § 9 `LKT40015520`
(gültig ab 1. April 2021).

**§ 8 K-FWG 2021 (Auszug):** „… das 15. Lebensjahr vollendet und das 60. Lebensjahr noch nicht überschritten hat.“
**§ 9 Abs 1 K-FWG 2021 (Auszug):** „Die aktive Mitgliedschaft in einer Feuerwehr endet jedenfalls mit dem Ablauf des
Jahres, in dem das Mitglied das 65. Lebensjahr vollendet. Mit seiner Zustimmung gilt das Mitglied der Feuerwehr danach
bis zum Ablauf des Jahres, in dem es das 70. Lebensjahr vollendet, als Mitglied der Reserve.“
**§ 6 K-FWG 2021 (Auszug):** „… über Wunsch eines aktiven Mitgliedes, das das 55. Lebensjahr vollendet hat, die
Überstellung in die Gruppe der Mitglieder der Reserve …“

Modelliert werden die Altersgrenzen der Aufnahme, das Ende der aktiven Mitgliedschaft (Kalenderjahr) und die
Überstellung auf Wunsch. Die übrigen Voraussetzungen und das Verfahren sind nicht modelliert.

## Lesarten

* **„Das 60. Lebensjahr noch nicht überschritten“ (Lesart):** Das Modell liest es so, dass das Alter 60 noch zur
  Aufnahme zählt (Alter `≤ 60`), das Alter 61 nicht. Der Wortlaut ließe auch „vor Vollendung des 60.“ zu; dann wäre
  das Alter 60 ausgeschlossen. Die Grenze ist ausgewiesen und offen.
* **Ende der aktiven Mitgliedschaft (Lesart):** Wie in Oberösterreich rechnet das Modell mit Kalenderjahren: aktiv bis
  zum Ablauf des Jahres `g + 65`, nicht mehr im Jahr `g + 66`.
* **Überstellung auf Wunsch (Anwendung):** Das Modell prüft nur das Alter 55; die übrige Voraussetzung (Bereitschaft
  oder körperliche oder geistige Fähigkeit) ist eine Tatsache und wird nicht erhoben.

## Nicht modelliert

* § 9 Abs 1, Reserve mit Zustimmung bis zum Ablauf des Jahres des 70. Lebensjahres: nicht modelliert.
* § 10 (Ruhen und Ende der Mitgliedschaft aus anderen Gründen) und die Datenschutzbestimmung über die Löschung von
  Daten (die dort genannte Altersgrenze 60 betrifft die Datenlöschung, nicht die Mitgliedschaft): nicht modelliert.
* Überstellung von Amts wegen und Ausschluss: nicht modelliert.

## Rechtsprechung

Keine gefundene Entscheidung des VwGH oder LVwG Ktn zu § 6, § 8 oder § 9 K-FWG 2021 (Suche im RIS am 15. Dezember 2026).
Das Modell folgt dem Wortlaut.

## Befunde

* **Aufnahme-Fenster 15 bis 60 (`ktn_grenzen`):** `ktnAufnahme 14 = false`, `ktnAufnahme 15 = true`,
  `ktnAufnahme 60 = true`, `ktnAufnahme 61 = false`. Die obere Grenze hängt an der Lesart oben.
* **Reserve auf Wunsch ab 55 (`ktn_reserve_grenze`):** Das Alter 54 ist nicht erreicht, 55 erreicht.
* **Ende der aktiven Mitgliedschaft (`ktn_aktiv_grenze`):** Im Jahr `g + 65` noch aktiv, im Jahr `g + 66` nicht mehr.
-/

namespace AustrianLawLean.KtnFwG.Dienstpflicht

/-- § 8 K-FWG 2021 (Lesart: Alter 15 bis einschließlich 60, ganze Jahre). -/
def ktnAufnahme (alter : Nat) : Bool := decide (15 ≤ alter) && decide (alter ≤ 60)

/-- § 6 K-FWG 2021: Überstellung in die Reserve auf Wunsch eines Mitglieds ab vollendetem 55. Lebensjahr. -/
def ktnReserveAufWunsch (alter : Nat) : Bool := decide (55 ≤ alter)

/-- § 9 Abs 1 K-FWG 2021: aktive Mitgliedschaft bis zum Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wird
(Lesart: Kalenderjahre, `g` ist das Geburtsjahr). -/
def ktnAktiv (geburtsjahr jahr : Nat) : Bool := decide (jahr ≤ geburtsjahr + 65)

theorem ktn_grenzen :
    ktnAufnahme 14 = false ∧ ktnAufnahme 15 = true ∧ ktnAufnahme 60 = true ∧ ktnAufnahme 61 = false := by
  decide

theorem ktn_reserve_grenze : ktnReserveAufWunsch 54 = false ∧ ktnReserveAufWunsch 55 = true := by
  decide

theorem ktn_aktiv_grenze : ktnAktiv 1960 2025 = true ∧ ktnAktiv 1960 2026 = false := by
  decide

example : ktnAufnahme 30 = true := by decide
example : ktnReserveAufWunsch 60 = true := by decide

end AustrianLawLean.KtnFwG.Dienstpflicht
