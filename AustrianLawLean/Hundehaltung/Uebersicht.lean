import AustrianLawLean.Hundehaltung
import AustrianLawLean.WrTHG.Sachkunde
import AustrianLawLean.StLSG.Hundekunde
import AustrianLawLean.GemeindeAbg.Hundeabgabe
import AustrianLawLean.Grundlagen.Geregelt
/-!
# Hunde: die Tabellen der Übersichtsseite, aus den Fachfunktionen berechnet

Fassung: RIS, Stand 25. Dezember 2026, wie in den eingebundenen Modulen. Dieses Modul rechnet nichts Neues: jede
Zelle der beiden Tabellen auf der Webseite ist eine Funktion eines Landesmoduls, und je Land stellt ein Satz
fest, was dabei herauskommt.

## Rechtsprechung

Siehe die eingebundenen Module.

## Befunde

* **Neun Länder, fünf Antworten beim Führen (`leine_oder_maulkorb_sechs_laender`):** Für einen gewöhnlichen
  Hund an einem öffentlichen Ort im Ort genügt in Wien, Niederösterreich, Oberösterreich, der Steiermark,
  Tirol und Kärnten eines von beiden; in Salzburg, im Burgenland und in Vorarlberg gibt es dort keine
  allgemeine Leinenpflicht (die Aufsichtspflicht gilt trotzdem, und die Gemeinde kann mehr anordnen).
* **Wien, Maulkorb unter vielen Menschen (`wien_menschenansammlung_maulkorb`):** In Lokalen, Öffis, Geschäften
  und bei Veranstaltungen braucht in Wien jeder Hund einen Maulkorb, die Leine allein genügt nicht.

**Annahmen:** „Im Ort“ ist ein öffentlicher Ort ohne Park, Menschenansammlung oder Verkehrsmittel; in
Kärnten ein Ort mit vielen Menschen, Tieren oder Verkehrsmitteln.

## Nicht modelliert

Die Verordnungen der Gemeinden und alles, was die eingebundenen Module nicht modellieren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übersichtsseite Hunde (neun Länder) | `leine_oder_maulkorb_sechs_laender`, `wien_menschenansammlung_maulkorb`

namespace AustrianLawLean.Hundehaltung.Uebersicht

open Grundlagen

/-- Stichtag der Seite. -/
def stichtag : Datum := ⟨2026, 12, 25⟩

/-- Was das Landesgesetz beim Führen an Sicherung verlangt. -/
inductive Sicherung where
  /-- Nichts. -/
  | keine
  /-- Eines von beiden genügt. -/
  | leineOderMaulkorb
  /-- Nur die Leine genügt. -/
  | leine
  /-- Nur der Maulkorb genügt. -/
  | maulkorb
  /-- Beides. -/
  | leineUndMaulkorb
  deriving DecidableEq, Repr

/-- Liest aus den vier Ausstattungen ab, was verlangt ist (`f maulkorb leine`: erlaubt). `none`, wenn eine
    Antwort fehlt oder sie zu keinem der fünf Fälle passt. -/
def sicherung (f : Bool → Bool → Option Bool) : Option Sicherung :=
  match f false false, f true false, f false true, f true true with
  | some true, some true, some true, some true => some .keine
  | some false, some true, some true, some true => some .leineOderMaulkorb
  | some false, some false, some true, some true => some .leine
  | some false, some true, some false, some true => some .maulkorb
  | some false, some false, some false, some true => some .leineUndMaulkorb
  | _, _, _, _ => none

/-- Die Sachkunde nach dem Landesgesetz (der Bundeskurs nach § 13 Abs 4 TSchG gilt daneben). -/
inductive Sachkunde where
  /-- Nachweis vor der Anschaffung. -/
  | vorAnschaffung
  /-- Ausbildung in Stunden. -/
  | stunden (n : Nat)
  /-- Unterrichtseinheiten zu je 50 Minuten. -/
  | einheiten (n : Nat)
  /-- Nur für auffällige Hunde. -/
  | nurAuffaellig
  /-- Im Landesgesetz nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Haftpflichtversicherung nach dem Landesgesetz. -/
inductive Haftpflicht where
  /-- Mindestsumme je Hund in Cent. -/
  | summe (cent : Nat)
  /-- Pflicht ohne Mindestsumme. -/
  | ohneSumme
  /-- Nur für auffällige Hunde, Mindestsumme in Cent. -/
  | nurAuffaellig (cent : Nat)
  /-- Im Landesgesetz nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Frist der Meldung bei der Gemeinde oder Behörde. -/
inductive Frist where
  /-- Unverzüglich. -/
  | unverzueglich
  /-- Werktage. -/
  | werktage (n : Nat)
  /-- Wochen. -/
  | wochen (n : Nat)
  /-- Monate. -/
  | monate (n : Nat)
  /-- Tage. -/
  | tage (n : Nat)
  /-- Im gelesenen Landesgesetz keine Meldepflicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ab welchem Alter die Meldung nötig ist. -/
inductive Schwelle where
  /-- Hunde über so vielen Wochen. -/
  | ueberWochen (n : Nat)
  /-- Hunde über so vielen Monaten. -/
  | ueberMonate (n : Nat)
  /-- Ab Vollendung so vieler Monate. -/
  | abMonate (n : Nat)
  /-- Im Wortlaut kein Alter. -/
  | ohne
  deriving DecidableEq, Repr

/-- Niederösterreich: die acht Rassen des § 2 Abs 2 (Kreuzungen dazu). -/
def rassenNoe : List NOeHHG.Gefaehrlichkeit.Rasse :=
  [.bullterrier, .americanStaffordshireTerrier, .staffordshireBullterrier, .dogoArgentino, .pitBull, .bandog,
   .rottweiler, .tosaInu]

/-- Zahl der Rassen aus einem Eintrag des Landesmoduls; das Schweigen zählt als 0 (keine Liste). -/
def laenge : Geregelt (List String) → Nat
  | .wert l => l.length
  | .schweigt _ => 0

/-- Zahl der Rassen in der Liste des Landes (Gesetz oder Verordnung); 0: in den gelesenen Texten keine Liste. -/
def rassen : Bundesland → Nat
  | .wien => WrTHG.Pflichthunde.liste.length
  | .niederoesterreich => (rassenNoe.filter NOeHHG.Gefaehrlichkeit.Rasse.gelistet).length
  | .oberoesterreich => OoeHHG.Hundehaltung.spezielleRassen.length
  | .vorarlberg => VbgLSG.Hundehaltung.kampfhunde.length
  | .burgenland => laenge BgldLSG.Hundehaltung.rassenliste
  | .kaernten => laenge KtnLSiG.Hundehaltung.rassenliste
  | .salzburg => laenge SbgLSG.Hundehaltung.rassenliste
  | .steiermark => laenge StLSG.Hundekunde.rassenliste
  | .tirol => laenge TirLPG.Hundehaltung.rassenliste

/-- Sachkunde aus einem Eintrag des Landesmoduls. -/
def stundenOderNichts : Geregelt Nat → Sachkunde
  | .wert n => .stunden n
  | .schweigt _ => .nichtGeregelt

/-- Die Sachkunde je Land. -/
def sachkunde : Bundesland → Sachkunde
  | .wien => if WrTHG.Sachkunde.nachweisNoetig stichtag false then .vorAnschaffung else .nichtGeregelt
  | .niederoesterreich => .stunden NOeHHG.Fuehren.allgemeineSachkundeStunden
  | .oberoesterreich => .stunden OoeHHG.Hundehaltung.sachkundeStunden
  | .salzburg => .stunden SbgLSG.Hundehaltung.sachkundeKursstunden
  | .steiermark => .stunden StLSG.Hundekunde.ausbildungStunden
  | .tirol => .einheiten TirLPG.Hundehaltung.sachkundeEinheiten
  | .burgenland =>
      if BgldLSG.Hundehaltung.auffaelligeHundePflichtErfuellt stichtag false false false false false = some true ∧
          BgldLSG.Hundehaltung.auffaelligeHundePflichtErfuellt stichtag true false false true true = some false then
        .nurAuffaellig
      else .nichtGeregelt
  | .kaernten => stundenOderNichts KtnLSiG.Hundehaltung.sachkunde
  | .vorarlberg => stundenOderNichts VbgLSG.Hundehaltung.sachkunde

/-- Haftpflicht aus einem Eintrag des Landesmoduls. -/
def summeOderNichts : Geregelt Nat → Haftpflicht
  | .wert c => .summe c
  | .schweigt _ => .nichtGeregelt

/-- Die Haftpflicht je Land. -/
def haftpflicht (l : Bundesland) : Haftpflicht :=
  match Hundehaltung.haftpflichtMindestsumme l with
  | some c => .summe c
  | none =>
      match l with
      | .tirol =>
          match TirLPG.Hundehaltung.haftpflichtMindestsumme with
          | .wert c => .summe c
          | .schweigt _ => if TirLPG.Hundehaltung.haftpflichtPflicht then .ohneSumme else .nichtGeregelt
      | .burgenland => .nurAuffaellig BgldLSG.Hundehaltung.mindestdeckungAuffaellig
      | .kaernten => summeOderNichts KtnLSiG.Hundehaltung.haftpflicht
      | .vorarlberg => summeOderNichts VbgLSG.Hundehaltung.haftpflicht
      | _ => .nichtGeregelt

/-- Die Meldefrist je Land (Wien: Anmeldung zur Abgabe nach der Verordnung des Gemeinderates). -/
def meldung : Bundesland → Frist
  | .wien => .tage HAG.Hundeabgabe.meldefristTage
  | .niederoesterreich =>
      match NOeHHG.Fuehren.meldefrist with
      | .unverzueglich => .unverzueglich
  | .oberoesterreich => .werktage OoeHHG.Hundehaltung.meldefristWerktage
  | .salzburg => .wochen SbgLSG.Hundehaltung.meldefristWochen
  | .burgenland => .wochen BgldLSG.Hundehaltung.meldefristWochen
  | .tirol => .wochen TirLPG.Hundehaltung.meldefristWochen
  | .steiermark => .wochen GemeindeAbg.Hundeabgabe.steiermarkMeldefristWochen
  | .kaernten => .monate GemeindeAbg.Hundeabgabe.kaerntenMeldefristMonate
  | .vorarlberg =>
      match VbgLSG.Hundehaltung.meldefrist with
      | .wert n => .wochen n
      | .schweigt _ => .nichtGeregelt

/-- Ab welchem Alter gemeldet werden muss. -/
def schwelle : Bundesland → Schwelle
  | .wien => .abMonate HAG.Hundeabgabe.meldealterMonate
  | .oberoesterreich => .ueberWochen OoeHHG.Hundehaltung.meldealterWochen
  | .salzburg => .ueberWochen SbgLSG.Hundehaltung.meldealterWochen
  | .burgenland => .ueberWochen BgldLSG.Hundehaltung.meldealterWochen
  | .tirol => .ueberMonate TirLPG.Hundehaltung.meldealterMonate
  | .steiermark =>
      match GemeindeAbg.Hundeabgabe.alterAbgabe .steiermark with
      | .ueberMonate n => .ueberMonate n
      | _ => .ohne
  | .kaernten =>
      match GemeindeAbg.Hundeabgabe.alterAbgabe .kaernten with
      | .ueberMonate n => .ueberMonate n
      | _ => .ohne
  | .niederoesterreich | .vorarlberg => .ohne

/-- Die erste Tabelle: eine Zeile je Land. -/
structure Zeile where
  /-- Leine oder Maulkorb im Ort (gewöhnlicher Hund). -/
  leine : Option Sicherung
  /-- Zahl der gelisteten Rassen. -/
  rassen : Nat
  /-- Sachkunde. -/
  sachkunde : Sachkunde
  /-- Haftpflicht. -/
  haftpflicht : Haftpflicht
  /-- Meldefrist. -/
  meldung : Frist
  /-- Alter ab dem gemeldet wird. -/
  schwelle : Schwelle
  deriving DecidableEq, Repr

/-- Die Zeile eines Landes. -/
def zeile (l : Bundesland) : Zeile :=
  ⟨sicherung (Hundehaltung.leineImOrtPflichtErfuellt stichtag l), rassen l, sachkunde l, haftpflicht l, meldung l, schwelle l⟩

/-- Wien. -/
theorem uebersicht_hunde_wien :
    zeile .wien = ⟨some .leineOderMaulkorb, 12, .vorAnschaffung, .summe 72500000, .tage 14, .abMonate 3⟩ := by
  decide

/-- Niederösterreich. -/
theorem uebersicht_hunde_niederoesterreich :
    zeile .niederoesterreich =
      ⟨some .leineOderMaulkorb, 8, .stunden 3, .summe 72500000, .unverzueglich, .ohne⟩ := by
  decide

/-- Oberösterreich. -/
theorem uebersicht_hunde_oberoesterreich :
    zeile .oberoesterreich =
      ⟨some .leineOderMaulkorb, 6, .stunden 6, .summe 72500000, .werktage 5, .ueberWochen 12⟩ := by
  decide

/-- Salzburg. -/
theorem uebersicht_hunde_salzburg :
    zeile .salzburg = ⟨some .keine, 0, .stunden 2, .summe 72500000, .wochen 1, .ueberWochen 12⟩ := by
  decide

/-- Steiermark. -/
theorem uebersicht_hunde_steiermark :
    zeile .steiermark = ⟨some .leineOderMaulkorb, 0, .stunden 4, .summe 72500000, .wochen 4, .ueberMonate 3⟩ := by
  decide

/-- Tirol. -/
theorem uebersicht_hunde_tirol :
    zeile .tirol = ⟨some .leineOderMaulkorb, 0, .einheiten 3, .ohneSumme, .wochen 1, .ueberMonate 3⟩ := by
  decide

/-- Kärnten. -/
theorem uebersicht_hunde_kaernten :
    zeile .kaernten = ⟨some .leineOderMaulkorb, 0, .nichtGeregelt, .nichtGeregelt, .monate 1, .ueberMonate 3⟩ := by
  decide

/-- Burgenland. -/
theorem uebersicht_hunde_burgenland :
    zeile .burgenland =
      ⟨some .keine, 0, .nurAuffaellig, .nurAuffaellig 75000000, .wochen 2, .ueberWochen 12⟩ := by
  decide

/-- Vorarlberg. -/
theorem uebersicht_hunde_vorarlberg :
    zeile .vorarlberg = ⟨some .keine, 15, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .ohne⟩ := by
  decide

/-- Befund: In sechs Ländern genügt für den gewöhnlichen Hund eines von beiden, in Salzburg, Burgenland und
    Vorarlberg gibt es dort keine allgemeine Leinenpflicht. -/
theorem leine_oder_maulkorb_sechs_laender :
    ∀ l : Bundesland, sicherung (Hundehaltung.leineImOrtPflichtErfuellt stichtag l) =
      some (match l with
        | .wien | .niederoesterreich | .oberoesterreich | .steiermark | .tirol | .kaernten => .leineOderMaulkorb
        | .salzburg | .burgenland | .vorarlberg => .keine) := by
  intro l
  cases l <;> decide

/-! ## Zweite Tabelle: Abgabe, Anzahl, Führen -/

/-- Die Hundeabgabe nach dem Landesgesetz. -/
inductive Abgabe where
  /-- Das Landesgesetz nennt dieses Alter. -/
  | ab (a : GemeindeAbg.Hundeabgabe.Alter)
  /-- Kein Landesgesetz gefunden. -/
  | keinLandesgesetz
  deriving DecidableEq, Repr

/-- Die Höchstzahl an Hunden. -/
inductive Anzahl where
  /-- Mehr als so viele Hunde nur mit Bewilligung. -/
  | bewilligungUeber (n : Nat)
  /-- Höchstens so viele je Haushalt, davon höchstens so viele aus den Listen oder auffällige. -/
  | haushalt (gesamt liste : Nat)
  /-- Eine Person führt höchstens so viele große Hunde gleichzeitig. -/
  | grosseGleichzeitig (n : Nat)
  /-- Höchstens so viele. -/
  | hoechstens (n : Nat)
  /-- Im Landesgesetz keine Höchstzahl. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Abgabe je Land (Wien: Alter nach § 2 `HAG`, für alle Hunde nach § 2 der Verordnung des Gemeinderates). -/
def abgabe : Bundesland → Abgabe
  | .wien =>
      if HAG.Hundeabgabe.hundAbgabepflichtig 3 = false ∧ HAG.Hundeabgabe.hundAbgabepflichtig 4 = true then
        .ab (.ueberMonate 3)
      else .keinLandesgesetz
  | .niederoesterreich => .ab (GemeindeAbg.Hundeabgabe.alterAbgabe .niederoesterreich)
  | .burgenland => .ab (GemeindeAbg.Hundeabgabe.alterAbgabe .burgenland)
  | .kaernten => .ab (GemeindeAbg.Hundeabgabe.alterAbgabe .kaernten)
  | .steiermark => .ab (GemeindeAbg.Hundeabgabe.alterAbgabe .steiermark)
  | .tirol => .ab (GemeindeAbg.Hundeabgabe.alterAbgabe .tirol)
  | .oberoesterreich => .ab (GemeindeAbg.Hundeabgabe.alterAbgabe .oberoesterreich)
  | .salzburg =>
      match GemeindeAbg.Hundeabgabe.abgabe .salzburg GemeindeAbg.Hundeabgabe.familienhund 0 0 with
      | .keinLandesgesetzGefunden => .keinLandesgesetz
      | _ => .ab .nichtGenannt
  | .vorarlberg =>
      match GemeindeAbg.Hundeabgabe.abgabe .vorarlberg GemeindeAbg.Hundeabgabe.familienhund 0 0 with
      | .keinLandesgesetzGefunden => .keinLandesgesetz
      | _ => .ab .nichtGenannt

/-- Die Befreiungsgründe (Wien: Verordnung des Gemeinderates). -/
def befreit : Bundesland → List GemeindeAbg.Hundeabgabe.Grund
  | .wien => HAG.Hundeabgabe.befreiungenVerordnung
  | .niederoesterreich => GemeindeAbg.Hundeabgabe.befreiungen .niederoesterreich
  | .burgenland => GemeindeAbg.Hundeabgabe.befreiungen .burgenland
  | .kaernten => GemeindeAbg.Hundeabgabe.befreiungen .kaernten
  | .steiermark => GemeindeAbg.Hundeabgabe.befreiungen .steiermark
  | .tirol => GemeindeAbg.Hundeabgabe.befreiungen .tirol
  | .oberoesterreich => GemeindeAbg.Hundeabgabe.befreiungen .oberoesterreich
  | .salzburg => GemeindeAbg.Hundeabgabe.befreiungen .salzburg
  | .vorarlberg => GemeindeAbg.Hundeabgabe.befreiungen .vorarlberg

/-- Höchstzahl aus einem Eintrag des Landesmoduls. -/
def zahlOderNichts : Geregelt Nat → Anzahl
  | .wert n => .hoechstens n
  | .schweigt _ => .keine

/-- Die Höchstzahl je Land. -/
def anzahl : Bundesland → Anzahl
  | .niederoesterreich =>
      if NOeHHG.Gefaehrlichkeit.verstossAbs1 (List.replicate 5 ⟨24, false⟩) false = false ∧
          NOeHHG.Gefaehrlichkeit.verstossAbs1 (List.replicate 6 ⟨24, false⟩) false = true ∧
          NOeHHG.Gefaehrlichkeit.verstossAbs2 (List.replicate 2 ⟨24, true⟩) false = false ∧
          NOeHHG.Gefaehrlichkeit.verstossAbs2 (List.replicate 3 ⟨24, true⟩) false = true then .haushalt 5 2
      else .keine
  | .burgenland => .bewilligungUeber BgldLSG.Hundehaltung.hoechstzahlOhneBewilligung
  | .oberoesterreich => .grosseGleichzeitig OoeHHG.Hundehaltung.grosseHundeGleichzeitig
  | .wien => zahlOderNichts WrTHG.Leinenpflicht.hoechstzahl
  | .kaernten => zahlOderNichts KtnLSiG.Hundehaltung.hoechstzahl
  | .salzburg => zahlOderNichts SbgLSG.Hundehaltung.hoechstzahl
  | .steiermark => zahlOderNichts StLSG.Hundekunde.hoechstzahl
  | .tirol => zahlOderNichts TirLPG.Hundehaltung.hoechstzahl
  | .vorarlberg => zahlOderNichts VbgLSG.Hundehaltung.hoechstzahl

/-- Für wen ein Mindestalter gilt. -/
inductive Mindestalter where
  /-- Für jedes Halten. -/
  | halten (n : Nat)
  /-- Zur Zulassung zur Hundeführscheinprüfung. -/
  | fuehrschein (n : Nat)
  /-- Zum Halten auffälliger Hunde. -/
  | auffaellig (n : Nat)
  /-- Gefährliche Hunde nur für Eigenberechtigte (volljährig). -/
  | gefaehrlichEigenberechtigt
  /-- In den gelesenen Bestimmungen keines. -/
  | keines
  deriving DecidableEq, Repr

/-- Kein Mindestalter nach dem Landesmodul. -/
def alterOderNichts : Geregelt Nat → Mindestalter
  | .wert n => .halten n
  | .schweigt _ => .keines

/-- Das Mindestalter je Land. -/
def mindestalter : Bundesland → Mindestalter
  | .wien =>
      if WrTHG.Hundefuehrschein.zulassung 15 true = false ∧ WrTHG.Hundefuehrschein.zulassung 16 true = true then
        .fuehrschein 16
      else .keines
  | .oberoesterreich => .halten OoeHHG.Hundehaltung.mindestalterHalter
  | .burgenland => .auffaellig BgldLSG.Hundehaltung.mindestalterAuffaellig
  | .salzburg => if SbgLSG.Hundehaltung.gefaehrlichNurEigenberechtigt then .gefaehrlichEigenberechtigt else .keines
  | .niederoesterreich => alterOderNichts NOeHHG.Fuehren.mindestalter
  | .kaernten => alterOderNichts KtnLSiG.Hundehaltung.mindestalter
  | .steiermark => alterOderNichts StLSG.Hundekunde.mindestalter
  | .tirol => alterOderNichts TirLPG.Hundehaltung.mindestalter
  | .vorarlberg => alterOderNichts VbgLSG.Hundehaltung.mindestalter

/-- Die zweite Tabelle: eine Zeile je Land. -/
structure Zeile2 where
  /-- Abgabe. -/
  abgabe : Abgabe
  /-- Befreiungen. -/
  befreit : List GemeindeAbg.Hundeabgabe.Grund
  /-- Höchstzahl. -/
  anzahl : Anzahl
  /-- Mindestalter. -/
  mindestalter : Mindestalter
  deriving DecidableEq, Repr

/-- Die zweite Zeile eines Landes. -/
def zeile2 (l : Bundesland) : Zeile2 := ⟨abgabe l, befreit l, anzahl l, mindestalter l⟩

/-- Wien. -/
theorem uebersicht_abgabe_wien :
    zeile2 .wien = ⟨.ab (.ueberMonate 3),
      [.blindenOderHilflose, .assistenz, .therapie, .rettungshund, .tierheimUebernahme, .tierschutzverein,
       .tierhaendler, .verwaltung, .voelkerrecht], .keine, .fuehrschein 16⟩ := by
  decide

/-- Niederösterreich. -/
theorem uebersicht_abgabe_niederoesterreich :
    zeile2 .niederoesterreich = ⟨.ab (.ueberMonate 3),
      [.blindenOderHilflose, .diensthundBund, .diensthundOeffentlich, .sonstigerNutzhundNoe, .tierheim],
      .haushalt 5 2, .keines⟩ := by
  decide

/-- Oberösterreich. -/
theorem uebersicht_abgabe_oberoesterreich :
    zeile2 .oberoesterreich = ⟨.ab .nichtGenannt,
      [.diensthundOeffentlich, .assistenz, .bewachungsunternehmen, .tierheim], .grosseGleichzeitig 2, .halten 16⟩ := by
  decide

/-- Salzburg. -/
theorem uebersicht_abgabe_salzburg :
    zeile2 .salzburg = ⟨.keinLandesgesetz, [], .keine, .gefaehrlichEigenberechtigt⟩ := by
  decide

/-- Steiermark. -/
theorem uebersicht_abgabe_steiermark :
    zeile2 .steiermark = ⟨.ab (.ueberMonate 3),
      [.diensthundOeffentlich, .forstJagdschutz, .blindenOderHilflose, .assistenz, .therapie,
       .bewachungsunternehmen, .tierheim], .keine, .keines⟩ := by
  decide

/-- Tirol. -/
theorem uebersicht_abgabe_tirol :
    zeile2 .tirol = ⟨.ab (.ueberMonate 3), [.assistenz], .keine, .keines⟩ := by
  decide

/-- Kärnten. -/
theorem uebersicht_abgabe_kaernten :
    zeile2 .kaernten = ⟨.ab (.ueberMonate 3), [.assistenz, .diensthundBund], .keine, .keines⟩ := by
  decide

/-- Burgenland. -/
theorem uebersicht_abgabe_burgenland :
    zeile2 .burgenland = ⟨.ab (.abWochen 6), [.blindenOderHilflose, .diensthundBund, .therapie],
      .bewilligungUeber 4, .auffaellig 18⟩ := by
  decide

/-- Vorarlberg. -/
theorem uebersicht_abgabe_vorarlberg :
    zeile2 .vorarlberg = ⟨.keinLandesgesetz, [], .keine, .keines⟩ := by
  decide

/-- In Wien genügt an Orten mit Menschenansammlungen die Leine nicht (§ 5 Abs 4). -/
theorem wien_menschenansammlung_maulkorb :
    WrTHG.Leinenpflicht.verletzt {} { oeffentlicherOrt := true, menschenansammlung := true } ⟨false, true⟩ = [4] ∧
    WrTHG.Leinenpflicht.verletzt {} { oeffentlicherOrt := true, menschenansammlung := true } ⟨true, false⟩ = [] := by
  decide

/-! ## Bund und gefährliche Hunde -/

/-- Bundesrecht: der Kurs vor der Anschaffung dauert mindestens vier Stunden, Chip bis zum dritten
    Lebensmonat, Meldung in der Heimtierdatenbank binnen eines Monats. -/
theorem uebersicht_hunde_bund :
    Hundehaltung.bundesKursMinuten = 240 ∧
    TSchG.Hundehaltung.sachkunde ⟨2026, 7, 1⟩ 4 = .erfuellt ∧
    TSchG.Hundehaltung.sachkunde ⟨2026, 7, 1⟩ 3 = .nichtErfuellt := by
  decide

/-- Listenhunde: beide Sicherungen in Wien, Niederösterreich und (spezielle Rassen ab zwölf Monaten)
    Oberösterreich. -/
theorem uebersicht_listenhunde_beides :
    sicherung (Hundehaltung.listenhundVerstoss .wien · · |>.map (!·)) = some .leineUndMaulkorb ∧
    sicherung (Hundehaltung.listenhundVerstoss .niederoesterreich · · |>.map (!·)) = some .leineUndMaulkorb ∧
    sicherung (Hundehaltung.listenhundVerstoss .oberoesterreich · · |>.map (!·)) = some .leineUndMaulkorb := by
  decide

end AustrianLawLean.Hundehaltung.Uebersicht
