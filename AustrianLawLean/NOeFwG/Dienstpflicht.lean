/-!
# NÖ Feuerwehrgesetz 2015: aktiver Dienst ab 15, Ende der aktiven Mitgliedschaft mit 65

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (NÖ FG 2015, Gesetzesnummer 20001094), Gesamtfassung abgerufen am 15. Dezember 2026,
letzte Änderung LGBl. Nr. 63/2025. § 40 Abs 3 `LNO40080361` (gültig ab 1. September 2025).

**§ 40 Abs 3 NÖ FG 2015 (Wortlaut, Auszug):** „Aktiven Dienst können Personen ab dem vollendeten 15. Lebensjahr versehen,
sofern sie die notwendige persönliche Eignung besitzen und gegen sie kein Ausschließungsgrund gemäß § 22 NÖ
Landtagswahlordnung 1992, LGBl. 0300, vorliegt. Die aktive Mitgliedschaft endet jedenfalls mit Vollendung des
65. Lebensjahres.“

Modelliert werden das Alter für aktiven Dienst und das Ende der aktiven Mitgliedschaft; die Eignung und die
Ausschließungsgründe sind Tatsachen, die das Modell nicht erhebt.

## Lesarten

* **Vollendung (Lesart):** „ab dem vollendeten 15. Lebensjahr“ und „mit Vollendung des 65. Lebensjahres“ sind
  Altersjahre; das Modell nimmt ganze Jahre und keinen Geburtstag an.
* **Ende der aktiven Mitgliedschaft (Lesart):** Im Alter 64 aktiv, mit Vollendung des 65. Jahres nicht mehr aktiv.

## Nicht modelliert

* Reservemitgliedschaft (§ 40 Abs 3, eigener Satz): Die Heranziehung von Reservemitgliedern zu Diensten ist mit ihrer
  Zustimmung möglich. Nicht modelliert.
* Ausschluss nach § 76 NÖ FG 2015: nicht modelliert.

## Rechtsprechung

LVwG NÖ, AV-236/001-2017 (23. Mai 2017), Punkt 3.1.6, nennt die Altersgrenze des § 40 Abs 3 NÖ FG 2015 (Vollendung
des 65. Lebensjahres) als Voraussetzung dafür, dass der Reservestand nach der Feuerwehrordnung eintritt; eine
vorzeitige Versetzung nach der Feuerwehrordnung bedarf dagegen einer Entscheidung. Die Entscheidung betrifft einen
Ausschluss; ihre Aussage zur Altersgrenze ist Bestätigung des Wortlauts und deshalb nur Quelle, kein Rechtssatz.
Keine gefundene Entscheidung legt die Altersgrenzen selbst über den Wortlaut hinaus aus.

## Befunde

* **Dienst ab 15 (`noe_grenze_15`):** `noeAktivDienst 14 = false`, `noeAktivDienst 15 = true`.
* **Ende mit 65 (`noe_grenze_65`):** Im Alter 64 aktiv, im Alter 65 nicht mehr.
-/

namespace AustrianLawLean.NOeFwG.Dienstpflicht

/-- § 40 Abs 3 NÖ FG 2015: aktiver Dienst ab vollendetem 15. Lebensjahr (ganze Jahre). -/
def noeAktivDienst (alter : Nat) : Bool := decide (15 ≤ alter)

/-- § 40 Abs 3 NÖ FG 2015: aktive Mitgliedschaft endet jedenfalls mit Vollendung des 65. Lebensjahres (ganze Jahre). -/
def noeAktiv (alter : Nat) : Bool := decide (alter < 65)

theorem noe_grenze_15 : noeAktivDienst 14 = false ∧ noeAktivDienst 15 = true := by
  decide

theorem noe_grenze_65 : noeAktiv 64 = true ∧ noeAktiv 65 = false := by
  decide

/-- Aktiver Dienst nur im Altersfenster 15 bis 64. -/
def noeDienstImFenster (alter : Nat) : Bool := noeAktivDienst alter && noeAktiv alter

/-- Definitionsentfaltung (ausgewiesen): `noeDienstImFenster` gilt genau für 15 ≤ a < 65. -/
theorem noeDienstImFenster_iff (a : Nat) : noeDienstImFenster a = true ↔ 15 ≤ a ∧ a < 65 := by
  unfold noeDienstImFenster noeAktivDienst noeAktiv
  simp

example : noeDienstImFenster 15 = true := by decide
example : noeDienstImFenster 65 = false := by decide

end AustrianLawLean.NOeFwG.Dienstpflicht
