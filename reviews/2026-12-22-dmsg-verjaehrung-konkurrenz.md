# Review: Denkmalschutzgesetz § 37, Verjährung (Abs 9) und Zusammentreffen der Verbote des § 10

Gutachter: Claude. Geprüft: `AustrianLawLean/DMSG/Strafen.lean`, `AustrianLawLean/Fragen/Denkmalschutz.lean` gegen den Wortlaut von § 37 DMSG
(`NOR40261044`), § 22 VStG (`NOR40147707`), die Rechtssätze des VwGH zu `DMSG §37` und `VStG §22 Abs2` und gegen `VStG/Verjaehrung.lean`.
Kein Lake-Lauf; die Wochentage der Grenzfälle sind nachgerechnet und stimmen.

## Ergebnis der Kernpunkte

* Zitat des § 37 Abs 9 und Auszug aus § 22 Abs 2 VStG stimmen mit dem Wortlaut überein; ebenso das Zitat zur Konsumtion (»…«, ausdrücklich
  nicht zum DMSG).
* Grenzen: Am letzten Tag der Jahresfrist, der Dreijahresfrist und der fünf Jahre ist noch nicht verjährt; richtig.
* Beginn nach Abs 9 (`beginnAbs9`): der spätere Tag von Kenntnis und Ausforschung, frühestens die Beendigung; fehlt eines, läuft nichts.
* Höchstfrist: Die Lesart (sie begrenzt auch das Straferkenntnis) steht im Kopf. Im Band zwischen `ende` und
  `verschiebe (ende + nichtEingerechnet)` gibt der Code eine bereits eingetretene Verjährung nach § 31 VStG zurück, sonst `offen`; das ist
  sachlich richtig.
* Verfolgungshandlungen zwischen Beendigung und Fristbeginn wahren die Jahresfrist: als Lesart ausgewiesen.
* Zusammentreffen (§ 37 Abs 3 Z 2 und Abs 4 Z 5): ehrlich offen (`geraetGesondert`, Voreinstellung `.offen`).

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine.

## Klasse 2: sachliche Widersprüche

Keine.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

**3.1 `Strafen.lean`, Befunde, „Verjährung nach Abs 9“.** „Nach fünf Jahren ab Beendigung ist jedenfalls Schluss (`hoechstfrist_endgueltig`,
`hoechstfrist_bleibt`).“ Das beweisen die Sätze nicht: Abgelaufen ist erst nach `verschiebe k … (hoechstfristEnde b + n)`. Gegenbeispiele aus
den eigenen Sätzen: `abs9_spaeter_als_vstg` gibt am 2. und 3. 6. 2030 `offen`, `abs9_grenzen` am 4. 6. 2030 (mit 30 Tagen) `offen`.
Vorschlag: „Nach dem spätesten in Betracht kommenden Ende (nicht eingerechnete Zeiten, dann Verschiebung) ist jedenfalls Schluss; davor, ab
dem Tag nach den rechnerischen fünf Jahren, ist das Ergebnis offen, soweit nicht schon § 31 VStG greift.“

**3.2 `verjaehrungAbs9`, Parameter `nichtEingerechnet`.** Dieselbe Zahl verlängert die Dreijahresfrist (läuft ab `beginnAbs9`) und die
Höchstfrist (läuft ab Beendigung). Tage, die vor dem Beginn nach Abs 9 liegen (etwa ein Verfahren der Staatsanwaltschaft vor der Kenntnis des
Bundesdenkmalamtes, § 31 Abs 2 Z 2 VStG), können in eine noch nicht laufende Frist nicht „nicht eingerechnet“ werden, werden aber an die drei
Jahre angehängt. Beispiel: beendet 1. 6. 2025, Kenntnis und Ausforschung 2. 3. 2026, 30 Verfahrenstage im Jahr 2025, Straferkenntnis
3. 3. 2029 (rechtzeitige Verfolgungshandlung): `nichtVerjaehrt`, richtig wäre `strafbarkeitsverjaehrt`. Vorschlag: zwei Eingaben (Tage seit dem
Beginn nach Abs 9 für die drei Jahre, Tage seit der Beendigung für die offene Lesart der Höchstfrist) oder im Docstring und unter den Lesarten
die Voraussetzung nennen, dass alle Tage nach dem Beginn liegen.

**3.3 `Fragen/Denkmalschutz.lean`, `frage_denkmal_verjaehrung`.** Gefragt ist „nach einem Jahr verjährt?“, der Satz prüft nur den 31. 5. 2030,
und dieser Tag des Straferkenntnisses fehlt in den „Annahmen“. Das „Nein“ hängt außerdem an ihm: ab dem 2. 6. 2030 ist das Ergebnis `offen`,
ab dem 4. 6. 2030 abgelaufen. Vorschlag: den Tag in die Annahmen aufnehmen und zusätzlich einen Tag kurz nach Ablauf eines Jahres seit der
Tat prüfen (etwa 2. 6. 2026: `nichtVerjaehrt`).

## Klasse 4: kleinere Unschärfen

**4.1** `site/module.md` ist nicht neu erzeugt (Zeile `-- Modultabelle` geändert); `python3 tools/module_erzeugen.py --pruefen` meldet FEHLER,
das Gate scheitert damit. Nachholen.

**4.2** `stand/VStG-10005770.json`, § 22: `AustrianLawLean/DMSG/Strafen.lean` fehlt unter `dateien`, obwohl der Kopf `NOR40147707` zitiert.

**4.3** Kopf, „Rechtsprechung“: Der alte Satz „zu § 37 wurde nicht eigens abgefragt, keine Rechtsprechung verwendet“ steht neben der neuen
Abfrage `"DMSG §37"`. Auf den Stand vom 5. 12. 2026 einschränken oder streichen.

**4.4** Lesarten und Docstring von `Verjaehrung.offen`: „spätesten dieser beiden Enden“ bzw. „mit Verschiebung oder mit nicht eingerechneten
Zeiten“. Der Code rechnet beides zusammen (`verschiebe (ende + n)`), das kann später liegen als jedes der beiden allein. Außerdem ist im Band
nicht immer „das Ergebnis offen“: eine eingetretene Verjährung nach § 31 VStG geht vor.

**4.5** `geraetGesondert` gibt `.ja` ohne Eingabe zum Vorsatz (§ 37 Abs 3 und 4: „Wer vorsätzlich“); nur die Frage nennt die Annahme. Im
Docstring ergänzen.

**4.6** `abs9_grenzen`: Die obere Grenze mit 30 Tagen ist nur einseitig geprüft (2. 7. 2030 abgelaufen, der 1. 7. 2030 als letzter `offen`
fehlt).

**4.7** `CORRECTIONS.md`: Die frühere Aussage (nach 60 Monaten ausgeschlossen, `verfolgbarNachAbs9`) ist jetzt eine geschärfte Lesart (Band
`offen`); eine kurze Zeile wäre angebracht.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 3.1 | Befund in `DMSG/Strafen.lean` nennt jetzt nicht eingerechnete Tage und Verschiebung als Lesart. |
| 3.2 | `verjaehrungAbs9` hat zwei Eingaben (`gehemmtVorBeginn`, `gehemmtAbBeginn`); nur die zweite verlängert die drei Jahre. Beispiel dazu in `abs9_dreijahresfrist`. |
| 3.3 | `frage_denkmal_verjaehrung` prüft auch den 2. Juni 2026 und nennt beide Tage in den Annahmen. |
| 4.1 | `site/module.md` mit `tools/module_erzeugen.py` neu erzeugt. |
| 4.2 | `DMSG/Strafen.lean` bei VStG § 22 in `stand/` eingetragen. |
| 4.3 | Satz im Kopfabschnitt Rechtsprechung berichtigt. |
| 4.4 | Kopf und Docstring beschreiben das offene Band wie der Code (beide Verlängerungen zusammen, Vorrang abgelaufener Fristen). |
| 4.5 | Docstring von `geraetGesondert` nennt, dass den Vorsatz `rahmen` prüft. |
| 4.6 | 1. Juli 2030 in `abs9_grenzen` ergänzt. |
| 4.7 | Zeile in `CORRECTIONS.md`. |
