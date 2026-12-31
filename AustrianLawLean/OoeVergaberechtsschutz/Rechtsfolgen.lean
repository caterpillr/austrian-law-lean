import AustrianLawLean.LandesVergabe.Vertragskern
import AustrianLawLean.OoeVergaberechtsschutz.Fristen

/-!
# Oö. Vergaberechtsschutzgesetz 2006: Vertrag, Geldbuße und Widerruf nach einer Feststellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000435`. Dokumentnummern: § 2 `LOO40019226`, § 16 `LOO40019238`, § 16a `LOO40014333`.

**§ 16 Abs 1** (Auszug): Eine Feststellung ist nur zu treffen, „wenn die Rechtswidrigkeit für den Ausgang des Vergabeverfahrens von
wesentlichem Einfluss war.“

**§ 16 Abs 7** (Auszug): „Die Höchstgrenze für eine Geldbuße beträgt 20 Prozent, im Unterschwellenbereich 10 Prozent der
Auftragssumme.“

## Geltungsbeginn

Vor dem 5. Oktober 2018 liefert jede Funktion `none` (`Fristen.inkraft2018`, gemessen am Tag des Zuschlags bzw. Widerrufs, `stichtag`).
§ 16 galt davor in anderen Fassungen, die nicht modelliert sind.

## Lesarten

* **Geldbuße bei teilweiser Aufhebung (Abs 4):** § 16 Abs 7 nennt nur das Absehen von der Nichtigerklärung. Der VwGH sieht die für
  diesen Fall vorgesehene Geldbuße des § 334 BVergG 2006 auch beim nicht rückabwickelbaren Vertragsteil (2013/04/0046 X01 und X02
  zur Fassung 2012 in der Steiermark, mit 2012/04/0070); das Modell gibt `zuVerhaengen` (**Analogie**), wie in der Steiermark.
* **Geldbuße bei Aufhebung für die Zukunft (Abs 5):** § 16 Abs 7 nennt sie nicht; wie § 22 Abs 8 StVergRG 2018 bleibt es `offen`.
  Gegenlesart: VwGH Ra 2017/04/0005 hält unerheblich, aus welchem Grund nicht für nichtig erklärt wurde. Im Oberschwellenbereich
  verlangt außerdem Art 2d Abs 2 RL 89/665/EWG (Fassung 2014, nach dem Richtlinientext gelesen) bei einer nur für die Zukunft
  wirkenden Unwirksamkeit alternative Sanktionen nach Art 2e Abs 2; das sind Geldbußen oder eine kürzere Laufzeit.
* **Unterschwellenbereich, nicht offenkundig:** Der Vertrag bleibt dann ohne Absehen auf Antrag; ob das ein Absehen im Sinn des Abs 7
  ist, bleibt `offen`, obwohl der genannte VwGH-Satz für eine Geldbuße spricht.
* **Verspäteter Antrag:** Abs 9 nimmt die Abs 2 bis 8 und damit die Geldbuße aus. § 16 ordnet dann keine an. Vorbehalt:
  VwGH Ra 2017/04/0005 betraf selbst einen verspäteten Antrag (dort § 334 BVergG 2006) und ließ offen, ob eine Regel, die dann von
  der Geldbuße absieht, unionsrechtskonform wäre.
* **Absehen und Aufhebung für die Zukunft:** Abs 2 und 6 nennen die Aufhebung nach Abs 4 und 5.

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

* **Verspäteter Antrag ohne Geldbuße (`oo_verspaetet_keine_geldbusse`):** Anders als Tirol und Niederösterreich (und Wien im
  Oberschwellenbereich) sieht Oberösterreich nach einem verspäteten Antrag keine Geldbuße vor.

## Nicht modelliert

* Eine vom Gericht mit dem Zeitpunkt der Entscheidung ausgesprochene Aufhebung ist keine Eingabe (nur die beantragte,
  `zeitpunktBeantragt`); ist sie beantragt, bleibt die Geldbuße offen.
* § 16 Abs 8: Die zwölf Bemessungsumstände der Geldbuße (Katalog für die Ermessensausübung).
* § 16 Abs 7 letzter Satz (Verwendung der Geldbußen).

@nicht-modelliert p16/abs7/satz3-6: Verwendung der Geldbußen
@nicht-modelliert p16/abs8: Katalog der Bemessungsumstände für das Ermessen

-/

-- Modultabelle: §§ 16 Abs 1 bis 7, 9, 10 und 16a Oö. Vergaberechtsschutzgesetz 2006: Nichtigerklärung, Aufhebung, Geldbuße und Höchstgrenze, Unwirksamerklärung des Widerrufs | `oo_verspaetet_keine_geldbusse`

namespace AustrianLawLean.OoeVergaberechtsschutz.Rechtsfolgen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Vertragskern
open AustrianLawLean.OoeVergaberechtsschutz.Fristen (inkraft2018)

/-- Die Werte des Oö. Vergaberechtsschutzgesetzes 2006: teilweise Aufhebung (Abs 4), Absehen erfasst die Aufhebung für die Zukunft
(Abs 2 und 6), Geldbuße (Abs 7) nicht nach verspätetem Antrag (Abs 9), Grenze 20 bzw. 10 Prozent der
Auftragssumme. -/
def regeln : Regeln :=
  { teilaufhebung := true, absehenOberDecktZeitpunkt := true, absehenUnterDecktZeitpunkt := true, direktAusnahme := false,
    geldbusseNurOberschwelle := false, geldbusseBeiVerspaetung := false, geldbusseBeiZeitpunkt := false,
    halbeGrenzeUnterschwelle := true, grenzeVomRest := false }

/-- § 16 Abs 2 bis 6, 9 und 10: Was geschieht mit dem Vertrag? `rechtzeitig` richtet sich nach Abs 9 (`Fristen.abs9Rechtzeitig`), die Ausnahme des Abs 10 steht in `freiwilligBekanntgemacht`.

@key p16/abs2
@key p16/abs3
@key p16/abs4
@key p16/abs5
@key p16/abs6

-/
def vertragsfolge (stichtag : Datum) (f : Fall) : Option Folge :=
  if !inkraft2018 stichtag then none else some (folge regeln f)

/-- § 16 Abs 1: Die Feststellungen nach § 2 Abs 4 Z 1 und 5 und Abs 5 Z 1 und 3 nur bei wesentlichem Einfluss; bei fehlender
Bekanntmachung oder Mitteilung kommt es darauf nach dem Wortlaut nicht an.

@key p16/abs1
-/
def feststellungZuTreffen (stichtag : Datum) (art : Feststellung) (wesentlicherEinfluss : Wertung) : Option Wertung :=
  if !inkraft2018 stichtag then none
  else some (match art with
    | .ohneBekanntmachung | .ohneMitteilung => .ja
    | _ => wesentlicherEinfluss)

/-- § 16 Abs 7 erster Satz: Ist eine Geldbuße zu verhängen?

@key p16/abs7/satz1

-/
def geldbusseFolge (stichtag : Datum) (f : Fall) : Option Busse :=
  if !inkraft2018 stichtag then none else some (geldbusse regeln f)

/-- § 16 Abs 7 zweiter Satz: 20 %, im Unterschwellenbereich 10 % der Auftragssumme. `gesamt`: Auftragssumme in Cent; `nichtAufgehoben`: ihr nicht aufgehobener Teil; `teilweiseAufgehoben`: Der
Vertrag wurde nur teilweise, mit dem Zeitpunkt der Entscheidung oder später aufgehoben; `betrag`: die Geldbuße in Cent.

@key p16/abs7/satz2

-/
def geldbusseImHoechstmass (stichtag : Datum) (oberschwelle : Bool) (gesamt nichtAufgehoben : Nat) (teilweiseAufgehoben : Bool)
    (betrag : Nat) : Option Bool :=
  if !inkraft2018 stichtag then none else imHoechstmass regeln oberschwelle gesamt nichtAufgehoben teilweiseAufgehoben betrag

/-- § 16a: Ist der Widerruf für unwirksam zu erklären? Nach dem Widerruf ohne Mitteilung, im Unterschwellenbereich auch nach dem rechtswidrigen Widerruf, auf Antrag und bei überwiegendem Interesse der Bieter.

@key p16a

-/
def widerrufUnwirksam (stichtag : Datum) (art : Feststellung) (oberschwelle konzession beantragt : Bool)
    (interesseBieterUeberwiegt : Wertung) : Option Wertung :=
  if !inkraft2018 stichtag then none
  else some (widerruf false false art oberschwelle konzession beantragt interesseBieterUeberwiegt)

/-- § 16 Abs 9: Nach einem verspäteten Antrag ist in Oberösterreich keine Geldbuße angeordnet. -/
theorem oo_verspaetet_keine_geldbusse (f : Fall) (h : f.rechtzeitig = .nein) : geldbusse regeln f = .nichtAngeordnet :=
  verspaetet_ohne_anordnung regeln f rfl h

/-- § 16 Abs 2 bis 4 und 7: nichtig, aufrecht und teilweise jeweils mit Geldbuße. -/
example :
    vertragsfolge ⟨2026, 3, 2⟩ musterfall = some .nichtig ∧
    vertragsfolge ⟨2026, 3, 2⟩ { musterfall with nichtRueckstellbar := .ja } = some .teilweise ∧
    geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with nichtRueckstellbar := .ja } = some .zuVerhaengen ∧
    vertragsfolge ⟨2026, 3, 2⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true } = some .aufrecht ∧
    geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .zuVerhaengen ∧
    vertragsfolge ⟨2026, 3, 2⟩ { musterfall with oberschwelle := false, offenkundig := .ja } = some .nichtig ∧
    vertragsfolge ⟨2018, 10, 4⟩ musterfall = none ∧ vertragsfolge ⟨2018, 10, 5⟩ musterfall = some .nichtig := by decide +kernel

/-- § 16 Abs 5 und 7: Bei beantragter Aufhebung für die Zukunft ist die Geldbuße offen, beim Absehen steht sie fest. -/
example :
    geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with zeitpunktBeantragt := true } = some .offen ∧
    geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with zeitpunktBeantragt := true, nichtRueckstellbar := .ja } = some .offen ∧
    geldbusseFolge ⟨2026, 3, 2⟩
      { musterfall with zeitpunktBeantragt := true, absehenBeantragt := true, zwingendeGruende := .ja } = some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 3, 2⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, zeitpunktBeantragt := true, absehenBeantragt := true,
                        interesseAuftraggeber := .ja } = some .zuVerhaengen := by decide +kernel

example : geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with rechtzeitig := .nein } = some .nichtAngeordnet := by decide +kernel

/-- § 16 Abs 7: 20 %, im Unterschwellenbereich 10 %, auch bei teilweiser Aufhebung von der ganzen Auftragssumme. -/
example :
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ true 100000000 40000000 true 20000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ true 100000000 100000000 false 20000001 = some false ∧
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ false 100000000 100000000 false 10000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 3, 2⟩ false 100000000 100000000 false 10000001 = some false := by decide +kernel

/-- § 16a: Im Oberschwellenbereich nur nach dem Widerruf ohne Mitteilung. -/
example : widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufRechtswidrig true false true .ja = some .nein ∧
    widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufRechtswidrig false false true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufOhneMitteilung true false true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 3, 2⟩ .widerrufOhneMitteilung true false false .ja = some .nein ∧
    widerrufUnwirksam ⟨2018, 10, 4⟩ .widerrufOhneMitteilung true false true .ja = none := by decide +kernel

end AustrianLawLean.OoeVergaberechtsschutz.Rechtsfolgen
