import AustrianLawLean.NoeMSchLG.Karenz
import AustrianLawLean.NoeMSchLG.Teilzeit
import AustrianLawLean.NoeMSchLG.Arbeitszeit

/-!
# Fragen: Elternschutz, Karenz und Teilzeit im niederösterreichischen Landes- und Gemeindedienst

Beispielfragen an die Module `AustrianLawLean.NoeMSchLG.Arbeitszeit`, `.Karenz`, `.Teilzeit` und `AustrianLawLean.NOeVKG.Teilzeit`.
Die Antworten gelten im Modell (siehe die Dateiköpfe), für die Fassung am 29. Dezember 2026, und nur für Bedienstete, auf die die
Gesetze anwendbar sind: beim NÖ Mutterschutz-Landesgesetz also nicht für Beschäftigte in Betrieben (§ 1). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NoeElternkarenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.NoeMSchLG
open AustrianLawLean.NOeVKG.Teilzeit

/-- **Frage:** Sie sind schwanger, im Landes- oder Gemeindedienst in Niederösterreich in der Krankenpflege und nicht in einem
Betrieb tätig. Dürfen Sie bis 21 Uhr arbeiten, wenn Sie danach elf Stunden durchgehend frei haben?
**Antwort:** Ja, diese Nachtarbeitsregel steht bis 22 Uhr nicht entgegen, solange keine andere Vorschrift Nachtarbeit verbietet
(§ 5 NÖ MSchLG). Arbeiten Sie privat, gilt stattdessen das Mutterschutzgesetz (MSchG). -/
theorem frage_noeelternkarenz_nachtdienst : Arbeitszeit.nachtarbeitVerboten Arbeitszeit.musterPflege (21 * 60) = some .nein := by decide +kernel

/-- **Frage:** Sie sind schwanger, im Landes- oder Gemeindedienst in Niederösterreich und nicht in einem Betrieb tätig. Ihre
Normalarbeitszeit ist zehn Stunden am Tag. Dürfen Sie so lange arbeiten?
**Antwort:** Nein, mehr als neun Stunden am Tag und 40 in der Woche sind nicht erlaubt (§ 7 NÖ MSchLG). Arbeiten Sie privat,
gilt das Mutterschutzgesetz (MSchG). -/
theorem frage_noeelternkarenz_zehn_stunden : Arbeitszeit.arbeitszeitVerboten true 600 600 2400 = true := by decide +kernel

/-- **Frage:** Sie stillen noch, sind im Landes- oder Gemeindedienst in Niederösterreich (nicht in einem Betrieb) und arbeiten
acht Stunden. Haben Sie Anspruch auf Zeit zum Stillen?
**Antwort:** Ja, auf Ihr Verlangen 90 Minuten: zweimal 45, oder einmal 90, wenn in der Nähe keine Stillgelegenheit ist (§ 8 NÖ
MSchLG). Arbeiten Sie privat, gilt das Mutterschutzgesetz (MSchG). -/
theorem frage_noeelternkarenz_stillzeit : Arbeitszeit.stillzeitMinuten true 480 = some 90 := by decide +kernel

/-- **Frage:** Sie sind Mutter im Landes- oder Gemeindedienst in Niederösterreich (nicht in einem Betrieb) und nehmen keine Karenz.
Der Vater nimmt auch keine, arbeitet aber zwölf Monate in Teilzeit. Haben Sie selbst bis zum vierten Geburtstag Ihres Kindes
Anspruch auf Teilzeit?
**Antwort:** Nein, Ihr Anspruch endet mit dem dritten statt dem vierten Lebensjahr, weil jeder Teilzeitmonat des Vaters abgezogen
wird (§ 15f Abs 4 NÖ MSchLG). Sie müssen Ihre Arbeitszeit um mindestens zwei Fünftel herabsetzen. Arbeiten Sie privat, gilt das
Mutterschutzgesetz (MSchG). -/
theorem frage_teilzeit_vater : Teilzeit.dauerBisMonat false 12 0 0 = some 36 := by decide +kernel

/-- **Frage:** Sie sind als Vater im Landes- oder Gemeindedienst in Niederösterreich. Weder Sie noch die Mutter nehmen Karenz,
und beide arbeiten gleichzeitig in Teilzeit. Gilt Ihr Anspruch bis zum vierten Geburtstag?
**Antwort:** Nein, nur bis zum Ende des zweiten Lebensjahres. Verkürzt die Mutter ihre Teilzeit vor diesem Ende, verlängert sich
Ihr Anspruch um diese Monate (§ 11 Abs 2 NÖ Vater-Karenzurlaubsgesetz). Arbeiten Sie privat, gilt das Väter-Karenzgesetz (VKG). -/
theorem frage_gleichzeitig : anspruchBisMonat false .gleichzeitig 0 0 0 = some 24 := by decide +kernel

/-- **Frage:** Sie nehmen als Vater im Landes- oder Gemeindedienst in Niederösterreich ein zweijähriges Kind an Kindes statt an.
Steht Ihnen Karenz zu, wenn die Mutter nicht zur selben Zeit in Karenz ist?
**Antwort:** Ja, auf Ihr Verlangen sechs Monate, wenn das Kind mit Ihnen im gemeinsamen Haushalt lebt und bei der Annahme noch
nicht sieben ist (§§ 3 und 8 Abs 2 NÖ Vater-Karenzurlaubsgesetz). Gleichzeitig mit der Mutter geht es nur für einen Monat beim
ersten Wechsel. Arbeiten Sie privat, gilt das Väter-Karenzgesetz (VKG). -/
theorem frage_adoption : adoptivstufe ⟨2027, 3, 1⟩ ⟨2029, 4, 1⟩ = some .sechsMonate := by decide +kernel

/-- **Frage:** Der Vater Ihres Kindes ist im Krankenhaus und kann das Kind deshalb nicht selbst betreuen. Sie sind im Landes- oder Gemeindedienst in Niederösterreich (nicht in einem Betrieb). Bekommen Sie deshalb Karenz?
**Antwort:** Ja, auf Ihr Verlangen für die Dauer der Verhinderung, wenn das Ereignis unvorhersehbar und unabwendbar war und die
Verhinderung nicht bloß verhältnismäßig kurz ist (§ 15d NÖ MSchLG). Melden Sie Beginn und Dauer unverzüglich und weisen Sie die
Umstände nach. Arbeiten Sie privat, gilt das Mutterschutzgesetz (MSchG). -/
theorem frage_verhinderung :
    Karenz.verhinderungsAnspruch ⟨2027, 3, 1⟩ .aufenthaltInAnstaltOderPflegeeinrichtung true .ja .ja .ja = some .ja := by
  decide +kernel

/-- **Frage:** Der Vater Ihres Kindes ist ein halbes Jahr auf Dienstreise im Ausland und betreut das Kind deshalb nicht. Sie sind im Landes- oder Gemeindedienst in Niederösterreich (nicht in einem Betrieb) und verlangen Karenz. Haben Sie Anspruch wegen
Verhinderung?
**Antwort:** Das ist offen. Eine Reise steht nicht in der abschließenden Liste; in Betracht kommt nur, dass seine Betreuung
wegfällt und das unvorhersehbar und unabwendbar ist (§ 15d Abs 1 und 2 NÖ MSchLG). Arbeiten Sie privat, gilt das
Mutterschutzgesetz (MSchG). -/
theorem frage_dienstreise :
    Karenz.verhinderungsAnspruch ⟨2027, 3, 1⟩ .wegfallDesHaushaltsOderDerBetreuung true .ja .offen .ja = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.NoeElternkarenz
