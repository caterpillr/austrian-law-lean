# Review: StGB §§ 286, 287, Allaussagen (Unterlassung der Verhinderung, Volltrunkenheit), 21. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und den Kernlogik-Regeln aus AGENTS.md Abschnitt 3:

* `AustrianLawLean/StGB/UnterlassungVerhinderungAllaussagen.lean`
* `AustrianLawLean/Fragen/UnterlassungVerhinderungAllaussagen.lean`

Gegen das Ausgangsmodul `AustrianLawLean/StGB/UnterlassungVerhinderung.lean` (Kopf mit den Zitaten von § 286 `NOR12029835` und § 287 `NOR40173728`, Gesetzesnummer `10002296`).

Grenzen der Prüfung: Der Zwischenspeicher `.ris-cache/` enthält weder die Normtexte noch die Rechtssätze zu §§ 286, 287 (Suche nach Normwortlaut und RS-Nummern in diesem und im Hauptklon ohne Treffer). Die Zitate wurden daher nicht neu gegen das RIS geprüft, sondern gegen den Wortlaut im Kopf des Ausgangsmoduls, den das Gate bereits abgleicht. Der Fenster-Gate war tagsüber geschlossen, es gab keine RIS-Abfrage. `lake` wurde nicht aufgerufen: ob die Beweise (vor allem `unterlassen_erfuellt_rahmen` mit dem `split at h <;> first | …`-Block und `indiz_monoton`) bauen, ist hier nicht geprüft.

## Ergebnis in Kürze

Klasse 1 (verdrehte Ungleichung, Rundung): keine. Klasse 2 (sachlicher Widerspruch): keine. Die Grenzen stimmen: Rahmen 24 und 36 Monate (Satz 1 beider Paragraphen), Deckel `min 24 t` und `min 36 t` mit `≤` (die Strafe darf nicht strenger sein: gleich ist zulässig), Schwelle `12 < h`, also 13 ≤ h („ein Jahr übersteigend“; zwölf Monate genügen nicht), Indizstufen `30 ≤ n` und `25 ≤ n < 30` (RS0089898 »von drei Promille oder darüber«, »nur in besonderen Fällen schon ein Blutalkoholwert ab 2,5 Promille«). Das Diebstahl-Beispiel der ersten Frage (bis zu sechs Monate) deckt sich mit dem Kommentar in `AustrianLawLean/StGB/Bausteine.lean`. Die Annahme „Obergrenze als Schwelle“ steht im Kopf des Allaussagen-Moduls und der Fragen-Datei, nicht aber an den Sätzen und Befunden, die sie tragen (Fund 3.2).

Funde: 5 der Klasse 3, 5 der Klasse 4.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 Befund „Schwelle“: „ab dreizehn hängt es nur an den Merkmalen“

`UnterlassungVerhinderungAllaussagen.lean`, Kopf, Befund „Schwelle“ (Zeilen 28 bis 29), verweist dafür auf `unterlassen_ab_dreizehn_muster`. Dieser Satz (Zeile 144) ist zwar für jede Obergrenze `m` bewiesen, aber nur für `musterUnterlassen m` (alle Merkmale bejaht, alle Ausschlussgründe verneint). Der Befund sagt allgemein, ab 13 Monaten hänge das Ergebnis „nur an den Merkmalen“. Bewiesen ist nur: Mit allen Merkmalen auf `ja` und allen Ausschlüssen auf `nein` ist der Ausgang für `m ≥ 13` `tatbestandErfuellt`. Eine Aussage über beliebige Belegungen ab 13 (etwa: für `13 ≤ t` hängt `tatbestand` nur an den fünf Wertungen, `tatbestand` ohne Schwelle gleich `tatbestand`) fehlt. Vorschlag: den Befund auf das Muster einschränken („mit allen Merkmalen bejaht und allen Ausschlüssen verneint ist es ab dreizehn erfüllt“) oder den Allsatz ergänzen: `∀ u, 13 ≤ u.tatHoechststrafeMonate → u.tatbestand = (und (und u.vorsatzVorsatztat u.strafbareHandlung) (und (und u.unterlassen u.physischRealMoeglich) u.zumindestVersucht))` (zusammen mit Neutralität von `ja` für `und`).

### 3.2 Schwelle: die Annahme „Obergrenze“ steht nicht dort, wo der Leser das Ergebnis liest

Ausgangsmodul, Abschnitt „Wortlautfragen ohne eigenen Rechtssatz“: „mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht“ nennt weder Höchst- noch Mindeststrafe; das Modell nimmt die Obergrenze (Annahme). Die neuen Sätze `uebersteigtEinJahr_gdw` und `unterlassen_bis_zwoelf_kein_tatbestand` sowie der Befund „Schwelle“ und die Frage `frage_schwelle_ein_jahr` sagen dagegen unbedingt „bis zu zwölf Monaten Obergrenze ist § 286 für jede Belegung … nicht erfüllt“. „Für jede Belegung aller Merkmale“ gilt, aber nur unter der Lesart „Obergrenze der Tat entscheidet“. Der Kopf des Moduls nennt die Annahme einmal im Vorspann (Zeile 13), das genügt nach der Regel „Offene Lesarten nicht im Code entscheiden“ und „Wer eine Wertung entscheidet, nennt die Annahme dort, wo der Leser das Ergebnis liest“ nicht ganz: Ein Leser des Befunds oder der Antwort sieht sie nicht. Zudem fehlt der Satz, der den Unterschied der Lesarten an einem Beispiel zeigt (etwa eine Tat „sechs Monate bis zwei Jahre“, Obergrenze 24, Untergrenze 6: nach Obergrenzen-Lesart erfüllt, nach Untergrenzen-Lesart nicht). Die Antwort der Frage 1 spricht zudem den Wortlaut als Tatsache aus („Die nicht verhinderte Tat muss mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht sein; bei höchstens zwölf Monaten Obergrenze …“) und setzt die Obergrenze erst im Nebensatz ein. Vorschlag: In den Docstrings der beiden Sätze, im Befund und in der Antwort ausdrücklich „(Annahme des Ausgangsmoduls: Obergrenze des Strafrahmens)“ ergänzen.

### 3.3 „zulässig genau dann“ ist nur die Rahmenprüfung, nicht die Zulässigkeit

`strafeZulaessig_gdw`, `rauschStrafeZulaessig_gdw`, Befund „Strafrahmen mit Deckel“ (Zeile 26 bis 27) und die Antwort der Frage 2 (`frage_mehr_als_zwei_jahre`): „Eine Freiheitsstrafe ist zulässig genau dann, wenn sie die Grenze … und die Obergrenze der nicht verhinderten Tat … nicht überschreitet.“ `strafeZulaessig t m` liest nur Satz 1 und Satz 2 (Rahmen). Es liest weder den Tatbestand noch Abs 2. Eine Strafe von 12 Monaten ist danach „zulässig“, auch wenn der Tatbestand fehlt oder ein Ausschlussgrund vorliegt. Die Regel „‚zulässig‘ nur, wenn alle Voraussetzungen geprüft sind (sonst ‚berechtigt zur …‘ oder eine Wertung)“ verlangt eine andere Bezeichnung. Vorschlag: „liegt im Rahmen des Satzes 1 und im Deckel des Satzes 2“ bzw. „ist, wenn der Tatbestand erfüllt ist, im Rahmen“. Die Antwort der Frage 2 („Nein“ zu „mehr als zwei Jahre“) bleibt richtig, die Begründung „zulässig genau dann“ gehört angepasst.

### 3.4 „nie strenger als die Tat“: nur das Maß der Freiheitsstrafe in Monaten

`strafe_nie_strenger_als_tat`, `rauschstrafe_nie_strenger_als_tat` und der Befund („Daraus folgt: Nie strenger als die Tat“): Satz 2 beider Paragraphen sagt „nach Art und Maß“. Das Modell kennt nur das Maß der Freiheitsstrafe (Ausgangsmodul, „Nicht modelliert: Die Art der Strafe beim Deckel“). Der Satz „nie strenger“ ohne diese Einschränkung sagt mehr, als der Beweis trägt (`m ≤ t` für Monate). Der Allaussagen-Kopf verweist zwar pauschal auf „Nicht modelliert: wie in …“, aber nicht auf diese Stelle. Vorschlag: Docstrings und Befund auf „im Maß der Freiheitsstrafe (die Art ist nicht modelliert)“ ergänzen.

### 3.5 Frage 4: Antwort stärker als der Beweis, Satzname und Antwort

`frage_promille_indiz` (Fragen-Datei, Zeile 37 bis 43): Die Antwort „Nein, nicht allein … erfüllt ist der Tatbestand nur, wenn der Ausschluss der Zurechnungsfähigkeit in der Wertung feststeht“ folgt aus den bewiesenen drei Konjunkten nicht. Bewiesen ist: `indiz 27 = nurInBesonderenFaellen`, `indiz n = indiziert ↔ 30 ≤ n`, und ein `Volltrunkenheit` mit allen Wertungen offen ist `offen`. Die Blutalkoholkonzentration ist kein Eingabefeld von `Volltrunkenheit`, das Modell kann „2,7 Promille reichen nicht“ daher nicht ausdrücken; das dritte Konjunkt zeigt nur die Voreinstellung. Die Aussage „nur wenn … feststeht“ ist als Allsatz leicht zu beweisen (`v.tatbestand = .ja → v.rauschSchliesstZurechnungsfaehigkeitAus = .ja`, aus `und`) und gehört dann in die Frage; sonst steht „im Modell ist die Konzentration kein Eingabefeld“ als Annahme da. Außerdem nennt die Antwort nur ein von vier notwendigen Merkmalen („nur, wenn der Ausschluss … feststeht“); die anderen drei (Versetzen, überwiegende Berauschung, Rauschtat) fehlen, der Leser versteht es als hinreichende Bedingung.

## Klasse 4: Kleinere Unschärfen

### 4.1 Entfaltungssätze nicht als „ausgewiesen“ gekennzeichnet

Nach AGENTS.md müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein und stehen nicht als Schlüsselsatz in Tabelle oder Befund. Gekennzeichnet sind nur die Hilfssätze zu `und`/`oder` und `uebersteigtEinJahr_gdw`. Nicht gekennzeichnet:

* `anzahlVergehen_gdw` (Zeile 286): Entfaltung von `anzahlVergehen taten = min taten 1`; die Frage 3 (`frage_mehrere_taten_im_rausch`) beweist mit `∀ n, anzahlVergehen n ≤ 1` dieselbe Definition, nicht RS0095936. „Höchstens eines“ ist hier Definition, nicht Beweis (die Antwort nennt die RS richtig als Grundlage der Definition, das Wort „im Modell“ steht aber nur im Nachsatz).
* `rausch_nie_nichtZuBestrafen` (Zeile 238): Entfaltung von `auswerten … .nein` in `Volltrunkenheit.beurteile`; der Docstring nennt „Annahme des Moduls“, aber nicht „ausgewiesen“. Der Befund begründet mit „weil § 287 keinen Ausschlussgrund kennt“; das ist der Text von Abs 1 und 2, der Satz beweist aber nur, dass das Modell `.nein` einsetzt (Schweigen des Textes als `nein`; hier durch den vollständig gelesenen Wortlaut gedeckt, aber nicht „bewiesen“).
* `rahmen286Gedeckelt_bis`, `strafeZulaessig_gdw` und `rauschStrafeZulaessig_gdw` sind Entfaltung von `rahmen286Gedeckelt`/`Strafrahmen.zulaessig` (mit `omega`). Der Wert liegt im Allquantor; Kennzeichnung „ausgewiesen“ wäre ehrlich.
* `strafe_nie_strenger_als_tat`, `rauschstrafe_nie_strenger_als_tat`: Folgerungen aus den `_gdw`-Sätzen; zählt nicht als eigener Rechtssatz.

Die Modultabelle nennt `strafeZulaessig_gdw` und `indiz_gdw` als Beispielsätze. Beide sind Entfaltungen; besser wären `unterlassen_bis_zwoelf_kein_tatbestand` und `unterlassen_nein_schlaegt_offen` (die schon in der Tabelle stehen) und `unterlassen_ausschluss_hebt_auf`.

### 4.2 Docstring behauptet Monotonie, die nicht Teil des Satzes ist

`rahmen286Gedeckelt_bis` (Zeile 102 bis 108): „… sie wächst mit `t` (Monotonie) und erreicht 24 genau ab `t = 24`.“ Der Satz hat drei Konjunkte: `bisMonaten = min 24 t`, `≤ 24`, `= 24 ↔ 24 ≤ t`. Die Monotonie steht nicht als Konjunkt; sie folgt aus `min 24 t`, ist aber nicht ausgesprochen. Entweder Docstring kürzen oder ein viertes Konjunkt `∀ t t', t ≤ t' → … ≤ …` ergänzen. Kleine Variante: `erreicht 24 genau ab t = 24` heißt im Satz „ab `24 ≤ t`“ (so ist es bewiesen, Docstring „ab t = 24“ klingt nach einem einzelnen Wert).

### 4.3 Satzname `anzahlVergehen_gdw` und Satzname `strafeZulaessig_gdw`

`anzahlVergehen_gdw` beweist `anzahlVergehen n ≤ 1 ∧ (… = 1 ↔ 1 ≤ n)`: Konjunktion aus einer Schranke und einer Äquivalenz. `_gdw` im Namen ist zulässig nur für eine Äquivalenz (AGENTS.md, „Namen … halten, was bewiesen ist“). Entweder umbenennen (`anzahlVergehen_hoechstens_eins`) oder die Schranke abtrennen. Dasselbe, schwächer, bei `indiz_gdw` (drei Äquivalenzen in einer Konjunktion; hier unproblematisch, jede Seite ist eine Äquivalenz).

### 4.4 Indiz: „volle Berauschung“ im Rechtssatz, „Ausschluss der Zurechnungsfähigkeit“ in der Antwort

RS0089898 (Wortlaut im Ausgangsmodul): »… eine volle Berauschung indizieren«. RS0089826: »Es gibt keinen allgemeinen Erfahrungssatz, daß jeder Mensch bei einer Blutalkoholkonzentration von über drei Promille zurechnungsunfähig ist.« Die Antwort der Frage 4 sagt „Indiz für den Ausschluss der Zurechnungsfähigkeit“ und fasst beide Sätze zusammen. Das ist eine Gleichsetzung von „volle Berauschung“ und „Zurechnungsunfähigkeit“; der Kopf des Ausgangsmoduls tut es auch (Wertung `rauschSchliesstZurechnungsfaehigkeitAus`). Sie sollte als Lesart bzw. „im Modell“ gekennzeichnet werden, da sie den Rechtssätzen so nicht wörtlich zu entnehmen ist. Außerdem: Die Stufen als Allaussage (`indiz_gdw`) ist die Modellierung, kein Rechtssatz; das sagt der Docstring („Modellannahme“), der Befund („die Stufen … monoton und die Grenzen liegen genau bei 25 und 30“) ohne diesen Zusatz.

### 4.5 Hilfssätze mit mehrfach vergebenen Namen

AGENTS.md: „Satznamen sind im ganzen Projekt eindeutig.“ `und_nein_links` steht (in verschiedenen Namensräumen) schon in zehn Modulen, `und_nein_rechts` in 19, `oder_ja_rechts` in 6, `oder_ja_links` in 2, `und_eq_nein` in `ArbVG/BetriebsratsschutzAllaussagen.lean`; das neue Modul fügt fünf weitere Doppel hinzu. Kein Lean-Fehler (eigener Namensraum, kein gemeinsamer Import), aber die Regel ist verletzt und der Bestand wächst. Vorschlag: einmal in `Grundlagen/Wertung.lean` (neben `und_mono`) einführen und dort verwenden, in einer Folgearbeit die alten Kopien ablösen. Alle anderen Namen der neuen Dateien (`strafeZulaessig_gdw`, `rauschStrafeZulaessig_gdw`, `uebersteigtEinJahr_gdw`, `indiz_gdw`, `indiz_monoton`, `anzahlVergehen_gdw`, `rahmen286Gedeckelt_bis`, `unterlassen_*`, `rausch_*`, `frage_*`) kommen im Projekt nur einmal vor (Suche in `AustrianLawLean/`).

## Nicht beanstandet (geprüft)

* Richtung und Grenzen: `strafeZulaessig_gdw`: `m ≤ 24 ∧ m ≤ t` (Rahmen von 0), `rauschStrafeZulaessig_gdw`: `m ≤ 36 ∧ m ≤ t`; `uebersteigtEinJahr_gdw`: `13 ≤ h` (12 genügt nicht); `unterlassen_erfuellt_rahmen`: `13 ≤ t` und `13 ≤ r.bisMonaten ≤ 24` (Zahlenprobe t = 13: 13; t = 60: 24); `indiz_gdw`: 24 kein Indiz, 25 und 29 besondere Fälle, 30 indiziert; `indiz_monoton`: `a ≤ b → rang a ≤ rang b` (höhere Konzentration, nie niedrigere Stufe), wie der Docstring sagt.
* „Feststehend schlägt offen“: `unterlassen_nein_schlaegt_offen` hat als Quantor alle Belegungen der übrigen Felder (Ausschluss und Rest inklusive); die fünf Merkmale entsprechen genau denen in `Unterlassen.tatbestand`; die Schwelle ist als sechstes Merkmal in `unterlassen_bis_zwoelf_kein_tatbestand` getrennt behandelt, der Docstring sagt das. `rausch_nein_schlaegt_offen`: vier Merkmale gleich `Volltrunkenheit.tatbestand`.
* `unterlassen_ausschluss_hebt_auf`: die Nebenbedingung `tatbestand ≠ .nein` ist im Befund genannt („außer ein Tatbestandsmerkmal steht als fehlend fest“) und entspricht der Reihenfolge in `auswerten`. Das Ergebnis `keinTatbestand` bei fehlendem Tatbestand und gleichzeitig bejahtem Ausschluss ist dieselbe Entscheidung wie im Ausgangsmodul (beide Ausgänge sind nicht strafbar).
* Zitatformen: In beiden neuen Dateien steht kein „…“-Wortlaut und keine »…«-Rechtsprechung; ‚…‘ für eigene Wörter wird durchgängig verwendet. Die Behauptungen über RS0095936, RS0089898, RS0089826 stehen im Rahmen des Wortlauts im Ausgangsmodul (Fund 4.4 zur Gleichsetzung).
* Beispiele je Hauptsatz sind vorhanden (`…_beispiel`), beidseitig an der Grenze (12/13, 24/25, 36/37, 24/25/30).
* Fragen (vier Alltagsfragen): Antworten 1 bis 3 stimmen im Modell; Annahmen stehen im Kopf der Fragen-Datei („gelten im Modell“, Schwelle = Obergrenze).

## Vorschlag zur Behebung

1. Fund 3.1: Befund auf das Muster beschränken oder Allsatz ergänzen.
2. Fund 3.2: Annahme „Obergrenze“ in Befund, Docstrings und Antwort der Frage 1 nennen; optional Beispielsatz der zwei Lesarten (offen, ob ein Mindestmaß mitzählt).
3. Funde 3.3, 3.4: „zulässig genau dann“ und „nie strenger“ eingrenzen (Rahmen, Maß in Monaten).
4. Fund 3.5: Frage 4 um den Allsatz (`tatbestand = .ja → …`) oder um „im Modell kein Eingabefeld“ ergänzen.
5. Funde 4.1 bis 4.5: Kennzeichnung „ausgewiesen“, Docstring zu `rahmen286Gedeckelt_bis`, Satzname `anzahlVergehen_gdw`, „volle Berauschung“, Hilfssätze in `Grundlagen`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 Befund „Schwelle“ | Befund auf das Muster (`unterlassen_ab_dreizehn_muster`) eingegrenzt; für andere Belegungen wird nichts behauptet. |
| 3.2 Annahme „Obergrenze“ | Annahme des Ausgangsmoduls bei `uebersteigtEinJahr_gdw`, `unterlassen_bis_zwoelf_kein_tatbestand`, im Befund (Modulkopf und `site/befunde.md`) und in Frage 1 genannt. Ein Beispiel mit zwei Lesarten wurde nicht ergänzt: Die andere Lesart ist im Ausgangsmodul nicht modelliert. |
| 3.3 „zulässig genau dann“ | Umbenannt in „im Rahmen mit Deckel“ mit dem Hinweis, dass nur Rahmen und Deckel geprüft sind; Satznamen unverändert. |
| 3.4 „nie strenger“ | Auf das Maß in Monaten eingegrenzt (Art nicht modelliert). |
| 3.5 Frage 4 | Antwort umgeschrieben: Blutalkoholkonzentration ist kein Eingabefeld, alle vier Merkmale nötig, Gleichsetzung mit Zurechnungsunfähigkeit als Lesart. |
| 4.1 „ausgewiesen“ | In den genannten Sätzen ergänzt. |
| 4.2 Docstring `rahmen286Gedeckelt_bis` | Behauptung der Monotonie gestrichen. |
| 4.3 Name `anzahlVergehen_gdw` | Umbenannt in `anzahlVergehen_hoechstens_eins`. |
| 4.4 „volle Berauschung“ | Als Lesart gekennzeichnet (Frage 4). |
| 4.5 Hilfssätze | Mit dem Präfix `unterlassung_` umbenannt, damit die Namen im Projekt eindeutig sind (die Hilfssätze in `Grundlagen` zu verwenden hätte fremde Module berührt). |
