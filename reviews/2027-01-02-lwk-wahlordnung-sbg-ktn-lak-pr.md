# Review: Salzburger Landwirtschaftskammer-Wahlordnung 2024 und Kärntner Landarbeiterkammerwahlordnung

Stand: 2. Jänner 2027. Geprüft: `SbgLWKWO/Wahlrecht.lean`, `SbgLWKWO/Fristen.lean`, `KtnLAKWO/Wahlrecht.lean`,
`KtnLAKWO/Fristen.lean`, `Fragen/WahlkammernSbgKtnLak.lean` und die Befundzeile in `site/beitraege/befunde/APneu.md`, gegen
den Wortlaut beider Wahlordnungen und §§ 4, 27 und 28 des Salzburger Landwirtschaftskammergesetzes 2000 (LWK-G). Nicht neu gebaut.

## Klasse 1: falsches Ergebnis

### 1. Bezirkswahlvorschlag: das Mitglied der Bezirksbauernkammer fehlt

`SbgLWKWO.Wahlrecht.unterschriftenAusreichend` und der Dateikopf.

§ 20 Abs 2 Satz 2 endet so: „bei den Bezirkswahlvorschlägen genügt auch die Unterschrift eines gewählten Mitgliedes der
betreffenden Bezirksbauernkammer.“ Das Modell kennt nur das gewählte Mitglied der Vollversammlung der Landwirtschaftskammer
(Docstring; das Zitat im Dateikopf bricht vor diesem Halbsatz ab). Ein Bezirkswahlvorschlag ohne Unterschriften von
Wahlberechtigten, aber mit der eines gewählten Mitglieds der betreffenden Bezirksbauernkammer, ergibt
`unterschriftenAusreichend false 0 false = false`. Richtig ist `true`.

Vorschlag: zweite Eingabe `mitgliedBezirksbauernkammer`, die nur bei `landesebene = false` zählt; Beispiele für beide Ebenen,
Zitat ergänzen.

### 2. Frage zum Wahlalter 16 und `wahlberechtigt`: Sechs-Monats-Bedingung fehlt

`Fragen.sbg_frage_wahlalter_16`, `SbgLWKWO.Wahlrecht.wahlberechtigt` und `wahlberechtigtNatuerlich`.

§ 13 Abs 2 Satz 2 (gleich § 27 Abs 2 LWK-G): Für Mitglieder nach § 4 Z 3 lit b LWK-G muss die Pflichtversicherung, die die
Mitgliedschaft begründet, mindestens sechs Monate durchgehend vor dem Stichtag bestehen. § 4 Z 3 lit b erfasst unter anderem
mitarbeitende Kinder, also gerade den typischen Fall einer 16-jährigen Person in der Kammer. Die Frage sagt „wenn Sie zur Kammer
gehören?“ und antwortet „Ja. Das Alter reicht“. Wer seit drei Monaten als Kind am Hof pflichtversichert ist, gehört zur Kammer,
wird am Wahltag 16 und ist nicht wahlberechtigt. Die Funktion liefert auch dafür `some true`. Der Dateikopf nennt die Lücke
(„nicht modelliert“), die Frage und der Docstring nicht.

Nebenbei: `KtnLAKWO.Wahlrecht.wahlberechtigt` hat die Kammerzugehörigkeit als Eingabe, die Salzburger Funktion nicht und liefert
`some true` auch für Nichtmitglieder.

Vorschlag: Eingaben `kammerzugehoerig` und für § 13 Abs 2 Satz 2 (Mitglied nach Z 3 lit b, sechs Monate erfüllt) ergänzen;
Antwort der Frage um die Bedingung ergänzen. Die Aussage „§ 4 LWK-G ist nicht in diesem Text, also nicht gelesen“ durch das
Gelesene ersetzen.

### 3. Frage zu 49 Unterschriften

`Fragen.sbg_frage_unterschriften_49`.

Die Frage nennt nur „49 Unterschriften“ und fragt „Genügt das?“, die Antwort ist „Nein“. Der Satz setzt
`mitgliedUnterschrieben = false`. Nach § 20 Abs 2 Satz 2 ersetzt die Unterschrift eines gewählten Mitglieds der
Vollversammlung die Unterschriften der Wahlberechtigten; ist unter den 49 eine solche, genügt es.

Vorschlag wie bei der Kärntner Frage: „… 49 Unterschriften von Wahlberechtigten und keine eines gewählten Mitglieds der
Vollversammlung“, und die Ausnahme in der Antwort nennen.

## Klasse 2: Quelle falsch wiedergegeben

### 4. Kärnten: die Zählung der Wochen steht im Text

`KtnLAKWO/Fristen.lean`, Abschnitt „Zählweise“.

Dort steht, das Einsichtsende sei Eingabe, „weil die Zählung der Einsichtswochen im Text nicht festgelegt ist“. § 31 Abs 2
legt sie fest: „Nach Wochen bestimmte Fristen enden mit dem Ablauf desjenigen Tages der letzten Woche, der durch seine Benennung
dem Tag entspricht, an dem die Frist begonnen hat.“ Satz 1 regelt ebenso die Tagesfristen (Ereignistag zählt nicht), was der
Abschnitt als bloße Annahme führt. Bei Auflage ab Donnerstag, 1. April 2027, endet die Frist nach dem Wortlaut am Donnerstag,
15. April 2027.

Vorschlag: § 31 Abs 2 zitieren, die Begründung streichen und das Einsichtsende aus dem ersten Auflagetag rechnen (oder nur
sagen, dass das Modell es nicht rechnet).

## Klasse 4: kleinere Unschärfen

5. Dateiköpfe: „Für Wahltage und Stichtage davor antwortet jede Funktion mit `none`“ (`SbgLWKWO/Wahlrecht.lean`) trifft
   `stichtagRechtens` und `wahltagRechtens` nicht; sie liefern `Bool` ohne Datumsprüfung. Ebenso „antwortet jede Funktion“ in
   `KtnLAKWO/Fristen.lean` (`stichtagNichtVorAusschreibung`, `berichtigungRechtzeitig`).
6. `KtnLAKWO.Wahlrecht.unterstuetzungAusreichend`: Der Docstring verweist für die offene Frage, ob Mitglieder in den 20
   mitzählen, auf den Dateikopf; dort steht sie nicht.
7. `SbgLWKWO/Wahlrecht.lean`, „Zählweise“: „Die Zahl der Wahlberechtigten am Stichtag“ ist keine Eingabe irgendeiner Funktion.
8. `SbgLWKWO.Fristen.verlangenFruehzeitig`: § 16 Abs 2 sagt „spätestens am ersten Tag der Auflage“, der Docstring „am ersten
   Tag“.

## Ohne Befund

* Tage vor und nach dem Wahltag (§§ 20, 24, 25), Fristen nach Stichtag (§§ 15, 16), Einspruch, Beschwerde, §§ 51, 52, 54;
  Kärnten §§ 11, 15, 17, 18, 19, 28: Zahlen und Richtungen stimmen mit dem Text, Uhrzeiten eingeschlossen.
* Keine Verschiebung von Fristenden: § 55 Abs 2 (Salzburg), § 31 (Kärnten). Die Befundzeile deckt sich mit den Sätzen.
* Wahlzahl 28, 10 bis 15 je Bezirk und 21 mit Los bei Gleichstand.
* Stichproben Rechtsprechung: Rechtssätze zu § 27 LWK-G beim VfGH abgefragt, kein Treffer.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, Bezirksbauernkammer | Eingabe `mitgliedBezirksbauernkammer` (nur Bezirksebene), Zitat vervollständigt, Beispiele. |
| 2, Sechs-Monats-Bedingung, Kammerzugehörigkeit | Zwei Eingaben in `wahlberechtigt`, Zitat § 13 Abs 2 Satz 2, Frage und Antwort nennen die Bedingung. |
| 3, Frage zu 49 Unterschriften | Frage schließt die Ersatzunterschrift aus. |
| 4, § 31 Abs 2 | Kopf nennt § 31 Abs 2; das Ende der Einsicht bleibt Eingabe. |
| 5 bis 8 | Köpfe und Docstrings berichtigt. |

## Nachtrag: letzter Tag der Einsicht (Schlussprüfung, 2. Jänner 2027)

`KtnLAKWO.Fristen.berichtigungRechtzeitig` und `SbgLWKWO.Fristen.einspruchInEinsicht` antworteten für den ganzen letzten Tag der
Einsicht mit „rechtzeitig“. Beide Wahlordnungen legen das Verzeichnis nur während der Amtsstunden auf (K-LAKWO § 11 Abs 1, Salzburg § 15
Abs 1), und das LVwG Kärnten hat zur Landwirtschaftskammer-Wahlordnung einen Antrag nach dem Ende der kundgemachten Einsichtszeit als
verspätet behandelt (KLVwG-2091/4/2016). Geändert: Am letzten Tag entscheidet die Eingabe `inEinsichtszeit`; die Entscheidung steht als
Analogie in den Köpfen, je ein Satz deckt den Tag davor, den letzten und den folgenden Tag ab.

Dazu im Kopf von `KtnLAKWO.Wahlrecht`: Die Ausschreibung nennt keinen Wahltag, der „Tag der Wahl“ ist eine Eingabe. Die Stelle zur
Neubewertung in `NOeFLG.Bewertung` (Befunde) war sprachlich verdreht und ist berichtigt.
