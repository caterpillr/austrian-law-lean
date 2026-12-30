import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ Katastrophenhilfegesetz 2016: Entschädigung, Kostenersatz und Fristen (§§ 20, 21)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20001126). Dokumentnummern je
Bestimmung: § 20 `LNO40020752`, § 21 `LNO40020753`, § 22 `LNO40020754`. Das Gesetz gilt seit dem 2. September 2016; § 25 Abs 1 setzt das
NÖ Katastrophenhilfegesetz, LGBl. 4450, außer Kraft.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 21 Abs 1** (`LNO40020753`): „Leistungs- bzw. Duldungsverpflichteten nach den §§ 16 und 17 gebührt eine angemessene Entschädigung. Ein Anspruch
  auf Entschädigung besteht nicht, wenn die getroffene Maßnahme ausschließlich oder überwiegend der Abwehr von Schäden der Verpflichteten oder
  des Verpflichteten selbst oder ihrer bzw. seiner Angehörigen diente.“
* **§ 21 Abs 2 Satz 1** (`LNO40020753`): „Der Anspruch auf Entschädigung nach Abs. 1 ist bei der Bezirksverwaltungsbehörde innerhalb eines Jahres ab
  Ende der Katastrophe gemäß § 13 Abs. 2 letzter Satz schriftlich geltend zu machen.“
* **§ 21 Abs 2 Sätze 2 bis 4** (`LNO40020753`, gekürzt): „Darüber ist innerhalb eines Jahres ab Geltendmachung eine gütliche Einigung anzustreben.
  Wird keine Einigung erzielt, so kann die Person, die den vermögensrechtlichen Nachteil erlitten hat, die Festsetzung der Entschädigung durch das
  Landesgericht […] begehren.“
* **§ 20 Abs 3** (`LNO40020752`): „Erleidet eine in der Katastrophenhilfe tätige Person bei Durchführung ihrer auf Grund dieses Gesetzes obliegenden
  Verpflichtung an ihrem Leben oder an ihrer Gesundheit Schaden, hat das Land den Schaden nur insoweit zu ersetzen, als dieser nicht auf Grund anderer
  gesetzlicher Bestimmungen oder privatrechtlicher Vereinbarungen abgegolten wird.“
* **§ 20 Abs 4** (`LNO40020752`): „Wer vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der die Durchführung von Schutz- und Hilfsmaßnahmen
  zur Katastrophenbewältigung zur Folge hat, hat die Kosten des Einsatzes und den dabei dem Land oder der Gemeinde entstandenen Schaden zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 29. Dezember 2026 beim RIS: ‚NÖ Katastrophenhilfegesetz 2016‘ und ‚KatHG NÖ 2016‘ (Rechtssätze und Entscheidungstexte bei
VwGH, Landesverwaltungsgerichten, VfGH und Justiz) ohne Treffer. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Kein Anspruch ohne Verpflichtung (`anspruch`)** (§§ 16, 17; nach § 10 Abs 2 sinngemäß auch bei der Duldung von Signalanlagen; nicht für die kostenlose Überlassung nach § 17 Abs 5): Nach § 21 Abs 1 gebührt die Entschädigung nur den Leistungs- und Duldungsverpflichteten der §§ 16
  und 17. Das Modell antwortet für andere Personen `nein`, aber nur für diesen Anspruch; eine Leistung nach § 20 Abs 3 (Schaden an Leben oder
  Gesundheit) ist ein eigener Anspruch und hier nicht gerechnet.
* **Eigenschutz schließt aus (`anspruch`)**: „ausschließlich oder überwiegend“ ist eine Wertung (Eingabe). Ist sie `offen`, bleibt die Antwort
  `offen`.
* **Tag der Geltendmachung (Lesart):** `geltend` ist der Tag, an dem die schriftliche Geltendmachung bei der Behörde einlangt; ob der Postlauf
  mitzählt, sagt das Gesetz nicht.
* **Ende der Katastrophe (`geltendmachungRechtzeitig`)**: Das Gesetz verweist auf § 13 Abs 2 letzter Satz. Dort steht nur, dass die Verordnung über
  die Feststellung der Katastrophe aufzuheben ist, sobald deren Voraussetzungen nicht mehr gegeben sind. Das Modell nimmt den Tag der Aufhebung als
  Ende (Lesart; Eingabe). Das Ende der Frist ist der gleichnamige Tag im nächsten Jahr (`Datum.plusJahre`); fällt er auf einen freien Tag,
  rückt er nach `antragsfrist` (§ 33 Abs 2 AVG oder Art 5 EuFrÜb, Lesart: das Gesetz ordnet die Verschiebung nicht ausdrücklich an).
  Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist das Ergebnis bis zum verlängerten Ende `offen` (COVID-19-VwBG § 2).
* **Gerichtsweg ohne Frist (`gerichtsweg`)**: Für die Festsetzung durch das Landesgericht nennt das Gesetz keine Frist. Das Modell lässt den Weg
  nach mehr als einem Jahr ab Geltendmachung offen, sobald keine Einigung zustande kam (`ja`); am Jahrestag selbst und davor `offen`. Die Lesart, ob die Einigung innerhalb
  dieses Jahres Voraussetzung ist, bleibt offen.
* **Keine Folge der Verspätung genannt:** § 21 Abs 2 Satz 1 verlangt die Geltendmachung binnen eines Jahres, sagt aber anders als Wien
  (§ 23 Abs 2) und die Steiermark (§ 15 Abs 2) nichts von einem Verlust. Ist `rechtzeitig` nicht `ja`, bleibt der Gerichtsweg darum `offen`;
  eine Einigung schließt ihn trotzdem aus.
* **Kostenersatz (`kostenersatz`)**: Der Ersatz setzt Vorsatz oder grobe Fahrlässigkeit voraus; `vorsatzOderGrob` ist eine Wertung (Eingabe).

## Geltungsbeginn

Die Bestimmungen gelten seit dem 2. September 2016 (`inkrafttreten`). Nur `anspruchNoe` und `geltendmachungRechtzeitig` prüfen das Datum; `anspruch`, `gerichtsweg` und `kostenersatz` tun es nicht. Für Maßnahmen, Auslöser und Umstände davor antwortet das Modell bei diesen beiden
`offen`, weil dann das frühere NÖ Katastrophenhilfegesetz (LGBl. 4450) gilt, das hier nicht modelliert ist. Gelesen: §§ 13, 16, 17, 20, 21, 25 im
RIS-Volltext; die RIS-Liste führt für §§ 20 und 21 keine frühere Fassung (beide seit 2016-09-02).

## Nicht modelliert

* § 20 Abs 1 und 2 (Kosten der Vollziehung trägt das Land, außer den Gemeinden im eigenen Wirkungsbereich; Entschädigungen zählen zu den Kosten): nur
  als Zitat.
* § 20 Abs 3 Satz 1 (der Anspruch selbst; Höhe und Umfang des Schadens): `landSchadenersatz` prüft nur die Nachrangigkeit. Die übrigen
  Voraussetzungen (tätige Person, Verpflichtung nach dem Gesetz, Schaden an Leben oder Gesundheit) sind nicht modelliert; ein teilweises
  Abgelten ist `offen`. Das Ergebnis `ja` heißt daher nur ‚Nachrang steht nicht entgegen‘.
* § 21 Abs 1 („angemessene Entschädigung“): Höhe nicht berechnet, es gibt keine Rechnungsregel im Gesetz.
* § 21 Abs 2 Satz 2 („anzustreben“): der Einigungsversuch hat keine Rechtsfolge, das Modell rechnet ihn nicht.
* § 21 Abs 3 (Beitrag des Landes zu den Einsatzkosten, Richtlinie der Landesregierung): nicht gerechnet.
* Das Verfahren vor dem Landesgericht (Verweis auf das EisbEG): nicht modelliert.
* § 22 (Strafen) und § 13 (Verordnung nach Abs 2) stehen in anderen Modulen oder gar nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 20 Abs 3 und 4, § 21 NÖ Katastrophenhilfegesetz 2016 | `anspruch`, `geltendmachungRechtzeitig`, `gerichtsweg`, `kostenersatz`

namespace AustrianLawLean.NOeKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-- Inkrafttreten des Gesetzes am 2. September 2016 (Fassung laut RIS). Davor gilt das frühere Gesetz, LGBl. 4450 (nicht modelliert). -/
def inkrafttreten : Datum := ⟨2016, 9, 2⟩

/-! ## § 21 Abs 1: Anspruch -/

/-- Anspruch auf angemessene Entschädigung nach § 21 Abs 1. `verpflichtet` (Tatsache, Eingabe): die Person ist Leistungs- oder Duldungsverpflichtete
    nach §§ 16 und 17; ohne diese Eigenschaft gibt § 21 Abs 1 keinen Anspruch (`nein`). `eigenschutz` (Wertung, Eingabe): die Maßnahme diente
    ausschließlich oder überwiegend der Abwehr von Schäden der Verpflichteten oder ihrer Angehörigen. Dann besteht kein Anspruch.
    `verpflichtet` umfasst auch die Duldungspflicht für Signalanlagen nach § 10 Abs 2 (Anspruch gegen die Gemeinde; ‚§ 21 Abs. 1 und 2 gilt sinngemäß‘). Für Einrichtungen, die Gemeinden, Gemeindeverbände und das Land nach § 17 Abs 5 kostenlos zur Verfügung stellen, ist
    `false` einzugeben.
    @key 20001126/p21/abs1 -/
def anspruch (verpflichtet : Bool) (eigenschutz : Wertung) : Wertung :=
  if verpflichtet then Wertung.nicht eigenschutz else .nein

/-- Wie `anspruch`, aber für Maßnahmen vor dem Inkrafttreten am 2. September 2016 `offen` (es gilt das frühere Gesetz). -/
def anspruchNoe (massnahme : Datum) (verpflichtet : Bool) (eigenschutz : Wertung) : Wertung :=
  if Datum.lt massnahme inkrafttreten then .offen else anspruch verpflichtet eigenschutz

/-- Verpflichtete, deren Maßnahme nicht überwiegend der Eigenabwehr diente, haben den Anspruch; die Eigenabwehr schließt ihn aus. -/
theorem anspruch_eigenschutz :
    anspruch true .ja = .nein ∧ anspruch true .nein = .ja ∧ anspruch true .offen = .offen ∧ anspruch false .nein = .nein := by
  decide

/-- Nicht-Leerheit: Eine Maßnahme nach der Katastrophe im Jahr 2020 gegenüber einer verpflichteten Person, die nicht vorwiegend sich selbst
    schützte, gibt den Anspruch. Eine Maßnahme vor dem 2. September 2016 bleibt `offen`. -/
example : anspruchNoe ⟨2020, 6, 1⟩ true .nein = .ja ∧ anspruchNoe ⟨2016, 8, 31⟩ true .nein = .offen := by
  decide

/-! ## § 21 Abs 2: Geltendmachung und Gerichtsweg -/

/-- Geltendmachung rechtzeitig, wenn der Anspruch binnen eines Jahres ab dem Ende der Katastrophe schriftlich geltend gemacht wird
    (§ 21 Abs 2 Satz 1). `ende` (Eingabe): der Tag, an dem die Verordnung nach § 13 Abs 2 aufgehoben wird (Lesart). Das Ende der Frist ist
    der gleichnamige Tag im folgenden Jahr (`Datum.plusJahre`, Klemmregel am 29. Februar); ein freier Endtag rückt nach `antragsfrist`.
    @key 20001126/p21/abs2/satz1
    @nicht-modelliert 20001126/p21/abs2/satz2: Einigung innerhalb eines Jahres „anzustreben“, ohne eigene Rechtsfolge
    @nicht-modelliert 20001126/p21/abs3: Beitrag des Landes zu den Einsatzkosten; Richtlinie der Landesregierung, keine Rechenregel -/
def geltendmachungRechtzeitig (ende geltend : Datum) : Wertung :=
  if Datum.lt ende inkrafttreten then .offen
  else antragsfrist ende (ende.plusJahre 1) geltend

/-- Der Gerichtsweg nach § 21 Abs 2 Satz 3 und 4. `einigung` (Wertung, Eingabe): ob eine Einigung zustande kam; `rechtzeitig` (Wertung, Eingabe):
    ob der Anspruch nach Satz 1 rechtzeitig geltend gemacht wurde (`geltendmachungRechtzeitig`). Eine Einigung schließt den
    Gerichtsweg aus (`nein`). Das Gesetz nennt keine Folge der Verspätung: ist `rechtzeitig` nicht `ja`, ist der Weg `offen`. Ohne Einigung ist der Weg frei (`ja`), wenn seit der Geltendmachung mehr als ein Jahr vergangen ist (am Jahrestag selbst `offen`); davor `offen`,
    weil das Gesetz für den Gerichtsantrag keine Frist nennt und die Einigung ein Jahr lang angestrebt werden soll.
    @key 20001126/p21/abs2/satz3
    @nicht-modelliert 20001126/p21/abs2/satz4: Verfahren vor dem Landesgericht nach dem Eisenbahn-Enteignungsentschädigungsgesetz -/
def gerichtsweg (geltend tag : Datum) (rechtzeitig einigung : Wertung) : Wertung :=
  match einigung with
  | .ja => .nein
  | .offen => .offen
  | .nein => match rechtzeitig with
    | .ja => if Datum.lt (geltend.plusJahre 1) tag then .ja else .offen
    | _ => .offen

/-- Grenze der Jahresfrist: Ende der Katastrophe am 1. März 2028; das Ende ist der 1. März 2029 (Donnerstag, kein freier Tag). Am 1. März 2029
    rechtzeitig, am 2. März 2029 nicht mehr. -/
theorem noekhg_geltendmachung_grenze :
    geltendmachungRechtzeitig ⟨2028, 3, 1⟩ ⟨2029, 3, 1⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2028, 3, 1⟩ ⟨2029, 3, 2⟩ = .nein := by decide +kernel

/-- Freier Endtag: Ende der Katastrophe am 5. Mai 2028; das rechnerische Ende 5. Mai 2029 ist ein Samstag, am Montag, 7. Mai 2029, ist die
    Geltendmachung noch rechtzeitig, am 8. Mai nicht. -/
example : geltendmachungRechtzeitig ⟨2028, 5, 5⟩ ⟨2029, 5, 7⟩ = .ja ∧
    geltendmachungRechtzeitig ⟨2028, 5, 5⟩ ⟨2029, 5, 8⟩ = .nein := by decide +kernel

/-- Vor dem Inkrafttreten: Ende der Katastrophe am 1. September 2016 ist `offen`. -/
example : geltendmachungRechtzeitig ⟨2016, 9, 1⟩ ⟨2017, 1, 1⟩ = .offen := by decide +kernel

/-- Gerichtsweg: ohne Einigung erst nach einem Jahr ab Geltendmachung; mit Einigung nie. -/
theorem noekhg_gerichtsweg_grenze :
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 5, 31⟩ .ja .nein = .offen ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 1⟩ .ja .nein = .offen ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 2⟩ .ja .nein = .ja ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 2⟩ .ja .ja = .nein ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 2⟩ .nein .nein = .offen ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 2⟩ .nein .ja = .nein ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 2⟩ .offen .nein = .offen ∧
    gerichtsweg ⟨2018, 6, 1⟩ ⟨2019, 6, 2⟩ .ja .offen = .offen := by decide +kernel

/-! ## § 20 Abs 3 und 4: Schäden der Helfer und Kostenersatz -/

/-- Das Land ersetzt den Schaden einer in der Katastrophenhilfe tätigen Person nur insoweit, als er nicht anders abgegolten wird (§ 20 Abs 3).
    `anderweitigAbgegolten` (Wertung, Eingabe): ist der Schaden anderweitig abgegolten? `ja` heißt, das Land zahlt nicht (`nein`); `nein`
    heißt, das Land zahlt (`ja`); eine teilweise Abgeltung („insoweit“) ist hier `offen`, weil die Quote nicht gerechnet wird.
    @key 20001126/p20/abs3
    @nicht-modelliert 20001126/p20/abs1: Kostentragung zwischen Land und Gemeinden, keine Entscheidung im Einzelfall
    @nicht-modelliert 20001126/p20/abs2: Einordnung der Entschädigungen als Kosten -/
def landSchadenersatz (anderweitigAbgegolten : Wertung) : Wertung :=
  Wertung.nicht anderweitigAbgegolten

/-- Kostenersatz nach § 20 Abs 4: Wer vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der Schutz- und Hilfsmaßnahmen zur Folge hat,
    ersetzt die Kosten des Einsatzes und den Schaden von Land oder Gemeinde. `herbeigefuehrt` und `folge` sind Tatsachen (Eingaben); `vorsatzOderGrob`
    ist die Verschuldensfrage (Wertung, Eingabe). Ohne Herbeiführung oder ohne Folge gibt es keinen Ersatz (`nein`).
    @key 20001126/p20/abs4 -/
def kostenersatz (herbeigefuehrt folge : Bool) (vorsatzOderGrob : Wertung) : Wertung :=
  if herbeigefuehrt && folge then vorsatzOderGrob else .nein

/-- Schadenersatz des Landes: vollständig anderweitig abgegolten ist `nein`, nicht abgegolten `ja`. -/
theorem landSchadenersatz_grenze :
    landSchadenersatz .ja = .nein ∧ landSchadenersatz .nein = .ja ∧ landSchadenersatz .offen = .offen := by
  decide

/-- Kostenersatz nur bei Vorsatz oder grober Fahrlässigkeit: Bei leichter Fahrlässigkeit ist das Ergebnis `nein`, bei Vorsatz `ja`. -/
theorem noekhg_kostenersatz_verschulden :
    kostenersatz true true .ja = .ja ∧ kostenersatz true true .nein = .nein ∧
    kostenersatz true false .ja = .nein ∧ kostenersatz false true .ja = .nein := by
  decide

end AustrianLawLean.NOeKHG.Entschaedigung
