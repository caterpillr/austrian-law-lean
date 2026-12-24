# Fristende an freien Tagen: WEG §§ 24, 29, 30 und BUAG §§ 13c, 13g, zweite Prüfung vor dem PR (24. Dezember 2026)

## Umfang

Semantische Prüfung (unabhängig) des ganzen Beitrags. Zuerst die Gesetzestexte (WEG §§ 24, 29, 30, BUAG §§ 13c, 13g) und eigene
Rechnung der Grenztage, dann der Diff: `WEG/Minderheit`, `WEG/Frist` (Kopf), `Pruefungen/Umlaufbeschluss`,
`Fragen/Wohnungseigentum`, `BUAG/Abfertigung`, `CORRECTIONS.md`, `site/`. Gegengelesen: `Grundlagen/Fristende`, die gespeicherten
RIS-Seiten (RS0135296, 5 Ob 183/24h, 1 Ob 55/13i, Trefferlisten, Fassungen), die Aufrufer der geänderten Funktionen; erst danach
`reviews/2026-12-24-fristende-weg-buag.md`.

## Ergebnis der Grenztage

Anschlag 31. 1. 2027: Ende Sonntag 28. 2., also Montag 1. 3. Anschlag 26. 2.: Karfreitag 26. 3., 30. 3. offen. Anschlag 15. 3.:
Donnerstag 15. 4. BUAG 13. 3. 2024: 15. 3. 2027 bzw. 13. 3. 2028. BUAG 26. 3. 2024: Karfreitag 2027 (offen bis 30. 3.) bzw.
27. 3. 2028. Zusätzlich Anschlag 28. 2. 2027 (Ostersonntag, Ende 30. 3.) und 24. 11. 2026 (24. 12. verschiebt nicht). Modell und
eigene Rechnung stimmen überein.

## Funde

Keine Funde der Klassen 1 bis 3.

### 1. Klasse 4: Für § 29 ist die Rechtsnatur der Frist besser belegt, als der Docstring sagt

`WEG/Minderheit.antragsfristEnde`: „für §§ 29 und 30 ist das nicht belegt“. 5 Ob 183/24h, auf das sich derselbe Satz stützt, gibt
den Ausschussbericht 1050 BlgNR 21. GP wieder: ‚Bei der ein-, drei- oder sechsmonatigen Anfechtungsfrist handelt es sich um eine
materiell-rechtliche Frist‘ (Auslassungszeichen im Zitat des OGH), für die Berechnung seien § 902 Abs 2 ABGB und Art 3 und 4
EuFrÜb zu beachten. Drei und sechs Monate sind die Fristen des § 29 Abs 1. Für § 30 Abs 2 bleibt die Aussage richtig. Kein
Ergebnis ändert sich. Abhilfe: den Satz auf § 30 einschränken und für § 29 die Materialien nennen (wiedergegeben in
5 Ob 183/24h; der Ausschussbericht selbst wurde nicht gelesen).

### 2. Klasse 4: Die tragenden Entscheidungen fehlen im Modulkopf

`WEG/Minderheit`, Abschnitt `## Rechtsprechung`: Die neue Verschiebung stützt sich auf 1 Ob 55/13i und 5 Ob 183/24h. Beide stehen
nur im Docstring von `antragsfristEnde`; der Kopf (und damit die Rechtsprechungstabelle der Webseite) nennt sie nicht, auch
RS0135296 nicht. Abhilfe: je ein Listenpunkt, 1 Ob 55/13i als Anwendung gekennzeichnet.

## Ohne Fund

* Docstrings der neuen und geänderten Sätze sagen nicht mehr als die Sätze. `antrag_bis_rechnerisch_rechtzeitig`,
  `verstaendigt_hat_nie_mehr_zeit`, `bestreitung_bis_rechnerisch`, `bis_rechnerisch_nicht_verfallen` und
  `neue_beschaeftigung_verhindert_verfall` haben je ein Anwendungsbeispiel, die Voraussetzungen sind damit erfüllbar.
* Zitat »…« zu RS0135296 wörtlich. 1 Ob 55/13i sagt, was zugeschrieben wird. Rn 19 (Ausschlussfrist, RS0106946) und Rn 37 in
  5 Ob 183/24h stimmen.
* Aufrufer: `Faelle/Wallbox` (`aufhebungsantragInFrist`, 1. Juli 2027 ist ein Donnerstag) widerspricht der neuen Funktion nicht.
  `WEG/Aenderung` (§ 16 Abs 5) rechnet weiter ohne freie Tage, nennt das unter ‚Nicht modelliert‘ und wird vom Beitrag nicht
  geändert; offener Punkt für die Folgearbeit zu Issue #932.
* Umlaufbeschluss: Berichte für Karfreitag mit weiterem Mangel, offenes Ende ohne Mangel und fehlende Gelegenheit zur Äußerung
  ausgegeben und gelesen; `verify/check_snapshots.sh umlaufbeschluss` stimmt.
* Die sechs Funde des ersten Reviews sind behoben (nicht vorhandenes Datum `nein`; Antworttext; `verstaendigt_hat_nie_mehr_zeit`
  als Folgerung bewiesen; eigene Zeile im Bericht; Karfreitag auf der Seite; ‚der Antrag‘ und Rn 37).
* Prüfblatt, drei Zeilen nachgeprüft: § 24 Abs 6 in den Fassungen 2002, 2018 und 2022 gleichlautend (die Fassungen dazwischen
  nicht gelesen); § 13c Abs 8 in den Fassungen 2021 und 2026 gleichlautend; Trefferzahlen 64, 23, 24, 1 und 2 stimmen. Bei
  § 30 Abs 2 ist mit ‚2002 gleich‘ nur die Dreimonatsfrist gemeint: Der übrige Wortlaut von 2002 weicht ab (Mehrheit der
  Miteigentumsanteile statt Mehrheit der Stimmen).

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | Docstring von `WEG/Minderheit.antragsfristEnde`: Ausschussbericht 1050 BlgNR 21. GP (nur in der Wiedergabe in 5 Ob 183/24h gelesen) für § 29 genannt, „nicht belegt“ auf § 30 Abs 2 beschränkt. |
| 2 | `WEG/Minderheit`, `## Rechtsprechung`: 1 Ob 55/13i (als Anwendung) und 5 Ob 183/24h (RS0135296) als Listenpunkte ergänzt. |

## Nachtrag bei der Schlussprüfung

Klasse 3: `BUAG/Abfertigung.abfertigungVerfallen` sagt nach drei Jahren `ja`, ohne nach einer Klage zu fragen. RS0052529 (OGH 9 ObA 103/94)
sagt, dass § 13g auf die gerichtliche Geltendmachung abstellt; der Modulkopf zählte den Rechtssatz nur und meldete an anderer Stelle, zu
§§ 13c und 13g gebe es keine. Die Lücke bestand schon vor dem Beitrag. Erledigt: RS0052529 und RS0106134 stehen im Abschnitt
`## Rechtsprechung`, die Annahme (keine Klage innerhalb der Frist) steht im Docstring der Funktion und unter `## Nicht modelliert`.

Klasse 3: `WEG/Minderheit.antragInFrist` gab für einen Anschlag vor dem Jahr 2000 immer `ja`, weil die Tageszählung erst dort beginnt (der
frühere Vergleich ohne Kalender rechnete auch davor). Erledigt: `offen` für ein Ereignis vor 2000, mit Beispiel an der Grenze; in
`BUAG/Abfertigung` steht die Grenze bei den Annahmen.
