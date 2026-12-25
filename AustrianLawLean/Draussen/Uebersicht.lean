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
import AustrianLawLean.WrBaumSchG.Schutz
import AustrianLawLean.WrNSchG.Campieren

/-!
# Draußen: Zelten, Bäume, Lärm, Betteln — die neun Länder im Überblick

Die Werte der Seite `draussen.md`, je Zeile aus den Funktionen der Landesmodule gerechnet. Die Bundesregel zum Wald steht in
`ForstG.Betreten`. Zur Lärmverordnung der Gemeinde in Oberösterreich (§ 4 Oö. PolStG, `LOO12001929`).

## Befunde

* `laerm_alle`: In allen neun Ländern ist ungebührlicherweise erregter störender Lärm verboten, und nur dann, wenn beides
  zutrifft (Ausnahmen der Länder nicht beachtet).
* `stilles_betteln_alle`: Stilles Betteln ohne eines der Merkmale verbietet keines der neun Landesgesetze; Verordnungen der
  Gemeinden bleiben möglich.
* `zelt_tabelle` und `wohnmobil_tabelle`: Fünf Länder verbieten das Wohnmobil in der freien Landschaft schon im Gesetz, vier
  erst durch die Gemeinde; beim Zelt sind es vier gegen fünf (Niederösterreich nennt im Naturschutzgesetz nur das Wohnmobil).

## Nicht modelliert

* Ausnahmen der einzelnen Verbote, Schutzgebiete, Verordnungen der Gemeinden im Einzelnen, Strafen.
* Waldränder, Uferflächen, Parks und Verkehrsflächen als eigene Orte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zelten, Bäume, Lärm, Betteln in allen neun Ländern (Übersichtsseite) | `zelt_tabelle`, `stilles_betteln_alle`, `laerm_alle`

set_option autoImplicit false

namespace AustrianLawLean.Draussen.Uebersicht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
  AustrianLawLean.Draussen

/-- Die neun Länder in alphabetischer Reihenfolge. -/
def laender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-! ## 1. Zelten und Schlafen im Wohnmobil -/

/-- Ein Grund in der freien Landschaft ohne Gartenlage, ohne Erlaubnis der Gemeinde, im Rahmen des Tourismus. -/
def freierGrund (zustimmung : Bool) (verbot : Wertung) : Ort :=
  { frei := true, hausgarten := false, zustimmung := zustimmung, gemeindeVerbot := verbot, gemeindeErlaubt := .nein,
    tourismus := true }

/-- Die Antwort des Landes für die Unterkunft an diesem Ort. -/
def campieren (land : Bundesland) (u : Unterkunft) (o : Ort) : Wertung :=
  match land with
  | .burgenland => BgldNG.Draussen.verboten u o
  | .kaernten => KtnNSG.Draussen.verboten u o
  | .niederoesterreich => oder (NOeNSchG.Draussen.wohnwagenVerboten u o) (NOePolStG.Draussen.campierVerbot o)
  | .oberoesterreich => OoeTourismusG.Campieren.verboten u o
  | .salzburg => SbgCampG.Ausserhalb.verboten u o
  | .steiermark => StLSG.Zelten.verboten u o
  | .tirol => TirCampG.Ausserhalb.verboten u o
  | .vorarlberg => VbgCampG.Ausserhalb.verboten u o
  | .wien => WrNSchG.Campieren.verboten u o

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

/-- **Tabelle Zelt.** -/
theorem zelt_tabelle :
    laender.map (fun l => lage l .zelt) =
      [.gesetzVerboten, .gesetzVerboten, .gemeinde, .gemeinde, .gemeinde, .gemeinde, .gesetzVerboten, .gemeinde,
        .gesetzVerboten] := by
  decide

/-- **Tabelle Wohnmobil und Wohnwagen.** -/
theorem wohnmobil_tabelle :
    laender.map (fun l => lage l .wohnmobil) =
      [.gesetzVerboten, .gesetzVerboten, .gesetzVerboten, .gemeinde, .gemeinde, .gemeinde, .gesetzVerboten, .gemeinde,
        .gesetzVerboten] := by
  decide

/-- Wo die Gemeinde zuständig ist, verbietet ihre Verordnung oder Untersagung tatsächlich (ohne Zustimmung). -/
theorem gemeinde_wirkt :
    laender.map (fun l => campieren l .zelt (freierGrund false .ja)) =
      [.ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja] := by
  decide

/-- Was die Zustimmung (in Oberösterreich: Duldung ohne Gewinnabsicht) ändert, wenn die Gemeinde verboten hat: in
Oberösterreich und der Steiermark hebt sie das Verbot auf, in Niederösterreich ist es offen, sonst bleibt es. -/
theorem zustimmung_tabelle :
    laender.map (fun l => campieren l .zelt (freierGrund true .ja)) =
      [.ja, .ja, .offen, .nein, .ja, .nein, .ja, .ja, .ja] := by
  decide

/-- Im Haus- oder Obstgarten beim Wohnhaus: in Wien und Kärnten nicht verboten. -/
theorem garten_wien_kaernten (u : Unterkunft) :
    campieren .wien u { freierGrund false .nein with hausgarten := true } = .nein ∧
    campieren .kaernten u { freierGrund false .nein with hausgarten := true } = .nein := by
  cases u <;> exact ⟨by decide, by decide⟩

/-- Der Wald (Bund): Zelten und Lagern bei Dunkelheit nur mit Zustimmung (§ 33 Abs 3 ForstG). -/
theorem wald_zelten_nur_mit_zustimmung :
    ForstG.Betreten.beurteile .zelten ⟨false, false, none, false⟩ false = .nurMitZustimmung ∧
    ForstG.Betreten.beurteile .zelten ⟨false, false, none, false⟩ true = .erlaubt := by
  decide

/-! ## 2. Bäume -/

/-- Hat das Land ein eigenes Baumschutzgesetz? (Titelsuche im RIS: nur Wien und die Steiermark.) -/
def eigenesGesetz : Bundesland → Bool
  | .wien | .steiermark => true
  | _ => false

/-- Wer den Baum schützt. -/
def baumSchuetzer : Bundesland → Schuetzer
  | .burgenland => BgldNG.Draussen.baumSchuetzer
  | .kaernten => KtnNSG.Draussen.baumSchuetzer
  | .niederoesterreich => NOeNSchG.Draussen.baumSchuetzer
  | .oberoesterreich => OoeNSchG.Baeume.baumSchuetzer
  | .salzburg => SbgNSchG.Baeume.baumSchuetzer
  | .steiermark => StmkBaumSchG.Schutz.baumSchuetzer
  | .tirol => TirNSchG.Baeume.baumSchuetzer
  | .vorarlberg => VbgNatSchG.Baeume.baumSchuetzer
  | .wien => .gesetz

/-- **Tabelle Bäume:** wer schützt, je Land. -/
theorem baum_tabelle :
    laender.map baumSchuetzer =
      [.behoerdeNaturdenkmal, .gemeindeBescheid, .gemeinderatVerordnung, .behoerdeNaturdenkmal, .stadtSalzburg,
        .gemeindeVerordnung, .behoerdeNaturdenkmal, .gemeindeVerordnung, .gesetz] := by
  decide

/-- Wien: ab 40 cm Stammumfang geschützt (kein Obstbaum, kein Ausnahmegrund), 39 cm nicht. -/
theorem wien_ab_40 :
    WrBaumSchG.Schutz.geschuetzt 40 .andere WrBaumSchG.Schutz.Ausnahmen.keine = .ja ∧
    WrBaumSchG.Schutz.geschuetzt 39 .andere WrBaumSchG.Schutz.Ausnahmen.keine = .nein := by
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
  | .oberoesterreich => (OoePolStG.Tatbestaende.laerm ⟨2026, 12, 25⟩ stoerend ungebuehrlich ungebuehrlich).getD .offen
  | .salzburg => SbgLSG.Draussen.laerm stoerend ungebuehrlich
  | .steiermark => (StLSG.Tatbestaende.laerm ⟨2026, 12, 25⟩ stoerend ungebuehrlich).getD .offen
  | .tirol => TirLPG.Draussen.laerm stoerend ungebuehrlich
  | .vorarlberg => VbgLSG.Draussen.laerm stoerend ungebuehrlich false
  | .wien => (WLSG.Tatbestaende.laermerregung ⟨2026, 12, 25⟩ stoerend ungebuehrlich false .nein).getD .offen

/-- **Befund:** In allen neun Ländern: verboten, wenn störend und ungebührlich, nicht verboten, wenn eines fehlt. -/
theorem laerm_alle :
    laender.all (fun l => laerm l .ja .ja == .ja && laerm l .nein .ja == .nein && laerm l .ja .nein == .nein) = true := by
  decide

/-- Ausnahmen: Kunst bei überwiegendem Interesse (Wien), anderes Verwaltungsgebiet (Vorarlberg), Tätigkeit aufgrund anderer
Gesetze (Burgenland). -/
theorem laerm_ausnahmen :
    (WLSG.Tatbestaende.laermerregung ⟨2026, 12, 25⟩ .ja .ja true .ja) = some .nein ∧
    VbgLSG.Draussen.laerm .ja .ja true = .nein ∧ BgldLSG.Draussen.laerm .ja .ja true = .nein := by
  decide

/-- Sieht das Landesgesetz eine eigene Lärmverordnung der Gemeinde vor? -/
def gemeindeLaermVerordnung : Bundesland → Bool
  | .burgenland => BgldLSG.Draussen.gemeindeDarfLaermBeschraenken
  | .kaernten => KtnLSiG.Draussen.gemeindeDarfLaermBeschraenken
  | .tirol => TirLPG.Draussen.gemeindeDarfLaermBeschraenken
  | .vorarlberg => VbgLSG.Draussen.gemeindeDarfLaermBeschraenken
  | .oberoesterreich => true
  | .niederoesterreich | .salzburg | .steiermark | .wien => false

theorem laerm_gemeinde_tabelle :
    laender.map gemeindeLaermVerordnung = [true, true, false, true, false, false, true, true, false] := by
  decide

/-! ## 4. Betteln -/

/-- Das Verbot des Landes für einen Fall (Stand 25. Dezember 2026). -/
def bettelVerbot (land : Bundesland) (f : BettelFall) : Wertung :=
  let kind : Option Datum := if f.kind then some ⟨2020, 1, 1⟩ else none
  match land with
  | .burgenland => BgldLSG.Draussen.bettelVerboten f
  | .kaernten => KtnLSiG.Draussen.bettelVerboten f
  | .niederoesterreich => NOePolStG.Draussen.bettelVerboten f
  | .oberoesterreich =>
    (OoePolStG.Tatbestaende.betteleiUebertretung ⟨2026, 12, 25⟩
      ⟨true, true, ofBool f.aufdringlich, ofBool f.gewerbsmaessig, ofBool f.gruppe, kind, false, f.entgegenVerordnung⟩).getD .offen
  | .salzburg => SbgLSG.Draussen.bettelVerboten f
  | .steiermark =>
    (StLSG.Tatbestaende.bettelei ⟨2026, 12, 25⟩
      ⟨true, ofBool f.aufdringlich, .nein, ofBool f.gruppe, kind, f.tier, false, ofBool f.tier, false, false,
        ofBool f.entgegenVerordnung⟩).getD .offen
  | .tirol => TirLPG.Draussen.bettelVerboten f
  | .vorarlberg => VbgLSG.Draussen.bettelVerboten f
  | .wien =>
    (WLSG.Tatbestaende.bettelei ⟨2026, 12, 25⟩
      ⟨true, true, ofBool f.aufdringlich, ofBool f.gewerbsmaessig, ofBool f.gruppe, kind, false⟩).getD .offen

/-- **Befund:** Stilles Betteln ohne eines der Merkmale verbietet kein Land. -/
theorem stilles_betteln_alle :
    laender.map (fun l => bettelVerbot l BettelFall.still) =
      [.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein] := by
  decide +kernel

/-- Ein Fall mit genau einem Merkmal. -/
inductive Merkmal where
  | aufdringlich | gewerbsmaessig | gruppe | kind | tier | hausZuHaus
  deriving DecidableEq, Repr

def Merkmal.fall : Merkmal → BettelFall
  | .aufdringlich => { BettelFall.still with aufdringlich := true }
  | .gewerbsmaessig => { BettelFall.still with gewerbsmaessig := true }
  | .gruppe => { BettelFall.still with gruppe := true }
  | .kind => { BettelFall.still with kind := true }
  | .tier => { BettelFall.still with tier := true }
  | .hausZuHaus => { BettelFall.still with hausZuHaus := true }

def merkmale : List Merkmal := [.aufdringlich, .gewerbsmaessig, .gruppe, .kind, .tier, .hausZuHaus]

/-- Die Merkmale, die für sich allein verboten sind. -/
def verboten (land : Bundesland) : List Merkmal := merkmale.filter fun m => bettelVerbot land m.fall = .ja

/-- Die Merkmale, bei denen das Ergebnis offen ist. -/
def unklar (land : Bundesland) : List Merkmal := merkmale.filter fun m => bettelVerbot land m.fall = .offen

/-- **Tabelle Betteln: was für sich allein verboten ist.** -/
theorem betteln_verboten_tabelle :
    laender.map verboten =
      [[.aufdringlich, .gewerbsmaessig, .gruppe, .kind, .hausZuHaus], [.aufdringlich, .gewerbsmaessig, .gruppe, .kind],
        [.aufdringlich, .gewerbsmaessig, .gruppe, .kind], [.aufdringlich, .kind], [.aufdringlich, .kind, .tier],
        [.aufdringlich, .gruppe, .kind, .tier], [.aufdringlich, .gewerbsmaessig, .kind], [.aufdringlich, .gruppe, .kind],
        [.aufdringlich, .gewerbsmaessig, .gruppe, .kind]] := by
  decide +kernel

/-- **Offen** ist nur in Oberösterreich, ob Gewerbsmäßigkeit oder eine Gruppe allein genügen. -/
theorem betteln_offen_tabelle :
    laender.map unklar = [[], [], [], [.gewerbsmaessig, .gruppe], [], [], [], [], []] := by
  decide +kernel

/-- Kann die Gemeinde durch Verordnung auch sonst nicht verbotenes Betteln an bestimmten Orten untersagen? -/
def gemeindeBettelVerordnung : Bundesland → Bool
  | .burgenland => BgldLSG.Draussen.gemeindeDarfBettelnBeschraenken
  | .kaernten => KtnLSiG.Draussen.gemeindeDarfBettelnBeschraenken
  | .niederoesterreich => NOePolStG.Draussen.gemeindeDarfBettelnBeschraenken
  | .salzburg => SbgLSG.Draussen.gemeindeDarfBettelnBeschraenken
  | .tirol => TirLPG.Draussen.gemeindeDarfBettelnBeschraenken
  | .vorarlberg => VbgLSG.Draussen.gemeindeDarfBettelnBeschraenken
  | .oberoesterreich | .steiermark => true
  | .wien => false

theorem betteln_gemeinde_tabelle :
    laender.map gemeindeBettelVerordnung = [true, false, true, true, true, true, true, true, false] := by
  decide

/-- Vorarlberg: stilles Betteln von Haus zu Haus braucht eine Bewilligung. -/
theorem vorarlberg_haus : VbgLSG.Draussen.bewilligungNoetig Merkmal.hausZuHaus.fall = .ja := by
  decide

end AustrianLawLean.Draussen.Uebersicht
