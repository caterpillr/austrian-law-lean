# Review Thema P: Wahlkarte und Demonstration (Branch `baum-p`)

Stand der Prüfung: 30. 12. 2026. Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut oder geändert.

**Zahl je Klasse: K1 4 · K2 5 · K3 8 · K4 7**

Vor dem PR zu beheben: K1-1 bis K1-4 und K2-1 bis K2-4. K2-5 und die K3 sollten mit.

## K1: falsches Rechtsergebnis

### K1-1 Graz: Die mündliche Frist wird bestritten
`site/wahlkarte-diagramm.md:54`: „In Graz gilt eine eigene Wahlordnung; sie nennt für den Antrag nur die schriftliche Frist.“
§ 34 Abs 1 Grazer Gemeindewahlordnung (LST40035514, Fassung 30. 12. 2026): „Der Antrag kann schriftlich bis spätestens am vierten Tag vor dem Wahltag gestellt werden. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12:00 Uhr, gestellt werden. Ebenfalls bis zum letztgenannten Zeitpunkt kann ein Antrag schriftlich gestellt werden, wenn eine persönliche Übergabe …“
Wer das liest, gibt nach dem vierten Tag auf. Der Satz widerspricht auch `site/wahlen-land-gemeinde.md` (Graz: 4. Tag / 2. Tag, 12 Uhr). Ursache: `AustrianLawLean/Wahlen/Wahlkarte.lean:21` zitiert nur Satz 1.
Vorschlag: Satz streichen; „Graz hat eine eigene Wahlordnung mit denselben Fristen wie das übrige Land (4. Tag, 2. Tag 12 Uhr).“ Zitat im Modul um den Folgesatz ergänzen.

### K1-2 Bild 1: „Keine Wahlkarte“, bevor das Verzeichnis überhaupt aufliegt
`wahlkarte-anspruch`, Frage „berichtigen“ und Kasten `a-nicht` (`NRWO/DiagrammWahlkarte.lean:121, 157`): „Liegt das Verzeichnis noch zur Einsicht auf?“ nein → „Keine Wahlkarte. Nur wenn schon ein Antrag … läuft“.
§ 39 Abs 1: Antrag „beginnend mit dem Tag der Wahlausschreibung“. § 25 Abs 1: Auflage erst „am einundzwanzigsten Tag nach dem Stichtag“. Dazwischen liegt das Verzeichnis **noch nicht** auf; die wahre Antwort „nein“ führt zur Verneinung, obwohl eine Eintragung noch möglich ist (§ 28, § 31 Abs 2). Die Pflichttabelle des Autors („nur, wenn die Einsicht vorbei ist“) stimmt nicht.
Vorschlag: „Ist die Einsicht in das Verzeichnis schon vorbei?“ ja → `a-nicht`; nein und unklar → Berichtigungs-Kasten mit „spätestens während der Einsichtszeit“. In `a-nicht` auch Schreib- und EDV-Fehler nennen (§ 25 Abs 4).

### K1-3 Bild 3: Im Anstaltssprengel „Dort wählen“, Karte nur bei anderer Gemeinde
`wahlkarte-ort`, `o-anstalt` (`:167`): „Dort wählen. Wer mobil ist, muss dorthin. … In anderer Gemeinde eingetragen: Wahlkarte (Bild 2).“
§ 37 Abs 1: Wahlrecht „an dem Ort (Gemeinde, **Wahlsprengel**) …, in dessen Wählerverzeichnis er eingetragen ist“; Abs 2: außerhalb nur mit Wahlkarte; § 72 Abs 4 verweist ausdrücklich auf §§ 39, 40, 68, 70. Wer in **derselben** Gemeinde in einem anderen Sprengel steht (Regelfall im Spital einer Stadt), braucht ebenfalls eine Wahlkarte. Nach dem Kasten versäumt die Person Freitag 12 Uhr.
Vorschlag: „Nicht in diesem Anstaltssprengel eingetragen (auch bei gleicher Gemeinde): Wahlkarte (Bild 2).“

### K1-4 Bild 5: Aus dem Ausland ohne Botschaft fehlt die Post
`wahlkarte-rueck`: „botschaft“ nein → „Bis Samstag, 9 Uhr, **in Österreich** zur Post?“ nein → `r-abgeben`: „Am Wahltag selbst oder durch jemanden abgeben …“.
§ 60 Abs 2: „entweder so rechtzeitig an die zuständige Bezirkswahlbehörde **zu übermitteln**, dass die Wahlkarte dort spätestens am Wahltag, 17.00 Uhr, einlangt, oder am Wahltag … abzugeben.“ Wer im Ausland ist, kann den Rat nicht befolgen; der gewöhnliche Weg (Post aus dem Ausland) wird nicht genannt, obwohl `o-ausland` auf Bild 5 verweist.
Vorschlag: eigener Ast „im Ausland, ohne Botschaft“: „Sofort per Post schicken; sie muss am Wahltag bis 17 Uhr einlangen.“

## K2: unehrliche Aussage, Verneinung ohne Deckung

### K2-1 Bild 4: aus „weiß nicht“ wird „kein Duplikat vorgesehen“
`karteBaum`: „kaputt“ unklar und „verschlossen“ unklar → `k-keinduplikat` („Für diese Karte ist kein Duplikat vorgesehen. Karte behalten“).
§ 39 Abs 7: unbrauchbar, noch nicht zugeklebt **und** nicht unterschrieben → „kann … ein Duplikat ausstellen“. Vorschlag: bei unklar „Sofort mit der Karte zur Gemeinde; ob es eine neue gibt, hängt davon ab, ob sie zugeklebt oder unterschrieben ist.“

### K2-2 Bild 5: Abgabe „am Wahltag selbst“, enger als das Gesetz
`r-abgeben`. Die Übermittlung an die Bezirkswahlbehörde ist auch **vor** dem Wahltag zulässig, persönlich oder durch Überbringer (§ 60 Abs 2 Satz 4 und 5; Abs 4 „eingelangte oder entgegengenommene“); Post nach Samstag 9 Uhr ist nicht verboten, nur nicht zugesagt. Vorschlag: „Jetzt oder später selbst oder durch jemanden zur Bezirkswahlbehörde bringen (spätestens Wahltag 17 Uhr) oder am Wahltag in einem Wahllokal abgeben.“

### K2-3 Bild 1: geschlossene Liste der Hinderungsgründe
„Können Sie am Wahltag nicht in Ihr Wahllokal (verreist, Ausland, krank, alt, Haft)?“ nein → „Kein Anspruch“. § 38 Abs 1: „**voraussichtlich** … verhindert, **etwa** wegen …“. Arbeit, Pflege u. a. fehlen; „etwa“ fehlt. Außerdem ist die Ja/Nein-Antwort auf „Können Sie nicht …?“ doppeldeutig.
Vorschlag: „Werden Sie am Wahltag voraussichtlich verhindert sein (z. B. verreist, Arbeit, krank, Haft)?“

### K2-4 Bild 3: „sonstige Gründe“ fehlen
„Können Sie wegen Krankheit, Alter oder Behinderung nicht ins Wahllokal?“ nein → „Wahlkarte wie üblich“. § 38 Abs 2: „sei es aus Krankheits-, Alters- **oder sonstigen** Gründen“. Wer etwa abgesondert ist, erfährt nichts vom Besuch. Vorschlag: „… oder aus einem anderen Grund“.

### K2-5 Satznamen „…_wie_modell“ ohne Baum oder nur als Beispiele
`rueckweg_wie_modell` (`:348`) enthält gar keinen Baum, nur Werte des Modells. `duplikat_wie_modell`, `anspruch_wie_modell`, `ort_wie_modell`, `waehrend_wie_modell` sind Einzelbeispiele. Vorschlag: umbenennen (`…_beispiele`) oder allgemein beweisen. Die Sätze auf den Seiten („rechnen die Termine“, „Anzeigepflicht und Fristen wie die Modelle“) sind gedeckt.

## K3: fehlende Prüfung oder fehlender Hinweis

1. `k-nicht` (Karte nie angekommen): Es fehlt der Hinweis aus `k-verloren`, dass man ohne die ausgestellte Karte vermutlich nicht wählen kann (§ 34 Abs 2, § 70 Abs 2 „nachdem er die Wahlkarte … übergeben hat“).
2. `o-besuch`, `o-fragen`: kein Verweis auf Bild 2 (der **Antrag** hat eigene Fristen; „bis Freitag“ gilt nur für das nachträgliche Ersuchen); in Haft fehlt die „behördliche Bestätigung über die Unterbringung“ (§ 39 Abs 1); § 38 Abs 3 (Verzicht melden) fehlt.
3. `r-unfertig` ist eine Sackgasse: Nach dem Zukleben muss man wissen, dass und bis wann die Karte zurück muss.
4. `v-prueft`: nennt nur § 6 Abs 1. § 13 Abs 1: Eine gegen das Gesetz veranstaltete Versammlung (keine oder späte Anzeige, § 8) „ist sie … zu untersagen“.
5. `v-eu`: „Österreicher als Leiter“ genügt nicht, wenn die Person Veranstalter oder Ordner ist (§ 8 nennt alle drei).
6. Bild 5 Demonstration: „(oder haben Sie Sachen dafür)“ ist weiter als § 9 Abs 1 Z 2 („ihrem Wesen nach dazu bestimmt“). Ein Schal führt zu „Verboten“, mit Waffe zu „Gericht“.
7. `w-vermummt` nennt keine Strafe (§ 19: bis 720 Euro oder 6 Wochen); `w-gericht` verschweigt „im Wiederholungsfall … bis zu einem Jahr“ (§ 19a). Kasten verweist auf § 9 statt § 19a.
8. „in der Wahlzeit“ (Frage und `a-wahl`): § 4 sagt „zur Zeit der ausgeschriebenen Wahlen“. „Wahlzeit“ sind in der NRWO die Abstimmungsstunden. Vorschlag: „während eine Wahl ausgeschrieben ist“.

## K4: Text

1. `a-teilnehmer`: Satz unvollständig („Bloß teilnehmen an einer nicht angezeigten ist dafür nicht strafbar“). Vorschlag: „Wer nur an einer nicht angezeigten Versammlung teilnimmt, wird dafür nicht bestraft.“
2. „Abholen: Wer schriftlich beantragt hat, holt die Karte …“: Sie kann auch per Post oder Boten kommen (§ 39 Abs 5 Z 4 und 5). In `a-beide` liest sich „die Karte holt die bevollmächtigte Person“ auch für den persönlichen Antrag.
3. „Europawahl … gleich geregelt“: § 46 Abs 2 EuWO verlangt vor dem Wahltag die Übermittlung „im Postweg“; § 27 Abs 1 Satz 8 kennt beim mündlichen Antrag keine Ausnahme für Amtsbekannte.
4. `r-botschaft`: Die 9 Tage gelten nur für Vertretungsbehörden, nicht für die Truppe; spätere Weiterleitung durch die Behörde bleibt zulässig (§ 60 Abs 2 Satz 7).
5. Ländertabelle, Spalte „schriftlich“: In den meisten Ländern geht der schriftliche Antrag bei persönlicher Übergabe an Bevollmächtigte bis zum mündlichen Termin; das fehlt (nach Textsuche nicht in Salzburg und Oberösterreich).
6. Demonstration, kleinere Punkte: `f-spontan` „Die Versammlung ist geschützt“ ohne „kann nach Art 11 Abs 2 EMRK aufgelöst werden“; „Sofort der Behörde melden“ steht weder im VersG noch in B2229/94. „Bei EU-Bürgern ungeklärt“: Das Modul sagt „nicht untersucht“. „Gebühr fällt keine an“: § 2 Abs 2 nennt nur die Stempelgebühr. Frage „fremde“ ohne „andere Völkerrechtssubjekte“. Einleitung ohne die Ausnahmen der §§ 4 und 5. `w-verlassen`: Beginn der 6 Wochen und Gericht fehlen.
7. Modul: Die Docstrings `DiagrammWahlkarte.lean:124, 133` zählen falsch („Bild 2“, „Bild 3“ statt 3, 4). `postZusage` hat keinen Eingang „Inland“, obwohl der Docstring ihn voraussetzt.

## Wortvergleich (Funktion / Frage gegen Norm)

| Stelle | Norm | Ergebnis |
|---|---|---|
| `postZusage` | § 60 Abs 4 Satz 5 | Tag vor dem Wahltag, 9.00, stimmt; Minute 9:00 offen; „im Inland“ nicht geprüft (K4-7) |
| `@nicht-modelliert` p60/abs4 satz1-4, satz6 | § 60 Abs 4 | Aufteilung stimmt (6 Sätze) |
| Antragstermine Bild 2 | § 39 Abs 1 | 4. Tag Einlangen, 2. Tag 12 Uhr, Übergabe an Bevollmächtigte: stimmt |
| Duplikat | § 39 Abs 7 | „und“ richtig umgesetzt; unklar: K2-1 |
| Spital, Haft | §§ 72 bis 74 | K1-3, K2-4, K3-2 |
| Rückweg | § 60 Abs 2, 3, 6; § 70 | 17 Uhr, Überbringer, 6./9. Tag stimmen; K1-4, K2-2 |
| 48 Stunden / Woche, Einlangen | § 2 Abs 1, 1a VersG | stimmt |
| Geladene Gäste | § 2 Abs 1; VfGH B46/75 (laut Modul) | stimmt |
| §§ 4, 5 Ausnahmen | §§ 4, 5 | § 5 stimmt; § 4 „Wahlzeit“ (K3-8) |
| Bannmeile, Schutzbereich | §§ 7, 7a | 300 m, 50 m, 150 m stimmen |
| § 8 | § 8 | stimmt; EU-Bürger offen |
| Waffe, Vermummung, Strafen | §§ 9, 9a, 14, 19, 19a | Zahlen stimmen; K3-6, K3-7 |
| Straße | § 86 StVO | 3 Tage, Leichenbestattung 24 Stunden, „Benützung der Straße“: stimmt |
| Beschwerde | §§ 7, 13 VwGVG, § 18 VersG | 4 und 6 Wochen stimmen |

## Pflichttabelle (eigene)

| Blatt | Merkmale vor Entwarnung, Verneinung, Erlaubnis | Ergebnis |
|---|---|---|
| `a-kein` | Verzeichnis, Verhinderung | K2-3 |
| `a-nicht` | Verzeichnis, Einsicht vorbei | K1-2 |
| `a-spaet` | beide Termine verneint, unklar nie | in Ordnung |
| `a-frueh`, `a-persoenlich` | Termine | in Ordnung |
| `a-beide` | Bevollmächtigte | Wortlaut K4-2 |
| `o-anstalt` | eigener Sprengel | K1-3 |
| `o-gewoehnlich` | Mobilität | K2-4 |
| `k-duplikat` | unbrauchbar, nicht zugeklebt, nicht unterschrieben | in Ordnung |
| `k-keinduplikat` | dieselben | K2-1 |
| `k-verloren` | Abhandenkommen | in Ordnung („vermutlich“ ist richtig: nicht ausdrücklich geregelt) |
| `k-nicht` | Ausgabe am Wahltag | K3-1 |
| `r-lokal` | unbenützt, Ausweis | in Ordnung (jedes Wahllokal ist nach § 56 grundsätzlich Kartenwahllokal; das eigene ginge nach § 70 Abs 2 immer) |
| `r-post` | ausgefüllt, Inland, Samstag 9 Uhr | in Ordnung |
| `a-gaeste`, `a-wahl`, `a-brauch`, `a-keine`, `a-teilnehmer` | jeweils ausdrückliche Antwort | in Ordnung bis auf K3-8, K4-1 |
| „Nur Flugblätter oder Infostand: nein“ | „nur“ | durch Rechtsprechung gedeckt (VwGH 88/02/0034, VfGH B970/87, im Modul `VersG.Begriff`) |
| `f-zuwoche`, `f-zuspaet` | fremde Vertreter, 48 Stunden, Spontanität | in Ordnung (§ 19 bis 720 Euro oder 6 Wochen stimmt) |
| `v-auslaender`, `v-bann`, `v-schutz` | § 8, § 7, § 7a | in Ordnung |
| `w-teilnehmen` | aufgelöst, Waffe, Vermummung je „nein“ | in Ordnung |

## Fünf Punkte je Bild

| Bild | (1) Merkmal gefragt | (2) Bezugsgröße | (3) Messgröße | (4) „weiß nicht“ | (5) Verweise |
|---|---|---|---|---|---|
| Anspruch | K1-2 | „Sie“ passt | entfällt | ohne Entwarnung | ok |
| Termine | ja | ok | Einlangen: „muss dort sein“, ok | ok | ok |
| Ort | K1-3 | ok | ok | ok | K3-2 |
| Karte | ja | ok | ok | K2-1 | ok |
| Rückweg | K1-4 | ok | Einlangen, Uhrzeit ok | führt zu `r-abgeben` (K2-2) | K3-3 |
| Anmelden | ja | Veranstalter gut umschrieben (VwGH Ro 2024/01/0001) | entfällt | ok | ok |
| Frist | ja | ok | Einlangen ok | `f-zuwoche` behauptet bei „unklar“ „zu kurz“ (nur strenger) | ok |
| Verbot | ja | K3-5 | Zustellung ok | ok | ok |
| Ort und Zeit | ja | ok | ok | ok | ok |
| Dabei sein | ja | ok | ok | ok | ok |

## In Ordnung bestätigt

* Ländertabelle: alle neun Zeilen (Tage, Uhrzeiten) stimmen mit den Landtags- und Gemeindewahlordnungen; alle Dokumente gelten laut RIS-Liste auch am 1. 1. 2027. „Früher wählen“ 9. Tag nur Burgenland und Kärnten: bestätigt (Textsuche in den Gesamtfassungen; in Graz steht nur ein Rest „vorgezogene Stimmabgabe“ in einer Rechtsschutzbestimmung, keine Regel dazu gefunden).
* Bundespräsident: Antrag, 17 Uhr, Botschaft, zweiter Wahlgang (mehr als zwei Wahlwerber; Auslandswohnsitz oder Begehren; frühestens 9. Tag) stimmen.
* Jahreswechsel: NRWO §§ 25, 28, 38 bis 40, 56, 60, 70, 72 bis 74 gleich; VersG, BPräsWG, StVO § 86, VwGVG §§ 7, 13 ohne tragende Änderung zum 1. 1. 2027.
* VfGH E3224/2018 (Beschwerde nach dem Termin), B2229/94 (Spontanversammlung, Einzelfall), VwGH Ro 2024/01/0001 (Veranstalter; bloße Teilnahme straflos) sagen, was Seite und Kästen daraus machen.

## Nicht geprüft

* Kein Bau, keine Mutation, die 69 Prüfungen nicht wiederholt; Bilder nur als Text, nicht als PNG.
* VfGH B877/10; die Rechtssätze zu § 5 und § 7 VersG; Art 16 EMRK und Art 18 AEUV zu § 8 nicht vertieft (eigene Suche ohne Treffer zu Unionsbürgern).
* `wahl-diagramme.md`, `diagramme.md` nur auf Titel und Links; `nationalratswahl`-Bilder nicht (unverändert).
* Rückgabe der Karten in den Ländern (die Seite sagt selbst, dass sie nicht verglichen wurde).
* EuWO und BPräsWG nur bei Antrag und Rückgabe.
