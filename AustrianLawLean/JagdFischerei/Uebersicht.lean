import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.JagdFischerei.Grundstueck
import AustrianLawLean.BgldFischG.Karte
import AustrianLawLean.KtnFischG.Fischkarte
import AustrianLawLean.KtnFischG.Eignung
import AustrianLawLean.NOeFischG.Fischerkarte
import AustrianLawLean.OoeFischG.Legitimation
import AustrianLawLean.SbgFischG.Fischkarte
import AustrianLawLean.StmkFischG.Fischerkarte
import AustrianLawLean.TirFischG.Fischkarte
import AustrianLawLean.TirFischG.Gastkarte
import AustrianLawLean.VbgFischG.Fischkarte
import AustrianLawLean.VbgFischG.Erlaubnis
import AustrianLawLean.VbgFischG.Aufsicht
import AustrianLawLean.SbgFischG.Eignung
import AustrianLawLean.NOeFischG.Fischereirecht
import AustrianLawLean.OoeFischG.Schonzeit
import AustrianLawLean.WrFischG.Lizenz
import AustrianLawLean.WrFischG.Nachbarn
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
# Fischen und Jagen in den Bundesländern: die Tabellen der Übersichtsseiten

Die Seiten `fischen.html` und `jagen.html` stellen die neun Fischerei- und Jagdgesetze nebeneinander. Dieses Modul rechnet nichts neu: Jede
Zahl der Tabellen ist hier an die Funktion des Landesmoduls gebunden. Die Quellen mit Wortlaut und RIS-Nummer stehen in den
Landesmodulen.

Fassung: keine eigene Norm; siehe die Landesmodule.
Nur auf den Seiten verlinkt: § 27 K-FG (`LKT40001754`) und § 55 Wiener Fischereigesetz (`LWI40008688`).

## Rechtsprechung

Keine eigene; siehe die Module der Länder.

## Befunde

* **Ein Kind fischt nicht überall ohne eigene Karte (`kind_niederoesterreich`):** In Niederösterreich braucht es Dokumente, Lizenz und
  Aufsicht (Lesart, siehe `NOeFischG.Fischerkarte`).
* **Antrag wirkt nicht sofort (`antragWirktAb`, Sätze in den Modulen):** Burgenland ab dem folgenden Jagdjahr, Niederösterreich erst zur
  nächsten Jagdperiode.
* **Nah am Haus (`nahe_haus_ruht`):** Ohne Zaun ruht die Jagd dort nur in Kärnten und Salzburg.

## Nicht modelliert

* Weitere Voraussetzungen der Karten (Verlässlichkeit, Abgaben, Versagungsgründe), Gebühren und Schonzeiten.
* Burgenland: keine Strafen; Steiermark: kein Betrag für nicht mitgeführte Papiere (`fischStrafe_werte`).
* Betreten fremder Grundstücke zum Fischen gibt es nur für Vorarlberg und Wien, den Jugend-Fischerausweis nur für Vorarlberg.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fischen und Jagen aller neun Länder im Überblick (Übersichtsseiten) | `kind_niederoesterreich`, `fristen_werte`, `nahe_haus_ruht`

namespace AustrianLawLean.JagdFischerei.Uebersicht

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.JagdFischerei.Grundstueck

/-- Kleinstes Alter (bis 99), für das die Prüfung zutrifft. -/
def ersteAlter (p : Nat → Bool) : Option Nat := (List.range 100).find? p

/-! ## Fischen -/

/-- Ab welchem Alter es eine eigene Jahreskarte gibt; `none`: das Gesetz nennt keines (Niederösterreich) oder verlangt keine
    Landeskarte (Vorarlberg). -/
def fischKarteAb : Bundesland → Option Nat
  | .burgenland => ersteAlter fun a => !BgldFischG.Karte.jahreskarteAusgeschlossen a true true
  | .kaernten => ersteAlter fun a => KtnFischG.kartePruefungLitAB a true != .verweigert
  | .niederoesterreich => none
  | .oberoesterreich => some OoeFischG.Legitimation.mindestalter
  | .salzburg => ersteAlter fun a => SbgFischG.jahresKarteVoraussetzungen a true ja true == ja
  | .steiermark => some 14
  | .tirol => ersteAlter fun a => TirFischG.tirolKarteVoraussetzungen a true false false nein nein == ja
  | .vorarlberg => none
  | .wien => ersteAlter fun a => !WrFischG.karteVerweigertLitA a

/-- Steiermark hat keine Alterszahl im Modul; der Satz `karte_steiermark` bindet die 14 an `unter14`. -/
theorem karte_burgenland (alter : Nat) : BgldFischG.Karte.jahreskarteAusgeschlossen alter true true = !decide (14 ≤ alter) := by
  simp [BgldFischG.Karte.jahreskarteAusgeschlossen, BgldFischG.Karte.mindestalter] <;> rfl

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

theorem kind_burgenland : BgldFischG.Karte.ohneKarteUnterAufsicht true true true = true := rfl

/-- Die Aufsichtsperson braucht im Burgenland Volljährigkeit, eigene Karte und die Möglichkeit einzugreifen. -/
theorem aufsicht_burgenland : BgldFischG.Karte.ohneKarteUnterAufsicht false true true = false ∧
    BgldFischG.Karte.ohneKarteUnterAufsicht true false true = false := by decide

/-- Kärnten, 10 bis 13 Jahre: Das Kind hat eine eigene Karte, die Aufsichtsperson braucht keine. -/
theorem aufsicht_kaernten_aeltere : KtnFischG.aufsichtAbs2Abs2aErfuellt 12 true false true true = some true := by decide

/-- Wien: Ohne Gestattung des Fischereiausübungsberechtigten kein Fischen unter Aufsicht. -/
theorem aufsicht_wien : WrFischG.unmuendigFischenGestattet 10 false true = false := by decide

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

/-! ## Behinderung, fremde Grundstücke, Strafen -/

/-- Kärnten § 25 Abs 2b: ohne eigene Karte nur mit eigenem Erlaubnisschein und in berechtigter Begleitung. -/
theorem behinderung_kaernten (s p : Bool) :
    KtnFischG.behinderungAusnahme true true true true = true ∧ KtnFischG.behinderungAusnahme true false s p = false ∧
      KtnFischG.behinderungAusnahme true true false p = false := by
  cases s <;> cases p <;> decide

/-- Salzburg § 15 Abs 3 Z 2: ohne Karte nur in Begleitung eines Berechtigten. -/
theorem behinderung_salzburg : SbgFischG.ohneKarteZ2Z3 true false true = true ∧
    SbgFischG.ohneKarteZ2Z3 true false false = false := by decide

/-- Tirol § 28 Abs 2 lit b: bei Einschränkung mit Zustimmung und Begleitung in jedem Alter. -/
theorem behinderung_tirol (geb tag : Datum) (h : TirFischG.vorInkrafttreten tag = false) :
    TirFischG.begleitfischen geb tag ja true true = ja := TirFischG.begleitfischen_einschraenkung geb tag h

/-- Vorarlberg § 12 Abs 2 und 5: lange Erlaubnis ohne Ausweis nur mit Begleitvermerk, dann nur in Begleitung. -/
theorem behinderung_vorarlberg :
    VbgFischG.erlaubnisAbs2Erfuellt 30 21 false true = true ∧ VbgFischG.erlaubnisAbs2Erfuellt 30 21 false false = false ∧
      VbgFischG.Erlaubnis.begleitungErfuellt ⟨2026, 12, 28⟩ true false = some false ∧
      VbgFischG.Erlaubnis.begleitungErfuellt ⟨2026, 12, 28⟩ true true = some true := by decide

/-- Wien § 27a: ohne Fischerkarte mit Assistenz (hier mit Lizenz), höchstens eine Person zur selben Zeit. -/
theorem behinderung_wien :
    WrFischG.Lizenz.ausweise ⟨2026, 12, 28⟩ ⟨false, false, false, true, true, false⟩ = some ja ∧
      WrFischG.Lizenz.assistenzGrenzeEingehalten ⟨2026, 12, 28⟩ 1 = some false := by decide

/-- Vorarlberg § 14 Abs 1 Satz 3: Der unter 16 ausgestellte Ausweis gilt bis zum Ende des Jahres, in dem man 16 wird. -/
theorem jugendausweis_vorarlberg :
    VbgFischG.satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2028, 12, 31⟩ = ja ∧
      VbgFischG.satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = nein :=
  ⟨VbgFischG.ausweis_unter_sechzehn_laeuft_zum_jahresende.1, VbgFischG.ausweis_unter_sechzehn_laeuft_zum_jahresende.2.1⟩

/-- Vorarlberg § 23: Fischende dürfen zu Fuß betreten, nicht befahren; eingefriedet erst nach Verständigung. -/
theorem betreten_vorarlberg :
    VbgFischG.Erlaubnis.inanspruchnahme ⟨2026, 12, 28⟩ .fischfangberechtigte .betreten VbgFischG.Erlaubnis.musterLage = some ja ∧
      VbgFischG.Erlaubnis.inanspruchnahme ⟨2026, 12, 28⟩ .fischfangberechtigte .befahren VbgFischG.Erlaubnis.musterLage = none ∧
      VbgFischG.Erlaubnis.inanspruchnahme ⟨2026, 12, 28⟩ .fischfangberechtigte .betreten
        { VbgFischG.Erlaubnis.musterLage with eingefriedet := true } = some nein ∧
      VbgFischG.Erlaubnis.inanspruchnahme ⟨2026, 12, 28⟩ .fischfangberechtigte .betreten
        { VbgFischG.Erlaubnis.musterLage with sonstNichtZumutbar := nein } = some nein := by decide

/-- Wien § 39: Lizenznehmer dürfen zum Fischen betreten, nicht befahren; eingefriedet erst nach Anmeldung. -/
theorem betreten_wien :
    WrFischG.Nachbarn.zugangsrecht ⟨2026, 12, 28⟩ WrFischG.Nachbarn.muster = some ja ∧
      WrFischG.Nachbarn.zugangsrecht ⟨2026, 12, 28⟩ { WrFischG.Nachbarn.muster with befahren := true, geeigneterWeg := true }
        = some nein ∧
      WrFischG.Nachbarn.zugangsrecht ⟨2026, 12, 28⟩ { WrFischG.Nachbarn.muster with eingefriedet := true } = some nein ∧
      WrFischG.Nachbarn.zugangsrecht ⟨2026, 12, 28⟩
        { WrFischG.Nachbarn.muster with eingefriedet := true, angemeldet := true } = some ja := by decide

/-- Höchstbetrag in Euro: (Fischen ohne nötige Karte oder Erlaubnis, Papiere nicht dabei oder nicht vorgezeigt); `none`:
    hier nicht erfasst. Wien: ohne erschwerende Umstände (siehe `fischStrafe_wien_erschwerend`). -/
def fischStrafe : Bundesland → Option (Nat × Option Nat)
  | .burgenland => none
  | .kaernten => some (KtnFischG.Uebertretung.ohneKarte.hoechststrafeCent / 100,
      some (KtnFischG.Uebertretung.nichtMitfuehren.hoechststrafeCent / 100))
  | .niederoesterreich => some (NOeFischG.Fischereirecht.hoechststrafe / 100,
      some (NOeFischG.Fischereirecht.hoechst .dokumenteNichtMitgefuehrt / 100))
  | .oberoesterreich => some (OoeFischG.Schonzeit.hoechst .ohneLegitimation / 100,
      some (OoeFischG.Schonzeit.hoechst .legitimationNichtMitgefuehrt / 100))
  | .salzburg => (SbgFischG.hoechststrafeSbgCent ⟨2026, 12, 28⟩).map fun c => (c / 100, some (c / 100))
  | .steiermark => some (StmkFischG.Fischerkarte.hoechststrafeCent / 100, none)
  | .tirol => some (TirFischG.Uebertretung.ohneKarte.hoechststrafeCent / 100,
      some (TirFischG.Uebertretung.vorweisen.hoechststrafeCent / 100))
  | .vorarlberg => (VbgFischG.Aufsicht.hoechststrafe ⟨2026, 12, 28⟩ false .c).map
      fun c => (c, VbgFischG.Aufsicht.hoechststrafe ⟨2026, 12, 28⟩ false .l)
  | .wien => (WrFischG.Aufsicht.hoechststrafe ⟨2026, 12, 28⟩ WrFischG.Aufsicht.musterTat).map fun c => (c, some c)

/-- Die Werte der Strafentabelle; der Test der Seite liest sie hier. -/
theorem fischStrafe_werte (land : Bundesland) :
    fischStrafe land = (match land with
      | .burgenland => none | .kaernten => some (4000, some 2000) | .niederoesterreich => some (7000, some 7000)
      | .oberoesterreich => some (10000, some 2200) | .salzburg => some (5000, some 5000) | .steiermark => some (2200, none)
      | .tirol => some (5000, some 2000) | .vorarlberg => some (5000, some 1000) | .wien => some (1400, some 1400)) := by
  cases land <;> decide +kernel

theorem fischStrafe_wien_erschwerend :
    WrFischG.Aufsicht.hoechststrafe ⟨2026, 12, 28⟩ { WrFischG.Aufsicht.musterTat with erschwerend := true } = some 2100 := by
  decide +kernel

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

/-- Was eine Jagdgastkarte zusätzlich verlangt, soweit die Seite es nennt. -/
structure GastBedingung where
  /-- Eine Jagdkarte oder Berechtigung von anderswo ist nötig. -/
  andereKarte : Bool
  /-- Der Gast braucht (zumindest auf einem Weg) eine eigene Haftpflichtversicherung. -/
  versicherung : Bool
  /-- Der Weg über eine ausländische Karte verlangt einen Wohnsitz im Ausland. -/
  auslandswohnsitz : Bool
  /-- Zumindest in manchen Fällen nur in Begleitung. -/
  begleitung : Bool
  /-- Erst ab 18 Jahren. -/
  ab18 : Bool
  deriving DecidableEq

/-- Die Bedingungen je Land (Belege in den Sätzen `gast_*`). -/
def jagdGastBedingung : Bundesland → GastBedingung
  | .burgenland => ⟨true, true, true, false, false⟩
  | .kaernten => ⟨true, true, true, false, false⟩
  | .niederoesterreich => ⟨true, true, true, false, false⟩
  | .oberoesterreich => ⟨true, true, false, true, false⟩
  | .salzburg => ⟨true, true, false, true, true⟩
  | .steiermark => ⟨true, true, false, false, false⟩
  | .tirol => ⟨true, false, false, false, true⟩
  | .vorarlberg => ⟨false, true, false, true, false⟩
  | .wien => ⟨true, true, true, false, false⟩

theorem gast_ktn_ohne_weg : KtnJG.Jagdkarte.gastberechtigt ⟨false, false, false⟩ = none := by decide

theorem gast_noe_inland_nur_bundesland :
    NOeJagdG.Jagdkarte.gastkarteZulaessig { staat := .euEwrCh, wohnsitzNurAusland := false, jagdkarteEuEwrCh := true } = false ∧
      NOeJagdG.Jagdkarte.gastkarteZulaessig
        { staat := .anderer, wohnsitzNurAusland := true, nachweisWohnsitzstaat := true, versicherung := false } = false := by
  decide

theorem gast_ooe_begleitung :
    OoeJagdG.Jagdkarte.begleitungErforderlich .andererStaat false = true ∧
      OoeJagdG.Jagdkarte.begleitungErforderlich .anderesBundesland false = false := by decide

theorem gast_salzburg_erst_achtzehn :
    SbgJagdG.Jagdkarte.gastkarte (SbgJagdG.Jagdkarte.gastBeispiel 17 false) nein = nein := by decide

theorem gast_steiermark_andere_karte (g : StmkJagdG.Jagdkarte.Geltung) (n : Nat) :
    StmkJagdG.Jagdkarte.gastGilt false g n = false := by simp [StmkJagdG.Jagdkarte.gastGilt]

theorem gast_tirol_jagd :
    TirJagdG.Jagdkarte.gastkarte { lebensjahre := 17, jagdkarteAnderesLand := true, auslaendischeBerechtigung := false } = false ∧
      TirJagdG.Jagdkarte.gastkarte { lebensjahre := 30, jagdkarteAnderesLand := false, auslaendischeBerechtigung := false } = false := by
  decide

theorem gast_wien_jagd : WrJagdG.Jagdkarte.gastberechtigt ⟨false, false⟩ = none := by decide

theorem gast_burgenland_versicherung (b : BgldJagdG.Jagdkarte.Bewerber) (h : b.haftpflichtNachgewiesen = false) :
    BgldJagdG.Jagdkarte.gastkarteFestgestellt b = false := by
  simp [BgldJagdG.Jagdkarte.gastkarteFestgestellt, h]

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

/-- Ab wann ein Antrag auf Ruhen wirkt; `none`: das Gesetz sagt dazu nichts. -/
def antragWirktAb : Bundesland → Option Wirkungsbeginn
  | .burgenland => some BgldJagdG.Grund.antragWirktAb
  | .niederoesterreich => some NOeJagdG.Grund.antragWirktAb
  | _ => none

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

/-- Ruht die Jagd in der nächsten Umgebung bewohnter Häuser ohne Zaun? -/
theorem nahe_haus_ruht (land : Bundesland) :
    ruhenIn land { leer with naheGebaeude := true } = (match land with
      | .kaernten | .salzburg => .vonSelbst
      | _ => .keines) := by
  cases land <;> decide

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

/-- Die Werte der Fischereitabelle, ausgeschrieben; der Test der Seite liest sie hier. -/
theorem fisch_werte (land : Bundesland) :
    fischKarteAb land = (match land with
      | .burgenland => some 14 | .kaernten => some 10 | .niederoesterreich => none | .oberoesterreich => some 12
      | .salzburg => some 12 | .steiermark => some 14 | .tirol => some 14 | .vorarlberg => none | .wien => some 14) ∧
    kindOhneKarte land = (match land with
      | .burgenland => some (0, 150) | .kaernten => some (7, 10) | .niederoesterreich => none | .oberoesterreich => some (0, 12)
      | .salzburg => some (0, 15) | .steiermark => some (0, 14) | .tirol => some (0, 14) | .vorarlberg => none
      | .wien => some (6, 14)) ∧
    fischGastTage land = (match land with
      | .burgenland => [] | .kaernten => [7, 28] | .niederoesterreich => [30] | .oberoesterreich => [21]
      | .salzburg => [1, 7, 14] | .steiermark => [28] | .tirol => [14] | .vorarlberg => [] | .wien => [30]) ∧
    fischGastMonate land = (match land with
      | .burgenland => some 2 | .kaernten => none | .niederoesterreich => none | .oberoesterreich => none | .salzburg => none
      | .steiermark => none | .tirol => none | .vorarlberg => none | .wien => none) := by
  cases land <;> decide +kernel

/-- Die Werte der Jagdtabelle. -/
theorem jagd_werte (land : Bundesland) :
    jagdAlter land = (match land with
      | .burgenland => 16 | .kaernten => 16 | .niederoesterreich => 16 | .oberoesterreich => 16 | .salzburg => 16
      | .steiermark => 16 | .tirol => 18 | .vorarlberg => 18 | .wien => 16) ∧
    jagdGastTage land = (match land with
      | .burgenland => [1] | .kaernten => [3, 14] | .niederoesterreich => [3, 14] | .oberoesterreich => [28]
      | .salzburg => [1, 14] | .steiermark => [3, 28] | .tirol => [14] | .vorarlberg => [7] | .wien => [14]) ∧
    jagdGastMonate land = (match land with
      | .burgenland => some 1 | .kaernten => none | .niederoesterreich => none | .oberoesterreich => none | .salzburg => none
      | .steiermark => none | .tirol => none | .vorarlberg => none | .wien => none) := by
  cases land <;> decide +kernel

theorem jagdalter_salzburg (b : SbgJagdG.Jagdkarte.Bewerber) (h : b.lebensjahre < 16) :
    SbgJagdG.Jagdkarte.voraussetzungen42 b = nein := SbgJagdG.Jagdkarte.unter_sechzehn_nein b h

/-- Die Werte der Eigenjagd. -/
theorem eigenjagd_werte (land : Bundesland) :
    eigenjagdHa land = (match land with
      | .burgenland => 300 | .kaernten => 115 | .niederoesterreich => 115 | .oberoesterreich => 115 | .salzburg => 115
      | .steiermark => 115 | .tirol => 300 | .vorarlberg => 115 | .wien => 115) := by
  cases land <;> decide +kernel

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

/-- Eine zweite Frist, nach der der Anspruch sonst verloren ist, wenn keine Einigung gelingt; `none`: das Gesetz nennt keine
    (oder keine in dieser Form). -/
def zweiteFrist : Bundesland → Option Frist
  | .burgenland => some (.tage 14)
  | .kaernten => none
  | .niederoesterreich => some (.tage NOeJagdG.Grund.anmeldungBehoerdeTage)
  | .oberoesterreich => none
  | .salzburg => some (.tage 7)
  | .steiermark => some (.tage 14)
  | .tirol => none
  | .vorarlberg => some (.monate 4)
  | .wien => none

theorem fristen_werte (land : Bundesland) :
    meldefrist land = (match land with
      | .burgenland => some (.tage 14, .tage 28) | .kaernten => some (.tage 14, .monate 6)
      | .niederoesterreich => some (.tage 14, .tage 28) | .oberoesterreich => some (.tage 21, .tage 21)
      | .salzburg => some (.tage 7, .monate 6) | .steiermark => some (.tage 14, .tage 14) | .tirol => none
      | .vorarlberg => some (.monate 3, .monate 3) | .wien => none) ∧
    zweiteFrist land = (match land with
      | .burgenland => some (.tage 14) | .kaernten => none | .niederoesterreich => some (.tage 14) | .oberoesterreich => none
      | .salzburg => some (.tage 7) | .steiermark => some (.tage 14) | .tirol => none | .vorarlberg => some (.monate 4)
      | .wien => none) := by
  cases land <;> decide +kernel

theorem wildschaden_burgenland :
    BgldJagdG.Wildschaden.schlichterRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧
      BgldJagdG.Wildschaden.schlichterRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein := by decide +kernel

theorem wildschaden_steiermark :
    StmkJagdG.Wildschaden.schiedsrichterRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧
      StmkJagdG.Wildschaden.schiedsrichterRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein := by decide +kernel

theorem wildschaden_salzburg_kommission :
    SbgJagdG.Wildschaden.kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ true false nein = some ja ∧
      SbgJagdG.Wildschaden.kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ true false nein = some nein := by decide +kernel

theorem wildschaden_vorarlberg_schlichtung :
    VbgJagdG.Wildschaden.antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 10, 1⟩ = some ja ∧
      VbgJagdG.Wildschaden.antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 10, 2⟩ = some nein := by decide +kernel

theorem wildschaden_vorarlberg :
    VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = some ja ∧
      VbgJagdG.Wildschaden.meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ true = some nein := by decide +kernel

/-- Die Tafel der Gastkarten ausgeschrieben (ausgewiesen: wiederholt `jagdGastBedingung`; was davon ein Modul belegt, sagen die Sätze
    `gast_*`). -/
theorem gast_bedingung_werte (land : Bundesland) :
    jagdGastBedingung land = (match land with
      | .burgenland | .kaernten | .niederoesterreich | .wien => ⟨true, true, true, false, false⟩
      | .oberoesterreich => ⟨true, true, false, true, false⟩
      | .salzburg => ⟨true, true, false, true, true⟩
      | .steiermark => ⟨true, true, false, false, false⟩
      | .tirol => ⟨true, false, false, false, true⟩
      | .vorarlberg => ⟨false, true, false, true, false⟩) := by
  cases land <;> rfl

/-- Einen Wirkungsbeginn nennen nur Burgenland und Niederösterreich. -/
theorem antrag_wirkt (land : Bundesland) :
    antragWirktAb land = (match land with
      | .burgenland => some .folgendesJagdjahr
      | .niederoesterreich => some .naechsteJagdperiode
      | _ => none) := by
  cases land <;> rfl

/-- Die drei Beispielgrundstücke sind eingefriedet, nur die Weide bloß mit Weidezaun. -/
theorem beispielgrundstuecke :
    hausMitGarten.eingefriedet = true ∧ dichtUmzaeunteWiese.eingefriedet = true ∧ weide.eingefriedet = true ∧
      weide.nurWeidezaun = true ∧ hausMitGarten.nurWeidezaun = false ∧ dichtUmzaeunteWiese.nurWeidezaun = false := by
  decide

end AustrianLawLean.JagdFischerei.Uebersicht
