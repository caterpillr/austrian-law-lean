# Nacharbeit zum Review: MSchG, Paket 2 (§§ 29 bis 50)

Zu `reviews/2026-12-31-mschg-marken-2-review.md`. Vorschläge wurden am Normtext geprüft. Kein voller Bau, kein Gate.

## Befunde

| Punkt | Ergebnis |
|---|---|
| K1-1 Ferienhemmung | Behoben. Drei Gruppen (`Verfahren.fristregel`): Rechtsabteilung ohne Hemmung (§ 23 Abs 1 AußStrG), Wiedereinsetzung ohne (§ 222 Abs 2 Z 9 ZPO), sonst mit `ZPO.Fristberechnung125.hemmungsende` und § 126 Abs 2 ZPO. Zwischen dem Ende ohne und mit Hemmung `offen`. |
| K1-2 Duldung vor Eintragung | Behoben. Eintragungstag als Eingabe, Beginn ist der spätere Tag; Satz `duldung_nie_vor_fuenf_jahren_ab_eintragung`. EuGH C-482/09 Rn 54 bis 62 gelesen. |
| K2-1 § 30 Abs 5 | Behoben. Zwei Felder; „zu schwach für Verwechslung“ nimmt nur die Verwechslungsgefahr weg. Wortlaut gegen Art 8 RL unter „Spannungen“. |
| K2-2 § 29b Abs 3 gegen RL | Behoben. `benutzungsnachweisNoetig` ist eine `Wertung`, im Fenster bis zum Ende der Schonfrist `offen`. Art 16 und 44 RL gelesen. |
| K2-3 verspätete Einrede | Behoben. Eingabe `verlangtInDerFrist`. |
| K2-4 laufendes Widerspruchsverfahren | Behoben. Typ `Widerspruchsstand`; `anhaengig` ergibt keinen Beginn, Verfall und Einwand nach § 30 Abs 6 `nein`. |
| K2-5 Datumsgrenzen | Behoben. `frueherVerfallstag`, `duldungsEinwand`, `nichtbenutzungsEinwand`, `mitGegenschrift` prüfen den Antragstag; die Köpfe nennen, welche Funktionen keinen haben. |
| K2-6 „im Volltext gelesen“ | 4Ob186/21p, 4Ob189/14v, 4Ob176/24x, 4Ob98/14m jetzt ganz gelesen; kein Widerspruch zu den Funktionen gefunden. |
| K2-7 `Schutz.loeschbarWegenNichtbenutzung` | Docstring nennt die Voraussetzung und `Verfall`; `Fragen/Wettbewerb` und `Faelle/Sonnenbrot` ergänzt. |
| K3-1 Fristen ohne „offen“ | Behoben. Gesondert anfechtbare Beschlüsse 14 Tage, Aufhebungsbeschluss des Berufungsgerichts vier Wochen (§ 521 Abs 1 ZPO), Wochenende nach § 126 Abs 2 ZPO. Widerspruch: Art 5 EuFrÜb, offen nur am Karfreitag. |
| K3-2 § 32a „vorbehaltlich“ | Behoben. Stand des Antrags auf die Angabe, Ergebnis `Ausgang`. |
| K3-3 sechs Monate insgesamt | Behoben. Früherer Antrag als Eingabe; bei einem zweiten Antrag beide Lesarten als Spanne. |
| K3-4 Antrag vor Zustellung | Behoben: `offen`. |
| K3-5 zwei Fragen | Ergänzt (Widerspruch und Löschungsantrag gegen die eigene Marke). |
| K3-6 Fristenzeilen | Rekurs und Berufung ergänzt. **Nicht** ergänzt: Äußerung und Gegenschrift, weil die Seite je Zeile eine Dauer verlangt und das Patentamt die Frist setzt; die beiden Fragen sagen das. Die Widerspruchszeile bleibt bei „nicht sicher“: Der Seitenkopf sagt für Behörden auch beim Karfreitag „nächster Werktag“, und das ist hier offen. |
| K4-1 Antworten | Behoben. Die Kostenantwort beginnt nach der Vorgabe mit dem Betrag, nicht mit Ja, Nein oder Offen. |
| K4-2 „früher als der Antragsteller“ | Behoben. |
| K4-3 § 122 PatG, Betragszeile | Behoben; § 122 gelesen, zitiert und zugeordnet. |
| E1 „nur“ | Gestrichen; Löschungsantrag und Verletzungsklage genannt. |
| E2 Voraussetzungen ähnliche Marke | In der Antwort und an `Antrag30.grund` gebunden, mit Gegenbeispielen; Docstring von `rechtTaugt`. |
| E3 § 32, älteres Kennzeichen | Eingabe `kennzeichenVorPriorität` ergänzt: OLG Wien 33R105/25s (ganz gelesen) verlangt Gebrauch in Österreich vor dem Prioritätstag, dort für ein ausländisches Unternehmen. |
| E4 Kostenfrage | Behoben; 219 Euro nur auf eigenen Antrag (§ 28 PAG), Kostenersatz an § 122 PatG. |
| E5 Nichtbenutzung | Nachweislast (§ 33a Abs 5) und Abs 3 in Antwort und Satz. |
| E6 verneinende Antworten | Tabelle unten. |
| E7 Patentamt-Seiten | Nichts, das ein Ergebnis ändert (siehe unten). |
| E8 VwGH und VfGH | Keine Treffer (siehe unten). |

## E6: verneinende und entwarnende Antworten

| Antwort | Aussage | Geprüft an |
|---|---|---|
| ähnliche Marke | ohne Gleichheit, Verwechslungsgefahr oder Bekanntheit trägt die ältere Marke den Widerspruch nicht | §§ 29a Abs 1, 30 Abs 1 und 2 |
| Firmenname als Widerspruchsgrund | nein; Löschung nur mit früherem Gebrauch, ohne Zustimmung, mit Verwechslungsgefahr, nicht bei Duldung oder früherem Gebrauch des Inhabers | §§ 29a Abs 1, 32; 33R105/25s, 34R145/15s |
| Widerspruchskosten | eigene Vertretung zahlt jede Seite selbst | § 29b Abs 7 |
| Widerspruch gegen meine Marke | ohne verlangten Nachweis muss der Gegner die Benutzung nicht belegen | § 29b Abs 1 und 3 |
| Löschungsantrag gegen meine Marke | späte Einwände zählen nicht | § 39 Abs 1a Satz 2 |
| Nichtbenutzung | späte, erst nach Kenntnis vorbereitete Benutzung zählt nicht (nach fünf Jahren Pause) | § 33a Abs 3 |
| Duldung | nein nach fünf Jahren Kenntnis; vor fünf Jahren ab Eintragung greift der Einwand nie | § 30 Abs 3; C-482/09 |
| versäumte Widerspruchsfrist | keine Wiedereinsetzung | § 29a Abs 5 und 6 |
| `Marke`: Firmenname oder Domain | Markenrecht erst mit Eintragung | § 2 Abs 1 |
| `Marke`: Klassen | bis drei Klassen gleicher Betrag | § 22 PAG |
| `Marke`: Lizenznehmer | ohne Zustimmung grundsätzlich keine Klage | § 14 Abs 3 |
| `Marke`: eigener Name | juristische Personen nicht erfasst | § 10 Abs 3 |
| `Marke`: nach der Eintragung | nicht sicher vor älteren Rechten | §§ 10 Abs 1, 30 bis 32 |

Die Zeilen zu `Marke` außer Firmenname stammen aus Paket 1 und sind hier nur am Zitat im Modul geprüft.

## Zweifel

* Dass „nicht verlängerbar“ in §§ 141 und 143 PatG eine Notfrist bedeutet (§ 128 Abs 1 ZPO) und § 222 ZPO „sinngemäß“ gilt, ist eine Lesart. Suche in Entscheidungstexten der Justiz: „222 ZPO“ mit „Nichtigkeitsabteilung“ (5 Treffer, keiner zur Hemmung), „141 PatG“ mit „222 ZPO“ (3 Treffer, nur Patentnummern), „Nichtigkeitsabteilung“ mit „Berufungsfrist“ und „Hemmung“ (keine).
* Die Zurückweisung der Berufung ist mit 14 Tagen gerechnet, nicht als „Endbeschluss“ mit vier Wochen.
* Die Eingabe zum früheren Gebrauch (§ 32) beruht auf einer Entscheidung des OLG Wien zu einem ausländischen Unternehmen.

## Patentamt und Gerichte des öffentlichen Rechts

* Patentamt (Seiten zu Widerspruch und Nichtigkeit, gelesen am 31. Dezember 2026): 230 Euro innerhalb der Widerspruchsfrist, 219 Euro beim Antrag auf Verhandlung, 661 Euro je Antrag, Online-Formulare, Einigungsfrist bis sechs Monate. Keine Regel zur Unterschrift und keine Dauer einer Verlängerung gefunden.
* VwGH und VfGH, Normsuche „Markenschutzgesetz 1970 §29a“, „§29b“, „§30“, „§33a“, „§42“: je 0 Treffer. Gegenproben mit den Suchwörtern „MSchG UND Widerspruch UND Marke“ und „Markenschutzgesetz UND Widerspruch UND Marke“ sowie den Normen „MarkSchG §30“, „MSchG §33a“, „MarkSchG §29a“: ebenfalls 0.

## Prüfungen

* `lake build --wfail` der geänderten Module und Importeure.
* Mutation der geänderten Definitionen. Überlebende, alle gleichwertig: Tagesgrenzen, an denen beide Zweige dasselbe liefern (Monatserste, Wochenenden, gleiche Tage), und der Kalender-Wert zum Karfreitag, den § 126 ZPO nicht braucht.
* `tools/vorpruefung.py`: `frage` in `Fragen/Wettbewerb` (Altbestand), `durchreichen` in `Schutz` (Altbestand aus Paket 1), `uebersicht` für `schonfristBeginn` (keine Frist zum Handeln).
* Zitatprüfung: ein Fehlzitat in `TirGVBG/Wartefrist.lean`, schon auf `main`.
* Kein Eintrag in `CORRECTIONS.md`: Die geänderten Ergebnisse standen noch nicht auf `main`.

## Ungeprüft

* Ob eine spätere OGH-Entscheidung 33R79/22p oder 33R105/25s geändert hat.
* Gerichtsgebühren, Materialien, Unionsmarkenverordnung.
* Gate, voller Bau, npm-Bau sind nicht gelaufen.
