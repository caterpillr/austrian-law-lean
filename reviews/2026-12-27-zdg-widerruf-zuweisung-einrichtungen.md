# Review: Zivildienstgesetz, Widerruf, Erlöschen, Zuweisung, Einrichtungen (§§ 2a, 4, 6, 6b, 11, 17 bis 19, 38, 39), 27. 12. 2026

Geprüft: `ZDG/Widerruf.lean`, `ZDG/Erloeschen.lean`, `ZDG/Aenderung.lean`, `ZDG/Einrichtung.lean`, `Fragen/ZivildienstAustritt.lean`.
Zuerst wurden Gesetzestexte und Signaturen gelesen und die Fragen selbst beantwortet, dann die Modelle. Gegengeprüft: §§ 5, 6a, 10, 75a, 75b, 76a,
76b, 76c ZDG; NOR12067040, NOR40202747, NOR40141477; VwGH-Rechtssätze zu § 6 (9 von 9), § 18 (10 von 12) und § 4 (10 von 41). Grenzfälle wurden
mit `lake env lean` nachgerechnet. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **Waffenverbot, § 6 Abs 3 Z 3 mit § 5 Abs 5** (`Widerruf.Waffenverstoss`, `verstossZaehlt`, `fuehren_hebt_auf`, Befund „Waffenführen rettet
   auch die Ausnahme nicht“). Aufgehoben wird nur, wenn jemand „dem Verbot … zuwidergehandelt hat“. § 5 Abs 5 verbietet Erwerb, Besitz und Führen
   nur für 15 Jahre ab Eintritt der Zivildienstpflicht (Feststellung nach dem 30. 9. 2005) und lässt für Jagd, Schützenvereinigungen und
   Sportschützen Ausnahmen der Landespolizeidirektion von Erwerb, Besitz **und Führen** zu. Der Docstring von `fuehren_hebt_auf` sagt: „Wer eine
   Schusswaffe führt, dessen Zivildienstpflicht ist aufzuheben; die Ausnahme hilft ihm nicht.“ Gegenbeispiele: ein Jäger mit Ausnahmebescheid; eine
   Person im 16. Jahr nach Eintritt der Pflicht. Beide verstoßen gegen kein Verbot. `.erwerbOderBesitz false` trifft den Ausnahmebescheid ebenso.
   Vorschlag: den Konstruktor als „verbotswidrig“ benennen oder Verbotsdauer und Ausnahmebescheid als Eingaben führen, § 5 Abs 5 zitieren und Befund
   und Docstring auf „verbotswidriges Führen“ beschränken. Das Prüfblatt führt § 5 nur als „schon modelliert“ und übersieht diese Voraussetzung.
2. **§ 4 Abs 4 Z 5 mit § 76b Abs 13** (`Einrichtung.keinModulnachweis`). Für vor dem 1. 7. 2019 anerkannte Einrichtungen war der erste Nachweis bis
   30. 6. 2020 zu erbringen. Danach fehlt er, wenn es nie einen gab. `keinModulnachweis ⟨2019,1,1⟩ none ⟨2020,7,1⟩` ergibt `offen`, richtig ist
   `ja`; dasselbe gilt für jede Anerkennung zwischen 1. 7. 2017 und 30. 6. 2019 bis zum dritten Jahrestag. Die Lesart „jünger als drei Jahre:
   offen“ darf nur für Anerkennungen ab dem 1. 7. 2019 gelten.
3. **§ 4 Abs 1 Z 2, „höchstens zwei Monate“** (`Einrichtung.ueberschreitungZulaessig`). „vom Tag `von` bis `bis`“ ist einschließlich zu lesen. Die
   Prüfung `bis ≤ von.plusMonate 2` lässt 1. 3. bis 1. 5. 2027 zu; das sind zwei Monate und ein Tag (zwei Monate: 1. 3. bis 30. 4.). Das Beispiel
   dazu und das Gegenbeispiel mit 2. 5. sind mitzuändern, oder `bis_` wird als erster Tag danach erklärt.

## Klasse 2: wesentliche Lücke oder Überbehauptung

4. **§ 6b Abs 4 Satz 1: der Nachweis fehlt** (`Erloeschen.wiederZivildienstpflichtig`). Die Aufnahme „ist der Zivildienstserviceagentur
   nachzuweisen. Andernfalls wird der Betroffene wieder zivildienstpflichtig.“ Das Modell hat keine Eingabe für den Nachweis: rechtzeitig
   aufgenommen, aber nie nachgewiesen, ergibt `nein`. Unter „Nicht modelliert“ und „Lesarten“ steht nichts davon, `@key p6b/abs4/satz1` behauptet
   den Satz als modelliert. Ob „Andernfalls“ am Nachweis oder an der Aufnahme hängt, ist mindestens eine offene Lesart.
5. **§ 11 Abs 2: maßgeblich ist der vorgeschriebene Antrittstag** (`Aenderung.beginnAbleistung`, `zivildienstleistenderAm`,
   `beginn_ist_monatserster_zdg`). Der Text sagt „an dem … den Dienst anzutreten hat“ und „Hat der Dienstantritt … zu erfolgen“. Der Docstring sagt
   „Zivildienstleistender ist man ab dem Tag des Dienstantritts“, die Eingabe heißt `antritt`, der Befund „Wer … nach dem Ersten antritt“.
   Gegenbeispiel: vorgeschrieben 1. 3., tatsächlich erschienen 2. 4. Nach dem Gesetz ist er seit 1. 3. Zivildienstleistender; mit dem
   tatsächlichen Tag liefert das Modell `false` für März und Ableistung ab 1. 4. Eingabe als „vorgeschriebener Antrittstag“ benennen, Docstrings,
   Befund und `frage_antritt_am_zweiten` (laut Bescheid erst am 2. März) anpassen.
6. **Frage Grundwehrdienst** (`frage_grundwehrdienst_nach_widerruf`). „Sie haben einen Monat Zivildienst geleistet und widerrufen dann“ mit „Ja“.
   Während einer laufenden Zuweisung ruht das Recht (§ 6 Abs 1; `widerrufMoeglich` gibt `nein`, VwGH 2009/11/0196). Nach einem Monat Dienst geht
   der Widerruf nur nach vorzeitiger Beendigung. Die Bedingung fehlt in Frage und Antwort.
7. **Satzname, den es nicht gibt** (`Widerruf.lean`, Befund „Vierzehn Tage zum Umdenken“): `widerruf_spaet_nein` existiert nicht. Die Aussage
   „danach ist er ausgeschlossen“ ist nur durch Beispiele belegt, nicht durch einen Satz. Der Link-Check wird am Namen scheitern.
8. **Gate `stellen` ist rot:** `python3 tools/stellen.py` auf die vier Module meldet 28 Fehler. Sechs Schlüssel gibt es nicht (`p17/s1`, `p18/s1`,
   `p4/abs2/s1`, `p4/abs3/s1`, `p4/abs4/s1`, `p6b/abs1/satz2`; dort liegen `t1` bzw. `s1/satz2`). Dazu 22 Stellen ohne Zuordnung (§ 2a Abs 1 bis 3,
   § 4 Abs 3a, 3b, 6, § 6 Abs 4, § 11 Abs 1, § 17 und § 18 Einleitung, § 19 Abs 1 und 2, § 38 Abs 1 bis 7, § 39 Abs 2 bis 4).
   `hinweise.py` und `zitate.py` sind sauber.

## Klasse 3: kleiner

9. `widerrufMoeglich`: Am Tag der vorzeitigen Beendigung steht `offen`, auch wenn dieser Tag noch innerhalb der 14 Tage liegt. Zustellung 1. 3.,
   Beendigung 10. 3., Widerruf 10. 3. ist sicher möglich (feststehend schlägt offen).
10. `streik_unterbricht_nicht` kommt ohne `streikOderAussperrung` aus: Der Satz sagt nur „ohne Grund nach Z 1 bis 3 keine Unterbrechung“. Name und
    Befundtitel „Streik unterbricht nie“ sagen mehr (mit fehlender Eignung wird auch bei Streik unterbrochen). Besser: Gleichheit
    `unterbrechung {l with streikOderAussperrung := true} = … false`. Das Ergebnis `nein` selbst stimmt; § 7 Abs 4 zählt die Unterbrechungsfälle
    abschließend auf („§ 7 Abs. 3, § 13 Abs. 1, § 16, § 19 Abs. 3 und § 19a Abs. 5“), das wäre der bessere Beleg.
11. `gekuerztAuf` prüft die Plätze nicht: bei 10 Plätzen und 60 Anmeldungen kommt `some 20` als „Kürzung“ heraus. Entweder `plaetze` mitnehmen und
    an `kuerzungErlaubt` binden oder die Voraussetzung im Docstring nennen.
12. `grundwehrdienstRest` rechnet geleisteten Zivildienst in ganzen Monaten; § 6 Abs 5 rechnet „Zeiten“ an, also auch Tage.
13. `vorgesetztenfunktionZulaessig`, `keinModulnachweis`, `keineBedarfsanmeldung`: Höchstfristen, an denen eine Handlung hängt, werden am freien Tag
    weder verschoben noch als offene Lesart geführt (AGENTS.md, „Fristen: Rahmen, Beginn, Richtung“). „Unverschoben“ steht nicht als Lesart mit
    Gegenlesart im Kopf.
14. `frage_eine_pflichtverletzung` setzt `offen` ein und bekommt `offen`; über die Zahl der Verletzungen beweist der Satz nichts. Die Antwort sollte
    den Rechtssatz wiedergeben: Eine einmalige Verletzung kann „ausnahmsweise“ bei entsprechender Schwere genügen.

## Klasse 4: Prosa

15. `frage_neue_erklaerung` beweist nur den 11. 2. 2027, die Antwort nennt „bis einschließlich 10. Februar 2028“ (nur als Beispiel im Modul belegt).
16. `frage_nicht_aufgenommen`: Geprüft wird der 2. 3. 2028. „Ein Jahr nach der Rechtskraft“ wäre der 1. 3. 2028, dort ist die Antwort `nein`.
    Besser „mehr als ein Jahr“. „Die frühere Verlängerung gibt es nicht mehr“ beweist der Satz nicht.
17. `frage_zivildienst_beschwerde` und `frage_streik`: Die Voraussetzungen der Zuerkennung bzw. „anderswo zuzuweisen“ stehen nicht in der Satzaussage.
18. `anerkennungsfaehig`: „Kann die Einrichtung anerkannt werden?“ lässt Antrag und die Sperre des § 4 Abs 5 weg; „geeignet und in Betracht
    kommend“ trifft es.
19. `widerrufMoeglich` nimmt eine `beendet` vor der `zustellung` an und gibt dann `ja`.

## Ohne Befund

* Eigene Grenztage stimmen mit dem Modell: 1. 3. 2027 bis 15. 3. ja, 16. 3. nein; Schaltjahr (Zustellung 20. 2. 2028: 5. 3. Sonntag, 6. 3. offen);
  Ruhen nach § 6 Abs 6 bis 10. 2. 2028 und vom 29. 2. 2028 bis 28. 2. 2029; Modul 10. 3. 2024 bis 10. 3. 2027.
* Die Zitate in „…“ sind wörtlich. Die Angaben zu den früheren Fassungen (NOR12067040, NOR40202747, NOR40141477) stimmen.
* Rechtssätze 2009/11/0196, 99/11/0219, Ro 2022/11/0016, 2001/11/0203, 91/11/0128, 2001/11/0191, Ro 2021/11/0009 (J04) und Ra 2024/11/0112 (L01)
  stimmen mit dem Wortlaut. Die Abfrage zu § 6 wurde wiederholt: 9 Treffer, wie im Prüfblatt.
* Prüfblatt: §§ 6a, 10 Abs 3 und 4, 75a nachgelesen, die Einordnung „ohne Wirkung“ trägt. Bei § 75b trägt sie auch; er verweist aber auf § 5 Abs 5
  (Befund 1).
* `aufschiebendeWirkung`, §§ 17 bis 19 (bis auf Befund 10), `inBetracht`, `widerrufen`, `neuePlaetzeGesperrt`, `meldepflicht`, `voraussetzungen` zu
  § 6b: kein Fehler gefunden. Die Annahme zum Inkrafttreten der Novelle 2024 (§ 76c Abs 39) ist offengelegt.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| 1 | Konstruktoren von `Waffenverstoss` als Handlungen entgegen dem Verbot beschrieben, Befund und Docstring darauf beschränkt; 15 Jahre und Ausnahmebescheid unter Befund und ‚Nicht modelliert‘ (Verstoß als Eingabe). |
| 2 | `keinModulnachweis`: vor dem 1. 7. 2019 anerkannte Einrichtungen ohne Nachweis ergeben nach dem 30. 6. 2020 `ja`; Beispiel ergänzt. |
| 3 | `ueberschreitungZulaessig` prüft `bis` vor dem Tag zwei Monate nach `von`; Beispiele 30. 4. und 1. 5. |
| 4 | `wiederZivildienstpflichtig` hat die Eingabe `nachgewiesen`; rechtzeitig, aber nicht nachgewiesen ergibt `offen`; Beispiel ergänzt. |
| 5 | Docstrings, Befund und Frage nennen den vorgeschriebenen Antrittstag. |
| 6 | Frage zum Grundwehrdienst setzt die vorzeitige Beendigung voraus und beweist den Widerruf danach mit. |
| 7 | Satz `widerruf_spaet_nein` bewiesen, mit Beispiel. |
| 8 | Falsche Schlüssel berichtigt, offene Absätze zugeordnet oder mit Grund als nicht modelliert markiert; `stellen.py` ohne Fehler (Warnungen auf Satzebene bleiben). |
| 9 | Am Tag der Beendigung zählt die noch laufende Vierzehntagefrist (`ja`); Beispiel ergänzt. |
| 10 | Ersetzt durch `streik_ohne_einfluss_auf_unterbrechung` (Gleichheit mit und ohne Streik). |
| 11 | `gekuerztAuf` verlangt `kuerzungErlaubt`; Beispiel ergänzt. |
| 12 | Unter ‚Nicht modelliert‘ vermerkt. |
| 13 | Die Dreijahresfristen laufen über den Kalenderbaustein; die offenen Tage stehen als Lesart mit Gegenlesart im Kopf. |
| 14 | Antwort gibt den Rechtssatz mit ‚nur ausnahmsweise‘ wieder. |
| 15 | Die Frage beweist jetzt auch den 10. und 11. 2. 2028. |
| 16 | Die Frage nennt den 2. 3. 2028. |
| 17 | Die Satzaussagen enthalten die Zuerkennung auf Antrag und die andere Einrichtung. |
| 18 | Docstring von `anerkennungsfaehig` nennt nur die sachlichen Voraussetzungen. |
| 19 | Am Feld `beendet` steht, dass der Tag nicht vor der Zustellung liegt. |

Nach der Erledigung kein zweiter Review-Durchgang.

Nachtrag aus der Schlussprüfung (Datumsregeln): Jedes Modul hat einen Abschnitt ‚Geltungsbeginn‘; der Tag heißt `stichtag`;
`anerkennungsfaehig`, `ueberschreitungZulaessig`, `kuerzungErlaubt` und `gekuerztAuf` geben für frühere Tage `none` (der reine Vergleich steht
in `unterSiebzigProzent`).
