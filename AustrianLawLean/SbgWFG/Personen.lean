import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Personenkreise, förderbare Fläche und Wohnräume (§§ 3, 11, 12 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 25. Dezember 2026. § 3 (`LSB40028944`),
§ 11 (`LSB40028952`), § 12 (`LSB40028953`), alle in Kraft seit 1. Jänner 2025. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 3 Abs 2 Z 1 lit e (`LSB40028944`, Auszug):** „der Lebensgefährte bzw die Lebensgefährtin, wenn er oder sie mit dem Förderungswerber oder der Förderungswerberin in einer
  in wirtschaftlicher Hinsicht gleich einer Ehe oder eingetragenen Partnerschaft eingerichteten Haushaltsgemeinschaft lebt oder in Zukunft leben wird“ und zusätzlich
  „beide seit mindestens drei Jahren einen gemeinsamen Hauptwohnsitz haben“, „gemeinsames Eigentum an der Wohnung besitzen oder gemeinsames Eigentum an der Wohnung begründen oder“
  „die Lebensgefährten bereits ein gemeinsames Kind haben“.
* **§ 3 Abs 2 Z 2 lit b (`LSB40028944`, Auszug):** „beim Zugang zur Förderung auch ein ungeborenes Kind“, wenn unter anderem
  „die Schwangerschaft seit mehr als drei Monaten besteht“.
* **§ 3 Abs 2 Z 3 bis 5 (`LSB40028944`, Auszug):** „als wachsende Familie: eine Familie, in der beide Ehepartner, eingetragene Partner oder Lebensgefährtinnen oder Lebensgefährten im Sinn der Z 1 lit e das 45. Lebensjahr noch nicht vollendet haben;“,
  „als kinderreiche Familie: eine Familie mit mindestens drei Kindern;“, „als Jungfamilie: eine wachsende Familie mit mindestens einem Kind;“.
* **§ 11 Abs 2 (`LSB40028952`, Auszug):** „bei wachsenden Familien 90 m²; sie erhöht sich für das dritte und jedes weitere Kind oder für jede sonstige im gemeinsamen Haushalt lebende nahestehende Person um je 10 m²;“,
  für Alleinerzieher und Alleinstehende mit betreuter Person „80 m²; sie erhöht sich für jede weitere sonstige nahestehende Person um je 10 m².“
* **§ 11 Abs 3 (`LSB40028952`, Auszug):** „Die förderbare Wohnnutzfläche gemäß Abs 1 und Abs 2 kann auf Ansuchen erhöht werden“; „Pflegegeld zumindest in Höhe der Stufe 3 nach § 4 des Bundespflegegeldgesetzes“;
  „Die Wohnnutzflächenerhöhung ist im Fall einer durch Gutachten (Z 2) nach- und ausgewiesenen zusätzlichen Wohnnutzfläche mit dieser, ansonsten mit 10 m² begrenzt.“
* **§ 11 Abs 4 (`LSB40028952`):** „Das Höchstausmaß der förderbaren Wohnnutzfläche gemäß den Abs 1 bis 3 beträgt 150 m².“
* **§ 12 (`LSB40028953`, Auszug):** „Beim Zugang zu einer geförderten Mietwohnung mit einer Wohnnutzfläche über 70 m² ist die förderbare Wohnnutzfläche nach der Anzahl der Wohnräume zu bemessen.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025 (§ 49 Abs 1); §§ 3, 11 und 12 wurden seither nicht geändert. Für früher beantragte oder
zugesicherte Förderungen gilt nach § 50 Abs 1 weiter das S.WFG 2015, die förderbare Wohnnutzfläche aber nach §§ 11 und 12 dieses
Gesetzes (`SbgWFG.Vertrag.gilt2025`). Nur `wohnraeume` fragt nach einem Tag (dem der Vergabe) und gibt vor 2025 `none`; die
Begriffe des § 3 rechnen mit dem Tag, der eingegeben wird.

## Rechtsprechung

Abgefragt (25. 12. 2026) mit den Suchworten ‚Salzburger Wohnbauförderungsgesetz Kündigung Förderungsvertrag‘, ‚… Wohnbeihilfe
Rückzahlung‘, ‚… Rückzahlung Zuschuss Übertragung nahestehende Person‘, ‚S.WFG‘ (Justiz, VwGH, LVwG): ein Treffer
(LVwG Salzburg 405-11/70/1/13-2018 zum aufgehobenen Gesetz), zu diesen Bestimmungen keiner.

## Befunde

* **Das ungeborene Kind zählt erst nach mehr als drei Monaten Schwangerschaft** (`ungeborenes_kind_grenze`): „seit mehr als drei
  Monaten“ ist strikt, am Tag drei Monate nach Beginn noch nicht.
* **Wachsende Familie endet mit dem 45. Geburtstag eines der beiden Partner** (`wachsende_familie_grenze`).
* **Bei Alleinerziehern mit mehreren Kindern sagt § 11 Abs 2 Z 2 nicht, ob weitere Kinder die 80 m² erhöhen**
  (`alleinerzieher_kinder_offen`): Die Z 1 nennt Kinder und sonstige Personen getrennt, die Z 2 nur die „weitere sonstige nahestehende
  Person“. Das Modell gibt deshalb eine Spanne.
* **Pflegegeld oder Behinderung erhöhen um höchstens 10 m², ein Gutachten kann mehr tragen** (`erhoehung_je_nachweis`,
  `deckel_150`): immer bis höchstens 150 m².

## Nicht modelliert

* § 3 Abs 1 (Begriffe außer Z 15, siehe `SbgWFG.Rueckzahlung`), Abs 2 Z 1 lit a bis d und f, Z 2 lit a, Z 6 bis 10.
* Welche Lebensgemeinschaft ‚gleich einer Ehe eingerichtet‘ ist, und die ärztliche Bestätigung einer Schwangerschaft außer als Tatsache.
* § 3 Abs 2 Z 1 lit g (Pflegekinder, ‚etwa zwei Jahre‘).

## Lesarten

* **Lesart: Wer am 29. Februar geboren ist, vollendet ein Lebensjahr im Nichtschaltjahr mit dem 27. Februar** (`Datum.plusJahre`).
* **Lesart: Bei § 12 gilt für einen Haushalt, der in mehrere Zeilen fällt, die höchste Zahl der Wohnräume.** Die Tabelle nennt
  keine Rangfolge.
* **Lesart: Im Randmonat zählt der Tag nach dem Datum.** Drei Monate nach dem Beginn (`Datum.plusMonate`) sind noch nicht ‚mehr als
  drei Monate‘.
-/

-- Modultabelle: §§ 3, 11, 12 SWFG 2025 | `ungeborenes_kind_grenze`, `deckel_150`, `alleinerzieher_kinder_offen`

namespace AustrianLawLean.SbgWFG.Personen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 49 Abs 1: Inkrafttreten am 1. Jänner 2025. -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Die Fassung dieses Gesetzes ist für ein Ansuchen an diesem Tag anzuwenden (§ 49 Abs 1, § 50 Abs 1). -/
def gilt (stichtag : Datum) : Bool := Datum.le inkraft stichtag

/-- § 3 Abs 2 Z 1 lit e: Lebensgefährten sind nahestehende Personen, wenn die Haushaltsgemeinschaft besteht (oder künftig
    bestehen wird) und eine der drei Voraussetzungen vorliegt: gemeinsamer Hauptwohnsitz seit mindestens drei Jahren, gemeinsames
    Eigentum oder ein gemeinsames Kind. `hauptwohnsitzSeit` ist `none`, wenn es keinen gemeinsamen Hauptwohnsitz gibt. -/
def lebensgefaehrteNahestehend (haushalt eigentum kind : Bool) (hauptwohnsitzSeit : Option Datum) (stichtag : Datum) : Bool :=
  haushalt && (eigentum || kind || (match hauptwohnsitzSeit with
    | some d => Datum.le (d.plusJahre 3) stichtag
    | none => false))

/-- § 3 Abs 2 Z 2 lit b: Ein ungeborenes Kind zählt beim Zugang zur Förderung, wenn die ärztliche Bestätigung vorliegt, die
    Schwangerschaft seit mehr als drei Monaten besteht und die werdende Mutter selbst Förderungswerberin ist oder dem Haushalt
    angehört oder angehören wird (`mutterImHaushalt`). -/
def ungeborenesKindZaehlt (bestaetigung mutterImHaushalt : Bool) (beginn stichtag : Datum) : Bool :=
  bestaetigung && mutterImHaushalt && Datum.lt (beginn.plusMonate 3) stichtag

/-- § 3 Abs 2 Z 3: Beide Partner haben das 45. Lebensjahr noch nicht vollendet (es ist mit dem Tag vor dem 45. Geburtstag
    vollendet, also gilt am 45. Geburtstag nicht mehr). -/
def wachsendeFamilie (geburt1 geburt2 stichtag : Datum) : Bool :=
  Datum.lt stichtag (geburt1.plusJahre 45) && Datum.lt stichtag (geburt2.plusJahre 45)

/-- § 3 Abs 2 Z 4: mindestens drei Kinder. -/
def kinderreich (kinder : Nat) : Bool := decide (3 ≤ kinder)

/-- § 3 Abs 2 Z 5: eine wachsende Familie mit mindestens einem Kind. -/
def jungfamilie (wachsend : Bool) (kinder : Nat) : Bool := wachsend && decide (1 ≤ kinder)

/-- § 11 Abs 2 Z 1: 90 m², plus 10 m² für das dritte und jedes weitere Kind und für jede sonstige nahestehende Person,
    höchstens 150 m² (Abs 4). -/
def flaecheWachsendeFamilie (kinder sonstige : Nat) : Nat :=
  min 150 (90 + 10 * (kinder - 2) + 10 * sonstige)

/-- § 11 Abs 2 Z 2: Alleinerzieher oder Alleinstehende mit betreuter Pflegegeldbezieherin: 80 m², plus 10 m² je weiterer
    sonstiger Person. Ob weitere Kinder mitzählen, sagt der Text nicht: Die Spanne reicht vom Wert ohne die weiteren Kinder bis
    zum Wert mit ihnen (Lesart). Beide Enden höchstens 150 m² (Abs 4). Das erste Kind oder die betreute Person steckt in den 80 m². -/
def flaecheAlleinerzieher (kinder sonstige : Nat) : Nat × Nat :=
  (min 150 (80 + 10 * sonstige), min 150 (80 + 10 * sonstige + 10 * (kinder - 1)))

/-- § 11 Abs 3 Z 2: das Gutachten eines Amts- oder Facharztes, das die Notwendigkeit der größeren Fläche bestätigt. -/
inductive Gutachten where
  | keines
  | ohneFlaeche
  | mitFlaeche (m2 : Nat)
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Höchstmaß der Erhöhung auf Ansuchen. `pflegestufe` ist 0, wenn kein Pflegegeld bezogen wird. Die durch Gutachten
    ausgewiesene Fläche begrenzt, „ansonsten“ 10 m²; liegt zugleich Z 1 vor, gilt der höhere Wert (Lesart). Ohne Z 1 und Z 2 gibt
    es keine Erhöhung. Die Erhöhung ist eine Befugnis („kann“). -/
def erhoehungMax (pflegestufe : Nat) : Gutachten → Nat
  | .keines => if 3 ≤ pflegestufe then 10 else 0
  | .ohneFlaeche => 10
  | .mitFlaeche f => if 3 ≤ pflegestufe then max 10 f else f

/-- § 11 Abs 3 und 4: Höchstfläche nach Erhöhung; die Obergrenze 150 m² gilt für die Abs 1 bis 3 zusammen. -/
def flaecheMitErhoehung (grundflaeche pflegestufe : Nat) (gutachten : Gutachten) : Nat :=
  min 150 (grundflaeche + erhoehungMax pflegestufe gutachten)

/-- Der Haushalt für die Wohnraumzahl nach § 12. -/
structure Haushalt where
  /-- Zahl der im gemeinsamen Haushalt lebenden nahestehenden Personen. -/
  personen : Nat
  /-- § 12: Ein-Personen-Haushalt mit Pflegegeld, Behindertenpass oder zeitweise untergebrachten Minderjährigen. -/
  einPersonMitZusatz : Bool
  /-- § 12: Hausstandsgründung mit einer noch nicht nahestehenden Person. -/
  hausstandsgruendung : Bool
  /-- § 3 Abs 2 Z 3. -/
  wachsend : Bool
  /-- Alleinerzieherin oder Alleinerzieher (§ 3 Abs 2 Z 6). -/
  alleinerziehend : Bool
  /-- Zahl der Kinder. -/
  kinder : Nat
  /-- Weitere nahestehende Personen, die weder Kind noch die Förderungswerberin sind. -/
  weitere : Nat
  deriving Repr

/-- § 12 Tabelle: die Wohnraumzahl nach der Haushaltsgröße (ab sechs Personen je ein Wohnraum mehr). -/
def raeumeNachGroesse : Nat → Nat
  | 0 => 2
  | 1 => 2
  | 2 => 3
  | 3 => 3
  | 4 => 4
  | k + 5 => 5 + k

/-- § 12 Tabelle: die Zeilen für besondere Haushalte (0, wenn keine passt). -/
def raeumeBesonders (h : Haushalt) : Nat :=
  max (if h.einPersonMitZusatz && decide (h.personen ≤ 1) || h.hausstandsgruendung then 3 else 0)
    (max (if h.wachsend && decide (h.kinder ≤ 2) then 4 else 0)
      (if h.alleinerziehend then
        if decide (3 ≤ h.kinder) || decide (2 ≤ h.kinder) && decide (1 ≤ h.weitere) then 5
        else if decide (2 ≤ h.kinder) || decide (1 ≤ h.kinder) && decide (1 ≤ h.weitere) then 4 else 0
      else 0))

/-- § 12: Die Spanne der förderbaren Wohnräume beim Zugang zu einer Mietwohnung mit mehr als 70 m² (bei höchstens 70 m²
    `none`). Bei Alleinerziehern, deren Haushalt größer ist als die Zeile mit fünf Räumen, ist offen, ob „für jede weitere Person 1
    Wohnraum mehr“ auch ab dieser Zeile zählt: unteres Ende ohne, oberes mit (Lesart). `vergabe` ist der Tag der Vergabe: §§ 11 und
    12 gelten nach § 50 Abs 1 Z 1 auch für Altförderungen; vor dem 1. Jänner 2025 `none`. -/
def wohnraeume (vergabe : Datum) (nutzflaecheM2 : Nat) (h : Haushalt) : Option (Nat × Nat) :=
  if !gilt vergabe || nutzflaecheM2 ≤ 70 then none
  else
    let unten := max (raeumeNachGroesse h.personen) (raeumeBesonders h)
    let oben := if h.alleinerziehend && (decide (3 ≤ h.kinder) || decide (2 ≤ h.kinder) && decide (1 ≤ h.weitere))
      then max unten (5 + (h.kinder + h.weitere - 3)) else unten
    some (unten, oben)

/-! ## Sätze und Beispiele -/

/-- § 3 Abs 2 Z 2 lit b: Am Tag drei Monate nach dem Beginn zählt das Kind noch nicht, am Folgetag schon; ohne Bestätigung nie. -/
theorem ungeborenes_kind_grenze :
    ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ = false ∧
    ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = true ∧
    ungeborenesKindZaehlt false true ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ = false ∧
    ungeborenesKindZaehlt true false ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ = false := by decide

/-- § 3 Abs 2 Z 1 lit e: Drei Jahre gemeinsamer Hauptwohnsitz genügen (am Jahrestag), davor nicht; Eigentum oder Kind genügen
    sofort; ohne Haushaltsgemeinschaft nie. -/
theorem lebensgefaehrte_grenze :
    lebensgefaehrteNahestehend true false false (some ⟨2023, 5, 2⟩) ⟨2026, 5, 2⟩ = true ∧
    lebensgefaehrteNahestehend true false false (some ⟨2023, 5, 2⟩) ⟨2026, 5, 1⟩ = false ∧
    lebensgefaehrteNahestehend true false false none ⟨2026, 5, 2⟩ = false ∧
    lebensgefaehrteNahestehend true true false none ⟨2026, 5, 2⟩ = true ∧
    lebensgefaehrteNahestehend true false true none ⟨2026, 5, 2⟩ = true ∧
    lebensgefaehrteNahestehend false true true (some ⟨2020, 1, 1⟩) ⟨2026, 5, 2⟩ = false := by decide

/-- § 3 Abs 2 Z 3: Einen Tag vor dem 45. Geburtstag wachsend, am Geburtstag nicht mehr; es zählen beide. -/
theorem wachsende_familie_grenze :
    wachsendeFamilie ⟨1981, 3, 15⟩ ⟨1990, 1, 1⟩ ⟨2026, 3, 14⟩ = true ∧
    wachsendeFamilie ⟨1981, 3, 15⟩ ⟨1990, 1, 1⟩ ⟨2026, 3, 15⟩ = false ∧
    wachsendeFamilie ⟨1990, 1, 1⟩ ⟨1981, 3, 15⟩ ⟨2026, 3, 15⟩ = false := by decide

/-- § 3 Abs 2 Z 4 und 5: drei Kinder für kinderreich, eines und die wachsende Familie für Jungfamilie. -/
theorem kinderreich_jungfamilie :
    kinderreich 2 = false ∧ kinderreich 3 = true ∧ jungfamilie true 1 = true ∧ jungfamilie true 0 = false ∧
    jungfamilie false 3 = false := by decide

/-- § 11 Abs 2 Z 1: Erst das dritte Kind erhöht; jede sonstige Person erhöht. -/
theorem wachsende_familie_flaeche :
    flaecheWachsendeFamilie 0 0 = 90 ∧ flaecheWachsendeFamilie 2 0 = 90 ∧ flaecheWachsendeFamilie 3 0 = 100 ∧
    flaecheWachsendeFamilie 2 1 = 100 := by decide

/-- § 11 Abs 2 Z 2: Ein Kind ergibt genau 80 m²; ab dem zweiten Kind ist offen, ob 80 oder mehr. -/
theorem alleinerzieher_kinder_offen :
    flaecheAlleinerzieher 1 0 = (80, 80) ∧ flaecheAlleinerzieher 2 0 = (80, 90) ∧ flaecheAlleinerzieher 1 1 = (90, 90) := by
  decide

/-- § 11 Abs 3: ab Pflegegeldstufe 3 höchstens 10 m², darunter ohne Gutachten nichts; ein Gutachten ohne Flächenangabe trägt 10 m²,
    eines mit Flächenangabe diese Fläche. -/
theorem erhoehung_je_nachweis :
    erhoehungMax 2 .keines = 0 ∧ erhoehungMax 3 .keines = 10 ∧ erhoehungMax 0 .ohneFlaeche = 10 ∧
    erhoehungMax 0 (.mitFlaeche 14) = 14 ∧ erhoehungMax 0 (.mitFlaeche 7) = 7 ∧ erhoehungMax 3 (.mitFlaeche 7) = 10 := by decide

/-- § 11 Abs 4: Die Fläche nach Erhöhung ist nie größer als 150 m², für jede Grundfläche, Stufe und jedes Gutachten. -/
theorem deckel_150 (g s : Nat) (o : Gutachten) : flaecheMitErhoehung g s o ≤ 150 :=
  Nat.min_le_left 150 _

example : flaecheMitErhoehung 145 3 .keines = 150 := by decide
example : flaecheMitErhoehung 90 3 .keines = 100 := by decide

/-- § 12: Die Tabelle beginnt erst über 70 m²: bei 70 m² `none`, bei 71 m² gilt sie. -/
theorem raeume_ab_71 (h : Haushalt) : wohnraeume ⟨2026, 1, 1⟩ 70 h = none := by
  simp [wohnraeume]

/-- § 12 an Haushalten: eine Person 2, mit Pflegegeld 3, zwei 3, vier 4, fünf 5, sieben 7, wachsende Familie ohne Kind 4,
    Alleinerzieherin mit zwei Kindern 4, mit drei 5, mit vier Kindern offen 5 oder 6; Vergabe vor 2025 `none`. -/
theorem raeume_beispiele :
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨1, false, false, false, false, 0, 0⟩ = some (2, 2) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨1, true, false, false, false, 0, 0⟩ = some (3, 3) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨2, false, false, false, false, 0, 1⟩ = some (3, 3) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨4, false, false, false, false, 2, 1⟩ = some (4, 4) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨5, false, false, false, false, 3, 1⟩ = some (5, 5) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨7, false, false, false, false, 5, 1⟩ = some (7, 7) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨2, false, false, true, false, 0, 1⟩ = some (4, 4) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨3, false, false, false, true, 2, 0⟩ = some (4, 4) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨4, false, false, false, true, 3, 0⟩ = some (5, 5) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨4, false, false, false, true, 2, 1⟩ = some (5, 5) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨5, false, false, false, true, 4, 0⟩ = some (5, 6) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨3, false, false, false, true, 1, 1⟩ = some (4, 4) ∧
    wohnraeume ⟨2026, 1, 1⟩ 71 ⟨2, false, true, false, false, 0, 1⟩ = some (3, 3) ∧
    wohnraeume ⟨2024, 12, 31⟩ 71 ⟨1, false, false, false, false, 0, 0⟩ = none := by decide

end AustrianLawLean.SbgWFG.Personen
