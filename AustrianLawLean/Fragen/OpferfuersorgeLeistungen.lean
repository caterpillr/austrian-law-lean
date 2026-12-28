import AustrianLawLean.OFG.Anpassung
import AustrianLawLean.OFG.Einmalzahlungen
import AustrianLawLean.OFG.Beguenstigungen
import AustrianLawLean.OFG.Heilfuersorge
import AustrianLawLean.OFG.Verfahren

/-!
# Fragen: Opferfürsorge (Anpassung, Zahlungen, Begünstigungen, Verfahren)

Beispielfragen an die Module `OFG/Anpassung.lean`, `OFG/Einmalzahlungen.lean`, `OFG/Beguenstigungen.lean`,
`OFG/Heilfuersorge.lean` und `OFG/Verfahren.lean`. Die Antworten gelten im Modell (siehe die Dateiköpfe mit Fassung,
Annahmen und Lesarten). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OpferfuersorgeLeistungen

open AustrianLawLean

/-- **Frage:** Wird bei der jährlichen Anpassung der Opferfürsorge auf ganze Euro gerundet?
**Antwort:** Nein. Gerundet wird auf volle 10 Cent; unter 5 Cent fällt weg, ab 5 Cent wird ergänzt (§ 11a Abs 3 OFG). -/
theorem frage_opferfuersorge_rundung : OFG.Anpassung.anpassen 1001 1005 = 1010 ∧ OFG.Anpassung.anpassen 999 1005 = 1000 := by decide

/-- **Frage:** Ich hatte im Oktober 2022 eine einkommensabhängige Rente von 1 100 € nach dem Opferfürsorgegesetz, keine
anrechenbare Pension, und mein Richtsatz lag darüber. Gab es 450 € Teuerungsausgleich?
**Antwort:** Ja (Lesart: die Summe der beiden Ausgleiche von 150 € und 300 € aus dem ASVG; § 17q Abs 2 OFG nennt
keinen Betrag). Die Begründung des Initiativantrags 3013/A nennt
diese beiden Ausgleiche. Wäre nur einer der beiden gemeint, wäre der Betrag niedriger (Stand Dezember 2026). -/
theorem frage_teuerungsausgleich : OFG.Einmalzahlungen.teuerungsausgleich true false 110000 120000 = 45000 := by decide

/-- **Frage:** Kann mein Ausweis nach dem Opferfürsorgegesetz eine gewerbliche Begünstigung zweimal verschaffen?
**Antwort:** Nein. Sie kann nur einmal beansprucht werden (§ 6 Z 1 OFG). -/
theorem frage_nur_einmal : OFG.Beguenstigungen.gewerbeBeguenstigung true true .nein .nein = .nein := rfl

/-- **Frage:** Ich bin Inhaber einer Amtsbescheinigung und als Angehörige mitversichert. Muss die Österreichische
Gesundheitskasse mir die Leistungen wie einer Pflichtversicherten gewähren?
**Antwort:** Offen. Nach dem Wortlaut könnte schon das Fehlen einer eigenen Versicherung genügen; sinngemäß liegt nahe, dass
auch kein Angehörigenanspruch bestehen darf (§ 12 Abs 1 OFG). -/
theorem frage_mitversichert :
    OFG.Heilfuersorge.anspruchOegk ⟨2026, 1, 1⟩
      { OFG.Heilfuersorge.opfer with angehoerigenAnspruch := true } = some .offen := by decide

/-- **Frage:** Ich stelle den Antrag auf einen Bescheid über die Neubemessung meiner Rente am 4. Jänner 2027. Die
Auszahlung war am 3. November 2026. Bin ich noch rechtzeitig?
**Antwort:** Ja. Das rechnerische Ende, der 3. Jänner 2027, ist ein Sonntag; die Frist reicht bis Montag, den 4. Jänner 2027
(§ 16 Abs 3 OFG, § 33 Abs 2 AVG). -/
theorem frage_opferfuersorge_zwei_monate : OFG.Verfahren.neubemessungRechtzeitig {} ⟨2026, 11, 3⟩ ⟨2027, 1, 4⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.OpferfuersorgeLeistungen
