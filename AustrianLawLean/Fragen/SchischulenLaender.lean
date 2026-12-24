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
/-- **Frage:** Jemand in Salzburg hat 25 Wochen als Schilehrer gearbeitet und erfüllt auch sonst alles. Muss die
    Schischulbehörde eine beschränkte Bewilligung erteilen?
    **Antwort:** Ja. Die Behörde ist der Vorsitzende des Salzburger Berufs-Schi- und Snowboardlehrerverbandes (§ 6 Abs 1,
    § 28a Abs 3 Z 2 SSchG). -/
theorem frage_salzburg_praxis : erteilung beispielBewerber = AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide

open AustrianLawLean.SbgSSchG.Schischulbewilligung in
/-- **Frage:** Im Ort gibt es schon eine unbeschränkte Schischule. Jemand, der sonst alles erfüllt, will auch eine
    unbeschränkte Bewilligung. Ist sie zu erteilen?
    **Antwort:** Offen, solange nicht feststeht, ob das Schischulwesen im Ort dadurch grob beeinträchtigt würde. Ist das nicht
    zu erwarten, muss die Behörde sie erteilen, sonst nicht (§ 8 Abs 5 SSchG). -/
theorem frage_salzburg_unbeschraenkt :
    erteilung { beispielBewerber with unbeschraenkt := true, vorhandeneSchulen := true,
                                      beeintraechtigt := AustrianLawLean.Grundlagen.Wertung.Wertung.offen } =
      AustrianLawLean.Grundlagen.Wertung.Wertung.offen := by
  decide

open AustrianLawLean.KtnSSchG.Schischulbewilligung in
/-- **Frage:** Die Kärntner Landesregierung entscheidet am 23. Dezember 2024 über jemanden, der am 24. Dezember 2000 geboren
    wurde und sonst alles erfüllt. Darf sie die Schischulbewilligung erteilen?
    **Antwort:** Nein. Die Person ist erst 23, mit 24 wird sie am nächsten Tag (§ 3 Abs 1 Z 4). -/
theorem frage_kaernten_alter :
    erteilung { beispielBewerber with geburt := ⟨2000, 12, 24⟩, stichtag := ⟨2024, 12, 23⟩ } =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.KtnSSchG.Schischulbewilligung in
/-- **Frage:** Jemand wurde wegen einer vorsätzlichen Tat, auf die mehr als ein Jahr Haft steht, rechtskräftig verurteilt, und das
    steht in der Strafregisterbescheinigung. Gibt es in Kärnten noch eine Schischulbewilligung?
    **Antwort:** Nein. Mit dieser Verurteilung gilt die Person nicht als verlässlich (§ 3 Abs 3 lit a). -/
theorem frage_kaernten_verurteilung :
    erteilung beispielVerurteilt = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

end AustrianLawLean.Fragen.SchischulenLaender
