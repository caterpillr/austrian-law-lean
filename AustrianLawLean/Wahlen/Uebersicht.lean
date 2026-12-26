import AustrianLawLean.Wahlen.Waehler
import AustrianLawLean.BgldLTWO.Wahlrecht
import AustrianLawLean.KtnLWO.Wahlrecht
import AustrianLawLean.NOeLTWO.Wahlrecht
import AustrianLawLean.OoeLTWO.Wahlrecht
import AustrianLawLean.SbgLTWO.Wahlrecht
import AustrianLawLean.StmkLTWO.Wahlrecht
import AustrianLawLean.TirLTWO.Wahlrecht
import AustrianLawLean.VbgLTWG.Wahlrecht
import AustrianLawLean.WrGWO.Wahlrecht
import AustrianLawLean.BgldGWO.Wahlrecht
import AustrianLawLean.KtnGBWO.Wahlrecht
import AustrianLawLean.NOeGRWO.Wahlrecht
import AustrianLawLean.OoeKWO.Wahlrecht
import AustrianLawLean.SbgGWO.Wahlrecht
import AustrianLawLean.StmkGWO.Wahlrecht
import AustrianLawLean.GrazGWO.Wahlrecht
import AustrianLawLean.TirGWO.Wahlrecht
import AustrianLawLean.VbgGWG.Wahlrecht
import AustrianLawLean.Landesverfassung.Wahlrecht

/-!
# Wählen in Land und Gemeinde: die Tabellen der Übersichtsseite

Die Seite `wahlen-land-gemeinde.html` stellt die neun Länder nebeneinander. Dieses Modul rechnet nichts neu: Jede Zelle ist an die
Funktion des Landesmoduls gebunden. Die Quellen mit Wortlaut und RIS-Nummer stehen in den Landesmodulen (`BgldLTWO`, `KtnLWO`,
`NOeLTWO`, `OoeLTWO`, `SbgLTWO`, `StmkLTWO`, `TirLTWO`, `VbgLTWG`, `WrGWO`; `BgldGWO`, `KtnGBWO`, `NOeGRWO`, `OoeKWO`, `SbgGWO`,
`StmkGWO`, `GrazGWO`, `TirGWO`, `VbgGWG`; die Wahlperiode des Landtages aus `Landesverfassung.Wahlrecht`).

## Lesart

Die Module älteren Stils rechnen mit Geburtstag und Wahltag. Die Tabellen geben ihnen eine Person, die am Wahltag (ein gedachter
10. Oktober 2027) genau `alter` Jahre alt ist und am 1. Jänner Geburtstag hat; der Randfall „Geburtstag am Tag danach“ kommt so
nicht vor. `landtagWaehlt` heißt „kann wählen“: In Salzburg, Tirol und Vorarlberg nennt das Gesetz die Wahlberechtigung aus dem
Ausland ohne Antrag, ins Wählerverzeichnis (nur wer darin steht, wählt) kommt aber nur, wer auf Antrag in der Auslandsevidenz steht
(`eintragungErfuellt`).

## Rechtsprechung

Siehe die eingebundenen Module.

## Befunde

* **Alter in allen neun Ländern 16 und 18 (`landtag_alter`, `gemeinde_alter`).**
* **Aus dem Ausland in vier Ländern beim Landtag, immer nur auf Antrag (`landtag_ausland`, `landtag_ausland_ohne_eintragung`):**
  Niederösterreich, Salzburg, Tirol und Vorarlberg.
* **EU-Bürger im Burgenland nur mit Eintragung in die Wählerevidenz (`bgld_eu_ohne_eintragung`).**
* **Ein weiterer Wohnsitz reicht nur im Burgenland (`zweitwohnsitz_nur_burgenland`).**
* **Bürgermeisterwahl (`buergermeister_direkt`):** direkt in Burgenland, Kärnten, Oberösterreich, Salzburg, Tirol und Vorarlberg;
  durch den Gemeinderat in Niederösterreich, der Steiermark und Wien.

## Rechtsgrundlagen zum Antrag aus dem Ausland

* Salzburg, § 22a Abs 3 LTWO (`LSB40026591`): „auf schriftlichen Antrag“; § 21 Abs 1 (`LSB40026588`): „An der Wahl nehmen nur
  Wahlberechtigte teil, deren Namen im abgeschlossenen Wählerverzeichnis enthalten sind.“
* Tirol, § 17 Abs 2 TLWO (`LTI40055499`): „auf Antrag“. In Salzburg und Tirol muss der Hauptwohnsitz vor dem Wegzug der letzte in
  Österreich gewesen sein.
* Vorarlberg, § 3 Abs 2 und § 4 Abs 1 Wählerkarteigesetz: „auf Antrag (§ 4)“; § 23 Abs 1 LTWG
  (`LVB40044099`): ins Wählerverzeichnis nur, wer am Stichtag in der Wählerkartei steht.

## Nicht modelliert

Alles, was die eingebundenen Module nicht modellieren; insbesondere Ausschlüsse nach Verurteilungen (Eingabe), Stichtage außer
in Kärnten und Oberösterreich und die Berichtigung des Wählerverzeichnisses. Wahlkarten: `Wahlen.Wahlkarte`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wählen in Land und Gemeinde, alle neun Länder (Übersichtsseite) | `landtag_alter`, `gemeinde_eu`, `buergermeister_direkt`

namespace AustrianLawLean.Wahlen.Uebersicht

open AustrianLawLean.Grundlagen (Bundesland Datum)
open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Wahlen

/-- Der gedachte Wahltag der Vergleiche. -/
def wahltag : Datum := ⟨2027, 10, 10⟩

/-- Geburtstag einer Person, die am `wahltag` genau `alter` Jahre alt ist. -/
def geburt (alter : Nat) : Datum := ⟨2027 - alter, 1, 1⟩

def istAT (w : Waehler) : Bool := w.staatsangehoerigkeit == .oesterreich

/-- Eingaben für die Module Kärnten, Salzburg und Tirol (Landtag). -/
def ktnPerson (w : Waehler) : KtnLWO.Person :=
  ⟨geburt w.alter, istAT w, w.hauptwohnsitz, w.ausgeschlossen, []⟩

def sbgPerson (w : Waehler) : SbgLTWO.Person :=
  ⟨geburt w.alter, istAT w, w.hauptwohnsitz, w.jahreImAusland.isSome, w.jahreImAusland.isSome,
    ⟨12 * w.jahreImAusland.getD 0, 0⟩, w.ausgeschlossen, []⟩

def tirPerson (w : Waehler) : TirLTWO.Person :=
  ⟨geburt w.alter, istAT w, w.hauptwohnsitz, w.jahreImAusland.isSome, w.jahreImAusland.isSome,
    ⟨12 * w.jahreImAusland.getD 0, 0⟩, w.ausgeschlossen, []⟩

/-- Wer ohne Hauptwohnsitz aus dem Ausland wählt, muss in die Auslandsevidenz eingetragen sein (Salzburg, Tirol, Vorarlberg). -/
def eintragungErfuellt (w : Waehler) : Bool :=
  w.hauptwohnsitz || w.eingetragen

/-- Landtagswahl: kann wählen (wahlberechtigt und, wo nötig, eingetragen). -/
def landtagWaehlt : Bundesland → Waehler → Bool
  | .burgenland, w => BgldLTWO.Wahlrecht.wahlberechtigt w
  | .kaernten, w => KtnLWO.wahlberechtigt (ktnPerson w) wahltag
  | .niederoesterreich, w => NOeLTWO.Wahlrecht.wahlberechtigt w
  | .oberoesterreich, w => OoeLTWO.Wahlrecht.wahlberechtigt w
  | .salzburg, w => SbgLTWO.wahlberechtigt (sbgPerson w) wahltag && eintragungErfuellt w
  | .steiermark, w => StmkLTWO.Wahlrecht.wahlberechtigt w
  | .tirol, w => TirLTWO.wahlberechtigt (tirPerson w) wahltag && eintragungErfuellt w
  | .vorarlberg, w => VbgLTWG.Wahlrecht.wahlberechtigt w && eintragungErfuellt w
  | .wien, w => WrGWO.Wahlrecht.wahlberechtigtGemeinderat w

/-- Landtagswahl: wählbar. -/
def landtagWaehlbar : Bundesland → Waehler → Bool
  | .burgenland, w => BgldLTWO.Wahlrecht.waehlbar w
  | .kaernten, w => KtnLWO.waehlbar (ktnPerson w) wahltag == .ja
  | .niederoesterreich, w => NOeLTWO.Wahlrecht.waehlbar w
  | .oberoesterreich, w => OoeLTWO.Wahlrecht.waehlbar w
  | .salzburg, w => SbgLTWO.waehlbar (sbgPerson w) wahltag == .ja
  | .steiermark, w => StmkLTWO.Wahlrecht.waehlbar w
  | .tirol, w => TirLTWO.waehlbar (tirPerson w) wahltag == .ja
  | .vorarlberg, w => VbgLTWG.Wahlrecht.waehlbar w
  | .wien, w => WrGWO.Wahlrecht.waehlbarGemeinderat w

/-- Eingaben für die Module Burgenland, Salzburg und Steiermark (Gemeinde). -/
def bgldPerson (w : Waehler) : BgldGWO.Wahlrecht.Person :=
  { geburtstag := geburt w.alter, staatsangehoerigkeit := w.staatsangehoerigkeit, inWaehlerevidenz := w.eingetragen,
    antragBisStichtag := w.eingetragen,
    wohnsitz := ⟨w.hauptwohnsitz, w.weitererWohnsitz, .ofBool w.weitererWohnsitz, if w.weitererWohnsitz then 2 else 0,
      false, .nein, true⟩,
    gerichtlichAusgeschlossen := w.ausgeschlossen, ausschlussEndetInEinsichtsfrist := false, verurteilung := none }

def sbgGemeindePerson (w : Waehler) : SbgGWO.Wahlrecht.Person :=
  ⟨geburt w.alter, w.staatsangehoerigkeit, w.hauptwohnsitz, w.ausgeschlossen, false, none⟩

def stmkPerson (w : Waehler) : StmkGWO.Wahlrecht.Person :=
  ⟨geburt w.alter, w.staatsangehoerigkeit, w.hauptwohnsitz, w.ausgeschlossen, false, none⟩

/-- Gemeinderatswahl (Wien: Gemeinderat, zugleich Landtag): wahlberechtigt. -/
def gemeindeWaehlt : Bundesland → Waehler → Bool
  | .burgenland, w => BgldGWO.Wahlrecht.wahlberechtigt (bgldPerson w) wahltag == .ja
  | .kaernten, w => KtnGBWO.Wahlrecht.wahlberechtigt w
  | .niederoesterreich, w => NOeGRWO.Wahlrecht.wahlberechtigt w
  | .oberoesterreich, w => OoeKWO.Wahlrecht.wahlberechtigt w
  | .salzburg, w => SbgGWO.Wahlrecht.wahlberechtigt (sbgGemeindePerson w) wahltag == .ja
  | .steiermark, w => StmkGWO.Wahlrecht.wahlberechtigt (stmkPerson w) wahltag == .ja
  | .tirol, w => TirGWO.Wahlrecht.wahlberechtigt w
  | .vorarlberg, w => VbgGWG.Wahlrecht.wahlberechtigt w
  | .wien, w => WrGWO.Wahlrecht.wahlberechtigtGemeinderat w

/-- Gemeinderatswahl: wählbar. -/
def gemeindeWaehlbar : Bundesland → Waehler → Bool
  | .burgenland, w => BgldGWO.Wahlrecht.waehlbar (bgldPerson w) wahltag == .ja
  | .kaernten, w => KtnGBWO.Wahlrecht.waehlbar w
  | .niederoesterreich, w => NOeGRWO.Wahlrecht.waehlbar w
  | .oberoesterreich, w => OoeKWO.Wahlrecht.waehlbar w
  | .salzburg, w => SbgGWO.Wahlrecht.waehlbar (sbgGemeindePerson w) wahltag == .ja
  | .steiermark, w => StmkGWO.Wahlrecht.waehlbar (stmkPerson w) wahltag == .ja
  | .tirol, w => TirGWO.Wahlrecht.waehlbar w
  | .vorarlberg, w => VbgGWG.Wahlrecht.waehlbar w
  | .wien, w => WrGWO.Wahlrecht.waehlbarGemeinderat w

/-- Jahre der Wahlperiode des Gemeinderates. -/
def gemeindePeriode : Bundesland → Nat
  | .burgenland => BgldGWO.Wahlrecht.wahlperiodeJahre
  | .kaernten => KtnGBWO.Wahlrecht.wahlperiodeJahre
  | .niederoesterreich => NOeGRWO.Wahlrecht.wahlperiodeJahre
  | .oberoesterreich => OoeKWO.Wahlrecht.wahlperiodeJahre
  | .salzburg => SbgGWO.Wahlrecht.wahlperiodeJahre
  | .steiermark => StmkGWO.Wahlrecht.wahlperiodeJahre
  | .tirol => TirGWO.Wahlrecht.wahlperiodeJahre
  | .vorarlberg => VbgGWG.Wahlrecht.wahlperiodeJahre
  | .wien => WrGWO.Wahlrecht.wahlperiodeJahre

/-- Wer den Bürgermeister wählt. -/
def buergermeister : Bundesland → Wahlorgan
  | .burgenland => BgldGWO.Wahlrecht.buergermeisterWahl
  | .kaernten => KtnGBWO.Wahlrecht.buergermeisterWahl
  | .niederoesterreich => NOeGRWO.Wahlrecht.buergermeisterWahl
  | .oberoesterreich => OoeKWO.Wahlrecht.buergermeisterWahl
  | .salzburg => SbgGWO.Wahlrecht.buergermeisterWahl
  | .steiermark => StmkGWO.Wahlrecht.buergermeisterWahl
  | .tirol => TirGWO.Wahlrecht.buergermeisterWahl
  | .vorarlberg => VbgGWG.Wahlrecht.buergermeisterWahl
  | .wien => WrGWO.Wahlrecht.buergermeisterWahl

/-- Wahlperiode des Landtages aus der Landesverfassung. -/
def landtagPeriode (l : Bundesland) : Option Nat :=
  (Landesverfassung.Wahlrecht.wahlperiode l).wert

/-! ## Sätze -/

/-- **Satz (Alter beim Landtag):** Mit Hauptwohnsitz im Land wählt man als Österreicher genau ab 16 und wird genau ab 18 gewählt. -/
theorem landtag_alter : ∀ l ∈ Landesverfassung.Tabelle.alleLaender, ∀ a ∈ List.range' 14 8,
    landtagWaehlt l (.mitHauptwohnsitz a .oesterreich) = decide (16 ≤ a) ∧
      landtagWaehlbar l (.mitHauptwohnsitz a .oesterreich) = decide (18 ≤ a) := by
  decide +kernel

/-- **Satz (Alter in der Gemeinde):** Dasselbe für den Gemeinderat in allen neun Ländern. -/
theorem gemeinde_alter : ∀ l ∈ Landesverfassung.Tabelle.alleLaender, ∀ a ∈ List.range' 14 8,
    gemeindeWaehlt l (.mitHauptwohnsitz a .oesterreich) = decide (16 ≤ a) ∧
      gemeindeWaehlbar l (.mitHauptwohnsitz a .oesterreich) = decide (18 ≤ a) := by
  decide +kernel

/-- **Satz (ohne Wohnsitz im Land):** Ohne Wohnsitz und ohne Auslandsregel wählt niemand den Landtag. -/
theorem landtag_ohne_wohnsitz : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    landtagWaehlt l ⟨30, .oesterreich, .ohneHaupt false none, false, false, false⟩ = false := by
  decide +kernel

/-- **Satz (Ausschluss):** Wer vom Wahlrecht ausgeschlossen ist, wählt und wird in keinem Land gewählt, weder Landtag noch
    Gemeinderat. -/
theorem ausgeschlossen_nirgends : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    landtagWaehlt l { Waehler.mitHauptwohnsitz 30 .oesterreich with ausgeschlossen := true } = false ∧
      gemeindeWaehlt l { Waehler.mitHauptwohnsitz 30 .oesterreich with ausgeschlossen := true } = false ∧
      landtagWaehlbar l { Waehler.mitHauptwohnsitz 30 .oesterreich with ausgeschlossen := true } = false ∧
      gemeindeWaehlbar l { Waehler.mitHauptwohnsitz 30 .oesterreich with ausgeschlossen := true } = false := by
  decide +kernel

/-- **Satz (Ausland beim Landtag):** Wer vor zehn Jahren oder kürzer ins Ausland gezogen und eingetragen ist, wählt in
    Niederösterreich, Salzburg, Tirol und Vorarlberg, sonst nicht; nach mehr als zehn Jahren nirgends. -/
theorem landtag_ausland : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    landtagWaehlt l (.imAusland 30 10 true) = decide (l ∈ [.niederoesterreich, .salzburg, .tirol, .vorarlberg]) ∧
      landtagWaehlt l (.imAusland 30 11 true) = false := by
  decide +kernel

/-- **Satz (Antrag nötig):** Ohne Eintragung wählt man aus dem Ausland in keinem Land. -/
theorem landtag_ausland_ohne_eintragung : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    landtagWaehlt l (.imAusland 30 5 false) = false := by
  decide +kernel

/-- **Satz (aus dem Ausland gewählt werden):** Nur in Niederösterreich (eingetragen). -/
theorem landtag_ausland_waehlbar : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    landtagWaehlbar l (.imAusland 30 5 true) = decide (l = .niederoesterreich) := by
  decide +kernel

/-- **Satz (Wahlperiode Landtag):** Oberösterreich sechs, sonst fünf Jahre. -/
theorem landtag_periode : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    landtagPeriode l = some (if l = .oberoesterreich then 6 else 5) := by
  decide +kernel

/-- **Satz (Unionsbürger in der Gemeinde):** Eingetragen wählen sie den Gemeinderat überall außer in Wien, wo sie nur die
    Bezirksvertretung wählen; gewählt werden sie ebenso. -/
theorem gemeinde_eu : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    gemeindeWaehlt l { Waehler.mitHauptwohnsitz 30 .euMitgliedstaat with eingetragen := true } = decide (l ≠ .wien) ∧
      gemeindeWaehlbar l { Waehler.mitHauptwohnsitz 30 .euMitgliedstaat with eingetragen := true } = decide (l ≠ .wien) ∧
      WrGWO.Wahlrecht.wahlberechtigtBezirk (.mitHauptwohnsitz 30 .euMitgliedstaat) = true := by
  decide +kernel

/-- **Satz (Burgenland, Eintragung):** Ohne Eintragung oder Antrag wählen Unionsbürger im Burgenland nicht, mit weiterem
    Wohnsitz ebenso wenig; mit Eintragung dort schon. -/
theorem bgld_eu_ohne_eintragung : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    gemeindeWaehlt l (.mitHauptwohnsitz 30 .euMitgliedstaat) = decide (l ≠ .wien ∧ l ≠ .burgenland) ∧
      gemeindeWaehlbar l (.mitHauptwohnsitz 30 .euMitgliedstaat) = decide (l ≠ .wien ∧ l ≠ .burgenland) ∧
      gemeindeWaehlt .burgenland (.nurWeitererWohnsitz 30 .euMitgliedstaat) = false ∧
      gemeindeWaehlt .burgenland { Waehler.nurWeitererWohnsitz 30 .euMitgliedstaat with eingetragen := true } = true := by
  decide +kernel

/-- **Satz (Drittstaatsangehörige):** Sie wählen den Gemeinderat in keinem Land. -/
theorem gemeinde_drittstaat : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    gemeindeWaehlt l (.mitHauptwohnsitz 30 .andere) = false := by
  decide +kernel

/-- **Satz (Zweitwohnsitz):** Ohne Hauptwohnsitz wählt und wird gewählt nur im Burgenland, wer dort einen weiteren Wohnsitz hat. -/
theorem zweitwohnsitz_nur_burgenland : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    gemeindeWaehlt l (.nurWeitererWohnsitz 30 .oesterreich) = decide (l = .burgenland) ∧
      gemeindeWaehlbar l (.nurWeitererWohnsitz 30 .oesterreich) = decide (l = .burgenland) ∧
      landtagWaehlt l (.nurWeitererWohnsitz 30 .oesterreich) = decide (l = .burgenland) := by
  decide +kernel

/-- **Satz (kurzer, vorübergehender Aufenthalt):** Er nimmt in Tirol und Vorarlberg das Wahlrecht in der Gemeinde; die
    Wählbarkeit nimmt er nur in Tirol. -/
theorem kurz_voruebergehend : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    gemeindeWaehlt l { Waehler.mitHauptwohnsitz 30 .oesterreich with nurVoruebergehend := true }
      = decide (l ≠ .tirol ∧ l ≠ .vorarlberg) ∧
      gemeindeWaehlbar l { Waehler.mitHauptwohnsitz 30 .oesterreich with nurVoruebergehend := true } = decide (l ≠ .tirol) := by
  decide +kernel

/-- **Satz (Bürgermeister):** direkt in sechs Ländern, sonst durch den Gemeinderat. -/
theorem buergermeister_direkt : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    buergermeister l = (if l ∈ [.niederoesterreich, .steiermark, .wien] then .gemeinderat else .volk) := by
  decide +kernel

/-- **Satz (Wahlperiode Gemeinde):** Kärnten, Oberösterreich und Tirol sechs, sonst fünf Jahre. -/
theorem gemeinde_periode : ∀ l ∈ Landesverfassung.Tabelle.alleLaender,
    gemeindePeriode l = (if l ∈ [.kaernten, .oberoesterreich, .tirol] then 6 else 5) := by
  decide +kernel

/-- **Satz (Stichtag):** In Kärnten und Oberösterreich liegt er am 82. Tag vor dem Wahltag. -/
theorem stichtag_kaernten_ooe :
    KtnLWO.stichtagTageVorWahl = 82 ∧ OoeLTWO.Wahlrecht.stichtagTageVorWahl = 82 := by
  decide

/-- **Satz (Graz und Innsbruck):** Graz wie die übrige Steiermark (16, Unionsbürger, Hauptwohnsitz, Bürgermeister durch den
    Gemeinderat, fünf Jahre), Innsbruck wie das übrige Tirol. -/
theorem graz_innsbruck :
    GrazGWO.Wahlrecht.wahlberechtigt (.mitHauptwohnsitz 16 .euMitgliedstaat) = true ∧
      GrazGWO.Wahlrecht.wahlberechtigt (.mitHauptwohnsitz 15 .oesterreich) = false ∧
      GrazGWO.Wahlrecht.wahlberechtigt (.nurWeitererWohnsitz 30 .oesterreich) = false ∧
      GrazGWO.Wahlrecht.buergermeisterWahl = buergermeister .steiermark ∧
      GrazGWO.Wahlrecht.wahlperiodeJahre = gemeindePeriode .steiermark ∧
      (∀ w, TirGWO.Wahlrecht.wahlberechtigtInnsbruck w = TirGWO.Wahlrecht.wahlberechtigt w) := by
  refine ⟨by decide, by decide, by decide, rfl, rfl, fun _ => rfl⟩

end AustrianLawLean.Wahlen.Uebersicht
