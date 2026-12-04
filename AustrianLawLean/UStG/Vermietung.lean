import AustrianLawLean.UStG.Steuersatz

/-!
# Umsatzsteuer bei der Vermietung von Grundstücken (UStG § 6 Abs 1 Z 16, § 6 Abs 2, § 10 Abs 2 Z 3, § 12 Abs 3 und 10)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Umsatzsteuergesetz 1994 (Gesetzesnummer
10004873). § 6 (`NOR40273856`), § 10 (`NOR40278068`), § 12 (`NOR40263528`).

Zitate:
* **§ 6 Abs 1 Z 16 UStG** (gekürzt): „Von den unter § 1 Abs. 1 Z 1 fallenden Umsätzen sind
  steuerfrei: […] 16. die Vermietung und Verpachtung von Grundstücken. Nicht befreit sind: – die
  Vermietung (Nutzungsüberlassung) von Grundstücken für Wohnzwecke, sofern kein besonders
  repräsentatives Grundstück für Wohnzwecke vorliegt. Ein besonders repräsentatives Grundstück für
  Wohnzwecke liegt vor, wenn die Anschaffungs- und/oder Herstellungskosten, aktivierungspflichtigen
  Aufwendungen und/oder der Kosten von Großreparaturen für das Grundstück für Wohnzwecke, samt
  Nebengebäuden und sonstigen Bauwerken, innerhalb eines Zeitraums von fünf Jahren ab der
  Anschaffung bzw. des Beginns der Herstellung, mehr als 2 000 000 Euro betragen. Bei Grundstücken,
  die typischerweise zur Vermietung mehrerer Mietgegenstände für Wohnzwecke bestimmt sind (zB
  Zinshaus), ist für die Beurteilung der Kostengrenze auf den einzelnen Mietgegenstand abzustellen.
  – […]; – die Beherbergung in eingerichteten Wohn- und Schlafräumen; – die Vermietung
  (Nutzungsüberlassung) von Räumlichkeiten oder Plätzen für das Abstellen von Fahrzeugen aller Art;“
* **§ 6 Abs 2 UStG** (gekürzt): „Der Unternehmer kann […] einen Umsatz, der nach § 6 Abs. 1 Z 9 lit.
  a, Z 16 oder Z 17 steuerfrei ist, als steuerpflichtig behandeln.“ und „Behandelt der Unternehmer
  einen Umsatz, der nach § 6 Abs. 1 Z 8 lit. h, Z 9 lit. a, Z 16 oder Z 17 steuerfrei ist, als
  steuerpflichtig, unterliegt er dem Steuersatz nach § 10 Abs. 1 bzw. 4.“ und „Der Verzicht auf die
  Steuerbefreiung gemäß § 6 Abs. 1 Z 16 und Z 17 ist nur zulässig, soweit der Leistungsempfänger das
  Grundstück oder einen baulich abgeschlossenen, selbständigen Teil des Grundstücks nahezu
  ausschließlich für Umsätze verwendet, die den Vorsteuerabzug nicht ausschließen. Der Unternehmer
  hat diese Voraussetzung nachzuweisen. Der Verzicht auf die Steuerbefreiung gemäß § 6 Abs. 1 Z 16
  und Z 17 ist bei besonders repräsentativen Grundstücken für Wohnzwecke im Sinne des § 6 Abs. 1 Z 16
  erster Gedankenstrich ausgeschlossen.“
* **§ 10 Abs 2 Z 3 lit a UStG:** „Ist der Steuersatz nach Abs. 1a nicht anzuwenden, ermäßigt sich die
  Steuer auf 10% für […] 3. a) die Vermietung (Nutzungsüberlassung) von Grundstücken für Wohnzwecke,
  ausgenommen eine als Nebenleistung erbrachte Lieferung von Wärme;“
* **§ 12 Abs 3 Z 1 und 2 UStG:** „Vom Vorsteuerabzug sind ausgeschlossen: 1. Die Steuer für die
  Lieferungen und die Einfuhr von Gegenständen, soweit der Unternehmer diese Gegenstände zur
  Ausführung steuerfreier Umsätze verwendet, 2. die Steuer für sonstige Leistungen, soweit der
  Unternehmer diese sonstigen Leistungen zur Ausführung steuerfreier Umsätze in Anspruch nimmt;“
* **§ 12 Abs 10 UStG** (gekürzt): „Ändern sich bei einem Gegenstand, den der Unternehmer in seinem
  Unternehmen als Anlagevermögen verwendet oder nutzt, in den auf das Jahr der erstmaligen
  Verwendung folgenden vier Kalenderjahren die Verhältnisse, die im Kalenderjahr der erstmaligen
  Verwendung für den Vorsteuerabzug maßgebend waren (Abs. 3 oder Art. 12 Abs. 5), so ist für jedes
  Jahr der Änderung ein Ausgleich durch eine Berichtigung des Vorsteuerabzuges durchzuführen. […] Bei
  Grundstücken (einschließlich der aktivierungspflichtigen Aufwendungen und der Kosten von
  Großreparaturen) tritt an die Stelle des Zeitraumes von vier Kalenderjahren ein solcher von
  neunzehn Kalenderjahren, […] Bei der Berichtigung, die jeweils für das Jahr der Änderung zu
  erfolgen hat, ist für jedes Jahr der Änderung von einem Fünftel, […] und bei sonstigen Grundstücken
  (einschließlich der aktivierungspflichtigen Aufwendungen und der Kosten von Großreparaturen) von
  einem Zwanzigstel der gesamten auf den Gegenstand, die Aufwendungen oder die Kosten entfallenden
  Vorsteuer auszugehen;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "UStG 1994 §6 Abs1 Z16" --gericht Vwgh` (35 Treffer, die ersten zehn
gesehen).
* **VwGH 16. 3. 2022, Ra 2019/13/0090** (ECLI:AT:VWGH:2022:RA2019130090.L02): „Soweit Österreich für
  viele Bereiche der Vermietung das Mitgliedstaatenwahlrecht dahingehend ausgeübt hat, dass die
  Vermietung ein mehrwertsteuerpflichtiger Vorgang ist, stellt der mit der Vermietung verbundene
  Vorsteuerabzug für sich keinen Steuervorteil dar, […]“. Das stützt, dass beim steuerpflichtig
  behandelten Mietumsatz der Vorsteuerabzug zusteht (`wohnung_mit_vorsteuerabzug`).

## Befunde

* **Wohnungen sind steuerpflichtig, nicht befreit (`wohnung_mit_vorsteuerabzug`):** Die Vermietung für
  Wohnzwecke ist nach Z 16 ausdrücklich nicht befreit; sie unterliegt 10 Prozent (§ 10 Abs 2 Z 3
  lit a) und berechtigt zum Vorsteuerabzug, unabhängig davon, ob optiert wird. Eine Option geht
  deshalb bei der Wohnung ins Leere (`option_nur_bei_befreiung`).
* **Geschäftsraum ist befreit, Option nur mit vorsteuerabzugsberechtigtem Mieter
  (`option_nur_mit_vorsteuerberechtigtem_mieter`, `geschaeftsraum_mit_und_ohne_option`):** Ohne
  Option ist die Vermietung steuerfrei und der Vorsteuerabzug ausgeschlossen (§ 12 Abs 3 Z 1 und 2);
  mit zulässiger Option 20 Prozent und voller Vorsteuerabzug. Ist der Mieter nicht (nahezu
  ausschließlich) zum Vorsteuerabzug berechtigt, ist der Verzicht unzulässig und wirkungslos.
* **Die Option kostet nie Vorsteuerabzug (`option_nie_schlechter_bei_vorsteuer`):** Wer ohne Option
  Vorsteuer abziehen kann, kann es mit Option auch.
* **Repräsentative Wohnungen (`repraesentativ_befreit_ohne_option`):** Wohnungen, deren Kosten innerhalb
  von fünf Jahren mehr als 2 000 000 Euro betragen, sind befreit und ohne Option; genau 2 000 000 Euro
  genügen nicht (`kostengrenze_rand`). Bei einem Zinshaus zählt jeder Mietgegenstand einzeln.
* **Vorsteuer wird 19 Jahre nachgerechnet (`berichtigung_hoechstens_ein_zwanzigstel`):** Ändert sich bei
  einem Grundstück die Verwendung (etwa Ende der Option), sind in den 19 Kalenderjahren nach dem Jahr
  der erstmaligen Verwendung je ein Zwanzigstel der Vorsteuer nachzuzahlen oder rückzufordern; das
  Jahr der erstmaligen Verwendung selbst und das 20. Jahr danach nicht.

**Annahmen:** (1) Beträge in Cent, Steuer abgerundet (wie `UStG.Steuersatz`). (2) „Nahezu
ausschließlich“ ist keine Prozentgrenze im Gesetzestext; ob der Mieter diese Voraussetzung erfüllt, ist
Eingabe. (3) Der Steuersatz für Stellplätze ist mangels eigener Regelung in Abs 2 und 3 der Normalsatz;
die Nebenleistung eines Stellplatzes zur Wohnung ist nicht modelliert. (4) Die Berichtigung rechnet mit
dem Verhältnis „Abzug oder kein Abzug“; Teilverwendungen (anteiliger Abzug) sind nicht modelliert.

## Nicht modelliert

* Weitere Ausnahmen von Z 16 (Betriebsvorrichtungen, Camping, kurzfristige Vermietung bis 14 Tage),
  Z 17 (Wohnungseigentümergemeinschaft), Kleinunternehmer (§ 6 Abs 1 Z 27, siehe
  `UStG.Kleinunternehmer`), die übrigen Voraussetzungen des Vorsteuerabzugs (§ 12 Abs 1, Rechnung,
  siehe `UStG.Vorsteuer`), Vorsteuerberichtigung nach Abs 11 und 12, Lieferung von Grundstücken
  (Z 9 lit a), Gebäude- und Bauherrenregelung, Wärmelieferung als Nebenleistung.
* Ob eine Zuordnung des Grundstücks zum Unternehmen vorliegt (§ 12 Abs 2), die Kleinbetragsrechnung
  und die Zeitpunkte der Voranmeldung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UStG.Vermietung

open Steuersatz (Satz)

/-! ## Nutzung und Befreiung -/

/-- Art der Nutzung des vermieteten Grundstücks (Auszug aus § 6 Abs 1 Z 16). -/
inductive Nutzung where
  /-- Vermietung für Wohnzwecke (kein besonders repräsentatives Grundstück). -/
  | wohnzwecke
  /-- Vermietung für Wohnzwecke, aber besonders repräsentatives Grundstück (Kosten über
      2 000 000 Euro je Mietgegenstand). -/
  | wohnzweckeRepraesentativ
  /-- Geschäftsraum, Büro, Lokal (nicht in den Ausnahmen der Z 16 genannt). -/
  | geschaeftsraum
  /-- Räumlichkeiten oder Plätze zum Abstellen von Fahrzeugen. -/
  | stellplatz
  /-- Beherbergung in eingerichteten Wohn- und Schlafräumen. -/
  | beherbergung
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 16 erster Gedankenstrich: Kostengrenze für besonders repräsentative Grundstücke,
    2 000 000 Euro in Cent. -/
def kostengrenze : Nat := 200000000

/-- Die Nutzung einer Wohnung nach den Kosten innerhalb von fünf Jahren, je Mietgegenstand (Cent):
    „mehr als 2 000 000 Euro“ ist repräsentativ. -/
def wohnnutzung (kostenJeMietgegenstand : Nat) : Nutzung :=
  if kostengrenze < kostenJeMietgegenstand then .wohnzweckeRepraesentativ else .wohnzwecke

/-- Behandlung des Mietumsatzes. -/
inductive Behandlung where
  /-- Steuerfrei nach § 6 Abs 1 Z 16 (Vorsteuerabzug ausgeschlossen, § 12 Abs 3). -/
  | steuerfrei
  /-- Steuerpflichtig mit dem Satz. -/
  | steuerpflichtig (satz : Satz)
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 16 mit § 10: Behandlung ohne Option. Nicht befreit sind Wohnzwecke (außer
    repräsentativ, 10 Prozent nach § 10 Abs 2 Z 3 lit a), Beherbergung (10 Prozent, Z 3 lit c) und
    Stellplätze (Normalsatz nach § 10 Abs 1); befreit sind repräsentative Wohnungen und der
    Geschäftsraum. -/
def grundbehandlung : Nutzung → Behandlung
  | .wohnzwecke => .steuerpflichtig .zehn
  | .wohnzweckeRepraesentativ => .steuerfrei
  | .geschaeftsraum => .steuerfrei
  | .stellplatz => .steuerpflichtig .normal
  | .beherbergung => .steuerpflichtig .zehn

/-- § 6 Abs 2 Satz 5 bis 7: Der Verzicht auf die Befreiung ist zulässig, wenn der Umsatz nach Z 16
    steuerfrei ist, der Mieter das Grundstück nahezu ausschließlich für Umsätze verwendet, die den
    Vorsteuerabzug nicht ausschließen (`mieterVorsteuerberechtigt`, Eingabe), und es sich nicht um ein
    besonders repräsentatives Grundstück für Wohnzwecke handelt. -/
def optionZulaessig (n : Nutzung) (mieterVorsteuerberechtigt : Bool) : Bool :=
  decide (grundbehandlung n = .steuerfrei) && decide (n ≠ .wohnzweckeRepraesentativ) &&
    mieterVorsteuerberechtigt

/-- Behandlung des Mietumsatzes bei erklärter Option (`optiert`). Ein zulässiger Verzicht führt zum
    Satz nach § 10 Abs 1 (§ 6 Abs 2 Satz 4), ein unzulässiger ist wirkungslos. -/
def behandlung (n : Nutzung) (optiert mieterVorsteuerberechtigt : Bool) : Behandlung :=
  match grundbehandlung n with
  | .steuerfrei =>
      if optiert && optionZulaessig n mieterVorsteuerberechtigt then .steuerpflichtig .normal
      else .steuerfrei
  | b => b

/-- § 12 Abs 3 Z 1 und 2 mit Abs 1: Steht der Vorsteuerabzug (dem Grunde nach) zu? Beim
    steuerpflichtigen Umsatz ja, beim steuerfreien nein. -/
def vorsteuerabzug : Behandlung → Bool
  | .steuerfrei => false
  | .steuerpflichtig _ => true

/-! ## Berichtigung des Vorsteuerabzugs (§ 12 Abs 10) -/

/-- § 12 Abs 10 Satz 3: Bei Grundstücken beträgt der Zeitraum nach dem Jahr der erstmaligen Verwendung
    neunzehn Kalenderjahre. -/
def berichtigungsjahre : Nat := 19

/-- Liegt das Jahr `jahr` innerhalb der neunzehn Kalenderjahre, die auf das Jahr `erst` der erstmaligen
    Verwendung folgen? -/
def imBerichtigungszeitraum (erst jahr : Nat) : Bool :=
  decide (erst < jahr) && decide (jahr ≤ erst + berichtigungsjahre)

/-- § 12 Abs 10: Berichtigung (Cent) für das Jahr `jahr`. Ein Zwanzigstel der gesamten Vorsteuer je Jahr
    der Änderung. Positiv: zusätzlicher Vorsteuerabzug (im Erstjahr kein Abzug, jetzt Abzug), negativ:
    Rückzahlung (im Erstjahr Abzug, jetzt keiner); null ohne Änderung oder außerhalb des Zeitraums. -/
def berichtigung (vorsteuer erst jahr : Nat) (abzugImErstjahr abzugImJahr : Bool) : Int :=
  if imBerichtigungszeitraum erst jahr then
    if abzugImErstjahr && !abzugImJahr then -Int.ofNat (vorsteuer / 20)
    else if !abzugImErstjahr && abzugImJahr then Int.ofNat (vorsteuer / 20)
    else 0
  else 0

/-! ## Sätze -/

/-- Befund (Wohnung): Die Wohnungsmiete ist steuerpflichtig mit 10 Prozent und berechtigt zum
    Vorsteuerabzug, mit und ohne Option, ob der Mieter vorsteuerabzugsberechtigt ist oder nicht. -/
theorem wohnung_mit_vorsteuerabzug (o m : Bool) :
    behandlung .wohnzwecke o m = .steuerpflichtig .zehn ∧
    vorsteuerabzug (behandlung .wohnzwecke o m) = true := by
  cases o <;> cases m <;> decide

/-- Befund: Eine Option gibt es nur, wo die Vermietung nach Z 16 befreit ist; für die Wohnung (nicht
    repräsentativ), die Beherbergung und den Stellplatz ist sie nie zulässig. -/
theorem option_nur_bei_befreiung (m : Bool) :
    optionZulaessig .wohnzwecke m = false ∧ optionZulaessig .beherbergung m = false ∧
    optionZulaessig .stellplatz m = false := by
  cases m <;> decide

/-- Befund (Geschäftsraum, Option): Ohne Option steuerfrei und kein Vorsteuerabzug; mit Option und
    vorsteuerabzugsberechtigtem Mieter 20 Prozent und Vorsteuerabzug; mit Option, aber nicht
    berechtigtem Mieter ist die Option wirkungslos. -/
theorem geschaeftsraum_mit_und_ohne_option :
    behandlung .geschaeftsraum false true = .steuerfrei ∧
    vorsteuerabzug (behandlung .geschaeftsraum false true) = false ∧
    behandlung .geschaeftsraum true true = .steuerpflichtig .normal ∧
    vorsteuerabzug (behandlung .geschaeftsraum true true) = true ∧
    behandlung .geschaeftsraum true false = .steuerfrei := by
  decide

/-- Befund: Ohne einen (nahezu ausschließlich) vorsteuerabzugsberechtigten Mieter ist der Verzicht
    unzulässig und ändert nichts, bei jeder Nutzung. -/
theorem option_nur_mit_vorsteuerberechtigtem_mieter (n : Nutzung) (o : Bool) :
    behandlung n o false = grundbehandlung n := by
  cases n <;> cases o <;> decide

/-- Befund: Besonders repräsentative Wohnungen sind befreit, und eine Option ist ausgeschlossen,
    auch wenn der Mieter vorsteuerabzugsberechtigt ist. -/
theorem repraesentativ_befreit_ohne_option (o m : Bool) :
    behandlung .wohnzweckeRepraesentativ o m = .steuerfrei := by
  cases o <;> cases m <;> decide

/-- Kostengrenze: „mehr als“ 2 000 000 Euro; genau 2 000 000 Euro genügen nicht. -/
theorem kostengrenze_rand :
    wohnnutzung 200000000 = .wohnzwecke ∧ wohnnutzung 200000001 = .wohnzweckeRepraesentativ ∧
    wohnnutzung 0 = .wohnzwecke := by
  decide

/-- Befund: Die Option kostet nie Vorsteuerabzug. Wer ohne Option Vorsteuer abziehen kann, kann es
    mit Option auch, bei jeder Nutzung und jedem Mieter. -/
theorem option_nie_schlechter_bei_vorsteuer (n : Nutzung) (m : Bool) :
    vorsteuerabzug (behandlung n false m) = true → vorsteuerabzug (behandlung n true m) = true := by
  cases n <;> cases m <;> decide

set_option linter.unusedSimpArgs false in
/-- Befund (§ 12 Abs 10): Der Betrag der Berichtigung eines Jahres ist nie größer als ein Zwanzigstel
    der Vorsteuer (Betrag ohne Vorzeichen). Im Jahr der erstmaligen Verwendung und davor sowie mehr
    als 19 Jahre danach gibt es keine Berichtigung (null). -/
theorem berichtigung_hoechstens_ein_zwanzigstel (v e j : Nat) (a b : Bool) :
    (berichtigung v e j a b).natAbs ≤ v / 20 ∧
    ((j ≤ e ∨ e + 19 < j) → berichtigung v e j a b = 0) := by
  constructor
  · unfold berichtigung
    split
    · cases a <;> cases b <;>
        simp only [Bool.false_and, Bool.true_and, Bool.not_true, Bool.not_false, Bool.and_false,
          Bool.and_true, Bool.false_eq_true, ↓reduceIte, Int.natAbs_neg,
          Int.natAbs_zero, Nat.zero_le] <;> exact Nat.le_refl _
    · simp
  · intro h
    have : imBerichtigungszeitraum e j = false := by
      unfold imBerichtigungszeitraum berichtigungsjahre
      rcases h with h | h
      · have h' : ¬ e < j := by omega
        simp [h']
      · have h' : ¬ j ≤ e + 19 := by omega
        simp [h']
    simp [berichtigung, this]

/-- Nicht-Leerheit der Berichtigung, mit beiden Richtungen und den Rändern des Zeitraums: Bei
    20 000 Euro Vorsteuer sind es 1 000 Euro je Jahr. Rückzahlung im 5. Jahr nach Beginn der
    Verwendung (Ende der Option); zusätzlicher Abzug bei Beginn der Option; im Jahr der erstmaligen
    Verwendung (2026) und im 20. Jahr danach (2046) keine Berichtigung, im 19. Jahr (2045) noch. -/
theorem berichtigung_beispiele :
    berichtigung 2000000 2026 2031 true false = -100000 ∧
    berichtigung 2000000 2026 2031 false true = 100000 ∧
    berichtigung 2000000 2026 2031 true true = 0 ∧
    berichtigung 2000000 2026 2026 true false = 0 ∧
    berichtigung 2000000 2026 2045 true false = -100000 ∧
    berichtigung 2000000 2026 2046 true false = 0 := by
  decide

/-- Beispiel Wohnung und Büro: 1 000 Euro Wohnungsmiete netto bringen 100 Euro Umsatzsteuer
    (10 Prozent), 1 000 Euro Büromiete mit Option 200 Euro (20 Prozent). -/
theorem beispiel_miete_steuer :
    Steuersatz.steuer .zehn 100000 = 10000 ∧ Steuersatz.steuer .normal 100000 = 20000 := by
  decide

end AustrianLawLean.UStG.Vermietung
