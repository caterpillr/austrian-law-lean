import AustrianLawLean.FinStrG.Geltung

/-!
# Datenschutz im Finanzstrafverfahren (§§ 57a bis 57e FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 57a `NOR40271136`, § 57b `NOR40202648`, § 57c `NOR40202649`, § 57d `NOR40202650`, § 57e `NOR40218701`.

* **§ 57a Abs 3:** Daten dürfen zu einem anderen als dem Erhebungszweck nur verarbeitet werden, „wenn dies für die in Abs. 2 genannten Zwecke, insbesondere auch für Zwecke der Abgabenerhebung, der Betrugsbekämpfung oder der Aufsicht oder für statistische Zwecke oder das Risikomanagement“ oder (seit 1. September 2025) für Schulungen nach § 48c Abs 3 BAO oder eine Pflicht zur Information nach dem IFG „erforderlich ist“.
* **§ 57a Abs 5:** Besondere Kategorien personenbezogener Daten dürfen verarbeitet werden, soweit dies „für finanzstrafrechtliche Zwecke unbedingt erforderlich ist“.
* **§ 57a Abs 6:** Verarbeitungen der Spruchsenate, ihrer Vorsitzenden und des Bundesfinanzgerichts im Rahmen der richterlichen Tätigkeit „unterliegen nicht der Aufsicht der Datenschutzbehörde“.
* **§ 57c Abs 2:** „Mit Ausnahme des Inhalts von Beweismitteln“ sind unrichtige Daten „von Amts wegen oder auf Antrag der betroffenen Person unverzüglich richtig zu stellen oder zu vervollständigen“.
* **§ 57d Abs 1:** Nach zehn Jahren ist zu prüfen, ob die Aufbewahrung „weiterhin erforderlich ist“; wenn ja, sind die Daten „nach Wegfall des Aufbewahrungsgrundes, längstens jedoch nach Ablauf von sechzig Jahren ab Erfassung zu löschen“.
* **§ 57d Abs 2:** Protokolldaten sind „drei Jahre lang aufzubewahren“.
* **§ 57e Abs 1:** Wer behauptet, durch ein Mitglied des Spruchsenates „in Ausübung dessen richterlicher Tätigkeit“ verletzt zu sein, kann „die Feststellung dieser Verletzung durch das Bundesfinanzgericht begehren“.

Früher: § 57a `NOR40202647` (25. Mai 2018 bis 31. August 2025).

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 57a (VwGH 0). Das Bundesfinanzgericht ist nicht durchsucht.

## Befunde

* **Zwei Wege für eine Beschwerde** (`beschwerdestelle_beispiele`): gegen die Behörde zur Datenschutzbehörde, gegen richterliche Handlungen des Spruchsenates zum Bundesfinanzgericht.
* **Ein Beweismittel wird nicht berichtigt** (`finstrg_berichtigung_beispiele`), auch wenn etwas Falsches darin steht.

## Nicht modelliert

* Inhalt der Information (§ 57b), Auskunft (§ 79), Verfahren der Beschwerde (§ 57e Abs 2), die Verweise auf das DSG und die BAO.
* Was geschieht, wenn eine Löschung nicht möglich ist (ergänzender Vermerk, § 57d Abs 1 letzter Satz).
* Ein nicht genannter Zweck ist `offen`: Die Aufzählung in § 57a Abs 3 ist nur beispielhaft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57a bis 57e FinStrG (Zweck, Berichtigung, Löschung, Beschwerde) | `weiterverarbeitung_beispiele`, `beschwerdestelle_beispiele`, `finstrg_berichtigung_beispiele`, `zu_loeschen_beispiele`

namespace AustrianLawLean.FinStrG.Datenschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusJahre)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Wozu dürfen Daten verarbeitet werden? (§ 57a Abs 2, 3 und 5) -/

/-- Zwecke, die § 57a nennt. -/
inductive Zweck where
  /-- Finanzstrafrechtspflege oder sonst Erfüllung der Aufgaben der Behörde (Abs 2). -/
  | finanzstrafrechtspflege
  /-- Abgabenerhebung, Betrugsbekämpfung oder Aufsicht (Abs 3). -/
  | abgabenerhebung
  /-- Statistik oder Risikomanagement (Abs 3). -/
  | statistikRisiko
  /-- Ausbildung und Schulung nach § 48c Abs 3 BAO (Abs 3, seit 1. September 2025). -/
  | schulung
  /-- Gesetzliche Pflicht zur Information nach dem Informationsfreiheitsgesetz (Abs 3, seit 1. September 2025). -/
  | informationsfreiheit
  /-- Ein Zweck, den das Gesetz nicht nennt. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 57a Abs 3 (seit 25. Mai 2018): Nennt das Gesetz den neuen Zweck, zu dem schon erhobene Daten verwendet werden sollen? -/
def zweckGenannt (tag : Datum) : Zweck → Bool
  | .finanzstrafrechtspflege | .abgabenerhebung | .statistikRisiko => true
  | .schulung | .informationsfreiheit => seit .geheimhaltung2025 tag
  | .anderer => false

/-- § 57a Abs 3: Dürfen Daten zu einem anderen als dem Erhebungszweck verarbeitet werden? `none` vor dem 25. Mai 2018. Die Aufzählung in Abs 3 ist eine beispielhafte („insbesondere“) zu den Zwecken des Abs 2; bei einem nicht genannten Zweck ist deshalb offen, ob er zu den
    „Aufgaben“ der Behörde gehört. -/
def weiterverarbeitung (tag : Datum) (z : Zweck) (erforderlich : Wertung) : Option Wertung :=
  if !seit .datenschutz2018 tag then none else some (if zweckGenannt tag z then erforderlich else Wertung.und erforderlich .offen)

/-- Beispiele und Grenztage zur Weiterverarbeitung. -/
theorem weiterverarbeitung_beispiele :
    weiterverarbeitung ⟨2026, 3, 2⟩ .abgabenerhebung .ja = some .ja ∧ weiterverarbeitung ⟨2026, 3, 2⟩ .finanzstrafrechtspflege .ja = some .ja ∧ weiterverarbeitung ⟨2026, 3, 2⟩ .statistikRisiko .nein = some .nein ∧
    weiterverarbeitung ⟨2026, 3, 2⟩ .anderer .ja = some .offen ∧ weiterverarbeitung ⟨2026, 3, 2⟩ .anderer .nein = some .nein ∧ weiterverarbeitung ⟨2025, 8, 31⟩ .schulung .ja = some .offen ∧ weiterverarbeitung ⟨2025, 9, 1⟩ .schulung .ja = some .ja ∧
    weiterverarbeitung ⟨2025, 9, 1⟩ .informationsfreiheit .ja = some .ja ∧ weiterverarbeitung ⟨2018, 5, 24⟩ .abgabenerhebung .ja = none ∧ weiterverarbeitung ⟨2018, 5, 25⟩ .abgabenerhebung .ja = some .ja := by
  decide +kernel

/-- § 57a Abs 2 und 5: Welches Maß gilt? Gewöhnliche Daten: „erforderlich“; besondere Kategorien (§ 39 DSG): „unbedingt erforderlich“. `none` vor dem 25. Mai 2018. -/
def verarbeitungZulaessig (tag : Datum) (besondereKategorie : Bool) (erforderlich unbedingtErforderlich : Wertung) : Option Wertung :=
  if !seit .datenschutz2018 tag then none else some (if besondereKategorie then unbedingtErforderlich else erforderlich)

/-- Beispiele: Gesundheitsdaten, die nur nützlich sind, dürfen nicht verarbeitet werden. -/
theorem finstrg_verarbeitung_beispiele :
    verarbeitungZulaessig ⟨2026, 3, 2⟩ true .ja .nein = some .nein ∧ verarbeitungZulaessig ⟨2026, 3, 2⟩ false .ja .nein = some .ja ∧ verarbeitungZulaessig ⟨2026, 3, 2⟩ true .ja .ja = some .ja ∧
    verarbeitungZulaessig ⟨2018, 5, 24⟩ true .ja .ja = none ∧ verarbeitungZulaessig ⟨2018, 5, 25⟩ true .ja .ja = some .ja := by
  decide +kernel

/-! ## Wohin mit der Beschwerde? (§§ 57a Abs 6, 57e) -/

/-- Wer die Daten verarbeitet hat. -/
inductive Verarbeiter where
  /-- Finanzstrafbehörde oder Bundesminister für Finanzen. -/
  | behoerde
  /-- Mitglied eines Spruchsenates in Ausübung seiner richterlichen Tätigkeit. -/
  | spruchsenatRichterlich
  /-- Bundesfinanzgericht im Rahmen der richterlichen Tätigkeit. -/
  | bundesfinanzgericht
  deriving DecidableEq, Repr

/-- Zuständige Stelle. -/
inductive Stelle where
  | datenschutzbehoerde
  | bundesfinanzgericht
  /-- Das FinStrG nennt keine Stelle (das BFGG ist hier nicht geprüft). -/
  | nichtImFinStrG
  deriving DecidableEq, Repr

/-- § 57a Abs 6 Satz 2, § 57e Abs 1 (seit 23. Oktober 2019): Wo kann eine Verletzung im Recht auf Datenschutz geltend gemacht werden? `none` davor. -/
def beschwerdestelle (tag : Datum) (v : Verarbeiter) : Option Stelle :=
  if !seit .datenschutzbeschwerde2019 tag then none
  else some (match v with
    | .behoerde => .datenschutzbehoerde
    | .spruchsenatRichterlich => .bundesfinanzgericht
    | .bundesfinanzgericht => .nichtImFinStrG)

/-- Beispiele und Grenztag zur Beschwerdestelle. -/
theorem beschwerdestelle_beispiele :
    beschwerdestelle ⟨2026, 3, 2⟩ .behoerde = some .datenschutzbehoerde ∧ beschwerdestelle ⟨2026, 3, 2⟩ .spruchsenatRichterlich = some .bundesfinanzgericht ∧ beschwerdestelle ⟨2026, 3, 2⟩ .bundesfinanzgericht = some .nichtImFinStrG ∧
    beschwerdestelle ⟨2019, 10, 22⟩ .spruchsenatRichterlich = none ∧ beschwerdestelle ⟨2019, 10, 23⟩ .spruchsenatRichterlich = some .bundesfinanzgericht := by
  decide +kernel

/-! ## Berichtigung (§ 57c) -/

/-- Wo das unrichtige Datum steht. -/
inductive Fundort where
  /-- In einer behördlichen Erledigung oder Niederschrift (Abs 1). -/
  | erledigungOderNiederschrift
  /-- Inhalt eines Beweismittels (Abs 2). -/
  | beweismittel
  /-- Sonst im Akt oder in einer Datenbank. -/
  | sonst
  deriving DecidableEq, Repr

/-- Was mit dem unrichtigen Datum geschieht. -/
inductive Berichtigung where
  /-- Unverzüglich richtigstellen oder vervollständigen. -/
  | richtigstellen
  /-- Ergänzender Vermerk, weil die Änderung mit dem Dokumentationszweck unvereinbar ist. -/
  | ergaenzenderVermerk
  /-- Nur vermerken, dass die Berichtigung nicht möglich ist. -/
  | unmoeglichVermerken
  /-- Nur nach besonderen Bestimmungen des FinStrG (Rechtsmittel, Einwendungen). -/
  | nurNachSonderbestimmung
  /-- Kein Anspruch nach § 57c. -/
  | keine
  deriving DecidableEq, Repr

/-- § 57c (seit 25. Mai 2018): Folge bei unrichtigen oder unvollständigen personenbezogenen Daten. `none` davor. -/
def berichtigung (tag : Datum) (o : Fundort) (moeglich mitDokumentationszweckVereinbar : Bool) : Option Berichtigung :=
  if !seit .datenschutz2018 tag then none else some <| match o with
  | .erledigungOderNiederschrift => .nurNachSonderbestimmung
  | .beweismittel => .keine
  | .sonst => if !moeglich then .unmoeglichVermerken else if mitDokumentationszweckVereinbar then .richtigstellen else .ergaenzenderVermerk

/-- Beispiele zur Berichtigung. -/
theorem finstrg_berichtigung_beispiele :
    let b := berichtigung ⟨2026, 3, 2⟩
    b .sonst true true = some .richtigstellen ∧ b .sonst true false = some .ergaenzenderVermerk ∧ b .sonst false true = some .unmoeglichVermerken ∧ b .sonst false false = some .unmoeglichVermerken ∧
    b .beweismittel true true = some .keine ∧ b .erledigungOderNiederschrift true true = some .nurNachSonderbestimmung ∧ berichtigung ⟨2018, 5, 24⟩ .sonst true true = none ∧ berichtigung ⟨2018, 5, 25⟩ .sonst true true = some .richtigstellen := by
  decide +kernel

/-! ## Aufbewahren und löschen (§ 57d) -/

/-- § 57d Abs 1 Satz 1: Tag, an dem zu prüfen ist, ob die Daten noch gebraucht werden: zehn Jahre nach dem Absehen von der Einleitung, der rechtskräftigen Einstellung oder der Tilgung (`ereignis`). -/
def pruefungAm (ereignis : Datum) : Datum := plusJahre ereignis 10

/-- § 57d Abs 1 Satz 2: spätester Tag der Aufbewahrung: sechzig Jahre ab Erfassung. -/
def spaetestensGeloescht (erfasst : Datum) : Datum := plusJahre erfasst 60

/-- § 57d Abs 1: Verlangt diese Bestimmung am Tag `tag`, die Daten zu löschen? Vor der Prüfung nein (andere Gründe zu löschen, etwa nach § 57d Abs 1 „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist“, sind nicht geprüft); danach, sobald sie nicht mehr erforderlich sind, und nach sechzig Jahren jedenfalls. Enden die sechzig Jahre schon vor der Prüfung, ist das Ergebnis `offen`: Die Höchstdauer steht im Satz über Daten, die nach der Prüfung weiter gebraucht werden. `none` vor dem 25. Mai 2018. -/
def loeschpflichtNach57d (tag erfasst ereignis : Datum) (weiterErforderlich : Wertung) : Option Wertung :=
  if !seit .datenschutz2018 tag then none
  else some (if Datum.lt tag (pruefungAm ereignis) then (if Datum.lt (spaetestensGeloescht erfasst) tag then .offen else .nein) else if Datum.lt (spaetestensGeloescht erfasst) tag then .ja else Wertung.nicht weiterErforderlich)

/-- Beispiele zur Löschung: Einstellung am 2. März 2026, Prüfung am 2. März 2036; erfasst am 3. Juni 2024, spätestens bis 3. Juni 2084. -/
theorem zu_loeschen_beispiele :
    pruefungAm ⟨2026, 3, 2⟩ = ⟨2036, 3, 2⟩ ∧ spaetestensGeloescht ⟨2024, 6, 3⟩ = ⟨2084, 6, 3⟩ ∧ loeschpflichtNach57d ⟨2036, 3, 1⟩ ⟨2024, 6, 3⟩ ⟨2026, 3, 2⟩ .nein = some .nein ∧ loeschpflichtNach57d ⟨2036, 3, 2⟩ ⟨2024, 6, 3⟩ ⟨2026, 3, 2⟩ .nein = some .ja ∧
    loeschpflichtNach57d ⟨2036, 3, 2⟩ ⟨2024, 6, 3⟩ ⟨2026, 3, 2⟩ .ja = some .nein ∧ loeschpflichtNach57d ⟨2084, 6, 3⟩ ⟨2024, 6, 3⟩ ⟨2026, 3, 2⟩ .ja = some .nein ∧ loeschpflichtNach57d ⟨2084, 6, 4⟩ ⟨2024, 6, 3⟩ ⟨2026, 3, 2⟩ .ja = some .ja ∧
    loeschpflichtNach57d ⟨2018, 5, 24⟩ ⟨2004, 6, 3⟩ ⟨2005, 3, 2⟩ .nein = none ∧ loeschpflichtNach57d ⟨2018, 5, 25⟩ ⟨2004, 6, 3⟩ ⟨2005, 3, 2⟩ .nein = some .ja ∧ loeschpflichtNach57d ⟨2085, 3, 2⟩ ⟨2024, 6, 3⟩ ⟨2080, 3, 2⟩ .ja = some .offen ∧ loeschpflichtNach57d ⟨2084, 6, 3⟩ ⟨2024, 6, 3⟩ ⟨2080, 3, 2⟩ .ja = some .nein := by
  decide +kernel

/-- § 57d Abs 2: Protokolldaten (§ 50 DSG) sind drei Jahre aufzubewahren, soweit nicht der Datenbestand zulässigerweise früher gelöscht oder länger aufbewahrt wird. -/
def protokollBis (protokolliert : Datum) : Datum := plusJahre protokolliert 3

/-- Zahl zu den Protokolldaten. -/
theorem protokoll_beispiel : protokollBis ⟨2026, 3, 2⟩ = ⟨2029, 3, 2⟩ := by
  decide +kernel

end AustrianLawLean.FinStrG.Datenschutz
