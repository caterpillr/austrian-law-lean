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

* **‚Es sei denn, daß im Falle der Z. 2‘ (Schlussteil):** Die Ausnahme steht ausdrücklich nur beim Fall der Z 2 (Freilassung). Das Modell wendet sie deshalb nur auf einen Fall an, in dem allein Z 2 vorliegt; trifft Z 1 mit Z 2 zusammen, entscheidet die Lesart (nächster Punkt).
* **‚An dem in Untersuchungshaft angehaltenen Angeklagten‘ (Z 1) und Z 2:** Die Anhaltung in Untersuchungshaft ist eine Tatsache und Eingabe für beide Ziffern; Z 2 nennt sie nicht ausdrücklich, setzt sie aber der Sache nach voraus (wer nicht angehalten wird, ist nicht in Freiheit zu setzen). Fehlt sie, sagt der Satz nichts (‚nicht geregelt‘). Bezug zu den Haftmodulen: dieselbe Tatsache steht als Eingabe in `StPO.VollzugUntersuchungshaft` (§ 184 Satz 1 Z 1: `vernehmungInDerAnstalt`); ob die Untersuchungshaft zulässig angeordnet war (`StPO.Haft`, `StPO.HaftHoechstdauer`), ist keine Voraussetzung des § 296a und wird hier nicht gerechnet, eine Rechenbrücke gibt es deshalb nicht.
* **Zusammentreffen von Z 1 und Z 2 (‚Vollzug geht vor‘):** Die Ausnahme steht ‚im Falle der Z. 2‘. Ist bei einem Gerichtstag in Anwesenheit des Angeklagten zugleich ein Vollzug zu veranlassen (Z 1) und der Angeklagte in Freiheit zu setzen (Z 2), sagt der Wortlaut nicht, ob die Ausnahme die Pflicht aus Z 1 mit erfasst. Das ist eine Lesart und Eingabe (Wertung, `nein`: die Pflicht aus Z 1 bleibt, `ja`: die Ausnahme erfasst den ganzen Fall, `offen`: ergebnisoffen), keine feste Regel (`verstaendigungPflicht_beispiele` zeigt alle drei Lesarten).
* **‚Sogleich‘ und ‚erforderliche Angaben‘ (Schlussteil):** Beides sind Wertungen und Eingaben (`verstaendigungEntspricht`); der Text nennt weder eine Frist noch eine Rechtsfolge für eine verspätete oder unvollständige Verständigung, das Modell macht daraus keine Ausschlussnorm.
* **‚Entscheidung über eine Nichtigkeitsbeschwerde oder Berufung‘ (Satz 1):** Das Modell rechnet die Pflicht nur für Entscheidungen über eine Nichtigkeitsbeschwerde oder eine Berufung; für eine Entscheidung über ein anderes Rechtsmittel sagt der Text nichts, das Modell gibt dort ‚nicht geregelt‘ und schließt die Pflicht nicht aus (kein Umkehrschluss).

## Befunde

* **Pflicht (`verstaendigungPflicht_beispiele`):** Nach einer Entscheidung des Obersten Gerichtshofs oder des Oberlandesgerichts über Nichtigkeitsbeschwerde oder Berufung besteht die Pflicht zur Verständigung, wenn Vollzug zu veranlassen oder der Angeklagte freizulassen ist; bei einem Gerichtstag in Anwesenheit des Angeklagten entfällt sie nur im Fall der Freilassung, und nur beim in Untersuchungshaft Angehaltenen; beim Zusammentreffen von Vollzug und Freilassung entscheidet eine Lesart-Eingabe.
* **Entsprechen (`verstaendigungEntspricht_beispiele`):** Die Verständigung entspricht dem Satz, wenn sie sogleich erfolgt und die erforderlichen Angaben angeschlossen sind; steht eines davon offen, bleibt es offen.

**Annahmen:** Die Wertungen (‚sogleich‘, ‚erforderliche Angaben‘) und die Tatsachen (Untersuchungshaft, Vollzug, Freilassung, Gerichtstag in Anwesenheit) sind Eingaben, ebenso die Lesart zum Zusammentreffen von Z 1 und Z 2. Gerichtstag und Anwesenheit nach § 396 sind nicht gerechnet, nur als Eingabe geführt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix): 13 Mutanten, 11 gültig, 10 getötet, 1 überlebt, 2 ungültig. Der Überlebende vertauscht in `verstaendigungEntspricht` die Operanden von `Wertung.und` (kommutativ, auch mit ‚offen‘); er ist gleichwertig. Alle Zweige von `verstaendigungPflicht` (Untersuchungshaft, Vollzug, Zusammentreffen mit dem Gerichtstag und die Lesart) sind durch `verstaendigungPflicht_beispiele` gebunden.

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

/-- § 296a Satz 1, Z 1, Z 2 und Schlussteil, erster Teil: Ist nach der Entscheidung über eine Nichtigkeitsbeschwerde oder Berufung an dem in Untersuchungshaft angehaltenen Angeklagten eine Freiheitsstrafe oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme zu vollziehen (Z 1) oder der Angeklagte in Freiheit zu setzen (Z 2), so hat der Oberste Gerichtshof oder das Oberlandesgericht den Vorsitzenden des Schöffengerichts zu verständigen, es sei denn, dass im Fall der Z 2 die Entscheidung bei einem Gerichtstag in Anwesenheit des Angeklagten ergeht (§ 396).

    Die Anhaltung in Untersuchungshaft ist Eingabe und Voraussetzung beider Ziffern (der Text nennt sie bei Z 1; die Freilassung der Z 2 setzt sie der Sache nach voraus, Annahme); fehlt sie, sagt der Satz nichts (`nichtGeregelt`). Die Pflicht besteht (`besteht`), wenn der Oberste Gerichtshof oder das Oberlandesgericht über Nichtigkeitsbeschwerde oder Berufung entschieden hat und Z 1 oder Z 2 vorliegt; die Ausnahme gilt nach dem Wortlaut im Fall der Z 2 und lässt die Pflicht entfallen (`ausgeschlossen`). Treffen Z 1 und Z 2 zusammen (etwa mehrere Strafen, eine zu vollziehen, in einer Sache freizulassen) bei einem Gerichtstag in Anwesenheit, trägt der Wortlaut keine Antwort: Die Wertung ‚Ausnahme auch beim Zusammentreffen‘ (Lesart, ob die Ausnahme dann den Fall der Z 2 erfasst und die Pflicht entfällt; `nein`: Vollzug geht vor, die Pflicht bleibt) entscheidet, bei `offen` ist das Ergebnis `offen`. Ohne Zusammentreffen ist die Wertung ohne Wirkung. Sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p296a/t1/satz1
    * @key p296a/z1
    * @key p296a/z2
    * @key p296a/s1 -/
def verstaendigungPflicht (g : Entscheidungsgericht296a) (r : Rechtsmittel296a) (inUntersuchungshaftAngehalten vollzugZuVeranlassen inFreiheitZuSetzen gerichtstagInAnwesenheitDesAngeklagten : Bool) (ausnahmeAuchBeiZusammentreffen : Wertung) : Ausgang :=
  if g = .anderes || r = .anderes then .nichtGeregelt
  else if !inUntersuchungshaftAngehalten then .nichtGeregelt
  else if vollzugZuVeranlassen then
    (if inFreiheitZuSetzen && gerichtstagInAnwesenheitDesAngeklagten then
      (match ausnahmeAuchBeiZusammentreffen with
        | .nein => .besteht
        | .ja => .ausgeschlossen
        | .offen => .offen)
    else .besteht)
  else if inFreiheitZuSetzen then (if gerichtstagInAnwesenheitDesAngeklagten then .ausgeschlossen else .besteht)
  else .nichtGeregelt

/-- § 296a Schlussteil, zweiter Teil: Die Verständigung ‚sogleich unter Anschluß der erforderlichen Angaben‘ entspricht dem Satz, wenn beides zutrifft (`besteht`); steht eines offen, bleibt es `offen`; sonst sagt der Satz nichts (`nichtGeregelt`, eine Ordnungsvorschrift ohne genannte Rechtsfolge). Beide Wertungen sind Eingaben.
    * @key p296a/s1 -/
def verstaendigungEntspricht (sogleich erforderlicheAngabenAngeschlossen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und sogleich erforderlicheAngabenAngeschlossen)

/-- Beispiele zu § 296a: Pflicht bei Vollzug und bei Freilassung (nur beim in Untersuchungshaft Angehaltenen); Ausnahme nur bei Freilassung mit Gerichtstag in Anwesenheit; beim Zusammentreffen von Vollzug und Freilassung mit Gerichtstag hängt das Ergebnis an der Lesart (`nein` Vollzug geht vor, `ja` Ausnahme, `offen`); ohne Zusammentreffen ist die Lesart ohne Wirkung; ohne Anhaltung in Untersuchungshaft, bei anderen Gerichten und anderen Rechtsmitteln sagt der Satz nichts. -/
theorem verstaendigungPflicht_beispiele :
    verstaendigungPflicht .obersterGerichtshof .nichtigkeitsbeschwerde true true false false .offen = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true false false .offen = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true false true false .offen = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true false true true .offen = .ausgeschlossen ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true true true .nein = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true true true .ja = .ausgeschlossen ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true true true .offen = .offen ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true true false .offen = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true true false true .offen = .besteht ∧
    verstaendigungPflicht .oberlandesgericht .berufung true false false false .offen = .nichtGeregelt ∧
    verstaendigungPflicht .oberlandesgericht .berufung false true false false .offen = .nichtGeregelt ∧
    verstaendigungPflicht .oberlandesgericht .berufung false false true false .offen = .nichtGeregelt ∧
    verstaendigungPflicht .anderes .berufung true true false false .offen = .nichtGeregelt ∧
    verstaendigungPflicht .obersterGerichtshof .anderes true false true false .offen = .nichtGeregelt := by
  decide

/-- Beispiele zur Beschaffenheit der Verständigung. -/
theorem verstaendigungEntspricht_beispiele :
    verstaendigungEntspricht .ja .ja = .besteht ∧ verstaendigungEntspricht .ja .nein = .nichtGeregelt ∧
    verstaendigungEntspricht .nein .ja = .nichtGeregelt ∧ verstaendigungEntspricht .ja .offen = .offen ∧
    verstaendigungEntspricht .offen .ja = .offen ∧ verstaendigungEntspricht .nein .offen = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerstaendigungVorsitzenderHaft
