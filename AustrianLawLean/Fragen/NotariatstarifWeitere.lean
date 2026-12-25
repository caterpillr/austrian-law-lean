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

/-- **Frage:** Ich lasse 2024 beim Notar meine Unterschrift für eine Sache ohne bestimmbaren Wert beglaubigen. Kostet
das 3,60 Euro?
**Antwort:** Ja, nach § 25 Abs 1 Z 2 NTG sind es 3,60 Euro, wenn der Wert nicht bestimmbar ist, ohne Umsatzsteuer. -/
theorem frage_beglaubigung : Sondertarife.beglaubigung ⟨2024, 1, 1⟩ none = some 360 := by decide

/-- **Frage:** Drei Personen lassen 2024 gleichzeitig ihre Unterschriften auf einem Schriftstück beglaubigen, der Wert liegt
bei 2 000 Euro.
Zahlen sie dreimal die volle Gebühr?
**Antwort:** Nein, die zweite und dritte Unterschrift kosten nur die Hälfte (§ 25 Abs 2): 6,90 Euro für die erste,
zusammen 13,80 Euro. Das setzt voraus, dass erst die Summe auf 10 Cent aufgerundet wird. -/
theorem frage_drei_unterschriften :
    Sondertarife.beglaubigung ⟨2024, 1, 1⟩ (some 200000) = some 690 ∧ Sondertarife.beglaubigungMehrere 690 3 = 1380 := by
  decide

/-- **Frage:** Ich gründe allein eine GmbH mit 10 000 Euro Stammkapital und der Vertrag enthält nur den Mindestinhalt.
Wird die Notargebühr 2024 vom Stammkapital berechnet?
**Antwort:** Nein. Nach § 5 Abs 8a NTG ist der Gegenstand mit 500 Euro zu bewerten (ohne Regelung zur
Gründungsprivilegierung). -/
theorem frage_ein_personen_gmbh :
    Bemessung.gruendungsGrundlage ⟨2024, 6, 1⟩ Bemessung.beispielGmbH = some 50000 := by decide

/-- **Frage:** Der Notar errichtet mein Testament in 90 Minuten. Kostet das nach der Zeit das Dreifache einer normalen
Zeitgebühr?
**Antwort:** Ja, § 28 Z 1 NTG: bei 90 Minuten sind das 116,10 Euro (dreimal drei halbe Stunden zu 12,90 Euro). Das gilt
nur, wenn eine Zeitgebühr zu entrichten ist. -/
theorem frage_testament_zeitgebuehr : Zeitgebuehr.vervielfacht ⟨2024, 1, 1⟩ .letztwillig 90 none = some 11610 := by decide

/-- **Frage:** Der Notar kommt auf meinen Wunsch am Samstag, dem 26. Dezember 2026, um 10 Uhr. Darf er mehr verlangen?
**Antwort:** Ja. Die tarifmäßige Wert- oder Zeitgebühr erhöht sich um die Hälfte (§ 3 Abs 2 NTG). -/
theorem frage_samstag : Zuschlaege.zeitzuschlag ⟨2026, 12, 26⟩ (10 * 60) ⟨.nein, true⟩ = .ja := by decide

/-- **Frage:** Gilt der Aufschlag auch um Punkt 18 Uhr an einem Montag?
**Antwort:** Offen. Der Text nennt die Zeit „von 18 Uhr bis 8 Uhr“; ob Punkt 18 Uhr dazugehört, ist nicht sicher. -/
theorem frage_punkt_achtzehn : Zuschlaege.zeitzuschlag ⟨2026, 12, 28⟩ (18 * 60) ⟨.nein, true⟩ = .offen := by decide

/-- **Frage:** Ein Teilnehmer an meinem Vertrag hat den Notar nicht beauftragt, war aber einverstanden, dass er ihn
errichtet. Muss er die ganze Gebühr zahlen, wenn der Notar sie von ihm verlangt?
**Antwort:** Offen. Nach dem Wortlaut des § 12 NTG ja, nach einem Rechtssatz des Obersten Gerichtshofs (RS0111364)
nur, wer den Notar ausdrücklich oder durch sein Verhalten beauftragt hat. -/
theorem frage_teilnehmer : Zahlung.zahlungspflichtig ⟨false, true, true⟩ = .offen := by decide

/-- **Frage:** Darf der Notar meine Urkunde zurückhalten, weil ich noch die Rechnung für etwas anderes nicht bezahlt
habe?
**Antwort:** Nein. Nur offene Gebühren für diese Urkunde rechtfertigen das (§ 13 Abs 2 NTG, RS0070820). -/
theorem frage_zurueckbehaltung : Zahlung.darfZurueckbehalten 0 50000 = false := by decide

/-- **Frage:** Der Notar wird pensioniert, bevor er meinen Vertrag fertig hat. Hat er trotzdem Anspruch auf einen Teil
der Gebühr?
**Antwort:** Ja, der Anteil für die erbrachte Leistung; die Pensionierung ist kein Verschulden (§ 8 NTG, RS0038401). -/
theorem frage_pensionierung : Zuschlaege.unvollendet 100000 40 false false = 40000 := by decide

/-- **Frage:** Kostet ein Darlehensvertrag über 100 000 Euro beim Notar dasselbe wie ein Kaufvertrag?
**Antwort:** Nein. Für Darlehen gilt der niedrigere Tarif des § 19 Abs 1 statt jenes des § 18 Abs 1. -/
theorem frage_darlehen :
    Sondertarife.t19_1.betrag 10000000 < Tarif.wertgebuehrBetrag 10000000 := by decide

/-- **Frage:** Ich lasse eine Empfangsbestätigung schreiben. Zahle ich eine Schreibgebühr?
**Antwort:** Nein, außer ich verlange eine Abschrift (§ 33 NTG). -/
theorem frage_empfangsbestaetigung :
    Zahlung.schreibgebuehr ⟨2024, 1, 1⟩ .empfangsbestaetigung false false 2 = some 0 := by decide

/-- **Frage:** Wird die Notargebühr höher, weil die Behinderung eines Beteiligten zusätzliche Förmlichkeiten verlangt?
**Antwort:** Nein, soweit es um die Gebühr des Notars geht: Solche zusätzlichen Erfordernisse bleiben dabei außer
Acht (§ 4a NTG). Über Barauslagen (§ 10) sagt § 4a nichts. -/
theorem frage_behinderung : Zuschlaege.gebuehrBeiBehinderung 5000 9000 = 5000 := by decide

end AustrianLawLean.Fragen.NotariatstarifWeitere
