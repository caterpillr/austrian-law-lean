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
    **Antwort:** Ja. Bis zur Geringfügigkeitsgrenze (2026: 551,10 Euro im Monat) geht das immer. Darüber dürfen Sie mit Ihrem
    Arbeitgeber höchstens 13 Wochen im Jahr vereinbaren, bei Karenz nur in einem Teil des Jahres entsprechend weniger. Achtung:
    Beim Kinderbetreuungsgeld gelten eigene Zuverdienstgrenzen, die Sie vorher prüfen sollten. -/
theorem frage_karenz_dazuverdienen :
    nebenbeiErlaubt 55110 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 365 = some .ja ∧
    nebenbeiErlaubt 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 91 = some .ja ∧
    nebenbeiErlaubt 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 365 365 92 = some .nein ∧
    nebenbeiErlaubt 100000 AustrianLawLean.ASVG.Pflichtversicherung.grenze2026 false false 183 365 50 = some .nein := by
  decide +kernel

/-- **Frage:** Mein Kind kam 2025 zur Welt. Zählt die Karenz für den Urlaub und die Gehaltsstufe?
    **Antwort:** Für die Gehaltsstufe und alles andere, das von der Dienstzeit abhängt, ja: die ganze Karenz zählt. Beim Urlaub
    wird das Jahr, in dem Sie in Karenz waren, aber gekürzt: Aus 30 Werktagen werden bei einem halben Jahr Karenz 16. Verbrauchter
    Urlaub wird davon abgezogen. -/
theorem frage_karenz_zaehlt :
    angerechneteMonate ⟨2025, 1, 1⟩ .sonstiger false 22 0 = some 22 ∧ urlaubWerktage 30 182 365 0 = some 16 ∧
    urlaubWerktage 30 182 365 10 = some 6 := by
  decide +kernel

/-- **Frage:** Mein Chef antwortet nicht auf meine Elternteilzeit. Darf ich einfach anfangen?
    **Antwort:** Nicht sofort. Haben Sie einen Anspruch darauf, warten Sie vier Wochen ab Ihrer Ankündigung und dann weitere zwei.
    Stellt Ihr Arbeitgeber in dieser Zeit keinen Antrag beim Gericht, dürfen Sie zu Ihren Bedingungen beginnen, aber nicht vor
    Ihrem angekündigten Termin. Ohne Anspruch (nur Vereinbarung) brauchen Sie seine Zustimmung oder ein Urteil. -/
theorem frage_chef_antwortet_nicht :
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ false none = some .warten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false none = some .antreten ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .offen = .offen := by
  decide +kernel

/-- **Frage:** Wir haben ein fünfjähriges Pflegekind aufgenommen. Bekomme ich Karenz?
    **Antwort:** Ja, sechs Monate, wenn das Kind bei Ihnen wohnt und Sie für die Pflege kein Entgelt bekommen. Die Karenz beginnt
    mit der Aufnahme oder nach der Karenz des anderen Elternteils. Sagen Sie Ihrem Arbeitgeber zugleich mit der Meldung, dass Sie
    Karenz wollen. -/
theorem frage_pflegekind_fuenf :
    anspruchKarenz ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ .pflegeUnentgeltlich true = some .ja ∧
    stufe ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some .zweiBisSieben ∧
    rahmen .zweiBisSieben ⟨2026, 3, 2⟩ false false = .genauBis ⟨2026, 9, 1⟩ ∧
    mitteilungErsetztMeldung true true = true ∧ mitteilungErsetztMeldung true false = false := by
  decide +kernel

/-- **Frage:** Meine Karenz geht bis 31. 12. 2026. Ich will nicht zurück. Bis wann muss ich kündigen?
    **Antwort:** Spätestens am 30. 9. 2026, drei Monate vor dem Ende: So lange können Sie nach dem Mutterschutzgesetz
    vorzeitig austreten. Am 1. 10. ist es nach dem Wortlaut offen, ab 2. 10. zu spät. Bei einer Karenz unter drei Monaten reichen zwei Monate vor dem
    Ende. Der Austritt kann Ansprüche wie Abfertigung berühren, lassen Sie das vorher prüfen. -/
theorem frage_nicht_zurueck :
    austrittKarenz .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    austrittKarenz .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 10, 1⟩ = some .offen ∧
    austrittKarenz .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 10, 2⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KarenzUndElternteilzeit
