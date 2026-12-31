import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Steiermärkisches Katastrophenschutzgesetz: Entschädigung Dritter und Anmeldung (§§ 14, 15)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000308). Dokumentnummern: § 14
`LST40004949`, § 15 `LST40004950`. Das Gesetz gilt seit dem 1. Juli 1999 (§ 20). Für § 15 gibt es nach der RIS-Liste keine frühere Fassung.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 15 Abs 1** (`LST40004950`): „Leistungsverpflichteten nach den §§ 11 und 12 gebührt eine angemessene Entschädigung. Ein Anspruch auf Entschädigung
  besteht nicht, wenn die schädliche Maßnahme ausschließlich oder überwiegend der Abwehr von Schäden vom Verpflichteten selbst oder seinen
  Angehörigen diente.“
* **§ 15 Abs 2** (`LST40004950`): „Ansprüche nach Abs. 1 sind bei sonstigem Verlust binnen sechs Monaten ab Kenntnis schriftlich beim Land oder der
  Gemeinde anzumelden. Sofern über die begehrte Entschädigung innerhalb von sechs Monaten ab Anmeldung keine Übereinkunft erzielt wird, können solche
  Ansprüche im Verfahren außer Streitsachen bei dem Bezirksgericht, in dessen Sprengel die die Forderung begründende Handlung gesetzt wurde, geltend
  gemacht werden.“
* **§ 14 Abs 2** (`LST40004949`): „Kosten sind auch Entschädigungen im Sinne des § 15.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. Dezember 2026 beim RIS nach ‚KatastrophenschutzG Stmk 1999‘: vier Treffer bei den Landesverwaltungsgerichten, alle zu § 7 Abs 3 (Abgrenzung zum
Zivildienstgesetz und zum Rettungswesen), nicht zu §§ 15 oder 18. Vwgh, Vfgh und Justiz ohne Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Eigenschutz schließt aus (`entschaedigung`)**: „ausschließlich oder überwiegend“ ist eine Wertung (Eingabe). Ist sie `offen`, bleibt die Antwort `offen`.
  Nur Leistungsverpflichtete nach §§ 11 und 12 haben den Anspruch; die Verpflichtungsfrage ist eine Tatsache (Eingabe).
* **Sechs Monate ab Kenntnis (`anmeldung`)**: Das Gesetz sagt „ab Kenntnis“ und nennt nicht, wovon; das Modell verlangt den Tag der Kenntnis als Eingabe
  (Lesart: Kenntnis des Anspruchs). Das Ende ist der gleichnamige Tag im sechsten Monat danach (`Datum.plusMonate`). Ein freier Endtag rückt nach `antragsfrist`
  (§ 33 Abs 2 AVG oder Art 5 EuFrÜb; Lesart, das Landesgesetz ordnet die Verschiebung nicht an). Berührt die Frist die Zeit vom 22. März bis
  30. April 2020, ist das Ergebnis bis zum verlängerten Ende `offen` (COVID-19-VwBG § 2).
* **Gericht nur ohne Übereinkunft nach sechs Monaten (`gerichtsweg`)**: Mit Übereinkunft `nein`, ohne Übereinkunft nach mehr als sechs Monaten ab
  Anmeldung `ja`, am Endtag und davor `offen`. Eine verspätete Anmeldung (`rechtzeitig` = `nein`) ergibt `nein` („bei sonstigem Verlust“). Das Gesetz nennt das Bezirksgericht am Ort der Handlung (Zuständigkeit nicht geprüft).
* **Entschädigungen zählen zu den Kosten (§ 14 Abs 2)**: Das Modell rechnet die Kosten nicht gesondert; die Entschädigung gilt als Kostenposten des Landes.

* **Tag der Anmeldung (Lesart):** Eingabe ist der Tag, an dem die schriftliche Anmeldung einlangt; ob der Postlauf mitzählt, sagt das
  Gesetz nicht.
* **Vor Ablauf der sechs Monate** gibt `gerichtsweg` `offen` (Lesart). Gegenlesart: `nein`, weil die Voraussetzung noch nicht erfüllt ist.

## Geltungsbeginn

§ 15 gilt seit dem 1. Juli 1999 (`inkrafttreten`). Für Kenntnisse vor diesem Tag antwortet das Modell `offen`.

## Nicht modelliert

* § 15 Abs 1 („angemessene Entschädigung“): die Höhe wird nicht gerechnet, es gibt keine Rechnungsregel im Gesetz.
* § 15 Abs 2 Satz 2 (Übereinkunft, Verfahren außer Streitsachen): nur die Bedingung des Gerichtswegs, kein Verfahren.
* § 14 Abs 1 (Vollziehungskosten trägt das Land, außer Gemeinden im eigenen Wirkungsbereich; § 16 zum eigenen Wirkungsbereich): nur als Zitat.
* §§ 11 und 12 (Benützung fremden Gutes, Inanspruchnahme von Hilfsmitteln und Unterkünften): die Leistungspflicht selbst steht in keinem Modul.
* @nicht-modelliert 20000308/p14/abs1: Kostentragung zwischen Land und Gemeinden, keine Entscheidung im Einzelfall
* @nicht-modelliert 20000308/p14/abs2: Einordnung der Entschädigungen als Kosten

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 14, 15 Stmk. Katastrophenschutzgesetz | `entschaedigung`, `anmeldung`, `gerichtsweg`

namespace AustrianLawLean.StmkKSG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-- Inkrafttreten des Gesetzes am 1. Juli 1999 (§ 20). -/
def inkrafttreten : Datum := ⟨1999, 7, 1⟩

/-- Anspruch auf angemessene Entschädigung nach § 15 Abs 1. `verpflichtet` (Tatsache, Eingabe): Leistungsverpflichteter nach §§ 11 und 12.
    `eigenschutz` (Wertung, Eingabe): die Maßnahme diente ausschließlich oder überwiegend dem Verpflichteten selbst oder seinen Angehörigen.
    @key 20000308/p15/abs1 -/
def entschaedigung (verpflichtet : Bool) (eigenschutz : Wertung) : Wertung :=
  if verpflichtet then Wertung.nicht eigenschutz else .nein

/-- Anmeldung rechtzeitig, wenn sie binnen sechs Monaten ab Kenntnis erfolgt (§ 15 Abs 2 Satz 1). `kenntnis` (Eingabe): der Tag der Kenntnis
    vom Anspruch. Das Ende ist der gleichnamige Tag im sechsten Monat danach (`Datum.plusMonate`); ein freier Endtag rückt nach `antragsfrist`.
    Kenntnis vor dem 1. Juli 1999: `offen`.
    @key 20000308/p15/abs2/satz1 -/
def anmeldung (kenntnis anmeldungTag : Datum) : Wertung :=
  if Datum.lt kenntnis inkrafttreten then .offen
  else antragsfrist kenntnis (kenntnis.plusMonate 6) anmeldungTag

/-- Gerichtsweg nach § 15 Abs 2 Satz 2. `rechtzeitig` (Wertung, Eingabe): die Anmeldung erfolgte binnen sechs Monaten ab Kenntnis; sonst ist der
    Anspruch verloren (`bei sonstigem Verlust`), also `nein`. `einigung` (Wertung, Eingabe): ob eine Übereinkunft erzielt wurde. Mit Übereinkunft `nein`.
    Ohne Übereinkunft `ja`, wenn seit der Anmeldung mehr als sechs Monate vergangen sind (am Endtag selbst `offen`); davor `offen`.
    @key 20000308/p15/abs2/satz2 -/
def gerichtsweg (anmeldungTag tag : Datum) (rechtzeitig einigung : Wertung) : Wertung :=
  match rechtzeitig with
  | .nein => .nein
  | .offen => .offen
  | .ja => match einigung with
  | .ja => .nein
  | .offen => .offen
  | .nein => if Datum.lt (anmeldungTag.plusMonate 6) tag then .ja else .offen

/-- Eigenschutz schließt den Anspruch aus; ohne Verpflichtung gibt es ihn nicht; eine offene Wertung bleibt offen. -/
theorem stmkksg_entschaedigung_grenze :
    entschaedigung true .ja = .nein ∧ entschaedigung true .nein = .ja ∧
    entschaedigung true .offen = .offen ∧ entschaedigung false .nein = .nein := by
  decide

/-- Grenze der Anmeldefrist: Kenntnis am 1. Juni 2010, Ende am 1. Dezember 2010 (kein freier Tag); am 1. Dezember rechtzeitig, am 2. Dezember nicht. -/
theorem stmkksg_anmeldung_grenze :
    anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 1⟩ = .ja ∧ anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ = .nein := by
  decide +kernel

/-- Gerichtsweg: ohne Übereinkunft erst nach sechs Monaten ab Anmeldung. -/
theorem stmkksg_gerichtsweg_grenze :
    gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 11, 30⟩ .ja .nein = .offen ∧
    gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ .ja .nein = .ja ∧
    gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ .ja .ja = .nein ∧
    gerichtsweg ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ .nein .nein = .nein := by
  decide +kernel

end AustrianLawLean.StmkKSG.Entschaedigung
