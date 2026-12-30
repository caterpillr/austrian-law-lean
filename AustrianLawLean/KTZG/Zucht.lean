import AustrianLawLean.Tierzucht.Halter

/-!
# Kärntner Tierzuchtgesetz 2020: Anerkennung, Zuchtprogramm aus einem anderen Land, Natursprung

Gesetzesnummer `20000373`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 (`LKT40014834`), § 3 (`LKT40014835`), § 7 (`LKT40014839`). Alle seit dem 29. Juli 2020; keine frühere Fassung im RIS.

§ 2 Abs 6 K-TZG 2020 (Auszug): „beträgt 50 Tage nach Erhalt der begründeten Erklärung der Behörde.“

§ 3 Abs 4 K-TZG 2020 (Auszug): „Wenn die Behörde innerhalb von vier Wochen nach Erhalt dieser Anzeige keine begründeten Einwände erhebt, gilt die Durchführung des Zuchtprogramms in Kärnten als genehmigt.“

## Geltungsbeginn

Seit 29. Juli 2020 (§ 21 Abs 1). Anzeigen davor richten sich nach dem Kärntner Tierzuchtgesetz 2008, das nicht gelesen ist;
die Fiktion antwortet dann offen. Übergangsrecht (§ 21 Abs 2 bis 4): Anerkannte Zuchtorganisationen und ihre Programme
gelten weiter; nicht modelliert.

## Nicht modelliert

* Die Anforderungen der Verordnung (EU) 2016/1012 (Parameter), Gutachten, Meldungen (§ 2 Abs 5), Entzug (§ 2 Abs 8, § 3
  Abs 9), Verfahren nach § 3 Abs 5 (Programme aus anderen Mitgliedstaaten) außer der Überprüfungsfrist.
* § 7 Abs 3 und 4 (Tierzuchtbescheinigung auf Verlangen, unbeabsichtigtes Decken).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Ktn 2020‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 7 K-TZG 2020 (Anerkennung, Fristen 50 und 80 Tage, Fiktion nach vier Wochen, Belegschein) | `kaernten_anerkennung_ohne_sitz`

namespace AustrianLawLean.KTZG.Zucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3 Abs 4 K-TZG 2020: Die Behörde hat vier Wochen ab Erhalt der Anzeige. -/
def fristEnde (eingelangt : Datum) : Datum := Datum.plusTage eingelangt 28

/-- § 3 Abs 4 K-TZG 2020: Gilt die Durchführung des Zuchtprogramms eines Verbands aus einem anderen Bundesland am Tag `heute` durch
    Schweigen der Behörde als genehmigt? Anzeigen vor dem Inkrafttreten: offen (das frühere Gesetz ist nicht gelesen).
    Angenommen: Der Verband hat seinen Sitz in einem anderen Bundesland und führt dort das Programm rechtmäßig durch.
    @key p3@LKT40014835/abs4 -/
def genehmigtDurchSchweigen (eingelangt heute : Datum) (einwand : Option Datum) (unterlagenVollstaendig : Wertung) : Wertung :=
  if Datum.lt eingelangt ⟨2020, 7, 29⟩ then .offen
  else Halter.durchSchweigen eingelangt (fristEnde eingelangt) heute einwand unterlagenVollstaendig

/-- § 3 Abs 6 Z 3 K-TZG 2020 (Verfahren für Verbände aus anderen Mitgliedstaaten und Vertragsstaaten): Ist der Antrag auf Überprüfung der verweigerten Genehmigung (Art. 12 Abs. 8 der Verordnung (EU)
    2016/1012) am Tag `antrag` rechtzeitig, wenn die Unterrichtung bzw. Zustellung am Tag `unterrichtet` erfolgte?
    Vier Wochen; ein Ende an einem freien Tag und das Frühjahr 2020 rechnet `Halter.ueberpruefungRechtzeitig`.
    @key p3@LKT40014835/abs6/z3 -/
def ueberpruefungRechtzeitig (unterrichtet antrag : Datum) : Wertung :=
  Halter.ueberpruefungRechtzeitig ⟨2020, 7, 29⟩ unterrichtet antrag

/-- § 3 Abs 6 Z 4 Satz 1 K-TZG 2020: Tritt der Bescheid über die Verweigerung außer Kraft? Ja, wenn der Antrag auf
    Überprüfung gemäß Z 3 fristgerecht gestellt ist. `gemaessZ3`: Enthält er die Gründe und ist er deutsch oder mit
    deutscher Übersetzung gestellt?
    @key p3@LKT40014835/abs6/z4/satz1 -/
def bescheidTrittAusserKraft (unterrichtet antrag : Datum) (gemaessZ3 : Wertung) : Wertung :=
  Wertung.und (ueberpruefungRechtzeitig unterrichtet antrag) gemaessZ3

/- Mutation: Das Vertauschen der Argumente von `Wertung.und` in `bescheidTrittAusserKraft` überlebt,
weil `und` kommutativ ist (gleichwertige Fassung). -/

/-- Unterrichtung am 2. März 2026: Mit Antrag am 30. März samt Gründen tritt der Bescheid außer Kraft, am 31. März
    oder ohne Gründe nicht. -/
theorem kaernten_bescheid_ausser_kraft :
    bescheidTrittAusserKraft ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .ja = .ja ∧
    bescheidTrittAusserKraft ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .ja = .nein ∧
    bescheidTrittAusserKraft ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .nein = .nein ∧
    bescheidTrittAusserKraft ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .offen = .offen := by
  decide +kernel

/-- § 2 Abs 6 K-TZG 2020: Verlangt die Antragstellerin die Überprüfung der beabsichtigten Verweigerung der Anerkennung
    rechtzeitig? 50 Tage ab Erhalt der begründeten Erklärung (`erhalten`).
    @key p2@LKT40014834/abs6 -/
def verweigerungsUeberpruefungRechtzeitig (erhalten antrag : Datum) : Wertung :=
  if Datum.lt erhalten ⟨2020, 7, 29⟩ then .offen
  else GrundverkehrFrist.antragsfristAnhaengig erhalten (Datum.plusTage erhalten 50) (Datum.plusTage erhalten 50) antrag

/-- § 2 Abs 7 K-TZG 2020: Läuft die Frist der Behörde von 80 Tagen für die Entscheidung am Tag `heute` noch? Beginn mit dem
    Antrag auf Überprüfung (Lesart). `fristgerecht`: Wurde die Überprüfung fristgerecht verlangt (Abs 6)? Nur dann läuft
    diese Frist.
    @key p2@LKT40014834/abs7 -/
def entscheidungsfristLaeuft (fristgerecht : Wertung) (verlangt heute : Datum) : Wertung :=
  if Datum.lt verlangt ⟨2020, 7, 29⟩ then .offen
  else Wertung.und fristgerecht (GrundverkehrFrist.behoerdenfrist verlangt (Datum.plusTage verlangt 80) heute)

/-- § 2 Abs 1 K-TZG 2020: Sitz in Kärnten und die Anforderungen der Verordnung (EU) 2016/1012.
    @key p2@LKT40014834/abs1 -/
def anerkennung (stichtag : Datum) (sitzImLand : Bool) (unionsrechtErfuellt : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2020, 7, 29⟩ then .offen
  else if sitzImLand then unionsrechtErfuellt else .nein

/-- Ohne Sitz im Land wird ab Inkrafttreten nie anerkannt, auch wenn das Unionsrecht erfüllt ist. -/
theorem kaernten_anerkennung_ohne_sitz (tag : Datum) (u : Wertung) (h : Datum.lt tag ⟨2020, 7, 29⟩ = false) :
    anerkennung tag false u = .nein := by
  simp [anerkennung, h]

/-- § 7 K-TZG 2020: Muss nach der Belegung eines in Kärnten zugeführten Tiers im Natursprung am Tag `belegung` ein Belegschein ausgefolgt und darüber aufgezeichnet
    werden? Nicht in Betriebssystemen mit gemeinsamer Herde (Abs 2). Vor dem Inkrafttreten: offen.
    @key p7@LKT40014839/abs2 -/
def belegscheinPflicht (belegung : Datum) (gemeinsameHerde : Bool) : Wertung :=
  if Datum.lt belegung ⟨2020, 7, 29⟩ then .offen
  else if gemeinsameHerde then .nein else .ja

/-- § 7 K-TZG 2020 Abs 1: Sind Belegschein und Aufzeichnungen zur Belegung am Tag `belegung` am Tag `tag` noch aufzubewahren?
    Mindestens fünf Jahre ab Belegung (`Halter.aufzubewahren`).
    @key p7@LKT40014839/abs1 -/
def belegAufbewahren (belegung : Datum) (gemeinsameHerde : Bool) (tag : Datum) : Wertung :=
  Wertung.und (belegscheinPflicht belegung gemeinsameHerde) (Wertung.ofBool (Halter.aufzubewahren belegung tag))

example : belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 10⟩ = .ja ∧ belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 11⟩ = .nein ∧
    belegAufbewahren ⟨2026, 3, 10⟩ true ⟨2027, 3, 10⟩ = .nein ∧ belegscheinPflicht ⟨2018, 3, 10⟩ false = .offen := by
  decide +kernel

example : genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none .ja = .nein ∧
    genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none .ja = .ja ∧
    verweigerungsUeberpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 21⟩ = .ja ∧
    verweigerungsUeberpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 22⟩ = .nein ∧
    entscheidungsfristLaeuft .ja ⟨2026, 3, 2⟩ ⟨2026, 5, 21⟩ = .ja ∧ entscheidungsfristLaeuft .ja ⟨2026, 3, 2⟩ ⟨2026, 5, 22⟩ = .nein ∧
    anerkennung ⟨2026, 3, 2⟩ false .ja = .nein := by
  decide +kernel

/-- Vor dem Inkrafttreten rechnet keine der Fristen. -/
example : ueberpruefungRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen ∧
    entscheidungsfristLaeuft .ja ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen ∧
    verweigerungsUeberpruefungRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p2@LKT40014834/abs2: Stammdaten des Antrags (Katalog).
@nicht-modelliert p2@LKT40014834/abs3: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell.
@nicht-modelliert p2@LKT40014834/abs4: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p2@LKT40014834/abs5: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p2@LKT40014834/abs8: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3@LKT40014835/abs1: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell. Die Genehmigungsvoraussetzungen folgen der Verordnung.
@nicht-modelliert p3@LKT40014835/abs2: Folgt der Verordnung (EU) 2016/1012, die nicht modelliert ist.
@nicht-modelliert p3@LKT40014835/abs3: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3@LKT40014835/abs5: Folgt der Verordnung (EU) 2016/1012, die nicht modelliert ist.
@nicht-modelliert p3@LKT40014835/abs6/satz1: Einleitungssatz ohne eigene Rechtsfolge.
@nicht-modelliert p3@LKT40014835/abs6/z1/satz1: Form und Zustellung der Verweigerung (Bescheid), keine eigene Rechnung.
@nicht-modelliert p3@LKT40014835/abs6/z1/satz2: Inhalt der Rechtsmittelbelehrung.
@nicht-modelliert p3@LKT40014835/abs6/z2: Mitteilung an den Bund zur Übermittlung an die Europäische Kommission.
@nicht-modelliert p3@LKT40014835/abs6/z4/satz2: Pflicht der Behörde, erneut zu entscheiden; ohne Frist und ohne eigenen Ausgang.
@nicht-modelliert p3@LKT40014835/abs6/z5: Wem Parteistellung zukommt, ergibt sich unmittelbar aus dem Satz; keine Rechnung.
@nicht-modelliert p3@LKT40014835/abs7: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3@LKT40014835/abs8: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3@LKT40014835/abs9: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p3@LKT40014835/abs10: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3@LKT40014835/abs11: Anzeige- oder Verhaltenspflicht des Zuchtverbands ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p7@LKT40014839/abs3: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p7@LKT40014839/abs4: Sorgfaltspflicht gegen unbeabsichtigtes Decken ohne berechenbaren Inhalt.
-/

end AustrianLawLean.KTZG.Zucht
