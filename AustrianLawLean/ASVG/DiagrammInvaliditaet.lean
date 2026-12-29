import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Rehabilitationsgeld143a
import AustrianLawLean.ASVG.Invaliditaet255
import AustrianLawLean.ASVG.WartezeitPension236

/-!
# Entscheidungsbaum ‚Invaliditätspension: Reha oder Pension?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 143a (`NOR40206241`), § 236
(`NOR40228013`), § 254 (`NOR40275020`), § 255b (`NOR40206242`), § 361 (`NOR40167641`).

Drei Bilder: (1) Anspruch dem Grunde nach und (2) Reha, Rehabilitationsgeld oder Pension (§§ 143a, 254, 255b ASVG, `NOR40275020`, `NOR40206242`), (3) Habe ich Berufsschutz (§ 255 ASVG)? Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.Invaliditaetspension254`, `ASVG.Rehabilitationsgeld143a` und `ASVG.Invaliditaet255`; die Vergleichssätze stehen unten.
Ob jemand invalid ist und wie lange, stellt die Pensionsversicherung nach einem Gutachten fest.

## Befunde

* **Befund:** Die Pension gibt es nur bei voraussichtlich dauerhafter Invalidität ohne Anspruch auf berufliche Rehabilitation; bei vorübergehender Invalidität ab sechs Monaten gibt es
  Rehabilitationsgeld (`iv_pension_wie_modell`, `iv_rehageld_wie_modell`).
* **Befund:** Berufsschutz braucht 90 Monate im qualifizierten Beruf in den letzten 15 Jahren, bei kürzerer Zeit seit der Ausbildung die Hälfte, mindestens zwölf (`iv_berufsschutz_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Stichtag ab 2016, Jahrgang ab 1964 (neues Recht).

## Nicht modelliert

Wartezeit und Berufsunfähigkeit der Angestellten (§ 273) im Einzelnen, medizinische Rehabilitation, Anteilspension, Höhe, alte Rechtslage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Invaliditätspension als Entscheidungsbaum (§§ 143a, 254, 255, 255b ASVG) | `iv_pension_wie_modell`, `iv_rehageld_wie_modell`, `iv_berufsschutz_wie_modell`, `iv_sonderschutz_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammInvaliditaet

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Wie lange dauert die Invalidität voraussichtlich? -/
inductive Dauer where
  | dauerhaft
  | abSechs
  | kuerzer
  | unklar
  deriving DecidableEq, Repr

structure Lage where
  wartezeit : Wertung
  /-- Voraussetzungen einer Alterspension schon erfüllt (außer Korridor nach § 4 Abs 2 APG) oder schon eine Pension? -/
  alterspension : Wertung
  ab1964 : Wertung
  invalid : Wertung
  dauer : Dauer
  /-- Rechtsanspruch auf zumutbare, zweckmäßige berufliche Rehabilitation? -/
  reha : Wertung

inductive Blatt where
  | weiter
  | keineWartezeit
  | alterspension
  | altesRecht
  | nichtInvalid
  | reha
  | pension
  | rehageld
  | kurz
  | nachfragen
  deriving DecidableEq, Repr

def lIP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Invaliditaetspension254 (`AustrianLawLean.ASVG.Invaliditaetspension254 ++ n)
def lRG (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Rehabilitationsgeld143a (`AustrianLawLean.ASVG.Rehabilitationsgeld143a ++ n)
def lI (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Invaliditaet255 (`AustrianLawLean.ASVG.Invaliditaet255 ++ n)

def rehaFrage (id : String) (ja nein : Baum Lage Blatt) : Baum Lage Blatt :=
  .fragen2 id "Haben Sie Anspruch auf eine zumutbare\nberufliche Rehabilitation (Umschulung)?" Lage.reha "NOR40275020" (lIP `anspruch) .nachfragen ja nein

def dauerFrage : Baum Lage Blatt :=
  .frage { id := "dauer", text := "Wie lange voraussichtlich?", zahl := 4
           antwort := fun i => if i = 0 then "dauerhaft" else if i = 1 then "vorüber-\ngehend, ab\n6 Monate" else if i = 2 then "kürzer als\n6 Monate" else "weiß nicht"
           wert := fun l => match l.dauer with | .dauerhaft => 0 | .abSechs => 1 | .kuerzer => 2 | .unklar => 3
           nor := "NOR40206242", url := lRG `anspruch } fun i =>
    match i with
    | ⟨0, _⟩ => rehaFrage "reha1" (.blatt .reha) (.blatt .pension)
    | ⟨1, _⟩ => rehaFrage "reha2" (.blatt .reha) (.blatt .rehageld)
    | ⟨2, _⟩ => .blatt .kurz
    | ⟨_, _⟩ => .blatt .nachfragen

/-- Der Weg bis zur Invalidität; `rest` setzt bei der Dauer fort. -/
def ivAnfang (rest : Baum Lage Blatt) : Baum Lage Blatt :=
  .fragen3 "warte" "Haben Sie genug Versicherungsmonate\n(Wartezeit, unter 50 Jahren meist\n60 in den letzten 10 Jahren)?" Lage.wartezeit "NOR40228013" (lIP `anspruch)
    (.fragen2 "alter" "Erfüllen Sie schon die Voraussetzungen\nfür eine Alterspension (nicht: Korridor-\npension) oder haben Sie eine?" Lage.alterspension "NOR40275020" (lIP `anspruch) .nachfragen
      (.blatt .alterspension)
      (.fragen2 "jg" "Sind Sie nach dem 1. Jänner 1964\ngeboren?" Lage.ab1964 "NOR40206242" (lRG `neuesRecht) .nachfragen
        (.fragen2 "inv" "Kommt das Gutachten der Pensions-\nversicherung zum Ergebnis: invalid?" Lage.invalid "NOR40275020" (lI `invalid) .nachfragen
          rest (.blatt .nichtInvalid))
        (.blatt .altesRecht)))
    (.blatt .keineWartezeit)
    (.blatt .nachfragen)

def ivBaum : Baum Lage Blatt := ivAnfang dauerFrage

def Blatt.kasten : Blatt → Kasten
  | .weiter => ⟨"weiter", "Weiter im\nzweiten Bild.", .ende, "NOR40275020", lIP `anspruch⟩
  | .keineWartezeit => ⟨"keine-warte", "Meist kein Anspruch. Ausnahmen: etwa\nArbeitsunfall, Berufskrankheit, 180\nBeitragsmonate oder vor 27 mit\n6 Monaten. Lassen Sie prüfen.", .ende, "NOR40228013", docs `AustrianLawLean.ASVG.WartezeitPension236 `AustrianLawLean.ASVG.WartezeitPension236.wartezeitErfuellt⟩
  | .alterspension => ⟨"k-alter", "Keine Invaliditätspension. Beantragen\nSie die Alterspension.", .ende, "NOR40275020", lIP `anspruch⟩
  | .altesRecht => ⟨"alt", "Offen: Es gelten die alten Regeln.\nFragen Sie die Pensionsversicherung\noder die Arbeiterkammer.", .ende, "NOR40206242", lRG `neuesRecht⟩
  | .nichtInvalid => ⟨"nicht", "Keine Pension, kein Rehageld. Lehnt\ndie Versicherung ab: Klage binnen\n3 Monaten. Fragen Sie nach beruflicher\nReha.", .ende, "NOR40275020", lI `invalid⟩
  | .reha => ⟨"reha", "Zuerst Rehabilitation (Umschulung),\nnoch keine Pension. Bescheid prüfen,\nKlagefrist 3 Monate.", .ende, "NOR40275020", lIP `anspruch⟩
  | .pension => ⟨"pension", "Invaliditätspension. Sie beginnt erst,\nwenn Sie die Arbeit aufgeben oder\nkarenzieren (außer Pflegegeld ab 3).\nAbgelehnt: Klage binnen 3 Monaten.", .ende, "NOR40275020", lIP `anspruch⟩
  | .rehageld => ⟨"rehageld", "Rehabilitationsgeld statt Pension,\nHöhe wie Krankengeld. Jährlich geprüft.\nAbgelehnt: Klage binnen 3 Monaten.", .ende, "NOR40206241", lRG `anspruch⟩
  | .kurz => ⟨"kurz", "Keine Pension, kein Rehageld. Krank-\nmeldung: Krankengeld (eigener Baum).", .ende, "NOR40206242", lRG `anspruch⟩
  | .nachfragen => ⟨"offen", "Offen: Stellen Sie den Antrag bei der\nPensionsversicherung. Er gilt zuerst\nfür Reha und Rehabilitationsgeld.\nFristen im Bescheid beachten.", .ende, "NOR40167641", lIP `anspruch⟩

/-! ## Zweites Bild: Habe ich Berufsschutz? -/

structure LageB where
  /-- Ab 60 und zehn Jahre (in den letzten 15) eine Tätigkeit, der Sie nicht mehr nachgehen können (§ 255 Abs 4)? -/
  alt60 : Wertung
  /-- Erlernten oder angelernten Beruf gehabt? -/
  qualifiziert : Wertung
  /-- Genug Monate in diesem Beruf (`gefordert`)? -/
  monate : Wertung
  /-- Härtefall (§ 255 Abs 3a)? -/
  haertefall : Wertung

inductive BlattB where
  | taetigkeit
  | berufsschutz
  | haertefall
  | alle
  | nachfragen
  deriving DecidableEq, Repr

def ungelernt : Baum LageB BlattB :=
  .fragen2 "haerte" "Ab 50, seit 12 Monaten arbeitslos, 360\nVersicherungs- davon 240 Beitragsmonate,\nnur noch leichte Arbeit im Sitzen, und\nbinnen eines Jahres kaum eine Stelle?" LageB.haertefall "NOR40275020" (lI `haertefall) .nachfragen
    (.blatt .haertefall) (.blatt .alle)

def schutzBaum : Baum LageB BlattB :=
  .fragen3 "sechzig" "Ab 60 und 10 Jahre (in den letzten 15)\nin einer Tätigkeit, der Sie jetzt nicht\nmehr nachgehen können?" LageB.alt60 "NOR40275020" (lI `taetigkeitsschutz)
    (.blatt .taetigkeit)
    (.fragen2 "beruf" "Haben Sie einen Beruf erlernt\noder angelernt?" LageB.qualifiziert "NOR40275020" (lI `berufsschutz) .nachfragen
      (.fragen2 "monate" "In den letzten 15 Jahren 90 Monate in\ndiesem Beruf? (Ausbildung kürzer her:\nhalb so viele Monate seit dem Abschluss,\nmindestens 12)" LageB.monate "NOR40275020" (lI `gefordert) .nachfragen
        (.blatt .berufsschutz) ungelernt)
      ungelernt)
    (.blatt .nachfragen)

def BlattB.kasten : BlattB → Kasten
  | .taetigkeit => ⟨"taetigkeit", "Tätigkeitsschutz: Es zählt, ob Sie\ndiese eine Tätigkeit (mit zumutbaren\nÄnderungen) noch ausüben können.", .ende, "NOR40275020", lI `taetigkeitsschutz⟩
  | .berufsschutz => ⟨"schutz", "Berufsschutz: Verwiesen werden dürfen\nSie nur auf Berufe Ihrer Gruppe. Invalid,\nwenn die Leistung unter die Hälfte sinkt.", .ende, "NOR40275020", lI `berufsschutz⟩
  | .haertefall => ⟨"k-haerte", "Härtefall: auch ohne Berufsschutz\nkann Invalidität bejaht werden.", .ende, "NOR40275020", lI `haertefall⟩
  | .alle => ⟨"alle", "Kein Schutz: Es zählt jede zumutbare\nArbeit am Arbeitsmarkt. Invalid nur, wenn Sie nicht\nmehr die Hälfte des üblichen Entgelts\nverdienen können.", .ende, "NOR40275020", lI `invalid⟩
  | .nachfragen => ⟨"b-offen", "Offen: Sammeln Sie Zeugnisse und\nBeschäftigungszeiten und lassen Sie sich\n(AK, Pensionsversicherung) beraten.", .ende, "NOR40275020", lI `berufsschutz⟩

def ivDiagramm : Diagramm :=
  zeichnen "Invaliditätspension: Gibt es überhaupt einen Anspruch?\nAngestellte: Berufsunfähigkeit, ähnliche Regeln." Blatt.kasten (ivAnfang (.blatt .weiter))

def dauerDiagramm : Diagramm :=
  zeichnen "Invalid: Reha, Rehabilitationsgeld oder Pension?" Blatt.kasten dauerFrage

def schutzDiagramm : Diagramm :=
  zeichnen "Was zählt bei der Prüfung? Berufsschutz, Tätigkeitsschutz, Härtefall." BlattB.kasten schutzBaum

/-! ## Vergleich mit dem Modell -/

/-- Lage zum Muster von `anspruch`. -/
def lage (i d r : Wertung) : Lage := ⟨.ja, .nein, .ja, i, if d = .ja then .dauerhaft else .abSechs, r⟩

/-- Ein Fall mit erfüllter Wartezeit, ohne Alterspension. -/
def fall (g s : Datum) (i d r : Wertung) : Invaliditaetspension254.Fall := ⟨g, s, i, d, r, true, false, false⟩

/-- **Satz:** Der Baum sagt ‚Pension‘ genau dann, wenn `anspruch` es bejaht (Stichtag ab 2014, Jahrgang 1964 oder jünger nach dem 1. Jänner). -/
theorem iv_pension_wie_modell (g s : Datum) (i r : Wertung) (d : Bool) (hs : s.lt ⟨2014, 1, 1⟩ = false) (hg : Rehabilitationsgeld143a.neuesRecht g = .ja) :
    (auswerten (lage i (.ofBool d) r) ivBaum = .pension ↔ Invaliditaetspension254.anspruch (fall g s i (.ofBool d) r) = .ja) := by
  have e : auswerten (lage i (.ofBool d) r) ivBaum =
      (match i with
        | .ja => if d then (match r with | .ja => .reha | .nein => .pension | .offen => .nachfragen)
                  else (match r with | .ja => .reha | .nein => .rehageld | .offen => .nachfragen)
        | .nein => .nichtInvalid
        | .offen => .nachfragen) := by
    cases i <;> cases d <;> cases r <;> rfl
  rw [e]
  unfold Invaliditaetspension254.anspruch fall
  simp only [hs, hg]
  cases i <;> cases d <;> cases r <;> decide

/-- **Satz:** Bei vorübergehender Invalidität ohne Reha-Anspruch sagt der Baum ‚Rehabilitationsgeld‘, und das Modell gewährt es ab dem Stichtag. -/
theorem iv_rehageld_wie_modell :
    auswerten (lage .ja .nein .nein) ivBaum = .rehageld ∧
    Rehabilitationsgeld143a.anspruch ⟨1980, 5, 5⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ true .ja = .ja ∧
    Invaliditaetspension254.anspruch (fall ⟨1980, 5, 5⟩ ⟨2026, 3, 1⟩ .ja .nein .nein) = .nein := by
  decide

/-- **Satz:** Die Frage zu den Monaten folgt `gefordert`: Der Baum sagt ‚Berufsschutz‘ genau bei `berufsschutz`. -/
theorem iv_berufsschutz_wie_modell (seitEnde monate : Nat) (q : Bool) :
    (auswerten ⟨.nein, .ofBool q, .ofBool (decide (Invaliditaet255.gefordert seitEnde ≤ monate)), .nein⟩ schutzBaum = .berufsschutz ↔
      Invaliditaet255.berufsschutz (.ofBool q) seitEnde monate = .ja) ∧
    Invaliditaet255.gefordert 200 = 90 ∧ Invaliditaet255.gefordert 100 = 50 ∧ Invaliditaet255.gefordert 10 = 12 := by
  refine ⟨?_, by decide, by decide, by decide⟩
  unfold Invaliditaet255.berufsschutz
  cases q <;> by_cases h : Invaliditaet255.gefordert seitEnde ≤ monate <;> simp only [h, decide_true, decide_false] <;> decide

/-- **Satz:** Tätigkeitsschutz und Härtefall folgen den Modellen; ohne beide und ohne Berufsschutz zählt jede Arbeit. -/
theorem iv_sonderschutz_wie_modell :
    Invaliditaet255.taetigkeitsschutz ⟨2026, 3, 1⟩ Invaliditaet255.musterTaetigkeit = .ja ∧
    auswerten ⟨.ja, .offen, .offen, .offen⟩ schutzBaum = .taetigkeit ∧
    Invaliditaet255.haertefall ⟨2026, 5, 1⟩ Invaliditaet255.musterHaertefall = .ja ∧
    auswerten ⟨.nein, .nein, .nein, .ja⟩ schutzBaum = .haertefall ∧ auswerten ⟨.nein, .nein, .nein, .nein⟩ schutzBaum = .alle := by
  decide +kernel

theorem iv_offen_sichtbar : offeneGezeichnet Blatt.kasten [ivAnfang (.blatt .weiter)] = true ∧ offeneGezeichnet Blatt.kasten [dauerFrage] = true ∧ offeneGezeichnet BlattB.kasten [schutzBaum] = true := by decide +kernel

theorem iv_verlinkt : alleKnotenVerlinkt ivDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true ∧ alleKnotenVerlinkt schutzDiagramm = true := by decide +kernel

theorem iv_wohlgeformt : ivDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt ∧ schutzDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem iv_pfeile_eindeutig :
    (ivDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (schutzDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def proben : List Lage := [Dauer.dauerhaft, .abSechs, .kuerzer, .unklar].flatMap fun d =>
  ((⟨.ja, .nein, .ja, .ja, d, .nein⟩ : Lage) :: [[Wertung.ja, .nein, .offen].map fun w => { (⟨.ja, .nein, .ja, .ja, d, .nein⟩ : Lage) with wartezeit := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨.ja, .nein, .ja, .ja, d, .nein⟩ : Lage) with alterspension := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨.ja, .nein, .ja, .ja, d, .nein⟩ : Lage) with ab1964 := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨.ja, .nein, .ja, .ja, d, .nein⟩ : Lage) with invalid := w },
      [Wertung.ja, .nein, .offen].map fun w => { (⟨.ja, .nein, .ja, .ja, d, .nein⟩ : Lage) with reha := w }].flatten)
def probenB : List LageB := [Wertung.ja, .nein, .offen].flatMap fun a => [Wertung.ja, .nein, .offen].flatMap fun b => [Wertung.ja, .nein, .offen].flatMap fun c => [Wertung.ja, .nein, .offen].map fun d => ⟨a, b, c, d⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem iv_proben :
    (proben.map fun l => auswerten l ivBaum) =
      [.pension, .pension, .keineWartezeit, .nachfragen, .alterspension, .pension, .nachfragen, .pension, .altesRecht, .nachfragen, .pension,
      .nichtInvalid, .nachfragen, .reha, .pension, .nachfragen, .rehageld, .rehageld, .keineWartezeit, .nachfragen, .alterspension, .rehageld,
      .nachfragen, .rehageld, .altesRecht, .nachfragen, .rehageld, .nichtInvalid, .nachfragen, .reha, .rehageld, .nachfragen, .kurz, .kurz,
      .keineWartezeit, .nachfragen, .alterspension, .kurz, .nachfragen, .kurz, .altesRecht, .nachfragen, .kurz, .nichtInvalid, .nachfragen, .kurz,
      .kurz, .kurz, .nachfragen, .nachfragen, .keineWartezeit, .nachfragen, .alterspension, .nachfragen, .nachfragen, .nachfragen, .altesRecht,
      .nachfragen, .nachfragen, .nichtInvalid, .nachfragen, .nachfragen, .nachfragen, .nachfragen] ∧
    (proben.map fun l => auswerten l dauerFrage) =
      [.pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .pension, .reha,
      .pension, .nachfragen, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld, .rehageld,
      .rehageld, .rehageld, .reha, .rehageld, .nachfragen, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz, .kurz,
      .kurz, .kurz, .kurz, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen] ∧
    (probenB.map fun l => auswerten l schutzBaum) =
      [.taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit,
      .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit,
      .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .taetigkeit, .berufsschutz, .berufsschutz, .berufsschutz, .haertefall, .alle, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .haertefall, .alle, .nachfragen, .haertefall, .alle, .nachfragen, .haertefall, .alle, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem iv_kanten :
    (ivDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["warte|ja|alter", "alter|ja|k-alter", "alter|nein|jg", "jg|ja|inv", "inv|ja|weiter", "inv|nein|nicht", "jg|nein|alt",
       "warte|nein|keine-warte", "warte|unklar|offen"] ∧
    (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["dauer|dauerhaft|reha1", "reha1|ja|reha", "reha1|nein|pension", "dauer|vorüber-\ngehend, ab\n6 Monate|reha2", "reha2|ja|reha",
       "reha2|nein|rehageld", "dauer|kürzer als\n6 Monate|kurz", "dauer|weiß nicht|offen"] ∧
    (schutzDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["sechzig|ja|taetigkeit", "sechzig|nein|beruf", "beruf|ja|monate", "monate|ja|schutz", "monate|nein|haerte", "haerte|ja|k-haerte",
       "haerte|nein|alle", "beruf|nein|haerte", "sechzig|unklar|b-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammInvaliditaet
