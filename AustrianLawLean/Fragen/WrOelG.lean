import AustrianLawLean.WrOelG.Lagerung

/-!
# Fragen: Heizöl-Lagerung im Freien in Wien

Beispielfragen an das Modul `WrOelG.Lagerung` (Wiener Ölfeuerungsgesetz 2006, § 10 und § 24 Abs 3 und 4). Die Antworten gelten in der Fassung vom 2. Jänner 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrOelG

open AustrianLawLean.WrOelG.Lagerung

/-- **Frage:** Ein Betrieb im Industriegebiet in Wien lagert 150 000 Liter Heizöl oberirdisch im Freien. Der Behälter steht 5 m von einer öffnungslosen, brandabschnittsbildenden Wand und 25 m von der Nachbargrenze. Ist das zulässig?
    **Antwort:** Ja, wenn die Schutzzone und die übrigen Abstände passen (§ 10 Abs 1 lit b Z 1, Abs 2). Bei 4 m zur Wand ist es nein. -/
theorem frage_aussen_abstand :
    aussenErgebnis ⟨150000, true, some 5, none, none, none, 25, true⟩ = .zulaessig ∧
    aussenErgebnis ⟨150000, true, some 4, none, none, none, 25, true⟩ = .unzulaessig := by
  decide

/-- **Frage:** Ich möchte in Wien 100 Liter Heizöl in einem oberirdischen Behälter im Garten eines Wohnhauses lagern. Ist das erlaubt?
    **Antwort:** Nein. Außerhalb von Gebäuden darf Öl in oberirdischen Lagerbehältern nur im Industriegebiet, auf Lagerplätzen und Ländeflächen gelagert werden (§ 10 Abs 1). Die Menge ändert daran nichts. -/
theorem frage_garten :
    aussenErgebnis ⟨100, false, none, none, none, none, 20, true⟩ = .unzulaessig := by
  decide

/-- **Frage:** Ich habe in Wien ein Haus aus dem Jahr 1985 mit einem oberirdischen Öllager, das seit damals rechtmäßig besteht. Muss ich es nach dem neuen Gesetz umbauen?
    **Antwort:** Offen. Nach § 24 Abs 3 werden rechtmäßig bestehende Anlagen von den Bestimmungen nicht berührt; § 10 gilt für sie nicht. Es bleiben aber die Pflichten der §§ 5 Abs 2 bis 5, 6 bis 8, 16, 20 Abs 4 und 5 sowie 21. Ob eine Nachrüstung nach § 24 Abs 5 nötig ist, hängt davon ab, ob einwandige unterirdische Behälter oder nicht einsehbare Leitungen vorhanden sind; das Modell prüft das nicht. Wird die Lagermenge vergrößert, gelten die Bestimmungen wieder (§ 24 Abs 4). -/
theorem frage_altanlage :
    aussenMitUebergang true false ⟨150000, true, some 5, none, none, none, 25, true⟩ = .altanlageNichtAnwendbar ∧
    aussenMitUebergang true true ⟨150000, true, some 5, none, none, none, 25, true⟩ = .zulaessig := by
  decide

end AustrianLawLean.Fragen.WrOelG
