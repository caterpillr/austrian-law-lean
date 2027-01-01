# Review: Stellenbesetzung in Salzburg, Kärnten, Oberösterreich, Steiermark und Burgenland, 1. 1. 2027

Inoffiziell, keine Rechtsauskunft. Geprüft: Diff (`SbgObjV/Auswahl.lean`, `KrntStBesG/Vertraege.lean`, `OoeStBesG/Vertraege.lean`,
`StBesG/Geltungsbereich.lean`, `BgldVertragsschablonenV/Schablonen.lean`, `Fragen/StellenbesetzungLaender.lean`) gegen den Gesamttext am
1. 1. 2027 und die zwischengespeicherten früheren Fassungen. Zuerst eigene Antworten aus dem Text (Tabelle unten), dann der Code.
`tools/zitate.py` über die sechs Dateien: OK. Fund 1 und 3 mit `lake env lean` nachgerechnet. Eine Rechtsprechungsabfrage
(„Kärntner Stellenbesetzungsgesetz“, Vwgh): 0 Rechtssätze, wie im Modulkopf. Nichts im Code geändert.

**K1: 3, K2: 2, K3: 7, K4: 6**

## K1: falsches Rechtsergebnis (vor dem PR beheben)

### 1. Vorauswahl: „drei beste“ für Verfahren, in denen die „fünf besten“ gelten
`SbgObjV/Auswahl.lean`, `vorauswahlAusscheiden`; Abschnitte „Geltungsbeginn“ und „Befunde“.
§ 3 Abs 2 in `LSB40024503` (1. 12. 2020 bis 30. 9. 2025) unterscheidet wie `LSB40019837`: Bei Führungskräften nach § 3 Abs 3 Z 1 bis 3 S.OG
darf nur ausgeschieden werden, wer „nicht eines der fünf besten Ergebnisse“ erzielt hat (drei nur bei Z 4 bis 6). Erst LGBl 92/2025 hat das
vereinheitlicht, und nach § 8 Abs 5 gilt für früher eingeleitete Verfahren das alte Recht.
Gegenbeispiel: `vorauswahlAusscheiden ⟨2024,3,1⟩ [90,80,70,60] 60 = ja`. Richtig für Z 1 bis 3: nicht zulässig.
Damit falsch sind auch die Sätze im Kopf „die modellierten Sätze der §§ 3 und 7 lauten in den Fassungen seit 1. 12. 2020 gleich“, der Befund
„Vor dem 1. 12. 2017 … fünf statt der drei besten … die Funktionen antworten für diese Verfahren `offen`“ und die Angabe zu den früheren
Fassungen (fünf beste nicht nur in `LSB40019837`).
Behebung: Stichtag in `vorauswahlAusscheiden` auf 1. 10. 2025 (davor `offen`, etwa über `neuesRecht`), Docstring, Kopf und Befund anpassen;
`punkteZulaessigAm` kann bleiben (§ 3 Abs 4 lautet in den gelesenen Fassungen gleich).

### 2. Bayern ist kein „anderes Bundesland“
`Fragen/StellenbesetzungLaender.lean`, `frage_ooe_andere_rahmen`.
§ 4 Abs 2 Oö. StBesG verlangt, dass „ein anderes Bundesland“ im gleichen Ausmaß beteiligt ist. Gemeint sind österreichische Bundesländer
(auch § 2 Z 2). Die Frage setzt Bayern ein und antwortet „Ja“; richtig wäre nach dem Wortlaut „Nein“ (die Befugnis setzt ein Bundesland
voraus). Die Frage nennt außerdem die Landesunternehmung nicht, die Antwort schiebt sie als Bedingung nach.
Behebung: „Ein oberösterreichisches Landesunternehmen sitzt in Salzburg, Oberösterreich und Salzburg sind gleich hoch beteiligt …“.

### 3. Offene Ausnahme liefert ein sicheres Ergebnis
`SbgObjV/Auswahl.lean`, `mitFrauenvorzug` (Zweig `offen`), damit `endauswahl`.
Nach der eigenen Lesart des Moduls liegt bei `ausnahme = ja` der Mann vorne (Lesart 1) oder Z 2 und 3 entscheiden (Lesart 2). Bei offener
Ausnahme kommt deshalb in Lesart 1 auch der Mann in Betracht; ein sicheres Ergebnis für die Frau gibt es nie. Der Code gibt aber `frauIst`
zurück, wenn Z 2 und 3 für die Frau sprechen.
Gegenbeispiel (nachgerechnet): Frau arbeitslos, Mann nicht, gleiche Punkte: `ausnahme = ja` ergibt `.offen`, `ausnahme = offen` ergibt `.a`.
Das weniger Bekannte ist also bestimmter als der Fall `ja`.
Behebung: `| offen => .offen`, dazu ein Beispielsatz mit diesem Fall.

## K2: falsche oder widersprüchliche Angaben

### 4. Steiermark: Die Obergrenze steht in Satz 5, nicht in Satz 3
`StBesG/Geltungsbereich.lean`, Docstring `stmkHoechstbezugGewahrt` und Abschnitt „Befunde“ („§ 2 Abs 2 Satz 3“).
Satz 3 ist „Neben dem Grundgehalt sind nur erfolgsabhängige sonstige Leistungen zulässig.“ Die Grenze steht im fünften Satz („Das
Gesamtjahresentgelt setzt sich … zusammen und darf insgesamt …“).

### 5. Kärnten: § 4 zugleich modelliert und „nicht modelliert“
`KrntStBesG/Vertraege.lean`, `@nicht-modelliert 20000316/p4@LKT40012238` („eine Lesart des ‚dritten Monatsersten‘ ist nicht festgelegt“)
gegen `seitInkrafttreten` mit `@key …/p4…/abs1`, festem Tag 1. 5. 2018 und „Geltungsbeginn“ im Kopf.
Behebung: Die Zeile `@nicht-modelliert` für p4 streichen oder auf Abs 3 beschränken.

## K3: überzogen oder unvollständig

### 6. Frage zum Frauenvorzug ohne die Führungsfunktion
`Fragen/…`, `frage_sbg_frauenvorzug`. „Sie … bewerben sich beim Land Salzburg“: Für andere Stellen gilt § 7 Abs 3 Z 1, dort zählt der
Frauenanteil in der Modellfunktion oder Entlohnungsgruppe, nicht der bei den Führungskräften. Die Antwort „Ja“ folgt dann nicht.
Behebung: „… bewerben sich beim Land Salzburg um eine Führungsfunktion.“

### 7. „Führungskraft der oberen Ebene“ bestimmt die Höchstpunkte nicht
`frage_sbg_fachpunkte`. Die 30 Punkte gelten für § 3 Abs 3 Z 1 bis 3 S.OG; § 3 Abs 1 nennt auch bei Z 4 „Führungskräfte“, dort sind 60
möglich. „Obere Ebene“ kommt in der Verordnung nicht vor, und das S.OG ist nicht gelesen.
Behebung: In der Frage „eine Führungsfunktion nach § 3 Abs 3 Z 1 bis 3 des Salzburger Objektivierungsgesetzes“ nennen.

### 8. Kündigungsfrage: „Nein“ gilt nur für diese Kündigung
`frage_bgld_kuendigung`. „Kann Ihr Vertrag schon mit Jahresende enden?“ Er kann es durch Zeitablauf oder einvernehmlich; der 31. 3. 2028
ergibt sich nur für die nach § 3 Z 1 lit b vereinbarte Kündigung.
Behebung: „Kann diese Kündigung, so wie sie nach den Vertragsschablonen zu vereinbaren ist, den Vertrag schon mit Jahresende beenden?“ und in
der Antwort „die Kündigung wirkt frühestens zum 31. März 2028“.

### 9. Kärnten § 1 Abs 3 ist mehr als „Bedachtnahme“
`KrntStBesG/Vertraege.lean`, `@nicht-modelliert …/abs3`. Satz 2 ist eine harte Grenze: Alle Zuwendungen des Landes oder der Gemeinde samt
Extras des Rechtsträgers dürfen „die Obergrenze nach § 2 Abs. 3 nicht übersteigen“. Für zugewiesene Bedienstete kann `hoechstbezugGewahrt`
mit `gilt = nein` also `ja` sagen, ohne dass § 1 Abs 3 geprüft ist (ob es für Rechtsträger im Wettbewerb überhaupt eine Obergrenze nach
§ 2 Abs 3 gibt, ist Auslegung).
Behebung: Grund richtigstellen und im Docstring von `hoechstbezugGewahrt` die Zuweisung ausnehmen.

### 10. Salzburg: `endauswahl` übergeht den alten § 7 Abs 4
`SbgObjV/Auswahl.lean`, `endauswahl` und `@nicht-modelliert …/p7…/abs4`. Für Verfahren vor dem 1. 10. 2025 durften Überqualifizierte nur mit
schriftlicher Erklärung in den Anstellungsvorschlag (`LSB40024505`: zwei Jahre; `LSB40019841`, `LSB40020262`: fünf Jahre). `endauswahl`
reiht sie für solche Stichtage trotzdem.
Behebung: Im Docstring als Annahme nennen („keine Person ist überqualifiziert oder die Erklärung liegt vor“) oder vor dem 1. 10. 2025 `.offen`.

### 11. Vorauswahl bei Gleichstand auf den vorderen Plätzen
`vorauswahlAusscheiden`. `[90,90,90,80]` mit 80 ergibt `ja` (nachgerechnet). „Nicht eines der drei besten Ergebnisse“ lässt sich auch nach
Punktwerten lesen; dann ist 80 das zweitbeste Ergebnis. Das Modell zählt Personen, ohne das als Lesart zu nennen.
Behebung: Lesart im Docstring nennen oder `offen`, wenn die verschiedenen Werte über `p` weniger als drei sind.

### 12. Kärnten, Modellstelle und zwölf Monate
`besitzstandGreift`. „… durch zumindest zwölf Monate gebührt hat oder bei Zuordnung zu einer Modellstelle die Verwendung in der bisherigen
Modellstelle mindestens fünf Jahre ausgeübt worden ist“ kann auch heißen: Bei Modellstellen gilt statt der zwölf Monate die
Fünfjahresgrenze. `besitzstandGreift … true 12 true 24 false` gibt `ja`, ohne die zweite Lesart zu nennen.
Behebung: Für `modellstelle = true`, 12 Monate, unter 60 Monaten `offen`, oder die Lesart im Docstring ausweisen.

## K4: klein

13. `SbgObjV/Auswahl.lean`, „Geltungsbeginn“: „§ 7 Abs 1 und Abs 3 Z 2 und 3 ab 1. 9. 2017“, aber `endauswahl` antwortet vor dem 1. 12. 2017
    immer `.offen`. Außerdem `@nicht-modelliert …/p8…/abs2` „nur als Datum in `neuesRecht` modelliert“: `neuesRecht` ist Abs 5.
14. `internBewerbenZulaessig` sagt für Personen außerhalb des Landesdienstes `false`; § 2 Abs 3 sagt nur, wem die Bewerbung offensteht
    (Umkehrschluss, für eine interne Ausschreibung naheliegend; als Lesart nennen).
15. `z3Beteiligung`: Der Parameter `anstaltenUndFonds` muss nach dem Docstring die Anteile von Land und Gemeinden mitzählen; Name und
    Docstring sollten „Summe“ sagen und dass eine Anstalt oder ein Fonds beteiligt sein muss.
16. `BgldVertragsschablonenV`: „Alle Funktionen nehmen den Tag des Vertragsabschlusses“ trifft auf `kuendigungsEnde` (Zugang, ohne
    Geltungstag) und `urlaubVerjaehrtNach` (Jahr) nicht zu.
17. Dort `@key …/z4` an `grundgehaltGewahrt`: modelliert ist nur der Höchstbetrag; Indexierungsverbot, Begrenzung der variablen Teile und
    Verbot der monatlichen Akontierung fehlen auch in den `@nicht-modelliert`-Zeilen. `abfertigungGewahrt`: `uebernahmeAlt = true` erlaubt
    jeden Betrag und setzt die Weiterbestellung still voraus.
18. `OoeStBesG/Vertraege.lean`, Befund 2: „bei mehreren Gemeinden in der Lage des Sitzes und der Einwohnerzahl“ ist unverständlich;
    gemeint wohl: wenn Sitz und Einwohnerzahl nicht eindeutig eine Gemeinde bestimmen.

## Nachgelesene `@nicht-modelliert`-Stellen

* Kärnten § 1 Abs 3: kann das Ergebnis ändern (Fund 9).
* Salzburg § 7 Abs 4 (früher): ändert das Ergebnis für alte Verfahren (Fund 10).
* Oö. § 5 Abs 2 (Verlängerung bei schon bestellten Organen): ändert nichts, die Funktionen nehmen den Tag der Verlängerung.

## Eigene Antworten vor dem Lesen des Codes

| Frage | aus dem Text | Code |
| --- | --- | --- |
| Sbg, 31 Fachpunkte | Nein nur für § 3 Abs 3 Z 1 bis 3 S.OG | Fund 7 |
| Sbg, Vorauswahl 60 von 90, 80, 70, 60 | Ja (Verfahren ab 1. 10. 2025) | gleich; alt: Fund 1 |
| Sbg, Frauenvorzug | Ja bei Führungsfunktion | Fund 6 |
| Ktn, 7 Jahre | Nein | gleich |
| Ktn, Bezug samt Prämie | Nein | gleich |
| OÖ, Sitz außerhalb beider Gemeinden | Ja (mehr Einwohner) | gleich |
| OÖ, Bayern | Nein (kein Bundesland) | Fund 2 |
| Stmk, 50 zu 50 | Nein | gleich |
| Stmk, Entgelt über Höchstbezug | Nein | gleich |
| Bgld, 30 + 30 gegen 40 | Ja | gleich |
| Bgld, Kündigung am 1. 7. 2027 | Kündigung wirkt frühestens 31. 3. 2028 | gleich; Fund 8 |
| Bgld, 40 Werktage | Nein | gleich |
| Bgld, Abfertigung neben BMSVG | Nein | gleich |

## Grenztage und Grenzwerte (vor dem Lesen des Codes)

| Regel | davor / darunter | am Tag / an der Grenze | Code |
| --- | --- | --- | --- |
| Sbg Verordnung | 31. 8. 2017: alte VO | 1. 9. 2017 | gleich |
| Sbg 50 % (§ 4 Abs 2, § 7 Abs 3 Z 1) | 30. 11. 2017: 45 % | 1. 12. 2017: 50 % | gleich (`offen` davor) |
| Sbg LGBl 118/2020 | 30. 11. 2020 | 1. 12. 2020 | Tag gleich |
| Sbg drei beste für alle | 30. 9. 2025: Z 1 bis 3 fünf beste | 1. 10. 2025: drei | **abweichend** (Fund 1) |
| Sbg Frauenanteil | unter 50 %: Vorzug | 2 von 4: kein Vorzug | gleich |
| Sbg Entfernung | 14 999 m: nein | 15 000 m: ja | gleich |
| Ktn Gesetz | 30. 4. 2018 | 1. 5. 2018 | gleich |
| Ktn § 1 Abs 4 | 30. 11. 2025 | 1. 12. 2025 | gleich |
| Ktn Befristung / Höchstbezug | 61 Monate: nein | 60 Monate, Betrag gleich Grenze: ja | gleich |
| OÖ Gesetz | 30. 6. 2000 | 1. 7. 2000 | gleich |
| Stmk Gesetz | 22. 12. 2008 | 23. 12. 2008 | gleich |
| Bgld Gesetz | 31. 12. 1998 | 1. 1. 1999 | gleich |
| Bgld Verordnung | 5. 2. 2020 | 6. 2. 2020 | gleich |
| Bgld § 3 Z 4 und 6 | 20. 10. 2020 | 21. 10. 2020 | gleich |
| Kündigung, Zugang 31. 3. / 1. 4. 2027 | 30. 9. 2027 | 31. 12. 2027 | gleich |
| Kündigung, Zugang 30. 6. / 1. 7. 2027 | 31. 12. 2027 | 31. 3. 2028 | gleich |
| Kündigung, Zugang 30. 9. / 1. 10. 2027 | 31. 3. 2028 | 30. 6. 2028 | gleich |
| Urlaub, Fortzahlung, Befristung | 37 Werktage, 7 Monate, 61 Monate: nein | 36, 6, 60: ja | gleich |
| Pensionsbeitrag, Wartefrist | 10 % plus 1 Cent, 59 Monate: nein | 10 %, 60: ja | gleich |
| Unfallsumme | 1 bzw. 2 Bruttogehälter plus 1 Cent: nein | genau: ja | gleich |

Beteiligungen: Gleichstand erfüllt „größer als“ in Ktn, Stmk und Bgld nicht (gleich); „gleich oder größer“ bei der oö. Landesunternehmung
erfüllt ihn (gleich).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `vorauswahlAusscheiden` antwortet vor dem 1. 10. 2025 `offen`; Grenzbeispiele, Kopf und Befund angepasst. |
| 2 | `frage_ooe_andere_rahmen`: Salzburg statt Bayern, Landesunternehmen genannt. |
| 3 | `mitFrauenvorzug`: unentschiedene Ausnahme gibt `offen`; Beispiel ergänzt. |
| 4 | Satz 5 statt Satz 3 in `stmkHoechstbezugGewahrt` und Befunden. |
| 5 | Der widersprechende Eintrag zu § 4 ersetzt (Abs 2 und 3). |
| 6 bis 8 | Fragen berichtigt (Führungsfunktion, § 3 Abs 3 Z 1 bis 3 S.OG, „diese Kündigung“). |
| 9 | § 1 Abs 3 an `hoechstbezugGewahrt` geschlüsselt; die Obergrenze für Zuwendungen steht im Docstring. |
| 10 | `endauswahl` rechnet erst ab 1. 10. 2025; § 7 Abs 4 im Kopf genannt. |
| 11 | `vorauswahlAusscheiden`: „ja“ erst bei drei verschiedenen höheren Punktezahlen, sonst `offen`. |
| 12 | `besitzstandGreift`: bei Modellstelle genügen zwölf Monate allein nicht mehr für „ja“, sondern `offen`. |
| 13 | Geltungsbeginn im Kopf neu gefasst. |
| 14 bis 17 | Lesart, Parameter von `z3Beteiligung`, Kopf und Docstrings der Schablonen ergänzt. |
| 18 | Befund zu Oberösterreich neu formuliert. |
