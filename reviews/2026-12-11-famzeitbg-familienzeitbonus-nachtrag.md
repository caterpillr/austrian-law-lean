# Review: FamZeitbG, Familienzeitbonus, Nachtrag „Entscheidungstexte eingearbeitet“

Keine Rechtsauskunft.

Gegenstand: die Änderungen des Commits „FamZeitbG: Entscheidungstexte eingearbeitet (anteiliger Bonus,
Fristzählung, Beträge)“ in `AustrianLawLean/FamZeitbG/Anspruch.lean`, `AustrianLawLean/FamZeitbG/Hoehe.lean`,
`AustrianLawLean/Fragen/Familienzeitbonus.lean`, `AustrianLawLean/Faelle/Papamonat.lean`, gelesen im Zusammenhang der
ganzen Dateien. Dazu, auf Wunsch des Auftraggebers, der Eintrag zum Familienzeitbonus in `site/befunde.md` (Zeile 19).
Methode: `.agents/skills/semantische-pruefung/SKILL.md`, beide Achsen.

Quellen: die gespeicherten RIS-Texte (Normtexte, Entscheidungstexte 10 ObS 161/21f, 60/25h, 118/25p, 44/26g, 130/24a,
125/19h, 65/25v, 51/26m, 68/26m, 88/26b, 107/24v, Rechtssätze RS0133955, RS0133088, RS0132377, BGBl. II 413/2022,
328/2023, 314/2024, ABGB § 902, die Ausgabe von `ris.py judikatur` zu FamZeitbG § 2 und § 3). Das RIS wurde nicht abgefragt. Nicht gespeichert und deshalb nicht
geprüft: die Rechtssatztexte RS0132835, RS0133896, RS0133015, RS0132533 als eigene Dokumente (soweit sie in
der Ausgabe von `ris.py judikatur` stehen, wurden sie dort gelesen), 10 ObS 82/23s und 10 ObS 13/24w, die Materialien ErläutRV 1110 BlgNR
25. GP im Original (nur wie in 10 ObS 125/19h wiedergegeben).

Bau: `lake build AustrianLawLean.Faelle.Papamonat AustrianLawLean.Fragen.Familienzeitbonus --wfail` läuft ohne Fehler und
Warnungen durch.

## Zitate und Fundstellen (Prüfpunkt 1)

Wörtlich im Quelltext und richtig zugeschrieben (Gericht, Zahl, Datum, ECLI, Rz):

* RS0133955 samt Beisatz T3 (10 ObS 118/25p, „wie T3“ 10 ObS 44/26g); 10 ObS 60/25h Rz 13 („nach mittlerweile
  gefestigter Rechtsprechung“), Rz 15 („Wesentlich ist jedoch …“), Rz 17 (27 von 28 Tagen).
* 10 ObS 118/25p Rz 1, 3, 11, 12 (mit Auslassung „wählte“ als […] gekennzeichnet), 13; Geburt 2. 4. 2024, begehrt bis
  1. 7. 2024 = Tag 90 (nachgerechnet).
* 10 ObS 44/26g Rz 8 („Richtig ist, dass …; anders noch RS0133088, RS0132377“), Sonderurlaub vor der Geburt beantragt
  (Rz 1, 8).
* RS0133088 samt „Gegenteilig“ bei 10 ObS 161/21f (T4); RS0132377 Wortlaut.
* § 902 Abs 1 ABGB (`NOR12018626`); 10 ObS 125/19h: „am 91. Tag nach der Geburt beim Krankenversicherungsträger
  einlangen“ (ErläutRV 1110 BlgNR 25. GP 3), 13. 9. 2019, ECLI stimmt.
* BGBl. II Nr. 413/2022, 328/2023, 314/2024: alle drei „statt … mit …“-Sätze wörtlich richtig (23,91 / 52,46 / 54,87).
* 10 ObS 60/25h Rz 7: „die Leistungshöhe mit 52,46 EUR täglich“ (Ausschnitt aus „… festzusetzen sei“).

Keine falsch zitierte Stelle gefunden.

## Klasse 1: Verdrehte Ungleichungen und falsche Rundungsrichtung

Keine Funde. Geprüft mit Zahlen in beide Richtungen: `antragRechtzeitig` (`≤ 121`), `antragRechtzeitigMitGeburtstag`
(`≤ 120`), `aenderungRechtzeitig` (`≤ 182`), `imRahmen` (`beginn + dauer ≤ 91`), `imRahmenOhneGeburtstag` (`≤ 92`), die
beiden Vergleichssätze (`antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121`,
`rahmen_lesarten_unterscheiden_sich_nur_an_einem_tag`), `tagesbetrag` (alle Zweige), die Fallrechnungen (31 mal 5487 =
170 097; 27 mal 5487 = 148 149; 31 mal 5246 = 162 626; 22 + 9 Tage; Tag 40 = 19. 1. 2027; 1. 3. 2027 plus 121 Tage =
30. 6. 2027). Alle richtig.

## Klasse 2: Direkte sachliche Widersprüche

Keine Funde. Betragszweige in `tagesbetrag` stimmen mit den Verordnungen und § 3 Abs 1, § 12 Abs 8 und 9 überein;
2023 (Geburt nach dem 31. 7. 2023: 47,82; sonst 23,91) und 2024 (nur Geburt nach dem 31. 7. 2023, 52,46) sind im
Dateikopf als **Lesart** gekennzeichnet; dass die Verordnung für 2024 von 47,82 Euro („statt 47,82 €“) ausgeht, stützt
die Lesart und steht richtig im Kopf. Der Ausschluss „Geburt vor dem 1. 8. 2023, Bezugstage 2024“ folgt aus dem
Rahmen (spätestens Tag 90 nach dem 31. 7. 2023).

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

**3.1 `anteilig_nur_bei_ungeplantem_ereignis` (Anspruch.lean, Satz und Befund im Kopf) beweist nur Beispiele, der Name
und der Befund sagen „nur“.**
Der Satz enthält vier `decide`-Fälle (ein Tag am Anfang, eine Lücke in der Mitte, `ja`/`nein`, voller Anspruch). Name,
Docstring („gebühren … wenn …, und gar nichts, wenn …“) und Befund im Kopf („hängt alles daran“) lesen sich wie eine
Allaussage („anteilig nur, wenn `ungeplant = .ja`“). Ein solcher Satz ist beweisbar: für jeden `f` und `n` folgt aus
`pruefen f = .anteilig n` schon `f.ungeplant = .ja` (und `anteiligOderKeiner` nur bei `.offen`, `haushaltGeplantLueckenhaft`
nur bei `.nein`). Vorschlag: die Allaussage beweisen und die Beispiele als Nicht-Leerheit behalten; sonst den Namen
auf `…_beispiele` ändern und im Befund „an den Beispielen“ sagen. Dasselbe gilt für `site/befunde.md` Zeile 19
(„anteilig nur nach einem ungeplanten Ereignis“, mit Verweis auf diesen Satz).

**3.2 `Familienzeit.pruefen` liefert für eine zu kurze Unterbrechung ein festes „nein“ (`keinAnspruch .keineFamilienzeit`),
obwohl die Rechtsprechung für die Familienzeit selbst einen anteiligen Anspruch kennt.**
`FamZeitbG/Anspruch.lean`, `Familienzeit.pruefen`, `familienzeit_kuerzer_als_dauer` („Endet die Unterbrechung vor dem
Ende des gewählten Bezugs, liegt keine Familienzeit vor“), Grund `keineFamilienzeit` in `hindernis`.
Evidenz: 10 ObS 130/24a Rz 6: Z 3 und Z 4 „nur für einen Teil des beantragten Zeitraums“, „Dies hindert aber … die
(anteilige) Bejahung eines Anspruchs … im übrigen Antragszeitraum“ (Krankenhausaufenthalt des Vaters, 25 Tage gebührten
trotz weniger als 28); 10 ObS 44/26g Rz 8: die Aliquotierung für Tage ohne Familienzeit scheiterte nur daran, dass die
Verkürzung nicht ungeplant war. Der Kopf („Nicht modelliert“) nennt 130/24a, das Ergebnis bleibt aber ein festes
„kein Anspruch“. Nach AGENTS.md soll „nicht modelliert“ nicht als „nein“ erscheinen. Vorschlag: bei kürzerer
Unterbrechung `offen` (oder ein eigener Ausgang „anteilig möglich, nicht modelliert“) und den Docstring des Satzes
einschränken („ausgewiesen“ ist er, die Aussage „liegt keine Familienzeit vor“ ist aber als Rechtsfolge zu stark).

**3.3 Die Begründung, warum der Rahmen von 91 Tagen anders zählt als die Antragsfrist, stützt sich auf eine Einordnung
(„keine Frist“), die der OGH in der angeführten Entscheidung nicht verwendet; die Richtung der beiden Lesarten ist
gegenläufig.**
Kopf `## Zählung der Tage`: „ist keine Frist für eine Handlung, sondern der Zeitraum, in dem der Bonus gebührt“.
In 10 ObS 118/25p nennt der OGH denselben Zeitraum „91-Tage-Frist“ (Rz 1), „Frist von 91 Tagen“ (Rz 8) und „Kenntnis
der 91-Tage-Frist … innerhalb dieser Frist“ (Rz 14). Nach § 902 Abs 1 ABGB wäre dann der letzte Tag Tag 91
(`imRahmenOhneGeburtstag`). Der Kopf nennt diese Zählung und sagt, der OGH habe sie nicht geprüft, erwähnt aber den
Sprachgebrauch nicht, der gegen die Begründung spricht. Außerdem wählt das Modell beim Rahmen die strengere Zählung
(Tage 0 bis 90), bei der Antragsfrist die für den Antragsteller günstigere (Tag 121). Vorschlag: den Wortgebrauch von
Rz 1, 8, 14 im Kopf nennen, die Unsicherheit beim Rahmen gleich deutlich machen wie bei der Antragsfrist und die
gegenläufige Richtung der beiden Standardlesarten sagen; die Fragen (`frage_drei_monate_spaeter` ist von der Zählung
unabhängig) bleiben richtig.

**3.4 Der letzte Tag der Antragsfrist wird im Befund und in `site/befunde.md` als Tatsache dargestellt, im Kopf aber als
nicht entschieden bezeichnet.**
`Anspruch.lean`, Befund „Die Post zählt nicht“: „Letzter Tag ist Tag 121 nach der Geburt (§ 902 Abs 1 ABGB,
`antragsfrist_grenze`)“; `site/befunde.md` Zeile 19: „Der Antrag muss spätestens am 121. Tag nach der Geburt einlangen
(§ 902 Abs 1 ABGB)“. Der Kopf sagt: „Eine Entscheidung, die über den letzten Tag entscheidet, ist nicht bekannt“;
die Materialien betreffen die frühere Frist von 91 Tagen. `antragsfrist_grenze` beweist nur die Definition
(`≤ 121`). Der Satz auf der Webseite geht damit über das hinaus, was ein Satz beweist oder eine Entscheidung trägt;
„Anwendung“ oder „Lesart“ fehlt dort. Auch `frage_antrag_am_tag_121` antwortet „Ja, im Modell“ für genau den Tag, den
der Kopf offen nennt (die Frage sagt es, immerhin, im Text). Vorschlag: im Befund und auf der Webseite „nach § 902
Abs 1 ABGB und den Materialien zur alten Frist (Lesart; keine Entscheidung zum letzten Tag)“; für den Tag 121 erwägen,
die Antwort „Offen“ zu nennen (beide Zählungen, die Standardlesart im Modell). Für `aenderungRechtzeitig` (Tag 182)
ist die Kennzeichnung „Anwendung, keine Entscheidung dazu gelesen“ im Kopf und im Docstring richtig; in
`aenderung_grenzen` fehlt sie.

**3.5 Der Fall `Faelle/Papamonat.lean` nennt 10 ObS 60/25h „ähnlich“, der Sachverhalt unterscheidet sich im
entscheidenden Punkt, und eine einzelne Wertung `ungeplant` deckt alle fehlenden Tage.**
In 10 ObS 60/25h (Rz 2, 4, 17) lag der Beginn der Familienzeit am geplanten Entlassungstag (23. 4.); die Entlassung
verzögerte sich um einen Tag; gefordert wurden die 27 Tage ab 24. 4. Bei Lukas beginnt der Bezug am Tag der Geburt und
der Krankenhausaufenthalt von vier Tagen ist im Voraus bekannt (er stellt den Antrag erst nach dem Aufenthalt, Tag 40).
Ob das ungeplant ist, lässt der Fall zwar offen (`.ja`, `.nein`, `.offen` gerechnet), aber der Verweis „ähnlich OGH
10 ObS 60/25h, Kaiserschnitt, Entlassung einen Tag später als geplant, 27 von 28 Tagen“ legt Lukas’ 27 Tage nahe,
obwohl dort nur ein einziger Tag ungeplant fehlte. Die Fall-Prosa sollte sagen, dass in 60/25h nur die Verzögerung
ungeplant war. `Fall.ungeplant` ist eine einzige Wertung für alle fehlenden Tage; fehlen einige Tage geplant, andere
ungeplant (hier: vier Tage Aufenthalt, davon einer länger als erwartet), kann das Modell das nicht ausdrücken. Das
steht nirgends in „Nicht modelliert“. Vorschlag: beides ergänzen.

## Klasse 4: Kleinere Unschärfen

**4.1 `Grund.haushaltGeplantLueckenhaft` geht über das Kriterium der Quellen hinaus.** 10 ObS 60/25h Rz 15 und 10 ObS
118/25p Rz 10 verlangen, dass im Antragszeitpunkt „eine Familienzeit und damit ein Bezugszeitraum von zumindest 28 Tagen
geplant war“ (ex ante der gesetzlichen Dauer entsprechend). Bei geplantem Fehlen des Haushalts an wenigen Tagen (31
gewählt, 3 geplant ohne Haushalt, 28 verbleiben) ist offen, ob das genügt. Das Modell liefert `nein`. Der Kopf
kennzeichnet das als „Anwendung“ (richtig); es fehlt der Satz, dass die zitierten Entscheidungen keinen geplant
lückenhaften Haushalt betrafen (118/25p: Zeitraum über die 91 Tage hinaus; 44/26g: bezahlter Sonderurlaub, also Z 3).
Vorschlag: in `## Spannungen` ergänzen.

**4.2 `anteilig_hoechstens_dauer` (Anspruch.lean)**: Name „höchstens“, Aussage „kleiner als“; der Satz ist im Kern eine
Folge der Definition (Zweig `n + 1 = f.dauer`), aber nicht als „ausgewiesen“ gekennzeichnet. Vorschlag: „ausgewiesen“
und den Namen anpassen (`anteilig_weniger_als_dauer`).

**4.3 RS0133955 hat inzwischen einen Beisatz T4 (10 ObS 51/26m, 25. 8. 2026)**: „Die negative Anspruchsvoraussetzung des
Bezugs einer Leistung aus der Arbeitslosenversicherung schließt eine Aliquotierung aus.“ Der Kopf (Abschnitt
„Nicht modelliert“) nennt die Prüfung von Z 5 nur für den ganzen Bezug eine **Lesart**; für Leistungen aus der
Arbeitslosenversicherung ist sie durch 10 ObS 51/26m Rz 9 entschieden. Vorschlag: T4 und 10 ObS 51/26m nennen und die
Lesart auf die übrigen Voraussetzungen beschränken. Ebenfalls im Kopf noch nicht genutzt: 10 ObS 65/25v Rz 10, 11
(28 Tage Familienzeit, elf Tage zugesprochen, 17 ohne Meldung) zeigt, dass der anteilige Anspruch nicht an „einzelne
Tage“ im Sinn weniger Tage gebunden ist.

**4.4 10 ObS 60/25h: Kaiserschnitt und geplante Entlassung sind Vorbringen des Klägers** (Rz 4), vom OGH als unstrittig
zugrunde gelegt (Rz 16). Der Kopf gibt sie als festgestellten Sachverhalt wieder („kamen … einen Tag später als geplant
aus dem Krankenhaus“). Vorschlag: „nach unstrittigem Vorbringen“.

**4.4a Zusätzliche Stütze, die der Kopf nicht nennt:** In 10 ObS 125/19h stellte das Berufungsgericht fest, die Frist
(damals 91 Tage, Geburt 10. 10. 2018) wäre „selbst unter Außerachtlassung des Tages der Geburt“ am 9. 1. 2019 abgelaufen,
das ist Tag 91; der OGH billigte die Einordnung. Das stützt die Zählung ohne Geburtstag, ist aber eine Aussage der
Vorinstanz, keine Entscheidung. Als Fundstelle im Kopf ergänzbar (mit dieser Einschränkung).

**4.5 `Hoehe.lean`, Abschnitt Rechtsprechung**: „vor dem OGH war die Höhe nicht strittig“ steht so nicht in 10 ObS 60/25h;
die Revision richtet sich nur gegen den Anspruch (Rz 8), die Höhe wird nicht erörtert. Vorschlag: „vom OGH nicht
erörtert“. Der Satz `jahre_ohne_betrag` enthält auch positive Beträge; der Name passt nur zum Teil.

**4.6 Nach-Prüfung auf Veraltetes**: Nicht gefunden wurden „Tag 120“ als letzter Tag, RS0133088 als geltendes Recht oder
„nicht gelesen“ in den vier Dateien. `antragRechtzeitigMitGeburtstag` und `imRahmenOhneGeburtstag` sind richtig als
Vergleich gekennzeichnet. Die Angabe „zehn OGH-Entscheidungen seit 8. 10. 2024 unter den 66 Treffern“ stimmt mit der
Trefferliste überein (68/26m, 88/26b, 51/26m, 44/26g, 118/25p, 60/25h, 65/25v, 102/24h, 130/24a, 107/24v); dass
diese gelesen wurden, ist nach den gespeicherten Texten möglich (keine nennt Abs 3b oder den letzten Tag der Antragsfrist;
10 ObS 107/24v Rz 5, 6 nennt „binnen 91 Tagen“ und 121 Tage ohne Zählung), die Rechtssatzsuche zu „Tag der Geburt“ ist
in den gespeicherten Quellen nicht enthalten; die Behauptung im Kopf, die Suche habe nichts ergeben, ist aus den
gespeicherten Quellen nicht belegbar (offener Punkt).

## Fragen (Prüfpunkt 5)

Alle Fragen beginnen mit Ja, Nein oder Offen, nennen ihre Annahmen, und jede Antwort entspricht ihrem Satz:
`frage_drei_monate_spaeter` (Nein), `frage_antrag_per_post` (Nein, beide Zählungen), `frage_antrag_am_tag_121`
(Ja, im Modell; siehe 3.4), `frage_krankenhaus_nach_geburt` (Offen; drei Haushaltsausgänge und drei Ausgänge von
`pruefen`; 31 − 3 = 28 stimmt), `frage_luecke_14_tage`, `frage_betrag_2027`. Die Hypothesen der neuen Sätze sind
erfüllbar (alle Fälle durch `decide` gezeigt, jeder Ausgang von `Ergebnis` kommt vor).

## Offene Punkte

* Rechtssatztexte RS0132835, RS0133896, RS0133015, RS0132533 als eigene Dokumente sowie 10 ObS 82/23s und 10 ObS 13/24w
  nicht gespeichert, deshalb nicht gegengeprüft.
* Die behauptete Suche nach Rechtssätzen zum letzten Tag der Antragsfrist (Kopf) ist aus den gespeicherten Quellen
  nicht nachvollziehbar.

## Erledigung

Jeder Fund gegen die gespeicherten Quellen nachgeprüft; alle trafen zu.

| Fund | Erledigung |
|---|---|
| 3.1 | Neuer Satz `anteilig_nur_bei_ungeplantem_ereignis` für jeden Fall (`anteilig` nur bei `ungeplant = .ja`, `anteiligOderKeiner` nur bei `.offen`); die bisherigen Beispiele heißen `anteilig_ungeplant_beispiele` und bleiben als Nicht-Leerheit. Dass `haushaltGeplantLueckenhaft` nur bei `.nein` kommt, zeigen die Beispiele (der Grund kann auch aus keinem anderen Zweig kommen, ist aber nicht allgemein bewiesen). |
| 3.2 | Im Kopf unter „Nicht modelliert“: `Familienzeit` beschreibt die vereinbarte, also geplante Unterbrechung; ist sie kürzer, gibt das Modell kein Anspruch wie 10 ObS 44/26g für geplant fehlende Familienzeit. Für eine ungeplante Unterbrechung (10 ObS 130/24a) hat das Modell keine Eingabe; so benannt. Kein `offen`, weil die Eingabe nur den geplanten Verlauf beschreibt. |
| 3.3 | Kopf: der OGH nennt den Rahmen „91-Tage-Frist“ (10 ObS 118/25p Rz 1), die Zählung des Rahmens ist die strengere, die der Antragsfrist die günstigere; die andere Zählung des Rahmens mit § 902 ABGB genannt. |
| 3.4 | Befund im Kopf und in `site/befunde.md`: „im Modell“, Anwendung des § 902 Abs 1 ABGB und der Materialien zur früheren Frist, keine Entscheidung zu diesem Tag; Kopf: Zählung als Anwendung bezeichnet; `aenderung_grenzen` als Anwendung gekennzeichnet. Die Frage zum Tag 121 bleibt „Ja, im Modell“ mit Nennung beider Zählungen: § 902 Abs 1 ABGB gilt nach seinem Wortlaut für jede durch Gesetz bestimmte Frist. |
| 3.5 | Fall: Unterschied zu 10 ObS 60/25h (dort nur ein Tag ungeplant) ausdrücklich; im Kopf unter „Nicht modelliert“: eine Wertung `ungeplant` für alle fehlenden Tage. |
| 4.1 | In `## Spannungen` ergänzt: die beiden Entscheidungen betrafen keinen geplant lückenhaften Haushalt; offen, ob 28 verbleibende geplante Tage genügen. |
| 4.2 | „ausgewiesen“ ergänzt; Name bleibt (Verweise in Texten). |
| 4.3 | RS0133955 Beisatz T4 und 10 ObS 51/26m Rz 9 zitiert; die Lesart auf Z 1, Z 2, Z 6 und § 2 Abs 2 beschränkt. 10 ObS 65/25v nicht eigens aufgenommen. |
| 4.4 | „nach unstrittigem Vorbringen (Rz 4, 16)“. |
| 4.4a | Im Kopf ergänzt, als Aussage der Vorinstanz gekennzeichnet. |
| 4.5 | „der OGH hat die Höhe nicht erörtert“; Satz heißt jetzt `jahre_mit_und_ohne_betrag`. |
| 4.6 | Keine Änderung nötig. |
| Offene Punkte | Die Texte von RS0132835, RS0133896, RS0133015 und RS0132533 lagen dem Paket aus der Abfrage der Rechtssätze zu FamZeitbG § 2 und § 3 vor (Rechtssatztexte mit ECLI); die Suche nach Rechtssätzen mit den Suchworten zur Zählung der Tage (je 0 Treffer) stammt aus derselben Abfrage beim Schreiben des Pakets. 10 ObS 82/23s und 10 ObS 13/24w sind nicht gelesen; beide ergingen bis Juli 2024. |
