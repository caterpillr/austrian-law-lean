import AustrianLawLean.ASGG.Wohnsitzausland7
import AustrianLawLean.ASGG.Zustaendigkeit
import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.AHG.Haftung
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.BFAVG.Beschwerde
import AustrianLawLean.BVG.Gemeinde
import AustrianLawLean.BVG.Verwaltungsgerichtszustaendigkeit
import AustrianLawLean.DHG.Arbeitsgericht
import AustrianLawLean.EO.Verfuegungsgericht387
import AustrianLawLean.EO.Zustaendigkeit3
import AustrianLawLean.IO.Insolvenzgericht
import AustrianLawLean.JGG.Zustaendigkeit
import AustrianLawLean.JN.AusschliesslicherGerichtsstand
import AustrianLawLean.JN.Ehegerichtsstand
import AustrianLawLean.JN.Familienzustaendigkeit
import AustrianLawLean.JN.Firmenbuchgericht
import AustrianLawLean.JN.Handelssachen
import AustrianLawLean.JN.Instanzenzug
import AustrianLawLean.JN.Pflegschaftszustaendigkeit
import AustrianLawLean.JN.RealUndGrundbuchsgericht
import AustrianLawLean.JN.Verlassenschaftszustaendigkeit
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.KSchG.Gerichtsstand
import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.OertlicheZustaendigkeit
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.VwGG.AllgemeineBestimmungen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.WAOR.Abgabenbeschwerde
import AustrianLawLean.WEG.VerfahrenGebuehren
import AustrianLawLean.ZPO.Besitzstoerung454
import AustrianLawLean.ZPO.Notfristen464

/-!
# Welches Gericht ist zuständig: die Tabellen der Übersichtsseite

Die Seite `gerichte.html` stellt nebeneinander, welches Gericht in erster Instanz entscheidet, wo es liegt und wohin das Rechtsmittel geht. Jede Zeile der Tabelle ruft die Funktion des Fachmoduls auf. Die Quellen mit Wortlaut und RIS-Nummer stehen in den Fachmodulen (`JN`, `ASGG`, `DHG.Arbeitsgericht`, `IO.Insolvenzgericht`, `EO`, `StPO`, `JGG`, `WEG`, `WAOR`, `AHG`, `BVG`, `VwGG`, `KSchG`).

**Befund** (`tabelle_werte`): Fast jede Sache hat ein erstes Gericht; in Wien gehen Abgaben und Abgabenstrafen, anders als im Rest Österreichs, an das Bundesfinanzgericht.

**Befund** (`fristen_liste`): Die kurzen Fristen reichen von drei Tagen (Berufung im Strafverfahren anmelden) bis drei Monate (Klage gegen den Pensionsbescheid).

## Lesart

* Die Tabelle gilt am 26. Dezember 2026. Die nächste Instanz ist das Gericht, das über das Rechtsmittel gegen die erste Entscheidung in der Sache entscheidet (`JN.Instanzenzug`, `StPO.Rechtsmittelgerichte`); ob ein Rechtsmittel darüber hinaus zulässig ist, ist nicht Gegenstand.
* Die Zuständigkeit des Verfassungsgerichtshofes für Beschwerden gegen Erkenntnisse der Verwaltungsgerichte (Art 144 B-VG, `BVG.Beschwerde`) ist eingetragen und nicht berechnet, ebenso die des Bezirksgerichtes für die Unterbringung (§ 12 Abs 1 UbG, `NOR40245850`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Welches Gericht ist zuständig: erste und nächste Instanz je Anliegen (Übersichtsseite) | `tabelle_werte`, `fehlende_voraussetzungen`, `oertlich_zivil`, `oertlich_familie`, `oertlich_arbeit`, `oertlich_register`, `oertlich_straf`, `oertlich_sonder`, `gericht_ausnahmen`, `fristen_liste`, `sozialversicherung_fristen`

namespace AustrianLawLean.Gerichte.Uebersicht

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Gerichte, die die Tabelle nennt. -/
inductive Stelle where
  | bg | bghs | lg | hg | asg | olg | ogh
  | lgEinzelrichter | schoeffen | geschworene
  | lvwg | bvwg | bfg | vwgh | vfgh
  deriving DecidableEq, Repr

/-- Der Stand der Tabelle. -/
def stand : Datum := ⟨2026, 12, 26⟩

def ofArt : JN.Zustaendigkeit.Gerichtsart → Stelle
  | .bezirksgericht => .bg
  | .gerichtshofErsterInstanz => .lg

def ofGericht : JN.Instanzenzug.Gericht → Stelle
  | .bezirksgericht => .bg
  | .bezirksgerichtHandelssachen => .bghs
  | .landesgericht => .lg
  | .handelsgericht => .hg
  | .oberlandesgericht => .olg
  | .obersterGerichtshof => .ogh

/-- Zweite Instanz nach den §§ 3 und 4 JN. -/
def zweite (g : JN.Instanzenzug.Gericht) (imSprengelHandelsgericht : Bool) : List Stelle :=
  (JN.Instanzenzug.rechtsmittelgericht stand g .zweite imSprengelHandelsgericht .urteil false).toList.map ofGericht

/-- Zivilsache mit oder ohne Sonderzuweisung: erste Instanz nach den §§ 49 und 50 JN. -/
def zivil (s : Option JN.Zustaendigkeit.Sonderzuweisung) (wert : Nat) : Stelle :=
  ofArt (JN.Zustaendigkeit.sachlichZustaendig s false wert)

def ausserStreit : Stelle := ofArt (JN.Verlassenschaftszustaendigkeit.sachlichAusserStreit none)

def arbeit (wien : Bool) : Stelle :=
  match ASGG.Zustaendigkeit.ersteInstanz wien with
  | .landesgericht => .lg
  | .arbeitsUndSozialgerichtWien => .asg

def handel (wert : Nat) (wien : Bool) : Option Stelle :=
  match JN.Handelssachen.handelsgericht (.z1 true true true) stand wert ⟨wien, wien⟩ with
  | .handelsgericht => some .hg
  | .handelssenatDesLandesgerichts => some .lg
  | .bezirksgerichtFuerHandelssachen => some .bghs
  | .nichtNach51und52 => some (zivil none wert)
  | _ => none

/-- § 52 WEG: das Bezirksgericht, in dessen Sprengel die Liegenschaft liegt; `none`, wenn § 52 das nicht sagt. -/
def wegGericht (imSprengel : Bool) : Option Stelle :=
  if WEG.VerfahrenGebuehren.zustaendig52 .nutzwert imSprengel = .ja then some .bg else none

/-- § 118 JN: das Buchgericht am Ort der Liegenschaft; `none`, wenn das Grundbuchsgesetz nicht gilt. -/
def grundbuch (gbgGilt : Bool) : Option Stelle :=
  match JN.RealUndGrundbuchsgericht.buchgericht118 stand gbgGilt .sonstige .tirol 1 with
  | some (.lage _) => some .bg
  | _ => none

/-- § 120 JN: der mit Handelssachen betraute Gerichtshof erster Instanz (in Wien das Handelsgericht). -/
def firmenbuch (gerichtshof mitHandelssachen : Bool) : List Stelle :=
  if JN.Firmenbuchgericht.sachlichZustaendig stand gerichtshof mitHandelssachen = some true then [.lg, .hg] else []

def insolvenz (r : IO.Eroeffnungsantrag.Rechtsform) (wien : Bool) : Option Stelle :=
  match IO.Insolvenzgericht.gericht r false false wien with
  | some .landesgericht => some .lg
  | some .handelsgerichtWien => some .hg
  | some .bezirksgericht => some .bg
  | _ => none

/-- § 3 EO: das Bezirksgericht; `none`, wenn § 3 das nicht sagt. -/
def pfaendung (titel : Ausgang) : Option Stelle :=
  if EO.Zustaendigkeit3.exekutionsgericht3 titel .nein = .besteht then some .bg else none

/-- § 387 Abs 4 EO: Vor einem Rechtsstreit das Bezirksgericht am allgemeinen Gerichtsstand der gefährdeten Person. -/
def gewaltschutz (partei g : Nat) : Option Stelle :=
  if EO.Verfuegungsgericht387.zustaendig387 .gleichrangig .wortlaut .wohnung382b .vorEinleitung
      { EO.Verfuegungsgericht387.musterOrte387 with partei := { wohnsitze := [partei] } } g = .besteht then some .bg else none

/-- § 9 Abs 1 AHG: das Landesgericht für Zivilrechtssachen im Sprengel der Rechtsverletzung. -/
def amtshaftung (rechtsverletzung : Nat) : Option Stelle :=
  if AHG.Haftung.zustaendig ⟨rechtsverletzung, true⟩ rechtsverletzung then some .lg else none

/-- § 12 Abs 1 UbG: das Bezirksgericht der psychiatrischen Abteilung (eingetragen). -/
def unterbringung : Stelle := .bg

def ofStraf : StPO.SachlicheZustaendigkeit.Hauptverfahrensgericht → Stelle
  | .bezirksgericht => .bg
  | .landesgerichtEinzelrichter => .lgEinzelrichter
  | .schoeffengericht => .schoeffen
  | .geschworenengericht => .geschworene

/-- Die Gerichte, die nach den §§ 30 und 31 StPO für die Muster-Anklagetat mit der Strafdrohung `d` zuständig sind. -/
def strafGerichte (d : StGB.AllgemeinerTeil.Strafdrohung) : List Stelle :=
  ([.bezirksgericht, .landesgerichtEinzelrichter, .schoeffengericht, .geschworenengericht].filter
    (fun s => StPO.SachlicheZustaendigkeit.zustaendigkeit s (StPO.SachlicheZustaendigkeit.muster d) = .besteht)).map ofStraf

def ofStufe : StPO.Verfahrensstellen.Gerichtsstufe → Stelle
  | .bezirksgericht => .bg
  | .landesgericht => .lg
  | .oberlandesgericht => .olg
  | .obersterGerichtshof => .ogh

def strafRechtsmittel (s : StPO.SachlicheZustaendigkeit.Hauptverfahrensgericht) (r : StPO.Rechtsmittelgerichte.Rechtsmittelart) : Stelle :=
  ofStufe (StPO.Rechtsmittelgerichte.rechtsmittelgericht s r)

def verwaltung (s : BVG.Verwaltungsgerichtszustaendigkeit.Sache) : Stelle :=
  match BVG.Verwaltungsgerichtszustaendigkeit.verwaltungsgericht s .tirol with
  | .landesgericht _ => .lvwg
  | .bundesverwaltungsgericht => .bvwg
  | .bundesfinanzgericht => .bfg
  | .verwaltungsgerichtshof => .vwgh

/-- § 5 WAOR: das Bundesfinanzgericht in Wiener Abgabensachen; `none`, wenn § 5 das nicht sagt. -/
def wienerAbgabe (s : WAOR.Abgabenbeschwerde.Sache) : Option Stelle :=
  (WAOR.Abgabenbeschwerde.beschwerdegericht stand s).map (fun _ => .bfg)

/-- Verkehrsstrafe (auch für die Wiener Parkometerabgabe) und Gemeindebescheid (auch eine Wiener Abgabe). -/
def verkehrsstrafe : List Stelle :=
  verwaltung ⟨false, false, false⟩ :: (wienerAbgabe (.strafe (.staedtisch false false) true)).toList

def gemeindebescheid : List Stelle :=
  verwaltung ⟨false, false, false⟩ :: (wienerAbgabe (.abgabenbescheid (.staedtisch false false))).toList

/-- Nach einem Erkenntnis eines Verwaltungsgerichtes: Revision an den Verwaltungsgerichtshof (Art 133) und Beschwerde an den Verfassungsgerichtshof (Art 144, eingetragen). -/
def nachVerwaltungsgericht : List Stelle :=
  (if BVG.VerwaltungsgerichteRechtsschutz.vwghZustaendig .revision .nein = .ja then [.vwgh] else []) ++ [.vfgh]

/-- Die Zeilen: Schlüssel, erste Instanz (mehrere: je nach Ort oder Strafe), nächste Instanz. -/
def tabelle : List (String × List Stelle × List Stelle) :=
  [ ("geld_bis", [zivil none 1500000], zweite .bezirksgericht false),
    ("geld_ueber", [zivil none 1500001], zweite .landesgericht false),
    ("mahnklage", [zivil none 1500000, zivil none 7500000], zweite .bezirksgericht false ++ zweite .landesgericht false),
    ("miete", [zivil (some .bestand) 1500001], zweite .bezirksgericht false),
    ("wohnungseigentum", (wegGericht true).toList, zweite .bezirksgericht false),
    ("grenze_besitz", [zivil (some .grenzen) 1500001, zivil (some .besitzstoerung) 1500001], zweite .bezirksgericht false),
    ("ehe", [zivil (some .ehesache) 1500001], zweite .bezirksgericht false),
    ("gewaltschutz", (gewaltschutz 1 1).toList, zweite .bezirksgericht false),
    ("obsorge", [ausserStreit], zweite .bezirksgericht false),
    ("erwachsenenvertretung", [ausserStreit], zweite .bezirksgericht false),
    ("unterhalt_gerade", [ausserStreit], zweite .bezirksgericht false),
    ("unterhalt_partner", [zivil (some .unterhalt) 1500001], zweite .bezirksgericht false),
    ("verlassenschaft", [ausserStreit], zweite .bezirksgericht false),
    ("unterbringung", [unterbringung], zweite .bezirksgericht false),
    ("arbeit", [arbeit false, arbeit true], zweite .landesgericht false),
    ("sozial", [arbeit false, arbeit true], zweite .landesgericht false),
    ("firmenstreit", (handel 1500000 false).toList ++ (handel 1500000 true).toList ++ (handel 1500001 false).toList ++
      (handel 1500001 true).toList, zweite .bezirksgericht false ++ zweite .bezirksgerichtHandelssachen true ++
      zweite .handelsgericht true),
    ("grundbuch", (grundbuch true).toList, zweite .bezirksgericht false),
    ("firmenbuch", firmenbuch true true, zweite .landesgericht false),
    ("privatkonkurs", (insolvenz .natuerlichePerson false).toList, zweite .bezirksgericht false),
    ("unternehmensinsolvenz", (insolvenz .juristischePerson false).toList ++ (insolvenz .juristischePerson true).toList,
      zweite .landesgericht false),
    ("pfaendung", (pfaendung .besteht).toList, zweite .bezirksgericht false),
    ("straf_bg", strafGerichte (.freiheitsstrafeMonate 0 12), [strafRechtsmittel .bezirksgericht .berufung]),
    ("straf_einzelrichter", strafGerichte (.freiheitsstrafeMonate 0 60), [strafRechtsmittel .landesgerichtEinzelrichter .berufung]),
    ("straf_schoeffen", strafGerichte (.freiheitsstrafeMonate 0 61),
      [strafRechtsmittel .schoeffengericht .berufung, strafRechtsmittel .schoeffengericht .nichtigkeitsbeschwerde]),
    ("straf_geschworene", strafGerichte .lebenslang,
      [strafRechtsmittel .geschworenengericht .berufung, strafRechtsmittel .geschworenengericht .nichtigkeitsbeschwerde]),
    ("verkehrsstrafe", verkehrsstrafe, nachVerwaltungsgericht),
    ("gemeindebescheid", gemeindebescheid, nachVerwaltungsgericht),
    ("bundesbescheid", [verwaltung ⟨false, false, true⟩], nachVerwaltungsgericht),
    ("arbeitslosengeld", [verwaltung ⟨false, false, true⟩], nachVerwaltungsgericht),
    ("steuerbescheid", [verwaltung ⟨true, true, true⟩, verwaltung ⟨true, false, false⟩], nachVerwaltungsgericht),
    ("amtshaftung", (amtshaftung 7).toList, zweite .landesgericht false) ]

/-- **Die Tabelle:** die Werte, die die Seite zeigt. -/
theorem tabelle_werte : tabelle =
  [ ("geld_bis", [.bg], [.lg]),
    ("geld_ueber", [.lg], [.olg]),
    ("mahnklage", [.bg, .lg], [.lg, .olg]),
    ("miete", [.bg], [.lg]),
    ("wohnungseigentum", [.bg], [.lg]),
    ("grenze_besitz", [.bg, .bg], [.lg]),
    ("ehe", [.bg], [.lg]),
    ("gewaltschutz", [.bg], [.lg]),
    ("obsorge", [.bg], [.lg]),
    ("erwachsenenvertretung", [.bg], [.lg]),
    ("unterhalt_gerade", [.bg], [.lg]),
    ("unterhalt_partner", [.bg], [.lg]),
    ("verlassenschaft", [.bg], [.lg]),
    ("unterbringung", [.bg], [.lg]),
    ("arbeit", [.lg, .asg], [.olg]),
    ("sozial", [.lg, .asg], [.olg]),
    ("firmenstreit", [.bg, .bghs, .lg, .hg], [.lg, .hg, .olg]),
    ("grundbuch", [.bg], [.lg]),
    ("firmenbuch", [.lg, .hg], [.olg]),
    ("privatkonkurs", [.bg], [.lg]),
    ("unternehmensinsolvenz", [.lg, .hg], [.olg]),
    ("pfaendung", [.bg], [.lg]),
    ("straf_bg", [.bg], [.lg]),
    ("straf_einzelrichter", [.lgEinzelrichter], [.olg]),
    ("straf_schoeffen", [.schoeffen], [.olg, .ogh]),
    ("straf_geschworene", [.geschworene], [.olg, .ogh]),
    ("verkehrsstrafe", [.lvwg, .bfg], [.vwgh, .vfgh]),
    ("gemeindebescheid", [.lvwg, .bfg], [.vwgh, .vfgh]),
    ("bundesbescheid", [.bvwg], [.vwgh, .vfgh]),
    ("arbeitslosengeld", [.bvwg], [.vwgh, .vfgh]),
    ("steuerbescheid", [.bfg, .lvwg], [.vwgh, .vfgh]),
    ("amtshaftung", [.lg], [.olg]) ] := by
  decide

/-- **Fehlt die Voraussetzung, nennt die Funktion kein Gericht:** Liegenschaft außerhalb des Sprengels, Grundbuchsgesetz nicht anwendbar,
    kein Gerichtshof, kein Titel, anderes Gericht. -/
theorem fehlende_voraussetzungen :
    wegGericht false = none ∧ grundbuch false = none ∧ firmenbuch false true = [] ∧ firmenbuch true false = [] ∧
    pfaendung .ausgeschlossen = none ∧ gewaltschutz 1 2 = none := by
  decide

/-- **Wo, Zivilsachen:** allgemeiner Gerichtsstand des Beklagten (Wohnsitz oder gewöhnlicher Aufenthalt), bei Miete die
    Lage der Sache, beim Wohnungseigentum das Bezirksgericht der Liegenschaft, bei dinglichen Klagen samt Grenz- und
    Besitzstörungsklagen die Lage des Grundstücks (§ 81 JN); gegen Verbraucher zählen ein
    Erfüllungsort und ein vereinbarter Gerichtsstand nur an deren Heimatorten. -/
theorem oertlich_zivil :
    JN.Zustaendigkeit.allgemeineGerichtsstaende { wohnsitze := [1], aufenthalte := [2] } = [1, 2] ∧
    JN.Zustaendigkeit.moeglicheGerichte { wohnsitze := [2], liegenschaft := some 7 } true false false = [7] ∧
    JN.AusschliesslicherGerichtsstand.bestandGerichtsstand true true 7 = some 7 ∧
    WEG.VerfahrenGebuehren.zustaendig52 .beschlussWirksamkeit true = .ja ∧
    3 ∉ KSchG.Gerichtsstand.moeglicheGerichteGegenVerbraucher { wohnsitze := [1], erfuellungsort := some 3 } {} false true false ∧
    1 ∈ KSchG.Gerichtsstand.moeglicheGerichteGegenVerbraucher { wohnsitze := [1], erfuellungsort := some 3 } {} false true false := by
  decide

/-- **Wo, Familie und Nachlass:** Ehe: letzter gemeinsamer gewöhnlicher Aufenthalt, wenn eine Partei dort noch ist,
    sonst der der beklagten Partei; Obsorge und Erwachsenenvertretung: gewöhnlicher Aufenthalt der schutzberechtigten
    Person; Streit aus dem Verhältnis der Ehegatten, auch um Unterhalt, während eines Scheidungsverfahrens: das
    Scheidungsgericht; Unterhalt eines minderjährigen Kindes: Pflegschaftsgericht; Verlassenschaft: allgemeiner Gerichtsstand der
    verstorbenen Person. -/
theorem oertlich_familie :
    JN.Ehegerichtsstand.gerichtsstand76 ⟨false, [1], [2], [1]⟩ = .sprengel [1] ∧
    JN.Ehegerichtsstand.gerichtsstand76 ⟨false, [1], [2], [3]⟩ = .sprengel [2] ∧
    JN.Pflegschaftszustaendigkeit.pflegschaftsgericht .minderjaehrig ⟨[1], [2], [3], [4], [5]⟩ = .sprengel [1] ∧
    JN.Pflegschaftszustaendigkeit.pflegschaftsgericht .sonstigeSchutzberechtigte ⟨[1], [2], [3], [4], [5]⟩ = .sprengel [1] ∧
    JN.Ehegerichtsstand.ausschliesslich76a ⟨true, true, 9, none, stand⟩ = some 9 ∧
    JN.Familienzustaendigkeit.unterhaltsgericht stand .minderjaehrigesKind ⟨[1], [2], [3], [4]⟩ false = .gericht [1] ∧
    JN.Verlassenschaftszustaendigkeit.abhandlungsgericht
      (JN.Verlassenschaftszustaendigkeit.fall stand false [3] none) = .sprengel [3] := by
  decide

/-- **Wo, Arbeit und Sozialversicherung:** Arbeitnehmer haben gegen den Arbeitgeber fünf Orte zur Wahl (§ 4 ASGG samt
    allgemeinem Gerichtsstand); die Sozialrechtsklage nur am Wohnsitz oder gewöhnlichen Aufenthalt, bei Insolvenz-Entgelt am
    Sitz des Insolvenzgerichtes. -/
theorem oertlich_arbeit :
    (∀ a : DHG.Arbeitsgericht.Anknuepfung,
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.wohnsitzArbeitnehmer = some true ∧
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.unternehmenssitz = some true ∧
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.arbeitsort = some true ∧
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.zahlungsort = some true ∧
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.allgemeinerGerichtsstand = some true) ∧
    ASGG.Zustaendigkeit.sozialZustaendig .leistung 1 ⟨[1], [], []⟩ = some .besteht ∧
    ASGG.Zustaendigkeit.sozialZustaendig .leistung 2 ⟨[1], [], []⟩ = some .ausgeschlossen ∧
    ASGG.Zustaendigkeit.sozialZustaendig .insolvenzEntgelt 3 ⟨[1], [], [3]⟩ = some .besteht := by
  exact ⟨fun a => DHG.Arbeitsgericht.arbeitgeber_fuenf_wahlgerichtsstaende a, by decide⟩

/-- **Wo, Sozialversicherung ohne Wohnsitz im Inland:** wer in Deutschland wohnt, klagt in Innsbruck oder nach Wahl in Feldkirch,
    Linz oder Salzburg (§ 7 Abs 2 Z 1 ASGG). -/
theorem oertlich_sozial_deutschland :
    ASGG.Wohnsitzausland7.gerichte ⟨2026, 12, 28⟩ [.deutschland] =
      some (.lgInnsbruck, [.lgFeldkirch, .lgLinz, .lgSalzburg]) := by
  decide

/-- **Wo, Register, Insolvenz und Exekution:** Grundbuch: die Lage der Liegenschaft; Firmenbuch: der Sitz; Insolvenz:
    zuerst das Unternehmen, sonst der gewöhnliche Aufenthalt; Exekution auf bewegliches Vermögen: der allgemeine
    Gerichtsstand der verpflichteten Partei, sonst die Lage des Vermögens. -/
theorem oertlich_register :
    JN.RealUndGrundbuchsgericht.buchgericht118 stand true .sonstige .tirol 4 = some (.lage 4) ∧
    JN.Firmenbuchgericht.oertlichZustaendig stand .firmenbuch ⟨some 1, [], none, none, none⟩ = .sprengel 1 ∧
    IO.Insolvenzgericht.zustaendig (σ := Nat) ⟨[1], [2], [], []⟩ = some (.unternehmen, [1]) ∧
    IO.Insolvenzgericht.zustaendig (σ := Nat) ⟨[], [2], [], []⟩ = some (.aufenthalt, [2]) ∧
    EO.Zustaendigkeit3.gerichteNach4 { wohnsitze := [1] } (some (.sache 9)) = [1] ∧
    EO.Zustaendigkeit3.gerichteNach4 {} (some (.sache 9)) = [9] := by
  decide

/-- **Wo, Strafsachen:** im Hauptverfahren zuerst der Ort der Ausführung, dann des Erfolgs, dann Wohnsitz oder
    Aufenthalt, dann der Betretungsort, zuletzt der Sitz der Staatsanwaltschaft; bei Jugendlichen der gewöhnliche
    Aufenthalt. -/
theorem oertlich_straf :
    (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9).gericht = 1 ∧
    (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9).gericht = 2 ∧
    (StPO.OertlicheZustaendigkeit.ortHauptverfahren false ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9).gericht = 3 ∧
    (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.nichtFeststellbar, .imAusland, .nichtFeststellbar, .imSprengel 4⟩ 9).gericht = 4 ∧
    (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ 9).gericht = 9 ∧
    JGG.Zustaendigkeit.oertlich29 17 stand true = some .gewoehnlicherAufenthalt ∧
    JGG.Zustaendigkeit.oertlich29 18 stand true = some .nichtNach29 := by
  decide

/-- **Wo, Schutz vor Gewalt, Amtshaftung und Schlichtung:** Schutz vor Gewalt am Gerichtsstand der gefährdeten Person, bei
    anhängigem Verfahren bei diesem Gericht; Amtshaftung im Sprengel der Rechtsverletzung; bei Licht und Luft ist vor der Klage
    eine Einigung zu suchen (Antrag nach § 433 ZPO genügt, Mediation nur mit Einverständnis). -/
theorem oertlich_sonder :
    gewaltschutz 1 1 = some .bg ∧
    EO.Verfuegungsgericht387.zustaendig387 .gleichrangig .wortlaut .wohnung382b (.prozessAnhaengig 5)
      EO.Verfuegungsgericht387.musterOrte387 5 = .besteht ∧
    AHG.Haftung.zustaendig ⟨7, true⟩ 7 = true ∧ AHG.Haftung.zustaendig ⟨7, true⟩ 8 = false := by
  decide

/-- **Ausnahmen, die die Seite nennt:** Jugendliche und junge Erwachsene können bei lebenslang bedrohten Taten vor die
    Geschworenen kommen; im eigenen Wirkungsbereich der Gemeinde ist zuerst der innergemeindliche Instanzenzug zu
    durchlaufen, außer er ist ausgeschlossen; bei kleinen Verwaltungsstrafen ist die Revision ausgeschlossen (bis 750 Euro
    angedroht, bis 400 Euro verhängt). -/
theorem gericht_ausnahmen :
    BVG.Gemeinde.instanzenzug false = .zweistufig ∧ BVG.Gemeinde.instanzenzug true = .ausgeschlossen ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75001 false 40000 = .greiftNicht ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40001 = .greiftNicht ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 true 40000 = .greiftNicht ∧
    JGG.Zustaendigkeit.geschworenengericht27 16 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    JGG.Zustaendigkeit.geschworenengericht27 20 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    JGG.Zustaendigkeit.geschworenengericht27 15 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .nein) := by
  decide

/-- **Fristen, die die Seite nennt** (die Klagefristen des § 67 ASGG stehen in `sozialversicherung_fristen`): Beschwerde vier
    Wochen (Abgaben ein Monat), in Asylsachen teils zehn Tage oder zwei Wochen, Einspruch gegen Strafverfügung zwei Wochen und gegen
    Zahlungsbefehl vier Wochen, Anmeldung der Rechtsmittel gegen ein Strafurteil drei Tage, Besitzstörungsklage dreißig Tage, Anfechtung
    der Kündigung durch Arbeitnehmer ohne Widerspruch des Betriebsrats 14 Tage. -/
theorem fristen_liste :
    VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    BAO.Beschwerde.monatsfristEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 3) = AVG.Fristen.tagNr 2027 1 4 ∧
    BFAVG.Beschwerde.beschwerdefrist .artikel67Abs7a = .tage 10 ∧ BFAVG.Beschwerde.beschwerdefrist .ueberstellungsentscheidung = .wochen 2 ∧
    VStG.Strafverfahren.rechtsbehelfsfristWochen .einspruch = some 2 ∧
    ZPO.Notfristen464.einspruchsfristRechnerisch 100 = 128 ∧
    StPO.Beendigung.anmeldefristTage .bezirksgericht .berufung = some 3 ∧
    StPO.Beendigung.anmeldefristTage .landesgerichtKollegial .nichtigkeitsbeschwerde = some 3 ∧
    ZPO.Besitzstoerung454.klageFristgerecht .zivilrecht Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 11 11)
      (AVG.Fristen.tagNr 2026 12 11) = .ja ∧
    ZPO.Besitzstoerung454.klageFristgerecht .zivilrecht Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 11 11)
      (AVG.Fristen.tagNr 2026 12 12) = .nein ∧
    ArbVG.Kuendigungsanfechtung.letzterTag .zustimmung .arbeitnehmer 0 = some 14 := by
  decide

/-- **Klage gegen den Bescheid der Sozialversicherung** (§ 67 ASGG): vier Wochen, bei Pension und Pflegegeld drei Monate; ohne Bescheid
    Säumnisklage nach sechs Monaten, in der Krankenversicherung nach drei. -/
theorem sozialversicherung_fristen :
    ASGG.Sozialklage67.klagefrist .sonstige = .wochen 4 ∧ ASGG.Sozialklage67.klagefrist .pension = .monate 3 ∧
    ASGG.Sozialklage67.klagefrist .pflegegeld = .monate 3 ∧ ASGG.Sozialklage67.wartezeitMonate false = 6 ∧
    ASGG.Sozialklage67.wartezeitMonate true = 3 := by
  decide

end AustrianLawLean.Gerichte.Uebersicht
