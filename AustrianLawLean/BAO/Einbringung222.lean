import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Nachsicht235
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sicherheit, Haftung, Mahngebühr, Einbringung und Sicherstellung (§§ 222 bis 233 BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 222 (`NOR40247346`), § 223 (`NOR12043999`), § 224 (`NOR12044000`), § 225 (`NOR40145077`), § 226 (`NOR12044002`),
§ 227a (`NOR40254852`), § 229a (`NOR40115720`), § 231 (`NOR12044007`), § 232 (`NOR40104682`), § 233 (`NOR12044009`). CC BY 4.0.

**§ 232 Abs 1 Satz 1:** „Die Abgabenbehörde kann, sobald der Tatbestand verwirklicht ist, an den die Abgabenvorschriften die Abgabepflicht
knüpfen, selbst bevor die Abgabenschuld dem Ausmaß nach feststeht, bis zum Eintritt der Vollstreckbarkeit (§ 226) an den Abgabepflichtigen
einen Sicherstellungsauftrag erlassen, um einer Gefährdung oder wesentlichen Erschwerung der Einbringung der Abgabe zu begegnen.“

## Was das Modul rechnet

Sicherheitsleistung (`sicherheitsart`, `wertpapierTauglich`, `sicherheitswert`, `sicherheitErgaenzen`), Haftungsbescheid
(`haftungsfristEnde`, `haftungsbescheidVerjaehrungHindert`), sachliche Haftung (`sachhaftungsweg`), Vollstreckbarkeit dem Ausmaß nach
(`vollstreckbarCent`), Mahngebühr bei Landes- und Gemeindeabgaben (`mahngebuehrCent`, `mahngebuehr227a`), Rückstandsbescheinigung
(`rueckstandCent`), Aussetzung der Einbringung (`einbringungAussetzen`) und Sicherstellungsauftrag (`sicherstellung`).
Die Mahnung und die Einbringung selbst (§§ 227 bis 230) stehen in `AbgEO.Vollstreckbarkeit`.

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text) zu `BAO §231` und `§232`:

* ECLI:AT:VWGH:2003:1997140128.X03: »Maßnahmen nach § 231 BAO führen nur zu behördeninternen Vorgängen, hinsichtlich derer dem
  Abgabepflichtigen kein Rechtsanspruch zusteht und über die auch keine Bescheide erlassen werden.«
* ECLI:AT:VWGH:2024:RA2023150040.L10: Ein Sicherstellungsauftrag ohne den Vermerk nach § 232 Abs 2 lit c »kann nicht die Grundlage für das
  gerichtliche Sicherungsverfahren bilden«.
* ECLI:AT:VWGH:2024:RA2024130027.L01: Im Beschwerdeverfahren gegen den Sicherstellungsauftrag wird nur geprüft, ob bei seiner Erlassung die
  Voraussetzungen gegeben waren.
* ECLI:AT:VWGH:2024:RA2024130027.L02: Die Annahme der Gefährdung braucht Tatsachenfeststellungen.
* ECLI:AT:VWGH:2023:RA2021130118.L03 (Stammrechtssatz): »Ob der Abgabenanspruch tatsächlich entstanden ist, ist in einem
  Sicherstellungsverfahren nicht zu entscheiden.«

## Befunde

* **Gerechnet** (`bao_mahngebuehr_grenzen`) — Die Mahngebühr für Landes- und Gemeindeabgaben liegt immer zwischen 3 und 30 Euro.
* **Gerechnet** (`bao_haftung_nach_verjaehrung_nie_erstmals`) — Nach Eintritt der Festsetzungsverjährung kann ein Anspruch nicht erstmals
  durch Haftungsbescheid geltend gemacht werden.

## Nicht modelliert

* § 224 Abs 2: Die Haftung für Steuerabzugsbeträge nach dem Einkommensteuerrecht (siehe `EStG`).
* Mahnung, Hemmung der Einbringung und Vollstreckungsbescheid (§§ 227, 228, 229, 230) stehen in `AbgEO.Vollstreckbarkeit`.

@nicht-modelliert 10003940/p222/abs2: Das Pfandrecht entsteht mit dem Erlag; ohne weitere Folge im Modell.
@nicht-modelliert 10003940/p224/abs2: Verweis auf die Haftung für Steuerabzugsbeträge nach dem Einkommensteuerrecht.
@nicht-modelliert 10003940/p225/abs1/satz2: Sinngemäße Anwendung der §§ 248, 249 Abs 2 und 281 Abs 2.
@nicht-modelliert 10003940/p229a/abs3: Zuständigkeit des Finanzamtes.
@nicht-modelliert 10003940/p233/abs2/satz2: Gemeinsame Zustellung mit der Verständigung von der Exekutionsbewilligung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 222 bis 233 BAO, Sicherheit, Haftung und Sicherstellung | `bao_mahngebuehr_grenzen`, `bao_haftung_nach_verjaehrung_nie_erstmals`, `bao_sicherstellung_nie_nach_vollstreckbarkeit`

namespace AustrianLawLean.BAO.Einbringung222

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Nachsicht235 (Ausgang ausWertung)
open AustrianLawLean.BAO.Verjaehrung (Anspruch Festsetzung festsetzungsrecht)

/-! ## Sicherheitsleistung (§§ 222, 223) -/

/-- Angebotene Sicherheit. -/
inductive Sicherheit where
  /-- Geld oder mündelsichere inländische Wertpapiere. -/
  | geldOderMuendelsicher
  /-- Andere inländische börsennotierte Wertpapiere. -/
  | sonstigeWertpapiere
  | einlagebuch
  /-- Hypothek, Bankgarantie, Bürge, verpfändetes Bankdepot oder Forderungsabtretung. -/
  | ersatzsicherheit
  deriving DecidableEq, Repr

/-- Ob die Sicherheit angenommen werden muss, kann oder nicht darf. -/
inductive Annahme where
  | regulaer | ermessen | ausgeschlossen
  deriving DecidableEq, Repr

/-- § 222 Abs 1 und 3: Geld oder mündelsichere Wertpapiere; andere notierte Wertpapiere nur in Ermangelung solcher, Einlagebücher nach
    Zulassung; Hypothek, Garantie, Bürge, Depot oder Abtretung, wenn Sicherheit nach Abs 1 nicht oder nur schwer zu beschaffen ist.
    @key 10003940/p222/abs1/satz1, 10003940/p222/abs1/satz4, 10003940/p222/abs3 -/
def sicherheitsart (ersteWahlVorhanden schwerBeschaffbar genuegendeDeckung : Bool) : Sicherheit → Annahme
  | .geldOderMuendelsicher => .regulaer
  | .sonstigeWertpapiere => if !ersteWahlVorhanden && genuegendeDeckung then .regulaer else .ausgeschlossen
  | .einlagebuch => .ermessen
  | .ersatzsicherheit => if schwerBeschaffbar then .ermessen else .ausgeschlossen

/-- § 222 Abs 1 Satz 2: Nicht außer Kurs gesetzt, mit Zins- oder Gewinnanteil- und Erneuerungsscheinen.
    @key 10003940/p222/abs1/satz2 -/
def wertpapierTauglich (imKurs zinsscheine erneuerungsscheine : Bool) : Bool := imKurs && zinsscheine && erneuerungsscheine

/-- § 222 Abs 1 Satz 3: Bewertet wird nach dem Kurs des Erlagstages.
    @key 10003940/p222/abs1/satz3 -/
def sicherheitswert (kurs : Nat → Nat) (erlagstag stueck : Nat) : Nat := kurs erlagstag * stueck

/-- § 222 Abs 4: Besondere Bestimmungen über die Art der Sicherheit bleiben unberührt und gehen vor.
    @key 10003940/p222/abs4 -/
def sicherheitsartNach (besondere : Option Annahme) (allgemein : Annahme) : Annahme := besondere.getD allgemein

/-- § 223 Abs 1: Die Sicherheit kann durch eine andere ersetzt werden, die dem § 222 entspricht (`sicherheitsart` nicht
    `ausgeschlossen`).
    @key 10003940/p223/abs1 -/
def ersatzZulaessig (ersteWahlVorhanden schwerBeschaffbar genuegendeDeckung : Bool) (neu : Sicherheit) : Bool :=
  decide (sicherheitsart ersteWahlVorhanden schwerBeschaffbar genuegendeDeckung neu ≠ .ausgeschlossen)

/-- § 223 Abs 2: Unzureichende Sicherheit ist zu ergänzen.
    @key 10003940/p223/abs2 -/
def sicherheitErgaenzen (wertCent gesichertCent : Nat) : Nat := gesichertCent - wertCent

/-! ## Haftung (§§ 224, 225) -/

/-- § 224 Abs 1: Haftungen werden mit Haftungsbescheid geltend gemacht, die Zahlungsfrist ist ein Monat.
    @key 10003940/p224/abs1/satz1, 10003940/p224/abs1/satz2 -/
def haftungsfristEnde (k : Kalender) (zustellung : Datum) : Nat := BAO.Fristen.fristEnde k (.monate 1) zustellung

/-- § 224 Abs 3: Die erstmalige Geltendmachung im Haftungsbescheid ist nach Eintritt der Festsetzungsverjährung unzulässig.
    @key 10003940/p224/abs3 -/
def haftungsbescheidVerjaehrungHindert (erstmalig : Bool) (a : Anspruch) (heute : Nat) : Bool :=
  erstmalig && festsetzungsrecht a heute != .moeglich

/-- Ist das Recht zur Festsetzung verjährt, steht das der erstmaligen Geltendmachung entgegen. -/
theorem bao_haftung_nach_verjaehrung_nie_erstmals (a : Anspruch) (heute : Nat) (h : festsetzungsrecht a heute ≠ .moeglich) :
    haftungsbescheidVerjaehrungHindert true a heute = true := by
  simp [haftungsbescheidVerjaehrungHindert, h]

/-- Weg der sachlichen Haftung. -/
inductive Sachhaftungsweg where
  | beschlagnahmebescheid | exekutionsordnung
  deriving DecidableEq, Repr

/-- § 225 Abs 1 und 2: Bei beweglichen Sachen Beschlagnahmebescheid, bei unbeweglichen nach der Exekutionsordnung.
    @key 10003940/p225/abs1/satz1, 10003940/p225/abs2 -/
def sachhaftungsweg (beweglich : Bool) : Sachhaftungsweg := if beweglich then .beschlagnahmebescheid else .exekutionsordnung

/-! ## Vollstreckbarkeit dem Ausmaß nach (§ 226) -/

/-- § 226: Vollstreckbar ist, was am Fälligkeitstag nicht entrichtet ist, im festgesetzten Ausmaß; solange selbst berechnet werden darf, im
    selbst berechneten und bekanntgegebenen Ausmaß (auch beim Haftungspflichtigen).
    @key 10003940/p226/t1/satz1, 10003940/p226/t1/satz2 -/
def vollstreckbarCent (selbstberechnungOhneFestsetzung : Bool) (festgesetztCent bekanntgegebenCent bisFaelligkeitEntrichtetCent : Nat) : Nat :=
  (if selbstberechnungOhneFestsetzung then bekanntgegebenCent else festgesetztCent) - bisFaelligkeitEntrichtetCent

/-! ## Mahngebühr bei Landes- und Gemeindeabgaben (§ 227a) -/

/-- § 227a Z 1: Ein halbes Prozent des eingemahnten Betrages, kaufmännisch gerundet, mindestens 3 und höchstens 30 Euro.
    @key 10003940/p227a/z1/satz1 -/
def mahngebuehrCent (eingemahntCent : Nat) : Nat := max 300 (min 3000 ((eingemahntCent * 5 + 500) / 1000))

/-- Die Mahngebühr liegt zwischen 3 und 30 Euro. -/
theorem bao_mahngebuehr_grenzen (b : Nat) : 300 ≤ mahngebuehrCent b ∧ mahngebuehrCent b ≤ 3000 := by
  unfold mahngebuehrCent
  omega

/-- § 227a Z 1 und 2: Bei der erforderlichen Mahnung ist die Gebühr zu entrichten; bei einer erstmaligen, nicht erforderlichen Mahnung einer
    vollstreckbaren Schuld kann sie festgesetzt werden.
    @key 10003940/p227a/t1/satz1, 10003940/p227a/z2 -/
inductive Gebuehrenpflicht where
  | zuEntrichten | kann | keine
  deriving DecidableEq, Repr

def mahngebuehr227a (landOderGemeinde gemahnt erforderlich erstmals vollstreckbar : Bool) : Gebuehrenpflicht :=
  if !(landOderGemeinde && gemahnt) then .keine
  else if erforderlich then .zuEntrichten
  else if erstmals && vollstreckbar then .kann
  else .keine

/-- § 227a Z 1 Satz 2: Fällig binnen zwei Wochen ab Zustellung des Mahnschreibens; bei Zustellung vor dem 1. Jänner 2024 nach der
    früheren Fassung mit der Zustellung (§ 323 Abs 76 Satz 7).
    @key 10003940/p227a/z1/satz2 -/
def mahngebuehrFaellig (k : Kalender) (zustellung : Datum) : Nat :=
  if zustellung.lt ⟨2024, 1, 1⟩ then zustellung.toTag else BAO.Fristen.fristEnde k (.wochen 2) zustellung

/-! ## Rückstandsbescheinigung (§ 229a) -/

/-- Eine Abgabe auf dem Konto beim Finanzamt. -/
structure Posten where
  betragCent : Nat
  vollstreckbar : Bool
  einbringungAusgesetzt231 : Bool
  gehemmt : Bool
  hemmungNach230Abs1 : Bool
  deriving Repr

/-- § 229a Abs 2 lit a bis c: Vollstreckbarer Rückstand einschließlich der nach § 231 ausgesetzten Beträge, ausschließlich der sonst
    gehemmten (die Hemmung nach § 230 Abs 1 schließt nicht aus).
    @key 10003940/p229a/abs2/satz1, 10003940/p229a/abs2/lita, 10003940/p229a/abs2/litb, 10003940/p229a/abs2/litc -/
def zaehlt (p : Posten) : Bool :=
  p.vollstreckbar && (p.einbringungAusgesetzt231 || !p.gehemmt || p.hemmungNach230Abs1)

/-- § 229a Abs 1: Die Bescheinigung wird auf Antrag ausgestellt.
    @key 10003940/p229a/abs1 -/
def rueckstandCent (antrag : Bool) (l : List Posten) : Option Nat :=
  if antrag then some ((l.filter zaehlt).map (·.betragCent)).sum else none

/-! ## Aussetzung der Einbringung (§ 231) -/

/-- § 231 Abs 1: Nur fällige Abgabenschuldigkeiten; Ermessen, wenn Maßnahmen erfolglos waren oder wegen Aussichtslosigkeit unterblieben, aber später Erfolg möglich ist, oder
    wenn der Aufwand außer Verhältnis stünde.
    @key 10003940/p231/abs1/satz1, 10003940/p231/abs1/satz2 -/
def einbringungAussetzen (faellig erfolglosVersucht wegenAussichtslosigkeitUnterlassen spaeterErfolgMoeglich : Bool)
    (aufwandUnverhaeltnismaessig : Wertung) : Ausgang :=
  if !faellig then .ausgeschlossen
  else ausWertung (Wertung.oder
    (Wertung.ofBool ((erfolglosVersucht || wegenAussichtslosigkeitUnterlassen) && spaeterErfolgMoeglich))
    aufwandUnverhaeltnismaessig)

/-- § 231 Abs 2: Fallen die Gründe innerhalb der Verjährungsfrist weg, ist die Einbringung wieder aufzunehmen.
    @key 10003940/p231/abs2 -/
def wiederaufnahmePflicht (gruendeWeggefallen : Bool) (wegfalltag verjaehrungsende : Nat) : Bool :=
  gruendeWeggefallen && decide (wegfalltag ≤ verjaehrungsende)

/-! ## Sicherstellung (§§ 232, 233) -/

/-- Die Lage bei Erlassung des Sicherstellungsauftrages. -/
structure Lage232 where
  tatbestandVerwirklicht : Bool
  /-- Strafverfahren wegen vorsätzlichen Finanzvergehens oder vorsätzlicher Verletzung von Landes- oder Gemeindeabgabenvorschriften
      anhängig. -/
  vorsatzStrafverfahren : Bool
  vollstreckbar : Bool
  gefaehrdung : Wertung
  deriving Repr

/-- § 232 Abs 1 und 3: Ermessen ab Verwirklichung des Tatbestandes (oder ab Anhängigkeit des Vorsatzstrafverfahrens) bis zur
    Vollstreckbarkeit, bei Gefährdung oder wesentlicher Erschwerung der Einbringung.
    @key 10003940/p232/abs1/satz1, 10003940/p232/abs3 -/
def sicherstellung (l : Lage232) : Ausgang :=
  ausWertung (Wertung.und
    (Wertung.ofBool ((l.tatbestandVerwirklicht || l.vorsatzStrafverfahren) && !l.vollstreckbar)) l.gefaehrdung)

/-- Ist die Schuld schon vollstreckbar, gibt es keinen Sicherstellungsauftrag. -/
theorem bao_sicherstellung_nie_nach_vollstreckbarkeit (l : Lage232) (h : l.vollstreckbar = true) :
    sicherstellung l = .ausgeschlossen := by
  unfold sicherstellung
  cases l.gefaehrdung <;> simp [h, Wertung.und, Wertung.ofBool, ausWertung]

/-- § 232 Abs 2 lit a bis d: Inhalt. Nach der Rechtsprechung taugt ein Auftrag ohne den Vermerk nicht als Titel für die Exekution.
    @key 10003940/p232/abs2/satz1, 10003940/p232/abs2/lita, 10003940/p232/abs2/litb, 10003940/p232/abs2/litc, 10003940/p232/abs2/litd -/
def auftragVollstaendig (hoehe gruende sofortVermerk hinterlegungsbetrag : Bool) : Bool :=
  hoehe && gruende && sofortVermerk && hinterlegungsbetrag

/-- § 232 Abs 1 Satz 2: Der Erlag des bestimmten Betrages wendet den Vollzug ab und hebt Vollzogenes auf.
    @key 10003940/p232/abs1/satz2 -/
def vollzugAbgewendet (erlegtCent bestimmtCent : Nat) : Bool := decide (bestimmtCent ≤ erlegtCent)

/-- § 233: Auf Antrag der Behörde bewilligt das Gericht die Exekution zur Sicherstellung ohne Bescheinigung der Gefahr und ohne
    Sicherheitsleistung bis zur Vollstreckbarkeit.
    @key 10003940/p233/abs1, 10003940/p233/abs2/satz1 -/
def sicherungsexekution (antragBehoerde auftrag vollstreckbar : Bool) : Bool := antragBehoerde && auftrag && !vollstreckbar

/-! ## Beispiele -/

/-- Mahngebühr: 3 Euro bis 600 Euro, 30 Euro ab 6 000 Euro, dazwischen ein halbes Prozent. -/
example : mahngebuehrCent 100 = 300 ∧ mahngebuehrCent 60000 = 300 ∧ mahngebuehrCent 60200 = 301 ∧ mahngebuehrCent 100000 = 500 ∧
    mahngebuehrCent 600000 = 3000 ∧ mahngebuehrCent 599800 = 2999 ∧ mahngebuehrCent 1000000 = 3000 := by
  decide

/-- Gebührenpflicht. -/
example : mahngebuehr227a true true true true true = .zuEntrichten ∧ mahngebuehr227a true true false true true = .kann ∧
    mahngebuehr227a true true false false true = .keine ∧ mahngebuehr227a false true true true true = .keine ∧
    mahngebuehr227a true false true true true = .keine := by
  decide

/-- Rückstandsbescheinigung: nach § 231 ausgesetzte zählen, andere gehemmte nicht, außer § 230 Abs 1. -/
example :
    let p : Posten := ⟨100, true, false, false, false⟩
    rueckstandCent true [p, { p with einbringungAusgesetzt231 := true, gehemmt := true }, { p with gehemmt := true },
      { p with gehemmt := true, hemmungNach230Abs1 := true }, { p with vollstreckbar := false }] = some 300 ∧
    rueckstandCent false [p] = none := by
  decide

/-- Sicherheiten. -/
example : sicherheitsart true false true .geldOderMuendelsicher = .regulaer ∧
    sicherheitsart true false true .sonstigeWertpapiere = .ausgeschlossen ∧
    sicherheitsart false false true .sonstigeWertpapiere = .regulaer ∧
    sicherheitsart false false false .sonstigeWertpapiere = .ausgeschlossen ∧
    sicherheitsart true false true .einlagebuch = .ermessen ∧ sicherheitsart false true true .ersatzsicherheit = .ermessen ∧
    sicherheitsart false false true .ersatzsicherheit = .ausgeschlossen ∧
    sicherheitsartNach (some .ausgeschlossen) .regulaer = .ausgeschlossen ∧ sicherheitsartNach none .ermessen = .ermessen ∧
    wertpapierTauglich true true true = true ∧ wertpapierTauglich false true true = false ∧
    wertpapierTauglich true false true = false ∧ wertpapierTauglich true true false = false ∧
    sicherheitswert (fun t => t + 100) 5 3 = 315 ∧ sicherheitErgaenzen 70 100 = 30 ∧ sicherheitErgaenzen 100 100 = 0 ∧
    ersatzZulaessig true false true .geldOderMuendelsicher = true ∧ ersatzZulaessig false false true .ersatzsicherheit = false := by
  decide

/-- § 226, § 231, § 232, § 233. -/
example : vollstreckbarCent false 1000 800 200 = 800 ∧ vollstreckbarCent true 1000 800 200 = 600 ∧
    einbringungAussetzen true true false true .nein = .ermessen ∧ einbringungAussetzen true false true true .nein = .ermessen ∧
    einbringungAussetzen true true false false .nein = .ausgeschlossen ∧ einbringungAussetzen true false false true .nein = .ausgeschlossen ∧
    einbringungAussetzen true false false false .ja = .ermessen ∧ einbringungAussetzen true false false false .offen = .offen ∧
    einbringungAussetzen false true true true .ja = .ausgeschlossen ∧
    wiederaufnahmePflicht true 10 10 = true ∧ wiederaufnahmePflicht true 11 10 = false ∧
    wiederaufnahmePflicht false 9 10 = false ∧ sicherstellung ⟨true, false, false, .ja⟩ = .ermessen ∧
    sicherstellung ⟨false, true, false, .ja⟩ = .ermessen ∧ sicherstellung ⟨false, false, false, .ja⟩ = .ausgeschlossen ∧
    auftragVollstaendig true true false true = false ∧ auftragVollstaendig true true true true = true ∧
    vollzugAbgewendet 100 100 = true ∧ vollzugAbgewendet 99 100 = false ∧ sicherungsexekution true true false = true ∧
    sicherungsexekution true true true = false ∧ sicherungsexekution false true false = false ∧
    sachhaftungsweg true = .beschlagnahmebescheid ∧ sachhaftungsweg false = .exekutionsordnung := by
  decide

/-- Haftungsbescheid: Zustellung am 10. März 2026, Frist bis 10. April 2026 (Freitag). Mahnschreiben am 10. März: bis 24. März. -/
example : haftungsfristEnde kalender2026 ⟨2026, 3, 10⟩ = tagNr 2026 4 10 ∧
    mahngebuehrFaellig kalender2026 ⟨2026, 3, 10⟩ = tagNr 2026 3 24 ∧
    mahngebuehrFaellig kalender2026 ⟨2023, 12, 31⟩ = tagNr 2023 12 31 ∧
    mahngebuehrFaellig kalender2026 ⟨2024, 1, 1⟩ = tagNr 2024 1 15 := by
  decide +kernel

/-- § 224 Abs 3 nur bei erstmaliger Geltendmachung nach Verjährung; Rundung der Mahngebühr; einzelne Posten. -/
example :
    haftungsbescheidVerjaehrungHindert false { entstehung := ⟨2020, 12, 31⟩ } (tagNr 2026 12 5) = false ∧
    haftungsbescheidVerjaehrungHindert true { entstehung := ⟨2020, 12, 31⟩ } (tagNr 2026 12 5) = true ∧
    haftungsbescheidVerjaehrungHindert true { entstehung := ⟨2025, 12, 31⟩ } (tagNr 2026 12 5) = false ∧
    mahngebuehrCent 100100 = 501 ∧ zaehlt ⟨100, true, false, false, false⟩ = true ∧ zaehlt ⟨100, true, false, true, false⟩ = false := by
  decide

/-- Ein Ersatz mit anderen Wertpapieren nur ohne erste Wahl und mit genügender Deckung. -/
example : ersatzZulaessig false false true .sonstigeWertpapiere = true ∧ ersatzZulaessig true false true .sonstigeWertpapiere = false ∧
    ersatzZulaessig false false false .sonstigeWertpapiere = false := by
  decide

end AustrianLawLean.BAO.Einbringung222
