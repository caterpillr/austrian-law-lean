import AustrianLawLean.WEG.BewerberGrundbuch

/-!
# Fortsetzung der Bauführung bei Insolvenz (§ 44 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 44 (`NOR40120314`).

Zitate:
* **§ 44 WEG 2002:**
  * § 44: „Wenn über das Vermögen des Wohnungseigentumsorganisators ein Insolvenzverfahren eröffnet wurde oder die Voraussetzungen für die Eröffnung eines Konkursverfahrens vorliegen oder ein Insolvenzverfahren nur mangels kostendeckenden Vermögens nicht eröffnet wurde, entscheidet darüber, ob das Bauvorhaben von einem anderen Wohnungseigentumsorganisator durchgeführt wird, die nach Köpfen berechnete Mehrheit der Wohnungseigentumsbewerber.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 44 (0 Treffer unter der Norm „WEG 2002 §44“; ob Entscheidungen die Bestimmung anders zitieren, ist nicht geprüft). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* ‚Die nach Köpfen berechnete Mehrheit der Wohnungseigentumsbewerber‘: Mehrheit aller Bewerber, nicht der Abstimmenden; das Modell folgt
  `WEG.BewerberGrundbuch.mehrheit41`, das für dieselben drei Lagen nach § 41 Abs 2 ebenso zählt.
* Nach § 42 Abs 2 Z 1 übt der Treuhänder für Objekte ohne Bewerber die Rechte aus, die Bewerbern nach § 44 zustehen. Ob er dabei einen Kopf oder je
  Objekt einen zählt, sagt der Text nicht; die Zahl der Bewerber ist Eingabe.

## Befunde

* **Mehrheit aller (`fortsetzung44_beispiele`):** Die Hälfte genügt nicht, auch wenn alle Abstimmenden dafür sind.
* **Gleiche Zählweise wie § 41 (`entscheidung44_wie_mehrheit41`):** Die Entscheidung für die Fortsetzung fällt genau dann, wenn § 41 Abs 2 die Mehrheit bejaht.

**Annahmen:** Die Zahl der Bewerber und die Stimmen sind ganze Köpfe. Ob eine der drei Lagen vorliegt, ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 9 Mutanten, 9 gültig, 9 getötet.

## Nicht modelliert

* Die Lage selbst (Insolvenzverfahren, Konkursvoraussetzungen) ist Eingabe; das Verfahren dazu steht in § 52 Abs 1 Z 11 (Modul `WEG.VerfahrenGebuehren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 44 WEG 2002 | `fortsetzung44_beispiele`, `entscheidung44_wie_mehrheit41`

namespace AustrianLawLean.WEG.FortsetzungBaufuehrungInsolvenz

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WEG.BewerberGrundbuch (Lage41 mehrheit41)
open AustrianLawLean.WEG.Beschluss (mehrheitAller)

/-- Ausgang der Entscheidung der Bewerber nach § 44. -/
inductive Entscheidung44 where
  /-- Die Mehrheit nach Köpfen will einen anderen Organisator. -/
  | durchfuehrung
  /-- Die Mehrheit nach Köpfen will das nicht. -/
  | keineDurchfuehrung
  /-- Weder dafür noch dagegen eine Mehrheit: Es ist nichts entschieden. -/
  | keineMehrheit
  /-- Keine der drei Lagen: Die Bestimmung ist nicht anwendbar. -/
  | nichtAnwendbar
  /-- Mehr Stimmen als Bewerber. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 44: Liegt eine der drei Lagen vor (Insolvenzverfahren eröffnet, Voraussetzungen für ein Konkursverfahren, Nichteröffnung nur mangels Vermögens),
    entscheidet die Mehrheit der Wohnungseigentumsbewerber nach Köpfen, ob ein anderer Organisator baut. `bewerber` ist die Zahl aller Bewerber.

    @key p44/t1 -/
def entscheidung44 (l : Lage41) (bewerber dafuer dagegen : Nat) : Entscheidung44 :=
  if l = .keine then .nichtAnwendbar
  else if bewerber < dafuer + dagegen then .unmoeglich
  else if mehrheitAller bewerber dafuer then .durchfuehrung
  else if mehrheitAller bewerber dagegen then .keineDurchfuehrung
  else .keineMehrheit

/-- Die Hälfte genügt nicht; ohne Lage nicht anwendbar; mehr Stimmen als Köpfe sind unmöglich. -/
theorem fortsetzung44_beispiele :
    entscheidung44 .insolvenzEroeffnet 5 3 2 = .durchfuehrung ∧ entscheidung44 .konkursVoraussetzungen 4 2 0 = .keineMehrheit ∧
    entscheidung44 .nurMangelsMasseNichtEroeffnet 5 2 3 = .keineDurchfuehrung ∧ entscheidung44 .insolvenzEroeffnet 6 3 3 = .keineMehrheit ∧
    entscheidung44 .keine 5 5 0 = .nichtAnwendbar ∧ entscheidung44 .insolvenzEroeffnet 3 3 1 = .unmoeglich ∧
    entscheidung44 .insolvenzEroeffnet 4 3 1 = .durchfuehrung := by decide

/-- § 44 und § 41 Abs 2 zählen die Bewerber gleich: Für die Durchführung entschieden ist genau dann, wenn die Mehrheit nach § 41 bejaht wird
    (bei möglichen Stimmzahlen und einer der drei Lagen). -/
theorem entscheidung44_wie_mehrheit41 (l : Lage41) (n ja nein : Nat) (hl : l ≠ .keine) (h : ja + nein ≤ n) :
    entscheidung44 l n ja nein = .durchfuehrung ↔ mehrheit41 l n ja = .ja := by
  have h' : ¬ n < ja + nein := by omega
  unfold entscheidung44 mehrheit41
  simp only [hl, h', ↓reduceIte]
  cases hm : mehrheitAller n ja <;> cases hm2 : mehrheitAller n nein <;> simp

end AustrianLawLean.WEG.FortsetzungBaufuehrungInsolvenz
