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

/-- **Frage:** Sie gehen Ende Juni, Ihr Weihnachtsgeld ist erst im November fällig. Bekommen Sie davon etwas?
    **Antwort:** Ja, anteilig, wenn Ihnen ein Weihnachtsgeld nach Vertrag oder Kollektivvertrag überhaupt zusteht. Bei 2 400 € für das Kalenderjahr
    sind das nach sechs von zwölf Monaten 1 200 €. Das Angestelltengesetz selbst gibt keinen Anspruch auf Weihnachtsgeld. Ob nach Monaten oder Tagen
    gerechnet wird, legt es nicht fest. -/
theorem frage_weihnachtsgeld :
    Provision10.anteil true false 240000 12 6 0 = some 120000 ∧ Provision10.anteil false false 240000 12 6 0 = none ∧
    Provision10.anteil true false 240000 365 181 0 = some 119013 := by decide

/-- **Frage:** Dürfen Sie neben Ihrer Anstellung ein eigenes Geschäft betreiben?
    **Antwort:** Nicht unbedingt: Ohne Bewilligung Ihres Dienstgebers dürfen Sie als Angestellte nach § 1 kein selbständiges kaufmännisches Unternehmen
    betreiben, gleich in welcher Branche. Handelsgeschäfte sind Ihnen nur im Geschäftszweig des Dienstgebers verboten. Mit Bewilligung ist beides erlaubt.
    Eine zweite Anstellung fällt nicht darunter, für sie gilt § 2i AVRAG. -/
theorem frage_eigenes_geschaeft :
    Pflichten6.verbot7 true false .eigenesKaufmaennischesUnternehmen = .verboten ∧
    Pflichten6.verbot7 true true .eigenesKaufmaennischesUnternehmen = .bewilligt ∧
    Pflichten6.verbot7 true false .handelsgeschaeftAusserhalbZweig = .nichtVonSieben ∧
    Pflichten6.verbot7 true false .weiteresArbeitsverhaeltnis = .nachAvrag2i := by decide

/-- **Frage:** Sie wurden am 1. März 2027 fristlos entlassen, ein Teil Ihres Anspruchs wird erst am 30. Juni fällig. Ist eine Klage am 15. Oktober 2027 noch rechtzeitig?
    **Antwort:** Nicht unbedingt. Nach dem Wortlaut des § 34 laufen die sechs Monate ab der Entlassung, dann ist es zu spät. Nach der Rechtsprechung
    beginnt die Frist bei später fälligen Ansprüchen erst mit der Fälligkeit, dann ist die Klage rechtzeitig. Klagen Sie deshalb innerhalb von sechs Monaten ab der Entlassung. -/
theorem frage_klagefrist :
    Aufloesung19.rechtzeitig34 ⟨2027, 3, 1⟩ ⟨2027, 10, 15⟩ = some .nein ∧
    Aufloesung19.rechtzeitig34 ⟨2027, 6, 30⟩ ⟨2027, 10, 15⟩ = some .ja := by decide +kernel

/-- **Frage:** Muss Ihnen Ihr Dienstgeber am Ende ein Zeugnis geben, und darf darin etwas Schlechtes stehen?
    **Antwort:** Ja, ein schriftliches Zeugnis über Dauer und Art der Arbeit, wenn Sie es verlangen. Eintragungen, die Ihnen eine neue Stelle erschweren,
    sind unzulässig. Ob eine bestimmte Formulierung das tut, ist im Einzelfall zu beurteilen. -/
theorem frage_zeugnis :
    Zeugnis39.zeugnis39 true .beiBeendigung = some .nichtGeregelt ∧ Zeugnis39.zeugnis39 false .beiBeendigung = none ∧
    Zeugnis39.eintragung39 .ja = .nein ∧ Zeugnis39.eintragung39 .offen = .offen := by decide

/-- **Frage:** Ihre Kundschaft hat nur die Hälfte bezahlt. Bekommen Sie trotzdem die ganze Provision?
    **Antwort:** Nicht unbedingt: Bei Verkäufen ist die Provision mangels anderer Vereinbarung nur nach dem eingegangenen Betrag erworben, bei der Hälfte
    also zur Hälfte. Bleibt die Zahlung wegen Ihres Dienstgebers aus, ohne dass bei der Kundschaft wichtige Gründe vorliegen, können Sie die volle
    Provision verlangen. -/
theorem frage_provision :
    Provision10.provisionErworben false .verkauf 50 1000000 500000 = some 25000 ∧
    Provision10.volleProvisionAbs3 50 1000000 true false = some 50000 ∧
    Provision10.volleProvisionAbs3 50 1000000 true true = none := by decide

end AustrianLawLean.Fragen.AngestellteProvisionUndZeugnis
