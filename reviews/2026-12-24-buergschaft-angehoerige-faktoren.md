# Review: § 879 ABGB, Haftung naher Angehöriger (#397)

Gegenstand: `ABGB/Angehoerigenbuergschaft.lean`, `Fragen/Angehoerigenbuergschaft.lean`, der Zusatz in `Grundlagen/Abwaegung.lean` und die Zeile in
`site/befunde.md`. Zuerst eigene Antworten aus den gespeicherten Texten (1 Ob 544/95, 8 Ob 253/99k, 6 Ob 117/00z, 8 Ob 61/05m, RS0048300,
RS0048309, RS0113490), dann Vergleich mit dem Code. RIS nicht abgefragt, Lean nicht gebaut; die Werte unten sind aus den Definitionen nachgerechnet.

**Eigene Antworten vorab:** (a) Uneinheitlich: Der Hauptsatz von RS0048300 formuliert eine Voraussetzung, T6 desselben Rechtssatzes und RS0048309 eine
Gesamtwürdigung. (b) Nein. (c) Streitig, nach T6 und 8 Ob 253/99k eher Gesamtwürdigung. (d) Nach allem Gelesenen nicht sittenwidrig (RS0048300 T31).

**Ergebnis:** Kein Fund der Klasse 1. Die »…«-Zitate im Modulkopf stehen wortgleich in den genannten Entscheidungen; Daten und ECLI stimmen. Ohne
verdünnte Entscheidungsfreiheit: `nein`, wie 6 Ob 117/00z. Die Sätze decken ihre Docstrings bis auf Fund 8. 8 Ob 253/99k hat die Sittenwidrigkeit
nicht abschließend bejaht, sondern zurückverwiesen; so steht es auch im Modulkopf.

## Funde

1. **Klasse 2, zwei Beisätze aus RS0048300 zur gestellten Frage fehlen (Kopf `## Rechtsprechung`, `## Spannungen`).** T6 (4 Ob 354/98g): »Nicht
   sämtliche von der Rechtsprechung bisher aufgezählten Faktoren müssen kumulativ vorliegen, vielmehr kommt es auf eine auf den Zeitpunkt des
   Vertragsabschlusses bezogene Gesamtwürdigung aller objektiven und subjektiven Umstände an.« Das ist der deutlichste Beleg für die Lesart
   „Umstand“, deutlicher als 8 Ob 253/99k. T31 (8 Ob 100/03v, nach 8 Ob 253/99k): »Hier: Ein wesentliches Eigeninteresse des Beklagten an der
   Kreditgewährung an jene Gesellschaft, an der sie zu 25 % beteiligt war, schließt die Annahme der Sittenwidrigkeit einer Haftungsübernahme aus.«
   Daneben T12 (8 Ob 301/99v): Die drei Elemente müssen kumulativ vorliegen, »teilweise abweichend wie T6«. Vorschlag: T6 und T31 (mit Gericht und
   Geschäftszahl) im Kopf und in der Spannung anführen, T12 als Gegenstück zu T6.
2. **Klasse 2, Eigeninteresse wie Unerfahrenheit behandelt (`nachElementen`, `sittenwidrig`).** Alle Elemente `ja`, `unerfahren := .ja`,
   `eigeninteresse := .ja`: Das Modell sagt `offen`, weil die Lesart „Umstand“ `ja` liefert. Für diese Antwort `ja` gibt es keine gelesene Quelle.
   8 Ob 253/99k sagt nur, dass die fehlende Unerfahrenheit zurücktreten kann; zur versprochenen Belohnung hält es fest, sie sei kein wesentliches
   Motiv gewesen. 1 Ob 544/95 und 6 Ob 117/00z führen das Eigeninteresse gegen die Sittenwidrigkeit an, T31 lässt es sie ausschließen, RS0048300
   verlangt sein Fehlen. Vorschlag: entweder begründen, warum `offen` bleibt (T31 ist ein »Hier«-Beisatz, T6 verlangt Gesamtwürdigung), und das bei
   `nachElementen` ausdrücklich als Übertragung (**Analogie**) von der Unerfahrenheit kennzeichnen; oder die Lesart „Umstand“ bei feststehendem
   wesentlichem Eigeninteresse höchstens `offen` liefern lassen und ein Beispiel mit T31 ergänzen.
3. **Klasse 3, der eingefügte Satz verdreht den Bezug (`Grundlagen/Abwaegung.lean`, Kopf).** Der neue Satz steht vor „Dort sind zudem
   Geschäftsunerfahrenheit und fehlendes Eigeninteresse nicht bloß Umstände, sondern Voraussetzung“. „Dort“ meinte RS0048300 und zeigt jetzt auf
   `ABGB.Angehoerigenbuergschaft`, wo gerade nicht so entschieden ist. Vorschlag: „Im Wortlaut von RS0048300 sind zudem …“ oder den neuen Satz an das
   Ende des Punktes setzen.
4. **Klasse 3, falsche Kurzfassung (Kopf `## Befunde`, Punkt „Genau wann sie übereinstimmen“).** „oder wenn beides offen ist“ liest sich als
   „Unerfahrenheit und Eigeninteresse offen“. Gegenbeispiel: Elemente `ja`, beide Merkmale `offen`: `ja` gegen `offen`, also keine Übereinstimmung.
   Vorschlag, wie im Docstring von `lesarten_gleich_gdw`: „oder wenn die Elemente offen sind und das Merkmal nicht verneint ist“.
5. **Klasse 3, 8 Ob 253/99k ohne den tragenden Grund (Kopf, Spannung).** Die Unerfahrenheit trat »In Anbetracht des dargestellten Verhaltens des
   Bankangestellten« und des Umstands zurück, dass Kreditnehmer und Bürge Geschwister sind (mit ungedecktem Scheck). Ohne diesen Grund wirkt die
   Aussage allgemein. Zu Geschwistern gibt es zudem die einschränkende Linie in RS0048300 (1 Ob 87/98w). Vorschlag: den Grund nennen.
6. **Klasse 3, „Sittenwidrigkeitsurteil“ (`Fragen`, `frage_nicht_unerfahren`).** „stand ihr Fehlen dem Sittenwidrigkeitsurteil nicht entgegen“
   klingt, als sei die Bürgschaft für sittenwidrig erklärt worden; die Sache wurde zurückverwiesen (Leistungsfähigkeit offen). Vorschlag: „ließ der
   OGH ihr Fehlen nicht genügen; über die Sittenwidrigkeit war noch nicht abschließend entschieden.“
7. **Klasse 3, 8 Ob 61/05m als Anwendung (Spannung, „so angewandt“).** Die Sittenwidrigkeit war in der Revision nicht mehr strittig; der Satz ist
   eine bestätigende Bemerkung, und RS0048300 führt die Entscheidung nur mit »nur T4« (Behauptungs- und Beweislast). Vorschlag: „ohne Streit in der
   Revision wiederholt in 8 Ob 61/05m“.
8. **Klasse 4, `lesarten_verschieden`, Docstring.** „Ohne Geschäftsunerfahrenheit sagt die eine `ja`, die andere `nein`“ gilt nur, wenn alle Elemente
   feststehen (sonst etwa beide `nein`). Vorschlag: „Stehen alle Elemente fest, fehlt aber die Geschäftsunerfahrenheit, …“.
9. **Klasse 4, `## Stand der Suche`.** Zehn Treffer, genannt sind vier gelesene und fünf nicht gelesene; der zehnte (OLG Wien 16 R 35/26y) fehlt.
   Vorschlag: nennen, auch wenn er nicht verwertet ist.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Beisätze T6, T12 und T31 zu RS0048300 im Modulkopf wörtlich angeführt, T6 auch in der Spannung. |
| 2 | Das `ja` der Lesart ‚Umstand‘ trotz wesentlichen Eigeninteresses im Modulkopf als Analogie gekennzeichnet, mit T31 als Gegenstimme. Die Antwort `sittenwidrig` war und bleibt dort höchstens `offen`, deshalb kein Code geändert. |
| 3 | Satz in `Grundlagen/Abwaegung.lean` hinter den Bezug ‚Dort‘ verschoben. |
| 4 | Befund zu `lesarten_gleich_gdw` genau gefasst. |
| 5 | Verharmlosung durch die Bank und Geschwisterbürgschaft als Gründe zu 8 Ob 253/99k ergänzt. |
| 6 | Antwort der Frage berichtigt (Zurückverweisung). |
| 7 | 8 Ob 61/05m: ‚beiläufig, Sittenwidrigkeit nicht mehr strittig‘. |
| 8 | Docstring von `lesarten_verschieden` ergänzt. |
| 9 | OLG Wien 16 R 35/26y im Stand der Suche genannt. |
