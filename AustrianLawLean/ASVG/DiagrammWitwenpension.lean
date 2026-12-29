import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.ASVG.Pensionsanfall86

/-!
# Entscheidungsbaum ‚Witwen- und Witwerpension: befristet oder auf Dauer?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 86 (`NOR40264341`), § 258
(`NOR40264355`).

Drei Bilder: (1) Verhältnis, (2) Verheiratete und eingetragene Partner (§§ 257 bis 259 ASVG, `NOR40264355`), (3) Geschiedene (§ 258 Abs 4). Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.Witwenpension258` und `ASVG.Pensionsanfall86`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Für jede Ehe mit Tod ab 31. Dezember 2003, bei der Alter und Ausnahmen feststehen und das Modell die Befristung entscheidet, sagt das erste Bild dasselbe wie `befristet` (`wp_befristung_wie_modell`).
* **Befund:** Geschiedene brauchen einen Titel mit Unterhalt oder ein Jahr regelmäßige Zahlung bei zehnjähriger Ehe, und keine neue Ehe (`wp_geschieden_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Die Wartezeit nach § 257 ist erfüllt.

## Nicht modelliert

Höhe (§ 264), Weitergewährung im Einzelnen (nur im Kasten), Tod vor dem 31. Dezember 2003, Kurzzeit-Lebensgefährten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Witwen- und Witwerpension als Entscheidungsbaum (§§ 258, 86 ASVG) | `wp_befristung_wie_modell`, `wp_geschieden_wie_modell`, `wp_antrag_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammWitwenpension

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Witwenpension258 (Ehe befristet ausnahme vollendet abstandHoechstens)

/-- Verhältnis zur verstorbenen Person. -/
inductive Stand where
  | verheiratet
  | geschieden
  | lebensgefaehrte
  | unklar
  deriving DecidableEq, Repr

structure Lage where
  stand : Stand
  /-- Kind, Schwangerschaft, Waisenpensionskind im Haushalt, frühere Ehe miteinander oder Heirat vor 12. Juni 1949 (§ 258 Abs 3)? -/
  ausnahme : Wertung
  unter35 : Wertung
  zehnJahre : Wertung
  pensionistenHeirat : Wertung
  altersEhe : Wertung
  spaeteHeirat : Wertung
  zweiJahre : Wertung

inductive Blatt where
  | weiter
  | dauer
  | befristet
  | geschieden
  | keine
  | nachfragen
  deriving DecidableEq, Repr

def lW (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Witwenpension258 (`AustrianLawLean.ASVG.Witwenpension258 ++ n)

def jungFrage : Baum Lage Blatt :=
  .fragen2 "zehn" "Hat die Ehe mindestens\n10 Jahre gedauert?" Lage.zehnJahre "NOR40264355" (lW `fallJung) .nachfragen
    (.blatt .dauer) (.blatt .befristet)

def altFrage : Baum Lage Blatt :=
  .fragen2 "pens" "Hatte die verstorbene Person bei der\nHeirat schon eine zuerkannte Alters-,\nInvaliditäts- oder Berufsunfähigkeits-\npension?" Lage.pensionistenHeirat "NOR40264355" (lW `fallPensionistenehe) .nachfragen
    (.fragen2 "abst" "Reicht die Ehedauer zum Altersunter-\nschied? (bis 20 Jahre Unterschied: 3 J.;\nbis 25: 5 J.; mehr als 25: 10 J.)" Lage.altersEhe "NOR40264355" (lW `abstandHoechstens) .nachfragen
      (.blatt .dauer) (.blatt .befristet))
    (.fragen2 "zwei" "Hat die Ehe mindestens\n2 Jahre gedauert?" Lage.zweiJahre "NOR40264355" (lW `fallSpaeteEhe) .nachfragen
      (.blatt .dauer)
      (.fragen2 "spaet" "Hat die Person bei der Heirat schon\nden 65. (Mann) bzw. 60. (Frau) Geburts-\ntag hinter sich gehabt?" Lage.spaeteHeirat "NOR40264355" (lW `fallSpaeteEhe) .nachfragen
        (.blatt .befristet) (.blatt .dauer)))

def eheBaum : Baum Lage Blatt :=
  .fragen3 "ausn" "Gibt es ein Kind aus der Ehe (oder vorher\ngemeinsam), Schwangerschaft beim Tod,\nKind der Person mit Waisenpension im\nHaushalt, eine frühere Ehe miteinander\n(bei deren Fortdauer die Pension nicht\nausgeschlossen wäre) oder Heirat vor\ndem 12. Juni 1949?" Lage.ausnahme "NOR40264355" (lW `ausnahme)
    (.blatt .dauer)
    (.fragen2 "j35" "Waren Sie beim Tod noch\nnicht 35 Jahre alt?" Lage.unter35 "NOR40264355" (lW `vollendet) .nachfragen
      jungFrage altFrage)
    (.blatt .nachfragen)

/-- Verhältnis zur verstorbenen Person; `ehe` setzt bei Ehegatten und Partnern fort. -/
def standAnfang (ehe : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id := "stand", text := "Wie waren Sie mit der\nPerson verbunden?", zahl := 4
           antwort := fun i => if i = 0 then "verheiratet\noder ein-\ngetragene\nPartner" else if i = 1 then "geschieden" else if i = 2 then "zusammen\ngelebt" else "weiß nicht"
           wert := fun l => match l.stand with | .verheiratet => 0 | .geschieden => 1 | .lebensgefaehrte => 2 | .unklar => 3
           nor := "NOR40264355", url := lW `grundanspruch } fun i =>
    match i with
    | ⟨0, _⟩ => ehe
    | ⟨1, _⟩ => .blatt .geschieden
    | ⟨2, _⟩ => .blatt .keine
    | ⟨_, _⟩ => .blatt .nachfragen

def standBaum : Baum Lage Blatt := standAnfang eheBaum

def Blatt.kasten : Blatt → Kasten
  | .weiter => ⟨"weiter", "Weiter im\nzweiten Bild.", .ende, "NOR40264355", lW `befristet⟩
  | .dauer => ⟨"dauer", "Pension auf Dauer (bis zur Wiederheirat),\nwenn die Versicherungsmonate reichen.\nAntrag binnen 6 Monaten, dann ab dem\nTag nach dem Tod. Abgelehnt: Klage\nbinnen 3 Monaten.", .ende, "NOR40264355", lW `befristet⟩
  | .befristet => ⟨"befristet", "Befristet: 30 Monate nach Ende des Todes-\nmonats. Danach weiter nur bei dauerhafter\nInvalidität, Antrag binnen 3 Monaten.\nVersicherungsmonate müssen reichen.\nAntrag jetzt binnen 6 Monaten.\nEndet bei Wiederheirat.", .ende, "NOR40264355", lW `befristungsende⟩
  | .geschieden => ⟨"geschieden", "Im dritten Bild: Unterhalt für\nGeschiedene. Antrag binnen 6 Monaten.", .ende, "NOR40264355", lW `geschiedenAnspruch⟩
  | .keine => ⟨"keine", "Keine Witwen- oder Witwerpension für\nLebensgefährten. Kinder können Waisen-\npension bekommen.", .ende, "NOR40264355", lW `grundanspruch⟩
  | .nachfragen => ⟨"offen", "Offen: Stellen Sie den Antrag bei der\nPensionsversicherung binnen 6 Monaten\nnach dem Tod und lassen Sie prüfen.", .ende, "NOR40264341", lW `befristet⟩

/-! ## Zweites Bild: Geschiedene -/

structure LageG where
  neueEhe : Wertung
  /-- Urteil, gerichtlicher Vergleich oder Vertrag vor der Scheidung, und Unterhalt geschuldet oder bezahlt? -/
  titel : Wertung
  /-- Sonst: im letzten Jahr regelmäßig gezahlt? -/
  geleistet : Wertung
  zehnJahre : Wertung

inductive BlattG where
  | pension
  | keine
  | neu
  | offen
  deriving DecidableEq, Repr

def geschiedenBaum : Baum LageG BlattG :=
  .fragen3 "neu" "Haben Sie wieder geheiratet oder eine\neingetragene Partnerschaft geschlossen?" LageG.neueEhe "NOR40264355" (lW `geschiedenAnspruch)
    (.blatt .neu)
    (.fragen2 "titel" "War zum Tod Unterhalt geschuldet oder\nbezahlt, nach Urteil, Vergleich oder Vertrag\nvor der Scheidung (Höhe bestimmbar)?" LageG.titel "NOR40264355" (lW `geschiedenAnspruch) .offen
      (.blatt .pension)
      (.fragen2 "jahr" "Haben Sie im ganzen letzten Jahr\nregelmäßig Unterhalt bekommen?" LageG.geleistet "NOR40264355" (lW `geschiedenAnspruch) .offen
        (.fragen2 "zehnj" "Hat die Ehe mindestens\n10 Jahre gedauert?" LageG.zehnJahre "NOR40264355" (lW `geschiedenAnspruch) .offen
          (.blatt .pension) (.blatt .keine))
        (.blatt .keine)))
    (.blatt .offen)

def BlattG.kasten : BlattG → Kasten
  | .pension => ⟨"g-pension", "Pension für Geschiedene möglich, wenn\ndie Versicherungsmonate reichen. Dauer\nwie bei Ehegatten (befristet oder auf\nDauer), Höhe nach § 264.\nAntrag binnen 6 Monaten.", .ende, "NOR40264355", lW `geschiedenAnspruch⟩
  | .keine => ⟨"g-keine", "Keine Pension für Geschiedene. Kinder\nkönnen Waisenpension bekommen.", .ende, "NOR40264355", lW `geschiedenAnspruch⟩
  | .neu => ⟨"g-neu", "Keine Pension, solange Sie neu\nverheiratet sind.", .ende, "NOR40264355", lW `geschiedenAnspruch⟩
  | .offen => ⟨"g-offen", "Offen: Unterlagen (Urteil, Vergleich,\nÜberweisungen) sammeln und beraten\nlassen. Antrag binnen 6 Monaten.", .ende, "NOR40264355", lW `geschiedenAnspruch⟩

def standDiagramm : Diagramm :=
  zeichnen "Witwen- und Witwerpension: Wer sind Sie?\nAntrag binnen 6 Monaten nach dem Tod, sonst erst ab dem Antrag." Blatt.kasten (standAnfang (.blatt .weiter))

def eheDiagramm : Diagramm :=
  zeichnen "Verheiratet oder Partner: befristet oder auf Dauer?" Blatt.kasten eheBaum

def geschiedenDiagramm : Diagramm :=
  zeichnen "Geschieden: Gibt es eine Witwen- oder Witwerpension?" BlattG.kasten geschiedenBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten, die zu einer Ehe passen. Die Ausnahmen kommen aus `ausnahme`, die Alter aus `vollendet` und `abstandHoechstens`. -/
def lageZu (e : Ehe) : Lage :=
  { stand := .verheiratet, ausnahme := ausnahme e, unter35 := Wertung.nicht (vollendet e.geburtUeberlebend 35 e.tod),
    zehnJahre := .ofBool (decide (120 ≤ e.ehemonate)), pensionistenHeirat := .ofBool e.verstorbeneWarPensionBeiHeirat,
    altersEhe := .ofBool ((decide (36 ≤ e.ehemonate) && abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 20) ||
      (decide (60 ≤ e.ehemonate) && abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 25) ||
      (decide (120 ≤ e.ehemonate) && !abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 25)),
    spaeteHeirat := vollendet e.geburtVerstorben (if e.verstorbeneMaennlich then 65 else 60) e.heirat,
    zweiJahre := .ofBool (decide (24 ≤ e.ehemonate)) }

/-- **Satz:** Für jede Ehe mit Tod ab dem 31. Dezember 2003, bei der die Vollendung des 35. Lebensjahres beim Tod und die Ausnahmen feststehen und `befristet` entschieden ist: Der Baum sagt ‚befristet‘ genau bei ja und ‚auf Dauer‘ genau bei nein. -/
theorem wp_befristung_wie_modell (e : Ehe) (ht : e.tod.lt ⟨2003, 12, 31⟩ = false) (hv : vollendet e.geburtUeberlebend 35 e.tod ≠ .offen)
    (ha : ausnahme e ≠ .offen) :
    (befristet e = .ja → auswerten (lageZu e) standBaum = .befristet) ∧ (befristet e = .nein → auswerten (lageZu e) standBaum = .dauer) := by
  have key : ∀ (a v s : Wertung) (z p q w : Bool), v ≠ .offen → a ≠ .offen →
      let l : Lage := ⟨.verheiratet, a, Wertung.nicht v, .ofBool z, .ofBool p, .ofBool q, s, .ofBool w⟩
      let b := Wertung.und (Wertung.oder (Wertung.und (Wertung.nicht v) (.ofBool (!z)))
          (Wertung.oder (Wertung.und v (.ofBool (p && !q))) (Wertung.und v (Wertung.und (.ofBool (!p && !w)) s)))) (Wertung.nicht a)
      (b = .ja → auswerten l standBaum = .befristet) ∧ (b = .nein → auswerten l standBaum = .dauer) := by
    intro a v s z p q w hv ha
    cases v
    case offen => exact absurd rfl hv
    all_goals cases a
    case offen => exact absurd rfl ha
    case offen => exact absurd rfl ha
    all_goals cases s <;> cases z <;> cases p <;> cases q <;> cases w <;> exact ⟨by decide, by decide⟩
  have h := key (ausnahme e) (vollendet e.geburtUeberlebend 35 e.tod)
    (vollendet e.geburtVerstorben (if e.verstorbeneMaennlich then 65 else 60) e.heirat) (decide (120 ≤ e.ehemonate))
    e.verstorbeneWarPensionBeiHeirat
    ((decide (36 ≤ e.ehemonate) && abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 20) ||
      (decide (60 ≤ e.ehemonate) && abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 25) ||
      (decide (120 ≤ e.ehemonate) && !abstandHoechstens e.geburtUeberlebend e.geburtVerstorben 25))
    (decide (24 ≤ e.ehemonate)) hv ha
  have z10 : decide (e.ehemonate < 120) = !decide (120 ≤ e.ehemonate) := by
    by_cases c : 120 ≤ e.ehemonate <;> simp [c] <;> omega
  have z2 : decide (e.ehemonate < 24) = !decide (24 ≤ e.ehemonate) := by
    by_cases c : 24 ≤ e.ehemonate <;> simp [c] <;> omega
  unfold befristet
  simp only [ht]
  unfold Witwenpension258.fallJung Witwenpension258.fallPensionistenehe Witwenpension258.fallSpaeteEhe
  rw [z10, z2]
  exact h

/-- **Satz:** Geschiedene: Der Baum sagt ‚Pension möglich‘ genau, wenn `geschiedenAnspruch` es bejaht (Titel mit bestimmter Höhe oder Zahlung). -/
theorem wp_geschieden_wie_modell (neu titel jahr zehn : Bool) (monate : Nat) (hm : zehn = decide (120 ≤ monate)) :
    (auswerten ⟨.ofBool neu, .ofBool titel, .ofBool jahr, .ofBool zehn⟩ geschiedenBaum = .pension ↔
      Witwenpension258.geschiedenAnspruch ⟨if titel then some .urteil else none, .ja, .ja, .ofBool jahr, monate, neu⟩ = .ja) := by
  subst hm
  unfold Witwenpension258.geschiedenAnspruch
  dsimp only
  generalize decide (120 ≤ monate) = z
  cases neu <;> cases titel <;> cases jahr <;> cases z <;> decide

/-- **Satz:** Die 6-Monats-Frist des Kastens: Antrag am letzten Tag rechtzeitig (Anfall am Folgetag des Todes), einen Tag später nicht (§ 86 Abs 3 Z 1). -/
theorem wp_antrag_wie_modell :
    Pensionsanfall86.hinterbliebenenAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = some ⟨2027, 1, 13⟩ ∧
    Pensionsanfall86.hinterbliebenenAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = some ⟨2027, 7, 13⟩ := by
  decide +kernel

theorem wp_offen_sichtbar : offeneGezeichnet Blatt.kasten [standAnfang (.blatt .weiter)] = true ∧ offeneGezeichnet Blatt.kasten [eheBaum] = true ∧ offeneGezeichnet BlattG.kasten [geschiedenBaum] = true := by decide +kernel

theorem wp_verlinkt : alleKnotenVerlinkt standDiagramm = true ∧ alleKnotenVerlinkt eheDiagramm = true ∧ alleKnotenVerlinkt geschiedenDiagramm = true := by decide +kernel

theorem wp_wohlgeformt : standDiagramm.Wohlgeformt ∧ eheDiagramm.Wohlgeformt ∧ geschiedenDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem wp_pfeile_eindeutig :
    (standDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (eheDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (geschiedenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def proben : List Lage := [Stand.verheiratet, .geschieden, .lebensgefaehrte, .unklar].flatMap fun s =>
  [Wertung.nein, .ja].flatMap fun basis =>
  ((⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) :: [[Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with ausnahme := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with unter35 := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with zehnJahre := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with pensionistenHeirat := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with altersEhe := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with spaeteHeirat := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨s, .nein, basis, basis, basis, basis, basis, basis⟩ : Lage) with zweiJahre := w }].flatten)
def probenG : List LageG := [Wertung.ja, .nein, .offen].flatMap fun a => [Wertung.ja, .nein, .offen].flatMap fun b => [Wertung.ja, .nein, .offen].flatMap fun c => [Wertung.ja, .nein, .offen].map fun d => ⟨a, b, c, d⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem wp_proben :
    (proben.map fun l => auswerten l standBaum) =
      [.dauer, .dauer, .dauer, .nachfragen, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer,
      .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .dauer, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer,
      .befristet, .nachfragen, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .geschieden,
      .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden,
      .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden,
      .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden,
      .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .keine,
      .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine,
      .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine, .keine,
      .keine, .keine, .keine, .keine, .keine, .keine, .keine, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen] ∧
    (proben.map fun l => auswerten l eheBaum) =
      [.dauer, .dauer, .dauer, .nachfragen, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer,
      .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .dauer, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer,
      .befristet, .nachfragen, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer,
      .nachfragen, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet,
      .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .dauer, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .befristet,
      .nachfragen, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer,
      .nachfragen, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet,
      .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .dauer, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .befristet,
      .nachfragen, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer,
      .nachfragen, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet, .dauer, .nachfragen, .dauer, .dauer, .dauer, .befristet,
      .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .dauer, .dauer, .nachfragen, .dauer, .dauer, .nachfragen, .dauer, .befristet,
      .nachfragen, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer, .dauer] ∧
    (probenG.map fun l => auswerten l geschiedenBaum) =
      [.neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu, .neu,
      .neu, .neu, .neu, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .keine, .offen, .keine,
      .keine, .keine, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen,
      .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen,
      .offen, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem wp_kanten :
    (standDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["stand|verheiratet\noder ein-\ngetragene\nPartner|weiter", "stand|geschieden|geschieden", "stand|zusammen\ngelebt|keine",
       "stand|weiß nicht|offen"] ∧
    (eheDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["ausn|ja|dauer", "ausn|nein|j35", "j35|ja|zehn", "zehn|ja|dauer", "zehn|nein|befristet", "j35|nein|pens", "pens|ja|abst", "abst|ja|dauer",
       "abst|nein|befristet", "pens|nein|zwei", "zwei|ja|dauer", "zwei|nein|spaet", "spaet|ja|befristet", "spaet|nein|dauer", "ausn|unklar|offen"] ∧
    (geschiedenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["neu|ja|g-neu", "neu|nein|titel", "titel|ja|g-pension", "titel|nein|jahr", "jahr|ja|zehnj", "zehnj|ja|g-pension", "zehnj|nein|g-keine",
       "jahr|nein|g-keine", "neu|unklar|g-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammWitwenpension
