import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130
import AustrianLawLean.GewO.Vermoegensberatung136

/-!
# Gewerbeordnung: Wertpapiervermittler (§§ 136b bis 136d GewO 1994)

Wer Wertpapiere nur vermitteln darf, wann er das beginnen darf, wie oft er sich schulen muss und was passiert, wenn er nicht offenlegt, für wen er arbeitet.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 136b (`NOR40195238`) und § 136d (`NOR40195239`) seit 3. Jänner 2018, § 136c (`NOR40168096`) seit 27. März 2015. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 136b GewO 1994:**
  * § 136b Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Wertpapiervermittler bedarf es für die Ausübung der im § 1 Z 45 WAG 2018 genannten Tätigkeiten.“
  * § 136b Abs 1 Satz 2: „Tätigkeiten als gebundener Vermittler gemäß § 1 Z 44 WAG 2018 dürfen nicht ausgeübt werden.“
  * § 136b Abs 2 Satz 1: „Bei der Anmeldung des Gewerbes des Wertpapiervermittlers ist zusätzlich zu den Belegen gemäß § 339 Abs. 3 der Nachweis des Bestehens eines Vertretungsverhältnisses anzuschließen.“
  * § 136b Abs 2 Satz 2: „Mit der Gewerbeausübung darf der Anmelder erst ab dem Zeitpunkt der Eintragung in das GISA beginnen.“
  * § 136b Abs 3 Satz 1: „Der Gewerbetreibende hat der Gewerbebehörde unverzüglich die Endigung des letzten Vertretungsverhältnisses mitzuteilen.“
  * § 136b Abs 3 Satz 2: „Nach Bekanntwerden des Wegfalls des letzten Vertretungsverhältnisses hat die Behörde unverzüglich ein Entziehungsverfahren einzuleiten und, wenn ein Vertretungsverhältnis nicht unverzüglich nachgewiesen wird, die Gewerbeberechtigung längstens binnen zweier Monate zu entziehen.“
  * § 136b Abs 3 Satz 3: „§ 361 Abs. 2 erster Satz ist in diesem Fall nicht anzuwenden.“
  * § 136b Abs 3 Satz 4: „Beschwerden gegen Entziehungsbescheide kommt keine aufschiebende Wirkung zu.“
  * § 136b Abs 3 Satz 5: „Die Einleitung des Entziehungsverfahrens ist im GISA zu vermerken.“
* **§ 136c GewO 1994:**
  * § 136c Satz 1: „Wertpapiervermittler müssen sich ab der Eintragung in das GISA regelmäßig, spätestens jeweils innerhalb von drei Jahren, einer Schulung unterziehen.“
  * § 136c Satz 2: „Der Nachweis über die Teilnahme an der Schulung ist am Standort des Gewerbes zumindest fünf Jahre zur jederzeitigen Einsichtnahme durch die Behörde bereitzuhalten.“
  * § 136c Satz 3: „Auch ein bloß einmaliger Verstoß gegen die Verpflichtung, sich einer Schulung zu unterziehen, kann bewirken, dass der Gewerbetreibende die erforderliche Zuverlässigkeit gem. § 87 Abs. 1 Z 3 GewO 1994 nicht mehr besitzt.“
  * § 136c Satz 4: „Als Schulungen im genannten Sinn gelten mindestens vierzig Stunden an einschlägigen Lehrgängen bei einer unabhängigen Ausbildungsinstitution.“
  * § 136c Satz 5: „Die zuständige Fachorganisation der Wirtschaftskammer Österreich hat einen Lehrplan für den Schulungsinhalt zu erarbeiten, welcher einer Bestätigung des Bundesministers für Wirtschaft, Familie und Jugend bedarf.“
  * § 136c Satz 6: „Der FMA ist vom Bundesminister für Wirtschaft, Familie und Jugend vor Erteilung der Bestätigung Gelegenheit zur Stellungnahme in angemessener Frist zu geben.“
* **§ 136d GewO 1994:**
  * § 136d Satz 1: „Wertpapiervermittler dürfen für nicht mehr als drei Unternehmen die in § 1 Z 45 WAG 2018 genannten Tätigkeiten erbringen.“
  * § 136d Satz 2: „Der Wertpapiervermittler hat dem Vertragspartner (Wertpapierkunden) bei jeder Geschäftsaufnahme den jeweiligen Geschäftsherrn eindeutig offen zu legen und auf die Eintragung im Register bei der FMA hinzuweisen.“
  * § 136d Satz 3: „Erfolgt durch den Wertpapiervermittler keine eindeutige Offenlegung des vertragsgegenständlichen Geschäftsherrn, so haften alle gemäß § 37 Abs. 7 WAG 2018 eingetragenen Geschäftsherren solidarisch.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 136b bis 136d ist keine Rechtsprechung abgefragt.

## Befunde

* **Ein Wertpapiervermittler muss sich mindestens alle drei Jahre 40 Stunden schulen (`schulung_136c`).** Wer das versäumt, kann die Zuverlässigkeit verlieren; das Gesetz sagt ‚kann‘, deshalb bleibt es `offen`.

## Annahmen

* Beginn, Entzug und Unternehmensgrenze sind gleich gebaut wie bei den Vermögensberatern (`drei_wie_bei_136a`).

## Nicht modelliert

* @nicht-modelliert 10007517/p136c/t1/satz5: Lehrplanvorgabe.
* @nicht-modelliert 10007517/p136c/t1/satz6: Ministeraufgabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136b, 136c und 136d GewO | `wertpapiervermittler_taetigkeit`, `entzug_wie_vermoegensberater`, `schulung_136c`, `drei_wie_bei_136a`, `haftung_136d`, `grenztage_wertpapiervermittler`

namespace AustrianLawLean.GewO.Wertpapiervermittler136b

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Sicherheitspersonal130 (Berechtigung ausW)
open AustrianLawLean.GewO.Vermoegensberatung136
open AustrianLawLean.GewO.EntzugNachWegfall (Entzug entzugBinnenZweiMonaten)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)

/-- Beginn der gelesenen Fassung des § 136b. -/
def fassung136b : Datum := ⟨2018, 1, 3⟩
/-- Beginn der gelesenen Fassung des § 136c. -/
def fassung136c : Datum := ⟨2015, 3, 27⟩
/-- Beginn der gelesenen Fassung des § 136d. -/
def fassung136d : Datum := ⟨2018, 1, 3⟩

/-- **§ 136b Abs 1:** Für die Tätigkeiten nach § 1 Z 45 WAG 2018 bedarf es der Gewerbeberechtigung der Wertpapiervermittler (ein Vermögensberater darf sie nach § 136a Abs 3 auch);
    als gebundener Vermittler darf der Wertpapiervermittler nicht tätig sein.
    * @key 10007517/p136b/abs1/satz1
    * @key 10007517/p136b/abs1/satz2 -/
def wertpapiervermittlerTaetigkeit (tag : Datum) (t : Wertpapiertaetigkeit) : Option Berechtigung :=
  seit fassung136b tag (
    match t with | .alsWertpapiervermittler => .brauchtGewerbe | .alsGebundenerVermittler => .verboten)

/-- **§ 136b Abs 2 Satz 1:** Zur Anmeldung gehören die Belege nach § 339 Abs 3 und der Nachweis des Vertretungsverhältnisses.
    * @key 10007517/p136b/abs2/satz1 -/
def anmeldungWertpapiervermittler (tag : Datum) (belege339 nachweisVertretung : Bool) : Option Bool :=
  seit fassung136b tag (belege339 && nachweisVertretung)

/-- **§ 136b Abs 2 Satz 2:** Beginn erst ab der Eintragung in das GISA.
    * @key 10007517/p136b/abs2/satz2 -/
def beginnWertpapiervermittler (tag : Datum) (eintragung : Option Datum) : Option Bool :=
  seit fassung136b tag (abEintragung tag eintragung)

/-- **§ 136b Abs 3:** Wegfall des letzten Vertretungsverhältnisses: Mitteilung, Verfahren, keine aufschiebende Wirkung und Entziehung längstens binnen zwei Monaten, wenn kein neues
    Verhältnis unverzüglich nachgewiesen wird (Baustein aus `GewO/Vermoegensberatung136`).
    * @key 10007517/p136b/abs3/satz1
    * @key 10007517/p136b/abs3/satz2
    * @key 10007517/p136b/abs3/satz3
    * @key 10007517/p136b/abs3/satz4
    * @key 10007517/p136b/abs3/satz5 -/
def wertpapiervermittlerEntzug (tag bekanntwerden einleitung bescheid : Datum) (neuesVerhaeltnisUnverzueglichNachgewiesen : Bool) : Option Entzug :=
  seit fassung136b tag (entzugBinnenZweiMonaten bekanntwerden einleitung bescheid neuesVerhaeltnisUnverzueglichNachgewiesen)

/-- **§ 136c Satz 4:** Zählt eine Schulung? Mindestens vierzig Stunden einschlägiger Lehrgänge bei einer unabhängigen Ausbildungsinstitution. Die Stunden sind die eines
    Dreijahreszeitraums (Lesart zum Zusammenhang mit Satz 1).
    * @key 10007517/p136c/t1/satz4 -/
def schulungZaehlt (tag : Datum) (stunden : Nat) (einschlaegig unabhaengigeInstitution : Bool) : Option Bool :=
  seit fassung136c tag (decide (40 ≤ stunden) && einschlaegig && unabhaengigeInstitution)

/-- **§ 136c Satz 1:** Schulung regelmäßig, ‚spätestens jeweils innerhalb von drei Jahren‘, erstmals ab der Eintragung, danach ab der letzten. Ist sie am `datum` rechtzeitig?
    Ein freier letzter Tag macht `offen` (keine verfahrensrechtliche Frist).
    * @key 10007517/p136c/t1/satz1 -/
def dreijahresSchulung (tag eintragungOderLetzteSchulung datum : Datum) : Option Wertung :=
  seit fassung136c tag (rechtzeitigMitOderOhneVerschiebung (eintragungOderLetzteSchulung.plusMonate 36) datum)

/-- **§ 136c Satz 2:** Der Nachweis ist am Standort mindestens fünf Jahre bereitzuhalten.
    * @key 10007517/p136c/t1/satz2 -/
def schulungsnachweis136c (tag teilnahme : Datum) : Option Bool :=
  seit fassung136c tag (nachweisNochBereitzuhalten tag teilnahme)

/-- **§ 136c Satz 3:** Auch ein einmaliger Verstoß gegen die Schulungspflicht ‚kann‘ bewirken, dass die Zuverlässigkeit (§ 87 Abs 1 Z 3, Paket 4) fehlt. Ohne Verstoß gibt
    dieser Satz keinen Anlass.
    * @key 10007517/p136c/t1/satz3 -/
def zuverlaessigkeitNachSchulungsverstoss (tag : Datum) (verstossen : Bool) : Option Wertung :=
  seit fassung136c tag (if verstossen then .offen else .nein)

/-- **§ 136d Satz 1:** Höchstens drei Unternehmen, wie § 136a Abs 7 (`drei_wie_bei_136a`).
    * @key 10007517/p136d/t1/satz1 -/
def unternehmenGrenze (tag : Datum) (anzahl : Nat) : Option Erlaubnis :=
  seit fassung136d tag (if anzahl ≤ 3 then .gestattet else .verboten)

/-- **§ 136d Satz 2 und 3:** Offenlegung und Hinweis auf das Register; fehlt die eindeutige Offenlegung, haften alle eingetragenen Geschäftsherren solidarisch.
    * @key 10007517/p136d/t1/satz2
    * @key 10007517/p136d/t1/satz3 -/
def haftungOhneOffenlegung (tag : Datum) (geschaeftsherrEindeutigOffengelegt : Wertung) (hinweisAufRegister : Bool) : Option (Wertung × Haftung136) :=
  seit fassung136d tag (
    (Wertung.und geschaeftsherrEindeutigOffengelegt (.ofBool hinweisAufRegister),
     match geschaeftsherrEindeutigOffengelegt with
     | .nein => .alleGeschaeftsherrenSolidarisch | .ja => .nichtAusDiesemSatz | .offen => .offen))

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem wertpapiervermittler_taetigkeit :
    wertpapiervermittlerTaetigkeit tag0 .alsWertpapiervermittler = some .brauchtGewerbe ∧
    wertpapiervermittlerTaetigkeit tag0 .alsGebundenerVermittler = some .verboten ∧
    anmeldungWertpapiervermittler tag0 true true = some true ∧ anmeldungWertpapiervermittler tag0 true false = some false ∧
    anmeldungWertpapiervermittler tag0 false true = some false ∧ beginnWertpapiervermittler tag0 none = some false ∧
    beginnWertpapiervermittler tag0 (some ⟨2026, 12, 24⟩) = some true := by decide

theorem entzug_wie_vermoegensberater :
    wertpapiervermittlerEntzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ false = vertreterEntzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ false := by
  decide +kernel

theorem schulung_136c :
    schulungZaehlt tag0 40 true true = some true ∧ schulungZaehlt tag0 39 true true = some false ∧ schulungZaehlt tag0 40 true false = some false ∧
    schulungZaehlt tag0 40 false true = some false ∧
    dreijahresSchulung tag0 ⟨2024, 1, 8⟩ ⟨2027, 1, 8⟩ = some .ja ∧ dreijahresSchulung tag0 ⟨2024, 1, 8⟩ ⟨2027, 1, 9⟩ = some .nein ∧
    dreijahresSchulung tag0 ⟨2024, 1, 9⟩ ⟨2027, 1, 11⟩ = some .offen ∧ dreijahresSchulung tag0 ⟨2024, 1, 9⟩ ⟨2027, 1, 12⟩ = some .nein ∧
    schulungsnachweis136c ⟨2031, 3, 2⟩ ⟨2026, 3, 1⟩ = some false ∧
    zuverlaessigkeitNachSchulungsverstoss tag0 true = some .offen ∧ zuverlaessigkeitNachSchulungsverstoss tag0 false = some .nein := by decide +kernel

theorem drei_wie_bei_136a (n : Nat) : unternehmenGrenze tag0 n = hoechstensDreiUnternehmen tag0 n := by
  have h1 : Datum.le fassung136d tag0 = true := by decide
  have h2 : Datum.le fassung136a tag0 = true := by decide
  simp [unternehmenGrenze, hoechstensDreiUnternehmen, seit, h1, h2]

theorem haftung_136d :
    haftungOhneOffenlegung tag0 .nein true = some (.nein, .alleGeschaeftsherrenSolidarisch) ∧
    haftungOhneOffenlegung tag0 .ja false = some (.nein, .nichtAusDiesemSatz) ∧
    haftungOhneOffenlegung tag0 .ja true = some (.ja, .nichtAusDiesemSatz) ∧
    haftungOhneOffenlegung tag0 .offen true = some (.offen, .offen) := by decide

theorem fassungsgrenzen_136b_d :
    wertpapiervermittlerTaetigkeit ⟨2018, 1, 2⟩ .alsWertpapiervermittler = none ∧
    (wertpapiervermittlerTaetigkeit ⟨2018, 1, 3⟩ .alsWertpapiervermittler).isSome = true ∧
    zuverlaessigkeitNachSchulungsverstoss ⟨2015, 3, 26⟩ true = none ∧ (zuverlaessigkeitNachSchulungsverstoss ⟨2015, 3, 27⟩ true).isSome = true ∧
    unternehmenGrenze ⟨2018, 1, 2⟩ 1 = none ∧ (unternehmenGrenze ⟨2018, 1, 3⟩ 1).isSome = true := by decide

/-- Jede Funktion antwortet ab dem Beginn ihrer Fassung und am Tag davor nicht. -/
theorem grenztage_wertpapiervermittler :
    (anmeldungWertpapiervermittler ⟨2018, 1, 2⟩ true true).isNone = true ∧ (anmeldungWertpapiervermittler ⟨2018, 1, 3⟩ true true).isSome = true ∧
    (beginnWertpapiervermittler ⟨2018, 1, 2⟩ none).isNone = true ∧ (beginnWertpapiervermittler ⟨2018, 1, 3⟩ none).isSome = true ∧
    (wertpapiervermittlerEntzug ⟨2018, 1, 2⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false).isNone = true ∧ (wertpapiervermittlerEntzug ⟨2018, 1, 3⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false).isSome = true ∧
    (schulungZaehlt ⟨2015, 3, 26⟩ 40 true true).isNone = true ∧ (schulungZaehlt ⟨2015, 3, 27⟩ 40 true true).isSome = true ∧
    (dreijahresSchulung ⟨2015, 3, 26⟩ ⟨2024, 1, 8⟩ ⟨2027, 1, 8⟩).isNone = true ∧ (dreijahresSchulung ⟨2015, 3, 27⟩ ⟨2024, 1, 8⟩ ⟨2027, 1, 8⟩).isSome = true ∧
    (schulungsnachweis136c ⟨2015, 3, 26⟩ ⟨2015, 1, 1⟩).isNone = true ∧ (schulungsnachweis136c ⟨2015, 3, 27⟩ ⟨2015, 1, 1⟩).isSome = true ∧
    (haftungOhneOffenlegung ⟨2018, 1, 2⟩ .ja true).isNone = true ∧ (haftungOhneOffenlegung ⟨2018, 1, 3⟩ .ja true).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Wertpapiervermittler136b
