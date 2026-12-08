import AustrianLawLean.BVwAbgV.Tarif

/-!
# Praxisfall 14: Bundesverwaltungsabgabe für die Anerkennung von Umstellungszeiten, gezählt nach Feldstücken statt nach Grundstücken oder als ein Antrag

Der VwGH hebt ein Erkenntnis auf, das die Verwaltungsabgabe für einen Antrag auf rückwirkende Anerkennung von Umstellungszeiten (Biolandbau) mit 6,50 Euro festsetzte, und stellt klar: Maßgeblich ist die Zahl der zu beurteilenden Feldstücke, nicht die der Grundstücke und nicht der Antrag als Einheit. Das Modell der Tarifpost 1 rechnet die Beträge auf den Cent: 91 Bewilligungen kosten nach dem Modell 591,50 Euro (die Behörde schrieb 591,00 Euro vor, vom VwGH verworfen), ein Antrag 6,50 Euro (so das Verwaltungsgericht, vom VwGH verworfen), 15 Feldstücke 97,50 Euro. Die letzte Zahl steht nicht in der Entscheidung; sie ist aus der Zählregel abgeleitet.

**Vorbehalt zur geltenden Rechtslage:** Tarifpost 6 Abs 3 lit d GebG (Eingabengebühr von 44 Euro je Feldstück für Ansuchen um rückwirkende Anerkennung früherer Zeiträume als Teil des Umstellungszeitraumes, siehe `AustrianLawLean.GebG.Eingaben`) gilt erst seit 1. Oktober 2023 (BGBl. I Nr. 110/2023, § 37 Abs 47 Z 1 GebG: anzuwenden auf Ansuchen, die nach dem 30. September 2023 gestellt werden). Der Antrag vom 27. September 2021 und die Entscheidung des Verwaltungsgerichtshofs vom 19. September 2023 liegen vor diesem Tag. Die Bestimmung sagt außerdem: „Die in dem Verfahren ausgestellten Schriften und vorgenommenen Amtshandlungen sind von den Verwaltungsabgaben des Bundes befreit.“ Für Ansuchen nach dem 30. September 2023 fällt die Verwaltungsabgabe nach Tarifpost 1 BVwAbgV daher nicht mehr an, das Ergebnis der Entscheidung (Zählung nach Feldstücken) entsteht für solche neuen Fälle nicht. Der Fall bildet die Entscheidung zur damaligen Rechtslage ab und ist ein Test der Tarifpost 1 mit dieser Einschränkung.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ro 2022/07/0015, 19. 9. 2023 (Erkenntnis; das Erkenntnis des Verwaltungsgerichts wird, soweit es die Verwaltungsabgaben mit 6,50 Euro festsetzte, wegen Rechtswidrigkeit des Inhaltes aufgehoben)
* **ECLI:** ECLI:AT:VWGH:2023:RO2022070015.J00
* **RIS-Dokumentnummer:** JWT_2022070015_20230919J00
* **Angewandte Rechtssätze:** Ro 2022/07/0015, RS 5 (`ECLI:AT:VWGH:2023:RO2022070015.J05`): „Für die Frage, ob mehrere Bewilligungen gegeben sind, kommt es darauf an, ob das rechtliche Schicksal der beantragten Bewilligungen verschieden sein kann.“ „Die Anzahl der hiebei erlassenen Bescheide ist ohne rechtliche Bedeutung“; RS 7 (`…J07`): „Erst verschiedene Feldstücke, die als Bewirtschaftungseinheit unterschiedlich bewirtschaftet werden, können hinsichtlich der Anerkennung von Zeiten auf den Umstellungszeitraum verschiedene rechtliche Schicksale haben.“
* **Gefestigtheit:** Die Zählregel (rechtliches Schicksal, unabhängige Inanspruchnahme, Bescheidzahl ohne Bedeutung) ist gefestigt; der VwGH stützt sie auf VwGH 2013/03/0125, Ra 2019/02/0041 und 2011/16/0052. Neu ist die Anwendung auf Feldstücke; dazu gibt es im RIS nur diese Entscheidung (AGENTS.md 4.12: nur gefestigte Rechtsprechung; der Fall ist deshalb ein Test mit diesem Vorbehalt).
* **Tragende Stelle (RIS-Volltext, Randzahl 42):** „Zusammengefasst ist festzuhalten, dass hinsichtlich der Höhe der zu entrichtenden Verwaltungsabgaben nach § 78 AVG iVm der BVwAbgV bei einem Antrag auf rückwirkende Anerkennung früherer Zeiträume als Teil des Umstellungszeitraumes gemäß Art. 10 Abs. 3 VO (EU) 2018/848 auf die Anzahl der zu beurteilenden Feldstücke als einheitliche Bewirtschaftungsfläche abzustellen ist“

## Sachverhalt

Mit Antrag vom 27. September 2021 begehrte ein landwirtschaftlicher Betrieb die rückwirkende Anerkennung früherer Zeiträume als Teil des Umstellungszeitraumes für 16 Feldstücke (Randzahl 1); den Antrag für Feldstück 16 zog er zurück (Randzahl 3). Mit Bescheid vom 27. Dezember 2021 wurde die Umstellungszeit für die 15 Feldstücke (91 Grundstücke) auf zwölf Monate verkürzt; für „diese 91 Bewilligungen (91 Grundstücke) nach Tarifpost 1 € 591,00“ wurden Verwaltungsabgaben vorgeschrieben (Randzahl 4). Das Verwaltungsgericht setzte sie mit 6,50 Euro fest (Randzahl 7); die Behörde erhob Revision.

## Wertungen des Gerichts

* Eine Bewilligung bezieht sich „schon begrifflich nur auf ein Feldstück“ und hat keinen Einfluss auf die anderen; ein sachlicher oder rechtlicher Zusammenhang besteht erst innerhalb eines Feldstückes, nicht zwischen Feldstücken (Randzahl 39). Ein Grundstück eignet sich nicht als Zählmaß, weil es zu zwei Feldstücken gehören kann (Randzahl 40). Im Modell: `Amtshandlung.anzahl = 15`, Tarifpost `Tarifpost.bewilligung`.
* Dass der Betrieb ein im Internet bereitgestelltes Sammelformular benutzte, ändert nichts (Randzahl 43).

## Ergebnis

Spruch: Das Erkenntnis wird aufgehoben, soweit die Verwaltungsabgaben mit 6,50 Euro festgesetzt wurden. Modell: Die Tarifpost 1 kostet 6,50 Euro je Bewilligung; 91 Bewilligungen ergäben nach dem Modell 591,50 Euro; die Behörde schrieb 591,00 Euro vor (Randzahl 4), 50 Cent weniger, was das Modell nicht erklärt (`behoerde_abweichung`); ein Antrag als Einheit 6,50 Euro (so das Verwaltungsgericht, `verwaltungsgericht_ein_antrag`); 15 Feldstücke 97,50 Euro (`feldstuecke_massgeblich`). Der Betrag 97,50 Euro steht nicht in der Entscheidung (der VwGH nennt keinen Betrag); er ist eine Ableitung.

## Verwendete Module

* `AustrianLawLean.BVwAbgV.Tarif`: `Tarifpost`, `Amtshandlung`, `betrag`, `abgabe`, `gewoehnlich`

## Nicht nachgerechnet

* Die Einordnung des Antrags als Bewilligung nach Tarifpost 1 und die Befreiungen (§ 78 Abs 1 AVG); die Unionsrechtsfragen zu Art 10 Abs 3 der Verordnung (EU) 2018/848 und zur Horizontalen GAP-Verordnung.
* Die Gebühren nach dem Gebührengesetz 1957, die der Betrieb ebenfalls bekämpfte (das Verwaltungsgericht hielt sich dafür für unzuständig, Randzahl 7).
* Der Zeitablauf (Gebührenschuld, Zahlungsfrist von zwei Wochen) und die Wirkung der erst seit 1. Oktober 2023 geltenden Tarifpost 6 Abs 3 lit d GebG (Eingabengebühr je Feldstück, Befreiung des Verfahrens von den Verwaltungsabgaben des Bundes; siehe Vorbehalt), die im Modell nicht abgebildet ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.VerwaltungsabgabeFeldstuecke

open AustrianLawLean.BVwAbgV.Tarif

/-- **Frage:** 91 Bewilligungen (91 Grundstücke) nach Tarifpost 1: Ergibt das die von der Behörde vorgeschriebenen 591,00 Euro? **Antwort:** Nein, das Modell rechnet 91 × 6,50 Euro = 591,50 Euro (59.150 Cent), die Behörde schrieb 591,00 Euro vor (Randzahl 4); die Abweichung von 50 Cent erklärt die Entscheidung nicht. Ohnehin hält der VwGH nicht die Grundstücke, sondern die Feldstücke für das Zählmaß (Randzahl 42), diese Rechnung ist also verworfen. -/
theorem behoerde_abweichung :
    abgabe (gewoehnlich ⟨.bewilligung, 91⟩) = .abgabe 59150 ∧ 59150 - 59100 = 50 := by
  decide

/-- **Frage:** Ist ein einziger Antrag, wie das Verwaltungsgericht annahm, nur eine Bewilligung zu 6,50 Euro? **Antwort:** Nein, das ist nicht die Rechnung des VwGH: Das Modell ergäbe zwar 650 Cent, die Entscheidung hebt diese Festsetzung aber auf, weil mehrere Feldstücke mehrere Bewilligungen mit verschiedenem rechtlichem Schicksal sind (Randzahlen 38 und 39). -/
theorem verwaltungsgericht_ein_antrag :
    abgabe (gewoehnlich ⟨.bewilligung, 1⟩) = .abgabe 650 := by
  decide

/-- **Frage:** Bei 15 bewilligten Feldstücken (nach Rücknahme für Feldstück 16): Beträgt die Verwaltungsabgabe nach der Zählregel des VwGH 97,50 Euro? **Antwort:** Ja, 97,50 Euro (9.750 Cent): 15 Feldstücke zu je 6,50 Euro. Der Betrag ist abgeleitet; er steht nicht in der Entscheidung, deren Zählmaß er folgt (Randzahl 42). -/
theorem feldstuecke_massgeblich :
    abgabe (gewoehnlich ⟨.bewilligung, 15⟩) = .abgabe 9750 := by
  decide

/-- Beispiel (Gegenprobe zur Obergrenze): Die Abgabe für 15 Feldstücke liegt weit unter 1 090 Euro, die Obergrenze spielt hier keine Rolle. -/
theorem obergrenze_unbeteiligt : betrag ⟨.bewilligung, 15⟩ < hoechstbetrag := by
  decide

end AustrianLawLean.Praxisfaelle.VerwaltungsabgabeFeldstuecke
