import AustrianLawLean.ForstG.WaldAllaussagen

/-!
# Fragen: Was ist Wald, wann gilt das Forstgesetz für neu bewachsene Flächen?

Beispielfragen zu `ForstG.WaldAllaussagen` (§ 1a und § 4 ForstG). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldBegriff

open AustrianLawLean.Grundlagen
open AustrianLawLean.ForstG.Wald
open AustrianLawLean.ForstG.WaldAllaussagen

/-- **Frage:** Mein verwilderter Streifen mit Fichten ist 8 m breit und 300 m lang (2 400 m²), grenzt aber nicht an Wald. Ist er Wald im Sinn von § 1a Abs 1 ForstG, wenn keine Ausnahme vorliegt?
    **Antwort:** Nein. Die durchschnittliche Breite von mindestens 10 m fehlt; die große Fläche gleicht das nicht aus (`mindestmass_gdw`). Bei 10 m Breite wäre das Mindestmaß erreicht. War der Streifen aber bisher nicht Wald und ist der Bewuchs von selbst aufgekommen, unterliegt er dem Gesetz erst, wenn die Überschirmung fünf Zehntel mit einem Bewuchs von wenigstens 3 m Höhe erreicht (§ 4 Abs 1 Z 2; für bestimmte Baumarten kann nach Abs 1a eine andere Höhe festgelegt sein; der IV. Abschnitt gilt schon ab dem Bewuchs), etwa noch nicht bei 30 % und 1 m. -/
theorem frage_schmaler_streifen :
    waldeigenschaft true 2400 0 8 none = .keinWaldMindestmassOderBewuchs ∧
    waldeigenschaft true 2400 0 10 none = .wald ∧
    neubewaldungUnterliegt (.naturverjuengung 30 100) 300 ⟨2026, 12, 22⟩ = some false ∧
    neubewaldungUnterliegt (.naturverjuengung 50 300) 300 ⟨2026, 12, 22⟩ = some true := by
  decide

/-- **Frage:** Ich habe am 29. Februar 2020 eine Wiese aufgeforstet. Unterliegt die Fläche am 28. Februar 2030 den Bestimmungen nach § 4 Abs 1 Z 1 ForstG?
    **Antwort:** Nein, noch nicht (der IV. Abschnitt, Waldschutz, gilt nach § 4 Abs 1 Satz 2 schon ab dem Bewuchs und ist nicht modelliert); erst ab dem 1. März 2030. Nach der Rechnung des Modells (Zehnjahresfrist mit Klemmregel, eine Lesart) endet die Frist am 28. Februar 2030, weil 2030 kein Schaltjahr ist
    (`aufforstung_fristende`, `aufforstung_erster_tag`). -/
theorem frage_aufforstung_schalttag :
    neubewaldungUnterliegt (.aufforstung ⟨2020, 2, 29⟩) 300 ⟨2030, 2, 28⟩ = some false ∧
    neubewaldungUnterliegt (.aufforstung ⟨2020, 2, 29⟩) 300 ⟨2030, 3, 1⟩ = some true := by
  decide

/-- **Frage:** Meine geförderte Aufforstung liegt in einer Hochlage; das Fördergeld ist ausgezahlt, die Kultur aber erst ein Jahr alt. Gilt die Fläche schon als Waldboden im Sinn von § 4 Abs 3 ForstG?
    **Antwort:** Nein (nach dem Modell; der IV. Abschnitt ist nicht modelliert). In Hochlagen gilt sie erst ab Sicherung der Kultur (hier: drei Wachstumsperioden, ausreichende Pflanzenzahl, keine erkennbare Gefährdung, § 4 Abs 3, § 13 Abs 8 ForstG); außerhalb der Hochlage genügt die Auszahlung
    (`gefoerdert_hochlage_gdw`, `gefoerdert_ohne_hochlage_gdw`). -/
theorem frage_foerderung_hochlage :
    neubewaldungUnterliegt (.gefoerderteAufforstung true true 1 true true) 300 ⟨2026, 12, 13⟩ = some false ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true false 1 true true) 300 ⟨2026, 12, 13⟩ = some true := by
  decide

end AustrianLawLean.Fragen.WaldBegriff
