import AustrianLawLean.GemeindeAbg.Hundeabgabe
import AustrianLawLean.GemeindeAbg.Parkabgabe
import AustrianLawLean.GemeindeAbg.Gebrauchsabgabe

/-!
# Fall: Eine Familie mit Hund, ein Parkplatz in der Kurzparkzone und ein Gastgarten: Gemeindeabgaben in Graz, in Innsbruck und mit Wiener Tarif

**Der Fall ist erfunden.** Alle Zahlen, Orte und Personen sind für den Fall angenommen, es sind keine Daten von Personen oder eines Betriebs. Die Sätze der Gemeinde (80 Euro Hundeabgabe, 1,20 Euro je halbe Stunde) sind **angenommene Eingaben**, keine Werte einer Verordnung.

## Sachverhalt

Eine Familie in Graz hat einen Familienhund (kein Wach-, Nutz- oder Jagdhund, der erste und einzige Hund), parkt am 14. April 2027 zwei Stunden und eine Minute mit dem Personenkraftwagen in einer Kurzparkzone und führt ein kleines Café mit einem Gastgarten von 20 m² auf dem Gehsteig vor dem Lokal,
der von April bis November (acht Monate) aufgestellt wird. Für den Gastgarten hat die Gemeinde eine Sondernutzung erlaubt.

Was darf die Gemeinde für den Hund verlangen, was kostet das Parken, was gilt für den Gastgarten? Was wäre in Innsbruck, was in Wien und Linz anders? Was weiß das Modell nicht?

## Was der Fall zeigt

* **Hund, Graz (Steiermark):** Für den ersten Hund muss der Satz zwischen 60 und 100 Euro liegen; die angenommenen 80 Euro sind zulässig, 120 Euro wären es nicht. Mit bestandener Begleithundeprüfung ermäßigt sich der Satz um 50 vH auf 40 Euro (`fall_hund_graz`).
* **Hund, Innsbruck (Tirol):** Das Tiroler Hundesteuergesetz erfasst nur Wach- und Berufshunde; für den Familienhund regelt es keinen Rahmen, das Modell meldet `Hundeabgabe.Ergebnis.nichtGeregelt`: es gilt allein die Ermächtigung des FAG 2024 (`fall_hund_innsbruck`).
* **Parken (Steiermark):** In der Kurzparkzone hat das Landesgesetz keine Höchstgrenze im gelesenen Wortlaut; mit dem angenommenen Satz von 1,20 Euro je angefangene halbe Stunde sind es fünf Einheiten, 6 Euro (`fall_parken_graz`).
* **Gastgarten, Graz:** Das Steiermärkische Benützungsabgabegesetz erfasst nur gemeindeeigene Versorgungsunternehmen (3 vH der Bruttoeinnahmen), einen Gastgarten also nicht; ein Landesgesetz für Gastgärten wurde **nicht gefunden** (nicht: „gibt es nicht“). Die Stadt hebt nach ihrer Richtlinie ein **Entgelt** für die Sondernutzung öffentlichen Gutes ein (Indexanpassung 2026):
  für 20 m² und acht Monate in der Zone A 3.152 Euro, in der Zone C 784 Euro; ob das Entgelt eine Abgabe ist, ist nicht geklärt, eine Indexanpassung für 2027 wurde nicht gefunden (`fall_gastgarten_graz`). In Innsbruck erfasst das Tiroler Gebrauchsabgabegesetz nur gemeindeeigene Betriebe und Unternehmen, einen Gastgarten also nicht (`fall_gastgarten_innsbruck`).
* **Gastgarten, Wien (Variante):** Dasselbe Café würde in der Zone 1 nach Tarif D Post 2 im Jahr 2027 4.112 Euro zahlen, nach der Fassung vom 7. 12. 2026 3.920 Euro; in der Zone 3 448 und 416 Euro (`fall_gastgarten_wien`). In Linz sind es Entgelte nach der Tarifordnung für Sondernutzungen: im übrigen Stadtgebiet 28,23 Euro je m² und Jahr netto, im Jahr 564,60 Euro netto bei 20 m²;
  ob das Abgaben oder privatrechtliche Entgelte sind, ist nicht geklärt (`fall_gastgarten_linz`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026 (Wiener Gebrauchsabgabegesetz auch in der Fassung ab 1. Jänner 2027). Der Wortlaut steht in den importierten Modulen: Steiermärkisches Hundeabgabegesetz 2013, Tiroler Hundesteuergesetz, Steiermärkisches Parkgebührengesetz 2006, Steiermärkisches Benützungsabgabegesetz, Grazer Richtlinie über Entgelte für die Benützung öffentlichen Gutes, Wiener Gebrauchsabgabegesetz 1966 (Tarif D), Tiroler Gebrauchsabgabegesetz, Linzer Tarifordnung für Sondernutzungen.

## Nicht modelliert

* Die Anmeldung des Hundes, die Befreiungen (Assistenzhund, Therapiehund), die Gebührenpflicht nach der Verordnung der Gemeinde (Zeiten, Zone), die Entrichtung (Parkschein), die Zone nach Anlage II des Wiener Gesetzes, Mindestbeträge, die Erlaubnis selbst.
* Der Gastgarten in Graz: die Zone nach dem Plan zur Richtlinie, die Gestattung und die Rechtsnatur des Entgelts (Landesgesetz für Gastgärten nicht gefunden).
* Kein Praxisfall: zu den Gemeindeabgaben dieses Pakets wurde keine gefestigte Rechtsprechung mit Zahlen gefunden. Die Zahlen und der Sachverhalt sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Gemeindeabgaben1

open GemeindeAbg

/-- **Frage:** Ist die angenommene Hundeabgabe von 80 Euro in Graz zulässig, was ist mit 120 Euro, und was zahlt die Familie mit Begleithundeprüfung? **Antwort:** 80 Euro sind zulässig, 120 Euro nicht (Rahmen 60 bis 100 Euro für den ersten Hund); mit Begleithundeprüfung 40 Euro. -/
theorem fall_hund_graz :
    Hundeabgabe.abgabe .steiermark Hundeabgabe.familienhund 0 8000 = .betrag 8000 ∧
    Hundeabgabe.abgabe .steiermark Hundeabgabe.familienhund 0 12000 = .satzUnzulaessig ∧
    Hundeabgabe.abgabe .steiermark { Hundeabgabe.familienhund with begleithundepruefung := true } 0 8000 = .betrag 4000 := by decide

/-- **Frage:** Was regelt das Tiroler Landesgesetz für den Familienhund in Innsbruck? **Antwort:** Nichts: Es erfasst nur Wach- und Berufshunde (bis 45 Euro); für den Familienhund meldet das Modell `Hundeabgabe.Ergebnis.nichtGeregelt`. -/
theorem fall_hund_innsbruck :
    Hundeabgabe.abgabe .tirol Hundeabgabe.familienhund 0 8000 = .nichtGeregelt := by decide

/-- **Frage:** Was kostet das Parken, zwei Stunden und eine Minute, bei 1,20 Euro je angefangene halbe Stunde in der Grazer Kurzparkzone, und gibt es eine Höchstgrenze? **Antwort:** 6 Euro (fünf angefangene halbe Stunden); im gelesenen Landesgesetz gibt es für die Kurzparkzone keine Höchstgrenze. -/
theorem fall_parken_graz :
    Parkabgabe.abgabe .steiermark 2027 .kurzparkzone Parkabgabe.pkw 120 121 = .betrag 600 ∧
    (Parkabgabe.rahmen .steiermark 2027 .kurzparkzone).map (·.max) = some none := by decide

/-- **Frage:** Was zahlt das Café für den Gastgarten in Graz (20 m², acht Monate)? **Antwort:** Das Landesgesetz erfasst den Gastgarten nicht, denn das Steiermärkische Benützungsabgabegesetz erfasst nur gemeindeeigene Versorgungsunternehmen (höchstens 3 vH der Bruttoeinnahmen); nach der Entgelt-Richtlinie der Stadt (Fassung 2026) in der Zone A 3.152 Euro, in der Zone C 784 Euro (Entgelt, Rechtsnatur nicht geklärt, Zone angenommen). -/
theorem fall_gastgarten_graz :
    Gebrauchsabgabe.gesetz .steiermark = .gemeindeeigeneUnternehmen ∧ Gebrauchsabgabe.hoechstPromille .steiermark = some 30 ∧
    Gebrauchsabgabe.grazGastgartenEntgelt .a 20 8 = 315200 ∧ Gebrauchsabgabe.grazGastgartenEntgelt .c 20 8 = 78400 := by decide

/-- **Frage:** Fällt in Innsbruck nach dem Tiroler Gebrauchsabgabegesetz eine Abgabe für den Gastgarten an? **Antwort:** Nicht nach dem gelesenen Landesgesetz: Es erfasst nur gemeindeeigene Betriebe und Unternehmen der Versorgung und des Verkehrs (6 vH der Bemessungsgrundlage). Ob die Stadt eine andere Grundlage hat, wurde nicht gelesen. -/
theorem fall_gastgarten_innsbruck :
    Gebrauchsabgabe.gesetz .tirol = .gemeindeeigeneUnternehmen ∧ Gebrauchsabgabe.hoechstPromille .tirol = some 60 := by decide

/-- **Frage:** Was zahlt dasselbe Café in Wien für 20 m² und acht Monate nach Tarif D Post 2, in der Zone 1 und der Zone 3, nach der Fassung vom 7. 12. 2026 und ab 1. 1. 2027? **Antwort:** Zone 1: 3.920 Euro und 4.112 Euro; Zone 3: 416 Euro und 448 Euro. -/
theorem fall_gastgarten_wien :
    Gebrauchsabgabe.wienBetrag .dez2026 .z1 .schanigarten 20 8 = .betrag 392000 ∧ Gebrauchsabgabe.wienBetrag .ab2027 .z1 .schanigarten 20 8 = .betrag 411200 ∧
    Gebrauchsabgabe.wienBetrag .dez2026 .z3 .schanigarten 20 8 = .betrag 41600 ∧ Gebrauchsabgabe.wienBetrag .ab2027 .z3 .schanigarten 20 8 = .betrag 44800 := by decide

/-- **Frage:** Was verlangt Linz nach der Tarifordnung für Sondernutzungen für 20 m² im übrigen Stadtgebiet, im Jahr (netto)? **Antwort:** 564,60 Euro netto (28,23 Euro je m²); ob das Abgabe oder Entgelt ist, ist nicht geklärt. -/
theorem fall_gastgarten_linz : (Gebrauchsabgabe.linzSchanigarten 2).2 * 20 = 56460 := by decide

end AustrianLawLean.Faelle.Gemeindeabgaben1
