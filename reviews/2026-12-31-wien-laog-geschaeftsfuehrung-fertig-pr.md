# Zweite Gegenprüfung: Wr. LAOG, Beschlussfähigkeit, Mehrheit und Fristen

## Geprüft

* `AustrianLawLean/WrLAOG/Geschaeftsfuehrung.lean` und `AustrianLawLean/Fragen/WrLandarbeitsOrganisation.lean` gegen den Gesamttext
  (Gesetzesnummer 20000667). Zuerst nur Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann das Modell.
* Alle Zitate in „…“ maschinell gegen die Paragraphentexte im Zwischenspeicher verglichen: alle wörtlich vorhanden.
* Dokumentnummern gegen `stand/Wr-LAOG-20000667.json`, Vorfassung `LWI40015649` gegen `LWI40017654` verglichen.
* Prüfblatt: §§ 8, 12 und 17 (dazu § 6 Abs 2) erneut gelesen. Keine dieser Stellen ändert ein Ergebnis des Moduls.
* Kein RIS-Abruf und kein `lake`-Lauf. Keine Rechtsauskunft.

## Ergebnis

Kein Befund der Klasse 1. Beschlussfähigkeit der drei Organe, die Ausnahme beim wiederholten Fernbleiben, der Stichentscheid
(§ 16 Abs 3), die Drittel-Schwelle (ab 4 von 11) und die Fristenden (2., 1. und 20. März 2026; zwei Monate ab 2. März, 31. August und
31. Dezember 2026) stimmen mit der eigenen Lösung überein. Ein Befund der Klasse 2, zwei der Klasse 4.

## Befunde

### 1 (Klasse 2): Aussage zur Vorfassung von § 7 ist falsch

Datei `WrLAOG/Geschaeftsfuehrung.lean`, Modulkopf, Absatz „Fassung“: die Vorfassung (`LWI40015649`) „unterscheidet sich nur in Abs 7
(„Geheimhaltung“)“. Der Textvergleich zeigt zwei Änderungen: auch Abs 5 („Gelöbnis der Amtsverschwiegenheit“, jetzt „Gelöbnis der
Geheimhaltung“), dazu Abs 7 („Verschwiegenheitspflichten“, jetzt „Geheimhaltungspflichten“). Abs 2 und 3 sind tatsächlich gleich, die
Ergebnisse ändern sich nicht.

Vorschlag: „sie unterscheidet sich nur in Abs 5 und 7 (Geheimhaltung statt Verschwiegenheit)“. Dieselbe Angabe steht im Prüfblatt
(Zeile § 7) und gehört dort mitberichtigt.

### 2 (Klasse 4): Umfang der Rechtsprechungssuche zu weit formuliert

Modulkopf, Abschnitt „Rechtsprechung“: Die Suche „nach Stichworten zur Wiener Landarbeitsordnung 1990 (Vwgh, Lvwg)“ ergab keine
Treffer. Gesucht wurden enge Wortkombinationen (Vwgh: Obereinigungskommission, Schlichtungsstelle; Lvwg: Obereinigungskommission,
Schlichtungsstelle mit „Vorsitzende Einigung zwei Wochen“, Gleichbehandlungskommission mit „Stimmengleichheit“). Die Suche nach
„Landarbeitsordnung“ allein (Vwgh) liefert 84 Dokumente, die nicht auf Wien durchgesehen wurden.

Vorschlag: die Kombinationen nennen und den Satz ergänzen: „Die 84 Treffer zu ‚Landarbeitsordnung‘ allein (Vwgh) wurden nicht
durchgesehen.“

### 3 (Klasse 4): Frage zum Gleichstand widerspricht sich sprachlich

`Fragen/WrLandarbeitsOrganisation.lean`, `frage_wrlaog_gleichstand`: „haben alle gestimmt … nach Enthaltungen drei zu drei“. Wer sich
enthält, hat keine Stimme abgegeben. Die Antwort „Nein“ und der Satz stimmen.

Vorschlag: „haben sich einige enthalten; von den abgegebenen Stimmen, auch der zuletzt abgegebenen des Vorsitzes, sind drei dafür und
drei dagegen.“

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | Angabe zur Vorfassung berichtigt: Abs 5 und 7 |
| 2 | Wortkombinationen genannt; die 84 Treffer als nicht durchgesehen ausgewiesen |
| 3 | Frage neu gefasst |
