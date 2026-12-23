import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Aufzugsordnung 2016: Prüffristen nach Verordnung (Verordnungsvorbehalt)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20001147, „NÖ Aufzugsordnung 2016“, StF LGBl. Nr. 9/2017). Die Dokumentnummer (NOR) ist noch nicht ermittelt (CC BY 4.0).

Zitat (wörtlich, gekürzt):
* **Verordnungsvorbehalt** (NÖ Aufzugsordnung 2016, Bestimmung zu den regelmäßigen Überprüfungen, Z. 175 des RIS-Textes): „Die Landesregierung hat durch Verordnung die Zeitabstände zwischen den einzelnen Überprüfungen und deren Inhalt festzulegen.“

## Annahmen und Lesarten

1. **Frist als Eingabe.** Der Zeitabstand steht nicht im Gesetz. Das Modell nimmt die Frist in Monaten als Eingabe (Verordnungsfrist) und
   gibt ohne sie kein Ergebnis. Ein Ergebnis `some true` oder `some false` entsteht nur mit dieser Eingabe.
2. **Keine Toleranz gelesen.** Ob eine Überschreitung der Frist möglich ist, steht im Gesetz nicht; die Verordnung ist nicht gelesen.
   Das Modell rechnet deshalb ohne Toleranz.

## Geltungsbeginn

Die Fassung vom 23. Dezember 2026 ist die geltende (StF LGBl. Nr. 9/2017). Das Gesetz tritt am 1. März 2017 in Kraft
(Schlussbestimmung, Z. 328 des RIS-Textes). Anhängige Verfahren führt man nach der bisherigen Rechtslage zu Ende (Z. 322).
Hebeanlagen, deren Einbau vor dem Inkrafttreten bewilligt war, müssen der Baubewilligung und den darin genannten Auflagen
entsprechen; Änderungen unterliegen den neuen Anforderungen (Z. 122). Ob für solche Altanlagen eigene Zeitabstände gelten, ist
nicht gelesen (offen).

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen dieses
Gesetzes gelesen. Eine Aussage „keine Rechtsprechung“ ist damit nicht getroffen.

## Befunde

Die Aufzugsordnung nennt selbst keinen Zeitabstand. Die Fristen hängen nach dem Wortlaut an einer Verordnung, die nicht gelesen ist. Das Modell nimmt sie als Eingabe.

## Nicht modelliert

* Die Fristen für die sicherheitstechnische Prüfung nach Baujahr (Z. 194, Verordnung nach Abs 2) und die Prüfbereiche, die ebenfalls an einer Verordnung hängen.
* Inspektionsstellen (Verzeichnis, Akkreditierung), Gebrechen und Maßnahmefristen der Gutachten (Z. 179, 196).
* Übergangsbestimmungen (Z. 73, Z. 321) und Schlussbestimmungen (Z. 75, Z. 327; Inkrafttreten Z. 328 ff.): nicht geprüft.
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: NÖ Aufzugsordnung 2016 (Verordnungsvorbehalt) | `rechtzeitigNachVerordnung`, `ohne_eingabe_kein_ja`

namespace AustrianLawLean.NOeAufzO.Pruefung

/-- Rechtzeitigkeit nach einer Verordnungsfrist in Monaten. `none` (keine Verordnungsfrist als Eingabe): nicht geregelt,
    also weder rechtzeitig noch verspätet. -/
def rechtzeitigNachVerordnung (verordnungsMonate : Option Nat) (faelligkeit tag : Grundlagen.Datum) : Option Bool :=
  match verordnungsMonate with
  | none => none
  | some n => some (tag.le (faelligkeit.plusMonate n))

/-- Inkrafttreten des Gesetzes (NÖ Aufzugsordnung 2016 (Inkrafttreten 1. März 2017), Schlussbestimmung im Geltungsbeginn). Für Fälligkeiten davor gibt das Gesetz kein Urteil. -/
def inkrafttreten : Grundlagen.Datum := ⟨2017, 3, 1⟩

/-- Wie `rechtzeitigNachVerordnung`, aber nur für Fälligkeiten ab dem Inkrafttreten; davor `none` (nicht geregelt). -/
def rechtzeitigAbInkraft (verordnungsMonate : Option Nat) (faelligkeit tag : Grundlagen.Datum) : Option Bool :=
  if faelligkeit.lt inkrafttreten then none else rechtzeitigNachVerordnung verordnungsMonate faelligkeit tag

/-! ## Beispiele und Sätze -/

/-- Ohne Verordnungsfrist ergibt sich kein Urteil („nicht geregelt“ ist nicht „rechtzeitig“). -/
example : rechtzeitigNachVerordnung none ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = none := by decide

/-- Mit einer Eingabe von 12 Monaten: am Stichtag rechtzeitig, am Tag danach nicht (ohne Toleranz). -/
example : rechtzeitigNachVerordnung (some 12) ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = some true := by decide
example : rechtzeitigNachVerordnung (some 12) ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ = some false := by decide

/-- Nicht-Leerheit: Ohne Eingabe gibt es nie „rechtzeitig“. -/
theorem ohne_eingabe_kein_ja (f t : Grundlagen.Datum) : rechtzeitigNachVerordnung none f t ≠ some true := by
  intro h
  cases h

/-- Vor dem Inkrafttreten kein Urteil, auch bei einer Eingabe. -/
example : rechtzeitigAbInkraft (some 12) ⟨2017, 2, 28⟩ ⟨2018, 2, 28⟩ = none := by decide

/-- Ab dem Inkrafttreten gilt die Eingabe (am gleichen Tag des Folgejahres noch rechtzeitig). -/
example : rechtzeitigAbInkraft (some 12) inkrafttreten ⟨2018, 3, 1⟩ = some true := by decide

end AustrianLawLean.NOeAufzO.Pruefung
