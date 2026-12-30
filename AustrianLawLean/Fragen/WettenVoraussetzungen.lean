import AustrianLawLean.KrntTBWG.Voraussetzungen
import AustrianLawLean.KrntTBWG.Terminals
import AustrianLawLean.BgldWettGebG.Voraussetzungen

/-!
# Fragen: Wettbüros in Kärnten und im Burgenland, Zulassung, Terminals, Strafen

Beispielfragen an die Module `KrntTBWG.Voraussetzungen`, `KrntTBWG.Terminals` und `BgldWettGebG.Voraussetzungen`.
Die Antworten gelten für die Fassung am 29. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenVoraussetzungen

open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.KrntTBWG.Voraussetzungen AustrianLawLean.KrntTBWG.Terminals AustrianLawLean.BgldWettGebG.Voraussetzungen

/-! ## Kärnten -/

/-- **Frage:** Sie wollen in Kärnten ein Wettbüro eröffnen, haben die Handelsakademie abgeschlossen und noch nie in einem
    Wettbüro gearbeitet. Reicht die Ausbildung? **Antwort:** Ja, für die fachliche Befähigung brauchen Sie dann keine
    Praxis. Die anderen Voraussetzungen der Bewilligung müssen zusätzlich erfüllt sein (§ 6 K-TBWG). -/
theorem frage_kaernten_handelsakademie :
    befaehigt ⟨2026, 12, 29⟩ (some .wirtschaftsstudiumOderHak) 0 .nein .nein = some .ja := by decide

/-- **Frage:** Sie haben in Kärnten eine Lehre im Handel abgeschlossen und elf Monate in einem Wettbüro gearbeitet. Genügt
    das für die fachliche Befähigung? **Antwort:** Nein, mit Lehrabschluss braucht es mindestens ein Jahr. Anders ist es nur, wenn Ihre
    Qualifikation nach dem Kärntner Berufsqualifikationen-Anerkennungsgesetz anerkannt wurde (§ 6 K-TBWG). -/
theorem frage_kaernten_lehre :
    befaehigt ⟨2026, 12, 29⟩ (some .lehrabschlussHandel) 11 .ja .nein = some .nein := by decide

/-- **Frage:** Sie wurden in Kärnten zweimal wegen Verstößen gegen das Wettengesetz bestraft, zuletzt 2026. Gelten Sie
    deshalb schon als nicht zuverlässig? **Antwort:** Nein, nicht allein wegen der Zahl der Strafen: Dafür braucht es mehr
    als zwei. Die Behörde kann die Strafen aber als Zweifel an Ihrer Zuverlässigkeit werten (§ 4 K-TBWG). -/
theorem frage_kaernten_zwei_strafen :
    mehrAlsZweimal ⟨2026, 12, 29⟩ [⟨2025, 1, 10⟩, ⟨2026, 1, 10⟩] = some .nein := by decide

/-- **Frage:** Ihre Bankbestätigung für das Wettbüro in Kärnten läuft am 31. März 2026 aus und Sie haben sie nicht
    erneuert. Haben Sie die Bewilligung am 1. April noch? **Antwort:** Nein, sie ist mit dem Auslaufen der Bestätigung
    erloschen (§ 5 Abs 2 K-TBWG). -/
theorem frage_kaernten_bestaetigung :
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ none = some .ja := by decide

/-- **Frage:** Sie sind ein Wettunternehmen mit Bewilligung in Kärnten und haben am 1. Juni 2026 ein Wettterminal für Ihren
    bewilligten festen Standort vollständig angezeigt. Bis 14. Juli haben Sie nichts von der Landesregierung gehört. Gilt es als
    genehmigt? **Antwort:** Ja, nach sechs Wochen ohne Untersagung und ohne Mitteilung einer Fristverlängerung gilt die Genehmigung
    als erteilt. Anders ist es, wenn eine Untersagung wegen eines von Ihnen zu vertretenden Umstands nicht rechtzeitig zugestellt
    werden konnte. Aufstellen dürfen Sie Terminals nur am bewilligten Standort (§ 9a Abs 2 und 5 K-TBWG). -/
theorem frage_kaernten_terminal :
    genehmigt kalender2026 ⟨2026, 7, 14⟩ muster = some .ja := by decide +kernel

/-- **Frage:** Kann in Kärnten ein Verstoß gegen die Geldwäschepflichten eines Wettunternehmens vom März 2024 im Jahr 2026
    noch verfolgt werden, wenn bisher niemand etwas unternommen hat? **Antwort:** Ja, die Behörde hat dafür drei Jahre
    statt eines Jahres Zeit (§ 12g K-TBWG). -/
theorem frage_kaernten_geldwaesche_verjaehrung :
    verfolgungsEnde kalender2026 { abgeschlossen := ⟨2024, 3, 15⟩ } true = some (AustrianLawLean.AVG.Fristen.tagNr 2027 3 15) := by
  decide +kernel

/-! ## Burgenland -/

/-- **Frage:** Dürfen Sie im Burgenland in Ihrem Gasthaus einen Wettannehmer ohne Bewilligung dulden? **Antwort:** Nein,
    dafür droht eine Geldstrafe bis 2 180 Euro (§ 2 des Wettgesetzes von 1919). -/
theorem frage_bgld_dulden :
    geldstrafeHoechstbetrag ⟨2026, 12, 29⟩ = some 2180 ∧ arrestDroht ⟨2026, 12, 29⟩ .dulden = some .nein := by
  decide

/-- **Frage:** Kann jemand im Burgenland für Wetten ohne Bewilligung wirklich sechs Monate Arrest bekommen?
    **Antwort:** Nein. Das Gesetz von 1919 nennt bis zu sechs Monate, das Verwaltungsstrafrecht lässt aber höchstens sechs
    Wochen zu. Unter 16 gibt es gar keinen Arrest, mit 16 oder 17 höchstens zwei Wochen und nur aus besonderen Gründen
    (§§ 12 Abs 1 und 58 Abs 2 VStG, § 2 Abs 1 des Wettgesetzes von 1919). -/
theorem frage_bgld_arrest :
    arrestZulaessig ⟨2026, 12, 29⟩ .wetten 180 .ja .ja .nein .erwachsen .ja = some .nein ∧
    arrestZulaessig ⟨2026, 12, 29⟩ .wetten 3 .ja .ja .nein .unter16 .ja = some .nein ∧
    arrestZulaessig ⟨2026, 12, 29⟩ .wetten 14 .ja .nein .nein .ab16 .ja = some .ja ∧
    arrestZulaessig ⟨2026, 12, 29⟩ .wetten 14 .ja .nein .nein .ab16 .nein = some .nein ∧
    arrestZulaessig ⟨2026, 12, 29⟩ .wetten 15 .ja .ja .ja .ab16 .ja = some .nein := by decide

/-- **Frage:** Ihr Wettbüro im Burgenland hat eine Bewilligung und die Geldwäschemeldestelle am Freitag, dem 29. Mai 2026, um eine
    Äußerung zu einer Auszahlung gebeten. Bis Montag hören Sie nichts. Dürfen Sie das Geld am Dienstag auszahlen?
    **Antwort:** Ja, wenn Sie weder Verdacht noch berechtigten Grund zur Annahme noch Zweifel haben und die Meldestelle das
    Unterbleiben nicht angeordnet hat. Haben Sie Verdacht oder Zweifel, ist das offen: Bis Montagabend dürfen Sie dann nicht zahlen,
    außer beim Verdacht ist das Unterlassen nicht möglich oder würde die Verfolgung behindern. Bei Verdacht müssen Sie außerdem
    unverzüglich melden (§ 2h Abs 1 des Wettgesetzes von 1919). -/
theorem frage_bgld_meldestelle :
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false true .nein .nein .nein = some .ja ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false true .ja .nein .nein = some .offen ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false true .nein .ja .nein = some .offen ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ false false true .ja .nein .nein = some .nein ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ false false true .nein .ja .nein = some .nein ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false true true .nein .nein .nein = some .nein := by decide

/-- **Frage:** Muss ein Wettbüro mit Bewilligung im Burgenland die Belege zu einer einzelnen Wette mindestens fünf Jahre aufbewahren?
    **Antwort:** Ja, fünf Jahre ab dem Ende der Geschäftsbeziehung oder ab der einzelnen Wette (§ 2h Abs 6 des Wettgesetzes
    von 1919). -/
theorem frage_bgld_aufbewahrung :
    aufzubewahren ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧ aufzubewahren ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false := by
  decide

end AustrianLawLean.Fragen.WettenVoraussetzungen
