# Semantisches Review vom 26. Dezember 2026 (zweiter Durchgang, vor dem PR): Oö. Krankenanstaltengesetz 1997

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/OoeKAG/Patient.lean`, `AustrianLawLean/OoeKAG/Gebuehren.lean`, `AustrianLawLean/OoeKAG/Betrieb.lean`,
`AustrianLawLean/Fragen/KrankenanstaltenOoe.lean`.

## Prüfumfang

* Zuerst Normtext, Fragen und Signaturen mit eigenen Antworten und Grenztagen, danach der Vergleich mit den Definitionen.
* Frühere Fassungen: § 41a (`LOO40020838`) und § 42 (`LOO40001132`) am 31. Dezember 2023, § 55 (`LOO40001133`) am 27. September 2018.
  § 41a Abs 9 und 11 und § 42 Abs 2 und 5 lauteten gleich; die Stichtage des Modells sind vorsichtig, nicht falsch.
* §§ 57 bis 60, 62 bis 64, 66, 69 bis 74, 86, 90, 90a, 91, 93 bis 104 und die drei Übergangsartikel. Die Übergangsbestimmungen ändern kein
  gerechnetes Ergebnis; §§ 59, 63 und 66 tun es (1.2, 2.2, 2.3).
* Rechtsprechung: Rechtssatzsuche und Volltextsuche (Justiz, VwGH, LVwG). Volltextabfragen zur Einspruchsfrist und zu den Pflegegebühren
  ohne Treffer; die Rechtssatzsuche ‚Krankengeschichte‘ bringt den Fund 1.1.
* Kein `lake build`, kein `#eval`: Die Gegenbeispiele folgen aus den Definitionen und den vorhandenen Sätzen.

## Gesamturteil

Die Fristenrechnung und die Abgangsdeckung tragen. Zu eng gelesen sind die Einsicht nach dem Tod und alles, was für sozialversicherte
Patienten einer Fondskrankenanstalt über den Oö. Gesundheitsfonds läuft.

**Funde: Klasse 1: 2, Klasse 2: 7, Klasse 3: 4, Klasse 4: 7.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `OoeKAG/Patient.lean`, `einsicht`, `einsicht_ohne_vollmacht`, Abschnitt Rechtsprechung | Wer nicht Patient, Bevollmächtigter oder gesetzlicher Vertreter ist, erhält sicher `nein`, also auch Erben und nahe Angehörige eines Verstorbenen. OGH RS0009005 (1 Ob 550/84, 1 Ob 341/99z, 6 Ob 283/01p): »eine Verpflichtung zur Einsicht kann nach Abwägung der Interessen, insbes auch von Persönlichkeitsrechten des Verstorbenen auf Wahrung seiner Geheimsphäre, auch den Erben und nahen Angehörigen gegenüber bestehen.« Der Rechtssatz stützt das auf den Behandlungsvertrag, nicht auf § 21 Abs 7. | Eingabe für ‚Patient verstorben, Erbe oder naher Angehöriger‘ mit Ergebnis `offen`, oder Satz und Docstring ausdrücklich auf den lebenden Patienten beschränken; Rechtssatz in den Kopf (dazu RS0113566). |
| 1.2 | `OoeKAG/Gebuehren.lean`, `ambulanzgebuehr` | Ergibt `some true` für jede ambulante Behandlung außerhalb von § 51 Abs 2. § 53 Abs 3 Satz 2 und §§ 59 Abs 1, 66 Abs 1: Leistungen an im Inland Sozialversicherte mit Anspruch sind in Fondskrankenanstalten über Ambulanz-Gebührenersätze des Oö. Gesundheitsfonds abgegolten. Diese Patienten schulden keine Ambulanzgebühr (Ausnahmen § 59 Abs 1 Z 1 bis 3, § 66 Abs 2). | Eingabe ‚wird über den Gesundheitsfonds abgerechnet‘ als Pflichtfeld, dann `some false`; §§ 59, 66 in den Kopf. |

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `OoeKAG/Patient.lean`, `sonderklasseOhneMehrkosten` | `platzInAllgemeiner = true` ergibt `nein`. Nach § 46 Abs 5 bleibt der schon in die Sonderklasse Aufgenommene ohne Mehrkosten dort, bis der Platzmangel behoben ist **und** sein Zustand die Verlegung zulässt. Ist ein Bett frei, der Kranke aber nicht verlegbar, ist `nein` falsch. | Eingabe `verlegungZulaessig : Wertung` (und ob er schon in der Sonderklasse liegt); Grenzfall ‚Bett frei, nicht verlegbar‘ als Satz. |
| 2.2 | `OoeKAG/Patient.lean`, `aufnahmepflicht` | Fondsanstalt, Anspruch aus der Sozialversicherung und Voraussetzungen `ja` ergeben immer `muss`. § 63 Abs 1a: Außer bei Unabweisbarkeit kann die Aufnahme abgelehnt werden, wenn die Anstalt sonst ihren Versorgungsauftrag für Personen mit Wohnsitz im Inland nicht in angemessener Zeit erfüllen könnte; Abs 1 beschränkt Personen ohne inländischen Wohnsitz, die nicht erlegen oder sicherstellen, auf Unabweisbarkeit. Beides steht außerhalb der „Abs. 1 bis 7“ und fehlt. | Eingabe zum Wohnsitz und zur Ablehnung nach § 63; dann höchstens `offen`. Sonst unter Annahmen und ‚Nicht modelliert‘ ausweisen. |
| 2.3 | `Fragen/KrankenanstaltenOoe.lean`, `ueberstellungstag`; `OoeKAG/Gebuehren.lean`, Kopf, `pflegetage` | ‚das erste rechnet vier Tage‘ liest ein gewöhnlicher Patient als: Ich zahle vier Tage. Für Sozialversicherte werden in Fondsanstalten LKF-Gebührenersätze mit dem Gesundheitsfonds abgerechnet, keine Pflegegebühren (§§ 59, 60, 66 Abs 1; Kostenbeiträge gesondert). | Frage auf einen Selbstzahler stellen (‚Sie sind nicht sozialversichert und zahlen selbst‘); im Kopf sagen, dass die Gebührenregeln die nicht über den Fonds abgerechneten Fälle betreffen. |
| 2.4 | `Fragen/KrankenanstaltenOoe.lean`, `ambulante_aufzeichnung_nach_elf_jahren` | Die Frage nennt kein Spital (‚Sie wurden in Oberösterreich 2014 nur ambulant behandelt‘). Die Antwort ‚Ja‘ gilt nur für Krankenanstalten nach dem Oö. KAG, nicht etwa für eine Ordination. | ‚… in einem oberösterreichischen Spital nur ambulant behandelt‘. |
| 2.5 | `OoeKAG/Betrieb.lean`, `amtsarztNochRechtzeitig` | ‚mindestens einmal in zwei Jahren‘ lässt wie beim Vierteljahr und beim Jahr auch die Lesart ‚je Kalenderzeitraum‘ zu. `apothekerUeberpruefung` und `ambulatoriumUeberpruefung` geben dazwischen `offen`, hier steht einen Tag nach zwei Jahren sicher `nein`. | Wie `ambulatoriumUeberpruefung`: bis zwei Jahre `ja`, nach mehr als vier `nein`, dazwischen `offen`. |
| 2.6 | `OoeKAG/Betrieb.lean`, `untersagungMoeglich` | Nach acht Wochen `nein`. § 89 Abs 2 nennt anders als § 41a Abs 11 keine Folge des Fristablaufs. Die Lesart ist benannt, aber fest verdrahtet, und kein Satz stellt ihr die Gegenlesart gegenüber (`AGENTS.md` 3.2, offene Lesarten). | `offen` nach Fristablauf, oder die Lesart als Eingabe mit Voreinstellung `.offen`. |
| 2.7 | `OoeKAG/Betrieb.lean`, `geschaeftsordnungGenehmigt` | `untersagt = true` ergibt immer `nein`, auch bei einer Untersagung nach den drei Monaten, nach denen die Geschäftsordnung nach § 41a Abs 11 als genehmigt gilt. | Tag der Untersagung als `Option Datum`; eine Untersagung nach Fristablauf ändert die Fiktion nicht. |

## Klasse 3: Fehlende Prüfung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `OoeKAG/Betrieb.lean`, `angenommen` | `angenommen 0 0 true = true`: Bei unzulässiger Enthaltung und zustimmendem Vorsitz ist `ja ≥ 1`; die Beschlussfähigkeit wird nicht geprüft. | `Option Bool` mit `none` bei `vorsitzJa ∧ ja = 0` (ebenso ablehnender Vorsitz mit `nein = 0`); Docstring: setzt Beschlussfähigkeit voraus. |
| 3.2 | `OoeKAG/Betrieb.lean`, `amtsarztNochRechtzeitig`, `apothekerUeberpruefung`, `ambulatoriumUeberpruefung` | `heute` vor der letzten Überprüfung ergibt `ja`. | `offen`, mit Satz. |
| 3.3 | `OoeKAG/Betrieb.lean`, `deckung`; `Fragen`, `kleines_haus_bekommt_vorzug` | Die Antwort ‚Das Gesetz deckt bei jedem Haus zuerst 63 Prozent‘ und Annahme (1) (n Runden genügen) sind nur an Beispielen gezeigt; bewiesen ist allein die Obergrenze. | Sätze ‚jeder Beitrag ≥ `vorzug`‘ und, bei positiven Pflegetagen, ‚Summe = `landesbeitrag`‘. |
| 3.4 | `OoeKAG/Betrieb.lean`, `anzeigeRechtzeitig`, `untersagungMoeglich` | Für Fristen aus dem Frühjahr 2020 rechnen beide ohne die COVID-19-Sonderregeln für Verwaltungsverfahren; nur `Gebuehren.lean` nennt diese Grenze. Ob §§ 1 und 2 COVID-19-VwBG diese Fristen erfassen, wurde nicht geprüft. | Im Kopf ausweisen oder für das Fenster `offen`. |

## Klasse 4: Text

| Nr. | Datei, Stelle | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `Gebuehren.lean`, ‚Nicht modelliert‘ | ‚Die Zahlung der Unterhaltsbeträge an die Sozialhilfe (§ 62 Abs 2)‘: § 62 Abs 2 regelt die Mindesthöhe der Pflegegebühren nicht von Gebietskörperschaften verwalteter Anstalten. | Berichtigen. |
| 4.2 | `Gebuehren.lean`, ‚Stichtage‘ | ‚Davor geben die Funktionen `offen` oder `none`‘ trifft auf `imEntbindungspauschale`, `verrechnetePersonen`, `begleitgebuehrZulaessig` und `endgueltig` nicht zu. | Einschränken. |
| 4.3 | `Patient.lean`, `Vorzeitig` | ‚nur mit Belehrung … und Niederschrift‘: § 48 Abs 4 Satz 1 ordnet beides an, nennt aber keine Folge für die Entlassung. | ‚mit Belehrung und Niederschrift‘. |
| 4.4 | `Betrieb.lean`, `gemeinde_vor_abschlag`; `Gebuehren.lean`, `vor_fristablauf_nie_endgueltig` | Entfalten nur die Definition, ohne das im Docstring zu sagen. | Als solche ausweisen. |
| 4.5 | `Betrieb.lean`, Befunde | ‚erhält das kleine 740 000 statt 674 000‘ ohne Einheit; gemeint sind Cent. | ‚7 400 statt 6 740 Euro‘. |
| 4.6 | `Betrieb.lean`, `verlaengerungMoeglich` | Ohne Antrag lautet das Ergebnis `nein` zu ‚noch möglich‘, obwohl der Antrag noch gestellt werden kann. | Docstring: ‚Ist zu verlängern?‘. |
| 4.7 | `Gebuehren.lean`, `einspruchRechtzeitig` | Ob `eingebracht` das Absenden oder das Einlangen ist, steht nirgends. | Als Annahme nennen (Einlangen). |

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 | `einsicht` hat die Eingabe `nachTodNahestehend` (dort `offen`), RS0009005 steht im Kopf; `einsicht_ohne_vollmacht` spricht vom lebenden Patienten. |
| 1.2 | `ambulanzgebuehr` hat die Eingabe `ueberFonds` (§ 53 Abs 3 Satz 2). |
| 2.1 | `sonderklasseOhneMehrkosten`: Verlegbarkeit und „liegt schon dort“ als Eingaben. |
| 2.2 | `aufnahmepflicht`: Eingabe `ablehnungNach63`. |
| 2.3 | Frage auf Selbstzahler gestellt; Hinweis im Kopf. |
| 2.4 | Frage nennt das Spital. |
| 2.5 | `amtsarztNochRechtzeitig`: zwischen zwei und vier Jahren `offen`. |
| 2.6 | `untersagungMoeglich`: nach Fristablauf `offen`. |
| 2.7 | `geschaeftsordnungGenehmigt` nimmt den Tag der Untersagung. |
| 3.1 | `angenommen` gibt `none` bei unmöglicher Angabe; Beschlussfähigkeit ist als Voraussetzung genannt. |
| 3.2 | Überprüfung vor der letzten: `offen`. |
| 3.3 | Kein allgemeiner Satz bewiesen; die Antwort spricht nur vom gerechneten Beispiel und vom Wortlaut. |
| 3.4 | Im Kopf genannt. |
| 4.1, 4.2, 4.4 bis 4.7 | Texte berichtigt. |
| 4.3 | Der Ausgang heißt „mit Belehrung und Niederschrift“; er sagt nichts über die Folge eines Fehlens. |
