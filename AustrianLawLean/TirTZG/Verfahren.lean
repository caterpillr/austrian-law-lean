import AustrianLawLean.Tierzucht.Verfahren

/-!
# Tiroler Tierzuchtgesetz 2019: Anerkennung, Zuchtprogramme, Daten (§§ 2, 3, 20)

Gesetzesnummer `20000785`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 LTI40042358, § 3 LTI40042359, § 20 LTI40042376
(alle seit 1. Mai 2019).

§ 2 Abs 2 Tir. TZG 2019 (Auszug): „Die Anerkennung als Zuchtverband oder Zuchtunternehmen ist zu erteilen, wenn der Antragsteller seinen Sitz in Tirol hat“

§ 3 Abs 3 Tir. TZG 2019 (Auszug): „Erhebt die Behörde innerhalb von vier Wochen nach Einlangen der Anzeige keine begründeten Einwände, so gilt die Durchführung des Zuchtprogramms in Tirol als genehmigt.“

§ 20 Abs 8 Tir. TZG 2019 (Auszug): „ist ein anerkannter Zuchtverband bzw. ein anerkanntes Zuchtunternehmen verpflichtet, die Aufbewahrung des Zuchtbuches für fünf Jahre, gerechnet ab der Einstellung, sicherzustellen.“

## Rechtsprechung

Abfragen am 31. Dezember 2026 beim RIS: Suchwort ‚Tierzuchtgesetz‘ in den Entscheidungstexten ergab beim LVwG 3 Treffer (zwei zu § 6
Abs 4 Tir. TZG 2019, einer zum Kärntner Bienenwirtschaftsrecht), beim VwGH 12 und beim VfGH 3; nach den Normangaben der Trefferlisten
betrifft keiner der VwGH- und VfGH-Treffer das hier modellierte Gesetz (frühere Landesgesetze und anderes Recht; Texte nicht gelesen).
Die Normsuche ‚Tir TierzuchtG 2019 §6‘ (LVwG) ergab die beiden Erkenntnisse zu § 6 Abs 4. Die Justiz wurde nicht abgefragt.
Die beiden LVwG-Erkenntnisse betreffen nur § 6 Abs 4 (siehe `TirTZG.Besamung`).

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2019 in Kraft (§ 23 Abs 1). Für Ereignisse davor antworten die Funktionen mit Tageseingabe `none`. § 21 führt befristete
Anerkennungen und Genehmigungen nach dem Gesetz 2008 bis zum Ende ihrer Befristung weiter. Fristen, die den 22. März bis 30. April 2020
berühren, sind nach dem COVID-19-VwBG verlängert oder unterbrochen; das Modell antwortet dort `offen`, wo die Frist sonst abgelaufen wäre.

## Lesarten

* § 2 Abs 2 ist eine Muss-Bestimmung: Sind Sitz und die Anforderungen der Verordnung gegeben, ist anzuerkennen. Das Ergebnis `ja` heißt
  nur, dass § 2 Abs 2 die Anerkennung verlangt; das Gutachten des Tierzuchtrates ist vorher einzuholen.

## Nicht modelliert

* Die Stammdaten des Antrags (§ 2 Abs 1), die Meldungen an Bund und Kommission (§ 2 Abs 3 und 4, § 3 Abs 1 lit. d).
* Die Behandlung genehmigter Änderungen (§ 3 Abs 5 und 6) und die Aufgaben der Zuchtverbände nach § 3 Abs 2, 4 und 8.
* Die Datenarten und Übermittlungen nach § 20 Abs 3, 4, 6, 7 und 9.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 20 Tir. TZG 2019 (Anerkennung, Überprüfungsantrag, Genehmigung durch Schweigen, Daten) | `bescheidAusserKraft`

namespace AustrianLawLean.TirTZG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tierzucht.Verfahren
open AustrianLawLean.Tierzucht.Besamung (fuenfJahreLaufen)

/-- Erster Tag der gelesenen Fassungen. -/
def inkraft : Datum := ⟨2019, 5, 1⟩

/-- § 2 Abs 2: Die Anerkennung ist zu erteilen, wenn der Sitz in Tirol ist und die Anforderungen des Art. 4 Abs. 3 lit. b bis d der
    Verordnung erfüllt sind. `tag` ist der Tag der Entscheidung; `none` vor dem Geltungsbeginn.
    @key p2/abs2
    @nicht-modelliert p2/abs1: Stammdaten des Antrags, Formerfordernis
    @nicht-modelliert p2/abs3: Datenübermittlung an den Bund
    @nicht-modelliert p2/abs4: Mitteilung abweisender Entscheidungen an den Bund
    @nicht-modelliert p2/abs5: Meldung von Änderungen ohne Frist in Zahlen -/
def anerkennungZuErteilen (sitzInTirol : Bool) (verordnungsanforderungen : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none else some (Wertung.und (Wertung.ofBool sitzInTirol) verordnungsanforderungen)

/-- Ohne Sitz in Tirol verlangt § 2 Abs 2 die Anerkennung ab dem Geltungsbeginn nicht (entfaltet die Definition). -/
theorem sitz_in_tirol_noetig (w : Wertung) (tag : Datum) (h : Datum.lt tag inkraft = false) :
    anerkennungZuErteilen false w tag = some .nein := by
  simp only [anerkennungZuErteilen, h, Bool.false_eq_true, ite_false, Option.some.injEq]
  cases w <;> rfl

example : anerkennungZuErteilen true .ja ⟨2026, 3, 1⟩ = some .ja
    ∧ anerkennungZuErteilen true .offen ⟨2019, 5, 1⟩ = some .offen
    ∧ anerkennungZuErteilen true .ja ⟨2019, 4, 30⟩ = none := by decide +kernel

/-- § 3 Abs 1 lit. e und f: Der rechtzeitige und vollständige Antrag lässt den Verweigerungsbescheid außer Kraft treten.
    @key p3/abs1
    @nicht-modelliert p3/abs2: Bindung an das Zuchtprogramm und räumliche Grenzen, Verhaltenspflicht
    @nicht-modelliert p3/abs4: Benachrichtigung der Behörde, keine Frist
    @nicht-modelliert p3/abs5: Genehmigungsvermerk auf Änderungen, Behördenhandlung
    @nicht-modelliert p3/abs6: Anzeige genehmigter Änderungen, unverzüglich
    @nicht-modelliert p3/abs8: Anzeige der Einstellung, unverzüglich -/
def bescheidAusserKraft (a : Ueberpruefungsantrag) : Option Wertung :=
  if Datum.lt a.unterrichtet inkraft then none else some (wirksam a)

example : bescheidAusserKraft beispielAntrag = some .ja
    ∧ bescheidAusserKraft { beispielAntrag with unterrichtet := ⟨2019, 4, 30⟩, eingebracht := ⟨2019, 5, 2⟩ } = none
    ∧ bescheidAusserKraft ⟨⟨2020, 3, 20⟩, ⟨2020, 5, 4⟩, true, true⟩ = some .offen
    ∧ bescheidAusserKraft ⟨⟨2021, 3, 1⟩, ⟨2021, 5, 4⟩, true, true⟩ = some .nein := by
  decide +kernel

/-- § 3 Abs 3: Anzeige eines Zuchtverbands aus einem anderen Bundesland. Einen Verweigerungsgrund neben den begründeten Einwänden
    nennt das Tiroler Gesetz nicht; die Eingabe `verweigerungsgrund` wird nicht gelesen.
    @key p3/abs3 -/
def anzeige (a : Anzeige) (tag : Datum) : Option Anzeigestand :=
  if Datum.lt a.einlangen inkraft then none else anzeigestand { a with verweigerungsgrund := .nein } tag

example : anzeige beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt
    ∧ anzeige beispielAnzeige ⟨2026, 3, 30⟩ = some .fristLaeuft
    ∧ anzeige { beispielAnzeige with einlangen := ⟨2020, 3, 10⟩ } ⟨2020, 4, 14⟩ = some .offen
    ∧ anzeige { beispielAnzeige with einlangen := ⟨2019, 4, 30⟩ } ⟨2026, 3, 31⟩ = none := by
  decide +kernel

/-- § 3 Abs 7: Mit dem Widerruf oder der endgültigen Einstellung im Hauptsitzland geht das Recht verloren, das Programm in Tirol
    durchzuführen. `false` heißt nur, dass Abs 7 es nicht nimmt. Die Funktion gibt nur die Aufzählung des Abs 7 wieder. `tag` ist der
    Tag des Ereignisses im Hauptsitzland; `none` vor dem Geltungsbeginn.
    @key p3/abs7 -/
def rechtVerlorenNachAbs7 (widerrufen endgueltigEingestellt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (widerrufen || endgueltigEingestellt)

/-- § 20 Abs 8: Die Aufbewahrung des Zuchtbuchs ist am Tag `tag` noch sicherzustellen.
    @key p20/abs8
    @nicht-modelliert p20/abs1: Verantwortlicher nach der DSGVO, Zuweisung
    @nicht-modelliert p20/abs2: Verantwortlicher nach der DSGVO, Zuweisung
    @nicht-modelliert p20/abs3: Datenarten, Katalog
    @nicht-modelliert p20/abs4: Übermittlungsbefugnisse
    @nicht-modelliert p20/abs6: Begriff der Identifikationsdaten, Katalog
    @nicht-modelliert p20/abs7: Begriff der Erreichbarkeitsdaten, Katalog
    @nicht-modelliert p20/abs9: Übermittlung an Dritte, Wertung -/
def zuchtbuchAufzubewahren (einstellung tag : Datum) : Option Bool :=
  if Datum.lt einstellung inkraft || Datum.lt tag einstellung then none else some (fuenfJahreLaufen einstellung tag)

example : rechtVerlorenNachAbs7 false false ⟨2026, 3, 1⟩ = some false ∧ rechtVerlorenNachAbs7 true false ⟨2019, 5, 1⟩ = some true
    ∧ rechtVerlorenNachAbs7 false true ⟨2026, 3, 1⟩ = some true ∧ rechtVerlorenNachAbs7 true true ⟨2019, 4, 30⟩ = none
    ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false
    ∧ zuchtbuchAufzubewahren ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

/-- § 20 Abs 5: Muss eine nach § 20 Abs 1 und 2 verantwortliche Stelle am Tag `tag` die personenbezogenen Daten löschen (längstens sieben Jahre nach der letzten
    inhaltlichen Verarbeitung)? `gebunden`: Die Stelle gehört zu denen, die der Absatz nennt. `false` heißt nicht „darf behalten“.
    `none` vor dem Geltungsbeginn.
    @key p20/abs5 -/
def datenZuLoeschen (gebunden : Bool) (letzteVerarbeitung tag : Datum) (verfahrenAnhaengig laengerePflicht : Bool) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (loeschpflicht gebunden letzteVerarbeitung tag verfahrenAnhaengig laengerePflicht)

example : datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 10⟩ false false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = some true
    ∧ datenZuLoeschen false ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ true false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false true = some false
    ∧ datenZuLoeschen true ⟨2010, 1, 1⟩ ⟨2019, 4, 30⟩ false false = none
    ∧ datenZuLoeschen true ⟨2010, 1, 1⟩ ⟨2019, 5, 1⟩ false false = some true := by
  decide +kernel

end AustrianLawLean.TirTZG.Verfahren
