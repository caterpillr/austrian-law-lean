import AustrianLawLean.Tierzucht.Verfahren

/-!
# Wiener Tierzuchtgesetz 2021: Anerkennung, Zuchtprogramme, Daten (§§ 2, 3, 18)

Gesetzesnummer `20000666`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 LWI40015603, § 3 LWI40015604, § 18 LWI40015619
(alle seit 5. November 2022).

§ 2 Abs 3 Wr. TZG 2021: „Die Frist zur Mitteilung der beabsichtigten Verweigerung der Anerkennung als Zuchtverband oder Zuchtunternehmen im Sinn des Art. 5 Abs. 1 der Verordnung (EU) 2016/1012 beträgt 60 Tage ab Antragstellung.“

§ 3 Abs 6 Wr. TZG 2021 (Auszug): „Sofern die Behörde innerhalb von vier Wochen nach Einlangen der Anzeige keine begründeten Einwände erhebt, gilt die Durchführung des Zuchtprogramms als genehmigt.“

§ 18 Abs 4 Wr. TZG 2021 (Auszug): „Im Fall der Einstellung der Führung eines Zuchtbuchs ist der Zuchtverband verpflichtet, das Zuchtbuch für fünf Jahre, gerechnet ab der Einstellung, aufzubewahren.“

## Rechtsprechung

Abfragen am 31. Dezember 2026 beim RIS: Suchwort ‚Tierzuchtgesetz‘ in den Entscheidungstexten ergab beim LVwG 3 Treffer (zwei zu § 6
Abs 4 Tir. TZG 2019, einer zum Kärntner Bienenwirtschaftsrecht), beim VwGH 12 und beim VfGH 3; nach den Normangaben der Trefferlisten
betrifft keiner der VwGH- und VfGH-Treffer das hier modellierte Gesetz (frühere Landesgesetze und anderes Recht; Texte nicht gelesen).
Die Normsuche ‚Wr TierzuchtG 2021‘ (VwGH-Rechtssätze und LVwG) ergab 0 Treffer. Die Justiz wurde nicht abgefragt.

## Geltungsbeginn

Die Fassungen gelten laut RIS seit 5. November 2022 (§ 22 Abs 1: Ablauf des Tages der Kundmachung). Die Funktionen mit Ereignistag antworten davor
`none`. Zuchtprogramme der beim Inkrafttreten nach dem Gesetz LGBl. Nr. 9/2010 rechtmäßig tätigen Zuchtverbände gelten als
genehmigt (§ 20 Abs 1).

## Befunde

* § 22 Abs 2 lässt die Wiener Tierzuchtverordnung LGBl. Nr. 30/2010 als Verordnung im Sinne des § 18 weiter gelten; § 18 regelt die
  Datenverarbeitung, die Verordnungsermächtigung steht in § 17 (Vermutung eines Redaktionsversehens, nicht in den Materialien geprüft).
* § 2 Abs 2 und § 3 Abs 1 nennen den Tierzuchtrat mit dem Verweis „(§ 16)“; er steht in § 15 (dieselbe Vermutung).

## Lesarten

* Die Fristen der Behörde in § 2 Abs 3 und 4 sind Fristen, die ihr laufen; ob ihr Ende an einem freien Tag rückt, ist offen.
* § 3 Abs 6: Bei einem Verweigerungsgrund wegen derselben Rasse „hat die Behörde die Genehmigung … bescheidmäßig zu verweigern“; ob die
  Genehmigung durch Schweigen dennoch eintritt, lässt der Text offen.

## Nicht modelliert

* Die Anerkennungsvoraussetzungen nach Art. 4 der Verordnung (EU) 2016/1012, die Stammdaten des Antrags (§ 2 Abs 1), Entzug (§ 2 Abs 5,
  § 3 Abs 10) und wesentliche Änderungen (§ 4).
* Die Aufgaben der Zuchtverbände nach § 3 Abs 7 und 8 und die Übermittlungsbefugnisse (§ 18 Abs 1 bis 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 18 Wr. TZG 2021 (Fristen der Anerkennung, Überprüfungsantrag, Genehmigung durch Schweigen, Daten) | `bescheidAusserKraft`

namespace AustrianLawLean.WrTZG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)
open AustrianLawLean.Tierzucht.Verfahren
open AustrianLawLean.Tierzucht.Besamung (fuenfJahreLaufen)

/-- Erster Tag der gelesenen Fassungen. -/
def inkraft : Datum := ⟨2022, 11, 5⟩

/-- § 2 Abs 2: Zusätzlich zu den Anforderungen des Art. 4 Abs. 3 lit. b bis d der Verordnung muss der Sitz in Wien sein. `ja` heißt: § 2
    Abs 2 steht der Anerkennung nicht entgegen. `tag` ist der Tag der Entscheidung; `none` vor dem Geltungsbeginn.
    @key p2/abs2
    @nicht-modelliert p2/abs1: Stammdaten des Antrags, Formerfordernis ohne genannte Rechtsfolge
    @nicht-modelliert p2/abs5: Entzug der Anerkennung, verweist auf Art 6 und 47 der Verordnung (EU) 2016/1012, nicht gelesen
    @nicht-modelliert p2/abs6: Datenübermittlung an den Bund, Behördenpflicht
    @nicht-modelliert p2/abs7: Meldung von Änderungen ohne Frist in Zahlen -/
def anerkennungStehtNichtEntgegen (sitzInWien : Bool) (verordnungsanforderungen : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none else some (Wertung.und (Wertung.ofBool sitzInWien) verordnungsanforderungen)

/-- Ohne Sitz in Wien ist die Anerkennung ab dem Geltungsbeginn ausgeschlossen (entfaltet die Definition). -/
theorem sitz_in_wien_noetig (w : Wertung) (tag : Datum) (h : Datum.lt tag inkraft = false) :
    anerkennungStehtNichtEntgegen false w tag = some .nein := by
  simp only [anerkennungStehtNichtEntgegen, h, Bool.false_eq_true, ite_false, Option.some.injEq]
  cases w <;> rfl

example : anerkennungStehtNichtEntgegen true .ja ⟨2026, 3, 1⟩ = some .ja
    ∧ anerkennungStehtNichtEntgegen true .offen ⟨2022, 11, 5⟩ = some .offen
    ∧ anerkennungStehtNichtEntgegen true .ja ⟨2022, 11, 4⟩ = none := by decide +kernel

/-- § 2 Abs 3: Ist die Mitteilung der beabsichtigten Verweigerung am Tag `mitteilung` innerhalb der 60 Tage ab Antragstellung?
    @key p2/abs3 -/
def mitteilungRechtzeitig (antrag mitteilung : Datum) : Option Wertung :=
  if Datum.lt antrag inkraft || Datum.lt mitteilung antrag then none
  else some (behoerdenfrist antrag (Datum.plusTage antrag 60) mitteilung)

/-- § 2 Abs 4: Ist die Entscheidung über den Überprüfungsantrag innerhalb von 90 Tagen nach dessen Einlangen?
    @key p2/abs4 -/
def entscheidungRechtzeitig (einlangen entscheidung : Datum) : Option Wertung :=
  if Datum.lt einlangen inkraft || Datum.lt entscheidung einlangen then none
  else some (behoerdenfrist einlangen (Datum.plusTage einlangen 90) entscheidung)

example : mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ = some .ja
    ∧ mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen
    ∧ mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein
    ∧ mitteilungRechtzeitig ⟨2022, 11, 4⟩ ⟨2022, 11, 10⟩ = none
    ∧ entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 29⟩ = some .ja
    ∧ entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .nein
    ∧ entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- § 3 Abs 4 und 5: Der rechtzeitige und vollständige Antrag lässt den Verweigerungsbescheid außer Kraft treten.
    @key p3/abs4
    @key p3/abs5
    @nicht-modelliert p3/abs1: Landesgebiet und Gutachten, Genehmigungsvoraussetzung nach der Verordnung (EU)
    @nicht-modelliert p3/abs2: Genehmigung in den Fällen von Art 19 der Verordnung (EU), nicht gelesen
    @nicht-modelliert p3/abs3: Form und Zustellung der Verweigerung
    @nicht-modelliert p3/abs7: Bindung an das Zuchtprogramm und räumliche Grenzen, Verhaltenspflicht ohne Rechnung
    @nicht-modelliert p3/abs8: Anzeige der Einstellung, unverzüglich ohne Frist in Zahlen
    @nicht-modelliert p3/abs10: Entzug der Genehmigung, Wertung nach Art 47 der Verordnung (EU)
    @nicht-modelliert p3/abs11: Parteistellung, keine Rechnung -/
def bescheidAusserKraft (a : Ueberpruefungsantrag) : Option Wertung :=
  if Datum.lt a.unterrichtet inkraft then none else some (wirksam a)

example : bescheidAusserKraft beispielAntrag = some .ja
    ∧ bescheidAusserKraft { beispielAntrag with unterrichtet := ⟨2022, 1, 3⟩ } = none := by
  decide +kernel

/-- § 3 Abs 6: Anzeige eines Zuchtverbands aus einem anderen Bundesland (Frist vier Wochen nach Einlangen, begründete Einwände).
    @key p3/abs6 -/
def anzeige (a : Anzeige) (tag : Datum) : Option Anzeigestand :=
  if Datum.lt a.einlangen inkraft then none else anzeigestand a tag

example : anzeige beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt
    ∧ anzeige { beispielAnzeige with einlangen := ⟨2022, 11, 4⟩ } ⟨2026, 3, 31⟩ = none := by
  decide +kernel

/-- § 3 Abs 9: Mit Aussetzung, Entziehung oder endgültiger Einstellung im Hauptsitzland geht das Recht verloren, das Programm in Wien
    durchzuführen. `false` heißt nur, dass Abs 9 es nicht nimmt. Die Funktion gibt nur die Aufzählung des Abs 9 wieder. `tag` ist der
    Tag des Ereignisses im Hauptsitzland; `none` vor dem Geltungsbeginn.
    @key p3/abs9 -/
def rechtVerlorenNachAbs9 (ausgesetztOderEntzogen endgueltigEingestellt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (ausgesetztOderEntzogen || endgueltigEingestellt)

/-- § 18 Abs 4: Das Zuchtbuch ist nach Einstellung der Führung am Tag `tag` noch aufzubewahren.
    @key p18/abs4
    @nicht-modelliert p18/abs1: Ermächtigung zur Datenverarbeitung, Katalog
    @nicht-modelliert p18/abs2: Ermächtigung zur Datenverarbeitung, Katalog
    @nicht-modelliert p18/abs3: Übermittlungsbefugnisse, Wertung -/
def zuchtbuchAufzubewahren (einstellung tag : Datum) : Option Bool :=
  if Datum.lt einstellung inkraft || Datum.lt tag einstellung then none else some (fuenfJahreLaufen einstellung tag)

example : rechtVerlorenNachAbs9 false false ⟨2026, 3, 1⟩ = some false ∧ rechtVerlorenNachAbs9 true false ⟨2022, 11, 5⟩ = some true
    ∧ rechtVerlorenNachAbs9 false true ⟨2026, 3, 1⟩ = some true ∧ rechtVerlorenNachAbs9 true true ⟨2022, 11, 4⟩ = none
    ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false
    ∧ zuchtbuchAufzubewahren ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

/-- § 18 Abs 5: Muss eine nach § 18 Abs 1 und 2 ermächtigte Stelle am Tag `tag` die personenbezogenen Daten löschen (längstens sieben Jahre nach der letzten
    inhaltlichen Verarbeitung)? `gebunden`: Die Stelle gehört zu denen, die der Absatz nennt. `false` heißt nicht „darf behalten“.
    `none` vor dem Geltungsbeginn.
    @key p18/abs5 -/
def datenZuLoeschen (gebunden : Bool) (letzteVerarbeitung tag : Datum) (verfahrenAnhaengig laengerePflicht : Bool) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (loeschpflicht gebunden letzteVerarbeitung tag verfahrenAnhaengig laengerePflicht)

example : datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 10⟩ false false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = some true
    ∧ datenZuLoeschen false ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ true false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false true = some false
    ∧ datenZuLoeschen true ⟨2010, 1, 1⟩ ⟨2022, 11, 4⟩ false false = none
    ∧ datenZuLoeschen true ⟨2010, 1, 1⟩ ⟨2022, 11, 5⟩ false false = some true := by
  decide +kernel

end AustrianLawLean.WrTZG.Verfahren
