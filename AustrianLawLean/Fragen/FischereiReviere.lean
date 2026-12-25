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
/-- **Frage:** Ich will mein Fischereirevier in Vorarlberg am 1. März 2026 auf fünf Jahre verpachten, schriftlich und als
Ganzes. Geht das? **Antwort:** Nein. Nach § 8 Abs 3 hat die Pachtdauer zehn Jahre zu betragen. -/
theorem frage_vbg_pacht_fuenf_jahre : vertragFormEntspricht ⟨2026, 3, 1⟩ true true 60 = some false := by decide

open AustrianLawLean.VbgFischG.Revier in
/-- **Frage:** Ich habe mein selbst bewirtschaftetes Vorarlberger Eigenrevier allein, bin pachtfähig und habe 2026 keinen
Fischereiverwalter bestellt. Muss ich das? **Antwort:** Nein, § 9 Abs 1 lit a nimmt diesen Fall aus. Gehört das Recht zwei
Personen, braucht es einen Verwalter. -/
theorem frage_vbg_verwalter :
    verwalterPflicht ⟨2026, 5, 1⟩ (.selbstEigenrevier 1 ja) = some nein ∧
    verwalterPflicht ⟨2026, 5, 1⟩ (.selbstEigenrevier 2 ja) = some ja := by decide

open AustrianLawLean.VbgFischG.Revier in
/-- **Frage:** Darf ich im Sommer 2026 in einem kleinen See auf 2 000 m Höhe in Vorarlberg fischen, der in § 18 nicht genannt ist
und 5 000 m² groß ist, ohne Ausnahmebewilligung? **Antwort:** Nein. Er ist ein Hochgebirgssee, und in anderen als den genannten
Seen ist die Fischerei verboten (§ 18 Abs 2). -/
theorem frage_vbg_bergsee :
    fischereiNachAbschnitt18 ⟨2026, 7, 1⟩ true 5000 2000 "Tümpel" false = some false := by decide +kernel

open AustrianLawLean.VbgFischG.Aufsicht in
/-- **Frage:** Ich bin in den letzten drei Jahren dreimal wegen Übertretungen des Fischereirechts bestraft worden. Kann ich 2026
in Vorarlberg Fischereiaufseher werden, wenn sonst alles passt? **Antwort:** Nein. Mehr als zwei Bestrafungen in den drei Jahren
vor der Bestellung schließen die Verlässlichkeit aus (§ 20 Abs 4 lit b). -/
theorem frage_vbg_aufseher_vorstrafen :
    bestellbar ⟨2026, 6, 1⟩ { musterBewerber with vorgeschichte := ⟨false, [⟨2024, 2, 1⟩, ⟨2025, 2, 1⟩, ⟨2026, 2, 1⟩]⟩ } =
      some nein := by decide

open AustrianLawLean.VbgFischG.Aufsicht in
/-- **Frage:** Kann die Verwaltungsstrafe bis zu 5 000 Euro betragen, wenn ich im Juni 2026 in Vorarlberg ohne Erlaubnis fische und
die Tat nicht gerichtlich strafbar ist? **Antwort:** Ja. § 30 Abs 1 lit c mit Abs 2; die Höhe im Einzelfall bemisst die Behörde. Ist
die Tat gerichtlich strafbar (§ 137 StGB), gibt es keine Verwaltungsstrafe (§ 22 Abs 1 VStG). -/
theorem frage_vbg_strafe : hoechststrafe ⟨2026, 6, 1⟩ false .c = some 5000 := by decide

/-! ## Wien -/

open AustrianLawLean.WrFischG.Pacht in
/-- **Frage:** Mein Vertrag über zwölf Jahre für ein Wiener Pachtrevier endet am 31. Dezember 2027. Kann ich die Verlängerung noch am
1. Oktober 2027 beantragen? **Antwort:** Nein. Das Begehren muss wenigstens drei Monate vor Ablauf beim Magistrat einlangen
(§ 17 Abs 1), also bis 30. September 2027. -/
theorem frage_wien_verlaengerung :
    begehrenRechtzeitig kalender2026 144 141 ⟨2027, 10, 1⟩ ⟨2027, 12, 31⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Pacht in
/-- **Frage:** Der Pächter eines Wiener Pachtreviers ist am 10. Februar 2026 gestorben und niemand hat erklärt, die Pacht vorläufig
fortzusetzen. Ist die Verpachtung am 1. Juni 2026 erloschen? **Antwort:** Ja. Sie erlischt drei Monate nach dem Tod (§ 20 Abs 3);
weil der 10. Mai 2026 ein Sonntag ist, endet die Frist für die Erklärung am 11. Mai (Lesart: § 33 Abs 2 AVG). -/
theorem frage_wien_tod :
    nachfolge kalender2026 { musterTod with vorlaeufigErklaert := none } ⟨2026, 6, 1⟩ = some .erloschen := by decide +kernel

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Ich habe am 1. Juni 2026 in Wien eine Fischergastkarte bekommen. Gilt sie noch am 15. Juli 2026? **Antwort:**
Nein. Sie gilt dreißig Tage ab Ausfolgung (§ 29 Abs 2). -/
theorem frage_wien_gastkarte : gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 15⟩ = some nein := by decide +kernel

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Gilt in Wien dieselbe Gastkarte noch am 1. Juli 2026, dem dreißigsten Tag nach der Ausfolgung? **Antwort:** Offen. Zählt
der Tag der Ausfolgung mit, ist sie abgelaufen, sonst gilt sie noch. -/
theorem frage_wien_gastkarte_grenze : gastkarteGilt ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = some offen := by decide +kernel

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** Ich wurde vor vielen Jahren dreimal wegen Umweltübertretungen bestraft. Kann ich 2026 in Wien Fischereiaufseher
werden, wenn alle drei Strafen schon getilgt sind und sonst alles passt? **Antwort:** Offen. § 57 Abs 5 nennt keinen Zeitraum; ob
getilgte Verwaltungsstrafen (§ 55 VStG) mitzählen, ist für dieses Gesetz nicht entschieden. -/
theorem frage_wien_aufseher :
    bestellbar ⟨2026, 6, 1⟩ { musterBewerber with getilgteStrafen := 3 } = some offen := by decide

open AustrianLawLean.WrFischG.Aufsicht in
/-- **Frage:** War die Abgabe meiner Wiener Fangstatistik für 2025 am 2. Februar 2026 noch rechtzeitig? **Antwort:** Offen. Der 31. Jänner 2026 ist ein Samstag; ob sich die Frist auf Montag, 2. Februar,
verschiebt, sagt das Gesetz nicht. -/
theorem frage_wien_statistik :
    statistikRechtzeitig kalender2026 .einzeln 2025 ⟨2026, 2, 2⟩ = some offen := by decide +kernel

end AustrianLawLean.Fragen.FischereiReviere
