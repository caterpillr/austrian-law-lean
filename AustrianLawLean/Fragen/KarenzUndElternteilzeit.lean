import AustrianLawLean.MSchG.AdoptionKarenzRechte15c
import AustrianLawLean.MSchG.KarenzErsatzAustritt15m
import AustrianLawLean.MSchG.TeilzeitVerfahren15k

/-!
# Fragen: Karenz und Elternteilzeit (§§ 15c, 15e, 15f, 15k, 15r MSchG)

Keine Rechtsauskunft. Siehe README. Die Antworten gelten für Mütter in einem Arbeitsverhältnis nach dem Mutterschutzgesetz
und nur nach den genannten Modulen.
-/

namespace AustrianLawLean.Fragen.KarenzUndElternteilzeit

open AustrianLawLean.MSchG.AdoptionKarenzRechte15c
open AustrianLawLean.MSchG.TeilzeitVerfahren15k
open AustrianLawLean.MSchG.KarenzErsatzAustritt15m

/-- **Frage:** Darf ich in der Karenz bei meinem Chef etwas dazuverdienen?
    **Antwort:** Ja, wenn Ihr Arbeitgeber mitmacht. Bis zur Geringfügigkeitsgrenze (2026: 551,10 Euro im Monat) ist das erlaubt.
    Darüber dürfen Sie höchstens 13 Wochen im Jahr vereinbaren, bei Karenz nur in einem Teil des Jahres entsprechend weniger.
    Den Zeitpunkt vereinbaren Sie vor jedem Einsatz. Beim Kinderbetreuungsgeld gelten eigene Zuverdienstgrenzen, die Sie vorher
    prüfen sollten. -/
theorem frage_karenz_dazuverdienen :
    nebenbeiErlaubt 55110 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 365 = some .ja ∧
    nebenbeiErlaubt 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 91 = some .ja ∧
    nebenbeiErlaubt 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 92 = some .nein ∧
    nebenbeiErlaubt 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 183 365 50 = some .nein := by
  decide +kernel

/-- **Frage:** Mein Kind kam 2025 zur Welt. Zählt die Karenz für den Urlaub und die Gehaltsstufe?
    **Antwort:** Ja für die Gehaltsstufe und alles andere, das von der Dienstzeit abhängt: Die ganze Karenz zählt. Beim Urlaub
    wird das Jahr mit Karenz aber gekürzt. Aus 30 Werktagen werden bei einem halben Jahr Karenz etwa 15 oder 16. Verbrauchter
    Urlaub wird davon abgezogen. -/
theorem frage_karenz_zaehlt :
    angerechneteMonate ⟨2025, 1, 1⟩ none .sonstiger false 22 0 = some 22 ∧ urlaubWerktage 30 182 365 0 = some 16 ∧
    urlaubWerktage 30 184 365 0 = some 15 ∧ urlaubWerktage 30 182 365 10 = some 6 := by
  decide +kernel

/-- **Frage:** Mein Chef antwortet nicht auf meine Elternteilzeit. Darf ich einfach anfangen?
    **Antwort:** Nicht sofort. Haben Sie einen Anspruch, warten Sie vier Wochen ab Ihrer Ankündigung und dann noch zwei.
    Stellt Ihr Arbeitgeber in dieser Zeit keinen Antrag beim Gericht, dürfen Sie zu Ihren Bedingungen beginnen, aber nicht vor
    Ihrem angekündigten Tag. Ohne Anspruch brauchen Sie seine Zustimmung oder ein Urteil. -/
theorem frage_chef_antwortet_nicht :
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ false none = some .warten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false none = some .antreten ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .ja .offen = .offen := by
  decide +kernel

/-- **Frage:** Wir haben ein fünfjähriges Pflegekind aufgenommen. Bekomme ich Karenz?
    **Antwort:** Ja, sechs Monate, wenn das Kind bei Ihnen wohnt und Sie für die Pflege kein Entgelt bekommen. Die Karenz beginnt
    mit der Aufnahme oder nach der Karenz des anderen Elternteils. Sagen Sie Ihrem Arbeitgeber zugleich mit der Meldung, dass Sie
    Karenz wollen. -/
theorem frage_pflegekind_fuenf :
    anspruchKarenz ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ .pflegeUnentgeltlich true = some .ja ∧
    stufe ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some .zweiBisSieben ∧
    rahmen .zweiBisSieben ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false false = .genauBis ⟨2026, 9, 1⟩ ∧
    mitteilungErsetztMeldung true true = true ∧ mitteilungErsetztMeldung true false = false := by
  decide +kernel

/-- **Frage:** Meine Karenz geht bis 31. 12. 2026. Ich will nicht zurück. Bis wann muss ich austreten?
    **Antwort:** Am sichersten bis 30. 9. 2026, wenn Sie das besondere Austrittsrecht nach der Geburt nutzen wollen und privat
    angestellt sind. Am 1. 10. ist offen, ob das noch reicht, ab 2. 10. ist es zu spät. Normal kündigen können Sie auch später,
    mit den üblichen Fristen. Der Austritt kann Ansprüche wie die Abfertigung berühren, lassen Sie das vorher prüfen. -/
theorem frage_nicht_zurueck :
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 10, 1⟩ = some .offen ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 10, 2⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KarenzUndElternteilzeit
