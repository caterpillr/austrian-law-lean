# Zweites Review p0101-8: Burgenländisches Forstausführungsgesetz (1. 1. 2027)

Methode: semantische-pruefung; erst die sieben Fragen allein aus dem Text beantwortet (alle gleich wie das Modell, Frage 2 offen),
dann die vier Module und die Fragendatei. Nichts gebaut, kein RIS-Abruf.
Ergebnis: Klasse 1: 0. Klasse 2: 2. Klasse 3: 5.
Ohne Fund: 1 ha, 50 m, mehr als 20 m, 3 m, zwei Drittel, 42 Tage, 31. 12., Strafsätze und Zuordnung des § 23, Kalenderbeispiele,
§ 25 Abs 2 Z 2. Die Funde aus dem Review p0101-7 sind behoben (bei Fund 9 bleibt `none` mit Begründung im Kopf).

## Klasse 2

1. `AustrianLawLean/BgldForstAusfG/Errichtung.lean:88` (`stellungnahmeRechtzeitig`).
   Text, § 3 Abs 1 Satz 2: „Auf die Errichtung von Windschutzanlagen als gemeinsame Anlagen im Zuge agrarischer Operationen finden die
   Bestimmungen dieses Abschnittes keine Anwendung.“ § 5 steht in diesem Abschnitt.
   Modell: `antragsberechtigung` gibt dafür `abschnittNichtAnwendbar`; `stellungnahmeRechtzeitig` im selben Modul fragt nicht danach und
   antwortet `ja`/`nein` nach § 5. Keine Annahme nennt das.
   Kleinste Korrektur: im Docstring und unter „Annahmen“ sagen, dass die Funktion nur Anlagen außerhalb agrarischer Operationen
   betrifft (oder Eingabe `agrarischeOperation` mit `none`).

2. `AustrianLawLean/Fragen/WaldWeideBgldKrnt.lean:49-51` (`frage_bgld_auflassung_strafe`).
   Text, § 11: „Eine Windschutzanlage kann aufgelassen werden, wenn … und für die Windschutzanlage eine Rodungsbewilligung (§ 17
   Forstgesetz 1975) erteilt wurde.“
   Modell: Die Antwort „Nein“ (ohne Rodungsbewilligung) ist richtig, der Satz beweist aber nur den Strafrahmen zum bereits gesetzten
   Tatbestand `auflassung`. § 11 ist nirgends abgebildet und steht in keinem Abschnitt „Nicht modelliert“ der Module.
   Kleinste Korrektur: im Docstring der Frage sagen, dass das „Nein“ aus dem Text des § 11 stammt und der Satz nur die Strafe zeigt,
   und § 11 (Voraussetzungen) in `Strafe.lean` unter „Nicht modelliert“ aufnehmen; oder `auflassungZulaessig` mit Satz ergänzen.

## Klasse 3

3. `Windschutz.lean:24`: „§ 10 ist eine Pflicht des materiellen Rechts, deren Ende immer der 31. Dezember ist.“ Das widerspricht der
   nächsten Annahme (Verschiebung offen) und `wiederbewaldung_wochenende`. Nebensatz streichen.
4. `Windschutz.lean:73`: Die Klammer „(damit auch keine Tage vor 2000 …)“ gehört zum Satz über `none` davor, nicht zum Postlauf.
5. `Windschutz.lean:40-43`: „nach dem Freitag davor bis zum Sonntag `offen`“ und „auf einen Sonntag“ gelten auch für Samstag und
   Feiertage; bei Samstag reicht `offen` nur bis Samstag. Besser: „nach dem vorangehenden Werktag bis zum 42. Tag“ bzw. „auf einen
   freien Tag“.
6. `Errichtung.lean` „Nicht modelliert“ und Tags: §§ 6 bis 8 (Voraussetzungen der Bewilligung, Beginn erst nach Rechtskraft,
   Übergang des Nutzungsrechts) fehlen in den Modulen ganz; nur das Prüfblatt nennt sie, mit knappem Grund. Eine Zeile ergänzen.
7. `Fragen/WaldWeideBgldKrnt.lean:38`: „Ab mehr als 20 Metern“ ist doppelt; „Bei mehr als 20 Metern“.

## Erledigung

1. Ausgewiesen im Docstring von `stellungnahmeRechtzeitig` (§ 3 Abs 1 Satz 2).
2. Ausgewiesen: Das Nein folgt aus § 11; § 11 unter „Nicht modelliert“.
3., 4., 5., 6., 7. Behoben.
