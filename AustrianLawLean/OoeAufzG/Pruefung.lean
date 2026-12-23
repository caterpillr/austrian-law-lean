import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Aufzugsgesetz 1998: Zeitabstände der regelmäßigen Überprüfung (§ 8 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oberösterreichisches Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 10000612, „Oö. Aufzugsgesetz 1998“, StF LGBl. Nr. 69/1998). Die Dokumentnummer (NOR) ist noch nicht ermittelt (CC BY 4.0).

Zitat (wörtlich, gekürzt):
* **§ 8 Abs 1** (Oö. Aufzugsgesetz 1998, Satz 3 und 4): „Die Zeitabstände zwischen den einzelnen Überprüfungen und deren Umfang kann die Landesregierung unter Berücksichtigung der technischen Anforderungen gemäß § 3 durch Verordnung näher regeln. Die Behörde kann im Einzelfall Überprüfungen in kürzeren Zeiträumen anordnen, wenn dies aus Sicherheitsgründen erforderlich ist.“

## Annahmen und Lesarten

1. **Frist als Eingabe.** Der Zeitabstand steht nicht im Gesetz. Das Modell nimmt die Frist in Monaten als Eingabe (Verordnungsfrist) und
   gibt ohne sie kein Ergebnis. Ein Ergebnis `some true` oder `some false` entsteht nur mit dieser Eingabe.
2. **Keine Toleranz gelesen.** Ob eine Überschreitung der Frist möglich ist, steht im Gesetz nicht; die Verordnung ist nicht gelesen.
   Das Modell rechnet deshalb ohne Toleranz.

## Geltungsbeginn

Die Fassung vom 23. Dezember 2026 ist die geltende (StF LGBl. Nr. 69/1998). Das Gesetz tritt mit 1. Jänner 1999 in Kraft
(Schlussbestimmung, Z. 277 des RIS-Textes). Aufzüge, deren Einbau vor dem Inkrafttreten bewilligt oder angezeigt wurde, müssen
den rechtskräftigen Bewilligungen oder der Anzeige entsprechen; nachträgliche Vorschreibungen sind nur zulässig, wenn sie zur
Abwehr von Gefahren nötig sind (Z. 257). Ob die Zeitabstände der Verordnung für solche Altanlagen gelten, ist nicht gelesen (offen).

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen dieses
Gesetzes gelesen. Eine Aussage „keine Rechtsprechung“ ist damit nicht getroffen.

## Befunde

Das Gesetz selbst nennt keinen Zeitabstand. Ob und welche Verordnung der Landesregierung besteht, ist nicht gelesen (nicht im RIS-Abruf enthalten).

## Nicht modelliert

* § 8 Abs 2 bis 4 (Anzeige des Aufzugsprüfers, Befund, Mängelfrist), § 9 (außerordentliche Überprüfung), § 5 Abs 1 (Erledigung einer Anzeige binnen längstens acht Wochen ab Einlangen; nicht als Fristrechnung modelliert, das Fristende nach § 33 AVG wäre ein eigener Parameter).
* § 8 Abs 1 Satz 4 (die Behörde kann im Einzelfall kürzere Zeiträume anordnen): keine Eingabe des Modells; offen.
* Übergangsbestimmungen (Z. 70 und Z. 256 des RIS-Textes) und Inkrafttreten (Z. 277 ff.): nicht geprüft.
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 1 Oö. Aufzugsgesetz 1998 (Verordnungsvorbehalt) | `rechtzeitigNachVerordnung`, `ohne_eingabe_kein_ja`

namespace AustrianLawLean.OoeAufzG.Pruefung

/-- Rechtzeitigkeit nach einer Verordnungsfrist in Monaten. `none` (keine Verordnungsfrist als Eingabe): nicht geregelt,
    also weder rechtzeitig noch verspätet. -/
def rechtzeitigNachVerordnung (verordnungsMonate : Option Nat) (faelligkeit tag : Grundlagen.Datum) : Option Bool :=
  match verordnungsMonate with
  | none => none
  | some n => some (tag.le (faelligkeit.plusMonate n))

/-- Inkrafttreten des Gesetzes (Oö. Aufzugsgesetz 1998 (Inkrafttreten 1. Jänner 1999), Schlussbestimmung im Geltungsbeginn). Für Fälligkeiten davor gibt das Gesetz kein Urteil. -/
def inkrafttreten : Grundlagen.Datum := ⟨1999, 1, 1⟩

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
example : rechtzeitigAbInkraft (some 12) ⟨1998, 12, 31⟩ ⟨1999, 12, 31⟩ = none := by decide

/-- Ab dem Inkrafttreten gilt die Eingabe (am gleichen Tag des Folgejahres noch rechtzeitig). -/
example : rechtzeitigAbInkraft (some 12) inkrafttreten ⟨2000, 1, 1⟩ = some true := by decide

end AustrianLawLean.OoeAufzG.Pruefung
