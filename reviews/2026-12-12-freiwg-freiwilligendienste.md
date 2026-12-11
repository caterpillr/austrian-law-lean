# Semantisches Review vom 12. Dezember 2026: Freiwilligengesetz, § 12c ZDG und § 2 Abs 1 lit l FLAG

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitt 3 und 4.8) und `PAKET.md` („Was du lieferst“, „Häufige Fehler“). Gegenstand: die nicht committeten neuen Dateien `FreiwG/Dienste.lean`, `FreiwG/Sozialjahr.lean`, `FreiwG/Traeger.lean`, `ZDG/Freiwilligendienst.lean`, `FLAG/Freiwilligendienst.lean`, `Fragen/Freiwilligendienst.lean` (sechs Fragen) und `Faelle/Freiwilligenjahr.lean`, dazu die Änderungen an `stand.json`, `AustrianLawLean.lean`, `site/module.md`, `site/befunde.md` und `site/build.py`. Reine Prüfung, außer diesem Bericht keine Datei des Repositorys geändert.

Die Klassen folgen dem Skill: 1 verdrehte Ungleichung oder falsche Rundungsrichtung, 2 direkter sachlicher Widerspruch, 3 überzogene Behauptung oder nicht mitbewiesener Teil, 4 kleinere Unschärfe.

## Gesamturteil: übernehmen mit Korrekturen

Die **Normzitate stimmen**: Jedes `„…“`-Zitat in den sieben Köpfen steht wörtlich im RIS-Text der geltenden Fassung (FreiwG §§ 1, 2, 6, 7, 8, 9, 12, 13, 13a, 14, 17, 21, 24, 26, 27, 46; ZDG § 12c; FLAG § 2), die historischen Zitate in den Fassungen vom 31. 8. 2023 (`NOR40235896`, `NOR40137439`, `NOR40137444`). Alle **Entscheidungszitate** stehen wörtlich in der jeweils genannten BVwG-Entscheidung (nicht nur irgendwo im Bestand). Die Rechenregeln stimmen: Taschengeld 75 %, 10 % und 50 % ganzzahlig ohne Rundungsfehler, Freistellung als Aufrundung `(25 · m + 11) / 12`, Grenzen 6/12 Monate, 34 und 36 Stunden, 15/8 Einsatzstellen, 150 Stunden, 28/30 Jahre, 18/24 Jahre jeweils beidseitig. Keine Wertung wird zu „ja“ projiziert, die neuen Strukturen haben keine stillen `Bool`-Voreinstellungen, das Kernlogik-Gate meldet nichts.

Die Mängel:

1. **Klasse 1:** Der Docstring von `restdienst_monoton` sagt das Gegenteil des Satzes („sinkt nie“ statt „steigt nie“).
2. **Klasse 2, wichtigster Fund:** Das Modul stellt „Vorlage nach dem Zuweisungsbescheid wirkt nicht“ als einhellige Rechtsprechung dar. BVwG W122 2229237-1, eine der 21 nach dem Kopf gelesenen Entscheidungen, hat das Gegenteil entschieden. Die Spannung fehlt.
3. **Klasse 3:** vier Funde (ein Rechtsprechungssatz, der nur eine Definition ausrollt; ein Befund „jeder Monat“, der nur an Beispielen gezeigt ist; eine nicht gekennzeichnete Lesart zum Gedenkdienst im Inland in § 12c ZDG; ein Befund „weiter als der Zivildienst-Ersatz“ ohne Beweis).
4. **Klasse 4:** neun Funde.

Funde: Klasse 1: 1; Klasse 2: 1; Klasse 3: 4; Klasse 4: 9.

## Werkzeuge und Quellen

* **Normtexte:** die vom Autor gesicherten RIS-Texte (ganzes FreiwG, Fassung 11. 12. 2026; §§ 7, 8, 13 in der Fassung 31. 8. 2023; § 12c ZDG; § 2 FLAG). Stichproben mit frischer RIS-Abfrage am 12. 12. 2026: FreiwG § 13, § 27 und ZDG § 12c, alle wortgleich mit den gesicherten Texten.
* **Rechtsprechung:** die gesicherten Volltexte der 21 BVwG-Entscheidungen zu „ZDG §12c“ und der Entscheidungen zu FreiwG §§ 6, 7, 12. Jedes Zitat mit einem Skript (Leerraum normalisiert) im Text der jeweils genannten Entscheidung gesucht: alle gefunden. Den Kontext jeder angeführten Stelle gelesen. Zwei zusätzliche Volltextsuchen beim VwGH („Freiwilligengesetz Zivildienst“, „Sozialjahr“): je 0 Treffer.
* **Lean:** `lake build AustrianLawLean.Faelle.Freiwilligenjahr AustrianLawLean.Fragen.Freiwilligendienst --wfail` grün (alle sieben neuen Module). Kein `sorry`, `axiom`, `native_decide`, `#exit`, `set_option`, kein `-/` im Kommentartext. Namen in Backticks mit `#check` in einer Testdatei unter `paket/tmp-review/` geprüft (auch `Grundlagen.Datum.vollendetAmAnfang`, `Grundlagen.Datum.plusJahre`, `ASVG.Pflichtversicherung.grenze2026`, die Felder): alle vorhanden. Gegenbeispiele unten mit `#eval` in derselben Datei (danach gelöscht).

## Nachgerechnet (alle richtig)

* 75 % von 551,10 Euro = 413,325 Euro → kleinster zulässiger Centbetrag 413,33 (41 332 · 100 = 4 133 200 < 4 133 250 ≤ 4 133 300). 10 % = 55,11 (551 100 ≤ 551 100). 50 % = 275,55. Zuwendung: 2 · 27 555 = 55 110 ≥ 55 110, 2 · 27 554 = 55 108 < 55 110.
* Freistellung: 25 · m / 12 für m = 6 … 11: 12,5 / 14,58 / 16,67 / 18,75 / 20,83 / 22,92, aufgerundet 13 / 15 / 17 / 19 / 21 / 23; `#eval` über m = 0 … 12 ergibt `[0, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25]`. Die Frage „mehr als 20 Tage“ bei zehn Monaten: 21.
* 34 · 60 = 2 040, 36 · 60 = 2 160, 1 090 Euro = 109 000 Cent.
* Fall: geboren 12. 3. 2008, am 1. 9. 2026 18 Jahre; 1. 9. 2026 bis 30. 6. 2027 = zehn Monate; 28. Geburtstag 12. 3. 2036. Restdienst: 9 − (7 − 2) = 4, 9 − (9 − 2) = 2, 9 − (3 − 2) = 8.
* `freifahrt_gdw`: alle 5 · 2 · 2 Fälle von Hand nachvollzogen. `alter_novelle_2023`, `neu_strenger_als_alt`, `inland_zulaessig_dann_ausland`, `abschnitt4_milder`, `freistellung_monoton`, `kein_loch_bis_24`: Richtung in Worten und im Lean-Satz gleich.

## Funde

### Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

**Fund 1: `restdienst_monoton` beweist „steigt nie“, der Docstring sagt „sinkt nie“.**
`ZDG/Freiwilligendienst.lean:242-248`.

* **Behauptung (Docstring):** „Bei nicht zu vertretendem Abbruch sinkt der Restdienst nie, wenn man länger Dienst geleistet hat.“
* **Tatsächlich:** Aus `m ≤ m'`, `restdienst d ⟨m, .ja⟩ = some r` und `restdienst d ⟨m', .ja⟩ = some r'` folgt `r' ≤ r`. Wer länger Dienst geleistet hat, hat also einen Restdienst, der nicht größer ist; er **steigt** nie (wird nie länger). Der Docstring behauptet die Gegenrichtung, und die ist falsch.
* **Gegenbeispiel:** `restdienst zd2027 ⟨3, .ja⟩ = some 8`, `restdienst zd2027 ⟨9, .ja⟩ = some 2` (`#eval`, auch in `restdienst_grenzen`): Mit mehr Monaten sinkt der Restdienst von 8 auf 2.
* **Vorschlag:** „… wird der Restdienst nie länger, wenn man länger Dienst geleistet hat.“

### Klasse 2 (direkte sachliche Widersprüche)

**Fund 2: Die Rechtsprechung zur Vorlage nach dem Zuweisungsbescheid ist nicht einhellig; BVwG W122 2229237-1 hat die nachgereichte Vereinbarung genügen lassen.**
`ZDG/Freiwilligendienst.lean:39-48` (Kopf: „alle Volltexte gelesen“, „Eine erst danach vorgelegte Vereinbarung hindert die Zuweisung nicht (ebenso …)“), `:134-135` (`Vereinbarung.vorZuweisungsbescheid`), `:156-157` (`zehn_monate_grenze`: „nach dem Zuweisungsbescheid vorgelegt wirkt nichts“), `Fragen/Freiwilligendienst.lean:26` („die Vereinbarung muss der Zivildienstserviceagentur vor dem Zuweisungsbescheid vorliegen“), `site/befunde.md` (neue letzte Zeile: „vor dem Zuweisungsbescheid“).

* **Behauptung:** Das Wort „Zuweisung“ meint den Zuweisungsbescheid; eine danach vorgelegte Vereinbarung hindert die Zuweisung nicht, so BVwG W221 2237796-1 und „ebenso“ vier weitere Entscheidungen. Eine Gegenstimme wird nicht genannt.
* **Quelle:** BVwG W122 2229237-1, 19. 3. 2020 (`ECLI:AT:BVWG:2020:W122.2229237.1.00`), ist einer der 21 Treffer zu „ZDG §12c“ beim BVwG. Der Beschwerdeführer hatte die Vereinbarung erst im Beschwerdeverfahren gegen den Zuweisungsbescheid vorgelegt. Das BVwG hat der Beschwerde stattgegeben und den Zuweisungsbescheid ersatzlos behoben: „Dennoch ist zum gegenwärtigen Zeitpunkt der Entscheidung - gegenständlich ist die Zuweisungsentscheidung - eine unbestrittene Tatsache, dass der Beschwerdeführer mittlerweile eine Vereinbarung über die Ableistung des freiwilligen Sozialjahres vorgelegt hat. Da somit die Voraussetzung der Vorlage der Vereinbarung erfüllt ist, und die Zuweisung auch im Rechtsmittelverfahren gegenständlich ist, hat der Beschwerdeführer nunmehr nicht zum Antritt des ordentlichen Zivildienstes (hier: bei einer Jugendbetreuungseinrichtung in XXXX) herangezogen zu werden.“ Dagegen BVwG W221 2237796-1 (18. 12. 2020): „dass Sinn des Gesetzes ist, dass die Zivildienstserviceagentur vor der Erlassung des Zuweisungsbescheides von der Vereinbarung erfährt, um das Zuweisungshindernis eintreten zu lassen und das Gesetz nicht auf den rechtskräftigen Bescheid abstellt.“ W221 2237796-1 hat die Revision ausdrücklich zugelassen („Die Revision ist gemäß Art. 133 Abs. 4 B-VG zulässig.“). Eine Entscheidung des VwGH dazu fand sich nicht (Norm- und Volltextsuche je 0 Treffer).
* **Folge:** Das Modell folgt einer Linie, als gäbe es keine andere. Für Fragen wie „Ich habe die Vereinbarung erst mit der Beschwerde geschickt“ ist das die entscheidende Weiche.
* **Vorschlag:** Abschnitt `## Spannungen` um einen Eintrag „Art: Gerichte“ ergänzen (Wortlaut „vor der Zuweisung“, W122 2229237-1 gegen W221 2237796-1 und die übrigen). Im Modell `vorZuweisungsbescheid` behalten, aber die Vorlage im Beschwerdeverfahren als eigene Eingabe führen und für sie `offen` liefern (oder zwei benannte Lesarten mit einem Satz `lesart_w122 x ≠ lesart_w221 x`). Den „ebenso“-Satz im Kopf, den Docstring von `zehn_monate_grenze`, die Frage und die Zeile in `site/befunde.md` entsprechend einschränken.

### Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

**Fund 3: `ehrenamt_keine_besondere_form` rollt nur eine Definition aus; die Annahme wird nicht benutzt.**
`FreiwG/Dienste.lean:205-208`, Befund `:83-85`.

* **Behauptung:** „**Satz (BVwG W227 2259454-1):** Sonstiges Engagement ist keine besondere Form nach § 1 Abs 2 Z 2, auch wenn es alle Merkmale des § 2 Abs 2 erfüllt“; Befund: „Auch wer alle fünf Merkmale des § 2 Abs 2 erfüllt (`Engagement.liegtVor`), leistet damit keinen der Dienste“.
* **Tatsächlich:** Der Satz lautet `besondereForm .sonstigesEngagement = false` und wird mit `rfl` bewiesen. Die Hypothese `_h : e.liegtVor = .ja` kommt in der Aussage nicht vor. `Engagement` und `Taetigkeit` sind im Modell nicht verbunden. Dass ein Ehrenamt `.sonstigesEngagement` ist und nicht `.dienst _`, legt der Modellierer bei der Eingabe fest, nicht der Satz. Der Satz geht damit nicht über den Gesetzestext (die Aufzählung) hinaus. Als Rechtsprechungssatz im Sinn von AGENTS.md 3.2 taugt er nicht, und als „nur Definition“ ist er nicht ausgewiesen (Skill, Achse 1 Punkt 6).
* **Vorschlag:** Als *ausgewiesen* kennzeichnen und die BVwG-Entscheidung als Quelle im Kopf führen. Wer einen echten Satz will, bildet die Merkmale auf die Tätigkeit ab, etwa eine Funktion `einordnung : Engagement → Taetigkeit`, die ohne Anerkennung und ohne Vereinbarung nach § 12 nie `.dienst _` liefert, und beweist das für alle Eingaben.

**Fund 4: „Jeder Monat über zwei verkürzt den Zivildienst um einen Monat“ ist nur an drei Beispielen gezeigt.**
`ZDG/Freiwilligendienst.lean:101-103` (Befund mit `restdienst_monoton`).

* **Behauptung:** „Bricht der Dienst ab, verkürzt jeder Monat über zwei den Zivildienst um einen Monat, wenn der Abbruch nicht zu vertreten ist“.
* **Tatsächlich:** `restdienst_monoton` zeigt nur schwache Monotonie (`r' ≤ r`), also nicht „um genau einen Monat je Monat“. Die genaue Rechnung steht nur in `restdienst_grenzen` für 2, 3 und 9 Monate. Wegen der `Nat`-Subtraktion gilt sie auch nur, solange `anrechenbar m ≤ dauerMonate d` ist.
* **Vorschlag:** Satz `restdienst d ⟨m + 1, .ja⟩ = some (r - 1)` aus `restdienst d ⟨m, .ja⟩ = some r`, `2 ≤ m` und `0 < r`, oder den Befund auf „nie länger“ zurücknehmen.

**Fund 5: § 12c Abs 1 Z 1 ZDG und der Gedenkdienst im Inland: eine Lesart ohne Kennzeichnung, anders als im FLAG-Modul.**
`ZDG/Freiwilligendienst.lean:128-129` (`Vereinbarung.dienst`: „alle fünf Dienste des FreiwG sind in Z 1 genannt“), `:143-144` (`Vereinbarung.wirkt`).

* **Wortlaut:** § 12c Abs 1 Z 1: „Freiwilligen Sozialjahr, Freiwilligen Umweltschutzjahr oder Gedenkdienst, Friedens- oder Sozialdienst im Ausland“. Das ist dieselbe Wortfolge, die `FLAG/Freiwilligendienst.lean:23-26` zu lit l sub cc ausdrücklich als offene **Lesart** behandelt („ob „im Ausland“ auch den Gedenkdienst einschränkt, ist dem Wortlaut nicht eindeutig zu entnehmen“).
* **Tatsächlich:** `wirkt` liest weder `dienst` noch einen Einsatzort. Ein zehnmonatiger Gedenkdienst im Inland wirkt (`#eval` mit `dienst := .gedenkdienst`: `true`), ohne dass das als Lesart gekennzeichnet ist. Der Punkt ist nicht nur theoretisch. Nach § 27 Z 3 FreiwG sind die Einsatzstellen des Gedenkdienstes im Inland „gemäß § 4 des Zivildienstgesetzes 1986 … anerkannte inländische Gedenkstätten“, also auch Einrichtungen des ordentlichen Zivildienstes. Die in BVwG W213 2232298-1 wiedergegebenen Materialien (2406 BlgNR XXIV. GP, S 14) sprechen von „Gedenkdienst, Friedens- und Sozialdienst im Ausland“. Sie stammen aus 2013, und ob der Gedenkdienst im Inland damals schon zum FreiwG gehörte, habe ich nicht geprüft.
* **Vorschlag:** Im ZDG-Modul dieselbe Lesart wie im FLAG-Modul kennzeichnen (oder für den Gedenkdienst im Inland `offen` liefern), und den Docstring von `Vereinbarung.dienst` entsprechend fassen.

**Fund 6: „Lit l ist weiter … als der Zivildienst-Ersatz“ ist nicht bewiesen und hängt an einer offenen Frage.**
`FLAG/Freiwilligendienst.lean:36-39` (Befund `litL_weiter_als_besondere_form`).

* **Tatsächlich:** `litL_weiter_als_besondere_form` vergleicht lit l nur mit `besondereForm`, nicht mit § 12c ZDG. Ob das Europäische Solidaritätskorps unter § 12c Abs 1 Z 2 ZDG fällt, nennt `ZDG/Freiwilligendienst.lean:110-113` selbst offen. Der Text des Befunds sagt zutreffend „§ 12c Abs 1 Z 1“, die fett gesetzte Überschrift aber allgemein „als der Zivildienst-Ersatz“.
* **Vorschlag:** Überschrift auf „als die Dienste des FreiwG und § 12c Abs 1 Z 1 ZDG“ einschränken, oder den Vergleich mit `ZDG.Freiwilligendienst` als Satz führen.

### Klasse 4 (kleinere Unschärfen)

**Fund 7: Jahresgrenze der Erwerbssperre: die Gegenlesart nach § 902 ABGB fehlt.**
`FreiwG/Sozialjahr.lean:64-66` (Lesart), `:147` (Feld „Letzter Tag einer früheren Erwerbstätigkeit“), `:171-175` (`erwerbssperre`), `:266-271` (`erwerbssperre_grenze`), Befund `:97-99`. Die Lesart ist gekennzeichnet, aber ihr Ergebnis ist nicht das naheliegende. Endet die Tätigkeit mit Ablauf des 1. 9. 2025 (letzter Arbeitstag), sind bei einer Vereinbarung am 1. 9. 2026 erst 364 volle Tage vergangen. Auch nach § 902 Abs 2 ABGB (zitiert in `Grundlagen/Lebensalter.lean`) endet eine am 1. 9. 2025 beginnende Jahresfrist erst mit Ablauf des 1. 9. 2026. Beides spricht dafür, dass die Vereinbarung am 1. 9. 2026 noch gesperrt ist; das Modell sagt `false` (nicht gesperrt). Für die Gegenrichtung ließe sich VwGH 95/08/0240 anführen („der fristauslösende Tag einzubeziehen“ bei Dauerzuständen), ebenfalls in `Grundlagen/Lebensalter.lean`. Vorschlag: beide Lesarten nennen und `erwerbssperre_grenze` als Ergebnis der gewählten Lesart ausweisen, oder die Sperre am Jahrestag `offen` lassen.

**Fund 8: Angaben zu zwei BVwG-Entscheidungen ungenau, Materialien ungenutzt.**
* `ZDG/Freiwilligendienst.lean:63-66`: „Das Zertifikat über ein elfmonatiges Sozialjahr wurde erst mit der Beschwerde vorgelegt“ passt auf W221 2237641-1, nicht auf W136 2237673-1. Dort dauerte das Sozialjahr zehn Monate („vom 01.07.2018 bis zum 30.04.2019“), und das Zertifikat ging per E-Mail vom 23. 11. 2020 an die Behörde, nach dem Bescheid, aber vor der Beschwerde.
* `ZDG/Freiwilligendienst.lean:85-86` (Spannung, „Ebenso BVwG W221 2238826-1“) und `Faelle/Freiwilligenjahr.lean:35-37`: W221 2238826-1 stützt das „zu vertreten“ auch darauf, dass der Beschwerdeführer das Sozialjahr „sodann freiwillig“ beendete, obwohl er „in Krankenstand hätte gehen können“ („Eine vorzeitige Beendigung des Freiwilligen Sozialjahres war daher nicht zwingend notwendig“). Gegen W208 2251847-1 (plötzliche schwere Erkrankung) steht sie damit weniger scharf als W213 2232298-1. Ein Halbsatz dazu genügt.
* Die Spannung könnte die Materialien selbst anführen, die beide Seiten zitieren (2406 BlgNR XXIV. GP, S 14: „Dies wird insbesondere auf jene Fälle zutreffen, in denen es zur Beendigung aus Gründen, die in der Sphäre des Rechtsträgers gelegen sind, gekommen ist.“). Vor dem Zitieren an der Quelle (parlament.gv.at) nachlesen.

**Fund 9: Spannungstitel als Frage statt als Aussage.**
`ZDG/Freiwilligendienst.lean:75` („Ob eine Krankheit, die den Freiwilligendienst beendet, „zu vertreten“ ist“). AGENTS.md 4.8 verlangt einen „Titel als Aussage“, etwa „Das BVwG beurteilt verschieden, ob eine Krankheit den Abbruch „zu vertreten“ macht“.

**Fund 10: Fassung von § 46 FreiwG im Kopf von `FreiwG/Dienste.lean`.**
`FreiwG/Dienste.lean:9-10`: „§ 46 (`NOR40280200`), alle anderen ab 1. 9. 2023“. Die Fassung `NOR40280200` ist die nach dem Budgetbegleitgesetz 2027-2028, BGBl. I Nr. 62/2026 (§ 46 Abs 18: „§ 4 Abs. 4 … tritt mit 1. Oktober 2026 in Kraft“). Inhaltlich ohne Folge, die Angabe sollte aber stimmen.

**Fund 11: Widerruf nach § 8 Abs 5 Z 4: Lesart nicht gekennzeichnet.**
`FreiwG/Traeger.lean:195-197` (`widerrufZ4`), Befund `:71-72`. „für ein Einsatzjahr bei mindestens zwei verschiedenen Einsatzstellen die Beschäftigung von zumindest drei der … Teilnehmenden“ liest das Modell als „insgesamt drei, verteilt auf mindestens zwei Stellen“. Das ist die naheliegende Lesart. Möglich ist aber auch „bei jeder von zwei Stellen mindestens drei“, und die Lesart ist nicht als solche gekennzeichnet. Vorschlag: im Abschnitt `## Lesarten` nennen.

**Fund 12: § 14 FreiwG: die Tatfrage Alter steckt in der Wertung „unterliegt dem KJBG“.**
`FreiwG/Sozialjahr.lean:357-361` (`verstoss14`). Ob jemand dem KJBG unterliegt, hängt zuerst am Alter (Jugendliche bis 18, eine Tatsache). Erst darunter ist es eine Wertung. Bei einem 25-Jährigen mit 2 000 Minuten Freizeit liefert das Modell `offen`, wenn die Wertung nicht gesetzt ist (`#eval verstoss14 .offen 2000`). AGENTS.md 3.2 verlangt, Tat- und Rechtsfrage getrennt zu führen. Vorschlag: Alter als Tatsache aufnehmen; ab 18 steht „unterliegt nicht“ fest.

**Fund 13: Doppelte Verneinung in einer Frage.**
`Fragen/Freiwilligendienst.lean:25-26`: „Werde ich dann nicht zum Zivildienst herangezogen? **Antwort:** Nein.“ Das „Nein“ lässt sich als „Sie werden nicht herangezogen“ missverstehen. Vorschlag: „Ersetzt das den Zivildienst?“ – „Nein.“

**Fund 14: Kleine Lücken in „Nicht modelliert“ und `stand.json`.**
* `FreiwG/Sozialjahr.lean`: Dass die Einsatzstelle „von einem anerkannten Träger (§ 8) zugewiesen“ sein muss (§ 7 Satz 1), steht weder in `Bewerbung.tatsachen` noch unter `## Nicht modelliert`. `FreiwG/Dienste.lean`: § 2 Abs 2 Satz 2 („Als freiwilliges Engagement gelten auch Maßnahmen zur persönlichen und fachlichen Aus- und Fortbildung …“) ebenso nicht.
* `stand.json`: Die Köpfe nennen die Abfrage `"FreiwG §6"` beim BVwG (2 Treffer, gelesen). In `judikatur` stehen aber nur `"FreiwG §7"` und `"FreiwG §12"` (BVwG), daher würde `ris.py stand` neue Entscheidungen zu § 6 nicht melden.

**Fund 15: `restdienst` hat einen Offen-Ausgang (`none`), aber keinen Monotonie-Satz.**
`ZDG/Freiwilligendienst.lean:222-230`. Der Satz, dass ein bestimmtes Ergebnis (`some r`) beim Entscheiden der Wertung `nichtZuVertreten` gleich bleibt, fehlt. `Option Nat` ist kein neuer Fach-Ergebnistyp, die Regel aus AGENTS.md 3.2 (Schnittstelle) ist also nicht zwingend. Ein kurzer Satz `restdienst d ⟨m, .offen⟩ = some r → ∀ w, restdienst d ⟨m, w⟩ = some r` würde den Offen-Ausgang aber absichern.

## Geprüft ohne Fund

* Achse 1, alle Definitionen gegen den Wortlaut: `dauerZulaessig` („sechs bis zwölf“, beide eingeschlossen), `wochenzeitZulaessig` („nicht mehr als“: `≤`), `alterW`/`alterWBis2023` („nach Vollendung des 17.“: `17 ≤`; alt „nach Vollendung des 16.“), `ausbildungW`, `taschengeldZulaessig`/`taschengeldZulaessigBis2023` (ganzzahlige Kreuzmultiplikation, keine Rundung), `freistellungstage` (Aufrundung nach Satz 3 richtig, Anteilsrechnung als Lesart gekennzeichnet; Satz 2 lautet auch in der Fassung 2023 gleich verstümmelt), `freizeitGenuegt` („mindestens“: `≤`), `mindestEinsatzstellen`, `zahlenErfuellt` (§ 27 Z 8 „abweichend von § 8 Abs. 1 Z 2“, Lesart gekennzeichnet), `zuwendungMoeglich` (Lesart gekennzeichnet), `ortZulaessig`/`freifahrt` (§ 7, § 27 Z 1 und 2, § 13a Abs 1), `untergrenzeProzent` (§ 27 Z 7 nur „sofern die Einsatzstelle im Ausland liegt“), `nichtHeranzuziehenAbs1`/`befreit` (28 und 30 Jahre, Lesart wie `ZDG.Dauer`), `anrechenbar` („soweit sie zwei Monate übersteigt“: `m - 2`), `litL` („volljährig“, „das 24. Lebensjahr noch nicht vollendet“).
* Ehrliche Ergebnistypen: `Engagement.liegtVor`, `Bewerbung.teilnahme`, `Antrag.anerkennung`, `Widerrufslage.widerruf`, `verstoss14` führen `offen` durch; `restdienst` liefert `none`, nie eine erfundene Zahl. „Feststehend schlägt offen“ ist in `entgelt_schliesst_aus`, `tatsache_fehlt_dann_nein`, `zahl_fehlt_dann_nein`, `zwei_monate_zaehlen_nie` und `verstoss14_ausgaenge` bewiesen.
* Nicht-Leerheit: Jeder Ausgang jeder Entscheidungsfunktion wird in einem Beispiel erreicht (`ja`, `nein`, `offen` bzw. `some`/`none`).
* Achse 2: Alle übrigen Docstrings, Befunde, Fragen und der Fall stimmen in Richtung, Quantor und Zahl mit dem Lean-Satz überein. `abs2_ohne_zuweisungsbescheid` ist als *ausgewiesen* gekennzeichnet. `ehrenamtBeispiel` nimmt den Zweck ausdrücklich als Annahme des Beispiels.
* Entscheidungen: Alle zitierten sind solche des BVwG, und die Köpfe sagen das („nicht höchstgerichtlich“). W208 2251847-1 ist richtig als nicht tragend bezeichnet (Zurückverweisung wegen fehlender Ermittlungen zur Dienstfähigkeit). W213 2194699-1 betrifft ein Sozialjahr von 2011, also vor dem FreiwG; „vor der Anerkennung des Trägers“ trifft das. W108 2353428-1 (Umweltschutzjahr, Wohnkostenbeihilfe nach dem HGG) ist richtig wiedergegeben.
* Integration: `AustrianLawLean.lean` importiert alle sieben Module, `site/module.md` nennt nur vorhandene Sätze, `THEMA_GESETZ` und `FRAGEN_GRUPPE` in `site/build.py` sind ergänzt, `stand.json` führt die historischen Fassungen unter `historisch` mit `notiz`.

## Erledigung

| Fund | Klasse | Erledigung |
|---|---|---|
| 1 | 1 | Docstring von `restdienst_monoton` berichtigt: „wird … nie länger“. |
| 2 | 2 | `ZDG/Freiwilligendienst.lean`: neuer Typ `Vorlage` (vor dem Bescheid, im Beschwerdeverfahren, sonst danach), `Vereinbarung.wirkt` liefert jetzt eine `Wertung` (im Beschwerdeverfahren `offen`), die beiden Lesarten stehen als `Vereinbarung.wirktNach` mit `Lesart.w122` und `Lesart.w221`; `wirkt_offen_gdw` (offen genau bei verschiedenen Lesarten) und `beschwerdeverfahren_lesarten`. Neue Spannung „Art: Gerichte“ mit W122 2229237-1 gegen W221 2237796-1; der „ebenso“-Satz im Kopf eingeschränkt; `zehn_monate_grenze`, `abs1_grenze_28`, die Frage und der Fall angepasst. Die Zeile in `site/befunde.md` spricht von einer Vorlage vor dem Zuweisungsbescheid (nach beiden Lesarten wirksam) und nennt die Spannung. |
| 3 | 3 | `ehrenamt_keine_besondere_form` als *ausgewiesen* gekennzeichnet (Docstring und Befund), Quelle bleibt im Kopf. |
| 4 | 3 | Neuer Satz `jeder_monat_ueber_zwei` (für alle `m ≥ 2`: ein Monat mehr kürzt den Restdienst um genau einen, `Nat`-Abzug); Befund auf diesen Satz gestützt. |
| 5 | 3 | Lesart „Gedenkdienst im Inland“ im Kopf des ZDG-Moduls gekennzeichnet (gleich wie im FLAG-Modul), Docstring von `Vereinbarung.dienst` angepasst. |
| 6 | 3 | Überschrift des FLAG-Befunds auf „als die Dienste des FreiwG und als § 12c Abs 1 Z 1 ZDG“ eingeschränkt. |
| 7 | 4 | Beide Zählungen modelliert (`erwerbssperre`, `erwerbssperre902`), am Jahrestag ist die Sperre `offen` (`keineSperreW`, in `Bewerbung.teilnahme`); `erwerbssperre_grenze` ersetzt durch `erwerbssperre_lesarten` (31. 8. gesperrt, 1. 9. offen, 2. 9. frei). Zweck der Regel aus den Materialien (ErläutRV 2085 BlgNR 27. GP, an der Quelle gelesen) ergänzt. |
| 8 | 4 | W136 2237673-1 richtig wiedergegeben (Sozialjahr 1. 7. 2018 bis 30. 4. 2019, Zertifikat nach dem Bescheid), elfmonatig nur bei W221 2237641-1; bei W221 2238826-1 ergänzt, dass der Beschwerdeführer selbst beendete, obwohl Krankenstand möglich war; im Fall nur noch W213 2232298-1 als Gegenstimme. Die Materialien zu § 12c stehen in der Spannung als „wiedergegeben in BVwG W213 2232298-1, nicht an der Quelle gelesen“. |
| 9 | 4 | Beide Spannungstitel als Aussagen formuliert. |
| 10 | 4 | Kopf von `FreiwG/Dienste.lean`: § 46 in der Fassung BGBl. I Nr. 62/2026, ab 30. 7. 2026. |
| 11 | 4 | Lesart zu § 8 Abs 5 Z 4 im Abschnitt „Lesarten“ von `FreiwG/Traeger.lean` gekennzeichnet, mit der strengeren Gegenlesart. |
| 12 | 4 | `kjbgW`: ab 18 Jahren steht fest, dass das KJBG nicht gilt (§ 3 KJBG, `NOR12113234`, zitiert); `verstoss14` nimmt das Alter als Tatsache; `verstoss14_ausgaenge` deckt 25, 18 und 17 Jahre ab. |
| 13 | 4 | Frage umformuliert: „Ersetzt ein Freiwilliges Sozialjahr von neun Monaten den Zivildienst?“ |
| 14 | 4 | Zuweisung durch einen anerkannten Träger (§ 7 Satz 1) und § 2 Abs 2 Satz 2 unter „Nicht modelliert“; `FreiwG §6` beim BVwG in `stand.json` (`judikatur`). |
| 15 | 4 | Neuer Satz `restdienst_offen_bestimmt`. |

Zusätzlich: Die Materialien zu § 13 (ErläutRV 1634 BlgNR 24. GP, zu § 13: „Bei einer Dauer des Freiwilligen
Sozialjahres von weniger als 12 Monaten besteht ein aliquoter Anspruch.“) stützen die anteilige Freistellung; sie sind
im Kopf von `FreiwG/Sozialjahr.lean` zitiert, die Anteilsrechnung bleibt als Lesart gekennzeichnet. Danach das ganze
Gate erneut: bestanden.
