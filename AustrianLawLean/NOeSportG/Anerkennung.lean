import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ Sportgesetz: Bergführer aus anderen Staaten und Anerkennung von Berufsqualifikationen (§ 28 Abs 4 und 5, §§ 30a, 30b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Stand 29. Dezember 2026 (Gesetzesnummer 20000652). § 28 (`LNO40020086`), § 30a
(`LNO40020089`) und § 30b (`LNO40020096`) gelten seit 8. Juni 2016.

Zitate (wörtlich):
* **§ 28 Abs 4**: „Falls der Beruf oder die Ausbildung des Bergführers am Niederlassungsort nicht reglementiert ist, muss die
  Tätigkeit mindestens zwei Jahre während der vorhergehenden zehn Jahre dort ausgeübt worden sein.“
* **§ 28 Abs 5** (Eingang): „Die erstmalige Aufnahme der Tätigkeit nach Abs. 4 ist der Bezirksverwaltungsbehörde im Vorhinein
  schriftlich zu melden.“
* **§ 30a Abs 1**: „Die Bezirksverwaltungsbehörde muss auf Antrag einer Person die Ausübung des Berufes des Schischulbetreibers,
  Schilehrers oder Bergführers gestatten, wenn diese Ausbildungsnachweise eines Staates nach Abs. 2 Z 1 bis 4“
* **§ 30a Abs 2** (Schluss): „Die in Z 3 und 4 genannten Unterlagen dürfen bei Ihrer Vorlage nicht älter als 3 Monate alt sein.“
* **§ 30a Abs 4**: „Die Bezirksverwaltungsbehörde muss der antragstellenden Person binnen eines Monats den Empfang der Unterlagen
  gemäß Abs. 1 und 2 bestätigen“
* **§ 30a Abs 5**: „Die Bezirksverwaltungsbehörde muss über einen Antrag gemäß Abs. 1 ohne unnötigen Aufschub, spätestens jedoch
  nach vier Monaten entscheiden.“
* **§ 30a Abs 6** (Eingang): „Die Bezirksverwaltungsbehörde darf die Absolvierung eines höchstens einjährigen Anpassungslehrganges
  oder die Ablegung einer Eignungsprüfung vorschreiben, wenn“
* **§ 30a Abs 9**: „Dabei ist sicherzustellen, dass die antragstellende Person die Möglichkeit hat, die Eignungsprüfung spätestens
  sechs Monate nach der ursprünglichen Entscheidung, der antragstellenden Person eine Eignungsprüfung aufzuerlegen, abzulegen.“
* **§ 30a Abs 10**: „Eine bereits ausgesprochene Anerkennung durch ein anderes Bundesland gilt auch für Niederösterreich.“
* **§ 30b Abs 2**: „Die Anerkennung einer Ausbildung ist ungeachtet des Vorliegens der Voraussetzungen nach Abs. 1 zu verweigern,
  wenn dies durch zwingende Gründe des Allgemeininteresses, denen anderweitig nicht oder nicht ausreichend Rechnung getragen werden
  kann, gerechtfertigt ist.“

Rechtsprechung: Die gespeicherten Abfragen zu „SportG NÖ 1997“ und „SportG NÖ 1991“ (LVwG, VwGH, VfGH, OGH) treffen keine dieser
Bestimmungen; VwGH 99/10/0155 betrifft § 28 Abs 2 in der Fassung LGBl. 5710-1.

## Geltungsbeginn

§§ 30a und 30b und § 28 Abs 4 und 5 sind in der Fassung ab 8. Juni 2016 modelliert; für frühere Ereignisse `offen`. Die Fassung des
§ 30a von 2015 ist nicht modelliert. Übergangsbestimmungen der Novelle 2016 sind nicht gelesen.

## Annahmen und Lesarten

1. **Zwei Jahre (§ 28 Abs 4)** sind 24 Monate Tätigkeit, zusammengezählt, in den zehn Jahren davor (Lesart); die Eingabe ist die
   Zahl dieser Monate.
2. **Höchstens einjährig (§ 30a Abs 6)** ist ein Lehrgang, der spätestens am ersten Jahrestag seines Beginns endet.
3. **Ausgleich (§ 30a Abs 8)**: Gleicht Berufspraxis oder lebenslanges Lernen den Unterschied ganz aus, darf keine Maßnahme
   vorgeschrieben werden (Lesart: „ausgleichen können“ und Verhältnismäßigkeit); gleicht es ihn teilweise aus, bleibt die Maßnahme
   für den Rest möglich.
4. **Fristbeginn (§ 30a Abs 4, 5)**: der Eingang des Antrags; das Gesetz nennt keinen Beginn. Ein Ende am freien Tag rückt
   möglicherweise (`Grundlagen.GrundverkehrFrist.behoerdenfrist`, samt Frühjahr 2020).

## Nicht modelliert

* § 28 Abs 2 und 3 (Abschlussprüfung nach Anlage A.7, Verweis auf § 15 Abs 4).
* § 30a Abs 3 (Bestätigung der Echtheit), Abs 7 und 8a (Inhalt und Begründung der Vorschreibung), Abs 11 (Sprachkenntnisse, als
  Voraussetzung der Berufsausübung ohne Verfahrensregel).
* § 30b Abs 3 und 4 (sinngemäße Anwendung des § 30a, Berufsbezeichnung).
* Rechtsbehelfe gegen Säumnis; ein Fiktionseintritt ist für § 30a nicht angeordnet.
-/
-- Modultabelle: § 28 Abs 4 und 5, §§ 30a, 30b NÖ Sportgesetz (Bergführer aus anderen Staaten, Anerkennung) | `ausgleich_voll_schliesst_massnahme_aus`, `zwingende_gruende_gehen_vor`

namespace AustrianLawLean.NOeSportG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)

/-- Beginn der Fassung der §§ 28, 30a, 30b (8. Juni 2016). -/
def ab2016 : Datum := ⟨2016, 6, 8⟩

/-- § 28 Abs 4: Darf ein in einem anderen Staat niedergelassener Bergführer am `stichtag` vorübergehend und gelegentlich in
Niederösterreich tätig sein? `niedergelassen`: rechtmäßig als Bergführer in einem Mitgliedstaat oder gleichgestellten Staat
niedergelassen; `monateInZehnJahren`: Monate der Tätigkeit dort in den zehn Jahren davor. `none` bei mehr als 120 Monaten. -/
def bergfuehrerAuswaerts (stichtag : Datum) (niedergelassen reglementiert : Bool) (gelegentlich : Wertung)
    (monateInZehnJahren : Nat) : Option Wertung :=
  if 120 < monateInZehnJahren then none
  else if Datum.lt stichtag ab2016 then some offen
  else some (und (und (ofBool niedergelassen) (ofBool (reglementiert || decide (24 ≤ monateInZehnJahren)))) gelegentlich)

/-- § 28 Abs 5: die Nachweise, die der erstmaligen Meldung anzuschließen sind; Nummern der Ziffern. Z 4 (Berufserfahrung) nur, wenn
der Beruf am Niederlassungsort nicht reglementiert ist. -/
def meldungsNachweise (reglementiert : Bool) : List Nat :=
  if reglementiert then [1, 2, 3] else [1, 2, 3, 4]

/-- § 30a Abs 1 Z 1 bis 4: Wer in den Anwendungsbereich fällt. -/
inductive Angehoerigkeit where
  /-- EU-Mitgliedstaat. -/
  | eu
  /-- EWR-Vertragspartei. -/
  | ewr
  /-- Schweiz. -/
  | schweiz
  /-- Drittstaat, gleichgestellt nach Unionsrecht oder Staatsvertrag. -/
  | drittstaatGleichgestellt
  /-- Sonstiger Drittstaat. -/
  | drittstaatSonst
  deriving DecidableEq, Repr

/-- § 30a Abs 1 (Schlussteil): Gehört die Person zum Kreis der Z 1 bis 4? -/
def imAnwendungsbereich : Angehoerigkeit → Bool
  | .drittstaatSonst => false
  | _ => true

/-- Was Berufspraxis oder lebenslanges Lernen vom wesentlichen Unterschied ausgleichen (§ 30a Abs 8). -/
inductive Ausgleich where
  | voll
  | teilweise
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- § 30a Abs 6 und 8: Darf ein Anpassungslehrgang oder eine Eignungsprüfung vorgeschrieben werden? `faecherUnterschied` (Z 1),
`umfangUnterschied` (Z 2: der Beruf im Herkunftsstaat umfasst nicht alle Tätigkeiten, und der Unterschied liegt in wesentlich
anderen Fächern). -/
def massnahmeZulaessig (faecherUnterschied umfangUnterschied : Wertung) (ausgleich : Ausgleich) : Wertung :=
  match ausgleich with
  | .voll => nein
  | .offen => und Wertung.offen (oder faecherUnterschied umfangUnterschied)
  | .teilweise => oder faecherUnterschied umfangUnterschied
  | .keiner => oder faecherUnterschied umfangUnterschied

/-- § 30a Abs 6: Ein Anpassungslehrgang darf höchstens ein Jahr dauern (letzter zulässiger Tag: der Jahrestag des Beginns,
Lesart). `none`, wenn das Ende vor dem Beginn oder der Beginn vor dem 8. Juni 2016 liegt. -/
def lehrgangsdauerZulaessig (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn ab2016 || Datum.lt ende beginn then none
  else some (Datum.le ende (Datum.plusJahre beginn 1))

/-- Ergebnis einer Anerkennung nach § 30a. -/
inductive Anerkennung where
  /-- Die Ausübung ist zu gestatten. -/
  | gestatten
  /-- Eine Ausgleichsmaßnahme darf vorgeschrieben werden. -/
  | massnahme
  /-- § 30a Abs 1 trägt den Antrag nicht. -/
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 30a Abs 1, 6, 8 und 10: Bescheid über die Gestattung. `andereLandAnerkannt` (Abs 10), `nachweise`: Ausbildungsnachweise nach
Art. 13 der Richtlinie, `massnahme`: das Ergebnis von `massnahmeZulaessig`. Vor dem 8. Juni 2016 `offen`. -/
def anerkennung (stichtag : Datum) (person : Angehoerigkeit) (andereLandAnerkannt nachweise massnahme : Wertung) : Anerkennung :=
  if Datum.lt stichtag ab2016 then .offen
  else match andereLandAnerkannt with
  | ja => .gestatten
  | _ =>
    let basis : Anerkennung :=
      if !imAnwendungsbereich person then .nichtNachAbs1
      else match nachweise, massnahme with
        | ja, nein => .gestatten
        | ja, ja => .massnahme
        | nein, _ => .nichtNachAbs1
        | _, _ => .offen
    if andereLandAnerkannt = Wertung.offen ∧ basis ≠ .gestatten then .offen else basis

/-- § 30a Abs 2 (Schlussteil): Ist ein Nachweis der körperlichen Eignung oder der Vertrauenswürdigkeit bei der Vorlage nicht älter
als drei Monate? `none`, wenn die Vorlage vor der Ausstellung liegt. -/
def nachweisJungGenug (ausgestellt vorlage : Datum) : Option Bool :=
  if Datum.lt vorlage ausgestellt || Datum.lt vorlage ab2016 then none
  else some (Datum.le vorlage (Datum.plusMonate ausgestellt 3))

/-- § 30a Abs 4: Läuft am Tag `tag` noch die Monatsfrist für die Empfangsbestätigung? -/
def bestaetigungsfristOffen (eingang tag : Datum) : Wertung :=
  if Datum.lt eingang ab2016 then Wertung.offen
  else behoerdenfrist eingang (Datum.plusMonate eingang 1) tag

/-- § 30a Abs 5: Läuft am Tag `tag` noch die Entscheidungsfrist von vier Monaten? -/
def entscheidungsfristOffen (eingang tag : Datum) : Wertung :=
  if Datum.lt eingang ab2016 then Wertung.offen
  else behoerdenfrist eingang (Datum.plusMonate eingang 4) tag

/-- § 30a Abs 9 Satz 2: Liegt der angebotene Prüfungstermin `tag` noch innerhalb von sechs Monaten nach der Entscheidung, eine
Eignungsprüfung aufzuerlegen? -/
def pruefungsterminRechtzeitig (entscheidung tag : Datum) : Wertung :=
  if Datum.lt entscheidung ab2016 then Wertung.offen
  else behoerdenfrist entscheidung (Datum.plusMonate entscheidung 6) tag

/-- § 30b Abs 1 und 2: Ist eine Ausbildung für einen partiellen Berufszugang anzuerkennen? `imStaat`: in einem EU- oder
EWR-Staat oder der Schweiz; Z 1 `voraussetzungenDort`, Z 2 `unterschiedZuGross`, Z 3 `trennbar`; `zwingendeGruende` nach Abs 2.
Vor dem 8. Juni 2016 `offen`. -/
def partiellerZugang (stichtag : Datum) (imStaat : Bool) (voraussetzungenDort unterschiedZuGross trennbar zwingendeGruende : Wertung) :
    Wertung :=
  if Datum.lt stichtag ab2016 then Wertung.offen
  else und (und (und (und (ofBool imStaat) voraussetzungenDort) unterschiedZuGross) trennbar) (nicht zwingendeGruende)

/-! ## Sätze -/

/-- **Satz (voller Ausgleich):** Gleicht die erworbene Praxis den Unterschied ganz aus, darf keine Maßnahme vorgeschrieben werden,
auch wenn die Ausbildung sich in den Fächern wesentlich unterscheidet. -/
theorem ausgleich_voll_schliesst_massnahme_aus (f u : Wertung) : massnahmeZulaessig f u .voll = nein := rfl

/-- **Satz (kein Unterschied, keine Maßnahme):** Ohne Unterschied nach Z 1 und Z 2 ist keine Maßnahme zulässig, wie auch immer
der Ausgleich beurteilt wird. -/
theorem ohne_unterschied_keine_massnahme (a : Ausgleich) : massnahmeZulaessig nein nein a = nein := by
  cases a <;> rfl

/-- **Satz (Anerkennung anderer Länder):** Ist die Qualifikation in einem anderen Bundesland anerkannt, ist sie zu gestatten, ohne
Rücksicht auf Staatsangehörigkeit, Nachweise oder Ausgleichsbedarf (Stichtag ab 8. Juni 2016). -/
theorem anderes_bundesland_genuegt (s : Datum) (h : Datum.lt s ab2016 = false) (p : Angehoerigkeit) (n m : Wertung) :
    anerkennung s p ja n m = .gestatten := by
  simp [anerkennung, h]

/-- **Satz (zwingende Gründe gehen vor):** Steht fest, dass zwingende Gründe des Allgemeininteresses die Verweigerung
rechtfertigen, gibt es keinen partiellen Zugang, auch wenn alle drei Voraussetzungen vorliegen. -/
theorem zwingende_gruende_gehen_vor (s : Datum) (h : Datum.lt s ab2016 = false) (i : Bool) (a b c : Wertung) :
    partiellerZugang s i a b c ja = nein := by
  unfold partiellerZugang
  rw [h]
  cases i <;> cases a <;> cases b <;> cases c <;> rfl

/-- **Satz (reglementierter Beruf):** Ist der Beruf am Niederlassungsort reglementiert, spielt die Berufserfahrung keine Rolle. -/
theorem reglementiert_ohne_erfahrung (s : Datum) (n : Bool) (g : Wertung) (m : Nat) (hm : m ≤ 120) :
    bergfuehrerAuswaerts s n true g m = bergfuehrerAuswaerts s n true g 0 := by
  have a : ¬ 120 < m := by omega
  simp [bergfuehrerAuswaerts, a]

/-! ## Beispiele -/

example : bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true false ja 24 = some ja := by decide
example : bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true false ja 23 = some nein := by decide
example : bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true true ja 0 = some ja := by decide
example : bergfuehrerAuswaerts ⟨2026, 7, 1⟩ false true ja 120 = some nein := by decide
example : bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true true offen 0 = some offen := by decide
example : bergfuehrerAuswaerts ⟨2016, 6, 7⟩ true true ja 0 = some offen := by decide
example : bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true true ja 121 = none := by decide

example : meldungsNachweise true = [1, 2, 3] := rfl
example : meldungsNachweise false = [1, 2, 3, 4] := rfl

example : imAnwendungsbereich .schweiz = true := rfl
example : imAnwendungsbereich .drittstaatSonst = false := rfl

example : massnahmeZulaessig ja nein .teilweise = ja := by decide
example : massnahmeZulaessig nein ja .keiner = ja := by decide
example : massnahmeZulaessig ja nein .offen = offen := by decide
example : massnahmeZulaessig nein nein .keiner = nein := by decide

example : lehrgangsdauerZulaessig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some true := by decide
example : lehrgangsdauerZulaessig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some false := by decide
example : lehrgangsdauerZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide

example : anerkennung ⟨2026, 7, 1⟩ .eu nein ja nein = .gestatten := by decide
example : anerkennung ⟨2026, 7, 1⟩ .eu nein ja ja = .massnahme := by decide
example : anerkennung ⟨2026, 7, 1⟩ .eu nein nein nein = .nichtNachAbs1 := by decide
example : anerkennung ⟨2026, 7, 1⟩ .drittstaatSonst nein ja nein = .nichtNachAbs1 := by decide
example : anerkennung ⟨2026, 7, 1⟩ .drittstaatSonst offen ja nein = .offen := by decide
example : anerkennung ⟨2026, 7, 1⟩ .eu offen ja nein = .gestatten := by decide
example : anerkennung ⟨2016, 6, 7⟩ .eu nein ja nein = .offen := by decide

example : nachweisJungGenug ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some true := by decide
example : nachweisJungGenug ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some false := by decide
example : nachweisJungGenug ⟨2026, 6, 3⟩ ⟨2026, 6, 2⟩ = none := by decide

/-- Eingang am Montag, 2. März 2026: die Monatsfrist endet am Donnerstag, 2. April. -/
example : bestaetigungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = ja := by decide
example : bestaetigungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = nein := by decide
/-- Vier Monate ab 2. März 2026: Donnerstag, 2. Juli. -/
example : entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = ja := by decide
example : entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = nein := by decide
example : pruefungsterminRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = ja := by decide
example : pruefungsterminRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = nein := by decide

example : partiellerZugang ⟨2026, 7, 1⟩ true ja ja ja nein = ja := by decide
example : partiellerZugang ⟨2026, 7, 1⟩ false ja ja ja nein = nein := by decide
example : partiellerZugang ⟨2026, 7, 1⟩ true ja ja offen nein = offen := by decide
example : partiellerZugang ⟨2026, 7, 1⟩ true offen ja ja ja = nein := by decide
example : partiellerZugang ⟨2016, 1, 1⟩ true ja ja ja nein = offen := by decide

end AustrianLawLean.NOeSportG.Anerkennung
