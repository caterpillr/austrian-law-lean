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
* **Ende der aktiven Mitgliedschaft (Anwendung):** Im Alter 64 ist das Ende nicht erreicht, mit Vollendung des 65. Jahres erreicht.

## Nicht modelliert

* Reservemitgliedschaft (§ 40 Abs 3, eigener Satz): Die Heranziehung von Reservemitgliedern zu Diensten ist mit ihrer
  Zustimmung möglich. Nicht modelliert.
* Der Ausschluss nach § 76 NÖ FG 2015 steht in `NOeFwG.Mitglieder`.

## Rechtsprechung

LVwG NÖ, AV-236/001-2017 (23. Mai 2017; ECLI:AT:LVWGNI:2017:LVwG.AV.236.001.2017), Punkt 3.1.6, nennt die Altersgrenze des § 40 Abs 3 NÖ FG 2015 (Vollendung
des 65. Lebensjahres) als Voraussetzung dafür, dass der Reservestand nach der Feuerwehrordnung eintritt; eine
vorzeitige Versetzung nach der Feuerwehrordnung bedarf dagegen einer Entscheidung. Die Entscheidung betrifft einen
Ausschluss; ihre Aussage zur Altersgrenze ist Bestätigung des Wortlauts und deshalb nur Quelle, kein Rechtssatz.
Keine gefundene Entscheidung legt die Altersgrenzen selbst über den Wortlaut hinaus aus.

## Befunde

* **Dienst ab 15 (`noe_grenze_15`):** `noeAktivDienst 14 = false`, `noeAktivDienst 15 = true`.
* **Ende mit 65 (`noe_grenze_65`):** Im Alter 64 ist die Altersgrenze des Endes der aktiven Mitgliedschaft noch nicht erreicht, im Alter 65 ist sie erreicht. Ob die Person Mitglied ist, sagt das nicht.
-/

-- Modultabelle: § 40 Abs 3 NÖ FG 2015 (aktiver Dienst ab 15, Ende der aktiven Mitgliedschaft mit 65) | `noe_grenze_15`, `noe_grenze_65`

namespace AustrianLawLean.NOeFwG.Dienstpflicht

/-- § 40 Abs 3 NÖ FG 2015: Altersvoraussetzung für aktiven Dienst, das vollendete 15. Lebensjahr (ganze Jahre; nur die untere Grenze, `true` auch für ein hohes Alter). -/
def noeAktivDienst (alter : Nat) : Bool := decide (15 ≤ alter)

/-- § 40 Abs 3 NÖ FG 2015: Das Ende der aktiven Mitgliedschaft mit Vollendung des 65. Lebensjahres ist noch nicht erreicht (ganze Jahre;
nur die obere Grenze, `true` auch für Kinder: das sagt nichts darüber, ob die Person Mitglied ist). -/
def noeEndeNichtErreicht (alter : Nat) : Bool := decide (alter < 65)

/-- Grenze beidseitig: mit 14 Jahren ist die Altersvoraussetzung für aktiven Dienst nicht erfüllt, mit 15 erfüllt (§ 40 Abs 3 NÖ FG 2015). -/
theorem noe_grenze_15 : noeAktivDienst 14 = false ∧ noeAktivDienst 15 = true := by
  decide

/-- Grenze beidseitig: mit 64 Jahren ist das Ende der aktiven Mitgliedschaft nicht erreicht, mit 65 erreicht (§ 40 Abs 3 NÖ FG 2015). -/
theorem noe_grenze_65 : noeEndeNichtErreicht 64 = true ∧ noeEndeNichtErreicht 65 = false := by
  decide

/-- Aktiver Dienst nur im Altersfenster 15 bis 64. -/
def noeDienstImFenster (alter : Nat) : Bool := noeAktivDienst alter && noeEndeNichtErreicht alter

/-- Definitionsentfaltung (ausgewiesen): `noeDienstImFenster` gilt genau für 15 ≤ a < 65. -/
theorem noeDienstImFenster_iff (a : Nat) : noeDienstImFenster a = true ↔ 15 ≤ a ∧ a < 65 := by
  unfold noeDienstImFenster noeAktivDienst noeEndeNichtErreicht
  simp

example : noeDienstImFenster 15 = true := by decide
example : noeDienstImFenster 65 = false := by decide

end AustrianLawLean.NOeFwG.Dienstpflicht
