import AustrianLawLean.WRG.BautenAmWasser38
import AustrianLawLean.WRG.Abwasser33b
import AustrianLawLean.WRG.Grundwasser33f
import AustrianLawLean.WRG.Schutzgebiete34
import AustrianLawLean.WRG.Schutzbauten42
import AustrianLawLean.WRG.Instandhaltung47

/-!
# Fragen: Wasserschutz und Hochwasser

Beispielfragen an die Module zum Wasserrechtsgesetz 1959, §§ 33b bis 53. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WasserschutzUndHochwasser

/-! ## Bauen und Entwässern am Wasser -/

open AustrianLawLean.WRG.BautenAmWasser38 in
/-- **Frage:** Sie wollen einen Zaun in einem Gebiet bauen, das bei einem 30jährlichen Hochwasser überflutet wird. Brauchen Sie neben der Baubewilligung eine wasserrechtliche Bewilligung? **Antwort:** Ja. Anlagen im Hochwasserabflussgebiet fließender Gewässer brauchen diese Bewilligung, wenn nicht schon eine zur Wassernutzung oder für einen Schutzbau nötig ist. Ausgenommen sind nur auf nicht zur Schiff- oder Floßfahrt benutzten Strecken bestimmte hohe Drahtüberspannungen sowie kleine Wirtschaftsbrücken und -stege. -/
theorem frage_zaun_im_hochwassergebiet :
    bewilligung38 ⟨2026, 1, 1⟩ (.bauAnUfer .nein) { musterLage with imHochwasserabfluss := .ja } = .bewilligungNach38 := by decide +kernel

open AustrianLawLean.WRG.BautenAmWasser38 in
/-- **Frage:** Ihre Nachbarin oberhalb leitet durch einen neuen Graben Regenwasser gezielt auf Ihr Grundstück und schadet Ihnen. Ist das verboten? **Antwort:** Nicht unbedingt. Ist Ihr Grundstück unverbaut und landwirtschaftlich genutzt, darf der natürliche Abfluss nicht willkürlich zu Ihrem Schaden geändert werden. Ausgenommen ist, was die ordnungsmäßige Bewirtschaftung notwendig mit sich bringt, und die zwangsläufige Änderung des Regenwassers durch bewilligte Gebäude oder Straßen. Bei verbauten Grundstücken kommt es auf das Baurecht an. Daneben kann das Nachbarrecht helfen. -/
theorem frage_neuer_graben :
    oberliegerVerboten .ja .ja .ja .nein false .ja = .ja ∧ oberliegerVerboten .ja .ja .ja .nein true .ja = .nein ∧
    oberliegerVerboten .ja .ja .ja .nein false .nein = .offen := by decide

open AustrianLawLean.WRG.BautenAmWasser38 in
/-- **Frage:** Sie wollen 4 Hektar Wiese durch Drainagen entwässern. Brauchen Sie eine Bewilligung? **Antwort:** Ja. Über 3 Hektar zusammenhängender Fläche ist die Entwässerung bewilligungspflichtig. Darunter auch dann, wenn die Grundwasserverhältnisse des Vorfluters oder fremde Rechte beeinträchtigt werden könnten. -/
theorem frage_drainage : entwaesserung40 40000 .nein = .bewilligungNoetig ∧ entwaesserung40 20000 .ja = .bewilligungNoetig := by decide

/-! ## Abwasser -/

open AustrianLawLean.WRG.Grundwasser33f in
/-- **Frage:** Ihre alte Kleinkläranlage galt früher ohne Bewilligung als erlaubt. Gilt das heute noch? **Antwort:** Nein. Diese Ausnahme endete spätestens am 22. Dezember 2021. Seither braucht die Einleitung eine Bewilligung, außer ein anderes Recht deckt sie. -/
theorem frage_alte_klaeranlage :
    ausnahmeAm ⟨2026, 12, 26⟩ .ja (.bis ⟨2021, 12, 22⟩) none none = .beendet := by decide +kernel

open AustrianLawLean.WRG.Abwasser33b in
/-- **Frage:** Ein Betrieb hält den Grenzwert für einen Schadstoff nur ein, weil er sauberes Wasser beimischt. Ist der Wert eingehalten? **Antwort:** Nein. Ein Wert, der nur durch Verdünnung erreicht wird, ist nicht eingehalten. -/
theorem frage_verduennung : grenzwert 5 10 true = .durchVerduennung := by decide

/-! ## Schutzgebiete und Hochwasser -/

open AustrianLawLean.WRG.Schutzgebiete34 in
/-- **Frage:** Ein Wasserschutzgebiet verbietet Ihnen, Ihr Grundstück so zu nutzen, wie es Ihnen bisher zustand. Bekommen Sie Geld? **Antwort:** Ja, eine angemessene Entschädigung vom Wasserberechtigten. Das gilt nicht, wenn Sie die Beschränkung freiwillig gegen Geld eingegangen sind. -/
theorem frage_schutzgebiet_geld :
    entschaedigung34 true .ja .ja false = .vomWasserberechtigten ∧ entschaedigung34 true .ja .ja true = .keine := by decide

open AustrianLawLean.WRG.Schutzbauten42 in
/-- **Frage:** Ihr Haus liegt an einem Bach, und niemand ist verpflichtet, es vor Hochwasser zu schützen. Müssen Sie selbst Schutzbauten errichten? **Antwort:** Nein, nicht allein wegen Ihres eigenen Hauses; der Schutz bleibt zunächst Ihnen überlassen. Gefährdet Ihr Unterlassen fremdes Eigentum und ist kein Dritter verpflichtet, ändert sich das. Dann müssen Sie Schutzmaßnahmen auf Kosten der Geschützten selbst setzen oder dulden. Beitragen müssen Sie nach Ihrem Vorteil oder dem abgewendeten Schaden. -/
theorem frage_wer_schuetzt_mein_haus :
    herstellungUeberlassen .nein = .eigentuemerUeberlassen ∧ mussSchuetzenOderDulden .nein .ja .nein = .nein ∧
    mussSchuetzenOderDulden .ja .ja .nein = .ja ∧ mussSchuetzenOderDulden .ja .ja .ja = .nein := by decide

open AustrianLawLean.WRG.Instandhaltung47 in
/-- **Frage:** Am natürlichen Bach neben Ihrem Grundstück liegen umgestürzte Bäume. Müssen Sie sie allein deshalb wegräumen, weil Ihnen das Ufer gehört? **Antwort:** Nicht unbedingt. Ohne besondere Verpflichtung gibt es keine allgemeine Instandhaltungspflicht. Die Behörde kann Ihnen aber die Räumung kleiner Gerinne auftragen, wenn sie ohne Fachkenntnisse und hohe Kosten möglich ist. -/
theorem frage_baeume_im_bach :
    pflichtiger .natuerlichesGewaesser .nein true = .nichtNach50 ∧ auftragNichtAusgeschlossen .ja (.kleineRaeumung .nein .nein) = .ja ∧
    auftragNichtAusgeschlossen .ja (.kleineRaeumung .ja .nein) = .nein := by decide

end AustrianLawLean.Fragen.WasserschutzUndHochwasser
