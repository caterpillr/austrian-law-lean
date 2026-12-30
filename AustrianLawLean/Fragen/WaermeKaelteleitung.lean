import AustrianLawLean.WKLAG.Foerderhoehe
import AustrianLawLean.WKLAG.Voraussetzungen
import AustrianLawLean.WKLAG.Fristen

/-!
# Fragen: Wärme- und Kälteleitungsausbau (Bund)

Beispielfragen an die Module zum Wärme- und Kälteleitungsausbaugesetz (`WKLAG/Foerderhoehe.lean`,
`WKLAG/Voraussetzungen.lean`, `WKLAG/Fristen.lean`). Die Antworten gelten im Modell, mit den Beträgen und Daten des Beispiels,
und für die Fassungen seit 2014 beziehungsweise 2021 (siehe die Geltungsbeginn-Abschnitte der Module). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.WaermeKaelteleitung

/-! ## Förderhöhe -/

open AustrianLawLean.WKLAG.Foerderhoehe AustrianLawLean.Grundlagen.Wertung in
/-- **Frage:** In Österreich baue ich außerhalb eines Sanierungsgebiets ein Fernwärmenetz mit 1 Megawatt Anschlusswert. Die Gesamtkosten betragen 100 000 Euro, davon sind 40 000 Euro umweltrelevante Mehrkosten. Darf mir das Bundesministerium 35 000 Euro Förderung zusagen?
    **Antwort:** Nein. Außerhalb eines Sanierungsgebiets darf die Förderung höchstens 50 vH der umweltrelevanten Mehrkosten betragen (§ 5 Abs 2), also höchstens 20 000 Euro. Die Grenze von 35 vH der Gesamtkosten (35 000 Euro) wäre eingehalten, die Mehrkostengrenze nicht. Im Sanierungsgebiet wäre die Antwort offen (§ 6 Abs 2 Z 1). Für Ansuchen nach dem 31. Dezember 2020 gibt es außerdem keine Fördermittel (§ 15 Abs 4). -/
theorem frage_foerderhoehe :
    hoechstgrenzenW false 3500000 10000000 4000000 1000 false = .nein ∧
    hoechstgrenzenW true 3500000 10000000 4000000 1000 false = .offen := by
  decide

/-! ## Voraussetzungen -/

open AustrianLawLean.WKLAG.Voraussetzungen in
/-- **Frage:** In Österreich habe ich am 1. Jänner 2008 mit dem Bau meiner Fernwärmeleitung begonnen. Kann ich dafür eine Förderung nach dem Wärme- und Kälteleitungsausbaugesetz bekommen?
    **Antwort:** Nein. Der Beginn muss nach dem 1. Jänner 2008 liegen; der 1. Jänner selbst zählt nicht (§ 2 Abs 1). -/
theorem frage_beginn :
    beginnFoerderfaehig ⟨2026, 12, 30⟩ ⟨2008, 1, 1⟩ = some false := by
  decide

open AustrianLawLean.WKLAG.Voraussetzungen in
/-- **Frage:** In Österreich will ich ein Kühlnetz errichten. 60 Prozent der Kältearbeit würden durch Kompressoren erzeugt. Kann die Kälte gefördert werden?
    **Antwort:** Nein. Kälteprojekte mit mehr als der Hälfte der Kältearbeit durch Kompressoren sind nicht förderfähig (§ 4 Abs 3). Die Grenze gilt seit 28. 7. 2021 in dieser Fassung. -/
theorem frage_kompressor :
    kompressorAnteilOk ⟨2026, 12, 30⟩ 600 1000 = some false ∧
    kompressorAnteilOk ⟨2026, 12, 30⟩ 500 1000 = some true := by
  decide

/-! ## Fristen -/

open AustrianLawLean.WKLAG.Fristen in
/-- **Frage:** In Österreich habe ich am 31. Jänner 2022 eine Förderzusage erhalten. Wann muss ich mit dem Bau beginnen, und bis wann muss ich fertig sein?
    **Antwort:** Beginnen müssen Sie spätestens am 31. Jänner 2023 (§ 8 Abs 2). Bis wann Sie fertig sein müssen, ist offen: Der Wortlaut „36 Monate danach“ kann vom Zeitpunkt der Zusage oder vom Ende der Beginnfrist zählen (bis 31. Jänner 2025 beziehungsweise 31. Jänner 2026, wegen des Wochenendes vielleicht bis 2. Februar 2026). Fertig bis zum früheren Termin reicht, wenn Sie spätestens am 31. Jänner 2023 begonnen haben. -/
theorem frage_bauzeit :
    beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 1, 31⟩ = some .ja ∧
    abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2025, 1, 31⟩ = some .ja ∧
    abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2025, 6, 1⟩ = some .offen ∧
    (wklagEnde (beginnFrist ⟨2022, 1, 31⟩)).spaet = (⟨2023, 1, 31⟩ : AustrianLawLean.Grundlagen.Datum).toTag := by
  decide

open AustrianLawLean.WKLAG.Fristen in
/-- **Frage:** In Österreich haben Sie am 31. Jänner 2022 eine Förderzusage erhalten, am 1. März 2023 mit dem Bau begonnen und sind am 1. Dezember 2024 fertig. Sind Sie noch gefördert?
    **Antwort:** Nein. Sie hätten spätestens zwölf Monate nach der Zusage beginnen müssen. Wer eine der Fristen versäumt, ist von der Förderung ausgeschlossen, auch wenn er rechtzeitig fertig ist (§ 8 Abs 2). -/
theorem frage_wklag_spaeter_beginn :
    fristenEingehalten ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 3, 1⟩ ⟨2024, 12, 1⟩ = some .nein := by
  decide

open AustrianLawLean.WKLAG.Fristen in
/-- **Frage:** In Österreich habe ich am 31. Jänner 2022 eine Förderzusage erhalten und beginne erst am 1. Februar 2023 mit dem Bau. Bin ich noch gefördert?
    **Antwort:** Nein. Der Beginn muss spätestens zwölf Monate nach der Zusage erfolgen; danach ist das Vorhaben von der Förderung ausgeschlossen (§ 8 Abs 2). -/
theorem frage_wklag_zu_spaet :
    beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 2, 1⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.WaermeKaelteleitung
