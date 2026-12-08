import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Abgaben auf die Nächtigung in den neun Ländern: Ortstaxe, Nächtigungstaxe, Nächtigungsabgabe, Aufenthaltsabgabe, Gästetaxe (Landesrecht)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py ... --land ... --datum`), und die im RIS schon kundgemachten
Fassungen ab 1. Jänner 2027 (Niederösterreich § 15, Salzburg § 5a Mobilitätsbeitrag ab 1. Mai 2027, Steiermark Verordnung Abs 2 ab 1. Jänner 2027, Wien § 14 ab 1. Juli 2027).
**Beträge, die nur im Landesgesetzblatt (Applikation `LgblAuth` der RIS-Schnittstelle) stehen**, sind gelesen, wo sie auffindbar waren: Niederösterreich (Kundmachungen
LGBl. Nr. 66/2025 und LGBl. Nr. 40/2026), Oberösterreich (Kundmachung LGBl. Nr. 63/2026). Nicht gefunden (**nicht gefunden, nicht „gibt es nicht“**): ein Tarifblatt des Burgenlandes
nach § 21 Abs 3 (auch eine Websuche im Review vom 8. Dezember 2026 fand keines), die Verordnungen der Tourismusverbände nach § 6 Abs 2 des Tiroler Aufenthaltsabgabegesetzes
(Tirol: Verordnungsblatt), die Verlautbarung des Höchstbetrags der Gästetaxe im Amtsblatt (Vorarlberg; ebenfalls ohne Fund bei der Websuche) und die Sätze der Gemeinden (Taxordnungen).
**Kärnten:** Eine Kundmachung zur Indexanpassung nach § 4 Abs 4 K-AAG gibt es noch nicht, weil sie nach § 14 Abs 2 K-AAG „erstmals im ersten Quartal 2028“ anzuwenden ist; bis dahin gilt der Betrag im Gesetz
(`LKT40021109`). Das K-AAG ist am 1. November 2026 in Kraft getreten (§ 14 Abs 1) und hat das Kärntner Orts- und Nächtigungstaxengesetz (K-ONTG) ersetzt (§ 14 Abs 4); für frühere Monate liefert das Modell für Kärnten keinen Satz.
**Konsolidierter Text:** Das RIS führt die jährlich valorisierten Beträge im konsolidierten Gesetzestext (Niederösterreich: Stammfassung 2,90 und 2,50 Euro, ab 1. 1. 2026 3,00 und 2,60 Euro nach der Kundmachung; Salzburg: bis 30. 11. 2023 1,80 und 2,45 Euro, ab 1. 12. 2023 1,95 und 2,65 Euro nach
der Verordnung LGBl. Nr. 83/2023, ab 1. 10. 2024 3,00 und 4,00 Euro nach einer Novelle des Jahres 2024); „Betrag im Gesetz“ meint hier immer den konsolidierten Text.
**Keine Vollständigkeitsbehauptung:** Gelesen ist je Land das Gesetz der Abgabe auf die Nächtigung (Bestimmungen über Abgabepflicht, Befreiungen, Höhe, Einhebung, Haftung und Meldung);
Ausführungsverordnungen sind nur gelesen, wo unten genannt.

| Land | Abgabe, Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Ortstaxe, Burgenländisches Tourismusgesetz 2021, §§ 20 und 21 | `LBG40029013`, `LBG40029030` |
| Kärnten | Aufenthaltsabgabe samt Infrastruktur- und Mobilitätsbeitrag, K-AAG, §§ 1 bis 7 und § 14 | `LKT40021096`, `LKT40021097`, `LKT40021098`, `LKT40021099`, `LKT40021100`, `LKT40021101`, `LKT40021102`; `LKT40021109` |
| Niederösterreich | Nächtigungstaxe, NÖ Tourismusgesetz 2023, §§ 13 bis 20 | `LNO40083506`, `LNO40067469`, `LNO40081634` (ab 1. 1. 2027 `LNO40087789`), `LNO40067471`, `LNO40067472`, `LNO40067474`, `LNO40067475` |
| Oberösterreich | Ortstaxe, Oö. Tourismusgesetz 2018, §§ 47 bis 52 | `LOO40024546`, `LOO40024547`, `LOO40018509`, `LOO40024548`, `LOO40024549`, `LOO40018512` |
| Salzburg | Allgemeine Nächtigungsabgabe samt Mobilitätsbeitrag, Salzburger Nächtigungsabgabengesetz, §§ 1, 4 bis 8; Verordnung LGBl. Nr. 83/2023 | `LSB40028518`, `LSB40028519`, `LSB40028520`, `LSB40028747`, `LSB40028522`, `LSB40028524`; `LSB40027625` |
| Steiermark | Nächtigungsabgabe, Steiermärkisches Nächtigungsabgabegesetz (StNAG), §§ 2 bis 5; Verordnung LGBl. Nr. 75/2026; Kurabgabegesetz 1980 | `LST40033172`, `LST40033085`, `LST40029456`, `LST40022111`; `LST40036431`, `LST40036432` (ab 1. 1. 2027 `LST40036434`); `LST40022624`, `LST40010272` |
| Tirol | Aufenthaltsabgabe, Tiroler Aufenthaltsabgabegesetz 2003, §§ 3 bis 10 | `LTI40030196`, `LTI40051515`, `LTI40030198`, `LTI40051516`, `LTI40030200`, `LTI40051517`, `LTI40042971` |
| Vorarlberg | Gästetaxe, Tourismusgesetz, §§ 13 bis 18 | `LVB40033105`, `LVB40041482`, `LVB40043988`, `LVB40033106`, `LVB40041483`, `LVB40033107`, `LVB40043989` |
| Wien | Ortstaxe, Wiener Tourismusförderungsgesetz, §§ 11 bis 15 | `LWI40011548`, `LWI40017988`, `LWI40014672`, `LWI40017989` (ab 1. 7. 2027 `LWI40017990`), `LWI40014673` |

Zitate (Wortlaut RIS):
* **Tirol, § 6 Abs 1 und 2 (`LTI40051516`):** „Die Abgabe für Nächtigungen in Beherbergungsbetrieben beträgt 2,60 Euro je Person und Nächtigung.“ „Die Landesregierung hat durch Verordnung für das Gebiet eines
  Tourismusverbandes die Abgabe höchstens mit fünf Euro festzusetzen, sofern dies zur Erfüllung der Aufgaben des Tourismusverbandes erforderlich ist.“ Befreiung § 4 Abs 1 lit f (`LTI40051515`): „Nächtigungen von Personen bis zum Ende des
  Kalenderjahres, in dem sie das 15. Lebensjahr vollenden“; lit a: „Nächtigungen von Personen in der Gemeinde, in der sie ihren Hauptwohnsitz haben“. § 7 Abs 1 (`LTI40030200`): „ist die nächtigende Person zur Entrichtung der Abgabe verpflichtet. Der
  Abgabenschuldner hat die Abgabe spätestens am Tag ihrer Fälligkeit an den Unterkunftgeber zu entrichten.“ § 10 Abs 1 (`LTI40042971`): „Der Unterkunftgeber haftet für die Entrichtung der Abgabe, soweit er zu deren Abfuhr verpflichtet ist.“
* **Kärnten, § 4 Abs 1 K-AAG (`LKT40021099`):** „Die Höhe der Aufenthaltsabgabe gemäß § 2 Abs. 1 beträgt 3,60 Euro, jene des Infrastruktur- und Mobilitätsbeitrages 0,90 Euro je Aufenthaltstag oder Nächtigung.“
  Befreiung § 3 Abs 1 Z 3 (`LKT40021098`): „Jugendliche bis zum Ende des Kalenderjahres, in dem sie das 16. Lebensjahr vollenden“. § 7 Abs 1 und 3 (`LKT40021102`): „Der Unterkunftgeber ist verpflichtet, die Abgabe vom Abgabenschuldner einzuheben.“
  „Der Unterkunftgeber haftet für die Erfüllung der Abgabepflicht durch den Abgabenschuldner.“ § 6 Abs 1 (`LKT40021101`): Meldung jeder Ankunft und Abreise „innerhalb von 24 Stunden“.
* **Wien, § 14 (`LWI40017989`, ab 1. 7. 2027 `LWI40017990`):** „Die Ortstaxe beträgt je Aufenthalt im Sinne des § 11 5 vH der Bemessungsgrundlage (§ 12).“ Ab 1. Juli 2027: „8 vH der Bemessungsgrundlage“. § 12: „Bemessungsgrundlage ist das Entgelt für den Aufenthalt im Sinne
  des § 11“, ausgenommen „a) die Umsatzsteuer; b) das Entgelt für das Frühstück im ortsüblichen Ausmaß.“ § 11 Abs 3: „Minderjährige, die sich in Wien zum Schulbesuch oder zur Berufsausbildung oder in Jugendherbergen aufhalten, Studierende an Wiener Hoch- und
  Fachschulen und Personen, die länger als drei Monate ununterbrochen Aufenthalt nehmen, sind von der Entrichtung der Ortstaxe befreit.“ (eine Altersgrenze für Kinder steht nicht im Gesetz). § 13 Abs 1: „Die Inhaber und Inhaberinnen der im § 11 genannten Unterkünfte haften
  für die Begleichung der Ortstaxe durch die Gäste.“
* **Niederösterreich, §§ 14, 15, 17 und 19 (`LNO40067469`, `LNO40081634`, `LNO40067472`, `LNO40067474`):** „Von der Entrichtung der Nächtigungstaxe sind befreit: 1. Personen bis zum vollendeten 15. Lebensjahr“. „Die Höhe der Nächtigungstaxe beträgt pro Person und Nächtigung: für
  Kurortgemeinden: € 3,00 für Nicht-Kurortgemeinden: € 2,60“ (ab 1. 1. 2027 nach `LNO40087789` 3,10 und 2,70 Euro). Kundmachung LGBl. Nr. 66/2025: „Ab 1. Jänner 2026 lauten die in § 15 Abs. 1 … angeführten Beträge: für Kurortgemeinden: statt bisher € 2,90 € 3,00 für
  Nicht-Kurortgemeinden: statt bisher € 2,50 € 2,60“; Kundmachung LGBl. Nr. 40/2026: „Ab 1. Jänner 2027 beträgt die Nächtigungstaxe … für Kurortgemeinden: statt bisher € 3,00 € 3,10 für Nicht-Kurortgemeinden: statt bisher € 2,60 € 2,70“.
  § 17 Abs 3: „Mit der Entrichtung der Nächtigungstaxe an den Unterkunftgeber wird dieser Schuldner.“ § 19: „Der Unterkunftgeber haftet für die Entrichtung und Abfuhr der Nächtigungstaxe.“
* **Oberösterreich, §§ 48, 50 und 52 (`LOO40024547`, `LOO40024548`, `LOO40018512`):** „Die Ortstaxe beträgt 2,40 Euro je Nächtigung.“ mit dem Hinweis des RIS: Kundmachung LGBl. Nr. 63/2026: „Die Ortstaxe gemäß § 48 Abs. 1 Oö. Tourismusgesetz 2018 beträgt ab dem 1. November 2026 2,60 Euro je Nächtigung.“
  Befreiung: „Personen bis zum Ende des Kalenderjahres, in dem sie das 15. Lebensjahr vollenden“. Haftung: „Die Haftung entfällt, wenn die Ortstaxe ohne Verschulden der Unterkunftgeberin bzw. des Unterkunftgebers oder des Diensteanbieters nicht entrichtet wurde.“
* **Salzburg, § 5 Abs 2 und § 5a Abs 1 (`LSB40028520`, `LSB40028747`):** „Die Höhe der allgemeinen Nächtigungsabgabe darf für jede Nächtigung folgende Beträge nicht überschreiten: 1. in Gemeinden, in denen kein Tourismusverband oder ein Tourismusverband der Ortsklasse C (§ 34 S.TG 2003)
  besteht: – von 1. Oktober 2024 bis 30. September 2026 3,00 € – ab 1. Oktober 2026 3,50 € 2. in Gemeinden, in denen ein Tourismusverband der Ortsklasse B oder A besteht: – von 1. Oktober 2024 bis 30. September 2026 4,00 € – ab 1. Oktober 2026 5,00 €“ und „20 % des in Betracht
  kommenden Höchstbetrages dürfen nicht unterschritten werden.“ Mobilitätsbeitrag: „1. von 1. Mai 2025 bis 30. April 2027 0,50 € 2. ab 1. Mai 2027 1,10 €“. Die Verordnung LGBl. Nr. 83/2023 § 1 (`LSB40027625`, im RIS in der geltenden Fassung) lautet: „… darf für jede Nächtigung folgende Beträge nicht
  überschreiten: 1. … Ortsklasse C … 1,95 € 2. … Ortsklasse B oder A … 2,65 €“. Befreiung § 4 Abs 1 Z 8: „Personen bis zum vollendeten 15. Lebensjahr“. § 6: „Mit der Einhebung wird die Unterkunftgeberin oder der Unterkunftgeber Abgabenschuldnerin oder Abgabenschuldner.“
* **Steiermark, StNAG §§ 3 und 4 (`LST40033085`, `LST40029456`) und Verordnung (`LST40036431`):** „Von der Abgabepflicht ausgenommen sind: 1. Kinder und Jugendliche bis zur Vollendung des 15. Lebensjahres“. „Die Nächtigungsabgabe beträgt pro Person und Nächtigung in Schutzhäusern und Schutzhütten 1,50 Euro,
  auf Camping-, Wohnwagen-, Wohnmobil- und Mobilheimplätzen 2 Euro und in allen sonstigen Beherbergungsbetrieben 2,50 Euro.“ Verordnung LGBl. Nr. 75/2026 § 1 Abs 1: „in Schutzhäusern und Schutzhütten 1,70 Euro, … 2,20 Euro … in allen sonstigen Beherbergungsbetrieben 2,80 Euro“; § 2 Z 1:
  „Diese Bestimmung ist für alle Unterkunftnahmen ab 1. Dezember 2026 anzuwenden.“ Haftung § 4 Abs 3: „Die Einhebungspflichtigen haften für die richtige Abfuhr der Abgabe insoweit, als ihre eigene Rechnung vom Gast beglichen wurde.“
* **Burgenland, §§ 20 und 21 (`LBG40029013`, `LBG40029030`):** „Von der Ortstaxe sind befreit: 1. Personen bis zum vollendeten 18. Lebensjahr“. „Die Höhe der Ortstaxe beträgt 4,50 Euro pro Person und Tag der entgeltlichen Beherbergung“; „Der Betrag gemäß Abs. 1 unterliegt der Wertbeständigkeit.“
  „Mit Einhebung der Abgabe wird der Unterkunftgeber zum Abgabenschuldner. Die Unterkunftgeber haften für die Entrichtung und Abfuhr der Ortstaxe an die Gemeinde.“
* **Vorarlberg, §§ 13 bis 17 (`LVB40033105`, `LVB40041482`, `LVB40043988`, `LVB40033106`, `LVB40033107`):** „Abgabepflichtig sind alle Gäste, die im Gemeindegebiet nächtigen.“ „Von der Abgabepflicht sind befreit: a) Personen, die das 14. Lebensjahr noch nicht vollendet haben, und Schüler, die sich wegen des
  Schulbesuches außerhalb ihres Hauptwohnsitzes aufhalten“. „Die Gästetaxe ist mit höchstens 3,80 Euro je Nächtigung festzusetzen. Dieser Betrag ändert sich ab 2018 zu Beginn eines jeden Kalenderjahres in dem Ausmaß, in dem sich der vom Amt der Landesregierung kundgemachte durchschnittliche
  Lebenshaltungskostenindex des zweitvorangegangenen Jahres gegenüber dem Jahr 2015 geändert hat. Die Landesregierung hat den für das folgende Jahr geltenden Höchstbetrag im Amtsblatt zu verlautbaren.“ § 17 Abs 2: „Der Unterkunftsgeber ist verpflichtet, die Gästetaxe vom Abgabenschuldner einzuheben und haftet für die Erfüllung der Abgabepflicht.“

## Rechtsprechung

* VwGH 27. 8. 2026, Ro 2025/13/0005 (Vorarlberger Gästetaxe, § 15 Abs 1 lit b Tourismusgesetz): Rechtssatz: „Die Abgabepflicht betreffend die Ortstaxe knüpft an die Nächtigung im Gemeindegebiet an. Die Befreiungsbestimmung kann daher nicht von der Anwesenheit während des Tages abhängig sein.“
  Das Modell bildet die Befreiung wegen Berufstätigkeit nur als Grund (`Grund.berufstaetigkeit`) ab, nicht die Dauer von drei Wochen. Eine einzelne Entscheidung ist kein gefestigter Stand; deshalb **kein Praxisfall**.
* VwGH 4. 9. 2025, Ro 2024/13/0021 (Wiener Ortstaxe für Privatunterkünfte): Rechtssatz: „Der Geltungsbereich bezüglich des Gegenstandes der Ortstaxe ist gleich geblieben.“ (Zitat der Materialien im Rechtssatz). Nicht modelliert (Gegenstand der Abgabe).

## Spannungen

* **Salzburg: Höchstbeträge im Gesetz und in der Verordnung weichen ab.** Das Gesetz nennt 3,00/4,00 Euro (ab 1. Oktober 2026 3,50/5,00 Euro), die Verordnung LGBl. Nr. 83/2023 (im RIS in der geltenden Fassung) 1,95/2,65 Euro. Nach § 5 Abs 6 setzt die Landesregierung die Beträge „durch Verordnung entsprechend den
  Änderungen des … Verbraucherpreisindex 2020 … neu fest“. Die Fassungen im RIS zeigen, woher die Zahlen kommen: Bis 30. 11. 2023 stand im Gesetz 1,80 und 2,45 Euro, die Verordnung (Rechtsgrundlage §§ 5 Abs 6 und 15 Abs 2 SNAG) hob den konsolidierten Text ab 1. 12. 2023 auf 1,95 und 2,65 Euro, und ab 1. 10. 2024 steht im Gesetz 3,00 und 4,00 Euro (Novelle des Jahres 2024).
Die Beträge der Verordnung sind also der frühere Gesetzeswert. Ob die nicht aufgehobene Verordnung neben dem späteren Gesetzestext noch etwas bestimmt, ist **nicht geklärt** (Rechtsfrage); das Modell führt beide und bestimmt keinen geltenden Wert (`satz` hat für Salzburg `geltend = none`). `salzburg_verordnung_unter_gesetz` weist die Zahlen aus.
* **Altersgrenzen ‚bis zum vollendeten N. Lebensjahr‘ (Niederösterreich, Salzburg, Burgenland) und ‚bis zur Vollendung‘ (Steiermark) sind nicht ausdrücklich geregelt: Lesart.** Das Modell liest: befreit ist, wer das N. Lebensjahr am Tag der Nächtigung noch nicht vollendet hat (`Altersgrenze.unterVollendetem`).
  Wer am Tag der Nächtigung genau N Jahre alt wird, zahlt danach. Nach der Gegenlesart (‚bis einschließlich zum N. Geburtstag‘) wäre er noch befreit. Im Gesetzestext von Salzburg steht „vom vollendeten 15. bis zum vollendeten 21. Lebensjahr“ (§ 4 Abs 1 Z 9), was die Lesart stützt (Lesart, nicht belegt).
* **Kärnten: Der Verweis des K-TAG auf das Kärntner Orts- und Nächtigungstaxengesetz** (siehe `TourismusAbg.Tourismusbeitrag`) und das K-AAG: Das K-AAG ist die Abgabe auf die Nächtigung und seit 1. November 2026 in Kraft; es hat das K-ONTG außer Kraft gesetzt (§ 14 Abs 4 K-AAG). § 6 Abs 3 K-TAG nennt das K-ONTG im RIS-Stand vom 7. Dezember 2026 weiterhin. Die Ortstaxe der Gemeinden kennt das Modell nicht.

## Befunde

* **Wien kennt keine Altersgrenze und bemisst nach dem Entgelt (`abgabe`, `wienOrtstaxe`).** In den anderen acht Ländern gilt ein fester Betrag je Nacht und Person mit Altersbefreiung (14 bis 18 Jahre); in Wien zahlen Kinder mit (5 vH, ab 1. 7. 2027 8 vH des Entgelts ohne Umsatzsteuer und ohne Frühstück), befreit sind nur Minderjährige zum Schulbesuch, zur Berufsausbildung und in Jugendherbergen (§ 11 Abs 3, im Modell als Gründe `Grund.schulAusbildung` und `Grund.jugendeinrichtung`, ohne Altersprüfung).
* **Altersgrenzen reichen von 14 Jahren (Vorarlberg) bis 18 Jahren (Burgenland); Tirol und Oberösterreich befreien bis zum Ende des Kalenderjahres der Vollendung des 15., Kärnten des 16. Lebensjahres (`altersgrenze`, `jugendlicher_unterschied`).**
* **Salzburg: zwei Beträge nebeneinander (Gesetz, Verordnung, `salzburg_verordnung_unter_gesetz`); Mobilitätsbeitrag steigt am 1. Mai 2027 von 0,50 auf 1,10 Euro (`mobilitaet_steigt_mai_2027`).**
* **Niederösterreich: Die Beträge ändern sich jährlich nach § 15 Abs 2; die Kundmachungen LGBl. Nr. 66/2025 und LGBl. Nr. 40/2026 nennen 3,00/2,60 Euro für 2026 und 3,10/2,70 Euro für 2027, und der konsolidierte Gesetzestext des RIS führt dieselben Beträge (Stammfassung: 2,90/2,50 Euro); `Satz.gesetz` und `Satz.geltend` sind hier gleich (`noe_kundmachung_gleich_gesetz`).**
* **Steiermark: Die Verordnung erhöht alle drei Sätze ab Unterkunftnahmen vom 1. 12. 2026 um 30 Cent, 20 Cent und 20 Cent über das Gesetz (`stmk_verordnung_ueber_gesetz`), der Pauschbetrag für abgestellte mobile Unterkünfte von 120 Euro auf 132,20 Euro ab 1. 1. 2027 (`stmkPauschale`).**
* **Kärnten: Das Pauschale für Ferienwohnungen ist ein Vielfaches der Aufenthaltsabgabe von 3,60 Euro (75, 150, 225 und 300 Nächte, `kaernten_pauschale_vielfaches`).**

**Annahmen:** (1) Beträge in Cent; die Fassung ist durch `Monat` (Jahr mal 100 plus Monat) gegeben, Änderungen gelten ab dem Monatsersten; die Fassungen des 7. 12. 2026 sind `202612`, die ab 1. 1. 2027 `202701`, Wien ab 1. 7. 2027 `202707`.
(2) Die Entscheidung ‚fester Betrag oder Höchstsatz‘ folgt dem Wortlaut: Wo das Gesetz den Betrag nennt (Burgenland, Kärnten, Niederösterreich, Oberösterreich, Steiermark, Tirol), ist er fest (Tirol: durch Verordnung für ein Tourismusverbandsgebiet bis fünf Euro erhöhbar, Niederösterreich: bis zum Doppelten, Oberösterreich: bis zum Dreifachen);
wo die Gemeinde oder der Tourismusverband festsetzt (Salzburg, Vorarlberg), nennt das Gesetz die Obergrenze. (3) Der **Grundbetrag** ist der Gesetzestext, der **geltende Wert** der Wert nach Kundmachung oder Verordnung, soweit gelesen; `Quelle` wählt eines der beiden. Wo `geltend = none` ist, wurde kein geltender Wert gefunden (nicht: es gibt keinen).
(4) Das Alter steht im Modell nur über das Geburtsdatum, die übrigen Befreiungen über einen **behaupteten** Grund aus der Liste des Landes, den das Modell nicht prüft. (5) Die Wiener Ortstaxe wird nicht gerundet (kein Rundungsschritt im Wortlaut; Abrundung auf ganze Cent). (6) `Gast.hauptwohnsitzInGemeinde` bedeutet in Kärnten „Wohnsitz“ (K-AAG § 2 Abs 1: „ohne dort einen Wohnsitz zu haben“).

## Nicht modelliert

* Die Zusatzabgaben nach dem Steiermärkischen Kurabgabegesetz 1980 (Kurort, Höchstbetrag ein Euro, Befreiung bis zur Vollendung des 15. Lebensjahres, § 3 Abs 1 und § 2 Abs 2 lit b; Landes-Kurabgabeverordnung 2024 mit 0,40 bis 1,00 Euro je Kurort), die Forschungsinstitutsabgabe und die besondere Nächtigungsabgabe in Salzburg, die Freizeitwohnsitz- und Campingpauschalen in Tirol, die Ferienwohnungen im Übrigen (nur das Kärntner Pauschale als Beispiel), die Ortstaxen der Gemeinden in Kärnten, das Pauschale für dauernd abgestellte Wohnwägen in Kärnten (190 Euro je Kalenderjahr, § 4 Abs 3 K-AAG), die Festsetzung in den Kurbezirken in Salzburg (§ 5 Abs 5 SNAG, abweichende Zuständigkeit), die Voraussetzung für den Satz auf Campingplätzen in Kärnten.
* Die Erhöhung durch Verordnung der Landesregierung (Tirol bis fünf Euro, Niederösterreich bis zum Doppelten, Oberösterreich bis zum Dreifachen) ist nur als Eingabe zugelassen, nicht die Verordnungen selbst (nicht gelesen). Die Tourismusverbands- und Gemeindesätze (Salzburg, Vorarlberg) sind Eingaben.
* Befreiungen im Einzelnen (Dauer, Nachweis, Mindestgrenzen, Personenkreise), die Dauer des Aufenthalts (Tirol: Abgabe ab der ersten Nächtigung; Burgenland endet nach 61 Tagen, Niederösterreich nach 60 Nächten; eine Höchstdauer fand sich in Oberösterreich in den gelesenen Bestimmungen nicht), Fälligkeit, Verfahren, Strafen, Datenübermittlung, Diensteanbieter.
* Die Aufteilung des Aufkommens (Burgenland 20, 22 und 58 vH; Niederösterreich Land und Gemeinde).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TourismusAbg.Naechtigungsabgabe

open AustrianLawLean.Grundlagen

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Die Fassung als Jahr mal 100 plus Monat (zum Beispiel `202612` für Dezember 2026); Änderungen gelten ab dem Monatsersten. -/
abbrev Monat := Nat

/-- Worauf die Abgabe bemessen wird. -/
inductive Bemessung where
  /-- Fester Betrag je Nächtigung und Person (Burgenland: je Person und Tag der entgeltlichen Beherbergung). -/
  | jeNaechtigung
  /-- Hundertsatz des Entgelts für den Aufenthalt (Wien). -/
  | prozentDesEntgelts
  deriving DecidableEq, Repr

/-- Die Befreiung nach dem Alter. -/
inductive Altersgrenze where
  /-- Keine Altersbefreiung im Gesetz (Wien). -/
  | keine
  /-- Befreit, solange das n-te Lebensjahr noch nicht vollendet ist (Lesart bei „bis zum vollendeten“ und „bis zur Vollendung“; Vorarlberg: „noch nicht vollendet“). -/
  | unterVollendetem (n : Nat)
  /-- Befreit bis zum Ende des Kalenderjahres, in dem das n-te Lebensjahr vollendet wird. -/
  | bisEndeKalenderjahr (n : Nat)
  deriving DecidableEq, Repr

/-- Gründe für eine Befreiung, soweit das Gesetz des Landes sie nennt (Auswahl nach Wortlaut; Einzelheiten stehen nicht im Modell). -/
inductive Grund where
  /-- Schulbesuch, Lehre, Berufsausbildung, Studium. -/
  | schulAusbildung
  /-- Wehr- oder Zivildienst. -/
  | wehrZivildienst
  /-- Längere Berufstätigkeit am Ort (Dauer je Land verschieden). -/
  | berufstaetigkeit
  /-- Besuch bei nahen Angehörigen, die am Ort wohnen. -/
  | besuchAngehoerige
  /-- Krankenanstalt, Pflege- und Sozialeinrichtung. -/
  | krankenanstaltSozial
  /-- Schutzhütte mit überwiegendem Lagerbetrieb (Tirol: abgelegene Schutzhütte). -/
  | schutzhuette
  /-- Menschen mit Behinderung (Grad der Behinderung je Land verschieden). -/
  | behinderung
  /-- Kriegsopfer, Opferfürsorge. -/
  | kriegsopfer
  /-- Jugendeinrichtung: Jugendherberge, Ferienlager, Jugendorganisation. -/
  | jugendeinrichtung
  /-- Einsatzkräfte und Katastrophenfall. -/
  | einsatzKatastrophe
  /-- Langer Aufenthalt als Befreiungsgrund (Wien länger als drei Monate; Vorarlberg, Kärnten drei Monate; Steiermark ab dem dritten Monat; Niederösterreich ab dem dritten Monat; nicht Burgenland, dort endet die Abgabepflicht nach 61 Tagen). -/
  | langaufenthalt
  /-- Asylwerber und Grundversorgung (Niederösterreich, Steiermark). -/
  | asylGrundversorgung
  deriving DecidableEq, Repr

/-- Wie der Unterkunftgeber für die Abgabe haftet. -/
inductive Haftung where
  /-- Der Unterkunftgeber haftet für die Entrichtung und Abfuhr. -/
  | voll
  /-- Haftung entfällt, wenn die Abgabe ohne sein Verschulden nicht entrichtet wurde (Tirol: uneinbringliches Entgelt; Oberösterreich). -/
  | entfaelltOhneVerschulden
  /-- Haftung nur, soweit die eigene Rechnung vom Gast beglichen wurde (Steiermark). -/
  | nurSoweitRechnungBeglichen
  deriving DecidableEq, Repr

/-- Wer die Abgabe schuldet. -/
inductive Schuldner where
  /-- Der Gast (die nächtigende Person) ist Abgabenschuldner. -/
  | gast
  deriving DecidableEq, Repr

/-- Die Regelung der Abgabe auf die Nächtigung in einem Land. -/
structure Abgabe where
  /-- Name der Abgabe nach dem Gesetz des Landes. -/
  name : String
  /-- Bemessung. -/
  bemessung : Bemessung
  /-- Befreiung nach dem Alter. -/
  altersgrenze : Altersgrenze
  /-- Befreit sind Personen mit Hauptwohnsitz in der Gemeinde (Kärnten: mit Wohnsitz). -/
  hauptwohnsitzBefreit : Bool
  /-- Gründe für Befreiungen, die das Gesetz nennt. -/
  gruende : List Grund
  /-- Abgabenschuldner. -/
  schuldner : Schuldner
  /-- Der Unterkunftgeber hebt die Abgabe ein (in allen Ländern). -/
  unterkunftgeberHebtEin : Bool
  /-- Der Unterkunftgeber wird mit der Einhebung selbst Abgabenschuldner (Burgenland, Niederösterreich, Oberösterreich, Salzburg). -/
  unterkunftgeberWirdSchuldner : Bool
  /-- Haftung des Unterkunftgebers. -/
  haftung : Haftung
  /-- Meldepflicht und Abfuhr in einem Satz (Fundstelle in Klammern). -/
  meldepflicht : String

/-- Die Regelung je Land (Tabelle der oben gelesenen Bestimmungen). -/
def abgabe : Land → Abgabe
  | .burgenland =>
    { name := "Ortstaxe", bemessung := .jeNaechtigung, altersgrenze := .unterVollendetem 18, hauptwohnsitzBefreit := false,
      gruende := [.krankenanstaltSozial, .behinderung, .einsatzKatastrophe, .schulAusbildung],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := true, haftung := .voll,
      meldepflicht := "Digitales Meldewesen: An- und Abreise binnen 24 Stunden, monatlich bis zum 10. Tag des Folgemonats Abgabenerklärung (§ 20 Abs 7)" }
  | .kaernten =>
    { name := "Aufenthaltsabgabe samt Infrastruktur- und Mobilitätsbeitrag", bemessung := .jeNaechtigung, altersgrenze := .bisEndeKalenderjahr 16,
      hauptwohnsitzBefreit := true,
      gruende := [.krankenanstaltSozial, .besuchAngehoerige, .schulAusbildung, .einsatzKatastrophe, .behinderung, .berufstaetigkeit, .schutzhuette, .langaufenthalt],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := false, haftung := .voll,
      meldepflicht := "Meldung jeder Ankunft und Abreise innerhalb von 24 Stunden über das elektronische Meldesystem (§ 6 Abs 1 und 2)" }
  | .niederoesterreich =>
    { name := "Nächtigungstaxe", bemessung := .jeNaechtigung, altersgrenze := .unterVollendetem 15, hauptwohnsitzBefreit := true,
      gruende := [.jugendeinrichtung, .schulAusbildung, .wehrZivildienst, .asylGrundversorgung, .langaufenthalt, .krankenanstaltSozial, .schutzhuette],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := true, haftung := .voll,
      meldepflicht := "Abfuhr bis zum 15. des Folgemonats; Meldung der Zahl der Personen und Nächtigungen zugleich mit der Abfuhr (§ 17 Abs 3, § 20 Abs 1)" }
  | .oberoesterreich =>
    { name := "Ortstaxe", bemessung := .jeNaechtigung, altersgrenze := .bisEndeKalenderjahr 15, hauptwohnsitzBefreit := true,
      gruende := [.schulAusbildung, .wehrZivildienst, .jugendeinrichtung, .einsatzKatastrophe],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := true, haftung := .entfaelltOhneVerschulden,
      meldepflicht := "Gästeverzeichnis binnen 48 Stunden nach der Ankunft; Abfuhr monatlich bis zum Letzten des Folgemonats (§ 49 Abs 2, § 51 Abs 2)" }
  | .salzburg =>
    { name := "Allgemeine Nächtigungsabgabe samt Mobilitätsbeitrag", bemessung := .jeNaechtigung, altersgrenze := .unterVollendetem 15,
      hauptwohnsitzBefreit := false,
      gruende := [.berufstaetigkeit, .schulAusbildung, .besuchAngehoerige, .krankenanstaltSozial, .schutzhuette, .jugendeinrichtung, .kriegsopfer, .behinderung],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := true, haftung := .voll,
      meldepflicht := "Abgabenerklärung je Kalendermonat bis zum 15. des darauffolgenden zweiten Monats (§ 8 Abs 1)" }
  | .steiermark =>
    { name := "Nächtigungsabgabe", bemessung := .jeNaechtigung, altersgrenze := .unterVollendetem 15, hauptwohnsitzBefreit := true,
      gruende := [.schulAusbildung, .krankenanstaltSozial, .langaufenthalt, .berufstaetigkeit, .asylGrundversorgung],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := false, haftung := .nurSoweitRechnungBeglichen,
      meldepflicht := "Einzahlung vierteljährlich bis zum 15. Jänner, April, Juli und Oktober; Abgabenerklärung bis 31. März für das Vorjahr (§ 5)" }
  | .tirol =>
    { name := "Aufenthaltsabgabe", bemessung := .jeNaechtigung, altersgrenze := .bisEndeKalenderjahr 15, hauptwohnsitzBefreit := true,
      gruende := [.berufstaetigkeit, .schulAusbildung, .einsatzKatastrophe, .kriegsopfer, .krankenanstaltSozial, .besuchAngehoerige, .jugendeinrichtung, .schutzhuette],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := false, haftung := .entfaelltOhneVerschulden,
      meldepflicht := "Anzeige des Beherbergungsbetriebs beim Tourismusverband; Abfuhr bis zum Ende des folgenden Monats mit Meldung der Personen und Nächtigungen (§ 7 Abs 1, § 9 Abs 1 und 5)" }
  | .vorarlberg =>
    { name := "Gästetaxe", bemessung := .jeNaechtigung, altersgrenze := .unterVollendetem 14, hauptwohnsitzBefreit := false,
      gruende := [.schulAusbildung, .berufstaetigkeit, .krankenanstaltSozial, .besuchAngehoerige, .langaufenthalt],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := false, haftung := .voll,
      meldepflicht := "Rechnungslegung und Abfuhr zu dem von der Gemeindevertretung durch Verordnung festgelegten Zeitpunkt (§ 17 Abs 3)" }
  | .wien =>
    { name := "Ortstaxe", bemessung := .prozentDesEntgelts, altersgrenze := .keine, hauptwohnsitzBefreit := false,
      gruende := [.schulAusbildung, .jugendeinrichtung, .langaufenthalt],
      schuldner := .gast, unterkunftgeberHebtEin := true, unterkunftgeberWirdSchuldner := false, haftung := .voll,
      meldepflicht := "Abfuhr bis zum 15. des Folgemonats; Abgabenerklärung bis 15. Februar des Folgejahres; Anzeige der Unterkunft binnen zwei Wochen (§ 13 Abs 1, § 15 Abs 1)" }

/-- Die Art der Unterkunft oder der Gemeinde, nach der ein Land verschiedene Sätze nennt. -/
inductive Kategorie where
  /-- Beherbergungsbetrieb allgemein (Niederösterreich: Nicht-Kurortgemeinde; Salzburg: Gemeinde ohne Tourismusverband oder Ortsklasse C; Steiermark: sonstige Beherbergungsbetriebe). -/
  | beherbergung
  /-- Niederösterreich: Kurortgemeinde. -/
  | kurortgemeinde
  /-- Salzburg: Gemeinde mit Tourismusverband der Ortsklasse B oder A. -/
  | hoehereOrtsklasse
  /-- Camping-, Wohnwagen-, Wohnmobil- und Mobilheimplätze (Steiermark, Kärnten; zur Voraussetzung in Kärnten steht nichts im Modell). -/
  | camping
  /-- Schutzhäuser und Schutzhütten (Steiermark). -/
  | schutzhuette
  deriving DecidableEq, Repr

/-- Wer den Satz bestimmt. -/
inductive Art where
  /-- Der Betrag steht fest (Gesetz, Kundmachung oder Verordnung der Landesregierung). -/
  | fester
  /-- Die Gemeinde oder der Tourismusverband setzt bis zu einem Höchstbetrag fest. -/
  | hoechstsatz
  deriving DecidableEq, Repr

/-- Welcher Wert maßgeblich ist: der Grundbetrag im Gesetzestext oder der geltende Wert nach Kundmachung oder Verordnung. -/
inductive Quelle where
  /-- Der Betrag im Gesetz. -/
  | gesetz
  /-- Der geltende Wert nach Kundmachung oder Verordnung (soweit gelesen). -/
  | geltend
  deriving DecidableEq, Repr

/-- Der Satz je Nächtigung und Person in einem Land (Beträge in Cent). -/
structure Satz where
  /-- Feststehend oder Höchstsatz. -/
  art : Art
  /-- Der Betrag oder Höchstbetrag im Gesetz. -/
  gesetz : Nat
  /-- Der geltende Wert nach Kundmachung oder Verordnung, `none`, wenn keiner gefunden wurde. -/
  geltend : Option Nat
  /-- Zusatzbeitrag je Nächtigung (Mobilitätsbeitrag in Salzburg, Infrastruktur- und Mobilitätsbeitrag in Kärnten). -/
  zusatz : Nat
  /-- Mindestens dieser Hundertsatz des Höchstbetrags (Salzburg 20), sonst 0. -/
  mindestProzent : Nat
  /-- Erhöhung des festen Betrags durch Verordnung bis zum Vielfachen (Niederösterreich 2, Oberösterreich 3), sonst 1. -/
  erhoehungsfaktor : Nat
  /-- Erhöhung durch Verordnung bis zu diesem Betrag (Tirol 500 Cent), `none`, wenn nicht vorgesehen. -/
  erhoehungAbsolut : Option Nat

/-- Der maßgebliche Betrag nach der gewählten Quelle (`none`, wenn kein geltender Wert gefunden wurde). -/
def Satz.massgeblich (s : Satz) : Quelle → Option Nat
  | .gesetz => some s.gesetz
  | .geltend => s.geltend

/-- Der Satz je Land, Fassung (`Monat`) und Kategorie (`none`: das Land kennt in der gelesenen Bestimmung diese Kategorie nicht oder bemisst nicht je Nächtigung). -/
def satz (l : Land) (m : Monat) (k : Kategorie) : Option Satz :=
  match l, k with
  | .burgenland, .beherbergung => some ⟨.fester, if m < 202602 then 250 else 450, none, 0, 0, 1, none⟩
  | .kaernten, .beherbergung => if m < 202611 then none else some ⟨.fester, 360, some 360, 90, 0, 1, none⟩
  | .kaernten, .camping => if m < 202611 then none else some ⟨.fester, 310, some 310, 90, 0, 1, none⟩
  | .niederoesterreich, .beherbergung =>
    if m < 202601 then some ⟨.fester, 250, some 250, 0, 0, 2, none⟩
    else if m < 202701 then some ⟨.fester, 260, some 260, 0, 0, 2, none⟩ else some ⟨.fester, 270, some 270, 0, 0, 2, none⟩
  | .niederoesterreich, .kurortgemeinde =>
    if m < 202601 then some ⟨.fester, 290, some 290, 0, 0, 2, none⟩
    else if m < 202701 then some ⟨.fester, 300, some 300, 0, 0, 2, none⟩ else some ⟨.fester, 310, some 310, 0, 0, 2, none⟩
  | .oberoesterreich, .beherbergung =>
    some ⟨.fester, 240, if m < 202611 then some 240 else some 260, 0, 0, 3, none⟩
  | .salzburg, .beherbergung =>
    some ⟨.hoechstsatz, if m < 202610 then 300 else 350, none, if m < 202705 then 50 else 110, 20, 1, none⟩
  | .salzburg, .hoehereOrtsklasse =>
    some ⟨.hoechstsatz, if m < 202610 then 400 else 500, none, if m < 202705 then 50 else 110, 20, 1, none⟩
  | .steiermark, .beherbergung => some ⟨.fester, 250, if m < 202612 then some 250 else some 280, 0, 0, 1, none⟩
  | .steiermark, .camping => some ⟨.fester, 200, if m < 202612 then some 200 else some 220, 0, 0, 1, none⟩
  | .steiermark, .schutzhuette => some ⟨.fester, 150, if m < 202612 then some 150 else some 170, 0, 0, 1, none⟩
  | .tirol, .beherbergung => some ⟨.fester, 260, none, 0, 0, 1, some 500⟩
  | .vorarlberg, .beherbergung => some ⟨.hoechstsatz, 380, none, 0, 0, 1, none⟩
  | _, _ => none

/-- Die Wiener Ortstaxe in Prozent des Entgelts: 5 vH bis Ende Juni 2027, ab 1. 7. 2027 8 vH (Wortlaut „5 vH“, „8 vH“). -/
def wienSatz (m : Monat) : Nat := if m < 202707 then 5 else 8

/-- Die Wiener Ortstaxe in Cent für einen Aufenthalt: Hundertsatz des Entgelts ohne Umsatzsteuer und ohne Frühstück im ortsüblichen Ausmaß (abgerundet, ohne Rundungsvorschrift im Wortlaut). -/
def wienOrtstaxe (m : Monat) (entgeltCent : Nat) : Nat := entgeltCent * wienSatz m / 100

/-- Ein Gast. -/
structure Gast where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Hauptwohnsitz in der Gemeinde der Unterkunft (Kärnten: Wohnsitz). -/
  hauptwohnsitzInGemeinde : Bool
  /-- Behaupteter Befreiungsgrund aus dem Wortlaut des Landes (wird nicht geprüft). -/
  grund : Option Grund

/-- Warum ein Gast befreit ist. -/
inductive Befreiung where
  /-- Hauptwohnsitz (Wohnsitz) in der Gemeinde. -/
  | hauptwohnsitz
  /-- Altersgrenze. -/
  | alter
  /-- Ein Befreiungsgrund aus der Liste des Landes. -/
  | grund (g : Grund)
  deriving DecidableEq, Repr

/-- Das Ergebnis je Nächtigung und Person. -/
inductive Ergebnis where
  /-- Der Gast ist befreit. -/
  | befreit (weil : Befreiung)
  /-- Abgabe in Cent je Nächtigung: Hauptabgabe und Zusatzbeitrag. -/
  | betrag (haupt zusatz : Nat)
  /-- Kein oder ein unzulässiger Satz der Gemeinde, des Tourismusverbandes oder der Verordnung. -/
  | satzUnzulaessig
  /-- Kein Satz für die Kategorie im Modell (Wien: Prozent des Entgelts, `wienOrtstaxe`). -/
  | keinSatz
  /-- Der gewählte geltende Wert wurde nicht gefunden. -/
  | wertUnbekannt
  deriving DecidableEq, Repr

/-- Ist ein Gast nach der Altersgrenze am Tag der Nächtigung befreit? -/
def altersBefreit (a : Altersgrenze) (geb tag : Datum) : Bool :=
  match a with
  | .keine => false
  | .unterVollendetem n => Datum.lebensalter geb tag < n
  | .bisEndeKalenderjahr n => tag.jahr ≤ geb.jahr + n

/-- Der Betrag, wenn keine Befreiung besteht: nach der Quelle, bei Höchstsatz der Satz der Gemeinde (`eingabe`) zwischen der Mindestgrenze und dem Höchstsatz,
    bei festem Betrag mit Verordnung der Satz der Verordnung (`eingabe`) zwischen Betrag und Erhöhungsgrenze. -/
def betragOhneBefreiung (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (eingabe : Option Nat) : Ergebnis :=
  match satz l m k with
  | none => .keinSatz
  | some s =>
    match s.massgeblich q with
    | none => .wertUnbekannt
    | some b =>
      match s.art, eingabe with
      | .fester, none => .betrag b s.zusatz
      | .fester, some e =>
        let grenze := match s.erhoehungAbsolut with
          | some a => a
          | none => b * s.erhoehungsfaktor
        if b ≤ e ∧ e ≤ grenze then .betrag e s.zusatz else .satzUnzulaessig
      | .hoechstsatz, some e =>
        if b * s.mindestProzent / 100 ≤ e ∧ e ≤ b then .betrag e s.zusatz else .satzUnzulaessig
      | .hoechstsatz, none => .satzUnzulaessig

/-- Die Abgabe für eine Nächtigung einer Person (nicht Wien, dort `wienOrtstaxe`): Befreiung nach Hauptwohnsitz, Alter und behauptetem Grund, sonst der Betrag. -/
def jeNachtPerson (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (eingabe : Option Nat) (tag : Datum) (g : Gast) : Ergebnis :=
  if (abgabe l).hauptwohnsitzBefreit && g.hauptwohnsitzInGemeinde then .befreit .hauptwohnsitz
  else if altersBefreit (abgabe l).altersgrenze g.geburt tag then .befreit .alter
  else
    match g.grund with
    | some gr =>
      if (abgabe l).gruende.contains gr then .befreit (.grund gr) else betragOhneBefreiung l m k q eingabe
    | none => betragOhneBefreiung l m k q eingabe

/-- Die Summe der Abgaben in Cent für mehrere Gäste und `n` Nächte (befreite Gäste zahlen 0; bei Fehlern des Satzes ist das Ergebnis `none`). -/
def summe (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (eingabe : Option Nat) (tag : Datum) (n : Nat) (gaeste : List Gast) : Option Nat :=
  gaeste.foldl (fun acc g =>
    match acc with
    | none => none
    | some a =>
      match jeNachtPerson l m k q eingabe tag g with
      | .befreit _ => some a
      | .betrag h z => some (a + n * (h + z))
      | _ => none) (some 0)

/-- Das Pauschale für eine Ferienwohnung in Kärnten (§ 4 Abs 2 K-AAG): 270, 540, 810 und 1080 Euro je Kalenderjahr bei bis zu 30, 60, 90 und mehr als 90 Quadratmetern Wohnnutzfläche, in Cent. -/
def kaerntenPauschale (qm : Nat) : Nat :=
  if qm ≤ 30 then 27000 else if qm ≤ 60 then 54000 else if qm ≤ 90 then 81000 else 108000

/-- Der jährliche Pauschbetrag der Steiermark für eine dauernd abgestellte mobile Unterkunft (§ 4 Abs 2a StNAG, Verordnung § 1 Abs 2): `(Gesetz, geltend)` in Cent;
    der Betrag der Verordnung ab 1. 1. 2027. -/
def stmkPauschale (m : Monat) : Nat × Option Nat := (12000, if m < 202701 then some 12000 else some 13220)

/-! ## Sätze ohne Verordnung der Gemeinde: Beispiele für die Fassungen -/

/-- Tirol: 2,60 Euro je Person und Nächtigung im Gesetz (§ 6 Abs 1), keine gefundene Verordnung (Kategorie Beherbergung). -/
theorem tirol_satz : (satz .tirol 202612 .beherbergung).map (·.gesetz) = some 260 := by decide

/-- Kärnten: 3,60 Euro Aufenthaltsabgabe und 0,90 Euro Infrastruktur- und Mobilitätsbeitrag, zusammen 4,50 Euro. -/
theorem kaernten_satz :
    (satz .kaernten 202701 .beherbergung).map (fun s => (s.gesetz, s.zusatz)) = some (360, 90) := by decide

/-- Niederösterreich: Gesetz und Kundmachung stimmen überein: 2,60 und 3,00 Euro 2026, 2,70 und 3,10 Euro ab 1. 1. 2027. -/
theorem noe_kundmachung_gleich_gesetz :
    (satz .niederoesterreich 202612 .beherbergung).map (fun s => (s.gesetz, s.geltend)) = some (260, some 260) ∧
    (satz .niederoesterreich 202612 .kurortgemeinde).map (fun s => (s.gesetz, s.geltend)) = some (300, some 300) ∧
    (satz .niederoesterreich 202701 .beherbergung).map (fun s => (s.gesetz, s.geltend)) = some (270, some 270) ∧
    (satz .niederoesterreich 202701 .kurortgemeinde).map (fun s => (s.gesetz, s.geltend)) = some (310, some 310) := by decide

/-- Oberösterreich: Der Gesetzestext nennt 2,40 Euro, die Kundmachung seit 1. 11. 2026 2,60 Euro. -/
theorem ooe_kundmachung : (satz .oberoesterreich 202612 .beherbergung).map (fun s => (s.gesetz, s.geltend)) = some (240, some 260) := by decide

/-- Steiermark: Die Verordnung nennt für Unterkunftnahmen ab dem 1. 12. 2026 höhere Beträge als das Gesetz (um 30, 20 und 20 Cent). -/
theorem stmk_verordnung_ueber_gesetz :
    (satz .steiermark 202612 .beherbergung).map (fun s => (s.gesetz, s.geltend)) = some (250, some 280) ∧
    (satz .steiermark 202612 .camping).map (fun s => (s.gesetz, s.geltend)) = some (200, some 220) ∧
    (satz .steiermark 202612 .schutzhuette).map (fun s => (s.gesetz, s.geltend)) = some (150, some 170) := by decide

/-- Steiermark: Der Pauschbetrag von 120 Euro steht im Gesetz, die Verordnung nennt ab 1. 1. 2027 132,20 Euro (davor gilt der Betrag im Gesetz). -/
theorem stmk_pauschale : stmkPauschale 202612 = (12000, some 12000) ∧ stmkPauschale 202701 = (12000, some 13220) := by decide

/-- Salzburg: Höchstsatz im Gesetz ab 1. 10. 2026 3,50 und 5,00 Euro (davor 3,00 und 4,00 Euro). -/
theorem salzburg_hoechstsatz :
    (satz .salzburg 202609 .beherbergung).map (·.gesetz) = some 300 ∧ (satz .salzburg 202610 .beherbergung).map (·.gesetz) = some 350 ∧
    (satz .salzburg 202609 .hoehereOrtsklasse).map (·.gesetz) = some 400 ∧ (satz .salzburg 202610 .hoehereOrtsklasse).map (·.gesetz) = some 500 := by decide

/-- Salzburg: Der Mobilitätsbeitrag steigt am 1. Mai 2027 von 0,50 auf 1,10 Euro. -/
theorem mobilitaet_steigt_mai_2027 :
    (satz .salzburg 202704 .beherbergung).map (·.zusatz) = some 50 ∧ (satz .salzburg 202705 .beherbergung).map (·.zusatz) = some 110 := by decide

/-- Salzburg, Befund (Rechnung auf den gelesenen Zahlen, **nicht Definitionssatz**): Die Verordnung LGBl. Nr. 83/2023 nennt 1,95 und 2,65 Euro, beide unter den Beträgen des Gesetzes (3,50 und 5,00 Euro); die Beziehung beider Angaben ist nicht geklärt. -/
theorem salzburg_verordnung_unter_gesetz :
    195 < ((satz .salzburg 202612 .beherbergung).map (·.gesetz)).getD 0 ∧ 265 < ((satz .salzburg 202612 .hoehereOrtsklasse).map (·.gesetz)).getD 0 := by decide

/-- Vorarlberg: Höchstbetrag 3,80 Euro (Ausgangswert 2015); der verlautbarte Höchstbetrag wurde nicht gefunden. -/
theorem vorarlberg_hoechstsatz : (satz .vorarlberg 202612 .beherbergung).map (fun s => (s.art, s.gesetz, s.geltend)) = some (.hoechstsatz, 380, none) := by decide

/-- Wien hat keinen Satz je Nächtigung. -/
theorem wien_kein_satz (m : Monat) (k : Kategorie) : satz .wien m k = none := by
  cases k <;> rfl

/-- Wien: 5 vH bis Ende Juni 2027, ab 1. 7. 2027 8 vH (der Wortlaut „5 vH“ und „8 vH“). -/
theorem wien_satz_stichtag : wienSatz 202612 = 5 ∧ wienSatz 202701 = 5 ∧ wienSatz 202706 = 5 ∧ wienSatz 202707 = 8 := by decide

/-- Die Wiener Ortstaxe steigt mit der Zeit nicht (Monotonie in der Fassung). -/
theorem wien_satz_monoton {m n : Nat} (h : m ≤ n) : wienSatz m ≤ wienSatz n := by
  unfold wienSatz
  by_cases hm : m < 202707 <;> by_cases hn : n < 202707 <;> simp [hm, hn] <;> omega

/-- Die Wiener Ortstaxe wächst mit dem Entgelt (Monotonie). -/
theorem wien_ortstaxe_monoton (m : Monat) {a b : Nat} (h : a ≤ b) : wienOrtstaxe m a ≤ wienOrtstaxe m b := by
  unfold wienOrtstaxe
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Wien, Beispiel: 300 Euro Entgelt (ohne Umsatzsteuer und Frühstück) ergeben 15 Euro Ortstaxe bei 5 vH und 24 Euro bei 8 vH. -/
theorem wien_beispiel : wienOrtstaxe 202702 30000 = 1500 ∧ wienOrtstaxe 202708 30000 = 2400 := by decide

/-! ## Befreiungen -/

/-- Burgenland: bis zum vollendeten 18. Lebensjahr befreit (Lesart: noch nicht 18 Jahre alt). -/
theorem altersgrenze_tabelle :
    (abgabe .burgenland).altersgrenze = .unterVollendetem 18 ∧ (abgabe .kaernten).altersgrenze = .bisEndeKalenderjahr 16 ∧
    (abgabe .niederoesterreich).altersgrenze = .unterVollendetem 15 ∧ (abgabe .oberoesterreich).altersgrenze = .bisEndeKalenderjahr 15 ∧
    (abgabe .salzburg).altersgrenze = .unterVollendetem 15 ∧ (abgabe .steiermark).altersgrenze = .unterVollendetem 15 ∧
    (abgabe .tirol).altersgrenze = .bisEndeKalenderjahr 15 ∧ (abgabe .vorarlberg).altersgrenze = .unterVollendetem 14 ∧
    (abgabe .wien).altersgrenze = .keine := by decide

/-- Befund: Ein Jugendlicher, geboren 2011-08-01, ist am 1. 2. 2027 15 Jahre alt (er vollendet das 16. Lebensjahr am 1. 8. 2027). Er ist in Kärnten befreit (Ende des Kalenderjahres der Vollendung des 16. Lebensjahres: 2027),
    im Burgenland befreit (noch nicht 18 Jahre alt), in Tirol nicht (bis Ende des Jahres der Vollendung des 15. Lebensjahres: 2026) und in Vorarlberg nicht (14 Jahre vollendet). -/
theorem jugendlicher_unterschied :
    altersBefreit (abgabe .kaernten).altersgrenze ⟨2011, 8, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    altersBefreit (abgabe .tirol).altersgrenze ⟨2011, 8, 1⟩ ⟨2027, 2, 1⟩ = false ∧
    altersBefreit (abgabe .vorarlberg).altersgrenze ⟨2011, 8, 1⟩ ⟨2027, 2, 1⟩ = false ∧
    altersBefreit (abgabe .burgenland).altersgrenze ⟨2011, 8, 1⟩ ⟨2027, 2, 1⟩ = true := by decide

/-- Wien kennt keine Altersbefreiung, Kinder zahlen mit. -/
theorem wien_keine_altersbefreiung (geb tag : Datum) : altersBefreit (abgabe .wien).altersgrenze geb tag = false := rfl

/-- Je Land gilt: Wer nach der Altersgrenze befreit ist, zahlt nichts, auch wenn ein Satz eingegeben wird (außer Hauptwohnsitzbefreiung, die vorgeht). -/
theorem befreite_zahlen_nichts (l : Land) (m : Monat) (k : Kategorie) (q : Quelle) (e : Option Nat) (tag : Datum) (g : Gast)
    (h : ((abgabe l).hauptwohnsitzBefreit && g.hauptwohnsitzInGemeinde) = false)
    (hA : altersBefreit (abgabe l).altersgrenze g.geburt tag = true) :
    jeNachtPerson l m k q e tag g = .befreit .alter := by
  simp [jeNachtPerson, h, hA]

/-! ## Der Betrag je Nacht -/

/-- Kind, 8 Jahre (geboren 2018-09-01) am 1. 2. 2027: in Tirol, Kärnten befreit, der Betrag ist null. -/
theorem kind_befreit :
    jeNachtPerson .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2018, 9, 1⟩, false, none⟩ = .befreit .alter ∧
    jeNachtPerson .kaernten 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨2018, 9, 1⟩, false, none⟩ = .befreit .alter := by decide

/-- Erwachsener, Tirol: 2,60 Euro je Nacht (Gesetz); Kärnten: 3,60 plus 0,90 Euro. -/
theorem erwachsener :
    jeNachtPerson .tirol 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨1985, 1, 1⟩, false, none⟩ = .betrag 260 0 ∧
    jeNachtPerson .kaernten 202702 .beherbergung .gesetz none ⟨2027, 2, 1⟩ ⟨⟨1985, 1, 1⟩, false, none⟩ = .betrag 360 90 := by decide

/-- Kärnten: Bis zur ersten Indexanpassung (erstmals im ersten Quartal 2028, § 14 Abs 2 K-AAG) gilt der Betrag im Gesetz; geltender Wert und Grundbetrag stimmen überein, vor dem 1. 11. 2026 kennt das Modell keinen Satz. -/
theorem kaernten_geltend_gleich_gesetz :
    jeNachtPerson .kaernten 202702 .beherbergung .geltend none ⟨2027, 2, 1⟩ ⟨⟨1985, 1, 1⟩, false, none⟩ = .betrag 360 90 ∧
    satz .kaernten 202610 .beherbergung = none := by decide

/-- Wo kein geltender Wert gefunden wurde (Salzburg: Verhältnis der Verordnung zum Gesetz ungeklärt; Vorarlberg: Verlautbarung nicht gefunden; Burgenland: kein Tarifblatt), meldet das Modell mit `Quelle.geltend` „unbekannt“, statt den Betrag im Gesetz einzusetzen. -/
theorem geltend_unbekannt :
    betragOhneBefreiung .salzburg 202701 .beherbergung .geltend (some 100) = .wertUnbekannt ∧
    betragOhneBefreiung .vorarlberg 202701 .beherbergung .geltend (some 100) = .wertUnbekannt ∧
    betragOhneBefreiung .burgenland 202701 .beherbergung .geltend none = .wertUnbekannt := by decide

/-- Tirol: Ein Satz der Verordnung der Landesregierung für das Gebiet eines Tourismusverbandes über fünf Euro (550 Cent) oder unter dem Gesetzesbetrag (200 Cent) ist unzulässig, 3,50 Euro ist zulässig. -/
theorem tirol_verordnung_rahmen :
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 550) = .satzUnzulaessig ∧
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 200) = .satzUnzulaessig ∧
    betragOhneBefreiung .tirol 202702 .beherbergung .gesetz (some 350) = .betrag 350 0 := by decide

/-- Salzburg: Der Satz einer Gemeinde ohne Tourismusverband muss zwischen 20 vH des Höchstbetrags (70 Cent) und dem Höchstbetrag (350 Cent) liegen. -/
theorem salzburg_gemeindesatz :
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz (some 69) = .satzUnzulaessig ∧
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz (some 70) = .betrag 70 50 ∧
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz (some 350) = .betrag 350 50 ∧
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz (some 351) = .satzUnzulaessig ∧
    betragOhneBefreiung .salzburg 202701 .beherbergung .gesetz none = .satzUnzulaessig := by decide

/-- Kärnten: Das Pauschale für Ferienwohnungen ist ein Vielfaches der Aufenthaltsabgabe von 3,60 Euro: 75, 150, 225 und 300 Nächte (Befund, nicht Definitionssatz: die Beträge stehen als Zahlen im Gesetz). -/
theorem kaernten_pauschale_vielfaches :
    kaerntenPauschale 30 = 75 * 360 ∧ kaerntenPauschale 60 = 150 * 360 ∧ kaerntenPauschale 90 = 225 * 360 ∧ kaerntenPauschale 91 = 300 * 360 := by decide

/-- Das Pauschale steigt mit der Wohnnutzfläche. -/
theorem kaernten_pauschale_monoton {a b : Nat} (h : a ≤ b) : kaerntenPauschale a ≤ kaerntenPauschale b := by
  unfold kaerntenPauschale
  by_cases a1 : a ≤ 30 <;> by_cases a2 : a ≤ 60 <;> by_cases a3 : a ≤ 90 <;>
  by_cases b1 : b ≤ 30 <;> by_cases b2 : b ≤ 60 <;> by_cases b3 : b ≤ 90 <;>
  simp [a1, a2, a3, b1, b2, b3] <;> omega

/-! ## Die Tabelle ist nicht leer -/

/-- Jedes Land hat einen Namen der Abgabe (Definitionssatz, ausgewiesen). -/
theorem name_nicht_leer (l : Land) : (abgabe l).name ≠ "" := by
  cases l <;> decide

/-- In allen neun Ländern hebt der Unterkunftgeber die Abgabe ein und der Gast ist Schuldner (Definitionssatz, ausgewiesen). -/
theorem einhebung_ueberall (l : Land) : (abgabe l).unterkunftgeberHebtEin = true ∧ (abgabe l).schuldner = .gast := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- Außer Wien bemessen alle Länder je Nächtigung (Definitionssatz, ausgewiesen). -/
theorem bemessung_ausser_wien (l : Land) (h : l ≠ .wien) : (abgabe l).bemessung = .jeNaechtigung := by
  cases l <;> first | rfl | exact absurd rfl h

end AustrianLawLean.TourismusAbg.Naechtigungsabgabe
