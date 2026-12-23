# Semantische Gegenprüfung: § 27i Abs 1 Z 3 KSchG, alle zumutbaren Maßnahmen (Issue #873)

Geprüft: `AustrianLawLean/KSchG/Heimvertrag.lean` (Rechtsprechung, Befunde, Spannung, `Kuendigung`, `grundLiegtVorW` und die
zugehörigen Sätze) und `AustrianLawLean/Fragen/Pflege.lean` (drei neue Fragen). Gegen: § 27i KSchG (NOR40050349), OGH
7 Ob 102/16z (Volltext), ErläutRV 202 und AB 377 BlgNR XXII. GP. RIS nicht abgefragt, nicht gebaut.

## Ergebnis

Kein Fund der Klasse 1. Die Modellbedingung entspricht dem Satz »Zum zweiten« der Materialien und des OGH; eine unterlassene
zumutbare Maßnahme schließt den Grund aus, die Lesart ohne ergriffene Maßnahme steht auf `offen`. Alle Wertungen haben die
Voreinstellung `offen`. Die wörtlichen Zitate aus Gesetz, OGH (Punkt C.II.6, 7.3), ErläutRV (S. 12) und AB 377 stimmen; die
ECLI `ECLI:AT:OGH0002:2019:E115339` steht so im RIS.

## Klasse 2: sachlicher Widerspruch zur Quelle

1. **`Fragen.Pflege.frage_stoerung_massnahme_unterlassen`, Docstring.** Behauptet: »Der OGH (7 Ob 102/16z, nach ErläutRV 202)
   verlangt, dass der Träger alle ihm zumutbaren Maßnahmen ergriffen hat, im Allgemeinen auch eine medizinische,
   psychotherapeutische oder psychologische Behandlung.« Den Zusatz zur Behandlung sagen weder der OGH noch die ErläutRV. Er
   steht nur in der Feststellung des Justizausschusses (AB 377, dort zu »§ 27i Abs. 2 Z 3«). Im Entscheidungstext kommt keine
   psychotherapeutische oder psychologische Behandlung vor. Behebung: den Satz teilen und die Behandlung dem AB 377 zuschreiben,
   mit »sorgen« statt als zweiten Teil des OGH-Satzes.

## Klasse 3: mehr gesagt als belegt

2. **`Kuendigung.ohnePflegezusage`, Befund »Zusage besonderer Pflegeleistungen«, `frage_stoerung_pflegezusage`.** Die Quelle
   (»Zum vierten«) knüpft allein daran, dass sich der Träger zu besonderen Pflegeleistungen dem Bewohner gegenüber verpflichtet
   hat. »Ob eine Zusage so weit reicht, ist eine Wertung« und die Frage (»die auch ihr störendes Verhalten auffangen soll«,
   »unter der Annahme, dass die Zusage so weit reicht«) fügen eine Einschränkung nach der Reichweite hinzu, die dort nicht
   steht. Wer die Zusage für nicht einschlägig hält, setzt `ohnePflegezusage := .ja` und erhält eine zulässige Kündigung. Die
   Einschränkung kann vertretbar sein, ist aber nicht als Lesart gekennzeichnet. Behebung: im Feld-Docstring und im Befund als
   eigene Lesart ausweisen (»die Materialien nennen keine solche Einschränkung«) oder streichen. Dabei sind auch Tatfrage
   (besteht eine Zusage) und Rechtsfrage (Reichweite) in einer `Wertung` vermischt.

## Klasse 4: kleinere Unschärfen

3. **Befund »Änderung gegenüber der früheren Fassung«:** »Ohne Angaben ist der Ausgang bei einer Störung nun offen« trifft
   nicht zu: `ermahnung` ist ohne Angabe `none`, dann ist der Ausgang `keinWichtigerGrund`. Gemeint ist: bei ordnungsgemäßer
   Ermahnung und ohne Angaben zu den Wertungen.
4. **Rechtsprechung, Eintrag 7 Ob 102/16z:** »die Aussagen zu Z 3 sind Obersätze« passt nicht zu Punkt 7.3, der auf den Fall
   angewandt ist. Dort steht der Satz zum Sachwalterschaftsgericht zudem unter der Vorbedingung, dass man die Störung durch eine
   Angehörige als gleichkommenden Grund ansieht (»Sieht man …«). Das sollte im Eintrag stehen.
5. **Befund »Keine zumutbare Maßnahme vorhanden«, `ohneMassnahmeGenuegt`, `ohne_zumutbare_massnahme_lesarten`:** »sind nach den
   Materialien alle zumutbaren ergriffen« und »Lesart der Materialien« sind ein eigener Schluss aus dem Satz »alle ihm
   zumutbaren Maßnahmen«. Den Fall ohne jede zumutbare Maßnahme behandeln die Materialien nicht. Besser: »folgt aus dem Satz
   der Materialien (Schluss, dort nicht behandelt)«.
6. **`## Spannungen`:** Der Titel nennt auch die Sonderpflege, unter »Rechtsprechung« steht nur »Zum zweiten«. Den Satz »Zum
   vierten« ergänzen. Dort fehlt auch der Hinweis, dass die Entscheidung im Sicherungsverfahren erging (er steht oben).
7. **`CORRECTIONS.md`:** Das Modell wurde inhaltlich korrigiert (eine ergriffene, zumutbare Maßnahme genügte für den Grund),
   es fehlt die Zeile nach AGENTS 3, »Korrekturenliste«.

## Ohne Fund

`grundLiegtVorW` (jede Wertung einmal, `abhilfeErgriffen` oder `ohneMassnahmeGenuegt`), `unterlassene_massnahme_kein_grund`,
`ergriffen_lesart_unerheblich`, `pruefeKuendigung_entschieden`, Monotonie und `Kuendigung.entscheide`: Docstrings decken sich mit
den Aussagen. Kein Umkehrschluss auf »zulässig«. Der entfernte Name `abhilfeZumutbar` kommt außerhalb der Befunde nur in
`CORRECTIONS.md` (Zeile vom 11. 12. 2026) und älteren Reviews vor, als Geschichte.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Klasse 2) | `Fragen/Pflege.lean`, `frage_stoerung_massnahme_unterlassen`: die Behandlung ist nun dem Justizausschuss (AB 377) zugeschrieben. |
| 2 (Klasse 3) | Der Zusatz zur Reichweite der Zusage ist entfernt; gewertet wird, ob eine Verpflichtung zu besonderen Pflegeleistungen vorliegt. |
| 3 | Befund nennt die ordnungsgemäße Ermahnung. |
| 4 | Rechtsprechung: C.II.6 als Obersatz, 7.3 als Anwendung unter Voraussetzung. |
| 5 | Der Fall ohne zumutbare Maßnahme ist als eigener Schluss gekennzeichnet. |
| 6 | Spannung: Titel angepasst, Zitat »Zum vierten« und Hinweis auf das Sicherungsverfahren ergänzt. |
| 7 | Zeile in `CORRECTIONS.md` im Integrationscommit. |
