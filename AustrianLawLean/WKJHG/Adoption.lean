import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Wiener Kinder- und Jugendhilfegesetz 2013 (WKJHG 2013): Adoptionsvermittlung und Auskunft über die leiblichen Eltern (§ 49)

Fassung: RIS, abgerufen am 28. Dezember 2026. § 49: LWI40004891 (ab 1. 1. 2014; der Abruf zum 20. 12. 2013 findet nichts).
Gesetzesnummer 20000259. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 49 (Wortlaut):
„7. Abschnitt Mitwirkung an der Adoption Grundsätze § 49. (1) Die Adoptionsvermittlung hat das Ziel, Kindern und
Jugendlichen die am besten geeigneten Adoptiveltern oder Adoptivelternteile zu verschaffen. Es muss die begründete
Aussicht bestehen, dass damit eine dem Verhältnis zwischen leiblichen Eltern und Kindern entsprechende Beziehung
hergestellt wird. Der Altersunterschied zwischen den Adoptiveltern und dem Kind muss mindestens 16 Jahre betragen.
Adoptiveltern müssen mindestens 25 Jahre alt sein. Die Interessen der Kinder und Jugendlichen sind vorrangig zu
beachten. (2) Die Adoptionsvermittlung und Eignungsbeurteilung sind dem Kinder- und Jugendhilfeträger vorbehalten. Die
Beratung, Vorbereitung und fachliche Begleitung von Adoptivwerberinnen und Adoptivwerbern sowie die Erstellung von
Berichten können durch private Kinder- und Jugendhilfeeinrichtungen erfolgen, wenn diese eine ordnungsgemäße Besorgung
dieser Aufgaben durch ausgebildete Fachkräfte gewährleisten. (3) Die Einhebung eines Entgelts für die
Adoptionsvermittlung ist unzulässig. (4) Informationen über die leiblichen Eltern beziehungsweise Elternteile sind zu
dokumentieren und 50 Jahre ab rechtskräftiger Bewilligung der Adoption aufzubewahren. Mit der Obsorge betraute
Personen können aus besonders wichtigen medizinischen oder sozialen Gründen darüber Auskunft verlangen, solange das
Adoptivkind das 14. Lebensjahr noch nicht vollendet hat. Nach Vollendung des 14. Lebensjahres steht dieses Recht dem
Adoptivkind selbst zu.“

## Lesarten

* **Vermittlung, nicht Adoption.** § 49 Abs 1 steht unter den Grundsätzen der Adoptionsvermittlung. Ob eine Annahme an Kindes
  statt bewilligt wird, richtet sich nach §§ 191 ff ABGB (Modul `ABGB.Adoption`); § 193 ABGB verlangt dort nur, dass die
  Wahleltern 25 Jahre alt und älter als das Wahlkind sind, keinen Abstand von 16 Jahren.
* **‚Altersunterschied mindestens 16 Jahre‘** wird nach Tagen gerechnet: Der Elternteil hat am Geburtstag des Kindes sein
  16. Lebensjahr vollendet.
* **Alter 25** ist mit dem Anfang des 25. Geburtstags erreicht (§ 903 Satz 1 ABGB); Stichtag ist der Tag der Vermittlung.
* **Auskunft nach dem 14. Geburtstag** (Abs 4 Satz 4: „steht dieses Recht dem Adoptivkind selbst zu“). Ob das Kind dafür
  ebenfalls besonders wichtige Gründe braucht, ist offen: „dieses Recht“ kann das Recht mit seiner Voraussetzung meinen oder
  nicht. Ohne solche Gründe ist die Antwort `offen`.
* **Vor dem 14. Geburtstag** können nur die mit der Obsorge betrauten Personen verlangen, und nur aus besonders wichtigen
  medizinischen oder sozialen Gründen.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `ris.py judikatur "KJHG Wr 2013" --gericht Lvwg` (12 Treffer) und `--gericht Vwgh` (4 Treffer);
keiner nennt § 49. Keine Rechtsprechung zu § 49 im Modell.

## Geltungsbeginn

Gilt ab 1. 1. 2014 in der gelesenen Fassung; davor geben die Funktionen `none`.

## Befunde

* **Die Landesregel ist strenger als das ABGB** beim Altersabstand: 16 Jahre für die Vermittlung
  (`sechzehn_jahre_abstand`, `zu_wenig_abstand`).
* **50 Jahre** ab rechtskräftiger Bewilligung sind die Informationen aufzubewahren (`aufbewahrung`).

## Nicht modelliert

* Abs 1 Satz 2 und 5 (Aussicht auf eine Eltern-Kind-Beziehung, Vorrang der Interessen), Abs 2 und 3, §§ 50 bis 52.
* Die Auskunftsrechte nach § 12 und die Datenschutzrechte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49 WKJHG 2013 | `zu_wenig_abstand`, `aufbewahrung`, `kind_ab_14_nie_nein`

namespace AustrianLawLean.WKJHG.Adoption

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen.Datum

/-- Beginn der gelesenen Fassung. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- § 49 Abs 1: Erfüllt ein Adoptivelternteil die Altersvoraussetzungen am Tag `tag` für ein Kind? -/
def alterErfuellt (elternteil kind tag : Datum) : Option Bool :=
  if tag.lt giltAb then none
  else some (vollendetAmAnfang elternteil tag 25 && vollendetAmAnfang elternteil kind 16)

/-- Wer Auskunft über die leiblichen Eltern verlangt. -/
inductive Anfragende where
  | obsorgebetraute | adoptivkind
  deriving DecidableEq, Repr

/-- § 49 Abs 4: Kann Auskunft verlangt werden? `gruende` sind ‚besonders wichtige medizinische oder soziale Gründe‘. -/
def auskunft (wer : Anfragende) (kind tag : Datum) (gruende : Wertung) : Option Wertung :=
  if tag.lt giltAb then none
  else some
    (match wer, vollendetAmAnfang kind tag 14 with
     | .obsorgebetraute, false => gruende
     | .obsorgebetraute, true => .nein
     | .adoptivkind, false => .nein
     | .adoptivkind, true => oder gruende .offen)

/-- § 49 Abs 4 Satz 1: Bis zu diesem Tag sind die Informationen aufzubewahren (50 Jahre ab rechtskräftiger Bewilligung). -/
def aufbewahrungBis (bewilligung : Datum) : Datum := bewilligung.plusJahre 50

/-- Weniger als 16 Jahre Abstand: die Vermittlung scheidet aus, gleichgültig wie alt der Elternteil ist. -/
theorem zu_wenig_abstand (e k tag : Datum) (h : tag.lt giltAb = false) (ha : vollendetAmAnfang e k 16 = false) :
    alterErfuellt e k tag = some false := by
  simp [alterErfuellt, h, ha]

/-- Ab 14 ist die Antwort an das Kind nie „nein“. -/
theorem kind_ab_14_nie_nein (k tag : Datum) (g w : Wertung) (h14 : vollendetAmAnfang k tag 14 = true)
    (h : auskunft .adoptivkind k tag g = some w) : w ≠ .nein := by
  unfold auskunft at h
  split at h
  · simp at h
  · simp only [h14, Option.some.injEq] at h
    subst h
    cases g <;> decide

theorem aufbewahrung (j m t : Nat) (h : t ≤ tageImMonat (j + 50) m) :
    aufbewahrungBis ⟨j, m, t⟩ = ⟨j + 50, m, t⟩ ∨ m = 0 ∨ 12 < m := by
  by_cases h0 : m = 0
  · exact Or.inr (Or.inl h0)
  by_cases h1 : 12 < m
  · exact Or.inr (Or.inr h1)
  refine Or.inl ?_
  have hm : (m - 1 + 12 * 50) % 12 + 1 = m := by omega
  have hj : j + (m - 1 + 12 * 50) / 12 = j + 50 := by omega
  simp only [aufbewahrungBis, plusJahre, plusMonate, hm, hj, Nat.min_eq_left h]

/-! ## Beispiele -/

example : alterErfuellt ⟨2002, 1, 4⟩ ⟨2026, 1, 1⟩ ⟨2027, 1, 4⟩ = some true := by decide +kernel
example : alterErfuellt ⟨2002, 1, 5⟩ ⟨2026, 1, 1⟩ ⟨2027, 1, 4⟩ = some false := by decide +kernel
theorem sechzehn_jahre_abstand : alterErfuellt ⟨2000, 3, 1⟩ ⟨2016, 3, 1⟩ ⟨2027, 1, 4⟩ = some true
    ∧ alterErfuellt ⟨2000, 3, 1⟩ ⟨2016, 2, 29⟩ ⟨2027, 1, 4⟩ = some false := by decide +kernel
example : alterErfuellt ⟨2000, 3, 1⟩ ⟨2016, 2, 29⟩ ⟨2027, 1, 4⟩ = some false :=
  zu_wenig_abstand _ _ _ (by decide) (by decide +kernel)
example : auskunft .obsorgebetraute ⟨2020, 5, 1⟩ ⟨2027, 1, 4⟩ .ja = some .ja := by decide +kernel
example : auskunft .obsorgebetraute ⟨2020, 5, 1⟩ ⟨2027, 1, 4⟩ .nein = some .nein := by decide +kernel
example : auskunft .obsorgebetraute ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .ja = some .nein := by decide +kernel
example : auskunft .adoptivkind ⟨2013, 1, 5⟩ ⟨2027, 1, 4⟩ .ja = some .nein := by decide +kernel
example : auskunft .adoptivkind ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .nein = some .offen := by decide +kernel
example : auskunft .adoptivkind ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .ja = some .ja := by decide +kernel
example : auskunft .adoptivkind ⟨2013, 1, 4⟩ ⟨2013, 12, 31⟩ .ja = none := by decide
example : aufbewahrungBis ⟨2027, 3, 15⟩ = ⟨2077, 3, 15⟩ := by decide
example : (.offen : Wertung) ≠ .nein :=
  kind_ab_14_nie_nein ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .nein .offen (by decide +kernel) (by decide +kernel)
example : aufbewahrungBis ⟨2027, 3, 15⟩ = ⟨2077, 3, 15⟩ ∨ 3 = 0 ∨ 12 < 3 := aufbewahrung 2027 3 15 (by decide)

end AustrianLawLean.WKJHG.Adoption
