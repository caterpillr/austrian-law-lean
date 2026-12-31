import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Trennung nach Geschlecht bei Toiletten und Waschräumen (§ 22 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummer des Paragraphen: § 22 `LST40003608`.

Zitat (Wortlaut der Fassung):
* **§ 22 Abs 3**: „Sind in einer Arbeitsstätte regelmäßig mindestens fünf männliche und fünf weibliche Bedienstete gleichzeitig
  anwesend, so hat bei den Toiletten und Waschräumen eine Trennung nach dem Geschlecht zu erfolgen.“

Geltungsbeginn: Seit 1. Mai 2000 unverändert (das RIS führt keine Vorfassung). Vor dem 1. Mai 2000 gab es das
Landesbediensteten-Schutzgesetz (LSG); es ist nicht modelliert, daher `none`.

Lesarten (das Gesetz sagt dazu nichts):
* „regelmäßig“ ist eine Wertung und Eingabe (`regelmaessig : Wertung`): Wie oft eine Lage eintritt,
  entscheidet das Modell nicht.
* „Arbeitsstätte“ ist die Einheit, für die die Zahlen gelten (Annahme).
* § 22 steht unter der Überschrift ‚Sanitäre Vorkehrungen in Amtsgebäuden‘, Abs 3 nennt die Arbeitsstätte (§ 2 Abs 1 Z 5 erfasst
  auch Orte im Freien). Gerechnet wird für eine Arbeitsstätte in einem Amtsgebäude (Lesart; `amtsgebaeude`), sonst `offen`.
* § 64 kann die Anwendung anderer Paragraphen einschränken, § 22 nennt er nicht.
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).

Umkehrschluss: Der Satz sagt: Bei mindestens fünf und fünf gleichzeitig Anwesenden ist getrennt. Er sagt nicht, dass bei
weniger keine Trennung nötig ist; andere Pflichten (etwa die Ausstattung nach § 22 Abs 1 und 5) können sie verlangen. Darum
gibt die Funktion bei fehlender Erfüllung `offen`, nie `nein`.

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach „Bedienstetenschutz“ (VwGH, VfGH, LVwG) ergaben keine Treffer.

## Geltungsbeginn

Für ein Datum vor dem 1. Mai 2000 gibt `geschlechtertrennung` `none` zurück.

## Befunde

* **Beide Schwellen gelten getrennt:** Vier Männer und acht Frauen lösen die Pflicht nicht aus; die Schwelle gilt für jedes
  Geschlecht (`5 ≤ maenner` und `5 ≤ frauen`).
* **Eine einmalige Anwesenheit genügt im Modell nicht:** Neben den beiden Zahlen muss die Wertung „regelmäßig“ `ja` sein.

## Nicht modelliert

* Einzelheiten aus der Durchführungsverordnung, die die Arbeitsstättenverordnung (§ 17 der Verordnung LGBl. Nr. 35/2004 (Land, Gesetzesnummer 20000225; für Gemeinden über LGBl. Nr. 36/2006, 20000227)) für anwendbar erklärt.
* § 22 Abs 1 (ausreichende Anzahl Toiletten und Waschgelegenheiten), Abs 2 (Waschräume und Umkleideräume), Abs 4 bis 6
  (Schränke, Bemessung, Trinkwasser): Die Anzahl und die Bemessung sind keine rechenbaren Grenzen im Gesetz.
-/

-- Modultabelle: § 22 Abs 3 Stmk BSG (Trennung nach Geschlecht ab fünf und fünf gleichzeitig Anwesenden) | `geschlechtertrennung`

namespace AustrianLawLean.StmkBSG.Sanitaer

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 66 Abs 1): der 1. Mai 2000. -/
def geltungsbeginn : Datum := ⟨2000, 5, 1⟩

/-- § 22 Abs 3: Muss bei den Toiletten und Waschräumen nach dem Geschlecht getrennt werden? `ja`, wenn „regelmäßig“ zutrifft und
mindestens fünf männliche und mindestens fünf weibliche Bedienstete gleichzeitig anwesend sind. Sonst `offen`: der Satz ist
nur hinreichend. `none` vor dem 1. Mai 2000.

@key 20000224/p22/abs3
@nicht-modelliert 20000224/p22/abs1: Ausreichende Zahl und Ausstattung ohne Zahlengrenze.
@nicht-modelliert 20000224/p22/abs2: Erforderlichkeit von Wasch- und Umkleideräumen ohne Maßstab.
@nicht-modelliert 20000224/p22/abs4: Versperrbare Einrichtungen, „ausreichend groß“.
@nicht-modelliert 20000224/p22/abs5: Bemessung und Ausstattung ohne Zahlen.
@nicht-modelliert 20000224/p22/abs6: Trinkwasser, Leistungspflicht ohne Zahl.
-/
def geschlechtertrennung (stichtag : Datum) (amtsgebaeude : Bool) (maenner frauen : Nat) (regelmaessig : Wertung.Wertung) : Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else match regelmaessig with
    | .ja => if amtsgebaeude && decide (5 ≤ maenner) && decide (5 ≤ frauen) then some .ja else some .offen
    | _ => some .offen

example : geschlechtertrennung ⟨2026, 12, 31⟩ true 5 5 .ja = some .ja ∧ geschlechtertrennung ⟨2026, 12, 31⟩ true 5 4 .ja = some .offen := by
  decide

example : geschlechtertrennung ⟨2026, 12, 31⟩ true 12 9 .offen = some .offen ∧ geschlechtertrennung ⟨2026, 12, 31⟩ true 9 12 .nein = some .offen := by
  decide

example : geschlechtertrennung ⟨2026, 12, 31⟩ false 6 6 .ja = some .offen := by
  decide

example : geschlechtertrennung ⟨1999, 12, 31⟩ true 6 6 .ja = none := by
  decide

end AustrianLawLean.StmkBSG.Sanitaer
