# Review (zweite, unabhängige Durchsicht): Wiener Wettengesetz, Geldwäsche, Sorgfaltspflichten, Verbote, Aufsicht

Geprüft: `AustrianLawLean/WrWettG/{Sorgfalt,Geldwaesche,Verbote,Aufsicht}.lean`, `AustrianLawLean/Fragen/WettenSorgfalt.lean`, die geänderten
Abschnitte in `WrWettG/{Betrieb,Spielerschutz}.lean` und die Erledigung in `reviews/2026-12-28-wrwettg-geldwaesche-verbote.md`. Zusätzlich
gelesen: FM-GwG §§ 7, 17, 19, 20 (§§ 17 und 20 auch zum Stichtag 1. September 2019). Kein Bau.

## Klasse 1: falsches Ergebnis

1. **`Sorgfalt.pflicht`, Satz `Sorgfalt.verdacht_reicht_wette`, Befund „Die Schwellen sind nur ein Fall“:** § 21b Abs 7 Satz 1 wendet § 20 Abs 1
   FM-GwG sinngemäß an. Dessen Satz 2: Liegt ein meldepflichtiger Sachverhalt nahe und kann die Verpflichtete vernünftigerweise davon
   ausgehen, dass die Anwendung der Sorgfaltspflichten die Verfolgung der Begünstigten behindern könnte, hat sie „die Anwendung der
   Sorgfaltspflichten gegenüber Kunden auszusetzen und haben stattdessen die Geldwäschemeldestelle umgehend mittels Verdachtsmeldung zu
   informieren“. Bei Verdacht gibt `pflicht` für jeden Vorgang `some .ja`, der Satz behauptet es für alle. Vorschlag: Feld
   `pruefungWuerdeWarnen : Wertung`; bei Verdacht und `.ja` eigener Ausgang „aussetzen und melden“, bei `.offen` offen; Satz und Befund
   unter diese Voraussetzung stellen.
2. **`Sorgfalt.pflicht` ohne Anlass:** § 21d Abs 7 Satz 2 wendet § 7 Abs 6 FM-GwG sinngemäß an („zudem auch dann“). Dessen Satz 1: Die
   Sorgfaltspflichten sind „zu geeigneter Zeit auch auf die bestehende Kundschaft auf risikobasierter Grundlage anzuwenden“; geänderte
   Umstände und Kontaktpflichten sind nur Beispiele („insbesondere“). `pflicht` gibt für eine Bestandskundin ohne Anlass ein festes
   `.nein`. Vorschlag: Feld `risikobasiertFaellig : Wertung` (Bestandskundschaft), im Muster `.nein` ausdrücklich als Annahme.

## Klasse 2: irreführende Aussage

3. **`Fragen.WettenSorgfalt.frage_meldung_erfahren`:** Die Klammer sagt, die Ausnahmen des § 20 FM-GwG beträfen „Unternehmen
   untereinander“. § 20 Abs 2 (nach § 21b Abs 7 Satz 1 sinngemäß anzuwenden) betrifft gerade die Kundschaft: Nach der Verständigung durch
   die Meldestelle über eine Anordnung darf die Verpflichtete auf Nachfrage an die Meldestelle verweisen und mit deren Zustimmung selbst
   informieren. Vorschlag: Klammer entsprechend ersetzen; ebenso „nicht gelesen“ in `Geldwaesche.meldungOffenlegen`.
4. **`Geldwaesche.ausfuehrung`, Befund „Zurückhalten“:** § 17 FM-GwG (nach § 21b Abs 2 Satz 3 sinngemäß) ist lesbar und ändert Ergebnisse:
   Abs 3 erlaubt die Abwicklung, wenn die Verpflichtete eine Entscheidung verlangt und die Meldestelle bis zum Ende des folgenden
   Bankarbeitstages schweigt (Modell: `.zurueckhalten`); Abs 2 Satz 2 „Im Zweifel dürfen Aufträge über Geldeingänge durchgeführt werden und
   sind Aufträge über Geldausgänge zu unterlassen“ (Modell: `.offen` ohne Unterscheidung Einsatz/Gewinn); Abs 1 nach abgegebener Meldung
   keine weitere Abwicklung. Vorschlag: Eingaben ergänzen oder Ergebnis und Befund ausdrücklich „nach § 21b Abs 2 Satz 1 und 2 allein“
   nennen und die drei Regeln unter „Nicht modelliert“ mit Inhalt anführen.
5. **`Fragen.WettenSorgfalt.frage_wette_beschlagnahme`:** „bleiben die Geräte bis zur Entscheidung weg?“ Die Antwort lässt § 23 Abs 4 Satz 1 weg:
   Ohne schriftlichen Bescheid binnen eines Monats gilt die Verfügung als aufgehoben. Satz ergänzen.

## Klasse 3: Lücken

6. **`Sorgfalt`, „Nicht modelliert“:** § 21d Abs 7 Satz 1 mit § 7 Abs 7 FM-GwG ist keine Zeitpunktregel, sondern ein Verbot: Können die
   Sorgfaltspflichten nicht erfüllt werden, keine Transaktion, keine neue Geschäftsbeziehung, eine bestehende ist zu beenden. Für die
   Kundschaft die wichtigste Folge; modellieren oder mit Inhalt nennen.
7. **`Verbote.ziffer`, Z 18:** § 24 Abs 1 Z 18 verlangt Geräte, „mit denen gegen die Bestimmungen dieses Gesetzes verstoßen wird“, zur
   Verfügung gestellt an die Wettunternehmerin. `ziffer … .geraetelieferant true true = some 18` hat dafür keine Eingabe, und der
   Docstring zählt zur „Handlung der Rolle“ nur das Zur-Verfügung-Stellen. Eingabe ergänzen.
8. **`Geldwaesche.unterlagen`:** Für `ende` vor dem 7. August 2019 (Unterlagen aus der Zeit vor § 21c) gibt das Modell „aufbewahren“ und
   später „löschen“. Der Text ordnet dazu nichts an; `none` oder als Lesart ausweisen.

## Klasse 4: Prosa und Form

9. `Modultabelle`-Zeilen und Befunde führen Sätze an, die nur eine Definition entfalten (`meldung_nie_offenlegen`, `zehn_jahre_wette`,
   `keine_beratung_statt_strafe`, `ohne_nachweis_keine_auszahlung`, `kunden_ohne_vorstrafen_beim_jugendschutz`). `zehn_jahre_wette` vergleicht
   nichts mit sieben Jahren.
10. `Verbote.ziffer` und `Aufsicht.vorlaeufigeBeschlagnahme` geben `none` sowohl für „nicht erfüllt“ als auch für „vor dem Geltungsbeginn“.
    Bei der vorläufigen Beschlagnahme ist zudem vorausgesetzt, dass Übertretungen vorliegen; das im Docstring nennen.
11. `frage_dulden`: „mindestens 2 200“ ohne Hinweis auf die außerordentliche Milderung (§ 20 VStG, nicht geprüft).
12. `frage_hunderennen`, `frage_boxen` sind nicht in der ersten Person gestellt.

## Erledigung des ersten Reviews

Die Punkte 1 bis 22 sind im Code nachgeprüft und umgesetzt (Importe in `AustrianLawLean.lean` vorhanden). Rest: Punkt 8 (Frage, siehe
Fund 3), Punkt 13 (Inhalt des § 17, siehe Fund 4).

## Sonstiges

* **Sieben gegen zehn Jahre** (`Geldwaesche`, Befunde): nicht überzogen. § 19 Abs 3 nennt sieben Jahre ohne Beginn und ohne Löschgebot,
  § 21 Abs 1 FM-GwG zehn Jahre ab Ende der Beziehung; die Einschränkung „wo die Sorgfaltspflichten griffen“ steht dabei.
* §§ 17 und 19 FM-GwG: § 19 (Haftungsausschluss, Schutz der Meldenden) ändert kein gerechnetes Ergebnis; § 17 siehe Fund 4.
* Prüfblatt, „ohne Wirkung“: §§ 22, 26a, 29/31 nachgelesen, zutreffend. § 21h Abs 2 ist eine Pflicht der Behörde, ohne gerechnetes Ergebnis.
* VwGH-Abfrage zu § 21 wiederholt: 0 Treffer in den Rechtssätzen.

## Erledigung

Alle Funde gegen die Normtexte geprüft (§§ 7 und 20 FM-GwG in der Fassung BGBl. I Nr. 62/2019).

| Nr. | Erledigung |
|---|---|
| 1 | Eingabe `pruefungWuerdeWarnen`, Funktion `aussetzenUndMelden`, Satz `warnung_setzt_aus`; `verdacht_reicht_wette` nur ohne Warngefahr; Befund ergänzt. |
| 2 | Eingabe `risikobasiertFaellig`; im Muster `nein` als Annahme genannt. |
| 3 | Antwort und Docstring von `meldungOffenlegen` nach § 20 Abs 2 FM-GwG gefasst. |
| 4 | Ergebnis und Befund ausdrücklich nach § 21b Abs 2 Satz 1 und 2 allein; die Regeln des § 17 mit Inhalt unter „Nicht modelliert“. |
| 5 | Antwort um die Monatsfrist des § 23 Abs 4 ergänzt. |
| 6 | Das Verbot des § 7 Abs 7 FM-GwG mit Inhalt unter „Nicht modelliert“. |
| 7 | Eingabe `geraeteVerstossen` für Z 18. |
| 8 | `unterlagen` gibt für ein Ende vor dem 7. August 2019 `none`. |
| 9 | Entfaltende Sätze aus den Modultabellenzeilen genommen und als ausgewiesen gekennzeichnet. |
| 10 | Docstrings nennen beide Bedeutungen von `none` und die Voraussetzung der vorläufigen Beschlagnahme. |
| 11 | Hinweis auf § 20 VStG (nicht geprüft) ergänzt. |
| 12 | Keine Änderung: Die beiden Fragen sind allgemein gestellt und verständlich; eine Ich-Form verlangt keine Regel. |
