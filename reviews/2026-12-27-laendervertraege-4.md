# Verträge mit anderen Ländern, Paket 4: Reisen, Visum und Aufenthalt (27. 12. 2026)

Neue Seite `reisevertraege.html`, Gruppe „Andere Länder“. Daten: `seiten.reisen` in `site/laendervertraege.json`. Lean:
`Gruppen/Reisevertraege.lean` und die erzeugte `…Liste.lean`.

## Regeln

* Spalten: Visum (auch gewöhnliche Pässe), Visum (nur Diplomaten- und Dienstpässe), Rückübernahme, Arbeiten und Aufenthalt,
  Grenzübertritt, Sonstiges.
* Nur-Diplomaten: nach Titel (bei Bolivien und Albanien auch am Text). Gewöhnliche Pässe: am Text gelesen. Ein Vertrag,
  der nur „Reisepass“ verlangt, steht bei den gewöhnlichen Pässen.
* Teilkündigungen und Aussetzungen stehen in der Zelle: Bahamas, Barbados, Seychellen, Trinidad und Tobago (gewöhnliche Pässe
  dieser Staaten), Philippinen (Art. 1 und 2 ausgesetzt, BGBl. Nr. 405/1981). Jamaika: je Richtung verschieden. Albanien:
  Aussetzung 2008 aufgehoben.
* Kanada, Australien, Neuseeland: kein beiderseitiges visumfrei, Österreicher erhalten laut Text das Visum ohne Gebühr.
* Die Seite führt auch die 22 Verträge des Themas „Arbeit und Jugendaustausch“ (neu: `auf_seite` beim Thema); Zuordnung dort
  unverändert.
* Ausweis-Abschnitt nur nach dem Text von § 2 Abs. 1 und § 19 Abs. 4 Passgesetz (§ 2 ist nicht modelliert).

## Geänderte veröffentlichte Ergebnisse

* `vertraege.html`, Thema Reisen: vorher 187, nachher 185 Verträge (Amtssitz ICMPD → Diplomaten, 20000929; Bundesheer in
  Französisch-Guayana → Polizei und Sicherheit, 20009800).
* `vertraege.html`, Themen Diplomaten und Polizei: je ein Vertrag mehr.
* `vertraege.html`, Themen Reisen und Arbeit verlinken auf die neue Seite.

## Zahlen

* 207 Verträge (185 Reisen, 22 Arbeit): 150 in der Tabelle, 57 unter „Weitere“ (vor allem Vertretung bei der Visaerteilung,
  Asylzuständigkeit, Datenaustausch, erloschene Gastarbeiterabkommen). Vier mehrseitige (Auswahl).
* RIS: 145 von 150 Abrufen, 8 s Pause (Verzeichnisdaten, 47 Gesamttexte zu Sichtvermerken, § 2 und § 19 Passgesetz).
* EU-Recht am Text: VO (EU) 2018/1806 Art. 3, 4, 6; Schengener Durchführungsübereinkommen Art. 20 mit VO (EU) Nr. 610/2013.

## Stichprobe gegen das RIS (Land, Titel, Fundstelle)

15 Verträge gegen den Kopf der Gesamtfassung, alle stimmen: 10005336, 10005465, 10005241, 10006100, 10005264, 10005259,
10005240, 10005237, 10005266, 10005242, 10005392, 10005441, 10005229, 10005320, 10005750.

## Ergänzt, nicht ergänzt

* Übersichtsseiten Fristen, Altersgrenzen, Meldepflichten, Beträge: nichts, das Paket enthält keine solchen Werte aus einem
  Modul.
* Keine Fragen-Seite: Das Modell ist eine Liste.

## Offen

* Polen (BGBl. III Nr. 122/1999): Änderung eines Abkommens von 1972, das im Verzeichnis nicht als eigener Eintrag steht; der
  RIS-Text nennt die Passarten nicht. Steht unter „Sonstiges“ mit „siehe Text“.
* Albanien, Notenwechsel 1931: ob er neben dem Abkommen von 1992 noch angewendet wird, ist offen (unter „Weitere“).
* Ob ein alter Visavertrag neben EU-Recht noch angewendet wird, ist je Vertrag nicht geprüft; nationale Aussetzungen nur, soweit
  sie im Text oder Kopf des RIS stehen.
* Verträge, deren Titel schon „Diplomaten- und Dienstpässe“ nennt, sind großteils nicht durchgelesen.
* Ein Abkommen mit „Working Holiday“ im Titel steht nicht im Verzeichnis; die Seite sagt dazu nichts.
* Kein Vollbau, kein Gate, keine Linkprüfung der gebauten Webseite, keine Sichtprüfung am Handy.

## Gate

Volles Gate am 27. Dezember 2026 auf `545d72024`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
