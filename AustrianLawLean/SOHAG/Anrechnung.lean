import AustrianLawLean.SHGG.Anrechnung

/-!
# Oberösterreich: Freibetrag und Schonvermögen (§§ 15, 16 Oö. SOHAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Oö. Sozialhilfe-Ausführungsgesetz (Oö.
SOHAG, Gesetzesnummer 20001049) § 15 (`LOO40023705`), § 16 (`LOO40020518`). Ausführung von § 7 Abs 6 und Abs 8
des Sozialhilfe-Grundsatzgesetzes (Modul `SHGG.Anrechnung`).

Zitate:
* **§ 15 Abs 4 Oö. SOHAG:** „Personen, die während des Bezugs von Leistungen der Sozialhilfe eine
  Erwerbstätigkeit aufnehmen, ist ein anrechnungsfreier Freibetrag von 35 % des hieraus erzielten monatlichen
  Nettoeinkommens für eine Dauer von zwölf Monaten einzuräumen, höchstens jedoch im Ausmaß von 20 % des
  Netto-Ausgleichszulagen-Richtsatzes für Alleinstehende.“
* **§ 15 Abs 5 Satz 1 Oö. SOHAG:** „Der Freibetrag nach Abs. 4 kann erst nach Ablauf von 36 Monaten ab dem Ende
  der Bezugsdauer erneut gewährt werden, auch wenn dieser nicht für zwölf Monate in Anspruch genommen
  wurde.“
* **§ 16 Abs 1 Oö. SOHAG:** „Das Vermögen der bezugsberechtigten Person unterliegt dann keiner Anrechnung
  oder Verwertung, 1. wenn dadurch eine Notlage erst ausgelöst, verlängert oder deren Überwindung gefährdet
  werden könnte; 2. wenn dieses der Deckung des unmittelbaren Wohnbedarfs der Person, die Leistungen der
  Sozialhilfe geltend macht oder ihrer unterhaltsberechtigten Angehörigen dient oder 3. soweit das
  verwertbare Vermögen einen Wert von 600 % des Netto-Ausgleichszulagen-Richtsatzes für Alleinstehende nicht
  übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine ausgewertet (siehe `SOHAG/Richtsaetze.lean`).

## Befunde

* **Oberösterreich deckelt den Erwerbsfreibetrag (`freibetrag_nie_ueber_grundsatz`):** Das Grundsatzgesetz
  verlangt „bis zu 35 %“ des Nettoeinkommens; Oberösterreich gewährt 35 %, aber höchstens 20 % des
  Basiswerts. Der oberösterreichische Freibetrag ist daher nie höher als der des Grundsatzgesetzes
  (`freibetrag_gedeckelt`). Bei einem Basiswert von 1 000 Euro stößt er ab einem Nettoeinkommen von rund
  571 Euro an die Grenze von 200 Euro (`freibetrag_grenze_beispiel`).
* **Schonvermögen wie im Grundsatzgesetz (`schonvermoegen_wie_grundsatz`):** 600 % des Basiswerts, im Modell
  als Freibetrag angerechnet (Modellannahme siehe `SHGG/Anrechnung.lean`).
* **36 Monate Sperre (`wiederholung_nach_36_monaten`):** Der Freibetrag kann erst 36 Monate nach dem Ende
  der Bezugsdauer wieder gewährt werden (ohne die Härtefälle des Abs 5 Satz 2 und 3).

**Annahmen:** Der Basiswert (Netto-Ausgleichszulagen-Richtsatz) ist Parameter. Monate werden ganz
gezählt; „Ende der Bezugsdauer“ ist der Monat, in dem der Freibetrag zuletzt galt.

## Nicht modelliert

* Die Ausnahmen von der 36-Monats-Sperre (§ 15 Abs 5 Satz 2 und 3), die Anrechnungsausnahmen des § 15 Abs 1
  bis 3 im Einzelnen, Wohnvermögen und die grundbücherliche Sicherstellung (§ 16 Abs 2), der Einsatz des
  Vermögens zur Vermeidung von Notlagen (Abs 1 Z 1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SOHAG.Anrechnung

open SHGG.Anrechnung

/-- § 15 Abs 4 Oö. SOHAG: Erwerbsfreibetrag in Cent im Monat `monat` (1 bis 12) nach der Aufnahme: 35 %
    des Nettoeinkommens, höchstens 20 % des Basiswerts. -/
def erwerbsfreibetrag (basis nettoeinkommen monat : Nat) : Nat :=
  min (SHGG.Anrechnung.erwerbsfreibetrag nettoeinkommen monat) (basis * 200 / 1000)

/-- § 16 Abs 1 Z 3 Oö. SOHAG: Schonvermögen, 600 % des Basiswerts. -/
def schonvermoegen (basis : Nat) : Nat := basis * 6

/-- § 15 Abs 5 Satz 1 Oö. SOHAG: Der Freibetrag kann erneut gewährt werden, wenn seit dem Ende der
    Bezugsdauer mindestens 36 Monate vergangen sind. -/
def wiederholungMoeglich (monateSeitEndeBezug : Nat) : Bool := decide (36 ≤ monateSeitEndeBezug)

/-- Beispiele (Basiswert 1 000 Euro): bei 400 Euro netto 140 Euro Freibetrag, bei 800 Euro netto die
    Grenze von 200 Euro, im 13. Monat nichts; Wiederholung nach 35 Monaten nicht, nach 36 schon. -/
example :
    erwerbsfreibetrag 100000 40000 1 = 14000 ∧
    erwerbsfreibetrag 100000 80000 1 = 20000 ∧
    erwerbsfreibetrag 100000 80000 13 = 0 ∧
    wiederholungMoeglich 35 = false ∧ wiederholungMoeglich 36 = true := by
  decide

/-- Befund: Der oberösterreichische Freibetrag ist nie höher als der Höchstwert des Grundsatzgesetzes. -/
theorem freibetrag_nie_ueber_grundsatz (basis netto monat : Nat) :
    erwerbsfreibetrag basis netto monat ≤ SHGG.Anrechnung.erwerbsfreibetrag netto monat := by
  unfold erwerbsfreibetrag; omega

/-- Befund: Der Freibetrag ist nie höher als 20 % des Basiswerts. -/
theorem freibetrag_gedeckelt (basis netto monat : Nat) :
    erwerbsfreibetrag basis netto monat ≤ basis * 200 / 1000 := by
  unfold erwerbsfreibetrag; omega

/-- Befund: Bei einem Basiswert von 1 000 Euro (100 000 Cent) reichen 57 000 Cent netto noch nicht
    an die Grenze von 20 000 Cent, 58 000 Cent aber schon. -/
theorem freibetrag_grenze_beispiel :
    erwerbsfreibetrag 100000 57000 1 = 19950 ∧ erwerbsfreibetrag 100000 58000 1 = 20000 := by
  decide

/-- Befund: Das Schonvermögen ist 600 % des Basiswerts wie im Grundsatzgesetz. -/
theorem schonvermoegen_wie_grundsatz (basis : Nat) : schonvermoegen basis = SHGG.Anrechnung.schonvermoegen basis :=
  rfl

/-- Befund: Die Wiederholung des Freibetrags ist erst nach 36 Monaten möglich. -/
theorem wiederholung_nach_36_monaten (m : Nat) : wiederholungMoeglich m = true ↔ 36 ≤ m := by
  unfold wiederholungMoeglich; simp

end AustrianLawLean.SOHAG.Anrechnung
