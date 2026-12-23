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

Keine Entscheidung zu § 23 Oö AWG 2009 gefunden. Abgefragt am 23. Dezember 2026 im RIS mit dem Suchbegriff „Abfallwirtschaftsgesetz“: VwGH 0 Treffer (Rechtssätze und Entscheidungstexte); Landesverwaltungsgerichte 6 Treffer in den Rechtssätzen und 4 in den Entscheidungstexten, alle aus Burgenland oder zum Bundesgesetz (AWG 2002). Die Justiz ist für dieses Verwaltungsrecht nicht abgefragt. Die Modelle dieser Datei enthalten die ausgewiesenen Lesarten (siehe Annahmen). Auch die Suchworte ‚Oö. AWG 2009‘ und ‚Oö AWG 2009‘ (VwGH, VfGH, Landesverwaltungsgerichte, 24. Dezember 2026) ergaben keinen Treffer.

## Geltungsbeginn

Gelesen: § 29 Inkrafttreten (Monatserster nach der Kundmachung, 1. August 2009) und § 28 Übergangsbestimmungen (Abfallordnungen und Gebührenordnungen bis 31. Dezember 2010 anzupassen; nach § 28 Abs 7 gelten Bewilligungen nach § 33 Oö. AWG 1997 als Kenntnisnahmen nach § 23 Abs 3, für offene Anträge galt eine vierwöchige Frist; beides ist nicht modelliert). Die Anmerkungen zu Abs 3 und 4 nennen LGBl. Nr. 86/2021; die RIS-Fassung von § 23 gilt ab 18. August 2021 (Dokument `LOO40022864`). Die Modelle `untersagungRechtzeitigAm`, `wirksamkeitEndeAm` und `beginnDarf` geben für Anzeigen, deren Einlangen davor liegt, `none`, nie den heutigen Wert. Vor dieser Änderung nicht abgefragt.

## Befunde

* **Der Fristtag ist der 14. Tag nach dem Einlangen (`fristEnde`):** Die Frist läuft ab dem Einlangen der vollständigen Anzeige; der Tag des Einlangens zählt nicht mit (Lesart nach dem Muster der Fristberechnung; die Vorschrift selbst ist hier nicht gelesen). Am 14. Tag ist die Untersagung noch gewahrt, am 15. nicht mehr, wenn der Bescheid nicht schon früher versandt wurde (`untersagung_grenze`).
* **Fällt der 14. Tag auf einen Samstag, Sonntag oder freien Tag, ist das Ende offen (`verschiebung_offen`):** Der Text sagt nichts dazu. Ob die Verschiebung nach § 33 Abs 2 AVG gilt, bleibt eine Lesart. Das Modell gibt dort `offen` zurück, zwischen dem rechnerischen Tag und dem verschobenen Werktag.
* **Beginn nur nach Fristende oder Mitteilung, und nur fünf Jahre lang (`beginnDarf`, `beginn_erlischt`):** Vor dem Ende der 14 Tage darf ohne Mitteilung nicht begonnen werden. Ist ein Bescheid nach Abs 5 mit Auflagen ergangen, darf erst nach dessen Zustellung begonnen werden (Eingabe `auflagenBescheid`: dann `offen`). Die Untersagung (Eingabe `untersagt`) wird nicht auf ihren Zeitpunkt geprüft.
* **Die Wirksamkeit endet fünf Jahre nach dem rechnerischen Fristende (`wirksamkeitEnde`):** Die Jahrzählung folgt der Klemmregel von `Datum.plusJahre` (am 29. Februar wird der 28. Februar genommen, Lesart). Das Ende rechnet vom unverschobenen 14. Tag; fällt dieser auf einen freien Tag, ist die Verschiebung hier nicht berücksichtigt. Bewiesen ist nur das Beispiel vom 3. März 2026, kein Allsatz.

**Annahmen (Lesarten):** (0) „nachweisbar“ aus Abs 4 wird nicht geprüft; die Versandzeit ist eine Tatfrage. (1) Die 14 Tage sind Kalendertage, die Frist beginnt am Tag nach dem Einlangen. (2) Das Einlangen ist der Tag, an dem die vollständige Anzeige eingeht; die Vollständigkeit nach Abs 2 Z 1 bis 7 ist Eingabe, nicht geprüft. (3) Die Untersagung nach Abs 4 wird als Bescheid versandt; ob der Versand am letzten Tag früh genug ist, ist eine Tatfrage, die das Modell als Eingabe nimmt.

## Nicht modelliert

Die Abfallarten und Mengen (§ 23 Abs 2 Z 1 bis 7), der Vorrang der Nähe (§ 23 Abs 1), die Auflagen und Befristungen nach Abs 5 und die Wirksamkeit dieses Bescheids (fünf Jahre ab Rechtskraft), der Geltungsbereich (§ 3 Abs 2: unter anderem keine gefährlichen Abfälle), die nachträgliche Untersagung nach Abs 7, die Mengenverordnung nach Abs 8, die Verwaltungsstrafe nach § 25 Abs 1 Z 1 bis 3 (siehe `OoeAWG.Strafen`) und die Übergangsbestimmung § 28. Die Verschiebung nach § 33 Abs 2 AVG ist nicht geregelt und bleibt als Lesart offen. Ob das Versanddatum oder der Zugang zählt, sagt der Text nicht; das Modell nimmt den Versand (Abs 4 Satz 2) als Tatfrage.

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

/-- Die Untersagung ist gewahrt, wenn der Bescheid am rechnerischen Ende versandt wird (§ 23 Abs 4 Satz 2); fällt das Ende auf einen freien Tag, ist die Verschiebung nach § 33 Abs 2 AVG eine offene Lesart und das Ergebnis dort `offen`. -/
def untersagungRechtzeitig (einlangen versand : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) versand

/-- § 23 Abs 4 Satz 2, Grenzen: Am 14. Tag nach dem Einlangen ist der Versand noch rechtzeitig, am 15. Tag nicht. Gewählt ist ein Dienstag (3. März 2026), dessen 14. Tag ebenfalls ein Dienstag ist, also ohne Verschiebung. -/
theorem untersagung_grenze :
    untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja ∧
      untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ = .nein := by
  decide

/-- Ein früher Versand ist rechtzeitig; ein Versand am Einlangenstag selbst ebenso (Nachbarwert zum Fristbeginn). -/
theorem untersagung_frueh :
    untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 4⟩ = .ja := by
  decide

/-- Nicht-Leerheit: ein Versand am 10. Tag nach dem Einlangen ist rechtzeitig. -/
example : untersagungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 13⟩ = .ja := by
  decide

/-- Fällt das rechnerische Ende auf einen Samstag (28. März 2026, Einlangen am 14. März), endet die Frist offen zwischen dem 28. und dem 30. März; am 31. März ist es sicher zu spät. -/
theorem verschiebung_offen :
    untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 28⟩ = .ja ∧
      untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 29⟩ = .offen ∧
      untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 30⟩ = .offen ∧
      untersagungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide

/-- Die Fassung von § 23 (Frist, Untersagung, Wirksamkeit) gilt ab dem 18. August 2021 (LGBl. Nr. 86/2021). -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2021, 8, 18⟩ stichtag

/-- Wie `untersagungRechtzeitig`, aber nur für Anzeigen, deren Einlangen nach dem 17. August 2021 liegt (Stichtag der Fassung); davor `none`. -/
def untersagungRechtzeitigAm (einlangen versand : Datum) : Option Wertung :=
  if fassungGilt einlangen then some (untersagungRechtzeitig einlangen versand) else none

/-! ## Beginn nach Ablauf der Frist (§ 23 Abs 6) -/

/-! ## Wirksamkeit der Anzeige (§ 23 Abs 3 Satz 2) -/

/-- § 23 Abs 3 Satz 2: Die Wirksamkeit erlischt fünf Jahre nach Ablauf der vierzehntägigen Frist (Klemmregel von `Datum.plusJahre`, Lesart). -/
def wirksamkeitEnde (einlangen : Datum) : Datum :=
  (fristEnde einlangen).plusJahre 5

/-- Grenzen der Wirksamkeit: Die Anzeige vom 3. März 2026 wirkt bis zum 17. März 2031 einschließlich, nicht mehr am 18. März 2031. -/
theorem wirksamkeit_grenze :
    wirksamkeitEnde ⟨2026, 3, 3⟩ = ⟨2031, 3, 17⟩ ∧
      (Datum.le ⟨2031, 3, 17⟩ (wirksamkeitEnde ⟨2026, 3, 3⟩) = true) ∧
      (Datum.le ⟨2031, 3, 18⟩ (wirksamkeitEnde ⟨2026, 3, 3⟩) = false) := by
  decide

/-- Wie `wirksamkeitEnde`, aber nur für Anzeigen ab der Fassung vom 18. August 2021; davor `none`. -/
def wirksamkeitEndeAm (einlangen : Datum) : Option Datum :=
  if fassungGilt einlangen then some (wirksamkeitEnde einlangen) else none

/-! ## Beginn nach Ablauf der Frist (§ 23 Abs 6) -/

/-- § 23 Abs 6 und Abs 3 Satz 2: Mit der Beseitigung darf begonnen werden, wenn die Frist ohne Untersagung abgelaufen ist oder die
    Behörde vorher mitgeteilt hat, dass sie nicht untersagt. Vor dem Fristende ohne Mitteilung: nein. Eine Untersagung (Eingabe
    `untersagt`, Zeitpunkt nicht geprüft): nein. Ein Auflagenbescheid nach Abs 5 (Eingabe `auflagenBescheid`): offen, denn Abs 6 Satz 3
    verlangt dessen Zustellung (nicht modelliert). Nach Ablauf der fünf Jahre ist die Anzeige erloschen: nein; hängt das Ende an der
    Verschiebung eines freien 14. Tages, ist es dazwischen offen. `none` für Anzeigen vor dem 18. August 2021. -/
def beginnDarf (einlangen heute : Datum) (untersagt mitgeteilt auflagenBescheid : Bool) : Option Wertung :=
  if !fassungGilt einlangen then none
  else some (
    if untersagt then .nein
    else if auflagenBescheid then .offen
    else if !Datum.le heute (wirksamkeitEnde einlangen) then
      if Datum.le heute ((Grundlagen.Fristende.fristendeAvg33 (fristEnde einlangen)).plusJahre 5) then .offen else .nein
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

/-- Eine Mitteilung vor dem Fristende erlaubt den Beginn sofort. -/
example : beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ false true false = some .ja := by
  decide +kernel

/-- Mit Auflagenbescheid bleibt der Beginn offen; vor der Fassung gibt es keine Antwort. -/
example : beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ false false true = some .offen ∧
    beginnDarf ⟨2015, 3, 3⟩ ⟨2015, 3, 18⟩ false false false = none := by
  decide +kernel

end AustrianLawLean.OoeAWG.Anzeige
