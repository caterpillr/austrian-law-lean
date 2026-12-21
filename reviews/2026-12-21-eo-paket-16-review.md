# Review EO Paket 16 (PR #1227, Kopf c7fdd87c, §§ 291a bis 300 EO)

Module: Freibetrag291a, Einmalig291d, Zusammenrechnung292, Drittschuldner292f, Kontenschutz292i, Pfaendung294, Umfang299 (je AustrianLawLean/EO/). Gelesen wurden Köpfe, Spannungen, Befunde und die Definitionen aller sieben Module; die Beweise der Sätze nicht im Einzelnen. Nichts geändert, kein Gate, kein Vollbau (nur `lake build` der Paketmodule für die Mutation).

## Befunde

1. **Klasse 2 (falsches Nein), § 292 Abs 1 und 2, `fall292` / `zusammenrechnungNach292`**, Zusammenrechnung292.lean:299 und :307. Bei gemischten Bezügen (zwei Forderungen gegen Drittschuldner A, eine gegen B) gilt nach der Annahme Abs 2 für alle; ohne Zusammenrechnungsantrag ergibt das `ausgeschlossen` auch für die beiden Forderungen gegen A, obwohl Abs 1 den Drittschuldner A ohne Antrag zum Zusammenrechnen verpflichtet. Richtig wäre: Abs 1 je Drittschuldner prüfen (dort keine Antragsbedingung), Abs 2 nur für die Zusammenrechnung über Drittschuldner hinweg; oder die Gruppenfrage als Lesart mit `offen` bei Divergenz.

2. **Klasse 3 (toter Parameter, Brücke fehlt), § 292 Abs 2, § 292a bis 292c mit § 292g Abs 3**, Zusammenrechnung292.lean:229 (`Antrag292.antragsteller`) und :242 (`aufAntrag292`). Das Feld Antragsteller wird von `aufAntrag292` nicht gelesen (nur `zugleich292` liest es); jeder Antrag, auch von `andere`, löst die Pflicht aus. Die Mutation bestätigt es (`antragZ292` mit anderem Antragsteller und `antragE292` mit anderem Antragsteller überleben, im Modulkopf als „gleichwertig“ abgetan). `Drittschuldner292f.antrag292g` prüft die Berechtigung getrennt, aber kein Satz und keine Funktion verbindet beide. Richtig wäre: die Pflicht über `antrag292g` verknüpfen (Brückensatz in Drittschuldner292f, der Teil B importiert A) oder das Feld streichen und die Pflicht ausdrücklich als „Antrag irgendeines Berechtigten, Berechtigung nicht geprüft“ benennen. Der Bericht nennt das nur als „offen“.

3. **Klasse 3 („soweit“ und „auf Antrag“ uneinheitlich), § 292i Abs 1, `aufhebungNach292i`**, Kontenschutz292i.lean:187. „insoweit aufzuheben, als …“ liefert über der oberen Rahmengrenze und ohne Antrag nur „nicht geregelt“ (Annahme im Kopf: „‚insoweit‘ außerhalb = nicht geregelt“). Nach der Hausregel ist „soweit“ eine notwendige Bedingung (Aufhebung über dem nicht unterworfenen Teil: `ausgeschlossen`), und „auf Antrag“ ist in Zusammenrechnung292, Freibetrag291a und Einmalig291d als notwendige Bedingung (ohne Antrag `ausgeschlossen`) kodiert. Richtig wäre einheitlich `ausgeschlossen` über dem Teil und ohne Antrag, oder beides ausdrücklich als offene Lesart; mindestens die Abweichung von den Schwestermodulen begründen.

4. **Klasse 3 (Frist von Hand, Zählweise festgelegt), § 291d Abs 1 Satz 5 und § 291f Abs 1 Satz 2, `auszahlung291d`**, Einmalig291d.lean:188. `beginn.toTag + 28 < tag` rechnet von Hand und legt die Zählweise fest (Tag 28 noch gesperrt, Tag 29 frei); die Alternative „nach 28 Tagen“ (Abstand) ist nicht als Lesart und nicht als `offen` am Tag 28 ausgewiesen, anders als in Kontenschutz292i (`ankuendigungEnde292j` mit `Zaehlung175`). Richtig wäre: beide Zählweisen (28/29) über die Fristbausteine, am Randtag `offen`. Dasselbe Muster, aber gemildert, in Kontenschutz292i.lean:214 (`zustellung.toTag + 14`, dort bleibt der 14. Tag `offen`; „kein freier Tag verschiebt“ ist als Annahme genannt, aber nicht als Lesart mit Beispiel gezeigt).

5. **Klasse 3 (feste Lesart), § 291d Abs 1 Satz 3, `hoechst291d`**, Einmalig291d.lean:144 bis 150. „ab dem vierten Jahr pro Jahr um ein Drittel“ ist als `h + h * (j − 3) / 3` gerechnet (Jahr 4 = ein Drittel, linear auf die Basis). Offen bleiben: ganze Jahre oder angefangenes Jahr (Eingabe ist `jahre : Nat`, nicht die kleinste Einheit), linear oder aufgezinst, und das Zusammenspiel mit Satz 2 (Monate). Das Beispiel `hoechst291d .cent 130000 (.bmsvg 4) = 693333` legt ein Ergebnis fest, das der Text offen lässt. Nur die Rundung ist als Lesart (`Drittel291d`) geführt. Richtig wäre: Zählweise der Jahre (und linear/aufgezinst) als Lesart oder `offen`.

6. **Klasse 3 (Lesart nicht durchgereicht), §§ 291a/291b, Folgemodule**: `freibetragNach291b` (Freibetrag291a.lean:257), `Zusammenrechnung292.sachleistung292` / `beitrag292b` / `nebenFreibetrag292`, `Kontenschutz292i.teil292i` und `Einmalig291d` rechnen über `Existenzminimum.freibetrag` mit fester Rundung (je Person, Tagesteil auf Cent), obwohl `Freibetrag291a` genau diese Rundungen als Lesarten führt und zeigt, dass sie bis 4 Euro (Monat) bzw. 1 Euro (Woche) auseinanderliegen können (`grundbetrag291a_rundung`). Die Folgemodule weisen das nicht aus. Die Annahme steht schon im Kopf von `Existenzminimum` (Abschnitt „Annahmen (Rundung …)“, Existenzminimum.lean:89), der Vorschlag im Paketbericht ist also bereits erfüllt. Richtig wäre: in den Annahmen der Folgemodule einen Satz „Rundung wie `Existenzminimum` (feste Lesart, `Freibetrag291a` zeigt den Unterschied)“ oder die Lesarten durchreichen. Kein falsches Recht, aber ein stilles Ja/Nein an Cent-Grenzen (zum Beispiel `pfaendungsfrei292f`, `herabsetzungPflicht292b`).

7. **Klasse 3, § 298, `verwahrung298`**, Pfaendung294.lean:512. Die Funktion übergibt einen festen Wert `.nein` für die Wertung „Eignung zum Erlag“ an `Verwahrung258.verwahrung259`; der Wert wird auf Antrag nicht gelesen (Mutation überlebt, im Kopf als gleichwertig erklärt), ist aber ein Platzhalter, der bei einer Änderung von `verwahrung259` still ein Ergebnis festlegt. Richtig wäre: die Wertung als Eingabe mit `.offen` durchreichen oder den Parameter in `verwahrung259` auf Antrag entfallen lassen.

8. **Klasse 4 (Code-Schrift), alle sieben Module.** Die Zeilen „Kodierung: … `besteht` … `ausgeschlossen`“ unter Annahmen (Freibetrag291a.lean:122, Einmalig291d.lean:77, Zusammenrechnung292.lean:158, Drittschuldner292f.lean:115, Kontenschutz292i.lean:99, Pfaendung294.lean:148, Umfang299.lean:102), die Wortlautfrage in Freibetrag291a.lean:107 („…sagt der Text nicht: `offen`“) und die Spannung in Drittschuldner292f.lean:95 („(`ausgeschlossen`)“) setzen mehrdeutige Namen in Code-Schrift. Richtig: ohne Code-Schrift („besteht“, „ausgeschlossen“, „offen“ in Anführungszeichen oder als Wort).

9. **Klasse 4, § 292g Abs 5 Satz 3, `kosten292g`**, Drittschuldner292f.lean:360. Eine Funktion beantwortet zwei Fragen (Anspruch auf Kostenersatz und Pflicht zum Kostenersatz: „keinen Anspruch … und ist nicht zum Kostenersatz verpflichtet“); der Docstring nennt nur den Anspruch. Richtig: beide Hälften im Docstring nennen oder trennen.

Keine Befunde der Klasse 1 in den sieben Modulen. Kein Befund bei Rundung, Cent und ≤ gegen < in § 291a (Abs 1 bis 5, 291a-Grenzen und Bridgesatz zu `Existenzminimum`), § 291b Abs 2 (75 Prozent, `k ≤ n`), § 292 Abs 4 (halber Grundbetrag), § 292f Abs 5 („um nicht mehr als“ gegen „übersteigt“), § 299 Abs 3 (bei Zustellung ≤, später <).

### Zu den im Auftrag genannten Abweichungen

* **AbgEO.Forderungen.erstreckung / zuteilung (§§ 68 und 69 AbgEO):** Ja, Befund, aber im älteren Modul (AustrianLawLean/AbgEO/Forderungen.lean:229 und :153), nicht in Paket 16. Dort ist die Zählweise am Tag nach dem Jahrestag fest „besteht“ (Lesart im Kopf, aber ohne `offen`) und außerhalb „erlischt“ bei Schweigen (Umkehrschluss; Klasse 2 dort); `zuteilung` rundet fest ab (Lesart, ohne Eingabe). `Umfang299` ist ehrlicher (`offen` am Randtag, „nicht geregelt“ außerhalb, Wesenskern nach RS0121035) und beschreibt die Abweichung im Befund; `unterbrechung299_abgeo` schließt den Randtag zu Recht aus. Empfehlung: Issue für `AbgEO.Forderungen` (Randtag offen, „erlischt“ nur als nicht geregelt, Rundung als Eingabe); in Paket 16 nichts zu ändern. Die Abweichung ist in `Umfang299` als Befund gekennzeichnet; als Spannung (mit Rechtssatz) braucht sie keine Zeile, weil kein Rechtssatz widerspricht.
* **EO.Existenzminimum, feste Rundung:** Kein Befund im Paket; die Annahmen stehen schon im Kopf von `Existenzminimum` (siehe Befund 6). Als Lesart/Spannung gekennzeichnet müsste es erst werden, wenn es die Ergebnisse der Folgemodule an Cent-Grenzen entscheidet; dort fehlt der Hinweis (Befund 6).

## Werkzeuge

* **stellen** (`--streng`, sieben Module): 98/98 Absätze, 222/222 Sätze, 0 Fehler, 0 Warnungen. `@nicht-modelliert` (6 Begründungen, in den Köpfen gelesen): § 292e Abs 2 (Bemessungsgesichtspunkte, Ermessen, Entgelt ist Eingabe, die Grenze Satz 2 rechnet `bemessung292e`) trägt; § 292g Abs 5 Satz 2 („sinngemäß“, in `kosten292g` mitgerechnet) trägt; § 292i Abs 3 Satz 3 (Glaubhaftmachung als Wertung in `vorweg292i`) trägt; § 295 Abs 5 Satz 1 (nur Form) trägt; § 297 Abs 1 Satz 4 (Verweis ohne Ziel) trägt. Keine „nur zitierte Rechenregel“.
* **hinweise:** 0 Fehler, 0 Hinweise, 142 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Nichts einzustufen.
* **mutiere** (`-j 2`, selbst gelaufen, `nice`/`ionice`; vorher `lake build` der Paketmodule, 290 Jobs): Kennzahlen Mutanten/gültig/getötet/überlebt/ungültig: Einmalig291d 84/83/81/2/1; Umfang299 51/41/38/3/10; Kontenschutz292i 138/110/107/3/28; Drittschuldner292f 114/98/96/2/16; Freibetrag291a 140/128/125/3/12; Pfaendung294 147/131/122/9/16; Zusammenrechnung292 239/207/190/17/32. Das deckt sich mit den Zahlen der Modulköpfe.
  * Sätze ohne brechenden Mutanten: kern291d, anwendbar291f_ergaenzt (Einmalig291d), buag299a_ausnahme, zuteilung300_hoechstens (Umfang299), steigerung_getrennt291a, mul_div_schranke291a (Freibetrag291a), abweisung294_beispiele (Pfaendung294), beitrag_le292 (Zusammenrechnung292). Alle in den Köpfen behandelt (Handmutanten oder privater Hilfssatz); `kern291d` ist als privater Hilfssatz genannt.
  * Definitionen ohne Killer: erstreckung299 (Umfang299), abweisung294 (Pfaendung294), zusammenrechnung292 (Zusammenrechnung292): jeweils nur die symmetrische Vertauschung von `beide5b` überlebt; im Kopf begründet bzw. per Handmutant gedeckt. Definitionen ohne gültigen Mutanten (einvernehmung292i, antrag292g, einvernehmung292g, anspruch292h, aenderung299, bestand299, weiterleitung299, beachtung299, rangzeit300, zuteilung300, bewirktAm294, abweisungNach294): alle im Kopf mit Handmutant genannt.
  * Überlebende: alle symmetrisch (`beide5b`, `Wertung.und`/`oder`), Beispieldaten, gleichwertige Rundung (x+98 gegen x+99 bei Vielfachen von 10), nicht gelesene Eingaben, `frueheste294` (< gegen ≤ gleichwertig). Ausnahme: die Überlebenden zu `Antrag292.antragsteller` (`antragZ292`, `antragE292`) sind kein bloßes Beispiel-Rauschen, sondern Befund 2; im Kopf als gleichwertig eingestuft. Unbehandelt ist sonst nichts.

## Satz für Satz

Geprüft am Code (Bedingung, ≤/<, und/oder, Ergebnis bei Schweigen, soweit gelesen; die Zitate und Zuordnung bleiben der Automatik):

* **§ 291a** (Freibetrag291a): in Ordnung (Abs 1 bis 5; Grenzen, Sechstel, Unterhalt je Person, Höchstberechnungsgrundlage, Tagesteil und Rundung als Lesart); Folgeproblem Befund 6.
* **§ 291b:** in Ordnung (75 Prozent, `k ≤ n` sonst `none`, Verteilung, Abs 4 „nur … soweit“ als notwendige Bedingung); Befund 6 (feste Rundung).
* **§ 291c:** in Ordnung („nur“ als notwendige Bedingung, Zeitpunkt als Lesart, `bescheinigt291c` mit `offen` bei gemischten Monaten, Antrag).
* **§ 291d:** Befunde 4 und 5 (Auszahlungssperre, BMSVG-Drittel); Satz 4 und Abs 2 bis 4 in Ordnung.
* **§ 291e:** in Ordnung bis auf Satz 4 „insoweit abzuweisen“: bei Gefahr `ausgeschlossen` für die Pflicht, der Betrag im Paar bleibt ungekürzt (Doppelantwort, Klasse 4, kein eigener Befund: Docstring benennt es).
* **§ 291f:** in Ordnung (30 und 10 Prozent, Rundung als Lesart, Abs 2 Fehlbetrag); Satz 2 siehe Befund 4.
* **§ 292:** Befunde 1 und 2; Abs 3 und 3a (Rangfolge „in erster Linie“, Aufteilung als notwendige Bedingung, Neuaufteilung von Amts wegen), Abs 4 und Abs 5 (Antrag nach Z 1, von Amts wegen nach Z 2) sonst in Ordnung. Von Amts wegen und auf Antrag: Abs 1 Drittschuldner von sich aus, Abs 2 Gericht auf Antrag, Abs 5 Z 1 auf Antrag, Z 2 von Amts wegen: so kodiert.
* **§ 292a, 292b, 292c, 292d, 292e:** in Ordnung (Antrag als notwendige Bedingung, Wertungen als Wertung, „wenn“ als hinreichend, Gefahr als negierte Voraussetzung, Höhe getrennt von Pflicht; § 292b Z 2 Annahme im Kopf genannt); Berechtigung siehe Befund 2.
* **§ 292f:** in Ordnung (Sichten für RS0112384 und RS0115869, „jedenfalls“ bei Beschluss, Jahreswechsel über `Datum.monat`, Abs 3 „höchstens“ als Grenze, Abs 5 „um nicht mehr als“ mit ≤).
* **§ 292g:** in Ordnung; Z 3 „nachfolgt“ ist in der Konstruktorbedeutung von `nachfolgenderGlaeubiger` enthalten, nicht prüfbar (Klasse 4, mit dem Kopf vereinbar); Befund 9.
* **§ 292h:** in Ordnung (2 und 1 Prozent, Höchstbeträge, Rahmen ab-/aufgerundet, Einbehalt als Lesart, Abs 3 mit § 75 je Sicht).
* **§ 292i:** Befund 3 (Abs 1), Befund 4 (Abs 2, gemildert); Abs 2 „erst 14 Tage nach“ als notwendige Bedingung mit `offen` am Randtag; Abs 3 Satz 2 „darf nicht übersteigen“ als `ausgeschlossen` vorrangig, Satz 3 als Wertung, Satz 4 in Ordnung.
* **§ 292j:** in Ordnung (Berechtigung als „besteht“, Ankündigung als Ordnungsvorschrift, Frist über `Saeumnis55a`, Jahresfrist über `Datum.plusJahre` mit `offen`, Abs 4 „besteht nicht“).
* **§ 293:** in Ordnung (Abs 1 bis 4 mit `ausschlussWenn`, Abs 3 „nur zulässig“ als notwendige Bedingung, Sondervorschrift ausgenommen).
* **§ 294:** in Ordnung (Lesart der Zustellung, `gepfaendet294` offen bei Divergenz, Rechtssätze als Spannung).
* **§ 295:** in Ordnung (Abs 2 Wortlaut „wenn“ gegen Rechtsprechung Sperrfrist, drei Monate über `Datum.plusMonate` mit `offen`, Antrag als Bedingung).
* **§ 296:** in Ordnung („nur dann“ als notwendige Bedingung, Jahr über `Datum.plusJahre`, Rechtsprechung „dieselbe Forderung“ als Sicht).
* **§ 297:** in Ordnung.
* **§ 298:** Befund 7.
* **§ 299:** in Ordnung bis auf die Abweichung zur AbgEO (siehe oben): Jahresgrenze über `Datum.plusJahre`, Randtag `offen`; „wenn“ ohne „nur“ als „nicht geregelt“; Abs 3 mit ≤ und <; Wesenskern als Sicht.
* **§ 299a:** in Ordnung (Abs 1 bis 4; Abs 2 „nur durch“ als notwendige Bedingung, BUAG `ausgeschlossen`). Nur die Zitate des Abs 1 bis Satz 5 gesehen, Satz 6 und Abs 3 nur am Docstring geprüft.
* **§ 300:** in Ordnung (gleicher Tag = gleicher Rang, Rundung als Eingabe `Rundung125`, Verteilung über `stufen124`; `zuteilung300_abgeo` gleich der AbgEO bei gleichem Tag).

## Eigene Mutanten

Keine (das Werkzeug deckt die Definitionen; die Definitionen ohne gültigen Mutanten sind per Handmutant in den Köpfen belegt, nicht nachgeprüft).

## Gegenprobe Offenes Recht

Nicht gemacht.

## stand/

* `stand/EO-10001700.json`: gegenüber main 23 neue Einträge, davon 21 mit `hash` (`norm-text-v1`, `hash_stand` 2026-12-21) und 2 ohne Hash (§ 292k alt `NOR12021237` und § 294a alt `NOR40214650`), beide mit `ausser_kraft` 2021-06-30 und `notiz` zur Neugliederung (heute §§ 292g und 295). `historisch` wächst von 178 auf 190 (12). Die Beschreibung im Bericht stimmt. Die Hashes selbst habe ich nicht neu berechnet (Aufgabe des Gates, Spalte `src`); ein Versuch, aus `.ris-cache/NOR….txt` mit `normalisiere_text` zu rechnen, ergab andere Werte (Rohtext hat Kopf und Anmerkungen), ist also kein Beleg in die eine oder andere Richtung. Stichprobe auf Existenz im `.ris-cache`: NOR40233796, NOR12021237, NOR40214650 vorhanden.
* Die ergänzten `dateien`-Einträge zu §§ 289, 290a, 290c, 291 u. a. sind plausibel (Modulnamen vorhanden).

## Nicht geprüft

* Beweise der Sätze im Einzelnen (nur die Aussagen), Verzeichnis `site/`, `Forderungen289`-Docstring-Nachzug (nur gesehen, dass der Diff 4 Zeilen umfasst).
* Hashes der 21 neuen Einträge (Gate), Wortlaut-Zitate (Gate).
* Gegenprobe Offenes Recht; Rechtssatz-Inhalte jenseits der gelesenen Ausschnitte; § 299a Abs 1 Satz 6 und Abs 2 bis 4 nur am Code.
* § 291f Abs 2 und § 292 Abs 3a (Wortlaut) nur am Docstring, nicht am Gesetzestext nachgelesen.
