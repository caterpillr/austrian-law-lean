import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Einwand gegen die Bestellung von Sicherheitsvertrauenspersonen (§ 9 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummer des Paragraphen: § 9 `LST40003594`.

Zitat (Wortlaut der Fassung):
* **§ 9 Abs 1 Satz 3**: „Wenn mindestens die Hälfte der Bediensteten binnen vier Wochen gegen die beabsichtigte Bestellung Einwände
  erhebt, muss eine andere Person bestellt werden.“

Geltungsbeginn: Abs 1 Satz 3 steht seit 1. Mai 2000 unverändert im Gesetz (Fassung LGBl. Nr. 24/2000, `LST40003593`,
Wortlaut Satz 3 wie oben). Die Novelle LGBl. Nr. 5/2010 (Fassung ab 30. Jänner 2010, `LST40003594`) ändert nach § 67 Abs 2
den Abs 3, nicht Abs 1. Vor dem 1. Mai 2000 galt das Landesbediensteten-Schutzgesetz (LSG); es ist nicht modelliert,
daher gibt die Funktion dafür `none`.

Lesarten (das Gesetz sagt dazu nichts):
* Die Zahl der Bediensteten ist die Zahl der Bediensteten der Dienststelle, für die die Person bestellt werden soll (Annahme).
* Die vier Wochen laufen ab der Information nach Satz 2 (Lesart; der Text nennt keinen Anfang).

Umkehrschluss: Der Satz sagt: Wer die Hälfte erreicht, muss eine andere Person bestellen. Er sagt nicht, dass die
Bestellung bei weniger Einwänden bestehen bleibt; darum gibt die Funktion dort `offen` (nicht `nein`).

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach „Bedienstetenschutz“ (VwGH, VfGH, LVwG) und „Steiermärkisches
Bedienstetenschutzgesetz“ (Justiz) ergaben keine Treffer. Die Rechtsprechung zu dieser Bestimmung ist nicht gefunden.

## Geltungsbeginn

Die Funktion `andereBestellen` gibt für ein Datum vor dem 1. Mai 2000 `none` zurück. Für spätere Daten prüft sie nur den
Wortlaut von Abs 1 Satz 3; die Fassung seit 2010 ändert an diesem Satz nichts.

## Befunde

* **„Mindestens die Hälfte“ ist in ganzen Zahlen exakt.** Bei fünf Bediensteten genügen drei Einwände, bei sechs drei
  (`2 * einwaende ≥ bedienstete`); bei vier genügen zwei (`halbeErreicht`).
* **Kein Umkehrschluss:** Unter der Hälfte ist das Ergebnis `offen`, auch wenn die Bestellung nach dem Satz nicht
  zwingend gewechselt werden muss.

## Nicht modelliert

* § 9 Abs 1 Satz 1 und 2 (Information aller Bediensteten als Voraussetzung der Frist).
* § 9 Abs 2 (Zustimmung der Dienststellenpersonalvertretung; Vorrang eines Mitglieds der Personalvertretung).
* § 9 Abs 3 (Abberufung aus wichtigem Grund; der Schlussteil verlangt die Abberufung bei der Hälfte der Bediensteten,
  der Wortlaut ist im RIS gelesen, aber nicht modelliert).
* § 9 Abs 4 (Rechte der einzelnen Bediensteten, wenn keine Sicherheitsvertrauensperson bestellt wird).
-/

-- Modultabelle: § 9 Abs 1 Satz 3 Stmk BSG (Einwand der Hälfte der Bediensteten) | `andereBestellen`

namespace AustrianLawLean.StmkBSG.Einwand

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 66 Abs 1): der 1. Mai 2000. -/
def geltungsbeginn : Datum := ⟨2000, 5, 1⟩

/-- § 9 Abs 1 Satz 3: „mindestens die Hälfte der Bediensteten“, also `bedienstete ≤ 2 * einwaende`. -/
def halbeErreicht (bedienstete einwaende : Nat) : Bool := decide (bedienstete ≤ 2 * einwaende)

/-- § 9 Abs 1 Satz 3: Muss eine andere Person bestellt werden? `ja`, wenn mindestens die Hälfte der Bediensteten binnen vier
Wochen Einwände erhebt. Sonst `offen`: der Satz sagt nicht, dass die Bestellung ohne Einwände bestehen bleibt.
`none`, wenn das Datum vor dem 1. Mai 2000 liegt, wenn es keine Bediensteten gibt oder wenn mehr Einwände als Bedienstete
gezählt sind (unmögliche Eingabe).

@key 20000224/p9/abs1/satz3 -/
def andereBestellen (stichtag : Datum) (bedienstete einwaende : Nat) : Option Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if bedienstete = 0 then none
  else if bedienstete < einwaende then none
  else if halbeErreicht bedienstete einwaende then some .ja
  else some .offen

example : andereBestellen ⟨2026, 12, 31⟩ 10 5 = some .ja ∧ andereBestellen ⟨2026, 12, 31⟩ 10 4 = some .offen := by
  decide

example : andereBestellen ⟨2026, 12, 31⟩ 5 3 = some .ja ∧ andereBestellen ⟨2026, 12, 31⟩ 5 2 = some .offen := by
  decide

example : andereBestellen ⟨2026, 12, 31⟩ 6 3 = some .ja ∧ andereBestellen ⟨2026, 12, 31⟩ 0 0 = none := by
  decide

example : andereBestellen ⟨1999, 12, 31⟩ 10 10 = none ∧ andereBestellen ⟨2000, 5, 1⟩ 3 1 = some .offen ∧ andereBestellen ⟨2026, 12, 31⟩ 3 4 = none := by
  decide

end AustrianLawLean.StmkBSG.Einwand
