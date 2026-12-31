# Zweitreview Stadtrecht Innsbruck und Organisationsstatut Heilpädagogische Kindergärten (31. 12. 2026)

Text gegen Modell (Rümpfe gelesen, kein Lake-Lauf, kein RIS-Abruf, nur Zwischenspeicher). Zahlen in § 6, § 10, § 11, § 22 Abs 1 und die
Stichtage der Beispiele stimmen, soweit nachgerechnet; die Funde des ersten Reviews zu Ersatzverwendung, § 2 Abs 4, `erledigt` und Tagesordnung sind behoben.

## Klasse 1
**1. `InnsbruckStR/Sitzung.lean`, `verlangteEinberufungW`: August/September überdeckt feststehende Mängel.** Die erste `if`-Zeile gibt `.offen`,
bevor Schwelle und Fristen geprüft werden. Einlangen 8. 1. 2027, Sitzung 10. 8. 2027: `some .offen`, obwohl die Zwei-Wochen-Frist (§ 20 Abs 1
Satz 4) um Monate versäumt ist; das Beispiel der Datei hält genau das fest. Ebenso `.offen` bei 13 Verlangenden (AGENTS: feststehend schlägt offen).
Abhilfe: `if Datum.lt sitzungstag einberufung then .offen else Wertung.und (verlangenW …) (Wertung.und … (Wertung.und … (if Monat 8/9 then .offen else .ja)))`.
Beispiel auf Einlangen 30. 7., Einberufung 2. 8., Sitzung 10. 8. 2027 (`offen`) ändern, dazu `nein` für 13 Verlangende und für 8. 1. / 10. 8.

**2. `InnsbruckStR/Gemeinderat.lean`, `selbstaufloesungW`; `Sitzung.lean`, `zusatzZurAbstimmungW`: angezeigte Enthaltungen im Nenner.**
§ 22 Abs 2 Satz 3: „Bei der Abstimmung zählen sie als nicht anwesend.“ Beispiel: 40 Anwesende, 6 angezeigte Enthaltungen, 24 Ja, 10 Nein.
Modell `.nein` (24 von 40); nach dem Satz 24 von 34, also zwei Drittel. Die Annahme im Kopf („ohne ausdrückliche Ausnahme“) trifft nicht zu, und bei
der einfachen Mehrheit wendet das Modell den Satz an. Abhilfe: Eingabe `enthalten`; wo `anwesend` und `anwesend - enthalten` als Nenner verschieden
ausgehen, `.offen` (oder Nenner `anwesend - enthalten`, Gegenlesart ausgewiesen). Befund „zwei Drittel aller Anwesenden“ und das Beispiel `40 1 0` anpassen.

## Klasse 2
**3. `Gemeinderat.lean`, `abstimmungW`/`beschlussW`: Anwesende ohne Stimme und ohne Anzeige.** § 22 Abs 2 Satz 2: Wer sich enthalten will, hat dies
vorher anzuzeigen; nur diese zählen nicht als anwesend. `beschlussW false 30 10 9 = .angenommen` auch dann, wenn die übrigen 11 nichts angezeigt haben;
dann sind 10 von 30 keine Mehrheit der Anwesenden. Als Lesart ausgewiesen, aber gegen den Wortlaut von Satz 2. Abhilfe: dieselbe Eingabe `enthalten`,
angenommen nur bei `2 * ja > anwesend - enthalten`.

**4. `Gemeinderat.lean`, `beschlussW`, und `Fragen`, `frage_innsbruck_enthaltung_angenommen`: Beschlussfähigkeit bei der Abstimmung.** 30 anwesend,
11 enthalten: „bei der Abstimmung“ gelten nur 19 als anwesend, unter der Schwelle 21. Das Modell rechnet das Quorum still mit 30 und antwortet „Ja“.
Ob Satz 3 auch auf § 22 Abs 1 wirkt, ist offen. Abhilfe: dort `.offen`, oder die Lesart in Docstring, Annahmen und Antwort nennen und die Frage
auf Zahlen legen, bei denen beide Lesarten gleich ausgehen (z. B. 30 anwesend, 5 enthalten, 13 Ja, 12 Nein).

## Klasse 3
5. `Gemeinderat.lean`, `beschlussW`, `beschlussfaehigW`: Docstring sagt nicht, dass nur der Regelfall gerechnet ist („soweit gesetzlich nichts anderes
   bestimmt ist“). In „Nicht modelliert“ fehlt die Volksbefragung (Zweidrittelmehrheit der Anwesenden, § 43 Abs 2).
6. `Fragen`, `frage_innsbruck_aufloesung_tagesordnung` und Docstring `aufloesung_ohne_tagesordnung_trotz_einstimmig`: „braucht nur die Zustimmung von
   zwei Dritteln“ lässt die Beschlussfähigkeit weg. Ergänzen: „und Beschlussfähigkeit“.
7. `StmkHeilpaed/Organisation.lean`, `besetztKooperativIntegrationW`/`besetztZusatzW`: `ersatzZulaessig` klingt nach bloßer Erlaubnis; bei
   Bewilligung ohne eingestellte Ersatzkraft wäre `ja` falsch. Docstring/Name: Ersatzkraft ist tatsächlich verwendet und zulässig.
8. `Organisation.lean`, Befund zu § 4 Abs 2: „(Satz 2) braucht zusätzlich die Nichtverpflichtbarkeit“ liest sich kumulativ zur Nichtverfügbarkeit;
   besser: „Satz 2 verlangt Bewilligung, Nichtverpflichtbarkeit und Zusatzausbildung“.
9. Ohne Beispiel: `tagesordnungAntragW` (beide Seiten der Frist und 13/14 Antragsteller), `unbefristetW`, `besetztZusatzW`, `besetztKooperativIntegrationW`.

## Erledigung

* Klasse 1: August und September lassen ein feststehendes `nein` stehen; angezeigte Enthaltungen sind eine eigene Eingabe (§ 22 Abs 2), bei Zwei-Drittel-Mehrheiten `offen`, wo die Nenner verschieden ausgehen.
* Klasse 2: Anwesende ohne Stimme und ohne Anzeige: `offen`, wo die Lesarten verschieden ausgehen; Beschlussfähigkeit ohne die Enthaltenden ebenso; Frage neu gefasst.
* Klasse 3: „Nicht modelliert“ und Frage zur Auflösung ergänzt. Funde 7 bis 9 (Benennung, Wortlaut eines Befunds, fehlende Beispiele in `StmkHeilpaed`) nicht geändert.
