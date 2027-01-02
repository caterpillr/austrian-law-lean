# Zweites Review: Bedienstetenschutz Oberösterreich und Salzburg (2. Jänner 2027)

Keine Rechtsauskunft. Siehe README.

Gegenstand: `AustrianLawLean/OoeBSG/Praeventionszeit.lean`, `AustrianLawLean/OoeBSG/Aufbewahrung.lean`,
`AustrianLawLean/SbgBSV/Bildschirm.lean`, `AustrianLawLean/Fragen/Bedienstetenschutz.lean`.

Gelesen: Oö. BSG 2017 (20000898) §§ 1, 14, 30 bis 32, 35, 36, 39 bis 41, 56, 58 bis 60; Oö. Bediensteten-Schutzverordnung 2017
(20000905) §§ 1 und 4; Sbg. BSBV 2021 (20001319) §§ 1, 12, 22, 23; Sbg. BSG (20000082) §§ 1, 2, 40, 41, 44. Eine
Judikaturabfrage wiederholt (VwGH, Rechtssätze, ‚Bildschirmarbeit‘): 0 Treffer. Gesamtfassungen aus dem Zwischenspeicher. Der
Wortlaut der Oö. ChG-Novelle 2026 (LGBl. Nr. 105/2026) ist nicht gelesen. Kein Build.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine. Nachgerechnet: 1 080 und 1 079 von 1 440; 72/73 und 96/97 von 480; 180/181 Minuten; 29. 2. 2024 plus drei Jahre.

## Klasse 2 (Widerspruch zum Rechtstext)

### 2.1 Pausen ohne die Schwelle der Z 1
`SbgBSV/Bildschirm.lean`: `pausenMinuten`, `pausenMinutenAm`; `Fragen/Bedienstetenschutz.lean`: `frage_bildschirm_pause`.

Rechtssatz des Textes (§ 12 Z 1): „regelmäßig mehr als drei Stunden ihrer Tagesarbeitszeit mit Bildschirmarbeit beschäftigt
sind“. Nur dann gilt nach der im Modul gewählten Lesart die Ersatzregel der Z 2. Die Pausenfunktion kennt aber weder die
Tagesminuten noch die Regelmäßigkeit. Gegenbeispiele: Das Beispiel `pausenMinuten 2 false false = 20` betrifft höchstens 179
Minuten, also nie mehr als drei Stunden. Bei genau 180 Minuten gibt `nichtUnwesentlich 180 .ja` `.nein`, `pausenMinuten 3 true
false` aber 20. Die Antwort der Frage („Bei drei vollen Stunden ohne Wechsel … zwanzig Minuten“) nennt die Schwelle nicht. Das
erste Review hat den Punkt gemeldet; behoben ist er nur in Kopf und Befund, nicht in Funktion, Beispielen und Frage.

Vorschlag: `pausenMinuten` nimmt `tagesMinuten` und `regelmaessig`, rechnet die vollen Stunden als `tagesMinuten / 60` und gibt
`none`, wenn `nichtUnwesentlich` nicht `.ja` ist (nicht `0`, denn § 41 BSG kann weiter gelten). Beispiel und Frage mit mehr als
drei Stunden (etwa 240 Minuten, letzte Stunde am Tagesende: 30 Minuten).

### 2.2 Untersuchung nur nach Zeitablauf
`SbgBSV/Bildschirm.lean`: `untersuchungFaelligAm`.

§ 41 Abs 3 Z 2 Sbg. BSG, auf den § 12 verweist, gibt die Untersuchung „vor Aufnahme der Tätigkeit sowie anschließend in
regelmäßigen Abständen und weiters bei Auftreten von Sehbeschwerden, die auf die Bildschirmarbeit zurückgeführt werden können“.
Die Verordnung legt nur den Abstand fest. Die Funktion gibt `false` für jemanden mit solchen Sehbeschwerden ein Jahr nach der
letzten Untersuchung.

Vorschlag: Eingabe `sehbeschwerden` (dann `true`) oder Umbenennen in `abstandAbgelaufen` mit dem Satz im Doc-Kommentar, dass
`false` die beiden anderen Anlässe nicht ausschließt. § 41 Abs 3 BSG ist lokal vorhanden; der Kopf nennt das Gesetz ‚nicht
gelesen‘. Er sollte auch nennen, dass das Gesetz selbst von einem „wesentlichen Teil“ der Arbeit spricht.

### 2.3 Mindestzeit mit beliebigen Minuten
`OoeBSG/Praeventionszeit.lean`: `sfkMindestFestgestellt` gegen `sfkAnrechenbar` und `weiterbildungHoechstFestgestellt`.

Nach § 40 Abs 5 darf in die Präventionszeit „nur die für folgende Tätigkeiten aufgewendete Zeit eingerechnet werden“, die
Weiterbildung höchstens mit 15 %. Der Doc-Kommentar nennt `ist` „die tatsächlich beschäftigten Minuten“. Wer 1 080 Minuten
einsetzt, davon 1 000 Weiterbildung, erhält `true`, anrechenbar sind höchstens 296.

Vorschlag: `ist` als ‚anrechenbare Minuten (Abs 5)‘ beschreiben, ebenso im Kopf; eine Zusammenrechnung ist nicht nötig.

## Klasse 3 (mehr behauptet als gezeigt, fehlende Ausnahmen)

* `SbgBSV/Bildschirm.lean`, Befund ‚Die Schwelle von drei Stunden steuert den ganzen Abschnitt‘: Nur `nichtUnwesentlich` liest
  die Schwelle; `pausenMinuten` und `untersuchungFaelligAm` nicht. Folgt aus 2.1.
* Ausnahmen vom Anwendungsbereich fehlen in allen drei Köpfen und in den Fragen. § 1 Abs 1 Oö. BSG nimmt Lehrerinnen und Lehrer
  der genannten Schulen und Bedienstete in Betrieben aus, § 1 Abs 2 Sbg. BSG Bedienstete in Betrieben und Landeslehrer. Für die
  30 Bediensteten der Gemeinde (`frage_gemeinde_mindestens_18_stunden`) macht das einen Unterschied, wenn sie in einem Betrieb
  arbeiten. Vorschlag: je ein Punkt unter ‚Annahmen‘ und ein Halbsatz in den Antworten.

## Klasse 4 (kleinere Unschärfen)

* `frage_gemeinde_mindestens_18_stunden`: Die Präventionszeit und das Gefährdungspotential gelten je Dienststelle (§ 40 Abs 3
  und 4); die Antwort setzt eine einzige Dienststelle voraus, ohne es zu sagen.
* `SbgBSV/Bildschirm.lean`: Der Doc-Kommentar der Beispiele (‚mit drei Stunden: dreißig‘) folgt 2.1.

## Geprüft ohne Befund

Stundensätze nach § 40 Abs 4 und 8; 75 %, 15 % und 20 %; `geltung` und `frage_land_nein`; `unfallAufzeichnungspflichtFestgestellt`
(Todesfall als ausgewiesene Lesart), offener Fristbeginn nach § 14; 40 Jahre nach § 32 Abs 4 (Schlussteil); Wechsel vor Pause und
letzte Dienststunde nach § 12 Z 2; Inkrafttreten (§ 59 Abs 1 Oö. BSG, § 22 Abs 1 BSBV). In der Kundmachungsliste seit 2. November 2026 (Stand
1. Jänner 2027) keine Kundmachung zur Salzburger Verordnung gefunden. Die Oö. Verordnung regelt Bildschirmarbeit eigens (§ 4) und berührt § 40 nicht.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1: Pause ohne Schwelle | `pausenMinuten` nimmt Tagesminuten und Regelmäßigkeit und antwortet nur, wenn die Schwelle bejaht ist; Frage und Beispiele angepasst. |
| 2: Sehbeschwerden | Eingabe `sehbeschwerden` in `untersuchungFaelligAm`; § 41 Abs 3 Sbg BSG im Kopf. |
| 3: anrechenbare Zeit | Docstring und Kopf nennen `ist` als nach Abs 5 anrechenbare Minuten. |
| 4: Befund zur Schwelle | Auf die Pause eingeschränkt. |
| 5: Geltungsbereich | Annahme in allen drei Köpfen, Halbsatz in den Antworten zu Bildschirmarbeit und Land. |
| 6: je Dienststelle | In der Antwort ergänzt. |
| 7: Kommentar | Mit Fund 1 erledigt. |
