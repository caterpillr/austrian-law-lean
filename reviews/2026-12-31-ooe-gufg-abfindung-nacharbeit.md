# Gegenprüfung: OÖ Abfindung von Versehrtenrenten, Nacharbeit (Verordnung 10000096, § 29 Oö. GUFG), 31. 12. 2026

Geprüft: `AustrianLawLean/OoGemUnfallVO/Abfindung.lean`, `AustrianLawLean/OoGemUnfallVO/Voraussetzungen.lean`,
`AustrianLawLean/Fragen/OoGemUnfallVO.lean`, das Prüfblatt. Nur Texte aus dem Zwischenspeicher, kein Build, kein neuer Abruf.

## Eigene Lesart vor dem Modell (nur Gesetzestext)

(a) Die Tabelle gehört zu § 29 in den Fassungen bis 30. 9. 2009 (Verordnung in Kraft ab 3. 2. 1972). Heute gilt bis 25 %
versicherungsmathematische Berechnung und sinngemäß BGBl. II Nr. 245/1999. Über 25 % nennt Abs 4 selbst keine Regel; ob Abs 3
Satz 2 und 3 („Das Abfindungskapital …“) auch dafür gelten, lässt sich in beide Richtungen lesen.
(b) Bis 25,00 % Zustimmung, ab 25,01 % Antrag und gewährleistet erscheinende wirtschaftliche Sicherung, ganz oder teilweise.
(c) Heute: mindestens 10 % durch mehr als drei Monate (oder Rentenanspruch/Schwerversehrtheit entsteht); bis 30. 9. 2009 mehr als
10 v.H. Verschlimmerung 2026: ja. Zuwachs von genau 10 im Jahr 2008: nein. Übergangsrecht nicht vorhanden.
(d) Bis 30. 9. 2009: Unfallheilbehandlung, Hilflosenzuschuss, Kinderzuschüsse, Hinterbliebene. Seither: Unfallheilbehandlung,
Körperersatzstücke und Hilfsmittel, Kinderzuschüsse, Hinterbliebene.
(e) 33 Jahre, 3 Jahre: 8,5, also 119 000 Euro. 23 Jahre, mehr als 10 Jahre: keine Zahl.

## Verglichen und ohne Befund

Alle Tabellenzahlen (10 Zeilen), Zeilen- und Spaltengrenzen, 14-facher Monatsbetrag, die Stichtage 2./3. 2. 1972 und
30. 9./1. 10. 2009, die Grenze 25,00/25,01 %, die Listen der unberührten Ansprüche, die alte und neue Schwelle. Die längeren
Gesetzeszitate stimmen wörtlich. Die Antworten der fünf Fragen sind im Ergebnis richtig.
Aus dem Prüfblatt neu gelesen: §§ 7 bis 11, §§ 12 bis 15, §§ 16 bis 21 (Einordnung „keine“).
Nicht nachgeprüft: die Abfragen der Rechtsprechung, BGBl. II Nr. 245/1999, die Landesgesetzblätter; die Gates.

## Befunde

### Klasse 1 (falsches Ergebnis)

Keine gefunden.

### Klasse 2 (falsche Aussage im Text)

1. `Abfindung.lean`, Kopf „Geltungsbeginn“ (Zeile 29): „Die Funktionen dieses Moduls rechnen daher nur für Stichtage vom
   3. Februar 1972 bis 30. September 2009.“ Das gilt nur für `abfindungCent`. `faktorZehntel` und `zeitklasse` prüfen keinen
   Zeitraum: `faktorZehntel ⟨1975,1,1⟩ ⟨2020,1,1⟩ ⟨2023,6,1⟩ = some 76`. Behebung: „`abfindungCent` rechnet nur …; `faktorZehntel`
   liest die Tabelle ohne Prüfung des Zeitraums.“
2. `Abfindung.lean`, „Nicht modelliert“ (Zeile 68): „BGBl. II Nr. 245/1999, der Maßstab seit 1. Oktober 2009“. Nach Abs 3 und nach
   `massstab` gilt er nur bis 25 %. Behebung: „der Maßstab seit 1. Oktober 2009 für Renten bis 25 %“.
3. `Voraussetzungen.Massstab.nichtBestimmt` (Zeile 126): „dem Wert … entsprechende Kapital“ steht nicht im Text; dort heißt es
   „dem Wert der Rente oder des Rententeils entsprechenden Kapital“. Behebung: „dem Wert … entsprechenden Kapital“.

### Klasse 3 (Überzogenes, nicht Mitbewiesenes, fehlende Fälle)

4. `Voraussetzungen.massstab` und Kopf (Modell, Befunde): Für über 25 % ist „nennt Abs 4 keinen“ fest verdrahtet, ohne Gegenlesart.
   Abs 3 Satz 2 spricht allgemein von „Das Abfindungskapital“, und die frühere Verordnungsermächtigung umfasste ausdrücklich
   „(Abs. 1 und 2)“; danach könnten versicherungsmathematische Grundsätze (und BGBl. II Nr. 245/1999) auch für Abs 4 gelten.
   Behebung: im Kopf und am Konstruktor als Lesart mit Gegenlesart nennen (oder den Konstruktor als offen benennen); in
   `Abfindung.lean` „nicht mehr der Maßstab des Gesetzes“ ebenso auf diese Lesart stützen.

### Klasse 4 (kleinere Unschärfen)

5. `Voraussetzungen.lean`, Zeilen 36/37: „… schon ab 1. Juli 1967; davor gibt das Modell `none`“ liest sich als „vor 1967“.
   Das Modell gibt vor dem 1. Juli 1969 `none`, auch für Beamte. Behebung: genau so schreiben.
6. Frage `frage_abfindung_2008`: Die 1.000 Euro müssen ohne Zuschüsse und Wohnungsbeihilfe sein (§ 1 Z 2), sonst stimmt die
   Antwort nicht. Behebung: „Ihre Versehrtenrente ohne Zuschüsse betrug 1.000 Euro im Monat“.
7. `abfindbar`, `massstab`: `anteilBp` von 1 bis 1999 liefert ein Ergebnis, obwohl § 27 Abs 1 eine Versehrtenrente erst ab 20 %
   kennt (die frühere Fassung des § 27 ist nicht geprüft). Der Doc-Kommentar nennt als „keine Versehrtenrente“ nur null und über
   100 %. Behebung: als Annahme nennen (Anteil ist der einer bestehenden Rente) oder abfangen.
8. `renteTrotzAbfindung ⟨2020,1,1⟩ ⟨2026,1,1⟩ 0 false true = some .ja`: ohne Zuwachs keine Verschlimmerung. Außerdem ist nicht
   als Lesart genannt, dass „mehr als drei Monate“ nur für die 10 % gilt, nicht für Rentenanspruch und Schwerversehrtheit.
   Behebung: `zuwachsBp = 0` abfangen, Lesart in den Doc-Kommentar.
9. `faktorZehntel`: Geburt nach dem Unfall (Geburt 2010, Unfall 2000, Stichtag 2023) liefert eine Zahl. Behebung: `none`.
10. `massstab` nennt für 1. 7. 1969 bis 2. 2. 1972 `.landesverordnung` („Modul `OoGemUnfallVO.Abfindung`“), das Modul rechnet dort
    nichts. Behebung: am Konstruktor sagen, dass für diese Zeit keine Verordnung modelliert bzw. bekannt ist.
11. Zitatform: „mehr als 6 Jahre“, „bis zwei Jahre“, „mehr als 2 bis 4“, „mehr als 2 Jahre“ (`Abfindung.lean`), „steht zu“ und der
    Suchbegriff „Oö. Gemeinde-Unfallfürsorgegesetz § 29“ (`Voraussetzungen.lean`) sind eigene Wörter oder Umschreibungen und
    gehören in ‚…‘.
12. `Abfindung.lean`: `spalte_alter_nicht_steigend`, `faktor_vor_unfall` beginnen mit `/-`, der Text zu `zeile_zeit_nicht_fallend`
    steht im Abschnittskommentar; die Sätze haben keinen Doc-Kommentar (schon im ersten Review genannt, ohne Erledigung).
    `abfindungCent_seit_2009` und `massstab_wechsel` entfalten nur Definitionen, sind nicht so gekennzeichnet und stehen als
    Schlüsselsätze in der Modultabelle. Behebung: `/--`, „entfaltet die Definition“ dazuschreiben.
13. Die Lesart „unberührte Ansprüche nach dem Tag der Abfindung“ ist genannt, aber kein Satz zeigt den Unterschied zur
    Gegenlesart (bei `renteTrotzAbfindung` führt derselbe Zweifel zu `.offen`). Behebung: ein Beispiel mit Hinweis auf die
    Gegenlesart im Doc-Kommentar.
14. Prüfblatt, Zeile §§ 12 bis 15 „keine“: § 14 Abs 2 (einmalige Geldleistungen binnen vier Wochen nach Feststellung) kann die
    Auszahlung des Abfindungskapitals betreffen. Behebung: unter „Nicht modelliert“ nennen.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1 | Kopf von `OoGemUnfallVO/Abfindung.lean`: nur `abfindungCent` ist auf die Stichtage beschränkt |
| 2 | „für Renten bis 25 %“ ergänzt |
| 3 | Docstring von `Massstab.nichtBestimmt` zitiert wörtlich |
| 4 | Lesart und Gegenlesart zu Abs 4 im Kopf und am Konstruktor |
| 5 | `none` vor dem 1. Juli 1969 auch für Beamte, so gesagt |
| 6 | `frage_abfindung_2008` nennt Zuschüsse und Wohnungsbeihilfe |
| 7 | Annahme zu Anteilen unter 20 % (§ 27 Abs 1) im Kopf |
| 8 | `renteTrotzAbfindung` gibt `none` bei Zuwachs 0 mit Statuswechsel; Lesart zur Dauer im Kopf; Beispiel |
| 9 | `faktorZehntel` gibt `none`, wenn der Unfall vor der Geburt liegt |
| 10 | am Konstruktor `landesverordnung` erklärt |
| 11 | Anführungen in ‚…‘ |
| 12 | Doc-Kommentare ergänzt, Entfaltungssätze als ausgewiesen gekennzeichnet |
| 13 | Beispiel mit Gegenlesart |
| 14 | § 14 Abs 2 unter „Nicht modelliert“ |
