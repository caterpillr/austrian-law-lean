import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsrat: Wann gibt es einen, wie viele Mitglieder, wer wird freigestellt (§§ 33, 36, 40, 49, 50, 117, 123 ArbVG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 33 (`NOR40047754`), § 36 (`NOR12097004`), § 40 (`NOR40091855`), § 49 (`NOR40229114`), § 50 (`NOR40123089`),
§ 117 (`NOR40123102`), § 123 (`NOR40123103`).

Zitate:
* **§ 40 Abs 1 ArbVG:** „In jedem Betrieb, in dem dauernd mindestens fünf stimmberechtigte (§ 49 Abs. 1) Arbeitnehmer beschäftigt
  werden, sind nach Maßgabe der folgenden Bestimmungen von der Arbeitnehmerschaft Organe zu bilden. Bei der Berechnung dieser Zahl haben
  Heimarbeiter und die gemäß § 53 Abs. 3 Z 1 vom passiven Wahlrecht zum Betriebsrat ausgeschlossenen Familienangehörigen des
  Betriebsinhabers außer Betracht zu bleiben.“
* **§ 40 Abs 2 und 3 ArbVG** (gekürzt): „Erfüllt sowohl die Gruppe der Arbeiter als auch die Gruppe der Angestellten (§ 41 Abs. 3) die
  Voraussetzungen des Abs. 1, so sind folgende Organe zu bilden: […] 4. die Betriebsräte der Arbeiter und der Angestellten; […]“ und
  „Erfüllt nur eine Gruppe die Voraussetzungen des Abs. 1, erfüllen sie beide Gruppen nur in ihrer Gesamtheit oder beschließen die
  Gruppenversammlungen in getrennten Abstimmungen die Bildung eines gemeinsamen Betriebsrates, so sind folgende Organe zu bilden: […]
  3. der Betriebsrat; […]“
* **§ 49 Abs 1 ArbVG:** „In der Betriebs(Gruppen-, Betriebshaupt)versammlung ist jeder betriebs(gruppen)zugehörige Arbeitnehmer ohne
  Unterschied der Staatsbürgerschaft stimmberechtigt, der das 16. Lebensjahr vollendet hat und am Tage der Betriebsversammlung im Betrieb
  beschäftigt ist.“
* **§ 49 Abs 2 ArbVG** (Auszug): „Beschlüsse über die Bildung eines gemeinsamen Betriebsrates im Sinne des § 40 Abs. 3 bedürfen der
  Mehrheit von zwei Drittel der für die Wahl des jeweiligen Gruppenbetriebsrates aktiv Wahlberechtigten.“
* **§ 50 Abs 1 ArbVG:** „Der Betriebsrat besteht in Betrieben (Arbeitnehmergruppen) mit fünf bis neun Arbeitnehmern aus einer Person,
  mit zehn bis neunzehn Arbeitnehmern aus zwei Mitgliedern, mit zwanzig bis fünfzig Arbeitnehmern aus drei Mitgliedern, mit
  einundfünfzig bis hundert Arbeitnehmern aus vier Mitgliedern. In Betrieben (Arbeitnehmergruppen) mit mehr als hundert Arbeitnehmern
  erhöht sich für je weitere hundert Arbeitnehmer, in Betrieben mit mehr als tausend Arbeitnehmern für je weitere vierhundert
  Arbeitnehmer die Zahl der Mitglieder des Betriebsrates um ein Mitglied. Bruchteile von hundert bzw. vierhundert werden für voll
  gerechnet.“
* **§ 50 Abs 2 ArbVG:** „Die Zahl der Mitglieder eines Betriebsrates bestimmt sich nach der Zahl der am Tage der Betriebsversammlung
  zur Wahl des Wahlvorstandes im Betrieb beschäftigten Arbeitnehmer. Eine spätere Änderung der Zahl der Arbeitnehmer ist auf die Zahl
  der Mitglieder des Betriebsrates ohne Einfluß.“
* **§ 36 Abs 1 ArbVG:** „Arbeitnehmer im Sinne des II. Teiles sind alle im Rahmen eines Betriebes beschäftigten Personen einschließlich
  der Lehrlinge und der Heimarbeiter ohne Unterschied des Alters.“
* **§ 117 Abs 1 und 2 ArbVG:** „Auf Antrag des Betriebsrates sind in Betrieben mit mehr als 150 Arbeitnehmern ein, in Betrieben mit
  mehr als 700 Arbeitnehmern zwei und in Betrieben mit mehr als 3 000 Arbeitnehmern drei Mitglieder des Betriebsrates und für je
  weitere dreitausend Arbeitnehmer ein weiteres Mitglied des Betriebsrates von der Arbeitsleistung unter Fortzahlung des Entgeltes
  freizustellen.“ und „In Betrieben, in denen getrennte Betriebsräte der Arbeiter und der Angestellten zu wählen sind, gelten die in
  Abs. 1 angeführten Zahlen für die betreffenden Arbeitnehmergruppen.“
* **§ 123 Abs 1 und 3 ArbVG** (Auszug): „In jedem Betrieb, in dem dauernd mindestens fünf jugendliche Arbeitnehmer beschäftigt werden,
  sind folgende Organe zu bilden: 1. Die Jugendversammlung; 2. der Wahlvorstand für die Wahl des Jugendvertrauensrates; 3. der
  Jugendvertrauensrat. Bei der Berechnung dieser Zahl ist § 40 Abs. 1 zweiter Satz sinngemäß anzuwenden.“ und „Jugendliche Arbeitnehmer
  im Sinne dieses Hauptstückes sind Arbeitnehmer einschließlich Heimarbeiter, die das 18. Lebensjahr noch nicht vollendet haben, sowie
  Lehrlinge, die das 21. Lebensjahr noch nicht vollendet haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): OGH-Rechtssätze zu §§ 40, 50 und 120 ArbVG (Justiz).

* **OGH RS0051100** (ECLI:AT:OGH0002:1986:RS0051100): »Die Pflicht, Belegschaftsorgane zu bilden, trifft nicht den Betriebsinhaber,
  sondern die Arbeiterschaft des Unternehmens. Die Rechte der Arbeitnehmer sind, wenn ein Betriebsrat nicht besteht, durch § 107 ArbVG
  geschützt.« Daher gibt das Modell nur an, ob Organe zu bilden sind (`organeZuBilden`), nicht, dass der Betriebsinhaber etwas
  schuldet.
* **OGH RS0133402** (ECLI:AT:OGH0002:2020:RS0133402): überlassene Arbeitnehmer seien »ohne Erfordernis einer
  Mindestbeschäftigungsdauer auch Arbeitnehmer des Beschäftigungsbetriebs iSd § 36 ArbVG« und bei der Berechnung nach § 50 ArbVG
  einzubeziehen. Im Modell: `ueberlassenerArbeitnehmer`.
* **OGH RS0120847** (ECLI:AT:OGH0002:2006:RS0120847): § 62 ArbVG zähle die Endigungsgründe der Tätigkeitsdauer taxativ auf; das »Herabsinken der Anzahl der Arbeitnehmer unter fünf Personen« beende die Tätigkeitsdauer nicht (siehe `ArbVG.Wahlrecht`).

## Spannungen

### Überlassene Arbeitnehmer zählen mit, obwohl § 40 Abs 1 von „beschäftigt werden“ spricht
**Art:** Höchstgericht

**Wortlaut:** § 36 Abs 1 ArbVG: „alle im Rahmen eines Betriebes beschäftigten Personen“; ob eine überlassene Arbeitskraft darunter
fällt, sagt der Wortlaut nicht ausdrücklich (`NOR12097004`).

**Rechtsprechung:** OGH, RS0133402: Überlassene Arbeitnehmer sind „ohne Erfordernis einer Mindestbeschäftigungsdauer auch
Arbeitnehmer des Beschäftigungsbetriebs iSd § 36 ArbVG“ und werden nach § 50 ArbVG mitgezählt.

**Modell:** `ueberlassenerArbeitnehmer` setzt `arbeitnehmer := ja`; `dauernd` bleibt ein Parameter der Person. Der Rechtssatz betrifft
ausdrücklich § 50; dass er auch für die Schwelle des § 40 Abs 1 gilt, ist im Modell als Annahme übernommen.

## Befunde

* **Schwelle fünf (`organeZuBilden_vier_fuenf`):** Mit vier gezählten Arbeitnehmern sind keine Organe zu bilden, mit fünf schon (§ 40
  Abs 1). Die Pflicht trifft die Arbeitnehmerschaft, nicht den Betriebsinhaber (RS0051100).
* **Heimarbeiter und ausgeschlossene Familienangehörige zählen nicht (`heimarbeiter_zaehlt_nicht`):** § 40 Abs 1 zweiter Satz. Für
  die Jugendvertretung gilt das „sinngemäß“ (`jugendvertretung_heimarbeiter_zaehlt_nicht`), obwohl § 123 Abs 3 Heimarbeiter in den
  Begriff „jugendliche Arbeitnehmer“ einbezieht: Abs 3 sagt, wer jugendlich ist, Abs 1 zweiter Satz, wen man bei der Zahl nicht
  mitrechnet.
* **Stimmberechtigung ab 16 (`unter_sechzehn_zaehlt_nicht`):** Wer am Tag der Betriebsversammlung das 16. Lebensjahr noch nicht
  vollendet hat, zählt für die Schwelle des § 40 Abs 1 nicht (Verweis auf § 49 Abs 1), wohl aber für die Jugendvertretung
  (`jugendvertretung_unter_sechzehn_zaehlt`).
* **Mitgliederzahl (`mitgliederzahl_hundert_bruchteile`, `mitgliederzahl_vierhundert_bruchteile`):** Die Staffel steht als Funktion
  `mitgliederzahl`; die beiden Sätze weisen nach, dass sie der Staffel des § 50 Abs 1 (je weitere hundert bzw. vierhundert Arbeitnehmer ein weiteres Mitglied, Bruchteile
  werden für voll gerechnet) entspricht. Grenzen beidseitig in `mitgliederzahl_grenzen`.
* **Stichtag (`mitgliederzahl_stichtag`):** Maßgeblich ist die Zahl am Tag der Betriebsversammlung zur Wahl des Wahlvorstandes; spätere
  Änderungen ändern die Mitgliederzahl nicht (§ 50 Abs 2).
* **Getrennte oder gemeinsame Betriebsräte (`organisation_beide_gruppen`, `organisation_nur_eine_gruppe`):** Erfüllen beide Gruppen
  für sich die Schwelle, gibt es getrennte Betriebsräte, es sei denn, die Gruppenversammlungen beschließen einen gemeinsamen
  (Zweidrittelmehrheit, § 49 Abs 2). Dieser Beschluss ist ein Parameter ohne Voreinstellung; `offen` bleibt `offen`
  (`organisation_ohne_beschluss_offen`).
* **Freistellung (`freistellung_grenzen`):** Mehr als 150, 700 und 3 000 Arbeitnehmer: ein, zwei, drei Mitglieder. Bei getrennten
  Betriebsräten zählt jede Gruppe für sich (`freistellung_getrennt_je_gruppe`).

**Annahmen:** Das Alter wird am Tag der Betriebsversammlung gemessen. „Dauernd“ (§ 40 Abs 1), die Arbeitnehmereigenschaft (§ 36 Abs 2:
Organmitglieder, leitende Angestellte und andere gelten nicht als Arbeitnehmer) und der Beschluss über einen gemeinsamen Betriebsrat sind
unbestimmt bzw. Tatsachen und stehen als `Wertung` im Sachverhalt, ohne Voreinstellung. Nicht entschiedene Fälle bleiben `offen`.
Die Zahl der Mitglieder wird mit der Zahl der Arbeitnehmer am Stichtag berechnet, wie sie der Aufrufer angibt. Für „für je weitere
dreitausend“ (§ 117 Abs 1) wird ab der Schwelle von 3 000 in vollen Dreitausendern gezählt, also bei 6 000 das vierte freigestellte
Mitglied; das Gesetz regelt anders als § 50 Abs 1 keine Bruchteile, deshalb gibt `freistellungMindestens` nur die Untergrenze nach dem
Wortlaut an. Ob die Zählung bei 6 000 oder erst bei 6 001 beginnt, sagt der Wortlaut nicht ausdrücklich.

## Nicht modelliert

* Gruppenzugehörigkeit nach § 41 Abs 3 (die Gruppe wird als Sachverhalt angegeben), Geltungsbereich (§ 33 Abs 2: Land- und Forstwirtschaft, Behörden, private
  Haushalte u. a.) und die übrigen Ausnahmen des § 36 Abs 2, soweit sie in der Wertung `arbeitnehmer` stecken.
* Freistellung auf Antrag: der Antrag selbst und die Entgeltfortzahlung (RS0051375). § 117 Abs 3 bis 6 steht in `ArbVG.Betriebsratsmandat115`, die
  zu bildenden Organe und die Beschlüsse in `ArbVG.OrganBildung40`.
* Das Zahlenverhältnis nach § 50 Abs 1 bei einem Betrieb ohne Gruppen mit weniger als fünf Arbeitnehmern (kein Betriebsrat).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 36, 40, 49, 50, 117, 123 ArbVG | `organeZuBilden_vier_fuenf`, `mitgliederzahl_grenzen`, `mitgliederzahl_hundert_bruchteile`, `mitgliederzahl_vierhundert_bruchteile`, `freistellung_grenzen`

namespace AustrianLawLean.ArbVG.Betriebsrat

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gruppe im Betrieb (§ 40 Abs 2 und 3 ArbVG; die Abgrenzung steht in § 41 Abs 3 und ist hier ein Sachverhalt). -/
inductive BrGruppe where
  | arbeiter
  | angestellter
  deriving DecidableEq, Repr

/-- Eine beschäftigte Person für die Zählung der Schwellen. Die Tatsachen haben keine Voreinstellung; die unbestimmten Begriffe
(Arbeitnehmereigenschaft nach § 36 Abs 2, „dauernd“ nach § 40 Abs 1) stehen als `Wertung`. -/
structure BrPerson where
  /-- Alter in vollendeten Lebensjahren am Tag der Betriebsversammlung (§ 49 Abs 1). -/
  alter : Nat
  /-- Gruppe der Person (Arbeiter oder Angestellter). -/
  gruppe : BrGruppe
  /-- Lehrling (für die Jugendvertretung, § 123 Abs 3). -/
  lehrling : Bool
  /-- Heimarbeiter (zählt bei § 40 Abs 1 und § 123 Abs 1 nicht mit). -/
  heimarbeiter : Bool
  /-- Familienangehöriger des Betriebsinhabers, der nach § 53 Abs 3 Z 1 vom passiven Wahlrecht ausgeschlossen ist. -/
  ausgeschlossenerFamilienangehoeriger : Bool
  /-- Arbeitnehmer im Sinn des § 36 (Ausnahmen in Abs 2 sind eine Wertung). -/
  arbeitnehmer : Wertung
  /-- Dauernd beschäftigt (§ 40 Abs 1). -/
  dauernd : Wertung
  deriving DecidableEq, Repr

/-- Überlassener Arbeitnehmer: gilt nach OGH RS0133402 ohne Mindestbeschäftigungsdauer als Arbeitnehmer des Beschäftigungsbetriebs;
ob er dauernd beschäftigt ist, bleibt ein Parameter. -/
def ueberlassenerArbeitnehmer (alter : Nat) (gruppe : BrGruppe) (dauernd : Wertung) : BrPerson :=
  { alter := alter, gruppe := gruppe, lehrling := false, heimarbeiter := false, ausgeschlossenerFamilienangehoeriger := false,
    arbeitnehmer := ja, dauernd := dauernd }

/-- Gewöhnlicher Arbeitnehmer im Beispiel: 30 Jahre, dauernd beschäftigt (nur für Beispiele und Fälle, nicht als Voreinstellung). -/
def gewoehnlicherArbeitnehmer (gruppe : BrGruppe) : BrPerson :=
  { alter := 30, gruppe := gruppe, lehrling := false, heimarbeiter := false, ausgeschlossenerFamilienangehoeriger := false,
    arbeitnehmer := ja, dauernd := ja }

/-- Zählt die Person für die Schwelle des § 40 Abs 1? Stimmberechtigt (ab 16 Jahren, § 49 Abs 1), kein Heimarbeiter, kein
ausgeschlossener Familienangehöriger, Arbeitnehmer und dauernd beschäftigt.
@key p40/abs1/satz2 -/
def zaehltFuerBetriebsrat (p : BrPerson) : Wertung :=
  und (ofBool (16 ≤ p.alter && !p.heimarbeiter && !p.ausgeschlossenerFamilienangehoeriger)) (und p.arbeitnehmer p.dauernd)

/-- Ist die Person jugendlich im Sinn des § 123 Abs 3 (unter 18 Jahren, als Lehrling unter 21 Jahren)?
@key p123/abs3 -/
def jugendlich (p : BrPerson) : Bool := p.alter < 18 || (p.lehrling && p.alter < 21)

/-- Zählt die Person für die Schwelle des § 123 Abs 1 (jugendliche Arbeitnehmer; Heimarbeiter und ausgeschlossene Familienangehörige
bleiben nach § 40 Abs 1 zweiter Satz sinngemäß außer Betracht)?
@key p123/abs1/s1 -/
def zaehltFuerJugendvertretung (p : BrPerson) : Wertung :=
  und (ofBool (jugendlich p && !p.heimarbeiter && !p.ausgeschlossenerFamilienangehoeriger)) (und p.arbeitnehmer p.dauernd)

/-- Gezählte Personen: `sicher` mit Ergebnis `ja`, `moeglich` mit Ergebnis `ja` oder `offen`. -/
structure BrZaehlung where
  sicher : Nat
  moeglich : Nat
  deriving DecidableEq, Repr

/-- Zählt Personen nach der gegebenen Wertung. -/
def brZaehlung (f : BrPerson → Wertung) (ps : List BrPerson) : BrZaehlung :=
  { sicher := (ps.filter (fun p => f p == ja)).length, moeglich := (ps.filter (fun p => f p != nein)).length }

/-- Ist die Schwelle `k` erreicht? `ja`, wenn schon die sicher Gezählten reichen; `nein`, wenn selbst alle möglichen nicht reichen;
sonst `offen`. -/
def brSchwelleErreicht (z : BrZaehlung) (k : Nat) : Wertung :=
  if k ≤ z.sicher then ja else if k ≤ z.moeglich then offen else nein

/-- **Hauptentscheidung (§ 40 Abs 1):** Sind im Betrieb Organe der Arbeitnehmerschaft (Betriebsrat) zu bilden? Dauernd mindestens
fünf stimmberechtigte Arbeitnehmer, ohne Heimarbeiter und ausgeschlossene Familienangehörige.
@key p40/abs1/satz1 -/
def organeZuBilden (ps : List BrPerson) : Wertung :=
  brSchwelleErreicht (brZaehlung zaehltFuerBetriebsrat ps) 5

/-- Sind Organe der Jugendvertretung zu bilden (§ 123 Abs 1: dauernd mindestens fünf jugendliche Arbeitnehmer)?
@key p40/abs5
@key p123/abs1/satz1 -/
def jugendvertretungZuBilden (ps : List BrPerson) : Wertung :=
  brSchwelleErreicht (brZaehlung zaehltFuerJugendvertretung ps) 5

/-- Welche Organisation gilt nach § 40 Abs 2 und 3? -/
inductive BrOrganisation where
  /-- Weniger als fünf Arbeitnehmer insgesamt: keine Organe. -/
  | keineOrgane
  /-- Getrennte Betriebsräte der Arbeiter und der Angestellten (Abs 2). -/
  | getrennteBetriebsraete
  /-- Gemeinsamer Betriebsrat (Abs 3). -/
  | gemeinsamerBetriebsrat
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Organisation (§ 40 Abs 2 und 3 ArbVG):** Erfüllen beide Gruppen für sich die Schwelle, gibt es getrennte Betriebsräte, es sei denn,
die Gruppenversammlungen beschließen einen gemeinsamen (`gemeinsamBeschlossen`, Zweidrittelmehrheit nach § 49 Abs 2, geheim).
Erfüllt nur eine Gruppe die Schwelle oder erfüllen sie beide nur gemeinsam, gibt es einen gemeinsamen Betriebsrat. -/
def brOrganisation (ps : List BrPerson) (gemeinsamBeschlossen : Wertung) : BrOrganisation :=
  let arb := brZaehlung zaehltFuerBetriebsrat (ps.filter (fun p => p.gruppe == .arbeiter))
  let ang := brZaehlung zaehltFuerBetriebsrat (ps.filter (fun p => p.gruppe == .angestellter))
  let beide := und (brSchwelleErreicht arb 5) (brSchwelleErreicht ang 5)
  match organeZuBilden ps, beide with
  | nein, _ => .keineOrgane
  | ja, ja =>
      match gemeinsamBeschlossen with
      | ja => .gemeinsamerBetriebsrat
      | nein => .getrennteBetriebsraete
      | offen => .offen
  | ja, nein => .gemeinsamerBetriebsrat
  | _, _ => .offen

/-- **Mitgliederzahl des Betriebsrats (§ 50 Abs 1 ArbVG)** nach der Zahl der Arbeitnehmer (Betrieb oder Gruppe) am Stichtag; 0 heißt:
weniger als fünf Arbeitnehmer, kein Betriebsrat. Fünf bis neun: 1; zehn bis neunzehn: 2; zwanzig bis fünfzig: 3; einundfünfzig bis
hundert: 4; über hundert je weitere hundert (bis tausend) ein weiteres, über tausend je weitere vierhundert, Bruchteile voll.
@key p50/abs1/satz1
@key p50/abs1/satz2
@key p50/abs1/satz3
@nicht-modelliert p50/abs3: Soll-Bestimmung zur Vertretung der Geschlechter ohne Rechtsfolge (§ 50 Abs 3). -/
def mitgliederzahl (n : Nat) : Nat :=
  if n < 5 then 0
  else if n < 10 then 1
  else if n < 20 then 2
  else if n < 51 then 3
  else if n < 101 then 4
  else if n ≤ 1000 then 4 + (n - 1) / 100
  else 13 + (n - 601) / 400

/-- Stand eines Betriebs: Zahl der Arbeitnehmer am Tag der Betriebsversammlung zur Wahl des Wahlvorstandes und spätere Zahl. -/
structure BrStand where
  amStichtag : Nat
  spaeter : Nat
  deriving DecidableEq, Repr

/-- Mitgliederzahl nach dem Stichtag (§ 50 Abs 2): die spätere Zahl bleibt ohne Einfluss.
@key p50/abs2/satz1
@key p50/abs2/satz2 -/
def mitgliederzahlNachStand (s : BrStand) : Nat := mitgliederzahl s.amStichtag

/-- **Freistellung (§ 117 Abs 1 ArbVG), Untergrenze nach dem Wortlaut:** mehr als 150: 1; mehr als 700: 2; mehr als 3 000: 3; für
je volle weitere dreitausend ab 3 000 je ein weiteres Mitglied. Bruchteile regelt das Gesetz hier nicht. Antrag und Entgelt: `Betriebsratsmandat115.freistellungAufAntrag`. -/
def freistellungMindestens (n : Nat) : Nat :=
  if n ≤ 150 then 0 else if n ≤ 700 then 1 else if n ≤ 3000 then 2 else 3 + (n - 3000) / 3000

/-- **Freistellung bei getrennten Betriebsräten (§ 117 Abs 2):** die Zahlen gelten je Gruppe.
@key p117/abs2 -/
def freistellungGetrennt (arbeiter angestellte : Nat) : Nat := freistellungMindestens arbeiter + freistellungMindestens angestellte

/-- Fünf gewöhnliche Arbeitnehmer (Beispiel). -/
def fuenfArbeiter : List BrPerson := List.replicate 5 (gewoehnlicherArbeitnehmer .arbeiter)

/-- **Satz (Schwelle fünf, § 40 Abs 1):** Mit vier gewöhnlichen Arbeitnehmern sind keine Organe zu bilden, mit fünf schon. -/
theorem organeZuBilden_vier_fuenf :
    organeZuBilden (List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = nein ∧ organeZuBilden fuenfArbeiter = ja := by
  decide

/-- **Satz (Heimarbeiter, § 40 Abs 1 zweiter Satz):** Fünf Beschäftigte, von denen einer Heimarbeiter ist, ergeben keine Pflicht, Organe zu
bilden. -/
theorem heimarbeiter_zaehlt_nicht :
    organeZuBilden (({ gewoehnlicherArbeitnehmer .arbeiter with heimarbeiter := true } : BrPerson) ::
      List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = nein := by
  decide

/-- **Satz (unter 16, § 49 Abs 1):** Wer das 16. Lebensjahr noch nicht vollendet hat, zählt für § 40 Abs 1 nicht; mit 16 zählt man. -/
theorem unter_sechzehn_zaehlt_nicht :
    organeZuBilden (({ gewoehnlicherArbeitnehmer .arbeiter with alter := 15 } : BrPerson) ::
      List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = nein ∧
    organeZuBilden (({ gewoehnlicherArbeitnehmer .arbeiter with alter := 16 } : BrPerson) ::
      List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = ja := by
  decide

/-- **Satz (offen bleibt offen):** Ist bei der fünften Person offen, ob sie dauernd beschäftigt ist, ist auch offen, ob Organe zu bilden
sind; weder „ja“ noch „nein“ folgt. -/
theorem organeZuBilden_offen :
    organeZuBilden (({ gewoehnlicherArbeitnehmer .arbeiter with dauernd := offen } : BrPerson) ::
      List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = offen := by
  decide

/-- **Satz (überlassene Arbeitnehmer, RS0133402):** Vier gewöhnliche Arbeitnehmer und ein dauernd beschäftigter überlassener Arbeitnehmer
ergeben fünf. -/
theorem ueberlassen_zaehlt_mit :
    organeZuBilden (ueberlassenerArbeitnehmer 30 .arbeiter ja :: List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = ja := by
  decide

/-- **Satz (Jugendvertretung, § 123 Abs 1):** Fünf Jugendliche reichen, vier nicht; Jugendliche unter 16 zählen hier mit. -/
theorem jugendvertretung_unter_sechzehn_zaehlt :
    jugendvertretungZuBilden (List.replicate 5 ({ gewoehnlicherArbeitnehmer .arbeiter with alter := 15 } : BrPerson)) = ja ∧
    jugendvertretungZuBilden (List.replicate 4 ({ gewoehnlicherArbeitnehmer .arbeiter with alter := 15 } : BrPerson)) = nein := by
  decide

/-- **Satz (Jugendvertretung: Heimarbeiter, § 123 Abs 1 mit § 40 Abs 1 zweiter Satz):** Ein jugendlicher Heimarbeiter zählt bei der Zahl nicht. -/
theorem jugendvertretung_heimarbeiter_zaehlt_nicht :
    jugendvertretungZuBilden (({ gewoehnlicherArbeitnehmer .arbeiter with alter := 15, heimarbeiter := true } : BrPerson) ::
      List.replicate 4 ({ gewoehnlicherArbeitnehmer .arbeiter with alter := 15 } : BrPerson)) = nein := by
  decide

/-- **Satz (Lehrlinge bis 21, § 123 Abs 3):** Ein 20-jähriger Lehrling ist jugendlich, ein 20-jähriger Nicht-Lehrling nicht; mit 21 ist
auch der Lehrling nicht mehr jugendlich. -/
theorem jugendlich_lehrling_grenzen :
    jugendlich { gewoehnlicherArbeitnehmer .arbeiter with alter := 20, lehrling := true } = true ∧
    jugendlich { gewoehnlicherArbeitnehmer .arbeiter with alter := 20 } = false ∧
    jugendlich { gewoehnlicherArbeitnehmer .arbeiter with alter := 21, lehrling := true } = false ∧
    jugendlich { gewoehnlicherArbeitnehmer .arbeiter with alter := 17 } = true ∧
    jugendlich { gewoehnlicherArbeitnehmer .arbeiter with alter := 18 } = false := by
  decide

/-- Fünf Arbeiter und fünf Angestellte (Beispiel). -/
def jeFuenf : List BrPerson :=
  List.replicate 5 (gewoehnlicherArbeitnehmer .arbeiter) ++ List.replicate 5 (gewoehnlicherArbeitnehmer .angestellter)

/-- **Satz (§ 40 Abs 2 und 3):** Erfüllen beide Gruppen die Schwelle, gibt es getrennte Betriebsräte, außer die Gruppenversammlungen
beschließen einen gemeinsamen. -/
theorem organisation_beide_gruppen :
    brOrganisation jeFuenf nein = .getrennteBetriebsraete ∧ brOrganisation jeFuenf ja = .gemeinsamerBetriebsrat := by
  decide

/-- **Satz (Beschluss offen):** Ist offen, ob die Gruppenversammlungen einen gemeinsamen Betriebsrat beschlossen haben, ist die
Organisation offen. -/
theorem organisation_ohne_beschluss_offen : brOrganisation jeFuenf offen = .offen := by decide

/-- **Satz (nur eine Gruppe, § 40 Abs 3):** Erfüllt nur eine Gruppe die Schwelle, gibt es einen gemeinsamen Betriebsrat, auch ohne Beschluss;
vier und vier ergeben acht und damit ebenfalls einen gemeinsamen; zwei und zwei keine Organe. -/
theorem organisation_nur_eine_gruppe :
    brOrganisation (List.replicate 6 (gewoehnlicherArbeitnehmer .arbeiter) ++ List.replicate 3 (gewoehnlicherArbeitnehmer .angestellter))
      nein = .gemeinsamerBetriebsrat ∧
    brOrganisation (List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter) ++ List.replicate 4 (gewoehnlicherArbeitnehmer .angestellter))
      nein = .gemeinsamerBetriebsrat ∧
    brOrganisation (List.replicate 2 (gewoehnlicherArbeitnehmer .arbeiter) ++ List.replicate 2 (gewoehnlicherArbeitnehmer .angestellter))
      nein = .keineOrgane := by
  decide

/-- **Satz (Mitgliederzahl, Grenzen beidseitig, § 50 Abs 1):** 4 → keiner, 5 bis 9 → 1, 10 bis 19 → 2, 20 bis 50 → 3, 51 bis 100 → 4,
101 bis 200 → 5, 201 → 6, 1000 → 13, 1001 bis 1400 → 14, 1401 → 15. -/
theorem mitgliederzahl_grenzen :
    mitgliederzahl 4 = 0 ∧ mitgliederzahl 5 = 1 ∧ mitgliederzahl 9 = 1 ∧ mitgliederzahl 10 = 2 ∧ mitgliederzahl 19 = 2 ∧
    mitgliederzahl 20 = 3 ∧ mitgliederzahl 50 = 3 ∧ mitgliederzahl 51 = 4 ∧ mitgliederzahl 100 = 4 ∧ mitgliederzahl 101 = 5 ∧
    mitgliederzahl 200 = 5 ∧ mitgliederzahl 201 = 6 ∧ mitgliederzahl 1000 = 13 ∧ mitgliederzahl 1001 = 14 ∧
    mitgliederzahl 1400 = 14 ∧ mitgliederzahl 1401 = 15 := by
  decide

/-- **Satz (Hunderter mit Bruchteilen, § 50 Abs 1):** Zwischen 101 und 1000 Arbeitnehmern ist die Mitgliederzahl `e` genau die Zahl, für die
`n - 100` in `(100 * (e - 5), 100 * (e - 4)]` liegt, also je weitere hundert Arbeitnehmer ein weiteres Mitglied, Bruchteile für voll, von den ersten vier Mitgliedern an. -/
theorem mitgliederzahl_hundert_bruchteile (n : Nat) (h1 : 100 < n) (h2 : n ≤ 1000) :
    100 * (mitgliederzahl n - 5) < n - 100 ∧ n - 100 ≤ 100 * (mitgliederzahl n - 4) := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- **Satz (Vierhunderter mit Bruchteilen, § 50 Abs 1):** Über 1000 Arbeitnehmern liegt `n - 1000` in `(400 * (e - 14), 400 * (e - 13)]`. -/
theorem mitgliederzahl_vierhundert_bruchteile (n : Nat) (h1 : 1000 < n) :
    400 * (mitgliederzahl n - 14) < n - 1000 ∧ n - 1000 ≤ 400 * (mitgliederzahl n - 13) := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- **Satz (Schwelle):** Es gibt genau ab fünf Arbeitnehmern Mitglieder: `mitgliederzahl n > 0 ↔ n ≥ 5`. -/
theorem mitgliederzahl_pos_iff (n : Nat) : 0 < mitgliederzahl n ↔ 5 ≤ n := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- **Satz (Monotonie):** Mehr Arbeitnehmer ergeben nie weniger Mitglieder. -/
theorem mitgliederzahl_mono {n m : Nat} (h : n ≤ m) : mitgliederzahl n ≤ mitgliederzahl m := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- **Ausgewiesen (Definition, kein Befund):** **Satz (Stichtag, § 50 Abs 2):** Die spätere Zahl der Arbeitnehmer hat auf die Mitgliederzahl keinen Einfluss; die Aussage steckt in `mitgliederzahlNachStand`, die das Feld `spaeter` nicht liest. -/
theorem mitgliederzahl_stichtag (a b c : Nat) :
    mitgliederzahlNachStand { amStichtag := a, spaeter := b } = mitgliederzahlNachStand { amStichtag := a, spaeter := c } := rfl

/-- **Satz (Stichtag, Beispiel):** 50 am Stichtag (drei Mitglieder), später 120 Arbeitnehmer: weiter drei Mitglieder. -/
theorem mitgliederzahl_stichtag_beispiel : mitgliederzahlNachStand { amStichtag := 50, spaeter := 120 } = 3 := by decide

/-- **Satz (Freistellung, Grenzen beidseitig, § 117 Abs 1):** bis 150: keine; 151 bis 700: eine; 701 bis 3 000: zwei; ab 3 001: drei;
nach der gewählten Zählung 5 999: drei, 6 000: vier. -/
theorem freistellung_grenzen :
    freistellungMindestens 150 = 0 ∧ freistellungMindestens 151 = 1 ∧ freistellungMindestens 700 = 1 ∧
    freistellungMindestens 701 = 2 ∧ freistellungMindestens 3000 = 2 ∧ freistellungMindestens 3001 = 3 ∧
    freistellungMindestens 5999 = 3 ∧ freistellungMindestens 6000 = 4 := by
  decide

/-- **Satz (getrennte Betriebsräte, § 117 Abs 2):** Die Zahlen gelten je Gruppe: 100 Arbeiter und 100 Angestellte (zusammen 200) haben keinen
Freistellungsanspruch, 151 Arbeiter und 100 Angestellte einen. -/
theorem freistellung_getrennt_je_gruppe :
    freistellungGetrennt 100 100 = 0 ∧ freistellungGetrennt 151 100 = 1 := by
  decide

end AustrianLawLean.ArbVG.Betriebsrat
