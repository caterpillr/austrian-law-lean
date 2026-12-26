import AustrianLawLean.MSchG.Schutzfristen
import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Mutterschutzgesetz 1979: Mitteilung der Schwangerschaft und der Karenz (§§ 3 Abs 4, 15 Abs 3, 15a Abs 3 MSchG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. MSchG § 3 (`NOR40262510`), § 5 (`NOR40057689`), § 15 (`NOR40255811`), § 15a (`NOR40255812`). Gesetzesnummer `10008464`.

Zitate:
* **§ 3 Abs 4 Satz 1 MSchG** (`NOR40262510`): „Werdende Mütter haben, sobald ihnen ihre Schwangerschaft bekannt ist, dem
  Dienstgeber hievon unter Bekanntgabe des voraussichtlichen Geburtstermines Mitteilung zu machen.“
* **§ 15 Abs 3 Satz 1 MSchG** (`NOR40255811`): „Die Dienstnehmerin hat Beginn und Dauer der Karenz dem Dienstgeber bis zum
  Ende der Frist des § 5 Abs. 1 bekannt zu geben.“
* **§ 15 Abs 3 Sätze 2 bis 4 MSchG** (`NOR40255811`): „Die Dienstnehmerin kann ihrem Dienstgeber spätestens drei Monate,
  dauert die Karenz jedoch weniger als drei Monate, spätestens zwei Monate vor dem Ende ihrer Karenz bekannt geben, dass sie die
  Karenz verlängert und bis wann. Hat der andere Elternteil keinen Anspruch auf Karenz, kann die Dienstnehmerin Karenz auch zu
  einem späteren Zeitpunkt in Anspruch nehmen. In diesem Fall hat sie ihrem Dienstgeber Beginn und Dauer der Karenz spätestens
  drei Monate vor dem Antritt der Karenz bekannt zu geben.“
* **§ 15a Abs 3 Sätze 1 und 2 MSchG** (`NOR40255812`): „Nimmt die Dienstnehmerin ihre Karenz im Anschluss an eine Karenz des
  Vaters, hat sie spätestens drei Monate vor Ende der Karenz des Vaters ihrem Dienstgeber Beginn und Dauer der Karenz bekannt
  zu geben. Beträgt die Karenz des Vaters im Anschluss an das Beschäftigungsverbot gemäß § 5 Abs. 1 jedoch weniger als drei
  Monate, so hat die Dienstnehmerin Beginn und Dauer ihrer Karenz spätestens zum Ende der Frist gemäß § 5 Abs. 1 zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "MSchG 1979 §3" --gericht Justiz` und `"MSchG 1979 §15"` (je 0 Treffer in
den Rechtssätzen) sowie die Entscheidungstextsuche mit den Suchworten `"§ 3 Abs 4 MSchG" UND Mitteilung UND Schwangerschaft` (6
Treffer) und `"§ 15 Abs 3 MSchG" UND Karenz UND bekannt` (1 Treffer, zur Teilzeit, ohne Bezug auf die Bekanntgabefristen).

* **OGH 9 ObA 133/19b** (17. 12. 2019, `ECLI:AT:OGH0002:2019:009OBA00133.19B.1217.000`), zu § 3 Abs 4: »Unterlässt die
  Dienstnehmerin die ihr auferlegte Mitteilung, so sind daran keine unmittelbaren Sanktionen geknüpft.«

## Befunde

* **Befund:** Wer sich die Karenz teilt, meldet drei Monate vor dem Ende der Karenz des anderen; war diese nach der
  Schutzfrist kürzer als drei Monate, bis zum Ende der Schutzfrist (`karenz_teilung_mutter`).
* Die Frist für die Karenzmeldung endet mit der Schutzfrist nach der Geburt; bei Früh-, Mehrlings- oder
  Kaiserschnittgeburten läuft sie länger (`karenz_beispiele`).

## Nicht modelliert

* Die Vereinbarung nach Ablauf der Fristen (§ 15 Abs 3 Satz 5, § 15a Abs 3 Satz 3), die Folgen einer verspäteten
  Meldung und die Pflicht des Dienstgebers (§ 3 Abs 6).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p3/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs3a: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs4/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs4/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs4/satz4: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs8: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs1b: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3/satz5: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3a: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p15a/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p15a/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p15a/abs3/satz3: keine Frist (Vereinbarung nach Fristablauf)
@nicht-modelliert p15a/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p15a/abs5: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 4, 15 Abs 3, 15a Abs 3 MSchG | `schwangerschaft_sofort`, `karenz_beispiele`, `karenz_teilung_mutter`

namespace AustrianLawLean.MSchG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist Datum)
open AustrianLawLean.MSchG.Schutzfristen (Geburt endeSchutzfristNach)

/-- § 3 Abs 4 Satz 1: Frist für die Mitteilung der Schwangerschaft an den Dienstgeber („sobald bekannt“).
    @key p3/abs4/satz1 -/
def schwangerschaftsFrist : Meldefrist := .unverzueglich

/-- § 15 Abs 3 Satz 1: Ist die Bekanntgabe von Beginn und Dauer der Karenz am Tag `am` rechtzeitig (bis zum Ende der
    Frist des § 5 Abs 1)?
    @key p15/abs3/satz1 -/
def karenzMeldungRechtzeitig (g : Geburt) (am : Datum) : Bool :=
  decide (Datum.toTag am ≤ Datum.toTag (endeSchutzfristNach g))

/-- Bis wann ist eine Karenz im Anschluss an die Karenz des anderen Elternteils bekannt zu geben? -/
inductive Anschlussfrist where
  /-- Spätestens `n` Monate vor dem Ende der Karenz des anderen. -/
  | monateVorEnde (n : Nat)
  /-- Spätestens zum Ende der Schutzfrist nach der Geburt (§ 5 Abs 1). -/
  | bisEndeSchutzfrist
  deriving DecidableEq, Repr

/-- § 15a Abs 3: `nachSchutzfrist`: die Karenz des Vaters schließt an das Beschäftigungsverbot an; `monate`: ihre Dauer.
    @key p15a/abs3/satz1, p15a/abs3/satz2 -/
def teilungsFrist (nachSchutzfrist : Bool) (monate : Nat) : Anschlussfrist :=
  if nachSchutzfrist && decide (monate < 3) then .bisEndeSchutzfrist else .monateVorEnde 3

/-- § 15 Abs 3 Satz 2: Wie viele Monate vor dem Ende der eigenen Karenz von `karenzMonate` Monaten ist die Verlängerung
    bekannt zu geben?
    @key p15/abs3/satz2 -/
def verlaengerungVorlaufMonate (karenzMonate : Nat) : Nat := if karenzMonate < 3 then 2 else 3

/-- § 15 Abs 3 Sätze 3 und 4: Vorlauf in Monaten für einen späteren Antritt, wenn der andere Elternteil keinen Anspruch hat;
    `none`, wenn er einen hat (diese Sätze regeln den Fall nicht).
    @key p15/abs3/satz3, p15/abs3/satz4 -/
def spaeterAntrittVorlaufMonate (andererHatAnspruch : Bool) : Option Nat :=
  if andererHatAnspruch then none else some 3

theorem karenz_teilung_mutter :
    teilungsFrist true 2 = .bisEndeSchutzfrist ∧ teilungsFrist true 3 = .monateVorEnde 3 ∧
    teilungsFrist false 2 = .monateVorEnde 3 ∧ verlaengerungVorlaufMonate 2 = 2 ∧ verlaengerungVorlaufMonate 3 = 3 ∧
    spaeterAntrittVorlaufMonate false = some 3 ∧ spaeterAntrittVorlaufMonate true = none := by decide

theorem schwangerschaft_sofort : schwangerschaftsFrist = .unverzueglich := by decide

/-- Geburt am 10. 3. 2027 (kein Sonderfall): acht Wochen bis 5. 5. 2027; Kaiserschnitt: zwölf Wochen bis 2. 6. 2027. -/
theorem karenz_beispiele :
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 5⟩ = true ∧
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 6⟩ = false ∧
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 2⟩ = true ∧
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 3⟩ = false := by
  decide +kernel

end AustrianLawLean.MSchG.Meldungen
