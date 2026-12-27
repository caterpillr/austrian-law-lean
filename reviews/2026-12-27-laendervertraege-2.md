# Verträge mit anderen Ländern, Paket 2: Steuern und Zoll (27. 12. 2026)

Neue Seite `steuervertraege.html` („Steuern und Zoll mit anderen Ländern“), Gruppe „Andere Länder“. Daten: `seiten.steuern` in
`site/laendervertraege.json`. Lean: `Gruppen/Steuervertraege.lean` und die erzeugte `…Liste.lean`. Die erzeugte Datei der
Rechtshilfe heißt jetzt `RechtshilfevertraegeListe.lean` (`…Daten.lean` ist für formalisierte Gruppen reserviert).

## Regeln

* Der Erzeuger liest je Themenseite `lean` (Modulname, Spaltennamen, Merkmale) aus den Daten; kein Sonderfall im Code.
  Einträge tragen wahlweise `vor` (etwa „Protokoll“, „Jersey“) und `nach` (Klammerhinweis).
* Merkmale in Lean: `nachtrag`, `gebiet` (nicht der Staat selbst), `nurFrueher`, `suspendiert`. `hat` zählt Einträge ohne
  `gebiet` und `nurFrueher`. Ein gemeinsames Schema mit der Rechtshilfe gibt es nicht; deren Lean-Inhalt ist unverändert.
* Spalten aus dem Titel; bei Zweifel Auskünfte/Amtshilfe für Informationsaustausch, FATCA und die zwei deutschen Verträge
  über Rechtshilfe in Steuer- und Abgabensachen.

## Zahlen

* 188 Verträge des bisherigen Themas: 165 in der Tabelle (Einkommen 98, Zoll 24, Sonstiges 23, Auskünfte 10, Erbschaft 10),
  21 unter „Weitere“, 2 nach „Grenze und Gewässer“ (Zollhaus Erl, Paß- und Zollabfertigung). Neun mehrseitige (Auswahl).
* RIS: 60 von 60 Abrufen, 8 s Pause.

## Am RIS geklärt

* Russland: Art. 5 bis 22, 24, 26 Abs. 1 und 2 und Teile des Protokolls suspendiert (BGBl. III Nr. 200/2023).
* Belarus: Art. 10, 11, 13 suspendiert vom 28. 6. 2024 bis 31. 12. 2026 (BGBl. III Nr. 100/2024). Eine Verlängerung fand die
  Volltextsuche im BGBl III („Suspendierung Doppelbesteuerung“, 6 Treffer) nicht.
* Japan: das Abkommen von 1961 ist durch das von 2018 abgelöst; Vereinigtes Königreich: das Abkommen von 1969 (im RIS nur
  noch Protokolle) durch das von 2018.
* China: der zweite Eintrag ist das Abkommen mit Hongkong. Zypern, Irland, Dänemark, Singapur, San Marino: Protokolle.
* Liechtenstein 1956: im RIS stehen nur noch Art. 1 und die Abschnitte zur Erbschaftssteuer und zum Schluss.
* Deutschland, Erbschaft: nur Todesfälle vom 1. 1. bis 31. 7. 2008.
* Andorra: neues Abkommen (BGBl. III Nr. 167/2026, in Kraft 26. 12. 2026) steht noch nicht in `site/umfang.json`, daher nur im
  Text der Seite.
* Abschnitt „Welcher Staat?“: Abkommen mit Deutschland, Art. 4 Abs. 2 und Art. 15 Abs. 1, 2, 3, 6 am Text gelesen.
  „Ohne Abkommen“: VO BGBl. II Nr. 474/2002 §§ 1, 2; § 48 Abs. 5 BAO.

## Stichprobe gegen das RIS (Land, Titel, Fundstelle)

15 Verträge, alle stimmen: 20002157, 20001984, 20002582, 20007120, 10011444, 10011394, 20000390, 10004336, 10004089,
20003964, 20005786, 20009322, 10004578, 20006231, 20012201.

## Ergänzt, nicht ergänzt

* Übersichtsseiten Fristen, Altersgrenzen, Meldepflichten, Beträge: nichts, das Paket enthält keine solchen Werte.
* Keine Fragen-Seite: Das Modell ist eine Liste. Veröffentlichte Ergebnisse bestehender Module: keine geändert.

## Offen

* Der Hinweis zu Belarus läuft am 31. 12. 2026 ab und ist Anfang 2027 zu prüfen.
* Andorra nach der nächsten Erneuerung von `umfang.json` eintragen und den Satz auf der Seite streichen.
* Vertragstexte sonst nicht durchgelesen; Wirkung des MLI je Abkommen und Verdrängung durch Unionsrecht nicht geprüft.
* Kein Vollbau, kein Gate, keine Linkprüfung der gebauten Webseite, keine Sichtprüfung am Handy.

## Gate

Volles Gate am 27. Dezember 2026 auf `a8f682000`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
