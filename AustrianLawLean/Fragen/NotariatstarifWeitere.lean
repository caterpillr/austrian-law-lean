import AustrianLawLean.NTG.Bemessung
import AustrianLawLean.NTG.Sondertarife
import AustrianLawLean.NTG.Zahlung
import AustrianLawLean.NTG.Zeitgebuehr
import AustrianLawLean.NTG.Zuschlaege

/-!
# Fragen: Notariatskosten

Beispielfragen an die Module zum Notariatstarifgesetz (`AustrianLawLean/NTG/`). Alle Beträge ohne Umsatzsteuer und
Barauslagen (§ 10 NTG), Stand der Beträge ab 1. Mai 2023. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NotariatstarifWeitere

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.NTG

/-- **Frage:** Sie lassen 2024 Ihre Unterschrift unter einem Schreiben ohne bestimmbaren Wert beglaubigen. Kostet das
3,60 Euro?
**Antwort:** Ja. Ist der Wert nicht bestimmbar, beträgt die Gebühr des Notars 3,60 Euro. Umsatzsteuer und Auslagen kommen
dazu. -/
theorem frage_beglaubigung : Sondertarife.beglaubigung ⟨2024, 1, 1⟩ none = some 360 := by decide

/-- **Frage:** Sie und zwei weitere Personen lassen 2024 gleichzeitig Ihre Unterschriften auf einem Schriftstück mit einem
Wert von 2 000 Euro beglaubigen. Kostet das dreimal die volle Gebühr?
**Antwort:** Nein. Die zweite und jede weitere Unterschrift kostet nur die Hälfte. Nach dem Runden der Summe sind das
zusammen 13,80 Euro. -/
theorem frage_drei_unterschriften :
    Sondertarife.beglaubigung ⟨2024, 1, 1⟩ (some 200000) = some 690 ∧ Sondertarife.beglaubigungMehrere 690 3 = 1380 := by
  decide

/-- **Frage:** Sie gründen 2024 allein eine GmbH mit 10 000 Euro Stammkapital, und Ihre Erklärung enthält nur den
gesetzlichen Mindestinhalt. Rechnet der Notar seine Gebühr vom Stammkapital?
**Antwort:** Nein. Dann zählt ein fester Wert von 500 Euro, wie hoch das Stammkapital auch ist. Anders ist es, wenn die
Erklärung auch die Gründungsprivilegierung regelt. -/
theorem frage_ein_personen_gmbh :
    Bemessung.gruendungsGrundlage ⟨2024, 6, 1⟩ Bemessung.beispielGmbH = some 50000 := by decide

/-- **Frage:** Sie lassen 2024 an einem Werktagvormittag vom Notar ein Testament errichten, wofür eine Zeitgebühr zu zahlen
ist, und das dauert 90 Minuten. Kostet es 116,10 Euro?
**Antwort:** Ja. Für letztwillige Anordnungen ist die Zeitgebühr dreifach. 90 Minuten sind drei halbe Stunden zu je
12,90 Euro, dreifach also 116,10 Euro. -/
theorem frage_testament_zeitgebuehr : Zeitgebuehr.vervielfacht ⟨2024, 1, 1⟩ .letztwillig 90 none = some 11610 := by decide

/-- **Frage:** Sie bitten den Notar, am Samstag, dem 26. Dezember 2026, um 10 Uhr zu Ihnen zu kommen. Darf er mehr
verlangen?
**Antwort:** Ja. Die tarifmäßige Wert- oder Zeitgebühr erhöht sich um die Hälfte, wenn Sie den Termin an diesem Tag
verlangen. -/
theorem frage_samstag : Zuschlaege.zeitzuschlag ⟨2026, 12, 26⟩ (10 * 60) ⟨.nein, true⟩ = .ja := by decide

/-- **Frage:** Sie verlangen, dass der Notar am Montag, dem 28. Dezember 2026, Punkt 18 Uhr beurkundet. Fällt dafür der
Zuschlag an?
**Antwort:** Offen. Das Gesetz nennt die Zeit von 18 Uhr bis 8 Uhr. Ob Punkt 18 Uhr dazugehört, sagt es nicht. -/
theorem frage_punkt_achtzehn : Zuschlaege.zeitzuschlag ⟨2026, 12, 28⟩ (18 * 60) ⟨.nein, true⟩ = .offen := by decide

/-- **Frage:** Sie waren einverstanden, dass ein Notar Ihren Vertrag errichtet, haben ihn aber weder selbst noch durch Ihr
Verhalten beauftragt. Müssen Sie die Gebühr zahlen, wenn er sie von Ihnen verlangt?
**Antwort:** Nein. Der Oberste Gerichtshof verlangt, dass Sie den Notar selbst beauftragt haben. 2023 hat er so
Gesellschafter entlastet, die nur mitgestimmt und unterschrieben hatten. Für eine eigene Erklärung, die Sie selbst brauchen,
kann der Notar aber von Ihnen Geld verlangen. -/
theorem frage_teilnehmer : Zahlung.zahlungspflichtig ⟨false, .nein, true, true, false⟩ = .nein ∧
    Zahlung.zahlungspflichtig ⟨false, .ja, true, true, false⟩ = .ja := by decide

/-- **Frage:** Die Gebühren für Ihre Urkunde sind bezahlt, eine Rechnung für eine andere Sache noch nicht. Darf der Notar
die Urkunde zurückhalten?
**Antwort:** Nein. Er darf sie nur wegen offener Gebühren für diese Urkunde zurückhalten. -/
theorem frage_zurueckbehaltung : Zahlung.darfZurueckbehalten 0 50000 = false := by decide

/-- **Frage:** Der Notar geht in Pension, bevor Ihr Vertrag fertig ist. Müssen Sie trotzdem einen Teil der Gebühr zahlen?
**Antwort:** Ja. Er hat Anspruch auf den Teil, der seiner schon erbrachten Leistung entspricht. Die Pensionierung gilt
nicht als sein Verschulden. -/
theorem frage_pensionierung : Zuschlaege.unvollendet 100000 40 false 0 = some 40000 := by decide

/-- **Frage:** Sie lassen 2024 einen Darlehensvertrag über 100 000 Euro beim Notar errichten. Kostet das so viel wie ein
Kaufvertrag über denselben Betrag?
**Antwort:** Nein. Für Darlehen gilt ein eigener, niedrigerer Tarif. -/
theorem frage_darlehen :
    Sondertarife.t19_1.betrag 10000000 < Tarif.wertgebuehrBetrag 10000000 := by decide

/-- **Frage:** Sie lassen 2024 vom Notar eine Empfangsbestätigung schreiben. Zahlen Sie dafür eine Schreibgebühr?
**Antwort:** Nein. Für Empfangsbestätigungen ist keine zu entrichten. Anders ist es, wenn Sie selbst eine Abschrift
verlangen. -/
theorem frage_empfangsbestaetigung :
    Zahlung.schreibgebuehr ⟨2024, 1, 1⟩ .empfangsbestaetigung false false 2 = some 0 := by decide

/-- **Frage:** Wegen Ihrer Behinderung braucht Ihr Notariatsakt zusätzliche Förmlichkeiten. Wird deshalb die Gebühr des
Notars höher?
**Antwort:** Nein. Was allein wegen Ihrer Behinderung dazukommt, bleibt bei der Gebühr außer Betracht. -/
theorem frage_behinderung : Zuschlaege.gebuehrBeiBehinderung 5000 9000 = 5000 := by decide

end AustrianLawLean.Fragen.NotariatstarifWeitere
