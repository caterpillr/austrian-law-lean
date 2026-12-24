import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Spruchsenate
import AustrianLawLean.StPO.SenatAbstimmung

/-!
# Beratung und Abstimmung des Spruchsenates (§ 125 Abs 4, §§ 129, 131 bis 133 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 125 `NOR40246345`, § 129 `NOR12043159`, § 131 `NOR40144918`, § 132 `NOR12043162`, § 133 `NOR12043163`. Bis Ende 2013 hieß der Behördenbeisitzer in § 131 Abs 2 „Beamte des höheren Finanzdienstes“ (`NOR12043161`).

* **§ 129:** Alle Mitglieder und der Amtsbeauftragte haben der Verhandlung „beizuwohnen“. „Der Amtsbeauftragte nimmt an den Beratungen des Senates nicht teil.“
* **§ 131 Abs 1 und 2:** Vor jeder Abstimmung eine Beratung, „an der alle Mitglieder des Senates teilzunehmen haben“. „Der Laienbeisitzer gibt seine Stimme als erster ab; ihm folgt der Behördenbeisitzer. Der Vorsitzende stimmt zuletzt.“
* **§ 131 Abs 3 und 4:** „mehr als die Hälfte der Stimmen“. Bei mehr als zwei Meinungen ohne Mehrheit teilt der Vorsitzende die Frage; „Bleibt dieser Versuch erfolglos, so wird die dem Beschuldigten nachteiligste Stimme der zunächst minder nachteiligen zugezählt.“
* **§ 132:** Zuerst Zuständigkeit, Ergänzungen und Vorfragen, dann die Schuld („über jede einzelne Tat ein eigener Beschluß“), dann die Strafe. Wer den Beschuldigten nicht schuldig fand, darf mitstimmen oder „sich der Abstimmung“ enthalten; dann zählt seine Stimme, „als ob es der für den Beschuldigten günstigeren Meinung beigetreten wäre“.
* **§ 133:** „Beratung und Abstimmung des Senates sind geheim.“
* **§ 125 Abs 4** (seit 20. Juli 2022): Unterbleibt die Verhandlung vor dem Senat, sind Beratung über technische Mittel und ein Beschluss „im Umlaufwege“ möglich, „wenn keines dieser Mitglieder widerspricht“.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm bei VwGH, Justiz und VfGH: §§ 129, 131 und 133 ohne Treffer, § 132 (VwGH 2 Dokumente, eine Entscheidung). Zu § 125 siehe `Verhandlung`. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 92/15/0010:** »Das Finanzstrafgesetz sieht eine von der Sachentscheidung abgesonderte, die Zuständigkeit des Spruchsenates ausdrücklich bejahende Entscheidung des Spruchsenates nicht vor.« Die Abstimmung über die Zuständigkeit (§ 132 Abs 1) bleibt also senatsintern.

**Materialien** (Auslegungshilfe): ErläutRV 1534 BlgNR XXVII. GP, Zu Z 11, 16 und 28: Der Umlaufbeschluss galt zuvor befristet nach § 265a Abs 3a und soll ‚in das Dauerrecht übernommen werden‘.

## Befunde

* **Schlagen die drei Mitglieder drei verschiedene Strafen vor und bringt auch die Teilung der Frage keine Mehrheit, gilt die mittlere** (`strafe_die_mittlere`). Vorausgesetzt ist, dass feststeht, welche Strafe die mildere ist (§ 131 Abs 5).
* **Wer für einen Freispruch war und sich bei der Strafe enthält, hilft dem Beschuldigten:** Von den Strafen der beiden anderen gilt die niedrigere (`enthaltung_gibt_die_niedrigere`).
* **Bei mehreren Taten dürfen sich manchmal alle drei enthalten** (`alle_duerfen_sich_enthalten`): wenn jeder bei einer anderen Tat überstimmt wurde. Wie die Strafe dann zustande kommt, regelt § 132 nicht.
* **Der Vorsitzende kann überstimmt werden,** auch bei der Schuld (`vorsitzender_ueberstimmbar`). Beim kleinen Schöffengericht geht das nach § 41 Abs 1 Satz 3 StPO nicht.

## Auslegung

* **Umlaufbeschluss ohne Antwort eines Mitglieds:** Lesart 1: Es genügt, dass niemand widerspricht. Lesart 2: Das Gesetz verlangt „die Einholung der Zustimmung“; wer schweigt, hat nicht zugestimmt. `umlaufbeschluss` ist dann `offen`.
* **Enthaltungen:** „der für den Beschuldigten günstigeren Meinung“ ist bei einer Enthaltung die mildere der beiden abgegebenen. Enthalten sich zwei, gibt es nur eine Meinung; das Modell zählt beide Enthaltungen ihr zu. § 42 Abs 3 StPO spricht von der günstigsten Meinung und führt zum selben Ergebnis.

## Zeitlicher Bereich

* Die Zählregeln gelten im Modell für die heutige Besetzung des Senates mit drei Mitgliedern. `umlaufbeschluss` ist vor 20. Juli 2022 `none` (die befristete Regel des § 265a Abs 3a steht in `CovidFristen.umlaufInPandemie`).

## Nicht modelliert

* Die Teilung der Frage (§ 131 Abs 4 Satz 1): Was sie ergibt, geht als neue Stimmenliste ein. Die Abstimmung darüber, welche Meinung günstiger ist (§ 131 Abs 5). Folgen einer falschen Reihenfolge.
* Die Strafe, wenn sich alle drei Mitglieder enthalten: Dafür gibt es keine Regel.
* Was gilt, wenn ein Mitglied oder der Amtsbeauftragte bei der Verhandlung fehlt (§ 129 Satz 1), und die Abstimmung über Zuständigkeit, Ergänzungen und Vorfragen samt der Pflicht des Überstimmten, in der Hauptsache mitzustimmen (§ 132 Abs 1): Reihenfolge ohne Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 125 Abs 4, §§ 129, 131 bis 133 FinStrG (Beratung, Mehrheit, Enthaltung, Umlaufbeschluss), Vergleich mit §§ 41, 42 StPO | `strafe_die_mittlere`, `enthaltung_gibt_die_niedrigere`, `alle_duerfen_sich_enthalten`, `vorsitzender_ueberstimmbar`

namespace AustrianLawLean.FinStrG.Abstimmung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Reihenfolge (§§ 129, 131 Abs 1 und 2) -/

/-- Wer bei der Beratung im Raum sein könnte. -/
inductive Person where
  | laienbeisitzer
  | behoerdenbeisitzer
  | vorsitzender
  /-- Führt die Niederschrift, stimmt nicht mit (§ 131 Abs 1 Satz 2, § 133). -/
  | schriftfuehrer
  /-- Vertritt die Finanzstrafbehörde vor dem Senat (§ 124 Abs 2). -/
  | amtsbeauftragter
  deriving DecidableEq, Repr

/-- § 129 Satz 2, § 131 Abs 1: Nimmt die Person an der Beratung teil? -/
def beratung : Person → Bool
  | .laienbeisitzer | .behoerdenbeisitzer | .vorsitzender | .schriftfuehrer => true
  | .amtsbeauftragter => false

/-- § 131 Abs 2: Als wievielte stimmt die Person? `none`: Sie stimmt nicht mit. -/
def stimmtAls : Person → Option Nat
  | .laienbeisitzer => some 1
  | .behoerdenbeisitzer => some 2
  | .vorsitzender => some 3
  | .schriftfuehrer | .amtsbeauftragter => none

/-- Ausgewiesen (alle Personen); die Zahl der Stimmen ist die der Mitglieder nach § 66 Abs 2. -/
theorem finstrg_reihenfolge_faelle :
    [Person.laienbeisitzer, .behoerdenbeisitzer, .vorsitzender, .schriftfuehrer, .amtsbeauftragter].map stimmtAls = [some 1, some 2, some 3, none, none] ∧
    [Person.laienbeisitzer, .behoerdenbeisitzer, .vorsitzender, .schriftfuehrer, .amtsbeauftragter].map beratung = [true, true, true, true, false] ∧ Spruchsenate.spruchsenat.mitglieder = 3 := by
  decide

/-! ## Mehrheit (§ 131 Abs 3 und 4) -/

/-- Die drei Stimmen, je größer desto nachteiliger für den Beschuldigten (etwa die Strafe in Euro). -/
structure Stimmen where
  laie : Nat
  behoerde : Nat
  vorsitz : Nat
  deriving DecidableEq, Repr

/-- § 131 Abs 3 und 4: Welche Meinung gilt? Hat eine mehr als die Hälfte der Stimmen, gilt sie. Sonst wird die nachteiligste der nächsten zugezählt, vorausgesetzt der Vorsitzende hat die Frage vergeblich geteilt (§ 131 Abs 4 Satz 1). Dieselbe Rechnung wie in § 41 Abs 2 StPO. -/
def ergebnis (s : Stimmen) : Option Nat := StPO.SenatAbstimmung.entscheidung [s.laie, s.behoerde, s.vorsitz]

/-- **Satz:** Bringt auch die Teilung der Frage keine Mehrheit, kommt bei drei Stimmen trotzdem immer ein Beschluss zustande, und es gilt die mittlere Meinung. -/
theorem strafe_die_mittlere (s : Stimmen) : ergebnis s = some (max (min s.laie s.behoerde) (min (max s.laie s.behoerde) s.vorsitz)) := by
  obtain ⟨a, b, c⟩ := s
  simp only [ergebnis, StPO.SenatAbstimmung.entscheidung, List.max?_eq_some_iff, List.mem_filter, StPO.SenatAbstimmung.hatMehrheitMitNachteiligeren, StPO.SenatAbstimmung.stimmenNachteiligerOderGleich, List.countP_cons, List.countP_nil, List.mem_cons, List.not_mem_nil, or_false, decide_eq_true_eq, List.length_cons, List.length_nil]
  refine ⟨⟨by omega, ?_⟩, ?_⟩
  · repeat' split
    all_goals omega
  · rintro x ⟨hx, h⟩
    revert h
    repeat' split
    all_goals omega

/-- Beispiele in Euro: drei Meinungen, zwei gleiche, alle gleich. -/
theorem finstrg_strafe_beispiele : ergebnis ⟨5000, 12000, 8000⟩ = some 8000 ∧ ergebnis ⟨5000, 12000, 12000⟩ = some 12000 ∧ ergebnis ⟨5000, 12000, 5000⟩ = some 5000 ∧ ergebnis ⟨7000, 7000, 7000⟩ = some 7000 := by
  decide

/-! ## Schuld und Strafe (§ 132 Abs 2) -/

/-- § 132 Abs 2 mit § 131 Abs 3: Ist der Beschuldigte dieser Tat schuldig? Über jede Tat eigens. -/
def schuldig (laie behoerde vorsitz : Bool) : Bool := decide (3 < 2 * [laie, behoerde, vorsitz].countP id)

/-- **Befund:** Zwei Stimmen genügen, auch gegen den Vorsitzenden. -/
theorem vorsitzender_ueberstimmbar :
    schuldig true true false = true ∧ schuldig false false true = false ∧ schuldig true false true = true ∧ schuldig false true true = true ∧ schuldig true true true = true ∧ schuldig false false false = false ∧
    StPO.SenatAbstimmung.schuldfrageBejaht .schoeffenEinRichter true false = .ausgeschlossen := by
  decide

/-- § 132 Abs 2 Satz 3: Über die Strafe wird nur für jene Taten abgestimmt, deren der Beschuldigte schuldig ist. Je Tat die drei Stimmen zur Schuld; Ergebnis: die Nummern dieser Taten, ab 0. -/
def tatenFuerStrafe (taten : List (Bool × Bool × Bool)) : List Nat := (taten.zipIdx.filter (fun t => schuldig t.1.1 t.1.2.1 t.1.2.2)).map (·.2)

/-- Beispiel: Drei Taten, bei der zweiten keine Mehrheit für die Schuld; bei keiner: keine Abstimmung über die Strafe. -/
theorem finstrg_taten_fuer_strafe : tatenFuerStrafe [(true, true, false), (true, false, false), (true, true, true)] = [0, 2] ∧ tatenFuerStrafe [(false, true, false)] = [] := by
  decide

/-- § 132 Abs 2 Satz 4: Darf sich das Mitglied bei der Strafe enthalten? Nur, wer den Beschuldigten wegen einer der Taten nicht schuldig gefunden hat. `fuerSchuld`: seine Stimmen zu den einzelnen Taten. -/
def darfSichEnthalten (fuerSchuld : List Bool) : Bool := fuerSchuld.any (!·)

/-- **Befund:** Drei Taten, jedes Mitglied hält den Beschuldigten bei einer anderen Tat für nicht schuldig. Er ist aller drei Taten schuldig, und jedes Mitglied darf sich bei der Strafe enthalten. -/
theorem alle_duerfen_sich_enthalten :
    tatenFuerStrafe [(false, true, true), (true, false, true), (true, true, false)] = [0, 1, 2] ∧ darfSichEnthalten [false, true, true] = true ∧ darfSichEnthalten [true, false, true] = true ∧ darfSichEnthalten [true, true, false] = true := by
  decide

/-- § 132 Abs 2 letzter Satz: Strafe, wenn sich ein oder zwei Mitglieder enthalten. `a`: abgegebene Stimme; `b`: die zweite, `none`, wenn sich zwei enthalten. Enthalten sich alle drei, fehlt eine Regel; der Fall ist nicht darstellbar. -/
def ergebnisMitEnthaltung (a : Nat) (b : Option Nat) : Option Nat := StPO.SenatAbstimmung.entscheidung (StPO.SenatAbstimmung.stimmenMitEnthaltungen (a :: b.toList) (2 - b.toList.length))

/-- **Satz:** Enthält sich eines, gilt die niedrigere der beiden anderen Strafen. -/
theorem enthaltung_gibt_die_niedrigere (a b : Nat) : ergebnisMitEnthaltung a (some b) = some (min a b) := by
  have h : ergebnisMitEnthaltung a (some b) = ergebnis ⟨a, b, min a b⟩ := by
    simp [ergebnisMitEnthaltung, ergebnis, StPO.SenatAbstimmung.stimmenMitEnthaltungen, List.min?_cons]
  rw [h, strafe_die_mittlere]
  congr 1
  simp only
  omega

/-- **Satz:** Enthalten sich zwei, gilt die Strafe des dritten. -/
theorem zwei_enthaltungen (a : Nat) : ergebnisMitEnthaltung a none = some a := by
  have h : ergebnisMitEnthaltung a none = ergebnis ⟨a, a, a⟩ := by
    simp [ergebnisMitEnthaltung, ergebnis, StPO.SenatAbstimmung.stimmenMitEnthaltungen]
  rw [h, strafe_die_mittlere]
  simp

/-- Beispiele zur Enthaltung. Wer mitstimmt, kann statt 5 000 Euro sogar 8 000 bewirken. -/
theorem finstrg_enthaltung_beispiele :
    darfSichEnthalten [true, false] = true ∧ darfSichEnthalten [true, true] = false ∧ darfSichEnthalten [false] = true ∧ ergebnisMitEnthaltung 5000 (some 12000) = some 5000 ∧ ergebnisMitEnthaltung 12000 none = some 12000 ∧ ergebnis ⟨8000, 12000, 5000⟩ = some 8000 := by
  decide

/-! ## Umlaufbeschluss (§ 125 Abs 4) -/

/-- Antwort eines anderen Senatsmitglieds auf den Entwurf des Vorsitzenden. -/
inductive Antwort where
  | zustimmung
  | widerspruch
  /-- Keine Antwort. -/
  | keine
  deriving DecidableEq, Repr

/-- § 125 Abs 4 Satz 2: Ersetzt der Umlauf Beratung und Beschluss? `ohneVerhandlung`: Die Verhandlung vor dem Spruchsenat unterbleibt nach § 125 Abs 3. `none` vor 20. Juli 2022. -/
def umlaufbeschluss (tag : Datum) (ohneVerhandlung : Bool) (laie behoerde : Antwort) : Option Wertung :=
  if !seit .aufnahme2022 tag then none
  else some <| if !ohneVerhandlung || laie == .widerspruch || behoerde == .widerspruch then .nein else if laie == .zustimmung && behoerde == .zustimmung then .ja else .offen

/-- Beispiele und Grenztag 20. Juli 2022. -/
theorem finstrg_umlaufbeschluss_beispiele :
    let u := umlaufbeschluss ⟨2026, 3, 2⟩
    u true .zustimmung .zustimmung = some .ja ∧ u true .widerspruch .zustimmung = some .nein ∧ u true .zustimmung .widerspruch = some .nein ∧ u false .zustimmung .zustimmung = some .nein ∧ u true .keine .zustimmung = some .offen ∧ u true .zustimmung .keine = some .offen ∧
    umlaufbeschluss ⟨2022, 7, 19⟩ true .zustimmung .zustimmung = none ∧ umlaufbeschluss ⟨2022, 7, 20⟩ true .zustimmung .zustimmung = some .ja := by
  decide +kernel

end AustrianLawLean.FinStrG.Abstimmung
