import AustrianLawLean.WrOelG.Lagerung

/-!
# Fragen: Heizöl-Lagerung in Wien

Beispielfragen an das Modul `WrOelG.Lagerung` (Wiener Ölfeuerungsgesetz 2006, §§ 9, 10 und 24 Abs 3 und 4). Die Antworten gelten in der Fassung vom 2. Jänner 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrOelG

open AustrianLawLean.WrOelG.Lagerung

/-- **Frage:** Ich wohne in Wien in einer Wohnung und möchte 40 Liter Heizöl in fünf Kanistern zu je 8 Liter im Vorraum lagern. Ist das erlaubt?
    **Antwort:** Ja, wenn der Kanister nicht im Bereich eines Fluchtweges oder auf einem offenen Balkon steht (§ 9 Abs 2 lit a Z 1: bis 60 Liter in Kanistern mit höchstens 20 Liter). Die Frage nach dem Fluchtweg ist eine Eingabe. -/
theorem frage_kanister_wohnung :
    wohneinheitErgebnis ⟨false, 40, 8, 0, false⟩ = .zulaessig ∧
    wohneinheitErgebnis ⟨true, 40, 8, 0, false⟩ = .unzulaessig := by
  decide

/-- **Frage:** Darf ich in einer Wiener Wohnung 250 Liter Heizöl in einem Behälter lagern, der in einer Auffangwanne steht?
    **Antwort:** Ja, bis 300 Liter, wenn der Behälter in einer Auffangwanne steht oder doppelwandig mit Leckanzeige ausgeführt ist (§ 9 Abs 2 lit a Z 2). Ohne Auffangwanne und Leckanzeige ist es nicht erlaubt. -/
theorem frage_behaelter_wohnung :
    wohneinheitErgebnis ⟨false, 0, 0, 250, true⟩ = .zulaessig ∧
    wohneinheitErgebnis ⟨false, 0, 0, 250, false⟩ = .unzulaessig := by
  decide

/-- **Frage:** Ein Betrieb im Industriegebiet in Wien lagert 150 000 Liter Heizöl oberirdisch im Freien. Wie weit muss der Behälter von einer öffnungslosen, brandabschnittsbildenden Wand stehen?
    **Antwort:** Mindestens 5 m (§ 10 Abs 1 lit b Z 1), bei 4 m nein. Zu Nachbargrenzen sind es 25 m (§ 10 Abs 2). -/
theorem frage_aussen_abstand :
    aussenErgebnis ⟨150000, true, .wandOeffnungslos, 5⟩ = .zulaessig ∧
    aussenErgebnis ⟨150000, true, .wandOeffnungslos, 4⟩ = .unzulaessig ∧
    nachbargrenzeM (mengenklasse 150000 |>.getD .a) = 25 := by
  decide

/-- **Frage:** Ich habe in Wien ein Haus aus dem Jahr 1985 mit einem oberirdischen Öllager für 2 000 Liter, das seit damals rechtmäßig besteht. Muss ich es nach dem neuen Gesetz umbauen?
    **Antwort:** Nach § 24 Abs 3 werden rechtmäßig bestehende Anlagen von den Bestimmungen des Gesetzes nicht berührt; §§ 9 und 10 gelten für sie nicht. Das Modell prüft sie nicht nach §§ 9 und 10 und gibt `altanlageNichtAnwendbar` zurück. Wird die Lagermenge vergrößert, gelten die Bestimmungen wieder (§ 24 Abs 4). -/
theorem frage_altanlage :
    altanlageErgebnis true false = some .altanlageNichtAnwendbar ∧
    altanlageErgebnis true true = none := by
  decide

end AustrianLawLean.Fragen.WrOelG
