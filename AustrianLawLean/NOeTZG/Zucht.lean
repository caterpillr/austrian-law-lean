import AustrianLawLean.Tierzucht.Halter

/-!
# NÖ Tierzuchtgesetz 2020: Anerkennung, Zuchtprogramm aus einem anderen Land, Natursprung

Gesetzesnummer `20001291`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 (`LNO40049478`), § 3 (`LNO40049479`), § 7 (`LNO40049483`). Alle seit dem 18. August 2020; keine frühere Fassung im RIS.

§ 3 Abs 6 NÖ TZG 2020 (Auszug): „Sofern die Behörde innerhalb von 60 Tagen nach Einlangen der Anzeige keine begründeten Einwände erhebt, gilt die Durchführung des Zuchtprogramms als genehmigt.“

## Geltungsbeginn

Seit 18. August 2020 (§ 25 Abs 1). Anzeigen und Belegungen davor richten sich nach dem NÖ Tierzuchtgesetz 2008, das nicht gelesen
ist; die Fiktion antwortet dann offen. Übergangsrecht (§ 23): Zuchtprogramme von Verbänden aus anderen Ländern, die bei
Inkrafttreten rechtmäßig tätig waren, gelten als genehmigt (Abs 1); nicht modelliert.

## Nicht modelliert

* Die Anforderungen der Verordnung (EU) 2016/1012 selbst (Parameter), die Gutachten des Tierzuchtrates, die Parteistellung
  (§ 3 Abs 11), Entzug und Aussetzung (§ 2 Abs 4, § 3 Abs 10), Verlust mit dem Widerruf im Hauptsitzstaat (§ 3 Abs 9).
* Die Verweigerung nach § 3 Abs 6 letzter Satz (dieselbe Rasse wird bereits durchgeführt, Art. 12 Abs. 3 lit. b): Sie ist ein
  Einwand, den die Behörde erheben muss; ob ohne Einwand trotzdem die Fiktion eintritt, ist damit nicht entschieden.
* § 7 Abs 3 und 4 (Tierzuchtbescheinigung auf Verlangen, unbeabsichtigtes Decken).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG NÖ 2020‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 7 NÖ TZG 2020 (Anerkennung, Fiktion nach 60 Tagen, Überprüfung, Belegschein) | `anerkennung_ohne_sitz`

namespace AustrianLawLean.NOeTZG.Zucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3 Abs 6 NÖ TZG 2020: Die Behörde hat 60 Tage ab Einlangen der Anzeige. -/
def fristEnde (eingelangt : Datum) : Datum := Datum.plusTage eingelangt 60

/-- § 3 Abs 6 NÖ TZG 2020: Gilt die Durchführung des Zuchtprogramms eines Verbands aus einem anderen Bundesland am Tag `heute` durch
    Schweigen der Behörde als genehmigt? Anzeigen vor dem Inkrafttreten: offen (das frühere Gesetz ist nicht gelesen).
    Angenommen: Der Verband hat seinen Sitz in einem anderen Bundesland und führt dort das Programm rechtmäßig durch.
    @key p3/abs6 -/
def genehmigtDurchSchweigen (eingelangt heute : Datum) (einwand : Option Datum) (unterlagenVollstaendig : Wertung) : Wertung :=
  if Datum.lt eingelangt ⟨2020, 8, 18⟩ then .offen
  else Halter.durchSchweigen eingelangt (fristEnde eingelangt) heute einwand unterlagenVollstaendig

/-- § 3 Abs 4 und 5 NÖ TZG 2020: Ist der Antrag auf Überprüfung der verweigerten Genehmigung (Art. 12 Abs. 8 der Verordnung (EU)
    2016/1012; betrifft Zuchtverbände aus anderen Mitgliedstaaten und Vertragsstaaten) am Tag `antrag` rechtzeitig, wenn die Unterrichtung bzw. Zustellung am Tag `unterrichtet` erfolgte?
    Vier Wochen; ein Ende an einem freien Tag und das Frühjahr 2020 rechnet `Halter.ueberpruefungRechtzeitig`.
    @key p3/abs4 -/
def ueberpruefungRechtzeitig (unterrichtet antrag : Datum) : Wertung :=
  Halter.ueberpruefungRechtzeitig ⟨2020, 8, 18⟩ unterrichtet antrag

/-- § 2 Abs 3 NÖ TZG 2020: Läuft die Frist der Behörde von 90 Tagen, über die Anerkennung zu entscheiden, am Tag `heute`
    noch? `verlangt`: Tag, an dem die Überprüfung der beabsichtigten Verweigerung beantragt wurde (Beginn der 90 Tage als
    Lesart; der Text nennt nur „innerhalb von 90 Tagen“). Ein Anspruch auf Anerkennung folgt aus dem Ablauf nicht.
    @key p2/abs3 -/
def entscheidungsfristLaeuft (verlangt heute : Datum) : Wertung :=
  if Datum.lt verlangt ⟨2020, 8, 18⟩ then .offen
  else GrundverkehrFrist.behoerdenfrist verlangt (Datum.plusTage verlangt 90) heute

/-- § 2 Abs 2 NÖ TZG 2020: Sitz in Niederösterreich (neben den Anforderungen der Verordnung (EU) 2016/1012,
    `unionsrechtErfuellt`). Ohne Sitz im Land keine Anerkennung; mit Sitz entscheidet das Unionsrecht.
    @key p2/abs2 -/
def anerkennung (stichtag : Datum) (sitzImLand : Bool) (unionsrechtErfuellt : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2020, 8, 18⟩ then .offen
  else if sitzImLand then unionsrechtErfuellt else .nein

/-- Ohne Sitz im Land wird nie anerkannt, auch wenn das Unionsrecht erfüllt ist. -/
theorem anerkennung_ohne_sitz (tag : Datum) (u : Wertung) (h : Datum.lt tag ⟨2020, 8, 18⟩ = false) :
    anerkennung tag false u = .nein := by
  simp [anerkennung, h]

/-- § 7 NÖ TZG 2020: Muss nach der Belegung eines in Niederösterreich zugeführten Tiers im Natursprung am Tag `belegung` ein Belegschein ausgefolgt und darüber aufgezeichnet
    werden? Nicht in Betriebssystemen mit gemeinsamer Herde (Abs 2). Vor dem Inkrafttreten: offen.
    @key p7/abs2 -/
def belegscheinPflicht (belegung : Datum) (gemeinsameHerde : Bool) : Wertung :=
  if Datum.lt belegung ⟨2020, 8, 18⟩ then .offen
  else if gemeinsameHerde then .nein else .ja

/-- § 7 NÖ TZG 2020 Abs 1: Sind Belegschein und Aufzeichnungen zur Belegung am Tag `belegung` am Tag `tag` noch aufzubewahren?
    Mindestens fünf Jahre ab Belegung (`Halter.aufzubewahren`).
    @key p7/abs1 -/
def belegAufbewahren (belegung : Datum) (gemeinsameHerde : Bool) (tag : Datum) : Wertung :=
  Wertung.und (belegscheinPflicht belegung gemeinsameHerde) (Wertung.ofBool (Halter.aufzubewahren belegung tag))

example : belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 10⟩ = .ja ∧ belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 11⟩ = .nein ∧
    belegAufbewahren ⟨2026, 3, 10⟩ true ⟨2027, 3, 10⟩ = .nein ∧ belegscheinPflicht ⟨2018, 3, 10⟩ false = .offen := by
  decide +kernel

/-- § 3 Abs 6 NÖ TZG 2020: Ein Einwand am 40. Tag verhindert die Genehmigung; ohne Einwand steht sie am 5. Mai 2026 fest (der 60. Tag, der 1. Mai, ist ein Feiertag; am 4. Mai offen). -/
example : genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 4, 11⟩) .ja = .nein ∧
    genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ none .ja = .nein ∧
    genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ none .ja = .offen ∧
    genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ none .ja = .ja ∧
    genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ none .offen = .offen ∧
    ueberpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ ueberpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    entscheidungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 5, 29⟩ = .ja ∧ entscheidungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .nein := by
  decide +kernel

example : anerkennung ⟨2026, 3, 2⟩ false .ja = .nein ∧ anerkennung ⟨2020, 8, 17⟩ false .ja = .offen := by
  decide +kernel

/-- Vor dem Inkrafttreten rechnet keine der Fristen. -/
example : ueberpruefungRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen ∧
    entscheidungsfristLaeuft ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p2/abs1: Stammdaten des Antrags (Katalog).
@nicht-modelliert p2/abs4: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p2/abs5: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p2/abs6: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs1: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell. Das Zuchtprogramm muss sich auf das Land erstrecken.
@nicht-modelliert p3/abs2: Folgt der Verordnung (EU) 2016/1012, die nicht modelliert ist.
@nicht-modelliert p3/abs3: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell.
@nicht-modelliert p3/abs5: Folge des rechtzeitigen Antrags (Bescheid tritt außer Kraft, neue Entscheidung); modelliert ist nur die Rechtzeitigkeit.
@nicht-modelliert p3/abs7: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs8: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs9: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3/abs10: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3/abs11: Parteistellung im Verfahren.
@nicht-modelliert p7/abs3: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p7/abs4: Sorgfaltspflicht gegen unbeabsichtigtes Decken ohne berechenbaren Inhalt.
-/

end AustrianLawLean.NOeTZG.Zucht
