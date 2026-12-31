import AustrianLawLean.LandesVergabe.Vertragskern
import AustrianLawLean.WienVergaberechtsschutz.Fristen

/-!
# Wiener Vergaberechtsschutzgesetz 2020 (WVRG 2020): Vertrag, Geldbuße und Widerruf nach einer Feststellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000606`. Dokumentnummern: § 8 `LWI40017144`, § 31 `LWI40014273`, § 33 `LWI40014275`.

**§ 31 Abs 1 WVRG 2020** (Auszug): Eine Feststellung ist nur zu treffen, „wenn die Rechtswidrigkeit für den Ausgang des
Vergabeverfahrens von wesentlichem Einfluss war.“

**§ 31 Abs 2** (Auszug): Von einer Nichtigerklärung oder einer Aufhebung nach Abs. 4 ist abzusehen, „wenn die Auftraggeberin oder der
Auftraggeber dies beantragt hat und zwingende Gründe des Allgemeininteresses es rechtfertigen, den Vertrag aufrechtzuerhalten.“

**§ 31 Abs 3** (Auszug): Im Unterschwellenbereich ist der Vertrag nichtig zu erklären, wenn die Vorgangsweise „offenkundig
unzulässig war.“

**§ 31 Abs 9** (Auszug): „Die Höchstgrenze für eine Geldbuße beträgt 20% der Auftragssumme.“

## Geltungsbeginn

Vor dem 12. August 2020 (Einleitung des Vergabeverfahrens) liefert jede Funktion `none` (`Fristen.inkraft2020`, § 34 Abs 3).

## Lesarten

* **Geldbuße nur im Oberschwellenbereich:** § 31 Abs 8 Satz 1 nennt den Oberschwellenbereich; Satz 2 („Dasselbe gilt“) übernimmt das
  für den verspäteten Antrag. Für den Unterschwellenbereich nennt der Text keine Geldbuße.
* **Keine teilweise Aufhebung:** Anders als die Gesetze der anderen Länder kennt § 31 keine Aufhebung nur der noch nicht
  rückstellbaren Leistungen; die Rückstellbarkeit ist hier ohne Wirkung (`wien_keine_teilaufhebung`).
* **Freiwillige Bekanntmachung bei verspätetem Antrag:** § 31 Abs 7 nimmt die Abs 2 bis 6 aus, Abs 8 Satz 2 knüpft an die Fristen des
  Abs 6 an. Ob dann doch eine Geldbuße zu verhängen ist, ist offen.
* **Widerruf:** § 33 und § 8 Abs 4 Z 4 nennen nur die Feststellung nach § 8 Abs 4 Z 3 (ohne Mitteilung). Nach einem sonst
  rechtswidrigen Widerruf ist die Unwirksamerklärung nicht vorgesehen (`nein`).

## Rechtsprechung

* VwGH 23. Oktober 2017, Ra 2017/04/0005, ECLI:AT:VWGH:2017:RA2017040005.L00.1, und 11. November 2015, Ra 2015/04/0073,
  ECLI:AT:VWGH:2015:RA2015040073.L00 (beide § 334 BVergG 2006): (**Analogie** für dieses Gesetz) Für die Geldbuße ist unerheblich, aus welchem Grund der Vertrag nicht
  für nichtig erklärt wurde; das gilt nach dem ersten Erkenntnis auch für entsprechende landesgesetzliche Regelungen.
* VwGH 29. Jänner 2025, Ra 2021/04/0012, ECLI:AT:VWGH:2025:RA2021040012.L00 (§ 356 Abs 10 BVergG 2018, § 22 Abs 8 StVergRG 2018):
  Die Auftragssumme, von der die Höchstgrenze gerechnet wird, enthält die Umsatzsteuer (**Analogie** für dieses Gesetz; `gesamt` in
  `geldbusseImHoechstmass` ist also der Betrag mit Umsatzsteuer).

Gesucht am 31. Dezember 2026 im RIS (LVwG-Volltextsuche zum Land und eine VwGH-Suche zur Geldbuße im Vergaberecht; nicht alle
Treffer gelesen, keine VfGH-Suche): in den gelesenen Treffern keine Entscheidung eines Höchstgerichts zu diesem Gesetz.

## Befunde

* **Unterschwellenbereich ohne Geldbuße (`wien_unterschwelle_keine_geldbusse`):** Nach dem Wortlaut ist auch nach abgesehener
  Nichtigerklärung im Unterschwellenbereich keine Geldbuße zu verhängen.
* **Widerruf (`wien_widerruf_nur_ohne_mitteilung`):** Nur nach einem Widerruf ohne Mitteilung kann er für unwirksam erklärt werden.

## Nicht modelliert

* Eine vom Gericht mit dem Zeitpunkt der Entscheidung ausgesprochene Aufhebung ist keine Eingabe (nur die beantragte,
  `zeitpunktBeantragt`); die Geldbuße bleibt in diesem Fall oft `offen`.
* § 31 Abs 9 Satz 3 und 4: Bemessung der Geldbuße (§ 5 VbVG) und Verwendung.
* § 32 (zivilrechtliche Folgen).

@nicht-modelliert p31/abs8/satz3: zentrale Beschaffungsstelle: ändert nur, wer die Geldbuße zahlt
@nicht-modelliert p31/abs9/satz3-4: Bemessung der Geldbuße (§ 5 VbVG) und ihre Verwendung

-/

-- Modultabelle: §§ 31 Abs 1 bis 5, 8, 9 und 33 WVRG 2020: Nichtigerklärung, Aufhebung, Geldbuße und Höchstgrenze, Unwirksamerklärung des Widerrufs | `wien_unterschwelle_keine_geldbusse`, `wien_widerruf_nur_ohne_mitteilung`

namespace AustrianLawLean.WienVergaberechtsschutz.Rechtsfolgen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Vertragskern
open AustrianLawLean.WienVergaberechtsschutz.Fristen (inkraft2020)

/-- Die Werte des WVRG 2020 für den gemeinsamen Kern: keine teilweise Aufhebung, Absehen erfasst im Oberschwellenbereich die
Aufhebung für die Zukunft (Abs 2), im Unterschwellenbereich nicht (Abs 5), Geldbuße nur im Oberschwellenbereich (Abs 8), auch nach
verspätetem Antrag, Höchstgrenze vom nicht aufgehobenen Teil (Abs 9). -/
def regeln : Regeln :=
  { teilaufhebung := false, absehenOberDecktZeitpunkt := true, absehenUnterDecktZeitpunkt := false, direktAusnahme := false,
    geldbusseNurOberschwelle := true, geldbusseBeiVerspaetung := true, geldbusseBeiZeitpunkt := true,
    halbeGrenzeUnterschwelle := false, grenzeVomRest := true }

/-- § 31 Abs 2 bis 7: Was geschieht mit dem Vertrag? `rechtzeitig` entscheidet sich nach Abs 6 (`Fristen.abs6Rechtzeitig`), die Ausnahme des Abs 7 steht in `freiwilligBekanntgemacht`.

@key p31/abs2
@key p31/abs3
@key p31/abs4
@key p31/abs5

-/
def vertragsfolge (einleitung : Datum) (f : Fall) : Option Folge :=
  if !inkraft2020 einleitung then none else some (folge regeln f)

/-- § 31 Abs 1: Bei den Feststellungen nach § 8 Abs 3 Z 1 und 5 und Abs 4 Z 1 und 3 (Bestangebot, Rahmenvereinbarung, beide
Widerrufsfälle) nur, wenn die Rechtswidrigkeit von wesentlichem Einfluss war; bei fehlender Bekanntmachung oder Mitteilung kommt es
darauf nach dem Wortlaut nicht an. `ja`: Der Einfluss steht der Feststellung nicht entgegen.

@key p31/abs1
-/
def feststellungZuTreffen (einleitung : Datum) (art : Feststellung) (wesentlicherEinfluss : Wertung) : Option Wertung :=
  if !inkraft2020 einleitung then none
  else some (match art with
    | .ohneBekanntmachung | .ohneMitteilung => .ja
    | _ => wesentlicherEinfluss)

/-- § 31 Abs 8: Ist eine Geldbuße zu verhängen? Die zentrale Beschaffungsstelle (Satz 3) ändert nur, wer sie zahlt.

@key p31/abs8/satz1
@key p31/abs8/satz2

-/
def geldbusseFolge (einleitung : Datum) (f : Fall) : Option Busse :=
  if !inkraft2020 einleitung then none else some (geldbusse regeln f)

/-- § 31 Abs 9 Satz 1 und 2: Die Geldbuße darf 20 % der Auftragssumme nicht übersteigen, bei nur teilweiser Aufhebung gerechnet vom nicht aufgehobenen Teil. `gesamt`: Auftragssumme in Cent; `nichtAufgehoben`: ihr nicht aufgehobener Teil; `teilweiseAufgehoben`: Der
Vertrag wurde nur teilweise, mit dem Zeitpunkt der Entscheidung oder später aufgehoben; `betrag`: die Geldbuße in Cent.

@key p31/abs9/satz1
@key p31/abs9/satz2

-/
def geldbusseImHoechstmass (einleitung : Datum) (oberschwelle : Bool) (gesamt nichtAufgehoben : Nat) (teilweiseAufgehoben : Bool)
    (betrag : Nat) : Option Bool :=
  if !inkraft2020 einleitung then none else imHoechstmass regeln oberschwelle gesamt nichtAufgehoben teilweiseAufgehoben betrag

/-- § 33: Ist der Widerruf für unwirksam zu erklären? Nur nach der Feststellung eines Widerrufs ohne Mitteilung, auf Antrag, wenn das Interesse der Bieter überwiegt.

@key p33

-/
def widerrufUnwirksam (einleitung : Datum) (art : Feststellung) (oberschwelle konzession beantragt : Bool)
    (interesseBieterUeberwiegt : Wertung) : Option Wertung :=
  if !inkraft2020 einleitung then none
  else some (widerruf true false art oberschwelle konzession beantragt interesseBieterUeberwiegt)

/-- § 31 Abs 8: Im Unterschwellenbereich ist in Wien nach keinem Ausgang eine Geldbuße angeordnet. -/
theorem wien_unterschwelle_keine_geldbusse (f : Fall) (h : f.oberschwelle = false) : geldbusse regeln f = .nichtAngeordnet := by
  unfold geldbusse regeln
  cases f.art.fuehrtZumVertrag <;> simp [h]

/-- § 31: Die Rückstellbarkeit der Leistungen ändert in Wien nie die Folge für den Vertrag. -/
theorem wien_keine_teilaufhebung (f : Fall) (w : Wertung) :
    folge regeln { f with nichtRueckstellbar := w } = folge regeln f := by
  unfold folge folgeImRahmen bekanntmachungsAusnahme absehenWert regeln
  cases f.offenkundig <;> simp

/-- § 33: Nach einem rechtswidrigen, aber mitgeteilten Widerruf gibt es in Wien nie eine Unwirksamerklärung. -/
theorem wien_widerruf_nur_ohne_mitteilung (o k a : Bool) (w : Wertung) :
    widerruf true false .widerrufRechtswidrig o k a w = .nein := by
  simp [widerruf]

example : widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung true false true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufRechtswidrig false false true .ja = some .nein ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung true false false .ja = some .nein ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung true false true .nein = some .nein ∧
    widerrufUnwirksam ⟨2020, 8, 11⟩ .widerrufOhneMitteilung true false true .ja = none := by decide +kernel

/-- § 31 Abs 2, 3 und 5: Oberschwelle ohne Absehen nichtig; zwingende Gründe halten den Vertrag (mit Geldbuße); im
Unterschwellenbereich braucht die Nichtigkeit die Offenkundigkeit, das Absehen ein Überwiegen. -/
example :
    vertragsfolge ⟨2026, 1, 5⟩ musterfall = some .nichtig ∧
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .aufrecht ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 1, 5⟩ musterfall = some .nichtAngeordnet ∧
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false } = some .nichtOffenkundig ∧
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .ja } = some .nichtig ∧
    vertragsfolge ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, absehenBeantragt := true, interesseAuftraggeber := .ja } =
      some .aufrecht ∧
    vertragsfolge ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, absehenBeantragt := true, interesseAuftraggeber := .ja,
                        zeitpunktBeantragt := true } = some .offen ∧
    vertragsfolge ⟨2020, 8, 11⟩ musterfall = none ∧
    vertragsfolge ⟨2020, 8, 12⟩ musterfall = some .nichtig := by decide +kernel

/-- § 31 Abs 6 bis 8: Verspätet ist die Geldbuße zu verhängen, aber nur im Oberschwellenbereich. -/
example :
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with rechtzeitig := .nein } = some .regelnGeltenNicht ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with rechtzeitig := .nein } = some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with rechtzeitig := .nein, oberschwelle := false } = some .nichtAngeordnet ∧
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with freiwilligBekanntgemacht := .ja } = some .regelnGeltenNicht ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with freiwilligBekanntgemacht := .ja } = some .nichtAngeordnet := by decide +kernel

/-- § 31 Abs 9: 20 % von 1 000 000 Euro; bleiben nur 400 000 Euro aufrecht, sind höchstens 80 000 Euro zulässig. -/
example :
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ true 100000000 100000000 false 20000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ true 100000000 100000000 false 20000001 = some false ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ true 100000000 40000000 true 8000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ true 100000000 40000000 true 8000001 = some false ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ false 100000000 100000000 false 1 = none := by decide +kernel

end AustrianLawLean.WienVergaberechtsschutz.Rechtsfolgen
