import AustrianLawLean.AZHG.Auslandszulage

/-!
# Fragen: Auslandszulage und Bereitstellungsprämie im Bundesdienst

Beispielfragen an das Modul `AZHG.Auslandszulage` (Auslandszulagen- und -hilfeleistungsgesetz, Fassung am 30. Dezember 2026,
Entsendungen ab 1. Juli 2018). Beträge in Cent im Modell; der Referenzbetrag ist die Eingabe 3.522,35 Euro ab 1. Juli 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZulagenBundRest

open AustrianLawLean.AZHG.Auslandszulage

/-- **Frage:** Sie sind Bundesbedienstete in Österreich und werden im Oktober 2026 für einen Einsatz nach dem KSE-BVG in ein Land der Zone 2 entsandt.
Sie gehören zur Zulagengruppe 1 und ihr Einsatz ist im Ausland, nicht bei der Vorbereitung. Wie hoch ist die Auslandszulage für einen vollen Monat?
    **Antwort:** Ja, 2.479,73 Euro im Monat: 13 Werteinheiten Sockelbetrag und 3 Werteinheiten Zonenzuschlag, also 16 Werteinheiten
zu je 15.498,34 Cent (rund 154,98 Euro; genau 154,9834 Euro) (§ 2 Abs 2 Z 1, § 3 Abs 3, § 5 Z 2). Ohne Zonenzuschlag wäre es weniger; die Zone ist Ihr Einsatzort. -/
theorem frage_einsatz_zone2 :
    ergebnis ⟨some .einsatz, .g1, ⟨.zone2, false, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2026, 10, 1⟩⟩
      = .betrag 247973 := by
  with_unfolding_all decide

/-- **Frage:** Sie bereiten im Oktober 2026 in Österreich Ihren Auslandseinsatz vor, die Vorbereitung liegt im Inland (§ 1 Abs 1 Z 2).
Sie gehören zur Zulagengruppe 1. Bekommen Sie die volle Auslandszulage?
    **Antwort:** Nein, nur die Hälfte des Sockelbetrages: 1.007,39 Euro im Monat (6,5 Werteinheiten). Zuschläge gibt es bei der
inländischen Vorbereitung nicht (§ 2 Abs 2 Z 2). Der Klimazuschlag, den Sie in der Eingabe haben, ändert nichts. -/
theorem frage_inlandsvorbereitung :
    ergebnis ⟨some .inlandsVorbereitung, .g1, ⟨.zone1, true, none, false, none, none, none⟩, 352235, false, 31, 31, ⟨2026, 10, 1⟩⟩
      = .betrag 100739 := by
  with_unfolding_all decide

/-- **Frage:** Sie sind in Österreich seit März 2017 in der Auslandseinsatzbereitschaft und erhalten eine Bereitstellungsprämie. Im Jänner 2026
wird Ihnen die Prämie für einen vollen Monat nicht gezahlt, weil Sie eine Auslandszulage nach Z 1 bekommen. Was gilt?
    **Antwort:** Nein, die Prämie ruht in diesem Monat, Sie bekommen für ihn keinen Betrag (§ 28 Abs 2 Z 1). Für einen Monat ohne
Auslandszulage wären es vier Werteinheiten, also 619,93 Euro (Annahme: der Monat liegt nach dem 30. Juni 2018; die Fassung richtet sich nach dem Monat, nicht nach dem Beginn). -/
theorem frage_praemie_ruht :
    praemienBetrag ⟨31, 31, true, false, false, 352235, ⟨2026, 1, 1⟩⟩ = .nichtGebuehrt ∧
    praemienBetrag ⟨31, 31, true, false, false, 352235, ⟨2017, 3, 1⟩⟩ = .nichtModelliert ∧
    praemienBetrag ⟨31, 31, false, false, false, 352235, ⟨2026, 1, 1⟩⟩ = .betrag 61993 := by
  with_unfolding_all decide

end AustrianLawLean.Fragen.ZulagenBundRest
