import AustrianLawLean.LandesVergabe.Vertragskern
import AustrianLawLean.NoeVergNG.Fristen

/-!
# NÖ Vergabe-Nachprüfungsgesetz: Vertrag, Geldbuße und Widerruf nach einer Feststellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000628`. Dokumentnummern: § 4 `LNO40042498`, § 7 `LNO40042473`, § 17 `LNO40042484`, § 18 `LNO40042485`.

**§ 17 Abs 1** (Auszug): Eine Feststellung gemäß § 4 Abs. 3 und 4 ist nur dann zu treffen, „wenn die Rechtswidrigkeit für den Ausgang
des Vergabeverfahrens von wesentlichem Einfluss war.“

**§ 17 Abs 9** (Auszug): „Die Höchstgrenze für eine Geldbuße beträgt 20%, im Unterschwellenbereich 10% der Auftragssumme.“

## Geltungsbeginn

Vor dem 9. Juli 2019 liefert jede Funktion `none` (`Fristen.inkraft2019`, gemessen am Tag, an dem das Verfahren vor dem
Landesverwaltungsgericht begonnen hat, § 23 Abs 2).

## Lesarten

* **Wesentlicher Einfluss bei allen Feststellungen:** § 17 Abs 1 nennt § 4 Abs 3 und 4 ganz, also auch die Feststellungen wegen
  fehlender Bekanntmachung oder Mitteilung. Die Gesetze Wiens, Oberösterreichs und Tirols nennen nur einzelne Ziffern.
* **Absehen und Aufhebung für die Zukunft:** Im Oberschwellenbereich (Abs 2) erfasst das Absehen die Aufhebung nach Abs 4 und 5, im
  Unterschwellenbereich (Abs 6) nur Abs 3 oder 4.
* **Freiwillige Bekanntmachung bei verspätetem Antrag:** Abs 8 nimmt die Abs 2 bis 7 und damit nicht Abs 9 aus; ob dann nach
  Abs 9 zweiter Satz (verspäteter Antrag) eine Geldbuße zu verhängen ist, ist offen.

* **Unterschwellenbereich, nicht offenkundig:** Ob das Unterbleiben der Nichtigerklärung ein Absehen ist, an das eine Geldbuße
  anknüpft, bleibt `offen`, obwohl VwGH Ra 2017/04/0005 (siehe unten) dafür spricht.

## Rechtsprechung

* VwGH 23. Oktober 2017, Ra 2017/04/0005, ECLI:AT:VWGH:2017:RA2017040005.L00.1, und 11. November 2015, Ra 2015/04/0073,
  ECLI:AT:VWGH:2015:RA2015040073.L00 (beide § 334 BVergG 2006): (**Analogie** für dieses Gesetz) Für die Geldbuße ist unerheblich, aus welchem Grund der Vertrag nicht
  für nichtig erklärt wurde; das gilt nach dem ersten Erkenntnis auch für entsprechende landesgesetzliche Regelungen.
* VwGH 29. Jänner 2025, Ra 2021/04/0012, ECLI:AT:VWGH:2025:RA2021040012.L00 (§ 356 Abs 10 BVergG 2018, § 22 Abs 8 StVergRG 2018):
  Die Auftragssumme, von der die Höchstgrenze gerechnet wird, enthält die Umsatzsteuer (**Analogie** für dieses Gesetz; `gesamt` in
  `geldbusseImHoechstmass` ist also der Betrag mit Umsatzsteuer).
* VwGH 9. September 2015, 2013/04/0046, ECLI:AT:VWGH:2015:2013040046.X04 (§ 22 Abs 7 und 8 StVergRG 2012): »Bei der Bestimmung der
  Höchstgrenze gemäß Abs. 7 leg.cit. spielt der Umfang des aufrecht erhaltenen Vertragsteiles keine Rolle.« Das Modell rechnet hier
  ebenso von der ganzen Auftragssumme (**Analogie**; der Text nennt keinen Teil).

Gesucht am 31. Dezember 2026 im RIS (LVwG-Volltextsuche zum Land und eine VwGH-Suche zur Geldbuße im Vergaberecht; nicht alle
Treffer gelesen, keine VfGH-Suche): in den gelesenen Treffern keine Entscheidung eines Höchstgerichts zu diesem Gesetz.

## Befunde

* **Einfluss (`noe_einfluss_immer`):** Anders als in den drei anderen Ländern steht in Niederösterreich jede Feststellung unter der
  Bedingung des wesentlichen Einflusses.

## Nicht modelliert

* Eine vom Gericht mit dem Zeitpunkt der Entscheidung ausgesprochene Aufhebung ist keine Eingabe (nur die beantragte,
  `zeitpunktBeantragt`); die Geldbuße bleibt in diesem Fall oft `offen`.
* § 17 Abs 9 letzte Sätze (Verwendung der Geldbußen) und Abs 10 (Bemessungsumstände).
* § 16 (Nichtigerklärung von Entscheidungen im Nachprüfungsverfahren).

@nicht-modelliert p17/abs10: Bemessungsumstände für das Ermessen

-/

-- Modultabelle: §§ 17 Abs 1 bis 9 und 18 NÖ Vergabe-Nachprüfungsgesetz: Nichtigerklärung, Aufhebung, Geldbuße und Höchstgrenze, Unwirksamerklärung des Widerrufs | `noe_einfluss_immer`

namespace AustrianLawLean.NoeVergNG.Rechtsfolgen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Vertragskern
open AustrianLawLean.NoeVergNG.Fristen (inkraft2019)

/-- Die Werte des NÖ Gesetzes: teilweise Aufhebung (Abs 4), Absehen erfasst im Oberschwellenbereich die Aufhebung für die Zukunft
(Abs 2), im Unterschwellenbereich nicht (Abs 6), Geldbuße auch bei teilweiser Aufhebung und nach verspätetem Antrag (Abs 9), Grenze 20
bzw. 10 Prozent der Auftragssumme. -/
def regeln : Regeln :=
  { teilaufhebung := true, absehenOberDecktZeitpunkt := true, absehenUnterDecktZeitpunkt := false, direktAusnahme := false,
    geldbusseNurOberschwelle := false, geldbusseBeiVerspaetung := true, geldbusseBeiZeitpunkt := true,
    halbeGrenzeUnterschwelle := true, grenzeVomRest := false }

/-- § 17 Abs 2 bis 8: Was geschieht mit dem Vertrag? `rechtzeitig` richtet sich nach Abs 7 (`Fristen.abs7Rechtzeitig`), die Ausnahme des Abs 8 steht in `freiwilligBekanntgemacht`.

@key p17/abs2
@key p17/abs3
@key p17/abs4
@key p17/abs5
@key p17/abs6
@key p17/abs8

-/
def vertragsfolge (verfahrenBegonnen : Datum) (f : Fall) : Option Folge :=
  if !inkraft2019 verfahrenBegonnen then none else some (folge regeln f)

/-- § 17 Abs 1: Jede Feststellung nach § 4 Abs 3 und 4 nur bei wesentlichem Einfluss; welche Feststellung begehrt ist, ändert daran nichts.

@key p17/abs1
-/
def feststellungZuTreffen (verfahrenBegonnen : Datum) (wesentlicherEinfluss : Wertung) : Option Wertung :=
  if !inkraft2019 verfahrenBegonnen then none else some wesentlicherEinfluss

/-- § 17 Abs 9: Ist eine Geldbuße zu verhängen?

@key p17/abs9

-/
def geldbusseFolge (verfahrenBegonnen : Datum) (f : Fall) : Option Busse :=
  if !inkraft2019 verfahrenBegonnen then none else some (geldbusse regeln f)

/-- § 17 Abs 9: 20 %, im Unterschwellenbereich 10 % der Auftragssumme. `gesamt`: Auftragssumme in Cent; `nichtAufgehoben`: ihr nicht aufgehobener Teil; `teilweiseAufgehoben`: Der
Vertrag wurde nur teilweise, mit dem Zeitpunkt der Entscheidung oder später aufgehoben; `betrag`: die Geldbuße in Cent.

@key p17/abs9

-/
def geldbusseImHoechstmass (verfahrenBegonnen : Datum) (oberschwelle : Bool) (gesamt nichtAufgehoben : Nat) (teilweiseAufgehoben : Bool)
    (betrag : Nat) : Option Bool :=
  if !inkraft2019 verfahrenBegonnen then none else imHoechstmass regeln oberschwelle gesamt nichtAufgehoben teilweiseAufgehoben betrag

/-- § 18: Ist der Widerruf für unwirksam zu erklären? Nach dem Widerruf ohne Mitteilung, im Unterschwellenbereich auch nach dem rechtswidrigen Widerruf, auf Antrag und bei überwiegendem Interesse der Bieter.

@key p18

-/
def widerrufUnwirksam (verfahrenBegonnen : Datum) (art : Feststellung) (oberschwelle konzession beantragt : Bool)
    (interesseBieterUeberwiegt : Wertung) : Option Wertung :=
  if !inkraft2019 verfahrenBegonnen then none
  else some (widerruf false false art oberschwelle konzession beantragt interesseBieterUeberwiegt)

/-- § 17 Abs 1: In Niederösterreich hängt jede Feststellung am wesentlichen Einfluss. -/
theorem noe_einfluss_immer (d : Datum) (w : Wertung) (h : inkraft2019 d = true) :
    feststellungZuTreffen d w = some w := by
  simp [feststellungZuTreffen, h]

/-- § 17 Abs 2 bis 6 und 9: nichtig, teilweise, aufrecht (mit Geldbuße) und das Absehen im Unterschwellenbereich. -/
example :
    vertragsfolge ⟨2026, 3, 2⟩ musterfall = some .nichtig ∧
    vertragsfolge ⟨2026, 3, 2⟩ { musterfall with nichtRueckstellbar := .ja } = some .teilweise ∧
    geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with nichtRueckstellbar := .ja } = some .zuVerhaengen ∧
    vertragsfolge ⟨2026, 3, 2⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true } = some .aufrecht ∧
    vertragsfolge ⟨2026, 3, 2⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, absehenBeantragt := true, interesseAuftraggeber := .ja,
                        zeitpunktBeantragt := true } = some .offen ∧
    geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with rechtzeitig := .nein } = some .zuVerhaengen ∧
    vertragsfolge ⟨2019, 7, 8⟩ musterfall = none ∧ vertragsfolge ⟨2019, 7, 9⟩ musterfall = some .nichtig := by decide +kernel

/-- § 17 Abs 9: 20 %, im Unterschwellenbereich 10 %, auch bei teilweiser Aufhebung von der ganzen Auftragssumme. -/
example :
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ true 100000000 40000000 true 20000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ true 100000000 100000000 false 20000001 = some false ∧
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ false 100000000 100000000 false 10000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ false 100000000 100000000 false 10000001 = some false := by decide +kernel

/-- § 18: Im Oberschwellenbereich nur nach dem Widerruf ohne Mitteilung. -/
example : widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufRechtswidrig true false true .ja = some .nein ∧
    widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufRechtswidrig false false true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufOhneMitteilung true false true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufOhneMitteilung true false true .offen = some .offen ∧
    widerrufUnwirksam ⟨2019, 7, 8⟩ .widerrufOhneMitteilung true false true .ja = none ∧
    geldbusseImHoechstmass ⟨2019, 7, 8⟩ true 100 100 false 1 = none := by decide +kernel

end AustrianLawLean.NoeVergNG.Rechtsfolgen
