# Review: NÖ Landwirtschaftskammer-Wahlordnung 2018, Ermittlung (§§ 67, 74), zweite Durchsicht

## Prüfumfang

`AustrianLawLean/NOeLWO/Ermittlung.lean`, `AustrianLawLean/Fragen/Wahlkammern.lean` gegen den RIS-Gesamttext (31. 12. 2026).
Ohne Build und ohne neue RIS-Abfrage; Rechtsprechungssuche nicht wiederholt.

## Schritt 1 (eigene Ergebnisse vor dem Lesen des Modells)

* 100, 60, 30 bei drei Stellen: Wahlzahl 50, Mandate 2, 1, 0. Bruch: 100, 30 bei drei Stellen: Wahlzahl 100/3, Mandate 3, 0.
* 60, 30, 30 bei zwei Stellen: Wahlzahl 30, rechnerisch 2, 1, 1 (vier Mandate): gleichen Anspruch auf den zweiten Sitz haben alle drei Listen.
* Weniger Stimmen als Stellen: 2, 1 bei fünf Stellen: Wahlzahl 1/2, sechs Mandate, Los. Null Stimmen: keine Wahlzahl.
* 4 von 100 genügt, 4 von 101 nicht. Gekoppelte Listen kennt das Gesetz nach den gelesenen §§ 67 und 74 nicht.
* Vergleich: Reihung, Abrunden, Schwelle, Gleichstandserkennung und Widerspruch `gesamt` stimmen mit dem Modell überein.

## Befunde

### Klasse 1

keine.

### Klasse 2

1. `Wahlkammern.lean`, `noe_frage_los`; `Ermittlung.lean`, `## Befunde` (Gleichstand) und Docstring `noe_beispiel_gleichstand`: Behauptet wird,
   zwei Parteien (die beiden mit 30) hätten den gleichen Anspruch auf den zweiten Sitz. Auch die erste Liste hat ihn: 60 / 2 = 30, rechnerisch
   2, 1, 1. Die Antwort auf "Wer bekommt ihn?" schließt sie zu Unrecht aus. Abhilfe: Beispiel 70, 30, 30 bei drei Sitzen (Teilzahlen 70, 35, 30, 30;
   Wahlzahl 30; 2, 1, 1 = 4): Die erste Liste hat zwei Sitze sicher im Anspruch, nur die beiden mit 30 losen um den dritten. Sätze und Texte entsprechend ändern.
2. `Ermittlung.lean`, `## Nicht modelliert`: "das Los selbst (das Ergebnis des Losentscheids ist eine Eingabe, nicht berechnet)". Keine Funktion
   hat eine solche Eingabe; Annahme 4 sagt das Gegenteil. Abhilfe: "das Los selbst (kein Ergebnis bei Gleichstand, keine Eingabe dafür)".

### Klasse 3

keine weiteren.

### Klasse 4

3. `## Nicht modelliert`, § 84: Der Satz ist verstümmelt ("; das Abs 1 sagt, dass …") und lässt Samstage und Karfreitag weg (§ 84 Abs 1 Satz 2).
4. `Wahlkammern.lean`: Die Antworten in `noe_frage_drei_sitze` und `noe_frage_bezirk` beginnen mit "Ja" auf eine Wie-viele-Frage; "Ja:" streichen.
5. `## Rechtsprechung`: "Landwirtschaftskammer" wurde laut Prüfblatt nur bei Vfgh und Vwgh abgefragt, nicht bei Justiz und Lvwg; die zwei
   Lvwg-Treffer ergingen zur Vorgängerordnung (LWKGWO NÖ 1975). Beides so sagen.
6. `## Befunde`: "eine Partei darunter erhält kein Mandat" ist nur am Beispiel gezeigt, ein allgemeiner Satz fehlt.
7. `sperrklausel 0 0 = true` (ohne gültige Stimmen "Anspruch"); ohne Wirkung auf `landesMandate`, das dann `none` gibt.

## Prüfblatt

Nachgelesen: §§ 37 bis 65 (§§ 60, 65), 80 bis 83 (§§ 81 bis 83), 85 bis 89 (§§ 85, 89): keine Wirkung auf die Rechnung bestätigt.

## Erledigung

* Klasse 2 behoben: das Gleichstandsbeispiel ist jetzt 70, 30, 30 bei drei Sitzen; ‚Nicht modelliert‘ nennt keine Eingabe für das Los.
* Klasse 4: ‚Ja‘ vor den Wie-viele-Antworten gestrichen; die übrigen Punkte offen gelassen.
