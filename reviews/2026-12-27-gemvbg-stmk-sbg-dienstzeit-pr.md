# Review vor dem PR: Gemeinde-Vertragsbedienstete Steiermark und Salzburg, Freistellung, Teilzeit, Bezug (27. 12. 2026)

Geprüft: `AustrianLawLean/StmkGVBG/{Bezug,Freistellung,Teilzeit}.lean`, `AustrianLawLean/SbgGVBG/{Freistellung,Teilzeit}.lean`,
`AustrianLawLean/Fragen/GemeindedienstZeitTeilzeit.lean`, samt den Korrekturen aus den beiden früheren Reviews. Zuerst Normtext und
Fragen, dann die Modelle. Grundlage sind die RIS-Texte im Zwischenspeicher; keine Abfragen, kein Lean-Lauf (Gegenbeispiele sind am
Code von Hand nachgerechnet). Klassen nach dem Skill `semantische-pruefung`. Keine Rechtsauskunft.

## Klasse 1

Kein Fund.

## Klasse 2: Widerspruch zum Text

1. `StmkGVBG.Teilzeit.pflegeteilzeit` und `SbgGVBG.Teilzeit.pflegeteilzeit`: Geprüft wird nur gegen die Vollzeit. § 30e Abs 1
   GVBG und § 37a Abs 1 Gem-VBG verlangen, dass die regelmäßige Wochendienstzeit „herabgesetzt“ wird. Gegenbeispiel: bisher
   20 Stunden, begehrt 30 Stunden, Vollzeit 40 Stunden ergibt `some .ja`, obwohl erhöht wird. Die Korrektur aus dem ersten Review
   (Stmk Fund 2) ist damit nur halb erledigt. Vorschlag: bisherige Wochendienstzeit als Eingabe, `neu ≥ bisher` ergibt `nein`;
   die Untergrenze bleibt ein Viertel der Vollzeit.

## Klasse 3: fehlende Voraussetzung oder überzogene Behauptung

2. `StmkGVBG.Freistellung.grundTraegt`: § 30b Abs 8 und 8a erlassen den gemeinsamen Haushalt nur bei „erkrankten“ Personen, Abs 1
   Z 1 nennt dagegen „erkrankten oder verunglückten“. `Fall` unterscheidet das nicht; ein verunglücktes eigenes Kind außerhalb des
   Haushalts ergibt sicher `ja`. `zweiteWocheGrund` verlangt dagegen `krank`. Vorschlag: Feld `krank`; ohne Haushalt bei bloßem
   Unfall `offen`.
3. `grundTraegt`, Zweige `.betreuungsausfall`, `.begleitung`, `.begleitungBehindert` (Steiermark): § 30b Abs 1 Z 3 und 4 nennen nur
   das eigene, Wahl-, Pflege-, Stiefkind oder das Kind der Lebensgefährtin oder des Lebensgefährten. Kein Feld wird gelesen;
   `eigenesKind := false, naherAngehoeriger := false` ergibt `ja`. In Salzburg wurde dasselbe mit dem Parameter `eigenesKind`
   behoben. Vorschlag: Feld `kindImSinnDerZ3` (oder die Annahme im Docstring ausdrücklich nennen).
4. `SbgGVBG.Teilzeit.vereinbar` (`@key p27a/abs3`): § 27a Abs 3 letzter Satz sperrt eine neue Vereinbarung für 18 Monate. Die
   Funktion kennt die Sperre nicht und sagt `ja`, auch wenn `neuerlich` `nein` ergibt. Vorschlag: Eingabe für die Sperre oder im
   Docstring auf `neuerlich` als zusätzliche Voraussetzung verweisen.
5. § 27a Abs 5 letzter Satz fehlt: Entfällt der Anspruch auf Wiedereingliederungsgeld, „endet“ die Teilzeit mit dem der Entziehung
   folgenden Tag. Weder modelliert noch als nicht modelliert geführt, obwohl `@key p27a/abs5` den ganzen Absatz deckt. Vorschlag:
   kleine Funktion mit dem Endtag oder `@nicht-modelliert` mit Grund.
6. Befund `sbg_begleitung_bis_vierzehn` (Kopf `SbgGVBG/Freistellung.lean`): „die Steiermark bis 10 Jahre“ stimmt nicht allgemein.
   § 30b Abs 1 Z 4 lit b GVBG kennt für behinderte Kinder mit erhöhter Familienbeihilfe keine Altersgrenze, § 55 Abs 1 Z 3 Gem-VBG
   endet auch für sie bei 14. Vorschlag: „ohne erhöhte Familienbeihilfe“ ergänzen und die Gegenrichtung nennen.
7. `StmkGVBG.Teilzeit.pflegekarenz` (`@key p31/abs3`) und `SbgGVBG.Teilzeit.pflegekarenz` (`@key p53/abs3`): Abs 3 nennt feste
   Regeln je Lebensabschnitt (vor der Schulpflicht, während, danach). Modelliert ist eine einzige Wertung `gaenzlich`. Vorschlag:
   `@nicht-modelliert` mit Grund statt `@key`, oder die drei Fälle abbilden.
8. `StmkGVBG.Freistellung.hospizDauerZulaessig` trägt `@key p30c/abs1`, prüft aber nur die Dauer: Anlass, Angehörigenkreis (auch
   Schwiegereltern, Schwiegerkinder, Wahl- und Pflegeeltern, Kinder der Lebensgefährtin oder des Lebensgefährten) und die drei
   Formen fehlen. Die Lesart im Kopf „Das Modell nimmt die Zugehörigkeit als Eingabe“ trifft nicht zu, es gibt keine solche Eingabe.
   Vorschlag: `@key` auf `abs1/satz…` zur Dauer beschränken, den Rest als nicht modelliert führen (oder `hospizAnlass` wie in
   Salzburg) und die Lesart streichen.

## Klasse 4: Unschärfen

9. Docstring `hospizDauerZulaessig` (Steiermark): „`none` vor dem 14. Oktober 2020“, der Code und der Kopf nennen den
   25. September 2010.
10. `@nicht-modelliert p30c/abs5`: „Eingabe `kind` der Dauerprüfung“ ist falsch; `kind` meint das schwerst erkrankte Kind.
11. Kopf `SbgGVBG/Teilzeit.lean`, Lesart „Ein Monat“: „rückt es nach § 903 ABGB“; `antrittZulaessig` gibt dort seit der Korrektur
    `offen`.
12. `frage_stmk_zweite_pflegewoche`: Das „Ja“ setzt notwendige Pflege voraus, die die Frage nicht nennt; der Satz umgeht
    `zweiteWocheGrund`. `frage_stmk_pflegekarenz_anspruch`: Die Voraussetzungen „naher Angehöriger“ und „in häuslicher Umgebung“
    (§ 31 Abs 1 Z 2) fehlen in Frage und Antwort.
13. `Bezug.auszahlungMonat` mit `dienstende` vor dem Monat liefert das Dienstende (Monat Mai 2027, Ende 10. Jänner 2027: Auszahlung
    am 10. Jänner). Vorschlag: `none` für Monate nach dem Ende.
14. `Bezug.anspruchNichtVerjaehrt`, Zweig § 41a: Bei einem vor dem 11. November 2014 abgelaufenen Ende auf einem freien Tag kommt
    sofort `nein`, sonst im Modul `offen` (Verschiebung).
15. `@key p30f/abs3` an `wechselZurKarenz`: Satz 1 (Vereinbarungen über Bildungskarenz sind während der Rahmenfrist unwirksam) fehlt.

## Prüfblatt und ohne Befund

Nachgelesen in der Gesamtfassung: Stmk §§ 31b und 41b, Sbg §§ 49a und 52. Die Einstufung „ohne Einfluss“ trägt (41b ist eine
befristete Zulage 2022 bis 2023 ohne Wirkung auf die modellierten Rechnungen).

Ohne Befund geblieben: die übrigen Korrekturen (`bekanntgabeRechtzeitig`, `meldungAnnahme`, `kurDienstbefreiung`,
`spaetestesEnde`, `vorschussImRahmen`, `abzugZulaessig`), der Geltungsbeginn nach § 43 GVBG und § 130 Gem-VBG (§ 130 Abs 32 berührt
die modellierten Stellen nicht) und die Fragen zum Spital, zur Pflegeteilzeit, zu den Nebenjobs, zur Wiedereingliederung, zur
Verjährung und zum Gehaltstag.

## Erledigung

Alle Funde am Normtext geprüft und bestätigt.

| Fund | Erledigung |
| --- | --- |
| 1 | Bisherige Wochendienstzeit als Eingabe in beiden `pflegeteilzeit`; ohne Herabsetzung `nein`, Beispiele ergänzt |
| 2 | Felder `krank`; bloß verunglückt ohne Haushalt `offen` |
| 3 | Feld `kindImSinnDerZ3` für Z 3 und 4; Ausfall der Betreuungsperson ausdrücklich Teil von `notwendig` |
| 4 | Eingabe `neuerlichZulaessig` in `SbgGVBG.Teilzeit.vereinbar` |
| 5 | `endeBeiEntzug` |
| 6 | Befund, Docstring und Befundliste auf Kinder ohne erhöhte Familienbeihilfe eingeschränkt, Gegenrichtung genannt |
| 7 | Die drei Lebensabschnitte als `gaenzlichBeansprucht` in beiden Ländern |
| 8 | `@key` auf die Dauersätze beschränkt; `hospizAnlass`, `dienstplanerleichterungZulaessig`, Formen als nicht modelliert |
| 9, 10, 11 | Texte berichtigt |
| 12 | Fragen nennen die Voraussetzungen; die erste rechnet über `zweiteWocheGrund` |
| 13 | `none` für Monate nach dem Ende |
| 14 | § 41a-Zweig rechnet wie der übrige Teil (Verschiebung `offen`) |
| 15 | `bildungskarenzUnwirksam` |
