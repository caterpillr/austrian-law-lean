# Verträge mit anderen Ländern, Paket 3: Soziale Sicherheit (27. 12. 2026)

Neue Seite `sozialvertraege.html` („Pension und Krankenversicherung mit anderen Ländern“), Gruppe „Andere Länder“. Daten:
`seiten.sozial` in `site/laendervertraege.json`. Lean: `Gruppen/Sozialvertraege.lean` und die erzeugte `…Liste.lean`.

## Regeln

* Spalten: Soziale Sicherheit (Abkommen), Durchführung, Arbeitslosenversicherung, Kosten und Abrechnung, Sonstiges.
* Zusatzspalte „In Österreich erfasst“ (neu im Erzeuger, `zusatzspalte`): nur Staaten außerhalb von EU, EWR und Schweiz, aus
  Art. 2 des Abkommens (österreichische Seite). Stern: nur für die Frage, welches Recht gilt (Abschnitt II). Kosovo: im RIS
  stehen nur Art. 6 bis 9.
* Die leere Tabelle „Frühere Staaten“ wird nicht mehr ausgegeben. Der Test prüft nun alle Themenseiten gemeinsam, auch
  gegen das Titelmuster.

## Geänderte veröffentlichte Ergebnisse

* `vertraege.html`, Thema Soziale Sicherheit: vorher 141, nachher 142 Verträge (Kostenerstattung Nordmazedonien, 20006157).
* `vertraege.html`, Thema Sonstiges: vorher 126, nachher 125 Verträge und 39 → 38 Länder (dieselbe Vereinbarung).

## Zahlen

* 142 Verträge: 113 in der Tabelle, 29 unter „Weitere“ (Kriegsopfer, Gesundheitswesen, internationale Organisationen,
  Kündigungen 1996, Rückführung Hilfsbedürftiger, das aufgehobene Abkommen mit Montenegro). Neun mehrseitige (Auswahl).
* RIS: 77 von 90 Abrufen, 8 s Pause.

## Am Text geklärt

* Kosovo: Abkommen mit der Bundesrepublik Jugoslawien, seit 29. 8. 2012 suspendiert außer Abschnitt II
  (BGBl. III Nr. 132/2012).
* Montenegro: Abkommen 2001/2002 bis 31. 5. 2011, seither BGBl. III Nr. 51/2011. Serbien: BGBl. III Nr. 155/2012.
* Nordmazedonien: BGBl. III Nr. 46/1998 ist das Abkommen, Nr. 142/1998 die Durchführung.
* Vereinigtes Königreich: laut Text (Zusatzabkommen 1993) gilt das Abkommen für England, Schottland, Wales und Nordirland
  nicht mehr für Personen unter den EU-Regeln, mit Ausnahmen. Das Protokoll im Handels- und Kooperationsabkommen
  EU–Vereinigtes Königreich ersetzt nach den gelesenen Bestimmungen die zweiseitigen Abkommen nicht ausdrücklich; die Seite
  sagt nur, dass es besteht.
* Türkei: Das Abkommen von 1982 wurde zum 30. 9. 1996 gekündigt (BGBl. Nr. 349/1996); das neue ist von 2000.
* VO (EG) Nr. 883/2004, Art. 6, 8, 19, 50, 52 am Text gelesen.

## Stichprobe gegen das RIS (Land, Titel, Fundstelle)

15 Verträge gegen die Gesamtfassung, alle stimmen: 10008231, 10008449, 20000571, 10008266, 20001009, 10008533, 20010327,
20009817, 20013094, 20012504, 20007233, 10009108, 20001089, 10008494, 20006157.

## Ergänzt, nicht ergänzt

* Übersichtsseiten Fristen, Altersgrenzen, Meldepflichten, Beträge: nichts, das Paket enthält keine solchen Werte.
* Keine Fragen-Seite: Das Modell ist eine Liste.

## Offen

* Abkommen mit EU-, EWR-Staaten und der Schweiz, die Kostenerstattungen, die Durchführungen, Argentinien und die
  mehrseitigen Übereinkommen sind nicht durchgelesen. Ob VO 883/2004 einzelne davon verdrängt (Anhang II), ist nicht geprüft.
* Zusatzabkommen und Änderungen nur, soweit sie als eigener Eintrag oder im Kopf des RIS stehen.
* Verhältnis des Abkommens mit dem Vereinigten Königreich zum Protokoll nach dem Brexit.
* Mehrseitig ist eine Auswahl; maßgeblich war nur, dass das RIS die Übereinkommen am 27. 12. 2026 führt.
* Kein Vollbau, kein Gate, keine Linkprüfung der gebauten Webseite, keine Sichtprüfung am Handy.

## Gate

Volles Gate am 27. Dezember 2026 auf `783ca432f`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
