/-!
# Steiermärkisches Feuerwehrgesetz (StFWG): Dienst ab 15 und Ende mit 70

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Feuerwehrgesetz – StFWG (Gesetz vom 13. Dezember 2011 über die Feuerwehren in der
Steiermark; Gesetzesnummer 20000048), Gesamtfassung abgerufen am 15. Dezember 2026, letzte Änderung LGBl. Nr. 79/2026.
§ 6 Abs 2 `LST40036512` (gültig ab 20. August 2026).

**§ 6 Abs 2 StFWG (Wortlaut, Auszug):** „Dienst als aktive Mitglieder können Personen ab dem vollendeten 15. Lebensjahr
versehen, die körperlich und geistig zum Feuerwehrdienst geeignet sind und gegen die kein Ausschließungsgrund im Sinne
des § 22 der Landtags-Wahlordnung 2004 … vorliegt. Die aktive Mitgliedschaft endet jedenfalls mit Vollendung des
70. Lebensjahres.“

Modelliert werden nur das Alter (ab vollendetem 15. Lebensjahr; Ende mit Vollendung des 70.). Die übrigen
Voraussetzungen (Eignung, Ausschließungsgründe) sind Tatsachen, die im Modell nicht erhoben werden.

## Lesarten

* **Vollendung (Lesart):** „ab dem vollendeten 15. Lebensjahr“ und „mit Vollendung des 70. Lebensjahres“ werden
  als Altersjahre gelesen; der Tag der Geburt geht nicht ein (ganze Jahre).

## Nicht modelliert

* § 6 Abs 1 (dritte Mitgliedschaftsart „Mitglieder außer Dienst“ und ihre Überstellung nach § 8 Abs 2 Z 6): nicht modelliert.
* Ausschließungsgründe nach § 22 Landtags-Wahlordnung 2004: Tatsachenfrage, nicht im Modell.

## Rechtsprechung

Keine Entscheidung des VwGH oder LVwG Stmk zu § 6 Abs 2 StFWG wurde gefunden (Suche im RIS am 15. Dezember 2026).
Das Modell folgt dem Wortlaut.

## Befunde

* **Dienst ab 15 (`stmk_grenze_15`):** `stmkAktivDienst 14 = false`, `stmkAktivDienst 15 = true`.
* **Ende mit 70 (`stmk_grenze_70`):** Im Alter 69 aktiv, im Alter 70 nicht mehr.
-/

namespace AustrianLawLean.StmkFwG.Dienstpflicht

/-- § 6 Abs 2 StFWG: Dienst als aktives Mitglied ab vollendetem 15. Lebensjahr (ganze Jahre). -/
def stmkAktivDienst (alter : Nat) : Bool := decide (15 ≤ alter)

/-- § 6 Abs 2 StFWG: aktive Mitgliedschaft endet jedenfalls mit Vollendung des 70. Lebensjahres (ganze Jahre). -/
def stmkAktiv (alter : Nat) : Bool := decide (alter < 70)

theorem stmk_grenze_15 : stmkAktivDienst 14 = false ∧ stmkAktivDienst 15 = true := by
  decide

theorem stmk_grenze_70 : stmkAktiv 69 = true ∧ stmkAktiv 70 = false := by
  decide

/-- Dienst nur im Altersfenster 15 bis 69 (beide Grenzen gelten zugleich). -/
def stmkDienstImFenster (alter : Nat) : Bool := stmkAktivDienst alter && stmkAktiv alter

/-- Definitionsentfaltung (ausgewiesen): `stmkDienstImFenster` gilt genau für 15 ≤ a < 70. -/
theorem stmkDienstImFenster_iff (a : Nat) : stmkDienstImFenster a = true ↔ 15 ≤ a ∧ a < 70 := by
  unfold stmkDienstImFenster stmkAktivDienst stmkAktiv
  simp

example : stmkDienstImFenster 15 = true := by decide
example : stmkDienstImFenster 70 = false := by decide

end AustrianLawLean.StmkFwG.Dienstpflicht
