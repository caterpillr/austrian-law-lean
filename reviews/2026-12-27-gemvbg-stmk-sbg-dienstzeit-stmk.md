# Review: Stmk. GVBG 1962, Freistellung, Teilzeit, Bezug und Stmk-Fragen

Geprüft: `AustrianLawLean/StmkGVBG/{Freistellung,Teilzeit,Bezug}.lean` und die Stmk-Fragen in
`AustrianLawLean/Fragen/GemeindedienstZeitTeilzeit.lean`, gegen den RIS-Text (erst eigene Antworten, dann Modell).
Klassen: 1 falsches Ergebnis, 2 Überbehauptung oder fehlende Bedingung, 3 Testlücke, 4 Prosa. Ergebnisse mit `#eval` nachgerechnet.

## Klasse 1

1. `Freistellung.bekanntgabeRechtzeitig` (damit `fruehkarenzBekanntgabe`, `Teilzeit.antragRechtzeitig`): Fehlt der Monatstag,
   ist **jeder** Tag bis zum geklemmten Tag `offen`, auch Monate vorher. Termin 30.4.2027, Bekanntgabe 1.1.2027: `offen`.
   Antrag nach § 31 Abs 4 am 4.1.2027 für Beginn 31.8.2027: `offen`. Beides ist sicher rechtzeitig (`ja`). Offen sein darf
   nur die Spanne beim geklemmten Tag (samt freien Tagen davor).
2. `Teilzeit.pflegeteilzeit`: Keine Obergrenze der Wochendienstzeit. `wochenMinuten := 3000` bei `vollMinuten := 2400`
   (oder gleich 2400) ergibt `ja`. § 30e Abs 1 verlangt, dass „herabgesetzt“ wird (`wochenMinuten < vollMinuten`, gegen die
   bisherige Zeit geprüft).
3. `Teilzeit.pflegeteilzeit`: `beanspruchungGanz` wird immer mit `und` verlangt. § 31 Abs 1 Z 3 (demenziell oder minderjährig)
   verlangt keine gänzliche Beanspruchung; wer dort wahrheitsgemäß `.nein` eingibt, bekommt `nein`. Der Antrag kennt Z 2 und Z 3
   nicht auseinander. Auch für Z 2 entscheidet `.nein` hart, obwohl der Kopf die Frage „offen“ nennt.

## Klasse 2

4. `Bezug.anspruchNichtVerjaehrt`, § 41a: Für Leistungen vor dem 11.11.2014 kommt `none`. Gerade diese Nachzahlungen regelt
   § 41a (nur die Zeit bis 10.11.2014 zählt): Leistung 1.1.2012, `vorrueckung18`, 2027 ergibt `none`, nach dem Wortlaut `ja`.
   Für Leistungen ab dem 11.11.2014 gibt es nach Ablauf `offen`, obwohl laut § 41a keine Zeit angerechnet wird. `@key p41a` trägt so nicht.
5. `Bezug.auszahlungMonat`: „spätestens aber am Ende des Dienstverhältnisses“ (§ 20 Abs 1) fehlt als Eingabe und steht nicht unter
   „Nicht modelliert“. Ende am 10. des Monats: das Modell nennt den 15.
6. `Bezug.entgeltNachAustritt`: Das Ende des Zeitraums (Vertragsablauf oder Kündigung, § 21c Abs 3) fehlt; `n = 120` liefert Entgelt.
7. `Bezug.vorschussImRahmen`: Die Voraussetzung aus § 32 Abs 1 (unverschuldete Notlage oder berücksichtigungswürdige Gründe) fehlt;
   ohne jeden Grund `ja`. Nicht als Annahme ausgewiesen.
8. `Bezug.abzugAb`: 15.1. liefert 15.2. als „frühesten Tag des Abzugs“. Die Monatsfrist läuft mit dem 15.2. erst ab (§ 902 ABGB);
   ob an diesem Tag schon abgezogen werden darf, ist mindestens offen (Gehaltstag ist der 15.).
9. `Bezug.anspruchNichtVerjaehrt`, `rueckforderungNichtVerjaehrt`: Die Verschiebung des Verjährungsendes wird still angewandt
   (Leistung 1.5.2027, 2.5.2030: `ja`); der Kopf nennt nur eine Lesart, verlangt wäre `offen` zwischen beiden Enden. Ferner bleibt
   eine 2021 abgelaufene Frist wegen der Hemmung 2020 noch 2029 `offen` (Leistung 1.3.2018), obwohl sie dann sicher abgelaufen ist.
10. `Freistellung.sonderurlaubPflege`: Die „dem Anlass angemessene Dauer“ (§ 30 Abs 4) ist weder Eingabe noch Annahme.
11. `Teilzeit.bildungsteilzeitRahmen`: § 30f Abs 1 Z 2 (keine zwingenden Gründe) und Z 3 (Weiterbildung) fehlen, „ununterbrochen“ ist
    nicht genannt; `@key p30f/abs1` deckt sie mit. `wechselZurKarenz` kennt „einmalig“ nicht.
12. § 31a Abs 4, Annahme oder Pflege („spätestens am Tag der Annahme“): nicht modelliert und nicht als solches ausgewiesen.
13. Monatsenden: `sonderurlaubGemeinderat` und `karenzurlaubZulaessig` entscheiden beim geklemmten Monatstag hart (30.11.2027 bis
    29.2.2028: „mehr als drei Monate“); ebenso `fruehkarenzPartnerschaft` bei Geburt am 30.11. Das ist eher `offen`.
14. Frage `frage_stmk_nebenjob_vier_wochen` und Feld `reduziertOderKarenz`: „herabgesetzte Arbeitszeit oder eine Karenz“ ist zu weit.
    § 13 Abs 3 nennt nur § 22a, Teilzeit nach St. MSchKG (oder vergleichbar) und Karenz nach § 31, nicht §§ 30a, 30e, 30f, 31a.
    Das Feld ist enger beschrieben als die Frage; „vergleichbare Rechtsvorschrift“ fehlt dort.

## Klasse 3

15. Kein Beispiel mit geklemmtem Monatstag und frühem Bekanntgabetag (hätte Fund 1 gezeigt), keines mit `wochenMinuten ≥ vollMinuten`
    (Fund 2), kein Verjährungsende auf einem freien Tag.

## Klasse 4

16. `Freistellung.lean`, Kopf „Geltungsbeginn“: § 43 Abs 17 nennt § 30c nicht. Der Text von § 30c stammt zuletzt aus LGBl. Nr. 81/2010
    (§ 43 Abs 14: 25.9.2010); der 14.10.2020 ist nur das Fassungsdatum im RIS. `hospizDauerZulaessig` gibt davor `none`
    (vorsichtig, aber falsch begründet).

## Prüfblatt und ohne Befund

Nachgelesen: §§ 22a, 30d, 31b, 41b bis 41e; die Einstufung „ohne Einfluss auf die modellierten Stellen“ trägt. Rechtsprechung
wiederholt (§ 21e, § 31, Justiz): 0 Treffer, nur Rechtssätze. Die übrigen Stmk-Fragen und die Grenztage des Prüfblatts zu
§§ 30 Abs 5, 31a Abs 4 (15.7.2027), 21e und 31 Abs 5 stimmen mit meiner Lesung überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, 15 | `bekanntgabeRechtzeitig`: nur der eingesetzte Monatsletzte und freie Tage davor sind `offen`; Beispiele mit frühem Tag |
| 2 | `pflegeteilzeit`: ohne Herabsetzung (`wochenMinuten` ab `vollMinuten`) `nein`; Beispiel |
| 3 | Feld `z3`; bei Z 3 keine Beanspruchung verlangt, bei Z 2 ohne sie `offen` statt `nein` |
| 4 | `anspruchNichtVerjaehrt`: § 41a auch für Leistungen vor dem 11.11.2014, danach zählt keine Zeit |
| 5 | `auszahlungMonat` kennt das Ende des Dienstverhältnisses |
| 6 | `entgeltNachAustritt` mit Länge des Zeitraums |
| 7 | `vorschussImRahmen` mit Wertung `grund` |
| 8 | `abzugZulaessig`: am letzten Fristtag `offen` |
| 9 | `verjaehrungsStand`: verschobenes Ende `offen`; Hemmung 2020 nur bis 40 Tage nach dem Ende `offen` |
| 10 | `sonderurlaubPflege` mit Wertung `angemessen` |
| 11 | `bildungsteilzeitRahmen` mit zwingenden Gründen und Weiterbildung; `wechselZurKarenz` einmalig |
| 12 | `bekanntgabeAnnahme` |
| 13 | `mehrAlsDreiMonate` und `fruehkarenzPartnerschaft`: am eingesetzten Monatsletzten `offen` |
| 14 | Frage zum Nebenjob nennt die Fälle des § 13 Abs 3 |
| 16 | § 30c ab 25.9.2010 (§ 43 Abs 14) |
