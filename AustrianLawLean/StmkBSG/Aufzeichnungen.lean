import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Aufzeichnungen über Dienstunfälle (§ 14) und Unterlagen der Gesundheitsüberwachung (§ 46 Abs 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummern: § 14 `LST40003600`, § 46 `LST40003632`.

Zitate (Wortlaut der Fassung):
* **§ 14 Z 2**: „über alle Dienstunfälle, die einen Arbeitsausfall von mehr als drei Kalendertagen zur Folge haben und“
* **§ 14 Z 1 und 3**: „über alle tödlichen Dienstunfälle,“ und „über alle Ereignisse, die beinahe zu einem tödlichen oder schweren
  Dienstunfall geführt hätten und gemeldet wurden.“
* **§ 14 Schlussteil** (‚Schlussteil zu allen Punkten davor‘ in der Aufbereitung des RIS): „Diese Aufzeichnungen sind mindestens fünf Jahre aufzubewahren.“
* **§ 46 Abs 6**: „Die Unterlagen gemäß Abs. 4 und 5 sind nach dem Ausscheiden des Bediensteten aus dem Dienstverhältnis mindestens
  40 Jahre aufzubewahren.“

## Geltungsbeginn

Geltungsbeginn: Beide Bestimmungen stehen seit 1. Mai 2000 unverändert im Gesetz; das RIS führt für § 14 und § 46 keine
Vorfassung. Vor dem 1. Mai 2000 gab es das Landesbediensteten-Schutzgesetz (LSG); es ist
nicht modelliert, daher `none`.

Lesarten (das Gesetz sagt dazu nichts):
* Die Frist von fünf Jahren beginnt mit dem Tag der Aufzeichnung; die Frist von 40 Jahren mit dem Ausscheiden (§ 46 Abs 6 sagt
  das selbst). Die Zählweise (Jahrestag, vollendet mit dem Tag, der die Zahl der Jahre trägt) ist Annahme im Kopf.
* § 14 nennt die Aufzeichnungen in drei Ziffern; der Text sagt nicht, dass die Liste abschließend ist. Darum gibt
  `aufzeichnungsPflicht` bei fehlenden Tatsachen `offen` und nie `nein`.
* Die Frist zur Aufbewahrung ist eine Mindestdauer ohne Handlung am Ende; sie wird nicht auf den nächsten Werktag verschoben (Lesart).
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).
* Die Unterlagen des § 46 Abs 6 entstehen nur, wenn eine Untersuchungspflicht nach § 46 Abs 4 und 5 bestand; diese Tatsache
  ist Eingabe.

## Befunde

* **Mehr als drei Kalendertage heißt ab vier Tagen (`3 < ausfallTage`).** Die Grenze ist scharf: drei Tage genügen nach Z 2
  nicht, vier Tage schon.
* **Der Schlussteil gilt für alle drei Ziffern:** Die Fünfjahresfrist betrifft auch Ereignisse nach Z 3 und die tödlichen
  Unfälle nach Z 1 (Schlussteil „zu allen Punkten davor“).
* **Frist ab Ausscheiden, nicht ab Untersuchung:** Die 40 Jahre des § 46 Abs 6 laufen ab dem Ausscheiden aus dem Dienstverhältnis.

## Nicht modelliert

* § 14 Z 3 nach der Schwelle „schwer“: das Gesetz nennt dazu keinen Maßstab; die Einordnung ist Eingabe (`beinaheSchwer`).
* § 46 Abs 1 bis 5 und 7 (Zugang der Ärzte, Dienstzeit, Inhalt der Aufzeichnungen, Einsichtsrecht).
* § 46a und § 50a (Präventivfachkräfte, Arbeitspsychologen).
-/

-- Modultabelle: § 14 und § 46 Abs 6 Stmk BSG (Aufzeichnung von Dienstunfällen, 5 und 40 Jahre) | `aufzeichnungsPflicht`, `aufzeichnungenBis`, `unterlagenBis`

namespace AustrianLawLean.StmkBSG.Aufzeichnungen

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 66 Abs 1): der 1. Mai 2000. -/
def geltungsbeginn : Datum := ⟨2000, 5, 1⟩

/-- § 14 Z 1 bis 3: Muss der Dienstgeber über ein Ereignis Aufzeichnungen führen? `ja` bei einem Dienstunfall, der tödlich war oder
mehr als drei Kalendertage Arbeitsausfall zur Folge hatte. Ein Ereignis, das beinahe zu einem Unfall geführt hätte, zählt, wenn es
gemeldet wurde und der drohende Unfall ‚tödlich oder schwer‘ gewesen wäre (`beinaheSchwer = ja`). Sonst `offen`: die Liste ist nicht
ausdrücklich abschließend. `none` für ein Ereignis vor dem 1. Mai 2000.

@key 20000224/p14 -/
def aufzeichnungsPflicht (ereignisTag : Datum) (dienstunfall toedlich : Bool) (ausfallTage : Nat) (beinaheEreignis gemeldet : Bool)
    (beinaheSchwer : Wertung.Wertung) : Option Wertung.Wertung :=
  if Datum.lt ereignisTag geltungsbeginn then none
  else if dienstunfall && (toedlich || decide (3 < ausfallTage)) then some .ja
  else match beinaheEreignis, gemeldet, beinaheSchwer with
    | true, true, .ja => some .ja
    | _, _, _ => some .offen

example : aufzeichnungsPflicht ⟨2027, 3, 1⟩ true true 0 false false .offen = some .ja
    ∧ aufzeichnungsPflicht ⟨2027, 3, 1⟩ true false 4 false false .offen = some .ja
    ∧ aufzeichnungsPflicht ⟨2027, 3, 1⟩ true false 3 false false .offen = some .offen
    ∧ aufzeichnungsPflicht ⟨2027, 3, 1⟩ false false 4 false false .offen = some .offen := by
  decide

example : aufzeichnungsPflicht ⟨2027, 3, 1⟩ false false 0 true true .ja = some .ja
    ∧ aufzeichnungsPflicht ⟨2027, 3, 1⟩ false false 0 true false .ja = some .offen
    ∧ aufzeichnungsPflicht ⟨2027, 3, 1⟩ false false 0 true true .nein = some .offen
    ∧ aufzeichnungsPflicht ⟨2000, 4, 30⟩ true true 0 false false .offen = none := by
  decide

/-- § 14 Schlussteil: „mindestens fünf Jahre“ ab der Aufzeichnung. Der Tag, an dem die Frist vollendet ist, ist der Jahrestag
nach fünf Jahren (Zählweise Annahme im Kopf); bis dahin ist die Aufzeichnung aufzubewahren. `none` vor dem 1. Mai 2000.

@key 20000224/p14 -/
def aufzeichnungenBis (aufgezeichnetAm : Datum) : Option Datum :=
  if Datum.lt aufgezeichnetAm geltungsbeginn then none
  else some (Datum.plusJahre aufgezeichnetAm 5)

example : aufzeichnungenBis ⟨2027, 3, 1⟩ = some ⟨2032, 3, 1⟩ ∧ aufzeichnungenBis ⟨1999, 12, 31⟩ = none := by
  decide +kernel

/-- § 46 Abs 6: Die Unterlagen nach Abs 4 und 5 sind „mindestens 40 Jahre“ nach dem Ausscheiden aufzubewahren. Gibt die Funktion
den Jahrestag nach 40 Jahren zurück, ist das der letzte Tag der Aufbewahrung in der Lesart der Zählweise im Kopf. `none`, wenn
keine Untersuchungspflicht bestand (keine Unterlagen nach Abs 4), und bei einem Ausscheiden vor dem 1. Mai 2000.

@key 20000224/p46/abs6
@nicht-modelliert 20000224/p46/abs2: Die Untersuchungszeit gilt als Dienstzeit; keine eigene Rechnung.
@nicht-modelliert 20000224/p46/abs1: Zugang der Ärzte.
@nicht-modelliert 20000224/p46/abs3: Inhalt der Sicherheits- und Gesundheitsschutzdokumente.
@nicht-modelliert 20000224/p46/abs4: Inhalt der Aufzeichnungen (Katalog der Angaben).
@nicht-modelliert 20000224/p46/abs5: Beilagen zu den Aufzeichnungen.
@nicht-modelliert 20000224/p46/abs7: Zugang der Bediensteten.
-/
def unterlagenBis (untersuchungspflicht : Bool) (ausgeschiedenAm : Datum) : Option Datum :=
  if !untersuchungspflicht then none
  else if Datum.lt ausgeschiedenAm geltungsbeginn then none
  else some (Datum.plusJahre ausgeschiedenAm 40)

example : unterlagenBis true ⟨2027, 3, 1⟩ = some ⟨2067, 3, 1⟩ ∧ unterlagenBis false ⟨2027, 3, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.StmkBSG.Aufzeichnungen
