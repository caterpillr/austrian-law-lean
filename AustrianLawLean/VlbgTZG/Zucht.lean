import AustrianLawLean.Tierzucht.Halter

/-!
# Tierzuchtgesetz (Vorarlberg): Anerkennung, Zuchtprogramm aus einem anderen Land, Natursprung

Gesetzesnummer `20001506`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 3 (`LVB40038672`), § 7 (`LVB40038676`), § 10 (`LVB40038679`). Alle seit dem 4. September 2019; keine frühere Fassung im RIS.

§ 7 Abs 2: „Teilt die Behörde nicht binnen 90 Tagen ihre Verweigerung gemäß Art. 12 Abs. 3 der EU-Tierzuchtverordnung mit, gilt dies als Zustimmung. Bei einer Ausweitung von einem anderen Bundesland beträgt die Frist für die Verweigerung vier Wochen.“

§ 10 Abs 4: „Die Gemeinden haben, soweit dies erforderlich ist, dafür zu sorgen, dass für Rinder und Schweine Belegs- oder Besamungsmöglichkeiten gegeben sind.“

## Geltungsbeginn

Seit dem Ablauf des Tages der Kundmachung (§ 28 Abs 1); das RIS führt die Fassung ab 4. September 2019. Übergangsrecht
(§ 27): Befristete Anerkennungen und Genehmigungen nach dem Tierzuchtgesetz 2009 gelten bis zum Ablauf der Befristung,
Zuchtprogramme von Verbänden aus anderen Ländern gelten als genehmigt (Abs 1, 2); nicht modelliert.

## Nicht modelliert

* Die Anforderungen der EU-Tierzuchtverordnung (Parameter), Gutachten des Tierzuchtrates, die Genehmigung eigener
  Programme (§ 4) und deren Änderung (§ 5), die Ausweitung eines Vorarlberger Programms auf andere Länder (§ 6), Verlust
  mit dem Widerruf im Hauptsitzstaat (§ 7 Abs 8).
* § 10 Abs 3 und 5 (Tierzuchtbescheinigung auf Verlangen, unbeabsichtigtes Decken).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Vlbg‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 7, 10 Tierzuchtgesetz (Vorarlberg) (Anerkennung, Zustimmung durch Schweigen, Umlage, Belegschein) | `umlageCent_le`

namespace AustrianLawLean.VlbgTZG.Zucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 7 Abs 2: 90 Tage für die Verweigerung; „Bei einer Ausweitung von einem anderen Bundesland“ vier Wochen. -/
def fristTage (ausBundesland : Bool) : Nat := if ausBundesland then 28 else 90

/-- § 7 Abs 2 Tierzuchtgesetz (Vorarlberg): Gilt die Zustimmung zur Ausweitung eines Zuchtprogramms auf Vorarlberg am Tag
    `heute` durch Schweigen als erteilt? `benachrichtigt`: Tag, an dem die Behörde benachrichtigt wurde; `verweigerung`:
    Tag, an dem die Verweigerung mitgeteilt wurde (nach § 7 Abs 3 mit dem Einlangen bei der Behörde des anderen Landes).
    Lesart: Die Frist beginnt mit der Benachrichtigung (§ 7 Abs 2 nennt keinen Beginn).
    Benachrichtigungen vor dem 4. September 2019: offen (seit diesem Tag führt das RIS die Fassung; das frühere
    Gesetz ist nicht gelesen).
    @key p7/abs2 @key p7/abs1 -/
def zugestimmtDurchSchweigen (ausBundesland : Bool) (benachrichtigt heute : Datum) (verweigerung : Option Datum)
    (unterlagenVollstaendig : Wertung) : Wertung :=
  if Datum.lt benachrichtigt ⟨2019, 9, 4⟩ then .offen
  else Halter.durchSchweigen benachrichtigt (Datum.plusTage benachrichtigt (fristTage ausBundesland)) heute verweigerung
    unterlagenVollstaendig

/-- § 3 Abs 2: Sitz in Vorarlberg und die Anforderungen der EU-Tierzuchtverordnung.
    @key p3/abs2 -/
def anerkennung (stichtag : Datum) (sitzImLand : Bool) (unionsrechtErfuellt : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2019, 9, 4⟩ then .offen
  else if sitzImLand then unionsrechtErfuellt else .nein

/-- § 10 Abs 4 Satz 2: Die Gemeinde kann die Kosten „entsprechend der Zahl der belegten Tiere“ auf die Halter verumlagen.
    Anteil in Cent nach der Zahl der eigenen belegten Tiere; geht die Teilung nicht auf, `none` (das Gesetz rundet nicht).
    Ohne belegte Tiere oder mit mehr eigenen als allen: `none`.
    @key p10/abs4/satz2 -/
def umlageCent (kosten eigene alle : Nat) : Option Nat :=
  if alle = 0 || alle < eigene then none
  else if (kosten * eigene) % alle = 0 then some (kosten * eigene / alle) else none

/-- Der Anteil eines Halters ist nie höher als die Kosten. -/
theorem umlageCent_le (kosten eigene alle c : Nat) (h : umlageCent kosten eigene alle = some c) : c ≤ kosten := by
  unfold umlageCent at h
  split at h
  · contradiction
  · rename_i hc
    split at h
    · injection h with h
      subst h
      have hle : eigene ≤ alle := by
        simp only [Bool.or_eq_true, decide_eq_true_eq, not_or, Nat.not_lt] at hc
        exact hc.2
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm alle]; exact Nat.mul_le_mul_left _ hle)
    · contradiction

/-- § 10 Abs 4 Satz 1: Muss die Gemeinde für Belegs- oder Besamungsmöglichkeiten sorgen? Nur für Rinder und Schweine und
    „soweit dies erforderlich ist“ (Wertung).
    @key p10/abs4/satz1 -/
def gemeindeMussSorgen (rindOderSchwein : Bool) (erforderlich : Wertung) : Wertung :=
  if rindOderSchwein then erforderlich else .nein

/-- § 7 Abs 5 und 6 Tierzuchtgesetz (Vorarlberg), Fristbeginn mit der Zustellung des Verweigerungsbescheids: Ist der Antrag auf Überprüfung der verweigerten Genehmigung (Art. 12 Abs. 8 der Verordnung (EU)
    2016/1012) am Tag `antrag` rechtzeitig, wenn die Unterrichtung bzw. Zustellung am Tag `unterrichtet` erfolgte?
    Vier Wochen; ein Ende an einem freien Tag und das Frühjahr 2020 rechnet `Halter.ueberpruefungRechtzeitig`.
    @key p7/abs5 -/
def ueberpruefungRechtzeitig (unterrichtet antrag : Datum) : Wertung :=
  Halter.ueberpruefungRechtzeitig ⟨2019, 9, 4⟩ unterrichtet antrag

/-- § 10 Tierzuchtgesetz (Vorarlberg): Muss nach einer Belegung im Natursprung am Tag `belegung` ein Belegschein ausgefolgt und darüber aufgezeichnet
    werden? Nicht in Betriebssystemen mit gemeinsamer Herde (Abs 2). Vor dem Inkrafttreten: offen.
    @key p10/abs2 -/
def belegscheinPflicht (belegung : Datum) (gemeinsameHerde : Bool) : Wertung :=
  if Datum.lt belegung ⟨2019, 9, 4⟩ then .offen
  else if gemeinsameHerde then .nein else .ja

/-- § 10 Tierzuchtgesetz (Vorarlberg) Abs 1: Sind Belegschein und Aufzeichnungen zur Belegung am Tag `belegung` am Tag `tag` noch aufzubewahren?
    Mindestens fünf Jahre ab Belegung (`Halter.aufzubewahren`).
    @key p10/abs1 -/
def belegAufbewahren (belegung : Datum) (gemeinsameHerde : Bool) (tag : Datum) : Wertung :=
  Wertung.und (belegscheinPflicht belegung gemeinsameHerde) (Wertung.ofBool (Halter.aufzubewahren belegung tag))

example : belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 10⟩ = .ja ∧ belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 11⟩ = .nein ∧
    belegAufbewahren ⟨2026, 3, 10⟩ true ⟨2027, 3, 10⟩ = .nein ∧ belegscheinPflicht ⟨2018, 3, 10⟩ false = .offen := by
  decide +kernel

example : zugestimmtDurchSchweigen true ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none .ja = .ja ∧
    zugestimmtDurchSchweigen false ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none .ja = .nein ∧
    zugestimmtDurchSchweigen false ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ none .ja = .offen ∧
    zugestimmtDurchSchweigen false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ none .ja = .ja ∧
    zugestimmtDurchSchweigen true ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 3, 30⟩) .ja = .nein ∧
    umlageCent 120000 3 12 = some 30000 ∧ umlageCent 100000 1 3 = none ∧
    gemeindeMussSorgen false .ja = .nein ∧ gemeindeMussSorgen true .offen = .offen ∧ anerkennung ⟨2026, 3, 2⟩ false .ja = .nein := by
  decide +kernel

/-- Vor dem Inkrafttreten rechnet keine der Fristen. -/
example : ueberpruefungRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p3/abs1: Stammdaten des Antrags (Katalog).
@nicht-modelliert p3/abs3: Gutachten des Tierzuchtrates ohne eigene Entscheidung im Modell.
@nicht-modelliert p3/abs4: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p3/abs5: Meldepflicht ohne Frist in Tagen („unverzüglich“).
@nicht-modelliert p3/abs6: Liste beim Bund und Datenweitergabe.
@nicht-modelliert p7/abs3: Gutachten, Form oder Zustellung im Verfahren ohne eigene Entscheidung im Modell.
@nicht-modelliert p7/abs4: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p7/abs6: Folge des rechtzeitigen Antrags; modelliert ist nur die Rechtzeitigkeit.
@nicht-modelliert p7/abs7: Parteistellung im Verfahren.
@nicht-modelliert p7/abs8: Aussetzung, Entzug oder Verlust der Berechtigung mit unbestimmten Voraussetzungen nach der Verordnung (EU) 2016/1012.
@nicht-modelliert p10/abs3: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p10/abs5: Sorgfaltspflicht gegen unbeabsichtigtes Decken ohne berechenbaren Inhalt.
-/

end AustrianLawLean.VlbgTZG.Zucht
