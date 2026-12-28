import AustrianLawLean.SPG.DiagrammFingerabdruecke
import AustrianLawLean.NRWO.Wahlrecht
import AustrianLawLean.NRWO.Wahlkarte
import AustrianLawLean.NRWO.Wahlvorschlag
import AustrianLawLean.NRWO.Ausschluss

/-!
# Entscheidungsbäume ‚Darf ich wählen?‘ und ‚Darf ich kandidieren?‘ (Nationalrat)

Zwei Bäume zu §§ 21, 22, 24, 25, 38 und 41 NRWO. Der Ausschluss vom Wahlrecht (§ 22) und der Ausschluss von der Wählbarkeit (§ 41) sind
getrennte Fragen. Beide Bäume stimmen mit den Modellen überein (`waehlen_baum_wie_modell`, `kandidieren_baum_wie_modell`).
Was unbekannt ist, führt aus dem Baum hinaus zu `none`.

## Befunde

* **Befund:** Wer mit 16 oder 17 wählen darf, darf nicht kandidieren (`kandidieren_baum_beispiele`).
* **Befund:** Ein Ausschluss von der Wählbarkeit nimmt das Wahlrecht nicht: Wer nur nach § 41 ausgeschlossen ist, wählt
  (`ausschluss_getrennt`).
* **Befund:** Endet der Ausschluss vom Wahlrecht erst nach dem Stichtag, kann man bis zum Ende des Einsichtszeitraums noch die
  Aufnahme in das Wählerverzeichnis begehren (`aufnahme_nach_stichtag`).
* **Befund:** Die sechs Monate des § 41 laufen nicht ab dem Urteil, sondern erst ab dem Ende der Strafe samt vorbeugender
  Maßnahmen; wer noch in Haft ist, ist nicht wählbar (`noch_in_haft_nicht_waehlbar`).
* **Befund:** Ohne Eintragung im Wählerverzeichnis kann man nicht wählen, obwohl man wahlberechtigt ist (`ohne_verzeichnis`).

## Nicht modelliert

* Ob die Verurteilung das Strafmaß des § 41 Abs 1 Z 1 bis 3 erreicht und auf welche Taten die heutige Fassung anzuwenden ist;
  siehe `NRWO.Wahlvorschlag`. Der Widerruf der bedingten Nachsicht (§ 41 Abs 2 Satz 2) steht auf der Seite.

* Ob ein Gericht den Ausschluss ausgesprochen hat; siehe `NRWO.Ausschluss`.
* Die Fristen für Berichtigungsantrag, Antrag auf Eintragung in die Wählerevidenz und Wahlkarte; siehe `NRWO.Waehlerverzeichnis`,
  `WEviG.Eintragung` und `NRWO.Wahlkarte`.
* Die besondere Wahlbehörde für Menschen, die nicht ins Wahllokal kommen können (§ 38 Abs 2); sie steht im Text des Kastens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 22, 24, 25, 38, 41 NRWO als Entscheidungsbäume | `waehlen_baum_wie_modell`, `kandidieren_baum_wie_modell`, `aufnahme_nach_stichtag`, `noch_in_haft_nicht_waehlbar`

set_option autoImplicit false

namespace AustrianLawLean.NRWO.DiagrammWahlrecht

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open SPG.DiagrammFingerabdruecke (Frage Baum auswerten ohneDoppelte knoten antwortenHabenPfeil)

def nrwo21 : String := "NOR40245532"
def nrwo22 : String := "NOR40129345"
def nrwo24 : String := "NOR40250823"
def nrwo38 : String := "NOR40250833"
def nrwo41 : String := "NOR40254279"
/-- Art 26 B-VG. -/
def bvg26 : String := "NOR40188240"

/-! ## Wählen -/

/-- Was man über eine Person wissen muss, die wählen will. -/
structure Waehler where
  staatsbuergerAmStichtag : Bool
  alterAmWahltag : Nat
  /-- Vom Gericht nach § 22 vom Wahlrecht ausgeschlossen, und der Ausschluss hatte am Stichtag noch nicht geendet. -/
  ausgeschlossen : Wertung
  /-- § 22 Abs 2 Satz 2: Kann noch die Aufnahme begehrt werden? Kommt aus `NRWO.Ausschluss.aufnahmeBegehrbar`. -/
  aufnahme : Wertung
  imWaehlerverzeichnis : Bool
  hauptwohnsitzImAusland : Bool
  /-- Voraussichtlich am Wahltag verhindert, ins zuständige Wahllokal zu gehen (§ 38 Abs 1). -/
  verhindert : Bool
  deriving DecidableEq, Repr

structure LageW where
  staatsbuerger : Wertung
  sechzehn : Wertung
  ausgeschlossen : Wertung
  aufnahme : Wertung
  verzeichnis : Wertung
  ausland : Wertung
  verhindert : Wertung
  deriving DecidableEq, Repr

def lageW (w : Waehler) : LageW where
  staatsbuerger := ofBool w.staatsbuergerAmStichtag
  sechzehn := ofBool (decide (16 ≤ w.alterAmWahltag))
  ausgeschlossen := w.ausgeschlossen
  aufnahme := w.aufnahme
  verzeichnis := ofBool w.imWaehlerverzeichnis
  ausland := ofBool w.hauptwohnsitzImAusland
  verhindert := ofBool w.verhindert

inductive BlattW where
  | keineStaatsbuergerschaft
  | zuJung
  | ausgeschlossen
  | aufnahmeBegehren
  | auslandEintragen
  | berichtigen
  | wahlkarte
  | wahllokal
  deriving DecidableEq, Repr

def fragStaatsW : Frage LageW := ⟨"w-staat", "Sind Sie am Stichtag (82 Tage vor\nder Wahl) österreichische\nStaatsbürgerin oder Staatsbürger?", LageW.staatsbuerger, nrwo21⟩
def frag16 : Frage LageW := ⟨"w-16", "Sind Sie spätestens am\nWahltag 16 Jahre alt?", LageW.sechzehn, nrwo21⟩
def fragAus22 : Frage LageW := ⟨"w-ausschluss", "Hat ein Gericht Sie vom Wahlrecht\nausgeschlossen, und war der Ausschluss\nam Stichtag noch nicht zu Ende? (§ 22)", LageW.ausgeschlossen, nrwo22⟩
def fragAufnahme : Frage LageW := ⟨"w-ende", "Ist der Ausschluss inzwischen zu Ende,\nund läuft die Einsicht in das\nWählerverzeichnis noch?", LageW.aufnahme, nrwo22⟩
def fragVerzeichnis : Frage LageW := ⟨"w-verzeichnis", "Stehen Sie im Wählerverzeichnis?\nEs liegt ab dem 61. Tag vor der\nWahl zur Einsicht auf.", LageW.verzeichnis, nrwo24⟩
def fragAusland : Frage LageW := ⟨"w-ausland", "Haben Sie Ihren Hauptwohnsitz\nim Ausland?", LageW.ausland, nrwo24⟩
def fragVerhindert : Frage LageW := ⟨"w-verhindert", "Können Sie am Wahltag voraussichtlich\nnicht in Ihr Wahllokal gehen? (Etwa\nAusland, Reise oder Krankheit.)", LageW.verhindert, nrwo38⟩

def baumW : Baum LageW BlattW :=
  .frage fragStaatsW
    (.frage frag16
      (.frage fragAus22 (.frage fragAufnahme (.blatt .aufnahmeBegehren) (.blatt .ausgeschlossen))
        (.frage fragVerzeichnis
          (.frage fragVerhindert (.blatt .wahlkarte) (.blatt .wahllokal))
          (.frage fragAusland (.blatt .auslandEintragen) (.blatt .berichtigen))))
      (.blatt .zuJung))
    (.blatt .keineStaatsbuergerschaft)

/-- Die Person nach dem Modell der §§ 21 ff; nur bei feststehendem Ausschluss oder Nichtausschluss. -/
def Waehler.person (w : Waehler) (ausgeschlossen : Bool) : Wahlrecht.Person :=
  ⟨w.staatsbuergerAmStichtag, w.alterAmWahltag, ausgeschlossen⟩

/-- **Satz:** Der Baum endet genau dann bei Wahlkarte oder Wahllokal, wenn die Person nach dem Modell wahlberechtigt ist (§ 21,
    Ausschluss feststehend verneint) und im Verzeichnis steht; bei der Wahlkarte besteht dann der Anspruch nach § 38. -/
theorem waehlen_baum_wie_modell (w : Waehler) :
    (auswerten (lageW w) baumW = some .wahlkarte ↔
      w.ausgeschlossen = nein ∧ Wahlrecht.wahlberechtigt (w.person false) = true ∧ w.imWaehlerverzeichnis = true ∧
        Wahlkarte.anspruch w.verhindert false false false = true) ∧
    (auswerten (lageW w) baumW = some .wahllokal ↔
      w.ausgeschlossen = nein ∧ Wahlrecht.wahlberechtigt (w.person false) = true ∧ w.imWaehlerverzeichnis = true ∧ w.verhindert = false) := by
  obtain ⟨s, a, x, y, v, l, h⟩ := w
  by_cases h16 : 16 ≤ a <;> cases s <;> cases x <;> cases y <;> cases v <;> cases l <;> cases h <;>
    simp [baumW, auswerten, fragStaatsW, frag16, fragAus22, fragAufnahme, fragVerzeichnis, fragAusland, fragVerhindert, lageW, ofBool,
      Waehler.person, Wahlrecht.wahlberechtigt, Wahlkarte.anspruch, h16]

/-- **Befund:** Ohne Eintragung kann man nicht wählen, obwohl man wahlberechtigt ist: Der Baum führt zum Berichtigungsantrag, für
    Menschen mit Hauptwohnsitz im Ausland zur Eintragung in die Wählerevidenz. -/
theorem ohne_verzeichnis :
    let w : Waehler := ⟨true, 30, nein, nein, false, false, false⟩
    Wahlrecht.wahlberechtigt (w.person false) = true ∧ auswerten (lageW w) baumW = some .berichtigen ∧
      auswerten (lageW { w with hauptwohnsitzImAusland := true }) baumW = some .auslandEintragen := by
  decide

/-- **Satz:** Die Grenzen der Fragen: 15 Jahre reichen nicht, 16 schon; ein offener Ausschluss führt aus dem Baum hinaus. -/
theorem waehlen_grenzen :
    [(⟨true, 15, nein, nein, true, false, false⟩ : Waehler), ⟨true, 16, nein, nein, true, false, false⟩,
      ⟨false, 30, nein, nein, true, false, false⟩, ⟨true, 30, ja, nein, false, false, false⟩, ⟨true, 30, offen, nein, true, false, false⟩,
      ⟨true, 30, ja, offen, false, false, false⟩, ⟨true, 30, nein, nein, true, false, true⟩].map (fun w => auswerten (lageW w) baumW) =
      [some .zuJung, some .wahllokal, some .keineStaatsbuergerschaft, some .ausgeschlossen, none, none, some .wahlkarte] := by
  decide

/-- **Befund:** § 22 Abs 2 Satz 2: Endet der Ausschluss nach dem Stichtag (Tag 100) und läuft die Einsicht noch (bis Tag 130),
    so führt der Baum zum Aufnahmebegehren; nach dem Ende der Einsicht und solange der Ausschluss dauert, nicht. -/
theorem aufnahme_nach_stichtag :
    let w (tag : Nat) (erledigt : Option Nat) : Waehler :=
      ⟨true, 30, ja, Ausschluss.aufnahmeBegehrbar 100 130 erledigt tag, false, false, false⟩
    auswerten (lageW (w 120 (some 110))) baumW = some .aufnahmeBegehren ∧
      auswerten (lageW (w 131 (some 110))) baumW = some .ausgeschlossen ∧
      auswerten (lageW (w 120 (some 90))) baumW = some .ausgeschlossen ∧
      auswerten (lageW (w 120 none)) baumW = none := by
  decide

/-! ## Kandidieren -/

/-- Was man über eine Person wissen muss, die kandidieren will. -/
structure Kandidat where
  staatsbuergerAmStichtag : Bool
  alterAmWahltag : Nat
  /-- Nach § 22 vom Wahlrecht ausgeschlossen. -/
  ausgeschlossenWahlrecht : Wertung
  /-- § 41 Abs 1 Z 1 bis 3: eine solche Verurteilung liegt vor. -/
  verurteilt : Wertung
  /-- § 41 Abs 2 Satz 1: Rechtsfolgen ausgeschlossen, erloschen oder nachgesehen. -/
  rechtsfolgenWeg : Wertung
  /-- § 41 Abs 1 letzter Satz: seit dem Beginn der Frist sind mehr als sechs Monate vergangen. -/
  fristUm : Wertung
  deriving DecidableEq, Repr

structure LageK where
  staatsbuerger : Wertung
  achtzehn : Wertung
  aus22 : Wertung
  verurteilt : Wertung
  rechtsfolgenWeg : Wertung
  fristUm : Wertung
  deriving DecidableEq, Repr

def ofOption : Option Bool → Wertung
  | none => offen
  | some b => ofBool b

def lageK (k : Kandidat) : LageK where
  staatsbuerger := ofBool k.staatsbuergerAmStichtag
  achtzehn := ofBool (decide (18 ≤ k.alterAmWahltag))
  aus22 := k.ausgeschlossenWahlrecht
  verurteilt := k.verurteilt
  rechtsfolgenWeg := k.rechtsfolgenWeg
  fristUm := k.fristUm

/-- Die Antworten zu § 41, abgeleitet aus der Verurteilung im Modell, am Tag `am`. -/
def ausVerurteilung (v : Wahlvorschlag.Verurteilung) (am : Grundlagen.Datum) : Wertung × Wertung × Wertung :=
  (if v.vorsatzOffizialdelikt then ofOption (Wahlvorschlag.schwelleErreicht (Grundlagen.Datum.le Wahlvorschlag.korruptionAb am) v) else nein,
    ofBool v.rechtsfolgenAusgeschlossen,
    ofOption ((Wahlvorschlag.nochAusgeschlossen v.fristbeginn am).map (!·)))

inductive BlattK where
  | keineStaatsbuergerschaft
  | zuJung
  | ausschlussWahlrecht
  | ausschlussWaehlbarkeit
  | waehlbar
  deriving DecidableEq, Repr

def fragStaatsK : Frage LageK := ⟨"k-staat", "Sind Sie am Stichtag (82 Tage vor\nder Wahl) österreichische\nStaatsbürgerin oder Staatsbürger?", LageK.staatsbuerger, nrwo41⟩
def frag18 : Frage LageK := ⟨"k-18", "Sind Sie spätestens am\nWahltag 18 Jahre alt?", LageK.achtzehn, nrwo41⟩
def fragK22 : Frage LageK := ⟨"k-wahlrecht", "Sind Sie vom Wahlrecht\nausgeschlossen? (§ 22)", LageK.aus22, nrwo22⟩
def fragK41 : Frage LageK := ⟨"k-waehlbarkeit", "Wurden Sie wegen einer vorsätzlichen,\nvon Amts wegen verfolgten Tat\nrechtskräftig verurteilt zu mehr als\n6 Monaten unbedingter oder mehr als\n1 Jahr bedingter Haft (bei\nKorruption: mehr als 6 Monate)?", LageK.verurteilt, nrwo41⟩
def fragFolgen : Frage LageK := ⟨"k-folgen", "Sind die Rechtsfolgen ausgeschlossen,\nerloschen oder nachgesehen (etwa bei\nmanchen Jugendstraftaten)? (§ 41 Abs 2)", LageK.rechtsfolgenWeg, nrwo41⟩
def fragFrist : Frage LageK := ⟨"k-frist", "Sind seit dem Ende der Strafe samt\nvorbeugender Maßnahmen schon mehr als\n6 Monate vergangen? (Ganz bedingt\noder nur durch Vorhaft verbüßt: seit\nder Rechtskraft.)", LageK.fristUm, nrwo41⟩

def baumK : Baum LageK BlattK :=
  .frage fragStaatsK
    (.frage frag18
      (.frage fragK22 (.blatt .ausschlussWahlrecht)
        (.frage fragK41
          (.frage fragFolgen (.blatt .waehlbar)
            (.frage fragFrist (.blatt .waehlbar) (.blatt .ausschlussWaehlbarkeit)))
          (.blatt .waehlbar)))
      (.blatt .zuJung))
    (.blatt .keineStaatsbuergerschaft)

/-- Die Antworten zu § 41 als eine Aussage: `some true` ausgeschlossen, `none` unbekannt. -/
def Kandidat.ausgeschlossen41 (k : Kandidat) : Option Bool :=
  match k.verurteilt, k.rechtsfolgenWeg, k.fristUm with
  | nein, _, _ => some false
  | ja, ja, _ => some false
  | ja, nein, ja => some false
  | ja, nein, nein => some true
  | _, _, _ => none

/-- **Satz:** Der Baum endet genau dann bei ‚wählbar‘, wenn beide Modelle zustimmen: Art 26 Abs 4 B-VG (mit feststehend
    verneintem Ausschluss vom Wahlrecht) und § 41 (mit feststehend verneintem Ausschluss von der Wählbarkeit). -/
theorem kandidieren_baum_wie_modell (k : Kandidat) :
    auswerten (lageK k) baumK = some .waehlbar ↔
      k.ausgeschlossenWahlrecht = nein ∧
      Wahlrecht.waehlbar ⟨k.staatsbuergerAmStichtag, k.alterAmWahltag, false⟩ = true ∧
      Wahlvorschlag.waehlbar k.staatsbuergerAmStichtag k.alterAmWahltag k.ausgeschlossen41 = some true := by
  obtain ⟨s, a, x, y, z, f⟩ := k
  by_cases h18 : 18 ≤ a
  · have h16 : 16 ≤ a := by omega
    cases s <;> cases x <;> cases y <;> cases z <;> cases f <;>
      simp [baumK, auswerten, fragStaatsK, frag18, fragK22, fragK41, fragFolgen, fragFrist, lageK, ofBool,
        Wahlrecht.waehlbar, Wahlrecht.wahlberechtigt, Wahlvorschlag.waehlbar, Kandidat.ausgeschlossen41, h18, h16]
  · cases s <;> cases x <;> cases y <;> cases z <;> cases f <;>
      simp [baumK, auswerten, fragStaatsK, frag18, fragK22, fragK41, fragFolgen, fragFrist, lageK, ofBool,
        Wahlrecht.waehlbar, Wahlrecht.wahlberechtigt, Wahlvorschlag.waehlbar, Kandidat.ausgeschlossen41, h18]

/-- Eine Person, 30 Jahre, mit den Antworten zu § 41 aus der Verurteilung `v` am Tag `am`. -/
def Kandidat.mit (v : Wahlvorschlag.Verurteilung) (am : Grundlagen.Datum) : Kandidat :=
  let (a, b, c) := ausVerurteilung v am
  ⟨true, 30, nein, a, b, c⟩

/-- **Befund:** § 41 Abs 1 letzter Satz: Die Frist läuft erst ab dem Ende der Strafe. Seit dem Urteil (1. Jänner 2021) sind mehr
    als drei Jahre vergangen; wer noch in Haft ist, ist trotzdem nicht wählbar, wie `Wahlvorschlag.ausschlussWaehlbarkeit`.
    Nach Ende der Strafe (1. März 2024) und sechs Monaten ist die Person wählbar; § 41 Abs 2 macht sie sofort wählbar. -/
theorem noch_in_haft_nicht_waehlbar :
    let haft : Wahlvorschlag.Verurteilung := { Wahlvorschlag.beispielUrteil with fristbeginn := none }
    Wahlvorschlag.ausschlussWaehlbarkeit haft ⟨2024, 4, 1⟩ = some true ∧
      auswerten (lageK (Kandidat.mit haft ⟨2024, 4, 1⟩)) baumK = some .ausschlussWaehlbarkeit ∧
      auswerten (lageK (Kandidat.mit Wahlvorschlag.beispielUrteil ⟨2024, 9, 2⟩)) baumK = some .waehlbar ∧
      auswerten (lageK (Kandidat.mit Wahlvorschlag.beispielUrteil ⟨2024, 8, 31⟩)) baumK = some .ausschlussWaehlbarkeit ∧
      auswerten (lageK (Kandidat.mit { haft with rechtsfolgenAusgeschlossen := true } ⟨2024, 4, 1⟩)) baumK = some .waehlbar := by
  decide

/-- **Satz:** Die Antworten an den Rändern: teilbedingt über sechs Monate und der Tag sechs Monate nach Fristbeginn sind offen,
    ohne Vorsatzdelikt liegt keine solche Verurteilung vor; `ausgeschlossen41` für jede Art von Antwort. -/
theorem verurteilung_antworten :
    let v := Wahlvorschlag.beispielUrteil
    ausVerurteilung { v with teilbedingt := true } ⟨2024, 4, 1⟩ = (offen, nein, nein) ∧
      ausVerurteilung v ⟨2024, 9, 1⟩ = (ja, nein, offen) ∧
      ausVerurteilung { v with vorsatzOffizialdelikt := false } ⟨2024, 9, 2⟩ = (nein, nein, ja) ∧
      ausVerurteilung { v with bedingt := true, korruption := true } ⟨2024, 4, 1⟩ = (ja, nein, nein) ∧
      ausVerurteilung { v with bedingt := true, korruption := true } ⟨2023, 8, 31⟩ = (nein, nein, nein) ∧
      (ausVerurteilung { v with bedingt := true, korruption := true } ⟨2023, 9, 1⟩).1 = ja ∧
      [(ja, nein, nein), (ja, nein, ja), (ja, ja, nein), (nein, nein, nein), (offen, nein, nein), (ja, offen, ja), (ja, nein, offen)].map
        (fun (a, b, c) => (⟨true, 30, nein, a, b, c⟩ : Kandidat).ausgeschlossen41) =
        [some true, some false, some false, some false, none, none, none] := by
  decide

/-- **Satz:** 17 Jahre reichen nicht, 18 schon; Staatsbürgerschaft, die Ausschlüsse und Unbekanntes wie im Bild. -/
theorem kandidieren_baum_beispiele :
    [(⟨true, 17, nein, nein, nein, nein⟩ : Kandidat), ⟨true, 18, nein, nein, nein, nein⟩, ⟨false, 30, nein, nein, nein, nein⟩,
      ⟨true, 30, ja, nein, nein, nein⟩, ⟨true, 30, nein, ja, nein, nein⟩, ⟨true, 30, nein, ja, ja, nein⟩, ⟨true, 30, nein, ja, nein, ja⟩,
      ⟨true, 30, offen, nein, nein, nein⟩, ⟨true, 30, nein, offen, nein, nein⟩, ⟨true, 30, nein, ja, offen, ja⟩,
      ⟨true, 30, nein, ja, nein, offen⟩].map (fun k => auswerten (lageK k) baumK) =
      [some .zuJung, some .waehlbar, some .keineStaatsbuergerschaft, some .ausschlussWahlrecht, some .ausschlussWaehlbarkeit,
        some .waehlbar, some .waehlbar, none, none, none, none] := by
  decide

/-- **Befund:** Wer nur von der Wählbarkeit ausgeschlossen ist, darf trotzdem wählen. -/
theorem ausschluss_getrennt :
    auswerten (lageK ⟨true, 30, nein, ja, nein, nein⟩) baumK = some .ausschlussWaehlbarkeit ∧
      auswerten (lageW ⟨true, 30, nein, nein, true, false, false⟩) baumW = some .wahllokal := by
  decide

/-! ## Die Zeichnungen -/

def BlattW.text : BlattW → String
  | .keineStaatsbuergerschaft => "Nein. Zum Nationalrat wählen\nnur Österreicherinnen und\nÖsterreicher."
  | .zuJung => "Nein. Sie sind am Wahltag\nnoch nicht 16."
  | .ausgeschlossen => "Nein. Endet der Ausschluss nach dem\nStichtag, beantragen Sie bis zum Ende\nder Einsichtsfrist die Aufnahme\nins Wählerverzeichnis."
  | .aufnahmeBegehren => "Jetzt noch nicht. Beantragen Sie\nbis zum Ende der Einsichtsfrist die\nAufnahme ins Wählerverzeichnis."
  | .auslandEintragen => "Jetzt nicht. Beantragen Sie die\nEintragung in die Wählerevidenz, meist\nbei der Gemeinde Ihres letzten\nHauptwohnsitzes in Österreich.\n(Fristen beachten.)"
  | .berichtigen => "Jetzt nicht. Beantragen Sie in der\nEinsichtsfrist eine Berichtigung\nbei Ihrer Gemeinde."
  | .wahlkarte => "Ja. Beantragen Sie rechtzeitig eine\nWahlkarte (schriftlich: muss 4 Tage\nvor der Wahl eingelangt sein).\nAufs Wahlkuvert nichts schreiben."
  | .wahllokal => "Ja. Gehen Sie in Ihr Wahllokal\nund nehmen Sie einen Ausweis mit."

def BlattW.kennung : BlattW → String
  | .keineStaatsbuergerschaft => "wb-staat" | .zuJung => "wb-jung" | .ausgeschlossen => "wb-ausschluss" | .aufnahmeBegehren => "wb-aufnahme" | .auslandEintragen => "wb-ausland"
  | .berichtigen => "wb-berichtigen" | .wahlkarte => "wb-karte" | .wahllokal => "wb-lokal"

def BlattW.nor : BlattW → String
  | .keineStaatsbuergerschaft | .zuJung => nrwo21
  | .ausgeschlossen | .aufnahmeBegehren => nrwo22
  | .auslandEintragen | .berichtigen | .wahllokal => nrwo24
  | .wahlkarte => nrwo38

def BlattK.text : BlattK → String
  | .keineStaatsbuergerschaft => "Nein. Wählbar sind nur\nÖsterreicherinnen und\nÖsterreicher."
  | .zuJung => "Nein. Sie sind am Wahltag\nnoch nicht 18."
  | .ausschlussWahlrecht => "Nein. Wer nicht wählen darf,\nkann auch nicht gewählt werden."
  | .ausschlussWaehlbarkeit => "Nein, Sie sind nicht wählbar.\nWählen dürfen Sie aber."
  | .waehlbar => "Ja. Eine Partei muss Sie\nauf ihren Wahlvorschlag setzen,\nund Sie müssen zustimmen."

def BlattK.kennung : BlattK → String
  | .keineStaatsbuergerschaft => "kb-staat" | .zuJung => "kb-jung" | .ausschlussWahlrecht => "kb-wahlrecht"
  | .ausschlussWaehlbarkeit => "kb-waehlbarkeit" | .waehlbar => "kb-ja"

def BlattK.nor : BlattK → String
  | .ausschlussWahlrecht => bvg26
  | _ => nrwo41

def waehlenDiagramm : Diagramm where
  titel := "Darf ich den Nationalrat wählen?\nUnsicher bei einer Frage? Fragen Sie Ihre Gemeinde."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.NRWO.DiagrammWahlrecht `AustrianLawLean.NRWO.DiagrammWahlrecht.waehlen_baum_wie_modell
    (ohneDoppelte Frage.id baumW.fragen).map (fun f => knoten f.id f.text (if f.id == "w-staat" then .anfang else .zwischen) link f.nor) ++
    [BlattW.keineStaatsbuergerschaft, .zuJung, .ausgeschlossen, .aufnahmeBegehren, .auslandEintragen, .berichtigen, .wahlkarte, .wahllokal].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (baumW.kanten BlattW.kennung)

def kandidierenDiagramm : Diagramm where
  titel := "Darf ich für den Nationalrat kandidieren?\nUnsicher bei einer Frage? Fragen Sie die Wahlbehörde."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.NRWO.DiagrammWahlrecht `AustrianLawLean.NRWO.DiagrammWahlrecht.kandidieren_baum_wie_modell
    (ohneDoppelte Frage.id baumK.fragen).map (fun f => knoten f.id f.text (if f.id == "k-staat" then .anfang else .zwischen) link f.nor) ++
    [BlattK.keineStaatsbuergerschaft, .zuJung, .ausschlussWahlrecht, .ausschlussWaehlbarkeit, .waehlbar].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (baumK.kanten BlattK.kennung)

/-- **Satz:** Jede Antwort hat ihren Pfeil, und von jeder Frage gehen genau zwei aus. -/
theorem wahl_baum_antwort_hat_pfeil :
    antwortenHabenPfeil BlattW.kennung baumW waehlenDiagramm = true ∧ waehlenDiagramm.kanten.length = 14 ∧
      antwortenHabenPfeil BlattK.kennung baumK kandidierenDiagramm = true ∧ kandidierenDiagramm.kanten.length = 12 := by
  decide +kernel

/-- **Satz:** Jeder Kasten verweist auf die richtige Bestimmung. -/
theorem wahl_baum_fundstellen :
    (waehlenDiagramm.knoten ++ kandidierenDiagramm.knoten).map (fun k => (k.id, k.ris)) =
      [("w-staat", nrwo21), ("w-16", nrwo21), ("w-ausschluss", nrwo22), ("w-ende", nrwo22), ("w-verzeichnis", nrwo24), ("w-verhindert", nrwo38), ("w-ausland", nrwo24),
        ("wb-staat", nrwo21), ("wb-jung", nrwo21), ("wb-ausschluss", nrwo22), ("wb-aufnahme", nrwo22), ("wb-ausland", nrwo24), ("wb-berichtigen", nrwo24), ("wb-karte", nrwo38), ("wb-lokal", nrwo24),
        ("k-staat", nrwo41), ("k-18", nrwo41), ("k-wahlrecht", nrwo22), ("k-waehlbarkeit", nrwo41), ("k-folgen", nrwo41), ("k-frist", nrwo41),
        ("kb-staat", nrwo41), ("kb-jung", nrwo41), ("kb-wahlrecht", bvg26), ("kb-waehlbarkeit", nrwo41), ("kb-ja", nrwo41)].map
        (fun p => (p.1, risOderLeer p.2)) := by
  decide +kernel

/-- **Satz:** Beide Bilder sind wohlgeformt, haben einen Anfang, und jeder Kasten hat einen Link. -/
theorem wahl_baum_wohlgeformt :
    waehlenDiagramm.Wohlgeformt ∧ kandidierenDiagramm.Wohlgeformt ∧ alleKnotenVerlinkt waehlenDiagramm = true ∧
      alleKnotenVerlinkt kandidierenDiagramm = true ∧
      (waehlenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).length = 1 ∧
      (kandidierenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).length = 1 := by
  decide +kernel

end AustrianLawLean.NRWO.DiagrammWahlrecht
