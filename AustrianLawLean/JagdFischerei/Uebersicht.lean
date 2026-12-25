import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.JagdFischerei.Grundstueck
import AustrianLawLean.BgldFischG.Karte
import AustrianLawLean.KtnFischG.Fischkarte
import AustrianLawLean.KtnFischG.Eignung
import AustrianLawLean.NOeFischG.Fischerkarte
import AustrianLawLean.OoeFischG.Legitimation
import AustrianLawLean.SbgFischG.Fischkarte
import AustrianLawLean.SbgFischG.Eignung
import AustrianLawLean.StmkFischG.Fischerkarte
import AustrianLawLean.TirFischG.Fischkarte
import AustrianLawLean.TirFischG.Gastkarte
import AustrianLawLean.VbgFischG.Fischkarte
import AustrianLawLean.WrFischG.Fischkarte
import AustrianLawLean.WrFischG.Aufsicht
import AustrianLawLean.BgldJagdG.Grund
import AustrianLawLean.BgldJagdG.Jagdgebiet
import AustrianLawLean.BgldJagdG.Jagdkarte
import AustrianLawLean.BgldJagdG.Wildschaden
import AustrianLawLean.KtnJG.Grund
import AustrianLawLean.KtnJG.Jagdkarte
import AustrianLawLean.KtnJG.Wildschaden
import AustrianLawLean.NOeJagdG.Grund
import AustrianLawLean.NOeJagdG.Jagdkarte
import AustrianLawLean.OoeJagdG.Grund
import AustrianLawLean.OoeJagdG.Jagdkarte
import AustrianLawLean.SbgJagdG.Grund
import AustrianLawLean.SbgJagdG.Jagdkarte
import AustrianLawLean.SbgJagdG.Wildschaden
import AustrianLawLean.StmkJagdG.Grund
import AustrianLawLean.StmkJagdG.Jagdkarte
import AustrianLawLean.StmkJagdG.Jagdgebiet
import AustrianLawLean.StmkJagdG.Wildschaden
import AustrianLawLean.TirJagdG.Grund
import AustrianLawLean.TirJagdG.Jagdkarte
import AustrianLawLean.TirJagdG.Jagdgebiet
import AustrianLawLean.VbgJagdG.Grund
import AustrianLawLean.VbgJagdG.Jagdkarte
import AustrianLawLean.VbgJagdG.Jagdgebiet
import AustrianLawLean.VbgJagdG.Wildschaden
import AustrianLawLean.WrJagdG.Grund
import AustrianLawLean.WrJagdG.Jagdkarte

/-!
# Jagen und Fischen in den Bundesländern: die Tabellen der Übersichtsseite

Die Seite `jagd-fischerei.html` stellt die neun Fischerei- und Jagdgesetze nebeneinander. Dieses Modul rechnet nichts neu: Jede
Zahl der Tabellen ist hier an die Funktion des Landesmoduls gebunden. Die Quellen mit Wortlaut und RIS-Nummer stehen in den
Landesmodulen.

Fassung: keine eigene Norm; siehe die Landesmodule.

## Rechtsprechung

Keine eigene; siehe die Module der Länder.

## Befunde

* **Ein Kind fischt nicht überall ohne eigene Karte (`kind_niederoesterreich`):** In Niederösterreich braucht es Dokumente, Lizenz und
  Aufsicht (Lesart, siehe `NOeFischG.Fischerkarte`).

## Nicht modelliert

* Weitere Voraussetzungen der Karten (Verlässlichkeit, Abgaben, Versagungsgründe), Gebühren, Schonzeiten und Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Jagen und Fischen aller neun Länder im Überblick (Übersichtsseite) | `kind_niederoesterreich`, `wildschaden_salzburg`

namespace AustrianLawLean.JagdFischerei.Uebersicht

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.JagdFischerei.Grundstueck

/-! ## Fischen -/

/-- Ab welchem Alter es eine eigene Jahreskarte gibt; `none`: das Gesetz nennt keines (Niederösterreich) oder verlangt keine
    Landeskarte (Vorarlberg). -/
def fischKarteAb : Bundesland → Option Nat
  | .burgenland => some BgldFischG.Karte.mindestalter
  | .kaernten => some 10
  | .niederoesterreich => none
  | .oberoesterreich => some OoeFischG.Legitimation.mindestalter
  | .salzburg => some 12
  | .steiermark => some 14
  | .tirol => some 14
  | .vorarlberg => none
  | .wien => some 14

theorem karte_burgenland (alter : Nat) : BgldFischG.Karte.jahreskarteMoeglich alter true true = decide (14 ≤ alter) := by
  simp [BgldFischG.Karte.jahreskarteMoeglich, BgldFischG.Karte.mindestalter] <;> rfl

theorem karte_kaernten (alter : Nat) :
    KtnFischG.kartePruefungLitAB alter true = if alter < 10 then .verweigert else .litABVerweigernNicht := by
  unfold KtnFischG.kartePruefungLitAB
  split <;> simp

theorem karte_salzburg (alter : Nat) :
    SbgFischG.jahresKarteVoraussetzungen alter true ja true = ofBool (decide (12 ≤ alter)) := by
  by_cases h : 12 ≤ alter <;> simp [SbgFischG.jahresKarteVoraussetzungen, h, ofBool, und]

theorem karte_steiermark (geburt stichtag : Datum) :
    StmkFischG.Fischerkarte.unter14 geburt stichtag = !(Datum.vollendetAmAnfang geburt stichtag 14) := rfl

theorem karte_tirol (alter : Nat) :
    TirFischG.tirolKarteVoraussetzungen alter true false false nein nein = ofBool (decide (14 ≤ alter)) := by
  by_cases h : 14 ≤ alter <;> simp [TirFischG.tirolKarteVoraussetzungen, TirFischG.versagungACDE, h, ofBool,
    und, nicht]

theorem karte_wien (alter : Nat) : WrFischG.karteVerweigertLitA alter = decide (alter < 14) := rfl

/-- Kinder ohne eigene Karte unter Aufsicht: erlaubt ab (Jahre) bis unter (Jahre); `none`: im Gesetz so nicht vorgesehen. Beim
    Burgenland gilt es für jedes Alter. -/
def kindOhneKarte : Bundesland → Option (Nat × Nat)
  | .burgenland => some (0, 150)
  | .kaernten => some (7, 10)
  | .niederoesterreich => none
  | .oberoesterreich => some (0, OoeFischG.Legitimation.mindestalter)
  | .salzburg => some (0, 15)
  | .steiermark => some (0, 14)
  | .tirol => some (0, 14)
  | .vorarlberg => none
  | .wien => some (6, 14)

theorem kind_burgenland : BgldFischG.Karte.ohneKarteUnterAufsicht true true = true := rfl

theorem kind_kaernten (alter : Nat) :
    KtnFischG.aufsichtAbs2Abs2aErfuellt alter true true true false = some true ↔ 7 ≤ alter ∧ alter < 10 := by
  unfold KtnFischG.aufsichtAbs2Abs2aErfuellt
  by_cases h7 : alter < 7
  · simp [h7]; omega
  · by_cases h10 : alter < 10
    · simp [h7, h10]; omega
    · by_cases h14 : alter < 14 <;> simp [h7, h10, h14]

/-- § 9 Abs 4 NÖ FischG: Ohne eigene Fischereidokumente fehlen einem Unmündigen die Dokumente, auch unter Aufsicht und mit Lizenz. -/
theorem kind_niederoesterreich (geb stichtag : Datum) (d : NOeFischG.Fischerkarte.Dokumente)
    (hu : NOeFischG.Fischerkarte.unmuendig geb stichtag = true) (hl : d.lizenz = true) (he : d.eigeneDokumente = false) :
    NOeFischG.Fischerkarte.pruefung geb stichtag d true = .dokumenteFehlen := by
  simp [NOeFischG.Fischerkarte.pruefung, hu, hl, he]

theorem kind_oberoesterreich (geb stichtag : Datum) (h : OoeFischG.Legitimation.alterErreicht geb stichtag = false) :
    OoeFischG.Legitimation.pruefung geb stichtag ⟨false, false, false, false, true⟩ ⟨false, false, true⟩ = .zulaessig := by
  simp [OoeFischG.Legitimation.pruefung, h]

theorem kind_salzburg (alter : Nat) :
    SbgFischG.fischenSbg alter true false = .begleitet ↔ alter < 15 := by
  unfold SbgFischG.fischenSbg
  by_cases h : alter < 15 <;> simp [h]

theorem kind_wien (alter : Nat) :
    WrFischG.unmuendigFischenGestattet alter true true = decide (6 ≤ alter ∧ alter < 14) := by
  simp [WrFischG.unmuendigFischenGestattet, Bool.decide_and]

/-- Geltungsdauern der Gastkarte in Tagen. Leer: keine Tagesfrist (Burgenland: Monate, siehe `fischGastMonate`; Vorarlberg: keine
    Landeskarte). -/
def fischGastTage : Bundesland → List Nat
  | .burgenland => []
  | .kaernten => [KtnFischG.Dauer.eineWoche.tage, KtnFischG.Dauer.vierWochen.tage]
  | .niederoesterreich => [NOeFischG.Fischerkarte.gastkarteTage]
  | .oberoesterreich => [OoeFischG.Legitimation.gastkarteTage]
  | .salzburg => [1, 7 * 1, 7 * 2]
  | .steiermark => [StmkFischG.Fischerkarte.gastkarteTage .beginntNachAusgabe]
  | .tirol => [14]
  | .vorarlberg => []
  | .wien => [30]

def fischGastMonate : Bundesland → Option Nat
  | .burgenland => some BgldFischG.Karte.gastkarteMonate
  | _ => none

theorem gast_tirol (beginn tag : Datum) (h : TirFischG.vorInkrafttreten beginn = false) :
    TirFischG.gastGueltig beginn tag true = some true ↔
      Datum.le beginn tag = true ∧ Datum.lt tag (Datum.plusTage beginn 14) = true := by
  simp [TirFischG.gastGueltig_gdw beginn tag true h]

theorem gast_wien :
    WrFischG.Aufsicht.gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some ja ∧
      WrFischG.Aufsicht.gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ = some nein := by decide +kernel

/-! ## Jagen -/

/-- Alter, ab dem es eine Jagdkarte gibt (in den meisten Ländern mit Zustimmung der Eltern vor dem 18. Geburtstag). -/
def jagdAlter : Bundesland → Nat
  | .burgenland => BgldJagdG.Jagdkarte.altersgrenzeNie
  | .kaernten => 16
  | .niederoesterreich => NOeJagdG.Jagdkarte.mindestalter
  | .oberoesterreich => OoeJagdG.Jagdkarte.mindestalter
  | .salzburg => 16
  | .steiermark => StmkJagdG.Jagdkarte.grenzeUnter
  | .tirol => TirJagdG.Jagdkarte.mindestalter
  | .vorarlberg => VbgJagdG.Jagdkarte.volljaehrigkeitJagd
  | .wien => 16

theorem jagdalter_kaernten (b : KtnJG.Jagdkarte.Bewerber) (h : b.lebensjahre < 16) : KtnJG.Jagdkarte.altersOk b = false := by
  have h1 : ¬ 18 ≤ b.lebensjahre := by omega
  have h2 : ¬ 16 ≤ b.lebensjahre := by omega
  simp [KtnJG.Jagdkarte.altersOk, h1, h2]

theorem jagdalter_wien (b : WrJagdG.Jagdkarte.Bewerber) (h : b.lebensjahre < 16) :
    WrJagdG.Jagdkarte.altersUnzulaessig b = true := by
  simp [WrJagdG.Jagdkarte.altersUnzulaessig, h]

/-- Höchstdauer einer Jagdgastkarte in Tagen (mehrere Wahlen möglich). -/
def jagdGastTage : Bundesland → List Nat
  | .burgenland => [1]
  | .kaernten => [KtnJG.Jagdkarte.Geltung.dreiTage.tage, KtnJG.Jagdkarte.Geltung.zweiWochen.tage]
  | .niederoesterreich => [NOeJagdG.Jagdkarte.Dauer.dreiTage.tage, NOeJagdG.Jagdkarte.Dauer.vierzehnTage.tage]
  | .oberoesterreich => [OoeJagdG.Jagdkarte.gastkarteTage]
  | .salzburg => [SbgJagdG.Jagdkarte.Geltung.kalendertag.tage, SbgJagdG.Jagdkarte.Geltung.zweiWochen.tage]
  | .steiermark => [StmkJagdG.Jagdkarte.Geltung.dreiTage.tage, StmkJagdG.Jagdkarte.Geltung.vierWochen.tage]
  | .tirol => [TirJagdG.Jagdkarte.gastDauerTage]
  | .vorarlberg => [VbgJagdG.Jagdkarte.gastMaxTage]
  | .wien => [WrJagdG.Jagdkarte.gastGeltungTage]

/-- Zweite Form der Gastkarte in Monaten (nur Burgenland: ein Monat). -/
def jagdGastMonate : Bundesland → Option Nat
  | .burgenland => some 1
  | _ => none

theorem jagdgast_burgenland :
    BgldJagdG.Jagdkarte.gastkarteGiltNoch .stunden24 23 = true ∧ BgldJagdG.Jagdkarte.gastkarteGiltNoch .stunden24 24 = false ∧
      BgldJagdG.Jagdkarte.gastkarteGiltNoch .einMonat 0 = true ∧ BgldJagdG.Jagdkarte.gastkarteGiltNoch .einMonat 1 = false := by
  decide

/-! ## Grundbesitz -/

/-- Mindestfläche einer Eigenjagd in Hektar (Regelfall). -/
def eigenjagdHa : Bundesland → Nat
  | .burgenland => 300
  | .kaernten => KtnJG.Grund.mindestEigenjagdHa
  | .niederoesterreich => NOeJagdG.Grund.mindestEigenjagdHa
  | .oberoesterreich => OoeJagdG.Grund.mindestEigenjagdHa
  | .salzburg => SbgJagdG.Grund.mindestEigenjagdHa
  | .steiermark => StmkJagdG.Jagdgebiet.mindestEigenjagd / 10000
  | .tirol => 300
  | .vorarlberg => VbgJagdG.Jagdgebiet.mindestflaeche .eigenjagd / 10000
  | .wien => WrJagdG.Grund.mindestEigenjagdHa

theorem eigenjagd_burgenland :
    BgldJagdG.Jagdgebiet.eigenjagd ⟨2026, 12, 25⟩ ⟨3000000, true, ja, false, nein, true, false⟩ = some ja ∧
      BgldJagdG.Jagdgebiet.eigenjagd ⟨2026, 12, 25⟩ ⟨2999999, true, ja, false, nein, true, false⟩ = some nein := by decide +kernel

/-- Wie ruht die Jagd auf einem Grundstück dieser Art. In der Steiermark nur auf Grundstücken eines Gemeindejagdgebiets. -/
def ruhenIn (land : Bundesland) (g : Grundstueck) : Ruhen :=
  match land with
  | .burgenland => BgldJagdG.Grund.ruhen g
  | .kaernten => KtnJG.Grund.ruhen g
  | .niederoesterreich => NOeJagdG.Grund.ruhen g
  | .oberoesterreich => OoeJagdG.Grund.ruhen g
  | .salzburg => SbgJagdG.Grund.ruhen g
  | .steiermark => StmkJagdG.Grund.ruhen g true
  | .tirol => TirJagdG.Grund.ruhen g
  | .vorarlberg => VbgJagdG.Grund.ruhen g
  | .wien => WrJagdG.Grund.ruhen g

/-- Haus mit umzäuntem Garten. -/
def hausMitGarten : Grundstueck :=
  { leer with hausgarten := true, eingefriedet := true, fest := true, nurDurchTore := true }

/-- Eine Wiese mit festem, wild- und menschendichtem Zaun. -/
def dichtUmzaeunteWiese : Grundstueck :=
  { leer with
    eingefriedet := true, fest := true, nurDurchTore := true
    schalenwilddicht := true, hasendicht := true, wildKannNichtHinein := true }

/-- Eine Weide mit landesüblichem Weidezaun. -/
def weide : Grundstueck := { leer with eingefriedet := true, nurWeidezaun := true }

/-- Was die Seite über den Hausgarten, die dicht umzäunte Wiese und die Weide sagt. -/
theorem jagdfrei_tabelle (land : Bundesland) :
    ruhenIn land hausMitGarten = (match land with
      | .steiermark => .nachVerstaendigung
      | .vorarlberg => .keines
      | _ => .vonSelbst) ∧
    ruhenIn land dichtUmzaeunteWiese = (match land with
      | .burgenland | .kaernten | .niederoesterreich | .wien => .aufAntrag
      | .salzburg | .steiermark => .nachVerstaendigung
      | .oberoesterreich | .tirol => .vonSelbst
      | .vorarlberg => .keines) ∧
    ruhenIn land weide = .keines := by
  cases land <;> decide

/-- Fristen zum Melden eines Wild- oder Jagdschadens. -/
inductive Frist where
  | tage (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq

/-- (Feld, Wald); `none`: das Jagdgesetz nennt keine Frist in Tagen (Tirol, Wien). -/
def meldefrist : Bundesland → Option (Frist × Frist)
  | .burgenland => some (.tage (BgldJagdG.Wildschaden.meldefristTage false), .tage (BgldJagdG.Wildschaden.meldefristTage true))
  | .kaernten => some (.tage 14, .monate 6)
  | .niederoesterreich => some (.tage (NOeJagdG.Grund.meldefristTage false), .tage (NOeJagdG.Grund.meldefristTage true))
  | .oberoesterreich => some (.tage OoeJagdG.Grund.meldefristTage, .tage OoeJagdG.Grund.meldefristTage)
  | .salzburg => some (.tage 7, .monate 6)
  | .steiermark => some (.tage 14, .tage 14)
  | .tirol => none
  | .vorarlberg => some (.monate 3, .monate 3)
  | .wien => none

theorem wildschaden_kaernten :
    KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some ja ∧
      KtnJG.Wildschaden.anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some nein ∧
      KtnJG.Wildschaden.anmeldungRechtzeitig true ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ = some ja ∧
      KtnJG.Wildschaden.anmeldungRechtzeitig true ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ = some nein := by decide +kernel

theorem wildschaden_salzburg :
    SbgJagdG.Wildschaden.anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true = some ja ∧
      SbgJagdG.Wildschaden.anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some nein ∧
      SbgJagdG.Wildschaden.anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ true = some ja ∧
      SbgJagdG.Wildschaden.anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = some nein := by decide +kernel

theorem wildschaden_vorarlberg :
    VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = some ja ∧
      VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ true = some nein := by decide +kernel

end AustrianLawLean.JagdFischerei.Uebersicht
