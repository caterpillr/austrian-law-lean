import AustrianLawLean.IO.AufhebungWirkungen
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Aufhebung des Insolvenzverfahrens: kein Vermögen, Einverständnis, nach der Verteilung (§§ 123, 123a, 123b, 139 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 123 (`NOR40117954`), § 123a (`NOR40118029`), § 123b (`NOR40118030`), § 139 (`NOR40117961`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Folgen der Aufhebung (§§ 59 bis 61) in `IO.AufhebungWirkungen`, Kostendeckung bei der Eröffnung (§ 71) in `IO.Kostendeckung`, Klagefrist (§ 110) in `IO.Pruefungsprozess`, Rekursfrist in `IO.Bekanntmachung` (`rekursRechtzeitig`), Nachtragsverteilung (§ 138) in `IO.Schlussverteilung`.

* **§ 123 Abs 1:** Der Beschluss über die Aufhebung ist „öffentlich bekanntzumachen“, seine Rechtskraft „in der Insolvenzdatei anzumerken“.
* **§ 123a:** Reicht das Vermögen „zur Deckung der Kosten des Insolvenzverfahrens nicht“, wird aufgehoben; nicht, „wenn ein angemessener Kostenvorschuss geleistet wird“.
* **§ 123b Abs 1:** Aufzuheben ist auch, wenn „nach Ablauf der Anmeldungsfrist alle Insolvenzgläubiger, die Forderungen angemeldet haben, und alle Massegläubiger der Aufhebung zustimmen“.
* **§ 123b Abs 2:** Die Zustimmung braucht es nicht, wenn die Forderung „befriedigt oder beim Insolvenzverwalter sichergestellt worden ist“ oder wenn der Gläubiger einer bestrittenen Forderung die Klagefrist versäumt und bis zum Tag des Antrags nicht geklagt hat.
* **§ 139:** Ist nachgewiesen, dass die Schlussverteilung vollzogen ist, wird aufgehoben.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 123 0/0, § 123a 1/0, § 123b 1/0, § 139 1/25; VwGH zur IO: je 0; VfGH zur IO: § 123b 4, sonst je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen; dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 17 Ob 2/26g, 8 Ob 84/18p, 8 Ob 288/98f, 8 Ob 334/98w, OLG Innsbruck 1 R 144/26z, OLG Wien 3 R 29/26w.

* **OGH 17 Ob 2/26g, RS0143817** (2026): Befriedigung und Sicherstellung »stehen nicht wahlweise zur Verfügung«. Wer nicht zustimmt, ist so zu stellen, als ergäbe das Verfahren 100 %. Eine unstrittige, fällige und unbedingte Forderung ist deshalb zu bezahlen; sicherstellen genügt etwa bei einer bedingten. Das ist eine Nebenbemerkung (obiter): Die Aufhebung war dort trotz bloßer Sicherstellung schon rechtskräftig (Rz 21). Getragen hat das Ergebnis, was die Sicherheit abdeckt. Zinsen ab der Eröffnung zählen dabei nicht mit, der Gläubiger kann sie aber nach der Aufhebung verlangen.
* **OGH RS0065224** (zur KO, zuletzt 2018): Der Verwalter kann die Aufhebung nur bekämpfen, soweit es um sein eigenes Honorar geht.
* **OGH RS0043768** (zur KO, zuletzt 1998): Der Schuldner ist durch die Aufhebung nach der Schlussverteilung nicht beschwert, auch wenn noch nicht alle Forderungen geprüft sind.
* **OGH 8 Ob 84/18p** (2018): Fehler des Verteilungsentwurfs sind gegen diesen geltend zu machen, nicht mehr gegen die Aufhebung.
* **OGH 8 Ob 288/98f, RS0111282** (zur KO, 1998): Das gilt nur, wenn die Genehmigung des Entwurfs rechtskräftig ist. Wurde sie nicht bekannt gemacht, kann ein übergangener Massegläubiger noch die Aufhebung bekämpfen.
* **OGH 8 Ob 334/98w, RS0113039** (zur KO, 2000): Die Rekursfrist läuft ab der öffentlichen Bekanntmachung.
* **OLG Wien 3 R 29/26w** (2026): Anders als ein erfüllter Sanierungsplan hat die Aufhebung nach § 139 »keine über die Berücksichtigung der Insolvenzgläubiger bei der Schlussverteilung hinausgehende schuldbefreiende Wirkung«.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: § 123a entspricht dem früheren § 166 KO, § 123b dem § 167 KO; neu ist die Sicherstellung ‚beim Insolvenzverwalter, anstatt bei Gericht‘. § 123 ist eine neue allgemeine Bestimmung, weil die Aufhebung im Gesetz ‚verstreut geregelt‘ war.

## Befunde

* **Die Aufhebung ist kein Schuldenerlass** (`io_aufhebung_verteilung`): Was die Quote nicht deckt, bleibt offen.
* **Ein einziger Gläubiger kann die Aufhebung mit Einverständnis verhindern** (`io_aufhebung_einverstaendnis`), außer er ist bezahlt, zu Recht nur sichergestellt oder hat die Klage versäumt.
* **Sicherstellen statt zahlen genügt bei klaren Forderungen nicht** (`io_zustimmung_ersetzt`).

## Auslegung

* **„angemessener Kostenvorschuss“** (§ 123a): Eingabe als `Wertung`.
* **Massegläubiger** (§ 123b Abs 1): Auch ihre Zustimmung kann nach Abs 2 ersetzt werden, weil dort allgemein von „eines Gläubigers“ die Rede ist.
* **Tag des Antrags** (§ 123b): Beide Fristen, für die Anmeldung und für die Klage, müssen im Modell vor dem Tag des Antrags abgelaufen sein. Läuft eine erst danach ab, ist nach dem Ablauf neu zu prüfen.
* **Sicherstellung einer bestrittenen Forderung**, deren Klage läuft: Sie wird bei 100 % Quote auch nur sichergestellt (§ 133 Abs 1); das Modell lässt die Sicherstellung daher genügen.

## Spannungen

### Sicherstellung genügt bei klaren Forderungen nicht
**Art:** Einschränkung

**Wortlaut:** § 123b Abs 2 (`NOR40118030`): „Der ausdrücklichen Zustimmung eines Gläubigers bedarf es nicht, wenn seine Forderung befriedigt oder beim Insolvenzverwalter sichergestellt worden ist“.

**Rechtsprechung:** OGH 17 Ob 2/26g (2026), Rz 18, als Nebenbemerkung: Befriedigung und Sicherstellung »stehen nicht wahlweise zur Verfügung«. »Ist eine Insolvenzforderung unstrittig, fällig und unbedingt, muss sie voll befriedigt werden«.

**Modell:** `Glaeubiger.keinHindernis` folgt der Entscheidung (`io_zustimmung_ersetzt`).

## Zeitlicher Bereich

* §§ 123 bis 123b und § 139 gelten so für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`). Davor standen die Regeln in §§ 166, 167 und § 139 KO (`NOR12040957`); § 123 (`NOR12023365`) betraf damals die Rechnung des Zwangsverwalters. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Verständigungen nach § 79 Abs 2 und 3, Aufhebung nach einem Sanierungsplan oder Zahlungsplan.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 123, 123a, 123b, 139 IO (Aufhebung mangels Vermögens, mit Einverständnis der Gläubiger, nach der Schlussverteilung, Rekurs), OGH 17 Ob 2/26g, 8 Ob 84/18p | `io_aufhebung_kein_vermoegen`, `io_zustimmung_ersetzt`, `io_aufhebung_einverstaendnis`, `io_aufhebung_betrag`, `io_aufhebung_verteilung`, `io_aufhebung_rekurs`

namespace AustrianLawLean.IO.Verfahrensaufhebung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.AufhebungWirkungen (zugriff)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Kein Vermögen (§ 123a) -/

/-- § 123a: Ist das Verfahren mangels Vermögens aufzuheben? `reicht`: Das Vermögen deckt die Kosten des Verfahrens. `vorschuss`: Ein angemessener Kostenvorschuss wird geleistet.
    * @nicht-modelliert p123/abs1/satz1: Öffentliche Bekanntmachung.
    * @nicht-modelliert p123/abs1/satz2: Anmerkung der Rechtskraft.
    * @nicht-modelliert p123/abs2: Verweis auf § 79.
    * @key p123a/t1/satz1
    * @key p123a/t1/satz2 -/
def mangelsVermoegens (reicht vorschuss : Wertung) : Ausgang := folgeWenn (reicht.nicht.und vorschuss.nicht)

/-- Ein Vorschuss hält das Verfahren am Leben. -/
theorem io_aufhebung_kein_vermoegen : mangelsVermoegens .nein .nein = .besteht ∧ mangelsVermoegens .nein .ja = .nichtGeregelt ∧ mangelsVermoegens .ja .nein = .nichtGeregelt ∧ mangelsVermoegens .offen .nein = .offen := by
  decide

/-! ## Mit Einverständnis (§ 123b) -/

/-- Wie die Forderung eines Gläubigers steht. -/
inductive Forderungsstand where
  /-- Unstrittig, fällig und ohne Bedingung. -/
  | klar
  /-- Bedingt: Bei einer Schlussverteilung würde sie nur sichergestellt. -/
  | bedingt
  /-- Bestritten. `fristEnde`: letzter Tag der Klagefrist. `klage`: Tag der Klage. -/
  | bestritten (fristEnde : Datum) (klage : Option Datum)
  deriving DecidableEq, Repr

/-- Ein Gläubiger, auf den es ankommt: Insolvenzgläubiger mit angemeldeter Forderung oder Massegläubiger. -/
structure Glaeubiger where
  /-- Er stimmt der Aufhebung ausdrücklich zu. -/
  stimmtZu : Bool
  /-- Seine Forderung ist voll bezahlt. -/
  bezahlt : Bool
  /-- Sie ist beim Insolvenzverwalter sichergestellt. -/
  sichergestellt : Bool
  /-- Wie sie steht. -/
  stand : Forderungsstand
  deriving DecidableEq, Repr

/-- § 123b Abs 2 mit 17 Ob 2/26g (dort obiter): Steht der Gläubiger der Aufhebung nicht entgegen? `antrag`: Tag, an dem die Aufhebung beantragt wird.
    * @key p123b/abs2 -/
def Glaeubiger.keinHindernis (g : Glaeubiger) (antrag : Datum) : Bool :=
  g.stimmtZu || g.bezahlt || (g.sichergestellt && g.stand ≠ .klar) || match g.stand with
    | .bestritten ende klage => Datum.lt ende antrag && !(klage.any fun k => Datum.le k antrag)
    | _ => false

/-- Eine klare Forderung muss bezahlt werden. Bei versäumter Klage braucht es nichts. -/
theorem io_zustimmung_ersetzt :
    let g : Glaeubiger := ⟨false, false, false, .klar⟩
    let a : Datum := ⟨2027, 9, 1⟩
    g.keinHindernis a = false ∧ { g with stimmtZu := true }.keinHindernis a = true ∧ { g with bezahlt := true }.keinHindernis a = true ∧ { g with sichergestellt := true }.keinHindernis a = false ∧ { g with sichergestellt := true, stand := .bedingt }.keinHindernis a = true ∧ { g with stand := .bedingt }.keinHindernis a = false ∧
    { g with stand := .bestritten ⟨2027, 8, 31⟩ none }.keinHindernis a = true ∧ { g with stand := .bestritten ⟨2027, 9, 1⟩ none }.keinHindernis a = false ∧ { g with stand := .bestritten ⟨2027, 8, 31⟩ (some ⟨2027, 9, 1⟩) }.keinHindernis a = false ∧ { g with stand := .bestritten ⟨2027, 8, 31⟩ (some ⟨2027, 9, 2⟩) }.keinHindernis a = true ∧ { g with sichergestellt := true, stand := .bestritten ⟨2027, 8, 31⟩ (some ⟨2027, 8, 1⟩) }.keinHindernis a = true := by
  decide

/-- § 123b Abs 1: Ist mit Einverständnis aufzuheben? `anmeldungsfrist`: ihr letzter Tag. `alle`: alle Insolvenzgläubiger mit angemeldeter Forderung und alle Massegläubiger.
    * @key p123b/abs1 -/
def mitEinverstaendnis (anmeldungsfrist antrag : Datum) (alle : List Glaeubiger) : Ausgang := if Datum.lt anmeldungsfrist antrag && alle.all (·.keinHindernis antrag) then .besteht else .nichtGeregelt

/-- Einer sagt nein und ist nicht bezahlt: keine Aufhebung. -/
theorem io_aufhebung_einverstaendnis :
    let ja : Glaeubiger := ⟨true, false, false, .klar⟩
    let nein : Glaeubiger := ⟨false, false, false, .klar⟩
    let m := mitEinverstaendnis ⟨2027, 6, 1⟩
    m ⟨2027, 9, 1⟩ [ja, ja] = .besteht ∧ m ⟨2027, 9, 1⟩ [ja, nein] = .nichtGeregelt ∧ m ⟨2027, 9, 1⟩ [ja, { nein with bezahlt := true }] = .besteht ∧ m ⟨2027, 6, 1⟩ [ja, ja] = .nichtGeregelt ∧ m ⟨2027, 6, 2⟩ [ja, ja] = .besteht := by
  decide

/-- 17 Ob 2/26g: Gilt der Gläubiger mit dieser Zahlung als bezahlt, und was kann er danach noch verlangen, in Cent? `zurEroeffnung`: Forderung mit Zinsen bis zur Eröffnung. `zinsenDanach`: Zinsen seit der Eröffnung; sie hindern die Aufhebung nicht. -/
def bezahltUndOffen (zurEroeffnung zinsenDanach gezahlt : Nat) : Bool × Nat := (decide (zurEroeffnung ≤ gezahlt), zurEroeffnung + zinsenDanach - gezahlt)

/-- 10.000 Euro Forderung, 400 Euro Zinsen während des Verfahrens: Mit 10.000 Euro ist er für die Aufhebung bezahlt, 400 Euro bleiben offen. -/
theorem io_aufhebung_betrag : bezahltUndOffen 1000000 40000 1000000 = (true, 40000) ∧ bezahltUndOffen 1000000 40000 999999 = (false, 40001) ∧ bezahltUndOffen 1000000 40000 1040000 = (true, 0) := by
  decide

/-! ## Nach der Verteilung (§ 139) und Rekurs -/

/-- § 139: Ist nach der Schlussverteilung aufzuheben?
    * @key p139/t1/satz1 -/
def nachSchlussverteilung (vollzugNachgewiesen : Bool) : Ausgang := if vollzugNachgewiesen then .besteht else .nichtGeregelt

/-- Nach der Aufhebung kann ein Insolvenzgläubiger den ganzen Rest verlangen, auch ohne Anmeldung (§ 60, OLG Wien 3 R 29/26w). -/
theorem io_aufhebung_verteilung : nachSchlussverteilung true = .besteht ∧ nachSchlussverteilung false = .nichtGeregelt ∧ zugriff .sonst (.insolvenz true) = .ganzerRest ∧ zugriff .sonst (.insolvenz false) = .ganzerRest := by
  decide

/-- Wer die Aufhebung nach § 139 bekämpfen will. -/
inductive Rekurswerber where
  /-- Der Verwalter. `wegenHonorar`: Es geht um sein eigenes Honorar. -/
  | verwalter (wegenHonorar : Bool)
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Insolvenz- oder Massegläubiger. `wegenVerteilungsentwurf`: Er rügt nur einen Fehler des Verteilungsentwurfs. `entwurfRechtskraeftig`: Dessen Genehmigung ist rechtskräftig. -/
  | glaeubiger (wegenVerteilungsentwurf entwurfRechtskraeftig : Bool)
  deriving DecidableEq, Repr

/-- RS0065224, RS0043768, 8 Ob 84/18p, 8 Ob 288/98f: Kann er das? -/
def rekurs : Rekurswerber → Ausgang
  | .verwalter wegenHonorar => befugnis (Wertung.ofBool wegenHonorar)
  | .schuldner => .ausgeschlossen
  | .glaeubiger wegenEntwurf rechtskraeftig => if wegenEntwurf && rechtskraeftig then .ausgeschlossen else .besteht

/-- Wer den Verteilungsentwurf für falsch hält, muss schon gegen diesen vorgehen. -/
theorem io_aufhebung_rekurs : rekurs (.verwalter true) = .besteht ∧ rekurs (.verwalter false) = .ausgeschlossen ∧ rekurs .schuldner = .ausgeschlossen ∧ rekurs (.glaeubiger true true) = .ausgeschlossen ∧ rekurs (.glaeubiger true false) = .besteht ∧ rekurs (.glaeubiger false true) = .besteht := by
  decide

end AustrianLawLean.IO.Verfahrensaufhebung
