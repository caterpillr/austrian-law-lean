# Verträge mit anderen Ländern, Paket 8: Konsulate, Organisationen und der Rest (27. 12. 2026)

Zwei neue Seiten in der Gruppe „Andere Länder“: `konsularvertraege.html` („Botschaften, Konsulate und internationale
Organisationen“) und `weiterevertraege.html` („Freundschaft, Kirche, Kriegsfolgen und anderes“). Daten: `seiten.diplomaten`
und `seiten.sonstiges` in `site/laendervertraege.json`. Lean: `Gruppen/Konsularvertraege.lean`,
`Gruppen/WeitereVertraege.lean` und die erzeugten `…Liste.lean`. Damit steht jeder zweiseitige Vertrag auf genau einer
Themenseite (Test `test_jeder_vertrag_auf_genau_einer_themenseite`).

## Regeln

* Neu im Werkzeug: Spalten mit `"org": true` und der Platzhalter `THEMA_ORGANISATIONEN` (je Organisation eine eigene
  Tabelle mit Sitzort, wo der Vertrag ihn nennt). Organisationen stehen dann nicht in der Staatentabelle.
* Zugeordnet nach Titel und Kopfdaten des RIS; die meisten Verträge sind nicht gelesen.
* Am Text gelesen: Konsulargesetz § 3, Wiener Übereinkommen über konsularische Beziehungen Art. 36, Art. 20 und 23 AEUV,
  Konkordat Art. I § 1 und VI § 1, der erste Artikel bei unklaren Titeln, bei Amtssitzabkommen die Sitzartikel, soweit nötig.
* Sitzort nur, wo ihn Text oder Titel nennen; bei den meisten Organisationen steht keiner.
* Nicht in die Auswahl der mehrseitigen Übereinkommen genommen: der Beschluss 95/553/EG (Schutz durch andere
  EU-Vertretungen), den das RIS noch führt; sein Stand ist nicht geprüft.

## Geänderte veröffentlichte Ergebnisse

* `vertraege.html`, Thema Diplomaten und Konsulate: vorher 65 Verträge, nachher 82; neu verlinkt auf die Seite.
* `vertraege.html`, Thema Sonstiges: vorher „Sonstiges“, 120; nachher „Freundschaft, Kirche, Kriegsfolgen und anderes“, 77.
* `vertraege.html` und `rechtshilfe.html`, Rechtshilfe: vorher 166, nachher 172 (Amtshaftung Deutschland und Schweiz,
  Rechtsverkehr Polen, Nachlass Ungarn, Amtshilfe USA, Standesurkunden Türkei).
* `reisevertraege.html`: vorher 185, nachher 189.
* `verkehrsvertraege.html`: vorher 162, nachher 166.
* `wirtschaftsvertraege.html`: vorher 299, nachher 302.
* `kulturvertraege.html`: vorher 151, nachher 156.
* `sicherheitsvertraege.html`: vorher 96, nachher 99 (Thema Polizei).
* `grenzvertraege.html`: vorher 109, nachher 110.
* Die `…Liste.lean` dieser Seiten sind neu erzeugt; ihre Sätze gelten unverändert.

## Zahlen

* Konsularseite: 82 Verträge, 81 in den Tabellen, 1 unter „Weitere“ (laut RIS außer Kraft), 5 mehrseitige.
* Sammelseite: 77 Verträge, alle in der Tabelle.
* RIS: rund 240 Abrufe, 8 s Pause. Dazu zwei Abrufe beim Amt für Veröffentlichungen der EU (Art. 20, 23 AEUV).

## Stichprobe gegen das RIS (Land, Titel, Fundstelle)

20 Einträge (Zufallsauswahl) gegen Kurztitel und Stammfassung, alle stimmen: 10000749, 10009196, 10009252, 20000400,
20001621, 10000401, 20010145, 10001066, 10000711, 20002349, 10000743, 20011488, 10000582, 10000089, 10003992, 10000085,
10009707, 10004222, 10012438, 10005299. Bei allen 158 Tabelleneinträgen außer einem steht die Fundstelle als „StF“ im
Langtitel (Ausnahme 20001146, siehe unten).

## Ergänzt, nicht ergänzt

* Übersichtsseiten Fristen, Altersgrenzen, Meldepflichten, Beträge: nichts. Die Seiten nennen keine Frist, Altersgrenze,
  Meldepflicht und keinen Betrag, die Privatpersonen oder kleine Betriebe einhalten müssen.
* Keine Fragen-Seite: Das Modell ist eine Liste.

## Offen

* RIS, ungeprüft: 20001146 nennt im Langtitel „BGBl. III Nr. 21/2000“, als Kundmachungsorgan „BGBl. III Nr. 21/2001“
  (auf der Seite steht 2001). 10005299 (Australien) nennt im Langtitel die Regierung von Kanada.
* Ob alte Verträge (Freundschaft, Schiedsverfahren, Vermögen, Tagungen) noch angewendet werden, ist nicht geprüft.
* Kein Vollbau, kein Gate, kein Webseitenbau, keine Linkprüfung, keine Sichtprüfung am Handy.

## Durchsicht vor dem Merge

Bei den Organisationen stand „Sitz: Wien“ auch bei Interpol, Patentorganisation, Welttourismusorganisation und IOM. Der Ort
meint nur die Einrichtung oder Tagung in Österreich; die Seite sagt das jetzt so.

## Gate

Volles Gate am 27. Dezember 2026 auf `75f8eb8ec`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
