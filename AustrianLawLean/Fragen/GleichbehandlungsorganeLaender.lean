import AustrianLawLean.BgldGlBG.Organe
import AustrianLawLean.TirGlBG.Kommissionen
import AustrianLawLean.KtnLGlBG.Organe

/-!
# Fragen: Gleichbehandlungsorgane im Burgenland, in Tirol und in Kärnten

Beispielfragen an die Module `BgldGlBG.Organe`, `TirGlBG.Kommissionen` und `KtnLGlBG.Organe`. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.GleichbehandlungsorganeLaender

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage (Burgenland):** Sie arbeiten in einer Dienststelle des Landes Burgenland mit fünf Dienstnehmerinnen und
Frauenförderung ist dort geboten. Kann eine Kontaktperson bestellt werden?
    **Antwort:** Nein. Es müssen mehr als fünf Dienstnehmerinnen sein, also mindestens sechs (§ 57 Abs 1 Bgld. GADG). -/
theorem frage_bgld_kontaktperson :
    AustrianLawLean.BgldGlBG.kontaktpersonHindernisseBgld ⟨2027, 1, 4⟩ 5 true true = some [.hoechstensFuenfDienstnehmerinnen] ∧
    AustrianLawLean.BgldGlBG.kontaktpersonHindernisseBgld ⟨2027, 1, 4⟩ 6 true true = some [] := by
  decide

/-- **Frage (Burgenland):** Sie haben sich um eine Stelle beim Land Burgenland beworben und sind gleich geeignet wie der
bestgeeignete Mitbewerber; Frauen sind dort noch unterrepräsentiert. Haben Sie als Frau automatisch Vorrang?
    **Antwort:** Nein. Sie haben Vorrang, außer Gründe in der Person des Mitbewerbers überwiegen; diese Gründe dürfen Sie nicht
    diskriminieren (§ 18 Abs 5 und 7 Bgld. GADG). Für Verwendungen, die zwingend ein bestimmtes Geschlecht verlangen, ist
    das offen (§ 18 Abs 3). -/
theorem frage_bgld_vorrang :
    AustrianLawLean.BgldGlBG.vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .nein .nein = some .ja ∧
    AustrianLawLean.BgldGlBG.vorrangFrauenBgld ⟨2027, 1, 4⟩ true .ja .nein .ja = some .nein ∧
    AustrianLawLean.BgldGlBG.vorrangFrauenBgld ⟨2027, 1, 4⟩ false .ja .nein .nein = some .offen := by
  decide

/-- **Frage (Burgenland):** Seit 1. Oktober 2026 gilt im Burgenland ein neues Gleichbehandlungsgesetz. Ist die bisherige
Gleichbehandlungsbeauftragte des Landes noch im Amt, solange niemand neu bestellt ist?
    **Antwort:** Ja. Sie bleibt bis zur Bestellung der neuen Person, obwohl für die Bestellung eine Frist von drei Monaten ab
    Inkrafttreten gilt (§ 67 Abs 7 Bgld. GADG). -/
theorem frage_bgld_uebergang :
    AustrianLawLean.BgldGlBG.altesOrganImAmtBgld .beauftragteLand false ⟨2027, 6, 1⟩ = some true ∧
    AustrianLawLean.BgldGlBG.uebergangsfristBgld = ⟨2027, 1, 1⟩ := by
  decide

/-- **Frage (Tirol):** Die Antidiskriminierungsbeauftragte hat einer Tiroler Gemeinde einen Vorschlag zur Gleichbehandlung
übermittelt, die Gemeinde hat nach vier Monaten geantwortet. War das rechtzeitig?
    **Antwort:** Nein. Die Antwort muss in angemessener Frist kommen, längstens aber binnen drei Monaten
    (§ 78 Abs 1 lit d Tir. GlBG). -/
theorem frage_tir_antwort :
    AustrianLawLean.TirGlBG.antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ .ja = some .nein := by
  decide +kernel

/-- **Frage (Tirol):** Die Gleichbehandlungskommission der Stadt Innsbruck hat unter Mitgliedern und Ersatzmitgliedern nur eine
Frau (stimmberechtigt). Reicht das?
    **Antwort:** Nein. In Innsbruck sind mindestens zwei Frauen vorgeschrieben, beim Land vier und in den übrigen Gemeinden drei
    (§§ 39 Abs 5, 57 Abs 3 und 58 Abs 3 Tir. GlBG). -/
theorem frage_tir_kommission :
    AustrianLawLean.TirGlBG.kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 1 1 = some [.zuWenigFrauen] ∧
    AustrianLawLean.TirGlBG.kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 2 1 = some [] ∧
    AustrianLawLean.TirGlBG.mindestFrauenTir .land = 4 ∧ AustrianLawLean.TirGlBG.mindestFrauenTir .gemeinden = 3 := by
  decide

/-- **Frage (Kärnten):** In einem Bereich Ihrer Gemeinde in Kärnten sind genau die Hälfte der dauernd Beschäftigten Frauen. Werden
Frauen bei der Aufnahme dort bevorzugt?
    **Antwort:** Nein. Unterrepräsentiert ist ein Geschlecht erst bei weniger als 50 Prozent (§ 41 Abs 1 K-LGlBG). Bei genau der
    Hälfte ist das bei keinem Geschlecht der Fall. -/
theorem frage_ktn_haelfte :
    AustrianLawLean.KtnLGlBG.unterrepraesentiertKtn 5 10 = none ∧
    AustrianLawLean.KtnLGlBG.vorrangKtn ⟨2027, 1, 1⟩ false .frau 5 10 .ja .nein .nein = some .nein := by
  decide

/-- **Frage (Kärnten):** Sind Männer in einem Bereich Ihrer Gemeinde in Kärnten in der Minderheit und Sie als Mann gleich gut
geeignet wie die beste Mitbewerberin: Haben Sie Vorrang?
    **Antwort:** Ja, außer in der Person der Mitbewerberin liegende Gründe überwiegen. Das Förder- und Gleichstellungsgebot
    gilt für beide Geschlechter (§ 41 Abs 1 K-LGlBG). -/
theorem frage_ktn_mann :
    AustrianLawLean.KtnLGlBG.vorrangKtn ⟨2027, 1, 1⟩ false .mann 6 10 .ja .nein .nein = some .ja := by
  decide

end AustrianLawLean.Fragen.GleichbehandlungsorganeLaender
