import AustrianLawLean.AngG.Pflichten6
import AustrianLawLean.AngG.Provision10
import AustrianLawLean.AngG.Aufloesung19
import AustrianLawLean.AngG.Zeugnis39

/-!
# Fragen: Angestellte, Provision, Sonderzahlungen und Zeugnis

Beispielfragen zum Angestelltengesetz. Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AngestellteProvisionUndZeugnis

open AustrianLawLean
open AustrianLawLean.AngG

/-- **Frage:** Sie arbeiten als Angestellte in Österreich und gehen Ende Juni, Ihr Weihnachtsgeld ist erst im November fällig. Bekommen Sie davon etwas?
    **Antwort:** Ja, anteilig, wenn Ihnen nach Vertrag oder Kollektivvertrag ein Weihnachtsgeld zusteht. Bei 2 400 € im Jahr sind das nach sechs von zwölf Monaten 1 200 €. Ob nach Monaten oder Tagen gerechnet wird, lässt das Gesetz offen. Das Angestelltengesetz selbst gibt keinen Anspruch auf Weihnachtsgeld. -/
theorem frage_weihnachtsgeld :
    Provision10.anteil true false 240000 12 6 0 = some 120000 ∧ Provision10.anteil false false 240000 12 6 0 = none ∧
    Provision10.anteil true false 240000 365 181 0 = some 119013 := by decide

/-- **Frage:** Dürfen Sie in Österreich neben Ihrer Anstellung ein eigenes Geschäft betreiben?
    **Antwort:** Ein eigenes kaufmännisches Unternehmen nur mit Bewilligung Ihres Dienstgebers, auch in einer anderen Branche. Ohne Bewilligung dürfen Sie auch keine Handelsgeschäfte in der Branche des Dienstgebers machen. Ob ein freier Beruf oder ein kleines Gewerbe als kaufmännisch gilt, bleibt offen. Für einen zweiten Job als Angestellte gelten eigene Regeln. -/
theorem frage_eigenes_geschaeft :
    Pflichten6.verbot7 true false .eigenesKaufmaennischesUnternehmen = .verboten ∧
    Pflichten6.verbot7 true true .eigenesKaufmaennischesUnternehmen = .bewilligt ∧
    Pflichten6.verbot7 true false .handelsgeschaeftImZweig = .verboten ∧
    Pflichten6.verbot7 true true .handelsgeschaeftImZweig = .bewilligt ∧
    Pflichten6.verbot7 true false .handelsgeschaeftAusserhalbZweig = .nichtVonSieben ∧
    Pflichten6.verbot7 true false .weiteresArbeitsverhaeltnis = .nachAvrag2i := by decide

/-- **Frage:** Sie wurden in Österreich am 1. März 2027 fristlos entlassen, ein Teil Ihres Anspruchs wird erst am 30. Juni fällig. Ist eine Klage am 15. Oktober 2027 noch rechtzeitig?
    **Antwort:** Nicht für alles. Für das, was sofort fällig war (die ersten drei Monate), ist die Frist abgelaufen. Für das erst später Fällige läuft sie nach der Rechtsprechung noch. Klagen Sie deshalb innerhalb von sechs Monaten ab der Entlassung. -/
theorem frage_angg_klagefrist :
    Aufloesung19.rechtzeitig34 ⟨2027, 3, 1⟩ ⟨2027, 10, 15⟩ = some .nein ∧
    Aufloesung19.rechtzeitig34 ⟨2027, 6, 30⟩ ⟨2027, 10, 15⟩ = some .ja ∧
    Aufloesung19.kuendigungsentschaedigung .ja 900000 600000 0 = some (.ja, ⟨900000, 600000⟩) := by decide +kernel

/-- **Frage:** Muss Ihnen Ihr Dienstgeber in Österreich am Ende ein Zeugnis geben, und darf darin etwas Schlechtes stehen?
    **Antwort:** Ja, ein schriftliches Zeugnis über Dauer und Art der Arbeit, wenn Sie es verlangen. Eintragungen, die Ihnen eine neue Stelle erschweren, sind unzulässig. Ob eine bestimmte Formulierung das tut, ist im Einzelfall zu beurteilen. -/
theorem frage_zeugnis :
    Zeugnis39.zeugnis39 true .beiBeendigung = some .nichtGeregelt ∧ Zeugnis39.zeugnis39 false .beiBeendigung = none ∧
    Zeugnis39.eintragung39 .ja = .nein ∧ Zeugnis39.eintragung39 .offen = .offen := by decide

/-- **Frage:** Sie arbeiten in Österreich gegen Provision, und Ihre Kundschaft hat erst die Hälfte bezahlt. Bekommen Sie schon die ganze Provision?
    **Antwort:** Nein, nicht ohne andere Vereinbarung: Bei Verkäufen steht Ihnen die Provision nur für das zu, was schon bezahlt ist. Bei anderen Geschäften entsteht sie ganz mit dem Abschluss. Bleibt die Zahlung wegen Ihres Dienstgebers aus und liegt kein wichtiger Grund bei der Kundschaft vor, können Sie die volle Provision verlangen. -/
theorem frage_provision :
    Provision10.provisionErworben true false .verkauf 50 1000000 500000 = some 25000 ∧
    Provision10.provisionErworben true false .anderes 50 1000000 500000 = some 50000 ∧
    Provision10.volleProvisionAbs3 50 1000000 .ja .nein = some (.ja, 50000) ∧
    Provision10.volleProvisionAbs3 50 1000000 .ja .ja = none := by decide

end AustrianLawLean.Fragen.AngestellteProvisionUndZeugnis
