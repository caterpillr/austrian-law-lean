import AustrianLawLean.ASGG.Zustaendigkeit
import AustrianLawLean.BVG.Gemeinde
import AustrianLawLean.BVG.Verwaltungsgerichtszustaendigkeit
import AustrianLawLean.DHG.Arbeitsgericht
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
import AustrianLawLean.StPO.OertlicheZustaendigkeit
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.VwGG.AllgemeineBestimmungen
import AustrianLawLean.WEG.VerfahrenGebuehren

/-!
# Welches Gericht ist zuständig: die Tabellen der Übersichtsseite

Die Seite `gerichte.html` stellt nebeneinander, welches Gericht in erster Instanz entscheidet, wo es liegt und wohin das Rechtsmittel geht. Dieses Modul rechnet nichts neu: Jede Zeile der Tabelle ruft die Funktion des Fachmoduls auf. Die Quellen mit Wortlaut und RIS-Nummer stehen in den Fachmodulen (`JN`, `ASGG`, `DHG.Arbeitsgericht`, `IO.Insolvenzgericht`, `EO.Zustaendigkeit3`, `StPO`, `JGG`, `WEG`, `BVG`, `VwGG`, `KSchG`).

## Lesart

* Die Tabelle gilt am 26. Dezember 2026. Die nächste Instanz ist das Gericht, das über das Rechtsmittel gegen die erste Entscheidung in der Sache entscheidet (`JN.Instanzenzug`, `StPO.Rechtsmittelgerichte`); ob ein Rechtsmittel darüber hinaus zulässig ist, ist nicht Gegenstand.
* Die Zuständigkeit des Verfassungsgerichtshofes für Beschwerden gegen Erkenntnisse der Verwaltungsgerichte (Art 144 B-VG, `BVG.Beschwerde`) ist hier eingetragen und nicht berechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Welches Gericht ist zuständig: erste und nächste Instanz je Anliegen (Übersichtsseite) | `tabelle_werte`, `oertlich_zivil`, `oertlich_familie`, `oertlich_arbeit`, `oertlich_register`, `oertlich_straf`, `ausnahmen`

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

def wegGericht : Stelle :=
  if WEG.VerfahrenGebuehren.zustaendig52 .nutzwert true = .ja then .bg else .lg

def grundbuch : Stelle :=
  match JN.RealUndGrundbuchsgericht.buchgericht118 stand true .sonstige .tirol 1 with
  | some (.lage _) => .bg
  | _ => .lg

def firmenbuch : List Stelle :=
  if JN.Firmenbuchgericht.sachlichZustaendig stand true true = some true then [.lg, .hg] else []

def insolvenz (r : IO.Eroeffnungsantrag.Rechtsform) (wien : Bool) : Option Stelle :=
  match IO.Insolvenzgericht.gericht r false false wien with
  | some .landesgericht => some .lg
  | some .handelsgerichtWien => some .hg
  | some .bezirksgericht => some .bg
  | _ => none

def pfaendung : Stelle :=
  if EO.Zustaendigkeit3.exekutionsgericht3 .besteht .nein = .besteht then .bg else .lg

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

/-- Nach einem Erkenntnis eines Verwaltungsgerichtes: Revision an den Verwaltungsgerichtshof (Art 133) und Beschwerde an den Verfassungsgerichtshof (Art 144, eingetragen). -/
def nachVerwaltungsgericht : List Stelle :=
  (if BVG.VerwaltungsgerichteRechtsschutz.vwghZustaendig .revision .nein = .ja then [.vwgh] else []) ++ [.vfgh]

/-- Die Zeilen: Schlüssel, erste Instanz (mehrere: je nach Ort oder Strafe), nächste Instanz. -/
def tabelle : List (String × List Stelle × List Stelle) :=
  [ ("geld_bis", [zivil none 1500000], zweite .bezirksgericht false),
    ("geld_ueber", [zivil none 1500001], zweite .landesgericht false),
    ("miete", [zivil (some .bestand) 1500001], zweite .bezirksgericht false),
    ("wohnungseigentum", [wegGericht], zweite .bezirksgericht false),
    ("grenze_besitz", [zivil (some .grenzen) 1500001, zivil (some .besitzstoerung) 1500001], zweite .bezirksgericht false),
    ("ehe", [zivil (some .ehesache) 1500001], zweite .bezirksgericht false),
    ("obsorge", [ausserStreit], zweite .bezirksgericht false),
    ("erwachsenenvertretung", [ausserStreit], zweite .bezirksgericht false),
    ("unterhalt", [zivil (some .unterhalt) 1500001], zweite .bezirksgericht false),
    ("verlassenschaft", [ausserStreit], zweite .bezirksgericht false),
    ("arbeit", [arbeit false, arbeit true], zweite .landesgericht false),
    ("sozial", [arbeit false, arbeit true], zweite .landesgericht false),
    ("firmenstreit_ueber", (handel 1500001 false).toList ++ (handel 1500001 true).toList, zweite .handelsgericht true),
    ("firmenstreit_bis", (handel 1500000 false).toList ++ (handel 1500000 true).toList,
      zweite .bezirksgericht false ++ zweite .bezirksgerichtHandelssachen true),
    ("grundbuch", [grundbuch], zweite .bezirksgericht false),
    ("firmenbuch", firmenbuch, zweite .landesgericht false),
    ("privatkonkurs", (insolvenz .natuerlichePerson false).toList, zweite .bezirksgericht false),
    ("unternehmensinsolvenz", (insolvenz .juristischePerson false).toList ++ (insolvenz .juristischePerson true).toList,
      zweite .landesgericht false),
    ("pfaendung", [pfaendung], zweite .bezirksgericht false),
    ("straf_bg", strafGerichte (.freiheitsstrafeMonate 0 12), [strafRechtsmittel .bezirksgericht .berufung]),
    ("straf_einzelrichter", strafGerichte (.freiheitsstrafeMonate 0 60), [strafRechtsmittel .landesgerichtEinzelrichter .berufung]),
    ("straf_schoeffen", strafGerichte (.freiheitsstrafeMonate 0 61),
      [strafRechtsmittel .schoeffengericht .berufung, strafRechtsmittel .schoeffengericht .nichtigkeitsbeschwerde]),
    ("straf_geschworene", strafGerichte .lebenslang,
      [strafRechtsmittel .geschworenengericht .berufung, strafRechtsmittel .geschworenengericht .nichtigkeitsbeschwerde]),
    ("verkehrsstrafe", [verwaltung ⟨false, false, false⟩], nachVerwaltungsgericht),
    ("gemeindebescheid", [verwaltung ⟨false, false, false⟩], nachVerwaltungsgericht),
    ("bundesbescheid", [verwaltung ⟨false, false, true⟩], nachVerwaltungsgericht),
    ("steuerbescheid", [verwaltung ⟨true, true, true⟩], nachVerwaltungsgericht) ]

/-- **Die Tabelle:** die Werte, die die Seite zeigt. -/
theorem tabelle_werte : tabelle =
  [ ("geld_bis", [.bg], [.lg]),
    ("geld_ueber", [.lg], [.olg]),
    ("miete", [.bg], [.lg]),
    ("wohnungseigentum", [.bg], [.lg]),
    ("grenze_besitz", [.bg, .bg], [.lg]),
    ("ehe", [.bg], [.lg]),
    ("obsorge", [.bg], [.lg]),
    ("erwachsenenvertretung", [.bg], [.lg]),
    ("unterhalt", [.bg], [.lg]),
    ("verlassenschaft", [.bg], [.lg]),
    ("arbeit", [.lg, .asg], [.olg]),
    ("sozial", [.lg, .asg], [.olg]),
    ("firmenstreit_ueber", [.lg, .hg], [.olg]),
    ("firmenstreit_bis", [.bg, .bghs], [.lg, .hg]),
    ("grundbuch", [.bg], [.lg]),
    ("firmenbuch", [.lg, .hg], [.olg]),
    ("privatkonkurs", [.bg], [.lg]),
    ("unternehmensinsolvenz", [.lg, .hg], [.olg]),
    ("pfaendung", [.bg], [.lg]),
    ("straf_bg", [.bg], [.lg]),
    ("straf_einzelrichter", [.lgEinzelrichter], [.olg]),
    ("straf_schoeffen", [.schoeffen], [.olg, .ogh]),
    ("straf_geschworene", [.geschworene], [.olg, .ogh]),
    ("verkehrsstrafe", [.lvwg], [.vwgh, .vfgh]),
    ("gemeindebescheid", [.lvwg], [.vwgh, .vfgh]),
    ("bundesbescheid", [.bvwg], [.vwgh, .vfgh]),
    ("steuerbescheid", [.bfg], [.vwgh, .vfgh]) ] := by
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
    allgemeinem Gerichtsstand); die Sozialrechtsklage nur am Wohnsitz oder gewöhnlichen Aufenthalt. -/
theorem oertlich_arbeit :
    (∀ a : DHG.Arbeitsgericht.Anknuepfung,
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.arbeitsort = some true ∧
      DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.wohnsitzArbeitnehmer = some true) ∧
    ASGG.Zustaendigkeit.sozialZustaendig 1 [1] = .besteht ∧ ASGG.Zustaendigkeit.sozialZustaendig 2 [1] = .ausgeschlossen := by
  refine ⟨fun a => ?_, by decide⟩
  have h := DHG.Arbeitsgericht.arbeitgeber_fuenf_wahlgerichtsstaende a
  exact ⟨h.2.2.1, h.1⟩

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
    (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ 9).gericht = 9 ∧
    JGG.Zustaendigkeit.oertlich29 17 stand true = some .gewoehnlicherAufenthalt ∧
    JGG.Zustaendigkeit.oertlich29 18 stand true = some .nichtNach29 := by
  decide

/-- **Ausnahmen, die die Seite nennt:** Jugendliche und junge Erwachsene können bei lebenslang bedrohten Taten vor die
    Geschworenen kommen; im eigenen Wirkungsbereich der Gemeinde ist zuerst der innergemeindliche Instanzenzug zu
    durchlaufen, außer er ist ausgeschlossen; bei kleinen Verwaltungsstrafen ist die Revision ausgeschlossen (bis 750 Euro
    angedroht, bis 400 Euro verhängt). -/
theorem ausnahmen :
    BVG.Gemeinde.instanzenzug false = .zweistufig ∧ BVG.Gemeinde.instanzenzug true = .ausgeschlossen ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75001 false 40000 = .greiftNicht ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40001 = .greiftNicht ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 true 40000 = .greiftNicht ∧
    JGG.Zustaendigkeit.geschworenengericht27 16 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    JGG.Zustaendigkeit.geschworenengericht27 20 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧
    JGG.Zustaendigkeit.geschworenengericht27 15 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .nein) := by
  decide

end AustrianLawLean.Gerichte.Uebersicht
