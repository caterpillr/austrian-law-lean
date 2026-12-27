# Gegenprüfung: NÖ SAG §§ 18 bis 21, 25, 27, 39 bis 44 (Krankheit, Härtefälle, Bestattung, Verfahren, Kostentragung)

Geprüft: `AustrianLawLean/NOeSHAG/Zusatzleistungen.lean`, `Verfahren.lean`, `Kostentragung.lean`, die Änderung in
`Leistungen.lean`, `AustrianLawLean/Fragen/SozialhilfeNiederoesterreichVerfahren.lean` und das Prüfblatt. Die Fragen und Grenztage
wurden zuerst allein aus dem Gesetzestext beantwortet. Keine Rechtsauskunft.

## Grenztage

Eigene Rechnung und Modell stimmen überein: § 18 Bezug 1. 3. bis 31. 5. 2026 (28. 2. nein, 1. 3. und 31. 5. ja, 1. 6. nein);
§ 25 Einlangen 15. 1. 2026, Ende 15. 4.; Einlangen 11. 4., Ende Samstag 11. 7. bzw. Montag 13. 7. (Modell dazwischen `offen`, als
Annahme genannt); § 42 Zustellung 2. 3., Ende 13. 4.; Zustellung 16. 5., Ende 29. 6.; § 44 Abs 2 Bekanntgabe 11. 1., Ende 13. 7.;
§ 21 am 17. 11. 2020 `none`, am 18. 11. 2020 die neue Fassung. Die Antworten auf die zehn Fragen stimmen im Ergebnis, mit der
Einschränkung in Fund 3.

## Funde

### 1. Klasse 1: `Verfahren.folge` und `bescheidPflicht` vermengen Ursache und Wirkung

`Aenderung.rechtsaenderung` und `.leistungsanpassung` führen immer zu `neubemessen`, nie zu `einstellen`, und
`bescheidPflicht _ .rechtsaenderung true = some false`. Fällt durch die Rechtsänderung (oder die angepasste Pension) eine
Voraussetzung weg, gilt § 27 Abs 1: „fallen Voraussetzungen weg, ist die Leistung mit schriftlichem Bescheid rückwirkend
einzustellen“. § 25 Abs 3 befreit nur „im Fall der Änderung oder Neubemessung von Dauerleistungen“, nicht die Einstellung.
Gegenbeispiel: Eine Novelle nimmt eine Personengruppe aus; das Modell sagt „neu bemessen, ohne Bescheid“.

Zweiter Altfall: § 50 Abs 6 ordnet die Neubemessung aller Dauerleistungen nach dem Mindestsicherungsgesetz „mit Bescheid ab
1. Jänner 2021“ an; `bescheidPflicht ⟨2021, 1, 1⟩ .rechtsaenderung true` gibt `some false`. § 50 Abs 6 fehlt auch unter
„Nicht modelliert“.

Außerdem ist „Rechtsänderung = Änderung der Voraussetzungen, also von Amts wegen rückwirkend neu zu bemessen“ eine Lesart, die
fest verdrahtet ist, ohne Satz zum Unterschied (AGENTS 3.2, offene Lesarten). § 25 Abs 3 sagt nichts über Rückwirkung.

Vorschlag: Ursache (Sachverhalt, Recht, andere Leistung) und Wirkung (Änderung der Höhe, Wegfall) als zwei Eingaben; die Ausnahme
nur für Ursache Recht oder andere Leistung **und** Wirkung Neubemessung **und** Dauerleistung. `folge` bei bloßer Rechtsänderung ohne
Wegfall als Lesart ausweisen oder offen lassen. § 50 Abs 6 nennen.

### 2. Klasse 2: `Verfahren.darfHandeln` lässt die Voraussetzungen des § 40 Abs 2 weg

`darfHandeln false true = true` für jede Handlung. Der Text erlaubt (und verlangt) der unzuständigen Behörde nur „die in ihrem
örtlichen Wirkungsbereich notwendigen und unaufschiebbaren Maßnahmen nach dem 3. Abschnitt unter gleichzeitiger Verständigung der
zuständigen Bezirksverwaltungsbehörde“. Ein Kostenersatzbescheid bei Gefahr im Verzug wäre nach dem Modell gedeckt. Vorschlag:
`notwendigUnaufschiebbar`, `nach3Abschnitt`, `imOertlichenBereich` als Eingaben (Name etwa `mussOderDarfMassnahmeTreffen`), die
Verständigung nennen.

### 3. Klasse 2: Frage „am 15. Jänner 2026 beantragt, Bescheid bis 15. April?“

§ 25 Abs 1 rechnet „drei Monate nach dessen Einlangen“. Wer den Antrag am 15. 1. mit der Post schickt, hat am 15. 1. beantragt, er
langt aber später ein; dann reicht ein Bescheid nach dem 15. 4. Das unbedingte „Ja“ (und `bescheid_bis_april` mit 16. 4. = nein)
setzt das Einlangen am 15. 1. voraus. Vorschlag: „… ist Ihr Antrag am 15. Jänner 2026 bei der Behörde eingelangt“.

### 4. Klasse 3: Anspruchsberechtigung nach §§ 5 ff nirgends als Annahme

`krankenschutz ⟨false, false⟩ = .kosten` und `soforthilfe .ja _ = .ja` gelten im Modell auch für Personen, die nach § 5 Abs 4
keinen Anspruch haben (etwa Asylwerber). § 18 Abs 4 spricht von der „hilfsbedürftigen Person“. Vorschlag: Zeile unter „Annahmen“
in `Zusatzleistungen.lean` und `Verfahren.lean`.

### 5. Klasse 3: `bestattungAnteilLand` zieht Vermögen und Verpflichtung Dritter additiv ab

Verpflichtete Dritte sind oft Erben, die aus eben diesem Vermögen zahlen. Bei Kosten 3 000, Vermögen 1 000 und einem Erben, der
„bis 1 000“ aus dem Nachlass haftet, ergäbe `vermoegen := 100000, dritte := 100000` nur 1 000 statt 2 000 Euro für das Land.
Vorschlag: im Docstring festhalten, dass `dritte` nur den Betrag **zusätzlich** zum Vermögen meint.

### 6. Klasse 3: Aussagen zum Geltungsbeginn stimmen nicht

`Verfahren.lean`: „Die übrigen Funktionen rechnen seit dem 1. Jänner 2020.“ `zustellbevollmaechtigt`, `einbringbar`,
`angabeNoetig`, `alleNeuBemessen`, `sachlich`, `oertlich`, `darfHandeln`, `kostenersatzZustaendig`, `beschwerdeverzichtWirksam`,
`aufschiebendeWirkung` haben keinen Stichtag und antworten auch für frühere Tage. `Kostentragung.abrechnen` ebenso („für frühere
Aufwände geben die Funktionen `none`“). Vorschlag: Sätze einschränken.

### 7. Klasse 3: Fassung des § 21 vor dem 18. November 2020 unvollständig beschrieben

Kopf von `Verfahren.lean`: Die frühere Fassung habe zusätzlich Abs 2 Z 2 lit c genannt. Sie lautete außerdem in Z 1 „soweit sie
eigenberechtigt ist“ (LNO40046411) statt „volljährig und entscheidungsfähig“. Das `none` ist richtig, die Beschreibung ergänzen.

### 8. Klasse 4

* `Verfahren.oertlich`: Ist nur eines von Hauptwohnsitz und Aufenthalt bekannt, gilt es. § 40 Abs 1 sagt „und“; die Ersatzregel
  steht nur in Abs 3. Als Lesart kennzeichnen.
* `Verfahren.Sache.leistung` („und sonstige Angelegenheiten“) weist alles der Bezirksverwaltungsbehörde zu; § 44 Abs 4 (Aufteilung
  durch die Landesregierung) und die Verordnung nach § 14 Abs 1 liegen bei der Landesregierung.
* `Verfahren.alleNeuBemessen`: `false` bei gleicher Zahl ist im Docstring erklärt; der Name wirkt trotzdem wie „nein“.
* `Kostentragung.jahresbeitrag`: „durch Beiträge, Ersatz und Zuschüsse gedeckt“ meint Kostenbeiträge Dritter, nicht die Beiträge
  nach Abs 1; sagen. Ist `deckung > kosten`, klemmt die `Nat`-Subtraktion auf 0. Die Rechnung selbst (50 % der ungedeckten Kosten
  abzüglich Abs 1) entspricht Abs 3 und 4.
* `Kostentragung.beitragHauptwohnsitzgemeinde`: Die Lesart zu § 44 Abs 1 Satz 2 ist genannt, die Gegenlesart und ein Satz zum
  Unterschied fehlen.
* Modultabellen: `gemeinden_zahlen_haelfte`, `stationaer_kein_beitrag`, `kostenersatz_hauptwohnsitz_geht_vor` entfalten nur die
  Definition und stehen als Schlüsselsätze.
* Frage zum Heizgerät: Die Antwort nennt nur die Sachleistung; das Modell lässt Geld beim Wohnbedarf `offen`.

## Zum Gate (nicht semantisch, vor dem Abschluss prüfen)

* Die drei neuen Module und die Fragen stehen weder in `AustrianLawLean.lean` noch (Module) in `site/module.md`, und
  `stand/NOe-SAG-20001239.json` führt sie nicht unter `dateien`.
* Ohne Zuordnungs-Tag sind § 18 Abs 1, § 19 Abs 3, § 20 Abs 3, § 41 Abs 3 und § 43 (im Kopf beansprucht, ohne `@key`). `tools/stellen.py`
  konnte das hier nicht bestätigen (Texte nicht im Zwischenspeicher).

## Prüfblatt

* Nachgelesen: § 22 (Stellungnahme und Information der Gemeinde), § 30 (Kontrolle), § 48 (Datenverarbeitung): „keine Wirkung“ ist
  vertretbar. § 30 Abs 4 lässt § 27 auch für Kontrollen gelten.
* § 24 ist im Prüfblatt mit § 23 zusammen als „Mitwirkung (Folge in § 26)“ geführt; § 24 regelt die Mitwirkung öffentlicher Stellen
  und Privater (Auskünfte), nicht die der Hilfe suchenden Person. Einordnung berichtigen.
* Rechtsprechungsabfrage wiederholt (Vwgh, §§ 21, 27, 44): je 0 Rechtssätze, wie angegeben.

## Nebenbeobachtung am Gesetzestext (kein Fund am Paket)

§ 29 Abs 2 spricht von Leistungen, „die gemäß § 41 Abs. 2 weitergewährt wurden“; § 41 Abs 2 schließt die aufschiebende Wirkung aus
und ordnet keine Weitergewährung an. Kandidat für eine Prüfung der Fassungsgeschichte (AGENTS 8a).

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | `Verfahren.folge` und `bescheidPflicht` führen Ursache und Wirkung getrennt; bei Wegfall bleibt es beim Bescheid. § 50 Abs 6 und 7 unter „Nicht modelliert“. |
| F2 | `Verfahren.darfHandeln` verlangt Gefahr im Verzug, eigenen örtlichen Bereich und unaufschiebbare Maßnahme nach dem 3. Abschnitt. |
| F3 | Frage auf den Tag des Einlangens umgestellt. |
| F4 | Anspruchsberechtigung als Voraussetzung in den Köpfen genannt. |
| F5 | Docstring von `bestattungAnteilLand`: `dritte` nur zusätzlich zum Vermögen. |
| F6 | Köpfe unterscheiden Funktionen mit und ohne Datum. |
| F7 | Kopf: Die ältere Fassung des § 21 Abs 2 wich nicht nur in lit. c ab. |
| F8 | Lesarten bei `oertlich` und § 44 Abs 1 (mit Gegenlesart) benannt, § 39 eingegrenzt, `jahresbeitrag` präzisiert, Antwort zum Heizgerät ergänzt. `alleNeuBemessen` bleibt: Der Docstring sagt, was `false` heißt. Modultabellen: als Schlüsselsätze stehen keine bloß entfaltenden Sätze mehr; diese sind als ausgewiesen gekennzeichnet. |
| Gate | `@nicht-modelliert` für § 18 Abs 1, § 19 Abs 3, § 20 Abs 3, § 41 Abs 3, § 43; Stand, Importe und Modultabelle mit der Integration. |
| Prüfblatt | § 24 berichtigt. |
