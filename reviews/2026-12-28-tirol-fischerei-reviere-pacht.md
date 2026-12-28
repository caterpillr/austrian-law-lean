# Review: Tiroler Fischereigesetz 2020, Reviere bis Verband

Geprüft (28. Dezember 2026) von zwei unabhängigen Agenten gegen den RIS-Text: `TirFischG/{Revier,Pacht,Aufsicht,Karte}` und
`TirFischG/{Schutz,Lizenz,Anlagen,Verband}` mit `Fragen/FischereiTirol`. Keine Rechtsauskunft.

## Funde und Erledigung

| Fund | Erledigung |
|---|---|
| `fiktion`: eine spätere Versagung machte den nächsten Werktag schon zu `ja` | behoben, Beispiel ergänzt |
| § 6 Abs 2 (Einbeziehung nicht beantragter Eigenreviere) fehlte | `einbeziehungPflicht`, `einbeziehung_ohne_antrag` |
| `gemeinschaftsrevier_auch_ohne_antrag` bewies nichts über den Antrag | gestrichen |
| § 15 Abs 2: frühe Einzahlung galt nicht | behoben, Beispiel ergänzt |
| § 65 Abs 12 übersehen und falsch beschrieben | Feld `altNachweis`, Kopf berichtigt |
| § 14 Abs 2 (Mitpächter) fehlte, Befund zu weit | `aufloesungGegenMitpaechter`, Befund auf Abs 1 und 2 geteilt |
| § 43: dringender Verdacht ohne Beschlagnahme | dringender Verdacht zählt als Verdacht |
| spätere Rechtskraft zählte rückwirkend (`inDreiJahren`) | behoben |
| falsche Verweise (§ 40 Abs 4, § 65 Abs 7) | berichtigt |
| nicht ausgewiesene Auslassungen (§§ 9 Abs 1, 13 Abs 2, 39, 41) | unter „Nicht modelliert“ |
| § 21 galt auch in Zuchten und Angelteichen (§§ 34 Abs 11, 35 Abs 5) | Feld `zuchtOderAngelteich` |
| § 33 Abs 8 hob auch die Verordnung nach Abs 9 auf | Verordnung wird zuerst geprüft |
| § 22 Abs 3: zu lange Befristung machte die Bewilligung unwirksam | getrennt in `nahrungsBefristungZulaessig` |
| Befund zu den Lizenzeinheiten zu eng | berichtigt |
| § 35 Abs 3: Kartenpflicht des Betreibers still entschieden | `aufsichtAnwesend` gibt `offen` |
| § 33 Abs 7: Bedingungen fehlten | im Feld `ausschussAbfischung` benannt |
| § 34 Abs 6: beendete Unterbrechung nicht darstellbar | Struktur `Unterbrechung` |
| Docstrings zu Schriftform, § 55 Abs 1, § 56 Abs 2, § 20 Abs 2 | ergänzt |

Beim Nachprüfen selbst gefunden: Die zitierte Entscheidung LVwG-2024/44/2680-23 behob den Bescheid wegen Zurückziehung des
Antrags, nicht wegen des Anspruchsberechtigten; der Kopf von `Revier` ist berichtigt.

Offen: Die Rechtsprechung konnten die Prüfer nicht nachsehen (kein Zwischenspeicher); sie wurde beim Schreiben über
`tools/ris.py judikatur` abgerufen und für die verwendeten Entscheidungen erneut gelesen.
