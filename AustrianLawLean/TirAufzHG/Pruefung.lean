import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Aufzugs- und Hebeanlagengesetz 2012: Betriebskontrolle nach der Hebeanlagen-Betriebsverordnung 2009 (Verweis)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000528, „Aufzugs- und Hebeanlagengesetz 2012, Tiroler“, StF LGBl. Nr. 153/2012). Die Dokumentnummer (NOR) ist noch nicht ermittelt (CC BY 4.0).

Zitat (wörtlich, gekürzt):
* **Verweis** (Tiroler Aufzugs- und Hebeanlagengesetz 2012, Z. 238, Betriebskontrolle): „Für den Umfang der Betriebskontrolle gilt § 6 Abs. 1 bis 6 der Hebeanlagen-Betriebsverordnung 2009, BGBl. II Nr. 210/2009, zuletzt geändert durch die Verordnung BGBl. II Nr. 350/2016.“
* **Prüfungsintervalle** (Z. 239, Abs 3): „Für die Prüfungsintervalle der Betriebskontrollen gilt § 7 der Hebeanlagen-Betriebsverordnung 2009.“ (Der Wortlaut von § 7 der Verordnung ist nicht gelesen.)

## Annahmen und Lesarten

1. **Frist als Eingabe.** Der Zeitabstand steht nicht im Gesetz. Das Modell nimmt die Frist in Monaten als Eingabe (Bundesverordnungsfrist) und
   gibt ohne sie kein Ergebnis. Ein Ergebnis `some true` oder `some false` entsteht nur mit dieser Eingabe.
2. **Keine Toleranz gelesen.** Ob eine Überschreitung der Frist möglich ist, steht im Gesetz nicht; die Verordnung ist nicht gelesen.
   Das Modell rechnet deshalb ohne Toleranz.

## Geltungsbeginn

Die Fassung vom 23. Dezember 2026 ist die geltende (StF LGBl. Nr. 153/2012). Das Gesetz tritt mit dem Ablauf des Tages der
Kundmachung in Kraft (§ 1 Abs 1) und ersetzt das Tiroler Aufzugsgesetz 1998 (§ 1 Abs 2). Der Kundmachungstag ist nicht gelesen
(offen). Aufzugsprüfer und Aufzugswärter nach altem Recht gelten als Hebeanlagenprüfer und Hebeanlagenwärter (Übergangsbestimmungen,
Z. 460 f des RIS-Textes).

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen dieses
Gesetzes gelesen. Eine Aussage „keine Rechtsprechung“ ist damit nicht getroffen.

## Befunde

Das Gesetz legt keinen Zahlenabstand fest, sondern verweist für Umfang und Intervalle der Betriebskontrolle auf eine Bundesverordnung (§ 6 bzw. § 7 HBV 2009). Die Verordnung ist nicht gelesen; das Modell nimmt die Frist als Eingabe.

## Nicht modelliert

* § 10 (Betrieb und Sperre, Kommunikation mit eingeschlossenen Personen) und die Verwaltungsübertretungen mit Fristbezug: nicht gerechnet.
* Verordnung nach § 17 (Landesverordnung über technische Erfordernisse, Z. 163, 366, 376): nicht gelesen.
* Übergangsbestimmungen (Z. 99, Z. 458) und Inkrafttreten (Z. 101, Z. 465 ff.): nicht geprüft.
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Tiroler Aufzugs- und Hebeanlagengesetz 2012 (Verweis auf die Hebeanlagen-Betriebsverordnung 2009) | `rechtzeitigNachVerordnung`, `ohne_eingabe_kein_ja`

namespace AustrianLawLean.TirAufzHG.Pruefung

/-- Rechtzeitigkeit nach einer Verordnungsfrist in Monaten. `none` (keine Verordnungsfrist als Eingabe): nicht geregelt,
    also weder rechtzeitig noch verspätet. -/
def rechtzeitigNachVerordnung (verordnungsMonate : Option Nat) (faelligkeit tag : Grundlagen.Datum) : Option Bool :=
  match verordnungsMonate with
  | none => none
  | some n => some (tag.le (faelligkeit.plusMonate n))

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

end AustrianLawLean.TirAufzHG.Pruefung
