import AustrianLawLean.Grundlagen.Bundesland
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
import AustrianLawLean.StmkLBG.Urne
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

Die Seite `bestattung.html` stellt die neun Bestattungsgesetze nebeneinander. Dieses Modul rechnet nichts neu: Die Zahlen
und Reihenfolgen der Tabellen sind hier an die Funktionen der Landesmodule gebunden. Wortlaut und RIS-Nummern stehen in den
Landesmodulen (`WrLBG`, `NOeBestG`, `OoeLBG`, `SbgLBG`, `StmkLBG`, `KtnBStG`, `BgldLBG`, `VbgBestG`, `TirGSDG`; dort die
§§ 19, 25a, 28 und 30 Wr. LBG, §§ 11, 12, 17 und 19 NÖ BestG, §§ 15, 17 und 21a Oö. LBG, §§ 15, 19, 21 und 29 Sbg. LBG,
§§ 17, 23 und 24 StLBG, §§ 13, 14 und 17 K-BStG, §§ 19, 20, 23 und 27 Bgld. LBG, §§ 3, 22 und 25 Vbg. BestG, §§ 32, 33 und
41a des Tiroler Gemeindesanitätsdienstgesetzes).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bestattung aller neun Länder im Überblick (Übersichtsseite) | `frist_oberoesterreich`, `entscheidet_tabelle`, `ruhejahre_tabelle`

namespace AustrianLawLean.Bestattung.Uebersicht

open Grundlagen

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
    SbgLBG.Fristen.erdbestattungLage 47 = .vorRegel ∧ SbgLBG.Fristen.erdbestattungLage 48 = .inRegel ∧
    SbgLBG.Fristen.erdbestattungLage (24 * 4 - 1) = .inRegel ∧ SbgLBG.Fristen.erdbestattungLage (24 * 4) = .nachRegel ∧
    SbgLBG.Fristen.erdbestattungGesamtW (24 * 10) true .ja .nein = .ja ∧
    SbgLBG.Fristen.erdbestattungGesamtW (24 * 10 + 1) true .ja .nein = .nein := by decide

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

/-- Die ersten drei der Reihenfolge; leer: das Landesgesetz nennt keine Reihenfolge. -/
def entscheidet : Bundesland → List String
  | .niederoesterreich => ["Ehegatte oder eingetragener Partner", "Lebensgefährte", "Kinder"]
  | .salzburg => ["Ehegatte oder eingetragener Partner", "volljährige Kinder", "Eltern"]
  | .steiermark => ["Ehegatte oder eingetragener Partner", "volljährige Kinder", "Eltern"]
  | .kaernten => ["Ehegatte oder eingetragener Partner", "volljährige Nachkommen", "Vorfahren"]
  | .burgenland => ["Ehegatte", "eingetragener Partner", "Lebensgefährte"]
  | .vorarlberg => ["Ehegatte", "eingetragener Partner", "Lebensgefährte"]
  | .wien | .oberoesterreich | .tirol => []

theorem entscheidet_tabelle :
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
    StmkLBG.Urne.urneBewilligungW .ja .nein = .ja ∧ StmkLBG.Urne.ascheAusbringenZulaessig false = false := by decide

theorem urne_kaernten :
    KtnBStG.Bestimmung.ortStehtNichtEntgegen .sonst = false ∧
    KtnBStG.Bestimmung.ortStehtNichtEntgegen .sonderbestattungsanlage = true := by decide

theorem urne_burgenland :
    BgldLBG.Aussen.beisetzungAussenW .nein false = .ja ∧ BgldLBG.Aussen.beisetzungAussenW .nein true = .nein := by decide

theorem urne_vorarlberg :
    VbgBestG.Bestimmung.urneAussenW ⟨true, true, false, false⟩ = .ja ∧
    VbgBestG.Bestimmung.urneAussenW ⟨false, false, false, false⟩ = .offen := by decide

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
    SbgLBG.Grab.verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2036, 2, 28⟩ false = some true ∧
    SbgLBG.Grab.verlaengerungNoetig ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ false = some false ∧
    BgldLBG.Grab.ruhefristAbgelaufen ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ = false ∧
    BgldLBG.Grab.ruhefristAbgelaufen ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ = true := by decide

end AustrianLawLean.Bestattung.Uebersicht
