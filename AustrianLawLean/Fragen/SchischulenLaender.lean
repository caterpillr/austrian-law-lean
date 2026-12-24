import AustrianLawLean.SbgSSchG.Schischulbewilligung
import AustrianLawLean.KtnSSchG.Schischulbewilligung

/-!
# Fragen: Schischulen in Salzburg und Kärnten

Beispielfragen an die Module `SbgSSchG.Schischulbewilligung` und `KtnSSchG.Schischulbewilligung`. Die Antworten gelten im Modell
(siehe Dateikopf der Module); Vorarlberg ist nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulenLaender

/-! ## Schischulen in Salzburg und Kärnten -/

open AustrianLawLean.SbgSSchG.Schischulbewilligung in
/-- **Frage:** Eine Person in Salzburg hat 25 Wochen Tätigkeit als Schilehrer, davon zwei Drittel in alpinem Gelände und
    verteilt auf drei Wintersaisonen, und erfüllt alle übrigen Voraussetzungen. Ist ihr eine beschränkte Schischulbewilligung
    zu erteilen?
    **Antwort:** Ja (§ 6 Abs 1 mit §§ 7 und 8, für Verfahren seit 1. Dezember 2018). -/
theorem frage_salzburg_praxis : erteilung beispielBewerber = AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide

open AustrianLawLean.SbgSSchG.Schischulbewilligung in
/-- **Frage:** In einer Salzburger Gemeinde gibt es schon eine unbeschränkte Schischule. Jemand, der alle übrigen
    Voraussetzungen erfüllt, beantragt eine weitere unbeschränkte Bewilligung. Ist sie zu erteilen, wenn offen ist, ob
    dadurch das Schischulwesen grob beeinträchtigt würde?
    **Antwort:** Offen. § 8 Abs 5 verbietet die Erteilung, wenn die grobe Beeinträchtigung zu erwarten ist; ist sie es nicht,
    ist die Bewilligung nach § 6 Abs 1 zu erteilen. Diese Prognose ist im Modell eine Wertung. -/
theorem frage_salzburg_unbeschraenkt :
    erteilung { beispielBewerber with unbeschraenkt := true, vorhandeneSchulen := true,
                                      beeintraechtigt := AustrianLawLean.Grundlagen.Wertung.Wertung.offen } =
      AustrianLawLean.Grundlagen.Wertung.Wertung.offen := by
  decide

open AustrianLawLean.KtnSSchG.Schischulbewilligung in
/-- **Frage:** Eine Person in Kärnten wurde am 24. Dezember 2000 geboren; die Bewilligung wird am 23. Dezember 2024 erteilt.
    Darf sie die Schischulbewilligung erhalten, wenn alle anderen Voraussetzungen erfüllt sind?
    **Antwort:** Nein, sie ist 23 Jahre alt und erreicht das Mindestalter von 24 Jahren erst am folgenden Tag (§ 3 Abs 1 Z 4). -/
theorem frage_kaernten_alter :
    erteilung { beispielBewerber with geburt := ⟨2000, 12, 24⟩, stichtag := ⟨2024, 12, 23⟩ } =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.KtnSSchG.Schischulbewilligung in
/-- **Frage:** Eine Person in Kärnten wurde wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung
    rechtskräftig verurteilt, und die Verurteilung ist im Strafregister aufzunehmen. Kann sie die Bewilligung erhalten?
    **Antwort:** Nein, eine solche Verurteilung schließt die Verläßlichkeit nach § 3 Abs 3 lit a aus. -/
theorem frage_kaernten_verurteilung :
    erteilung beispielVerurteilt = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

end AustrianLawLean.Fragen.SchischulenLaender
