import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Schenkungsmeldung
import AustrianLawLean.FinStrG.Strafrahmen

/-!
# Gefährdungstaten und Finanzordnungswidrigkeiten (§§ 48 bis 52 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 48 `NOR40093322`, § 48a `NOR40093323`, § 48b `NOR40240462`, § 49 `NOR40123233`, § 49a `NOR40123234`, § 49b `NOR40185974`, § 49c `NOR40218699`, § 49d `NOR40218700`, § 49e `NOR40254687`, § 50 `NOR40093325`, § 51 `NOR40173953`, § 51a `NOR40273561`, § 51b `NOR40264221`, § 52 `NOR40093327`.

* **§ 48 Abs 2:** „deren Höchstmaß bei vorsätzlicher Begehung 20 000 Euro, bei fahrlässiger Begehung 5 000 Euro beträgt“; **§ 48a Abs 2:** 40 000 und 4 000 Euro; **§ 48b Abs 2:** 100 000 und 10 000 Euro.
* **§ 49a Abs 3:** Strafbar ist, wer, „ohne hiedurch den Tatbestand eines mit strengerer Strafe bedrohten Finanzvergehens zu erfüllen, es vorsätzlich unterlässt, eine dem § 109b EStG 1988 entsprechende Mitteilung zu erstatten“; bis „zu 10 % des mitzuteilenden Betrages, höchstens jedoch bis zu 20 000 Euro“.
* **§ 49b Abs 2:** „Wer die Tat nach Abs. 1 grob fahrlässig begeht, ist mit Geldstrafe bis zu 25 000 Euro zu bestrafen. Die fahrlässige Übermittlung unrichtiger Daten ist nach dieser Bestimmung nicht strafbar.“ **Abs 3** (ebenso § 49c Abs 4): „§ 29 ist nicht anzuwenden.“
* **§ 49e Abs 4:** Bei Abs 1 Z 2 und 3 „tritt Straffreiheit einer Selbstanzeige unbeschadet der in § 29 Abs. 3 genannten Gründe auch dann nicht mehr ein, wenn eine solche erst mehr als ein Jahr ab dem Ende der Frist in § 18a Abs. 8 Z 2 oder 3 des Umsatzsteuergesetzes 1994 erstattet wird“.
* **§ 50 Abs 1:** Strafbar ist, wer „vorsätzlich unter Verletzung der abgabenrechtlichen Offenlegungs- oder Wahrheitspflicht für die Entrichtung von Abgabenschuldigkeiten ungerechtfertigt Zahlungserleichterungen erwirkt“.
* **§ 51 Abs 1:** gilt nur, „ohne hiedurch den Tatbestand eines anderen Finanzvergehens zu erfüllen“; **§ 51a Abs 1:** „ohne hiedurch den Tatbestand eines anderen Finanzvergehens mit Ausnahme eines solchen nach § 51 zu erfüllen“.
* **§ 51b Abs 1:** Strafbar ist, wer „mit dem Vorsatz, einen Geschäftsvorgang vorzutäuschen oder dessen wahren Gehalt zu verschleiern, für abgaben- oder monopolrechtlich zu führende Bücher oder Aufzeichnungen Belege verfälscht, falsche oder unrichtige Belege herstellt oder verfälschte, falsche oder unrichtige Belege verwendet“.
* **§ 52 Abs 2:** „Die selbstverschuldete Berauschung wird mit einer Geldstrafe bis zu 2 000 Euro geahndet; die Geldstrafe darf jedoch nicht höher bemessen werden, als sie das Gesetz für das im Rausch begangene Finanzvergehen androht.“

Früher: Die Beginntage stehen in `fassungAb`. § 51a ohne den Zusatz zu § 51: bis 31. Dezember 2025 (`NOR40173955`). § 51 vor 2016 `NOR40143685`, vor 15. Dezember 2012 `NOR40093326`. Frühere Beträge zu § 48b: `FruehereStrafen`.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 48 (VwGH 8 Treffer), §§ 48a, 48b, 49a, 49b (VwGH je 0), § 49 (Justiz 4, VwGH 87, die ersten fünfzig gelesen), § 50 (VwGH 2), § 51 (Justiz 2, VwGH 28). § 51a (VwGH 0), § 52 (VwGH 0, Justiz 4); VfGH zu §§ 49 und 51 (2 und 1, zum Verfahren); Suchworte »FinStrG UND Barmittel« (VwGH 0). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 94/16/0230:** § 48 ist ein »Gefährdungsdelikt«, die Strafe »nicht vom Nachweis eines Schmuggels oder einer Verkürzung von Eingangsabgaben abhängig«.
* **VwGH 2011/16/0080** (ständige Rechtsprechung): Bei § 49 Abs 1 lit a muss sich der Vorsatz nur auf die Versäumung des Zahlungstermins beziehen. Die Bekanntgabe der Höhe ist ein »Strafausschließungsgrund«; warum sie unterblieb, ist gleichgültig. **VwGH 2007/15/0165:** Zahlungsschwierigkeiten schließen den Vorsatz nicht aus.
* **VwGH 2003/17/0249:** Zur Hinterziehung (§ 33) wird die Nichtzahlung erst durch eine zusätzliche Verletzung der Anzeige-, Offenlegungs- oder Wahrheitspflicht. **VwGH 2002/13/0222:** Liegt § 33 Abs 2 lit a vor, geht § 49 Abs 1 lit a darin auf.
* **VwGH 2006/15/0308:** Wer vorsätzlich keine Steuererklärung abgibt, begeht als erfasster Steuerpflichtiger die Ordnungswidrigkeit nach § 51 Abs 1 lit a. **OGH RS0052748:** Die Nichtabgabe ist »grundsätzlich nur als Finanzordnungswidrigkeit« strafbar; bei zutreffender Schätzung ist eine vollendete Verkürzung »begrifflich ausgeschlossen«.
  Ein Versuch der Hinterziehung bleibt möglich: »Vorsatz, sich durch Nichtfatieren der Steuerpflicht überhaupt zu entziehen und darnach verspätete, wenn auch richtige bescheidmäßige Festlegung begründet Haftung wegen Versuchs.« (Beisatz T3, OGH RS0052748)
  Ein von vornherein untauglicher Versuch ist das auch dann nicht, wenn der Täter mit einer Schätzung rechnet (T4). Wer nur eine verspätete, aber richtige Festsetzung will, hat keinen Verkürzungsvorsatz (T2), und die bloße Nichtabgabe »muß an sich noch nicht versuchte Abgabenhinterziehung begründen« (T6, OGH RS0052748). Siehe `Tatbestand.standBeiNichtabgabe` und `Versuch`.
* **OGH RS0086783** und **RS0086784:** Volle Berauschung nach § 52 liegt nicht schon beim Wegfall von Hemmungen vor, sondern erst, wenn dem Täter die Einsichts- oder die Steuerungsfähigkeit fehlt.
* **VwGH 2011/16/0073:** Das Lohnkonto gehört zu den Aufzeichnungen nach § 51 Abs 1 lit c.

## Befunde

* **Manipulierte Kasse: Seit 2026 ist das Verhältnis von §§ 51 und 51a geregelt** (`programm_und_buchfuehrung`): § 51a geht vor. Bis Ende 2025 (`NOR40173953`, `NOR40173955`) sollte jede der beiden Bestimmungen nur gelten, „ohne hiedurch den Tatbestand eines anderen Finanzvergehens zu erfüllen“. Erfüllt eine Tat beide, ist das Ergebnis für diese Zeit `offen`.
  **Lesart:** Eine Bestimmung kann nicht zugunsten einer zurücktreten, die selbst nicht angewendet wird. Eine der beiden bleibt also; es liegt nahe, dass das § 51a mit der höheren Strafe ist (bis 25 000 statt 5 000 Euro).
  **Gegenlesart:** Nach dem Wortlaut treten beide zurück, die Tat ist nach §§ 51 und 51a nicht strafbar. Eine Entscheidung dazu ist nicht gefunden.
* **Bargeld an der Grenze:** Wer es aus einfacher Unachtsamkeit nicht anmeldet, dem drohen bis 10 000 Euro; bei den Meldepflichten der §§ 49b bis 49e bleibt leichte Fahrlässigkeit straflos (`hoechststrafen_je_verstoss`).
* **Keine Selbstanzeige beim länderbezogenen Bericht und bei gemeldeten Steuergestaltungen**; bei der Schenkungsmeldung und bei Zahlungsdienstleistern nur ein Jahr lang (`selbstanzeige_ordnungswidrigkeiten`).

## Nicht modelliert

* Ob eine Pflicht verletzt ist: Das bestimmen BAO, EStG, UStG, VPDG, EU-MPfG und Zollrecht. § 49 Abs 1 lit a prüft `Tatbestand.finanzordnungswidrigkeit49`, § 49a Abs 1 `Schenkungsmeldung.beurteile`; dort bleiben die Fristfragen offen, die dort stehen (Issue #41).
* Dass § 49 hinter § 33 zurücktritt (VwGH 2002/13/0222), und das Verhältnis des § 51b zu §§ 33 und 39: Beides steht nicht im Text; `nachrangig` gibt nur die ausdrücklichen Regeln wieder.
* Gerichtlich strafbare Taten im Rausch und die Grenze zwischen Rausch und verminderter Zurechnungsfähigkeit (`Schuld`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 48a, 48b, 49, 49a, 49b, 49c, 49d, 49e, 50, 51, 51a, 51b, 52 FinStrG (Gefährdungstaten, Finanzordnungswidrigkeiten, Nachrang, Selbstanzeige, Berauschung), VwGH 94/16/0230, 2011/16/0080, 2003/17/0249, 2006/15/0308, OGH RS0052748 | `hoechststrafen_je_verstoss`, `nachrang_faelle`, `programm_und_buchfuehrung`, `selbstanzeige_ordnungswidrigkeiten`, `rausch_nie_strenger`

namespace AustrianLawLean.FinStrG.Ordnungswidrigkeiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open Strafrahmen (Delikt)
open Tatbestand (Schuldform)

/-! ## Die Pflichten (§§ 48 bis 51b) -/

/-- Jede Pflichtverletzung, die §§ 48 bis 51b nennen. Ob sie vorliegt, ist nach dem jeweiligen Abgaben-, Zoll- oder Monopolrecht zu beurteilen. -/
inductive Verstoss where
  /-- § 48 Abs 1 lit a: Verschlussmittel oder Nämlichkeitszeichen beschädigt, abgelöst oder unwirksam gemacht. -/
  | verschlussBeschaedigt
  /-- § 48 Abs 1 lit b: gesicherte Räume, Anlagen, Umschließungen oder Vorrichtungen so verändert, dass die Verschlusssicherheit nicht mehr gegeben ist. -/
  | raumVeraendert
  /-- § 48 Abs 1 lit c: ein für den Zollverschluss zugelassenes Beförderungsmittel so verändert, dass die Voraussetzungen der Zulassung fehlen. -/
  | fahrzeugVeraendert
  /-- § 48 Abs 1 lit d: ein Beförderungsmittel mit geheimen oder schwer zu entdeckenden Räumen oder Zugängen entgegen den zollrechtlichen Vorschriften verwendet. -/
  | geheimesVersteck
  /-- § 48a Abs 1 Z 1: unrichtige oder unvollständige Angaben oder Unterlagen im Verfahren zur Erteilung eines Präferenznachweises. -/
  | praeferenzErteilung
  /-- § 48a Abs 1 Z 2: ebenso bei Ausstellung eines Präferenznachweises oder einer Lieferantenerklärung. -/
  | praeferenzAusstellung
  /-- § 48a Abs 1 Z 3: ebenso in einem Nachprüfungsverfahren. -/
  | praeferenzNachpruefung
  /-- § 48b Abs 1 Z 1: Barmittel nicht, nicht richtig oder nicht vollständig angemeldet oder nicht zur Kontrolle bereitgestellt (Art 3 VO 2018/1672). -/
  | barmittelAnmeldung
  /-- § 48b Abs 1 Z 2: Offenlegungserklärung nicht, unrichtig, unvollständig oder zu spät abgegeben (Art 4 VO 2018/1672). -/
  | barmittelOffenlegung
  /-- § 48b Abs 1 Z 3: Pflichten nach § 17b Abs 1 oder 2 ZollR-DG verletzt. -/
  | barmittelZollrecht
  /-- § 49 Abs 1 lit a: Selbst zu berechnende Abgabe nicht bis zum fünften Tag nach Fälligkeit entrichtet und Höhe nicht bekanntgegeben (`Tatbestand.finanzordnungswidrigkeit49`). -/
  | nichtEntrichtet
  /-- § 49 Abs 1 lit b: durch unrichtige Voranmeldung ungerechtfertigte Gutschrift geltend gemacht. -/
  | voranmeldungGutschrift
  /-- § 49a Abs 1: Schenkungsmeldung nach § 121a BAO unterlassen (`Schenkungsmeldung.beurteile`). -/
  | schenkungsmeldung
  /-- § 49a Abs 3: Mitteilung nach § 109b EStG unterlassen. -/
  | mitteilungAusland
  /-- § 49b Abs 1 Z 1: länderbezogener Bericht nicht fristgerecht übermittelt. -/
  | berichtVerspaetet
  /-- § 49b Abs 1 Z 2 erster Fall: meldepflichtige Punkte nicht übermittelt. -/
  | berichtUnvollstaendig
  /-- § 49b Abs 1 Z 2 zweiter Fall: meldepflichtige Punkte unrichtig übermittelt. -/
  | berichtUnrichtig
  /-- § 49c Abs 1 Z 1: Meldung nicht oder nicht vollständig erstattet. -/
  | gestaltungNichtGemeldet
  /-- § 49c Abs 1 Z 2: Meldepflicht nicht fristgerecht erfüllt. -/
  | gestaltungVerspaetet
  /-- § 49c Abs 1 Z 3: unrichtige Informationen gemeldet. -/
  | gestaltungUnrichtig
  /-- § 49c Abs 1 Z 4: Pflichten nach § 11 EU-MPfG nicht oder nicht vollständig erfüllt. -/
  | gestaltungParagraph11
  /-- § 49d Abs 1: Aufzeichnungen einer Plattform (§ 18 Abs 11 oder 12 UStG) nicht geführt, aufbewahrt oder übermittelt. -/
  | plattformaufzeichnung
  /-- § 49e Abs 1 Z 1: Zahlungsdienstleister führt die Aufzeichnungen nach § 18a Abs 1 UStG nicht. -/
  | zahlungsaufzeichnung
  /-- § 49e Abs 1 Z 2: Informationen nicht, unrichtig, unvollständig oder zu spät übermittelt. -/
  | zahlungsuebermittlung
  /-- § 49e Abs 1 Z 3: Informationen nicht oder zu spät berichtigt oder vervollständigt. -/
  | zahlungsberichtigung
  /-- § 49e Abs 1 Z 4: Aufbewahrungspflicht verletzt. -/
  | zahlungsaufbewahrung
  /-- § 50: Zahlungserleichterung unter Verletzung der Offenlegungs- oder Wahrheitspflicht ungerechtfertigt erwirkt. -/
  | zahlungserleichterung
  /-- § 51 Abs 1 lit a: Anzeige-, Offenlegungs- oder Wahrheitspflicht. -/
  | offenlegung
  /-- § 51 Abs 1 lit b: Verwendungspflicht. -/
  | verwendung
  /-- § 51 Abs 1 lit c erster Fall: Führung oder Aufbewahrung von Büchern oder Aufzeichnungen. -/
  | buchfuehrung
  /-- § 51 Abs 1 lit c zweiter Fall: Einrichtung technischer Sicherheitsvorkehrungen (seit 2016). -/
  | sicherheitseinrichtung
  /-- § 51 Abs 1 lit d: Ausstellung oder Aufbewahrung von Belegen. -/
  | belege
  /-- § 51 Abs 1 lit e: amtliche Aufsicht oder Kontrolle erschwert, verhindert oder daran nicht mitgewirkt. -/
  | aufsicht
  /-- § 51 Abs 1 lit f: zollrechtliche Gestellungspflicht. -/
  | gestellung
  /-- § 51 Abs 1 lit g: abgabenrechtliches Verbot von Barzahlungen (seit 2016). -/
  | barzahlung
  /-- § 51a: Bücher, Aufzeichnungen oder Systeme durch ein Manipulationsprogramm verfälscht (seit 2016). -/
  | programmverfaelschung
  /-- § 51b: Belege verfälscht, falsch hergestellt oder verwendet, um einen Geschäftsvorgang vorzutäuschen oder zu verschleiern (seit 20. Juli 2024). -/
  | falscheBelege
  deriving DecidableEq, Repr

/-- Seit wann die Fassung gilt, die hier umgesetzt ist, und ob die Tat davor nach §§ 48 bis 51b gar nicht mit Strafe bedroht war (`true`) oder nach einer hier nicht verglichenen Fassung (`false`). -/
def fassungAb : Verstoss → Geltung.Novelle × Bool
  | .verschlussBeschaedigt | .raumVeraendert | .fahrzeugVeraendert | .geheimesVersteck | .praeferenzErteilung | .praeferenzAusstellung | .praeferenzNachpruefung | .zahlungserleichterung => (.mindestgeldstrafe2007, false)
  | .barmittelAnmeldung | .barmittelOffenlegung | .barmittelZollrecht => (.barmittel2021, false)
  | .nichtEntrichtet | .voranmeldungGutschrift => (.novelle2011, false)
  | .schenkungsmeldung => (.schenkungsmeldung2008, true)
  | .mitteilungAusland => (.novelle2011, false)
  | .berichtVerspaetet | .berichtUnvollstaendig | .berichtUnrichtig => (.laenderbericht2016, true)
  | .gestaltungNichtGemeldet | .gestaltungVerspaetet | .gestaltungUnrichtig | .gestaltungParagraph11 => (.meldepflicht2020, true)
  | .plattformaufzeichnung => (.plattformen2020, true)
  | .zahlungsaufzeichnung | .zahlungsuebermittlung | .zahlungsberichtigung | .zahlungsaufbewahrung => (.zahlungsdienstleister2024, true)
  | .offenlegung | .verwendung | .buchfuehrung | .belege | .gestellung => (.mindestgeldstrafe2007, false)
  | .aufsicht => (.novelle2012, false)
  | .sicherheitseinrichtung | .barzahlung | .programmverfaelschung => (.grobeFahrlaessigkeit2016, true)
  | .falscheBelege => (.novelle2024, true)

/-- Das Delikt je nach Schuldform. §§ 48 bis 48b: Vorsatz und jede Fahrlässigkeit. §§ 49b bis 49e: Vorsatz und grobe Fahrlässigkeit, ausgenommen die fahrlässige Übermittlung unrichtiger Daten im länderbezogenen Bericht (§ 49b Abs 2 Satz 2). Alle anderen: nur Vorsatz. -/
def delikt (v : Verstoss) (s : Schuldform) : Option Delikt :=
  let vorsatz := s.istVorsatz
  let grob := vorsatz || decide (s = .grobFahrlaessig)
  let nurVorsatz := fun d => if vorsatz then some d else none
  let auchGrob := fun (f : Bool → Delikt) => if grob then some (f vorsatz) else none
  match v with
  | .verschlussBeschaedigt | .raumVeraendert | .fahrzeugVeraendert | .geheimesVersteck => some (.verschlusssicherheit vorsatz)
  | .praeferenzErteilung | .praeferenzAusstellung | .praeferenzNachpruefung => some (.praeferenznachweis vorsatz)
  | .barmittelAnmeldung | .barmittelOffenlegung | .barmittelZollrecht => some (.barmittel vorsatz)
  | .nichtEntrichtet | .voranmeldungGutschrift => nurVorsatz .finanzordnungswidrigkeit49
  | .schenkungsmeldung => nurVorsatz .schenkungsmeldung
  | .mitteilungAusland => nurVorsatz .mitteilungAusland
  | .berichtUnrichtig => nurVorsatz (.meldepflicht true)
  | .berichtVerspaetet | .berichtUnvollstaendig | .gestaltungNichtGemeldet | .gestaltungVerspaetet | .gestaltungUnrichtig | .gestaltungParagraph11 | .plattformaufzeichnung | .zahlungsaufzeichnung | .zahlungsuebermittlung | .zahlungsberichtigung | .zahlungsaufbewahrung => auchGrob .meldepflicht
  | .zahlungserleichterung => nurVorsatz .zahlungserleichterung
  | .offenlegung | .verwendung | .buchfuehrung | .sicherheitseinrichtung | .belege | .aufsicht | .gestellung | .barzahlung => nurVorsatz .finanzordnungswidrigkeit51
  | .programmverfaelschung => nurVorsatz .programmverfaelschung
  | .falscheBelege => nurVorsatz .falscheBelege

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | vergehen (d : Delikt)
  /-- Der Tatbestand ist erfüllt, tritt aber hinter ein anderes Finanzvergehen zurück. -/
  | verdraengt
  | keines
  /-- Die Fassung an diesem Tag ist nicht hinterlegt, oder das Verhältnis der §§ 51 und 51a ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Welches andere Finanzvergehen dieselbe Tat erfüllt. -/
inductive Daneben where
  | keines
  /-- Eine Ordnungswidrigkeit nach § 51. -/
  | paragraph51
  /-- Die Ordnungswidrigkeit nach § 51a (gibt es seit 2016). -/
  | paragraph51a
  /-- Ein anderes als §§ 51 und 51a, mit strengerer Strafe bedroht als die geprüfte Tat (`strenger`) oder nicht. -/
  | anderes (strenger : Bool)
  deriving DecidableEq, Repr

/-- Tritt die Tat zurück? § 51 hinter jedem anderen Finanzvergehen, § 51a seit 2026 hinter jedem außer § 51, § 49a Abs 3 nur hinter einem strenger bedrohten (dazu gehört § 51a mit 25 000 Euro, nicht § 51). Bis Ende 2025 schlossen §§ 51 und 51a einander wechselseitig aus: `offen` (beide Lesarten im Kopf). -/
def nachrangig (recht : Datum) (v : Verstoss) (n : Daneben) : Wertung :=
  match v with
  | .offenlegung | .verwendung | .buchfuehrung | .sicherheitseinrichtung | .belege | .aufsicht | .gestellung | .barzahlung => match n with | .anderes _ => .ja | .paragraph51a => if seit .zuschlag2026 recht then .ja else .offen | .paragraph51 | .keines => .nein
  | .programmverfaelschung => match n with | .anderes _ => .ja | .paragraph51 => if seit .zuschlag2026 recht then .nein else .offen | .paragraph51a | .keines => .nein
  | .mitteilungAusland => match n with | .anderes strenger => Wertung.ofBool strenger | .paragraph51a => .ja | .paragraph51 | .keines => .nein
  | _ => .nein

/-- §§ 48 bis 51b: das Ergebnis am Tag `recht`. -/
def beurteile (recht : Datum) (v : Verstoss) (s : Schuldform) (n : Daneben) : Ergebnis :=
  if !seit (fassungAb v).1 recht then (if (fassungAb v).2 then .keines else .offen)
  else match delikt v s with
    | none => .keines
    | some d => match nachrangig recht v n with
      | .ja => .verdraengt
      | .nein => .vergehen d
      | .offen => .offen

/-- Höchststrafe in Cent bei einem Betrag von 100 000 Euro (nur für die wertabhängigen Taten von Bedeutung). -/
def hoechstBeispiel (recht : Datum) (v : Verstoss) (s : Schuldform) : Option Nat :=
  match beurteile recht v s .keines with
  | .vergehen d => some (Strafrahmen.geldstrafeHoechstCent d 10000000)
  | _ => none

/-- Jeder Tatbestand einmal: Höchststrafen in Euro bei Vorsatz, grober und leichter Fahrlässigkeit. -/
theorem hoechststrafen_je_verstoss :
    let e := fun (v : Verstoss) => ([.vorsatz, .grobFahrlaessig, .leichtFahrlaessig] : List Schuldform).map fun s => (hoechstBeispiel ⟨2026, 6, 1⟩ v s).map (· / 100)
    let alle := fun (vs : List Verstoss) (w : List (Option Nat)) => vs.all fun v => decide (e v = w)
    alle [.verschlussBeschaedigt, .raumVeraendert, .fahrzeugVeraendert, .geheimesVersteck] [some 20000, some 5000, some 5000] = true ∧ alle [.praeferenzErteilung, .praeferenzAusstellung, .praeferenzNachpruefung] [some 40000, some 4000, some 4000] = true ∧
    alle [.barmittelAnmeldung, .barmittelOffenlegung, .barmittelZollrecht] [some 100000, some 10000, some 10000] = true ∧ alle [.nichtEntrichtet, .voranmeldungGutschrift] [some 50000, none, none] = true ∧
    alle [.schenkungsmeldung, .mitteilungAusland] [some 10000, none, none] = true ∧
    alle [.berichtVerspaetet, .berichtUnvollstaendig, .gestaltungNichtGemeldet, .gestaltungVerspaetet, .gestaltungUnrichtig, .gestaltungParagraph11, .plattformaufzeichnung, .zahlungsaufzeichnung, .zahlungsuebermittlung, .zahlungsberichtigung, .zahlungsaufbewahrung]
      [some 50000, some 25000, none] = true ∧
    alle [.berichtUnrichtig] [some 50000, none, none] = true ∧ alle [.zahlungserleichterung, .offenlegung, .verwendung, .buchfuehrung, .sicherheitseinrichtung, .belege, .aufsicht, .gestellung, .barzahlung] [some 5000, none, none] = true ∧
    alle [.programmverfaelschung] [some 25000, none, none] = true ∧ alle [.falscheBelege] [some 100000, none, none] = true := by
  decide +kernel

/-- Grenztage: Vor dem Beginn ist die Tat straflos nach §§ 48 bis 51b oder die Fassung nicht hinterlegt. Zuletzt: Leichte Fahrlässigkeit genügt bei § 49 nicht. -/
theorem ordnungswidrigkeiten_grenztage :
    let b := fun r v => beurteile r v .vorsatz .keines
    b ⟨2007, 12, 28⟩ .geheimesVersteck = .offen ∧ b ⟨2007, 12, 29⟩ .geheimesVersteck = .vergehen (.verschlusssicherheit true) ∧ b ⟨2021, 12, 30⟩ .barmittelAnmeldung = .offen ∧ b ⟨2021, 12, 31⟩ .barmittelAnmeldung = .vergehen (.barmittel true) ∧
    b ⟨2010, 12, 31⟩ .nichtEntrichtet = .offen ∧ b ⟨2011, 1, 1⟩ .nichtEntrichtet = .vergehen .finanzordnungswidrigkeit49 ∧ b ⟨2008, 7, 31⟩ .schenkungsmeldung = .keines ∧ b ⟨2008, 8, 1⟩ .schenkungsmeldung = .vergehen .schenkungsmeldung ∧
    b ⟨2010, 12, 31⟩ .mitteilungAusland = .offen ∧ b ⟨2011, 1, 1⟩ .mitteilungAusland = .vergehen .mitteilungAusland ∧ b ⟨2016, 8, 1⟩ .berichtVerspaetet = .keines ∧ b ⟨2016, 8, 2⟩ .berichtVerspaetet = .vergehen (.meldepflicht true) ∧
    b ⟨2020, 6, 30⟩ .gestaltungVerspaetet = .keines ∧ b ⟨2020, 7, 1⟩ .gestaltungVerspaetet = .vergehen (.meldepflicht true) ∧ b ⟨2019, 12, 31⟩ .plattformaufzeichnung = .keines ∧ b ⟨2020, 1, 1⟩ .plattformaufzeichnung = .vergehen (.meldepflicht true) ∧
    b ⟨2023, 12, 31⟩ .zahlungsuebermittlung = .keines ∧ b ⟨2024, 1, 1⟩ .zahlungsuebermittlung = .vergehen (.meldepflicht true) ∧ b ⟨2007, 12, 28⟩ .belege = .offen ∧ b ⟨2007, 12, 29⟩ .belege = .vergehen .finanzordnungswidrigkeit51 ∧
    b ⟨2012, 12, 14⟩ .aufsicht = .offen ∧ b ⟨2012, 12, 15⟩ .aufsicht = .vergehen .finanzordnungswidrigkeit51 ∧ b ⟨2015, 12, 31⟩ .barzahlung = .keines ∧ b ⟨2016, 1, 1⟩ .barzahlung = .vergehen .finanzordnungswidrigkeit51 ∧
    b ⟨2024, 7, 19⟩ .falscheBelege = .keines ∧ b ⟨2024, 7, 20⟩ .falscheBelege = .vergehen .falscheBelege ∧
    beurteile ⟨2026, 6, 1⟩ .nichtEntrichtet .leichtFahrlaessig .keines = .keines := by
  decide +kernel

/-- Der Nachrang in allen Kombinationen, heute. -/
theorem nachrang_faelle :
    let r : Datum := ⟨2026, 6, 1⟩
    let n := fun v => ([.keines, .paragraph51, .paragraph51a, .anderes false, .anderes true] : List Daneben).map (nachrangig r v)
    (([.offenlegung, .verwendung, .buchfuehrung, .sicherheitseinrichtung, .belege, .aufsicht, .gestellung, .barzahlung] : List Verstoss).all fun v => decide (n v = [.nein, .nein, .ja, .ja, .ja])) = true ∧
    n .programmverfaelschung = [.nein, .nein, .nein, .ja, .ja] ∧ n .mitteilungAusland = [.nein, .nein, .ja, .nein, .ja] ∧ n .falscheBelege = [.nein, .nein, .nein, .nein, .nein] ∧ beurteile r .belege .vorsatz (.anderes true) = .verdraengt := by
  decide +kernel

/-- **Befund:** Wer die Kasse mit einem Programm verfälscht und damit auch § 51 erfüllt, wird seit 1. Jänner 2026 nur nach § 51a bestraft. Bis Ende 2025 ist das Verhältnis für beide Bestimmungen offen; gegenüber anderen Finanzvergehen traten schon damals beide zurück. -/
theorem programm_und_buchfuehrung :
    beurteile ⟨2025, 12, 31⟩ .programmverfaelschung .vorsatz .paragraph51 = .offen ∧ beurteile ⟨2025, 12, 31⟩ .buchfuehrung .vorsatz .paragraph51a = .offen ∧
    beurteile ⟨2026, 1, 1⟩ .programmverfaelschung .vorsatz .paragraph51 = .vergehen .programmverfaelschung ∧ beurteile ⟨2026, 1, 1⟩ .buchfuehrung .vorsatz .paragraph51a = .verdraengt ∧
    beurteile ⟨2025, 12, 31⟩ .programmverfaelschung .vorsatz (.anderes true) = .verdraengt ∧ beurteile ⟨2025, 12, 31⟩ .buchfuehrung .vorsatz (.anderes false) = .verdraengt ∧ beurteile ⟨2025, 12, 31⟩ .programmverfaelschung .vorsatz .keines = .vergehen .programmverfaelschung := by
  decide +kernel

/-- Dieselben Beträge wie in `BAO/AufzeichnungenUndKasse` (§§ 49d und 51a). -/
theorem gleich_wie_bao :
    BAO.AufzeichnungenUndKasse.strafrahmenPlattform true .vorsatz = .obergrenzeCent (Strafrahmen.geldstrafeHoechstCent (.meldepflicht true) 0) ∧ BAO.AufzeichnungenUndKasse.strafrahmenPlattform true .grob = .obergrenzeCent (Strafrahmen.geldstrafeHoechstCent (.meldepflicht false) 0) ∧
    BAO.AufzeichnungenUndKasse.verfaelschung true true false .vorsatz = .obergrenzeCent (Strafrahmen.geldstrafeHoechstCent .programmverfaelschung 0) := by
  decide

/-- Dieselbe Strafe wie in `Schenkungsmeldung` (§ 49a Abs 1). -/
theorem gleich_wie_schenkungsmeldung (w : Nat) : Strafrahmen.geldstrafeHoechstCent .schenkungsmeldung w = Schenkungsmeldung.hoechstCent w := rfl

/-! ## Selbstanzeige (§§ 49a Abs 2, 49b Abs 3, 49c Abs 4, 49e Abs 4) -/

/-- Besonderheiten der Selbstanzeige bei den Ordnungswidrigkeiten. -/
inductive Selbstanzeigeregel where
  /-- Nur § 29. -/
  | allgemein
  /-- „§ 29 ist nicht anzuwenden.“ -/
  | ausgeschlossen
  /-- § 29, aber nur bis ein Jahr nach dem Ende der Frist. -/
  | nurEinJahr
  deriving DecidableEq, Repr

/-- Welche Regel gilt? -/
def selbstanzeigeregel : Verstoss → Selbstanzeigeregel
  | .berichtVerspaetet | .berichtUnvollstaendig | .berichtUnrichtig | .gestaltungNichtGemeldet | .gestaltungVerspaetet | .gestaltungUnrichtig | .gestaltungParagraph11 => .ausgeschlossen
  | .schenkungsmeldung | .zahlungsuebermittlung | .zahlungsberichtigung => .nurEinJahr
  | _ => .allgemein

/-- Kann eine Selbstanzeige, die am `anzeige` einlangt, noch straffrei machen, wenn § 29 im Übrigen erfüllt ist? `fristEnde`: Ende der Anzeige- oder Übermittlungsfrist. -/
def selbstanzeigeMoeglich (v : Verstoss) (fristEnde anzeige : Datum) : Bool :=
  match selbstanzeigeregel v with
  | .allgemein => true
  | .ausgeschlossen => false
  | .nurEinJahr => Datum.le anzeige (fristEnde.plusJahre 1)

/-- Die Regel je Tatbestand und die Jahresgrenze auf den Tag; bei der Schenkungsmeldung dasselbe Ergebnis wie dort. -/
theorem selbstanzeige_ordnungswidrigkeiten :
    let ende : Datum := ⟨2027, 1, 20⟩
    selbstanzeigeMoeglich .zahlungsuebermittlung ende ⟨2028, 1, 20⟩ = true ∧ selbstanzeigeMoeglich .zahlungsuebermittlung ende ⟨2028, 1, 21⟩ = false ∧ selbstanzeigeMoeglich .zahlungsberichtigung ende ⟨2028, 1, 21⟩ = false ∧ selbstanzeigeMoeglich .schenkungsmeldung ende ⟨2028, 1, 20⟩ = true ∧ selbstanzeigeMoeglich .schenkungsmeldung ende ⟨2028, 1, 21⟩ = false ∧
    Schenkungsmeldung.selbstanzeige ende.toTag (⟨2028, 1, 20⟩ : Datum).toTag = .nichtDurchAbs2Ausgeschlossen ∧ Schenkungsmeldung.selbstanzeige ende.toTag (⟨2028, 1, 21⟩ : Datum).toTag = .ausgeschlossen ∧
    (([.berichtVerspaetet, .berichtUnvollstaendig, .berichtUnrichtig, .gestaltungNichtGemeldet, .gestaltungVerspaetet, .gestaltungUnrichtig, .gestaltungParagraph11] : List Verstoss).any fun v => selbstanzeigeMoeglich v ende ende) = false ∧
    (([.zahlungsaufzeichnung, .zahlungsaufbewahrung, .plattformaufzeichnung, .mitteilungAusland, .barmittelAnmeldung, .falscheBelege, .offenlegung] : List Verstoss).all fun v => selbstanzeigeMoeglich v ende ⟨2035, 1, 1⟩) = true := by
  decide +kernel

/-! ## Selbstverschuldete Berauschung (§ 52) -/

/-- § 52 Abs 2: Höchststrafe in Cent für ein Finanzvergehen im Vollrausch: 2 000 Euro, aber nie mehr, als das Vergehen selbst androht. -/
def rauschHoechstCent (d : Delikt) (wertCent : Nat) : Nat := min 200000 (Strafrahmen.geldstrafeHoechstCent d wertCent)

/-- Schmuggel von 5 000 Euro Abgaben im Vollrausch: bis 2 000 statt 10 000 Euro; bei 500 Euro Abgaben bis 1 000 Euro. -/
theorem rausch_beispiele : rauschHoechstCent (.eingangsabgaben false) 500000 = 200000 ∧ rauschHoechstCent (.eingangsabgaben false) 50000 = 100000 ∧ Strafrahmen.geldstrafeHoechstCent (.eingangsabgaben false) 500000 = 1000000 := by
  decide

/-- Die Berauschung wird nie strenger bestraft als die Tat selbst. -/
theorem rausch_nie_strenger (d : Delikt) (w : Nat) : rauschHoechstCent d w ≤ Strafrahmen.geldstrafeHoechstCent d w := Nat.min_le_right _ _

end AustrianLawLean.FinStrG.Ordnungswidrigkeiten
