# Review FSG Paket 7 (§§ 26, 30a, 30b, 41, 41b, 43 FSG; §§ 13a bis 13f FSG-DV)

Zweitleser, nur gelesen. Zweig `fsg-7` gegen Merge-Base mit `main`. Ergebnis: **K1 3, K2 5, K3 5, K4 4.**
So nicht mergen: zuerst die drei K1.

## K1: falsches Rechtsergebnis

### K1-1 Anhänger: ‚Nein, kein Kurs‘ ist eine falsche Entwarnung
`site/befunde.md:482`, `Fragen/Vormerkungen.lean:93`, `FSG/BesondereMassnahmen13a.lean:55` und `:186`.

Norm, § 30b Abs 1 FSG: „Unbeschadet einer etwaigen Entziehung der Lenkberechtigung ist eine besondere Maßnahme gemäß Abs. 3 anzuordnen:“.
Abs 3 Schlussteil: „Die zu absolvierende Maßnahme ist von der Behörde festzusetzen, wobei darauf Bedacht zu nehmen ist, dass die
Maßnahme geeignet ist, im Wesentlichen den Unrechtsgehalt der gesetzten Delikte aufzuarbeiten.“ § 13f Abs 1 Z 3 FSG-DV nennt bei
Z 12 nur „sofern ein Kraftfahrzeug […] gelenkt wurde“.

Richtig ist: Die Verordnung ordnet dem gezogenen Anhänger keine bestimmte Maßnahme zu. Das Gesetz verlangt trotzdem eine, und
§ 30b Abs 3 FSG wirkt wie ein Auffangsatz (etwa Z 4, Ladungssicherung). Ob die Behörde ohne Zuordnung in § 13f anordnen muss, habe
ich nicht entschieden gefunden. ‚Nein, bringt keinen Kurs‘ ist daher nicht gedeckt. Die Frage beginnt mit ‚Offen‘ und sagt, eine
Maßnahme sei ‚vorgesehen‘, nicht aber, dass die Behörde selbst eine festsetzen kann. Sie nennt außerdem nur die Ladung, nicht den
technischen Zustand.

Vorschlag für die Befunde-Seite: „**Offen ist in Österreich, welchen Kurs es für einen Anhänger mit schlecht gesicherter Ladung gibt.**
Das Gesetz verlangt beim zweiten Vormerkdelikt eine besondere Maßnahme. Die Verordnung nennt bei der Ladung aber nur das gelenkte
Kraftfahrzeug.“ Die Frage gleich anpassen. Im Modell als Lesart kennzeichnen: § 13f nennt keine Maßnahme, nach § 30b Abs 3 setzt die
Behörde sie fest; der Zug aus Kraftfahrzeug und Anhänger wird nicht als ‚gelenktes Kraftfahrzeug mit Ladung‘ gezählt.
Bei den Sofortmaßnahmen (Z 5) ist der Satz ‚§ 13f ordnet sie keinem Delikt zu‘ richtig.

### K1-2 Verweigerung nach einer Vortat mit 1,2 Promille: Modell sagt ‚unzulässig‘
`FSG/Entziehungsdauer26.lean:179`. Geprüft wird nur, ob `.abs1` in den Vortaten steht. Mit Vortat `[.abs1a]`, ohne § 7 Abs 3 Z 3 und
mit Nachweis ergibt sich `.unzulaessigNachVwGH`.

Norm, § 26 Abs 2 Z 5: „ein Delikt gemäß § 99 Abs. 1 StVO 1960 innerhalb von fünf Jahren ab der Begehung eines Deliktes gemäß § 99
Abs. 1a StVO 1960 begangen, ist die Lenkberechtigung auf mindestens zehn Monate zu entziehen“.

Die Ausnahme in Ra 2025/11/0140 (Rz 11) ist für den „Sonderfall der Entziehung wegen erstmaliger Begehung einer Übertretung nach
§ 99 Abs. 1 lit. b“ ausgesprochen. ‚Erstmalig‘ steht in Z 1; nach einer Tat nach Abs 1a gilt Z 5 (so für die Verweigerung nach
1,2 Promille auch Ra 2023/11/0148, dort ohne Nachweisfrage). Vorschlag: bei Vortat `.abs1a` `offen`, ob der Nachweis auch dort hilft
(sonst mindestens zehn Monate), mit Grenztest. Die Frage (‚Beim zweiten Mal binnen fünf Jahren hilft der Nachweis nicht‘) danach
nachziehen.

### K1-3 Befunde-Seite zur Verweigerung: klingt wie eine Einladung
`site/befunde.md:483` und `Fragen/FuehrerscheinEntzug.lean:70`.

- ‚wer den Alkotest verweigert und dennoch nüchtern war, kann den Führerschein behalten‘: Nüchtern sein genügt nicht. Es braucht
  einen **positiven Nachweis**; fehlt er, auch ohne Verschulden, wird entzogen (Rz 12).
- **Die Strafe fehlt** in beiden Texten: § 99 Abs 1 lit b StVO, 1.600 bis 5.900 Euro. Sie fällt auch bei nachgewiesener Nüchternheit
  an (Rz 8). Im Fall des VwGH wurde bestraft und entzogen, die Revision zurückgewiesen.
- ‚in Österreich‘ fehlt auf der Befunde-Seite.

Vorschlag: „**Nein, verweigern lohnt sich in Österreich nicht.** Die Strafe beträgt 1.600 bis 5.900 Euro, auch wenn Sie nüchtern waren.
Der Führerschein bleibt nur, wenn es die erste solche Tat ist und Sie die Nüchternheit eindeutig nachweisen. Ohne Nachweis sind es
mindestens sechs Monate.“

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 CORRECTIONS unvollständig, der schwerste Fall fehlt
`CORRECTIONS.md:17`. Das alte Modell (nur das letzte Delikt) gab auch für ein neues Delikt nach **Abs 1** zu wenig
(Mindestdauer in Monaten):

| Früher (älter, dann jünger) | neu | vorher | jetzt |
| --- | --- | --- | --- |
| 1,6, dann 0,8 | 1,6 | 6 | 12 |
| 1,6, dann 1,2 | 1,6 | 10 | 12 |
| 1,2, dann 0,8 | 1,6 | 6 | 10 |
| 1,2, dann 0,8 | 1,2 | 4 | 8 |
| 1,2, dann 0,8 | 0,8 | nicht geregelt | 6 |

Vorschlag: die erste Zeile um ‚1,6 ‰ nach 1,6 ‰ und später 0,8 ‰: sechs statt zwölf Monate‘ ergänzen. Die zweite Zeile (Abs 2a)
stimmt.

### K2-2 ‚Entziehung erst nach Rechtskraft‘ ist falsch
`StVO/Alkohol.lean:60`. § 26 Abs 4: „Eine Entziehung gemäß Abs. 3 darf erst ausgesprochen werden, wenn das Strafverfahren in erster
Instanz durch Strafbescheid abgeschlossen ist.“ Rechtskraft ist nicht verlangt, und die Regel gilt nur für Abs 3 (nicht für Alkohol).
Vorschlag: ‚bei Geschwindigkeit nach § 26 Abs 3 erst nach dem Strafbescheid erster Instanz‘.

### K2-3 § 30a Abs 4 Satz 4: Voraussetzung vergessen
`FSG/Vormerkdelikte30a.lean:233`. Norm: „Wurde die Entziehung der Lenkberechtigung wegen einer der in § 7 Abs. 3 genannten bestimmten
Tatsache ausgesprochen, so sind später eingetragene Vormerkungen […]“. `entzogenAm` ist nur ‚der Tag dieser früheren Entziehung‘,
der Grund wird nicht verlangt. Eine Entziehung aus gesundheitlichen Gründen würde die Vormerkung ausschließen. Vorschlag: Eingabe
‚wegen § 7 Abs 3‘. Außerdem heißt `true` nur ‚durch Satz 3 und 4 nicht ausgeschlossen‘ (Zeitraum ungeprüft); das gehört in Docstring
oder Namen.

### K2-4 Diagrammseite: ein Delikt fehlt, eine Alternative fehlt
`site/fsg-vormerkdelikt-diagramm.md:14` und `:15`.
- ‚Welche Delikte‘ lässt **Z 8 (Pannenstreifen mit mehrspurigem Fahrzeug bei Behinderung)** aus. Beim Schutzweg fehlt ‚mit
  Gefährdung‘.
- ‚Was nicht mehr zählt‘: Satz 3 nennt auch „oder die Entziehungsdauer gemäß § 25 Abs. 3 zweiter Satz verlängert“; Satz 4 (später
  eingetragene Delikte von vor einer Entziehung) fehlt ganz.

### K2-5 Eintragung für Delikte vor dem 1. Juli 2005
`FSG/Vormerkdelikte30a.lean:196`. § 43 Abs 14 Satz 2: Delikte vor dem 1. Juli 2005 „sind im Rahmen des Vormerksystems nicht zu
berücksichtigen“. `eintragung … ⟨2005, 1, 1⟩` gibt `some`, während `Vormerksystem.folge` `.nichtErfasst` sagt. Vorschlag: `erfasst`
mitprüfen.

## K3: fehlende Prüfung

1. `FSG/Pruefung.lean:167`: `@key …/p41b/abs1/satz1` steht an `hemmung41bMoeglich`. Satz 1 (Dokumente gelten bis 31. Mai 2020 weiter)
   rechnet die Funktion nicht, nur Satz 2 (Fristen). Schlüssel entfernen und begründetes `@nicht-modelliert` setzen.
2. `FSG/Vormerksystem.lean:278`: `@key …/p30a/abs3` steht an der Struktur `NeuesDelikt`, nicht an einer Funktion, die ‚zählt als eine
   Vormerkung‘ rechnet. Dass Tateinheit ein Registereintrag ist, bleibt Sache des Aufrufers.
3. Keine Stichtage: `fuenfJahreZurueck` mit `entziehungsdauer`, `entziehungBeiVerweigerung` und `istVormerkdelikt` antworten für jedes
   Datum mit dem Recht von heute (§ 26 Abs 2 hatte früher andere Dauern, vgl. vier Monate in VwGH 2003/11/0142). Mindestens ‚geltende
   Fassung‘ in den Docstring, besser `offen` vor dem Stichtag.
4. `BesondereMassnahmen13a.gruppeHoechstens`: ‚wo die Verordnung eine nennt‘ stimmt nicht. § 13a Abs 3a Schlussteil nennt für die
   Perfektionsfahrt mit dem Motorrad höchstens zwei, wahlweise bis vier; `fsg_gruppengroessen` schreibt `none` fest. Auch ‚Ein Delikt
   ohne Zuordnung bleibt außer Betracht‘ (`massnahmeBeiZwei`) steht in keinem Text und ist als Lesart zu kennzeichnen.
5. `FSG/Uebergang41.lean:109`: dass nach ‚§ 17a Abs. 2‘ befristet wurde, ist weder Eingabe noch ausgewiesene Annahme. Eine aus
   anderem Grund kurz befristete Klasse C bekäme ebenfalls `ja`.

## K4: Text

1. `Fragen/Vormerkungen.lean:62` (Kindersicherung): ‚aus anderen Gründen davon absieht‘ verschweigt, dass es statt des Kurses zur
   **Entziehung** kommt, wenn schon einmal eine Maßnahme angeordnet oder davon abgesehen wurde (§ 7 Abs 3 Z 15).
2. `FSG/Entziehungsdauer26.lean:38`: Ra 2025/11/0140 ist ein Zurückweisungsbeschluss; der Satz zum Nachweis gibt 2003/11/0142 wieder
   und trug die Entscheidung nicht (ein Nachweis lag nicht vor). Als obiter kennzeichnen.
3. `FSG/Entziehungsdauer26.lean:44`: ‚unabhängig von der Verkehrsunzuverlässigkeit‘ steht nicht im Rechtssatz J02 (dort: Ausnahme
   vom Grundsatz der Einheitlichkeit), sondern in Punkt 4.1.2 des Erkenntnisses Ro 2025/11/0004. Fundstelle ändern.
4. Diagrammseite, ‚Nicht befolgt‘: mit ‚Sie‘ anreden (‚… bis Sie sie nachholen‘).

## § 26: alle Kombinationen von Hand (Mindestdauer in Monaten, Kraftfahrzeug)

| Vortat binnen fünf Jahren | neu 1,6 / Verweigerung | neu 1,2 | neu 0,8 |
| --- | --- | --- | --- |
| keine | 6 (Z 1) | 4 (Z 4) | 1 fix (Abs 1) |
| 0,8 | 6 (Z 1) | 4 (Z 4) | in § 26 nichts (mit erstmaliger Z-3-Übertretung 6, Abs 2a) |
| 1,2 | 10 (Z 5) | 8 (Z 6) | 6 (Z 7) |
| 1,6 / Verweigerung | 12 (Z 2) | 8 (Z 3) | 8 (Z 3) |

Das Modell stimmt in allen zwölf Feldern. Mehrere Vortaten: die längste Dauer (naheliegend, jede Ziffer trifft für sich zu).
Klasse C/D und eine frühere Übertretung nach § 7 Abs 3 Z 1/2 sperren nur Abs 1; unter 0,8 Promille gibt es kein Delikt nach § 99
Abs 1 bis 1b (ohne sonstige Beeinträchtigung). Unfall und Z 4 bis 6 wirken nur in Abs 1 (drei Monate), Z 3 dort sechs, über Abs 2a
auch sonst (nur erstmalig). Fünf Jahre ab Begehung: am Jahrestag noch nicht ‚länger als‘, einen Tag später erstmalig. Fahrrad:
§ 26 nichts.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `entziehungsdauer`, `nurAbs2a` | § 26 Abs 1, 2, 2a | stimmt |
| `entziehungsdauerNachStufe` | § 26 Abs 1, 2 | stimmt |
| `fuenfJahreZurueck` | § 26 Abs 5 | stimmt (Stichtag: K3-3) |
| `zaehltVierJahre` | § 26 Abs 2a S 2, Abs 3, § 41 Abs 14 S 2 | stimmt, Übergang offen; `StVO/Geschwindigkeit` nutzt sie nicht |
| `abs3EntziehungErlaubt`, `begleitendeMassnahmeBeiAbs3Erlaubt` | § 26 Abs 4 | stimmt |
| `entziehungBeiVerweigerung` | § 26 Abs 2, Ra 2025/11/0140 | Abweichung K1-2 |
| `Geschwindigkeit.entziehung` (nur Schlüssel neu) | § 26 Abs 2a, 3 | passt; ‚besonders gefährlich‘ und Rennen nur über Schwellen bzw. `entziehungMitWertung` |
| `istVormerkdelikt` | § 30a Abs 2 Z 1, 2, 4 bis 13 (mit 8a) | stimmt, alle Ziffern und Alternativen |
| `eintragung` | § 30a Abs 1 | Abweichung K2-5 |
| `loeschungNoetig` | § 30a Abs 5 | stimmt |
| `zaehltFuerEntziehungsdauer` | § 30a Abs 4 S 3, 4 | Abweichung K2-3 |
| `zuordnung`, `gruppe`, `massnahmeBeiZwei` | § 13f Abs 1, 2 | Zuordnung Zeile für Zeile richtig; Anhänger K1-1; Lesart K3-4 |
| `unterrichtseinheiten` | §§ 13a, 13b, 13e | stimmt |
| `gruppeHoechstens` | §§ 13a, 13b, 13e | Abweichung K3-4 |
| `folge` | § 30b Abs 1, 2 | stimmt |
| `entziehenBisBefolgung` | § 30b Abs 5 | stimmt |
| `verlaengerungWochen` (nur Schlüssel neu) | § 26, Verweise auf § 25 Abs 3 S 2 | stimmt |
| `urspruenglicherUmfangBleibt` | § 41 Abs 14 S 3, 4 | stimmt |
| `befristungEndetWieVorgesehen` | § 41 Abs 16 | K3-5 |
| `hemmung41bMoeglich` (nur Schlüssel neu) | § 41b Abs 1 | K3-1 |

## Weitere Antworten

- **Baum:** Alle Pfade passen zu § 30a Abs 1, § 30b Abs 1 und 2 und § 7 Abs 3 Z 14 und 15. Drittes Delikt und zwei Delikte auf einmal
  sind da. Der Probeführerschein steckt nur in ‚Nachschulung‘. Die Texte sind kurz.
- **Ohne österreichischen Führerschein oder Wohnsitz:** § 30a und § 30b sprechen vom ‚Kraftfahrzeuglenker‘; VwGH 2013/11/0101
  bestätigt die Maßnahme bei Wohnsitz im Ausland.
- **Übersichtsseiten:** ‚Vormerkung zählt zwei (bei einem zweiten Delikt drei) Jahre‘ ist keine Frist zum Handeln, wäre aber
  alltagstauglich; ich würde es als kurze Zeile aufnehmen.
- **@nicht-modelliert:** Die Zeilen zu § 43 sind überwiegend reines In- und Außerkrafttreten. § 43 Abs 11 Satz 2 enthält eine
  Übergangsregel für damals anhängige Verfahren, die die Begründung nicht ganz deckt (ohne heutige Bedeutung, nicht gezählt).
- **stand/:** nur Ergänzungen, nichts verloren; alle NOR-Nummern der neuen Module sind vorhanden.
- **Werkzeuge:** `stellen.py --streng` 0 Fehler; `hinweise.py` 0 Fehler; `zitate.py` (mit Netz) für die neuen Module und
  `StVO/Alkohol` OK; offline zwei nicht gefundene Zitate in `StVO/Geschwindigkeit` auf unveränderten Zeilen; `zitate_gate.py`,
  `check_sources.sh --ohne-tests`, `kernlogik.py`, `doppelte-saetze.py` ohne Fehler.
- **Rechtsprechung:** gelesen Ra 2025/11/0140 (ganz), Ra 2026/01/0044, Ro 2025/11/0004, Ra 2015/11/0069, 2013/11/0101, G4/08
  (Rechtssätze bzw. einschlägige Stellen), dazu 2009/11/0087 X02, Ro 2017/11/0010 J03 und LVwG Kärnten KLVwG-2607/7/2023 (Ladung am
  gelenkten Fahrzeug, zum Anhänger nichts). Sieben eigene Suchen (VwGH, LVwG, VfGH). Zum Anhänger unter § 30b und zu § 41 Abs 14
  ergaben diese Suchen nichts (Stand 28. 12. 2026).

## Nicht geprüft

- Kein Build, keine Mutation, kein Gate. `site/build.py --check-only` lief nicht (Modul `markdown` fehlte); im `build.py`-Diff ist nur
  eine Zeile hinzugekommen.
- `stand --hash-pruefen` lief über den ganzen Bestand nur bis zur Abfragegrenze (100 Abrufe, mehr als beabsichtigt). Ich habe nur das
  Ende der Ausgabe gesehen, dort keine FSG-Meldung.
- VfGH B1744/06 nicht im Volltext nachgelesen (nur Zitatprüfung). OGH und OLG nicht abgefragt. LVwG zu § 30a und § 30b bis auf eine
  Entscheidung ungelesen.
- Materialien zu BGBl. I Nr. 154/2021 und zur FSG-DV-Novelle nicht gelesen.
- `site/dot/fsg-vormerkdelikt.svg` nicht angesehen.
