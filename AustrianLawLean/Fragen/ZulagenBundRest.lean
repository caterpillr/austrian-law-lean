import AustrianLawLean.AZHG.Auslandszulage

/-!
# Fragen: Auslandszulage und Bereitstellungsprämie im Bundesdienst

Beispielfragen an das Modul `AZHG.Auslandszulage` (Auslandszulagen- und -hilfeleistungsgesetz, Fassung am 30. Dezember 2026,
Monate ab Juli 2018). Beträge in Cent im Modell; der Referenzbetrag ist die Eingabe 3.522,35 Euro, er gilt ab 1. Juli 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZulagenBundRest

open AustrianLawLean.AZHG.Auslandszulage

/-- **Frage:** Sie sind Bundesbedienstete in Österreich und werden im Oktober 2026 für einen Einsatz nach dem KSE-BVG in ein Land der Zone 2 entsandt.
Sie gehören zur Zulagengruppe 1. Angenommen, es gebührt außer dem Zonenzuschlag kein Zuschlag (kein Einsatz-, Klima-, Ersteinsatz-,
Funktions- oder Gefahrenzuschlag) und es gibt kein Taggeld der Vereinten Nationen: Beträgt die Auslandszulage für einen vollen Monat 2.479,73 Euro?
    **Antwort:** Ja, unter diesen Annahmen: 13 Werteinheiten Sockelbetrag und 3 Werteinheiten Zonenzuschlag, also 16 Werteinheiten
zu je 15.498,34 Cent (rund 154,98 Euro; genau 154,9834 Euro) (§ 2 Abs 2 Z 1, § 3 Abs 3, § 5 Z 2). Ein Einsatz hat meist auch einen Einsatzzuschlag (§ 7); dann ist es mehr. -/
theorem frage_einsatz_zone2 :
    ergebnis ⟨some .einsatz, .g1, ⟨.zone2, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2026, 10, 1⟩⟩
      = .betrag 247973 := by
  with_unfolding_all decide

/-- **Frage:** Sie bereiten im Oktober 2026 in Österreich Ihren Auslandseinsatz vor, die Vorbereitung liegt im Inland (§ 1 Abs 1 Z 2).
Sie gehören zur Zulagengruppe 1. Bekommen Sie die volle Auslandszulage?
    **Antwort:** Nein, nur die Hälfte des Sockelbetrages: 1.007,39 Euro im Monat (6,5 Werteinheiten). Zuschläge gibt es bei der
inländischen Vorbereitung nicht (§ 2 Abs 2 Z 2). Auch ein Zonen- oder Klimazuschlag ändert daran nichts. -/
theorem frage_inlandsvorbereitung :
    ergebnis ⟨some .inlandsVorbereitung, .g1, ⟨.zone1, true, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2026, 10, 1⟩⟩
      = .betrag 100739 := by
  with_unfolding_all decide

/-- **Frage:** Sie sind in Österreich seit März 2017 in der Auslandseinsatzbereitschaft und erhalten eine Bereitstellungsprämie. Im Oktober 2026
bekommen Sie den ganzen Monat eine Auslandszulage nach § 1 Abs 1 Z 1. Bekommen Sie für diesen Monat auch die Prämie?
    **Antwort:** Nein, die Prämie ruht in diesem Monat, Sie bekommen für ihn keinen Betrag (§ 28 Abs 2 Z 1). Für einen Monat ohne
Auslandszulage wären es vier Werteinheiten, also 619,93 Euro. -/
theorem frage_praemie_ruht :
    praemienBetrag ⟨31, 31, true, false, false, 352235, ⟨2026, 10, 1⟩⟩ = .nichtGebuehrt ∧
    praemienBetrag ⟨31, 31, false, false, false, 352235, ⟨2026, 10, 1⟩⟩ = .betrag 61993 := by
  with_unfolding_all decide

end AustrianLawLean.Fragen.ZulagenBundRest
