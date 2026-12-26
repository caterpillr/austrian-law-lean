# Review WRG 1959 Paket 2 (§§ 30 bis 33), Branch wrg-2 (Commit 933771206)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Nur gelesen, nichts gebaut oder geändert. Nummerierung: K1 falsches Rechtsergebnis, K2 unehrlicher Typ, Umkehrschluss oder Widerspruch, K3 fehlende Prüfung, K4 Text. Zeilen beziehen sich auf den Stand des Branches.

## K1: falsche Rechtsergebnisse

### K1-1 Entscheidungsbaum: falsche Entwarnung für Käufer und Erben
`AustrianLawLean/WRG/DiagrammOelunfall31.lean:114-139, 162`; `site/oelunfall-diagramm.md:16`; `site/dot/oelunfall.dot`

Norm (§ 31 Abs 4 Satz 2): „Dies gilt auch für Rechtsnachfolger des Liegenschaftseigentümers, wenn sie von den Anlagen oder Maßnahmen, von denen die Gefahr ausgeht, Kenntnis hatten oder bei gehöriger Aufmerksamkeit Kenntnis haben mußten.“

Der Baum fragt nur „Hat die Liegenschaftseigentümerin … zugestimmt?“, dann „geduldet und unterlassen?“. Wer das Grundstück samt bekanntem Tank geerbt oder gekauft und selbst nie zugestimmt hat, landet bei **„EIGENTÜMERIN NICHT nach § 31 Abs 4“**. Das eigene Modell sagt dafür `kann` (Vorgänger haftbar) oder `offen`. Dasselbe im Altfallzweig: ‚nicht ausdrücklich gestattet‘ führt zu „NICHT“; die Gestattung ist eine Handlung des ursprünglichen Eigentümers. Der Hinweis „gilt nicht für Rechtsnachfolger“ steht nur im Seitentext unter dem Bild, nicht im Bild (das SVG steht auch allein).

Vorschlag: vor „zugestimmt“ die Frage „Haben Sie das Eigentum erst später erworben (gekauft, geerbt)?“; ja: „Kannten Sie die Anlage oder mussten Sie sie kennen?“; ja: OFFEN bzw. KANN (nach dem Modell), nein: NICHT.

### K1-2 § 32: „nicht erforderlich“, obwohl Abs 1 die Bewilligung verlangt
`AustrianLawLean/WRG/Einwirkungen32.lean:180-186` und Satz `wrg_versickern_ohne_geringfuegigkeit` (ab Zeile 266)

Norm: Abs 1 „Einwirkungen auf Gewässer, die unmittelbar oder mittelbar deren Beschaffenheit (§ 30 Abs. 3) beeinträchtigen, sind nur nach wasserrechtlicher Bewilligung zulässig.“; Abs 2 „Nach Maßgabe des Abs. 1 bedürfen einer Bewilligung **insbesondere** …“.

`bewilligungNach32` wirft bei lit c und lit e das Argument `beeintraechtigung` weg. `bewilligungNach32 stand (.versickern .nein) .ja` und `(.aenderungBewilligter .nein) .ja` ergeben `nachDiesenNichtErforderlich`; den zweiten Fall beweist der Satz sogar. Die Aufzählung ist beispielhaft: Verneint lit c oder lit e, bleibt Abs 1.

Vorschlag: `.versickern v => v.oder beeintraechtigung`, `.aenderungBewilligter e => e.oder beeintraechtigung` (oder, wenn lit e als Sperre für unerhebliche Änderungen gemeint ist, `.offen` und als Lesart ausweisen).

## Fragen und Antworten (Laientexte)

### K2-1 „Mieter verursacht Ölgefahr“: „Nur wenn …“ schließt die eigene Haftung aus
`AustrianLawLean/Fragen/GewaesserReinhalten.lean:29`

Antwort: „Nur wenn der Mieter nicht herangezogen werden kann und Sie zugestimmt oder … kann die Behörde Sie heranziehen.“ Das gilt nur, wenn die Vermieterin nicht selbst nach Abs 1 verpflichtet ist („Jedermann, dessen Anlagen, Maßnahmen oder Unterlassungen …“), etwa weil sie die Anlage selbst betreibt oder selbst etwas unterlässt. VwGH Ro 2014/07/0025 (28. 5. 2015, vermietete Ölfeuerung): Verpflichteter ist, wer die wirtschaftliche Verfügungsgewalt hat, „regelmäßig entweder deren Eigentümer oder deren Bestandnehmer“; der Grundeigentümer haftet nur subsidiär, „wenn er nicht selbst der Verpflichtete“ ist. Wer das Haus samt Anlage später erworben hat, haftet außerdem schon bei Kenntnis (bzw. offen), ohne Zustimmung.

Vorschlag: „Nicht unbedingt. Betreiben Sie die Anlage selbst oder haben Sie selbst etwas versäumt, haften Sie direkt. Sonst nur, wenn der Mieter nicht herangezogen werden kann und Sie zugestimmt oder … . Haben Sie das Haus erst später erworben, kann schon genügen, dass Sie die Anlage kennen mussten.“ Ro 2014/07/0025 gehört in den Modulkopf von `Verunreinigung31` (dort nicht zitiert).

### K2-2 „25 Jahre … gilt sie noch“: ja aus einer nur notwendigen Bedingung
`Fragen/GewaesserReinhalten.lean:45`; `WRG/Erdwaerme31c.lean:140`

`bewilligungAufrecht` prüft nur den Zeitablauf, nicht Erlöschen (§ 27 Abs 1) oder ob aus der Anzeige überhaupt eine Bewilligung entstand. „Am 3. Mai 2040 gilt sie noch“ ist unbedingt formuliert. Außerdem liefert `heute` vor `anzeigeTag` `.ja`.
Vorschlag: „Sie ist höchstens bis dahin befristet; sie kann vorher erlöschen.“ Funktion auf `befristungOffen/abgelaufen` umbenennen oder Erlöschen als Eingabe; `heute < anzeigeTag` als offen.

### K2-3 `site/befunde.md:525` „die Grundwasser-Wärmepumpe immer“
Das Modell gibt für gewerberechtlich genehmigungspflichtige Anlagen außerhalb geschützter Gebiete `offen` (`waermeanlage`, eigene Spannung im Kopf). „Immer“ widerspricht dem. Zudem kann die Entnahme von Grundwasser nach § 10 bewilligungspflichtig sein; „Andere Bewilligungen bleiben möglich“ ist dafür sehr knapp. „braucht erst über 300 Metern“ steht im ersten Satz ohne die Ausnahmen.
Vorschlag: „… für Ihr Wohnhaus grundsätzlich eine Anzeige; für die Grundwasserentnahme kann zusätzlich eine Bewilligung nötig sein.“

### K4-1 Ölunfall: das Wichtigste nicht zuerst
`site/oelunfall-diagramm.md:5-7`, Baum Knoten `selbst`, `Fragen/GewaesserReinhalten.lean:23`
Der Notruf steht erst nach dem Haftungsausschluss in Absatz 2; im Bild steht „sofort handeln und melden“ erst im Fragetext des zweiten Kastens, ohne Notruf. Die Antwort sagt „Ohne Gefahr im Verzug …, sonst …“, ohne den Begriff zu erklären (etwa: „Eilt es, …“).
Vorschlag: erste Zeile der Seite und Startknoten „Zuerst: Austritt stoppen, wenn gefahrlos möglich; Feuerwehr 122 oder Polizei 133; dann weiter“.

### K4-2 Indirekteinleiter: wichtigste Pflicht fehlt
`Fragen/GewaesserReinhalten.lean:58`: „Sie brauchen aber die Zustimmung …, Mitteilung, Nachweis“ lässt § 32b Abs 1 Satz 1 weg (die Emissionsbegrenzungen nach § 33b Abs 3 sind einzuhalten). Ergänzen.

### K4-3 Weitere Texte
* `Fragen/…:38` „Grundstück besonders geschützt“: es muss „wasserrechtlich besonders geschützt (Schutz- oder Schongebiet)“ heißen.
* `site/suche.json`: kein Eintrag für `diagramme/oelunfall.html` (andere Diagramme haben einen) und keine Wörter Heizöl, Öltank, Wärmepumpe, Gülle.
* `reviews/2026-12-26-wrg-paket-2.md:59`: ein lokaler Pfad. Zeile 62: „Der Baum zu §§ 8 bis 10 verweist nicht auf § 32“ ist falsch; `site/wasserbewilligung-diagramm.md:17` nennt „Abwasser … (§§ 31c, 32, 34, 38 WRG)“. Ein zusätzlicher Satz ist dort nicht nötig.

## Weitere K2

### K2-4 § 32b Abs 3: Kopf sagt ‚offen‘, Code sagt ‚nein‘
`WRG/Einwirkungen32.lean:81` gegen `:257-258`. „ein Aufschub, wenn dieser Tag auf ein Wochenende oder einen Feiertag fällt, ist offen“; `nachweisRechtzeitig` gibt für jeden Tag nach dem zweiten Jahrestag `.nein`, `.offen` gibt es nicht. Außerdem kein Fassungstag (`stand32b`), anders als die Nachbarfunktionen.

### K2-5 § 32a Abs 1 lit b: Zusatzbedingungen auf alle geringen Mengen erstreckt
`WRG/Einwirkungen32.lean:209`. Satz 2: „Diese Mengen müssen auf das **zu diesen Zwecken** unbedingt erforderliche Mindestmaß beschränkt bleiben.“ „Diese Zwecke“ sind die wissenschaftlichen Zwecke, die Satz 1 nur mit „insbesondere“ anführt. Die Funktion verlangt das Mindestmaß auch ohne solchen Zweck und hält dann das Verbot aufrecht (`ausnahmeGeringeMenge .ja .nein .ja = .nein`). Vorschlag: für nicht wissenschaftliche Einbringungen als offen oder als Lesart ausweisen.

### K2-6 `klaerschlammEinleitungVerboten … false = some false`
`WRG/Einwirkungen32.lean:235`. Gibt nur die Eingabe zurück; `some false` heißt dem Namen nach „nicht verboten“, etwa für Grundwasser oder Kanal, wozu Abs 4 nichts sagt (Abs 5: übrige Bestimmungen unberührt). Vorschlag: eigener Ergebniswert „nach Abs 4 nicht geregelt“.

### K2-7 § 30f: `ausgeschlossen` übergeht § 104a
`WRG/Zielausnahmen30b.lean`, `verschlechterungGedeckt` (`.sonstiges`, Unfall ohne Bedingungen). Der Docstring fragt „Verstößt die Verschlechterung nicht gegen die Ziele?“; §§ 30a und 30c gelten „unbeschadet § 104a“, der Verschlechterungen auf anderem Weg zulassen kann. Ergebnis als „nach § 30f nicht gedeckt“ benennen.

### K2-8 § 30e: Verlängerung auch nach Ablauf des Höchstzeitraums `zulaessig`
`WRG/Zielausnahmen30b.lean:185-187`. Norm: „bis zum 22. Dezember 2021 bzw. bis zum 22. Dezember 2027“. `verlaengerungZulaessig ⟨2030,1,1⟩ .ja .ja .nein .nein .nein = some .zulaessig`. Ab dem 23. 12. 2027 mindestens `ausgeschlossen` oder `offen`, mit Grenztest.

## K3: fehlende Prüfung

* **K3-1** § 31 Abs 4 Satz 2, Rechtsprechung: OGH 1 Ob 65/08b (6. 5. 2008, die Entscheidung hinter dem zitierten RS0123498) nennt den Satz „höchst unklar“, insbesondere ob der Vorgänger haftbar sein muss und auf welchen Zeitpunkt sich die Kenntnis bezieht, und meint (letztlich offengelassen), bloße Kenntnis mache nicht „stets“ haftbar. VwGH 2013/07/0164 sagt für § 74 AWG, die Haftung sei nicht abgeleitet, und für Nachfolger gelte die Altfallgrenze nicht. Beides gehört als Spannung in den Kopf; unter „Wortlautfragen ohne eigenen Rechtssatz“ ist das zu schwach. `offen` im Modell ist richtig.
* **K3-2** § 31 Abs 4 Satz 1 (zwei Lesarten): Ich habe in meiner Suche nichts gefunden, was die Frage entscheidet (VwGH-Entscheidungstexte 15 Treffer, davon nur einige gelesen; OGH 5 Treffer). `offen` ist vertretbar.
* **K3-3** `auftragMoeglich` (`Einwirkungen32.lean:262`) gibt die Eingabe zurück und fragt nicht nach dem Wasserberechtigten; als Regel für § 33 Abs 3 ist das nur ein `@key` ohne Rechnung. `zaehltNach30d` ist bei vier von fünf Gebieten eine Konstante ohne Tag.
* **K3-4** `duengung` (`Einwirkungen32.lean:195`): `nachDiesenNichtErforderlich` heißt nur „nach lit f“; Abs 1 und lit c (VwGH 98/07/0091) bleiben. Docstring ergänzen.
* **K3-5** Im Baum fehlen Tankfahrzeugunfälle (Lenker, Beifahrer, Halter, Abs 2), obwohl die Seite „Fahrzeug“ nennt; in „Grenzen“ steht nur die Betriebsanweisung. Alle Frageknoten verlinken `eigentuemerHaftung`, auch „Gefahr“ und „rechtzeitig“. „Anlage oder Maßnahme vor 1990“ lässt „Unterlassungen“ (Abs 6) weg.

## Fehlerseite § 32 Abs 1
Bestätigt: BGBl. I Nr. 14/2011 Z 12 benennt „die Abs. 6, 7 und 8“ in „5“, „6“, „7“ um; im PDF habe ich keine Anpassung des Verweises in Abs 1 gefunden. Darstellung stimmt. Die fehlende Klammer in § 32 Abs 2 lit f stammt nicht sichtbar aus dieser Novelle (Z 8 ersetzt nur „§ 55l“); die frühere Kundmachung habe ich nicht geprüft.

## Geprüft ohne Befund
* §§ 30, 30a, 30c, 30d, 30b, 30g, 31 Abs 1 bis 3, 5, 6, §§ 31a, 31c, 31d: Schwellen und Alternativen am Text (175/210 kg, 1 000 l, 5 000 kg einschließlich, über 300 m, 25 Jahre, 1. 7. 1990/1991).
* BGBl. II Nr. 4/1998: § 1 unverändert, § 2 nur Ersetzungsklausel, keine weiteren Ausnahmen.
* § 31c Fassungen 2008 und 2012: Darstellung im Kopf stimmt.
* `zitate.py` je geänderter Datei: nur `WRG/Anlagen.lean:44` (nicht Teil der Änderung). `stellen.py --streng` 0 Fehler, §§ 30 bis 33 204/204; `hinweise.py` 0 Fehler; `check_sources.sh --ohne-tests`, `kernlogik.py` grün; `zitate_gate.py` meldet ein Fehlzitat in `Grundlagen/FristendeWerktag.lean` (nicht Teil der Änderung); doppelte Satznamen: keine.
* `stand/`: keine Dokumentnummer verloren; alle in den neuen Modulen genannten vorhanden. Keine veröffentlichten Ergebnisse geändert.
* VwGH 98/07/0091 X02 und Ro 2019/07/0007 J01 bis J04 decken die Sätze im Kopf.

Zum Urteil über die `@nicht-modelliert`-Zeilen: § 31 Abs 2 Satz 3, Abs 3a und Abs 5 Satz 2 sind Verweis- bzw. Unberührtheitsklauseln; die Gründe sind vertretbar.

## Nicht geprüft
* Kein Bau, keine Mutation, kein Gate.
* §§ 142 bis 145b WRG (Übergangsrecht) nicht durchgesehen; § 33g nur gelesen.
* GewO § 356b selbst, die Indirekteinleiterverordnung, EuGH.
* Die ‚nichts gefunden‘-Vermerke nur für §§ 31, 32 stichprobenweise; nicht jeder Rechtssatz im Kopf einzeln auf seine Einordnung gelesen (Wortlaut und ECLI prüft `zitate.py`).
* Die Abrufgrenze von 15 habe ich überschritten: 6 Suchabfragen und, mit Dokumentabrufen, rund 25 Rechtsprechungsabrufe.

## Erledigung

26. 12. 2026, Nachbearbeitung durch einen KI-Agenten der Maintainer. Alle 18 Befunde am Normtext geprüft, alle tragen. An veröffentlichten Ergebnissen wurde nichts geändert (die Module des Pakets sind noch nicht auf main), daher keine Zeile in `CORRECTIONS.md`.

| Befund | Erledigung |
| --- | --- |
| K1-1 | Der Baum fragt in beiden Zweigen (vor und ab 1. Juli 1990), ob das Grundstück erst später erworben wurde, dann nach Kenntnis oder Kennenmüssen und ab 1990 nach den Voraussetzungen beim Vorgänger; Ausgänge wie `eigentuemerHaftung` für Rechtsnachfolger. Beispiel `wrg_baum_erben`, `wrg_baum_wie_modell` umfasst die neuen Angaben. ‚Eigentümerin‘ ist durch neutrale Formulierungen ersetzt, DOT und SVG neu erzeugt. |
| K1-2 | lit c: `v.oder beeintraechtigung` (Versickern ohne Grundwasserverunreinigung, aber Beeinträchtigung: erforderlich). lit e nennt „erheblich“ als eigene Schwelle: unerhebliche Änderung mit Beeinträchtigung ist offen (Wortlautfrage). lit a, b, d geben schon die Beeinträchtigung zurück; lit f ist `duengerErgebnis` mit dem Ergebnis ‚nicht von lit f erfasst‘. |
| K2-1 | Antwort neu (eigene Anlage, eigenes Versäumnis, sonst Ersatzhaftung, späterer Erwerb), der Satz rechnet auch die eigene Verpflichtung. Ro 2014/07/0025 selbst geladen und im Kopf wörtlich zitiert. |
| K2-2 | `bewilligungAufrecht` heißt `befristungNochNichtAbgelaufen`; vor dem Anzeigetag offen; Erlöschen ist ausdrücklich nicht geprüft. |
| K2-3 | Befundtext berichtigt, Bewilligung zur Grundwasserentnahme genannt. |
| K2-4 | `nachweisRechtzeitig` rechnet mit `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung` (freier Tag: offen), Fassungstag `stand32b`. |
| K2-5 | `ausnahmeGeringeMenge` nimmt den Zweck: wissenschaftlich alle drei Bedingungen, sonst beide Lesarten zum Mindestmaß, bei Abweichung offen. |
| K2-6 | Ergebnis `Klaerschlamm.verboten` / `nachAbs4NichtGeregelt`. |
| K2-7 | Ergebnis `Deckung30f` mit `nachParagraf30fNichtGedeckt`. |
| K2-8 | Nach dem 22. Dezember 2027 ist die Verlängerung ausgeschlossen; § 30e nennt keine weitere Ausnahme wegen natürlicher Gegebenheiten (Abs 2 betrifft weniger strenge Ziele). Grenztest 22./23. Dezember. |
| K3-1 | Zwei Spannungen: OGH 1 Ob 65/08b (Höchstgericht) und VwGH 2013/07/0164 zum AWG (Analogie), beide selbst geladen und wörtlich zitiert. |
| K3-2 | Keine Änderung (Review: offen ist vertretbar). |
| K3-3 | `auftragMoeglich` rechnet Wasserberechtigten und Notwendigkeit; `zaehltNach30d` hat einen Tag. |
| K3-4 | `duengung` entfernt: Es war nur eine Umbenennung von `duengerErgebnis`; im Kopf steht, dass dessen Verneinung Abs 1 und lit c nicht berührt. |
| K3-5 | Satz zum Tankfahrzeugunfall unter dem Bild; jeder Frageknoten verlinkt auf seine Deklaration; ‚Unterlassung‘ ergänzt. |
| K4-1 | Startknoten und erste Zeile der Seite: Austritt stoppen, 122 oder 133; ‚eilt es‘ als Erklärung. |
| K4-2 | Antwort nennt die Grenzwerte (Emissionsbegrenzungen). |
| K4-3 | ‚wasserrechtlich besonders geschützt‘; Sucheintrag für das Diagramm; Paketbericht berichtigt. |

Übergangsrecht §§ 142 bis 145b: siehe Paketbericht, nichts davon gerechnet.

Geänderte Signaturen (alle in diesem Paket): `ausnahmeGeringeMenge` (+ Zweck), `klaerschlammEinleitungVerboten` (`Option Klaerschlamm`), `nachweisRechtzeitig` (`Option Wertung`), `auftragMoeglich` (+ Wasserberechtigter), `verschlechterungGedeckt` (`Option Deckung30f`), `befristungNochNichtAbgelaufen` (vorher `bewilligungAufrecht`), `zaehltNach30d` (+ Tag, `Option`), `duengung` entfällt, `DiagrammOelunfall31.Fall` (+ drei Angaben).

Offen: VfGH und LVwG für §§ 32 bis 33 nicht abgefragt; die Indirekteinleiterverordnung und GewO § 356b nicht ausgewertet; Entscheidungen nur für die genannten drei Fälle nachgeladen.

Mutation (`mutiere.py -j 1`, nur geänderte und neue Definitionen, der Diagramm-Modul ganz): `Einwirkungen32` 32 gültig, 31 getötet, 1 überlebt (Fassungstag von `nachweisRechtzeitig`; Test ergänzt, Nachlauf 6/6 getötet); `Zielausnahmen30b` 25/25; `Erdwaerme31c` 22/22; `Gewaesserziele30` 6/6; `DiagrammOelunfall31` 65 gültig, 59 getötet, 6 überlebt. Die sechs sind gleichwertig: zwei verschieben den Beispieltag innerhalb der Zeit vor dem 1. Juli 1990, vier ändern Angaben in `erbfall`, die für einen Erbfall ohne Bedeutung sind.

Nicht gelaufen (laut Auftrag): Gate, Vollbau, Negativkontrollen.
