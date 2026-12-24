import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Abfallwirtschaftsgesetz 2009: Anzeige der Beseitigung fremder Abfälle (§ 23 Abs 2 bis 6)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 23. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0.
Oö. Abfallwirtschaftsgesetz 2009 (`LOO`, Gesetzesnummer `20000574`). Dokumentnummer von § 23: `LOO40022864`, ab 18. August 2021 (Änderung LGBl. Nr. 86/2021).

Zitate:
* **§ 23 Abs 3 Satz 1 Oö AWG 2009:** „Die Landesregierung hat die Anzeige gemäß Abs. 2 innerhalb einer Frist von 14 Tagen ab Einlangen der vollständigen Anzeige schriftlich zur Kenntnis zu nehmen.“
* **§ 23 Abs 3 Satz 2 Oö AWG 2009:** „Die Wirksamkeit der Anzeige erlischt fünf Jahre nach Ablauf der vierzehntägigen Frist.“
* **§ 23 Abs 4 Satz 2 Oö AWG 2009:** „Die Untersagungsfrist ist gewahrt, wenn die Behörde den Bescheid am letzten Tag der vierzehntägigen Frist nachweisbar versendet.“
* **§ 23 Abs 6 Satz 1 Oö AWG 2009:** „Äußert sich die Landesregierung innerhalb der im Abs. 3 genannten Frist nicht oder wird die Beseitigung nicht untersagt, darf mit der Beseitigung begonnen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS beim Verwaltungsgerichtshof, beim Verfassungsgerichtshof und bei den Landesverwaltungsgerichten, je Rechtssätze und Entscheidungstexte getrennt. Norm ‚AWG OÖ 2009 §23‘: 0 Treffer in allen sechs Abfragen. Suchworte ‚Oö. AWG 2009‘ (‚Oö AWG 2009‘ ebenso): Verwaltungsgerichtshof 9 Rechtssätze und 21 Texte, Verfassungsgerichtshof 0 und 2, Landesverwaltungsgerichte 13 und 13. Suchworte ‚'AWG 2009' UND '§ 23'‘: 0 Treffer. Von den Treffern sind nur die Trefferlisten angesehen, kein Volltext ist gelesen; eine Entscheidung zu § 23 ist dabei nicht aufgefallen.

## Geltungsbeginn

Gelesen: § 29 Inkrafttreten (Monatserster nach der Kundmachung, 1. August 2009) und § 28 Übergangsbestimmungen (Abfallordnungen und Gebührenordnungen bis 31. Dezember 2010 anzupassen; nach § 28 Abs 7 gelten Bewilligungen nach § 33 Oö. AWG 1997 als Kenntnisnahmen nach § 23 Abs 3, für offene Anträge galt eine vierwöchige Frist; beides ist nicht modelliert). Die Anmerkungen zu Abs 3 und 4 nennen LGBl. Nr. 86/2021; die RIS-Fassung von § 23 gilt ab 18. August 2021 (Dokument `LOO40022864`). Die Modelle `untersagungRechtzeitigAm`, `wirksamkeitEndeAm` und `beginnDarf` geben für Anzeigen, deren Einlangen davor liegt, `none`, nie den heutigen Wert. Vor dieser Änderung nicht abgefragt.

## Befunde

* **Der Fristtag ist der 14. Tag nach dem Einlangen (`fristEnde`):** Die Frist läuft ab dem Einlangen der vollständigen Anzeige; der Tag des Einlangens zählt nicht mit (Lesart nach § 32 Abs 1 AVG). Ein Versand am 14. Tag wahrt die Frist, einer am 15. nicht (`ooe_untersagung_grenze`).
* **Fällt der 14. Tag auf einen Samstag, Sonntag oder freien Tag, ist das Ende offen (`verschiebung_offen`):** Der Text sagt nichts dazu. Ob die Verschiebung nach § 33 Abs 2 AVG gilt, bleibt eine Lesart. Das Modell gibt dort `offen` zurück, zwischen dem rechnerischen Tag und dem verschobenen Werktag.
* **Beginn nur nach Fristende oder Mitteilung, und nur fünf Jahre lang (`beginnDarf`, `beginn_erlischt`):** Vor dem Ende der 14 Tage darf ohne Mitteilung nicht begonnen werden. Ist ein Bescheid nach Abs 5 mit Auflagen ergangen, darf erst nach dessen Zustellung begonnen werden (Eingabe `auflagenBescheid`: dann `offen`). Die Untersagung (Eingabe `untersagt`) wird nicht auf ihren Zeitpunkt geprüft.
* **Die Wirksamkeit endet fünf Jahre nach dem Fristende (`wirksamkeitEnde`):** Die Jahrzählung folgt der Klemmregel von `Datum.plusJahre` (vom 29. Februar aus der 28. Februar, Lesart). Fällt der 14. Tag auf einen freien Tag, gibt es zwei Enden (vom 14. Tag und vom nächsten Werktag aus); dazwischen ist offen, ob die Anzeige noch wirkt (`ooe_wirksamkeit_zwei_enden`).
* **Unmögliche Daten:** Liegt der Versand oder der Tag des Beginns vor dem Einlangen, gibt das Modell keine Antwort (`ooe_vor_dem_einlangen`).

**Annahmen (Lesarten):** (1) Die 14 Tage sind Kalendertage, die Frist beginnt am Tag nach dem Einlangen. (2) Das Einlangen ist der Tag, an dem die vollständige Anzeige eingeht; die Vollständigkeit nach Abs 2 Z 1 bis 7 ist Eingabe, nicht geprüft. (3) Der Versand am letzten Tag wahrt die Frist (Abs 4 Satz 2); ob der Bescheid ‚nachweisbar‘ versandt wurde, prüft das Modell nicht.

## Nicht modelliert

Die Abfallarten und Mengen (§ 23 Abs 2 Z 1 bis 7), der Vorrang der Nähe (§ 23 Abs 1), die Auflagen und Befristungen nach Abs 5 und die Wirksamkeit dieses Bescheids (fünf Jahre ab Rechtskraft), der Geltungsbereich (§ 3 Abs 2: unter anderem keine gefährlichen Abfälle), die nachträgliche Untersagung nach Abs 7, die Mengenverordnung nach Abs 8, die Verwaltungsstrafe nach § 25 Abs 1 Z 1 bis 3 (siehe `OoeAWG.Strafen`) und die Übergangsbestimmung § 28. Die Verschiebung nach § 33 Abs 2 AVG ist nicht geregelt und bleibt als Lesart offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 3, 4, 6 Oö AWG 2009 | `fristEnde`, `untersagungRechtzeitig`, `beginnDarf`, `wirksamkeitEnde`

namespace AustrianLawLean.OoeAWG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Frist von 14 Tagen (§ 23 Abs 3 Satz 1) -/

/-- § 23 Abs 3 Satz 1: 14 Tage ab dem Einlangen der vollständigen Anzeige; der Tag des Einlangens zählt nicht mit (Lesart). Das rechnerische Ende ist der 14. Tag danach. -/
def fristEnde (einlangen : Datum) : Datum :=
  einlangen.plusTage 14

/-- § 23 Abs 4 Satz 2: Die Untersagung ist gewahrt, wenn der Bescheid spätestens am Ende der 14 Tage versandt wird. Fällt das Ende auf einen freien Tag, ist die
    Verschiebung nach § 33 Abs 2 AVG eine offene Lesart und das Ergebnis dazwischen `offen`. `none`: Versand vor dem Einlangen ist unmöglich. -/
def untersagungRechtzeitig (einlangen versand : Datum) : Option Wertung :=
  if Datum.lt versand einlangen then none
  else some (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) versand)

/-- § 23 Abs 4 Satz 2, Grenzen: Am 14. Tag nach dem Einlangen ist der Versand noch rechtzeitig, am 15. Tag nicht. Gewählt ist ein Dienstag (3. März 2026), dessen 14. Tag ebenfalls ein Dienstag ist, also ohne Verschiebung. -/
theorem ooe_untersagung_grenze :
    untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = some .ja ∧
      untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ = some .nein := by
  decide

/-- Ein Versand am Tag des Einlangens ist rechtzeitig, einer am Vortag unmöglich. -/
theorem ooe_vor_dem_einlangen :
    untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ = some .ja ∧
      untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = none := by
  decide

/-- Nicht-Leerheit: ein Versand am 10. Tag nach dem Einlangen ist rechtzeitig. -/
example : untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 13⟩ = some .ja := by
  decide

/-- Fällt das rechnerische Ende auf einen Samstag (28. März 2026, Einlangen am 14. März), endet die Frist offen zwischen dem 28. und dem 30. März; am 31. März ist es sicher zu spät. -/
theorem verschiebung_offen :
    untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 28⟩ = some .ja ∧
      untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 29⟩ = some .offen ∧
      untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 30⟩ = some .offen ∧
      untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 31⟩ = some .nein := by
  decide

/-- Die Fassung von § 23 (Frist, Untersagung, Wirksamkeit) gilt ab dem 18. August 2021 (LGBl. Nr. 86/2021). -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2021, 8, 18⟩ stichtag

/-- Wie `untersagungRechtzeitig`, aber nur für Anzeigen, deren Einlangen nach dem 17. August 2021 liegt (Stichtag der Fassung); davor `none`. -/
def untersagungRechtzeitigAm (einlangen versand : Datum) : Option Wertung :=
  if fassungGilt einlangen then untersagungRechtzeitig einlangen versand else none

/-! ## Wirksamkeit der Anzeige (§ 23 Abs 3 Satz 2) -/

/-- § 23 Abs 3 Satz 2: Die Wirksamkeit erlischt fünf Jahre nach Ablauf der vierzehntägigen Frist (Klemmregel von `Datum.plusJahre`, Lesart).
    Fällt der 14. Tag auf einen freien Tag, gibt es zwei Enden: vom 14. Tag und vom nächsten Werktag (§ 33 Abs 2 AVG) aus gerechnet. -/
def wirksamkeitEnde (einlangen : Datum) : Grundlagen.Fristende.Ende :=
  Grundlagen.Fristende.Ende.aus ((fristEnde einlangen).plusJahre 5).toTag
    ((Grundlagen.Fristende.fristendeAvg33 (fristEnde einlangen)).plusJahre 5).toTag

/-- Die Anzeige vom 3. März 2026 wirkt bis zum 17. März 2031: ein Ende, weil der 14. Tag ein Dienstag ist. -/
theorem ooe_wirksamkeit_grenze :
    wirksamkeitEnde ⟨2026, 3, 3⟩ = .am (Datum.toTag ⟨2031, 3, 17⟩) := by
  decide +kernel

/-- Einlangen am 14. März 2026 (14. Tag ein Samstag): zwei Enden, der 28. und der 30. März 2031. -/
theorem ooe_wirksamkeit_zwei_enden :
    wirksamkeitEnde ⟨2026, 3, 14⟩ = .offen (Datum.toTag ⟨2031, 3, 28⟩) (Datum.toTag ⟨2031, 3, 30⟩) := by
  decide +kernel

/-- Wie `wirksamkeitEnde`, aber nur für Anzeigen ab der Fassung vom 18. August 2021; davor `none`. -/
def wirksamkeitEndeAm (einlangen : Datum) : Option Grundlagen.Fristende.Ende :=
  if fassungGilt einlangen then some (wirksamkeitEnde einlangen) else none

/-- Geltungsbeginn der Fassung (Grenze): Einlangen am 17. August 2021 ohne Antwort, am 18. August 2021 mit. -/
theorem ooe_fassung_grenze :
    fassungGilt ⟨2021, 8, 17⟩ = false ∧ fassungGilt ⟨2021, 8, 18⟩ = true ∧
    untersagungRechtzeitigAm ⟨2026, 3, 14⟩ ⟨2026, 3, 28⟩ = some .ja ∧ untersagungRechtzeitigAm ⟨2021, 8, 17⟩ ⟨2021, 8, 20⟩ = none ∧
    wirksamkeitEndeAm ⟨2026, 3, 3⟩ = some (.am (Datum.toTag ⟨2031, 3, 17⟩)) ∧ wirksamkeitEndeAm ⟨2021, 8, 17⟩ = none := by
  decide +kernel

/-! ## Beginn nach Ablauf der Frist (§ 23 Abs 6) -/

/-- § 23 Abs 6 und Abs 3 Satz 2: Mit der Beseitigung darf begonnen werden, wenn die Frist ohne Untersagung abgelaufen ist oder die
    Behörde vorher mitgeteilt hat, dass sie nicht untersagt. Vor dem Fristende ohne Mitteilung: nein. Eine Untersagung (Eingabe
    `untersagt`, Zeitpunkt nicht geprüft): nein. Ein Auflagenbescheid nach Abs 5 (Eingabe `auflagenBescheid`): offen, denn Abs 6 Satz 3
    verlangt dessen Zustellung (nicht modelliert). Nach Ablauf der fünf Jahre ist die Anzeige erloschen: nein; zwischen den beiden Enden
    (`wirksamkeitEnde`) offen. `none` für Anzeigen vor dem 18. August 2021 und für einen Tag vor dem Einlangen. -/
def beginnDarf (einlangen heute : Datum) (untersagt mitgeteilt auflagenBescheid : Bool) : Option Wertung :=
  if !fassungGilt einlangen || Datum.lt heute einlangen then none
  else some (
    if untersagt then .nein
    else if auflagenBescheid then .offen
    else if (wirksamkeitEnde einlangen).frueh < heute.toTag then
      if heute.toTag ≤ (wirksamkeitEnde einlangen).spaet then .offen else .nein
    else if mitgeteilt then .ja
    else match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) heute with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen)

/-- Vor dem Fristende darf ohne Mitteilung nicht begonnen werden, danach ohne Untersagung schon, mit Untersagung nie. -/
theorem beginn_vor_und_nach_frist :
    beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ false false false = some .nein ∧
      beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ false false false = some .ja ∧
      beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ true false false = some .nein := by
  decide +kernel

/-- Die Anzeige erlischt: am 17. März 2031 darf noch begonnen werden, am 18. März 2031 nicht mehr. -/
theorem beginn_erlischt :
    beginnDarf ⟨2026, 3, 3⟩ ⟨2031, 3, 17⟩ false false false = some .ja ∧
      beginnDarf ⟨2026, 3, 3⟩ ⟨2031, 3, 18⟩ false false false = some .nein := by
  decide +kernel

/-- Zwischen den beiden Enden der Wirksamkeit ist offen, ob noch begonnen werden darf; ein Beginn vor dem Einlangen ist keine Frage
    mit Antwort, auch mit Mitteilung. -/
theorem ooe_beginn_grenzen :
    beginnDarf ⟨2026, 3, 14⟩ ⟨2031, 3, 28⟩ false false false = some .ja ∧
      beginnDarf ⟨2026, 3, 14⟩ ⟨2031, 3, 29⟩ false false false = some .offen ∧
      beginnDarf ⟨2026, 3, 14⟩ ⟨2031, 3, 31⟩ false false false = some .nein ∧
      beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 1⟩ false true false = none := by
  decide +kernel

/-- Ränder: am Tag des Einlangens mit Mitteilung ja; am späteren Ende der Wirksamkeit noch offen; am Tag nach dem 14. Tag, wenn dieser
    ein Samstag ist, offen. -/
theorem ooe_beginn_raender :
    beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ false true false = some .ja ∧
      beginnDarf ⟨2026, 3, 14⟩ ⟨2031, 3, 30⟩ false false false = some .offen ∧
      beginnDarf ⟨2026, 3, 14⟩ ⟨2026, 3, 29⟩ false false false = some .offen := by
  decide +kernel

/-- Eine Mitteilung vor dem Fristende erlaubt den Beginn sofort. -/
example : beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ false true false = some .ja := by
  decide +kernel

/-- Mit Auflagenbescheid bleibt der Beginn offen; vor der Fassung gibt es keine Antwort. -/
example : beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ false false true = some .offen ∧
    beginnDarf ⟨2015, 3, 3⟩ ⟨2015, 3, 18⟩ false false false = none := by
  decide +kernel

end AustrianLawLean.OoeAWG.Anzeige
