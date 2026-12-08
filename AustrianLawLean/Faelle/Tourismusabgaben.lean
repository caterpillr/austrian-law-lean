import AustrianLawLean.TourismusAbg.Naechtigungsabgabe
import AustrianLawLean.TourismusAbg.Tourismusbeitrag

/-!
# Fall: Ein Wochenende in Wien und eine Urlaubswoche in Tirol und Kärnten: Ortstaxe und Aufenthaltsabgaben für eine Familie

**Der Fall ist erfunden.** Alle Zahlen, Orte und Personen sind für den Fall angenommen, es sind keine Daten von Personen oder eines Betriebs.

## Sachverhalt

Eine Familie aus zwei Erwachsenen, einem Kind (8 Jahre, geboren am 1. September 2018), einem zweiten Kind (12 Jahre, geboren am 1. Mai 2014) und einem Jugendlichen (15 Jahre, geboren am 1. August 2011) verbringt im Februar 2027
ein Wochenende in Wien (zwei Nächte, Entgelt für die Unterkunft 300 Euro ohne Umsatzsteuer für alle zusammen) und eine Urlaubswoche (sieben Nächte) zuerst in einer Pension in Tirol und dann, in einer zweiten Variante des Falls, in Kärnten.
Die Unterkunft in Tirol und in Kärnten liegt nicht an ihrem Hauptwohnsitz. Zum Vergleich: Dieselbe Reise findet im August 2027 statt.

Was kostet die Familie das Wochenende in Wien? Was zahlt sie in Tirol und in Kärnten? Wer ist befreit? Was ändert sich im August 2027? Was weiß das Modell nicht?

## Was der Fall zeigt

* **Wien:** Die Ortstaxe ist ein Hundertsatz des Entgelts: im Februar 2027 5 vH, 15 Euro; im August 2027 (ab 1. Juli 2027) 8 vH, 24 Euro. Kinder zählen mit, das Entgelt ist ohnehin der Preis der ganzen Unterkunft (`fall_wien`).
* **Tirol:** Gäste sind bis zum Ende des Kalenderjahres befreit, in dem sie das 15. Lebensjahr vollenden. Die Kinder (8 und 12) sind befreit, der Jugendliche (Kalenderjahr der Vollendung des 15. Lebensjahres ist 2026) zahlt. Nach dem Betrag im Gesetz zahlen drei Personen
  7 Nächte mal 2,60 Euro, das sind 54,60 Euro (`fall_tirol`). Eine Verordnung der Landesregierung für das Gebiet des Tourismusverbandes (bis 5 Euro) wurde nicht gelesen; der Betrag ist der Betrag im Gesetz.
* **Kärnten:** Gäste sind bis zum Ende des Kalenderjahres befreit, in dem sie das 16. Lebensjahr vollenden. Der Jugendliche ist 2027 noch befreit; die zwei Erwachsenen zahlen 7 Nächte mal (3,60 Euro Aufenthaltsabgabe und 0,90 Euro Infrastruktur- und Mobilitätsbeitrag),
  das sind 63 Euro (`fall_kaernten`). Eine Kundmachung zur Indexanpassung gibt es noch nicht (erstmals im ersten Quartal 2028, § 14 Abs 2 K-AAG); der geltende Wert ist der Betrag im Gesetz (`fall_kaernten_geltend`).
* **Derselbe Jugendliche, zwei Länder:** Der Unterschied zwischen Tirol und Kärnten kommt allein von der Altersgrenze (`fall_jugendlicher`).
* **Lesart:** Die Altersgrenzen nach dem Wortlaut „bis zum vollendeten N. Lebensjahr“ (Burgenland, Niederösterreich, Salzburg, Steiermark, Vorarlberg) sind als „noch nicht N Jahre alt“ gelesen; die beiden Länder mit Kalenderjahr (Tirol, Kärnten) stehen ausdrücklich im Gesetz.

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026, Fassung ab 1. Jänner 2027 nach den kundgemachten Änderungen. Der Wortlaut steht in den importierten Modulen: Tiroler Tourismusgesetz 2006 § 6, Kärntner Aufenthaltsabgabegesetz, Wiener Tourismusförderungsgesetz.

## Nicht modelliert

* Die Meldepflicht, die Einhebung durch die Unterkunftgeberin, die Haftung der Unterkunftgeberin, die Anzahl und der Ort der Nächte nach den Aufzeichnungen, die Frühstücksabzüge in Wien, die Befreiung nach Sondergründen (Schulausbildung, Krankenanstalt und andere).
* Kein Praxisfall: zu den Tourismusabgaben wurde keine gefestigte Rechtsprechung mit Zahlen gefunden. Die Zahlen und der Sachverhalt sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Tourismusabgaben

open TourismusAbg.Naechtigungsabgabe

/-- Die Gäste: zwei Erwachsene, Kind von 8 Jahren, Kind von 12 Jahren und ein Jugendlicher von 15 Jahren. -/
def gaeste : List Gast :=
  [⟨⟨1985, 1, 1⟩, false, none⟩, ⟨⟨1987, 6, 1⟩, false, none⟩, ⟨⟨2018, 9, 1⟩, false, none⟩, ⟨⟨2014, 5, 1⟩, false, none⟩, ⟨⟨2011, 8, 1⟩, false, none⟩]

/-- **Frage:** Was kostet das Wochenende in Wien an Ortstaxe, im Februar und im August 2027? **Antwort:** 15 Euro im Februar 2027 (5 vH von 300 Euro), 24 Euro im August 2027 (8 vH). -/
theorem fall_wien : wienOrtstaxe 202702 30000 = 1500 ∧ wienOrtstaxe 202708 30000 = 2400 := by decide

/-- **Frage:** Was zahlt die Familie in Tirol für sieben Nächte (Betrag im Gesetz, Februar 2027)? **Antwort:** 54,60 Euro: nur die zwei Erwachsenen und der Jugendliche zahlen 7 mal 2,60 Euro, die Kinder von 8 und 12 Jahren sind befreit. -/
theorem fall_tirol : summe .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ 7 gaeste = some 5460 := by decide

/-- **Frage:** Was zahlt die Familie in Kärnten für sieben Nächte (Betrag im Gesetz, Februar 2027)? **Antwort:** 63 Euro: nur die zwei Erwachsenen zahlen 7 mal 4,50 Euro, die Kinder und der Jugendliche sind befreit (Kalenderjahr der Vollendung des 16. Lebensjahres). -/
theorem fall_kaernten : summe .kaernten 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ 7 gaeste = some 6300 := by decide

/-- **Frage:** Gilt in Kärnten im Februar 2027 ein anderer Wert als der Betrag im Gesetz? **Antwort:** Nein, die erste Indexanpassung (§ 4 Abs 4 K-AAG) ist erstmals im ersten Quartal 2028 anzuwenden (§ 14 Abs 2 K-AAG); geltender Wert und Betrag im Gesetz stimmen überein, 63 Euro. -/
theorem fall_kaernten_geltend : summe .kaernten 202702 .beherbergung .geltend none ⟨2027, 2, 1⟩ 7 gaeste = some 6300 := by decide

/-- **Frage:** Warum ist der Jugendliche in Kärnten befreit und in Tirol nicht? **Antwort:** Nach dem Gesetz endet die Befreiung in Kärnten mit dem Kalenderjahr, in dem das 16. Lebensjahr vollendet wird (2027), in Tirol mit dem Kalenderjahr des 15. Lebensjahres (2026). -/
theorem fall_jugendlicher :
    jeNachtPerson .kaernten 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2011, 8, 1⟩, false, none⟩ = .befreit .alter ∧
    jeNachtPerson .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2011, 8, 1⟩, false, none⟩ = .betrag 260 0 := by decide

end AustrianLawLean.Faelle.Tourismusabgaben
