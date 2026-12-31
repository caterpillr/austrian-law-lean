import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ LVBG: Dienstfreistellung für politische Ämter und Mandate (§ 50)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am 31. Dezember 2026. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 50 (`LNO40006153`, seit 1. Jänner 2015).

Zitate:
* **§ 50 Abs 1**: „Dem Vertragsbediensteten, der sich um das Amt des Bundespräsidenten oder um ein Mandat im Nationalrat, in einem Landtag oder in einem Gemeinderat
  bewirbt, ist die erforderliche freie Zeit zu gewähren.“
* **§ 50 Abs 2**: „ist für die Dauer dieser Funktion vom Dienst freizustellen.“
* **§ 50 Abs 3**: „ist die zur Ausübung seines jeweiligen Mandates erforderliche freie Zeit zu gewähren.“
* **§ 50 Abs 5**: „so ist er für die Dauer der Mandatsausübung vom Dienst freizustellen.“
* **§ 50 Abs 7**: „gebühren in einem um 25 v.H. verminderten Ausmaß.“
* **§ 50 Abs 8**: „Würde der Monatsbezug den Dienstbezug übersteigen, der dem Vertragsbediensteten gemäß Abs. 7 zukäme, so ist er auf dieses Ausmaß zu kürzen.“
* **§ 50 Abs 11**: „sind auf Vertragsbedienstete, die Abgeordnete eines anderen als des NÖ Landtages sind, nur dann anzuwenden, wenn in diesem Bundesland gemäß
  Art. 95 Abs. 4 B-VG eine dem Art. 59 a B-VG entsprechende Regelung getroffen wurde.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen mit Stichtag geben vor dem 1. Jänner 2015 `none`: Ältere Fassungen führt das RIS nicht.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 mit ‚NÖ LVBG §50‘ (Justiz und Vwgh): keine Rechtssätze.

## Lesarten

* Abs 7 kürzt die Dienstbezüge nur, soweit dem Mandatar ein Bezug nach den Bezügegesetzen gebührt; ob er gebührt, ist eine Eingabe. Die Ansprüche nach § 36
  Abs 2 bis 13 und nach dem VIII. und IX. Teil der DPL 1972 sind von der Kürzung ausgenommen: Sie stehen als eigene Eingabe (`ausgenommen`).
* Abs 7 gilt nicht für die nach Abs 5 Freigestellten; für sie rechnet Abs 8 (`freigestelltBezug`). Die von der Kürzung
  ausgenommenen Ansprüche zählen dort in den Deckel ‚gemäß Abs. 7‘ mit.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): Abs 7 nennt für National- und Bundesrat das „Bezügegesetz, BGBl.Nr. 273/1972“, für Landtage
das NÖ Bezügegesetz „oder einer entsprechenden landesgesetzlichen Vorschrift“. Ob heutige Bezüge (etwa nach dem Bundesbezügegesetz) darunter fallen, entscheidet
das Modell nicht: `mandatsbezug` ist eine Wertung.

## Nicht modelliert

* § 50 Abs 6 (Entscheidung der Landesregierung ohne Einvernehmen, Anhörung der Präsidenten), Abs 8 Sätze 1 und 3 (die Höhe des Ruhebezuges ist Eingabe, die
  Sonderzahlungen sind nicht gerechnet), Abs 9 und 10.
-/

-- Modultabelle: § 50 NÖ LVBG (Freistellung für Ämter und Mandate, gekürzte Bezüge) | `amt_immer_freigestellt`, `freigestellt_nie_ueber_dem_ruhebezug`

namespace AustrianLawLean.NOeLVBG.Freistellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag, für den die Fassung im RIS vorliegt. -/
def beginn : Datum := ⟨2015, 1, 1⟩

/-- Die Lagen der Abs 1 bis 3. -/
inductive Lage where
  /-- Abs 1: Bewerbung um das Amt des Bundespräsidenten oder ein Mandat im Nationalrat, Landtag oder Gemeinderat. -/
  | bewerbung
  /-- Abs 2: Bundespräsident, Bundesregierung, Staatssekretär, (Vize-)Präsident des Rechnungshofes, Volksanwaltschaft, Landesrechnungshofdirektor,
  Landesregierung. -/
  | amt
  /-- Abs 3: Mitglied des Nationalrates oder Bundesrates. -/
  | nationalratOderBundesrat
  /-- Abs 3: Abgeordneter zum NÖ Landtag. -/
  | landtagNoe
  /-- Abs 3: Abgeordneter zu einem anderen Landtag. -/
  | andererLandtag
  /-- Abs 3: Gemeinderat, Bezirksvertretung (Wien) oder Ortsvorsteher. -/
  | gemeindemandat
  deriving DecidableEq, Repr

/-- Was die Person nach Abs 1 bis 3 bekommt. -/
inductive Anspruch where
  /-- Die erforderliche freie Zeit. -/
  | freieZeit
  /-- Freistellung für die Dauer der Funktion. -/
  | freistellung
  deriving DecidableEq, Repr

/-- § 50 Abs 1 bis 3: der Anspruch nach der Lage. -/
def anspruch : Lage → Anspruch
  | .amt => .freistellung
  | _ => .freieZeit

/-- Nur die Ämter des Abs 2 geben von selbst die Freistellung (ausgewiesen: folgt aus der Definition). -/
theorem amt_immer_freigestellt (l : Lage) : anspruch l = .freistellung ↔ l = .amt := by
  cases l <;> simp [anspruch]

example : anspruch .amt = .freistellung := (amt_immer_freigestellt .amt).mpr rfl

/-- § 50 Abs 4 bis 11: Gelten die Regeln zum Dienstpostenwechsel und zur Kürzung? `landesregelung` ist für Abgeordnete eines anderen Landtages die
Bedingung des Abs 11. -/
def abs4Anwendbar (l : Lage) (landesregelung : Wertung) : Wertung :=
  match l with
  | .nationalratOderBundesrat => .ja
  | .landtagNoe => .ja
  | .andererLandtag => landesregelung
  | _ => .nein

/-- Die Gründe des Abs 4 Z 1 bis 3. -/
structure Hindernis where
  /-- Z 1: erhebliche Beeinträchtigung des Dienstbetriebes. -/
  beeintraechtigt : Wertung
  /-- Z 2: wiederholte und schwerwiegende Interessenskonflikte zu erwarten. -/
  konflikte : Wertung
  /-- Z 3: Mandat und Funktionen mit dem Arbeitsplatz unvereinbar. -/
  unvereinbar : Wertung

/-- Ein Grund genügt. -/
def Hindernis.liegtVor (h : Hindernis) : Wertung := Wertung.oder h.beeintraechtigt (Wertung.oder h.konflikte h.unvereinbar)

/-- Die Folge für die Weiterbeschäftigung. -/
inductive Folge where
  /-- Auf dem bisherigen Arbeitsplatz weiterbeschäftigt. -/
  | bisherigerPlatz
  /-- Abs 4: ein mindestens gleichwertiger, zumutbarer Dienstposten ist zuzuweisen. -/
  | andererPosten
  /-- Abs 5: Freistellung für die Dauer der Mandatsausübung. -/
  | freistellung
  /-- Abs 4 bis 10 gelten für diese Lage nicht. -/
  | nichtNachAbs4
  | offen
  deriving DecidableEq, Repr

/-- § 50 Abs 4 und 5: `gleichwertigerPosten`: Gibt es einen Dienstposten, der den Erfordernissen des Abs 4 entspricht? -/
def weiterbeschaeftigung (l : Lage) (landesregelung : Wertung) (h : Hindernis) (gleichwertigerPosten : Wertung) : Folge :=
  match abs4Anwendbar l landesregelung with
  | .nein => .nichtNachAbs4
  | .offen => .offen
  | .ja =>
    match h.liegtVor, gleichwertigerPosten with
    | .nein, _ => .bisherigerPlatz
    | .offen, _ => .offen
    | .ja, .ja => .andererPosten
    | .ja, .nein => .freistellung
    | .ja, .offen => .offen

/-- Ohne Hindernis. -/
def keinHindernis : Hindernis := ⟨.nein, .nein, .nein⟩

/-- Ein Grund führt je nach Posten zum Wechsel oder zur Freistellung; ein Gemeinderat fällt nicht unter Abs 4. -/
theorem weiterbeschaeftigung_beispiele :
    weiterbeschaeftigung .landtagNoe .offen keinHindernis .nein = .bisherigerPlatz ∧
    weiterbeschaeftigung .landtagNoe .offen { keinHindernis with konflikte := .ja } .ja = .andererPosten ∧
    weiterbeschaeftigung .nationalratOderBundesrat .offen { keinHindernis with unvereinbar := .ja } .nein = .freistellung ∧
    weiterbeschaeftigung .gemeindemandat .offen { keinHindernis with unvereinbar := .ja } .nein = .nichtNachAbs4 ∧
    weiterbeschaeftigung .andererLandtag .offen keinHindernis .nein = .offen ∧
    weiterbeschaeftigung .andererLandtag .nein keinHindernis .nein = .nichtNachAbs4 := by decide

/-- Die gekürzten Dienstbezüge (in Hundertstel Cent) nach Abs 7: `bezug` sind die kürzbaren Dienstbezüge in Cent, `ausgenommen` die Ansprüche nach § 36
Abs 2 bis 13 und dem VIII. und IX. Teil der DPL 1972. `mandatsbezug`: Gebührt für den Zeitraum ein Bezug im Sinne des Abs 7 (Bezügegesetz, NÖ Bezügegesetz oder
eine entsprechende landesgesetzliche Vorschrift)? `none` für die Funktionen des Abs 2: Wer freigestellt ist, zu dessen Bezug sagt § 50 nichts. -/
def bezuege (l : Lage) (landesregelung mandatsbezug : Wertung) (bezug ausgenommen : Nat) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag beginn = true ∨ l = .amt then none
  else match abs4Anwendbar l landesregelung, mandatsbezug with
    | .ja, .ja => some (bezug * 75 + ausgenommen * 100)
    | .ja, .nein => some (bezug * 100 + ausgenommen * 100)
    | .nein, _ => some (bezug * 100 + ausgenommen * 100)
    | .offen, .nein => some (bezug * 100 + ausgenommen * 100)
    | _, _ => none

/-- 4 000 € Dienstbezug und 200 € ausgenommene Ansprüche: als Abgeordneter mit Mandatsbezug 3 200 €, als Gemeinderat 4 200 €. -/
theorem bezuege_beispiele :
    bezuege .nationalratOderBundesrat .offen .ja 400000 20000 ⟨2027, 1, 1⟩ = some 32000000 ∧
    bezuege .gemeindemandat .offen .ja 400000 20000 ⟨2027, 1, 1⟩ = some 42000000 ∧
    bezuege .andererLandtag .offen .ja 400000 20000 ⟨2027, 1, 1⟩ = none ∧
    bezuege .nationalratOderBundesrat .offen .offen 400000 20000 ⟨2027, 1, 1⟩ = none ∧
    bezuege .amt .offen .nein 400000 20000 ⟨2027, 1, 1⟩ = none ∧
    bezuege .landtagNoe .offen .ja 400000 20000 ⟨2014, 12, 31⟩ = none := by decide

/-- § 50 Abs 8: Monatsbezug (in Hundertstel Cent) des vom Dienst freigestellten Mandatars: der Ruhebezug, höchstens der nach Abs 7 gekürzte Dienstbezug.
`ruhebezug`, `dienstbezug` (der kürzbare Teil) und `ausgenommen` (von der Kürzung ausgenommene Ansprüche) in Cent. `mandatsbezug` wie bei `bezuege`: Davon hängt
ab, was „gemäß Abs. 7 zukäme“. `none`: offen und erheblich. -/
def freigestelltBezug (ruhebezug dienstbezug ausgenommen : Nat) (mandatsbezug : Wertung) : Option Nat :=
  let deckelGekuerzt := dienstbezug * 75 + ausgenommen * 100
  let deckelVoll := dienstbezug * 100 + ausgenommen * 100
  match mandatsbezug with
  | .ja => some (min (ruhebezug * 100) deckelGekuerzt)
  | .nein => some (min (ruhebezug * 100) deckelVoll)
  | .offen => if ruhebezug * 100 ≤ deckelGekuerzt then some (ruhebezug * 100) else none

/-- Der Bezug des Freigestellten übersteigt nie den Ruhebezug. -/
theorem freigestellt_nie_ueber_dem_ruhebezug (r d a x : Nat) (w : Wertung) (h : freigestelltBezug r d a w = some x) : x ≤ r * 100 := by
  cases w <;> simp [freigestelltBezug] at h
  · omega
  · omega
  · omega

example : (20000000 : Nat) ≤ 200000 * 100 := freigestellt_nie_ueber_dem_ruhebezug 200000 400000 0 20000000 .ja (by decide)

/-- Ruhebezug 2 000 € bleibt; Ruhebezug 3 500 € wird bei 4 000 € Dienstbezug und gebührendem Mandatsbezug auf 3 000 € gekürzt, mit 200 € ausgenommenen Ansprüchen
auf 3 200 €. -/
theorem freigestellt_beispiele :
    freigestelltBezug 200000 400000 0 .ja = some 20000000 ∧ freigestelltBezug 350000 400000 0 .ja = some 30000000 ∧
    freigestelltBezug 350000 400000 20000 .ja = some 32000000 ∧ freigestelltBezug 350000 400000 0 .nein = some 35000000 ∧
    freigestelltBezug 350000 400000 0 .offen = none := by decide

end AustrianLawLean.NOeLVBG.Freistellung
