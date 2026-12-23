# Semantische Prüfung: StRegG § 7 und § 8 Abs 4 (PR register-straf-schiff), 23. 12. 2026

Geprüft: `AustrianLawLean/StRegG/Mitteilungen.lean`, `AustrianLawLean/Fragen/Register.lean`, Prüfblatt. Nur gelesen, nicht
gebaut, kein RIS-Abruf. Text: `.ris-cache/` (§§ 2, 7, 8) und die gespeicherte Gesamtfassung. Keine Rechtsauskunft.

## Blinde Antworten (vor dem Lesen des Lean-Codes)

* **Q1** (keine Entscheidung nach lit a, e, f, i, j, l mitgeteilt): Ja, die LPD Wien hat das zuständige Gericht zu benachrichtigen (§ 7).
* **Q2** (endgültige Nachsicht, lit f, schon mitgeteilt): Nein, sofern sie dieselbe bedingte Verurteilung betrifft. Für eine
  andere Verurteilung lässt der Wortlaut die Frage offen.
* **Q3** (ausländische Verurteilung, mehr als sechs Monate, nicht vom Antragsteller zu vertreten): Ja, Vermerk bis zur
  rechtskräftigen Entscheidung, Verständigung des Antragstellers; nicht bei Einträgen nach § 2 Abs 1 Z 9.
* **Q4** (inländische Verurteilung): Nein, § 8 Abs 4 erfasst sie nicht.
* **Fälle gegen die Erwartung:**
  1. Abs 4 nennt „Entscheidung, Verfügung oder Mitteilung“, anders als Abs 1 aber nicht die Entschließung des Bundespräsidenten.
  2. Eine inländische Entscheidung zu einer ausländischen Verurteilung ist erfasst, eine ausländische Entscheidung zu einer
     inländischen Verurteilung nach dem Wortlaut nicht.
  3. Abs 4 sagt „kann … nicht … entschieden werden“: Das kann schon vor Ablauf der sechs Monate feststehen, und vorher folgt
     aus der bloßen Anhängigkeit nichts.
  4. § 7: Widerruf (lit e) mitgeteilt, später bedingte Entlassung, dann neue Verurteilung. Nach dem Buchstaben keine
     Benachrichtigung, obwohl ein Widerruf nach lit i noch in Betracht käme.

Q1 bis Q4 stimmen mit dem Modell und den vier Fragen überein.

## Befunde

### Klasse 1

1. **`vermerkPflicht`, Parameter `innerhalbSechsMonaten`.** Der Docstring definiert ihn als Tatsache „die Entscheidung ist
   innerhalb von sechs Monaten nach dem Einlangen ergangen“. Bei einem gestern eingelangten, unentschiedenen Antrag ist diese
   Tatsache falsch; `vermerkPflicht true .ja false true` ergibt `.ja`. Das Gesetz verlangt aber, dass über den Antrag „nicht
   innerhalb von sechs Monaten nach dem Einlangen entschieden werden“ kann. Weder der Ablauf der Frist noch die Unmöglichkeit
   ist eine Eingabe. Außerdem legt „ergangen“ still fest, dass eine nicht rechtskräftige Entscheidung innerhalb der Frist den
   Vermerk ausschließt; `anhaengig` stellt dagegen auf die Rechtskraft ab. Vorschlag: Eingabe „kann nicht innerhalb von sechs
   Monaten entschieden werden“ (Frist abgelaufen ohne Entscheidung oder absehbar), die Lesart zu „entschieden“ nennen oder
   offen lassen, Docstring, Kopf und `frage_vermerk_ausland_verzoegert` nachziehen.

### Klasse 2

2. **`frage_nachsicht_schon_mitgeteilt`** nennt die Annahme nicht, dass die Nachsicht dieselbe bedingte Verurteilung betrifft.
   Der Modulkopf führt den anderen Fall als offen, und der Kopf von `Fragen/Register.lean` sagt „Die Annahmen stehen in jeder
   Frage“. Dieselbe Annahme fehlt im Eintrag in `site/befunde.md`.
3. **`benachrichtigungPflicht`, derselbe Vorgang:** Auch mit der Annahme „betreffende Verurteilung“ entscheidet das Modell den
   Fall 4 oben (lit e mitgeteilt, spätere bedingte Entlassung) fest mit `false`. Das folgt dem Buchstaben, steht aber
   gegen „das für die in Betracht kommende Entscheidung zuständige … Gericht“. Weder genannt noch an einem Beispiel gezeigt.
   Vorschlag: unter „Nicht modelliert“ als Lesart mit Gegenlesart nennen.
4. **`ausschliessend` ist durch die Sätze des Moduls nicht festgelegt** (durch Lesen, nicht mit Mutationslauf). Im Modul binden
   nur a (Beispiel), l (`ausschliessend_beendet`) und b (`bewaehrungshelfer_schliesst_nicht_aus`); f bindet nur die Frage.
   Fällt e, i oder j aus der Liste oder kommt c, d, g, h, k, m oder n dazu, bricht kein Satz.
   `nicht_ausschliessend_erlaubt_nicht` und `ausschliessend_beendet_allgemein` setzen `ausschliessend x` voraus. Vorschlag:
   `ausschliessend x = true ↔ x ∈ [.a, .e, .f, .i, .j, .l]` beweisen.
5. **`frage_vermerk_ausland_verzoegert`** sagt „der Antragsteller hat die Verzögerung nicht verursacht“. Das Gesetz verlangt
   Gründe, „die nicht vom Antragsteller zu vertreten sind“; Verursachen und Vertretenmüssen sind nicht dasselbe.

### Klasse 3

6. Entschließung des Bundespräsidenten (Fall 1 oben): weder unter „Nicht modelliert“ noch bei `auslaendisch` genannt. Der
   Docstring nennt zudem nur „Entscheidung“, nicht „Verfügung oder Mitteilung“.
7. Kopf, „Geltungsbeginn“: Zu § 2 Abs 1 Z 4 nur BGBl. I Nr. 142/2009; § 14 Abs 12 nennt Z 4 auch für BGBl. I Nr. 161/2013.
   Dass die gelesene Fassung von § 2 (`NOR40270695`) seit 1. 11. 2025 gilt (BGBl. I Nr. 65/2025, geändert Z 3, 8, 9, nicht
   Z 4), steht nicht da. Unter „Nicht modelliert“ steht, die Novelle nenne „in § 3a, § 9 Abs 3 …“ einen Tag; den Tag nennt
   § 14 Abs 17 für diese Bestimmungen.
8. „Rechtsprechung“: VwGH 2006/05/0076 hat nicht „denselben Wortlaut“; der Rechtssatz zu 2011/01/0186 vermerkt „hier ohne den
   letzten Satz“.
9. „Nicht modelliert“: „in Z 4 vorgesehen“ steht in „…“, ist aber kein Wortlaut der Norm (Hausstil: ‚…‘).
10. `nicht_ausschliessend_erlaubt_nicht`: Der Name sagt nicht, was bewiesen ist (die Pflicht besteht), und der Satz gilt nur
    für einelementige Listen; der Befund „Die übrigen Buchstaben beenden sie nicht“ ist allgemeiner.
11. Das Paket hat keinen Rechtsprechungssatz (`AGENTS.md`, Mindestumfang). Die Suche ergab keinen passenden; das sollte so
    dastehen.

## Prüfblatt

Drei Zeilen „ohne Wirkung“ nachgelesen:

* **§§ 3 bis 6:** Ergebnis trifft zu. Die Begründung „woher Mitteilungen kommen“ passt nicht zu § 6: Dort benachrichtigt die
  LPD selbst die Gerichte vom Ableben. Für §§ 7 und 8 Abs 4 folgt daraus nichts.
* **§§ 9 bis 11a:** trifft zu. In der Gesamtfassung kommt ein Vermerk eines anhängigen Verfahrens nur in § 8 Abs 4 vor.
* **§§ 13 bis 13d:** trifft zu. Die Nachsicht nach § 13b Abs 1 tritt kraft Gesetzes ein und ist keine Entschließung oder
  Entscheidung nach § 2 Abs 1 Z 4 lit f.

Zeile Rechtsprechung § 8: Die gespeicherte Liste seit 2015 hat drei Treffer (Ra 2026/04/0101, Ro 2018/01/0001,
Ro 2014/10/0110), die Gesamtliste 29. In den gespeicherten Texten dieser drei geht es nicht um § 8 StRegG. Der Rechtssatz
2011/01/0186 und sein Stammrechtssatz 2006/05/0076 betreffen den Umfang des Verfahrens, nicht Abs 4; auch sonst fand sich
in den gespeicherten Texten nichts zum Vermerk. „nichts zu Abs 4“ gilt nur für die gespeicherten Texte, nicht für alle
29 Treffer. Die beiden genannten Entscheidungen stammen nicht aus den drei Treffern seit 2015.

## Ohne Befund

Die Wortlaut-Zitate des Kopfs (§ 7, § 8 Abs 4 samt Satz 2, § 2 Abs 1 Z 4 a, e, f, i, j, l) stimmen mit dem Text. Die
Angaben zum Inkrafttreten (§ 7: 1. 1. 2014, § 14 Abs 12; § 8 Abs 4: 27. 4. 2012, § 14 Abs 10) stimmen. Die Liste in
`ausschliessend` ist richtig. `mehr_mitteilung_nie_mehr_pflicht` und die `vermerk_…_nein`-Sätze halten, was Name und
Docstring sagen.

## Erledigung

Der Satz `nicht_ausschliessend_erlaubt_nicht` heißt jetzt `ohne_ausschliessende_pflicht`.

| Befund | Erledigung |
| --- | --- |
| Klasse 1, `vermerkPflicht` | Eingabe heißt `innerhalbEntscheidbar` und fragt, ob innerhalb von sechs Monaten entschieden werden kann; Docstring, Kopf und Fragen nennen den Wortlaut. |
| Annahme ‚dieselbe Verurteilung‘ | in Frage und Befund aufgenommen. |
| § 7, lit e vor späterer Entlassung | Lesart unter ‚Nicht modelliert‘ genannt. |
| Liste nicht festgehalten | `ausschliessend_gdw`. |
| ‚nicht verursacht‘ | durch ‚nicht zu vertreten‘ ersetzt. |
| Entschließungen in § 8 Abs 4, Docstring | genannt; Docstring ergänzt. |
| Fassungsangaben im Kopf | § 2 (BGBl. I Nr. 65/2025, 161/2013) und § 14 Abs 17 ergänzt. |
| VwGH 2006/05/0076 | Verhältnis der beiden Rechtssätze berichtigt. |
| Anführungszeichen ‚in Z 4 vorgesehen‘ | berichtigt. |
| Sätze zu § 7 (Allgemeinheit, Namen) | `ohne_ausschliessende_pflicht`, `mehr_mitteilung_nie_mehr_pflicht` für Teillisten, Einzelbeispiel als `example`. |
| Entfaltende Sätze | als ‚ausgewiesen‘ gekennzeichnet, nicht mehr in der Modultabelle. |
| `vermerk_sonst_wertung` | ergänzt. |
| Kein Rechtsprechungssatz | offen: die gefundene Rechtsprechung betrifft den nicht abgebildeten Umfang des Verfahrens nach § 8; im Kopf genannt. |
