import AustrianLawLean.VbgFischG.Revier
import AustrianLawLean.VbgFischG.Aufsicht
import AustrianLawLean.WrFischG.Pacht
import AustrianLawLean.WrFischG.Aufsicht

/-!
# Fragen: Fischereireviere, Pacht und Aufsicht in Vorarlberg und Wien

Beispielfragen an die Module `VbgFischG.Revier`, `VbgFischG.Aufsicht`, `WrFischG.Pacht` und `WrFischG.Aufsicht`. Die Antworten
gelten im Modell (siehe die Dateiköpfe) für Sachverhalte ab den dort genannten Tagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiReviere

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Vorarlberg -/

open AustrianLawLean.VbgFischG.Revier in
/-- **Frage:** Sie wollen Ihr Fischereirevier in Vorarlberg im März 2026 schriftlich und als Ganzes für fünf Jahre verpachten. Geht das?
**Antwort:** Nein. In Vorarlberg hat die Pacht eines Fischereireviers zehn Jahre zu dauern. -/
theorem frage_vbg_pacht_fuenf_jahre : vertragFormEntspricht ⟨2026, 3, 1⟩ true true 60 = some false := by decide

open AustrianLawLean.VbgFischG.Revier in
/-- **Frage:** Sie bewirtschaften Ihr Eigenrevier in Vorarlberg selbst, sind allein berechtigt und pachtfähig. Müssen Sie 2026 einen
Fischereiverwalter bestellen?
**Antwort:** Nein. Anders ist es, wenn das Fischereirecht zwei Personen zusteht: Dann braucht es einen Verwalter. -/
theorem frage_vbg_verwalter :
    verwalterPflicht ⟨2026, 5, 1⟩ (.selbstEigenrevier 1 ja) = some nein ∧
    verwalterPflicht ⟨2026, 5, 1⟩ (.selbstEigenrevier 2 ja) = some ja := by decide

open AustrianLawLean.VbgFischG.Revier in
/-- **Frage:** Sie wollen im Sommer 2026 ohne Ausnahmebewilligung in einem 5 000 m² großen Bergsee auf 2 000 m Höhe in Vorarlberg
fischen, den das Gesetz nicht aufzählt. Dürfen Sie das?
**Antwort:** Nein. Der See gilt als Hochgebirgssee, und dort ist das Fischen nur in den aufgezählten Seen erlaubt. -/
theorem frage_vbg_bergsee :
    fischereiNachAbschnitt18 ⟨2026, 7, 1⟩ true 5000 2000 "Tümpel" false = some false := by decide +kernel

open AustrianLawLean.VbgFischG.Aufsicht in
/-- **Frage:** Sie wurden in den letzten drei Jahren dreimal wegen Verstößen gegen das Fischereirecht bestraft. Können Sie 2026 in
Vorarlberg Fischereiaufseher werden, wenn sonst alles passt?
**Antwort:** Nein. Mehr als zwei solche Strafen in den drei Jahren vor der Bestellung schließen Sie aus. -/
theorem frage_vbg_aufseher_vorstrafen :
    bestellbar ⟨2026, 6, 1⟩ { musterBewerber with vorgeschichte := ⟨false, [⟨2024, 2, 1⟩, ⟨2025, 2, 1⟩, ⟨2026, 2, 1⟩]⟩ } =
      some nein := by decide

open AustrianLawLean.VbgFischG.Aufsicht in
/-- **Frage:** Sie fischen im Juni 2026 in Vorarlberg ohne Berechtigung. Kann die Verwaltungsstrafe bis zu 5 000 Euro betragen?
**Antwort:** Ja, wenn die Tat nicht gerichtlich strafbar ist. Ist sie es, gibt es keine Verwaltungsstrafe. -/
theorem frage_vbg_strafe : hoechststrafe ⟨2026, 6, 1⟩ false .c = some 5000 ∧ hoechststrafe ⟨2026, 6, 1⟩ true .c = none := by decide

/-! ## Wien -/

open AustrianLawLean.WrFischG.Pacht in
/-- **Frage:** Ihr Vertrag über zwölf Jahre für ein Wiener Pachtrevier endet am 31. Dezember 2027. Können Sie die Verlängerung noch am
1. Oktober 2027 beantragen?
**Antwort:** Nein. Der Antrag muss wenigstens drei Monate vor Ablauf beim Magistrat einlangen, also bis 30. September 2027. -/
theorem frage_wien_verlaengerung :
    begehrenRechtzeitig kalender2026 144 141 ⟨2027, 10, 1⟩ ⟨2027, 12, 31⟩ = some nein ∧
    begehrenRechtzeitig kalender2026 144 141 ⟨2027, 9, 30⟩ ⟨2027, 12, 31⟩ = some ja := by decide +kernel

open AustrianLawLean.WrFischG.Pacht in
/-- **Frage:** Ein Wiener Fischereipächter stirbt am 10. Februar 2026. Niemand erklärt, die Pacht vorläufig fortzusetzen. Ist sie am
1. Juni 2026 erloschen?
**Antwort:** Ja. Sie endet drei Monate nach dem Tod. Weil der 10. Mai ein Sonntag ist, läuft die Frist erst am 11. Mai ab. -/
theorem frage_wien_tod :
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 6, 1⟩ = some .erloschen ∧
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 5, 11⟩ = some .vorlaeufig ∧
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 5, 12⟩ = some .erloschen := by decide +kernel

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Sie haben am 1. Juni 2026 in Wien eine Fischergastkarte bekommen. Gilt sie noch am 15. Juli 2026?
**Antwort:** Nein. Sie gilt nur dreißig Tage ab der Ausfolgung. -/
theorem frage_wien_gastkarte : gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 15⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Sie haben am 1. Juni 2026 in Wien eine Fischergastkarte bekommen. Gilt sie noch am 1. Juli 2026, dem dreißigsten Tag
danach?
**Antwort:** Offen. Zählt der Tag der Ausfolgung mit, ist sie abgelaufen, sonst gilt sie noch. -/
theorem frage_wien_gastkarte_grenze : gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = some offen := by decide +kernel

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Sie wurden vor vielen Jahren dreimal wegen Umweltverstößen bestraft, alle Strafen sind getilgt. Können Sie 2026 in Wien
Fischereiaufseher werden, wenn sonst alles passt?
**Antwort:** Offen. Das Wiener Gesetz nennt für diese Strafen keinen Zeitraum, und ob getilgte mitzählen, ist offen. -/
theorem frage_wien_aufseher :
    bestellbar ⟨2026, 6, 1⟩ { musterBewerber with getilgteStrafen := 3 } = some offen := by decide

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Sie geben Ihre Wiener Fangstatistik für 2025 am 2. Februar 2026 ab. War das rechtzeitig?
**Antwort:** Offen. Der Termin 31. Jänner war 2026 ein Samstag. Ob er dann auf Montag rückt, sagt das Gesetz nicht. -/
theorem frage_wien_statistik :
    statistikRechtzeitig kalender2026 .einzeln 2025 ⟨2026, 2, 2⟩ = some offen := by decide +kernel

end AustrianLawLean.Fragen.FischereiReviere
