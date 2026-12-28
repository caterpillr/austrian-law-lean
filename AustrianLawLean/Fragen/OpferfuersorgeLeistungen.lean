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

/-- **Frage:** Wird Ihre Leistung nach dem Opferfürsorgegesetz bei der jährlichen Anpassung auf ganze Euro gerundet?
    **Antwort:** Nein. Gerundet wird auf volle 10 Cent; unter 5 Cent fällt weg, ab 5 Cent wird ergänzt (§ 11a Abs 3 OFG).
    -/
theorem frage_opferfuersorge_rundung : OFG.Anpassung.anpassen 1001 1005 = 1010 ∧ OFG.Anpassung.anpassen 999 1005 = 1000 := by decide

/-- **Frage:** Sie hatten im Oktober 2022 eine einkommensabhängige Rente von 1 100 Euro nach dem Opferfürsorgegesetz,
    keine anzurechnende Pension, und Ihr Richtsatz lag darüber. Gab es 450 Euro Teuerungsausgleich?
    **Antwort:** Ja. Das Gesetz nennt selbst keinen Betrag, verweist aber auf zwei Ausgleiche der Sozialversicherung von
    150 und 300 Euro, zusammen 450 Euro. Die Begründung des Gesetzesantrags nennt beide. -/
theorem frage_teuerungsausgleich : OFG.Einmalzahlungen.teuerungsausgleich true false 110000 120000 = 45000 := by decide

/-- **Frage:** Können Sie mit Ihrer Amtsbescheinigung oder Ihrem Opferausweis die gewerbliche Begünstigung zweimal
    nutzen?
    **Antwort:** Nein. Sie kann nur einmal beansprucht werden (§ 6 Z 1 OFG). -/
theorem frage_nur_einmal : OFG.Beguenstigungen.gewerbeBeguenstigung true true .nein .nein = .nein := rfl

/-- **Frage:** Sie haben eine Amtsbescheinigung und sind bei jemand anderem als Angehörige mitversichert. Muss die
    Österreichische Gesundheitskasse Sie wie eine Pflichtversicherte behandeln?
    **Antwort:** Offen. Nach dem Wortlaut könnte schon genügen, dass Sie selbst nicht versichert sind. Es liegt aber nahe,
    dass Sie auch keinen Anspruch als Angehörige haben dürfen (§ 12 Abs 1 OFG). -/
theorem frage_mitversichert :
    OFG.Heilfuersorge.anspruchOegk ⟨2026, 1, 1⟩
      { OFG.Heilfuersorge.opfer with angehoerigenAnspruch := true } = some .offen := by decide

/-- **Frage:** Ihre geänderte Rente wurde am 3. November 2026 ausgezahlt, und Sie beantragen den Neubemessungsbescheid
    am 4. Jänner 2027. Sind Sie noch rechtzeitig?
    **Antwort:** Ja. Die zwei Monate enden an sich am Sonntag, dem 3. Jänner 2027. Deshalb genügt der Montag, der 4.
    Jänner 2027. -/
theorem frage_opferfuersorge_zwei_monate : OFG.Verfahren.neubemessungRechtzeitig {} ⟨2026, 11, 3⟩ ⟨2027, 1, 4⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.OpferfuersorgeLeistungen
