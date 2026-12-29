import AustrianLawLean.TirBSFG.Befugnis

/-!
# Fragen: Tiroler Bergsportführergesetz

Beispielfragen an die Module von `AustrianLawLean.TirBSFG.Befugnis`. Die Antworten gelten im Modell (siehe Dateikopf
des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirBSFG

open AustrianLawLean.TirBSFG.Befugnis

/-! ## Bergsportführer in Tirol -/

/-- **Frage:** Ich bin 17 Jahre alt. Kann ich in Tirol die Befugnis als Berg- und Schiführer bekommen (Antrag am 1. Juni 2026)?
**Antwort:** Nein, im Modell: nach § 4 Abs 1 lit a des Tiroler Bergsportführergesetzes muss man volljährig sein. -/
theorem frage_17_jaehrig : verleihung { musterAntrag with geburtstag := ⟨2009, 3, 1⟩, antragstag := ⟨2026, 6, 1⟩ } = .ausgeschlossen := by
  decide

/-- **Frage:** Ich wurde wegen Betrugs verurteilt, die Verurteilung ist nicht getilgt. Darf ich in Tirol Bergsportführer werden?
Annahmen: Betrug ist eine strafbare Handlung gegen fremdes Vermögen; die Verurteilung unterliegt keiner Auskunftsbeschränkung.
**Antwort:** Nein, im Modell: nach § 4 Abs 2 gilt man dann als nicht verlässlich. Eine Nachsicht sieht das Gesetz nach dem VwGH
(6. 7. 1999, 99/10/0126) nicht vor. -/
theorem frage_betrug_ungetilgt :
    verleihung { musterAntrag with verurteilungen := [⟨.gegenFremdesVermoegen, false, false⟩] } = .ausgeschlossen := by
  decide

/-- **Frage:** Meine Berg- und Schiführerprüfung liegt vier Jahre und einen Tag zurück. Brauche ich für den Antrag in Tirol
eine Fortbildungsbestätigung?
**Antwort:** Ja, im Modell: nach § 4 Abs 4 Satz 2 ist die Bestätigung über eine Fortbildung innerhalb der letzten vier Jahre
vorzulegen (ohne EU-Anerkennung). -/
theorem frage_fortbildung_nach_vier_jahren : fortbildungNoetig ⟨2022, 5, 31⟩ ⟨2026, 6, 1⟩ false = true := by
  decide

/-- **Frage:** Darf ich in Tirol ohne Befugnis gegen Entgelt Schitouren führen, wenn ich nicht im Rahmen eines Schischulbetriebes
arbeite, nicht als alpiner Verein für dessen Mitglieder führe und nicht im Ausflugsverkehr aus einem anderen Land oder Staat
komme (§ 2a)?
**Antwort:** Nein, im Modell: nach § 2 Abs 1 dürfen Bergsportführertätigkeiten nur von Befugten ausgeübt werden; die
Ausnahmen des § 2 Abs 2 und 3 und des § 2a greifen hier nicht. -/
theorem frage_ohne_befugnis : ausuebung false ⟨false, false, false, false, .nein⟩ = .ausgeschlossen := by
  decide

end AustrianLawLean.Fragen.TirBSFG
