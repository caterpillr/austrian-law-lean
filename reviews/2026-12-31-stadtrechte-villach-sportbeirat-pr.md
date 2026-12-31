# Review: Villacher Stadtrecht (§§ 19–25, 36–39) und Sportbeirat-Statut Vorarlberg (§§ 4, 5, 7)

Gegenprüfung gegen den Gesetzestext (Gesamtfassungen und `.ris-cache`), ohne Bau und ohne neue RIS-Abfragen. Keine Rechtsauskunft.
Nachgerechnet und ohne Fund: Stufen in `sitze` (999 bis 40 001), Quoren 24 und 23, 30 von 45, Viertel und Hälfte, Fristtage in `Fragen`, Geltungsbeginne der Fassungen.

## Klasse 1 (falsches Ergebnis)

1. `KrntVStR/Gemeinderat.lean`, `nachwahlBuergermeister`. Der Docstring sagt: „Gilt nur im Fall des § 22 Abs 3 […]; im Fall des § 22 Abs 2 antwortet die Funktion nicht.“ Die Funktion hat aber keine Eingabe zum Wahltag oder Fall und antwortet immer. Gegenbeispiel: Ende des Amtes am 1. Juni 2023 (vor Ablauf des fünften Jahres, Wahl 2021), Wahl am 1. Juli 2023, Stichtag 31. Dezember 2026: `some .nein`. In diesem Fall wählt nach § 22 Abs 2 das Volk, und die Vier-Wochen-Frist des § 23 Abs 1 gilt nicht.
   Vorschlag: Fall als Pflichteingabe (etwa Tag der allgemeinen Wahl oder `nachFuenftemJahr : Bool`), sonst `none`; Beispiel für beide Fälle.

## Klasse 2 (irreführend, zu weit behauptet)

2. `KrntVStR/Sitzung.lean`, `beschlussfaehigZweiteW`, und `Fragen/Stadtrechte.lean`, `frage_villach_beschlussfaehig_erste_sitzung`. § 38 Abs 2 verlangt: erste Sitzung nicht beschlussfähig, nur noch unerledigte Tagesordnungspunkte, Anberaumung innerhalb von zwei Wochen und „In der Einberufung ist darauf hinzuweisen“ (sonst § 38 Abs 3: keine Wirkung). Die Funktion sagt bei 23 ohne all das `.ja`; die Antwort „die zweite Sitzung aber schon“ nennt keine Bedingung und steht nicht im Satz.
   Vorschlag: Voraussetzungen als `Wertung`-Eingabe oder als ausgewiesene Annahme in Docstring, Befund und Frage; `zweite_schon_bei_23` in der Frage mitbeweisen; `@nicht-modelliert` für Abs 2 Satz 1 und 3.
3. `KrntVStR/Sitzung.lean`, Kopf „Nicht modelliert“: „§ 39 Abs 3 Satz 1 (Beschluss unter Verletzung von Abs 1) ist durch den Ausgang `unwirksam` erfasst“. Falsch: `unwirksam` entsteht nur bei fehlender Beschlussfähigkeit (§ 38 Abs 3). Eine verfehlte Mehrheit gibt `abgelehnt`. Vorschlag: „§ 39 Abs 3 nicht modelliert“.
4. `KrntVStR/Sitzung.lean`, `## Befunde`: „beim ersten Zusammentreten erst mit 24 Anwesenden beschlussfähig“. § 38 Abs 1 gilt für jede Sitzung außer der zweiten nach Abs 2, nicht nur für das erste Zusammentreten (§ 21). Vorschlag: „in einer ersten Sitzung (§ 38 Abs 1)“.
5. `KrntVStR/Gemeinderat.lean`, `zusammentrittNachWahl`. § 21 Abs 1 Satz 2 regelt die Einberufung: sie hat so zu erfolgen, dass der Gemeinderat binnen sechs Wochen „zusammentreten kann“. Die Funktion misst den tatsächlichen Sitzungstag. Vorschlag: als Lesart ausweisen oder den anberaumten Sitzungstag als Eingabe benennen.

## Klasse 3 (fehlt)

6. `KrntVStR/Sitzung.lean`, `beschlussfaehigErsteW`, `beschlussfaehigZweiteW`: „sofern das Stadtrecht nicht anderes bestimmt“ (§ 38 Abs 1) bleibt ohne die Ausnahmen. § 46 Abs 5 (Geschäftsordnung: zwei Drittel der Mitglieder anwesend), § 68 Abs 1 (Absetzung des Bürgermeisters: drei Viertel) und § 90 Abs 3 (Grundstücke über 72 000 Euro: zwei Drittel). Bei 24 Anwesenden sagt das Modell ohne Vorbehalt `.ja`. Vorschlag: in Docstrings, „Nicht modelliert“ und Befund nennen.
7. `KrntVStR/Sitzung.lean`, `beschluss`: Als andere Mehrheiten nennt der Docstring nur §§ 20 Abs 2 und 36 Abs 5. Es fehlen u. a. §§ 18 Abs 2, 26 Abs 5, 37 Abs 1, 42 Abs 2, 68 Abs 1, 91 Abs 3b (qualifiziert) und Wahlen mit Mehrheit der abgegebenen Stimmen (§§ 23 Abs 3, 26 Abs 2). Vorschlag: ergänzen.
8. `KrntVStR/Sitzung.lean` und `Gemeinderat.lean` (`beschlussfaehig…W`, `beschluss`, `aufloesungW`): § 40 Abs 1 und 5 (Befangene dürfen nicht teilnehmen und verlassen den Saal; nicht bei Wahlen, Abs 6) steht nur als „nicht modelliert“. Kein Docstring sagt, dass `anwesend` die Befangenen nicht mitzählt. Vorschlag: Annahme an den Eingaben.
9. `beschluss`, `aufloesungW`: mehr als 45 Anwesende werden nicht abgefangen (`beschluss … .ja 40 60` gibt `angenommen`). Vorschlag: `offen` bei `mitglieder < anwesend`.

## Klasse 4 (kosmetisch)

- Docstrings mit verstümmeltem Text „,:“ (§§ 20, 21, 23, 25, 39) und „(vorlaufend mit der Verschiebung …)“ bei `einberufungNachWahl`.
- `Sitzung.lean`, Annahmen: „‚sonstige Mitglieder‘ sind 44 von 45; die Mehrheit einer ungeraden Zahl …“ ist unverständlich (44 ist gerade; nötig sind 23). „Nicht modelliert“ spricht von „§ 5 der Stadtrechte“ (gehört zum Sportbeirat); der Punkt zu § 38 Abs 4 ist ein Satzbruch. Der Befund zum Vorlauf sagt nichts aus.
- `Statut.lean`: „§ 5 Satz 2 ohne Angabe des Grundes und ohne Vorschlag“ (Vorschlag kommt in § 5 nicht vor; gemeint ist: der Grund wird nicht geprüft). Im Beispiel „10 aktive Mitglieder“ statt „10 Mitglieder des Beirats“.
- `beschlussfaehig` (Statut): Annahme ergänzen, dass der Vorsitzende weder bei Mitgliedern noch bei Anwesenden zählt (§§ 2 Abs 1, 6).

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | `nachwahlBuergermeister` verlangt `nachFuenftemJahr`, sonst `none`. |
| 2 | Voraussetzungen der zweiten Sitzung im Docstring; Frage umformuliert. |
| 3, 4 | Kopf und Befund berichtigt. |
| 5 | Lesart im Docstring ausgewiesen. |
| 6 bis 8 | Andere Quoren und Befangenheit unter Annahmen genannt. |
| 9 | Mehr Anwesende als Mitglieder ist `offen`. |
| Klasse 4 | Docstrings und Sätze bereinigt. |
