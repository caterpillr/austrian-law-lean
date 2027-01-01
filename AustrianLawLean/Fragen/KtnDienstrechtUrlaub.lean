import AustrianLawLean.KtnDRG.Erholungsurlaub
import AustrianLawLean.KtnDRG.Freistellungen

/-!
# Fragen: Urlaub und Freistellungen der Kärntner Landesbeamten

Beispielfragen an die Module `KtnDRG.Erholungsurlaub` und `KtnDRG.Freistellungen` (Kärntner Dienstrechtsgesetz 1994,
Fassung am 31. Dezember 2026). Für Vertragsbedienstete des Landes gilt ein anderes Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnDienstrechtUrlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnDRG

/-- **Frage:** Sie sind Landesbeamtin in Kärnten und waren im Urlaub vier Kalendertage krank. Bekommen Sie alle vier Tage
    zurück? **Antwort:** Ja, wenn Sie nicht vorsätzlich oder grob fahrlässig krank wurden, die Meldung und den Nachweis
    erbracht haben und keine Nebenarbeit, die dem Erholungszweck widerspricht, die
    Krankheit verursacht hat. Es zählen die Stunden, die Sie laut Dienstplan an diesen
    Tagen gearbeitet hätten, bei drei Tagen dagegen nichts (§ 76 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_krank_im_urlaub :
    Erholungsurlaub.gutschrift 2027 4 32 .nein .ja .nein = some 32
      ∧ Erholungsurlaub.gutschrift 2027 3 24 .nein .ja .nein = some 0 := by decide

/-- **Frage:** Sie sind Kärntner Landesbeamter und haben Urlaub aus 2026, den Sie bis Ende 2027 nicht verbraucht haben, und Ihre
    Vorgesetzten haben Sie nie darauf hingewiesen. Ist der Urlaub weg?
    **Antwort:** Nein. Der Verfall tritt nicht ein, wenn weder Vorgesetzte noch Dienstbehörde rechtzeitig, unmissverständlich
    und nachweislich auf den Verbrauch hingewirkt haben (§ 74 Abs 2 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_urlaub_ohne_hinweis :
    Erholungsurlaub.verfallen 2026 false 0 .nein ⟨2028, 1, 1⟩ = .nein := by decide +kernel

/-- **Frage:** Sie sind Landesbeamtin in Kärnten. Müssen Sie den Urlaub aus dem Jahr 2026 bis zum 31. Dezember 2027
    verbraucht haben? **Antwort:** Ja, wenn Sie darauf hingewiesen wurden und nichts Besonderes vorliegt. Ein Jahr mehr
    gibt es etwa bei Krankheit oder aus dienstlichen Gründen, und eine Elternkarenz schiebt den Tag hinaus (§ 74 Kärntner
    Dienstrechtsgesetz). -/
theorem frage_ktn_urlaub_frist :
    Erholungsurlaub.verfallen 2026 false 0 .ja ⟨2027, 12, 31⟩ = .nein
      ∧ Erholungsurlaub.verfallen 2026 false 0 .ja ⟨2028, 1, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Ihre Schwiegermutter ist krank und wohnt nicht bei Ihnen. Bekommen Sie als Kärntner Landesbeamter für ihre
    Pflege Pflegefreistellung? **Antwort:** Nein. Schwiegereltern gelten nicht als nahe Angehörige, ohne gemeinsamen Haushalt
    gibt es sie nicht (§ 80 Abs 1 Kärntner Dienstrechtsgesetz). Für eine Sterbebegleitung können Sie aber
    Familienhospizfreistellung verlangen (§ 79b). -/
theorem frage_ktn_schwiegermutter :
    Freistellungen.pflegeKreisLitA ⟨2027, 1, 5⟩ .sonstige false false = some false := by decide

/-- **Frage:** Ihre Partnerin bekommt in Kärnten ein Kind und Sie sind Landesbeamtin. Haben Sie Anspruch auf Frühkarenz?
    **Antwort:** Ja, bis zu 31 Tage bis zum Ende des dritten Lebensmonats des Kindes, wenn Sie in Ehe, eingetragener Partnerschaft
    oder Lebensgemeinschaft leben und mit Partnerin und Kind zusammenwohnen. Das gilt für Geburten ab 1. Dezember 2025; für
    frühere Geburten ist es offen (§ 79c Abs 2a Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_fruehkarenz_partnerin :
    Freistellungen.fruehHoechstTage .mitPartnerin ⟨2027, 3, 10⟩ = some 31
      ∧ Freistellungen.imDrittenMonat ⟨2027, 3, 10⟩ ⟨2027, 6, 9⟩ = .ja
      ∧ Freistellungen.fruehHoechstTage .mitPartnerin ⟨2025, 11, 30⟩ = none := by decide +kernel

/-- **Frage:** Sie wollen in Kärnten als Landesbeamter ein Sabbatical mit vier Jahren Rahmenzeit. Dürfen Sie die freie Zeit
    gleich am Anfang nehmen? **Antwort:** Nein. Bei vier oder fünf Jahren Rahmenzeit müssen Sie zuerst zwei Jahre Dienst
    geleistet haben, bei zwei oder drei Jahren eines (§ 82 Abs 3 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_sabbatical_beginn :
    Freistellungen.freistellungAb ⟨2027, 1, 1⟩ false 4 = some ⟨2029, 1, 1⟩
      ∧ Freistellungen.freistellungAb ⟨2027, 1, 1⟩ false 2 = some ⟨2028, 1, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.KtnDienstrechtUrlaub
