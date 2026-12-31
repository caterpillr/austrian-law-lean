# Review AZHG (Auslandszulage, Bereitstellungsprämie)

A = `AustrianLawLean/AZHG/Auslandszulage.lean`, F = `AustrianLawLean/Fragen/ZulagenBundRest.lean`. Werteinheit (WE) = 4,4 % des
Referenzbetrags. Vorgehen: zuerst Wortlaut, Fragen und Signaturen, eigene Ergebnisse, dann Modell. Die Zahlen unter Fund 1
sind mit `#eval` in einer Testdatei nachgerechnet; Gate und Bau des ganzen Projekts wurden nicht ausgeführt.

## Klasse 1 (falsches Ergebnis)

### 1.1 Referenzbetrag ab 1. Juli 2026 für Monate davor
F `frage_praemie_ruht`; A Beispiele zu `ergebnis` (Stichtag 16. 1. 2026) und `praemienBetrag` (März 2026),
`auslandszulage_geltungsbeginn_grenze` (Juni/Juli 2018).

§ 2 Abs 3 mit § 31 AZHG: Verweis auf den Referenzbetrag des GehG in der jeweils geltenden Fassung. 3 522,35 Euro gelten erst ab
1. 7. 2026 (so auch der Kopf von A); bis 30. 6. 2026 sind es 3 409,83 Euro (`GehG.Gehaltsschema.referenzbetrag_2026`,
`HGG.Bezuege`, Verordnung BGBl. II Nr. 84/2025).

| Fall | Text und Modell | richtig |
| --- | --- | --- |
| Prämie, voller Monat Jänner 2026 (Frage 3) | 619,93 Euro | 600,13 Euro (60013 Cent) |
| Prämie, 7/31, März 2026 (Beispiel) | 13999 Cent | 13551 Cent |
| Z 1, Gruppe 1, Zone 2, 16/31, Jänner 2026 (Beispiel) | 127986 Cent | 123898 Cent |
| Zone 1, Gruppe 1, Juli 2018 (Satz) | „ausgezahlt 294 468“ | mit dem Referenzbetrag von 2018, nicht mit dem von 2026 |

Behebung: Beispiele und Frage 3 auf Monate ab Juli 2026 legen oder `referenz := 340983` verwenden; im Satz zum Geltungsbeginn
den Betrag als Rechenbeispiel mit fremdem Referenzbetrag kennzeichnen (oder nur „nicht `nichtModelliert`“ zeigen); am Feld
`referenz` sagen, dass es der im Monat geltende Betrag ist.

## Klasse 2 (zu sicher, Bedingung fehlt)

### 2.1 Rechtsprechung falsch als leer angegeben
A, Abschnitt `## Rechtsprechung` („Zu § 2, § 3, § 7, § 9 und § 10 steht darin kein Rechtssatz“). Abfrage je Paragraph (VwGH,
Rechtssätze) ergibt:
* § 9: 2012/12/0024 (4. 9. 2012), X03 und X04: Die Aufzählung des § 9 Abs 1 ist taxativ, keine Analogie.
* § 3: Ra 2017/12/0031 L02 (30. 5. 2017): maßgeblich ist die tatsächliche Verwendung im Ausland, kein fiktiver Arbeitsplatz;
  dazu 2013/12/0068 X01.
* § 4 Z 4: Ra 2015/12/0007 L02: Erschwernisse müssen über das bei Auslandseinsätzen ohnehin Übliche hinausgehen; L03: Zuschlag
  in voller Höhe, solange sie vorliegen, bis zur Höchstdauer.
* § 1 / § 13 Z 1: Ra 2017/12/0031 L01; § 1: insgesamt 14 Treffer (auch § 1 Abs 2, 4, 5, 6); § 28/§ 29: 2010/11/0019 X01.
* § 2, § 7, § 10: 0 Treffer.

Behebung: Abschnitt neu schreiben, L02/L03 und 2012/12/0024 aufnehmen (L02 am Feld `ersteinsatz`, taxativ bei `Funktion`);
Prüfblatt Abschnitt 3 und „offene Punkte“ der PR-Beschreibung nachziehen.

### 2.2 Teilmonat nur für den Gesamtbetrag
A `Lage.tageAnspruch`, `anteil`, `ergebnis`. § 13 Z 2 kürzt den Bestandteil, dessen Sachverhalt sich ändert (Ende der
Anlaufphase, Wechsel der Funktion oder Zone); Sockel und übrige Zuschläge bleiben voll. Das Modell hat einen Anteil für alles;
weder Kopf noch Feld sagen das. Beispiel: Ersteinsatzzuschlag endet am 10. eines Monats. Behebung: unter `## Nicht modelliert`
und am Feld nennen („ein Anteil für alle Bestandteile; § 13 Z 2 je Zuschlag nicht abbildbar“).

### 2.3 Bedingungen an den Eingaben fehlen
* `Zuschlaege.ersteinsatz`: Höchstdauer des § 8 Abs 2 (6 / 3 Monate Einheiten, 3 / 1 Monat Einzelpersonen) nirgends genannt;
  `some .friedenssicherung` im 20. Einsatzmonat zahlt 3 WE. Zahlen ins Docstring.
* `Gefahr`: § 10 „überwiegend und unmittelbar“; Z 5 zusätzlich außergewöhnliche Gefährdung und nicht schon durch § 1 Abs 4
  abgegolten.
* `Funktion`: § 9 Abs 1 verlangt „dauernde Tätigkeit“; Stellvertretung (Abs 7) rechnet das Modell mit `some` um 2 WE zu hoch.
* `Lage.untaggeld`: nur Taggeld nach § 1 Abs 6 Z 2, also höchstens eine WE.
* `Praemie`: keine Eingabe zu „in der Auslandseinsatzbereitschaft“ (§ 25, § 28 Abs 1); `ruht`-Felder meinen den ganzen Monat,
  § 28 Abs 2 sagt „für die Dauer“. Sagen, dass Teilzeiten über `tageAnspruch` (Felder `false`) eingegeben werden.

### 2.4 Frage 1 ohne ihre Annahmen
F `frage_einsatz_zone2`: Ein Einsatz hat regelmäßig einen Einsatzzuschlag (§ 7). Frage und Antwort sagen nicht, dass kein
Einsatz-, Klima-, Ersteinsatz-, Funktions-, Gefahrenzuschlag und kein UN-Taggeld angenommen ist; 2 479,73 Euro steht als „die“
Zulage. Behebung: Annahme in die Frage.

## Klasse 3 (Prüflücken)

### 3.1 Kein Satz und kein Beispiel für zentrale Regeln
Ohne Beispiel: die Beschränkung von Klima, Einsatz, Ersteinsatz und Gefahr auf Z 1 (`zuschlagWE`), die Kürzung nach § 12 Abs 5
(`untaggeld = true` kommt nirgends vor), Z 3 und Z 4 in `ergebnis`, Gruppen 2 bis 4, Zone 3, die Werte von `ersteinsatzWE` und
`gefahrWE`, `nichtGebuehrt` und `ungueltig` bei `ergebnis`, Ruhen wegen Krankheit und Entfall. Jede dieser Stellen lässt sich
ändern, ohne dass etwas bricht. Vorschlag: je ein Beispiel; vor allem Z 4 mit allen Zuschlägen und Z 1 gegen Z 2 mit
`untaggeld`.

### 3.2 Sätze entfalten nur Definitionen
`praemie_ruht_kein_betrag`, `inlandsVorbereitung_ohne_zuschlag`, `funktion_halb_bei_z3`, `steigerung_nicht_bei_z1` folgen
unmittelbar aus den Definitionen und sind nicht so ausgewiesen; zwei stehen als Schlüsselsätze in der Modultabelle. Ein
Rechtsprechungssatz mit ECLI fehlt (das Prüfblatt nennt Ra 2015/12/0007 so, im Modul steht er nur im Kopf).

## Klasse 4 (Prosa)

* A Kopf „Fassung“: Der Satz zur „Fassung des § 2 Abs 3 vom 30. 6. 2015 (`NOR40172080`)“ vergleicht die geltende Fassung mit
  sich selbst. Streichen (ebenso in Prüfblatt und PR-Beschreibung).
* A „Rechtsprechung“: „das Modell nimmt den Stichtag der Anlaufphase als Eingabe“: Es gibt nur `Option Einsatzzweck`.
* A „Geltungsbeginn“: „Der Wortlaut knüpft die Fassung nicht an den Beginn der Entsendung“: § 34 Abs 1 tut das für
  Entsendungen vor dem 1. 1. 2012. Einschränken.
* A `Zulagengruppe`: sagen, dass die Gruppe schon nach § 3 Abs 1 Satz 2 bestimmt ist.
* A Befund 3 und `steigerung`: „Z 1“ meint § 7 Abs 1 Z 1, nicht § 1 Abs 1 Z 1; so schreiben.
* F Kopf „Entsendungen ab 1. Juli 2018“: Das Modell stellt auf den Monat ab, nicht auf die Entsendung.
* F Frage 1 beginnt auf „Wie hoch“ mit „Ja“.
* F `frage_praemie_ruht`: Der Konjunkt für März 2017 (`nichtModelliert`) passt zu keinem Satz der Antwort.

## Geprüft ohne Fund

§ 2 Abs 2 (Prozentsätze, Zuschläge), § 3 Abs 3, § 5, § 6, § 7 (Werte, +1 nur Z 2 bis 6), § 8 Abs 1, § 9 Abs 1 und 8, § 10
(Werte), § 12 Abs 5 (ein Achtel WE), § 27 Abs 1; Geltungsbeginn 1. 7. 2018 nach § 32 Abs 19 Z 2. Die Rechnungen für Monate ab
Juli 2026 stimmen. Prüfblatt, Stichprobe „keine Wirkung“: § 14 und § 26 bestätigt; § 31 ist nicht ohne Wirkung (er bestimmt,
welcher Referenzbetrag im Monat gilt, Fund 1.1). Wiederholte Abfrage (§ 9): 3 Treffer statt 0 (Fund 2.1).

## Erledigung

| Fund | Klasse | Erledigung |
| --- | --- | --- |
| 1.1 Referenzbetrag ab Juli 2026 für Monate davor | 1 | Gegen § 2 Abs 3, § 31 und `GehG.Gehaltsschema.referenzbetrag_2026` geprüft, trifft zu. Beispiele und Frage 3 auf Monate ab Juli 2026 gelegt; Satz zum Geltungsbeginn zeigt für Juli 2018 nur noch „nicht `nichtModelliert`“; Kopf und Felder `referenz` sagen „im Monat geltender Betrag“ |
| 2.1 Rechtsprechung falsch als leer | 2 | Je Paragraph im RIS abgefragt, Abschnitt neu; L02, L03, 2012/12/0024, Ra 2017/12/0031, 2013/12/0068 aufgenommen; `stand/` um §§ 3, 4, 9, 13 ergänzt; Prüfblatt und PR-Beschreibung nachgezogen |
| 2.2 Teilmonat nur für den Gesamtbetrag | 2 | Unter „Nicht modelliert“ und am Feld `tageAnspruch` genannt; Modell unverändert |
| 2.3 Bedingungen an den Eingaben | 2 | Docstrings: Höchstdauer (`ersteinsatz`), `Gefahr`, `Funktion` (dauernde Tätigkeit, Stellvertretung nicht eingebbar), `untaggeld`, `Praemie` (Bereitschaft, Teilzeiten) |
| 2.4 Frage 1 ohne Annahmen | 2 | Annahmen stehen in der Frage |
| 3.1 Prüflücken | 3 | Beispiele zu Z 1 mit allen Zuschlägen, Z 3, Z 4, `untaggeld` bei Z 1 und Z 2, Werten von `ersteinsatzWE` und `gefahrWE`, `nichtGebuehrt`, `ungueltig`, Ruhen wegen Krankheit und Entfall |
| 3.2 Sätze entfalten nur Definitionen; kein Rechtsprechungssatz | 3 | Vier Sätze als „ausgewiesen“ gekennzeichnet, Modultabelle nennt andere; neuer Satz `ersteinsatz_volle_hoehe` mit ECLI |
| 4 „Fassung des § 2 Abs 3 vom 30. 6. 2015“ | 4 | gestrichen |
| 4 „Stichtag der Anlaufphase als Eingabe“ | 4 | berichtigt: Teil der Eingabe `ersteinsatz` |
| 4 § 34 Abs 1 knüpft an die Entsendung | 4 | eingeschränkt; laufende Entsendungen vor 2012 als nicht modelliert genannt |
| 4 `Zulagengruppe` und § 3 Abs 1 Satz 2 | 4 | im Docstring genannt |
| 4 „Z 1“ verwechselbar | 4 | „§ 7 Abs 1 Z 1“ in Befund und Docstrings |
| 4 Fragen: „Entsendungen ab“, „Ja“ auf „Wie hoch“, Konjunkt 2017 | 4 | Kopf auf Monate umgestellt, Fragen 1 und 3 als Ja/Nein-Fragen, Konjunkt 2017 gestrichen |
