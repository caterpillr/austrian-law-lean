import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.VersicherungsBeginn10
import AustrianLawLean.ASVG.Lohnabzug60
import AustrianLawLean.ASVG.Verjaehrung68
import AustrianLawLean.ASVG.Dienstgebermeldung34

/-!
# Entscheidungsbaum ‚Nicht oder falsch angemeldet: Bin ich versichert?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 5 (`NOR40264322`), § 10
(`NOR40262577`), § 33 (`NOR40269755`), § 60 (`NOR40172552`), § 68 (`NOR40119801`), § 410 (`NOR40151859`).

Zwei Bilder: (1) Bin ich versichert (§§ 4, 5, 7, 10 ASVG, `NOR40262577`, `NOR40264322`)? (2) Was tun, wenn die Anmeldung fehlt oder falsch ist (§§ 33, 60, 68, 410 ASVG)? Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.Pflichtversicherung`, `ASVG.VersicherungsBeginn10`, `ASVG.Lohnabzug60` und `ASVG.Verjaehrung68`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Die Pflichtversicherung beginnt mit dem Arbeitsantritt, auch ohne Anmeldung (`am_beginn_wie_modell`).
* **Befund:** Bei Dienstnehmern entscheidet die Geringfügigkeitsgrenze über alle Jobs zusammen; Lehrlinge sind nie geringfügig (`am_grenze_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Die Grenze ist die für 2026 und 2027 geltende (551,10 Euro), `ASVG.Pflichtversicherung.grenze2026`.

## Nicht modelliert

Ausnahmen (etwa öffentlich-rechtliche Dienstverhältnisse), Selbständige nach GSVG, die Ausnahmen beim Hausbesorger (nur in der Frage), Formalversicherung (§§ 21, 22), Strafen für Dienstgeber.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nicht angemeldet als Entscheidungsbaum (§§ 4, 5, 10, 60, 68 ASVG) | `am_grenze_wie_modell`, `am_frei_wie_modell`, `am_beginn_wie_modell`, `am_abzug_wie_modell`, `am_verjaehrung_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammAnmeldung

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

structure Lage where
  art : Option Pflichtversicherung.Art
  /-- Gesamtes Entgelt im Monat über alle Jobs, in Cent. -/
  entgelt : Option Nat
  /-- Nur wegen Beginn, Ende oder Kurzarbeit im Monat darunter, oder Hausbesorger (§ 5 Abs 3)? -/
  teilmonat : Wertung
  /-- Freier Dienstvertrag: Sind die Voraussetzungen des § 4 Abs 4 erfüllt? -/
  frei : Wertung

inductive Blatt where
  | voll
  | unfall
  | selbstaendig
  | nachfragen
  deriving DecidableEq, Repr

def lP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Pflichtversicherung (`AustrianLawLean.ASVG.Pflichtversicherung ++ n)

def grenzeFrage : Baum Lage Blatt :=
  .frage { id := "grenze", text := "Verdienen Sie im Monat mit allen Jobs\nzusammen mehr als 551,10 Euro (2026\nund 2027)?", zahl := 3
           antwort := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "weiß nicht"
           wert := fun l => match l.entgelt with | none => 2 | some e => if e ≤ Pflichtversicherung.grenze2026 then 1 else 0
           nor := "NOR40264322", url := lP `geringfuegig } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .voll
    | ⟨1, _⟩ => .fragen2 "teil" "Nur wegen Beginn, Ende oder Unter-\nbrechung im Monat (für 1 Monat oder\nunbefristet vereinbart), wegen Kurzarbeit,\noder Hausbesorger nach dem Haus-\nbesorgergesetz (nicht in Karenz oder\nMutterschutz)?" Lage.teilmonat "NOR40264322" (lP `geringfuegig) .nachfragen
        (.blatt .voll) (.blatt .unfall)
    | ⟨_, _⟩ => .blatt .nachfragen

def artBaum : Baum Lage Blatt :=
  .frage { id := "art", text := "Welchen Vertrag haben Sie?", zahl := 5
           antwort := fun i => if i = 0 then "Dienst- oder\nArbeitsvertrag\n(auch Heim-\narbeit)" else if i = 1 then "freier\nDienstvertrag" else if i = 2 then "Lehrvertrag" else if i = 3 then "Werkvertrag,\nselbständig" else "weiß nicht"
           wert := fun l => match l.art with
             | some .dienstnehmer | some .heimarbeiter => 0
             | some .freierDienstnehmer => 1
             | some .lehrling => 2
             | some .weder => 3
             | none => 4
           nor := "NOR40264322", url := lP `versicherung } fun i =>
    match i with
    | ⟨0, _⟩ => grenzeFrage
    | ⟨1, _⟩ => .fragen2 "frei" "Für eine Firma, einen Verein oder eine\nöffentliche Stelle, gegen Entgelt, meist selbst,\nohne wesentliche eigene Betriebsmittel, und\nnicht schon nach GSVG, BSVG oder FSVG\n(oder als Künstler, Kammerberuf) versichert?" Lage.frei "NOR40264322" (lP `versicherung) .nachfragen
        grenzeFrage (.blatt .selbstaendig)
    | ⟨2, _⟩ => .blatt .voll
    | ⟨3, _⟩ => .blatt .selbstaendig
    | ⟨_, _⟩ => .blatt .nachfragen

def Blatt.kasten : Blatt → Kasten
  | .voll => ⟨"voll", "Voll versichert (krank, Unfall, Pension),\nab dem ersten Arbeitstag, auch ohne\nAnmeldung. Zweites Bild: Was tun?\nAusnahmen: etwa Beamte.", .ende, "NOR40262577", docs `AustrianLawLean.ASVG.VersicherungsBeginn10 `AustrianLawLean.ASVG.VersicherungsBeginn10.beginn⟩
  | .unfall => ⟨"unfall", "Geringfügig: nur unfallversichert.\nKranken- und Pensionsversicherung gibt\nes freiwillig (Selbstversicherung bei\nder Krankenkasse).", .ende, "NOR40264322", lP `selbstversicherungGeringfuegig⟩
  | .selbstaendig => ⟨"selbst", "Offen: Selbständige (auch freie Verträge,\ndie § 4 Abs 4 nicht erfasst) haben eigene\nRegeln. Sind Sie in Wahrheit angestellt,\nverlangen Sie einen Bescheid der Kasse.", .ende, "NOR40264322", lP `versicherung⟩
  | .nachfragen => ⟨"offen", "Offen: Fragen Sie bei Ihrer Kranken-\nkasse (ÖGK) oder der Arbeiterkammer,\nob Sie versichert sind.", .ende, "NOR40264322", lP `versicherung⟩

/-! ## Zweites Bild: Was tun? -/

/-- Was stimmt an der Anmeldung nicht? -/
inductive Fehler where
  | gar
  | zuWenig
  | unbekannt
  deriving DecidableEq, Repr

inductive BlattT where
  | gar
  | zuWenig
  | pruefen
  deriving DecidableEq, Repr

structure LageT where
  fehler : Fehler

def lVj : String := docs `AustrianLawLean.ASVG.Verjaehrung68 `AustrianLawLean.ASVG.Verjaehrung68.feststellungsJahre
def lAbz : String := docs `AustrianLawLean.ASVG.Lohnabzug60 `AustrianLawLean.ASVG.Lohnabzug60.abzugZulaessig

def tunBaum : Baum LageT BlattT :=
  .frage { id := "was", text := "Was stimmt nicht?", zahl := 3
           antwort := fun i => if i = 0 then "gar nicht\nangemeldet" else if i = 1 then "zu wenig\nStunden oder\nLohn" else "weiß nicht"
           wert := fun l => match l.fehler with | .gar => 0 | .zuWenig => 1 | .unbekannt => 2
           nor := "NOR40269755", url := docs `AustrianLawLean.ASVG.Dienstgebermeldung34 `AustrianLawLean.ASVG.Dienstgebermeldung34.anmeldungVorArbeitsantritt } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .gar
    | ⟨1, _⟩ => .blatt .zuWenig
    | ⟨_, _⟩ => .blatt .pruefen

def BlattT.kasten : BlattT → Kasten
  | .gar => ⟨"gar", "Rasch zur ÖGK mit Belegen und Bescheid\nverlangen: Verjährte Zeiten können für die\nPension fehlen. Beiträge verjähren meist\nnach 3, hier oft 5 Jahren; die Frist beginnt\nbei fehlender Meldung erst mit der Meldung.\nIhren Anteil darf der Arbeitgeber nur beim\nnächsten Lohn abziehen, außer die Nach-\nzahlung ist nicht seine Schuld.", .ende, "NOR40172552", lAbz⟩
  | .zuWenig => ⟨"zuwenig", "Arbeitszeit und Lohn aufschreiben, bei der\nÖGK melden. Nicht warten: Verjährte Zeiten\nkönnen für die Pension fehlen. Beiträge\nverjähren meist nach 3 Jahren, bei erkenn-\nbar falschen Angaben nach 5; wurde nicht\nrechtzeitig gemeldet, erst ab der Meldung.\nLohn auch arbeitsrechtlich fordern.", .ende, "NOR40119801", lVj⟩
  | .pruefen => ⟨"pruefen", "Fragen Sie bei der ÖGK nach Ihrer\nAnmeldung (Versicherungsdatenauszug).\nStimmt etwas nicht, Bescheid verlangen.", .ende, "NOR40151859", lVj⟩

def artDiagramm : Diagramm :=
  zeichnen "Bin ich versichert?\nDie Versicherung entsteht von selbst, die Anmeldung ist nur die Meldung an die Kasse." Blatt.kasten artBaum

def tunDiagramm : Diagramm :=
  { zeichnen "Nicht oder falsch angemeldet: Was tun?\nKrank oder verunglückt? Trotzdem zum Arzt und den Arbeitgeber nennen." BlattT.kasten tunBaum with richtung := .linksRechts }

/-! ## Vergleich mit dem Modell -/

/-- Beschäftigung aus einer Lage. -/
def beschaeftigung (art : Pflichtversicherung.Art) (entgelt : Nat) (teil : Bool) : Pflichtversicherung.Beschaeftigung :=
  { art, entgelt, nurTeilmonatOderKurzarbeit := teil }

/-- **Satz:** Der Baum sagt ‚voll versichert‘ genau, wenn `versicherung` es sagt: für Dienstnehmer, freie Dienstnehmer und Lehrlinge, jeden Betrag (alle Jobs
    zusammen) und jeden Teilmonat; sonst ‚nur unfallversichert‘. -/
theorem am_grenze_wie_modell (art : Pflichtversicherung.Art) (ha : art = .dienstnehmer ∨ art = .freierDienstnehmer ∨ art = .lehrling) (e andere : Nat) (teil : Bool) :
    (auswerten ⟨some art, some (e + andere), .ofBool teil, .ja⟩ artBaum = .voll ↔
      Pflichtversicherung.versicherung Pflichtversicherung.grenze2026 (beschaeftigung art e teil) andere = .vollversichert) ∧
    (auswerten ⟨some art, some (e + andere), .ofBool teil, .ja⟩ artBaum = .unfall ↔
      Pflichtversicherung.versicherung Pflichtversicherung.grenze2026 (beschaeftigung art e teil) andere = .nurUnfallversichert) := by
  have eb : ∀ (s : Option Nat) (t : Bool), auswerten ⟨some art, s, .ofBool t, .ja⟩ artBaum =
      (if art = .lehrling then .voll else match s with
        | none => .nachfragen
        | some x => if x ≤ Pflichtversicherung.grenze2026 then (if t then .voll else .unfall) else .voll) := by
    intro s t
    have g : ∀ (a : Pflichtversicherung.Art) (s : Option Nat) (t : Bool), auswerten ⟨some a, s, .ofBool t, .ja⟩ grenzeFrage =
        (match s with
          | none => .nachfragen
          | some x => if x ≤ Pflichtversicherung.grenze2026 then (if t then .voll else .unfall) else .voll) := by
      intro a s t
      cases s with
      | none => rfl
      | some x =>
        unfold grenzeFrage auswerten
        dsimp only
        by_cases hx : x ≤ Pflichtversicherung.grenze2026
        · rw [ite_eq_left hx, ite_eq_left hx]; cases t <;> rfl
        · rw [ite_eq_right hx, ite_eq_right hx]; rfl
    rcases ha with h | h | h <;> subst h
    · show auswerten _ grenzeFrage = _; rw [g]; rfl
    · show auswerten _ grenzeFrage = _; rw [g]; rfl
    · cases s <;> cases t <;> rfl
  rw [eb]
  have hw : art ≠ .weder := by rcases ha with h | h | h <;> subst h <;> decide
  by_cases hl : art = .lehrling
  · simp [hl, Pflichtversicherung.versicherung, Pflichtversicherung.geringfuegig, beschaeftigung]
  · by_cases hg : e + andere ≤ Pflichtversicherung.grenze2026 <;> cases teil <;>
      simp [hl, hw, hg, Pflichtversicherung.versicherung, Pflichtversicherung.geringfuegig, beschaeftigung]

/-- **Satz:** Ein freier Dienstvertrag, der § 4 Abs 4 nicht erfüllt, führt nicht zu ‚voll versichert‘: Im Modell ist er `weder`, ohne Tatbestand. -/
theorem am_frei_wie_modell (e : Nat) :
    auswerten ⟨some .freierDienstnehmer, some e, .nein, .nein⟩ artBaum = .selbstaendig ∧
    Pflichtversicherung.versicherung Pflichtversicherung.grenze2026 (beschaeftigung .weder e false) 0 = .keinTatbestand ∧
    auswerten ⟨some .freierDienstnehmer, some (Pflichtversicherung.grenze2026 + 1), .nein, .ja⟩ artBaum = .voll := by
  refine ⟨rfl, rfl, by decide⟩

/-- **Satz:** Die Pflichtversicherung beginnt beim Arbeitsantritt, auch ohne Anmeldung (§ 10 Abs 1). -/
theorem am_beginn_wie_modell (antritt : Datum) :
    VersicherungsBeginn10.beginnRoh (.beschaeftigung antritt none) = some antritt ∧ auswerten ⟨some .lehrling, none, .nein, .ja⟩ artBaum = .voll :=
  ⟨rfl, rfl⟩

/-- **Satz:** Nachgeholte Beiträge: Abziehen geht bei der nächsten Zahlung, später nur ohne Verschulden (§ 60 Abs 1). -/
theorem am_abzug_wie_modell (w : Wertung) :
    Lohnabzug60.abzugZulaessig false ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ w = .ja ∧ Lohnabzug60.abzugZulaessig false ⟨2027, 4, 1⟩ ⟨2027, 3, 31⟩ w = w ∧
    auswerten ⟨.gar⟩ tunBaum = .gar := by
  refine ⟨?_, ?_, rfl⟩
  · cases w <;> decide
  · cases w <;> decide

/-- **Satz:** Die Angaben im Kasten: 3 Jahre, bei erkennbar falschen Angaben 5; bei verspäteter Meldung beginnt die Frist erst mit ihr, ohne Meldung
    noch nicht (§ 68 Abs 1). -/
theorem am_verjaehrung_wie_modell :
    Verjaehrung68.fristbeginn ⟨2027, 1, 15⟩ .nie = none ∧ Verjaehrung68.fristbeginn ⟨2027, 1, 15⟩ (.verspaetet ⟨2030, 3, 1⟩) = some ⟨2030, 3, 1⟩ ∧
    Verjaehrung68.feststellungsJahre false .nein = some 3 ∧ Verjaehrung68.feststellungsJahre true .ja = some 5 ∧ auswerten ⟨.zuWenig⟩ tunBaum = .zuWenig := by
  decide

theorem am_offen_sichtbar : offeneGezeichnet Blatt.kasten [artBaum] = true ∧ offeneGezeichnet BlattT.kasten [tunBaum] = true := by decide +kernel

theorem am_verlinkt : alleKnotenVerlinkt artDiagramm = true ∧ alleKnotenVerlinkt tunDiagramm = true := by decide +kernel

theorem am_wohlgeformt : artDiagramm.Wohlgeformt ∧ tunDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem am_pfeile_eindeutig :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (tunDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def proben : List Lage := [none, some Pflichtversicherung.Art.dienstnehmer, some .freierDienstnehmer, some .lehrling, some .weder].flatMap fun a =>
  [none, some Pflichtversicherung.grenze2026, some (Pflichtversicherung.grenze2026 + 1)].flatMap fun e => [Wertung.ja, .nein, .offen].flatMap fun t =>
  [Wertung.ja, .nein, .offen].map fun fr => ⟨a, e, t, fr⟩
def probenT : List LageT := [Fehler.gar, .zuWenig, .unbekannt].map fun f => ⟨f⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem am_proben :
    (proben.map fun l => auswerten l artBaum) = [.nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .voll, .voll, .voll, .unfall, .unfall, .unfall,
       .nachfragen, .nachfragen, .nachfragen, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .nachfragen, .selbstaendig,
       .nachfragen, .nachfragen, .selbstaendig, .nachfragen, .nachfragen, .selbstaendig, .nachfragen, .voll, .selbstaendig, .nachfragen,
       .unfall, .selbstaendig, .nachfragen, .nachfragen, .selbstaendig, .nachfragen, .voll, .selbstaendig, .nachfragen, .voll,
       .selbstaendig, .nachfragen, .voll, .selbstaendig, .nachfragen, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll,
       .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll, .voll,
       .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig,
       .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig,
       .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig, .selbstaendig,
       .selbstaendig, .selbstaendig, .selbstaendig] ∧
    (probenT.map fun l => auswerten l tunBaum) = [.gar, .zuWenig, .pruefen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem am_kanten :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["art|Dienst- oder\nArbeitsvertrag\n(auch Heim-\narbeit)|grenze", "grenze|ja|voll", "grenze|nein|teil", "teil|ja|voll", "teil|nein|unfall",
       "grenze|weiß nicht|offen", "art|freier\nDienstvertrag|frei", "frei|ja|grenze", "frei|nein|selbst", "art|Lehrvertrag|voll",
       "art|Werkvertrag,\nselbständig|selbst", "art|weiß nicht|offen"] ∧
    (tunDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["was|gar nicht\nangemeldet|gar", "was|zu wenig\nStunden oder\nLohn|zuwenig", "was|weiß nicht|pruefen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammAnmeldung
