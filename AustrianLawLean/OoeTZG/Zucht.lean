import AustrianLawLean.Tierzucht.Halter

/-!
# Oö. Tierzuchtgesetz 2019: Anerkennung, Zuchtprogramm aus einem anderen Land, Natursprung

Gesetzesnummer `20001053`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 (`LOO40020619`), § 3 (`LOO40020620`), § 7 (`LOO40020624`). Alle seit dem 24. Dezember 2019; keine frühere Fassung im RIS.

§ 2 Abs 3 Oö. Tierzuchtgesetz 2019 (Auszug): „beträgt 60 Tage ab der Antragstellung.“

§ 3 Abs 6 Oö. Tierzuchtgesetz 2019 (Auszug): „Sofern die Behörde innerhalb von vier Wochen nach Einlangen der Anzeige keine begründeten Einwände erhebt, gilt die Durchführung des Zuchtprogramms als genehmigt.“

## Geltungsbeginn

Seit dem Ablauf des Tages der Kundmachung (§ 22); das RIS führt die Fassung ab 24. Dezember 2019. Anzeigen davor: offen.
Übergangsrecht (§ 21 Abs 1): Zuchtprogramme von Verbänden aus anderen Ländern, die bei Inkrafttreten rechtmäßig tätig
waren, gelten als genehmigt; nicht modelliert.

## Nicht modelliert

* Die Anforderungen der Verordnung (EU) 2016/1012 (Parameter), Gutachten des Tierzuchtrates, Entzug und Aussetzung, die
  Verweigerung bei derselben Rasse (§ 3 Abs 6 letzter Satz) als eigene Prüfung.
* § 7 Abs 3 und 4 (Tierzuchtbescheinigung auf Verlangen, unbeabsichtigtes Decken).
* § 18: Die Gemeinden „können“ einen angemessenen Beitrag zur Vatertierhaltung, zum Natursprung und zur künstlichen
  Besamung leisten; keine Pflicht und kein Betrag.

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Oö 2019‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 7 Oö. Tierzuchtgesetz 2019 (Anerkennung, Fiktion nach vier Wochen, Belegschein) | `ooe_anerkennung_ohne_sitz`

namespace AustrianLawLean.OoeTZG.Zucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3 Abs 6 Oö. Tierzuchtgesetz 2019: Die Behörde hat vier Wochen nach Einlangen der Anzeige. -/
def fristEnde (eingelangt : Datum) : Datum := Datum.plusTage eingelangt 28

/-- § 3 Abs 6 Oö. Tierzuchtgesetz 2019: Gilt die Durchführung des Zuchtprogramms eines Verbands aus einem anderen Bundesland am Tag `heute` durch
    Schweigen der Behörde als genehmigt? Anzeigen vor dem Inkrafttreten: offen (das frühere Gesetz ist nicht gelesen).
    Angenommen: Der Verband hat seinen Sitz in einem anderen Bundesland und führt dort das Programm rechtmäßig durch.
    @key p3/abs6 -/
def genehmigtDurchSchweigen (eingelangt heute : Datum) (einwand : Option Datum) (unterlagenVollstaendig : Wertung) : Wertung :=
  if Datum.lt eingelangt ⟨2019, 12, 24⟩ then .offen
  else Halter.durchSchweigen eingelangt (fristEnde eingelangt) heute einwand unterlagenVollstaendig

/-- § 3 Abs 4 und 5 Oö. Tierzuchtgesetz 2019: Ist der Antrag auf Überprüfung der verweigerten Genehmigung (Art. 12 Abs. 8 der Verordnung (EU)
    2016/1012; betrifft Zuchtverbände aus anderen Mitgliedstaaten und Vertragsstaaten) am Tag `antrag` rechtzeitig, wenn die Unterrichtung bzw. Zustellung am Tag `unterrichtet` erfolgte?
    Vier Wochen; ein Ende an einem freien Tag und das Frühjahr 2020 rechnet `Halter.ueberpruefungRechtzeitig`.
    @key p3/abs4 -/
def ueberpruefungRechtzeitig (unterrichtet antrag : Datum) : Wertung :=
  Halter.ueberpruefungRechtzeitig ⟨2019, 12, 24⟩ unterrichtet antrag

/-- § 2 Abs 3 Oö. Tierzuchtgesetz 2019: Frist der Behörde, die beabsichtigte Verweigerung der Anerkennung mitzuteilen:
    60 Tage ab der Antragstellung.
    @key p2/abs3 -/
def mitteilungsfristLaeuft (antrag heute : Datum) : Wertung :=
  if Datum.lt antrag ⟨2019, 12, 24⟩ then .offen
  else GrundverkehrFrist.behoerdenfrist antrag (Datum.plusTage antrag 60) heute

/-- § 2 Abs 4 Oö. Tierzuchtgesetz 2019: Frist der Behörde von 90 Tagen für die Entscheidung nach dem Antrag auf
    Überprüfung (Beginn mit dem Antrag als Lesart). `fristgerecht`: Wurde die Überprüfung fristgerecht beantragt? Nur dann
    läuft diese Frist.
    @key p2/abs4 -/
def entscheidungsfristLaeuft (fristgerecht : Wertung) (verlangt heute : Datum) : Wertung :=
  if Datum.lt verlangt ⟨2019, 12, 24⟩ then .offen
  else Wertung.und fristgerecht (GrundverkehrFrist.behoerdenfrist verlangt (Datum.plusTage verlangt 90) heute)

/-- § 2 Abs 2 Oö. Tierzuchtgesetz 2019: Sitz in Oberösterreich und die Anforderungen der Verordnung (EU) 2016/1012.
    @key p2/abs2 -/
def anerkennung (stichtag : Datum) (sitzImLand : Bool) (unionsrechtErfuellt : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2019, 12, 24⟩ then .offen
  else if sitzImLand then unionsrechtErfuellt else .nein

/-- Ohne Sitz im Land wird ab Inkrafttreten nie anerkannt, auch wenn das Unionsrecht erfüllt ist. -/
theorem ooe_anerkennung_ohne_sitz (tag : Datum) (u : Wertung) (h : Datum.lt tag ⟨2019, 12, 24⟩ = false) :
    anerkennung tag false u = .nein := by
  simp [anerkennung, h]

/-- § 7 Oö. Tierzuchtgesetz 2019: Muss nach der Belegung eines in Oberösterreich zugeführten Tiers im Natursprung am Tag `belegung` ein Belegschein ausgefolgt und darüber aufgezeichnet
    werden? Nicht in Betriebssystemen mit gemeinsamer Herde (Abs 2). Vor dem Inkrafttreten: offen.
    @key p7/abs2 -/
def belegscheinPflicht (belegung : Datum) (gemeinsameHerde : Bool) : Wertung :=
  if Datum.lt belegung ⟨2019, 12, 24⟩ then .offen
  else if gemeinsameHerde then .nein else .ja

/-- § 7 Oö. Tierzuchtgesetz 2019 Abs 1: Sind Belegschein und Aufzeichnungen zur Belegung am Tag `belegung` am Tag `tag` noch aufzubewahren?
    Mindestens fünf Jahre ab Belegung (`Halter.aufzubewahren`).
    @key p7/abs1 -/
def belegAufbewahren (belegung : Datum) (gemeinsameHerde : Bool) (tag : Datum) : Wertung :=
  Wertung.und (belegscheinPflicht belegung gemeinsameHerde) (Wertung.ofBool (Halter.aufzubewahren belegung tag))

example : belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 10⟩ = .ja ∧ belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 11⟩ = .nein ∧
    belegAufbewahren ⟨2026, 3, 10⟩ true ⟨2027, 3, 10⟩ = .nein ∧ belegscheinPflicht ⟨2018, 3, 10⟩ false = .offen := by
  decide +kernel

example : genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none .ja = .nein ∧
    genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none .ja = .ja ∧
    mitteilungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ = .ja ∧ mitteilungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein ∧
    entscheidungsfristLaeuft .ja ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .nein ∧ anerkennung ⟨2026, 3, 2⟩ false .ja = .nein := by
  decide +kernel

/-- Vor dem Inkrafttreten rechnet keine der Fristen. -/
example : ueberpruefungRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen ∧
    entscheidungsfristLaeuft .ja ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen ∧
    mitteilungsfristLaeuft ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p2/abs1: Stammdaten des Antrags (Katalog).
@nicht-modelliert p2/abs5: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p2/abs6: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p2/abs7: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs1: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell.
@nicht-modelliert p3/abs2: Folgt der Verordnung (EU) 2016/1012, die nicht modelliert ist.
@nicht-modelliert p3/abs3: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell.
@nicht-modelliert p3/abs5: Folge des rechtzeitigen Antrags; modelliert ist nur die Rechtzeitigkeit.
@nicht-modelliert p3/abs7: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs8: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs9: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3/abs10: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3/abs11: Parteistellung im Verfahren.
@nicht-modelliert p7/abs3: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p7/abs4: Sorgfaltspflicht gegen unbeabsichtigtes Decken ohne berechenbaren Inhalt.
-/

end AustrianLawLean.OoeTZG.Zucht
