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

/-- **Frage:** Sie sind schwanger und arbeiten in Niederösterreich im Landesdienst in der Krankenpflege, nicht in einem Betrieb. Dürfen Sie bis 21 Uhr arbeiten,
wenn Sie danach elf Stunden durchgehend frei haben?
**Antwort:** Ja, die Nachtarbeitsregel dieses Gesetzes steht bis 22 Uhr nicht entgegen, wenn keine andere Vorschrift Nachtarbeit
verbietet (§ 5 NÖ MSchLG). -/
theorem frage_noeelternkarenz_nachtdienst : Arbeitszeit.nachtarbeitVerboten Arbeitszeit.musterPflege (21 * 60) = some .nein := by decide +kernel

/-- **Frage:** Sie sind schwanger, im Landesdienst in Niederösterreich, und Ihre Normalarbeitszeit ist zehn Stunden am Tag. Dürfen Sie
so lange arbeiten?
**Antwort:** Nein, mehr als neun Stunden am Tag und 40 in der Woche sind nicht erlaubt (§ 7 NÖ MSchLG). -/
theorem frage_noeelternkarenz_zehn_stunden : Arbeitszeit.arbeitszeitVerboten true 600 600 2400 = true := by decide +kernel

/-- **Frage:** Sie stillen noch und arbeiten in Niederösterreich im Landesdienst acht Stunden. Haben Sie Anspruch auf Zeit zum Stillen?
**Antwort:** Ja, Sie haben Anspruch: auf Verlangen zweimal 45 Minuten, oder einmal 90 Minuten, wenn in der Nähe keine
Stillgelegenheit ist (§ 8 NÖ MSchLG). -/
theorem frage_noeelternkarenz_stillzeit : Arbeitszeit.stillzeitMinuten true 480 = some 90 := by decide +kernel

/-- **Frage:** Sie nehmen in Niederösterreich als Mutter im Landesdienst keinen Karenzurlaub. Der Vater nimmt auch keinen,
sondern arbeitet ein Jahr lang gleichzeitig mit Ihnen in Teilzeit. Haben Sie selbst bis zum vierten Geburtstag Ihres Kindes Teilzeitanspruch?
**Antwort:** Nein, die Teilzeit des Vaters wird abgezogen: statt bis zum Ende des vierten nur bis zum Ende des dritten Lebensjahres,
wenn er zwölf Monate Teilzeit nimmt (§ 15f Abs 4 NÖ MSchLG). -/
theorem frage_teilzeit_vater : Teilzeit.dauerBisMonat false 12 0 0 = some 36 := by decide +kernel

/-- **Frage:** Weder Sie als Vater noch die Mutter nehmen Karenz, und beide arbeiten in Niederösterreich gleichzeitig in Teilzeit. Gilt
Ihr Anspruch bis zum vierten Geburtstag?
**Antwort:** Nein, dann nur bis zum Ende des zweiten Lebensjahres; verkürzt die Mutter ihre Teilzeit, verlängert er sich (§ 11
Abs 2 NÖ Vater-Karenzurlaubsgesetz). -/
theorem frage_gleichzeitig : anspruchBisMonat false .gleichzeitig 0 0 0 = some 24 := by decide +kernel

/-- **Frage:** Sie nehmen in Niederösterreich ein zweijähriges Kind als Adoptivvater im Landesdienst an. Steht Ihnen Karenz zu?
**Antwort:** Ja, auf Ihr Verlangen sechs Monate, wenn Sie mit dem Kind im gemeinsamen Haushalt leben und es bei der Annahme noch nicht
sieben Jahre alt ist (§§ 3 und 8 Abs 2 NÖ Vater-Karenzurlaubsgesetz). -/
theorem frage_adoption : adoptivstufe ⟨2027, 3, 1⟩ ⟨2029, 4, 1⟩ = some .sechsMonate := by decide +kernel

/-- **Frage:** Der Vater Ihres Kindes ist im Krankenhaus, und Sie arbeiten in Niederösterreich im Landesdienst. Bekommen Sie deshalb
Karenzurlaub?
**Antwort:** Ja, wenn der Aufenthalt unvorhersehbar und unabwendbar war und die Verhinderung nicht bloß verhältnismäßig kurz ist,
für ihre Dauer (§ 15d NÖ MSchLG). -/
theorem frage_verhinderung : Karenz.verhinderungsAnspruch ⟨2027, 3, 1⟩ .aufenthaltInAnstaltOderPflegeeinrichtung .ja .ja = some .ja := by
  decide +kernel

/-- **Frage:** Der Vater Ihres Kindes ist für ein halbes Jahr auf Dienstreise im Ausland. Haben Sie in Niederösterreich im Landesdienst
deshalb Anspruch auf Karenzurlaub wegen Verhinderung?
**Antwort:** Das ist offen: Eine Reise steht nicht in der abschließenden Liste; in Betracht kommt nur, dass dadurch seine Betreuung
des Kindes wegfällt und das unvorhersehbar und unabwendbar ist (§ 15d Abs 1 und 2 NÖ MSchLG). -/
theorem frage_dienstreise : Karenz.verhinderungsAnspruch ⟨2027, 3, 1⟩ .wegfallDesHaushaltsOderDerBetreuung .offen .ja = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.NoeElternkarenz
