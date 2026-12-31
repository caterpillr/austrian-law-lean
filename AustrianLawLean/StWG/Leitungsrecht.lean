import AustrianLawLean.StWG.Gesetze

/-!
# Starkstromwege: Leitungsrechte (§§ 11 bis 17 Bund, Wien ohne Leitungsrechte)

**Fassungen** (RIS, abgerufen am 28. und 29. Dezember 2026; wo keine Dokumentnummer steht, nach der Gesamtfassung):

* Bund (ab 1. März 1968): § 11 `NOR12069362`, § 13 `NOR12069364`, § 14 `NOR12069365`, § 15 `NOR12069366`, § 17
  `NOR12069368`, § 21 `NOR12069372`.
* Oö: § 11 `LOO12001051`, § 14 `LOO12001054`, § 21 `LOO12001061`. Stmk: § 10 `LST40005891`, § 13 `LST40005894`, § 14
  `LST40005895`, § 16 `LST40005897`.
* Bgld: § 11 `LBG12001604`, § 13 `LBG12001606`, § 14 `LBG12001607`, § 15 `LBG12001608`, § 17 `LBG12001610`.
* Vbg: § 11 `LVB40044982` (ab 1. April 2025; ab 2027 gleichlautend `LVB40045943`), § 13 `LVB40008754`, § 14
  `LVB40008755`, § 15 `LVB40008766` (ab 2014), § 16 `LVB40008756`.

**Wortlaut** (Bund § 11 Abs 1): „Leitungsrechte einzuräumen, wenn und soweit dies durch die Bewilligung der Errichtung,
Änderung oder Erweiterung einer elektrischen Leitungsanlage notwendig wird.“ § 13 Abs 2: „Besteht Gefahr im Verzuge oder
kommt der Belastete der Aufforderung innerhalb eines Monats nach Empfang nicht nach, so kann der Leitungsberechtigte
nach vorheriger Anzeige an diesen Belasteten selbst die Ausästung oder den Durchschlag vornehmen.“ § 14 Abs 3: „Sofern
die für die Entziehung des Leitungsrechts geltend gemachte Benützung nicht innerhalb von achtzehn Monaten ab Rechtskraft
des Entziehungsbescheides erfolgt“. § 15 Abs 3: „Sie können weder durch Ersitzung erworben noch durch Verjährung
aufgehoben werden.“

Vorarlberg § 11 Abs 3 lit c: „durch die Leitungsrechte der bestimmungsgemäße Gebrauch der zu benützenden Grundstücke
wesentlich behindert würde,“. § 13 Abs 2: „nach vorheriger Verständigung des durch das Leitungsrecht Belasteten die
Ausästung oder den Durchschlag vorzunehmen.“ § 14 Abs 2: „innerhalb von zwei Monaten die erforderlichen Vorkehrungen zu
treffen. Diese Frist kann von der Behörde über Antrag des Leitungsberechtigten auf höchstens sechs Monate verlängert
werden“ und „binnen zwei Wochen nach Einlangen der Anzeige bei der Behörde“. § 14 Abs 3: „innerhalb von zwei Jahren
nach der Beseitigung, Änderung oder Absicherung der Leitungsanlage“.

## Rechtsprechung

* VwGH 2. 4. 2009, 2007/05/0244, ECLI:AT:VWGH:2009:2007050244.X00 (Stmk): Leitungsrechte setzen eine Bewilligung voraus;
  »Die Regelungen über die Leitungsrechte nach dem hier anzuwendenden Stmk. Starkstromwegegesetz 1971 (§§ 10 ff leg. cit.)
  setzen somit eine Bewilligung im Sinne des § 3 Abs. 1 leg. cit. voraus.«
  Das Feld `notwendig` meint deshalb die Notwendigkeit durch eine erteilte Bewilligung (§ 11 Abs 1).

## Befunde

* Wien kennt keine Leitungsrechte; der Wortlaut geht gleich zur Enteignung (`einraeumung`).
* Nur das Bundesgesetz sagt, dass Leitungsrechte weder ersessen noch verjährt werden (`ersitzung_nur_bund`).
* Nach den Gesetzen mit Aufforderung darf der Leitungsberechtigte ohne Gefahr im Verzug erst nach Ablauf eines Monats
  selbst ausästen (`selbst_ausaesten_nach_monat`).
* Die Steiermark kennt die Vergütung nach 18 Monaten nicht; Vorarlberg hat stattdessen eine Frist von zwei Jahren nach
  den Vorkehrungen.

## Lesarten

„nach vorheriger Anzeige“ und „vorerst … aufzufordern“: Ob bei Gefahr im Verzug die Aufforderung entfallen kann, ist
offen. Ob Fristen am Wochenende enden, ist offen (`fristOffen`). „Höchstens sechs Monate“ wird als Gesamtdauer ab der
Anzeige gelesen. Die Fristen dieses Moduls sind solche der Beteiligten untereinander (Monatsfrist nach der Aufforderung,
achtzehn Monate, Vorarlberger Fristen); die Unterbrechung der Verfahrensfristen im Frühjahr 2020 durch die
COVID-19-Gesetze wird nicht eingerechnet. Für Vorarlbergs Streitfrage bei der Behörde (zwei Wochen) ist das eine Lesart.

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung (`fassungAb`) antwortet jede Funktion mit `none`.

## Nicht modelliert

Die Inhalte der Leitungsrechte (§ 12); die Schonung und die Wiederherstellung (§ 14 Abs 1); die Höhe jeder
Entschädigung und das Verfahren (§ 20 lit a bis d); die Antragsbeilagen; Kosten des Holzes (Vbg § 13 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11 bis 17 Starkstromwegegesetze (Leitungsrechte, Ausästung, Entzug, Entschädigung) | `ersitzung_nur_bund`, `selbst_ausaesten_nach_monat`, `keine_leitungsrechte_in_wien`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Antrag auf Leitungsrechte, soweit § 11 (Vbg § 11 Abs 3) ihn prüft. -/
structure Leitungsantrag where
  /-- Ist das Recht durch die Bewilligung notwendig (Vbg: zur Errichtung, Erhaltung und zum Betrieb erforderlich)? -/
  notwendig : Wertung
  /-- Erfordert der dauernde Bestand die Enteignung (§ 18)? -/
  enteignungErforderlich : Wertung
  /-- Stehen öffentliche Interessen entgegen (Vbg: liegt der Bestand nicht im öffentlichen Interesse)? -/
  interesseEntgegen : Wertung
  /-- Gibt es schon privatrechtliche Vereinbarungen über die Grundbenützung? -/
  vereinbarungVorhanden : Bool
  /-- Würde der widmungsgemäße (Vbg: bestimmungsgemäße) Gebrauch wesentlich behindert? -/
  wesentlichBehindert : Wertung

/-- Die Antwort auf den Antrag. Wien: keine Leitungsrechte (`nichtGeregelt`). -/
inductive Einraeumung where
  | nichtGeregelt
  | ergebnis (w : Wertung)
  deriving DecidableEq

/-- § 11 Abs 1 und 2 (Stmk § 10, Vbg § 11 Abs 1 und 3): Ist das Leitungsrecht einzuräumen? Ein Recht, das den Gebrauch
    wesentlich behindern würde, gibt es nicht (§ 14 Abs 2, Stmk § 13 Abs 2: nur unwesentlich; Vbg § 11 Abs 3 lit c). -/
def einraeumung (g : Gesetz) (stichtag : Datum) (a : Leitungsantrag) : Option Einraeumung :=
  if giltAm .einraeumung g stichtag = false then none
  else if g = .wien then some .nichtGeregelt
  else
    let grund := Wertung.und a.notwendig (Wertung.und (Wertung.nicht a.enteignungErforderlich)
      (Wertung.und (Wertung.nicht a.interesseEntgegen) (Wertung.ofBool (!a.vereinbarungVorhanden))))
    some (.ergebnis (Wertung.und grund (Wertung.nicht a.wesentlichBehindert)))

/-- § 15 Abs 3 (Vbg § 15 Abs 3): Mit dem Erlöschen der Bewilligung endet das Leitungsrecht (`nein`). Dass die Bewilligung
    nicht erloschen ist, macht das Recht noch nicht wirksam (`offen`). Wien kennt keine Leitungsrechte (`offen`). -/
def leitungsrechtWirksam (g : Gesetz) (stichtag : Datum) (bewilligungErloschen : Wertung) : Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else if g = .wien then some .offen
  else some (Wertung.und (Wertung.nicht bewilligungErloschen) .offen)

/-- § 15 Abs 3 Satz 2: Können Leitungsrechte ersessen oder verjährt werden? `some false` nur, wo der Text es sagt (Bund). -/
def ersitzungOderVerjaehrungMoeglich (g : Gesetz) (stichtag : Datum) : Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else some (if g = .bund then .nein else .offen)

/-- § 13 Abs 2 (Bund, Oö, Bgld, Vbg), § 12 Abs 2 (Stmk): Darf der Leitungsberechtigte am Tag `tag` selbst ausästen? `aufforderungEmpfangen`
    ist der Tag, an dem die nachweisliche Aufforderung zugegangen ist. Annahme: Das Leitungsrecht besteht, und die Ausästung
    ist im unumgänglich notwendigen Umfang nötig (§ 13 Abs 1, Stmk § 12 Abs 1). Vorarlberg verlangt nur die vorherige Verständigung. -/
def darfSelbstAusaesten (g : Gesetz) (stichtag : Datum) (aufforderungEmpfangen : Option Datum) (tag : Datum)
    (gefahrImVerzug : Wertung) (angezeigt nachgekommen : Bool) : Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else if g = .wien then some .offen
  else if angezeigt = false then some .nein
  else if g = .vbg then some .ja
  else if nachgekommen then some .nein
  else match aufforderungEmpfangen with
    | none => some (match gefahrImVerzug with
        | .nein => .nein
        | _ => .offen)
    | some e => some (Wertung.oder (Wertung.nicht (fristOffen (e.plusMonate 1) tag)) gefahrImVerzug)

/-- § 13 Abs 3 (Bund, Oö, Bgld), § 12 Abs 3 (Stmk): Trägt der Leitungsberechtigte die Kosten der Ausästung? Nein, wenn sie bei der
    Einräumung bereits abgegolten wurden. -/
def ausaestungskostenTraegtBerechtigter (g : Gesetz) (stichtag : Datum) (bereitsAbgegolten : Bool) : Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else if g = .wien ∨ g = .vbg then some .offen
  else some (Wertung.ofBool (!bereitsAbgegolten))

/-- § 14 Abs 2 (Bund, Oö, Bgld), § 13 Abs 2 (Stmk): Hat die Behörde auf Antrag des Belasteten die Leitungsrechte zu entziehen? Der
    Belastete muss nachweisen, dass die Anlage die beabsichtigte zweckmäßige Nutzung erheblich erschwert oder unmöglich
    macht. -/
def entzugGeschuldet (g : Gesetz) (stichtag : Datum) (antragDesBelasteten : Bool) (nutzungNachgewiesenErschwert : Wertung) :
    Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else if g = .wien ∨ g = .vbg then some .offen
  else some (Wertung.und (Wertung.ofBool antragDesBelasteten) nutzungNachgewiesenErschwert)

/-- § 14 Abs 3 (Bund, Oö, Bgld): Schuldet der bisher Belastete Vergütung, weil die geltend gemachte Benützung nicht
    innerhalb von 18 Monaten ab Rechtskraft des Entziehungsbescheides erfolgt ist? -/
def verguetungNachEntzug (g : Gesetz) (heute rechtskraft : Datum) (benuetzungAm : Option Datum) : Option Wertung :=
  if giltAm .leitungsrecht g heute = false || benuetzungAm.any (fun t => Datum.lt heute t) then none
  else match g with
    | .bund | .ooe | .bgld =>
      let bis := benuetzungAm.getD heute
      some (Wertung.nicht (fristOffen (rechtskraft.plusMonate 18) bis))
    | _ => some .offen

/-- Vbg § 14 Abs 2: Ist keine Frist für die Vorkehrungen versäumt? Die Frist beträgt zwei Monate ab der Anzeige und kann
    auf höchstens sechs Monate verlängert werden (`bewilligtBis`); eine Verlängerung verkürzt nicht. Geht das Ende der
    Behörde über sechs Monate hinaus, ist nach den zwei Monaten offen. Wurde die Streitfrage binnen zwei Wochen bei der
    Behörde anhängig gemacht (`streitfrageRechtzeitig`, siehe `vbgStreitfrageRechtzeitig`; ein späteres Anhängigmachen ist
    `nein`), gilt die Frist nicht (letzter Satz). -/
def vbgVorkehrungenRechtzeitig (stichtag anzeige getroffen : Datum) (bewilligtBis : Option Datum)
    (streitfrageRechtzeitig : Wertung) : Option Wertung :=
  if giltAm .leitungsrecht .vbg stichtag = false then none
  else
    let zwei := fristOffen (anzeige.plusMonate 2) getroffen
    let frist := match bewilligtBis with
      | none => zwei
      | some b =>
        if Datum.le b (anzeige.plusMonate 2) then zwei
        else if Datum.le b (anzeige.plusMonate 6) then fristOffen b getroffen
        else if zwei = .ja then .ja
        else if fristOffen (anzeige.plusMonate 6) getroffen = .nein then .nein else .offen
    some (Wertung.oder streitfrageRechtzeitig frist)

/-- Vbg § 14 Abs 2 Satz 4: Hat der Leitungsberechtigte die Streitfrage binnen zwei Wochen nach Einlangen der Anzeige bei
    der Behörde anhängig gemacht? -/
def vbgStreitfrageRechtzeitig (stichtag eingelangt anhaengigSeit : Datum) : Option Wertung :=
  if giltAm .leitungsrecht .vbg stichtag = false then none
  else some (fristOffen (eingelangt.plusTage 14) anhaengigSeit)

/-- Vbg § 14 Abs 3: Schadenersatz des Belasteten, wenn die angezeigte Nutzung nicht innerhalb von zwei Jahren nach den
    Vorkehrungen erfolgt. -/
def vbgSchadenersatzDesBelasteten (heute vorkehrungen : Datum) (nutzungAm : Option Datum) : Option Wertung :=
  if giltAm .leitungsrecht .vbg heute = false || nutzungAm.any (fun t => Datum.lt heute t) then none
  else some (Wertung.nicht (fristOffen (vorkehrungen.plusJahre 2) (nutzungAm.getD heute)))

/-- § 17 (Bund, Bgld), § 16 (Stmk, Vbg), § 21 Abs 2 (Oö): Entschädigung für die Beschränkung durch Leitungsrechte. Vorarlberg
    nennt nicht, dass nur die zum Zeitpunkt der Bewilligung ausgeübten Rechte zählen. -/
def entschaedigungLeitungsrecht (g : Gesetz) (stichtag : Datum) (unmittelbareBeschraenkung : Wertung)
    (ausgeuebtBeiBewilligung : Bool) : Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else if g = .wien then some .offen
  else if g = .vbg then some (Wertung.und unmittelbareBeschraenkung (if ausgeuebtBeiBewilligung then .ja else .offen))
  else some (Wertung.und unmittelbareBeschraenkung (Wertung.ofBool ausgeuebtBeiBewilligung))

/-- § 21 Bund: Schadenersatz für Schäden an Grundstücken und dinglichen Rechten, außer der Geschädigte hat ihn schuldhaft
    verursacht. Die Ländergesetze enthalten diese Norm nicht (`offen`). -/
def schadenersatz (g : Gesetz) (stichtag : Datum) (schadenDurchAnlage : Wertung) (geschaedigterSchuld : Wertung) :
    Option Wertung :=
  if giltAm .leitungsrecht g stichtag = false then none
  else if g = .bund then some (Wertung.und schadenDurchAnlage (Wertung.nicht geschaedigterSchuld))
  else some .offen

/-- Wien hat keine Leitungsrechte. -/
theorem keine_leitungsrechte_in_wien (stichtag : Datum) (a : Leitungsantrag)
    (h : giltAm .einraeumung .wien stichtag = true) : einraeumung .wien stichtag a = some .nichtGeregelt := by
  simp [einraeumung, h]

/-- Nur beim Bund steht fest, dass Ersitzung und Verjährung ausgeschlossen sind. -/
theorem ersitzung_nur_bund (g : Gesetz) (stichtag : Datum) (h : giltAm .leitungsrecht g stichtag = true) :
    (ersitzungOderVerjaehrungMoeglich g stichtag = some .nein) ↔ g = .bund := by
  cases g <;> simp [ersitzungOderVerjaehrungMoeglich, h]

/-- Nach Ablauf eines Monats ab Empfang der Aufforderung darf der Berechtigte selbst ausästen, wenn er es angezeigt hat
    und der Belastete nicht nachgekommen ist. -/
theorem selbst_ausaesten_nach_monat (g : Gesetz) (stichtag e tag : Datum) (gefahr : Wertung)
    (hg : g ≠ .wien) (hv : g ≠ .vbg) (hs : giltAm .leitungsrecht g stichtag = true)
    (h : fristOffen (e.plusMonate 1) tag = .nein) :
    darfSelbstAusaesten g stichtag (some e) tag gefahr true false = some .ja := by
  simp [darfSelbstAusaesten, hs, hg, hv, h, Wertung.nicht, Wertung.oder]

/-- Vor dem Ende des Monats darf der Berechtigte ohne Gefahr im Verzug nicht selbst ausästen. -/
theorem selbst_ausaesten_vor_monat (g : Gesetz) (stichtag e tag : Datum)
    (hg : g ≠ .wien) (hv : g ≠ .vbg) (hs : giltAm .leitungsrecht g stichtag = true)
    (h : fristOffen (e.plusMonate 1) tag = .ja) :
    darfSelbstAusaesten g stichtag (some e) tag .nein true false = some .nein := by
  simp [darfSelbstAusaesten, hs, hg, hv, h, Wertung.nicht, Wertung.oder]

/-- Beispiel: Aufforderung am 2. März 2026, ohne Gefahr am 16. März: nein. -/
example : darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 16⟩ .nein true false = some .nein :=
  selbst_ausaesten_vor_monat _ _ _ _ (by decide) (by decide) (by decide) (by decide)

/-- Ein Antrag, bei dem alle Voraussetzungen erfüllt sind. -/
def beispielAntrag : Leitungsantrag :=
  { notwendig := .ja, enteignungErforderlich := .nein, interesseEntgegen := .nein, vereinbarungVorhanden := false,
    wesentlichBehindert := .nein }

example : einraeumung .bund ⟨2026, 3, 2⟩ beispielAntrag = some (.ergebnis .ja) := by decide
example : einraeumung .vbg ⟨2026, 3, 2⟩ beispielAntrag = some (.ergebnis .ja) := by decide
example : einraeumung .vbg ⟨2026, 3, 2⟩ { beispielAntrag with wesentlichBehindert := .ja } = some (.ergebnis .nein) := by decide
example : einraeumung .bgld ⟨2026, 3, 2⟩ { beispielAntrag with wesentlichBehindert := .ja } = some (.ergebnis .nein) := by decide
example : einraeumung .ooe ⟨2026, 3, 2⟩ { beispielAntrag with enteignungErforderlich := .ja } = some (.ergebnis .nein) := by decide
example : einraeumung .stmk ⟨2026, 3, 2⟩ { beispielAntrag with vereinbarungVorhanden := true } = some (.ergebnis .nein) := by decide
example : einraeumung .stmk ⟨2026, 3, 2⟩ { beispielAntrag with interesseEntgegen := .offen } = some (.ergebnis .offen) := by decide
example : einraeumung .wien ⟨2026, 3, 2⟩ beispielAntrag = some .nichtGeregelt := by decide
/-- Vorarlberg § 11 lautet ab 2027 gleich. -/
example : einraeumung .vbg ⟨2027, 1, 1⟩ beispielAntrag = some (.ergebnis .ja) := by decide
example : einraeumung .bund ⟨1960, 1, 1⟩ beispielAntrag = none := by decide
example : leitungsrechtWirksam .bund ⟨2026, 3, 2⟩ .ja = some .nein := by decide
example : leitungsrechtWirksam .vbg ⟨2026, 3, 2⟩ .nein = some .offen := by decide
example : ersitzungOderVerjaehrungMoeglich .stmk ⟨2026, 3, 2⟩ = some .offen := by decide
/-- Aufforderung am 2. März 2026 empfangen; die Monatsfrist endet am 2. April, einem Donnerstag. -/
example : darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ .nein true false = some .nein := by decide
example : darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 4, 8⟩ .nein true false = some .ja := by decide
example : darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 5⟩ .ja true false = some .ja := by decide
example : darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 4, 8⟩ .nein false false = some .nein := by decide
example : darfSelbstAusaesten .bund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 4, 8⟩ .ja true true = some .nein := by decide
example : darfSelbstAusaesten .bgld ⟨2026, 3, 2⟩ none ⟨2026, 3, 5⟩ .ja true false = some .offen := by decide
example : darfSelbstAusaesten .bgld ⟨2026, 3, 2⟩ none ⟨2026, 3, 5⟩ .nein true false = some .nein := by decide
example : darfSelbstAusaesten .vbg ⟨2026, 3, 2⟩ none ⟨2026, 3, 5⟩ .nein true false = some .ja := by decide
example : darfSelbstAusaesten .wien ⟨2026, 3, 2⟩ none ⟨2026, 3, 5⟩ .nein true false = some .offen := by decide
example : ausaestungskostenTraegtBerechtigter .ooe ⟨2026, 3, 2⟩ false = some .ja := by decide
example : ausaestungskostenTraegtBerechtigter .ooe ⟨2026, 3, 2⟩ true = some .nein := by decide
example : entzugGeschuldet .bund ⟨2026, 3, 2⟩ true .ja = some .ja := by decide
example : entzugGeschuldet .bund ⟨2026, 3, 2⟩ false .ja = some .nein := by decide
example : entzugGeschuldet .vbg ⟨2026, 3, 2⟩ true .ja = some .offen := by decide
/-- Rechtskraft am 2. März 2026: 18 Monate bis 2. September 2027, einem Donnerstag. -/
example : verguetungNachEntzug .bund ⟨2027, 9, 2⟩ ⟨2026, 3, 2⟩ none = some .nein := by decide
example : verguetungNachEntzug .bund ⟨2027, 9, 3⟩ ⟨2026, 3, 2⟩ none = some .ja := by decide
example : verguetungNachEntzug .bund ⟨2027, 12, 1⟩ ⟨2026, 3, 2⟩ (some ⟨2027, 1, 1⟩) = some .nein := by decide
example : verguetungNachEntzug .stmk ⟨2027, 12, 1⟩ ⟨2026, 3, 2⟩ none = some .offen := by decide
/-- Zwei Monate nach dem 2. März ist der 2. Mai 2026, ein Samstag: der 4. Mai ist offen. -/
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ none .nein = some .ja := by decide
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ none .nein = some .offen := by decide
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 7⟩ none .nein = some .nein := by decide
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 8, 3⟩ (some ⟨2026, 9, 2⟩) .nein = some .ja := by decide
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 8, 3⟩ (some ⟨2026, 9, 3⟩) .nein = some .offen := by decide
/-- Eine „Verlängerung“ auf einen Monat verkürzt nichts. -/
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ (some ⟨2026, 4, 2⟩) .nein = some .ja := by decide
example : vbgVorkehrungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 8, 3⟩ none .ja = some .ja := by decide
example : vbgStreitfrageRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja := by decide
example : vbgStreitfrageRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by decide
example : vbgSchadenersatzDesBelasteten ⟨2028, 3, 3⟩ ⟨2026, 3, 2⟩ none = some .ja := by decide
example : vbgSchadenersatzDesBelasteten ⟨2028, 3, 3⟩ ⟨2026, 3, 2⟩ (some ⟨2027, 3, 2⟩) = some .nein := by decide
example : entschaedigungLeitungsrecht .bund ⟨2026, 3, 2⟩ .ja false = some .nein := by decide
example : entschaedigungLeitungsrecht .vbg ⟨2026, 3, 2⟩ .ja false = some .offen := by decide
example : entschaedigungLeitungsrecht .bgld ⟨2026, 3, 2⟩ .ja true = some .ja := by decide
example : schadenersatz .bund ⟨2026, 3, 2⟩ .ja .nein = some .ja := by decide
example : schadenersatz .bund ⟨2026, 3, 2⟩ .ja .ja = some .nein := by decide
example : schadenersatz .ooe ⟨2026, 3, 2⟩ .ja .nein = some .offen := by decide

end AustrianLawLean.StWG
