import AustrianLawLean.Grundlagen.Stufenbau

/-!
# Fragen: Stufenbau der Rechtsordnung

Beispielfragen an das Modul von AP 101. Die Antworten gelten im Modell (siehe Dateikopf des Moduls); ob eine Norm
verfassungs- oder unionsrechtswidrig ist, ist dabei ein Parameter. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Stufenbau

/-! ## Welche Norm geht vor? -/

open Grundlagen.Stufenbau in
/-- **Frage:** Darf eine Verordnung einer Verwaltungsbehörde ein Bundesgesetz ändern?
    **Antwort:** Nein, grundsätzlich nicht: Eine Verordnung steht im Stufenbau unter dem Gesetz, auf Grund dessen sie
    ergeht (Art 18 Abs 2 B-VG), und nach der Rechtsprechung können Normen höherer Stufe solche niedrigerer Rechtsform
    aufheben, nicht aber von diesen aufgehoben werden (OGH RS0008916). Die Ausnahme ist die vorläufige
    gesetzändernde Verordnung des Bundespräsidenten auf Vorschlag der Bundesregierung nach Art 18 Abs 3 B-VG (nur bei
    Verhinderung des Nationalrates, unter weiteren Bedingungen); sie darf keine bundesverfassungsgesetzlichen
    Bestimmungen ändern und nach Abs 5 auch sonst nicht, was finanzielle Belastungen, Art 10 Abs 1 Z 11, Koalitionsrecht
    oder Mieterschutz betrifft (im Modell der Parameter `notVO`). -/
theorem frage_verordnung_aendert_gesetz :
    darfAendern .verordnungBund .bundesgesetz false = false ∧
    darfAendern .verordnungBund .bundesgesetz true = true ∧
    darfAendern .verordnungBund .bundesverfassung true = false := by
  decide

open Grundlagen.Stufenbau in
/-- **Frage:** Geht ein Wiener Landesgesetz einem Bundesgesetz vor, wenn beide dasselbe regeln?
    **Antwort:** Grundsätzlich nein, und das Bundesgesetz geht dem Landesgesetz grundsätzlich auch nicht vor: Beide stehen im
    Stufenbau nebeneinander, denn die Kompetenzverteilung weist eine Angelegenheit dem Bund oder den Ländern zu (Art 10 bis 15
    B-VG). Im Modell gibt es zwischen den beiden Stufen keine Rangbeziehung und keine Derogation. Wer zuständig war,
    entscheidet über die Verfassungsmäßigkeit (Art 140 Abs 3 B-VG), nicht über einen Vorrang. **Ausnahmen (außerhalb dieses Grundmodells):**
    Bei der Grundsatzgesetzgebung (Art 12, Art 15 Abs 6 B-VG) ist das Grundsatzgesetz der Maßstab des Ausführungsgesetzes
    (`Grundlagen.Stufenbau.massstab`), und ein Ausführungsgesetz des Bundes nach Säumnis eines Landes tritt außer Kraft, sobald das Land
    sein Ausführungsgesetz erlassen hat (`Grundlagen.Stufenbau.devolutionsgesetzGilt`); ähnlich Art 16 Abs 4 B-VG. Nicht modelliert:
    Art 11 Abs 2 und 5 B-VG. -/
theorem frage_landesgesetz_gegen_bundesgesetz :
    hoeherB .landesgesetz .bundesgesetz = false ∧ hoeherB .bundesgesetz .landesgesetz = false ∧
    derogationsbefugt .landesgesetz .bundesgesetz = false ∧ derogationsbefugt .bundesgesetz .landesgesetz = false := by
  decide

/-! ## Gilt ein verfassungswidriges Gesetz? -/

open Grundlagen.Stufenbau in
/-- **Frage:** Ein Bundesgesetz verstößt gegen die Verfassung, der Verfassungsgerichtshof hat es aber noch nicht aufgehoben.
    Gilt es noch und ist es anzuwenden?
    **Antwort:** Ja. Rangwidrigkeit allein beendet die Anwendbarkeit nicht; nach Art 140 Abs 7 B-VG bleibt das Gesetz auf die
    vor der Aufhebung verwirklichten Tatbestände anzuwenden, außer auf den Anlassfall (im Modell: Aufhebung am 1. 7. 2027, ein
    Tatbestand am 30. 6. 2027 wird noch nach dem Gesetz beurteilt, ab 1. 7. 2027 nicht mehr, der Anlassfall nie). Die ordentlichen
    Gerichte dürfen es nicht selbst verwerfen, sondern stellen einen Antrag an den Verfassungsgerichtshof (Art 89 Abs 2
    B-VG; Art 140 Abs 1 Z 1 lit a). Der VfGH kann im aufhebenden Erkenntnis anderes aussprechen (Art 140 Abs 7 Satz 2, im Modell
    nicht berücksichtigt); das Aufhebungsdatum des Modells ist der erste Tag ohne Geltung. -/
theorem frage_verfassungswidriges_gesetz :
    anwendbar verfassungswidrigesGesetz ⟨2026, 12, 6⟩ = true ∧ anwendbar aufgehobenesGesetz ⟨2027, 6, 30⟩ = true ∧
    anwendbar aufgehobenesGesetz ⟨2027, 7, 1⟩ = false ∧ anwendbar anlassfallGesetz ⟨2027, 6, 30⟩ = false := by
  decide

open Grundlagen.Stufenbau in
/-- **Frage:** Ein Bundesgesetz widerspricht offenkundig unmittelbar anwendbarem Unionsrecht. Muss es ein Gericht oder eine
    Behörde bis zu einer Aufhebung anwenden?
    **Antwort:** Nein, anders als beim verfassungswidrigen Gesetz: Dem Unionsrecht kommt der Anwendungsvorrang zu, die
    entgegenstehende nationale Norm bleibt unangewendet (EuGH Simmenthal, Rs 106/77; VfGH E 4329/2019). Die Norm gilt dabei
    weiter, sie wird nur nicht angewendet; ob der Vorrang auch gegenüber Verfassungsrecht gilt, hat der VfGH in den
    gefundenen Rechtssätzen nicht ausgesprochen. -/
theorem frage_unionsrecht_gegen_gesetz :
    anwendbarOhneUnionsrecht unionsrechtswidrigesGesetz ⟨2026, 12, 6⟩ = true ∧
    anwendbar unionsrechtswidrigesGesetz ⟨2026, 12, 6⟩ = false := by
  decide

end AustrianLawLean.Fragen.Stufenbau
