/-!
# Oö. Feuerwehrgesetz 2015: Mitgliedschaft ab 16 und Übertritt in die Reserve

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Feuerwehrgesetz 2015 (Gesetzesnummer 20000798), Gesamtfassung abgerufen am 15. Dezember 2026,
letzte Änderung LGBl. Nr. 44/2026. Dokumentnummern: § 23 `LOO40025506` (gültig ab 1. Dezember 2024),
§ 30 `LOO40025511` (gültig ab 1. Dezember 2024), § 44 `LOO40026882` (gültig ab 1. Juli 2026).

**§ 23 Oö. FWG 2015 (Auszug):** „… das 16. Lebensjahr vollendet haben …“ (Mitgliedschaft in der aktiven Feuerwehr).
**§ 23 Abs 5 Oö. FWG 2015:** „Aktive Feuerwehrmitglieder gelten mit Ablauf des Jahres, in dem sie das 65. Lebensjahr
vollenden, als Feuerwehrmitglieder der Reserve.“

Modelliert werden nur diese beiden Bestimmungen. Das Alter wird in vollendeten Jahren eingegeben. Die Reserve
rechnet mit Kalenderjahren: `geburtsjahr` ist das Jahr, in dem das 65. Lebensjahr vollendet wird, das Modell
rechnet mit `geburtsjahr + 65`.

## Lesarten

* **Vollendung im Kalenderjahr (Lesart):** „mit Ablauf des Jahres, in dem sie das 65. Lebensjahr vollenden“ wird so
  gelesen, dass die Reserve erst mit dem 1. Jänner des Folgejahres gilt. Das Modell rechnet nur mit Kalenderjahren;
  der Tag der Geburt geht nicht ein.
* **Mitgliedschaft ab 16 (Anwendung):** Das Modell prüft nur das Alter, nicht die übrigen Voraussetzungen des § 23
  (Eignung, Aufnahme durch die Feuerwehr).

## Nicht modelliert

* § 23 Abs 4 (Jugendgruppe bis zum 16. Lebensjahr, zur Ausbildung): nicht modelliert; kein Eintritt in den aktiven Dienst.
* § 30 Abs 9 (Betriebsfeuerwehren, Übertritt in den Ruhestand): nicht modelliert. § 30 regelt nur Betriebsfeuerwehren;
  die allgemeine Regel des § 23 bleibt hier maßgeblich.
* § 44 (Funktionäre, Ablauf des Jahres des 65. Lebensjahres): nicht modelliert.

## Rechtsprechung

Keine gefundene Entscheidung des VwGH oder LVwG OÖ legt § 23 Abs 5 aus. Die Suche im RIS (Suchwort „Feuerwehrgesetz“)
ergab keine Entscheidung zu dieser Altersgrenze. Das Modell folgt dem Wortlaut.

## Befunde

* **Mitgliedschaft ab 16 (`ooe_grenze_16`):** `ooeMitglied 15 = false`, `ooeMitglied 16 = true`.
* **Reserve erst im Folgejahr, für jedes Geburtsjahr (`ooe_reserve_allgemein`):** Im Jahr `g + 65` ist die Reserve noch
  nicht erreicht, im Jahr `g + 66` ist sie erreicht; das gilt für jedes `g`. Das Beispiel `ooe_reserve_grenze` zeigt es
  für das Geburtsjahr 1960.
* **Allgemein (`ooeReserve_iff`):** `ooeReserve g j = true ↔ g + 65 < j`.
-/

namespace AustrianLawLean.OoeFwG.Dienstpflicht

/-- § 23 Oö. FWG 2015: aktive Mitgliedschaft nur ab Vollendung des 16. Lebensjahres (Anwendung, nur das Alter; ganze Jahre). -/
def ooeMitglied (alter : Nat) : Bool := decide (16 ≤ alter)

/-- § 23 Abs 5 Oö. FWG 2015: Reserve ab 1. Jänner des Jahres nach dem Jahr, in dem das 65. Lebensjahr vollendet wird
(Lesart: Kalenderjahre, Tag der Geburt geht nicht ein). -/
def ooeReserve (geburtsjahr jahr : Nat) : Bool := decide (geburtsjahr + 65 < jahr)

/-- Definitionsentfaltung (ausgewiesen): die Reserve nach `ooeReserve` gilt genau ab dem Jahr `g + 66`. -/
theorem ooeReserve_iff (g j : Nat) : ooeReserve g j = true ↔ g + 65 < j := by
  unfold ooeReserve
  simp

theorem ooe_grenze_16 : ooeMitglied 15 = false ∧ ooeMitglied 16 = true := by
  decide

/-- Für jedes Geburtsjahr: im Jahr der Vollendung des 65. Lebensjahres noch nicht Reserve, im Folgejahr Reserve. -/
theorem ooe_reserve_allgemein (g : Nat) :
    ooeReserve g (g + 65) = false ∧ ooeReserve g (g + 66) = true := by
  constructor
  · unfold ooeReserve
    simp
  · unfold ooeReserve
    simp

/-- Beispiel zu `ooe_reserve_allgemein`: Geburtsjahr 1960, im Jahr 2025 noch aktiv, ab 2026 Reserve. -/
theorem ooe_reserve_grenze : ooeReserve 1960 2025 = false ∧ ooeReserve 1960 2026 = true := by
  decide

example : ooeMitglied 16 = true := by decide
example : ooeReserve 1960 2026 = true := by decide

end AustrianLawLean.OoeFwG.Dienstpflicht
