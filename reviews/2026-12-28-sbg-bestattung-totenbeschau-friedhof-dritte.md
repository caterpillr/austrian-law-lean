Inoffiziell, keine Rechtsauskunft.

# Drittes semantisches Review: Salzburger Leichen- und Bestattungsgesetz 1986 (Totenbeschau bis Friedhofsordnung)

Geprüft: `SbgLBG/Totenbeschau.lean`, `Ueberfuehrung.lean`, `Anlagen.lean`, `Fragen/BestattungSalzburgRest.lean`, Eintrag in `site/befunde.md`, gegen die Normtexte (ohne neue Abfragen, ohne Bau).

## Klasse 1 (falsches Rechtsergebnis)

1. `Anlagen.verboten`, `Handlung.abraumAblagern`: immer `some true`. § 45 lit e verbietet nur das Ablagern „außerhalb der hiefür bestimmten Plätze“; wer Abraum am dafür bestimmten Platz ablegt, bekommt „verboten“. Der Doc-Kommentar kennt die Bedingung, die Eingabe fehlt.
   Fix: `abraumAblagern (aufBestimmtemPlatz : Bool)`, Ergebnis `!aufBestimmtemPlatz`; Beispiele für beide Werte.
2. `Totenbeschau.privatObduktion`: `some .ja` ohne die Raumbedingung. § 13 Abs 2 wendet § 8 Abs 2 sinngemäß an: „Die Obduktion darf nur in einem hiefür geeigneten Raum vorgenommen werden.“ Der Kopf sagt „§ 13 Abs 2 und 3 über die Verweisung hinaus“ nicht modelliert, die Verweisung selbst ist aber nirgends abgebildet.
   Fix: Eingabe `geeigneterRaum : Bool` (ohne Raum `.nein`); im Kopf § 8 Abs 3 bis 5 über die Verweisung (Niederschrift an die Bezirksverwaltungsbehörde, Unterbrechung) als nicht modelliert nennen.

## Klasse 2 (Umkehrschluss)

3. `Anlagen.einfriedungNoetig`: `some false` für Urnenhalle und Feuerbestattungsanlage. § 25 Abs 1 nennt nur Friedhöfe und Urnenhaine und sagt zu den anderen nichts. Fix: Ergebnis `.offen`/`none` für die beiden, oder Name und Doc-Kommentar auf „von § 25 Abs 1 letzter Satz genannt“ umstellen.

## Klasse 3 (fehlende Prüfung)

4. `Anlagen.schuldEntsteht`/`schuldner` für `.enterdigung`: § 40 Satz 2 lässt die Enterdigungsgebühr bei behördlich angeordneter Ausgrabung entfallen; beide Funktionen nennen dann trotzdem Entstehung und Schuldner. Fix: Eingabe `behoerdlich`, dann `none` bzw. eigener Ausgang „keine Gebühr“.
5. `Anlagen.covidBeruehrt`: Grenzfall. Antrag 21. Dezember 2019: rechnerisches Ende Samstag, 21. März 2020; nach der eigenen Lesart kann es auf Montag, 23. März, rücken und damit in die ausgesparte Zeit fallen. Die Funktion vergleicht nur das rechnerische Ende, `fiktion` sagt am 24. März `ja`. Fix: gegen das verschobene Ende vergleichen; Grenzbeispiel.
6. `gerichtsantragRechtzeitig` und `aufhebungsbegehren`: Fristen, die 2020 die Zeit 22. März bis 30. April berühren, geben sicher `nein` bzw. `enteigneter`. Die COVID-Regeln für Anträge bei Gericht und Behörde sind hier nicht gelesen (Kandidat, nicht belegt); nur bei § 25 Abs 3a ist vorgesorgt. Fix: nach Lesen der Regel rechnen, sonst `offen` wie bei `fiktion` und im Kopf nennen.
7. `Totenbeschau.aufbewahrenBis`: die offene Zählweise (ab Ende des Sterbejahres oder erst ab dem Abschluss) ist als ein festes Datum verdrahtet; kein Satz zeigt den Unterschied. Bei einer Mindestaufbewahrung sollte der Zwischenraum offen sein.

## Klasse 4 (Text)

8. `site/befunde.md`: „eine neue Bestattungsanlage … gilt die Bewilligung als erteilt“ lässt weg, dass es auch für Erweiterung und Auflassung gilt, einen wirksamen Antrag voraussetzt und eine Zustellregel für das Ausland hat (§ 25 Abs 3a Sätze 2 und 3). Besser: „… über Errichtung, Erweiterung oder Auflassung … nicht binnen drei Monaten ab dem Antrag …“.
9. `Fragen`: `frage_anzeige` und `frage_aufbahrung` nennen Salzburg nicht. Fix: „in Salzburg“ ergänzen.
10. `frage_transport_vor_beschau`: Die Antwort nennt „plötzlich oder gewaltsam“, nicht den Verdacht fremden Verschuldens (§ 5 Abs 2). `frage_ueberfuehrung_enterdigt`: ergänzen, dass die Enterdigung selbst immer eine Bewilligung braucht, außer sie ist behördlich angeordnet (§ 23 Abs 1).
11. Köpfe: `Anlagen` sagt, jede Funktion gebe vor dem Beginn `none`; `altesRechtEnde`, `fristTag`, `covidBeruehrt` haben kein Datum. Ebenso `stadtAbgeltungZulaessig` (`Bool`). `Totenbeschau` nennt § 7 Abs 2 (Anzeigepflicht nach § 78 StPO) und § 3 Abs 2 und 4 nicht unter „Nicht modelliert“; „Auskünfte … über § 4 Abs 1 hinaus“ klingt, als sei die Auskunftspflicht modelliert (modelliert ist nur der behandelnde Arzt).
12. `Anlagen`, Handlung `warenFeilbieten`: lit d verbietet auch „das Anbieten gewerblicher Dienste“; im Namen oder Doc-Kommentar fehlt das.
13. `aufbahrung_erst_nach_beschau`, `halle_grenze` in der Modultabelle entfalten nur die Definition; als ausgewiesen kennzeichnen oder andere Schlüsselsätze nennen.
14. `Grab`, „Nicht modelliert“: §§ 14 bis 16 sind aus der Liste gefallen; § 14 (Bestattungspflicht, nur Erd- oder Feuerbestattung) ausdrücklich nennen.

## Ohne Befund

Nachgelesen: § 12 (nur Aufsicht), § 45a (Verweisungsfassungen), § 47a (Umsetzungshinweis): keine eigene Rechtsfolge. Grenztage zu § 4, § 11 und § 25 Abs 3a sowie § 27 lit c und e stimmen außerhalb von Fund 5 und 6 mit der eigenen Rechnung überein.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `Handlung.abraumAblagern` hat die Eingabe `aufBestimmtemPlatz`; Beispiele für beide Werte. |
| 2 | `privatObduktion` verlangt `geeigneterRaum`; ein `ja` gibt die Funktion weiterhin nie („darf nur … wenn“). |
| 3 | `einfriedungNoetig` gibt für Feuerbestattungsanlage und Urnenhalle `offen`. |
| 4 | `Gebuehr.enterdigung` hat die Eingabe `behoerdlich`; dann `keineGebuehr` und `niemand`. |
| 5 | `covidZeit` vergleicht das verschobene Ende; Satz `fiktion_covid_verschoben`. |
| 6 | „verspätet“ wird bei Berührung der COVID-Zeit `offen` (`enteignung_covid`); die Regel ist im Kopf als nicht gelesen genannt. |
| 7 | `aufbewahrenBis` ersetzt durch `aufzubewahren` mit Abschlusstag; dazwischen `offen`. |
| 8 | Befund neu gefasst. |
| 9, 10 | Fragen nennen Salzburg; Antworten um Verdacht fremden Verschuldens und Enterdigungsbewilligung ergänzt. |
| 11 | Köpfe berichtigt; `stadtAbgeltungZulaessig` bleibt `Bool`, der Doc-Kommentar sagt, was `nein` nicht bedeutet. |
| 12 | Doc-Kommentar nennt das Anbieten gewerblicher Dienste. |
| 13 | Sätze als ausgewiesen gekennzeichnet. |
| 14 | §§ 14 bis 16 unter „Nicht modelliert“ genannt. |

## Nachtrag: Schlussdurchsicht (KI-Agent, 28. 12. 2026)

Alle Definitionen in `Totenbeschau`, `Ueberfuehrung` und `Anlagen` noch einmal Satz für Satz gegen den Gesetzestext gelesen, auch die
Korrekturen dieser Durchsicht: keine Abweichung im Ergebnis. Geändert: Der Kommentar zu `verguetung_bestellter_arzt` sagte mehr als der
Satz; die Antworten nennen jetzt die Bestimmung, die zur Bewilligungsfiktion auch die daneben geltenden Vorschriften (§ 25 Abs 4).
