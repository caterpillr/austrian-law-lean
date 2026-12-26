import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WrLBG.Urne
import AustrianLawLean.NOeBestG.Fristen
import AustrianLawLean.NOeBestG.Bestimmung
import AustrianLawLean.OoeLBG.Fristen
import AustrianLawLean.OoeLBG.Grab
import AustrianLawLean.SbgLBG.Fristen
import AustrianLawLean.SbgLBG.Grab
import AustrianLawLean.SbgLBG.Bestimmung
import AustrianLawLean.StmkLBG.Fristen
import AustrianLawLean.StmkLBG.Angehoerige
import AustrianLawLean.StmkLBG.Grab
import AustrianLawLean.KtnBStG.Fristen
import AustrianLawLean.KtnBStG.Bestimmung
import AustrianLawLean.BgldLBG.Fristen
import AustrianLawLean.BgldLBG.Grab
import AustrianLawLean.BgldLBG.Aussen
import AustrianLawLean.VbgBestG.Fristen
import AustrianLawLean.VbgBestG.Bestimmung
import AustrianLawLean.TirGSDG.Bestattung

/-!
# Bestattung im Überblick: die Tabellen der Übersichtsseite

Die Seite `bestattung.html` stellt die neun Bestattungsgesetze nebeneinander. Die Zahlen und Reihenfolgen der Tabellen sind
hier an die Funktionen der Landesmodule gebunden. Wortlaut und RIS-Nummern stehen in den Landesmodulen (`WrLBG`, `NOeBestG`,
`OoeLBG`, `SbgLBG`, `StmkLBG`, `KtnBStG`, `BgldLBG`, `VbgBestG`, `TirGSDG`; dort die §§ 19, 25a, 28 und 30 Wr. LBG, §§ 11, 12,
16, 17 und 19 NÖ BestG, §§ 10, 15, 17 und 21a Oö. LBG, §§ 15, 19, 21, 21a und 29 Sbg. LBG, §§ 17, 23 und 24 StLBG, §§ 13, 14, 17
und 23a K-BStG, §§ 19, 20, 23, 24 und 27 Bgld. LBG, §§ 3, 22 und 25 Vbg. BestG, §§ 30, 32, 33, 41a und 47 des Tiroler
Gemeindesanitätsdienstgesetzes).

**Befund:** Kurz nach einem Todesfall gilt vor allem der Wille der verstorbenen Person; ist er nicht sicher zu ermitteln,
entscheiden die nächsten Angehörigen (`ogh_ohne_sicheren_willen`).

## Negativbefunde (Zellen ‚keine Zahl‘ und ‚nicht geregelt‘)

Gelesen ist jeweils das ganze Landesgesetz in der Fassung vom 25. Dezember 2026 (Verordnungen nur, soweit genannt):
* Keine Mindestzeit vor der Bestattung nach Stunden: Niederösterreich, Vorarlberg, Wien (Tirol und Steiermark knüpfen an die
  Beschau). Keine feste Höchstfrist: Kärnten; in Wien veranlasst nach fünf Tagen der Magistrat.
* Keine Zahl zur Mindestruhezeit: Wien, Oberösterreich, Steiermark, Kärnten, Vorarlberg.
* Tirol nennt nicht, wer die Bestattung bestimmt.
* Fehlgeburt: Salzburg und Tirol nennen ihre Bestattung nicht eigens. Urnen-Überführung: Burgenland, Salzburg, Vorarlberg und
  Wien sagen nicht ausdrücklich, dass keine Bewilligung nötig ist (`urneUeberfuehrungOhneBewilligung` ist dort `none`).

## Rechtsprechung

OGH **RS0009719** (`ECLI:AT:OGH0002:1972:RS0009719`, zuletzt 9 Ob 38/23p): »Für Art und Ort der Bestattung eines Leichnams ist
vor allem der Wille des Verstorbenen maßgebend«; »Nur wenn sich ein solcher Wille nicht mit der erforderlichen Sicherheit
ermitteln lässt, ist sodann der Wille der nächsten Angehörigen, vor allem des überlebenden Ehegatten, entscheidend.«; »Die
Erbeneigenschaft ist zur Klärung der Frage, wem das Recht der Totenfürsorge zukommt, ohne Bedeutung.« Der Rechtssatz spricht vom
Leichnam. Für die Urne wurde keine Entscheidung gefunden (Suche nach ‚Urne‘ und ‚Totenfürsorge Urne‘); die Übertragung auf
Asche wäre eine **Analogie**. 9 Ob 38/23p (`ECLI:AT:OGH0002:2023:0090OB00038.23P.0927.000`, ergangen zu einem Grab): Wer unter
den Angehörigen Vorrang hat, richtet sich nach dem ‚wirklich bestandenen Näheverhältnis‘ im Einzelfall, ohne starre Reihenfolge.

## Nicht modelliert

* Friedhofsordnungen, Gebühren, Ausgrabungen.
* Fehlgeburt und Urnen-Überführung stehen hier als Tabellen ohne Fachfunktion (`fehlgeburtRegel`,
  `urneUeberfuehrungOhneBewilligung`): Die Landesmodule bilden diese Bestimmungen nicht ab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bestattung aller neun Länder im Überblick (Übersichtsseite) | `frist_oberoesterreich`, `entscheidet_tabelle`, `ogh_ohne_sicheren_willen`

namespace AustrianLawLean.Bestattung.Uebersicht

open Grundlagen
open Grundlagen.Wertung (Wertung)

/-! ## Fristen -/

/-- Frühestens so viele Stunden nach dem Tod; `none`: keine Mindestzeit nach Stunden im Landesgesetz. -/
def fruehestensStunden : Bundesland → Option Nat
  | .oberoesterreich => some 48
  | .salzburg => some 48
  | .kaernten => some 36
  | _ => none

/-- Burgenland: frühestens so viele Stunden nach der Totenbeschau. -/
def fruehestensNachBeschauStunden : Nat := 24

/-- Die Frist in Tagen; `none`: keine Höchstfrist. In Wien: nach so vielen Tagen veranlasst der Magistrat. -/
def hoechstTage : Bundesland → Option Nat
  | .wien => some 5
  | .niederoesterreich => some 4
  | .oberoesterreich => some 4
  | .salzburg => some 4
  | .steiermark => some 14
  | .kaernten => none
  | .burgenland => some 8
  | .vorarlberg => some 3
  | .tirol => some 7

/-- Mit Kühlung oder Konservierung so viele Tage; `none`: das Gesetz nennt keine längere Frist dafür. -/
def mitKuehlungTage : Bundesland → Option Nat
  | .niederoesterreich => some 10
  | .oberoesterreich => some 10
  | .salzburg => some 10
  | .vorarlberg => some 10
  | _ => none

theorem frist_wien (samstag : Bool) (a : Datum) (h : WrLBG.Bestattung.endetNicht (a.toTag + 5) = false) :
    some (WrLBG.Bestattung.fristEnde samstag a) = (hoechstTage .wien).map (a.toTag + ·) := by
  rw [WrLBG.Bestattung.fristende_werktag samstag a h]; rfl

theorem frist_niederoesterreich :
    some (NOeBestG.Fristen.bestattungsfristTage false) = hoechstTage .niederoesterreich ∧
    some (NOeBestG.Fristen.bestattungsfristTage true) = mitKuehlungTage .niederoesterreich := by decide

theorem frist_oberoesterreich (kuehl : Bool) (stunden : Nat) :
    OoeLBG.Fristen.erlaubt kuehl stunden =
      (decide ((fruehestensStunden .oberoesterreich).getD 0 ≤ stunden) &&
        decide (stunden < 24 * ((if kuehl then mitKuehlungTage .oberoesterreich else hoechstTage .oberoesterreich).getD 0))) := by
  cases kuehl <;> rfl

theorem frist_salzburg :
    SbgLBG.Fristen.erdbestattungLage ((fruehestensStunden .salzburg).getD 0 - 1) = .vorRegel ∧
    SbgLBG.Fristen.erdbestattungLage ((fruehestensStunden .salzburg).getD 0) = .inRegel ∧
    SbgLBG.Fristen.erdbestattungLage (24 * (hoechstTage .salzburg).getD 0 - 1) = .inRegel ∧
    SbgLBG.Fristen.erdbestattungLage (24 * (hoechstTage .salzburg).getD 0) = .nachRegel ∧
    SbgLBG.Fristen.erdbestattungGesamtW (24 * (mitKuehlungTage .salzburg).getD 0) true .ja .nein = .ja ∧
    SbgLBG.Fristen.erdbestattungGesamtW (24 * (mitKuehlungTage .salzburg).getD 0 + 1) true .ja .nein = .nein := by decide

theorem frist_steiermark (tod bestattung : Datum) :
    StmkLBG.Fristen.rechtzeitig tod bestattung =
      (decide (tod.toTag ≤ bestattung.toTag) && decide (bestattung.toTag ≤ tod.toTag + (hoechstTage .steiermark).getD 0)) := rfl

theorem frist_kaernten (stunden : Nat) :
    KtnBStG.Fristen.fruehestensZulaessig stunden = decide ((fruehestensStunden .kaernten).getD 0 ≤ stunden) := rfl

theorem frist_burgenland (stunden : Nat) :
    BgldLBG.Fristen.erlaubt stunden =
      (decide (fruehestensNachBeschauStunden ≤ stunden) && decide (stunden ≤ 24 * (hoechstTage .burgenland).getD 0)) := rfl

theorem frist_vorarlberg :
    some (VbgBestG.Fristen.bestattungsfristStunden false) = (hoechstTage .vorarlberg).map (24 * ·) ∧
    some (VbgBestG.Fristen.bestattungsfristStunden true) = (mitKuehlungTage .vorarlberg).map (24 * ·) := by decide

theorem frist_tirol :
    some TirGSDG.Bestattung.beerdigungRegelTage = hoechstTage .tirol := rfl

/-! ## Wer entscheidet, wenn die verstorbene Person nichts gesagt hat -/

def nameNoe : NOeBestG.Grab.Angehoeriger → String
  | .ehegatte => "Ehegatte oder eingetragener Partner"
  | .lebensgefaehrte => "Lebensgefährte"
  | .kind => "Kinder"
  | .elternteil => "Eltern"
  | .nachkomme => "übrige Nachkommen"
  | .grosselternteil => "Großeltern"
  | .geschwister => "Geschwister"

def nameSbg : SbgLBG.Bestimmung.Gruppe → String
  | .ehegatteOderPartner => "Ehegatte oder eingetragener Partner"
  | .grossjaehrigeKinder => "volljährige Kinder"
  | .eltern => "Eltern"
  | .geschwister => "Geschwister"

def nameStmk : StmkLBG.Angehoerige.Gruppe → String
  | .ehegatteOderPartner => "Ehegatte oder eingetragener Partner"
  | .volljaehrigeKinder => "volljährige Kinder"
  | .eltern => "Eltern"
  | .haushaltsgemeinschaft => "nahestehende Person im Haushalt"

def nameKtn : KtnBStG.Bestimmung.Stufe → String
  | .ehegatteOderPartner => "Ehegatte oder eingetragener Partner"
  | .volljaehrigeNachkommen => "volljährige Nachkommen"
  | .vorfahren => "Vorfahren"
  | .volljaehrigeGeschwister => "Geschwister"

def nameBgld : BgldLBG.Grab.Angehoeriger → String
  | .ehegatte => "Ehegatte"
  | .partner => "eingetragener Partner"
  | .lebensgefaehrte => "Lebensgefährte"
  | .kind => "Kinder"
  | .elternteil => "Eltern"
  | .geschwister => "Geschwister"

def nameVbg : VbgBestG.Bestimmung.Angehoeriger → String
  | .ehegatte => "Ehegatte"
  | .partner => "eingetragener Partner"
  | .lebensgefaehrte => "Lebensgefährte"
  | .nachkomme => "Nachkommen"
  | .vorfahre => "Vorfahren"
  | .geschwister => "Geschwister"

def nameOoe : OoeLBG.Grab.Naechste → String
  | .ehegatteOderPartner => "Ehegatte, Partner oder Lebensgefährte"
  | .nachkommen => "Nachkommen"
  | .vorfahren => "Vorfahren"
  | .geschwister => "Geschwister"

/-- Die ersten drei der Reihenfolge; leer: das Landesgesetz nennt keine Reihenfolge. -/
def entscheidet : Bundesland → List String
  | .niederoesterreich => ["Ehegatte oder eingetragener Partner", "Lebensgefährte", "Kinder"]
  | .salzburg => ["Ehegatte oder eingetragener Partner", "volljährige Kinder", "Eltern"]
  | .steiermark => ["Ehegatte oder eingetragener Partner", "volljährige Kinder", "Eltern"]
  | .kaernten => ["Ehegatte oder eingetragener Partner", "volljährige Nachkommen", "Vorfahren"]
  | .burgenland => ["Ehegatte", "eingetragener Partner", "Lebensgefährte"]
  | .vorarlberg => ["Ehegatte", "eingetragener Partner", "Lebensgefährte"]
  | .oberoesterreich => ["Ehegatte, Partner oder Lebensgefährte", "Nachkommen", "Vorfahren"]
  | .wien | .tirol => []

theorem entscheidet_tabelle :
    entscheidet .oberoesterreich = (OoeLBG.Grab.naechsteReihenfolge.take 3).map nameOoe ∧
    entscheidet .niederoesterreich = (NOeBestG.Grab.reihenfolge.take 3).map nameNoe ∧
    entscheidet .salzburg = (SbgLBG.Bestimmung.rangfolge.take 3).map nameSbg ∧
    entscheidet .steiermark = (StmkLBG.Angehoerige.rangfolge.take 3).map nameStmk ∧
    entscheidet .kaernten = (KtnBStG.Bestimmung.reihenfolge.take 3).map nameKtn ∧
    entscheidet .burgenland = (BgldLBG.Grab.reihenfolge.take 3).map nameBgld ∧
    entscheidet .vorarlberg = (VbgBestG.Bestimmung.reihenfolge.take 3).map nameVbg := by decide

/-- Wien: ohne Verfügung entscheidet über die Art, wer die Bestattung beauftragt hat. -/
theorem entscheidet_wien (a : WrLBG.Bestattung.Art) :
    WrLBG.Bestattung.massgeblich
      { gefahrKrankheit := false, magistratBestattung := false, verfuegung := none, auftraggeberWahl := a } =
      .auftraggeber a := rfl

/-- Oberösterreich: ohne Willen entscheidet, wer die Bestattung besorgt. -/
theorem entscheidet_oberoesterreich :
    OoeLBG.Grab.festlegung ⟨2026, 12, 25⟩ none true = some .besorgende := by decide

/-! ## Urne außerhalb des Friedhofs -/

/-- Wien: Urne in der Wohnung nur mit Zustimmung der Eigentümer; Verstreuen nur in vorgesehenen Bereichen. -/
theorem urne_wien :
    WrLBG.Urne.bewilligungsfaehig { WrLBG.Urne.musterUrne with eigentuemerZustimmung := false } = .nein ∧
    WrLBG.Urne.bewilligungsfaehig WrLBG.Urne.musterUrne = .ja ∧
    WrLBG.Urne.verwendungStehtNichtEntgegen .verstreuen .sonstigerOrt = false ∧
    WrLBG.Urne.verwendungStehtNichtEntgegen .beisetzung .privatbegraebnisstaette = true := by decide

theorem urne_niederoesterreich :
    NOeBestG.Bestimmung.urneBewilligungW .nein = .ja ∧ NOeBestG.Bestimmung.urneBewilligungW .ja = .nein := by decide

/-- Oberösterreich: ohne Bewilligung unzulässig, nie an allgemein zugänglichem Ort, Verstreuen außen nie. -/
theorem urne_oberoesterreich :
    OoeLBG.Grab.urneAussen ⟨2026, 12, 25⟩ .keine false .ja = some .ohneBewilligungUnzulaessig ∧
    OoeLBG.Grab.urneAussen ⟨2026, 12, 25⟩ .beantragt true .ja = some .zuVersagen ∧
    OoeLBG.Grab.urneAussen ⟨2026, 12, 25⟩ .beantragt false .ja = some .bewilligungZuErteilen ∧
    OoeLBG.Grab.versenkenOderVerstreuenAussen ⟨2026, 12, 25⟩ = some false := by decide

theorem urne_salzburg :
    SbgLBG.Bestimmung.urneBewilligungW .ja = .nein ∧ SbgLBG.Bestimmung.urneBewilligungW .nein = .offen := by decide

theorem urne_steiermark :
    StmkLBG.Grab.urneAusserhalb ⟨2026, 12, 25⟩ .ja .ja .ja = some .zuErteilen ∧
    StmkLBG.Grab.urneAusserhalb ⟨2026, 12, 25⟩ .ja .ja .nein = some .keinAnspruch ∧
    StmkLBG.Grab.vergrabenVerstreuenZulaessig ⟨2026, 12, 25⟩ false = some .nein := by decide

theorem urne_kaernten :
    KtnBStG.Bestimmung.ortStehtNichtEntgegen .sonst = false ∧
    KtnBStG.Bestimmung.ortStehtNichtEntgegen .sonderbestattungsanlage = true := by decide

theorem urne_burgenland :
    BgldLBG.Aussen.beisetzungAussenW .nein false = .ja ∧ BgldLBG.Aussen.beisetzungAussenW .nein true = .nein := by decide

theorem urne_vorarlberg :
    VbgBestG.Bestimmung.urneAussenW ⟨true, true, true, true, false, false⟩ = .ja ∧
    VbgBestG.Bestimmung.urneAussenW ⟨false, false, false, false, false, false⟩ = .offen := by decide

theorem urne_tirol :
    TirGSDG.Bestattung.urneAussenW TirGSDG.Bestattung.musterAntrag = .ja ∧
    TirGSDG.Bestattung.verstreuenZulaessig = false := by decide

/-! ## Mindestruhezeit -/

/-- Jahre nach dem Landesgesetz; `none`: im Landesgesetz keine Mindestruhezeit. -/
def ruhejahre : Bundesland → Option Nat
  | .niederoesterreich | .salzburg | .burgenland | .tirol => some 10
  | .wien | .oberoesterreich | .steiermark | .kaernten | .vorarlberg => none

theorem ruhejahre_tabelle :
    some (NOeBestG.Grab.ruhejahre 0) = ruhejahre .niederoesterreich ∧
    some (TirGSDG.Bestattung.ruhejahre 0) = ruhejahre .tirol ∧
    some SbgLBG.Bestimmung.ruhejahreErdgrab = ruhejahre .salzburg ∧
    BgldLBG.Grab.ruhefristAbgelaufen ⟨2026, 3, 1⟩ ⟨2026 + (ruhejahre .burgenland).getD 0, 3, 1⟩ = false ∧
    BgldLBG.Grab.ruhefristAbgelaufen ⟨2026, 3, 1⟩ ⟨2026 + (ruhejahre .burgenland).getD 0, 3, 2⟩ = true := by decide

/-! ## Ohne Landesregel: OGH RS0009719 -/

/-- Wessen Wille zählt für Art und Ort der Bestattung? -/
inductive Entscheidend where
  | willeDerVerstorbenen
  | naechsteAngehoerige
  | offen
  deriving DecidableEq, Repr

/-- RS0009719: der Wille der verstorbenen Person, sofern er sich mit der erforderlichen Sicherheit ermitteln lässt; nur
    sonst die nächsten Angehörigen. `ermittelbar`: lässt sich der (auch mutmaßliche) Wille sicher ermitteln? -/
def oghEntscheidend : Wertung → Entscheidend
  | .ja => .willeDerVerstorbenen
  | .nein => .naechsteAngehoerige
  | .offen => .offen

/-- **RS0009719 (ECLI:AT:OGH0002:1972:RS0009719):** Die Angehörigen entscheiden erst, wenn der Wille nicht sicher
    ermittelbar ist. -/
theorem ogh_ohne_sicheren_willen :
    oghEntscheidend .ja = .willeDerVerstorbenen ∧ oghEntscheidend .nein = .naechsteAngehoerige ∧
    oghEntscheidend .offen = .offen := by decide

/-! ## Fehlgeburt und Urnen-Überführung (ohne Fachfunktion) -/

/-- Ob eine Fehlgeburt bestattet werden muss oder darf. -/
inductive Fehlgeburt where
  | pflicht
  /-- Nur Befugnis: Kärnten § 14 Abs 1 „Fehlgeburten dürfen bestattet werden“; Burgenland § 19 Abs 3 „auf Wunsch der
      Eltern“. -/
  | darf
  deriving DecidableEq, Repr

/-- Wien § 19 Abs 1 Z 1, NÖ § 4 Abs 1, Oö. § 15 Abs 6, StLBG § 16 Abs 2, Vbg. §§ 1 Abs 2 und 22; Kärnten und Burgenland
    nur Befugnis; Salzburg und Tirol ohne eigene Regel (`none`). -/
def fehlgeburtRegel : Bundesland → Option Fehlgeburt
  | .wien | .niederoesterreich | .oberoesterreich | .steiermark | .vorarlberg => some .pflicht
  | .kaernten | .burgenland => some .darf
  | .salzburg | .tirol => none

/-- Kärnten § 16 Abs 5, NÖ § 18 Abs 3 Z 2 (keine Anzeige), Oö. § 22 Abs 2, StLBG § 25 Abs 4 Z 2, Tirol § 42 Abs 8. `none`:
    nicht ausdrücklich geregelt. -/
def urneUeberfuehrungOhneBewilligung : Bundesland → Option Bool
  | .kaernten | .niederoesterreich | .oberoesterreich | .steiermark | .tirol => some true
  | .wien | .salzburg | .burgenland | .vorarlberg => none

/-- **Fehlgeburt:** Pflicht in fünf Ländern, nur Befugnis in Kärnten und Burgenland, sonst keine eigene Regel. -/
theorem fehlgeburt_je_land :
    [Bundesland.wien, .niederoesterreich, .oberoesterreich, .steiermark, .vorarlberg].map fehlgeburtRegel =
      List.replicate 5 (some .pflicht) ∧
    [Bundesland.kaernten, .burgenland].map fehlgeburtRegel = List.replicate 2 (some .darf) ∧
    [Bundesland.salzburg, .tirol].map fehlgeburtRegel = [none, none] := by decide

/-- **Urnen-Überführung:** Ausdrücklich ohne Bewilligung in fünf Ländern, sonst nicht geregelt. -/
theorem urnen_ueberfuehrung_je_land :
    [Bundesland.kaernten, .niederoesterreich, .oberoesterreich, .steiermark, .tirol].map
      urneUeberfuehrungOhneBewilligung = List.replicate 5 (some true) ∧
    [Bundesland.wien, .salzburg, .burgenland, .vorarlberg].map urneUeberfuehrungOhneBewilligung =
      List.replicate 4 none := by decide

end AustrianLawLean.Bestattung.Uebersicht
