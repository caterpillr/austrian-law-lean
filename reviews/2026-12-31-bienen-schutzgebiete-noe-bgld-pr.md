# Review: NÖ Bienenzuchtgesetz (20000612) und Bgld. Belegstellen-Verordnungen (20000048, 20000068)

Unabhängige Prüfung am 31. 12. 2026. Keine Rechtsauskunft. Pfade unter `AustrianLawLean/`.

## Blinde Nachrechnung (nur Gesetzestext und Fragen, vor dem Modell)

* 150 m: nein, außer alle Nachbarn vereinbaren es (199 m nein, 200 m ja). Meldung 7. 5. für 8. 5.: nein; spätester Tag 3. 5.
* Meldung Mo 3. 5. 2027: Werktage 4., 5., 7. 5. (6. 5. Feiertag), am 10. 5. bewilligt.
* 120 Königinnen: 15 Vatervölker (50: 10, 100: 10, 101: 15). 3000 €: nein (2500 € ja).
* Mitterpullendorf: neue Wanderung unzulässig; Radius 5 km, die Grenze zählt mit.
* Alle Antworten in `Fragen/Bienenzucht.lean` stimmen damit überein. Abweichungen nur außerhalb der Fragen (2.1 bis 2.3).

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zu Text oder Projektregeln)

1. **Samstag ist fest kein Werktag** (`NOeBZG/Wanderung.lean`, Lesart 2, `naechsterWerktag` = `werktagAvg`). § 33 Abs 2 AVG verschiebt Fristenden und definiert nicht „Werktag“; das Projekt zählt den Samstag sonst als Werktag (`Grundlagen/Fristende.lean`, Annahme 8). Gegenbeispiel (nachgerechnet): Meldung Do 20. 5. 2027, Untersagung Di 25. 5.: Modell `nein`; mit Samstag als Werktag endet die Frist am Mo 24. 5., die Zuwanderung wäre bewilligt. Offene Lesart im Code entschieden: beide Enden rechnen, dazwischen `offen`. Ebenso Karfreitag und 24. 12.
2. **§ 2 Abs 2 letzter Satz** (`NOeBZG/Abstand.lean`, `mindestMeter`): „der gegenüber anderen Grundstücken einzuhaltende Abstand“ umfasst dem Wortlaut nach auch die 10 m an der Flugfront, nicht nur die 5 m. Das Modell sagt für 4 bis 9 m mit Hindernis fest `false`. Die weite Lesart liegt mindestens ebenso nahe; Ergebnis dort `offen`.
3. **Untersagung vor 2026** (`untersagungsgrund`): § 8 Abs 2 alt (`LNO40004729`) nennt Seuche (Z 2) und Sicherheit (Z 3) genauso. `untersagungsgrund ⟨2025,6,1⟩ true false` gibt `none`, obwohl der Grund feststeht. Richtig: bei Seuche oder Gefahr `some true`, sonst `none` (Wanderkarte unbekannt).

## Klasse 3 (überzogen, fehlende Teile)

1. **§ 1 Abs 8 fehlt ganz** (kein Modul, auch nicht unter „Nicht modelliert“): Verbringen bei Erwerb oder Veräußerung und im Umkreis von 5 km um den Heimbienenstand zur Entwicklung von Ablegervölkern ist keine Wanderung. Die Ausnahme wirkt auf §§ 6, 8 und über § 1 Abs 7 auf § 7; `wanderungZulaessig false .ja = .nein` ist dort falsch. Auch die Heim-/Wanderstand-Eigenschaft (§ 1 Abs 6, 7) ist keine Eingabe, anders als PRUEFBLATT zu § 1 sagt.
2. **§ 11 ist nicht „ohne Wirkung“.** LVwG-AV-1117/001-2016 (gelesen): Antrag auf eine Buckfast-Belegstelle abgewiesen, weil nach der Verordnung über Bienenrassen (LGBl. 6320/1-0) nur Carnica zugelassen ist. § 11 reicht über die Verordnung in § 9 (und § 12 Abs 1 Z 17). Der Kopf von `NOeBZG/Schutzgebiet.lean` („nur überflogen“) und PRUEFBLATT sollten das nennen; mindestens unter „Nicht modelliert“.
3. **„zulässig“ ohne alle Voraussetzungen.** `wanderungZulaessig` gibt `.ja` auch für das Schutzgebiet (§ 10 Abs 4) oder trotz Untersagung; `neueWanderungZulaessig false = true` (Bgld.) sagt „zulässig“, geprüft ist nur das Verbot des § 2 Z 1. Umbenennen oder Docstring einschränken.
4. `wandervolkDarfBleiben true` setzt still voraus, dass das Volk schon beim Inkrafttreten dort stand; für ein später eingebrachtes Volk wäre die Antwort falsch. Als Eingabe führen.
5. **„Keine Wirkung“ bei §§ 3 bis 5 (PRUEFBLATT) trifft nicht zu:** § 3 hat eine Bedingung (nur außerhalb eingefriedeter Grundstücke), § 4 ebenso (Beseitigen, wenn die Ursache im eigenen Stand liegt), § 5 wurde in LVwG-S-235 angewandt. Alle sind mit Tatsachen modellierbar, ebenso § 10 Abs 4. Entweder modellieren oder den Grund ehrlich angeben.

## Klasse 4 (kleinere Unschärfen)

* `NOeBZG/Strafen.lean` Z. 7 und 23, `Wanderung.lean` Z. 9 und 30: verstümmelter Platzhalter „Fassung bis 2025 …“; Dokumentnummern `LNO40004733`/`LNO40004729` nennen.
* `Abstand.lean` Z. 54: Befund verweist auf „PR-Text“. `Wanderung.lean`: „das Ende der dritten Werktag“. `Schutzgebiet.lean`: „den Unterschreiten“.
* `Schutzgebiet.lean` Z. 44: das »…«-Zitat steht nicht in der Zeile der ECLI, das Gate prüft es daher nicht.
* `noe_beispiel_bewilligung` prüft `forschungBeeinflusst = true` nie (Mutant „nur erstes Argument“ überlebt). Docstring: „als `nein`“ bei einem `Bool`; `false` heißt nicht „bewilligungsfähig“ (abgelegen, bienenleer, § 11 ungeprüft).
* Radius in ganzen Kilometern (10,5 km nicht eingebbar). Befund „in den Fassungen unverändert“ ist richtig (`LNO40004733`), aber nicht durch den genannten Satz bewiesen.
* § 13 fehlt unter „Nicht modelliert“. „Entscheidung nicht gelesen“ (S-235) kann nachgezogen werden. PRUEFBLATT Abschnitt 3 („Abfrage steht aus“) ist veraltet.

## Rechtsprechung (Nachprüfung)

* VwGH 2008/07/0140: Zitat wortgleich im Entscheidungstext; Gegenstand (Widerruf) und Fassung LGBl. 6320-3 stimmen.
* LVwG-AV-1117/001-2016: widerspricht keiner Lesart, siehe 3.2. LVwG-S-235/001-2025: § 5, § 12 Abs 1 Z 4, Dauerdelikt, Rahmen 2500 €; kein Widerspruch.
* Bgld.-Verordnungen: § 1 und § 2 Z 1 und Z 2 Satz 1 wie im Modell; Z 2 Satz 2 bis 4 und Z 3 als nicht modelliert ausgewiesen.
* Nicht geprüft: § 6 in der Fassung bis 2025 (nicht im Zwischenspeicher).

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2.1 (Samstag) | Zwei Fristenden (mit und ohne Samstag, Karfreitag, 24. Dezember); dazwischen `offen` (`noe_beispiel_samstag`). |
| Klasse 2.2 (10 m Flugfront) | `genuegt` antwortet dort mit Hindernis für 4 bis 9 m `offen`. |
| Klasse 2.3 (Untersagung vor 2026) | Seuche oder Gefahr ergeben `ja`, sonst `none`. |
| Klasse 3.1 bis 3.4 | § 1 Abs 8 und § 10 Abs 4 unter „Nicht modelliert“; § 11 mit LVwG-AV-1117 genannt; `wanderungNachParagraf6`, `neueWanderungVerboten`; `wandervolkMussAbziehen` nimmt den Bestand bei Inkrafttreten als Eingabe. |
| Klasse 3.5 | §§ 3 bis 5: nicht modelliert, weil keine Frist, Zahl oder Schwelle; nicht „ohne Wirkung“ (Pflichten mit Bedingungen). |
| Klasse 4 | Dokumentnummern der alten Fassungen, Tippfehler, Verweis auf den PR-Text, Zitatzeile, fehlende Beispiele, § 13. Der Radius bleibt in ganzen Kilometern (Lesart im Kopf). |
