import AustrianLawLean.BgldGlBG.Foerderung
import AustrianLawLean.BgldGlBG.Organe
import AustrianLawLean.KtnLGlBG.Foerderung
import AustrianLawLean.KtnLGlBG.Organe

/-!
# Fragen: Gleichbehandlung im Burgenland und in Kärnten: Vorrang, Kontaktpersonen, Ämter

Beispielfragen an `BgldGlBG.Foerderung`, `BgldGlBG.Organe`, `KtnLGlBG.Foerderung` und `KtnLGlBG.Organe`. Die Antworten gelten in
der Fassung vom 29. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.GleichbehandlungBgldKtn

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie bewerben sich 2027 im Burgenland als Frau um eine Stelle beim Land, sind gleich gut geeignet wie der beste
    Mitbewerber, und Frauen sind in Ihrer Verwendungsgruppe noch nicht ausgewogen vertreten. Haben Sie Vorrang?
    **Antwort:** Ja, sofern keine Gründe in der Person eines Mitbewerbers überwiegen. Einen Anspruch auf die Stelle gibt das
    nicht (§ 18 Abs 5 Bgld. GADG). -/
theorem frage_vorrang_burgenland :
    AustrianLawLean.BgldGlBG.vorrangBgld ⟨2027, 3, 1⟩ AustrianLawLean.BgldGlBG.musterAuswahlBgld = .vorrangig := by decide +kernel

/-- **Frage:** Eine Gemeinde in Kärnten nimmt 2027 auf. Genau die Hälfte der Beschäftigten in diesem Bereich sind Männer. Hat ein
    gleich gut geeigneter Mann Vorrang?
    **Antwort:** Nein. Unterrepräsentiert ist nur, wer weniger als die Hälfte stellt (§ 41 K-LGlBG 2022). -/
theorem frage_haelfte_kaernten :
    AustrianLawLean.KtnLGlBG.vorrangKtn ⟨2027, 1, 15⟩ ⟨5, 10, .ja, .nein, .nein⟩ = some .nein := by decide +kernel

/-- **Frage:** Gilt der Vorrang in Kärntner Gemeinden auch für Männer, die in einem Bereich in der Minderheit sind?
    **Antwort:** Ja, wenn sie gleich gut geeignet sind wie die beste Mitbewerberin und keine Gründe in deren Person überwiegen
    (§ 41 Abs 1 K-LGlBG 2022). -/
theorem frage_maenner_kaernten :
    AustrianLawLean.KtnLGlBG.vorrangKtn ⟨2027, 1, 15⟩ ⟨2, 10, .ja, .nein, .nein⟩ = some .ja := by decide +kernel

/-- **Frage:** An Ihrer Dienststelle im Burgenland arbeiten genau fünf Frauen. Kann dort eine Kontaktperson für Gleichbehandlung
    bestellt werden?
    **Antwort:** Nein. Es braucht mehr als fünf Dienstnehmerinnen (§ 57 Abs 1 Bgld. GADG). -/
theorem frage_kontaktperson :
    AustrianLawLean.BgldGlBG.kontaktpersonMoeglichBgld 5 .ja = .nein := by decide

/-- **Frage:** Die Amtszeit der Gleichbehandlungsbeauftragten im Burgenland ist abgelaufen, eine Nachfolge ist noch nicht bestellt.
    Ist die Stelle damit unbesetzt?
    **Antwort:** Nein. Die bisherige Person bleibt im Amt, bis die Nachfolge bestellt ist (§ 46 Abs 4 Bgld. GADG). -/
theorem frage_amt_ohne_nachfolge :
    AustrianLawLean.BgldGlBG.imAmtBgld ⟨2027, 1, 15⟩ ⟨2040, 1, 1⟩ AustrianLawLean.BgldGlBG.periodeBeauftragteBgld false =
      some .ja := by decide +kernel

/-- **Frage:** Ruht das Amt der Gleichbehandlungsbeauftragten in Kärnten während eines einjährigen Karenzurlaubs?
    **Antwort:** Das ist offen. Kärnten nennt nur einen Urlaub von mehr als drei Monaten, nicht den Karenzurlaub
    (§ 70 Abs 1 K-LGlBG 2022). -/
theorem frage_karenz_kaernten :
    AustrianLawLean.KtnLGlBG.ruhtKtn (.karenzurlaub ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩) = .offen := by decide +kernel

end AustrianLawLean.Fragen.GleichbehandlungBgldKtn
