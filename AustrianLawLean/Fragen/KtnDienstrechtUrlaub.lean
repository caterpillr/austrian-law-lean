import AustrianLawLean.KtnDRG.Erholungsurlaub
import AustrianLawLean.KtnDRG.Freistellungen

/-!
# Fragen: Urlaub und Freistellungen der Kärntner Landesbeamten

Beispielfragen an die Module `KtnDRG.Erholungsurlaub` und `KtnDRG.Freistellungen` (Kärntner Dienstrechtsgesetz 1994,
Fassung am 1. Jänner 2027). Für Vertragsbedienstete des Landes gilt ein anderes Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnDienstrechtUrlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnDRG

/-- **Frage:** Sie sind Landesbeamtin in Kärnten und waren im Urlaub vier Kalendertage krank. Bekommen Sie alle vier Tage
    zurück? **Antwort:** Ja, wenn Sie nicht vorsätzlich oder grob fahrlässig krank wurden, Meldung und Nachweis erbracht haben
    und keine Nebenarbeit, die dem Erholungszweck widerspricht, die Krankheit verursacht hat. Es zählen die Stunden, die Sie an
    diesen Tagen laut Dienstplan gearbeitet hätten, bei drei Tagen dagegen nichts. Das gilt auch, wenn Sie im Urlaub länger als
    drei Tage notwendig einen kranken nahen Angehörigen pflegen und den Pflegebedarf melden und nachweisen (§ 76 Kärntner
    Dienstrechtsgesetz). -/
theorem frage_ktn_krank_im_urlaub :
    Erholungsurlaub.gutschrift 2027 4 32 .nein .ja .nein = some 32
      ∧ Erholungsurlaub.gutschrift 2027 3 24 .nein .ja .nein = some 0
      ∧ Erholungsurlaub.gutschriftPflege 2027 4 32 .geradeLinie false .ja .nein .ja = some 32 := by decide

/-- **Frage:** Sie sind Landesbeamtin in Kärnten. Ist Ihr Urlaub aus 2026 weg, wenn Sie ihn bis 31. Dezember 2027 nicht
    verbraucht haben? **Antwort:** Nur, wenn Vorgesetzte oder Dienstbehörde Sie rechtzeitig, unmissverständlich und
    nachweislich zum Verbrauch angehalten haben. Sonst verfällt er nicht. Ein Jahr mehr gibt es, wenn es aus dienstlichen
    Gründen, wegen Krankheit, Unfall, Gebrechen oder Beschäftigungsverbot nicht ging, und eine Elternkarenz schiebt den Tag
    hinaus (§ 74 Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_urlaub_frist :
    Erholungsurlaub.verfallen 2026 false 0 .nein ⟨2028, 1, 1⟩ = .nein
      ∧ Erholungsurlaub.verfallen 2026 false 0 .ja ⟨2027, 12, 31⟩ = .nein
      ∧ Erholungsurlaub.verfallen 2026 false 0 .ja ⟨2028, 1, 1⟩ = .ja
      ∧ Erholungsurlaub.verfallen 2026 true 0 .ja ⟨2028, 1, 1⟩ = .nein := by decide +kernel

/-- **Frage:** Ihre Schwiegermutter ist krank und wohnt nicht bei Ihnen. Bekommen Sie als Kärntner Landesbeamter für ihre
    Pflege Pflegefreistellung? **Antwort:** Nein. Schwiegereltern gelten nicht als nahe Angehörige, ohne gemeinsamen Haushalt
    gibt es die Freistellung nicht (§ 80 Abs 1 Kärntner Dienstrechtsgesetz). Möglich sein kann aber ein unbezahlter
    Karenzurlaub zur Pflege ab Pflegegeld der Stufe 3, bei Demenz ab Stufe 1 (§ 79a), und für eine Sterbebegleitung die
    Familienhospizfreistellung (§ 79b). -/
theorem frage_ktn_schwiegermutter :
    Freistellungen.pflegeKreisLitA ⟨2027, 1, 5⟩ .sonstige false false = some false := by decide

/-- **Frage:** Ihre Partnerin bekommt in Kärnten ein Kind und Sie sind Landesbeamtin. Haben Sie Anspruch auf Frühkarenz?
    **Antwort:** Ja, bis zu 31 Tage ohne Bezüge bis zum Ende des dritten Lebensmonats des Kindes, wenn Sie in Ehe,
    eingetragener Partnerschaft oder Lebensgemeinschaft leben und mit Partnerin und Kind zusammenwohnen. Sie müssen Beginn und
    Dauer spätestens vier Wochen vor dem Antritt melden, und es geht nur einmal und in einem Stück. Für Geburten vor dem
    1. Dezember 2025 ist es offen (§ 79c Kärntner Dienstrechtsgesetz). -/
theorem frage_ktn_fruehkarenz_partnerin :
    Freistellungen.fruehHoechstTage .mitPartnerin ⟨2027, 3, 10⟩ = some 31
      ∧ Freistellungen.imDrittenMonat ⟨2027, 3, 10⟩ ⟨2027, 6, 9⟩ = .ja
      ∧ Freistellungen.fruehAusmassEingehalten .mitPartnerin ⟨2027, 3, 10⟩ 31 true = some false
      ∧ Freistellungen.meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ false = some .ja
      ∧ Freistellungen.meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 29⟩ false = some .nein
      ∧ Freistellungen.fruehHoechstTage .mitPartnerin ⟨2025, 11, 30⟩ = none := by decide +kernel

/-- **Frage:** Sie wollen in Kärnten als Landesbeamter ein Sabbatical mit vier Jahren Rahmenzeit. Dürfen Sie die freie Zeit
    gleich am Anfang nehmen? **Antwort:** Nein. Bei vier oder fünf Jahren Rahmenzeit müssen Sie zuerst zwei Jahre Dienst
    geleistet haben, bei zwei oder drei Jahren eines (§ 82 Abs 3 Kärntner Dienstrechtsgesetz). Anders, wenn Sie durch
    Erklärung nach § 15b ausscheiden und vor dem 31. März 1966 geboren sind: Dann ist die Rahmenzeit ein Jahr, und die sechs
    freien Monate beginnen nach sechs Monaten Dienst. -/
theorem frage_ktn_sabbatical_beginn :
    Freistellungen.freistellungAb ⟨2027, 1, 1⟩ false 4 = some ⟨2029, 1, 1⟩
      ∧ Freistellungen.freistellungAb ⟨2027, 1, 1⟩ false 2 = some ⟨2028, 1, 1⟩
      ∧ Freistellungen.freistellungAb ⟨2027, 1, 1⟩ true 1 = some ⟨2027, 7, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.KtnDienstrechtUrlaub
