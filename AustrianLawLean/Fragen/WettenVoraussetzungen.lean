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
    Praxis. Die anderen Voraussetzungen müssen zusätzlich erfüllt sein (§ 6 K-TBWG). -/
theorem frage_kaernten_handelsakademie :
    befaehigt ⟨2026, 12, 29⟩ (some .wirtschaftsstudiumOderHak) 0 .nein .nein = some .ja := by decide

/-- **Frage:** Sie haben in Kärnten eine Lehre im Handel abgeschlossen und elf Monate in einem Wettbüro gearbeitet. Genügt
    das für die fachliche Befähigung? **Antwort:** Nein, mit Lehrabschluss braucht es mindestens ein Jahr (§ 6 K-TBWG). -/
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

/-- **Frage:** Sie haben in Kärnten am 1. Juni 2026 ein Wettterminal vollständig angezeigt und bis 14. Juli nichts von der
    Landesregierung gehört. Dürfen Sie es als genehmigt ansehen? **Antwort:** Ja, nach sechs Wochen gilt die Genehmigung
    als erteilt, außer eine Untersagung konnte aus Ihrem Verschulden nicht zugestellt werden (§ 9a Abs 5 K-TBWG). -/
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
    geldstrafeHoechstbetrag ⟨2026, 12, 29⟩ = some 2180 ∧ arrestDroht ⟨2026, 12, 29⟩ .dulden = some false := by
  decide

/-- **Frage:** Kann jemand im Burgenland für Wetten ohne Bewilligung wirklich sechs Monate Arrest bekommen?
    **Antwort:** Nein. Das Gesetz von 1919 nennt bis zu sechs Monate, das Verwaltungsstrafrecht lässt aber höchstens sechs
    Wochen zu (§ 12 Abs 1 VStG, § 2 Abs 1 des Wettgesetzes von 1919). -/
theorem frage_bgld_arrest :
    arrestZulaessig ⟨2026, 12, 29⟩ .wetten 180 .ja .ja .nein = some .nein := by decide

/-- **Frage:** Ihr Wettbüro im Burgenland hat die Geldwäschemeldestelle am Freitag, dem 29. Mai 2026, um eine Äußerung gebeten
    und bis Montag nichts gehört; einen begründeten Verdacht haben Sie nicht. Dürfen Sie das Geld am Dienstag auszahlen?
    **Antwort:** Ja, wenn die Meldestelle das Unterbleiben nicht angeordnet hat. Bei begründetem Verdacht müssen Sie dagegen auf
    ihre Entscheidung warten (§§ 2h Abs 1, 2a Abs 4 des Wettgesetzes von 1919). -/
theorem frage_bgld_meldestelle :
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false .nein = some .ja ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false .ja = some .offen := by decide

/-- **Frage:** Muss ein Wettbüro im Burgenland die Belege zu einer einzelnen Wette mindestens fünf Jahre aufbewahren?
    **Antwort:** Ja, fünf Jahre ab dem Ende der Geschäftsbeziehung oder ab der einzelnen Wette (§ 2h Abs 6 des Wettgesetzes
    von 1919). -/
theorem frage_bgld_aufbewahrung :
    aufzubewahren ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧ aufzubewahren ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false := by
  decide

end AustrianLawLean.Fragen.WettenVoraussetzungen
