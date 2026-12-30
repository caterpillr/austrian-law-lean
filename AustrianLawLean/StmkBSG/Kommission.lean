import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Beschluss der Kommissionen (§ 57 Abs 3) und Erlöschen der Mitgliedschaft (§ 56 Abs 5 Z 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummern: § 56 `LST40036210`, § 57 `LST40003644`.

Zitate (Wortlaut der Fassung):
* **§ 57 Abs 3 Satz 2 und 3**: „Zum Beschluss der Kommission ist die Anwesenheit von mindestens der Hälfte der ständigen Mitglieder
  (Ersatzmitglieder) und die Mehrheit aller abgegebenen Stimmen erforderlich. Eine Stimmenthaltung ist unzulässig.“
* **§ 56 Abs 5 Z 3**: „das Mitglied unentschuldigt mehr als drei Sitzungen versäumt.“ Der Satz steht unter „Die Mitgliedschaft
  erlischt, wenn“.

Geltungsbeginn: § 57 steht seit 1. Mai 2000 unverändert im Gesetz (das RIS führt keine Vorfassung). § 56 Abs 5 Z 3 gilt
mit demselben Wortlaut in der Fassung 2000 (`LST40003642`), 2010 (`LST40003643`) und 2026 (`LST40036210`); die Novelle
LGBl. Nr. 53/2026 ändert § 56 Abs 1 und 7, nicht Abs 5. Vor dem 1. Mai 2000 gab es das Landesbediensteten-Schutzgesetz (LSG);
es ist nicht modelliert, daher `none`.

Lesarten (das Gesetz sagt dazu nichts):
* „Ersatzmitglieder“ in § 57 Abs 3 zählen als anwesende ständige Mitglieder, wenn sie deren Stelle einnehmen (§ 57 Abs 2),
  und die Zahl der ständigen Mitglieder ist die Zahl der Mitglieder nach § 52 bzw. § 54 Abs 2 ohne den Anlassfall (Annahme).
* „Mehrheit aller abgegebenen Stimmen“: mehr Ja-Stimmen als Nein-Stimmen (Annahme; bei Stimmengleichheit gibt es keine Mehrheit).
* „Unentschuldigt mehr als drei Sitzungen“: alle Sitzungen seit der Bestellung zählen (Annahme; der Text setzt keinen Zeitraum).

Umkehrschluss und notwendige Bedingungen: Das Wort „erforderlich“ nennt notwendige Bedingungen. Fehlt eine, ist der Beschluss
nicht gültig (`nein`). Erfüllt sind sie, ist die Sache nicht schon entschieden: die Geschäftsordnung (§ 57 Abs 5) und andere
Vorschriften können mehr verlangen (`offen`). „Eine Stimmenthaltung ist unzulässig“ verbietet sie, der Text sagt aber nicht,
was dann gilt; darum `offen`.

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach „Bedienstetenschutz“ (VwGH, VfGH, LVwG) ergaben keine Treffer.

## Geltungsbeginn

`beschlussGueltig` und `mitgliedschaftErlischt` geben für ein Datum vor dem 1. Mai 2000 `none` zurück.

## Befunde

* **Das Quorum ist „mindestens die Hälfte“, exakt in ganzen Zahlen:** `2 * anwesend ≥ staendige`. Bei fünf ständigen Mitgliedern
  sind drei nötig, bei sechs drei.
* **Die Mehrheit ist die Mehrheit der abgegebenen Stimmen, und die Stimmenthaltung ist kein Nein:** Bei zwei Ja gegen eine
  Nein-Stimme ist der Beschluss mehrheitlich; bei Gleichstand nicht.
* **Vier unentschuldigte Versäumnisse beenden die Mitgliedschaft, drei nicht:** Die Grenze ist scharf (`3 < versaeumt`).

## Nicht modelliert

* § 57 Abs 1 (Vorsitz, Einberufung), Abs 2 (Pflicht zur Teilnahme), Abs 4 (Sachverständige), Abs 5 (Geschäftsordnung).
* § 56 Abs 1 und 7 (Ersatzmitglieder, Bestellung von Fachmitgliedern nach dem B-BSG; Fassung 2026), Abs 2 (fünf Jahre),
  Abs 4 (Ruhen bei Disziplinarverfahren und Suspendierung), Abs 5 Z 1 und 2 und Abs 5a (Abberufung aus wichtigem Grund).
-/

-- Modultabelle: § 57 Abs 3 und § 56 Abs 5 Z 3 Stmk BSG (Beschlussfähigkeit, Mehrheit, Erlöschen nach mehr als drei Versäumnissen) | `beschlussGueltig`, `mitgliedschaftErlischt`

namespace AustrianLawLean.StmkBSG.Kommission

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 66 Abs 1): der 1. Mai 2000. -/
def geltungsbeginn : Datum := ⟨2000, 5, 1⟩

/-- § 57 Abs 3: Ist ein Beschluss der Kommission gültig? Die Eingaben sind die ständigen Mitglieder, die anwesenden stimmberechtigten
Mitglieder, die Ja- und Nein-Stimmen sowie die Stimmenthaltungen.

* `nein`, wenn die Hälfte der ständigen Mitglieder nicht anwesend ist (`2 * anwesend < staendige`) oder keine Mehrheit der
  abgegebenen Stimmen zustande kommt (`dafuer ≤ dagegen`); beide Bedingungen sind notwendig.
* `offen` in allen übrigen Fällen, auch bei einer Stimmenthaltung (das Verbot hat keine genannte Rechtsfolge).
* `none` bei unmöglichen Eingaben (keine ständigen Mitglieder, mehr Anwesende als Mitglieder, mehr Stimmen als Anwesende) und vor
  dem 1. Mai 2000.

@key 20000224/p57/abs3 -/
def beschlussGueltig (stichtag : Datum) (staendige anwesend dafuer dagegen enthaltungen : Nat) : Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if staendige = 0 then none
  else if staendige < anwesend then none
  else if anwesend < dafuer + dagegen + enthaltungen then none
  else if 2 * anwesend < staendige then some .nein
  else if dafuer ≤ dagegen then some .nein
  else some .offen

example : beschlussGueltig ⟨2026, 12, 31⟩ 5 3 2 1 0 = some .offen ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 2 2 0 0 = some .nein := by
  decide

example : beschlussGueltig ⟨2026, 12, 31⟩ 5 3 1 1 0 = some .nein ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 3 2 0 1 = some .offen := by
  decide

example : beschlussGueltig ⟨2026, 12, 31⟩ 5 3 2 0 1 = some .offen ∧ beschlussGueltig ⟨2026, 12, 31⟩ 5 3 3 0 0 = some .offen := by
  decide

example : beschlussGueltig ⟨1999, 12, 31⟩ 5 5 5 0 0 = none ∧ beschlussGueltig ⟨2026, 12, 31⟩ 0 0 0 0 0 = none := by
  decide

/-- § 56 Abs 5 Z 3: Erlischt die Mitgliedschaft wegen unentschuldigter Versäumnisse? `ja`, wenn das Mitglied unentschuldigt mehr als drei
Sitzungen versäumt hat. Sonst `offen`: die Z 1 und 2 und die Abberufung (Abs 5a) sind eigene Gründe, der Satz ist nur hinreichend.
`none` vor dem 1. Mai 2000.

@key 20000224/p56/abs5/z3 -/
def mitgliedschaftErlischt (stichtag : Datum) (unentschuldigt : Nat) : Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if 3 < unentschuldigt then some .ja
  else some .offen

example : mitgliedschaftErlischt ⟨2026, 12, 31⟩ 4 = some .ja ∧ mitgliedschaftErlischt ⟨2026, 12, 31⟩ 3 = some .offen := by
  decide

example : mitgliedschaftErlischt ⟨1999, 12, 31⟩ 9 = none := by
  decide

end AustrianLawLean.StmkBSG.Kommission
