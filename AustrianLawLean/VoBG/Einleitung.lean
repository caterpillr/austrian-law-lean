import AustrianLawLean.NRWO.Wahlrecht
import AustrianLawLean.AVG.Fristen

/-!
# Einleitungsverfahren eines Volksbegehrens (§§ 3, 5, 6, 9 Abs 2, 18 VoBG 2018)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Volksbegehrengesetz 2018 (Gesetzesnummer
20009719): § 3 (`NOR40250987`), § 5 (`NOR40202847`), § 6 (`NOR40202848`), § 18 (`NOR40188261`);
Wählerevidenzgesetz 2018: § 3 (`NOR40251003`). Eine künftige Fassung ist im RIS nicht kundgemacht
(Abfrage mit `--datum 2027-06-01` ergab denselben Text).

Zitate:
* **§ 3 Abs 2 VoBG:** „Der Antrag muss von Personen, die in der Wählerevidenz einer Gemeinde eingetragen
  und zum Nationalrat wahlberechtigt (§ 21 Abs. 1 NRWO) sind, im Ausmaß von einem Promille der anlässlich
  der jeweils letzten Volkszählung (Registerzählungsgesetz, BGBl. I Nr. 33/2006) für Österreich
  festgestellten Wohnbevölkerungszahl (§ 7 Abs. 4 des Registerzählungsgesetzes) unterstützt sein. Die
  hierzu erforderlichen Unterstützungserklärungen sind nur gültig, wenn sie nicht vor dem 1. Jänner des
  der Antragstellung vorangegangenen Jahres abgegeben worden sind.“
* **§ 3 Abs 4 Z 3 VoBG** (Einleitungsantrag): „die Bezeichnung des Bevollmächtigten, seines Stellvertreters
  sowie von drei weiteren Stellvertretern (Familienname, Vorname, Beruf, Adresse)“.
* **§ 3 Abs 5 VoBG** (Satz 1 und 2): „Bevollmächtigte und Stellvertreter des Bevollmächtigten können alle
  Personen sein, die in der Wählerevidenz eingetragen sind und zum Nationalrat wahlberechtigt (§ 21
  Abs. 1 NRWO) sind und die ihren Hauptwohnsitz im Bundesgebiet haben, auch wenn sie den Antrag nicht
  unterstützt haben. Hat der Bevollmächtigte oder einer seiner Stellvertreter den Antrag nicht
  unterstützt, so ist dem Antrag für diesen eine Bestätigung der zur Führung der Wählerevidenz berufenen
  Gemeinde anzuschließen, dass er in der Wählerevidenz eingetragen und zum Nationalrat wahlberechtigt
  (§ 21 Abs. 1 NRWO) ist.“
* **§ 3 Abs 7 Z 1 und 3 VoBG:** „Einem Einleitungsantrag sind anzuschließen: 1. die Begründung des
  Volksbegehrens samt etwaigen Unterlagen; […] 3. der Nachweis darüber, dass der Bevollmächtigte und seine
  Stellvertreter zu dem bei der Antragstellung zum im Antrag bekanntgegebenen Konto nur gemeinsam
  zeichnungsberechtigt sind;“
* **§ 3 Abs 3 Z 5 VoBG** (Anmeldung): „eine Bestätigung über die Einzahlung eines Kostenbeitrags in der
  Höhe von 500 Euro (Anm. 1) auf ein Konto des Bundesministeriums für Inneres“. Anm. 1: „gemäß BGBl. II
  Nr. 94/2026 ab 1.5.2026: 685,40 Euro“.
* **§ 5 Abs 4 VoBG:** „Für jedes Volksbegehren darf ein Unterstützungswilliger nur eine
  Unterstützungserklärung abgeben. Unterstützungserklärungen, die für ein Volksbegehren vermerkt sind,
  gelten als gültige Eintragungen im Sinne dieses Bundesgesetzes.“
* **§ 6 Abs 1 VoBG:** „Innerhalb von drei Wochen ist über den Antrag auf Einleitung eines Volksbegehrens
  zu entscheiden. Dem Antrag ist stattzugeben, wenn die Voraussetzungen für die Einleitung des Verfahrens
  für ein Volksbegehren (§ 3 Abs. 5 bis 7) erfüllt sind und für das Volksbegehren die erforderliche Zahl
  an Unterstützungserklärungen (§ 3 Abs. 2) laut Abfrage in der für das Volksbegehren gebildeten
  Datenverarbeitung abgegeben worden ist.“
* **§ 18 VoBG** (Satz 1, Auszug): „Die in den §§ 3 Abs. 3 Z 5, 9 Abs. 2 und 17 Abs. 2 festgesetzten
  Geldbeträge vermindern oder erhöhen sich, beginnend mit dem 1. April 2018, jährlich in dem Maß, das sich
  aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten
  Verbraucherpreisindex 2010 […] ergibt“.
* **§ 3 Abs 1 Satz 1 WEviG 2018** (Auslandsösterreicher, Auszug): „Österreicher mit Hauptwohnsitz im
  Ausland, die das 15. Lebensjahr im Jahr der Eintragung vollenden oder vor dem 1. Jänner des Jahres der
  Eintragung vollendet haben und vom Wahlrecht zum Nationalrat nicht ausgeschlossen sind, werden auf
  Antrag für die Dauer ihres Auslandsaufenthaltes in die Wählerevidenz der Gemeinde eingetragen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art41" --gericht Vfgh`; `"Volksbegehrengesetz 2018 §7"`,
`"VoBG §14"` und `"Volksbegehrengesetz §3"` ergaben 0 Treffer, weil das RIS das Gesetz als
„VolksbegehrenG 2018“ führt):
* **VfGH E714/2025** (ECLI:AT:VFGH:2026:E714.2025, 10. 3. 2026), Rechtssatz im Wortlaut: „Da der
  Einleitungsantrag nicht die gesetzlich in §3 Abs5 zweiter Satz sowie Abs7 Z3 VoBeG geforderten Nachweise
  bzw Bestätigungen enthielt, war er unvollständig und damit unzulässig.“ Der Verfassungsgerichtshof
  sieht keine Pflicht des Bundesministers für Inneres, einen mangelhaften Einleitungsantrag zur
  Verbesserung zurückzustellen (das AVG ist nach Art I Abs 3 Z 4 EGVG nicht anzuwenden). Das Modell setzt
  das als Fehlen einer Stattgabe um (`stellvertreter_ohne_nachweis_nicht_stattgegeben`).
* **VfGH B191/12** (ECLI:AT:VFGH:2012:B191.2012, zum VolksbegehrenG 1973): Die Unterstützungserklärungen
  müssen „denselben Wortlaut aufweisen wie der im Einleitungsantrag angeführte Text des Volksbegehrens“.
  Nicht modelliert (Textvergleich).
* **VfGH WIII1/2019** (ECLI:AT:VFGH:2019:WIII1.2019): Unterstützungserklärungen gelten nach § 5 Abs 4 als
  gültige Eintragungen; „beide Formen“ sind als Unterstützung im Sinn des Art 41 Abs 2 B-VG zu werten
  (`Eintragung.lean`).

## Befunde

* **Ein Promille der Wohnbevölkerung (`ausreichend_mono`, `schwelle_genau`):** Die erforderliche Zahl
  steht im Gesetz als Bruchteil („im Ausmaß von einem Promille“), nicht als Zahl. Das Modell prüft
  `Wohnbevölkerung ≤ 1000 · Unterstützer` ohne Rundung; mehr gültige Unterstützungserklärungen schaden
  nie. Die Wohnbevölkerungszahl der letzten Registerzählung ist im RIS Bundesrecht nicht abfragbar und
  daher Parameter (Beispielzahlen in Fall 7.12).
* **Wer zählt (`unter_16_zaehlt_nicht`, `alte_erklaerung_ungueltig`, `doppelte_zaehlt_einmal`):**
  Gültig ist eine Unterstützungserklärung nur von einer in der Wählerevidenz eingetragenen, zum
  Nationalrat wahlberechtigten Person (§ 21 Abs 1 NRWO: mit 16), nur wenn sie nicht vor dem 1. Jänner des
  der Antragstellung vorangegangenen Jahres abgegeben wurde, und jede Person zählt einmal (§ 5 Abs 4).
* **Formstrenge (`stellvertreter_ohne_nachweis_nicht_stattgegeben`):** Fehlt für einen Stellvertreter, der
  nicht unterstützt hat, die Bestätigung der Gemeinde, gibt es keine Stattgabe, auch bei genug
  Unterstützungserklärungen (VfGH E714/2025).
* **Stattgabe braucht alles zugleich (`stattgabe_braucht_alles`):** Fünf geeignete Personen, die
  Unterlagen und genug gültige Unterstützungserklärungen.

**Annahmen:** (1) Das Lebensalter und die Wahlberechtigung einer unterstützenden Person gelten am Tag der
Abgabe der Unterstützungserklärung (das Gesetz sagt es für die Einleitung nicht ausdrücklich; Art 41
Abs 2 Satz 2 B-VG regelt die Stimmberechtigung nur für den Eintragungszeitraum). (2) „Voraussetzungen
§ 3 Abs 5 bis 7“ sind im Modell: fünf geeignete Personen (Bevollmächtigter, Stellvertreter und drei weitere
nach Abs 4 Z 3), Nachweise nach Abs 5 Satz 2, Begründung (Abs 7 Z 1) und Kontonachweis (Abs 7 Z 3). (3) Die
Personen werden durch eine Nummer unterschieden; die Prüfung der Identität ist nicht modelliert.

## Nicht modelliert

* Die Anmeldung (§ 3 Abs 3 und § 4: Zulassung binnen zwei Wochen, Registrierung, Löschung der
  Registrierung nach § 4 Abs 4), Text und Kurzbezeichnung (höchstens 500 Zeichen, höchstens drei Worte), der
  Wortlautvergleich (VfGH B191/12), die Art der Abgabe online oder bei der Gemeinde (§ 5 Abs 1 bis 3), die
  Frist von drei Wochen für die Entscheidung (§ 6 Abs 1 Satz 1; der Modellaufrufer entscheidet), die
  Bestätigung über den Kostenbeitrag nach § 3 Abs 7 Z 2.
* Die Höhe des Kostenbeitrags 2027 (§ 18: Indexanpassung, Kundmachung im Bundesgesetzblatt); der Betrag
  steht als Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VoBG.Einleitung

open AVG.Fristen (Tag tagNr)
open NRWO.Wahlrecht (wahlberechtigt)

/-- Anm. 1 zu § 3 Abs 3 Z 5 VoBG: Kostenbeitrag bei der Anmeldung in Cent, 685,40 Euro ab 1. 5. 2026
    (BGBl. II Nr. 94/2026). Der Betrag ändert sich nach § 18 VoBG jährlich per Kundmachung und ist
    deshalb ein Parameter des Modells, nicht dauerhaft gesetzt. -/
def kostenbeitragAnmeldungCent : Nat := 68540

/-- Eine Unterstützungserklärung (§ 5 VoBG). `person` unterscheidet die Personen; `wahlrecht` gibt Alter
    und Staatsbürgerschaft am Tag der Abgabe an (Annahme 1). -/
structure Erklaerung where
  /-- Nummer der unterstützenden Person (jede Person zählt einmal, § 5 Abs 4 Satz 1). -/
  person : Nat
  /-- Wahlrechtsdaten nach § 21 NRWO am Tag der Abgabe. -/
  wahlrecht : NRWO.Wahlrecht.Person
  /-- In der Wählerevidenz einer Gemeinde eingetragen (§ 3 Abs 2; Auslandsösterreicher nur auf Antrag,
      § 3 Abs 1 WEviG 2018). -/
  inWaehlerevidenz : Bool
  /-- Tag der Abgabe. -/
  abgegeben : Tag
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Satz 2 VoBG: Die Erklärung ist nur gültig, wenn sie nicht vor dem 1. Jänner des der
    Antragstellung vorangegangenen Jahres abgegeben wurde (`antragJahr` ist das Jahr des Antrags). -/
def innerhalbFrist (antragJahr : Nat) (e : Erklaerung) : Bool :=
  decide (tagNr (antragJahr - 1) 1 1 ≤ e.abgegeben)

/-- § 3 Abs 2 VoBG: gültig ist die Erklärung einer in der Wählerevidenz eingetragenen, zum Nationalrat
    wahlberechtigten Person, innerhalb der Frist des Satzes 2. -/
def gueltig (antragJahr : Nat) (e : Erklaerung) : Bool :=
  e.inWaehlerevidenz && wahlberechtigt e.wahlrecht && innerhalbFrist antragJahr e

/-- Zahl der gültig unterstützenden Personen: jede Person zählt höchstens einmal
    (§ 5 Abs 4 Satz 1). -/
def anzahlGueltig (antragJahr : Nat) (es : List Erklaerung) : Nat :=
  (((es.filter (gueltig antragJahr)).map (·.person)).eraseDups).length

/-- § 3 Abs 2 Satz 1 VoBG: Unterstützung „im Ausmaß von einem Promille“ der Wohnbevölkerung: das
    Tausendfache der Unterstützer erreicht die Wohnbevölkerung (ohne Rundung). -/
def ausreichend (wohnbevoelkerung unterstuetzer : Nat) : Bool :=
  decide (wohnbevoelkerung ≤ 1000 * unterstuetzer)

/-- Bevollmächtigter oder Stellvertreter (§ 3 Abs 4 Z 3 und Abs 5 VoBG). -/
structure Beauftragter where
  /-- In der Wählerevidenz eingetragen. -/
  inWaehlerevidenz : Bool
  /-- Zum Nationalrat wahlberechtigt (§ 21 Abs 1 NRWO). -/
  hatWahlrecht : Bool
  /-- Hauptwohnsitz im Bundesgebiet. -/
  hauptwohnsitzImBundesgebiet : Bool
  /-- Hat den Antrag selbst unterstützt. -/
  hatUnterstuetzt : Bool
  /-- Dem Antrag ist die Bestätigung der Gemeinde nach § 3 Abs 5 Satz 2 angeschlossen. -/
  bestaetigungBeigelegt : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 5 Satz 1: Wählerevidenz, Wahlrecht, Hauptwohnsitz im Bundesgebiet. -/
def geeignet (b : Beauftragter) : Bool :=
  b.inWaehlerevidenz && b.hatWahlrecht && b.hauptwohnsitzImBundesgebiet

/-- § 3 Abs 5 Satz 2: Hat die Person nicht unterstützt, muss die Bestätigung beiliegen. -/
def nachweisErbracht (b : Beauftragter) : Bool := b.hatUnterstuetzt || b.bestaetigungBeigelegt

/-- Ein Einleitungsantrag (§ 3 Abs 4, 5, 7 VoBG). -/
structure Antrag where
  /-- Jahr der Antragstellung. -/
  antragJahr : Nat
  /-- Wohnbevölkerung nach der letzten Registerzählung (Parameter). -/
  wohnbevoelkerung : Nat
  /-- Die abgegebenen Unterstützungserklärungen laut Abfrage der Datenverarbeitung. -/
  erklaerungen : List Erklaerung
  /-- Bevollmächtigter, Stellvertreter und drei weitere Stellvertreter (§ 3 Abs 4 Z 3). -/
  beauftragte : List Beauftragter
  /-- § 3 Abs 7 Z 1: Begründung angeschlossen. -/
  begruendungBeigelegt : Bool := true
  /-- § 3 Abs 7 Z 3: Nachweis der gemeinsamen Zeichnungsberechtigung für das Konto angeschlossen. -/
  kontoNachweisBeigelegt : Bool := true
  deriving Repr

/-- Entscheidung über den Einleitungsantrag (§ 6 Abs 1 VoBG). -/
inductive Entscheidung where
  /-- Dem Antrag wird stattgegeben; der Eintragungszeitraum ist festzusetzen (§ 6 Abs 2). -/
  | stattgegeben
  /-- Nicht stattgegeben: Bevollmächtigte oder Stellvertreter nicht geeignet (§ 3 Abs 4 Z 3, Abs 5). -/
  | beauftragteUngeeignet
  /-- Nicht stattgegeben: Nachweise oder Unterlagen fehlen (§ 3 Abs 5 Satz 2, Abs 7). -/
  | unterlagenFehlen
  /-- Nicht stattgegeben: zu wenige gültige Unterstützungserklärungen (§ 3 Abs 2). -/
  | zuWenigErklaerungen
  deriving DecidableEq, Repr

/-- § 6 Abs 1 VoBG: Stattgabe, wenn die Voraussetzungen des § 3 Abs 5 bis 7 erfüllt sind und die
    erforderliche Zahl an Unterstützungserklärungen (§ 3 Abs 2) erreicht ist; sonst Nichtstattgabe mit
    dem ersten fehlenden Grund. -/
def entscheidung (a : Antrag) : Entscheidung :=
  if (a.beauftragte.length != 5 || !(a.beauftragte.all geeignet)) = true then .beauftragteUngeeignet
  else if (!(a.beauftragte.all nachweisErbracht) || !a.begruendungBeigelegt
      || !a.kontoNachweisBeigelegt) = true then .unterlagenFehlen
  else if ausreichend a.wohnbevoelkerung (anzahlGueltig a.antragJahr a.erklaerungen) = false then
    .zuWenigErklaerungen
  else .stattgegeben

/-- Mehr Unterstützer schaden nie: Reicht die Zahl, reicht auch jede größere. -/
theorem ausreichend_mono (w u u' : Nat) (h : ausreichend w u = true) (hle : u ≤ u') :
    ausreichend w u' = true := by
  unfold ausreichend at *
  have := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Die Schwelle ist genau ein Promille: Bei 9 000 000 Einwohnern genügen 9 000 Erklärungen, 8 999
    nicht. -/
theorem schwelle_genau :
    ausreichend 9000000 9000 = true ∧ ausreichend 9000000 8999 = false := by decide

/-- Unter 16 Jahren zählt keine Erklärung, gleich was sonst zutrifft (§ 21 Abs 1 NRWO). -/
theorem unter_16_zaehlt_nicht (a : Nat) (e : Erklaerung) (h : e.wahlrecht.alterAmWahltag < 16) :
    gueltig a e = false := by
  have := NRWO.Wahlrecht.unter_16 e.wahlrecht h
  simp [gueltig, this]

/-- Eine vor dem 1. Jänner des Vorjahres abgegebene Erklärung ist ungültig; am 1. Jänner selbst
    abgegeben ist sie noch gültig (Antrag 2027, Erklärung am 31. 12. 2025 oder am 1. 1. 2026). -/
theorem alte_erklaerung_ungueltig :
    gueltig 2027 { person := 1, wahlrecht := ⟨true, 30, false⟩, inWaehlerevidenz := true,
                   abgegeben := tagNr 2025 12 31 } = false ∧
    gueltig 2027 { person := 1, wahlrecht := ⟨true, 30, false⟩, inWaehlerevidenz := true,
                   abgegeben := tagNr 2026 1 1 } = true := by decide

/-- Jede Person zählt einmal, auch wenn zwei Erklärungen vorliegen; drei Personen geben vier
    Erklärungen ab, eine davon doppelt, und eine Erklärung ohne Wählerevidenz zählt nicht. -/
theorem doppelte_zaehlt_einmal :
    anzahlGueltig 2027
      [ { person := 1, wahlrecht := ⟨true, 30, false⟩, inWaehlerevidenz := true, abgegeben := tagNr 2026 5 1 },
        { person := 1, wahlrecht := ⟨true, 30, false⟩, inWaehlerevidenz := true, abgegeben := tagNr 2026 6 1 },
        { person := 2, wahlrecht := ⟨true, 16, false⟩, inWaehlerevidenz := true, abgegeben := tagNr 2026 7 1 },
        { person := 3, wahlrecht := ⟨true, 50, false⟩, inWaehlerevidenz := false, abgegeben := tagNr 2026 7 1 },
        { person := 4, wahlrecht := ⟨true, 15, false⟩, inWaehlerevidenz := true, abgegeben := tagNr 2026 7 1 } ]
      = 2 := by decide

/-- Stattgabe heißt: Die Zahl der gültig unterstützenden Personen erreicht das Promille. -/
theorem stattgabe_braucht_promille (a : Antrag) (h : entscheidung a = .stattgegeben) :
    ausreichend a.wohnbevoelkerung (anzahlGueltig a.antragJahr a.erklaerungen) = true := by
  unfold entscheidung at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · simp_all

/-- Stattgabe heißt auch: fünf geeignete Beauftragte, alle Nachweise, Begründung und Kontonachweis. -/
theorem stattgabe_braucht_alles (a : Antrag) (h : entscheidung a = .stattgegeben) :
    a.beauftragte.length = 5 ∧ a.beauftragte.all geeignet = true ∧
    a.beauftragte.all nachweisErbracht = true ∧ a.begruendungBeigelegt = true ∧
    a.kontoNachweisBeigelegt = true := by
  unfold entscheidung at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · rename_i h1 h2 _
        simp only [Bool.not_eq_true, Bool.or_eq_false_iff, bne_eq_false_iff_eq, Bool.not_eq_false'] at h1 h2
        have hl : a.beauftragte.length = 5 := by
          have := h1.1; simpa using this
        have hn : a.beauftragte.all geeignet = true := by
          have := h1.2; simpa using this
        exact ⟨hl, hn, by simpa using h2.1.1, by simpa using h2.1.2, by simpa using h2.2⟩

/-- VfGH E714/2025: Hat ein Stellvertreter den Antrag nicht unterstützt und liegt keine Bestätigung der
    Gemeinde bei, gibt es keine Stattgabe, auch wenn genug Unterstützungserklärungen vorliegen. -/
theorem stellvertreter_ohne_nachweis_nicht_stattgegeben (a : Antrag) (b : Beauftragter)
    (hb : b ∈ a.beauftragte) (h1 : b.hatUnterstuetzt = false) (h2 : b.bestaetigungBeigelegt = false) :
    entscheidung a ≠ .stattgegeben := by
  intro h
  have := (stattgabe_braucht_alles a h).2.2.1
  have h3 := List.all_eq_true.mp this b hb
  simp [nachweisErbracht, h1, h2] at h3

/-- Nichtleerheit: Jeder Ausgang der Entscheidung kommt vor. Fünf geeignete Beauftragte, Wohnbevölkerung
    9 000 (verkleinerte Beispielzahl, damit der Beweis schnell bleibt), 9 gültige Erklärungen von
    verschiedenen Personen: Stattgabe; mit 8 zu wenige; ein ungeeigneter Beauftragter; fehlende
    Bestätigung. -/
example :
    let ok : Beauftragter := ⟨true, true, true, true, false⟩
    let erkl : Nat → List Erklaerung := fun n =>
      (List.range n).map fun i =>
        { person := i, wahlrecht := ⟨true, 30, false⟩, inWaehlerevidenz := true,
          abgegeben := tagNr 2026 6 1 }
    entscheidung { antragJahr := 2027, wohnbevoelkerung := 9000, erklaerungen := erkl 9,
                   beauftragte := [ok, ok, ok, ok, ok] } = .stattgegeben ∧
    entscheidung { antragJahr := 2027, wohnbevoelkerung := 9000, erklaerungen := erkl 8,
                   beauftragte := [ok, ok, ok, ok, ok] } = .zuWenigErklaerungen ∧
    entscheidung { antragJahr := 2027, wohnbevoelkerung := 9000, erklaerungen := erkl 9,
                   beauftragte := [ok, ok, ok, ok, { ok with hauptwohnsitzImBundesgebiet := false }] }
      = .beauftragteUngeeignet ∧
    entscheidung { antragJahr := 2027, wohnbevoelkerung := 9000, erklaerungen := erkl 9,
                   beauftragte := [ok, ok, ok, ok, { ok with hatUnterstuetzt := false }] }
      = .unterlagenFehlen := by
  decide

end AustrianLawLean.VoBG.Einleitung
