import AustrianLawLean.BgldLSG.Draussen
import AustrianLawLean.BgldNG.Draussen
import AustrianLawLean.ForstG.Betreten
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.KtnLSiG.Draussen
import AustrianLawLean.KtnNSG.Draussen
import AustrianLawLean.NOeNSchG.Draussen
import AustrianLawLean.NOePolStG.Draussen
import AustrianLawLean.OoeNSchG.Baeume
import AustrianLawLean.OoePolStG.Tatbestaende
import AustrianLawLean.OoeTourismusG.Campieren
import AustrianLawLean.SbgCampG.Ausserhalb
import AustrianLawLean.SbgLSG.Draussen
import AustrianLawLean.SbgNSchG.Baeume
import AustrianLawLean.StLSG.Tatbestaende
import AustrianLawLean.StLSG.Zelten
import AustrianLawLean.StmkBaumSchG.Schutz
import AustrianLawLean.TirCampG.Ausserhalb
import AustrianLawLean.TirLPG.Draussen
import AustrianLawLean.TirNSchG.Baeume
import AustrianLawLean.VbgCampG.Ausserhalb
import AustrianLawLean.VbgLSG.Draussen
import AustrianLawLean.VbgNatSchG.Baeume
import AustrianLawLean.WLSG.Tatbestaende
import AustrianLawLean.WrBaumSchG.Draussen
import AustrianLawLean.WrKampierV.Verbot
import AustrianLawLean.WrNSchG.Campieren

/-!
# Draußen: Zelten, Bäume, Lärm, Betteln — die neun Länder im Überblick

Die Werte der Seiten `zelten.md`, `baeume-faellen.md`, `laerm.md` und `betteln.md`, je Zeile aus den Funktionen der Landesmodule gerechnet. Die
Bundesregel zum Wald steht in `ForstG.Betreten`. Stichtag 26. Dezember 2026.

## Befunde

* **Befund:** In allen neun Ländern ist ungebührlicherweise erregter störender Lärm verboten, und nur dann, wenn beides zutrifft;
  die Ausnahmen der Länder sind nicht angewandt (`laerm_alle`).
* **Befund:** Stilles Betteln ohne eines der Merkmale verbietet keines der neun Landesgesetze; Verordnungen der Gemeinden bleiben
  möglich (`stilles_betteln_alle`).
* **Befund:** Fünf Länder verbieten das Wohnmobil in der freien Landschaft schon im Gesetz, vier erst durch die Gemeinde; beim
  Zelt sind es vier gegen fünf (`zelt_tabelle`, `wohnmobil_tabelle`).

## Rechtsprechung

Zum Betteln, soweit die Seite sie nennt. Die Entscheidungen sind im RIS gelesen:
* VfGH 30. 6. 2012, G155/10 (Salzburg) und G64/11 (Steiermark): Ausnahmslose Verbote, die auch stilles Betteln erfassten,
  wurden aufgehoben.
* VfGH G134/10 (Wien) und LVwG Tirol 28. 9. 2015, LVwG-2015/26/1030-7: Gewerbsmäßiges Betteln darf und kann auch still
  bestraft werden; gewerbsmäßig handelt, wer sich durch wiederholtes Betteln eine laufende Einnahme verschaffen will.
* Ortsverordnungen gegen stilles Betteln ohne nachgewiesenen Missstand: gesetzwidrig in Salzburg (V27/2017), Bludenz
  (V58/2017) und Bregenz (V23/2016); in Feldkirch (V19/2018) und Dornbirn (E552/2016) hielten sie.

Zu Kampieren, Lärm und Baumschutz brachte die Suche (VwGH ‚Kampieren Wohnmobil‘, VwGH ‚störenden Lärm
ungebührlicherweise Rasenmähen‘, VfGH ‚Baumschutzverordnung‘) keine einschlägigen Entscheidungstexte.

## Nicht modelliert

* Ausnahmen der einzelnen Verbote, Schutzgebiete, Verordnungen der Gemeinden im Einzelnen, Strafen.
* Waldränder, Uferflächen und Parks als eigene Orte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zelten, Bäume, Lärm, Betteln in allen neun Ländern (Übersichtsseiten) | `zelt_tabelle`, `stilles_betteln_alle`, `laerm_alle`

set_option autoImplicit false

namespace AustrianLawLean.Draussen.Uebersicht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
  AustrianLawLean.Draussen

/-- Die neun Länder in alphabetischer Reihenfolge. -/
def laender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Der Tag, zu dem die Seiten rechnen. -/
def stichtag : Datum := ⟨2026, 12, 26⟩

/-! ## 1. Zelten und Schlafen im Wohnmobil -/

/-- Ein privater Grund in der freien Landschaft ohne Gartenlage und ohne Erlaubnis der Gemeinde, im Rahmen des Tourismus, für
eine kleine Gruppe. -/
def freierGrund (zustimmung : Bool) (verbot : Wertung) : Ort :=
  { frei := true, hausgarten := false, zustimmung := zustimmung, gemeindeVerbot := verbot, gemeindeErlaubt := .nein,
    tourismus := true, oeffentlich := false, grosslager := .nein }

/-- Die Antwort des Landes für die Unterkunft an diesem Ort. In Wien gelten das Naturschutzgesetz (Grünland) und daneben die
Kampierverordnung (öffentliche Orte). -/
def campieren (land : Bundesland) (u : Unterkunft) (o : Ort) : Wertung :=
  match land with
  | .burgenland => BgldNG.Draussen.verboten stichtag false u o
  | .kaernten => KtnNSG.Draussen.verboten u o
  | .niederoesterreich => oder (NOeNSchG.Draussen.wohnwagenVerboten u o) (NOePolStG.Draussen.campierVerbot o)
  | .oberoesterreich => OoeTourismusG.Campieren.verboten u o
  | .salzburg => SbgCampG.Ausserhalb.verboten u o
  | .steiermark => StLSG.Zelten.verboten u o
  | .tirol => TirCampG.Ausserhalb.verboten u o
  | .vorarlberg => VbgCampG.Ausserhalb.verboten u o
  | .wien =>
    oder (WrNSchG.Campieren.verboten u o)
      ((WrKampierV.Verbot.verboten stichtag o.oeffentlich false
        (match u with | .zelt => .zelt | .wohnmobil => .fahrzeugZumWohnen)).getD .offen)

/-- Wie verbietet das Land? -/
inductive Lage where
  /-- Schon das Gesetz verbietet es (auch mit Zustimmung). -/
  | gesetzVerboten
  /-- Erst die Gemeinde (Verordnung oder Bürgermeister). -/
  | gemeinde
  deriving DecidableEq, Repr

/-- Die Lage aus der Funktion: verboten schon ohne Verbot der Gemeinde, sonst erst mit ihm. -/
def lage (land : Bundesland) (u : Unterkunft) : Lage :=
  if campieren land u (freierGrund false .nein) = .ja then .gesetzVerboten else .gemeinde

/-- **Satz:** Zelt. -/
theorem zelt_tabelle :
    laender.map (fun l => lage l .zelt) =
      [.gesetzVerboten, .gesetzVerboten, .gemeinde, .gemeinde, .gemeinde, .gemeinde, .gesetzVerboten, .gemeinde,
        .gesetzVerboten] := by
  decide

/-- **Satz:** Wohnmobil und Wohnwagen. -/
theorem wohnmobil_tabelle :
    laender.map (fun l => lage l .wohnmobil) =
      [.gesetzVerboten, .gesetzVerboten, .gesetzVerboten, .gemeinde, .gemeinde, .gemeinde, .gesetzVerboten, .gemeinde,
        .gesetzVerboten] := by
  decide

/-- **Satz:** Wo die Gemeinde zuständig ist, verbietet ihre Verordnung oder Untersagung tatsächlich (ohne Zustimmung). -/
theorem gemeinde_wirkt :
    laender.map (fun l => campieren l .zelt (freierGrund false .ja)) =
      [.ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja] := by
  decide

/-- **Satz:** Was die Zustimmung (in Oberösterreich: Duldung ohne Gewinnabsicht) beim Zelt ändert, wenn die Gemeinde verboten
hat: in Niederösterreich (kleine Gruppe) und Oberösterreich hebt sie das Verbot auf, in der Steiermark steht es in der
Verordnung, sonst bleibt es. -/
theorem zustimmung_tabelle :
    laender.map (fun l => campieren l .zelt (freierGrund true .ja)) =
      [.ja, .ja, .nein, .nein, .ja, .offen, .ja, .ja, .ja] := by
  decide

/-- **Satz:** In Niederösterreich bleibt das Wohnmobil im Grünland auch mit Zustimmung verboten; beim großen Lager gilt die
Verordnung auch für das Zelt. -/
theorem noe_wohnmobil_und_grosslager :
    campieren .niederoesterreich .wohnmobil (freierGrund true .ja) = .ja ∧
    campieren .niederoesterreich .zelt { freierGrund true .ja with grosslager := .ja } = .ja := by
  decide

/-- **Satz:** Im Haus- oder Obstgarten beim Wohnhaus: in Wien und Kärnten nicht verboten. -/
theorem garten_wien_kaernten (u : Unterkunft) :
    campieren .wien u { freierGrund false .nein with hausgarten := true } = .nein ∧
    campieren .kaernten u { freierGrund false .nein with hausgarten := true } = .nein := by
  cases u <;> exact ⟨by decide, by decide⟩

/-- **Satz:** In Wien verbietet die Kampierverordnung Zelt und Wohnmobil auch im Bauland, wenn der Ort öffentlich ist; auf
privatem Grund im Bauland gilt keines der beiden Verbote. -/
theorem wien_oeffentlich (u : Unterkunft) :
    campieren .wien u { freierGrund false .nein with frei := false, oeffentlich := true } = .ja ∧
    campieren .wien u { freierGrund false .nein with frei := false } = .nein := by
  cases u <;> exact ⟨by decide, by decide⟩

/-- **Satz:** Der Wald (Bund): Zelten nur mit Zustimmung (§ 33 Abs 3 ForstG). -/
theorem wald_zelten_nur_mit_zustimmung :
    ForstG.Betreten.beurteile .zelten ⟨false, false, none, false⟩ false = .nurMitZustimmung ∧
    ForstG.Betreten.beurteile .zelten ⟨false, false, none, false⟩ true = .erlaubt := by
  decide

/-- Nennt das Gesetz das Schlafen im Auto? -/
def autoSchlafen : Bundesland → AutoRegel
  | .burgenland => BgldNG.Draussen.autoSchlafen
  | .kaernten => KtnNSG.Draussen.autoSchlafen
  | .niederoesterreich => NOePolStG.Draussen.autoSchlafen
  | .oberoesterreich => OoeTourismusG.Campieren.autoSchlafen
  | .salzburg => SbgCampG.Ausserhalb.autoSchlafen
  | .steiermark => StLSG.Zelten.autoSchlafen
  | .tirol => TirCampG.Ausserhalb.autoSchlafen
  | .vorarlberg => VbgCampG.Ausserhalb.autoSchlafen
  | .wien => WrKampierV.Verbot.autoSchlafen

/-- **Satz:** Schlafen im Auto. -/
theorem auto_tabelle :
    laender.map autoSchlafen =
      [.nichtGenannt, .nichtGenannt, .nichtGenannt, .erfasst, .nichtGenannt, .nichtGenannt, .erfasst, .nichtGenannt,
        .verbotenOeffentlich] := by
  decide

/-! ## 2. Bäume -/

/-- Wer den Baum schützen kann. -/
def baumSchuetzer : Bundesland → List Schuetzer
  | .burgenland => BgldNG.Draussen.baumSchuetzer
  | .kaernten => KtnNSG.Draussen.baumSchuetzer
  | .niederoesterreich => NOeNSchG.Draussen.baumSchuetzer
  | .oberoesterreich => OoeNSchG.Baeume.baumSchuetzer
  | .salzburg => SbgNSchG.Baeume.baumSchuetzer
  | .steiermark => StmkBaumSchG.Schutz.baumSchuetzer
  | .tirol => TirNSchG.Baeume.baumSchuetzer
  | .vorarlberg => VbgNatSchG.Baeume.baumSchuetzer
  | .wien => WrBaumSchG.Draussen.baumSchuetzer

/-- **Satz:** Wer schützt, je Land. -/
theorem baum_tabelle :
    laender.map baumSchuetzer =
      [[.behoerdeNaturdenkmal], [.behoerdeNaturdenkmal, .gemeindeBescheid], [.gemeinderatVerordnung, .behoerdeNaturdenkmal],
        [.behoerdeNaturdenkmal], [.stadtSalzburg, .behoerdeNaturdenkmal], [.gemeindeVerordnung, .behoerdeNaturdenkmal],
        [.behoerdeNaturdenkmal], [.behoerdeNaturdenkmal, .gemeindeVerordnung], [.gesetz]] := by
  decide

/-- Was beim Ersatz gilt. -/
def ersatzRegel : Bundesland → Ersatzregel
  | .burgenland => BgldNG.Draussen.ersatzRegel
  | .kaernten => KtnNSG.Draussen.ersatzRegel
  | .niederoesterreich => NOeNSchG.Draussen.ersatzRegel
  | .oberoesterreich => OoeNSchG.Baeume.ersatzRegel
  | .salzburg => SbgNSchG.Baeume.ersatzRegel
  | .steiermark => StmkBaumSchG.Schutz.ersatzRegel
  | .tirol => TirNSchG.Baeume.ersatzRegel
  | .vorarlberg => VbgNatSchG.Baeume.ersatzRegel
  | .wien => WrBaumSchG.Draussen.ersatzRegel

/-- **Satz:** Der Ersatz, je Land. -/
theorem ersatz_tabelle :
    laender.map ersatzRegel =
      [.nichtGenannt, .nichtGenannt, .verordnungLegtFest, .nichtGenannt, .verordnungKannPflanzungOderAbgabe,
        .bescheidPflanzungOderZahlung, .nichtGenannt, .nichtGenannt, .gesetzStaffel] := by
  decide

/-- **Satz:** Wien: ab 40 cm Stammumfang geschützt (kein Obstbaum, kein Ausnahmegrund), 39 cm nicht; die Ersatzzahl beim
Regelfall (Z 4) steigt je angefangene 15 cm. -/
theorem wien_ab_40 :
    WrBaumSchG.Schutz.geschuetzt 40 .andere WrBaumSchG.Schutz.Ausnahmen.keine = .ja ∧
    WrBaumSchG.Schutz.geschuetzt 39 .andere WrBaumSchG.Schutz.Ausnahmen.keine = .nein ∧
    WrBaumSchG.Bewilligung.ersatz .z4 40 = .genau 3 ∧ WrBaumSchG.Bewilligung.ersatz .z2 40 = .keine ∧
    WrBaumSchG.Bewilligung.ersatz .z3 40 = .genau 1 := by
  decide

/-! ## 3. Lärm -/

/-- Die Lärmregel des Landes: `stoerend` und `ungebuehrlich` getrennt. In Oberösterreich ist ‚ungebührlich‘ der Verstoß gegen das
verlangte Zusammenleben mit Mangel an Rücksicht. Die Ausnahmen (Wien Kunst, Vorarlberg und Burgenland andere Verwaltungsgebiete)
sind nicht angewandt. -/
def laerm (land : Bundesland) (stoerend ungebuehrlich : Wertung) : Wertung :=
  match land with
  | .burgenland => BgldLSG.Draussen.laerm stoerend ungebuehrlich false
  | .kaernten => KtnLSiG.Draussen.laerm stoerend ungebuehrlich
  | .niederoesterreich => NOePolStG.Draussen.laerm stoerend ungebuehrlich
  | .oberoesterreich => (OoePolStG.Tatbestaende.laerm stichtag stoerend ungebuehrlich ungebuehrlich).getD .offen
  | .salzburg => SbgLSG.Draussen.laerm stoerend ungebuehrlich
  | .steiermark => (StLSG.Tatbestaende.laerm stichtag stoerend ungebuehrlich).getD .offen
  | .tirol => TirLPG.Draussen.laerm stoerend ungebuehrlich
  | .vorarlberg => VbgLSG.Draussen.laerm stoerend ungebuehrlich false
  | .wien => (WLSG.Tatbestaende.laermerregung stichtag stoerend ungebuehrlich false .nein).getD .offen

/-- **Befund:** In allen neun Ländern: verboten, wenn störend und ungebührlich, nicht verboten, wenn eines fehlt. -/
theorem laerm_alle :
    laender.all (fun l => laerm l .ja .ja == .ja && laerm l .nein .ja == .nein && laerm l .ja .nein == .nein) = true := by
  decide

/-- **Satz:** Ausnahmen: Kunst bei überwiegendem Interesse (Wien, VfGH zur Kunstfreiheit), anderes Verwaltungsgebiet
(Vorarlberg), Tätigkeit aufgrund anderer Gesetze (Burgenland). -/
theorem laerm_ausnahmen :
    (WLSG.Tatbestaende.laermerregung stichtag .ja .ja true .ja) = some .nein ∧
    VbgLSG.Draussen.laerm .ja .ja true = .nein ∧ BgldLSG.Draussen.laerm .ja .ja true = .nein := by
  decide

/-- Sieht das Landesgesetz eine eigene Lärmverordnung der Gemeinde vor? -/
def gemeindeLaermVerordnung : Bundesland → Bool
  | .burgenland => BgldLSG.Draussen.gemeindeDarfLaermBeschraenken
  | .kaernten => KtnLSiG.Draussen.gemeindeDarfLaermBeschraenken
  | .niederoesterreich => NOePolStG.Draussen.gemeindeDarfLaermBeschraenken
  | .oberoesterreich => OoePolStG.Tatbestaende.gemeindeDarfLaermBeschraenken
  | .salzburg => SbgLSG.Draussen.gemeindeDarfLaermBeschraenken
  | .steiermark => StLSG.Tatbestaende.gemeindeDarfLaermBeschraenken
  | .tirol => TirLPG.Draussen.gemeindeDarfLaermBeschraenken
  | .vorarlberg => VbgLSG.Draussen.gemeindeDarfLaermBeschraenken
  | .wien => WLSG.Tatbestaende.gemeindeDarfLaermBeschraenken

/-- **Satz:** Lärmverordnung der Gemeinde im Landesgesetz. -/
theorem laerm_gemeinde_tabelle :
    laender.map gemeindeLaermVerordnung = [true, true, false, true, false, false, true, true, false] := by
  decide

/-! ## 4. Betteln -/

/-- Das Verbot des Landes für einen Fall (Stichtag). -/
def bettelVerbot (land : Bundesland) (f : BettelFall) : Wertung :=
  let kind : Option Datum := if f.kind then some ⟨2020, 1, 1⟩ else none
  match land with
  | .burgenland => BgldLSG.Draussen.bettelVerboten f
  | .kaernten => KtnLSiG.Draussen.bettelVerboten f
  | .niederoesterreich => NOePolStG.Draussen.bettelVerboten f
  | .oberoesterreich =>
    (OoePolStG.Tatbestaende.betteleiUebertretung stichtag
      ⟨true, true, ofBool f.aufdringlich, ofBool f.gewerbsmaessig, ofBool f.gruppe, kind, false, f.entgegenVerordnung⟩).getD .offen
  | .salzburg => SbgLSG.Draussen.bettelVerboten f
  | .steiermark =>
    (StLSG.Tatbestaende.bettelei stichtag
      ⟨true, ofBool f.aufdringlich, .nein, ofBool f.gruppe, kind, f.tier, false, ofBool f.tierFuerErtrag, false, false,
        ofBool f.entgegenVerordnung⟩).getD .offen
  | .tirol => TirLPG.Draussen.bettelVerboten f
  | .vorarlberg => VbgLSG.Draussen.bettelVerboten f
  | .wien =>
    (WLSG.Tatbestaende.bettelei stichtag
      ⟨true, true, ofBool f.aufdringlich, ofBool f.gewerbsmaessig, ofBool f.gruppe, kind, false⟩).getD .offen

/-- **Befund:** Stilles Betteln ohne eines der Merkmale verbietet kein Land. -/
theorem stilles_betteln_alle :
    laender.map (fun l => bettelVerbot l BettelFall.grundfall) =
      [.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein] := by
  decide +kernel

/-- Ein Fall mit einem Merkmal. Gewerbsmäßigkeit und Gruppe stehen beim stillen Betteln. -/
inductive Merkmal where
  | aufdringlich | gewerbsmaessig | gruppe | kind | kindAktiv | tier | tierFuerErtrag | hausZuHaus
  deriving DecidableEq, Repr

/-- Der Bettelfall zum Merkmal. -/
def Merkmal.fall : Merkmal → BettelFall
  | .aufdringlich => { BettelFall.grundfall with aufdringlich := true, passiv := false }
  | .gewerbsmaessig => { BettelFall.grundfall with gewerbsmaessig := true }
  | .gruppe => { BettelFall.grundfall with gruppe := true }
  | .kind => { BettelFall.grundfall with kind := true }
  | .kindAktiv => { BettelFall.grundfall with kind := true, kindAktiv := true }
  | .tier => { BettelFall.grundfall with tier := true }
  | .tierFuerErtrag => { BettelFall.grundfall with tier := true, tierFuerErtrag := true }
  | .hausZuHaus => { BettelFall.grundfall with hausZuHaus := true }

/-- Alle Merkmale. -/
def merkmale : List Merkmal :=
  [.aufdringlich, .gewerbsmaessig, .gruppe, .kind, .kindAktiv, .tier, .tierFuerErtrag, .hausZuHaus]

/-- Die Merkmale, die für sich allein verboten sind. -/
def verboten (land : Bundesland) : List Merkmal := merkmale.filter fun m => bettelVerbot land m.fall = .ja

/-- Die Merkmale, bei denen das Ergebnis offen ist. -/
def unklar (land : Bundesland) : List Merkmal := merkmale.filter fun m => bettelVerbot land m.fall = .offen

/-- **Satz:** Was für sich allein verboten ist. -/
theorem betteln_verboten_tabelle :
    laender.map verboten =
      [[.aufdringlich, .gewerbsmaessig, .gruppe, .kind, .kindAktiv, .hausZuHaus], [.aufdringlich, .kind, .kindAktiv],
        [.aufdringlich, .gewerbsmaessig, .gruppe, .kind, .kindAktiv], [.aufdringlich, .kind, .kindAktiv],
        [.aufdringlich, .kind, .kindAktiv, .tier, .tierFuerErtrag],
        [.aufdringlich, .gruppe, .kind, .kindAktiv, .tierFuerErtrag], [.aufdringlich, .gewerbsmaessig, .kindAktiv],
        [.aufdringlich, .gruppe, .kind, .kindAktiv], [.aufdringlich, .gewerbsmaessig, .gruppe, .kind, .kindAktiv]] := by
  decide +kernel

/-- **Befund:** Offen ist nur in Oberösterreich, ob Gewerbsmäßigkeit oder eine Gruppe allein genügen. -/
theorem betteln_offen_tabelle :
    laender.map unklar = [[], [], [], [.gewerbsmaessig, .gruppe], [], [], [], [], []] := by
  decide +kernel

/-- **Satz:** In Kärnten sind Gewerbsmäßigkeit und Gruppe verboten, wenn das Betteln nicht still ist. -/
theorem kaernten_nicht_still :
    bettelVerbot .kaernten { Merkmal.gewerbsmaessig.fall with passiv := false } = .ja ∧
    bettelVerbot .kaernten { Merkmal.gruppe.fall with passiv := false } = .ja := by
  decide

/-- Kann die Gemeinde durch Verordnung auch sonst nicht verbotenes Betteln an bestimmten Orten untersagen? -/
def gemeindeBettelVerordnung : Bundesland → Bool
  | .burgenland => BgldLSG.Draussen.gemeindeDarfBettelnBeschraenken
  | .kaernten => KtnLSiG.Draussen.gemeindeDarfBettelnBeschraenken
  | .niederoesterreich => NOePolStG.Draussen.gemeindeDarfBettelnBeschraenken
  | .oberoesterreich => OoePolStG.Tatbestaende.gemeindeDarfBettelnBeschraenken
  | .salzburg => SbgLSG.Draussen.gemeindeDarfBettelnBeschraenken
  | .steiermark => StLSG.Tatbestaende.gemeindeDarfBettelnBeschraenken
  | .tirol => TirLPG.Draussen.gemeindeDarfBettelnBeschraenken
  | .vorarlberg => VbgLSG.Draussen.gemeindeDarfBettelnBeschraenken
  | .wien => WLSG.Tatbestaende.gemeindeDarfBettelnBeschraenken

/-- **Satz:** Verordnung der Gemeinde zum Betteln. -/
theorem betteln_gemeinde_tabelle :
    laender.map gemeindeBettelVerordnung = [true, false, true, true, true, true, true, true, false] := by
  decide

/-- **Satz:** Vorarlberg: stilles Betteln von Haus zu Haus braucht eine Bewilligung. -/
theorem vorarlberg_haus : VbgLSG.Draussen.bewilligungNoetig Merkmal.hausZuHaus.fall = .ja := by
  decide

end AustrianLawLean.Draussen.Uebersicht
