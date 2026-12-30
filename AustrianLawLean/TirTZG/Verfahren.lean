import AustrianLawLean.Tierzucht.Verfahren

/-!
# Tiroler Tierzuchtgesetz 2019: Anerkennung, Zuchtprogramme, Daten (§§ 2, 3, 20)

Gesetzesnummer 20000785. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 LTI40042358, § 3 LTI40042359, § 20 LTI40042376
(alle seit 1. Mai 2019).

§ 2 Abs 2 Tir. TZG 2019 (Auszug): „Die Anerkennung als Zuchtverband oder Zuchtunternehmen ist zu erteilen, wenn der Antragsteller seinen Sitz in Tirol hat“

§ 3 Abs 3 Tir. TZG 2019 (Auszug): „Erhebt die Behörde innerhalb von vier Wochen nach Einlangen der Anzeige keine begründeten Einwände, so gilt die Durchführung des Zuchtprogramms in Tirol als genehmigt.“

§ 20 Abs 8 Tir. TZG 2019 (Auszug): „ist ein anerkannter Zuchtverband bzw. ein anerkanntes Zuchtunternehmen verpflichtet, die Aufbewahrung des Zuchtbuches für fünf Jahre, gerechnet ab der Einstellung, sicherzustellen.“

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2019 in Kraft (§ 23 Abs 1). Für Ereignisse davor antwortet das Modell `none`. § 21 führt befristete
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

-- Modultabelle: §§ 2, 3, 20 Tir. TZG 2019 (Anerkennung, Überprüfungsantrag, Genehmigung durch Schweigen, Daten) | `sitz_in_tirol_noetig`

namespace AustrianLawLean.TirTZG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tierzucht.Verfahren
open AustrianLawLean.Tierzucht.Besamung (fuenfJahreLaufen)

/-- Erster Tag der gelesenen Fassungen. -/
def inkraft : Datum := ⟨2019, 5, 1⟩

/-- § 2 Abs 2: Die Anerkennung ist zu erteilen, wenn der Sitz in Tirol ist und die Anforderungen des Art. 4 Abs. 3 lit. b bis d der
    Verordnung erfüllt sind. -/
def anerkennungZuErteilen (sitzInTirol : Bool) (verordnungsanforderungen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool sitzInTirol) verordnungsanforderungen

/-- Ohne Sitz in Tirol verlangt § 2 Abs 2 die Anerkennung nicht. -/
theorem sitz_in_tirol_noetig (w : Wertung) : anerkennungZuErteilen false w = .nein := by
  cases w <;> rfl

example : anerkennungZuErteilen true .ja = .ja ∧ anerkennungZuErteilen true .offen = .offen := by decide

/-- § 3 Abs 1 lit. e und f: Der rechtzeitige und vollständige Antrag lässt den Verweigerungsbescheid außer Kraft treten. -/
def bescheidAusserKraft (a : Ueberpruefungsantrag) : Option Wertung :=
  if Datum.lt a.unterrichtet inkraft then none else some (wirksam a)

example : bescheidAusserKraft beispielAntrag = some .ja
    ∧ bescheidAusserKraft { beispielAntrag with unterrichtet := ⟨2019, 4, 30⟩, eingebracht := ⟨2019, 5, 2⟩ } = none
    ∧ bescheidAusserKraft ⟨⟨2020, 3, 20⟩, ⟨2020, 5, 4⟩, true, true⟩ = some .offen
    ∧ bescheidAusserKraft ⟨⟨2021, 3, 1⟩, ⟨2021, 5, 4⟩, true, true⟩ = some .nein := by
  decide +kernel

/-- § 3 Abs 3: Anzeige eines Zuchtverbands aus einem anderen Bundesland. -/
def anzeige (a : Anzeige) (tag : Datum) : Option Anzeigestand :=
  if Datum.lt a.einlangen inkraft then none else anzeigestand a tag

example : anzeige beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt
    ∧ anzeige beispielAnzeige ⟨2026, 3, 30⟩ = some .fristLaeuft
    ∧ anzeige { beispielAnzeige with einlangen := ⟨2020, 3, 10⟩ } ⟨2020, 4, 14⟩ = some .offen
    ∧ anzeige { beispielAnzeige with einlangen := ⟨2019, 4, 30⟩ } ⟨2026, 3, 31⟩ = none := by
  decide +kernel

/-- § 3 Abs 7: Mit dem Widerruf oder der endgültigen Einstellung im Hauptsitzland geht das Recht verloren, das Programm in Tirol
    durchzuführen. `false` heißt nur, dass Abs 7 es nicht nimmt. -/
def rechtVerlorenNachAbs7 (widerrufen endgueltigEingestellt : Bool) : Bool := widerrufen || endgueltigEingestellt

/-- § 20 Abs 8: Die Aufbewahrung des Zuchtbuchs ist am Tag `tag` noch sicherzustellen. -/
def zuchtbuchAufzubewahren (einstellung tag : Datum) : Bool := fuenfJahreLaufen einstellung tag

example : rechtVerlorenNachAbs7 false false = false ∧ rechtVerlorenNachAbs7 true false = true ∧ rechtVerlorenNachAbs7 false true = true
    ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false := by
  decide +kernel

end AustrianLawLean.TirTZG.Verfahren
