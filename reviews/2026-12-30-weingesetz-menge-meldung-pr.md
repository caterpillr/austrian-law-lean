# Review vor dem PR: WeinG 2009 § 23 und § 29 (30. 12. 2026)

Gegen den Gesamttext (abgerufen 30. 12. 2026), die gespeicherten Reader-Seiten und Entscheidungen geprüft; keine RIS-Abfrage, keine
Websuche, kein Build. Eigene Antworten vor dem Code: 9 500 kg vor der Umstellung: Nein nur ohne Verordnung nach Abs 2; nach der
Umstellung: Ja; genau 3 000 Liter: Frist 15. 12. nicht angeordnet, Pflicht und Frist für kleinere Erzeuger aber unklar (offen);
16. 8. 2027: offen, sofern mehr als 3 000 Liter.

**Bestätigt:** Vergleiche und Kreuzmultiplikation in `pruefen`; `mehrAlsSchwelle` streng; Fristen einschließlich; 15. 8. 2026 (Samstag),
15. 8. 2027 (Sonntag), 16. 12. 2026 (Mittwoch); 9 000 / 6 750 und 10 000 / 7 500; Fassungsbeginn 14. 6. 2016; § 74 Abs 7; § 61 Abs 1
Z 4 (1 820 €, nur § 29 Abs 1 und 2); Zitate in „…“ und ‚…‘; Ausgänge der drei LVwG-Entscheidungen.

**Rechtsprechung:** Keine Entscheidung widerspricht einer Lesart tragend. VGW-022/056/4185/2022 nennt als Termin „spätestens am
15.08.2020“ (Samstag und Feiertag), ohne die Verschiebung zu erörtern; es kam darauf nicht an.

**Prüfblatt:** §§ 69, 70 und 72 erneut gelesen: „no effect“ bestätigt. Die Zeile zu § 74 ist dagegen unvollständig (nur Abs 1 bis 4;
Abs 5 und 7 betreffen §§ 23 und 29).

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2

1. `WeinG/Hoechstmenge.lean`, Kopf „Fassung“: „Frühere Fassungen … mit gleichen Zahlen“ ist falsch. Die Fassungen vom 18. 11. 2009 bis
   13. 6. 2016 kennen nur 9 000 kg / 6 750 l; den Satz mit 10 000 kg / 7 500 l nach der Umstellung gibt es dort nicht.
2. `WeinG/Meldungen.lean`, § 29 Abs 3: nicht modelliert, aber als modelliert geführt (Titel, Modultabelle, „Nicht modelliert“: „rechnet
   nur Erzeuger und Lagerbesitzer nach Abs 1 bis 3“; Annahme zur Schwelle bei Lager und Zugang). `ausgangMitFrist` kennt nur gewonnenen
   Wein. Wer 5 000 Liter nur lagert, erhält `offen` mit der Begründung „nennt der Text keine Frist“, obwohl Abs 3 den 15. August nennt.
3. `Fragen/Wein.lean`, `frage_bestandsmeldung_sonntag_feiertag`: Die Frage nennt keine Menge, der Satz setzt 3 001 Liter ein. Unter der
   Schwelle stimmt „Die Frist war der 15. August“ und „Rückt sie nicht, ist die Meldung zu spät“ nicht. „Mehr als 3 000 Liter“ gehört in
   die Frage. (Auch: „für 2027 ging … ein“ steht in der Vergangenheit für einen künftigen Tag.)
4. `Fragen/Wein.lean`, `frage_hoechstmenge_ueberschritten`: „Nein“ gilt nur ohne Verordnung nach § 23 Abs 2 Satz 3; vor der Umstellung
   kann sie die Grenze auf bis zu 10 800 kg heben. Die Antwort sagt „nicht geprüft“, bleibt aber unbedingt. „Ohne eine solche Verordnung“
   in die Frage nehmen oder „offen“ antworten.
5. `Fragen/Wein.lean`, `frage_erntemeldung_genau_3000`: unbedingtes „Nein“. § 29 Abs 1 Satz 3 lässt bei „geringere[r] Menge an Trauben“
   die Ernte- und Erzeugungsmeldung samt Stammdatenblatt bei der Gemeinde zu, setzt also eine solche Meldung voraus; wann sie fällig ist,
   sagt der Text nicht. Als Lesart nennen (auch im Modulkopf, dort fehlt die Spannung) oder offen antworten. Unionsrecht zu
   Erzeugungsmeldungen ist nicht geprüft.

## Klasse 3

6. `Hoechstmenge.lean`, Kopf und „Nicht modelliert“: Die Verordnungsbefugnis besteht nach dem Text nur „Bis zur Umstellung“; das fehlt.
   „Für ein Jahr mit einer solchen Verordnung sind die festen Zahlen nicht sicher“ trifft `.nach` nicht.
7. `alle_ergebnisse_belegt`, Docstring falsch: „eingehalten (bei 0 m² Fläche und 0 kg)“ (der Satz nimmt 10 000 m²); „Stichtag
   15. August 2015“ (der Satz nimmt den 1. August 2015).
8. `Hoechstmenge.lean`, Befunde: `vor_fassungsbeginn_nicht_geprueft` zeigt nur den 13. 6. 2016, nicht „ohne Umstellungsnachweis“ und
   nicht alle früheren Tage.
9. `pruefen` mit `.ungeklaert`: auch unter beiden Grenzen Feststehendes (etwa 5 000 kg oder 20 000 kg je Hektar) bleibt
   `nichtGeprueft`. In „Was der Text sagt“ fehlt bei Satz 1 „zur Herstellung von Wein gemäß § 8 oder von Land-, Qualitäts- oder
   Prädikatswein“.
10. `Meldungen.lean`, Satzzählung: Die wiederholte Zuwiderhandlung ist Abs 1 Satz 4 (nicht 3), die Gemeinde-Abgabe Satz 3 (nicht 2),
    die Handelsbetriebe stehen in Abs 3 Satz 3 (nicht 4).
11. `Meldungen.lean`, Kopf: Der COVID-Absatz unter „Geltungsbeginn“ ist unverständlich und berührt weder 15. 8. noch 15. 12.; in „Nicht
    modelliert“ ist „Offen ist, ob dieser Stichtag das Fristende des § 29 ist“ an den § 74-Punkt geraten (gemeint ist § 61 Abs 1 Z 4);
    „drei Entscheidungen (keine Rechtssätze; die Rechtssätze sind nicht gelesen)“ ist verstümmelt; bei Abs 3 „Personen, die … hat, hat“.
12. `ausgang`: Die Fassungssperre hängt am freien Parameter `stichtag`, nicht an der Frist (Frist 2015 mit `stichtag` 2027 wird
    entschieden); „Stichtag“ meint in § 29 den 30. 11. bzw. 31. 7.

**Gesamturteil:** Zahlen, Grenzen und Fristtage stimmen. Vor dem PR 1 bis 5 beheben (Textänderungen genügen), 7 und 10 mitnehmen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Kopf sagt, dass die früheren Fassungen die höhere Grenze nach der Umstellung nicht kennen. |
| 2 | § 29 Abs 3 als `ausgangAbs3` mit Satz `abs3_lager_und_zugang` modelliert. |
| 3 | Frage nennt mehr als 3 000 Liter und das Datum in der Gegenwart. |
| 4 | Frage setzt voraus, dass keine Verordnung die Grenze geändert hat. |
| 5 | Antwort ist „offen“, belegt mit `ausgangMitFrist`. |
| 6 | „Bis zur Umstellung“ im Kopf ergänzt. |
| 7 | Docstring berichtigt. |
| 8 | Befund nennt nur den 13. Juni 2016. |
| 9 | Nicht geändert: Ohne Angabe zur Umstellung entscheidet das Modell bewusst nichts. |
| 10 | Satzzählung berichtigt. |
| 11 | Unverständliche Absätze ersetzt bzw. berichtigt. |
| 12 | Im Kopf benannt, dass die Sperre am Eingabetag hängt. |
