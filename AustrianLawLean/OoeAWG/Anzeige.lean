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

Keine Entscheidung zu § 23 Oö AWG 2009 gefunden. Abgefragt am 23. Dezember 2026 im RIS mit dem Suchbegriff „Abfallwirtschaftsgesetz“: VwGH 0 Treffer (Rechtssätze und Entscheidungstexte); Landesverwaltungsgerichte 6 Treffer in den Rechtssätzen und 4 in den Entscheidungstexten, alle aus Burgenland oder zum Bundesgesetz (AWG 2002). Die Justiz ist für dieses Verwaltungsrecht nicht abgefragt. Die Modelle dieser Datei sind Gesetzeswortlaut.

## Geltungsbeginn

Gelesen: § 29 Inkrafttreten (Monatserster nach der Kundmachung, 1. August 2009) und § 28 Übergangsbestimmungen (Abfallordnungen und Gebührenordnungen bis 31. Dezember 2010 anzupassen; für § 23 ohne Wirkung). Die Anmerkungen zu Abs 3, 4 und 5 nennen LGBl. Nr. 86/2021; die RIS-Fassung von § 23 gilt ab 18. August 2021 (Dokument `LOO40022864`). Die Modelle `untersagungRechtzeitigAm` und `fassungGilt` geben für Anzeigen, deren Einlangen davor liegt, `none`, nie den heutigen Wert. Vor dieser Änderung nicht abgefragt.

## Befunde

* **Der Fristtag ist der 14. Tag nach dem Einlangen (`fristEnde`):** Die Frist läuft ab dem Einlangen der vollständigen Anzeige; der Tag des Einlangens zählt nicht mit (Lesart nach § 32 Abs 2 AVG-Muster). Am 14. Tag ist die Untersagung noch gewahrt, am 15. nicht mehr, wenn der Bescheid nicht schon früher versandt wurde (`untersagung_grenze`).
* **Fällt der 14. Tag auf einen Samstag, Sonntag oder freien Tag, ist das Ende offen (`verschiebung_offen`):** Der Text sagt nichts dazu. Ob die Verschiebung nach § 33 Abs 2 AVG gilt, bleibt eine Lesart. Das Modell gibt dort `offen` zurück, zwischen dem rechnerischen Tag und dem verschobenen Werktag.
* **Ohne Untersagung darf nach Fristende begonnen werden (`beginnDarf`):** Die Erlaubnis nach § 23 Abs 6 betrifft nur die Beseitigung nach der Anzeige. Sie sagt nichts über andere Handlungen, über Abfälle aus Oberösterreich und über Auflagen nach § 23 Abs 5.
* **Die Wirksamkeit endet fünf Jahre nach Fristende (`wirksamkeitEnde`):** Die Jahrzählung folgt der Klemmregel von `Datum.plusJahre` (am 29. Februar wird der 28. Februar genommen, Lesart). Der Satz gilt für Anzeigen, deren Frist 2026 bis 2031 endet, und ist kein Allsatz über alle Jahre.

**Annahmen (Lesarten):** (1) Die 14 Tage sind Kalendertage, die Frist beginnt am Tag nach dem Einlangen. (2) Das Einlangen ist der Tag, an dem die vollständige Anzeige eingeht; die Vollständigkeit nach Abs 2 Z 1 bis 7 ist Eingabe, nicht geprüft. (3) Die Untersagung nach Abs 4 wird als Bescheid versandt; ob der Versand am letzten Tag früh genug ist, ist eine Tatfrage, die das Modell als Eingabe nimmt.

## Nicht modelliert

Die Abfallarten und Mengen (§ 23 Abs 2 Z 1 bis 7), der Vorrang der Nähe (§ 23 Abs 1), die Auflagen und Befristungen nach Abs 5 (außer dem Satz, dass die Wirksamkeit nach fünf Jahren erlischt), die Verwaltungsstrafe nach § 25 Abs 1 Z 1 bis 3 (siehe `OoeAWG.Strafen`) und die Übergangsbestimmung § 28. Die Verschiebung nach § 33 Abs 2 AVG ist nicht geregelt und bleibt als Lesart offen.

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

/-- Wie `untersagungRechtzeitig`, aber nur für Anzeigen, deren Stichtag (Tag des Einlangens) nach dem 17. August 2021 liegt; davor `none`. -/
def untersagungRechtzeitigAm (stichtag einlangen versand : Datum) : Option Wertung :=
  if fassungGilt stichtag then some (untersagungRechtzeitig einlangen versand) else none

/-! ## Beginn nach Ablauf der Frist (§ 23 Abs 6) -/

/-- § 23 Abs 6: Ohne (rechtzeitige) Untersagung darf mit der Beseitigung begonnen werden. Eine Mitteilung der Behörde vor Fristende steht gleich. Eine Untersagung, die bereits wirksam ist, verbietet den Beginn. Innerhalb der Frist ist der Beginn offen, nach der Frist erlaubt. Die Erlaubnis gilt nur für die Beseitigung nach dieser Anzeige. -/
def beginnDarf (einlangen heute : Datum) (untersagt mitgeteilt : Bool) : Wertung :=
  if untersagt then .nein
  else if mitgeteilt then .ja
  else match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (fristEnde einlangen) heute with
    | .ja => .offen
    | .nein => .ja
    | .offen => .offen

/-- Vor dem Fristende ist der Beginn offen, nach dem Ende ohne Untersagung erlaubt, mit Untersagung nie. -/
theorem beginn_vor_und_nach_frist :
    beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ false false = .offen ∧
      beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ false false = .ja ∧
      beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ true false = .nein := by
  decide

/-- Eine Mitteilung vor dem Fristende erlaubt den Beginn sofort. -/
example : beginnDarf ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ false true = .ja := by
  decide

/-- Vor dem 18. August 2021 ist die Untersagung unbekannt (`none`); danach gilt die 14-Tage-Frist. -/
theorem untersagung_vor_fassung :
    untersagungRechtzeitigAm ⟨2021, 8, 17⟩ ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = none ∧
      untersagungRechtzeitigAm ⟨2021, 8, 18⟩ ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = some .ja := by
  decide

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

end AustrianLawLean.OoeAWG.Anzeige
