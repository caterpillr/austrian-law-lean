import AustrianLawLean.TirKKMG.Stufen
import AustrianLawLean.TirKKMG.Notfallplaene
import AustrianLawLean.TirKKMG.Lagebild
import AustrianLawLean.TirKKMG.Kraefte
import AustrianLawLean.TirKKMG.Verguetung
import AustrianLawLean.TirKKMG.Strafen

/-!
# Fragen: Katastrophenschutz in Tirol

Beispielfragen zum Tiroler Krisen- und Katastrophenmanagementgesetz 2025 (`TirKKMG`). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KatastrophenplaeneTirol

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.TirKKMG.Stufen in
/-- **Frage:** In Tirol trifft ein Unwetter Gemeinden in zwei Bezirken. Muss sich der Bürgermeister allein darum kümmern?
    **Antwort:** Nein. Erstrecken sich die Auswirkungen auf mehrere politische Bezirke, ist die Landesregierung zuständig (§ 2 Abs 11 und
    § 3 Abs 3 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_zwei_bezirke :
    (Lage.mk 2 2 .ja .nein).stufe = some .bezirksueberschreitend ∧ behoerde .bezirksueberschreitend false = .landesregierung := by decide

open AustrianLawLean.TirKKMG.Stufen in
/-- **Frage:** In Tirol dauert ein Einsatz neun Stunden, und dafür sind insgesamt 100 Personen nötig. Ist das ein
    Großschadensereignis?
    **Antwort:** Nein. Nötig sind mehr als 100 Personen während eines durchgehenden Zeitraums von mindestens acht Stunden (§ 2 Abs 3
    Tiroler Krisen- und Katastrophenmanagementgesetz 2025). Mit 101 Personen wäre es eines,
    wenn der Einsatz einer Katastrophe gilt (§ 2 Abs 3). -/
theorem frage_tir_grossschaden :
    grossschadensereignis .ja 9 100 = .nein ∧ grossschadensereignis .ja 9 101 = .ja := by decide

open AustrianLawLean.TirKKMG.Lagebild in
/-- **Frage:** Sie betreiben in Tirol einen Flughafen und hatten eine Betriebsunterbrechung von genau einer Stunde. Müssen Sie die
    Landesregierung informieren?
    **Antwort:** Nein. Zu melden sind Unterbrechungen, die länger als eine Stunde dauern (§ 25 Abs 2 lit d Tiroler Krisen- und
    Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_flughafen :
    meldepflicht ⟨2026, 3, 1⟩ .flughafen 60 = .nein ∧ meldepflicht ⟨2026, 3, 1⟩ .flughafen 61 = .ja := by decide

open AustrianLawLean.TirKKMG.Notfallplaene in
/-- **Frage:** Sie wollen in Tirol am 1. Juli 2026 einen Betrieb mit gefährlichen Stoffen eröffnen, für den ein Notfallplan nötig
    ist und der nicht in die Gesetzgebung des Bundes fällt. Reicht es, den internen Notfallplan am 2. April 2026 abzugeben?
    **Antwort:** Nein. Er ist spätestens drei Monate vor der Inbetriebnahme bei der Bezirksverwaltungsbehörde vorzulegen, das ist der
    1. April 2026 (§ 13 Abs 1 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_interner_plan :
    internerPlanRechtzeitig false ⟨2026, 7, 1⟩ ⟨2026, 4, 2⟩ = some .nein ∧
    internerPlanRechtzeitig false ⟨2026, 7, 1⟩ ⟨2026, 4, 1⟩ = some .ja := by decide +kernel

open AustrianLawLean.TirKKMG.Notfallplaene in
/-- **Frage:** In Tirol wurde am 10. März 2026 wegen einer Katastrophe bei Gefahr im Verzug ein Gebiet durch
    Verordnung gesperrt, kundgemacht an der Amtstafel, und niemand hat sie
    aufgehoben. Gilt die Sperre am 1. August 2026 noch?
    **Antwort:** Nein. Verordnungen, die bei Gefahr im Verzug erlassen wurden, treten jedenfalls drei Monate nach ihrem Inkrafttreten
    außer Kraft (§ 20 Abs 2 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_sperre_ablauf :
    verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 8, 1⟩ none = .nein := by decide +kernel

open AustrianLawLean.TirKKMG.Kraefte in
/-- **Frage:** Sie sind Polizistin in Tirol. Kann man Sie in die Einsatzleitung Ihrer Gemeinde bestellen?
    **Antwort:** Nein. Nach der Lesart des Modells dürfen Angehörige der Bundespolizei nicht zu Mitgliedern einer behördlichen Einsatzleitung bestellt werden
    (§ 4 Abs 4 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). In die Lawinenkommission ist es mit Zustimmung Ihrer
    Dienstbehörde möglich (§ 5 Abs 6). -/
theorem frage_tir_polizei :
    bestellbar .einsatzleitung ⟨.ja, .ja, true, true, false⟩ = .nein ∧ bestellbar .lawinenkommission ⟨.ja, .ja, true, true, false⟩ = .ja := by decide

open AustrianLawLean.TirKKMG.Strafen in
/-- **Frage:** Ich habe in Tirol keine Vorräte für den Katastrophenfall angelegt. Droht mir dafür eine Strafe nach dem
    Katastrophenschutzgesetz?
    **Antwort:** Nein. Haushalte sollen zwar im wirtschaftlich zumutbaren Rahmen vorsorgen, die Strafbestimmung nennt diese Pflicht
    aber nicht (§ 24 Abs 4 und § 28 Tiroler Krisen- und Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_vorrat_strafe :
    tatbestand .haushaltsvorrat = none := by decide

open AustrianLawLean.TirKKMG.Verguetung in
/-- **Frage:** Sie sind in Tirol Mitglied einer Lawinenkommission, ohne bei der Gemeinde angestellt zu sein, und hatten am 1. März
    2027 Fahrtkosten. Kommt Ihr Antrag auf Ersatz am 2. März 2028 noch rechtzeitig?
    **Antwort:** Nein. Den Ersatz schuldet die Gemeinde (nicht bei einem Dienstverhältnis zu ihr oder zu einem Unternehmen in
    ihrem Eigentum, § 26 Abs 2), aber der Antrag muss längstens innerhalb eines Jahres nach dem Entstehen
    der Auslagen eingebracht werden, sonst geht der Anspruch verloren (§ 26 Abs 2 und 4 Tiroler Krisen- und
    Katastrophenmanagementgesetz 2025). -/
theorem frage_tir_lawinenkommission_antrag :
    kommissionAnspruch ⟨2027, 3, 1⟩ .barauslagen false false = .ja ∧
    antragJahrRechtzeitig .barauslagen ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.KatastrophenplaeneTirol
