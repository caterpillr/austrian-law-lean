import AustrianLawLean.TVG.Genehmigung

/-!
# Tierversuchsgesetz 2012: Züchter, Lieferanten und Verwender, Aufzeichnungen, Fristen und Kontrollen (TVG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tierversuchsgesetz 2012, BGBl. I Nr. 114/2012 (Gesetzesnummer 20008142).
Dokumentnummern: § 16 `NOR40145510`; § 19 `NOR40145513`; § 20 `NOR40224545` (früher `NOR40145514`); § 21 `NOR40145515`; § 22 `NOR40224546`
(früher `NOR40145516`); § 23 `NOR40145517`; § 24 `NOR40145518`; § 32 `NOR40224552` (früher `NOR40145526`).

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 44 Abs 1). Frühere Fassungen, am 25. Dezember 2026 nachgelesen: §§ 16, 19, 21, 23 und 24 stehen in den
Dokumenten von 2013. § 20 lautete bis 24. Juli 2020 ohne die Worte „falls dies geeigneter ist“ (`tieraerztlicheBetreuungErfuellt` rechnet mit dem
Stichtag). In § 22 Abs 4 stand bis dahin „30. Juni“ statt „10. November“; Abs 1 bis 3 sind sonst gleich. § 32 ist in den hier verwendeten
Teilen (Häufigkeit, Aufbewahrung) gleich geblieben. Die Übergangsbestimmungen stehen in `TVG/Uebergang.lean`.

## Modellierte Bestimmungen

* **§ 16 Abs 4 und 5 (Änderungen):** „Änderungen in Bezug auf die in Abs. 2 genannten Angaben sind der zuständigen Behörde schriftlich anzuzeigen.“ /
  „Erhebliche Änderungen der Struktur oder Funktionsweise gemäß Abs. 2 Z 4, die sich nachteilig auf das Wohlergehen der Tiere auswirken
  könnten, bedürfen einer Genehmigung der zuständigen Behörde.“
* **§ 19 Abs 2 und 3 (Ausbildung und Aufsicht).**
* **§ 20 Abs 1 (tierärztliche Betreuung):** „eine Tierärztin oder einen Tierarzt mit Fachkenntnissen im Bereich der Versuchstiermedizin oder
  2. falls dies geeigneter ist, eine angemessen qualifizierte Spezialistin oder einen angemessen qualifizierten Spezialisten“.
* **§ 21 Abs 1, 3 und 5 (Tierschutzgremium):** „wenn sie dauernd zumindest fünf stimmberechtigte Arbeitnehmer (§ 49 Abs. 1 des
  Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974) beschäftigen“, „Davon abgesehen haben jedenfalls ein Tierschutzgremium einzurichten: 1.
  Züchter, die mehr als 500 Tiere pro Jahr züchten, …“; Aufzeichnungen „zumindest drei Jahre“.
* **§ 22 Abs 2 und 3 (Aufzeichnungen und Meldung):** „mindestens fünf Jahre lang aufzubewahren“; „jährlich bis zum 1. März des Folgejahres
  der zuständigen Behörde elektronisch zu übermitteln“.
* **§ 23 Abs 3:** „nach dem Tod oder der privaten Unterbringung des Tieres mindestens drei Jahre lang aufzubewahren“.
* **§ 24 (Kennzeichnung von Hunden, Katzen und nichtmenschlichen Primaten):** „spätestens zum Zeitpunkt des Absetzens“.
* **§ 32 Abs 2 bis 4 und 6 (Kontrollen):** „Jeder Verwender ist mindestens einmal jährlich unangemeldet zu kontrollieren.“ / „Bei Züchtern
  und Lieferanten von nichtmenschlichen Primaten sind mindestens einmal jährlich Kontrollen durchzuführen.“

## Lesarten

* **Jahreszahlen der Schwellen:** Die Zahl der Tiere „pro Jahr“ und die Zahl der Arbeitnehmer sind Eingaben; welches Jahr und ob dauernd fünf
  Arbeitnehmer beschäftigt sind, legt der Aufrufer fest.
* **§ 19 Abs 3:** Ob das „bis sie die erforderliche Sachkunde nachweisen“ nur zu Z 2 (Pflege und Töten) gehört oder auch zu Z 1 (Durchführung
  von Tierversuchen), ist offen: Wer mit nachgewiesener Sachkunde ohne Projektleitung einen Versuch durchführt, erhält `offen`.
* **§ 24 Abs 2:** Der Absatz verlangt Aufzeichnungen bis zur Kennzeichnung. Ob damit die Frist des Abs 1 (Absetzen) entfällt, ist offen.
* **Aufbewahrungsfristen:** Die §§ 21 Abs 5 und 22 Abs 2 nennen den Beginn nicht. Das Modell nimmt das frühestmögliche Ende als Jahrestag der
  Aufzeichnung an; an diesem Tag selbst ist offen, ob vernichtet werden darf. Ein Zeitablauf, an dem keine Handlung hängt, wird nicht verschoben.
* **Meldung zum 1. März (§ 22 Abs 3):** Der 1. März ist der Tag, an den der Text die Frist knüpft; ob ein Ende an einem freien Tag rückt,
  lässt das Modell offen.
* **§ 24 Abs 1:** Am Tag des Absetzens selbst ist nach Tagen nicht zu sagen, ob rechtzeitig gekennzeichnet wurde (`offen`).

## Rechtsprechung

Abfrage `ris.py judikatur "TierversuchsG 2012" --gericht Vwgh` am 25. Dezember 2026: VwGH Ra 2020/10/0124 (14. 3. 2022,
ECLI:AT:VWGH:2022:RA2020100124.L02) wendet die §§ 16 und 18 auf Übergangsfälle nach § 42 Abs 4 an (siehe `TVG/Uebergang.lean`); zu den
§§ 19 bis 24 und 32 fand sich nichts.

## Befunde

* **Ein Tierschutzgremium kann auch ohne fünf Arbeitnehmer Pflicht sein (`gremium_tierzahl_genuegt`):** 51 Versuchstiere im Jahr reichen bei einem
  Verwender, gleich wie viele Arbeitnehmer er hat.
* **Die Schwellen sind „mehr als“ (`gremium_grenzen`):** Genau 500, 2 000 oder 50 Tiere lösen für sich noch keine Pflicht aus.

## Nicht modelliert

* § 16 Abs 1 bis 3 (Genehmigung der Betriebe und Inhalt des Antrags), § 19 Abs 1 (verantwortliche Personen).
* § 17 (Widerruf; Auswahl zwischen den Maßnahmen ohne Rechenregel), § 18 (Anforderungen an Anlagen: Verordnung nach § 43), § 21 Abs 4
  (Aufgaben), § 20 Abs 2 (Berichte an das Gremium), § 21 Abs 2 (Aufgaben ohne Gremium), § 23 Abs 3 Satz 2
  (Mitgabe der Informationen), § 24 Abs 4 (Begründung auf Anfrage), § 22 Abs 1 und 4 sowie § 23 Abs 1 und 2 (Inhalt der Aufzeichnungen), § 25 (Pflege; Verordnung), § 32 Abs 1 und 5 (Befugnisse),
  §§ 33 bis 38.
-/

-- Modultabelle: §§ 16, 19 bis 24, 32 TVG 2012 | `gremium_grenzen`, `gremium_tierzahl_genuegt`

namespace AustrianLawLean.TVG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die drei Rollen des § 2 Z 4 bis 6. -/
inductive Rolle where
  | zuechter
  | lieferant
  | verwender
  deriving DecidableEq, Repr

/-- Die Folge einer Änderung nach § 16 Abs 4 und 5. -/
inductive Aenderungsfolge where
  | genehmigungNoetig
  | anzeigeNoetig
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- § 16 Abs 4 und 5: erhebliche, nachteilige Änderung der Struktur oder Funktionsweise braucht eine Genehmigung; Änderungen der Angaben
    nach Abs 2 sind anzuzeigen. Ob Abs 4 daneben bei Abs 5 gilt, ist nicht gesagt; die Genehmigung geht im Modell vor. -/
def aenderungsfolge (angabenAendern strukturErheblich koennteNachteiligSein : Bool) : Aenderungsfolge :=
  if strukturErheblich && koennteNachteiligSein then .genehmigungNoetig
  else if angabenAendern then .anzeigeNoetig
  else .hierNichtGeregelt

/-- Die Tätigkeiten des § 19 Abs 2. -/
inductive Taetigkeit where
  | durchfuehrung
  | gestaltung
  | pflege
  | toetung
  deriving DecidableEq, Repr

/-- § 19 Abs 2 und 3, § 27 Abs 2: darf die Tätigkeit ausgeübt werden? Ohne Ausbildung nie (§ 19 Abs 2). Die Durchführung nur unter
    Verantwortung oder Aufsicht einer Projektleitung; die Gestaltung von Versuchen und Projekten ist die Tätigkeit der Projektleitung und
    braucht deren Genehmigung (§ 27 Abs 1 und 2); Pflege und Töten nur unter Aufsicht, bis die Sachkunde nachgewiesen ist. Ob die Sachkunde auch die Durchführung von der
    Projektleitung löst, ist offen (Lesarten im Kopf). -/
def taetigkeitZulaessig (t : Taetigkeit) (ausgebildet unterProjektleitung unterAufsichtNachAbs1 sachkundeNachgewiesen
    alsProjektleitungGenehmigt : Bool) : Wertung :=
  if !ausgebildet then .nein
  else match t with
    | .durchfuehrung => if unterProjektleitung then .ja else if sachkundeNachgewiesen then .offen else .nein
    | .gestaltung => ofBool alsProjektleitungGenehmigt
    | .pflege | .toetung => ofBool (sachkundeNachgewiesen || unterProjektleitung || unterAufsichtNachAbs1)

/-- § 20 Abs 1 am Stichtag: Ab 25. Juli 2020 ist die Spezialistin nur dann ausreichend, wenn dies geeigneter ist; davor genügte sie ohne
    diese Bedingung. Vor dem 1. Jänner 2013 nichts (`none`). -/
def tieraerztlicheBetreuungErfuellt (stichtag : Datum) (tierarztMitFachkenntnissen spezialistQualifiziert : Bool)
    (spezialistGeeigneter : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then none
  else if tierarztMitFachkenntnissen then some .ja
  else if !spezialistQualifiziert then some .nein
  else if Datum.lt stichtag ⟨2020, 7, 25⟩ then some .ja
  else some spezialistGeeigneter

/-- § 21 Abs 1: muss ein Tierschutzgremium eingerichtet werden? `arbeitnehmer` sind die dauernd beschäftigten stimmberechtigten Arbeitnehmer,
    `tiere` die im Jahr gezüchteten, gelieferten oder für Tierversuche verwendeten Tiere, je nach Rolle. -/
def gremiumPflicht (r : Rolle) (arbeitnehmer tiere : Nat) : Bool :=
  decide (5 ≤ arbeitnehmer) || (match r with
    | .zuechter => decide (500 < tiere)
    | .lieferant => decide (2000 < tiere)
    | .verwender => decide (50 < tiere))

/-- § 21 Abs 3: gehört die Person dem Gremium jedenfalls an? Alle nach § 19 Abs 1 Verantwortlichen, bei Verwendern auch ein
    wissenschaftliches Mitglied. -/
def gremiumBesetzt (r : Rolle) (alleVerantwortlichen wissenschaftlichesMitglied : Bool) : Bool :=
  alleVerantwortlichen && (r != .verwender || wissenschaftlichesMitglied)

/-- Darf eine Aufzeichnung nach einer Frist von `jahre` Jahren ab `beginn` vernichtet werden? Vor dem Jahrestag nein, danach ja, am Jahrestag
    selbst offen (der Beginn und die Zählweise sind nicht genannt). -/
def vernichtbarNach (jahre : Nat) (beginn tag : Datum) : Wertung :=
  if Datum.lt tag (beginn.plusJahre jahre) then .nein
  else if tag == beginn.plusJahre jahre then .offen
  else .ja

/-- §§ 21 Abs 5 und 22 Abs 2 sowie § 23 Abs 3: Aufbewahrung der Aufzeichnungen (Jahre). -/
inductive Unterlage where
  | gremiumEmpfehlungen
  | tieraufzeichnungen
  | tierakteNachTodOderUnterbringung
  | kontrollaufzeichnungen
  deriving DecidableEq, Repr

/-- Die Mindestdauer der Aufbewahrung in Jahren (§ 32 Abs 6 für Kontrollen). -/
def aufbewahrungJahre : Unterlage → Nat
  | .gremiumEmpfehlungen => 3
  | .tieraufzeichnungen => 5
  | .tierakteNachTodOderUnterbringung => 3
  | .kontrollaufzeichnungen => 5

/-- § 22 Abs 3: ist die Jahresmeldung (statistische Daten) für das Jahr `berichtsjahr` am `tag` rechtzeitig? Sie ist bis zum 1. März des
    Folgejahres zu übermitteln; ob der 1. März an einem freien Tag rückt, ist offen. -/
def jahresmeldungRechtzeitig (berichtsjahr : Nat) (tag : Datum) : Wertung :=
  if berichtsjahr < 2013 then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 3, 1⟩ tag

/-- Wie das Tier zum Betrieb kam (§ 24 Abs 2 und 3). -/
inductive Uebergabe where
  | keine
  /-- Abs 2: vor dem Absetzen übernommen, vorher zu kennzeichnen war praktisch nicht möglich. -/
  | vorAbsetzenKennzeichnungUnmoeglich
  /-- Abs 3: nach dem Absetzen ungekennzeichnet aufgenommen. -/
  | nachAbsetzenUngekennzeichnet
  deriving DecidableEq, Repr

/-- Zustand der Kennzeichnung nach § 24. -/
inductive Kennzeichnung where
  | noch_nicht_faellig
  | erfuellt
  | offenAmAbsetztag
  | verletzt
  /-- Abs 2: der Empfänger führt Aufzeichnungen (mit Muttertieren), bis die Tiere gekennzeichnet sind. -/
  | aufzeichnungenBisKennzeichnung
  /-- Abs 2 nach dem Absetzen: Aufzeichnungen bis zur Kennzeichnung; ob auch die Frist des Abs 1 versäumt ist, ist offen. -/
  | absetzfristOffen
  /-- Abs 3: inzwischen gekennzeichnet; ob so bald als möglich, sagt der Tag allein nicht. -/
  | nachgeholt
  /-- Abs 3: so bald als möglich zu kennzeichnen; eine Tageszahl nennt das Gesetz nicht. -/
  | sobaldAlsMoeglich
  deriving DecidableEq, Repr

/-- § 24 Abs 1 bis 3 für Hunde, Katzen und nichtmenschliche Primaten: dauerhaft und individuell spätestens beim Absetzen, mit den Regeln
    für übernommene Tiere. `kennzeichnung` ist der Tag der Kennzeichnung (`none`: nicht gekennzeichnet). -/
def kennzeichnungsStand (u : Uebergabe) (absetzen heute : Datum) (kennzeichnung : Option Datum) : Kennzeichnung :=
  match u, kennzeichnung with
  | .vorAbsetzenKennzeichnungUnmoeglich, none =>
    if Datum.lt heute absetzen then .aufzeichnungenBisKennzeichnung else .absetzfristOffen
  | .vorAbsetzenKennzeichnungUnmoeglich, some k =>
    if Datum.lt k absetzen then .erfuellt else .absetzfristOffen
  | .nachAbsetzenUngekennzeichnet, none => .sobaldAlsMoeglich
  | .nachAbsetzenUngekennzeichnet, some _ => .nachgeholt
  | .keine, some k =>
    if Datum.lt k absetzen then .erfuellt
    else if k == absetzen then .offenAmAbsetztag
    else .verletzt
  | .keine, none =>
    if Datum.lt heute absetzen then .noch_nicht_faellig
    else if heute == absetzen then .offenAmAbsetztag
    else .verletzt

/-- § 32 Abs 2 und 4: die vorgeschriebene Mindestzahl an Kontrollen eines Kalenderjahres war erfüllt? Verwender: mindestens eine
    unangemeldete Kontrolle; Züchter und Lieferanten von nichtmenschlichen Primaten: mindestens eine Kontrolle; sonstige Züchter und
    Lieferanten: Risikoanalyse ohne feste Zahl (`none`). -/
def kontrollenErfuellt (r : Rolle) (primaten : Bool) (kontrollen unangemeldet : Nat) : Option Bool :=
  match r with
  | .verwender => some (decide (1 ≤ unangemeldet))
  | _ => if primaten then some (decide (1 ≤ kontrollen + unangemeldet)) else none

/-! ## Sätze -/

/-- Die Tierzahl allein genügt für die Pflicht zum Gremium, gleich wie viele Arbeitnehmer beschäftigt sind. -/
theorem gremium_tierzahl_genuegt (a n : Nat) : gremiumPflicht .verwender a (51 + n) = true := by
  simp [gremiumPflicht]; omega

/-- Die drei Schwellen sind „mehr als“: genau 500, 2 000 oder 50 Tiere ohne fünf Arbeitnehmer lösen keine Pflicht aus. -/
theorem gremium_grenzen :
    gremiumPflicht .zuechter 4 500 = false ∧ gremiumPflicht .zuechter 4 501 = true ∧
    gremiumPflicht .lieferant 4 2000 = false ∧ gremiumPflicht .lieferant 4 2001 = true ∧
    gremiumPflicht .verwender 4 50 = false ∧ gremiumPflicht .verwender 4 51 = true := by decide

/-- Fünf Arbeitnehmer lösen die Pflicht für jede Rolle und jede Tierzahl aus. -/
theorem gremium_ab_fuenf_arbeitnehmern (r : Rolle) (a t : Nat) (h : 5 ≤ a) : gremiumPflicht r a t = true := by
  simp [gremiumPflicht, h]

/-! ## Beispiele -/

example : gremiumPflicht .verwender 7 3 = true := gremium_ab_fuenf_arbeitnehmern .verwender 7 3 (by decide)
example : gremiumPflicht .verwender 0 (51 + 10) = true := gremium_tierzahl_genuegt 0 10
example : aenderungsfolge true true true = .genehmigungNoetig := by decide
example : aenderungsfolge true true false = .anzeigeNoetig := by decide
example : aenderungsfolge false false true = .hierNichtGeregelt := by decide
example : taetigkeitZulaessig .durchfuehrung true false true true false = .offen := by decide
example : taetigkeitZulaessig .durchfuehrung true true false false false = .ja := by decide
example : taetigkeitZulaessig .pflege true false true false false = .ja := by decide
example : taetigkeitZulaessig .toetung true false false false false = .nein := by decide
example : taetigkeitZulaessig .toetung true false false true false = .ja := by decide
example : taetigkeitZulaessig .gestaltung true true true true false = .nein := by decide
example : taetigkeitZulaessig .durchfuehrung true false false true false = .offen := by decide
example : taetigkeitZulaessig .gestaltung true false false false true = .ja := by decide
example : taetigkeitZulaessig .pflege false true true true true = .nein := by decide
-- § 20: Stichtag 24. und 25. Juli 2020
example : tieraerztlicheBetreuungErfuellt ⟨2020, 7, 24⟩ false true .nein = some .ja := by decide
example : tieraerztlicheBetreuungErfuellt ⟨2020, 7, 25⟩ false true .nein = some .nein := by decide
example : tieraerztlicheBetreuungErfuellt ⟨2026, 1, 1⟩ true false .nein = some .ja := by decide
example : tieraerztlicheBetreuungErfuellt ⟨2026, 1, 1⟩ false false .ja = some .nein := by decide
example : tieraerztlicheBetreuungErfuellt ⟨2012, 12, 31⟩ true true .ja = none := by decide
example : gremiumBesetzt .verwender true false = false ∧ gremiumBesetzt .zuechter true false = true := by decide
example : vernichtbarNach 5 ⟨2021, 3, 10⟩ ⟨2026, 3, 9⟩ = .nein := by decide +kernel
example : vernichtbarNach 5 ⟨2021, 3, 10⟩ ⟨2026, 3, 10⟩ = .offen := by decide +kernel
example : vernichtbarNach 5 ⟨2021, 3, 10⟩ ⟨2026, 3, 11⟩ = .ja := by decide +kernel
example : aufbewahrungJahre .tieraufzeichnungen = 5 ∧ aufbewahrungJahre .gremiumEmpfehlungen = 3 := by decide
example : aufbewahrungJahre .tierakteNachTodOderUnterbringung = 3 ∧ aufbewahrungJahre .kontrollaufzeichnungen = 5 := by decide
-- § 22 Abs 3: 1. März 2026 ist ein Sonntag, der 2. März liegt im offenen Bereich, der 3. März ist verspätet
example : jahresmeldungRechtzeitig 2025 ⟨2026, 3, 1⟩ = .ja := by decide +kernel
example : jahresmeldungRechtzeitig 2025 ⟨2026, 3, 2⟩ = .offen := by decide +kernel
example : jahresmeldungRechtzeitig 2025 ⟨2026, 3, 3⟩ = .nein := by decide +kernel
example : jahresmeldungRechtzeitig 2012 ⟨2013, 1, 1⟩ = .offen := by decide
example : kennzeichnungsStand .keine ⟨2026, 5, 4⟩ ⟨2026, 5, 3⟩ none = .noch_nicht_faellig := by decide
example : kennzeichnungsStand .keine ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ none = .offenAmAbsetztag := by decide
example : kennzeichnungsStand .keine ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ none = .verletzt := by decide
example : kennzeichnungsStand .keine ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 3⟩) = .erfuellt := by decide
example : kennzeichnungsStand .keine ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 4⟩) = .offenAmAbsetztag := by decide
example : kennzeichnungsStand .keine ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 5⟩) = .verletzt := by decide
example : kennzeichnungsStand .vorAbsetzenKennzeichnungUnmoeglich ⟨2026, 5, 4⟩ ⟨2026, 5, 3⟩ none = .aufzeichnungenBisKennzeichnung := by decide
example : kennzeichnungsStand .vorAbsetzenKennzeichnungUnmoeglich ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ none = .absetzfristOffen := by decide
example : kennzeichnungsStand .vorAbsetzenKennzeichnungUnmoeglich ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 3⟩) = .erfuellt := by decide
example : kennzeichnungsStand .vorAbsetzenKennzeichnungUnmoeglich ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 20⟩) = .absetzfristOffen := by decide
example : kennzeichnungsStand .nachAbsetzenUngekennzeichnet ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 20⟩) = .nachgeholt := by decide
example : kennzeichnungsStand .nachAbsetzenUngekennzeichnet ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ none = .sobaldAlsMoeglich := by decide
example : kontrollenErfuellt .verwender false 3 0 = some false := by decide
example : kontrollenErfuellt .verwender false 0 1 = some true := by decide
example : kontrollenErfuellt .zuechter true 1 0 = some true := by decide
example : kontrollenErfuellt .lieferant true 0 0 = some false := by decide
example : kontrollenErfuellt .zuechter false 0 0 = none := by decide

end AustrianLawLean.TVG
