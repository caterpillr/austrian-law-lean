import AustrianLawLean.APG.Pension
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.EStG.Sonderzahlungen
import AustrianLawLean.EStG.Veranlagung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aktivitätsfreibetrag (§ 105a, § 124b Z 500 und 514 EStG 1988)

Fassung: RIS, Fassung vom 1. Jänner 2027 (abgerufen am 30. Dezember 2026), CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 105a
(`NOR40282714`), § 124b (`NOR40282710`). Für Einkünfte, die nach dem 31. Dezember 2026 erzielt werden (§ 124b Z 500).

Zitate:
* **§ 105a Abs 1 EStG:**
  * § 105a Abs 1 Satz 1: „Hat ein Steuerpflichtiger das inländische gesetzliche Regelpensionsalter erreicht und einen Anspruch auf eine Alterspension nach dem APG, ASVG, GSVG, FSVG oder BSVG, ist bei der Berechnung der Einkommensteuer (Lohnsteuer) auf Antrag ein Aktivitätsfreibetrag zu berücksichtigen, soweit begünstigte Einkünfte gemäß Abs. 2 vorliegen.“
  * § 105a Abs 1 Z 1: „Steuerpflichtige, die die Geltendmachung des Anspruchs auf Alterspension aufschieben.“
  * § 105a Abs 1 Z 2: „Steuerpflichtige, die eine Alterspension aus der Pensionsversicherung beziehen, sofern sie im Zeitpunkt des Pensionsantritts Versicherungszeiten … a) als männliche Steuerpflichtige im Ausmaß von mindestens 480 Versicherungsmonaten oder b) als weibliche Steuerpflichtige im Ausmaß von mindestens 408 Versicherungsmonaten erworben haben. Die Anzahl von 408 Versicherungsmonaten erhöht sich ab dem Kalenderjahr 2028 bis zum Kalenderjahr 2033 jeweils zum 1. Jänner um weitere zwölf Monate. Wird die Geltendmachung des Anspruchs auf Alterspension aufgeschoben, ist hinsichtlich der erforderlichen Anzahl von Versicherungsmonaten gemäß lit. b auf das erforderliche Ausmaß im Zeitpunkt des Erreichens des gesetzlichen Regelpensionsalters abzustellen. Steuerpflichtige, denen höchstens sechs Versicherungsmonate auf die erforderliche Anzahl von Versicherungsmonaten fehlen, können diese nach dem Pensionsantritt durch Einkünfte aus einer aktiven, vollversicherungspflichtigen Erwerbstätigkeit gemäß Abs. 2 nachholen. Bei Vorliegen der übrigen Voraussetzungen ist die Berücksichtigung des Aktivitätsfreibetrags ab jenem Monat möglich, in dem die Anzahl der nach Pensionsantritt erworbenen Versicherungsmonate einer solchen Erwerbstätigkeit die fehlende Anzahl an Versicherungsmonaten überschreitet.“
  * § 105a Abs 1 Schlussteil: „Wird die Alterspension als Teilpension gemäß § 4a APG in Anspruch genommen, entfällt das Erfordernis erworbener Mindestversicherungszeiten für die Dauer der Inanspruchnahme.“
* **§ 105a Abs 2 EStG:** „Begünstigte Einkünfte sind Einkünfte gemäß § 2 Abs. 3 Z 1 bis 4 aus einer aktiven Erwerbstätigkeit, die ab dem Monat erzielt werden, in dem die Voraussetzungen gemäß Abs. 1 vorliegen. Eine aktive Erwerbstätigkeit liegt insbesondere nicht vor bei – Einkünften aus einer früheren Tätigkeit in einem Betrieb (zB betriebliche Versorgungsrenten), – überwiegend aus der Verpachtung von Betriebsvermögen resultierenden Einkünften und – Einkünften aus einer Beteiligung als kapitalistischer Mitunternehmer gemäß § 23a Abs. 2.“
* **§ 105a Abs 3 EStG:** „Nicht zu den begünstigten Einkünften (Abs. 2) zählen – sonstige Bezüge gemäß § 67 sowie Zulagen und Zuschläge gemäß § 68, soweit diese nach diesen Bestimmungen steuerlich begünstigt sind, – Einkünfte, auf die ein besonderer Steuersatz anwendbar ist, und – Einkünfte, auf die § 24 Abs. 4 oder § 37 anwendbar ist.“
* **§ 105a Abs 4 EStG:** „Der Aktivitätsfreibetrag beträgt für einen Steuerpflichtigen maximal 1 250 Euro pro Monat, in dem begünstigte Einkünfte (Abs. 2) erzielt werden. Im Rahmen der Veranlagung ist der Aktivitätsfreibetrag vom Gesamtbetrag der Einkünfte abzuziehen, höchstens aber in Höhe des Gesamtbetrags der begünstigten Einkünfte.“
* **§ 105a Abs 5 EStG:** „Für Steuerpflichtige gemäß Abs. 1 Z 2, die den Aktivitätsfreibetrag in Anspruch nehmen, gilt: 1. Der Verkehrsabsetzbetrag gemäß § 33 Abs. 5 steht nicht zu. § 16 Abs. 1 Z 6 bleibt unabhängig davon anwendbar. 2. § 41 Abs. 1 Z 2 ist nur anzuwenden, wenn die begünstigten Einkünfte in einem Monat den Aktivitätsfreibetrag übersteigen. 3. Bei begünstigten Einkünften aus nichtselbständiger Arbeit steht der Freibetrag von 620 Euro gemäß § 67 Abs. 1 nicht zu.“
* **§ 105a Abs 7 EStG:** „Für die Inanspruchnahme des Aktivitätsfreibetrages beim Arbeitgeber hat der Arbeitnehmer diesem auf einem amtlichen Formular eine Erklärung über das Vorliegen der Voraussetzungen abzugeben oder elektronisch zu übermitteln. Eine Haftung des Arbeitgebers nach § 82 besteht nur insoweit, als die Lohnsteuer nach Maßgabe der Verhältnisse, wie sie dem Arbeitgeber aufgrund der nicht offensichtlich unrichtigen Erklärung des Arbeitnehmers beim Steuerabzug bekannt waren, unrichtig berechnet wurde.“
* **§ 124b Z 500 EStG:** „… treten mit 1. Jänner 2027 in Kraft und sind erstmals für Einkünfte anzuwenden, die nach 31. Dezember 2026 erzielt werden. Für abweichende Wirtschaftsjahre, die im Kalenderjahr 2026 beginnen, steht der Aktivitätsfreibetrag im Ausmaß von 1 250 Euro für jeden Monat im Kalenderjahr 2027 zu. Bei Steuerpflichtigen, die ihre Alterspension vor dem 1. Juli 2026 angetreten, aber die gemäß § 105a Abs. 1 Z 2 erforderlichen Versicherungsmonate nicht erworben haben, ist bei Vorliegen der übrigen Voraussetzungen des § 105a auf Antrag ein Aktivitätsfreibetrag zu berücksichtigen, wenn sie nach dem Pensionsantritt Einkünfte aus einer aktiven, vollversicherungspflichtigen Erwerbstätigkeit gemäß § 105a Abs. 2 erzielen. Die Berücksichtigung ist ab jenem Monat möglich, in dem die Monate einer solchen Erwerbstätigkeit die zur Erfüllung des § 105a Abs. 1 Z 2 fehlende Anzahl an Versicherungsmonaten überschreiten.“
* **§ 124b Z 514 EStG:** „§ 105a Abs. 1 Z 2 vierter und fünfter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 129/2026, treten mit 1. Jänner 2027 in Kraft und sind erstmals auf Steuerpflichtige anzuwenden, die ihre Alterspension nach dem 30. Juni 2026 antreten.“

## Rechtsprechung

Nicht abgefragt (die Bestimmung gilt ab 1. Jänner 2027).

## Spannungen

### Verkehrsabsetzbetrag bei nur zeitweiser Pension
**Art:** Materialien.
**Wortlaut:** § 105a Abs 5 Z 1: „Der Verkehrsabsetzbetrag gemäß § 33 Abs. 5 steht nicht zu.“
**Rechtsprechung:** keine; die Erläuterungen zur Regierungsvorlage (592 BlgNR XXVIII. GP) sagen, dies solle ‚nur gelten, wenn ein ganzjähriger Pensionsbezug vorliegt‘.
**Modell:** ohne ganzjährigen Pensionsbezug offen.

### Abweichendes Wirtschaftsjahr 2026/2027
**Art:** Materialien.
**Wortlaut:** § 124b Z 500: „für jeden Monat im Kalenderjahr 2027“.
**Rechtsprechung:** keine; die Erläuterungen: der Freibetrag stehe ‚nur für jene Monate zu, die in das Kalenderjahr 2027 fallen‘ (bezogen auf das abweichende Wirtschaftsjahr 2026/2027).
**Modell:** nur wenn beide Zählungen dasselbe ergeben, sonst offen.

**Reine Wortlautfragen**
* **Nachholen:** Nach dem 4. und 5. Satz und nach Z 500 zählt der Monat, in dem die nachgeholten Monate die fehlende Zahl „überschreiten“: Bei drei fehlenden Monaten ist es der vierte. Die Erläuterungen (zu Z 500) sprechen auch von ‚mindestens der Differenz‘; das Modell folgt dem Wortlaut.
* **Jahr der erhöhten Zahl:** Maßgeblich ist der Pensionsantritt („im Zeitpunkt des Pensionsantritts“, so auch die Erläuterungen), nicht das Jahr der Einkünfte; bei Aufschub das Erreichen des Regelpensionsalters. Den Unterschied zur Lesart ‚Jahr der Einkünfte‘ zeigt `antrittsjahr_bindet`.
* **Aufschub ohne Mindestzeiten:** Die Versicherungsmonate stehen nur in Z 2; der Satz zum Aufschub betrifft nach den Erläuterungen Personen, die erst aufschieben und dann die Pension beziehen.
* **Pensionistenabsetzbetrag:** Ob er an die Stelle des Verkehrsabsetzbetrags tritt (§ 33 Abs 6), ist hier nicht entschieden.

## Befunde

* Der Freibetrag beim Arbeitgeber wird je Monat bemessen, in der Veranlagung mit 1 250 Euro je Einkünftemonat bis zur Summe der begünstigten Einkünfte; bei schwankenden Einkünften kann die Veranlagung mehr ergeben.

## Annahmen

* Monate sind fortlaufende Zahlen (`APG.Pension.datum`). Das Regelpensionsalter ist im Geburtsmonat erreicht; wer an einem Monatsersten geboren ist, vollendet das Lebensjahr schon am Vortag, das rechnet das Modell nicht.
* Die Obergrenze der Veranlagung (Abs 4 Satz 2) gilt auch beim abweichenden Wirtschaftsjahr.
* Versicherungsmonate (auch vergleichbare, Abs 1 Satz 2) sind eine Zahl, die der Anwender bildet; Versorgungsbezüge der Kammern und Ruhegenüsse zählen als Alterspension.

## Nicht modelliert

Steuerberechnung selbst; § 68 im Einzelnen; die Erklärung als Formular; der Nachweis auf Verlangen; die Evaluierung.

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert 10004570/p105a/abs6/satz1, 10004570/p105a/abs6/satz2: Nachweis- und Auskunftspflicht auf Verlangen der Behörde; der Text knüpft keine eigene Rechtsfolge an.
@nicht-modelliert 10004570/p105a/abs8/satz1, 10004570/p105a/abs8/satz2, 10004570/p105a/abs8/satz3: Evaluierung im Jahr 2030 durch Ministerien, ohne Folge für Steuerpflichtige.
-/

-- Modultabelle: §§ 105a, 124b Z 500 und 514 EStG 1988 (Aktivitätsfreibetrag ab 2027) | `antrittsjahr_bindet`, `nachholen_bis_sechs`, `alt_antritt_ohne_grenze`, `veranlagung_nie_ueber_begruenstigten`, `verkehrsabsetzbetrag_entfaellt`

namespace AustrianLawLean.EStG.Aktivitaetsfreibetrag

open AustrianLawLean
open AustrianLawLean.APG.Pension (Geschlecht Geburt datum regelalter)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abs 1: Voraussetzungen -/

/-- § 105a Abs 1 Z 2 lit b mit Erhöhung: erforderliche Versicherungsmonate der Frauen im Kalenderjahr `jahr`: 408, ab 2028 je 1. Jänner
    12 mehr, ab 2033 480.
    @key 10004570/p105a/abs1/z2/litb
    @key 10004570/p105a/abs1/z2/s1/satz2 -/
def frauenMonate (jahr : Nat) : Nat := if jahr < 2028 then 408 else min 480 (408 + 12 * (jahr - 2027))

/-- § 105a Abs 1 Z 2 lit a und b: Männer 480, Frauen `frauenMonate`.
    @key 10004570/p105a/abs1/z2/lita -/
def erforderlicheMonate : Geschlecht → Nat → Nat
  | .maennlich, _ => 480
  | .weiblich, jahr => frauenMonate jahr

/-- Die Person. `anspruchAlterspension`: Anspruch auf eine Alterspension nach APG, ASVG, GSVG, FSVG oder BSVG oder einen gleichartigen
    Bezug (Kammern, Ruhegenuss nach PG 1965 oder vergleichbar, EU/EWR).
    @key 10004570/p105a/abs1/satz2
    @key 10004570/p105a/abs1/satz3 -/
structure Person where
  geschlecht : Geschlecht
  geburt : Geburt
  anspruchAlterspension : Bool
  deriving DecidableEq, Repr

/-- Eine bezogene Alterspension (§ 105a Abs 1 Z 2). `versicherungsmonate`: im Zeitpunkt des Pensionsantritts erworbene. `aufgeschoben`:
    die Geltendmachung wurde davor über das Regelpensionsalter hinaus aufgeschoben. -/
structure Bezug where
  antritt : Nat
  versicherungsmonate : Nat
  aufgeschoben : Bool
  teilpension : Bool
  deriving DecidableEq, Repr

/-- Aufschub (Z 1) oder Bezug (Z 2). -/
inductive Lage where
  | aufschub
  | bezug (b : Bezug)
  deriving DecidableEq, Repr

/-- Der Monat, in dem das Regelpensionsalter erreicht ist. -/
def regelalterMonat (p : Person) : Nat := p.geburt.idx + regelalter p.geschlecht p.geburt

/-- Das Kalenderjahr, dessen Zahl von Versicherungsmonaten gilt: Pensionsantritt, nach Aufschub das Erreichen des Regelpensionsalters.
    @key 10004570/p105a/abs1/z2/s1/satz3 -/
def jahrDerAnzahl (p : Person) (b : Bezug) : Nat :=
  if b.aufgeschoben then regelalterMonat p / 12 else b.antritt / 12

/-- Auf die erforderliche Zahl fehlende Versicherungsmonate. -/
def fehlendeMonate (p : Person) (b : Bezug) : Nat :=
  erforderlicheMonate p.geschlecht (jahrDerAnzahl p b) - b.versicherungsmonate

/-- § 124b Z 500 Satz 3 und Z 514: Wer die Pension vor dem 1. Juli 2026 angetreten hat, kann fehlende Monate ohne Sechsmonatsgrenze
    nachholen; bei Antritt nach dem 30. Juni 2026 höchstens sechs.
    @key 10004570/p105a/abs1/z2/s1/satz4 -/
def nachholenMoeglich (antritt fehlend : Nat) : Bool :=
  decide (antritt < datum 2026 7) || decide (fehlend ≤ 6)

/-- § 105a Abs 1 Z 2 Satz 5 und § 124b Z 500 Satz 4: Möglich ab dem Monat, in dem die nach dem Antritt erworbenen Monate einer aktiven,
    vollversicherungspflichtigen Tätigkeit (einschließlich dieses Monats) die fehlende Zahl überschreiten.
    @key 10004570/p105a/abs1/z2/s1/satz5 -/
def nachgeholt (fehlend erworben : Nat) : Bool := decide (fehlend < erworben)

/-- Die Versicherungszeiten der Bezieherin oder des Beziehers im Monat (Teilpension befreit für ihre Dauer).
    @key 10004570/p105a/abs1/z2/satz1
    @key 10004570/p105a/abs1/z2/s1/satz1
    @key 10004570/p105a/abs1/s1 -/
def zeitenErfuellt (p : Person) (b : Bezug) (nachholMonate : Nat) : Bool :=
  b.teilpension || fehlendeMonate p b == 0 ||
    (nachholenMoeglich b.antritt (fehlendeMonate p b) && nachgeholt (fehlendeMonate p b) nachholMonate)

/-- § 105a Abs 1: Liegen im Monat `monat` die Voraussetzungen vor? Erst Einkünfte ab Jänner 2027 (§ 124b Z 500). `nachholMonate`: nach dem
    Pensionsantritt bis einschließlich dieses Monats erworbene Versicherungsmonate einer aktiven, vollversicherungspflichtigen
    Erwerbstätigkeit. Der Antrag ist eine eigene Voraussetzung.
    @key 10004570/p105a/abs1/satz1
    @key 10004570/p105a/abs1/satz4
    @key 10004570/p105a/abs1/z1 -/
def voraussetzungen (p : Person) (l : Lage) (monat nachholMonate : Nat) : Bool :=
  decide (datum 2027 1 ≤ monat) && p.anspruchAlterspension && decide (regelalterMonat p ≤ monat) &&
    match l with
    | .aufschub => true
    | .bezug b => decide (b.antritt ≤ monat) && zeitenErfuellt p b nachholMonate

/-! ## Abs 2 und 3: begünstigte Einkünfte -/

/-- Die Einkunftsarten des § 2 Abs 3; begünstigt können nur Z 1 bis 4 sein. -/
inductive Einkunftsart where
  | landUndForst | selbstaendig | gewerbe | nichtselbstaendig | uebrige
  deriving DecidableEq, Repr

/-- Eine Tätigkeit. `aktiv`: Beurteilung außerhalb der drei genannten Beispiele („insbesondere“). -/
structure Taetigkeit where
  art : Einkunftsart
  fruehereTaetigkeitImBetrieb : Bool
  ueberwiegendVerpachtung : Bool
  kapitalistischerMitunternehmer : Bool
  aktiv : Wertung
  deriving DecidableEq, Repr

/-- § 105a Abs 2: Sind es Einkünfte aus aktiver Erwerbstätigkeit nach § 2 Abs 3 Z 1 bis 4?
    @key 10004570/p105a/abs2/satz1
    @key 10004570/p105a/abs2/satz2
    @key 10004570/p105a/abs2/strich1
    @key 10004570/p105a/abs2/strich2
    @key 10004570/p105a/abs2/strich3 -/
def aktiveErwerbstaetigkeit (t : Taetigkeit) : Wertung :=
  if t.art == .uebrige || t.fruehereTaetigkeitImBetrieb || t.ueberwiegendVerpachtung || t.kapitalistischerMitunternehmer then .nein
  else t.aktiv

/-- Die Einkünfte eines Monats in Cent, mit den nach Abs 3 auszuscheidenden Teilen (jeder Betrag nur einmal). -/
structure Einkuenfte where
  gesamtCent : Nat
  /-- § 67 und § 68, soweit steuerlich begünstigt. -/
  beguenstigteBezuegeCent : Nat
  besondererSteuersatzCent : Nat
  p24abs4OderP37Cent : Nat
  deriving DecidableEq, Repr

/-- § 105a Abs 2 und 3: begünstigte Einkünfte eines Monats in Cent. `none`: nicht bestimmbar (Tätigkeit offen) oder die ausgeschiedenen
    Teile übersteigen den Gesamtbetrag. Vor Vorliegen der Voraussetzungen 0.
    @key 10004570/p105a/abs3/satz1
    @key 10004570/p105a/abs3/strich1
    @key 10004570/p105a/abs3/strich2
    @key 10004570/p105a/abs3/strich3 -/
def beguenstigtCent (vorliegen : Bool) (t : Taetigkeit) (e : Einkuenfte) : Option Nat :=
  let aus := e.beguenstigteBezuegeCent + e.besondererSteuersatzCent + e.p24abs4OderP37Cent
  if e.gesamtCent < aus then none
  else if !vorliegen then some 0
  else match aktiveErwerbstaetigkeit t with
    | .ja => some (e.gesamtCent - aus)
    | .nein => some 0
    | .offen => none

/-! ## Abs 4: Höhe -/

/-- 1 250 Euro in Cent. -/
def hoechstMonatCent : Nat := 125000

/-- Freibetrag im Monat beim Arbeitgeber: höchstens 1 250 Euro und höchstens die begünstigten Einkünfte.
    @key 10004570/p105a/abs4/satz1 -/
def monatsbetragCent (beguenstigtCent : Nat) : Nat := min hoechstMonatCent beguenstigtCent

/-- § 105a Abs 4: In der Veranlagung 1 250 Euro je Monat mit begünstigten Einkünften (Liste: begünstigte Einkünfte je Monat in Cent),
    höchstens die Summe der begünstigten Einkünfte; vom Gesamtbetrag der Einkünfte abzuziehen.
    @key 10004570/p105a/abs4/satz2 -/
def veranlagungCent (monate : List Nat) : Nat :=
  min (hoechstMonatCent * (monate.filter (0 < ·)).length) monate.sum

/-- § 124b Z 500 Satz 2: Abweichendes Wirtschaftsjahr mit Beginn 2026. `imWirtschaftsjahr`: Monate des Jahres 2027, die in dieses
    Wirtschaftsjahr fallen (Erläuterungen), `imKalenderjahr`: Monate des Jahres 2027 mit Voraussetzungen (Wortlaut). Ergeben beide Zählungen
    nicht denselben Betrag, offen. -/
def abweichendesWjCent (imWirtschaftsjahr imKalenderjahr beguenstigtGesamtCent : Nat) : Option Nat :=
  if 12 < imKalenderjahr ∨ imKalenderjahr < imWirtschaftsjahr then none
  else
    let a := min (hoechstMonatCent * imWirtschaftsjahr) beguenstigtGesamtCent
    let b := min (hoechstMonatCent * imKalenderjahr) beguenstigtGesamtCent
    if a = b then some a else none

/-! ## Abs 5: Folgen für Bezieher -/

/-- § 105a Abs 5 Satz 1: Die Folgen treffen Personen nach Abs 1 Z 2, die den Freibetrag in Anspruch nehmen.
    @key 10004570/p105a/abs5/satz1 -/
def bezieherMitFreibetrag (l : Lage) (inAnspruch : Bool) : Bool :=
  inAnspruch && match l with
    | .aufschub => false
    | .bezug _ => true

/-- § 105a Abs 5 Z 1: Verkehrsabsetzbetrag in Cent. Bei Personen nach Z 2 mit Freibetrag und ganzjähriger Pension steht er nicht zu; ohne
    ganzjährige Pension offen (Wortlaut: nie; Erläuterungen: nur ganzjährig). § 16 Abs 1 Z 6 (Pendlerpauschale) bleibt.
    @key 10004570/p105a/abs5/z1/satz1
    @key 10004570/p105a/abs5/z1/satz2 -/
def verkehrsabsetzbetragCent (b : EStG.Absetzbetraege.Betraege) (mitFreibetrag pensionGanzjaehrig dienstverhaeltnis pendlerpauschale : Bool)
    (einkommenCent : Nat) : Option Nat :=
  let regulaer := EStG.Absetzbetraege.verkehrsabsetzbetragCent b dienstverhaeltnis pendlerpauschale einkommenCent
  if !mitFreibetrag then some regulaer
  else if pensionGanzjaehrig || regulaer == 0 then some 0
  else none

/-- § 105a Abs 5 Z 2: Gilt der Pflichtveranlagungsgrund des § 41 Abs 1 Z 2 (gleichzeitig mehrere gesondert versteuerte lohnsteuerpflichtige
    Einkünfte)? Bei Freibetrag nur, wenn die begünstigten Einkünfte eines Monats ihn übersteigen.
    @key 10004570/p105a/abs5/z2 -/
def z2Gilt (mitFreibetrag gleichzeitigGesondert : Bool) (monate : List Nat) : Bool :=
  gleichzeitigGesondert && (!mitFreibetrag || monate.any (hoechstMonatCent < ·))

/-- § 41 Abs 1 Z 12 lit m und § 102 Abs 1 Z 2 lit b: Der Arbeitgeber hat den Freibetrag berücksichtigt, obwohl die Voraussetzungen
    fehlten oder der Betrag nicht zustand. -/
def zuUnrechtBeruecksichtigt (beruecksichtigt voraussetzungenLagenVor betragZustehend : Bool) : Bool :=
  beruecksichtigt && (!voraussetzungenLagenVor || !betragZustehend)

/-- § 41 Abs 1 EStG mit § 105a Abs 5 Z 2 und Z 12 lit m, für die Veranlagungsjahre ab 2027; davor unverändert `pflichtveranlagung`. -/
def pflichtveranlagung (jahr : Nat) (t : EStG.Veranlagung.Tatbestaende) (mitFreibetrag litm : Bool) (monate : List Nat) : Bool :=
  if jahr < 2027 then EStG.Veranlagung.pflichtveranlagung t
  else EStG.Veranlagung.pflichtveranlagung
    { t with gleichzeitigGesondert := z2Gilt mitFreibetrag t.gleichzeitigGesondert monate, z12 := t.z12 || litm }

/-- § 105a Abs 5 Z 3 mit § 67 Abs 1: feste Lohnsteuer auf sonstige Bezüge in Zehntausendstel Cent. Bei Freibetrag und begünstigten
    Einkünften aus nichtselbständiger Arbeit fällt auch auf die ersten 620 Euro 6 % an. Nur die Rechnung der festen Sätze: Die Freigrenze
    für das Jahressechstel (§ 67 Abs 1 Satz 3) nennt Abs 5 Z 3 nicht; ist sie nicht überschritten, unterbleibt diese Steuer weiter
    (`Sonderzahlungen`).
    @key 10004570/p105a/abs5/z3 -/
def festSteuerGenau (ohneFreibetrag620 : Bool) (bezugCent : Nat) : Nat :=
  EStG.Sonderzahlungen.festSteuerGenau bezugCent +
    (if ohneFreibetrag620 then 600 * min bezugCent EStG.Sonderzahlungen.stufe1 else 0)

/-! ## Abs 7: beim Arbeitgeber -/

/-- § 105a Abs 7 Satz 1 und § 62 Z 12: Freibetrag bei der Lohnverrechnung nur mit Erklärung auf dem amtlichen Formular und mit Nachweisen.
    @key 10004570/p105a/abs7/satz1
    @key 10004570/p62/z12 -/
def lohnabzugCent (erklaerung nachweise : Bool) (beguenstigtCent : Nat) : Nat :=
  if erklaerung && nachweise then monatsbetragCent beguenstigtCent else 0

/-- § 105a Abs 7 Satz 2: Haftung des Arbeitgebers nach § 82. Ist die Erklärung nicht offensichtlich unrichtig und nach ihr richtig gerechnet,
    haftet er nicht; sonst sagt der Satz nichts Abschließendes (`none`).
    @key 10004570/p105a/abs7/satz2 -/
def haftungNachP82 (offensichtlichUnrichtig richtigNachBekanntem : Bool) : Option Bool :=
  if !offensichtlichUnrichtig && richtigNachBekanntem then some false else none

/-! ## Sätze und Beispiele -/

private def mann : Person := ⟨.maennlich, ⟨1962, 1⟩, true⟩
private def frau : Person := ⟨.weiblich, ⟨1967, 7⟩, true⟩
private def bez (antritt vm : Nat) : Bezug := ⟨antritt, vm, false, false⟩
private def arbeit : Taetigkeit := ⟨.nichtselbstaendig, false, false, false, .ja⟩

/-- Regelpensionsalter: Der Mann (geboren 1962) erreicht es im Jänner 2027; im Dezember 2026 gibt es nichts, ohne Anspruch auch später nichts. -/
theorem regelalter_und_beginn :
    voraussetzungen mann .aufschub (datum 2027 1) 0 = true ∧ voraussetzungen mann .aufschub (datum 2026 12) 0 = false ∧
    voraussetzungen { mann with geburt := ⟨1962, 2⟩ } .aufschub (datum 2027 1) 0 = false ∧
    voraussetzungen { mann with anspruchAlterspension := false } .aufschub (datum 2027 1) 0 = false ∧
    voraussetzungen ⟨.maennlich, ⟨1960, 1⟩, true⟩ .aufschub (datum 2026 12) 0 = false := by decide

/-- Aufschub braucht keine Mindestzeiten; Bezug 480 (Männer), darunter nur mit Nachholen. -/
theorem bezug_braucht_zeiten :
    voraussetzungen mann (.bezug (bez (datum 2027 1) 480)) (datum 2027 1) 0 = true ∧
    voraussetzungen mann (.bezug (bez (datum 2027 1) 479)) (datum 2027 1) 0 = false ∧
    voraussetzungen mann (.bezug (bez (datum 2027 3) 480)) (datum 2027 2) 0 = false ∧
    voraussetzungen mann .aufschub (datum 2027 1) 0 = true := by decide

/-- Die Zahl der Frauen: 408 bis 2027, dann je Jahr 12 mehr bis 480 (2033). -/
theorem frauen_stufen :
    [2027, 2028, 2029, 2030, 2031, 2032, 2033, 2034].map frauenMonate = [408, 420, 432, 444, 456, 468, 480, 480] ∧
    erforderlicheMonate .maennlich 2033 = 480 ∧ erforderlicheMonate .weiblich 2028 = 420 := by decide

/-- **Befund:** Die Zahl des Antrittsjahres bleibt: Wer 2027 mit 408 Monaten in Pension ging, bleibt 2030 berechtigt, obwohl dann für
    neue Antritte 444 gelten. -/
theorem antrittsjahr_bindet :
    voraussetzungen ⟨.weiblich, ⟨1962, 1⟩, true⟩ (.bezug (bez (datum 2027 6) 408)) (datum 2030 1) 0 = true ∧
    voraussetzungen ⟨.weiblich, ⟨1962, 1⟩, true⟩ (.bezug (bez (datum 2030 1) 408)) (datum 2030 1) 0 = false := by decide

/-- **Befund:** Nach Aufschub zählt das Jahr, in dem das Regelpensionsalter erreicht wurde: Die 1967 geborene Frau erreicht es 2031 (456),
    tritt sie erst 2033 an, genügen weiter 456; ohne Aufschub wären es 480. -/
theorem aufschub_friert_ein :
    regelalterMonat frau = datum 2031 7 ∧
    voraussetzungen frau (.bezug ⟨datum 2033 1, 456, true, false⟩) (datum 2033 1) 0 = true ∧
    voraussetzungen frau (.bezug ⟨datum 2033 1, 456, false, false⟩) (datum 2033 1) 0 = false := by decide

/-- **Befund:** Höchstens sechs fehlende Monate lassen sich nachholen; bei drei fehlenden gilt der Freibetrag ab dem vierten Monat. -/
theorem nachholen_bis_sechs :
    voraussetzungen mann (.bezug (bez (datum 2027 1) 477)) (datum 2027 3) 3 = false ∧
    voraussetzungen mann (.bezug (bez (datum 2027 1) 477)) (datum 2027 4) 4 = true ∧
    voraussetzungen mann (.bezug (bez (datum 2027 1) 474)) (datum 2027 7) 7 = true ∧
    voraussetzungen mann (.bezug (bez (datum 2027 1) 473)) (datum 2030 1) 100 = false := by decide

/-- **Befund:** Bei Antritt vor dem 1. Juli 2026 gibt es keine Sechsmonatsgrenze, ab 1. Juli 2026 schon (§ 124b Z 500 und 514). -/
theorem alt_antritt_ohne_grenze :
    voraussetzungen mann (.bezug (bez (datum 2026 6) 430)) (datum 2027 1) 51 = true ∧
    voraussetzungen mann (.bezug (bez (datum 2026 6) 430)) (datum 2027 1) 50 = false ∧
    voraussetzungen mann (.bezug (bez (datum 2026 7) 430)) (datum 2027 1) 51 = false ∧
    voraussetzungen mann (.bezug (bez (datum 2026 7) 474)) (datum 2027 1) 7 = true := by decide

/-- Bei Teilpension entfällt das Erfordernis der Mindestzeiten, nicht das Regelpensionsalter. -/
theorem teilpension_ohne_zeiten :
    voraussetzungen mann (.bezug ⟨datum 2027 1, 0, false, true⟩) (datum 2027 1) 0 = true ∧
    voraussetzungen mann (.bezug ⟨datum 2026 1, 0, false, true⟩) (datum 2026 12) 0 = false ∧
    voraussetzungen { mann with geburt := ⟨1964, 1⟩ } (.bezug ⟨datum 2027 1, 0, false, true⟩) (datum 2027 1) 0 = false := by decide

/-- Aktive Erwerbstätigkeit: jede Ausnahme schließt aus, die Kapitalerträge ohnehin, sonst gilt die Beurteilung. -/
theorem aktiv_ausnahmen :
    aktiveErwerbstaetigkeit arbeit = .ja ∧
    aktiveErwerbstaetigkeit { arbeit with art := .uebrige } = .nein ∧
    aktiveErwerbstaetigkeit { arbeit with fruehereTaetigkeitImBetrieb := true } = .nein ∧
    aktiveErwerbstaetigkeit { arbeit with ueberwiegendVerpachtung := true } = .nein ∧
    aktiveErwerbstaetigkeit { arbeit with kapitalistischerMitunternehmer := true } = .nein ∧
    aktiveErwerbstaetigkeit { arbeit with art := .gewerbe, aktiv := .offen } = .offen ∧
    aktiveErwerbstaetigkeit { arbeit with art := .landUndForst, aktiv := .nein } = .nein := by decide

/-- Sonstige Bezüge, Sondersteuersatz und §§ 24 Abs 4, 37 werden abgezogen; vor den Voraussetzungen nichts, offene Tätigkeit offen. -/
theorem beguenstigt_rechnung :
    beguenstigtCent true arbeit ⟨300000, 20000, 10000, 5000⟩ = some 265000 ∧
    beguenstigtCent false arbeit ⟨300000, 0, 0, 0⟩ = some 0 ∧
    beguenstigtCent true { arbeit with aktiv := .offen } ⟨300000, 0, 0, 0⟩ = none ∧
    beguenstigtCent true { arbeit with aktiv := .nein } ⟨300000, 0, 0, 0⟩ = some 0 ∧
    beguenstigtCent true arbeit ⟨100, 200, 0, 0⟩ = none := by decide

/-- 1 250 Euro je Monat; die Veranlagung rechnet über das Jahr und kann mehr ergeben als die Monatsbeträge. -/
theorem hoehe :
    monatsbetragCent 200000 = 125000 ∧ monatsbetragCent 80000 = 80000 ∧
    veranlagungCent [200000, 50000, 0] = 250000 ∧ monatsbetragCent 200000 + monatsbetragCent 50000 = 175000 ∧
    veranlagungCent (List.replicate 12 1000000) = 1500000 := by decide

/-- Erläuterungen, Beispiel Herr A: neun Monate Einkünfte (33 000 und 12 000 Euro, je Monat zusammengefasst), 11 250 Euro. -/
theorem beispiel_erlaeuterungen :
    veranlagungCent [366667, 366667, 366667, 366667, 366667, 666666, 666666, 666666, 666667] = 1125000 := by decide

/-- **Satz:** Die Veranlagung gewährt nie mehr als die begünstigten Einkünfte und nie mehr als 1 250 Euro je Monat der Liste. -/
theorem veranlagung_nie_ueber_begruenstigten (monate : List Nat) :
    veranlagungCent monate ≤ monate.sum ∧ veranlagungCent monate ≤ hoechstMonatCent * monate.length := by
  refine ⟨Nat.min_le_right _ _, Nat.le_trans (Nat.min_le_left _ _) ?_⟩
  exact Nat.mul_le_mul_left _ (List.length_filter_le _ _)

/-- Abweichendes Wirtschaftsjahr: gleiche Zählungen oder die Einkünfte deckeln beide, sonst offen; unmögliche Eingaben nichts. -/
theorem abweichendes_wj :
    abweichendesWjCent 12 12 10000000 = some 1500000 ∧ abweichendesWjCent 6 12 10000000 = none ∧
    abweichendesWjCent 6 12 500000 = some 500000 ∧ abweichendesWjCent 12 13 1 = none ∧ abweichendesWjCent 7 6 1 = none := by decide

/-- **Befund:** Wer die Pension bezieht und den Freibetrag nimmt, verliert bei ganzjähriger Pension den Verkehrsabsetzbetrag; wer aufschiebt,
    nicht. -/
theorem verkehrsabsetzbetrag_entfaellt :
    verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 (bezieherMitFreibetrag (.bezug (bez 0 0)) true) true true false 2000000
      = some 0 ∧
    verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 (bezieherMitFreibetrag .aufschub true) true true false 2000000
      = some (EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true false 2000000) ∧
    verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 (bezieherMitFreibetrag (.bezug (bez 0 0)) false) true true false 2000000
      = some (EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true false 2000000) ∧
    verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true false true false 2000000 = none ∧
    verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true false false false 2000000 = some 0 ∧
    0 < EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true false 2000000 := by decide

/-- § 41 Abs 1 Z 2 bei Freibetrag erst ab mehr als 1 250 Euro im Monat; Z 12 lit m ab 2027. -/
theorem pflichtveranlagung_folgen :
    pflichtveranlagung 2027 { gleichzeitigGesondert := true } true false [125000, 0] = false ∧
    pflichtveranlagung 2027 { gleichzeitigGesondert := true } true false [125001] = true ∧
    pflichtveranlagung 2027 { gleichzeitigGesondert := true } false false [1] = true ∧
    pflichtveranlagung 2027 { gleichzeitigGesondert := false } true false [999999] = false ∧
    pflichtveranlagung 2027 {} true true [] = true ∧ pflichtveranlagung 2026 {} true true [] = false ∧
    pflichtveranlagung 2026 { gleichzeitigGesondert := true } true false [1] = true ∧
    pflichtveranlagung 2027 { z12 := true } true false [] = true := by decide

/-- Zu Unrecht berücksichtigt: fehlende Voraussetzung oder zu hoher Betrag; ohne Berücksichtigung nie. -/
theorem zu_unrecht :
    zuUnrechtBeruecksichtigt true false true = true ∧ zuUnrechtBeruecksichtigt true true false = true ∧
    zuUnrechtBeruecksichtigt true true true = false ∧ zuUnrechtBeruecksichtigt false false false = false := by decide

/-- **Befund:** Ohne den Freibetrag von 620 Euro kosten die ersten 620 Euro sonstiger Bezüge 37,20 Euro mehr, wenn das Jahressechstel über der Freigrenze liegt. -/
theorem fest_steuer_ohne_620 :
    festSteuerGenau true 62000 = 37200000 ∧ festSteuerGenau false 62000 = 0 ∧ festSteuerGenau true 30000 = 18000000 ∧
    festSteuerGenau true 100000 = festSteuerGenau false 100000 + 37200000 := by decide

/-- Beim Arbeitgeber nur mit Erklärung und Nachweisen; er haftet nicht für eine nicht offensichtlich unrichtige Erklärung. -/
theorem lohnabzug_und_haftung :
    lohnabzugCent true true 200000 = 125000 ∧ lohnabzugCent false true 200000 = 0 ∧ lohnabzugCent true false 200000 = 0 ∧
    haftungNachP82 false true = some false ∧ haftungNachP82 true true = none ∧ haftungNachP82 false false = none := by decide

/-- Ränder: Regelpensionsalter im Jänner 2027, Aufschub mit 455 statt 456 Monaten, alles ausgeschieden, kleinste Einkünfte, Monat ohne
    Einkünfte und der Verkehrsabsetzbetrag mit Pendlerpauschale. -/
theorem afb_raender :
    regelalterMonat mann = datum 2027 1 ∧
    voraussetzungen frau (.bezug ⟨datum 2033 1, 455, true, false⟩) (datum 2033 1) 0 = false ∧
    beguenstigtCent true arbeit ⟨300, 300, 0, 0⟩ = some 0 ∧
    veranlagungCent [1, 1000000] = 250000 ∧ veranlagungCent [1000000, 0] = 125000 ∧
    verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 false false true true 1200000
      = some (EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true true 1200000) ∧
    EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true true 1200000 ≠
      EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2027 true false 1200000 := by decide

/-! Mutation (`tools/mutiere.py`): Zwei Überlebende sind gleichwertig: in `frauenMonate` die Grenze 2027 statt 2028 (408 + 12·0) und in
    `voraussetzungen` `datum 2027 0` statt `datum 2027 1` (in `Nat` derselbe Monat). -/

end AustrianLawLean.EStG.Aktivitaetsfreibetrag
