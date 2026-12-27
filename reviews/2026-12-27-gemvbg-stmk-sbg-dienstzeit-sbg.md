# Review Gem-VBG Salzburg: Freistellung, Teilzeit, Salzburger Fragen (27. 12. 2026)

Umfang: `AustrianLawLean/SbgGVBG/Freistellung.lean`, `…/Teilzeit.lean`, die Salzburger Fragen in `Fragen/GemeindedienstZeitTeilzeit.lean`,
samt Wiederverwendung aus `StmkGVBG`. Erst Gesetzestext, dann Modell. Die Werte unter Klasse 1 sind mit `#eval` nachgerechnet
(Fund 5: `kurDienstbefreiung … false false .nein`). Keine Rechtsauskunft.

## Klasse 1: falsches Ergebnis
1. `Teilzeit.antragRechtzeitig` (über `StmkGVBG.Freistellung.bekanntgabeRechtzeitig`): Fehlt der Monatstag zwei Monate vor dem Beginn,
   ist jeder frühere Antragstag `offen`. Beginn 30. 4. 2027, Antrag 1. 1. 2027: `offen`; Beginn 29. 4. 2027, Antrag 1. 6. 2026: `offen`.
   Beides ist klar rechtzeitig. `offen` darf nur für die Tage um das Monatsende gelten. Die Funktion trifft auch die Steiermark.
2. `Freistellung.meldungRechtzeitig`: § 52a Abs 4 sagt „bzw spätestens am Tag der Annahme … oder der Übernahme“. Das Modell rechnet
   immer eine Woche zurück. Annahme und Meldung am 19. 4. 2027: `nein`, nach dem Text rechtzeitig. Der Dateikopf zitiert den Halbsatz,
   die Funktion (mit `@key p52a/abs4`) lässt ihn weg.
3. `Freistellung.grundTraegt`, `.begleitung` und `.betreuungsausfall`: Z 2 und 3 nennen nur das eigene Kind, Wahl-, Pflegekind und das Kind
   der eingetragenen Partnerin oder des Partners. Der Docstring lässt `naherAngehoeriger` „nach Abs 2“ setzen. Damit ergeben Enkel,
   Geschwister oder Ehegatte (gerade Linie, Abs 2) `ja`. Für Z 2 und 3 braucht es ein eigenes Kind-Merkmal.
4. `Freistellung.dienstzeitWirksam`: § 52a Abs 6 behandelt den Frühkarenzurlaub dienst- und besoldungsrechtlich wie eine VKG-Karenz, also
   wirksam (§ 51 Abs 2). § 51 Abs 1 nennt § 52a ausdrücklich („soweit nicht anderes bestimmt“). Der Docstring sagt „nur bei MSchG oder
   VKG“, die Eingabe heißt `mschgOderVkg`; ein Frühkarenzurlaub ergibt so `false`. Dasselbe gilt für die gänzliche Hospizfreistellung
   (§ 55a Abs 2). Abs 6 ist als nicht modelliert geführt, ohne diesen Vorbehalt.
5. `Freistellung.kurDienstbefreiung`: § 56 Abs 3 gilt für „Abs. 1 und 2“. Der Auslandsfall mit Gutachten steht nur in
   `rehaDienstbefreiung`; bei der Kur ergibt er `nein`.

## Klasse 2: Überzeichnung oder fehlende Voraussetzung
6. `Teilzeit.pflegeteilzeit` und `dauerZulaessig`: Die neuerliche Gewährung ist „einmalig“ (§ 37a Abs 2, § 53 Abs 2). Mit
   `schonGewaehrt` und `erhoehung` als `Bool` ist auch die dritte Gewährung `ja`.
7. `Freistellung.fruehkarenzAnnahme`: Abs 2 und 3 setzen den gemeinsamen Haushalt mit dem Kind voraus (Abs 2 auch die
   gleichgeschlechtliche Lebensgemeinschaft, Abs 3 bei Pflege die Adoptionsabsicht). Keine Eingabe, keine ausgewiesene Annahme.
8. `Freistellung.rehaBegleitung`: Es fehlen die „notwendige Begleitung“ (§ 55b Abs 1 Z 1) und das Kindschaftsverhältnis (Z 2).
9. `@key` zu weit: `p55a/abs1` und `…/satz1` stehen an `hospizDauerZulaessig`, das nur die Dauer prüft (Satz 1 ist der Anspruchsgrund).
   `p55b/abs2` deckt auch das Verbot der Pflegefreistellung für denselben Anlass und den Satz zu § 113 Abs 7 ab, beides fehlt.
   `p24/abs4` deckt Satz 2 (Zustimmung zu versagen) mit ab, der fehlt.
10. `Teilzeit.pflegekarenz`, Z 3: ergibt `ja` ohne Haushalt und bei `gaenzlich = .nein`. Ob „Person gemäß Z 2“ auch die häusliche Umgebung
    und die gänzliche Beanspruchung mitnimmt, ist eine nicht ausgewiesene Lesart.
11. `Freistellung.sonderurlaubZulaessig`: „darf nur gewährt werden, wenn …“ und die angemessene Dauer (§ 49 Abs 3). Die Dauer fehlt,
    trotzdem `ja`. `zweiteWocheGrund`: die „notwendige Pflege“ (§ 55 Abs 4 Z 2) ist weder Eingabe noch Annahme.
12. `Teilzeit.verlaengerungZulaessig` und `fruehesteRueckkehr`: Die arbeitsmedizinische Zweckmäßigkeit (weiter gegeben bzw. weggefallen,
    § 27a Abs 5) fehlt. `pflegeteilzeit` nimmt `neuMinuten = vollMinuten` (keine Herabsetzung) als `ja`.
13. `Freistellung.spaetestesEnde`: `none` heißt sowohl „Abs 4, keine Grenze“ als auch „zehn Jahre schon erreicht“ (und vor 2023).
    Gegensätzliche Ergebnisse sind nicht unterscheidbar.
14. `Teilzeit.antrittZulaessig`: Die Höchstfrist „spätestens einen Monat“ wird nach § 903 ABGB verschoben (`ja`). Als Lesart genannt,
    nach den Fristregeln aber ohne Beleg `offen` statt `ja`.
15. `frage_sbg_nebenjob_meldung`: Ein „kleiner Nebenjob“ ist nicht schon erwerbsmäßig; § 24 Abs 3 verlangt den Zweck „nennenswerter
    Einkünfte“. Das „Ja“ braucht diese Voraussetzung in Frage oder Antwort.
16. `frage_sbg_spital_zehn`: „Ja“ gilt nur, solange die erste Woche (§ 55 Abs 3) nicht verbraucht ist. Die zweite Woche (Abs 4) nennt nur
    die Pflege, nicht die Begleitung. Die Antwort sagt das nicht.

## Klasse 3: Testlücken
17. Kein Fall für Beginn 29./30. 4. (Fund 1), für die Meldung am Annahmetag (Fund 2), für Enkel oder Stiefkind (Fund 3).
18. `sbg_wiedereingliederung_fristen`: Das Monatsende fällt nie auf einen Samstag, Sonntag oder Feiertag.

## Klasse 4: Prosa
19. `Teilzeit`, Geltungsbeginn: § 130 Abs 23 betrifft nur § 37a Abs 1a; § 37a selbst nennt schon Abs 9 (1. 1. 2016).
20. Befund „Pflegekind bis 30“ meint das behinderte Kind, nicht ein Pflegekind. Der Parameter `kind` in `hospizDauerZulaessig` meint nur
    das schwerst erkrankte Kind. „Ein Teil mindestens eine Woche“ (§ 55b Abs 2) gilt laut Text für die Teilung.

## Prüfblatt und Wiederverwendung
§§ 49a, 52 und 127 nachgelesen: Einstufung trägt. Abfrage „Sbg Gem-VBG §55“ (Justiz, Rechtssätze) wiederholt: 0 Treffer.
`zwoelftesNichtUeberschritten`, `umgerechnet` und `urlaubOhneFestlegung` passen zum Salzburger Wortlaut; `Pflegefall` passt als Typ.
`bekanntgabeRechtzeitig` passt der Sache nach, hat aber Fund 1.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, 17 | `bekanntgabeRechtzeitig` berichtigt, Beispiele mit frühem Antragstag |
| 2 | `meldungAnnahme` (spätestens am Tag der Annahme) |
| 3 | `grundTraegt`: eigener Parameter `eigenesKind` für Z 2 und 3; Beispiele |
| 4 | `dienstzeitWirksam`: Parameter `gleichgestellt` samt § 52a Abs 6 und § 55a Abs 2 |
| 5 | `kurDienstbefreiung` mit Auslandsfall (§ 56 Abs 3) |
| 6 | Docstrings: `erhoehung` schließt ein, dass die einmalige neuerliche Gewährung offen ist |
| 7 | `fruehkarenzAnnahme` mit Haushalt; Lebensgemeinschaft und Adoptionsabsicht als Annahme genannt |
| 8 | `rehaBegleitung` mit `kind` und Wertung `notwendig` |
| 9 | `hospizAnlass`, `pflegefreistellungNebenReha`, `zustimmungErteilbar`; § 113 Abs 7 bleibt unmodelliert (Verweis) |
| 10 | Z 3 ohne festgestellte Beanspruchung `offen`, Lesart im Kopf |
| 11 | `sonderurlaubZulaessig` mit `angemessen`, `zweiteWocheGrund` mit `notwendig` (auch Steiermark) |
| 12 | `verlaengerungZulaessig` und `rueckkehrZulaessig` mit Wertung zur Zweckmäßigkeit; keine Herabsetzung ist `nein` |
| 13 | Ergebnistyp `Grenze` (`keine`, `erreicht`, `bis`) |
| 14 | `antrittZulaessig`: nur durch Verschiebung rechtzeitig ist `offen` |
| 15, 16 | Fragen nennen die Erwerbsmäßigkeit und den Verbrauch der ersten Woche |
| 18 | Beispiel zum Antritt mit Fristende auf einem freien Tag |
| 19, 20 | Kopf berichtigt |
