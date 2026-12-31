import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.KrankengeldLuecken138
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Entscheidungsbaum ‚Krankengeld: ab wann, wie lange?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 138 (`NOR40276435`), § 139
(`NOR40276436`), § 143 (`NOR40206228`).

Drei Bilder: (1) Ab wann und wie viel (§§ 138, 141, 143 ASVG, `NOR40276435`, `NOR40206228`), (2) wie lange (§ 139 ASVG, `NOR40276436`), (3) dieselbe Krankheit noch einmal (§ 139 Abs 3 und 4). Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.Krankengeld` und `ASVG.KrankengeldLuecken138`; die Vergleichssätze stehen unten. Die Fragen richten sich nach der Versicherung, nicht nach der Person.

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

-- Modultabelle: Krankengeld als Entscheidungsbaum (§§ 138, 139, 141, 143 ASVG) | `kg_meldung_wie_modell`, `kg_gering_wie_modell`, `kg_ausschluss_wie_modell`, `kg_lohn_wie_modell`, `kg_dauer_wie_modell`, `kg_wieder_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammKrankengeld

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Was man zum Anspruch weiß. -/
structure Lage where
  /-- Nur ein geringfügiger Job, ohne Selbstversicherung (§§ 5, 7 Z 3 lit a)? -/
  nurGeringfuegig : Wertung
  /-- Zurzeit pflichtversichert (Job läuft, Arbeitslosengeld)? -/
  versichert : Wertung
  /-- Von Gesetzes wegen ausgeschlossen (§ 138 Abs 2)? -/
  ausgeschlossen : Wertung
  /-- Innerhalb einer Woche gemeldet (auch durch Arzt oder Spital)? -/
  gemeldet : Wertung
  /-- Weiter gezahltes Entgelt in Prozent. -/
  prozent : Option Nat

inductive Blatt where
  | gering
  | jobWeg
  | ausgeschlossen
  | meldungZuSpaet
  | ruht
  | halb
  | voll
  | nachfragen
  deriving DecidableEq, Repr

def lKg (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Krankengeld (`AustrianLawLean.ASVG.Krankengeld ++ n)
def lP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Pflichtversicherung (`AustrianLawLean.ASVG.Pflichtversicherung ++ n)
def lKg8 (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.KrankengeldLuecken138 (`AustrianLawLean.ASVG.KrankengeldLuecken138 ++ n)

/-- Antwort 0: mehr als die Hälfte, 1: genau die Hälfte, 2: weniger, 3: unbekannt. -/
def lohnFrage : Baum Lage Blatt :=
  .frage { id := "lohn", text := "Auf wie viel Lohn haben Sie gegen den\nArbeitgeber jetzt noch Anspruch?", zahl := 4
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
  .fragen2 "gering" "Ist Ihre einzige Versicherung ein gering-\nfügiger Job (alle Jobs zusammen bis\n551,10 Euro im Monat), ohne Selbst-\nversicherung?" Lage.nurGeringfuegig "NOR40264322" (lP `geringfuegig) .nachfragen
    (.blatt .gering)
    (.fragen2 "vers" "Sind Sie gerade krankenversichert: durch\nJob, Arbeitslosengeld oder Selbst-\nversicherung?" Lage.versichert "NOR40276435" (lKg8 `anspruchAusVersicherungen) .nachfragen
      (.fragen2 "aus" "Ist es eine Versicherung ohne Kranken-\ngeld? (Etwa Lehrling ohne Entgelt,\nPension, nur über KBG oder Familienzeit)" Lage.ausgeschlossen "NOR40276435" (lKg8 `anspruchAusVersicherungen) .nachfragen
        (.blatt .ausgeschlossen)
        (.fragen2 "meld" "Wurde die Arbeitsunfähigkeit binnen\neiner Woche gemeldet (von Ihnen,\nArzt oder Spital)?" Lage.gemeldet "NOR40206228" (lKg `ruhtWegenMeldungAm) .nachfragen
          lohnFrage (.blatt .meldungZuSpaet)))
      (.blatt .jobWeg))

def Blatt.kasten : Blatt → Kasten
  | .gering => ⟨"kg-gering", "Kein Krankengeld: Geringfügige sind\nnur unfallversichert. Freiwillige Selbst-\nversicherung gibt es bei der Kasse.", .ende, "NOR40264322", lP `selbstversicherungGeringfuegig⟩
  | .jobWeg => ⟨"job-weg", "Offen: Begann die Krankheit vor dem\nnächsten Arbeitstag nach dem Job-Ende,\nläuft das Krankengeld weiter. Sonst nur\nin kurzen Fristen (meist: krank in den\nersten drei Wochen). Sofort melden.", .ende, "NOR40276435", lKg8 `anspruchAusVersicherungen⟩
  | .ausgeschlossen => ⟨"kg-aus", "Aus dieser Versicherung kein Kranken-\ngeld. Haben Sie einen zweiten Job, kann\nder zählen. Fragen Sie die Kasse.", .ende, "NOR40276435", lKg8 `asvg_zweite_versicherung_rettet⟩
  | .meldungZuSpaet => ⟨"spaet", "Krankengeld ruht bis zur Meldung.\nSofort melden. Gibt es gute Gründe\nfür die Verspätung, gibt es das Geld auch\nrückwirkend.", .ende, "NOR40206228", lKg `ruhtWegenMeldungAm⟩
  | .ruht => ⟨"ruht", "Jetzt kein Krankengeld (es ruht).\nSinkt der Lohnanspruch auf höchstens\ndie Hälfte, zahlt die Kasse (ganz oder\nhalb). Ausnahme: Teilentgelt für Lehr-\nlinge, Hausbesorger-Entgelt.", .ende, "NOR40206228", lKg `ruhen⟩
  | .halb => ⟨"halb", "Halbes Krankengeld (ab dem 4. Tag):\n50 %, ab dem 43. Tag 60 % der Bemes-\nsungsgrundlage, davon die Hälfte.\nBei Bescheid-Ablehnung: 4 Wochen\nKlagefrist.", .ende, "NOR40206228", lKg `ruhen⟩
  | .voll => ⟨"voll", "Krankengeld ab dem 4. Tag: 50 %, ab\ndem 43. Tag 60 % der Bemessungs-\ngrundlage (Selbstversicherte: fester\nBetrag). Bei Ablehnung Bescheid ver-\nlangen, Klage binnen 4 Wochen.", .ende, "NOR40276435", lKg `tagessatz⟩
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
  | .w26 => ⟨"w26", "Bis 26 Wochen je Krankheit (Satzung\nbis 78). Info 6 Wochen vor dem Ende.\nAufgebraucht, Job aufrecht, Invaliditäts-\npension abgelehnt, kein Rehageld? Antrag\nbei der Kasse: Krankengeld bis zum\nUrteil, solange Sie krank sind.", .ende, "NOR40276436", lKg `hoechstdauerWochen⟩
  | .w52 => ⟨"w52", "Bis 52 Wochen je Krankheit (Satzung\nbis 78). Info 6 Wochen vor dem Ende.\nAufgebraucht, Job aufrecht, Invaliditäts-\npension abgelehnt, kein Rehageld? Antrag\nbei der Kasse: Krankengeld bis zum\nUrteil, solange Sie krank sind.", .ende, "NOR40276436", lKg `hoechstdauerWochen⟩
  | .offen => ⟨"d-offen", "Offen: Fragen Sie die Kasse nach\nIhrer Höchstdauer (26 oder 52 Wochen).", .ende, "NOR40276436", lKg `hoechstdauerWochen⟩

/-! ## Drittes Bild: Dieselbe Krankheit noch einmal -/

/-- Lage, wenn dieselbe Krankheit wiederkommt. -/
structure LageW where
  /-- War die Höchstdauer beim Ende schon abgelaufen (§ 139 Abs 4)? -/
  aufgebraucht : Wertung
  /-- Seither genug versichert: 13 Wochen mit Krankengeldanspruch, andere Krankenversicherung zu einem Viertel (`sperreEntfaellt`)? -/
  neueZeiten : Wertung
  /-- Innerhalb von 13 Wochen wieder (§ 139 Abs 3)? -/
  binnen13 : Wertung

inductive BlattW where
  | neu
  | keiner
  | zusammen
  | frisch
  | offen
  deriving DecidableEq, Repr

def wiederBaum : Baum LageW BlattW :=
  .fragen3 "voll" "Dieselbe Krankheit: War die Höchst-\ndauer beim letzten Mal schon\naufgebraucht?" LageW.aufgebraucht "NOR40276436" (lKg8 `angerechneteTage)
    (.fragen2 "zeit" "Seither 13 Wochen mit Krankengeld-\nanspruch krankenversichert? (Andere\nKrankenversicherung zählt zu einem\nViertel.)" LageW.neueZeiten "NOR40276436" (lKg8 `sperreEntfaellt) .offen
      (.blatt .neu) (.blatt .keiner))
    (.fragen2 "w13" "Sind Sie binnen 13 Wochen wieder\nwegen derselben Krankheit arbeits-\nunfähig?" LageW.binnen13 "NOR40276436" (lKg8 `angerechneteTage) .offen
      (.blatt .zusammen) (.blatt .frisch))
    (.blatt .offen)

def BlattW.kasten : BlattW → Kasten
  | .neu => ⟨"w-neu", "Für dieselbe Krankheit kann wieder\nKrankengeld entstehen. Dauer: zweites\nBild.", .ende, "NOR40276436", lKg8 `sperreEntfaellt⟩
  | .keiner => ⟨"w-keiner", "Noch kein neuer Anspruch für diese\nKrankheit, Abwarten allein genügt nicht.\nJob aufrecht und Invaliditätspension\nabgelehnt? Siehe zweites Bild.", .ende, "NOR40276436", lKg8 `angerechneteTage⟩
  | .zusammen => ⟨"w-zus", "Die Zeiten zählen zusammen: Es bleibt\nnur der Rest der Höchstdauer.", .ende, "NOR40276436", lKg8 `angerechneteTage⟩
  | .frisch => ⟨"w-frisch", "Nicht zusammengerechnet: Die Höchst-\ndauer läuft neu. Sofort melden.", .ende, "NOR40276436", lKg8 `angerechneteTage⟩
  | .offen => ⟨"w-offen", "Offen: Fragen Sie die Kasse, wie viel\nvon Ihrer Höchstdauer noch offen ist.", .ende, "NOR40276436", lKg8 `angerechneteTage⟩

def wiederDiagramm : Diagramm :=
  zeichnen "Krankengeld: dieselbe Krankheit noch einmal" BlattW.kasten wiederBaum

def anspruchDiagramm : Diagramm :=
  zeichnen "Krankengeld: ab wann und wie viel?\nDie Arbeitsunfähigkeit gleich melden, auch wenn der Arbeitgeber noch zahlt." Blatt.kasten anspruchBaum

def dauerDiagramm : Diagramm :=
  zeichnen "Krankengeld: wie lange?\nDieselbe Krankheit noch einmal? Siehe das nächste Bild." BlattD.kasten dauerBaum

/-! ## Vergleich mit dem Modell -/

/-- Versichert, nicht ausgeschlossen. -/
def lage (gemeldet : Wertung) (prozent : Option Nat) : Lage := ⟨.nein, .ja, .nein, gemeldet, prozent⟩

/-- **Satz:** Die Meldefrage, beantwortet mit dem Modell: Der Kasten ‚ruht bis zur Meldung‘ kommt genau dann heraus, wenn `ruhtWegenMeldungAm` ruhen sagt. -/
theorem kg_meldung_wie_modell (beginn tag : Nat) (p : Option Nat) :
    auswerten (lage (.ofBool (!Krankengeld.ruhtWegenMeldungAm beginn tag)) p) anspruchBaum = .meldungZuSpaet ↔
      Krankengeld.ruhtWegenMeldungAm beginn tag = true := by
  cases Krankengeld.ruhtWegenMeldungAm beginn tag
  · refine ⟨fun h => ?_, fun h => Bool.noConfusion h⟩
    change auswerten (lage .ja p) lohnFrage = .meldungZuSpaet at h
    unfold lohnFrage auswerten at h
    dsimp only [lage] at h
    cases p with
    | none => exact Blatt.noConfusion h
    | some x =>
      dsimp only at h
      cases e : Krankengeld.ruhen x <;> rw [e] at h <;> exact Blatt.noConfusion h
  · exact ⟨fun _ => rfl, fun _ => rfl⟩

/-- **Satz:** Die erste Frage, beantwortet mit dem Modell: ‚kein Krankengeld, geringfügig‘ genau dann, wenn `versicherung` nur unfallversichert sagt. -/
theorem kg_gering_wie_modell (b : Pflichtversicherung.Beschaeftigung) (andere : Nat) (hw : b.art ≠ .weder) (ha : b.sonstigeAusnahme = false) :
    auswerten ⟨.ofBool (Pflichtversicherung.geringfuegig Pflichtversicherung.grenze2026 b andere), .ja, .nein, .ja, some 0⟩ anspruchBaum = .gering ↔
      Pflichtversicherung.versicherung Pflichtversicherung.grenze2026 b andere = .nurUnfallversichert := by
  unfold Pflichtversicherung.versicherung
  rw [ite_eq_right hw, ite_eq_right (by simp [ha])]
  cases Pflichtversicherung.geringfuegig Pflichtversicherung.grenze2026 b andere
  · rw [ite_eq_right (by decide)]; exact iff_of_false (by decide) (by decide)
  · rw [ite_eq_left rfl]; exact iff_of_true (by decide) rfl

/-- **Satz:** Die Frage zum Ausschluss, beantwortet mit `anspruchAusVersicherungen` (§ 138 Abs 2): Schließt jede Versicherung aus, endet der Baum bei ‚kein
    Krankengeld aus dieser Versicherung‘; rettet eine zweite, endet er dort nicht. -/
theorem kg_ausschluss_wie_modell :
    KrankengeldLuecken138.anspruchAusVersicherungen [[.litA]] = .nein ∧
    auswerten ⟨.nein, .ja, .ja, .ja, some 0⟩ anspruchBaum = .ausgeschlossen ∧
    KrankengeldLuecken138.anspruchAusVersicherungen [[.litC], []] = .offen ∧
    auswerten ⟨.nein, .ja, .nein, .ja, some 0⟩ anspruchBaum = .voll := by
  decide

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

/-- **Satz:** Dieselbe Krankheit wieder: Das Bild folgt `angerechneteTage` (§ 139 Abs 3: binnen 13 Wochen zusammen, sonst neu) und `sperreEntfaellt`
    (§ 139 Abs 4: nach ausgeschöpfter Dauer kein neuer Anspruch durch bloßes Abwarten). -/
theorem kg_wieder_wie_modell (frueher : Nat) (wegfall neuer : Grundlagen.Datum) (mit sonst : Nat) :
    (auswerten ⟨.nein, .offen, .ofBool (!(wegfall.plusTage 91).lt neuer)⟩ wiederBaum = .zusammen →
      KrankengeldLuecken138.angerechneteTage frueher wegfall neuer true false = some frueher) ∧
    (auswerten ⟨.nein, .offen, .ofBool (!(wegfall.plusTage 91).lt neuer)⟩ wiederBaum = .frisch →
      KrankengeldLuecken138.angerechneteTage frueher wegfall neuer true false = some 0) ∧
    KrankengeldLuecken138.angerechneteTage frueher wegfall neuer true true = none ∧
    (auswerten ⟨.ja, .ofBool (KrankengeldLuecken138.sperreEntfaellt mit sonst), .offen⟩ wiederBaum = .neu ↔
      KrankengeldLuecken138.sperreEntfaellt mit sonst = true) := by
  refine ⟨?_, ?_, rfl, ?_⟩
  · unfold KrankengeldLuecken138.angerechneteTage
    cases h : (wegfall.plusTage 91).lt neuer
    · intro _; rfl
    · intro c; exact absurd c (by decide)
  · unfold KrankengeldLuecken138.angerechneteTage
    cases h : (wegfall.plusTage 91).lt neuer
    · intro c; exact absurd c (by decide)
    · intro _; rfl
  · cases KrankengeldLuecken138.sperreEntfaellt mit sonst <;> decide

theorem kg_offen_sichtbar : offeneGezeichnet Blatt.kasten [anspruchBaum] = true ∧ offeneGezeichnet BlattD.kasten [dauerBaum] = true ∧ offeneGezeichnet BlattW.kasten [wiederBaum] = true := by decide +kernel

theorem kg_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true ∧ alleKnotenVerlinkt wiederDiagramm = true := by decide +kernel

theorem kg_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt ∧ wiederDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem kg_pfeile_eindeutig :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (wiederDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def werte : List Wertung := [.ja, .nein, .offen]
def proben : List Lage := werte.flatMap fun g => werte.flatMap fun a => werte.flatMap fun b => werte.flatMap fun c =>
  [none, some 49, some 50, some 51].map fun p => ⟨g, a, b, c, p⟩
def probenD : List LageD := [none, some 5, some 6].flatMap fun m => werte.map fun s => ⟨m, s⟩
def probenW : List LageW := werte.flatMap fun a => werte.flatMap fun b => werte.map fun c => ⟨a, b, c⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem kg_proben :
    (proben.map fun l => auswerten l anspruchBaum) = [.gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering,
       .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .gering, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen,
       .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen,
       .ausgeschlossen, .ausgeschlossen, .nachfragen, .voll, .halb, .ruht, .meldungZuSpaet, .meldungZuSpaet, .meldungZuSpaet,
       .meldungZuSpaet, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .jobWeg, .jobWeg, .jobWeg,
       .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg,
       .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg,
       .jobWeg, .jobWeg, .jobWeg, .jobWeg, .jobWeg, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen] ∧
    (probenD.map fun l => auswerten l dauerBaum) = [.offen, .offen, .offen, .w26, .w26, .w26, .w26, .w52, .offen] ∧
    (probenW.map fun l => auswerten l wiederBaum) = [.neu, .neu, .neu, .keiner, .keiner, .keiner, .offen, .offen, .offen, .zusammen, .frisch, .offen, .zusammen, .frisch, .offen, .zusammen,
       .frisch, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem kg_kanten :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["gering|ja|kg-gering", "gering|nein|vers", "vers|ja|aus", "aus|ja|kg-aus", "aus|nein|meld", "meld|ja|lohn",
       "lohn|mehr als\ndie Hälfte|ruht", "lohn|genau die\nHälfte|halb", "lohn|weniger\noder nichts|voll", "lohn|weiß nicht|offen",
       "meld|nein|spaet", "vers|nein|job-weg"] ∧
    (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["sechs|ja|frist", "frist|ja|w26", "frist|nein|w52", "sechs|nein|w26", "sechs|weiß nicht|d-offen"] ∧
    (wiederDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["voll|ja|zeit", "zeit|ja|w-neu", "zeit|nein|w-keiner", "voll|nein|w13", "w13|ja|w-zus", "w13|nein|w-frisch", "voll|unklar|w-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammKrankengeld
