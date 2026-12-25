import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StGB.VorbeugendeMassnahmen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Welche Regeln der Strafhaft gelten im Maßnahmenvollzug? (§§ 167, 170, 178 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 167 (`NOR40281242`), § 170 (`NOR12028334`), § 178 (`NOR40281244`). Frühere Fassungen: § 167 `NOR12028330` (bis 31. Oktober 2026), § 178 `NOR12028342` (bis 31. Oktober 2026).

Zitate:
* **§ 167 StVG:**
  * § 167 Abs 1 Satz 1: „Soweit die §§ 164 bis 166 nichts anderes bestimmen, gelten die §§ 20 bis 126, 127 mit Ausnahme des Abs. 2a, 128, 129, 131 bis 133, 134, 135, 146 bis 150, 152 und 152b dem Sinne nach.“
  * § 167 Abs 1 Satz 2: „Eine Anhörung des Untergebrachten durch das Gericht vor der Entscheidung über die bedingte Entlassung (§ 152a) hat mindestens einmal innerhalb von zwei Jahren stattzufinden.“
  * § 167 Abs 2: „Vor der Entscheidung über eine bedingte Entlassung ist auch den Sicherheitsbehörden, in deren Sprengel sich der Entlassene zuletzt aufgehalten hat und voraussichtlich aufhalten wird, Gelegenheit zur Stellungnahme zu geben.“
* **§ 170 StVG:**
  * § 170 Satz 1: „Soweit die §§ 168 und 169 nichts anderes bestimmen, gelten die §§ 20 bis 129, 131 bis 135, 144 bis 150 und 152 dem Sinne nach.“
  * § 170 Satz 2: „Eine Anhörung des Untergebrachten durch das Gericht vor der Entscheidung über die bedingte Entlassung (§ 152a) hat mindestens einmal innerhalb von zwei Jahren stattzufinden.“
* **§ 178 StVG:**
  * § 178 Satz 1: „Soweit die §§ 171 bis 177 nichts anderes bestimmen, gelten die §§ 20 bis 98, 100 bis 126, 127 mit Ausnahme des Abs. 2a, 128, 129, 131 bis 133, 134, 135, 144 bis 150, 152 und 152b dem Sinne nach.“
  * § 178 Satz 2: „Eine Anhörung des Untergebrachten durch das Gericht vor der Entscheidung über die bedingte Entlassung (§ 152a) hat mindestens einmal innerhalb von zwei Jahren stattzufinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): § 167, § 170 und § 178 je 0 Treffer. Eine Entscheidung zur Anhörung: OLG Wien 19Bs74/26k (24. März 2026) wendet die Regel des § 170 an, dass die persönliche Anhörung mindestens einmal innerhalb von zwei Jahren stattzufinden hat (Entscheidungstext, kein Rechtssatz; nur ausschnittsweise gelesen).

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Die Novelle 2026 hat § 170 nicht geändert.** Art 1 Z 79 der Strafvollzugsnovelle 2026 wollte in den §§ 167 Abs 1 und 170 dieselbe Aufzählung ersetzen. Die alte Wendung steht in § 170 aber anders (§§ 144 bis 150 statt 146 bis 150), die Anordnung konnte laut Anmerkung des RIS nicht durchgeführt werden. § 170 nennt weiter die §§ 20 bis 129, 131 bis 135, 144 bis 150 und 152. `entwoehnungGiltUnveraendert` zeigt die Folge. Siehe die Fehlerseite zu § 170.

## Befunde

* **Drei Listen (`stvgVerweisungForensisch`, `entwoehnungGiltUnveraendert`, `stvgVerweisungRueckfall`):** Seit 1. November 2026 gelten im forensisch-therapeutischen Zentrum § 127 Abs 2a, §§ 133a und 133b nicht, § 152b gilt. In der Entwöhnungsanstalt ist alles umgekehrt, weil § 170 unverändert blieb.
* **§ 99 bei Rückfallstätern (`stvgVerweisungRueckfall`):** Die §§ 20 bis 98 und 100 bis 126 lassen § 99 aus.
* **Anhörung alle zwei Jahre (`stvgAnhoerungZweiJahre`):** Sie ist spätestens zwei Jahre nach der letzten Anhörung (oder dem Beginn der Unterbringung) nötig; der Jahrestag selbst und eine Verschiebung wegen eines freien Tages bleiben offen.

**Annahmen:** Ein Paragraph mit Buchstaben (etwa § 96a) liegt zwischen seiner Zahl und der nächsten; liegt er an der oberen Grenze einer Aufzählung (§ 150a), ist offen, ob die Aufzählung ihn erfasst (dieselbe Lesart wie in § 163 und bei den §§ 33 bis 38 UbG: Der Wortlaut sagt nicht, ob die Grenzzahl ihre Buchstaben mitnimmt). Eine Ausnahme ist die neue Wendung ‚131 bis 133, 134‘ (früher ‚131 bis 135‘): Sie ist eigens so geteilt, dass die §§ 133a und 133b außen bleiben (Lesart). Die §§ 23, 28, 29, 88, 130, 136 bis 143, 155 und 172 bis 176 gibt es nicht (aufgehoben oder nie da); seit dem Stand 2015 fehlen sie in der Gesamtfassung. Der Tag, ab dem die zwei Jahre laufen (letzte Anhörung, sonst Beginn), ist eine Lesart. Vor 2015 (alte Fassung) und vor 2000 (Tageszählung) gibt das Modul keine Antwort.

## Nicht modelliert

* @nicht-modelliert p170/t1/satz3: Anmerkung des RIS zur nicht durchführbaren Novellierungsanordnung
* @nicht-modelliert p170/t1/satz4: Anmerkung des RIS

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 167, 170, 178 StVG (Verweise auf die Regeln der Strafhaft, Anhörung alle zwei Jahre, Stellungnahme der Sicherheitsbehörden) | `stvgVerweisungForensisch`, `stvgVerweisungRueckfall`, `stvgAnhoerungZweiJahre`

namespace AustrianLawLean.StVG.MassnahmenVerweisung

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.VorbeugendeMassnahmen (Massnahme)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Geltung

/-- Frühester gelesener Stand der §§ 167, 170, 178. -/
def standP167 : Datum := ⟨2015, 1, 1⟩

/-- Ein Paragraph, auf den verwiesen wird: Zahl und allfälliger Buchstabe (`150a`). -/
structure Paragraph where
  nr : Nat
  buchstabe : String := ""
  deriving DecidableEq, Repr

/-- § 127 Abs 2a ist in den seit 1. November 2026 neu gefassten Listen ausgenommen. -/
inductive Ziel where
  /-- Ein ganzer Paragraph. -/
  | paragraph (p : Paragraph)
  /-- § 127 Abs 2a. -/
  | absatz2aDesParagraphen127
  deriving DecidableEq, Repr

/-- Gibt es den Paragraphen nicht (mehr)? -/
def fehlt (nr : Nat) : Bool :=
  decide (nr = 23 ∨ nr = 28 ∨ nr = 29 ∨ nr = 88 ∨ nr = 130 ∨ (136 ≤ nr ∧ nr ≤ 143) ∨ nr = 155 ∨ (172 ≤ nr ∧ nr ≤ 176))

/-- Ein Bereich „a bis b“ der Aufzählung. -/
structure Bereich where
  von : Nat
  bis : Nat
  /-- Ist die obere Grenze mit Buchstaben offen (etwa 150a) oder bewusst ausgelassen (133a)? -/
  grenzeOffen : Bool
  deriving DecidableEq, Repr

/-- Liste der Bereiche zur Unterbringung. `neu`: ab 1. November 2026. -/
def bereiche (a : Massnahme) (neu : Bool) : List Bereich :=
  match a, neu with
  | .forensisch, false => [⟨20, 129, true⟩, ⟨131, 135, true⟩, ⟨146, 150, true⟩, ⟨152, 152, false⟩]
  | .forensisch, true =>
    [⟨20, 126, true⟩, ⟨127, 127, false⟩, ⟨128, 129, false⟩, ⟨131, 133, false⟩, ⟨134, 135, false⟩, ⟨146, 150, true⟩, ⟨152, 152, false⟩]
  | .entwoehnung, _ => [⟨20, 129, true⟩, ⟨131, 135, true⟩, ⟨144, 150, true⟩, ⟨152, 152, false⟩]
  | .rueckfall, false => [⟨20, 98, true⟩, ⟨100, 129, true⟩, ⟨131, 135, true⟩, ⟨144, 150, true⟩, ⟨152, 152, false⟩]
  | .rueckfall, true =>
    [⟨20, 98, true⟩, ⟨100, 126, true⟩, ⟨127, 127, false⟩, ⟨128, 129, false⟩, ⟨131, 133, false⟩, ⟨134, 135, false⟩, ⟨144, 150, true⟩, ⟨152, 152, false⟩]

/-- § 152b ist in den neuen Listen eigens genannt. -/
def nennt152b (a : Massnahme) (neu : Bool) : Bool := neu && a != .entwoehnung

/-- Steht der Paragraph in der Aufzählung? -/
def inListe (bs : List Bereich) (p : Paragraph) : Folge :=
  if bs.any (fun b => decide (b.von ≤ p.nr ∧ (p.nr < b.bis ∨ (p.nr = b.bis ∧ p.buchstabe = "")))) then .besteht
  else if p.buchstabe != "" && bs.any (fun b => decide (p.nr = b.bis) && b.grenzeOffen) then .offen
  else .nichtGeregelt

/-- §§ 167 Abs 1 Satz 1, 170 Satz 1 und 178 Satz 1: Gilt die Regel der Strafhaft im Vollzug dieser Unterbringung dem Sinne nach? `abweichendBestimmt`: die besonderen Bestimmungen (§§ 164 bis 166, 168 und 169 oder 171 bis 177) bestimmen etwas anderes.
    Für die Entwöhnungsanstalt gilt unverändert die Liste des § 170; dort sind § 127 Abs 2a und die §§ 133a, 133b erfasst, § 152b nicht. `none` vor dem 1. Jänner 2015.
@key p167/abs1/satz1
@key p170/t1/satz1
@key p178/t1/satz1 -/
def gilt (tag : Datum) (a : Massnahme) (z : Ziel) (abweichendBestimmt : Wertung) : Option Folge :=
  (fassungAb standP167 AustrianLawLean.StVG.Geltung.novelle2026 tag).map fun f =>
    let neu := f == .neu
    let inDerListe : Folge := match z with
      | .absatz2aDesParagraphen127 => if neu && a != .entwoehnung then .ausgeschlossen else .besteht
      | .paragraph p =>
        if fehlt p.nr then .ausgeschlossen
        else if p == ⟨152, "a"⟩ then .offen
        else if p == ⟨152, "b"⟩ then (if nennt152b a neu then .besteht else .nichtGeregelt)
        else inListe (bereiche a neu) p
    match abweichendBestimmt, inDerListe with
    | _, .ausgeschlossen => .ausgeschlossen
    | _, .nichtGeregelt => .nichtGeregelt
    | .ja, _ => .ausgeschlossen
    | .offen, _ => .offen
    | .nein, x => x

/-! ## Die Anhörung alle zwei Jahre -/

/-- Muss vor der Entscheidung über die bedingte Entlassung am Tag `entscheidung` angehört werden? `bezug` ist der Tag der letzten Anhörung, sonst der Beginn der Unterbringung.
    Vor dem zweiten Jahrestag verlangt der Satz noch nichts; vom Jahrestag bis zu seinem allfällig verschobenen Ende ist es offen; danach ist anzuhören. `none` vor dem 1. Jänner 2015 und bei Daten vor 2000.
@key p167/abs1/satz2
@key p170/t1/satz2
@key p178/t1/satz2 -/
def anhoerungNoetig (k : Fristkalender) (bezug entscheidung : Datum) : Option Folge :=
  if !seit standP167 entscheidung || Datum.lt bezug ⟨2000, 1, 1⟩ then none
  else
    let jahrestag := Datum.toTag (Datum.plusJahre bezug 2)
    let ende := Regel.zpo126.verschiebe k false jahrestag
    let t := Datum.toTag entscheidung
    some (if t < jahrestag then .nichtGeregelt else if t ≤ ende then .offen else .besteht)

/-- § 167 Abs 2: Vor der Entscheidung über eine bedingte Entlassung ist auch den Sicherheitsbehörden Gelegenheit zur Stellungnahme zu geben; in der Gruppe der Sicherheitsbehörden sind die des letzten und die des künftigen Aufenthaltsorts. Die Regel steht nur bei der forensisch-therapeutischen Unterbringung.
@key p167/abs2 -/
def stellungnahmeSicherheitsbehoerde (a : Massnahme) (sprengelLetzterAufenthalt sprengelKuenftigerAufenthalt : Bool) : Folge :=
  match a with
  | .forensisch => Folge.angeordnet (Wertung.ofBool (sprengelLetzterAufenthalt || sprengelKuenftigerAufenthalt))
  | .entwoehnung | .rueckfall => .nichtGeregelt

/-! ## Grenzfälle -/

/-- Forensisch-therapeutisches Zentrum, vor und nach der Novelle. -/
theorem stvgVerweisungForensisch :
    gilt ⟨2026, 11, 1⟩ .forensisch .absatz2aDesParagraphen127 .nein = some .ausgeschlossen
      ∧ gilt ⟨2026, 10, 31⟩ .forensisch .absatz2aDesParagraphen127 .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨133, "a"⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 10, 31⟩ .forensisch (.paragraph ⟨133, "a"⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨144, ""⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨146, ""⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨20, ""⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨19, ""⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨150, "a"⟩) .nein = some .offen
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨96, "a"⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨130, ""⟩) .nein = some .ausgeschlossen
      ∧ gilt ⟨2014, 12, 31⟩ .forensisch (.paragraph ⟨20, ""⟩) .nein = none
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨152, "b"⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 10, 31⟩ .forensisch (.paragraph ⟨152, "b"⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨152, "a"⟩) .nein = some .offen
      ∧ gilt ⟨2026, 11, 1⟩ .forensisch (.paragraph ⟨152, ""⟩) .nein = some .besteht := by decide

/-- § 170 blieb unverändert: § 127 Abs 2a und §§ 133a, 133b gelten, § 152b nicht. -/
theorem entwoehnungGiltUnveraendert :
    gilt ⟨2026, 11, 1⟩ .entwoehnung .absatz2aDesParagraphen127 .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .entwoehnung (.paragraph ⟨133, "a"⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .entwoehnung (.paragraph ⟨144, ""⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .entwoehnung (.paragraph ⟨99, ""⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .entwoehnung (.paragraph ⟨151, ""⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .entwoehnung (.paragraph ⟨152, "b"⟩) .nein = some .nichtGeregelt := by decide

/-- Rückfallstäter: § 99 ist ausgelassen, die besonderen Bestimmungen gehen vor. -/
theorem stvgVerweisungRueckfall :
    gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨99, ""⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨99, "a"⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨98, ""⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨100, ""⟩) .nein = some .besteht
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨100, ""⟩) .ja = some .ausgeschlossen
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨100, ""⟩) .offen = some .offen
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall .absatz2aDesParagraphen127 .nein = some .ausgeschlossen
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨133, "a"⟩) .nein = some .nichtGeregelt
      ∧ gilt ⟨2026, 11, 1⟩ .rueckfall (.paragraph ⟨152, "b"⟩) .nein = some .besteht := by decide

/-- Zwei Jahre nach der letzten Anhörung: 1. März 2025, Jahrestag 1. März 2027 (Montag). -/
theorem stvgAnhoerungZweiJahre :
    anhoerungNoetig kalender2026 ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ = some .nichtGeregelt
      ∧ anhoerungNoetig kalender2026 ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen
      ∧ anhoerungNoetig kalender2026 ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ = some .besteht
      ∧ anhoerungNoetig kalender2026 ⟨1999, 12, 31⟩ ⟨2027, 3, 2⟩ = none
      ∧ anhoerungNoetig kalender2026 ⟨2012, 1, 1⟩ ⟨2014, 12, 31⟩ = none := by decide +kernel

/-- § 167 Abs 2. -/
theorem stvgSicherheitsbehoerdeStellungnahme :
    stellungnahmeSicherheitsbehoerde .forensisch true false = .besteht ∧ stellungnahmeSicherheitsbehoerde .forensisch false true = .besteht
      ∧ stellungnahmeSicherheitsbehoerde .forensisch false false = .nichtGeregelt
      ∧ stellungnahmeSicherheitsbehoerde .entwoehnung true true = .nichtGeregelt
      ∧ stellungnahmeSicherheitsbehoerde .rueckfall true true = .nichtGeregelt := by decide

/-- Die drei Aufzählungen vollständig, Zahl für Zahl (bis 179): ohne Buchstaben bestehen die Zahlen der Aufzählung, mit Buchstaben `a` ist an einer offenen oberen Grenze offen, aufgehobene Paragraphen sind ausgeschlossen. -/
theorem stvgVerweisungListen :
    let zahlen := fun (d : Datum) (a : Massnahme) (b : String) (f : Folge) =>
      (List.range 180).filter fun n => decide (gilt d a (.paragraph ⟨n, b⟩) .nein = some f)
    let alt : Datum := ⟨2026, 10, 31⟩
    let neu : Datum := ⟨2026, 11, 1⟩
    let weg := [23, 28, 29, 88, 130] ++ List.range' 136 8 ++ [155] ++ List.range' 172 5
    let ohne := fun (l : List Nat) => l.filter fun n => !fehlt n
    zahlen alt .forensisch "" .besteht = ohne (List.range' 20 110 ++ List.range' 131 5 ++ List.range' 146 5 ++ [152])
    ∧ zahlen neu .forensisch "" .besteht = ohne (List.range' 20 110 ++ List.range' 131 5 ++ List.range' 146 5 ++ [152])
    ∧ zahlen alt .forensisch "a" .besteht = ohne (List.range' 20 109 ++ List.range' 131 4 ++ List.range' 146 4)
    ∧ zahlen neu .forensisch "a" .besteht = ohne (List.range' 20 106 ++ [128, 131, 132, 134] ++ List.range' 146 4)
    ∧ zahlen alt .forensisch "a" .offen = [129, 135, 150, 152]
    ∧ zahlen neu .forensisch "a" .offen = [126, 150, 152]
    ∧ zahlen neu .entwoehnung "" .besteht = ohne (List.range' 20 110 ++ List.range' 131 5 ++ List.range' 144 7 ++ [152])
    ∧ zahlen neu .entwoehnung "a" .besteht = ohne (List.range' 20 109 ++ List.range' 131 4 ++ List.range' 144 6)
    ∧ zahlen neu .entwoehnung "a" .offen = [129, 135, 150, 152]
    ∧ zahlen alt .rueckfall "" .besteht = ohne (List.range' 20 79 ++ List.range' 100 30 ++ List.range' 131 5 ++ List.range' 144 7 ++ [152])
    ∧ zahlen neu .rueckfall "" .besteht = ohne (List.range' 20 79 ++ List.range' 100 30 ++ List.range' 131 5 ++ List.range' 144 7 ++ [152])
    ∧ zahlen alt .rueckfall "a" .besteht = ohne (List.range' 20 78 ++ List.range' 100 29 ++ List.range' 131 4 ++ List.range' 144 6)
    ∧ zahlen neu .rueckfall "a" .besteht = ohne (List.range' 20 78 ++ List.range' 100 26 ++ [128, 131, 132, 134] ++ List.range' 144 6)
    ∧ zahlen alt .rueckfall "a" .offen = [98, 129, 135, 150, 152]
    ∧ zahlen neu .rueckfall "a" .offen = [98, 126, 150, 152]
    ∧ zahlen neu .forensisch "" .ausgeschlossen = weg
    ∧ zahlen alt .entwoehnung "" .ausgeschlossen = weg := by decide +kernel

/-- Die Anhörung an den Rändern: ab dem Bezugstag 1. Jänner 2000; fällt der Jahrestag auf den Karfreitag (26. März 2027), ist bis zum Dienstag nach Ostern offen, danach ist anzuhören. Dazu der erste Tag des ältesten gelesenen Stands. -/
theorem stvgAnhoerungRaender :
    anhoerungNoetig kalender2026 ⟨2000, 1, 1⟩ ⟨2027, 3, 2⟩ = some .besteht
      ∧ anhoerungNoetig kalender2026 ⟨2025, 3, 26⟩ ⟨2027, 3, 29⟩ = some .offen
      ∧ anhoerungNoetig kalender2026 ⟨2025, 3, 26⟩ ⟨2027, 3, 30⟩ = some .offen
      ∧ anhoerungNoetig kalender2026 ⟨2025, 3, 26⟩ ⟨2027, 3, 31⟩ = some .besteht
      ∧ gilt ⟨2015, 1, 1⟩ .forensisch (.paragraph ⟨20, ""⟩) .nein = some .besteht := by decide +kernel

end AustrianLawLean.StVG.MassnahmenVerweisung
