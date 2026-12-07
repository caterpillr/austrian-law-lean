import AustrianLawLean.BAO.Verjaehrung

/-!
# Praxisfall 2: Registerabfragen der Finanzpolizei verlängern die Verjährung der Normverbrauchsabgabe

Der VwGH hält die Abfragen in öffentlichen Registern 2022 für Verlängerungshandlungen nach § 209 Abs 1 BAO (Randzahl 16);
die Besichtigung und Einvernahmen 2023 hat das Bundesfinanzgericht festgestellt, der VwGH prüft sie nicht eigens, weil
die Revision nur die Abfragen angreift. Nimmt man beide Jahre, enden die fünf Jahre ab 2017 erst mit Ablauf des Jahres
2024, der Bescheid vom 30. August 2024 ist rechtzeitig, und das Modell rechnet ebenso.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ra 2026/15/0023, 14. 3. 2026 (Beschluss, Zurückweisung der Revision)
* **ECLI:** ECLI:AT:VWGH:2026:RA2026150023.L00
* **RIS-Dokumentnummer:** JWT_2026150023_20260314L00
* **Angewandter Rechtssatz:** Ra 2026/15/0023 L02 (RIS, `JWR_2026150023_20260314L02`), gestützt auf Ra 2023/13/0116
  (14. 2. 2024, Rechtssatz L01, ECLI:AT:VWGH:2024:RA2023130116.L01) und die dort angeführte Rechtsprechung
  (Ra 2022/16/0045, 20. 10. 2022; Ra 2023/13/0015, 22. 1. 2026, wiederholt den Rechtssatz). Wortlaut des Rechtssatzes:
  „Die Einsichtnahme in öffentliche Register wie etwa das Firmenbuch oder das Grundbuch stellen nach außen
  erkennbare Verlängerungshandlungen iSd § 209 Abs. 1 BAO dar, wenn sie der Geltendmachung eines bestimmten
  Abgabenanspruches oder der Feststellung des Abgabepflichtigen dienen“. Dazu der Stammrechtssatz (Ra 2022/15/0077,
  10. 3. 2023; Ra 2022/15/0001, 25. 5. 2022): Die Verjährung des Bemessungsrechtes wird durch jede zur Geltendmachung
  des Abgabenanspruches vorgenommene, nach außen erkennbare Handlung verlängert.
* **Tragende Stellen (RIS-Volltext):** Randzahl 12 und 13: „Die Verjährungsfrist beträgt gemäß § 207 Abs. 2 Satz 1 BAO
  fünf Jahre.“ „Werden innerhalb der Verjährungsfrist nach außen erkennbare Amtshandlungen zur Geltendmachung des
  Abgabenanspruches oder zur Feststellung des Abgabepflichtigen unternommen, so verlängert sich gemäß § 209 Abs. 1 BAO
  die Verjährungsfrist um ein Jahr. Die Verjährungsfrist verlängert sich jeweils um ein weiteres Jahr, wenn solche
  Amtshandlungen in einem Jahr unternommen werden, bis zu dessen Ablauf die Verjährungsfrist verlängert ist.“
  Randzahl 16: „Dabei handelt es sich um taugliche Verlängerungshandlungen im Sinne der Rechtsprechung.“

## Sachverhalt

Der Revisionswerber (Person A) erwarb am 13. April 2017 in Deutschland einen neuen Pkw und verwendete ihn danach in
Österreich (Randzahl 3). Nach den Feststellungen des Bundesfinanzgerichts begann die Verjährungsfrist für die
Festsetzung von Normverbrauchsabgabe und Umsatzsteuer mit Ablauf des Jahres 2017 zu laufen und endete
„grundsätzlich mit Ablauf des Jahres 2022“ (Randzahl 6). Am 13. Dezember 2022 fragte die Finanzpolizei für das
Finanzamt in Firmenbuch, Grundbuch und Zentralem Melderegister ab (Randzahl 6); 2023 folgten nach den Feststellungen
des Bundesfinanzgerichts eine Besichtigung der Wohnanlage und Einvernahmen (Randzahl 7). Das Finanzamt erließ am 30. August 2024 den neuen Bescheid (Randzahl 2).

## Wertungen des Gerichts

* Die Frist beträgt fünf Jahre (Randzahl 12; Abgabenart „sonstige“ im Modell).
* Die Registerabfragen vom Dezember 2022 sind nach außen erkennbare Amtshandlungen im Sinn des § 209 Abs 1 BAO
  (Randzahl 14 bis 16, vom VwGH geprüft). Die Besichtigung und die Einvernahmen des Jahres 2023 stehen im
  Entscheidungstext nur als Feststellung und Würdigung des Bundesfinanzgerichts (Randzahl 7); die Revision greift sie
  nicht an, der VwGH sagt zu ihnen nichts. Im Modell stehen beide Jahre in der Liste der Amtshandlungen; ohne das
  Jahr 2023 wäre die Festsetzung nach dem Modell verjährt (`gegenstueck_ohne_amtshandlung_2023`), das Ergebnis hängt
  also an einer Wertung der Vorinstanz, die der VwGH hinnimmt.

## Ergebnis

Spruch: Revision zurückgewiesen (Beschluss nach § 34 VwGG, weil keine Rechtsfrage grundsätzlicher Bedeutung
aufgeworfen wird); damit bleibt es bei der Abweisung der Beschwerde, die Festsetzung am 30. August 2024 war nach den
Vorinstanzen nicht verjährt. Das Modell kommt zum selben Ergebnis (`festsetzungsrecht` ist `moeglich`; Ende der relativen Frist: Ablauf 2024). **Übereinstimmend.**

## Verwendete Module

* `AustrianLawLean.BAO.Verjaehrung`: `Anspruch`, `Anspruch.relativesEndeJahr`, `festsetzungsrecht`

## Nicht nachgerechnet

* Die Normverbrauchsabgabepflicht selbst, die Umsatzsteuer (Fahrzeugeinzelbesteuerung) und ob ein Tag im Jahr 2017 der
  Tag der Entstehung war: Das Modell braucht für die Rechnung nur das Jahr, der eingesetzte Tag (der Erwerb) ist
  für das Ergebnis ohne Bedeutung.
* Ob die einzelnen Amtshandlungen nach außen erkennbar waren, ist die Wertung des Gerichts (Randzahl 14 bis 16 für
  die Registerabfragen) bzw. des Bundesfinanzgerichts (Besichtigung, Einvernahmen 2023, Randzahl 7).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.BAOVerjaehrung1

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Verjaehrung

/-- Der Abgabenanspruch: entstanden 2017 (Erwerb am 13. April 2017), fünf Jahre, Amtshandlungen in den Jahren
    2022 (Registerabfragen) und 2023 (Besichtigung, Einvernahmen). -/
def anspruch : Anspruch :=
  { entstehung := ⟨2017, 4, 13⟩, amtshandlungen := [2022, 2023] }

/-- Der Tag des neuen Bescheids: 30. August 2024. -/
def bescheid : Tag := tagNr 2024 8 30

/-- **Frage:** Endete die fünfjährige Verjährungsfrist für den Pkw-Erwerb vom April 2017 erst mit Ablauf des Jahres 2024, wenn die Finanzpolizei 2022 und das Finanzamt 2023 nach außen erkennbare Amtshandlungen gesetzt haben, und war der Bescheid vom 30. August 2024 daher rechtzeitig? **Antwort:** Ja, die Frist endet im Modell mit Ablauf des Jahres 2024 und das Festsetzungsrecht besteht am 30. August 2024, so wie es die Vorinstanz festgestellt hat und der VwGH in Ra 2026/15/0023 hinnimmt (geprüft hat er die Registerabfragen 2022, nicht die Handlungen 2023). -/
theorem bescheid_wie_entschieden :
    anspruch.relativesEndeJahr = 2024 ∧ festsetzungsrecht anspruch bescheid = .moeglich := by
  decide

/-- **Frage:** Wäre die Festsetzung am 30. August 2024 verjährt gewesen, wenn es 2023 keine Amtshandlung gegeben hätte? **Antwort:** Ja, dann hätte die Frist mit Ablauf des Jahres 2023 geendet (Gegenstück zum entschiedenen Fall; das Gericht hat es so nicht entschieden, es folgt aus der Kette der Verlängerungen in Randzahl 13). -/
theorem gegenstueck_ohne_amtshandlung_2023 :
    ({ anspruch with amtshandlungen := [2022] } : Anspruch).relativesEndeJahr = 2023 ∧
    festsetzungsrecht { anspruch with amtshandlungen := [2022] } bescheid = .verjaehrtRelativ := by
  decide

/-- **Frage:** Wäre die Festsetzung am 30. August 2024 verjährt gewesen, wenn es nur im Jahr 2023, nicht aber 2022 eine Amtshandlung gegeben hätte? **Antwort:** Ja, die Frist endet grundsätzlich mit Ablauf des Jahres 2022; eine Handlung erst im Jahr 2023 kommt nach Ablauf und verlängert nichts (Randzahl 13: die Handlung muss innerhalb der Verjährungsfrist liegen). -/
theorem gegenstueck_nur_2023 :
    festsetzungsrecht { anspruch with amtshandlungen := [2023] } bescheid = .verjaehrtRelativ := by
  decide

end AustrianLawLean.Praxisfaelle.BAOVerjaehrung1
