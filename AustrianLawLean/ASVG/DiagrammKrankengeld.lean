import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.KrankengeldLuecken138

/-!
# Entscheidungsbaum ‚Krankengeld: ab wann, wie lange?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 138 (`NOR40276435`), § 139
(`NOR40276436`), § 143 (`NOR40206228`).

Zwei Bilder: (1) Ab wann und wie viel (§§ 138, 141, 143 ASVG, `NOR40276435`, `NOR40206228`), (2) wie lange (§ 139 ASVG, `NOR40276436`). Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.Krankengeld` und `ASVG.KrankengeldLuecken138`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Bei mehr als halber Lohnfortzahlung ruht das Krankengeld ganz, bei genau halber zur Hälfte (`kg_lohn_wie_modell`).
* **Befund:** Die Höchstdauer ist 52 Wochen nur mit mindestens sechs Versicherungsmonaten in den letzten zwölf und ohne die Schutzfristfälle, sonst 26 (`kg_dauer_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Die Schutzfrist-Fälle des § 122 Abs 2 Z 2 und 3 sind eine Frage an die Leserin.

## Nicht modelliert

Bemessungsgrundlage in Euro, Familienerhöhung, Satzungsregeln bis 78 Wochen (nur als Hinweis), Versagen und Ruhen aus anderen Gründen (§§ 142, 143 Abs 1 Z 4 bis 8), Selbstversicherte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Krankengeld als Entscheidungsbaum (§§ 138, 139, 141, 143 ASVG) | `kg_meldung_wie_modell`, `kg_lohn_wie_modell`, `kg_dauer_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammKrankengeld

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Was man zum Anspruch weiß. -/
structure Lage where
  /-- Zurzeit pflichtversichert (Job läuft, Arbeitslosengeld)? -/
  versichert : Wertung
  /-- Von Gesetzes wegen ausgeschlossen (§ 138 Abs 2)? -/
  ausgeschlossen : Wertung
  /-- Innerhalb einer Woche gemeldet (auch durch Arzt oder Spital)? -/
  gemeldet : Wertung
  /-- Weiter gezahltes Entgelt in Prozent. -/
  prozent : Option Nat

inductive Blatt where
  | jobWeg
  | ausgeschlossen
  | meldungZuSpaet
  | ruht
  | halb
  | voll
  | nachfragen
  deriving DecidableEq, Repr

def lKg (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Krankengeld (`AustrianLawLean.ASVG.Krankengeld ++ n)
def lKg8 (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.KrankengeldLuecken138 (`AustrianLawLean.ASVG.KrankengeldLuecken138 ++ n)

/-- Antwort 0: mehr als die Hälfte, 1: genau die Hälfte, 2: weniger, 3: unbekannt. -/
def lohnFrage : Baum Lage Blatt :=
  .frage { id := "lohn", text := "Wie viel Lohn zahlt der\nArbeitgeber jetzt weiter?", zahl := 4
           antwort := fun i => if i = 0 then "mehr als\ndie Hälfte" else if i = 1 then "genau die\nHälfte" else if i = 2 then "weniger\noder nichts" else "weiß nicht"
           wert := fun l => match l.prozent with
             | none => 3
             | some p => match Krankengeld.ruhen p with | .ganz => 0 | .zurHaelfte => 1 | .nein => 2
           nor := "NOR40206228", url := lKg `ruhen } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .ruht
    | ⟨1, _⟩ => .blatt .halb
    | ⟨2, _⟩ => .blatt .voll
    | ⟨_, _⟩ => .blatt .nachfragen

def anspruchBaum : Baum Lage Blatt :=
  .fragen2 "vers" "Sind Sie gerade versichert: Job läuft\noder Sie beziehen Arbeitslosengeld?" Lage.versichert "NOR40276435" (lKg8 `anspruchAusVersicherungen) .nachfragen
    (.fragen2 "aus" "Sind Sie ausgeschlossen? (Etwa Lehr-\nling ohne Entgelt, Pensionist, nur\nüber KBG oder Familienzeit versichert)" Lage.ausgeschlossen "NOR40276435" (lKg8 `anspruchAusVersicherungen) .nachfragen
      (.blatt .ausgeschlossen)
      (.fragen2 "meld" "Wurde die Arbeitsunfähigkeit binnen\neiner Woche gemeldet (von Ihnen,\nArzt oder Spital)?" Lage.gemeldet "NOR40206228" (lKg `ruhtWegenMeldungAm) .nachfragen
        lohnFrage (.blatt .meldungZuSpaet)))
    (.blatt .jobWeg)

def Blatt.kasten : Blatt → Kasten
  | .jobWeg => ⟨"job-weg", "Offen: Nach Job-Ende gibt es Kranken-\ngeld nur in kurzen Fristen (meist: krank\nin den ersten drei Wochen danach).\nSofort bei der Kasse melden.", .ende, "NOR40276435", lKg8 `anspruchAusVersicherungen⟩
  | .ausgeschlossen => ⟨"kg-aus", "Aus dieser Versicherung kein Kranken-\ngeld. Haben Sie einen zweiten Job, kann\nder zählen. Fragen Sie die Kasse.", .ende, "NOR40276435", lKg8 `asvg_zweite_versicherung_rettet⟩
  | .meldungZuSpaet => ⟨"spaet", "Krankengeld ruht bis zur Meldung.\nSofort melden. Gibt es gute Gründe\nfür die Verspätung, gibt es das Geld auch\nrückwirkend.", .ende, "NOR40206228", lKg `ruhtWegenMeldungAm⟩
  | .ruht => ⟨"ruht", "Jetzt kein Krankengeld (es ruht).\nEndet die Lohnzahlung oder sinkt sie\nauf höchstens die Hälfte, zahlt die\nKasse. Lange Krankheit: Kasse fragen.", .ende, "NOR40206228", lKg `ruhen⟩
  | .halb => ⟨"halb", "Halbes Krankengeld (ab dem 4. Tag):\n50 %, ab dem 43. Tag 60 % der Bemes-\nsungsgrundlage, davon die Hälfte.\nBei Bescheid-Ablehnung: 4 Wochen\nKlagefrist.", .ende, "NOR40206228", lKg `ruhen⟩
  | .voll => ⟨"voll", "Krankengeld ab dem 4. Tag: 50 %, ab\ndem 43. Tag 60 % der Bemessungs-\ngrundlage. Bei Ablehnung Bescheid\nverlangen, Klage binnen 4 Wochen.", .ende, "NOR40276435", lKg `tagessatz⟩
  | .nachfragen => ⟨"offen", "Offen: Melden Sie die Krankheit sofort\nund fragen Sie Ihre Krankenkasse.", .ende, "NOR40276435", lKg8 `anspruchAusVersicherungen⟩

/-! ## Zweites Bild: Wie lange? -/

/-- Lage zur Dauer. -/
structure LageD where
  /-- Versicherungsmonate in den letzten zwölf vor der Krankheit. -/
  monate : Option Nat
  /-- Nur noch wegen der Schutzfrist nach dem Ausscheiden anspruchsberechtigt (§ 122 Abs 2 Z 2 oder 3)? -/
  schutzfrist : Wertung

inductive BlattD where
  | w26
  | w52
  | offen
  deriving DecidableEq, Repr

def dauerBaum : Baum LageD BlattD :=
  .frage { id := "sechs", text := "Waren Sie in den 12 Monaten vor der\nKrankheit mindestens 6 Monate\nkrankenversichert?", zahl := 3
           antwort := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "weiß nicht"
           wert := fun l => match l.monate with | none => 2 | some m => if 6 ≤ m then 0 else 1
           nor := "NOR40276436", url := lKg `hoechstdauerWochen } fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "frist" "Sind Sie erst nach dem Job-Ende krank\ngeworden und nur über die 6-Wochen-\nSchutzfrist (oder § 21a AlVG)\nanspruchsberechtigt?" LageD.schutzfrist "NOR40276436" (lKg `hoechstdauerWochen) .offen
        (.blatt .w26) (.blatt .w52)
    | ⟨1, _⟩ => .blatt .w26
    | ⟨_, _⟩ => .blatt .offen

def BlattD.kasten : BlattD → Kasten
  | .w26 => ⟨"w26", "Bis 26 Wochen je Krankheit (Satzung\nkann mehr geben). Die Kasse informiert\nSie 6 Wochen vor dem Ende. Danach\nan Pension oder Reha denken.", .ende, "NOR40276436", lKg `hoechstdauerWochen⟩
  | .w52 => ⟨"w52", "Bis 52 Wochen je Krankheit (Satzung\nkann mehr geben). Info 6 Wochen vor\ndem Ende. Danach an Pension oder\nReha denken.", .ende, "NOR40276436", lKg `hoechstdauerWochen⟩
  | .offen => ⟨"d-offen", "Offen: Fragen Sie die Kasse nach\nIhrer Höchstdauer (26 oder 52 Wochen).", .ende, "NOR40276436", lKg `hoechstdauerWochen⟩

def anspruchDiagramm : Diagramm :=
  zeichnen "Krankengeld: ab wann und wie viel?\nDie Arbeitsunfähigkeit gleich melden, auch wenn der Arbeitgeber noch zahlt." Blatt.kasten anspruchBaum

def dauerDiagramm : Diagramm :=
  zeichnen "Krankengeld: wie lange?\nGleiche Krankheit innerhalb von 13 Wochen nach dem Ende zählt zusammen." BlattD.kasten dauerBaum

/-! ## Vergleich mit dem Modell -/

/-- Versichert, nicht ausgeschlossen. -/
def lage (gemeldet : Wertung) (prozent : Option Nat) : Lage := ⟨.ja, .nein, gemeldet, prozent⟩

/-- **Satz:** Bei rechtzeitiger Meldung ruht nichts wegen der Meldung (`rechtzeitige_meldung_ruht_nie`); bei später Meldung sagt der Baum ‚ruht bis zur Meldung‘. -/
theorem kg_meldung_wie_modell (tag : Nat) (p : Option Nat) :
    Krankengeld.ruhtWegenMeldungAm 8 tag = false ∧ auswerten (lage .nein p) anspruchBaum = .meldungZuSpaet ∧
    Krankengeld.ruhtWegenMeldungAm 20 19 = true :=
  ⟨Krankengeld.rechtzeitige_meldung_ruht_nie 8 tag (Nat.le_refl 8), rfl, rfl⟩

/-- **Satz:** Zur Lohnfrage folgt der Baum `ruhen`: über 50 Prozent ruht alles, bei genau 50 die Hälfte, darunter nichts. -/
theorem kg_lohn_wie_modell (p : Nat) :
    (auswerten (lage .ja (some p)) anspruchBaum = .ruht ↔ 50 < p) ∧
    (auswerten (lage .ja (some p)) anspruchBaum = .halb ↔ p = 50) ∧
    (auswerten (lage .ja (some p)) anspruchBaum = .voll ↔ p < 50) := by
  have e : auswerten (lage .ja (some p)) anspruchBaum =
      (match Krankengeld.ruhen p with | .ganz => .ruht | .zurHaelfte => .halb | .nein => .voll) := by
    show auswerten (lage .ja (some p)) lohnFrage = _
    unfold lohnFrage auswerten
    dsimp only [lage]
    cases h : Krankengeld.ruhen p <;> rfl
  rw [e]
  unfold Krankengeld.ruhen
  by_cases h1 : 50 < p
  · rw [ite_eq_left h1]
    exact ⟨⟨fun _ => h1, fun _ => rfl⟩, ⟨fun h => Blatt.noConfusion h, fun h => by omega⟩,
      ⟨fun h => Blatt.noConfusion h, fun h => by omega⟩⟩
  · by_cases h2 : p = 50
    · rw [ite_eq_right h1, ite_eq_left h2]
      exact ⟨⟨fun h => Blatt.noConfusion h, fun h => absurd h h1⟩, ⟨fun _ => h2, fun _ => rfl⟩,
        ⟨fun h => Blatt.noConfusion h, fun h => by omega⟩⟩
    · rw [ite_eq_right h1, ite_eq_right h2]
      exact ⟨⟨fun h => Blatt.noConfusion h, fun h => absurd h h1⟩, ⟨fun h => Blatt.noConfusion h, fun h => absurd h h2⟩,
        ⟨fun _ => by omega, fun _ => rfl⟩⟩

/-- **Satz:** Die Höchstdauer: 52 Wochen genau bei `hoechstdauerWochen`, sonst 26. -/
theorem kg_dauer_wie_modell (m : Nat) (schutz : Bool) :
    auswerten ⟨some m, .ofBool schutz⟩ dauerBaum = (if Krankengeld.hoechstdauerWochen m schutz = 52 then .w52 else .w26) := by
  have e : auswerten ⟨some m, .ofBool schutz⟩ dauerBaum = (if 6 ≤ m ∧ schutz = false then .w52 else .w26) := by
    unfold dauerBaum auswerten
    dsimp only
    by_cases h : 6 ≤ m
    · rw [ite_eq_left h]; cases schutz <;> simp [h] <;> rfl
    · rw [ite_eq_right h]; simp [h]; rfl
  rw [e]
  by_cases h : 6 ≤ m <;> cases schutz <;> simp [Krankengeld.hoechstdauerWochen, h]

theorem kg_offen_sichtbar : offeneGezeichnet Blatt.kasten [anspruchBaum] = true ∧ offeneGezeichnet BlattD.kasten [dauerBaum] = true := by decide +kernel

theorem kg_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true := by decide +kernel

theorem kg_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem kg_pfeile_eindeutig :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def proben : List Lage := [Wertung.ja, .nein, .offen].flatMap fun a => [Wertung.ja, .nein, .offen].flatMap fun b => [Wertung.ja, .nein, .offen].flatMap fun c => [none, some 49, some 50, some 51].map fun p => ⟨a, b, c, p⟩
def probenD : List LageD := [none, some 5, some 6].flatMap fun m => [Wertung.ja, .nein, .offen].map fun s => ⟨m, s⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem kg_proben :
    (proben.map fun l => auswerten l anspruchBaum) =
      [.ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen,
      .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .nachfragen, .voll, .halb, .ruht, .meldungZuSpaet, .meldungZuSpaet,
      .meldungZuSpaet, .meldungZuSpaet, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .jobWeg, .jobWeg, .jobWeg, .jobWeg,
      .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg,
      .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen] ∧
    (probenD.map fun l => auswerten l dauerBaum) =
      [.offen, .offen, .offen, .w26, .w26, .w26, .w26, .w52, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem kg_kanten :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["vers|ja|aus", "aus|ja|kg-aus", "aus|nein|meld", "meld|ja|lohn", "lohn|mehr als\ndie Hälfte|ruht", "lohn|genau die\nHälfte|halb",
       "lohn|weniger\noder nichts|voll", "lohn|weiß nicht|offen", "meld|nein|spaet", "vers|nein|job-weg"] ∧
    (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["sechs|ja|frist", "frist|ja|w26", "frist|nein|w52", "sechs|nein|w26", "sechs|weiß nicht|d-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammKrankengeld
