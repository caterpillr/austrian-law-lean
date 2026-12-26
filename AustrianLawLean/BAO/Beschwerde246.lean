import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wer Beschwerde erheben kann, wo, mit welchem Inhalt und wogegen (§§ 244 bis 253 BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 244 (`NOR40246323`), § 246 (`NOR40145085`), § 248 (`NOR40145086`),
§ 249 (`NOR40145087`), § 250 (`NOR40145088`), § 251 (`NOR40145089`), § 252 (`NOR40145090`), § 253 (`NOR40145147`). CC BY 4.0.

**§ 248 Satz 1:** „Der nach Abgabenvorschriften Haftungspflichtige kann unbeschadet der Einbringung einer Bescheidbeschwerde gegen seine
Heranziehung zur Haftung (Haftungsbescheid, § 224 Abs. 1) innerhalb der für die Einbringung der Bescheidbeschwerde gegen den
Haftungsbescheid offenstehenden Frist auch gegen den Bescheid über den Abgabenanspruch Bescheidbeschwerde einbringen.“

**§ 252 Abs 1:** „Liegen einem Bescheid Entscheidungen zugrunde, die in einem Feststellungsbescheid getroffen worden sind, so kann der
Bescheid nicht mit der Begründung angefochten werden, dass die im Feststellungsbescheid getroffenen Entscheidungen unzutreffend sind.“

## Was das Modul rechnet

Verfahrensleitende Verfügungen (`gesondertAnfechtbar`), Beschwerdebefugnis (`befugt`, `haftungspflichtigerDarfAbgabenbescheid`),
Einbringungsstelle (`fristwahrend`), Inhalt (`maengel`), Umfang der Anfechtung (`vollAnfechtbar`, `ruegeAusgeschlossen`), Geltung für den
ersetzenden Bescheid (`giltAuchGegenNeuen`) und die Vorschrift über die Verlängerung der Mängelfrist zum Stichtag
(`maengelfristVorschrift`). Frist und Hemmung selbst stehen in `BAO.Beschwerde`.

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text) zu `BAO §246`, `§248`, `§250` bis `§253`:

* ECLI:AT:VWGH:2024:RA2023130055.L01 (Stammrechtssatz): Die Beschwerde eines nicht Legitimierten ist zurückzuweisen (§ 260 Abs 1 lit a).
* ECLI:AT:VWGH:2026:RA2024150079.L02: Fehlen Angaben nach § 250 Abs 1, ergeht ein Mängelbehebungsauftrag (§ 85 Abs 2).
* ECLI:AT:VWGH:2025:RO2024150026.J10 (Stammrechtssatz): § 250 Abs 2 gilt auch, wenn Steuerbarkeit, Befreiung oder Höhe der Steuer von der
  Einreihung in den Zolltarif abhängen.
* ECLI:AT:VWGH:2007:2004150002.X01: Die Endgültigerklärung eines vorläufigen Bescheides ist in vollem Umfang anfechtbar.

* ECLI:AT:VWGH:2026:RA2026130064.L04: »Im Rahmen eines Beschwerdeverfahrens nach § 248 BAO kann der Haftungspflichtige sämtliche
  Einwendungen gegen die Richtigkeit der Abgabenfestsetzung erheben.«
* ECLI:AT:VWGH:2026:RA2026130064.L03 (Stammrechtssatz): Das Beschwerderecht gegen den Abgabenbescheid besteht auch, wenn der Erstschuldner
  ihn schon angefochten hat.
* ECLI:AT:VWGH:2026:RA2024130043.L03 (Stammrechtssatz): Bei beiden Beschwerden ist zuerst über die gegen den Haftungsbescheid zu
  entscheiden.
* ECLI:AT:VWGH:2022:RO2020150014.J02: »Mit Einwendungen gegen die Rechtmäßigkeit eines dem abgeleiteten Bescheid zugrunde liegenden
  Grundlagenbescheides kann eine allfällige Rechtswidrigkeit auch des abgeleiteten Bescheides nicht begründet werden.«
* ECLI:AT:VWGH:2025:RA2025150006.L04 (Stammrechtssatz): Eine nur so begründete Anfechtung ist in der Sache abzuweisen.
* ECLI:AT:VWGH:2023:RA2020130083.L03 (Stammrechtssatz): § 253 gilt besonders für Umsatzsteuerfestsetzungsbescheide gegenüber dem
  Jahresbescheid.

§ 245 Abs 5 liegt in zwei Fassungen vor (NOR40145084, ab 1.1.2027 NOR40274688); die Frist selbst steht in `BAO.Beschwerde`.

## Befunde

* **Gerechnet** (`bao_abgeleiteter_bescheid_nie_wegen_grundlage`) — Gegen den abgeleiteten Bescheid hilft keine Rüge gegen die
  Entscheidungen des Grundlagenbescheides; diese sind dort zu bekämpfen.
* **Gerechnet** (`bao_falsche_stelle_bleibt_offen`) — Zu anderen als den in § 249 genannten Stellen sagt § 249 nichts.

## Nicht modelliert

* § 250 Abs 2: Ob die Muster die maßgeblichen Merkmale zeigen, wird nur als Angabe verlangt.
* Rechtzeitigkeit und Postlauf (§§ 108 und 245): `BAO.Beschwerde`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 244 bis 253 BAO, Befugnis, Einbringung und Umfang der Beschwerde | `bao_abgeleiteter_bescheid_nie_wegen_grundlage`, `bao_falsche_stelle_bleibt_offen`, `bao_haftender_frist_wie_beschwerde`

namespace AustrianLawLean.BAO.Beschwerde246

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 tagNr Tag)
open AustrianLawLean.BAO.Beschwerde (Hemmung HemmungArt monatsfristEnde)

/-! ## Verfahrensleitende Verfügungen (§ 244) -/

/-- § 244: Gegen nur das Verfahren betreffende Verfügungen gibt es weder eine abgesonderte Beschwerde noch einen Antrag nach § 299; sie
    können erst mit der Beschwerde gegen den abschließenden Bescheid angefochten werden.
    @key 10003940/p244/t1/satz1, 10003940/p244/t1/satz2 -/
def gesondertAnfechtbar (nurVerfahrensleitend : Bool) : Bool := !nurVerfahrensleitend

/-! ## Befugnis (§§ 246, 248) -/

/-- Art des angefochtenen Bescheides. -/
inductive Bescheidart where
  | feststellung | grundsteuermess | sonstiger
  deriving DecidableEq, Repr

/-- § 246: Befugt ist, an den der Bescheid ergangen ist; bei Feststellungs- und Grundsteuermessbescheiden auch, gegen wen sie nach § 191
    Abs 3 bis 5 oder § 194 Abs 5 wirken.
    @key 10003940/p246/abs1, 10003940/p246/abs2 -/
def befugt (art : Bescheidart) (ergangenAnIhn wirktGegenIhn : Bool) : Bool :=
  ergangenAnIhn || (wirktGegenIhn && art != .sonstiger)

/-- § 248 Satz 1: Der Haftungspflichtige kann innerhalb der Frist gegen den Haftungsbescheid auch den Abgabenbescheid anfechten, unabhängig
    davon, ob er den Haftungsbescheid bekämpft.
    @key 10003940/p248/t1/satz1 -/
def haftungspflichtigerDarfAbgabenbescheid (haftungsbescheidErgangen : Bool) (eingebracht fristendeHaftung : Tag) : Bool :=
  haftungsbescheidErgangen && decide (eingebracht ≤ fristendeHaftung)

/-- § 248 Satz 2: Beantragt er die Mitteilung des noch nicht bekannten Abgabenanspruches, hemmt das die Frist wie der Antrag auf
    Mitteilung einer Begründung (§ 245 Abs 2, 4 und 5).
    @key 10003940/p248/t1/satz2 -/
def haftendenFristEnde (k : Kalender) (beginn : Tag) (antragAmMitteilungAm : Option (Tag × Tag)) : Tag :=
  monatsfristEnde k beginn (antragAmMitteilungAm.map fun p => ⟨p.1, p.2, .begruendungsmitteilung⟩)

/-- Ohne Antrag läuft die Frist wie jede Beschwerdefrist. -/
theorem bao_haftender_frist_wie_beschwerde (k : Kalender) (b : Tag) : haftendenFristEnde k b none = monatsfristEnde k b none := rfl

/-! ## Einbringung (§ 249) -/

/-- Wohin die Beschwerde eingebracht wird. -/
inductive Stelle where
  /-- Die Behörde, die den Bescheid erlassen hat. -/
  | bescheidbehoerde
  /-- Die nach Wechsel der Zuständigkeit zuständige Behörde. -/
  | neueBehoerde
  | verwaltungsgericht
  /-- Die Behörde, die den Haftungsbescheid erlassen hat. -/
  | haftungsbehoerde
  | andere
  deriving DecidableEq, Repr

/-- § 249: Ob die Einbringung bei der Stelle die Frist wahrt. Das Verwaltungsgericht wahrt sie und leitet weiter; die Haftungsbehörde im Fall
    des § 248. Zu anderen Stellen sagt § 249 nichts.
    @key 10003940/p249/abs1/satz1, 10003940/p249/abs1/satz2, 10003940/p249/abs1/satz3, 10003940/p249/abs2 -/
def fristwahrend (zustaendigkeitGewechselt fall248 : Bool) : Stelle → Wertung
  | .bescheidbehoerde => .ja
  | .neueBehoerde => if zustaendigkeitGewechselt then .ja else .offen
  | .verwaltungsgericht => .ja
  | .haftungsbehoerde => if fall248 then .ja else .offen
  | .andere => .offen

/-- Zu einer anderen Stelle bleibt die Frage offen. -/
theorem bao_falsche_stelle_bleibt_offen (z h : Bool) : fristwahrend z h .andere = .offen := rfl

/-! ## Inhalt (§ 250) -/

/-- Angaben, die der Beschwerde fehlen können. -/
inductive Mangel where
  | bezeichnung | anfechtungspunkte | aenderungen | begruendung | muster | uebereinstimmung
  deriving DecidableEq, Repr

/-- Die Beschwerde, nach ihren Angaben. -/
structure Beschwerdeinhalt where
  bezeichnetBescheid : Bool
  nenntPunkte : Bool
  beantragtAenderungen : Bool
  begruendet : Bool
  /-- Angefochten ist die Einreihung einer Ware in den Zolltarif, oder der Spruch hängt von ihr ab (VwGH Ro 2024/15/0026). -/
  zolltarif : Bool
  musterBeigegeben : Bool
  uebereinstimmungNachgewiesen : Bool
  deriving DecidableEq, Repr

/-- § 250: Die fehlenden Angaben.
    @key 10003940/p250/abs1/satz1, 10003940/p250/abs1/lita, 10003940/p250/abs1/litb, 10003940/p250/abs1/litc, 10003940/p250/abs1/litd,
    @key 10003940/p250/abs2/satz1, 10003940/p250/abs2/satz2 -/
def maengel (i : Beschwerdeinhalt) : List Mangel :=
  (if i.bezeichnetBescheid then [] else [.bezeichnung]) ++
  (if i.nenntPunkte then [] else [.anfechtungspunkte]) ++
  (if i.beantragtAenderungen then [] else [.aenderungen]) ++
  (if i.begruendet then [] else [.begruendung]) ++
  (if i.zolltarif && !i.musterBeigegeben then [.muster] else []) ++
  (if i.zolltarif && !i.uebereinstimmungNachgewiesen then [.uebereinstimmung] else [])

/-! ## Umfang (§§ 251, 252, 253) -/

/-- § 251: Ersetzende Bescheide, endgültige an Stelle vorläufiger und Endgültigerklärungen sind in vollem Umfang anfechtbar.
    @key 10003940/p251/t1/satz1, 10003940/p251/t1/satz2 -/
def vollAnfechtbar (ersetztFrueheren endgueltigStattVorlaeufig erklaertEndgueltig : Bool) : Bool :=
  ersetztFrueheren || endgueltigStattVorlaeufig || erklaertEndgueltig

/-- Art des Bescheides, dessen Entscheidungen zugrunde liegen. -/
inductive Grundlage where
  | keine | feststellung | abgabe | mess | zerlegung | zuteilung
  deriving DecidableEq, Repr

/-- § 252 Abs 1 und 2: Die Rüge, die Entscheidungen des Grundlagenbescheides seien unrichtig, ist im abgeleiteten Bescheid ausgeschlossen.
    Abs 3: ebenso gegen den nach § 295 Abs 3 ändernden oder aufhebenden Bescheid. `gegenGrundlage`: Die Rüge richtet sich gegen eine
    Entscheidung im Grundlagenbescheid.
    @key 10003940/p252/abs1, 10003940/p252/abs2, 10003940/p252/abs3 -/
def ruegeAusgeschlossen (g : Grundlage) (geaendertNach295Abs3 gegenGrundlage : Bool) : Bool :=
  gegenGrundlage && (g != .keine || geaendertNach295Abs3)

/-- Was im Grundlagenbescheid entschieden ist, kann gegen den abgeleiteten Bescheid nicht gerügt werden. -/
theorem bao_abgeleiteter_bescheid_nie_wegen_grundlage (g : Grundlage) (a : Bool) (h : g ≠ .keine) :
    ruegeAusgeschlossen g a true = true := by
  simp [ruegeAusgeschlossen, h]

/-- § 253: Die Beschwerde gilt auch gegen den an die Stelle tretenden Bescheid, auch wenn der frühere einen kürzeren Zeitraum umfasste.
    @key 10003940/p253/t1/satz1, 10003940/p253/t1/satz2 -/
def giltAuchGegenNeuen (frueherAngefochten neuTrittAnSeineStelle : Bool) : Bool := frueherAngefochten && neuTrittAnSeineStelle

/-! ## Mängelfrist zum Stichtag (§ 245 Abs 5) -/

/-- Vorschrift, deren Frist auf Antrag verlängert werden kann. -/
inductive Maengelvorschrift where
  | paragraph85Abs2 | paragraph86Abs1
  deriving DecidableEq, Repr

/-- § 245 Abs 5: Die Abs 3 und 4 gelten sinngemäß für die Verlängerung der Mängelfrist, bis 31. Dezember 2026 nach § 85 Abs 2, ab 1. Jänner
    2027 nach § 86 Abs 1. -/
def maengelfristVorschrift (stichtag : Datum) : Maengelvorschrift :=
  if stichtag.jahr < 2027 then .paragraph85Abs2 else .paragraph86Abs1

/-! ## Beispiele -/

/-- Befugnis, Stelle, Umfang und Stichtag. -/
example : gesondertAnfechtbar true = false ∧ gesondertAnfechtbar false = true ∧ befugt .sonstiger true false = true ∧
    befugt .sonstiger false true = false ∧ befugt .feststellung false true = true ∧ befugt .grundsteuermess false false = false ∧
    haftungspflichtigerDarfAbgabenbescheid true 10 10 = true ∧ haftungspflichtigerDarfAbgabenbescheid true 11 10 = false ∧
    haftungspflichtigerDarfAbgabenbescheid false 1 10 = false ∧ fristwahrend false false .bescheidbehoerde = .ja ∧
    fristwahrend true false .neueBehoerde = .ja ∧ fristwahrend false false .neueBehoerde = .offen ∧
    fristwahrend false true .haftungsbehoerde = .ja ∧ fristwahrend false false .haftungsbehoerde = .offen ∧
    fristwahrend false false .verwaltungsgericht = .ja ∧ vollAnfechtbar false false false = false ∧
    vollAnfechtbar false true false = true ∧ ruegeAusgeschlossen .keine false true = false ∧
    ruegeAusgeschlossen .keine true true = true ∧ ruegeAusgeschlossen .mess false false = false ∧
    giltAuchGegenNeuen true true = true ∧ giltAuchGegenNeuen false true = false ∧ giltAuchGegenNeuen true false = false ∧
    maengelfristVorschrift ⟨2026, 12, 31⟩ = .paragraph85Abs2 ∧ maengelfristVorschrift ⟨2027, 1, 1⟩ = .paragraph86Abs1 := by
  decide

/-- Inhalt: vollständig; alles fehlt; Zolltarif braucht Muster und Nachweis. -/
example : maengel ⟨true, true, true, true, false, false, false⟩ = [] ∧
    maengel ⟨false, false, false, false, false, false, false⟩ = [.bezeichnung, .anfechtungspunkte, .aenderungen, .begruendung] ∧
    maengel ⟨true, true, true, true, true, false, false⟩ = [.muster, .uebereinstimmung] ∧
    maengel ⟨true, true, true, true, true, true, true⟩ = [] := by
  decide

end AustrianLawLean.BAO.Beschwerde246
