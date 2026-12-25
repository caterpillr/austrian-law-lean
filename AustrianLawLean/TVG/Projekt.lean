import AustrianLawLean.TVG.Genehmigung

/-!
# Tierversuchsgesetz 2012: Projektantrag und Genehmigung, Projektleitung, Änderung und Widerruf, Veröffentlichung (TVG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tierversuchsgesetz 2012, BGBl. I Nr. 114/2012 (Gesetzesnummer 20008142).
Dokumentnummern: § 26 `NOR40224548` (früher `NOR40145520`); § 27 `NOR40224549` (früher `NOR40145521`); § 28 `NOR40145522`;
§ 31 `NOR40224551` (früher `NOR40145525`); § 42 `NOR40145542`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 44 Abs 1). Frühere Fassungen, am 25. Dezember 2026 nachgelesen: § 26 wich im Wortlaut der Z 5 (Verweis auf
die Projektzusammenfassung) und in Abs 8 ab, die hier verwendeten Voraussetzungen sind gleich. § 27 verlangte bis 24. Juli 2020 „ausreichende“
statt „artspezifische“ Spezialkenntnisse; die Eingabe `spezialkenntnisse` meint die am Stichtag verlangten. § 28 ist gleich geblieben. § 31 Abs 1
in der heutigen Fassung (sechs Wochen, sechs Monate) gilt erst seit 1. Jänner 2021 (§ 44 Abs 5 Z 2); für Genehmigungen davor sagt
`zusammenfassungBehoerde` nichts (`none`). Die Aufbewahrung nach § 31 Abs 3 ist gleich geblieben.

## Modellierte Bestimmungen

* **§ 26 Abs 1:** „Projekte dürfen nicht ohne vorherige Genehmigung der zuständigen Behörde durchgeführt werden.“
* **§ 26 Abs 2 (Inhalt des Antrags, Z 1 bis 8)** und **§ 42 Abs 7:** „Ausgefüllte Kriterienkataloge sind sechs Monate ab der Veröffentlichung
  gemäß § 31 Abs. 4 Antragsvoraussetzung gemäß § 26 Abs. 2 Z 8.“
* **§ 26 Abs 7:** „Genehmigungen sind auf Antrag mittels Bescheid für einen Zeitraum von höchstens fünf Jahren zu erteilen, wenn 1. eine
  positive Projektbeurteilung vorliegt und 2. die Anforderungen dieses Bundesgesetzes sowie der auf Grund dieses Bundesgesetzes geltenden
  Verordnungen erfüllt sind.“
* **§ 26 Abs 9:** „Die zuständigen Behörden dürfen mehrere gleichartige vom gleichen Verwender durchgeführte Projekte genehmigen, wenn 1.
  solche Projekte zur Einhaltung regulatorischer Anforderungen durchgeführt werden oder 2. bei solchen Projekten Tiere zu Herstellungszwecken
  oder diagnostischen Zwecken nach bewährten Methoden verwendet werden.“
* **§ 27 Abs 1 und 2 (Projektleitung).**
* **§ 28 Abs 2:** „Die zuständige Behörde kann die Genehmigung widerrufen, wenn das
  Projekt nicht gemäß der Genehmigung durchgeführt wird und dem Mangel nicht innerhalb einer von der Behörde gesetzten Frist abgeholfen wird.“
* **§ 31 Abs 1 und 3:** Zusammenfassungen „innerhalb von sechs Wochen nach Genehmigung“, das Bundesministerium „spätestens sechs Monate
  nach Genehmigung“; Verwender: „mindestens drei Jahre nach Ablauf der Geltungsdauer der Genehmigung aufzubewahren“.

## Lesarten

* **Fünf Jahre (§ 26 Abs 7):** Ein Zeitraum ab `beginn`, der vor dem fünften Jahrestag endet, ist innerhalb der fünf Jahre; der Jahrestag
  selbst ist offen (ob der Zeitraum dann noch höchstens fünf Jahre misst, hängt an der Zählweise).
* **§ 27 Abs 1 Z 1:** „artspezifische Spezialkenntnisse sowie eine abgeschlossene Hochschulausbildung auf dem Gebiet der Veterinär-, der
  Humanmedizin, der Pharmazie oder der Biologie oder eine abgeschlossene Ausbildung auf einem der in der Verordnung … genannten … Gebiet“.
  Ob die Kenntnisse in Z 1 auch neben der Ausbildung nach der Verordnung verlangt sind, ist offen: Mit beiden Lesarten erfüllt
  (`ja`), nach nur einer `offen`. In Z 2 lit b ist das nicht so: „oder auf einem der in der Verordnung … genannten …“ setzt die
  Hochschulausbildung fort, die Spezialkenntnisse stehen davor und sind immer verlangt.
* **Fristende § 31 Abs 1:** Ob eine Behördenfrist an einem freien Tag rückt, ist offen (wie bei § 26 Abs 5 in `TVG/Genehmigung.lean`).
* **§ 28 Abs 2:** Liegt ein Grund nicht vor, sagt diese Bestimmung nichts über andere Widerrufsgründe.

## Rechtsprechung

* **VwGH Ra 2021/10/0095, 27. 10. 2023** (ECLI:AT:VWGH:2023:RA2021100095.L01): Anträge auf Genehmigung eines Projekts haben die
  Projektleitung zu enthalten (§ 26 Abs 2 Z 2), und Fragen zu deren Genehmigung können für die Genehmigungsfähigkeit eines Projektteils
  Bedeutung haben. Das Modell führt die Projektleitung deshalb als eigene Angabe (`antragVollstaendig`).

VwGH Ra 2020/10/0124 (ECLI:AT:VWGH:2022:RA2020100124.L02) nennt die §§ 26 bis 31 nur für die Übergangsfälle (`TVG/Uebergang.lean`).

## Befunde

* **Ohne Zusammenfassung oder Erklärung zu Ersatzmethoden ist der Antrag unvollständig (`antrag_braucht_alle`):** Außerhalb des § 26 Abs 3 gilt: Fehlt eine der Angaben
  Z 1 bis 7, ist der Antrag nicht vollständig; Z 8 zählt erst sechs Monate nach Veröffentlichung des Kriterienkatalogs.

## Nicht modelliert

* § 26 Abs 6 (Inhalt des Bescheids) und Abs 8 (Ausnahmen vom § 4 Z 8), § 27 Abs 3 (Pflichten der Projektleitung), § 28 Abs 1 (neuer Antrag bei nachteiligen Änderungen)
  und Abs 3 (Ausführung des Widerrufs), §§ 29 und 30 Abs 3 (Inhalt der
  Beurteilung; die Entscheidung zur rückblickenden Bewertung steht in `TVG/Genehmigung.lean`), § 31 Abs 1a, 2, 4 und 5.
-/

-- Modultabelle: §§ 26, 27, 28, 31, 42 Abs 7 TVG 2012 | `antrag_braucht_alle`, `genehmigung_nur_mit_positiver_beurteilung`

namespace AustrianLawLean.TVG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Angaben des § 26 Abs 2 Z 1 bis 8 (`true`: im Antrag enthalten). Die Einrichtungen (Z 3) sind „gegebenenfalls“ anzugeben: `true`
    heißt dort auch, dass es keine zu nennen gibt. -/
structure Projektantrag where
  verwender : Bool
  projektleitung : Bool
  einrichtungen : Bool
  projektvorschlag : Bool
  zusammenfassung : Bool
  unterlagen : Bool
  erklaerungErsatzmethoden : Bool
  kriterienkatalog : Bool

/-- § 42 Abs 7: ist der ausgefüllte Kriterienkatalog am Tag des Antrags Voraussetzung? `veroeffentlicht` ist der Tag der Veröffentlichung nach
    § 31 Abs 4 (nicht in diesem Modul bekannt, `none`). Vor Ablauf von sechs Monaten nein, danach ja, am Tag des Ablaufs offen. -/
def katalogPflicht (veroeffentlicht : Option Datum) (antragstag : Datum) : Wertung :=
  match veroeffentlicht with
  | none => .offen
  | some v =>
    if Datum.lt antragstag (v.plusMonate 6) then .nein
    else if antragstag == v.plusMonate 6 then .offen
    else .ja

/-- § 26 Abs 2 und 3: ist der Antrag vollständig? Z 1 bis 7 immer; Z 8 nach `katalogPflicht`. Liegt der vereinfachte Fall des Abs 3 vor
    oder ist er offen (`vereinfachtAbs3`), bestimmt die Verordnung den Umfang: Ein Antrag mit allen Angaben genügt, ein kürzerer bleibt
    `offen`. -/
def antragVollstaendig (a : Projektantrag) (katalog vereinfacht : Wertung) : Wertung :=
  let voll := und (ofBool (a.verwender && a.projektleitung && a.einrichtungen && a.projektvorschlag && a.zusammenfassung && a.unterlagen
      && a.erklaerungErsatzmethoden))
    (oder (nicht katalog) (ofBool a.kriterienkatalog))
  if voll == .ja || vereinfacht == .nein then voll else .offen

/-- § 26 Abs 7: ist die Genehmigung zu erteilen? Positive Projektbeurteilung und erfüllte Anforderungen. -/
def genehmigungZuErteilen (beurteilungPositiv anforderungenErfuellt : Wertung) : Wertung :=
  und beurteilungPositiv anforderungenErfuellt

/-- § 26 Abs 7: hält eine Genehmigung von `beginn` bis `ende` die Höchstdauer von fünf Jahren ein? -/
def dauerHoechstensFuenfJahre (beginn ende : Datum) : Wertung :=
  if Datum.lt ende (beginn.plusJahre 5) then .ja
  else if ende == beginn.plusJahre 5 then .offen
  else .nein

/-- § 26 Abs 1 und 7: deckt eine Genehmigung den Versuch am `stichtag`? Sie muss vorher erteilt, darf nicht widerrufen und nicht abgelaufen
    sein (höchstens fünf Jahre). Bis 31. Dezember 2017 können Übergangsfälle ohne neue Genehmigung zulässig sein (§ 42): dort `offen`. -/
def genehmigungDeckt (genehmigtAm : Option Datum) (ende stichtag : Datum) (widerrufen : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then .offen
  else
    let ohne : Wertung := if Datum.le stichtag ⟨2017, 12, 31⟩ then .offen else .nein
    match genehmigtAm with
    | none => ohne
    | some g =>
      if Datum.lt stichtag g then ohne
      else if widerrufen || Datum.lt ende stichtag then .nein
      else dauerHoechstensFuenfJahre g stichtag

/-- § 26 Abs 9: dürfen mehrere gleichartige Projekte desselben Verwenders in einer Genehmigung zusammengefasst werden? -/
def sammelgenehmigungErlaubt (gleichartig gleicherVerwender regulatorisch herstellungOderDiagnostikBewaehrt : Bool) : Bool :=
  gleichartig && gleicherVerwender && (regulatorisch || herstellungOderDiagnostikBewaehrt)

/-- Die Ausbildung der Projektleitung (§ 27 Abs 1). -/
inductive Ausbildung where
  | studiumMedizinPharmazieBiologie
  | studiumNaturwissenschaftBoku
  /-- Z 1: Ausbildung auf einem in der Verordnung genannten oder gleichwertigen Gebiet. -/
  | ausbildungNachVerordnung
  /-- Z 2 lit b: Ausbildung auf einem solchen Gebiet einer sonstigen naturwissenschaftlichen oder BOKU-Studienrichtung. -/
  | naturwissenschaftNachVerordnung
  | keine
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Z 1 und 2: sind die Voraussetzungen erfüllt? `operativ` heißt Tierversuch mit operativen Eingriffen an Wirbeltieren. Für die
    Ausbildung nach der Verordnung nach Z 1 ist offen, ob die Spezialkenntnisse daneben verlangt sind; nach Z 2 lit b
    (`naturwissenschaftNachVerordnung`) sind sie verlangt. -/
def projektleitungQualifiziert (operativ : Bool) (spezialkenntnisse : Bool) (a : Ausbildung) : Wertung :=
  match a with
  | .studiumMedizinPharmazieBiologie => ofBool spezialkenntnisse
  | .studiumNaturwissenschaftBoku => ofBool (!operativ && spezialkenntnisse)
  | .ausbildungNachVerordnung => if spezialkenntnisse then .ja else .offen
  | .naturwissenschaftNachVerordnung => if operativ then .nein else ofBool spezialkenntnisse
  | .keine => .nein

/-- § 27 Abs 1 am Stichtag: vor dem 1. Jänner 2013 galt das Gesetz 1989 (`none`). Bis 24. Juli 2020 verlangte der Text „ausreichende“ statt
    „artspezifische“ Spezialkenntnisse; `spezialkenntnisse` meint die am Stichtag verlangten. -/
def projektleitungQualifiziertAm (stichtag : Datum) (operativ spezialkenntnisse : Bool) (a : Ausbildung) : Option Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then none else some (projektleitungQualifiziert operativ spezialkenntnisse a)

/-- § 27 Abs 2: die Behörde darf für Versuche ohne operative Eingriffe auf Antrag von der abgeschlossenen Ausbildung absehen, wenn
    ausreichende Spezialkenntnisse vorliegen (`darf`, keine Pflicht). Bei operativen Eingriffen gar nicht. -/
def ausnahmeVonAusbildungMoeglich (operativ aufAntrag ausreichendeKenntnisse : Bool) : Bool :=
  !operativ && aufAntrag && ausreichendeKenntnisse

/-- Ausgang des § 28 Abs 2: die Behörde darf widerrufen, oder die Bestimmung sagt dazu nichts. -/
inductive Widerruf where
  | darfWiderrufen
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- § 28 Abs 2: Widerruf, wenn das Projekt nicht gemäß der Genehmigung durchgeführt wird und dem Mangel nicht innerhalb der von der Behörde
    gesetzten Frist abgeholfen wird (ohne gesetzte und abgelaufene Frist nicht). -/
def widerrufBefugnis (abweichend fristGesetztUndAbgelaufen abgeholfen : Bool) : Widerruf :=
  if abweichend && fristGesetztUndAbgelaufen && !abgeholfen then .darfWiderrufen else .hierNichtGeregelt

/-- § 31 Abs 1 Satz 1: hat die Behörde die Zusammenfassung rechtzeitig übermittelt (sechs Wochen nach Genehmigung)? Für Genehmigungen vor dem
    1. Jänner 2021 gilt die Frist nicht (`none`). -/
def zusammenfassungBehoerde (genehmigung uebermittlung : Datum) : Option Wertung :=
  if Datum.lt genehmigung ⟨2021, 1, 1⟩ then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (genehmigung.plusTage 42) uebermittlung)

/-- § 31 Abs 1 Satz 2: hat das Bundesministerium rechtzeitig an die Kommission übermittelt (sechs Monate nach Genehmigung)? Vor dem
    1. Jänner 2021 `none`. -/
def zusammenfassungMinisterium (genehmigung uebermittlung : Datum) : Option Wertung :=
  if Datum.lt genehmigung ⟨2021, 1, 1⟩ then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (genehmigung.plusMonate 6) uebermittlung)

/-- § 31 Abs 3: dürfen die Unterlagen eines Projekts am `tag` vernichtet werden? Frühestens nach drei Jahren ab Ablauf der Geltungsdauer
    (`ablauf`), bei rückblickend zu bewertenden Projekten nicht vor Abschluss der Bewertung. Am dritten Jahrestag selbst ist es offen. -/
def projektunterlagenVernichtbar (ablauf tag : Datum) (rueckblickendBewertet bewertungAbgeschlossen : Bool) : Wertung :=
  if rueckblickendBewertet && !bewertungAbgeschlossen then .nein
  else if Datum.lt tag (ablauf.plusJahre 3) then .nein
  else if tag == ablauf.plusJahre 3 then .offen
  else .ja

/-! ## Sätze -/

/-- Im normalen Fall (kein Abs 3) ist der Antrag unvollständig, sobald irgendeine der Angaben Z 1 bis 7 fehlt, wie immer es um den
    Kriterienkatalog steht. -/
theorem antrag_braucht_alle (a : Projektantrag) (k : Wertung)
    (h : a.verwender = false ∨ a.projektleitung = false ∨ a.einrichtungen = false ∨ a.projektvorschlag = false ∨
      a.zusammenfassung = false ∨ a.unterlagen = false ∨ a.erklaerungErsatzmethoden = false) :
    antragVollstaendig a k .nein = .nein := by
  unfold antragVollstaendig
  have : (a.verwender && a.projektleitung && a.einrichtungen && a.projektvorschlag && a.zusammenfassung && a.unterlagen
      && a.erklaerungErsatzmethoden) = false := by
    rcases h with h | h | h | h | h | h | h <;> simp [h]
  rw [this]
  cases (oder (nicht k) (ofBool a.kriterienkatalog)) <;> rfl

/-- Ohne positive Beurteilung wird keine Genehmigung erteilt. -/
theorem genehmigung_nur_mit_positiver_beurteilung (a : Wertung) : genehmigungZuErteilen .nein a = .nein := by
  cases a <;> rfl

/-! ## Beispiele -/

/-- Ein Antrag mit allen Angaben außer dem Kriterienkatalog. -/
def musterAntrag : Projektantrag := ⟨true, true, true, true, true, true, true, false⟩

example : antragVollstaendig musterAntrag .nein .nein = .ja := by decide
example : antragVollstaendig musterAntrag .ja .nein = .nein := by decide
example : antragVollstaendig musterAntrag .offen .nein = .offen := by decide
example : antragVollstaendig { musterAntrag with kriterienkatalog := true } .ja .nein = .ja := by decide
example : antragVollstaendig { musterAntrag with zusammenfassung := false } .nein .nein = .nein :=
  antrag_braucht_alle _ _ (by decide)
example : antragVollstaendig { musterAntrag with zusammenfassung := false } .nein .ja = .offen := by decide
example : katalogPflicht none ⟨2026, 1, 1⟩ = .offen := by decide
-- Veröffentlichung 1. Juli 2015: am 31. Dezember 2015 noch nicht, am 1. Jänner 2016 offen, am 2. Jänner 2016 Pflicht
example : katalogPflicht (some ⟨2015, 7, 1⟩) ⟨2015, 12, 31⟩ = .nein := by decide +kernel
example : katalogPflicht (some ⟨2015, 7, 1⟩) ⟨2016, 1, 1⟩ = .offen := by decide +kernel
example : katalogPflicht (some ⟨2015, 7, 1⟩) ⟨2016, 1, 2⟩ = .ja := by decide +kernel
example : genehmigungZuErteilen .ja .ja = .ja := by decide
example : genehmigungZuErteilen .offen .nein = .nein := by decide
example : genehmigungZuErteilen .nein .ja = .nein := genehmigung_nur_mit_positiver_beurteilung _
example : dauerHoechstensFuenfJahre ⟨2021, 3, 1⟩ ⟨2026, 2, 28⟩ = .ja := by decide +kernel
example : dauerHoechstensFuenfJahre ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen := by decide +kernel
example : dauerHoechstensFuenfJahre ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = .nein := by decide +kernel
example : genehmigungDeckt none ⟨2030, 1, 1⟩ ⟨2026, 1, 1⟩ false = .nein := by decide
example : genehmigungDeckt none ⟨2030, 1, 1⟩ ⟨2015, 1, 1⟩ false = .offen := by decide
example : genehmigungDeckt (some ⟨2026, 1, 1⟩) ⟨2028, 1, 1⟩ ⟨2026, 1, 1⟩ false = .ja := by decide +kernel
example : genehmigungDeckt (some ⟨2026, 1, 2⟩) ⟨2028, 1, 1⟩ ⟨2026, 1, 1⟩ false = .nein := by decide +kernel
example : genehmigungDeckt (some ⟨2026, 1, 1⟩) ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ true = .nein := by decide +kernel
example : genehmigungDeckt (some ⟨2026, 1, 1⟩) ⟨2028, 1, 1⟩ ⟨2028, 1, 2⟩ false = .nein := by decide +kernel
example : genehmigungDeckt (some ⟨2015, 3, 1⟩) ⟨2040, 1, 1⟩ ⟨2026, 3, 1⟩ false = .nein := by decide +kernel
example : sammelgenehmigungErlaubt true true false true = true := by decide
example : sammelgenehmigungErlaubt true false true true = false := by decide
example : sammelgenehmigungErlaubt true true false false = false := by decide
example : projektleitungQualifiziert true true .studiumMedizinPharmazieBiologie = .ja := by decide
example : projektleitungQualifiziert true true .studiumNaturwissenschaftBoku = .nein := by decide
example : projektleitungQualifiziert false true .studiumNaturwissenschaftBoku = .ja := by decide
example : projektleitungQualifiziert true false .ausbildungNachVerordnung = .offen := by decide
example : projektleitungQualifiziert true true .ausbildungNachVerordnung = .ja := by decide
example : projektleitungQualifiziert false true .keine = .nein := by decide
example : projektleitungQualifiziertAm ⟨2012, 12, 31⟩ true true .keine = none := by decide
example : projektleitungQualifiziertAm ⟨2013, 1, 1⟩ false true .studiumNaturwissenschaftBoku = some .ja := by decide
example : ausnahmeVonAusbildungMoeglich false true true = true ∧ ausnahmeVonAusbildungMoeglich true true true = false := by decide
example : widerrufBefugnis true true false = .darfWiderrufen := by decide
example : widerrufBefugnis true true true = .hierNichtGeregelt := by decide
example : widerrufBefugnis true false false = .hierNichtGeregelt := by decide
example : projektleitungQualifiziert true true .naturwissenschaftNachVerordnung = .nein := by decide
example : projektleitungQualifiziert false false .naturwissenschaftNachVerordnung = .nein := by decide
example : projektleitungQualifiziert false true .naturwissenschaftNachVerordnung = .ja := by decide
example : projektleitungQualifiziert false false .ausbildungNachVerordnung = .offen := by decide
-- § 31: Genehmigung am 4. Mai 2026, sechs Wochen enden am Montag, 15. Juni; sechs Monate am 4. November
example : zusammenfassungBehoerde ⟨2026, 5, 4⟩ ⟨2026, 6, 15⟩ = some .ja := by decide +kernel
example : zusammenfassungBehoerde ⟨2026, 5, 4⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel
example : zusammenfassungBehoerde ⟨2020, 12, 31⟩ ⟨2021, 1, 1⟩ = none := by decide
example : zusammenfassungMinisterium ⟨2026, 5, 4⟩ ⟨2026, 11, 4⟩ = some .ja := by decide +kernel
example : zusammenfassungMinisterium ⟨2026, 5, 4⟩ ⟨2026, 11, 5⟩ = some .nein := by decide +kernel
example : zusammenfassungMinisterium ⟨2020, 6, 1⟩ ⟨2020, 7, 1⟩ = none := by decide
example : projektunterlagenVernichtbar ⟨2023, 3, 1⟩ ⟨2026, 2, 28⟩ false false = .nein := by decide +kernel
example : projektunterlagenVernichtbar ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ false false = .offen := by decide +kernel
example : projektunterlagenVernichtbar ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ false false = .ja := by decide +kernel
example : projektunterlagenVernichtbar ⟨2023, 3, 1⟩ ⟨2030, 1, 1⟩ true false = .nein := by decide

end AustrianLawLean.TVG
