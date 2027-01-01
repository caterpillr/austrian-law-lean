# Review: Salzburger MBG, §§ 177a, 191, 192, 200 bis 202

Semantische Prüfung (unabhängiger Reviewer) von `SbgMBG/Abfertigung.lean`, `SbgMBG/Zuwendungen.lean` und
`Fragen/SbgMBGAbfertigung.lean`. Klassen: 1 falsches Ergebnis, 2 irreführend oder unvollständig, 3 kleiner Mangel, 4 Prosa.
Keine Rechtsauskunft.

## Vorgehen

Zuerst wurden nur der Gesetzestext (geltende und frühere Fassungen), die Frage-Absätze und die Signaturen gelesen und die
Antworten und Grenztage von Hand bestimmt (die Signaturliste zeigte bei einigen Funktionen auch die ersten Zeilen des
Rumpfs). Danach der Vergleich mit den Dateien. `tools/zitate.py` über beide Module: OK. `lake build` wurde nicht neu
gefahren. RIS zur Kontrolle: § 177a zum 15. 7. 2024, §§ 1, 174, 175, VwGH 2010/12/0118 (der zitierte Rechtssatz stimmt
wörtlich), Volltextsuche beim LVwG nach ‚Magistrats-Bedienstetengesetz‘ (ein Treffer zu §§ 13, 14, 16, keiner zum Paket).

## Funde

### Klasse 1

1. **`frage_sbg_abfertigung_eigene_kuendigung`: ‚Nein‘ gilt nicht für alle gefragten Fälle.** § 202 Abs 5 Z 1 lit a verlangt
   nur zehn Jahre ununterbrochen und die Kündigung nach Vollendung des 60. (Frauen) bzw. 65. Lebensjahres, keinen Beweggrund.
   Eine seit 2000 beschäftigte 61-Jährige, die ‚ohne besonderen Anlass‘ und nicht ‚wegen Alter‘ kündigt, bekommt die
   Abfertigung. Der Satz rechnet mit `alter := none`. Die Frage muss sagen, dass die Person jünger ist (und keine Pension nach
   Abs 5 oder 6 in Anspruch nimmt).
2. **`frage_sbg_kinderzulage`: ‚Ja, 27 €‘ übergeht § 177a Abs 6.** Die Frage sagt ausdrücklich ‚Sie oder jemand anderer bezieht
   dafür Familienbeihilfe‘. Ist diese andere Person ebenfalls bei der Stadt (etwa der zweite Elternteil), geht sie vor, und
   die Gefragten bekommen nichts. Die Antwort nennt als Ausnahme nur den Fall des Abs 5; `vorrang` ist mit `kinderzulage`
   nicht verbunden. Frage oder Antwort um Abs 6 ergänzen.
3. **`vielfachesBeamte`, `beamtenHoehe` (§ 201 Abs 1): Tage über drei bzw. fünf Jahre gehen verloren.** Der Text
   unterscheidet ‚bis zu drei Jahren‘ und ‚von mehr als drei Jahren‘. Nach der Lesart im Kopf zählen vollendete Monate; bei
   drei Jahren und zehn Tagen sind das 36, Ergebnis das Einfache statt des Doppelten (bei fünf Jahren und zehn Tagen das
   Neunfache statt des 18-Fachen). Eingabe in Tagen oder ein eigener Parameter ‚mehr als drei Jahre‘, oder die Annahme, dass
   die anrechenbare Zeit nur in ganzen Monaten zählt, ausweisen und belegen.

### Klasse 2

4. **`zuschussProzent`, `frage_sbg_fahrtkostenzuschuss`: sicherer ‚Anspruch‘ trotz ‚kann‘.** § 191 Abs 1: ‚Die Dienstgeberin
   kann Bedienstete entweder … unterstützen‘; § 178 Abs 1 führt Jobticket und Fahrtkostenzuschuss mit ‚kann gewährt werden‘.
   Abs 6 (‚gewährt wird‘, ‚ist zu gewähren‘) spricht dagegen. Die Antwort ‚Ja‘ entscheidet diese Spannung, ohne sie zu
   nennen; beim Jubiläum heißt dasselbe ‚kann‘ ‚Das ist offen‘. Als Lesart benennen oder die Antwort auf ‚Das ist offen‘
   stellen (die Höhe 14,60 € stimmt).
5. **`kinderzulageSatz`: Juli 2024 ist `none`, der Text ist klar.** § 223 Abs 7 Z 2 setzt § 177a Abs 1 (0,9 % des
   Bemessungswerts) mit 1. Juli 2024 in Kraft; der Modulkopf sagt das selbst. Dass die RIS-Konsolidierung die neue Fassung
   erst ab 1. August führt (am 15. 7. 2024 zeigt sie noch 1,28 %), ändert die Übergangsbestimmung nicht. Richtig wäre
   `some 90` ab 1. Juli 2024 oder eine ausdrücklich benannte Lesart.
6. **`Anlass.ehe`, `BeamtenAnlass.ehe`: ‚verheiratet ist‘ fehlt.** § 202 Abs 3 Z 1 verlangt, dass die Person ‚verheiratet ist
   oder eine eingetragene Partnerschaft begründet hat‘, § 200 Abs 3 Z 1 spricht von der ‚verheirateten Beamtin‘. Nach Scheidung
   oder Tod des Ehegatten innerhalb der Frist sagt das Modell sicher `abfertigung` bzw. `ja`. Weder Eingabe noch unter ‚Nicht
   modelliert‘.
7. **Vorrang zwischen zwei Anspruchsberechtigten ist nicht Teil von `anspruch` und `beamtenAnspruch`.** § 202 Abs 4 und § 200
   Abs 3 Schlussteil: Der früher entstandene Anspruch geht vor, bei Gleichzeitigkeit die ältere Person bzw. die Mutter.
   `gehtVor` steht daneben; ‚Nicht modelliert‘ nennt nichts. Bei `frage_sbg_abfertigung_kind` reicht ‚noch niemand in Anspruch
   genommen‘ nicht: Ist die gefragte Person der Vater und die Mutter bei einer Gebietskörperschaft mit eigenem Anspruch,
   geht sie vor. Gleiches gilt für `frage_sbg_beamtin_kind` bei früher entstandenem Anspruch des anderen Elternteils.
8. **§ 192 Abs 2 alte Fassung (§ 221 Abs 12).** Für vor dem 1. September 2012 begründete Dienstverhältnisse gilt sie weiter:
   Es zählt die im Dienstverhältnis zurückgelegte Zeit nur, ‚soweit sie für die Vorrückung wirksam ist‘, und Vordienstzeiten
   zählen ohne Antrag. `hinzurechenbar` antwortet ohne Eingabe zum Dienstbeginn sicher nach neuem Recht (etwa `false` ohne
   Antrag). `frage_sbg_jubilaeum` (Eintritt 2002) nennt ‚Juli 2027‘; ‚ohne anrechenbare Vordienstzeiten‘ schließt nicht aus,
   dass nicht vorrückungswirksame Zeiten das Jubiläum hinausschieben. Der Kopf nennt die alte Zählung als nicht modelliert,
   die Antwort aber nicht.
9. **Docstring von `kind_anker_verschieden` passt nicht zum Satz.** Er spricht von ‚März 2027‘ und einem ‚am 1. Jänner 2027
   angenommenen, 2025 geborenen Kind‘; der Satz rechnet mit Erklärung am 10. Februar 2027, Geburt am 1. Juni 2022 und
   Annahme am 5. Jänner 2023.

### Klasse 3

10. `frage_sbg_beamtin_kind`: Unter drei Jahren ruhegenussfähiger Gesamtdienstzeit nennt § 201 Abs 2 keinen Vervielfacher
    (`beamtenHoehe` gibt `none`); die Frage nennt keine Dienstzeit.
11. `KindArt.sonstiges` führt ‚im Haushalt‘ doppelt neben `KindFall.imHaushalt`: `sonstiges true true` mit
    `imHaushalt := false` ergibt `gebuehrt`, obwohl Abs 1 Z 5 den Haushalt verlangt. Ebenso nimmt `empfaenger false true _`
    (kein unterhaltsberechtigter Erbe vorhanden, Person ist ein solcher) ohne Abfangen `erben`.
12. § 1 Abs 3 nimmt Vertragsbedienstete nach Theaterarbeits-, Hausbesorger- oder BUAG sowie Lehrlinge und Praktikanten vom
    Gesetz aus; `anspruch` hat dafür keine Eingabe, ‚Nicht modelliert‘ nennt es nicht.
13. § 176 Abs 1 (Verjährung des Leistungsanspruchs in drei Jahren) fehlt unter ‚Nicht modelliert‘. `rueckforderungOffen` sagt
    nach drei Jahren sicher `nein`, obwohl § 201 Abs 5 die Unterbrechungsregel des § 176 Abs 4 sinngemäß anwendet; das steht
    nur im Docstring, Eingabe gibt es keine.
14. § 202 Abs 14 Z 2 spricht von Personen, die ‚gemäß Abs 3 … den vorzeitigen Austritt … erklärt‘ haben; Abs 3 nennt nur die
    Kündigung. `anspruch` gibt bei `.austritt .nein` mit Anlass sicher `keine`. Als Wortlautfrage benennen.
15. § 192: `termin` kennt weder Abs 5 Satz 2 (Fälligkeit spätestens beim Ausscheiden) noch den Ruhestandsfall;
    `erbenAuszahlungZulaessig` hat keinen Stichtag, Abs 4 lautete vor der Fassung 2024 anders (versorgungsberechtigte
    Hinterbliebene von Beamtinnen und Beamten).
16. `Vordienstzeit.ruhegenussAngerechnet` ist ganz oder gar nicht; § 202 Abs 11 Z 1 schließt nur aus, ‚soweit‘ angerechnet
    wurde.

### Klasse 4

17. Kopf `Zuwendungen`: ‚endet … frühestens am nächsten Werktag‘ ist falsch formuliert (gemeint: fällt der letzte Tag auf
    einen freien Tag, am nächsten Werktag).
18. Ebenda ‚ist eine Eingabe (Wertung)‘: `imHaushalt` ist ein `Bool`.
19. Das Beispiel zu `wirksamAb` beschreibt eine Meldung am 17. Februar, die in der Aussage nicht vorkommt.
20. `jubilaeum_vielfaches`: ‚Bei vollen 25 oder 40 Jahren ist die Zuwendung genau …‘ sagt mehr als der Satz, der nur
    `jubilaeumsBetrag` für 200 und 400 % rechnet; die Zuwendung ist außerdem nur möglich (‚kann‘).

## Grenztage (von Hand nur aus dem Text gerechnet)

| Frage | Ergebnis aus dem Text | Modell |
| --- | --- | --- |
| Ehe 15. 3. 2027, 6 Monate (Vertragsbedienstete) | 15. 9. ja, 16. 9. nein | gleich (Rechenweg) |
| Ereignis 31. 8. 2027 / 29. 2. 2028, 6 Monate | 29. 2. 2028 / 29. 8. 2028 | gleich |
| Beamte, Kind 1. 6. 2021, 6 Jahre | 1. 6. 2027; Erklärung davor, Wirksamkeit danach offen | gleich |
| Karenzende 31. 12. 2027 | 31. 10. 2027 (Sonntag) | `offen` am freien Tag, vertretbar |
| Rückerstattung, Ende 31. 3. 2027 | 30. 9. ja, 1. 10. nein | gleich |
| Verjährung, Aufnahme 29. 2. 2028 | 28. 2. 2031 | gleich |
| Kind 10. 5. 2007: 18 / 27 | 10. 5. 2025 / 10. 5. 2034 | gleich |
| Annahme, Kind unter zwei | bis vor dem 2. Geburtstag | gleich |
| § 24 Abs 1 Z 10 (Ende mit 65), § 174 Abs 9 | nicht ausgeschlossen, Abfertigung | gleich |
| Meldung 1 Woche ab 1. 2. 2027; 1 Monat ab 31. 1. 2027 | 8. 2.; 28. 2. ist Sonntag, 1. 3. | gleich |
| Jubiläum, Eintritt 1. 7. 2002 / 1. 1. 2002 | Juli 2027 / Jänner 2027 | `none` (ausgewiesene Lesart; vertretbar, vgl. § 20c Abs 5 GehG zum Bund) |
| Jubiläum, Eintritt 2. 7. 2002 | Jänner 2028 | gleich |
| provisorisch 3 Jahre und 1 Tag / definitiv 5 Jahre und 1 Tag | 2-fach / 18-fach | 1-fach / 9-fach bei vollendeten Monaten (Fund 3) |
| 2 000 m / 2 001 m; 120 / 121 Minuten; 14,55 € | nein / ja; nein / ja; 14,60 € | gleich |
| § 177a im Juli 2024 | 0,9 % | `none` (Fund 5) |

## Prüfblatt

Kein Abschnitt ist dort wörtlich als wirkungslos bezeichnet. Nachgesehen wurden § 1 (Fund 12), § 176 (Fund 13) und § 2
Bemessungswert (als Eingabe ohne Beanstandung).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Frage nennt nun das Alter (45 Jahre) und schließt Pension aus. |
| 2 | Frage verlangt, dass die fragende Person die Familienbeihilfe selbst bezieht und niemand Vorrang hat; Antwort nennt Abs 6; Docstring von `kinderzulage` verweist auf `vorrang`. |
| 3 | `vielfachesBeamte` und `beamtenHoehe` haben die Eingabe `mehrTage`; Beispiele auf beiden Seiten. |
| 4 | Frage antwortet ‚Das ist offen‘; Lesart zu ‚kann‘ (Abs 1) und ‚wird gewährt‘ (Abs 6) im Kopf. |
| 5 | `kinderzulageSatz`: 0,9 % ab 1. Juli 2024 (§ 223 Abs 7 Z 2). |
| 6 | Anlass Ehe hat das Feld `aufrecht`. |
| 7 | Neues Feld `andererGehtVor` in `Fall` und `BeamtenFall`; in den Fragen genannt. |
| 8 | `hinzurechenbar` nimmt den Dienstbeginn (vor September 2012 `none`); die Jubiläumsfrage setzt den Eintritt 2013. |
| 9 | Docstring an den Satz angeglichen. |
| 10 | Frage verlangt mindestens drei Jahre Dienstzeit. |
| 11 | `sonstiges` liest den Haushalt aus `imHaushalt`; `empfaenger` fragt nach anderen Erben. |
| 12, 13 | § 1 Abs 3 und § 176 unter ‚Nicht modelliert‘; `rueckforderungOffen` sagt nach Fristablauf nur bei ausgeschlossener Unterbrechung `nein`. |
| 14 | Begründeter Anlass und Austritt ohne wichtigen Grund: `offen`. |
| 15 | § 192 Abs 5 Satz 2 unter ‚Nicht modelliert‘; `erbenAuszahlungZulaessig` hat einen Stichtag. |
| 16 | `ruhegenussAngerechnet` ist eine Zahl von Monaten. |
| 17 bis 20 | Prosa berichtigt. |
