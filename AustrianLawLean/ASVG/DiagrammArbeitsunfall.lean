import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Arbeitsunfall
import AustrianLawLean.ASVG.Gleichgestellt176
import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.ASVG.Unfallheilbehandlung189

/-!
# Entscheidungsbaum ‚Arbeitsunfall: Was steht mir zu?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 175 (`NOR40264390`), § 203
(`NOR40121022`).

Drei Bilder: (1) War es ein Arbeitsunfall (§§ 175, 176 ASVG, `NOR40264390`)? (2) Unfall am Weg oder in der Pause (§ 175 Abs 2 ASVG). (3) Was steht mir zu (§§ 189, 191, 203 ASVG, `NOR40121022`)? Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.Arbeitsunfall`, `ASVG.Versehrtenrente` und `ASVG.Unfallheilbehandlung189`; die Vergleichssätze stehen unten. Der Grad der Minderung der Erwerbsfähigkeit ist eine Feststellung.

## Befunde

* **Befund:** In der Pause zählt der Weg, auch nach Hause; das Essen selbst nur in der Nähe der Arbeit, nicht in der eigenen Wohnung (`au_pause_wie_modell`).
* **Befund:** Die Rente beginnt bei 20 Prozent; bei Unfällen beim Besuch von Schule, Universität oder Kindergarten und bei bestimmten Berufskrankheiten bei 50 Prozent, jeweils über drei Monate (`au_rente_wie_modell`, `au_schwelle_wie_modell`).

## Spannungen

Keine eigenen; die gemischten Wege sind in `ASVG.Arbeitsunfall` behandelt, das Bild endet dort mit ‚offen‘.

## Annahmen

* Die Frage zur Tätigkeit fasst örtlichen, zeitlichen und ursächlichen Zusammenhang (§ 175 Abs 1) zusammen.

## Nicht modelliert

Berufskrankheiten im Einzelnen, § 176 (gleichgestellte Unfälle, `ASVG.Gleichgestellt176`) als eigener Weg, Alkohol und Unterbrechung als eigene Fragen (nur Vorbehalt im Kasten), Höhe der Rente, Integritätsabgeltung, Übergangsgeld, Rehabilitation, Hilfsmittel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Arbeitsunfall als Entscheidungsbaum (§§ 175, 176, 189, 191, 203 ASVG) | `au_weg_wie_modell`, `au_pause_wie_modell`, `au_tele_wie_modell`, `au_rente_wie_modell`, `au_schwelle_wie_modell`, `au_heilbehandlung_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammArbeitsunfall

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Wo passierte der Unfall? -/
inductive Ort where
  | arbeit
  | weg
  | pause
  | telearbeit
  | freizeit
  | unklar
  deriving DecidableEq, Repr

/-- Welche Art Weg war es? -/
inductive Weg where
  | direkt
  | privat
  | arzt
  | unklar
  deriving DecidableEq, Repr

/-- Wo in der Pause? -/
inductive Pause where
  | wegEssen
  | essenNahArbeit
  | essenZuHause
  | weiterWeg
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Unfall weiß. -/
structure Lage where
  ort : Ort
  /-- Zur Arbeitszeit bei etwas, das zur Arbeit gehört? -/
  dienstlich : Wertung
  weg : Weg
  /-- Dem Dienstgeber den Arztbesuch vorher gesagt? -/
  arztGesagt : Wertung
  pause : Pause
  /-- Telearbeit in der eigenen Wohnung, bei Angehörigen oder im Coworking in der Nähe? -/
  telEng : Wertung

inductive Blatt where
  | ja
  | keinDienstlich
  | wegPrivat
  | arztNein
  | pauseNein
  | telWege
  | telWeit
  | freizeit
  | weiter
  | nachfragen
  deriving DecidableEq, Repr

def l175 (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Arbeitsunfall (`AustrianLawLean.ASVG.Arbeitsunfall ++ n)
def l176 (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Gleichgestellt176 (`AustrianLawLean.ASVG.Gleichgestellt176 ++ n)
def l203 (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Versehrtenrente (`AustrianLawLean.ASVG.Versehrtenrente ++ n)
def l189 (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Unfallheilbehandlung189 (`AustrianLawLean.ASVG.Unfallheilbehandlung189 ++ n)

def arbeitFrage : Baum Lage Blatt :=
  .fragen2 "dienst" "Hängt der Unfall nach Ort, Zeit und\nUrsache mit der Arbeit zusammen?" Lage.dienstlich "NOR40264390" (l175 `arbeitsunfall) .nachfragen
    (.blatt .ja) (.blatt .keinDienstlich)

def wegFrage : Baum Lage Blatt :=
  .frage { id := "weg", text := "Welcher Weg war es?", zahl := 4
           antwort := fun i => if i = 0 then "Weg zur oder\nvon der Arbeit\n(auch Kind mit\nAufsicht\nbringen)" else if i = 1 then "privater\nUmweg" else if i = 2 then "Weg zum\nArzt" else "weiß nicht,\ngemischt"
           wert := fun l => match l.weg with | .direkt => 0 | .privat => 1 | .arzt => 2 | .unklar => 3
           nor := "NOR40264390", url := l175 `wegGeschuetzt } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .ja
    | ⟨1, _⟩ => .blatt .wegPrivat
    | ⟨2, _⟩ => .fragen2 "arzt" "Haben Sie der Firma den Arztbesuch\nvor dem Weg gesagt?" Lage.arztGesagt "NOR40264390" (l175 `sondertatbestand) .nachfragen
        (.blatt .ja) (.blatt .arztNein)
    | ⟨_, _⟩ => .blatt .nachfragen

def pauseFrage : Baum Lage Blatt :=
  .frage { id := "pause", text := "Wo waren Sie in der Pause?", zahl := 5
           antwort := fun i => if i = 0 then "Weg zum\nEssen nahe\noder heim" else if i = 1 then "beim Essen\nnahe der\nArbeit" else if i = 2 then "beim Essen\nzu Hause" else if i = 3 then "weiter weg,\nnicht zu\nHause" else "weiß nicht"
           wert := fun l => match l.pause with | .wegEssen => 0 | .essenNahArbeit => 1 | .essenZuHause => 2 | .weiterWeg => 3 | .unklar => 4
           nor := "NOR40264390", url := l175 `sondertatbestand } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .ja
    | ⟨1, _⟩ => .blatt .ja
    | ⟨2, _⟩ => .blatt .pauseNein
    | ⟨3, _⟩ => .blatt .pauseNein
    | ⟨_, _⟩ => .blatt .nachfragen

def teleFrage : Baum Lage Blatt :=
  .fragen2 "teld" "Hängt der Unfall nach Zeit und\nUrsache mit der Arbeit zusammen?" Lage.dienstlich "NOR40264390" (l175 `telearbeitUnfall) .nachfragen
    (.blatt .ja)
    (.fragen2 "telort" "Arbeiten Sie dort an Ihrem Wohnsitz,\noder bei nahen Angehörigen oder im\nCoworking (in der Nähe oder so weit\nwie Ihr Arbeitsweg)?" Lage.telEng "NOR40264390" (l175 `engerenSinn) .nachfragen
      (.blatt .telWege) (.blatt .telWeit))

def auBaum : Baum Lage Blatt :=
  .frage { id := "wo", text := "Wobei ist der Unfall passiert?", zahl := 5
           antwort := fun i => if i = 0 then "bei der\nArbeit" else if i = 1 then "Homeoffice,\nTelearbeit" else if i = 2 then "am Weg oder\nin der Pause" else if i = 3 then "Freizeit" else "weiß nicht"
           wert := fun l => match l.ort with | .arbeit => 0 | .telearbeit => 1 | .weg => 2 | .pause => 2 | .freizeit => 3 | .unklar => 4
           nor := "NOR40264390", url := l175 `arbeitsunfall } fun i =>
    match i with
    | ⟨0, _⟩ => arbeitFrage
    | ⟨1, _⟩ => teleFrage
    | ⟨2, _⟩ => .blatt .weiter
    | ⟨3, _⟩ => .blatt .freizeit
    | ⟨_, _⟩ => .blatt .nachfragen

/-- Zweites Bild: Unfall am Weg oder in der Pause. -/
def unterwegsBaum : Baum Lage Blatt :=
  .frage { id := "unterwegs", text := "Waren Sie am Weg oder in der Pause?", zahl := 3
           antwort := fun i => if i = 0 then "am Weg" else if i = 1 then "in der\nPause" else "weiß nicht"
           wert := fun l => match l.ort with | .weg => 0 | .pause => 1 | _ => 2
           nor := "NOR40264390", url := l175 `wegGeschuetzt } fun i =>
    match i with
    | ⟨0, _⟩ => wegFrage
    | ⟨1, _⟩ => pauseFrage
    | ⟨_, _⟩ => .blatt .nachfragen

def Blatt.kasten : Blatt → Kasten
  | .ja => ⟨"au", "Meist Arbeitsunfall. Nicht, wenn Alkohol\nder wesentliche Grund war; nach längerer\nprivater Pause am Weg prüfen lassen.\nSofort Arbeitgeber und Arzt sagen.\nIm dritten Bild: Was steht mir zu?", .ende, "NOR40264390", l175 `arbeitsunfall⟩
  | .keinDienstlich => ⟨"nicht-dienst", "Meist kein Arbeitsunfall. Er kann\ntrotzdem zählen: Klo oder Essen (zweites\nBild), Auftrag der Firma, Arbeitsgerät,\nBetriebsrat, beruflicher Kurs, Rettung.\nMelden Sie den Unfall trotzdem.", .ende, "NOR40264390", l175 `sondertatbestand⟩
  | .wegPrivat => ⟨"weg-privat", "Auf dem privaten Umweg meist kein\nSchutz. Ausnahmen: Arzt, Bank zum\nAbheben des Lohns, Fahrgemeinschaft.\nBei Zweifel trotzdem melden.", .ende, "NOR40264390", l175 `privates_wegstueck_ungeschuetzt⟩
  | .arztNein => ⟨"arzt-nein", "Meist kein Schutz. Ausnahme: Die\nUntersuchung ist vorgeschrieben oder\nvon Versicherung oder Firma angeordnet.\nBei Zweifel trotzdem melden.", .ende, "NOR40264390", l175 `sondertatbestand⟩
  | .pauseNein => ⟨"pause-nein", "Meist kein Arbeitsunfall: Nur der Weg\n(auch heim) und das Essen nahe der\nArbeit zählen.\nMelden Sie ihn trotzdem.", .ende, "NOR40264390", l175 `sondertatbestand⟩
  | .telWege => ⟨"tel-wege", "Offen: Dort zählen Wege wie bei\neiner Arbeitsstätte (Kind, Arzt, Essen).\nMelden Sie den Unfall und lassen Sie\nprüfen.", .ende, "NOR40264390", l175 `wegGeschuetztTelearbeit⟩
  | .telWeit => ⟨"tel-weit", "Anderswo (Café, Urlaubsort) zählen\nWege und Pausen meist nicht.\nBei Zweifel trotzdem melden.", .ende, "NOR40264390", l175 `weites_telearbeit_ohne_wegschutz⟩
  | .freizeit => ⟨"freizeit", "Meist kein Arbeitsunfall. Ausnahmen (§ 176):\netwa Freiwillige bei Feuerwehr oder\nRettung, Rettung eines Menschen, Blut-\nspende, berufliche Kurse, Betriebsrat.\nBehandlung: Krankenkasse.", .ende, "NOR40264349", l176 `gleichstellung⟩
  | .weiter => ⟨"weg-pause", "Unfall am Weg oder in der Pause:\nweiter im zweiten Bild.", .ende, "NOR40264390", l175 `wegGeschuetzt⟩
  | .nachfragen => ⟨"offen", "Offen: Melden Sie den Unfall sofort\n(Firma, Arzt) und stellen Sie den\nAntrag bei der Unfallversicherung\n(AUVA). Arbeiterkammer fragen.", .ende, "NOR40264390", l175 `arbeitsunfall⟩

/-! ## Zweites Bild: Was steht mir zu? -/

/-- Lage zur Rente; alles darf unbekannt sein. -/
structure LageR where
  /-- Unfall beim Besuch von Schule, Universität oder Kindergarten (§ 203 Abs 2, `strengeSchwelleUnfall`) oder Berufskrankheit, die nicht auf der Liste steht? -/
  streng : Wertung
  /-- Über drei Monate hinaus mindestens 20 Prozent gemindert? -/
  ab20 : Wertung
  /-- Über drei Monate hinaus mindestens 50 Prozent gemindert? -/
  ab50 : Wertung

inductive BlattR where
  | rente
  | keine
  | offen
  deriving DecidableEq, Repr

def renteFrage (id text : String) (wert : LageR → Wertung) : Baum LageR BlattR :=
  .fragen2 id text wert "NOR40121022" (l203 `anspruch) .offen (.blatt .rente) (.blatt .keine)

def renteBaum : Baum LageR BlattR :=
  .fragen3 "streng" "Ist der Unfall beim Besuch von Schule,\nUni oder Kindergarten passiert (nicht: Job,\nLehre, Pflichtpraktikum), oder ist es eine\nKrankheit, die nicht auf der Berufs-\nkrankheiten-Liste steht?" LageR.streng "NOR40121022" (l203 `mindestgrad)
    (renteFrage "mde50" "Sind Sie länger als drei Monate nach\ndem Unfall um mindestens die Hälfte\nweniger erwerbsfähig? (Gutachten)" LageR.ab50)
    (renteFrage "mde20" "Sind Sie länger als drei Monate nach\ndem Unfall um mindestens ein Fünftel\nweniger erwerbsfähig? (Gutachten)" LageR.ab20)
    (.blatt .offen)

def BlattR.kasten : BlattR → Kasten
  | .rente => ⟨"rente", "Versehrtenrente für die Dauer der\nMinderung. Antrag oder Feststellung\nbinnen 2 Jahren: ab Beginn des An-\nspruchs. Nur Unfallmeldung: ab deren\nEinlangen. Sonst ab dem Antrag.\nKlage gegen den Bescheid: 4 Wochen.", .ende, "NOR40121022", l203 `anspruch⟩
  | .keine => ⟨"keine-rente", "Keine Rente. Mehrere Unfälle zusammen\nab einem Fünftel (in den Sonderfällen\nder Hälfte): Gesamtrente. Wird es\nschlechter, neu beantragen.\nGegen einen Bescheid: 4 Wochen Klage.", .ende, "NOR40121022", l203 `anspruch⟩
  | .offen => ⟨"rente-offen", "Offen: Stellen Sie den Antrag bei der\nUnfallversicherung und lassen Sie den\nGrad begutachten. Frist im Bescheid\nbeachten.", .ende, "NOR40121022", l203 `anspruch⟩

def artDiagramm : Diagramm :=
  zeichnen "War es ein Arbeitsunfall?\nUnsicher bei einer Frage? Melden Sie den Unfall trotzdem sofort." Blatt.kasten auBaum

def unterwegsDiagramm : Diagramm :=
  zeichnen "Unfall am Weg oder in der Pause: War es ein Arbeitsunfall?\nUnsicher? Melden Sie den Unfall trotzdem sofort." Blatt.kasten unterwegsBaum

def renteDiagramm : Diagramm :=
  zeichnen "Was steht mir zu? Behandlung: zuerst die Krankenkasse, die Unfallversicherung ergänzt.\nMelden: Der Arbeitgeber meldet Unfälle mit mehr als 3 Tagen Arbeitsunfähigkeit binnen 5 Tagen." BlattR.kasten renteBaum

/-! ## Vergleich mit dem Modell -/

/-- Muster-Lage. -/
def lage (ort : Ort) (d : Wertung) : Lage := ⟨ort, d, .direkt, .ja, .wegEssen, .ja⟩

/-- **Satz:** Am Arbeitsplatz sagt der Baum ‚Arbeitsunfall‘ genau bei `arbeitsunfall` mit allen drei Zusammenhängen. -/
theorem au_arbeit_wie_modell (b : Bool) :
    (auswerten (lage .arbeit (.ofBool b)) auBaum = .ja ↔ Arbeitsunfall.arbeitsunfall b b b = true) := by
  cases b <;> decide

/-- **Satz:** Beim Weg: direkter Weg und Kinderweg sind nach `wegGeschuetzt` geschützt, der private Umweg nicht; der Arztweg folgt `sondertatbestand`. -/
theorem au_weg_wie_modell (b : Bool) :
    auswerten { lage .weg .nein with weg := .direkt } unterwegsBaum = .ja ∧ Arbeitsunfall.wegGeschuetzt { stueck := .arbeitsweg } = true ∧
    Arbeitsunfall.wegGeschuetzt { stueck := .kinderbringen, aufsichtspflicht := true } = true ∧
    auswerten { lage .weg .nein with weg := .privat } unterwegsBaum = .wegPrivat ∧ Arbeitsunfall.wegGeschuetzt { stueck := .eigenwirtschaftlich } = false ∧
    (auswerten { lage .weg .nein with weg := .arzt, arztGesagt := .ofBool b } unterwegsBaum = .ja ↔ Arbeitsunfall.sondertatbestand .betrieb (.arztweg b) = true) := by
  cases b <;> decide

/-- **Satz:** In der Pause folgt der Baum `sondertatbestand` (§ 175 Abs 2 Z 7): Weg und Essen nahe der Arbeit ja, Essen zu Hause und weiter weg nein. -/
theorem au_pause_wie_modell :
    (auswerten { lage .pause .nein with pause := .wegEssen } unterwegsBaum = .ja ∧
      Arbeitsunfall.sondertatbestand .betrieb (.pause .eigeneWohnung true) = true) ∧
    (auswerten { lage .pause .nein with pause := .essenNahArbeit } unterwegsBaum = .ja ∧
      Arbeitsunfall.sondertatbestand .betrieb (.pause .naeheArbeit false) = true) ∧
    (auswerten { lage .pause .nein with pause := .essenZuHause } unterwegsBaum = .pauseNein ∧
      Arbeitsunfall.sondertatbestand .betrieb (.pause .eigeneWohnung false) = false) ∧
    (auswerten { lage .pause .nein with pause := .weiterWeg } unterwegsBaum = .pauseNein ∧
      Arbeitsunfall.sondertatbestand .betrieb (.pause .anderswo false) = false) := by
  decide

/-- **Satz:** Telearbeit: während der Arbeit und dienstlich ist es ein Arbeitsunfall (`telearbeitUnfall`), sonst fragt der Baum nach dem Ort im engeren Sinn (`engerenSinn`). -/
theorem au_tele_wie_modell (b eng : Bool) :
    (auswerten { lage .telearbeit (.ofBool b) with telEng := .ofBool eng } auBaum = .ja ↔ Arbeitsunfall.telearbeitUnfall b b = true) ∧
    (b = false → (auswerten { lage .telearbeit .nein with telEng := .ofBool eng } auBaum = .telWege ↔
      Arbeitsunfall.engerenSinn (if eng then .eigeneWohnung else .sonstiger) false = true)) := by
  cases b <;> cases eng <;> decide

/-- **Satz:** Die Rentenfrage folgt `anspruch`: bei über drei Monaten Dauer gibt es Rente genau ab 20 bzw. 50 Prozent. -/
theorem au_rente_wie_modell (streng : Bool) (grad : Nat) :
    let l : LageR := ⟨.ofBool streng, .ofBool (decide (20 ≤ grad)), .ofBool (decide (50 ≤ grad))⟩
    auswerten l renteBaum = .rente ↔ Versehrtenrente.anspruch streng grad 4 = true := by
  have e : ∀ (s a b : Bool), auswerten ⟨.ofBool s, .ofBool a, .ofBool b⟩ renteBaum =
      if (if s then b else a) then .rente else .keine := by
    intro s a b; cases s <;> cases a <;> cases b <;> rfl
  dsimp only
  rw [e]
  unfold Versehrtenrente.anspruch Versehrtenrente.mindestgrad
  cases streng <;> simp <;> omega

/-- **Satz:** Die erste Rentenfrage fragt nach der Versicherung, aus der der Unfall stammt, nicht nach der Person (§ 203 Abs 2): Ein Unfall im Job
    (auch eines Studierenden oder Lehrlings) gibt ab 20 Prozent Rente, einer beim Uni-Besuch erst ab 50; die vorgeschriebene Praxis zählt wie der Job. -/
theorem au_schwelle_wie_modell :
    auswerten ⟨.ofBool (Versehrtenrente.strengeSchwelleUnfall false false), .ja, .nein⟩ renteBaum = .rente ∧
    Versehrtenrente.anspruch (Versehrtenrente.strengeSchwelleUnfall false false) 30 4 = true ∧
    auswerten ⟨.ofBool (Versehrtenrente.strengeSchwelleUnfall true false), .ja, .nein⟩ renteBaum = .keine ∧
    Versehrtenrente.anspruch (Versehrtenrente.strengeSchwelleUnfall true false) 30 4 = false ∧
    Versehrtenrente.strengeSchwelleUnfall true true = false := by
  decide

/-- **Satz:** Ohne Anspruch aus der Krankenversicherung gibt die Unfallversicherung Heilbehandlung (§ 191 Abs 1), mit vollem Anspruch nicht. -/
theorem au_heilbehandlung_wie_modell :
    Unfallheilbehandlung189.anspruchUV ⟨2026, 12, 29⟩ .keine = .anspruch ∧ Unfallheilbehandlung189.anspruchUV ⟨2026, 12, 29⟩ .voll = .ausgeschlossen := by
  decide

/-- **Satz:** Der Kasten ‚Meist Arbeitsunfall‘ nennt (Wortlaut festgehalten) die zwei Vorbehalte, bei denen die Weichen selbst nein sagen:
    Alkohol als rechtlich erhebliche Ursache und ein Unfall während einer erheblichen privaten Unterbrechung. -/
theorem au_ja_vorbehalte :
    (Blatt.kasten .ja).text = "Meist Arbeitsunfall. Nicht, wenn Alkohol\nder wesentliche Grund war; nach längerer\nprivater Pause am Weg prüfen lassen.\nSofort Arbeitgeber und Arzt sagen.\nIm dritten Bild: Was steht mir zu?" ∧
    Arbeitsunfall.alkoholStehtNichtEntgegen true .ja .nein = .nein ∧
    Arbeitsunfall.unterbrechungStehtNichtEntgegen true .ja .offen = .nein :=
  ⟨rfl, rfl, rfl⟩

theorem au_offen_sichtbar : offeneGezeichnet Blatt.kasten [auBaum] = true ∧ offeneGezeichnet Blatt.kasten [unterwegsBaum] = true ∧ offeneGezeichnet BlattR.kasten [renteBaum] = true := by decide +kernel

theorem au_verlinkt : alleKnotenVerlinkt artDiagramm = true ∧ alleKnotenVerlinkt unterwegsDiagramm = true ∧ alleKnotenVerlinkt renteDiagramm = true := by decide +kernel

theorem au_wohlgeformt : artDiagramm.Wohlgeformt ∧ unterwegsDiagramm.Wohlgeformt ∧ renteDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem au_pfeile_eindeutig :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (unterwegsDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (renteDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def proben : List Lage :=
  [Ort.arbeit, .weg, .pause, .telearbeit, .freizeit, .unklar].flatMap (fun o => [Wertung.ja, .nein, .offen].map fun d => ⟨o, d, .direkt, .ja, .wegEssen, .ja⟩) ++
  [Weg.direkt, .privat, .arzt, .unklar].flatMap (fun g => [Wertung.ja, .nein, .offen].map fun a => ⟨.weg, .nein, g, a, .wegEssen, .ja⟩) ++
  [Pause.wegEssen, .essenNahArbeit, .essenZuHause, .weiterWeg, .unklar].map (fun p => ⟨.pause, .nein, .direkt, .ja, p, .ja⟩) ++
  [Wertung.ja, .nein, .offen].flatMap (fun d => [Wertung.ja, .nein, .offen].map fun t => ⟨.telearbeit, d, .direkt, .ja, .wegEssen, t⟩)
def probenR : List LageR := [Wertung.ja, .nein, .offen].flatMap fun a => [Wertung.ja, .nein, .offen].flatMap fun b => [Wertung.ja, .nein, .offen].map fun c => ⟨a, b, c⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem au_proben :
    (proben.map fun l => auswerten l auBaum) =
      [.ja, .keinDienstlich, .nachfragen, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .ja, .telWege, .nachfragen, .freizeit, .freizeit,
      .freizeit, .nachfragen, .nachfragen, .nachfragen, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter,
      .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .ja, .ja, .ja, .telWege, .telWeit, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen] ∧
    (proben.map fun l => auswerten l unterwegsBaum) =
      [.nachfragen, .nachfragen, .nachfragen, .ja, .ja, .ja, .ja, .ja, .ja, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen, .ja, .ja, .ja, .wegPrivat, .wegPrivat, .wegPrivat, .ja, .arztNein, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .ja, .ja, .pauseNein, .pauseNein, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
      .nachfragen, .nachfragen, .nachfragen, .nachfragen] ∧
    (probenR.map fun l => auswerten l renteBaum) =
      [.rente, .keine, .offen, .rente, .keine, .offen, .rente, .keine, .offen, .rente, .rente, .rente, .keine, .keine, .keine, .offen, .offen, .offen,
      .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem au_kanten :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["wo|bei der\nArbeit|dienst", "dienst|ja|au", "dienst|nein|nicht-dienst", "wo|Homeoffice,\nTelearbeit|teld", "teld|ja|au", "teld|nein|telort",
       "telort|ja|tel-wege", "telort|nein|tel-weit", "wo|am Weg oder\nin der Pause|weg-pause", "wo|Freizeit|freizeit", "wo|weiß nicht|offen"] ∧
    (unterwegsDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["unterwegs|am Weg|weg", "weg|Weg zur oder\nvon der Arbeit\n(auch Kind mit\nAufsicht\nbringen)|au", "weg|privater\nUmweg|weg-privat",
       "weg|Weg zum\nArzt|arzt", "arzt|ja|au", "arzt|nein|arzt-nein", "weg|weiß nicht,\ngemischt|offen", "unterwegs|in der\nPause|pause",
       "pause|Weg zum\nEssen nahe\noder heim|au", "pause|beim Essen\nnahe der\nArbeit|au", "pause|beim Essen\nzu Hause|pause-nein",
       "pause|weiter weg,\nnicht zu\nHause|pause-nein", "pause|weiß nicht|offen", "unterwegs|weiß nicht|offen"] ∧
    (renteDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) =
      ["streng|ja|mde50", "mde50|ja|rente", "mde50|nein|keine-rente", "streng|nein|mde20", "mde20|ja|rente", "mde20|nein|keine-rente",
       "streng|unklar|rente-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammArbeitsunfall
