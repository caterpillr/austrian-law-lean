import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Verständigung des Vorsitzenden des Schöffengerichts nach der Entscheidung über Nichtigkeitsbeschwerde oder Berufung (§ 296a StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 296a (`NOR40093290`).

Das Modul rechnet, **wann der Oberste Gerichtshof oder das Oberlandesgericht den Vorsitzenden des Schöffengerichts verständigen muss** (§ 296a: nach der Entscheidung über eine Nichtigkeitsbeschwerde oder Berufung ist an dem in Untersuchungshaft angehaltenen Angeklagten eine Freiheitsstrafe oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme zu vollziehen oder der Angeklagte in Freiheit zu setzen; ausgenommen die Entscheidung bei einem Gerichtstag in Anwesenheit des Angeklagten, aber nur im Fall der Freilassung) und **wann die Verständigung dem Satz entspricht** (‚sogleich‘, ‚erforderliche Angaben‘ angeschlossen).

* **§ 296a StPO:**
  * § 296a Satz 1: „Ist nach der Entscheidung über eine Nichtigkeitsbeschwerde oder Berufung“
  * § 296a Z 1: „an dem in Untersuchungshaft angehaltenen Angeklagten eine Freiheitsstrafe oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme zu vollziehen oder“
  * § 296a Z 2: „der Angeklagte in Freiheit zu setzen,“
  * § 296a Schlussteil: „so hat der Oberste Gerichtshof oder das Oberlandesgericht den Vorsitzenden des Schöffengerichtes davon sogleich unter Anschluß der erforderlichen Angaben zu verständigen, es sei denn, daß im Falle der Z. 2 die Entscheidung bei einem Gerichtstag in Anwesenheit des Angeklagten ergeht (§ 396).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 296a: 0 Treffer. 0 Treffer heißt nur, dass unter der Norm ‚StPO §296a‘ im RIS nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung (keine Rechtsprechung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Es sei denn, daß im Falle der Z. 2‘ (Schlussteil):** Die Ausnahme steht ausdrücklich nur beim Fall der Z 2 (Freilassung). Das Modell wendet sie deshalb nicht auf den Fall der Z 1 (Vollzug) an: Ist zugleich ein Vollzug zu veranlassen, bleibt die Verständigung auch bei einem Gerichtstag in Anwesenheit des Angeklagten Pflicht (`verstaendigungPflicht_beispiele`).
* **‚Sogleich‘ und ‚erforderliche Angaben‘ (Schlussteil):** Beides sind Wertungen und Eingaben (`verstaendigungEntspricht`); der Text nennt weder eine Frist noch eine Rechtsfolge für eine verspätete oder unvollständige Verständigung, das Modell macht daraus keine Ausschlussnorm.
* **‚Entscheidung über eine Nichtigkeitsbeschwerde oder Berufung‘ (Satz 1):** Das Modell rechnet die Pflicht nur für Entscheidungen über eine Nichtigkeitsbeschwerde oder eine Berufung; für eine Entscheidung über ein anderes Rechtsmittel sagt der Text nichts, das Modell gibt dort ‚nicht geregelt‘ und schließt die Pflicht nicht aus (kein Umkehrschluss).

## Befunde

* **Pflicht (`verstaendigungPflicht_beispiele`):** Nach einer Entscheidung des Obersten Gerichtshofs oder des Oberlandesgerichts über Nichtigkeitsbeschwerde oder Berufung besteht die Pflicht zur Verständigung, wenn Vollzug zu veranlassen oder der Angeklagte freizulassen ist; bei einem Gerichtstag in Anwesenheit des Angeklagten entfällt sie nur im Fall der Freilassung.
* **Entsprechen (`verstaendigungEntspricht_beispiele`):** Die Verständigung entspricht dem Satz, wenn sie sogleich erfolgt und die erforderlichen Angaben angeschlossen sind; steht eines davon offen, bleibt es offen.

**Annahmen:** Die Wertungen (‚sogleich‘, ‚erforderliche Angaben‘) und die Tatsachen (Untersuchungshaft, Vollzug, Freilassung, Gerichtstag in Anwesenheit) sind Eingaben. Gerichtstag und Anwesenheit nach § 396 sind nicht gerechnet, nur als Eingabe geführt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 8 Mutanten, 7 gültig, 6 getötet, 1 überlebt, 1 ungültig. Der Überlebende vertauscht in `verstaendigungEntspricht` die Operanden von `Wertung.und` (kommutativ, auch mit ‚offen‘); er ist gleichwertig.

## Nicht modelliert

Keine Stelle ausgenommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 296a StPO | `verstaendigungPflicht_beispiele`, `verstaendigungEntspricht_beispiele`

namespace AustrianLawLean.StPO.VerstaendigungVorsitzenderHaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Das Gericht, das über das Rechtsmittel entscheidet. -/
inductive Entscheidungsgericht296a where
  | obersterGerichtshof
  | oberlandesgericht
  /-- Ein anderes Gericht (der Satz nennt es nicht). -/
  | anderes
  deriving DecidableEq, Repr

/-- Das Rechtsmittel, über das entschieden wurde. -/
inductive Rechtsmittel296a where
  | nichtigkeitsbeschwerde
  | berufung
  /-- Ein anderes Rechtsmittel (der Satz nennt es nicht). -/
  | anderes
  deriving DecidableEq, Repr

/-- § 296a Satz 1, Z 1, Z 2 und Schlussteil, erster Teil: Ist nach der Entscheidung über eine Nichtigkeitsbeschwerde oder Berufung an dem in Untersuchungshaft angehaltenen Angeklagten eine Freiheitsstrafe oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme zu vollziehen (Z 1) oder der Angeklagte in Freiheit zu setzen (Z 2), so hat der Oberste Gerichtshof oder das Oberlandesgericht den Vorsitzenden des Schöffengerichts zu verständigen, es sei denn, dass im Fall der Z 2 die Entscheidung bei einem Gerichtstag in Anwesenheit des Angeklagten ergeht (§ 396). Die Pflicht besteht (`besteht`), wenn der Oberste Gerichtshof oder das Oberlandesgericht über Nichtigkeitsbeschwerde oder Berufung entschieden hat und Z 1 oder Z 2 vorliegt; die Ausnahme gilt nur im Fall der Z 2 (Freilassung ohne zugleich zu veranlassenden Vollzug) und lässt die Pflicht entfallen (`ausgeschlossen`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p296a/t1/satz1
    * @key p296a/z1
    * @key p296a/z2
    * @key p296a/s1 -/
def verstaendigungPflicht (g : Entscheidungsgericht296a) (r : Rechtsmittel296a) (vollzugZuVeranlassenAnUntersuchungshaeftling inFreiheitZuSetzen gerichtstagInAnwesenheitDesAngeklagten : Bool) : Ausgang :=
  if g = .anderes || r = .anderes then .nichtGeregelt
  else if vollzugZuVeranlassenAnUntersuchungshaeftling then .besteht
  else if inFreiheitZuSetzen then (if gerichtstagInAnwesenheitDesAngeklagten then .ausgeschlossen else .besteht)
  else .nichtGeregelt

/-- § 296a Schlussteil, zweiter Teil: Die Verständigung ‚sogleich unter Anschluß der erforderlichen Angaben‘ entspricht dem Satz, wenn beides zutrifft (`besteht`); steht eines offen, bleibt es `offen`; sonst sagt der Satz nichts (`nichtGeregelt`, eine Ordnungsvorschrift ohne genannte Rechtsfolge). Beide Wertungen sind Eingaben.
    * @key p296a/s1 -/
def verstaendigungEntspricht (sogleich erforderlicheAngabenAngeschlossen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und sogleich erforderlicheAngabenAngeschlossen)

/-- Beispiele zu § 296a: Pflicht bei Vollzug und bei Freilassung; Ausnahme nur bei Freilassung mit Gerichtstag in Anwesenheit; Vollzug geht vor; andere Gerichte und andere Rechtsmittel sagen nichts. -/
theorem verstaendigungPflicht_beispiele :
    verstaendigungPflicht .obersterGerichtshof .nichtigkeitsbeschwerde true false false = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true false false = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung false true false = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung false true true = .ausgeschlossen ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true true = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true false true = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung false false false = .nichtGeregelt ∧
    verstaendigungPflicht .anderes .berufung true false false = .nichtGeregelt ∧
    verstaendigungPflicht .obersterGerichtshof .anderes false true false = .nichtGeregelt := by
  decide

/-- Beispiele zur Beschaffenheit der Verständigung. -/
theorem verstaendigungEntspricht_beispiele :
    verstaendigungEntspricht .ja .ja = .besteht ∧ verstaendigungEntspricht .ja .nein = .nichtGeregelt ∧
    verstaendigungEntspricht .nein .ja = .nichtGeregelt ∧ verstaendigungEntspricht .ja .offen = .offen ∧
    verstaendigungEntspricht .offen .ja = .offen ∧ verstaendigungEntspricht .nein .offen = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerstaendigungVorsitzenderHaft
