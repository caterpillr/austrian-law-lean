import AustrianLawLean.Energieabgaben.Gemeinsam

/-!
# Energiekrisenbeitrag-fossile Energieträger: Bemessungsgrundlage, Beitrag und Absetzbetrag (EKBFG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (Energiekrisenbeitrag-fossile Energieträger, EKBFG, BGBl. I Nr. 220/2022, Art 2;
zuletzt geändert durch BGBl. I Nr. 25/2025; tritt mit Ablauf des 31. Dezember 2029 außer Kraft), CC BY 4.0. § 1 (`NOR40268834`),
§ 2 (`NOR40268835`), § 3 (`NOR40269950`), § 4 (`NOR40269951`), § 5 (`NOR40268838`), § 6 (`NOR40268839`), § 9 (`NOR40269953`).

Stand: Das Gesetz **gilt** (Stichtag 7. Dezember 2026). Der Erhebungszeitraum Kalenderjahr 2026 läuft; seine Vorauszahlung ist bis zum
Ablauf des 15. Juni 2027 zu leisten (§ 6 Abs 1), die Erklärung binnen zwei Monaten ab Bekanntgabe des Körperschaftsteuerbescheides 2026
(Abs 2 Z 5).

## Zitate

* **§ 1 Abs 3 EKBFG:** „Im Sinne dieses Bundesgesetzes sind 1. Erhebungszeiträume: das zweite Kalenderhalbjahr 2022, das Kalenderjahr
  2023, das Kalenderjahr 2024, das Kalenderjahr 2025 in Bezug auf das zweite bis vierte Quartal, das Kalenderjahr 2026, das
  Kalenderjahr 2027, das Kalenderjahr 2028 und das Kalenderjahr 2029; 2. Vergleichszeitraum: die Kalenderjahre 2018 bis 2021.“
* **§ 2 Abs 1 EKBFG:** „Zur Ermittlung der Bemessungsgrundlage für den EKB-F ist der steuerpflichtige Gewinn des jeweiligen
  Erhebungszeitraumes dem Durchschnitt der steuerpflichtigen Gewinne des Vergleichszeitraums gegenüberzustellen. Dabei bleiben
  ausländische Betriebsstätten außer Betracht. Bemessungsgrundlage für den EKB-F ist jener unter Berücksichtigung von Abs. 2 und 3
  ermittelte Betrag, um den der steuerpflichtige Gewinn – des Erhebungszeitraums zweites Kalenderhalbjahr 2022 um mehr als 20 %, – des
  Erhebungszeitraums Kalenderjahr 2023 um mehr als 10 % und – der Erhebungszeiträume ab Kalenderjahr 2024 um mehr als 5 % über dem
  Durchschnittsbetrag liegt. Ist der Durchschnitt der steuerpflichtigen Gewinne im Vergleichszeitraum negativ, beträgt der
  durchschnittliche steuerpflichtige Gewinn bei der Berechnung des EKB-F null.“
* **§ 2 Abs 2 EKBFG:** „Bezogen auf das Kalenderjahr 2022 ist für Zwecke des Abs. 1 der gesamte steuerpflichtige Gewinn des
  Kalenderjahres 2022 anzusetzen; der EKB-F ist lediglich für das zweite Kalenderhalbjahr zu erheben, indem auf die Hälfte des
  ermittelten Betrages abzustellen ist. Bezogen auf das Kalenderjahr 2025 ist für Zwecke des Abs. 1 der gesamte steuerpflichtige Gewinn
  des Kalenderjahres 2025 anzusetzen; der EKB-F ist lediglich für das zweite bis vierte Quartal zu erheben, indem auf drei Viertel des
  ermittelten Betrages abzustellen ist.“
* **§ 3 EKBFG:** „Der EKB-F beträgt – 40 % der Bemessungsgrundlage in den Erhebungszeiträumen zweites Kalenderhalbjahr 2022, Kalenderjahr
  2023 und Kalenderjahr 2024; – 50 % der Bemessungsgrundlage in den Erhebungszeiträumen April bis Dezember 2025, Kalenderjahr 2026,
  Kalenderjahr 2027, Kalenderjahr 2028 und Kalenderjahr 2029.“ „Der EKB-F stellt eine nicht abzugsfähige Betriebsausgabe dar (§ 12 Abs. 1
  Z 6 des Körperschaftsteuergesetzes 1988 – KStG 1988, BGBl. Nr. 401/1988).“
* **§ 4 Abs 3 EKBFG:** „Begünstigte Investitionen sind – in den Erhebungszeiträumen zweites Kalenderhalbjahr 2022 und Kalenderjahr 2023 im
  Ausmaß von 50 % – im Erhebungszeitraum Kalenderjahr 2024 im Ausmaß von 75 % – im Erhebungszeitraum April bis Dezember 2025,
  Kalenderjahr 2026, Kalenderjahr 2027, Kalenderjahr 2028 und Kalenderjahr 2029 im Ausmaß von 75% der tatsächlichen Anschaffungs- und
  Herstellungskosten als Absetzbetrag zu berücksichtigen. Der Absetzbetrag für begünstigte Investitionen beträgt höchstens – 17,5% des
  gemäß § 3 ermittelten Betrages in den Erhebungszeiträumen zweites Kalenderhalbjahr 2022, Kalenderjahr 2023 und Kalenderjahr 2024; –
  5% des gemäß § 3 ermittelten Betrages in den Erhebungszeiträumen April bis Dezember 2025, Kalenderjahr 2026, Kalenderjahr 2027,
  Kalenderjahr 2028 und Kalenderjahr 2029.“
* **§ 5 Abs 2 EKBFG:** „Beitragsschuldner sind jene Unternehmen, die im jeweiligen Erhebungszeitraum (§ 1 Abs. 3 Z 1) mindestens 75 % ihres
  Umsatzes aus den in Abs. 1 Z 1 genannten Wirtschaftstätigkeiten in den Bereichen Extraktion, Bergbau, Gewinnung von Erdöl und
  Erdgas, Erdölraffination oder Herstellung von Kokereierzeugnissen, Kokerei und Mineralölverarbeitung erzielen. Dabei bleiben Umsätze
  aus dem Tankstellengeschäft außer Betracht.“
* **§ 6 Abs 1 EKBFG:** „Der Beitragsschuldner hat bis zum Ablauf des 15. Juni des Folgejahres für den jeweiligen Erhebungszeitraum eine
  Vorauszahlung unter Erteilung einer Verrechnungsweisung im Sinne des § 214 Abs. 4 BAO zu leisten, deren Höhe vom Beitragsschuldner
  anhand der vorhandenen Daten zu schätzen ist.“
* **§ 9 EKBFG:** „Dieses Bundesgesetz tritt mit Ablauf des 31. Dezember 2029 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EKBFG" --gericht Vwgh --text`: 1 Treffer; VfGH: 0 Treffer.

* **VwGH Ro 2025/16/0009, 15. Dezember 2025** (`ECLI:AT:VWGH:2025:RO2025160009.J04`): »Die Ermittlung des von Unternehmen (bzw.
  Betriebsstätten), die im Erdöl-, Erdgas-, Kohle- und Raffineriebereich tätig sind, zu leistenden (befristeten)
  Solidaritätsbeitrags (vgl. Art. 14 Abs. 1 EU-NotfallmaßnahmenVO) ist durch die EU-NotfallmaßnahmenVO vorgegeben (vgl. Art. 15 leg.
  cit.).« Zur Frage der Bemessungsgrundlage im Einzelnen (Freibetrag oder Freigrenze) fand die Suche nichts.

## Befunde

* **Die Bemessungsgrundlage ist nach der Lesart des Modells der Gewinn über einer Schwelle von 20, 10 oder 5 % über dem Durchschnitt
  (Annahme 1, `beispiel_2026`):** Der Beitrag beträgt
  ab April 2025 50 %, davor 40 % davon; im zweiten Halbjahr 2022 und im Jahr 2025 wird nur die Hälfte beziehungsweise drei Viertel des
  Betrages erfasst. Der Absetzbetrag für Investitionen ist mit 17,5 % (bis 2024) beziehungsweise 5 % des Beitrags nach oben begrenzt
  (`absetzbetrag_hoechstens`, `absetzbetrag_le_beitrag`).
* **Der Beitrag ist nicht abzugsfähig, der Energiekrisenbeitrag-Strom schon (`abzugsfaehig`):** § 3 Abs 2 EKBFG: nicht abzugsfähige
  Betriebsausgabe (§ 12 Abs 1 Z 6 KStG 1988); § 3 Abs 6 EKBSG: abzugsfähig (§ 4 Abs 4 EStG 1988).
* **Bei negativem Durchschnitt gilt null (`negativer_durchschnitt_null`):** Ist der Durchschnitt der Vergleichsgewinne negativ, rechnet das
  Gesetz mit null; ein Verlustjahr drückt den Durchschnitt, kann ihn aber nicht unter null bringen.
* **Beitragsschuldner ist, wer mindestens 75 % des Umsatzes (ohne Tankstellengeschäft) aus den genannten Tätigkeiten erzielt
  (`beitragsschuldner`):** 75 % genau reichen; Unternehmen darunter schulden nichts.

**Annahme 1 (Lesart der Bemessungsgrundlage):** Der Wortlaut (Bemessungsgrundlage ist jener Betrag, um den der steuerpflichtige Gewinn um mehr als 20 % über dem
Durchschnittsbetrag liegt) lässt zwei Lesarten zu: (a) der Teil des Gewinns über der Schwelle (Durchschnitt plus 20 %, 10 % oder 5 %),
(b) der volle Betrag über dem Durchschnitt, sobald die Schwelle überschritten ist (Freigrenze). Das Modell folgt (a)
(`Lesart.ueberSchwelle`), weil ‚der Betrag, um den … um mehr als 20 % über dem Durchschnitt liegt‘ den Mehrbetrag über der 20 %-Grenze
meint; (b) ist als `Lesart.ueberDurchschnitt` modelliert (`lesarten_unterscheiden_sich`). Rechtsprechung dazu fand die Suche nicht.

**Annahme 2 (Durchschnitt):** Der Durchschnitt der vier Vergleichsjahre ist die Summe geteilt durch vier, auf ganze Cent abgerundet
(Rundung nicht geregelt, Abweichung höchstens ein Cent); bei negativer Summe null (§ 2 Abs 1 letzter Satz). Die Gründung im Vergleichszeitraum
(Abs 3) ist nicht modelliert.

**Annahme 3 (Absetzbetrag):** Der Absetzbetrag mindert den Beitrag, soweit er die Höchstgrenze (Prozentsatz des gemäß § 3 ermittelten
Betrages) und den Beitrag nicht übersteigt; die Höchstgrenze wird in Millicent abgerundet.

## Nicht modelliert

* Die Gewinnermittlung (steuerpflichtiger Gewinn, ausländische Betriebsstätten, abweichende Wirtschaftsjahre, Umgründungen,
  Gründung im Vergleichszeitraum nach Abs 3 und 4).
* Die Wirtschaftstätigkeiten nach ÖNACE im Einzelnen (§ 5 Abs 1), Aufzeichnungs- und Aufbewahrungspflichten (Abs 3), die Entstehung
  des Beitragsanspruchs nach BAO (Abs 4), Erklärungsfristen (§ 6 Abs 2), die Zuständigkeit (Finanzamt für Großbetriebe), die
  Anerkennung anderer begünstigter Investitionen nach § 4 Abs 2 durch Verordnung.
* Die Rückwirkung bei Änderung der Bemessungsgrundlage (§ 2 Abs 5, § 295a BAO).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EKBFG.Beitrag

open Energieabgaben.Gemeinsam

/-! ## Erhebungszeiträume und Sätze -/

/-- Die Erhebungszeiträume nach § 1 Abs 3 Z 1 EKBFG. -/
inductive Erhebungszeitraum where
  /-- Zweites Kalenderhalbjahr 2022. -/
  | h2_2022
  /-- Kalenderjahr 2023. -/
  | j2023
  /-- Kalenderjahr 2024. -/
  | j2024
  /-- Kalenderjahr 2025 in Bezug auf das zweite bis vierte Quartal (April bis Dezember). -/
  | q2bis4_2025
  /-- Kalenderjahr 2026. -/
  | j2026
  /-- Kalenderjahr 2027. -/
  | j2027
  /-- Kalenderjahr 2028. -/
  | j2028
  /-- Kalenderjahr 2029. -/
  | j2029
  deriving DecidableEq, Repr

/-- Das Kalenderjahr des Erhebungszeitraums. -/
def Erhebungszeitraum.jahr : Erhebungszeitraum → Nat
  | .h2_2022 => 2022
  | .j2023 => 2023
  | .j2024 => 2024
  | .q2bis4_2025 => 2025
  | .j2026 => 2026
  | .j2027 => 2027
  | .j2028 => 2028
  | .j2029 => 2029

/-- Der Erhebungszeitraum für ein Kalenderjahr (`none` außerhalb 2022 bis 2029). -/
def erhebungszeitraumFuerJahr (jahr : Nat) : Option Erhebungszeitraum :=
  if jahr = 2022 then some .h2_2022 else if jahr = 2023 then some .j2023 else if jahr = 2024 then some .j2024
  else if jahr = 2025 then some .q2bis4_2025 else if jahr = 2026 then some .j2026 else if jahr = 2027 then some .j2027
  else if jahr = 2028 then some .j2028 else if jahr = 2029 then some .j2029 else none

/-- § 2 Abs 1: die Schwelle über dem Durchschnitt in Prozent: 20 % im zweiten Halbjahr 2022, 10 % 2023, 5 % ab 2024. -/
def Erhebungszeitraum.schwelleProzent : Erhebungszeitraum → Nat
  | .h2_2022 => 20
  | .j2023 => 10
  | _ => 5

/-- § 2 Abs 2: der erfasste Anteil des ermittelten Betrags als Bruch (Zähler, Nenner): die Hälfte im zweiten Halbjahr 2022, drei Viertel
    2025, sonst alles. -/
def Erhebungszeitraum.anteil : Erhebungszeitraum → Nat × Nat
  | .h2_2022 => (1, 2)
  | .q2bis4_2025 => (3, 4)
  | _ => (1, 1)

/-- § 3 Abs 1: der Satz in Prozent der Bemessungsgrundlage: 40 % bis 2024, 50 % ab April 2025. -/
def Erhebungszeitraum.satzProzent : Erhebungszeitraum → Nat
  | .h2_2022 => 40
  | .j2023 => 40
  | .j2024 => 40
  | _ => 50

/-- § 4 Abs 3: der Anteil der begünstigten Investitionen in Prozent der tatsächlichen Kosten: 50 % 2022 und 2023, 75 % ab 2024. -/
def Erhebungszeitraum.absetzAnteilProzent : Erhebungszeitraum → Nat
  | .h2_2022 => 50
  | .j2023 => 50
  | _ => 75

/-- § 4 Abs 3: die Höchstgrenze des Absetzbetrags in Promille des Beitrags: 17,5 % (175) bis 2024, 5 % (50) ab April 2025. -/
def Erhebungszeitraum.absetzHoechstPromille : Erhebungszeitraum → Nat
  | .h2_2022 => 175
  | .j2023 => 175
  | .j2024 => 175
  | _ => 50

/-- § 3 Abs 2: Der Beitrag ist eine nicht abzugsfähige Betriebsausgabe (§ 12 Abs 1 Z 6 KStG 1988). -/
def abzugsfaehig : Bool := false

/-! ## Bemessungsgrundlage -/

/-- Zwei Lesarten der Bemessungsgrundlage (Annahme 1 im Kopf). -/
inductive Lesart where
  /-- Der Teil des Gewinns über der Schwelle (Durchschnitt plus 20, 10 oder 5 %). -/
  | ueberSchwelle
  /-- Der volle Betrag über dem Durchschnitt, sobald die Schwelle überschritten ist (Freigrenze). -/
  | ueberDurchschnitt
  deriving DecidableEq, Repr

/-- § 2 Abs 1: der Durchschnitt der steuerpflichtigen Gewinne des Vergleichszeitraums (vier Jahre, in Cent), nicht unter null, auf ganze
    Cent abgerundet (Annahme 2). -/
def durchschnittCent (gewinne : List Int) : Nat := (gewinne.foldr (· + ·) 0).toNat / 4

/-- § 2 Abs 1: die Schwelle in Cent: Durchschnitt plus Schwelle in Prozent (auf ganze Cent abgerundet). -/
def schwelleCent (ez : Erhebungszeitraum) (durchschnitt : Nat) : Nat := durchschnitt + durchschnitt * ez.schwelleProzent / 100

/-- § 2 Abs 1: die Bemessungsgrundlage in Cent, vor Anwendung des Abs 2, nach der Lesart `l`. Ein Gewinn (kann negativ sein, `gewinnCent`)
    bis zur Schwelle ergibt 0. -/
def bemessung (l : Lesart) (ez : Erhebungszeitraum) (gewinnCent : Int) (durchschnitt : Nat) : Nat :=
  match l with
  | .ueberSchwelle => (gewinnCent - (schwelleCent ez durchschnitt : Int)).toNat
  | .ueberDurchschnitt => if (schwelleCent ez durchschnitt : Int) < gewinnCent then (gewinnCent - (durchschnitt : Int)).toNat else 0

/-- § 2 Abs 2 und § 3 Abs 1: der Beitrag in Millicent aus der Bemessungsgrundlage `b` (Cent): Anteil (Hälfte, drei Viertel, alles) mal Satz.
    Ein Cent hat 1 000 Millicent; die Rechnung geht ohne Rest auf. -/
def beitragMilli (ez : Erhebungszeitraum) (b : Nat) : Nat := b * 1000 * ez.anteil.1 / ez.anteil.2 * ez.satzProzent / 100

/-- § 4 Abs 3: der Absetzbetrag in Millicent: 50 oder 75 % der Kosten (`investitionCent`), höchstens 17,5 oder 5 % des Beitrags
    (abgerundet, Annahme 3). -/
def absetzbetragMilli (ez : Erhebungszeitraum) (investitionCent beitrag : Nat) : Nat :=
  min (investitionCent * 10 * ez.absetzAnteilProzent) (beitrag * ez.absetzHoechstPromille / 1000)

/-- Der zu zahlende Beitrag in Cent (§ 204 BAO, kaufmännisch gerundet): Beitrag abzüglich Absetzbetrag. -/
def beitragCent (l : Lesart) (ez : Erhebungszeitraum) (gewinnCent : Int) (durchschnitt investitionCent : Nat) : Nat :=
  let b := beitragMilli ez (bemessung l ez gewinnCent durchschnitt)
  inCentGerundet (b - absetzbetragMilli ez investitionCent b)

/-- § 6 Abs 1: Die Vorauszahlung ist bis zum Ablauf des 15. Juni des Folgejahres zu leisten (Monat; der Tag ist der 15.). -/
def vorauszahlungFaellig (ez : Erhebungszeitraum) : Zeitpunkt := ⟨ez.jahr + 1, 6⟩

/-- § 5 Abs 2: Beitragsschuldner sind Unternehmen mit mindestens 75 % des Umsatzes (ohne Tankstellengeschäft) aus den genannten Tätigkeiten
    (`gesamtOhneTankstelle` und `taetigkeiten` in Cent). Ohne Umsatz gibt es keinen Schuldner. -/
def beitragsschuldner (gesamtOhneTankstelle taetigkeiten : Nat) : Bool :=
  decide (0 < gesamtOhneTankstelle ∧ 3 * gesamtOhneTankstelle ≤ 4 * taetigkeiten)

/-! ## Beispiele (jeder Ausgang) -/

/-- Ein Unternehmen mit Vergleichsgewinnen von je 100 Millionen Euro (in Cent 10 000 000 000), Gewinn 2026 von 130 Millionen Euro: Schwelle
    105 Millionen Euro, Bemessungsgrundlage 25 Millionen Euro (Freigrenze: 30 Millionen), Beitrag 12,5 Millionen Euro (15 Millionen). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem beispiel_2026 :
    durchschnittCent [10000000000, 10000000000, 10000000000, 10000000000] = 10000000000 ∧
    bemessung .ueberSchwelle .j2026 13000000000 10000000000 = 2500000000 ∧
    bemessung .ueberDurchschnitt .j2026 13000000000 10000000000 = 3000000000 ∧
    beitragCent .ueberSchwelle .j2026 13000000000 10000000000 0 = 1250000000 ∧
    beitragCent .ueberDurchschnitt .j2026 13000000000 10000000000 0 = 1500000000 := by
  decide

/-- Zweites Halbjahr 2022 (Schwelle 20 %): Gewinn 130 Millionen Euro, Bemessungsgrundlage 10 Millionen Euro, davon die Hälfte, davon 40 %: 2 Millionen
    Euro. Jahr 2025 (drei Viertel, 50 %): 25 Millionen Euro mal 0,75 mal 0,5: 9,375 Millionen Euro. -/
example :
    beitragCent .ueberSchwelle .h2_2022 13000000000 10000000000 0 = 200000000 ∧
    beitragCent .ueberSchwelle .q2bis4_2025 13000000000 10000000000 0 = 937500000 := by
  decide

/-- Mit Investitionen von 10 Millionen Euro (1 Milliarde Cent) im Jahr 2026: 75 % wären 7,5 Millionen Euro, begrenzt auf 5 % des Beitrags (625 000
    Euro): Der Beitrag sinkt von 12,5 Millionen Euro auf 11 875 000 Euro. -/
example : beitragCent .ueberSchwelle .j2026 13000000000 10000000000 1000000000 = 1187500000 := by decide

/-- Die Erhebungszeiträume je Jahr. -/
example :
    erhebungszeitraumFuerJahr 2021 = none ∧ erhebungszeitraumFuerJahr 2022 = some .h2_2022 ∧ erhebungszeitraumFuerJahr 2023 = some .j2023 ∧
    erhebungszeitraumFuerJahr 2024 = some .j2024 ∧ erhebungszeitraumFuerJahr 2025 = some .q2bis4_2025 ∧
    erhebungszeitraumFuerJahr 2026 = some .j2026 ∧ erhebungszeitraumFuerJahr 2027 = some .j2027 ∧
    erhebungszeitraumFuerJahr 2028 = some .j2028 ∧ erhebungszeitraumFuerJahr 2029 = some .j2029 ∧ erhebungszeitraumFuerJahr 2030 = none := by
  decide

/-- Die Fälligkeit der Vorauszahlung: 15. Juni 2027 für das Jahr 2026. -/
example : vorauszahlungFaellig .j2026 = ⟨2027, 6⟩ ∧ vorauszahlungFaellig .j2029 = ⟨2030, 6⟩ := by decide

/-- Die Beitragsschuldner: genau 75 % reichen, 74 % nicht, ohne Umsatz nicht. -/
example :
    beitragsschuldner 100 75 = true ∧ beitragsschuldner 100 74 = false ∧ beitragsschuldner 0 0 = false := by
  decide

/-! ## Sätze -/

/-- Befund: Der Beitrag ist nicht abzugsfähig (Gegensatz zum Energiekrisenbeitrag-Strom). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem abzugsfaehig_nein : abzugsfaehig = false := rfl

/-- Befund: Ist der Durchschnitt der Vergleichsgewinne negativ, rechnet das Gesetz mit null (auch bei Verlusten in allen Vergleichsjahren). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem negativer_durchschnitt_null :
    durchschnittCent [-100, -200, -300, -400] = 0 ∧ durchschnittCent [-100, 50, 20, 10] = 0 := by
  decide

/-- Befund: Bis zur Schwelle (Durchschnitt plus 5 %) gibt es keine Bemessungsgrundlage, auch bei der Freigrenze-Lesart. -/
theorem bis_zur_schwelle_nichts (l : Lesart) (gewinn : Int) (d : Nat) (h : gewinn ≤ (schwelleCent .j2026 d : Int)) :
    bemessung l .j2026 gewinn d = 0 := by
  cases l <;> simp only [bemessung] <;> (try split) <;> omega

/-- Befund: Die Lesart `ueberSchwelle` (Freibetrag) ergibt nie mehr als `ueberDurchschnitt` (Freigrenze). -/
theorem freibetrag_le_freigrenze (ez : Erhebungszeitraum) (gewinn : Int) (d : Nat) :
    bemessung .ueberSchwelle ez gewinn d ≤ bemessung .ueberDurchschnitt ez gewinn d := by
  have h0 : d ≤ schwelleCent ez d := by
    unfold schwelleCent
    omega
  simp only [bemessung]
  by_cases hc : (schwelleCent ez d : Int) < gewinn
  · simp only [hc, ↓reduceIte]
    omega
  · simp only [hc, ↓reduceIte]
    omega

/-- Befund: Die beiden Lesarten unterscheiden sich schon an einem einfachen Unternehmen (12,5 Millionen Euro gegen 15 Millionen Euro Beitrag). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lesarten_unterscheiden_sich :
    beitragCent .ueberSchwelle .j2026 13000000000 10000000000 0 ≠ beitragCent .ueberDurchschnitt .j2026 13000000000 10000000000 0 := by
  decide

/-- Befund: Der Absetzbetrag übersteigt die Höchstgrenze nicht: 17,5 beziehungsweise 5 % des Beitrags (Promille, abgerundet). -/
theorem absetzbetrag_hoechstens (ez : Erhebungszeitraum) (i b : Nat) :
    absetzbetragMilli ez i b ≤ b * ez.absetzHoechstPromille / 1000 := by
  unfold absetzbetragMilli
  exact Nat.min_le_right _ _

/-- Folgerung: Der Absetzbetrag übersteigt nie den Beitrag (er ist durch 17,5 % beziehungsweise 5 % des Beitrags begrenzt). -/
theorem absetzbetrag_le_beitrag (ez : Erhebungszeitraum) (i b : Nat) : absetzbetragMilli ez i b ≤ b := by
  unfold absetzbetragMilli
  have h : ez.absetzHoechstPromille ≤ 175 := by cases ez <;> simp [Erhebungszeitraum.absetzHoechstPromille]
  have h2 : b * ez.absetzHoechstPromille / 1000 ≤ b := by
    apply Nat.div_le_of_le_mul
    calc b * ez.absetzHoechstPromille ≤ b * 1000 := Nat.mul_le_mul_left b (by omega)
      _ = 1000 * b := Nat.mul_comm _ _
  exact Nat.le_trans (Nat.min_le_right _ _) h2

/-- Befund: Der Beitrag wächst mit dem Gewinn (bei festem Durchschnitt, ohne Absetzbetrag). -/
theorem bemessung_monoton (l : Lesart) (ez : Erhebungszeitraum) {g h : Int} (d : Nat) (hgh : g ≤ h) :
    bemessung l ez g d ≤ bemessung l ez h d := by
  cases l <;> simp only [bemessung] <;> (try split) <;> (try split) <;> omega

/-- Befund: Die Hälfte beziehungsweise drei Viertel des Betrags im Jahr 2022 und 2025 sind keine Rundungsfrage: Der Beitrag 2025 ist genau
    das 3/4-fache von 50 %, also bei 4 000 Cent Bemessungsgrundlage 1 500 Cent (1 500 000 Millicent). -/
example : beitragMilli .q2bis4_2025 4000 = 1500000 ∧ beitragMilli .h2_2022 4000 = 800000 := by decide

end AustrianLawLean.EKBFG.Beitrag
