# Wiener Garagengesetz 2008: Gebäudearten, Umbau, Erfüllung, Ladeinfrastruktur (24. Dezember 2026)

## Umfang

Neue Module `WrGarG/Gebaeudearten`, `WrGarG/Aenderung`, `WrGarG/Erfuellung`, `WrGarG/Ladeinfrastruktur` und
`Fragen/GaragenUmfang`, Änderungen in `WrGarG/Ausstattung` und `WrGarG/Stellplatzverpflichtung`. Die Fragen und
Grenztage wurden zuerst blind aus dem Gesetzestext (RIS, Fassung 22. 12. 2026) beantwortet und dann mit dem Diff
verglichen. Gelesen außerdem die gespeicherten Kopien von LGBl. 37/2023, LGBl. 25/2026 und der Entscheidungen. Es wurde
nicht gebaut.

## Funde

Klasse 1 (verdrehte Ungleichung oder Rundungsrichtung): kein Fund.

### Klasse 2: sachliche Widersprüche

1. **Alte Sicherstellung ohne Entfernungsprüfung** (`WrGarG/Erfuellung.lean`, `ausserhalb`, `umkreis_radius`).
   § 62 Abs 10 erhält nur Sicherstellungen „im Sinne des § 51“ und wendet im Übrigen dieses Gesetz auf sie an. Schon die
   Vorgängerbestimmung (§ 37 Abs 1) verlangte „zirka 500 m“; VwGH 2006/05/0182 verneint gerade dafür eine Sicherstellung
   in 940 m, die 2005 vorgelegt wurde. Das Modell sagt `ausserhalb true true 5000 .nein = .ja`.
   Korrektur: `altSicherstellung` darf die Entfernungsprüfung nicht überspringen (den Zweig streichen oder höchstens
   `.offen` liefern). Satz, Docstring („ohne Prüfung der Entfernung“) und Kopf anpassen.

2. **Beherbergungsstätte: „Ja, acht Pkw-Stellplätze“** (`Fragen/GaragenUmfang.lean`, `frage_hotel`).
   § 50 Abs 1 Z 2 sagt „ein Stellplatz oder für je 30 … ein Busstellplatz“. Acht Pkw-Stellplätze sind also nicht zwingend,
   und die Antwort nennt die Alternative im nächsten Satz selbst.
   Korrektur: „**Antwort:** Nein, nicht zwingend: Der Wortlaut lässt statt der acht Pkw-Stellplätze (je 5 Einheiten) auch
   einen Busstellplatz (je 30) zu; ob gemischt werden darf, ist offen. Beide Zahlen gelten vor Zone und Ausgleich.“

3. **Bewilligungspflicht ohne die Ausnahme der BO** (`WrGarG/Ladeinfrastruktur.lean`, `bewilligungspflichtLadenGeltend`,
   `bewilligungspflichtLaden`). § 3 Abs 1 beginnt mit „Sofern nicht § 62 oder § 62a der Bauordnung für Wien zur Anwendung
   kommt“. Die Voraussetzung fehlt, das Modell liefert auch dann `some true`.
   Korrektur: Eingabe für die Anwendung der §§ 62, 62a BO ergänzen (dann keine Bewilligung nach § 3 Abs 1) oder den
   Ergebnistyp als „vorbehaltlich §§ 62, 62a BO“ führen.
   Dazu: Ob „auf Stellplätzen auf Parkdecks sowie in Garagen“ auch die Ladepunkte über 22 kW oder nur die
   Batteriewechselpunkte einschränkt, ist grammatisch nicht zwingend. Die Lesart als solche nennen; `false` im Freien
   besagt außerdem nur „nicht nach Z 4“.

### Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

4. **Widmungsfrage ohne Zonenvorbehalt** (`Fragen/GaragenUmfang.lean`, `frage_widmung_zwei_m2`). Die anderen Antworten
   sagen „vor Zone“, diese sagt „Ja, einer“. In Zone 1 sind es 0,7 und 1,4 Stellplätze; die Rundung ist offen, der
   Zuwachs kann 0 sein. Korrektur: „Ja, einer, vor Zone und Ausgleich.“ Ebenso im Doc-Kommentar von
   `widmungsZusatzAm` („die Zahl der zusätzlich zu schaffenden Stellplätze“).

5. **„Muss gebaut werden“ ohne § 51** (`Fragen/GaragenUmfang.lean`, `frage_gleiche_kosten`). Die Pflicht gilt auch als
   erfüllt, wenn der Stellplatz außerhalb errichtet und vertraglich sichergestellt wird.
   Korrektur: „… wenn er auf dem Bauplatz möglich und zulässig ist und die Pflicht nicht nach § 51 außerhalb erfüllt
   wird.“

6. **Erlöschen: Fassungsverweis weggelassen** (`WrGarG/Aenderung.lean`, `Erloeschensantrag.umfangGewahrt`, `erloeschen`).
   § 48 Abs 4a verlangt den Umfang nach §§ 48 und 50 „in der nach Inkrafttreten des Gesetzes LGBl. für Wien Nr. 26/2014
   geltenden Fassung und § 50a“. Der Doc-Kommentar („nach §§ 48, 50 und 50a“) legt die heutige Fassung nahe, und
   `WrGarG/Gebaeudearten` rechnet nur diese.
   Korrektur: Den Wortlaut in den Doc-Kommentar der Eingabe übernehmen und sagen, dass diese Fassung nicht modelliert ist.

7. **Geltungsbeginn zu weit behauptet** (Köpfe von `Gebaeudearten`, `Aenderung`, `Erfuellung`, `Ladeinfrastruktur`:
   „geben die Funktionen `none`“). Ohne Stichtag sind etwa `zonenBedarf`, `busstellplaetze`, `kleingartenBedarf`,
   `gestundet`, `wohnUmbau`, `regulativZulaessig`, `erloeschen`, `ausserhalb`, `jeStellplatz`, `wegfallAbgabe`,
   `behindertenLadepunktErfuellt`. `abs3c` und `abs3e` haben kein `anhaengig`.
   Korrektur: „Die Funktionen mit Stichtag (Namen nennen) geben …; die übrigen rechnen das geltende Recht.“

8. **Büro über `pflichtNichtWohn`** (`WrGarG/Ladeinfrastruktur.lean`). Die Funktion liefert für jedes Nicht-Wohngebäude
   `n / 5` Ladepunkte; für Bürogebäude gilt nach § 6 Abs 3d `n / 2`. Der Doc-Kommentar sagt das nicht.
   Korrektur: „für Bürogebäude die Ladepunktzahl aus `ladepunkteBueroGeltend`“ ergänzen.

### Klasse 4: kleinere Unschärfen

9. `erloeschen`: Volle Monate verlieren Tage. Fünf Jahre und zehn Tage sind „mehr als fünf Jahre“, als
   `monateUngenutzt = 60` aber `.nein`. Korrektur: Tage als Einheit oder „angefangene Monate“ als Annahme nennen.
10. `terminStand`: Das Fristende 1./4. Jänner 2027 und 1./3. Jänner 2033 ist von Hand gesetzt; AGENTS.md verlangt die
    Bausteine aus `Grundlagen/Fristende`. Die Tage selbst stimmen (1. 1. 2027 Freitag, 1. 1. 2033 Samstag).
11. `ladepunkteBueroGeltend`: `none` entsteht auch bei Lage `getrennt` oder `erfasst = false`, der Doc-Kommentar nennt
    nur die Kostenschwelle. Korrektur: „Erfüllt die Renovierung die Voraussetzungen des Abs 3a Satz 4 nicht …“.
12. `frage_neunhundertfuenfzig_meter`: hängt von Fund 1 ab (mit alter Sicherstellung derzeit „Ja“).
13. `abgabeAm` wendet `wienEinheitssatz` (16 320 Euro, Stand RIS 7. 12. 2026) ab dem 14. 12. 2023 an. Seit wann die
    Verordnung diesen Satz nennt, ist im Repository nicht belegt und hier nicht geprüft. Korrektur: Fundstelle und
    Inkrafttreten nachtragen oder den Vorbehalt nennen.
14. `GemeindeAbg/Ausgleichsabgaben`, `## Nicht modelliert`, nennt Gebäudearten, Kleingärten und Haftung weiter als
    nicht modelliert; für Wien sind sie es jetzt. Verweis auf `WrGarG` ergänzen.
15. § 5 (dreimal so viele Stellplätze, wie auf der Straße untergehen) und § 4 Abs 10 (Einkaufszentrum, zwei Drittel)
    sind Zahlenregeln. Sie ändern den Umfang nach § 50 nicht, sind aber modellierbar; `Ausstattung` führt sie als nicht
    modelliert. Kein Änderungsbedarf in diesem Paket.

## Geprüft ohne Fund

* Wortlautzitate der neuen Köpfe stehen im Gesetzestext.
* Geltungsbeginn 14. 12. 2023 (LGBl. 37/2023) und 15. 7. 2026 (LGBl. 25/2026), Art. V beider Novellen.
* § 6 Abs 3c: 31. 12. 2026 Frist läuft, 1. bis 4. 1. 2027 offen, 5. 1. 2027 verletzt; 500 m und 940 m nach § 51.
* § 6 Abs 3b: kein Ladepunkt bei der Renovierung; Schwellen 3, 5, 20 Stellplätze, 10 vH, 25 vH, 22 kW, 3,7 kW.
* VwGH 2006/05/0182: die zitierten Sätze zum Radius und zu 940 m stehen in der gespeicherten Entscheidung.
* LVwG Wien VGW-111/026/2854/2015: Sicherstellung für die Dauer der Verpflichtung, abgelaufener Mietvertrag genügt nicht.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `Erfuellung.ausserhalb` überspringt die Entfernung nur noch bei einer schon behördlich anerkannten alten Sicherstellung (`altAnerkannt`, § 62 Abs 10 erhält Gültigkeit und Anerkennung); sonst gilt die Entfernungsregel. |
| 2 | Behoben: `Fragen.GaragenUmfang.frage_hotel` antwortet „Nein, nicht zwingend“ (Busstellplatz als Alternative). |
| 3 | Behoben: Eingabe `ausnahmeBO` (§§ 62, 62a BO) in `Ladeinfrastruktur.bewilligungspflichtLaden`; Ortsangabe als Lesart genannt. |
| 4, 5 | Behoben: Fragen und Docstring nennen „vor Zone und Ausgleich“ bzw. § 51. |
| 6 | Docstring von `Erloeschensantrag.umfangGewahrt` nennt die Fassung nach LGBl. Nr. 26/2014 als nicht eigens modellierte Eingabe. |
| 7 | Köpfe eingeschränkt auf die Funktionen mit Stichtag. |
| 8 | Docstring von `pflichtNichtWohn` verweist für Büros auf Abs 3d. |
| 9, 11 | Docstrings ergänzt. |
| 10 | Unverändert: die Tage sind nachgerechnet; der Termin ist als Lesart offen (1. bis 4. Jänner 2027). |
| 12 | Mit Fund 1 erledigt. |
| 13 | Behoben: `Erfuellung.abgabeAm` nimmt den Einheitssatz als Eingabe (seit wann 16.320 Euro gelten, ist nicht geprüft). |
| 14, 15 | Nicht geändert: außerhalb dieses Pakets (`GemeindeAbg/Ausgleichsabgaben.lean`) bzw. weiter nicht modelliert. |
