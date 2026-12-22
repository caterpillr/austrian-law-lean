# Review PR #1250 (caterpillr): KGEG, PolBEG, VOEG, Wiener Leichen- und Bestattungsgesetz

Zweiter Leser, 22. 12. 2026. Umfang `git diff origin/main...HEAD`. Nichts geändert.

**Ergebnis:** 1 × K1, 2 × K2, 4 × K3, 2 × K4. So nicht mergen: Befund 1 (falsches Ergebnis) und Befund 6 (das Zitat-Gate schlägt an).

Die Fassungen sind aktuell: Alle Dokumentnummern in den vier `stand/`-Dateien stimmen mit dem RIS-Abruf vom 22. 12. 2026 überein. Die neun Module, beide `Fragen/` und der `Fall` bauen mit `--wfail`.

## Befunde

### 1. K1: VOEG § 4 Abs 1 Z 4, das Modell sagt »nein«, wo der OGH den Fachverband haften lässt
`AustrianLawLean/VOEG/Anspruch.lean:119` (`keineDeckungspflicht : Bool`), `:144` (`z4W`), `:60-65` (Rechtsprechung), `:72` (»Nicht modelliert«).

§ 4 Abs 2 Satz 2 VOEG: „Der Fachverband kann gegen einen Entschädigungsanspruch nicht einwenden, dass ein Haftpflichtiger Ersatz zu leisten habe, oder dass ein Haftpflichtversicherer einzutreten habe, wenn dieser seine Deckungspflicht bestreitet.“

OGH 21. 2. 2013, 2 Ob 185/12p (Text jetzt gelesen; RS0128776): Ein mitversicherter Lenker hatte jemanden angefahren, die Versicherung lehnte wegen Vorsatzes ab. Wegen § 152 VersVG schuldete sie dem Geschädigten über den Halter trotzdem Deckung. Der Fachverband haftete dennoch: »Der Umstand, dass in § 4 Abs 1 Z 4 VOEG - als Voraussetzung für die Entschädigungspflicht des Fachverbands - davon die Rede ist, dass der Haftpflichtversicherer nicht zur Deckung verpflichtet ist, ändert nichts am Einwendungsausschluss des § 4 Abs 2 letzter Satz VOEG.«

Im Modell ist in diesem Sachverhalt `keineDeckungspflicht = false` (die Versicherung schuldet in Wahrheit), also `fallNachAbs1W = nein`. Das ist die Ansicht der Erstinstanz, die aufgehoben wurde.

Der Modulkopf stützt die eigene Eingabe auf RS0080553 und schließt daraus das Gegenteil. Er erklärt § 4 Abs 2 zur bloßen Zahlungsregel, »nicht für die Fallauswahl«. RS0122848 und RS0122849 (zum VerkOG, vom OGH fortgeschrieben) betreffen denselben Punkt und auch die strittige Deckung bei Z 1 (`keinVertrag : Bool`).

**Vorschlag:** Eingabe `deckungBestritten` (Versicherer lehnt wegen vorsätzlicher Herbeiführung ab); Z 4 greift, wenn keine Deckungspflicht besteht *oder* der Versicherer mit dieser Begründung bestreitet. Fall 2 Ob 185/12p als Beispiel. Modulkopf und »Nicht modelliert« korrigieren. Für strittige Deckung bei Z 1 mindestens einen Hinweis oder `offen`.

### 2. K2: KGEG `bezug_genau` »genau dann« gilt nicht für Anträge im Übergangsrecht
`KGEG/Hoehe.lean:33` (Befund), `:97` (`gebuehrtIm`), `:104`.

§ 21: „Bringen die im § 1 genannten Personen bis zum 30. Juni 2001 einen Antrag […] ein, ist diese […] frühestens ab Inkrafttreten dieses Bundesgesetzes, zu erbringen.“ § 21a ebenso: Antrag bis 31. 12. 2002, Leistung ab 1. 1. 2002, auch bei Anträgen vor 2002.

Wer im Juni 2001 beantragt hat, bekommt die Leistung ab Jänner 2001. `gebuehrtIm` gibt für Jänner bis Mai 2001 `false`. Der Befund sagt »für jeden Monat … genau dann«. Die Ausnahme steht nur unter »Nicht modelliert«. Zugleich rechnet `monatsbetragCent` ohne Datum: Die Beträge sind die der Fassung BGBl. I Nr. 18/2017.

**Vorschlag:** In Satz und Befund »Antrag nach dem 31. 12. 2002« als Voraussetzung nennen (oder § 21/21a modellieren) und sagen, ab wann die Beträge gelten.

### 3. K2: PolBEG § 2, die offene Reihenfolge ist im Ergebnis fest entschieden
`PolBEG/Anspruch.lean:28` (Lesart), `:171` (`ersatzHundertstel`), `:203` (`keinRest`).

§ 2 Abs 2: „Trifft den Geschädigten an der Entstehung des Schadens ein Verschulden, so hat er diesen verhältnismäßig zu tragen“.

Für 1 000 Euro Schaden, 600 Euro gedeckt und 50 % Anteil nennt der Kopf selbst drei Ergebnisse: 200, 0 oder 400 Euro. `ergebnis` liefert trotzdem `.ersatz` 200 Euro. CONTRIBUTING: »die Lesart eine Eingabe; nie still eine Seite im Code wählen«. Die dritte Lesart entspricht dem versicherungsrechtlichen Quotenvorrecht und ist gar nicht gerechnet.

**Vorschlag:** Lesart als Parameter, oder `offen`, sobald Deckung > 0, Anteil > 0 und die Rechnungen auseinandergehen (dann auch `keinRest` anpassen).

### 4. K3: KGEG, PolBEG, VOEG fehlen in `THEMA_GESETZ`
`site/build.py:309ff`: Nur `WrLBG` ist eingetragen. Die drei Verzeichnisse landen auf der Webseite unter »Weitere«. **Vorschlag:** KGEG → 2, PolBEG → 7 (bei AHG), VOEG → 4 (bei KHVG).

### 5. K3: Keine Gesetzesseiten für alle vier Gesetze
- `site/gesetze/liste.json` fehlen KGEG (20001054), PolBEG (10000978), VOEG (20005369), obwohl die Datei sagt: »jedes Bundesgesetz der Tabellen steht hier«.
- `site/gesetze/land/liste.json` fehlt Wien, 20000276. `test_gesetze.py` meldet »Wien: Wr LBG hat noch keine Seite«.

Die Tests bleiben grün, die Kürzel stünden aber ohne Link in den Sachgebietstabellen. **Vorschlag:** Einträge ergänzen; `gesetze_gliederung.py abholen --gesetz KGEG` (ebenso PolBEG, VOEG), dann `liste-land --land Wien` und `abholen --land Wien --fehlende`. (`AGesVG` fehlt schon auf main und gehört nicht zu diesem PR.)

### 6. K3: `verify/zitate_gate.py` schlägt bei vier neuen Dateien an
`WrLBG/Bestattung.lean:93`, `Obduktion.lean:51`, `Totenbeschau.lean:73`, `Urne.lean:74`: „Leichen- und Bestattungsgesetz“ ist ein Suchwort, steht aber in Normzitat-Anführungszeichen. Meldung: »1 Zitat(e) nicht im RIS-Text (Bestand 0)«. Der PR-Text sagt, `zitate.py --offline` sei ohne Meldung.

**Vorschlag:** ‚Leichen- und Bestattungsgesetz‘.

### 7. K3: Überlebende Mutanten in den drei größten Modulen
236 Mutanten, 216 gültig, 207 getötet, 9 überlebt. Die inhaltlich relevanten:
- `WrLBG/Totenbeschau.lean:260-261`: Kein Satz prüft die Gruppen Betreuung (Z 3) und Beherbergung (Z 4) des § 2 Abs 2; beide Rückgaben lassen sich vertauschen.
- `WrLBG/Bestattung.lean:209`: `5 ≤ wtNr` → `4 ≤ wtNr` überlebt, also prüft nichts, dass ein Fristende am Freitag nicht verschoben wird (§ 19 Abs 6).
- `WrLBG/Bestattung.lean:459`: Enterdigung am Todestag nicht geprüft.
- `WrLBG/Urne.lean:248`: `einMonatVorher` für Februar nicht geprüft.

Die übrigen (Suchschranke 14, `pflichtigeLeiterAllein`, Samstag-Lesart in `magistratMussVeranlassen`) sind unerheblich. **Vorschlag:** vier Beispiele ergänzen.

### 8. K4: Fall »Todesfall in der Mietwohnung«
`Faelle/Bestattung.lean:19-21`: Der Lebensgefährte wird ohne Hinweis nur als Mitbewohner behandelt. Ob er „Familienangehöriger“ (§ 2 Abs 2 Z 1) ist, sagt das Gesetz nicht; § 19 Abs 5 („nahe Angehörige“) regelt etwas anderes. Die Frage »bis wann anzeigen« wird nicht beantwortet, „unverzüglich“ (§ 2 Abs 1) fehlt.

### 9. K4: VwGH-Befund ohne Einschränkung
`WrLBG/Urne.lean:109-110`: »nie bewilligungsfähig (… VwGH Ra 2021/11/0167)« ohne den Zusatz, dass die Entscheidung zur Fassung LGBl. Nr. 50/2018 erging und die Übertragung eine Anwendung ist. Im Rechtsprechungsabschnitt und am Satz steht das richtig.

## Modul × Ergebnis

| Modul | Ergebnis |
|---|---|
| KGEG/Anspruch | in Ordnung |
| KGEG/Hoehe | Befund 2 |
| PolBEG/Anspruch | Befund 3 |
| PolBEG/Verfahren | in Ordnung |
| VOEG/Anspruch | Befund 1 |
| VOEG/Sachschaden | in Ordnung |
| WrLBG/Bestattung | Befunde 6, 7 |
| WrLBG/Obduktion | Befund 6 |
| WrLBG/Totenbeschau | Befunde 6, 7 |
| WrLBG/Urne | Befunde 6, 7, 9 |
| Fragen/Entschaedigungen, Fragen/Bestattung | Antworten nachgerechnet, in Ordnung |
| Faelle/Bestattung | Daten stimmen; Befund 8 |
| site/befunde.md | in Ordnung |
| site/build.py | Befund 4 |

## Antworten zu den Punkten

**2. Übergangsrecht**
- KGEG §§ 21, 21a: genannt, nicht gerechnet, siehe Befund 2. § 23: Die Personenkreiserweiterung durch BGBl. I Nr. 40/2002 gilt seit 1. 1. 2002; für heutige Anträge ohne Wirkung. Die Fragen nennen keine Grenze und brauchen für neue Anträge auch keine.
- VOEG § 19: Unfälle vor dem 1. 7. 2007 (Abs 1, 2) und Abs 6 sind im Kopf unter »Nicht modelliert« genannt, aber nicht gerechnet; die Fragen setzen einen späteren Unfall stillschweigend voraus. Kein eigener Befund. Der Widerspruch in Abs 6 (Z 5 in Z 1 und Z 2 der Aufzählung) besteht im Text tatsächlich.
- PolBEG § 17 Abs 1 (Zwang ab 1. 1. 1989): ausgewiesen; praktisch ohne Bedeutung.
- WrLBG § 40: betrifft Bewilligungen nach dem Gesetz 1970, Leichenkammern und Privatbegräbnisstätten; ausgewiesen.

**3. KGEG:** § 1 je Merkmal stimmt mit dem Text. Staatsbürgerschaft aufrecht (RS0117915) im Feld vermerkt; Deutsches Reich (RS0119500) steht nur im Modulkopf, gehört besser auch in den Docstring von `festgenommenZ2`. § 4-Stufen und Beträge stimmen, beidseitig geprüft. Unter drei Monaten ist `keineLeistung` gerechtfertigt: „sofern“ steht an der einzigen Anspruchsgrundlage.

**4. PolBEG:** §§ 1, 8 Abs 2 und 9 Abs 1 stimmen. Zur Reihenfolge: Beide Rechnungen existieren und geben verschiedene Beträge (`reihenfolge_beispiel`: 200 gegen 0 Euro), siehe Befund 3. OLG Wien 14 R 110/25m am Text geprüft: Zitat wörtlich, Abstellen auf den Schluss der Verhandlung (23. 4. 2025) richtig wiedergegeben. 14 R 47/25x sagt dasselbe. 7 Ob 110/08i (Wortsuche) betrifft § 42 WaffG und entscheidet § 9 nicht.

**5. VOEG:** § 4 Abs 1 Z 1 bis 5, Abs 3 bis 6 und § 7 entsprechen dem Wortlaut, ausgenommen Befund 1. Der Selbstbehalt gilt je Fall wie in Abs 6; Z 1 und Z 5 ohne Abzug ist als Lesart gekennzeichnet. § 7 ist ein eigener Anspruch auf Personenschaden, so modelliert. §§ 5, 6, 8, 8a, 9 sind im Kopf sichtbar (»`nein` heißt nicht, dass es keine Entschädigung gibt«).

**6. WrLBG:** §§ 1, 2, 10, 13, 18, 19, 25, 25a, 27, 28, 30, 36 stimmen mit dem Text. Offene Enden (Samstag, halbes Jahr, drei Tage, zwei Wochen, Monatsfrist, vier Wochen) sind ausgewiesen. § 2 Abs 4: Das Modell lässt Leiter und Familie nebeneinander haften; die näherliegende Lesart »nur der Leiter« wird daneben gerechnet. Kein Befund, aber ein Kandidat für einen Parameter. VwGH: Rechtssatz wörtlich, die ältere Fassung richtig gekennzeichnet. Keine doppelten oder widersprechenden Antworten: `BestattungLaender` nimmt Wien ausdrücklich aus.

**9. Einordnung:** `stand/`, `test_ris.py`, `hash_gate.py`, `test_gesetze.py`, `gesetze_gliederung.py pruefen` (761 Gesetze), `stellen.py --streng` sind grün. Für die Webseite fehlen Befunde 4 und 5.

**10. Ungelesene Rechtssätze:** Ja, einer ändert ein Ergebnis: RS0128776 mit 2 Ob 185/12p (Befund 1), dazu RS0122848 und RS0122849. RS0128775, RS0126190, RS0126188 und RS0080553 ändern nichts. Die sechs KGEG-Rechtssätze ändern nichts; sie bestimmen nur die Eingaben.

**12. Werkzeuge:** `hinweise.py --nur-fehler` und `kernlogik.py` sind grün. `zitate.py --offline` meldet für die neuen Dateien nur Befund 6 (die übrigen Meldungen liegen außerhalb des PR). In den `reviews/`-Dateien des PR stehen keine lokalen Pfade.

## Nicht geprüft
- Gate, Vollbau, `check_sources.sh`, `Axioms.lean`, Snapshots, Webseitenbau samt Link- und Größenprüfung.
- Mutation für KGEG, PolBEG, VOEG, Obduktion.
- Entscheidungstext VwGH Ra 2021/11/0167 (nur die Rechtssätze); Texte zu den KGEG-Rechtssätzen; Gesetzesmaterialien.
- § 902 ABGB, § 33 AVG, EuFrÜb in den Fristlesarten; § 84 StGB; WaffGG, VersVG.
