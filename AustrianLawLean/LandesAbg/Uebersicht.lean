import AustrianLawLean.TourismusAbg.Ferienwohnungen
import AustrianLawLean.LandesAbg.Wohnsitzabgaben
import AustrianLawLean.LandesAbg.Sonderabgaben
import AustrianLawLean.HAG.Hundeabgabe
import AustrianLawLean.GemeindeAbg.Verkehrsflaechenbeitrag

/-!
# Die Tabellen der Seite „Abgaben in Land und Gemeinde“

Dieses Modul erfindet keine Regel. Je Zeile der Seite `site/landesabgaben.md` steht hier ein Satz, der die Werte der Zelle aus den Fachfunktionen ableitet:
`TourismusAbg.Naechtigungsabgabe` (Nächtigung), `LandesAbg.Wohnsitzabgaben` und `TourismusAbg.Ferienwohnungen` (Zweitwohnsitz, Leerstand, Pauschale),
`GemeindeAbg.Hundeabgabe` und `HAG.Hundeabgabe` (Hund), `LandesAbg.Sonderabgaben` (ORF) und `GemeindeAbg.Aufschliessung`, `Verkehrsflaechenbeitrag` (Bauen).
Beträge in Cent. Die Fassungen und Lesarten stehen in den genannten Modulen; `202612` ist Dezember 2026, `202701` Jänner 2027.

## Befunde

* **Verordnungen ändern die Ortstaxe einzelner Orte (`naechtigung_verordnung`):** In Oberösterreich und Tirol zahlt man in vielen Tourismusgemeinden mehr als den Betrag im Gesetz.
* **Die Hundebeträge in Wien sind je Hund verschieden (`hund_wien`):** Der zweite Hund darf teurer sein als der erste, Listenhunde ab 2027 doppelt.
-/

-- Modultabelle: Zusammenstellung der Werte der Seite „Abgaben in Land und Gemeinde“ aus den Fachmodulen (Nächtigung, Zweitwohnsitz und Leerstand, Hund, ORF, Bauen), neun Länder | `naechtigung_dezember_2026`, `hund_erster_gewoehnlicher`, `orf_abgabe_eins`

namespace AustrianLawLean.LandesAbg.Uebersicht

open TourismusAbg.Naechtigungsabgabe (Land)

/-! ## Übernachten -/

/-- Betrag im Gesetz, geltender Betrag und Zusatzbeitrag je Nacht nach `satz`, `none` für Wien (Prozent des Entgelts). -/
def nacht (l : Land) (m : Nat) (k : TourismusAbg.Naechtigungsabgabe.Kategorie) : Option (Nat × Option Nat × Nat) :=
  (TourismusAbg.Naechtigungsabgabe.satz l m k).map fun s => (s.gesetz, s.geltend, s.zusatz)

/-- Dezember 2026, Beherbergungsbetrieb (Salzburg und Niederösterreich: auch die höhere Kategorie). -/
theorem naechtigung_dezember_2026 :
    nacht .burgenland 202612 .beherbergung = some (450, none, 0) ∧
    nacht .kaernten 202612 .beherbergung = some (360, some 360, 90) ∧ nacht .kaernten 202612 .camping = some (310, some 310, 90) ∧
    nacht .niederoesterreich 202612 .beherbergung = some (260, some 260, 0) ∧ nacht .niederoesterreich 202612 .kurortgemeinde = some (300, some 300, 0) ∧
    nacht .oberoesterreich 202612 .beherbergung = some (240, some 260, 0) ∧
    nacht .salzburg 202612 .beherbergung = some (350, none, 50) ∧ nacht .salzburg 202612 .hoehereOrtsklasse = some (500, none, 50) ∧
    nacht .steiermark 202612 .beherbergung = some (250, some 280, 0) ∧ nacht .steiermark 202612 .camping = some (200, some 220, 0) ∧
    nacht .steiermark 202612 .schutzhuette = some (150, some 170, 0) ∧
    nacht .tirol 202612 .beherbergung = some (260, none, 0) ∧ nacht .vorarlberg 202612 .beherbergung = some (380, none, 0) ∧
    nacht .wien 202612 .beherbergung = none := by
  repeat' apply And.intro
  all_goals decide

/-- Was sich danach ändert: Niederösterreich 2027, Salzburg Mobilitätsbeitrag ab Mai 2027, Wien 5 vH und ab Juli 2027 8 vH. -/
theorem naechtigung_ab_2027 :
    nacht .niederoesterreich 202701 .beherbergung = some (270, some 270, 0) ∧ nacht .niederoesterreich 202701 .kurortgemeinde = some (310, some 310, 0) ∧
    nacht .salzburg 202705 .beherbergung = some (350, none, 110) ∧
    TourismusAbg.Naechtigungsabgabe.wienSatz 202612 = 5 ∧ TourismusAbg.Naechtigungsabgabe.wienSatz 202707 = 8 := by
  repeat' apply And.intro
  all_goals decide

/-- Nach Verordnung möglich: Niederösterreich bis zum Doppelten, Oberösterreich bis zum Dreifachen, Tirol bis 5 Euro. -/
theorem naechtigung_erhoehung :
    (TourismusAbg.Naechtigungsabgabe.satz .niederoesterreich 202612 .beherbergung).map (·.erhoehungsfaktor) = some 2 ∧
    (TourismusAbg.Naechtigungsabgabe.satz .oberoesterreich 202612 .beherbergung).map (·.erhoehungsfaktor) = some 3 ∧
    (TourismusAbg.Naechtigungsabgabe.satz .tirol 202612 .beherbergung).bind (·.erhoehungAbsolut) = some 500 ∧
    (TourismusAbg.Naechtigungsabgabe.satz .salzburg 202612 .beherbergung).map (·.mindestProzent) = some 20 := by
  repeat' apply And.intro
  all_goals decide

/-- Verordnungen ändern den Betrag für einzelne Orte: Oberösterreich (höchstens das Dreifache) und Tirol (höchstens 5 Euro), hier 4 und 5 Euro. -/
theorem naechtigung_verordnung :
    TourismusAbg.Naechtigungsabgabe.betragOhneBefreiung .oberoesterreich 202612 .beherbergung .geltend (some 400) = .betrag 400 0 ∧
    TourismusAbg.Naechtigungsabgabe.betragOhneBefreiung .tirol 202612 .beherbergung .gesetz (some 500) = .betrag 500 0 ∧
    TourismusAbg.Naechtigungsabgabe.betragOhneBefreiung .tirol 202612 .beherbergung .gesetz (some 501) = .satzUnzulaessig := by
  repeat' apply And.intro
  all_goals decide

/-- Die Befreiung nach dem Alter in allen neun Ländern. -/
theorem befreit_nach_alter :
    (TourismusAbg.Naechtigungsabgabe.abgabe .burgenland).altersgrenze = .unterVollendetem 18 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .kaernten).altersgrenze = .bisEndeKalenderjahr 16 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .niederoesterreich).altersgrenze = .unterVollendetem 15 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .oberoesterreich).altersgrenze = .bisEndeKalenderjahr 15 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .salzburg).altersgrenze = .unterVollendetem 15 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .steiermark).altersgrenze = .unterVollendetem 15 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .tirol).altersgrenze = .bisEndeKalenderjahr 15 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .vorarlberg).altersgrenze = .unterVollendetem 14 ∧
    (TourismusAbg.Naechtigungsabgabe.abgabe .wien).altersgrenze = .keine := by
  repeat' apply And.intro
  all_goals decide

/-! ## Zweitwohnung, Leerstand und Pauschale -/

open Wohnsitzabgaben (rahmen Ergebnis)

/-- Ein Wohnungsmuster: Nutzfläche in m², zwölf Monate, keine Neubauwohnung, Vorarlberger Kategorie `a`. -/
def wohnung (qm : Nat) : Wohnsitzabgaben.Wohnung := ⟨qm, 12, false, .a, none⟩

/-- Kärnten: kleinste und größte Stufe im Jahr, 2026 (geltend) und ab 2027; keine Leerstandsabgabe im Wortlaut. -/
theorem zweitwohnung_kaernten :
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend (wohnung 30) = .rahmen ⟨0, 14160⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend (wohnung 91) = .rahmen ⟨0, 77760⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend (wohnung 30) = .rahmen ⟨0, 28800⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend (wohnung 91) = .rahmen ⟨0, 156000⟩ ∧
    rahmen .kaernten .leerstand .ab2027 .geltend (wohnung 91) = .nichtGefunden := by
  repeat' apply And.intro
  all_goals decide

/-- Salzburg: kleinste und größte Stufe, 2026 und ab 2027; Leerstand bei Neubau das Doppelte. -/
theorem zweitwohnung_salzburg :
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .geltend (wohnung 40) = .rahmen ⟨0, 42000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .geltend (wohnung 221) = .rahmen ⟨0, 262500⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend (wohnung 40) = .rahmen ⟨0, 44100⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend (wohnung 221) = .rahmen ⟨0, 275600⟩ ∧
    rahmen .salzburg .leerstand .stichtag2026 .geltend ⟨40, 12, true, .a, none⟩ = .rahmen ⟨0, 84000⟩ ∧
    rahmen .salzburg .leerstand .stichtag2026 .geltend (wohnung 40) = .rahmen ⟨0, 42000⟩ := by
  repeat' apply And.intro
  all_goals decide

/-- Steiermark: höchstens 1000 Euro je 100 m² im Jahr, Zweitwohnsitz und Leerstand gleich. -/
theorem zweitwohnung_steiermark :
    rahmen .steiermark .zweitwohnsitz .stichtag2026 .geltend (wohnung 100) = .rahmen ⟨0, 100000⟩ ∧
    rahmen .steiermark .leerstand .stichtag2026 .geltend (wohnung 100) = .rahmen ⟨0, 100000⟩ := by
  repeat' apply And.intro
  all_goals decide

/-- Tirol: Freizeitwohnsitz mit Mindest- und Höchstbetrag, Leerstand bis 30 vH des Basismietwerts je m² und Monat. -/
theorem zweitwohnung_tirol :
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend (wohnung 30) = .rahmen ⟨11500, 30900⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend (wohnung 251) = .rahmen ⟨106000, 278800⟩ ∧
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .a, some 1000⟩ = .rahmen ⟨0, 234000⟩ := by
  repeat' apply And.intro
  all_goals decide

/-- Vorarlberg: Grundbeträge des Gesetzes je Kategorie (jährlich wertangepasst); Leerstand zählt als Zweitwohnung. -/
theorem zweitwohnung_vorarlberg :
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag (wohnung 200) = .rahmen ⟨0, 277500⟩ ∧
    Wohnsitzabgaben.vbgJeQm .a = 1850 ∧ Wohnsitzabgaben.vbgJeQm .b = 1410 ∧ Wohnsitzabgaben.vbgJeQm .c = 820 ∧
    Wohnsitzabgaben.vbgJahr .a = 277500 ∧ Wohnsitzabgaben.vbgJahr .b = 211500 ∧ Wohnsitzabgaben.vbgJahr .c = 123000 := by
  repeat' apply And.intro
  all_goals decide

/-- Burgenland, Niederösterreich, Oberösterreich und Wien: kein Zweitwohnsitz- oder Leerstandsabgabengesetz gefunden. -/
theorem ohne_zweitwohnsitzgesetz (a : Wohnsitzabgaben.Art) (f : Wohnsitzabgaben.Fassung) (s : Wohnsitzabgaben.Stufe) (w : Wohnsitzabgaben.Wohnung) :
    rahmen .burgenland a f s w = .nichtGefunden ∧ rahmen .niederoesterreich a f s w = .nichtGefunden ∧
    rahmen .oberoesterreich a f s w = .nichtGefunden ∧ rahmen .wien a f s w = .nichtGefunden :=
  let h := Wohnsitzabgaben.nicht_gefunden a f s w
  ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

/-- Die Pauschalen für die eigene Ferienwohnung: Oberösterreich mit der Ortstaxe ohne Verordnung, Tirol mit 2,60 Euro, Kärnten, Burgenland (2026) und Salzburg. -/
theorem pauschalen_ferienwohnung :
    TourismusAbg.Ferienwohnungen.ooeOrtstaxe 202612 none = some 260 ∧
    TourismusAbg.Ferienwohnungen.ooePauschale 50 260 = 9360 ∧ TourismusAbg.Ferienwohnungen.ooePauschale 51 260 = 14040 ∧
      TourismusAbg.Ferienwohnungen.ooeFaktor 50 = 36 ∧ TourismusAbg.Ferienwohnungen.ooeFaktor 51 = 54 ∧
      TourismusAbg.Ferienwohnungen.ooeZuschlagProzent 50 = 150 ∧ TourismusAbg.Ferienwohnungen.ooeZuschlagProzent 51 = 200 ∧
    TourismusAbg.Ferienwohnungen.tirolPauschale 30 260 0 = 31200 ∧ TourismusAbg.Ferienwohnungen.tirolPauschale 101 260 0 = 93600 ∧
      TourismusAbg.Ferienwohnungen.tirolNaechte 30 = 120 ∧ TourismusAbg.Ferienwohnungen.tirolNaechte 31 = 240 ∧ TourismusAbg.Ferienwohnungen.tirolNaechte 101 = 360 ∧
    TourismusAbg.Naechtigungsabgabe.kaerntenPauschale 30 = 27000 ∧ TourismusAbg.Naechtigungsabgabe.kaerntenPauschale 91 = 108000 ∧
    TourismusAbg.Ferienwohnungen.bgldPauschale 2026 1 100 true = .betrag 15000 ∧ TourismusAbg.Ferienwohnungen.bgldPauschale 2026 1 101 true = .betrag 35000 ∧
      TourismusAbg.Ferienwohnungen.bgldMobilie 2026 1 = .betrag 15000 ∧
    TourismusAbg.Ferienwohnungen.sbgFaktor 40 = 200 ∧ TourismusAbg.Ferienwohnungen.sbgFaktor 131 = 380 ∧
    TourismusAbg.Naechtigungsabgabe.stmkPauschale 202612 = (12000, some 12000) ∧ TourismusAbg.Naechtigungsabgabe.stmkPauschale 202701 = (12000, some 13220) := by
  repeat' apply And.intro
  all_goals decide

/-! ## Hund -/

open GemeindeAbg.Hundeabgabe (grenze befreiungen)

/-- Die Grenzen des Landesgesetzes für den ersten gewöhnlichen Hund (Niederösterreich: mindestens das Doppelte der Nutzhundeabgabe `n`). `none`: nicht geregelt. -/
theorem hund_erster_gewoehnlicher (n : Nat) :
    grenze .burgenland .gewoehnlich 1 n = some ⟨1450, none⟩ ∧ grenze .kaernten .gewoehnlich 1 n = some ⟨0, none⟩ ∧
    grenze .niederoesterreich .gewoehnlich 1 n = some ⟨2 * n, none⟩ ∧ grenze .oberoesterreich .gewoehnlich 1 n = some ⟨0, none⟩ ∧
    grenze .steiermark .gewoehnlich 1 n = some ⟨6000, some 10000⟩ ∧ grenze .tirol .gewoehnlich 1 n = none ∧
    grenze .salzburg .gewoehnlich 1 n = none ∧ grenze .vorarlberg .gewoehnlich 1 n = none ∧ grenze .wien .gewoehnlich 1 n = none := by
  simp [grenze]

/-- Nutzhunde haben eigene, niedrigere Grenzen. -/
theorem hund_nutz :
    grenze .burgenland .nutzhund 1 0 = some ⟨720, some 1450⟩ ∧ grenze .kaernten .nutzhund 1 0 = some ⟨0, some 5800⟩ ∧
    grenze .niederoesterreich .nutzhund 1 0 = some ⟨0, some 654⟩ ∧ grenze .oberoesterreich .nutzhund 1 0 = some ⟨0, some 3000⟩ ∧
    grenze .steiermark .nutzhund 1 0 = some ⟨0, some 3000⟩ ∧ grenze .tirol .nutzhund 1 0 = some ⟨0, some 4500⟩ := by
  repeat' apply And.intro
  all_goals decide

/-- Wien: Die Höchstbeträge des Landesgesetzes (Wach- und Berufshunde): erster Hund, zweiter und jeder weitere, ab 2027 Listenhunde. -/
theorem hund_wien :
    HAG.Hundeabgabe.hoechstbetrag .bis2026 1 false = 7267 ∧ HAG.Hundeabgabe.hoechstbetrag .bis2026 2 false = 10900 ∧
    HAG.Hundeabgabe.hoechstbetrag .ab2027 1 false = 12000 ∧ HAG.Hundeabgabe.hoechstbetrag .ab2027 2 false = 16000 ∧
    HAG.Hundeabgabe.hoechstbetrag .ab2027 1 true = 24000 := by
  repeat' apply And.intro
  all_goals decide

/-- Die Befreiungsgründe der Landesgesetze (Wien: die Verordnung der Stadt, `HAG.Hundeabgabe.befreiungenVerordnung`). Salzburg und Vorarlberg haben keine, weil kein
Landesgesetz gefunden wurde; die Seite nennt dort die Assistenzhunde nach § 17 Abs 3 Z 2 FAG 2024 (Lesart wie in Tirol). -/
theorem hund_befreiungen :
    befreiungen .burgenland = [.blindenOderHilflose, .diensthundBund, .therapie] ∧
    befreiungen .kaernten = [.assistenz, .diensthundBund] ∧
    befreiungen .niederoesterreich = [.blindenOderHilflose, .diensthundBund, .diensthundOeffentlich, .sonstigerNutzhundNoe, .tierheim] ∧
    befreiungen .oberoesterreich = [.diensthundOeffentlich, .assistenz, .bewachungsunternehmen, .tierheim] ∧
    befreiungen .steiermark = [.diensthundOeffentlich, .forstJagdschutz, .blindenOderHilflose, .assistenz, .therapie, .bewachungsunternehmen, .tierheim] ∧
    befreiungen .tirol = [.assistenz] ∧
    befreiungen .salzburg = [] ∧ befreiungen .vorarlberg = [] ∧
    HAG.Hundeabgabe.befreiungenVerordnung = [.blindenOderHilflose, .assistenz, .therapie, .rettungshund, .tierheimUebernahme, .tierschutzverein, .tierhaendler,
      .verwaltung, .voelkerrecht] := by
  repeat' apply And.intro
  all_goals decide

/-! ## ORF-Beitrag und Landesabgabe darauf -/

/-- Je Monat bei einem ORF-Beitrag: Burgenland und Kärnten 4,60, Tirol 3,10, Steiermark 4,70 Euro; sonst keine gefunden (Salzburg: Gesetz von früher, Anwendung offen). -/
theorem orf_abgabe_eins :
    Sonderabgaben.orfLandesabgabe .burgenland 1 = some 460 ∧ Sonderabgaben.orfLandesabgabe .kaernten 1 = some 460 ∧
    Sonderabgaben.orfLandesabgabe .tirol 1 = some 310 ∧ Sonderabgaben.orfLandesabgabe .steiermark 1 = some 470 ∧
    Sonderabgaben.orfLandesabgabe .niederoesterreich 1 = none ∧ Sonderabgaben.orfLandesabgabe .oberoesterreich 1 = none ∧
    Sonderabgaben.orfLandesabgabe .salzburg 1 = none ∧ Sonderabgaben.orfLandesabgabe .vorarlberg 1 = none ∧
    Sonderabgaben.orfLandesabgabe .wien 1 = none ∧ ORFBeitrG.Beitragspflicht.beitragMonat = 1530 := by
  repeat' apply And.intro
  all_goals decide

/-! ## Bauen -/

/-- Niederösterreich: Berechnungslänge (Seite des flächengleichen Quadrats) mal Bauklassenkoeffizient mal Einheitssatz; 900 m², Bauklasse I, 250 Euro je Meter: 7500 Euro. -/
theorem bauen_noe : GemeindeAbg.Aufschliessung.noeAufschliessung 900 (GemeindeAbg.Aufschliessung.noeBKK 1) 25000 = 750000 := by
  repeat' apply And.intro
  all_goals decide

/-- Oberösterreich: Kanal 1,45 und Wasser 0,73 Euro je m² (Gesetz); Verkehrsflächenbeitrag drei Meter Breite, Einheitssatz 95 Euro. -/
theorem bauen_ooe :
    GemeindeAbg.Aufschliessung.ooeEinheitssatz .abwasser false = 145 ∧ GemeindeAbg.Aufschliessung.ooeEinheitssatz .wasser false = 73 ∧
    GemeindeAbg.Verkehrsflaechenbeitrag.breiteCm = 300 ∧
    GemeindeAbg.Verkehrsflaechenbeitrag.einheitssatz .gemeinde none 2026 12 = .cent 9500 := by
  repeat' apply And.intro
  all_goals decide

/-- Tirol: der Beitragssatz höchstens 7 vH des Erschließungskostenfaktors. -/
theorem bauen_tirol :
    GemeindeAbg.Aufschliessung.tirolSatz 100000 70 = some 7000 ∧ GemeindeAbg.Aufschliessung.tirolSatz 100000 71 = none := by
  repeat' apply And.intro
  all_goals decide

/-- Wien: anrechenbare Fahrbahnbreite höchstens 3, 4, 5 oder 6 Meter je Bauklasse. -/
theorem bauen_wien :
    GemeindeAbg.Aufschliessung.wienHoechstBreiteCm 1 = 300 ∧ GemeindeAbg.Aufschliessung.wienHoechstBreiteCm 2 = 400 ∧
    GemeindeAbg.Aufschliessung.wienHoechstBreiteCm 3 = 500 ∧ GemeindeAbg.Aufschliessung.wienHoechstBreiteCm 4 = 600 := by
  repeat' apply And.intro
  all_goals decide

/-- Salzburg: Anteile an den Kosten (Beleuchtung ein Viertel, Gehsteig einseitig die Hälfte); 900 m² sind 30 Meter. -/
theorem bauen_salzburg :
    GemeindeAbg.Aufschliessung.sbgAnliegerbeitrag 25 10000 900 = 75000 ∧ GemeindeAbg.Aufschliessung.sbgAnliegerbeitrag 50 10000 900 = 150000 := by
  repeat' apply And.intro
  all_goals decide

/-- Kärnten: Kanal 70 bis 140 Cent, Wasser 27 bis 54 Cent je m²; jede Grenze von beiden Seiten. -/
theorem bauen_kaernten :
    GemeindeAbg.Aufschliessung.ktnKanalAufschliessung 69 100 = .satzUnzulaessig ∧ GemeindeAbg.Aufschliessung.ktnKanalAufschliessung 70 100 = .betrag 7000 ∧
    GemeindeAbg.Aufschliessung.ktnKanalAufschliessung 140 100 = .betrag 14000 ∧ GemeindeAbg.Aufschliessung.ktnKanalAufschliessung 141 100 = .satzUnzulaessig ∧
    GemeindeAbg.Aufschliessung.ktnWasserAufschliessung 26 100 = .satzUnzulaessig ∧ GemeindeAbg.Aufschliessung.ktnWasserAufschliessung 27 100 = .betrag 2700 ∧
    GemeindeAbg.Aufschliessung.ktnWasserAufschliessung 54 100 = .betrag 5400 ∧ GemeindeAbg.Aufschliessung.ktnWasserAufschliessung 55 100 = .satzUnzulaessig := by
  repeat' apply And.intro
  all_goals decide

/-- Burgenland: Berechnungsfläche 10 vH der Anschlussfläche (Kanal); Vorarlberg: Bewertungseinheit höchstens 5 vH der Grundstücksfläche (Kanal). -/
theorem bauen_bgld_vbg :
    GemeindeAbg.Aufschliessung.bgldKanalErschliessung 1000 100 = 10000 ∧
    GemeindeAbg.Aufschliessung.vbgBewertungseinheitPasst 1000 50 = true ∧ GemeindeAbg.Aufschliessung.vbgBewertungseinheitPasst 1000 51 = false := by
  repeat' apply And.intro
  all_goals decide

/-- Steiermark: Einheitssatz der Bauabgabe 13,04 Euro je m² Bruttogeschoßfläche (Erdgeschoß ganz, übrige Geschoße zur Hälfte). -/
theorem bauen_steiermark :
    Sonderabgaben.bauEinheitssatz .geltend = 1304 ∧ Sonderabgaben.bauabgabe .geltend 100 100 = 195600 := by
  repeat' apply And.intro
  all_goals decide

end AustrianLawLean.LandesAbg.Uebersicht
