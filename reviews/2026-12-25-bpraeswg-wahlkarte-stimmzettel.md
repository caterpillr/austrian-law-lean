# Review: BPräsWG, Wahlkarte, Stimmzettel, Zählung, Einspruch, Ausschreibung (25. 12. 2026)

Geprüft: `AustrianLawLean/BPraesWG/Stimmzettel.lean`, `Wahlkarte.lean`, `Verfahren.lean`,
`AustrianLawLean/Fragen/BPraesWahlTag.lean`, die Änderungen an `Ergebnis.lean` und `Wahlvorschlag.lean`. Methode:
`.agents/skills/semantische-pruefung/SKILL.md`; Antworten und Grenztage wurden vor dem Lesen des Modells aus dem
Wortlaut bestimmt. Inoffiziell, keine Rechtsauskunft.

Klassen: 1 = falsches Ergebnis gegen das Gesetz, 2 = überzogen oder irreführend, 3 = fehlender Test oder nicht
markierte Lesart, 4 = Prosa.

## Ergebnis

Ein Fund der Klasse 1, drei der Klasse 2, zwei der Klasse 3, mehrere der Klasse 4. Die Grenztage stimmen mit der
eigenen Rechnung überein: 19. 4. 2028 (vierter Tag), 21. 4. 12.00 Uhr, Ausschreibungstag eingeschlossen, Auskunft
bis 22. 5., Löschung frühestens 23. 5., Einspruch bis Dienstag 19.00 Uhr, `none` vor dem 1. 1. 2024. Die Antworten
in den Fragen stimmen im Ergebnis; bei der Kuvert-Frage ist die Begründung für die Briefwahl falsch (Fund 1).
`tools/zitate.py` über die drei Module: ohne Befund.

## Funde

### 1 (Klasse 1): Beschriftetes Kuvert in der Briefwahl ist nichtig, nicht „ungültige Stimme“

`Stimmzettel.kuvertUrteil`, `beurteileKuvert`, `beschriftet_ungueltig`, Kopf `## Spannungen`,
`Fragen.BPraesWahlTag.frage_kuvert_beschriftet`.

§ 10 Abs 5 Z 12 BPräsWG (`NOR40250961`): Die Stimmabgabe im Weg der Briefwahl ist nichtig, wenn „das Wahlkuvert
abgesehen vom Aufdruck gemäß § 10b Abs. 1, beschriftet ist“. Nach § 14a Abs 1 werden solche Wahlkarten nicht in
die Ergebnisermittlung einbezogen. Das Modell gibt für jedes beschriftete Kuvert `.ungueltig`; die Stimme zählt
damit in `ungueltige` und in der Summe der abgegebenen Stimmen (§ 14 Abs 1 lit a und b). Beispiel: drei gültige
Briefwahlstimmen und ein beschriftetes Briefwahlkuvert ergeben im Gesetz 3 abgegebene und 0 ungültige, im Modell
4 und 1. `Briefwahl.lean` modelliert Z 7 bis 12 nicht, der Kopf von `Stimmzettel.lean` nennt § 10 Abs 5 nicht.
Dasselbe betrifft die Kuvert-Fälle der Z 8 bis 11 (falsches oder mehrere Wahlkuverts in der Wahlkarte).

Vorschlag: `Kuvert` bekommt ein Pflichtfeld für den Weg (Urne oder Briefwahl) und `Urteil` bzw. das Ergebnis des
Kuverts einen eigenen Ausgang „nichtig, nicht einzubeziehen“, der in keiner Summe zählt; mindestens aber
`kuvertUrteil` ausdrücklich auf die Stimmabgabe in der Wahlzelle beschränken (Name, Kopf, `## Nicht modelliert`)
und die Antwort der Frage um § 10 Abs 5 Z 12 ergänzen. Beim zweiten Wahlgang nennt Z 12 nur den Aufdruck nach
§ 10b Abs 1 (sinngemäß nach § 20 Abs 2).

### 2 (Klasse 2): „Genau dann zulässig“ ohne die Antragsvoraussetzungen der Fälle nach Abs 2

`Wahlkarte.antragZulaessig`, `schriftlich_ohne_uebergabe_gdw`.

§ 5a Abs 4 verlangt im Fall des Abs 2 außerdem das ausdrückliche Ersuchen um den Besuch der besonderen
Wahlbehörde samt Angabe der Räumlichkeiten, bei Personen in öffentlichem Gewahrsam eine behördliche Bestätigung;
der Antrag ist bei der Gemeinde des Wählerverzeichnisses zu stellen. Nichts davon ist Eingabe oder ausgewiesene
Annahme. Ein Häftling ohne Bestätigung erhält `some true`, und der Satz behauptet „genau dann zulässig“. Unter
`## Nicht modelliert` stehen nur Identität und Amtsstunden. Ob das Fehlen den Antrag unzulässig macht, sagt der
Text nicht.

Vorschlag: Annahme im Doc-Kommentar und in `## Nicht modelliert` nennen (auch das nachträgliche Ersuchen bis zum
zweiten Tag, 12.00 Uhr) und den Satz auf „Form, Grund, eigene Person und Frist“ beschränken, oder die Angaben als
Eingaben führen.

### 3 (Klasse 2): Richtigstellung ohne Begründung ist nicht ausgeschlossen

`Verfahren.einspruchsweg`, `richtigstellung_nur_zulaessig`.

§ 16 Abs 2 Satz 2: Fehlt die Begründung, „kann“ der Einspruch ohne weitere Überprüfung abgewiesen werden. Die
Bundeswahlbehörde darf also auch prüfen; was folgt, wenn sie dabei die Unrichtigkeit sieht, sagt der Text nicht.
Das Modell liefert bei `begruendet = .nein` nie `.richtigstellen`, und der Satz behauptet „Richtiggestellt wird nur
auf einen zulässigen, begründeten Einspruch“ (Umkehrschluss aus Abs 3, AGENTS.md „kann“).

Vorschlag: Docstring und Satz als Aussage über den Weg des Abs 3 fassen und die Lesart nennen, oder bei
`begruendet = .nein` und `unrichtig = .ja` `.offen` geben.

### 4 (Klasse 2): „geben die Funktionen `none`“ stimmt für `anspruch` und `duplikat` nicht

`Wahlkarte.lean`, Kopf `## Geltungsbeginn`. `anspruch` und `duplikat` haben keinen Wahltag und antworten auch für
Wahlen vor 2024; § 5a Abs 2 wurde durch BGBl. I Nr. 7/2023 geändert (§ 28 Abs 16).

Vorschlag: die Funktionen mit Stichtag aufzählen und sagen, dass `anspruch` und `duplikat` die geltende Fassung
ohne Datumsprüfung abbilden, oder ihnen den Wahltag geben.

### 5 (Klasse 3): Nicht markierte Umkehrschlüsse

* `Wahlkarte.rechtzeitig`: Die verlängerte schriftliche Frist gilt nur bei Übergabe an eine bevollmächtigte
  Person. Ob sie auch gilt, wenn die antragstellende Person die Karte selbst abholen kann, sagt der Text nicht;
  als Lesart nennen (auch in der Antwort zu `frage_freitag`).
* `Verfahren.kundzumachen`: `.stattgegeben` ergibt `false`. § 22 ordnet die Kundmachung nur für die zwei anderen
  Lagen an; die Anfechtung kann auch nur einen Teil des Wahlverfahrens betreffen (§ 21 Abs 2). Als Lesart
  ausweisen oder `.offen` bzw. `none` geben.

### 6 (Klasse 3): Fehlende Grenzbeispiele

`verordnungEntspricht` prüft nur den 31. 3. 2012, nicht den 1. 4. 2012. `Verfahren.zulaessig` hat kein Beispiel
für `eingang = verlautbarung`.

### 7 (Klasse 4): Prosa

* `Wahlkarte.lean`, `## Befunde`: „hat mehr Zeit“ ist strenger als `muendlich_weiter` (nur Einschluss; die echte
  Mehrzeit zeigt ein Beispiel). Besser „mindestens so viel Zeit“.
* `Wahlkarte.duplikat`: unbrauchbar, offen, nicht unterschrieben, aber noch nicht retourniert ergibt
  `.nichtGeregelt`, obwohl der Text die Ausstellung erst „nach Erhalt“ vorsieht; der Fall gehört in den
  Doc-Kommentar.
* `Stimmzettel.lean`, `## Nicht modelliert`: § 13 Abs 3 Satz 2 (Beilagen) fehlt.
* `ungueltige_aendern_wahl_nicht` entfaltet fast nur die Definition der Zählung; nicht als Schlüsselsatz in der
  Modultabelle führen.
* `Verfahren.kundzumachen`: `verlautbarung` meint die nach § 21 Abs 1, nicht die der Landeswahlbehörden aus dem
  Abschnitt davor; im Doc-Kommentar nennen.

## Prüfblatt und Rechtsprechung

* Nachgelesen: § 5, § 25a, § 26 (als „no effect“ geführt): trifft zu.
* Die Zeile zu § 10 („Briefwahl, bestehend“) trägt nicht: § 10 Abs 5 Z 7 bis 12 sind nicht modelliert und ändern
  das Ergebnis der neuen Kuvert-Prüfung (Fund 1). Einordnung auf „changes a result“ ändern.
* Wiederholt: VfGH zu `BundespräsidentenwahlG 1971 §12`, Rechtssätze und Entscheidungstexte je 0 Treffer. VfGH
  WI-2/96 zu `NRWO 1992 §78` (Rechtssatz gelesen) trägt die Wiedergabe im Kopf von `Stimmzettel.lean`; die
  Übertragung ist dort als Analogie gekennzeichnet.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `Kuvert.briefwahl`, Ausgang `Urteil.nichtig` (zählt in keiner Summe, `abgegebene`), Satz `beschriftet_briefwahl_nichtig`, Kopf, ‚Nicht modelliert‘ (Z 1 bis 4, 7 bis 11) und Frage ergänzt. |
| 2 | Zuständigkeit und Erfordernisse der Abs-2-Fälle als Annahme in ‚Nicht modelliert‘ von `Wahlkarte.lean` genannt. |
| 3 | Satz als `richtigstellung_auf_dem_weg` umbenannt, Docstring und Befund auf den Weg des Abs 3 beschränkt. |
| 4 | `anspruch` und `duplikat` haben jetzt den Wahltag und geben davor `none`. |
| 5 | Selbstabholung als Lesart ausgewiesen; `kundzumachen` gibt nach stattgegebener Anfechtung `none`. |
| 6 | Beispiele für den 1. April 2012 und für den Eingang im Zeitpunkt der Verlautbarung ergänzt. |
| 7 | Befund, Doc-Kommentare, ‚Nicht modelliert‘ (§ 13 Abs 3 Satz 2) und Modultabelle angepasst. |
