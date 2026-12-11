# Semantisches Review vom 11. Dezember 2026: BSVG, Sprungstellen des Versicherungswertes und Gesetzesbeschluss zu § 24 Abs 6

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und `PAKET.md` („Was du lieferst“, „Häufige Fehler“). Gegenstand: Commit `d065cbc` („BSVG: Sprungstellen für jeden Einheitswert, Gesetzesbeschluss Abs 6“), also `git diff upstream/main..d065cbc`, mit drei Dateien, die vollständig gelesen wurden, nicht nur im Diff:

* `AustrianLawLean/BSVG/Beitragsgrundlage.lean` (+225/−10: Rechtsprechung Ro 2014/08/0036, `vwSumme`, `satzBei`, `summe_schritt`, `grenzbetrag`, `grenzbetrag_satz`, `grenzbetrag_2026`, `grenzbetrag_hoechst_in_stufe2`, `bgl_monoton`, `mindest_genau`, `uv_mindest_genau`, `hoechst_genau`)
* `AustrianLawLean/BSVG/Beitrag.lean` (+166: Spannung mit Materialien, `eigenleistung2026_grenzen`, `anhebung2027_allgemein`, `aufschub2026_haelfte_allgemein`, `aufschub2027_luecke_allgemein`, `entfall`, `entfall_materialien`, `pvPerson2027Beschluss`, `beschluss_schliesst_luecke`)
* `AustrianLawLean/Fragen/Bauernbeitraege.lean` (neu, vier Fragen)

Keine Datei außer diesem Bericht wurde geändert. Kein `sorry`, `axiom` oder `native_decide` in den drei Dateien.

## Gesamturteil: übernehmen mit Korrekturen

Die Rechnung stimmt. Jede Zahl in Docstrings, Befunden und Fragen ist von Hand nachgerechnet (siehe unten), und jede Ungleichung wurde in Worte übersetzt und in beide Richtungen geprüft: keine verdrehte Richtung, keine falsche Rundung. Alle Normzitate, das Rechtssatzzitat und die Zitate aus den Materialien stimmen wörtlich. Die Grenzen (Mindestgrundlage 2 100 bzw. 4 100 Euro Einheitswert, Höchstgrundlage 87 900 Euro, Stufen des Hundertsatzes) sind für jeden Einheitswert auf beiden Seiten bewiesen. Die Spannungsart wurde zu Recht von „Novelle“ auf „Materialien“ umgestellt: In `site/build.py` bedeutet „Novelle“ „Rechtsprechung zu einer früheren Fassung“.

Mängel gibt es nur bei zwei Behauptungen, die weiter reichen als ihre Sätze: die Obergrenze der Anhebung 2027 (gemessen an der Höchstbeitragsgrundlage 2026, obwohl die Bibliothek selbst für 2027 eine höhere beweist) und die Frage „nie mehr als 2 000 Euro“ (sie übersieht den Zusatzbeitrag für Angehörige nach § 24b BSVG). Dazu kommen vier kleinere Unschärfen.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 4.

## Werkzeuge und Quellen

* **RIS über das Fleet-Gate** (`ris_gate.py tools/ris.py …`), sechs Abfragen:
  * § 24 BSVG mit Stichtag 2. 1. 2027 (`NOR40280824`): Abs 1, 2, 3, 5 und 6 (Z 1 und 2, 9,36 % und 7,64 %) stimmen wörtlich mit dem Kopf von `Beitrag.lean` überein. Die Angabe „§ 24 mit Stichtag 2. 1. 2027: noch 9,36 und 7,64 Prozent“ ist bestätigt.
  * § 23 BSVG (geltend): Abs 2 (Hundertsätze, „auf Cent zu runden“), Abs 3 (einschließlich der Verdoppelung „land(forst)land(forst)wirtschaftlichen“, die so im RIS steht), Abs 4a Z 2 und Abs 10 lit a stimmen wörtlich.
  * `judikatur "BSVG §30" --gericht Vwgh --suchworte "Beitragsgrundlagenoption" --text`: 1 Treffer, Ro 2014/08/0036 J01. Das Zitat im Kopf von `Beitragsgrundlage.lean` ist wörtlich richtig, auch das ECLI.
  * Zwei weitere Suchen nach dem Entscheidungstext von Ro 2014/08/0036 (`"BSVG §30"` mit Suchwort „Option“, und eine freie Suche ohne Norm): je 0 Treffer.
  * § 25 und § 24b BSVG (für Fund 2 und Fund 4).
* **Materialien** (parlament.gv.at, mit `pdftotext -layout`):
  * Erläuterungen RV 592 d.B. (`fname_1771075.pdf`): Das Zitat „Es ist daher der Beitragsteil … reduziert werden“ und die Tabellenzeile „§ 24 Abs. 2 Z 1 BSVG: 17% 7,64% 9,36%“ samt Spaltenköpfen sind wörtlich richtig; die Fundstelle stimmt nicht ganz (Fund 3).
  * Initiativantrag 1166/A (`fname_1790516.pdf`): eingebracht am 18. 11. 2026, Begründung wörtlich richtig. Der Antrag fügte noch einen „§ 423“ an, der Ausschuss machte daraus „§ 424“.
  * 815 d.B., Gesetzestext (`fname_1794029.pdf`): Novellierungsanordnung wörtlich richtig, ebenso „§ 424. … BGBI. I Nr. xxx/2026 tritt mit 1. Jänner 2027 in Kraft.“ („BGBI.“ steht so im Dokument).
  * Parlamentsseite zu 1166/A: Status „Beschlossen“, „10.12.2026 Auf der Tagesordnung der 110. Sitzung des Nationalrates“, Abänderungsantrag 68/AAA im Ausschuss am 7. 12. 2026. Ein Abänderungsantrag im Plenum ist nicht vermerkt.
* **Lean:**
  * `Fragen/Bauernbeitraege.lean` direkt kompiliert (`lake env lean -M 2048`): fehlerfrei.
  * Testdatei `paket/tmp-review/BsvgReview.lean` mit den Gegenbeispielen aus Fund 1 und 2, mit `decide` bewiesen: `beitrag 826000 pvSelbst2027 - beitrag 826000 pvSelbst2026 = 3304`, `GSVG.Beitragsgrundlage.hbgMonat2027 1000 = 826000`, Lücke nach Wortlaut bei 8 260 Euro = 3304, `selbst pvSelbst2026 808500 + beitrag 808500 340 = 219912`.
* **Nachgerechnet** (Python, gleiche Ganzzahlformeln):
  * Versicherungswerte: 5 000 → 1 331,65, 10 000 → 2 739,13, 40 000 → 6 004,83, 60 000 → 6 902,22, 2 000/2 099 → 532,66, 2 100 → 559,29, 4 099 → 1 065,32, 4 100 → 1 091,95, 87 800/87 899 → 8 084,80, 87 900 → 8 089,06 Euro.
  * Grenzbeträge je Stufe über alle Einheitswerte bis 200 000 Euro: genau die Paare {2663, 2664}, {2959, 2960}, {2404, 2405}, {1664, 1665}, {1350, 1351}, {998, 999}, {739, 740}, {554, 555}, {425, 426}. Dazu 4 900 → 26,63, 5 000 → 29,59, 6 000 → 29,60, 8 700 → 24,05 Euro.
  * Beiträge: 131,16 / 1 924,23 / 32,34 / 20,73 / 153,62 / 186,26 / 465,65 / 52,04 Euro; 383,20 und 312,80 Euro; 774,54 + 632,25 = 1 406,79 Euro.
  * `entfall`: 1 850 → 832, 1 700 → 764, 2 000 → 899, 1 740 → 782 Basispunkte. Abgerundet statt kaufmännisch gäbe 1 850 × 0,44956 = 831,7 nur 8,31 % statt 8,32 %; die Tabelle der Erläuterungen schließt das Abrunden also aus, und die Annahme „kaufmännisch“ ist mit ihr verträglich.
  * Verhältnis der Hundertsätze Z 2 zu Z 1, Gesetz und 2026: beide 1,99631.

## Funde

Schwere: **Klasse 1** (verdrehte Ungleichung/Rundung), **Klasse 2** (direkter sachlicher Widerspruch), **Klasse 3** (überzogene Behauptung, nicht mitbewiesener Teil, übersehene Ausnahme), **Klasse 4** (kleinere Unschärfen).

### Klasse 1

Keine. Geprüft wurden:

* `vw_monoton` und `bgl_monoton`: „steigt nie, wenn der Einheitswert sinkt“ entspricht `a ≤ b → f a ≤ f b`.
* `grenzbetrag_satz`: abgerundet oder einen Cent mehr. Die Einheit stimmt: Hundertsatz in 10⁻⁵ %, mal 100 Euro, ergibt `r/1000` Cent.
* `grenzbetrag_hoechst_in_stufe2`: Zusammen mit den Untergrenzen aus `grenzbetrag_2026` trägt es „steigt zuerst und fällt dann“.
* `beschluss_schliesst_luecke`: Der dritte Teil `(pvPerson2027 true b).selbst ≤ (pvPerson2027Beschluss true b).selbst` heißt „nach dem Beschluss nie weniger“, wie im Docstring.
* `aufschub2027_luecke_allgemein` (Toleranz zwei Cent bei drei gerundeten Summanden gegen einen) und `anhebung2027_allgemein` (ein Cent).

### Klasse 2

Keine.

### Klasse 3

**Fund 1: Die Anhebung 2027 kostet nicht „höchstens 32,34 Euro im Monat“. Die Obergrenze ist an der Höchstbeitragsgrundlage 2026 gemessen, die Bibliothek beweist aber für 2027 eine höhere.**

Betroffene Stellen:
* `AustrianLawLean/BSVG/Beitrag.lean:121–123` (Befund „Die Anhebung 2027 kostet höchstens 32,34 Euro im Monat (`anhebung2027_allgemein`)“, mit dem Zusatz „die von 2027 ist nicht kundgemacht“)
* Docstring `anhebung2027_allgemein`, Zeile 344–347
* Docstring `aufschub2027_luecke_allgemein`, Zeile 367–370 („An der Höchstbeitragsgrundlage 2026 … bleiben 32,34 Euro im Monat ungedeckt“)
* außerhalb des Commits im Arbeitsbaum `site/befunde.md` (neue Zeile: „`aufschub2027_luecke_allgemein`, bis 32,34 Euro im Monat“)

Was der Satz beweist: `b ≤ GSVG.Beitragsgrundlage.hbgMonat2026 → beitrag b pvSelbst2027 - beitrag b pvSelbst2026 ≤ 3234`. Die Annahme `b ≤ 8 085 Euro` ist die Höchstbeitragsgrundlage **2026**. Die Erhöhung auf 17,4 % gilt aber erst **2027**, und für 2027 beweist `GSVG.Beitragsgrundlage.hbgMonat2027_mindestens`: `1000 ≤ az → 826000 ≤ hbgMonat2027 az`. Bei jeder Aufwertungszahl ab 1,000 darf die Beitragsgrundlage 2027 also mindestens 8 260 Euro erreichen.

Gegenbeispiel (in der Testdatei mit `decide` bewiesen): Bei 8 260 Euro Beitragsgrundlage kostet die Anhebung 33,04 Euro (`beitrag 826000 1740 - beitrag 826000 1700 = 3304`), und nach dem Wortlaut bleiben im Fall des Abs 6 33,04 Euro ungedeckt. Die Überschrift „höchstens 32,34 Euro“ stimmt für 2027 nicht. Der Zusatz „nicht kundgemacht“ verdeckt, dass die Untergrenze 8 260 Euro im Modell schon bewiesen ist.

Vorschlag: Überschrift und Text auf „bis zur Höchstbeitragsgrundlage 2026 (8 085 Euro) höchstens 32,34 Euro; 2027 liegt die Höchstbeitragsgrundlage bei mindestens 8 260 Euro (`GSVG.Beitragsgrundlage.hbgMonat2027_mindestens`), dort sind es 33,04 Euro“ ändern. Oder den Satz mit `hbgMonat2027 az` und Annahme `1000 ≤ az` als untere Schranke formulieren (etwa `3304 ≤ beitrag (hbgMonat2027 az) 1740 - beitrag (hbgMonat2027 az) 1700`). `site/befunde.md` entsprechend anpassen.

**Fund 2: Die Frage `frage_hoechstens` („nie mehr als 2 000 Euro in Kranken- und Pensionsversicherung“) und der Befund `eigenleistung2026_grenzen` übersehen den Zusatzbeitrag für Angehörige (§ 24b BSVG).**

Betroffene Stellen:
* `AustrianLawLean/Fragen/Bauernbeitraege.lean:44–51`: „Kann ein Betriebsführer ohne Option 2026 in der Kranken- und Pensionsversicherung zusammen mehr als 2 000 Euro im Monat zahlen …? **Antwort:** Nein … höchstens 1 924,23 Euro“
* `AustrianLawLean/BSVG/Beitrag.lean:117–120` (Befund „Ohne Option zahlt ein Betriebsführer 2026 in der Kranken- und Pensionsversicherung zusammen … höchstens 1 924,23 Euro“) und Docstring Zeile 320–322

Was der Satz beweist: nur `selbst pvSelbst2026 (bgl …) ≤ 192423`, also die Summe aus 6,8 % und 17 % der Beitragsgrundlage. Die Frage fragt aber allgemein, was der Betriebsführer in der Krankenversicherung zahlt.

§ 24b Abs 1 BSVG (`NOR40211466`, im RIS gelesen): „Für Angehörige (§ 78) ist ein Zusatzbeitrag im Ausmaß von 3,4% der für den Versicherten (die Versicherte) heranzuziehenden Beitragsgrundlage (Pension) zu leisten … Der Zusatzbeitrag entfällt zur Gänze auf den (die) Versicherte(n).“ Abs 2: „Alle für die Beiträge zur Pflichtversicherung in der Krankenversicherung geltenden Rechtsvorschriften sind … auf den Zusatzbeitrag nach Abs. 1 anzuwenden.“

Gegenbeispiel: Ein Betriebsführer an der Höchstbeitragsgrundlage 2026 mit einem mitversicherten Angehörigen, für den keine Ausnahme nach § 24b Abs 3 greift (etwa keine Kindererziehung, kein Pflegegeld ab Stufe 3). Er zahlt 1 924,23 + 274,89 = 2 199,12 Euro im Monat in Kranken- und Pensionsversicherung (`selbst pvSelbst2026 808500 + beitrag 808500 340 = 219912`, in der Testdatei bewiesen). Die Antwort „Nein“ gilt also nur ohne Zusatzbeitrag. Das Modell führt ihn unter „Nicht modelliert“, die Frage nennt diese Einschränkung aber nicht.

Vorschlag: Frage und Befund ausdrücklich auf „ohne Zusatzbeitrag für Angehörige (§ 24b)“ beschränken oder nur nach den Beiträgen nach § 24 Abs 1 Z 1 und Abs 2 Z 1 fragen.

### Klasse 4

**Fund 3: Falsche Fundstelle des Zitats aus den Erläuterungen.** `AustrianLawLean/BSVG/Beitrag.lean:77–78` nennt „Erläuterungen zur Regierungsvorlage 592 d.B. XXVIII. GP („Arbeiten im Alter“, Allgemeiner Teil, … S. 2 f.)“. Das zitierte Stück steht nicht im Allgemeinen Teil (S. 1–2: Regierungsprogramm, Aktivitätsfreibetrag, BMSVG). Es steht im **Besonderen Teil, „Zu Artikel 1 (Änderung des Allgemeinen Sozialversicherungsgesetzes)“, „Zu Z 1 und 3 (§§ 51 Abs. 7 sowie 248c samt Überschrift ASVG)“**, S. 2 f. Zu Art. 3 (BSVG), „Zu Z 1 und 2 (§§ 24 Abs. 6 sowie 134 …)“, S. 3, steht nur: „Siehe die Begründung zu Art. 1 Z 1 und 3“. Der Wortlaut des Zitats ist richtig. Vorschlag: „Besonderer Teil, zu Art. 1 Z 1 und 3, auf den die Erläuterungen zu Art. 3 Z 1 und 2 verweisen, S. 2 f.“

**Fund 4: Falscher Paragraph für den Zusatzbeitrag für Angehörige.** `AustrianLawLean/BSVG/Beitrag.lean:150–151` („Nicht modelliert: … Zusatzbeitrag für Angehörige (§ 25)“). § 25 BSVG (`NOR40125262`) regelt die „Beiträge zur Krankenversicherung während der Leistung des Präsenz- oder Ausbildungsdienstes“ (dort zahlt der Bund einen Pauschalbetrag). Der Zusatzbeitrag für Angehörige steht in **§ 24b** (`NOR40211466`). Das stand schon vor diesem Commit so, gehört aber zu Fund 2.

**Fund 5: „Bis 5 000 Euro“ und „zwischen 5 000 und 8 700 Euro“ überlappen bei 5 000 Euro.** `AustrianLawLean/BSVG/Beitragsgrundlage.lean:124–126` (Befund „Die Grenzbelastung …“). Der Text sagt: „bis 5 000 Euro um 26,63 bis 26,64 Euro, zwischen 5 000 und 8 700 Euro um 29,59 bis 29,60 Euro“. `grenzbetrag_2026` beweist den ersten Bereich für `ew < 5000`. Bei genau 5 000 Euro beträgt der Schritt 29,59 Euro (Beispiel Zeile 519: `grenzbetrag hundertsaetze2026 5000 = 2959`), nicht 26,63 bis 26,64. Der Docstring von `grenzbetrag_2026` erklärt das („Die Grenzen der Stufen beziehen sich auf den Einheitswert vor dem Schritt“), der Befund im Kopf nicht. Dasselbe gilt für „bis 10 900“ usw. im Docstring (Zeile 459–462); dort heißt „bis“ jeweils „unter“. Vorschlag: „unter 5 000 Euro“, „von 5 000 bis unter 8 700 Euro“ usw.

**Fund 6: Die Frage `frage_grenzbetrag` fragt nach der Beitragsgrundlage, der Satz rechnet den Versicherungswert.** `AustrianLawLean/Fragen/Bauernbeitraege.lean:30–39`. Die Frage lautet „Steigt unsere monatliche **Beitragsgrundlage** 2026 stärker …“. Der Satz beweist Aussagen über `grenzbetrag`, also den **Versicherungswert** vor Mindest- und Höchstgrenze. Die Antwort sagt das zwar („steigt der Versicherungswert“, „vor Mindest- und Höchstgrenze“). Dass in der Kranken- und Pensionsversicherung bei 4 000 und 6 000 Euro die Beitragsgrundlage gleich dem Versicherungswert ist, ist aber nicht mitbewiesen; es folgt erst aus `mindest_genau` und `hoechst_genau`. In der Unfallversicherung stimmen die beiden Größen nicht überein: Von 4 000 auf 4 100 Euro Einheitswert steigt die Beitragsgrundlage nur um 0,74 Euro (von der Mindestgrundlage 1 091,21 auf 1 091,95 Euro), weil der Versicherungswert bei 4 000 Euro (1 065,32 Euro) unter der Mindestgrundlage liegt. Die Antwort „Ja“ bleibt richtig, die Begriffe passen aber nicht zusammen. Vorschlag: nach dem Versicherungswert fragen oder die Gleichheit `bgl … = versicherungswert …` für 4 000/4 100 und 6 000/6 100 als weiteren Teil des Satzes aufnehmen.

## Hinweise (keine Funde)

* **Integration nicht im Commit.** Im Commit `d065cbc` importiert `AustrianLawLean.lean` die neue Datei `Fragen/Bauernbeitraege.lean` nicht. Auch der Eintrag `"Bauernbeitraege": 2` in `FRAGEN_GRUPPE` (`site/build.py`) und die Zeilen in `site/module.md`, `site/befunde.md` und `stand.json` fehlen dort. Sie liegen nur unversioniert im Arbeitsbaum. Ohne sie baut `lake build AustrianLawLean` die Fragen nicht, und die Webseite zeigt sie nicht. Beim Commit mitnehmen (und `site/befunde.md` nach Fund 1 anpassen).
* **Entscheidungstext Ro 2014/08/0036 nicht gelesen.** Der Rechtssatz führt als Normen „BSVG §23 Abs10; §23 Abs1a; §30 Abs1“. Das ist genau die Frage der Annahme 4 in `Beitrag.lean`: welche Mindestgrundlage bei Option für den Betriebsbeitrag gilt. Der Kopf sagt richtig: „sagt der Rechtssatz nicht“. Nach `AGENTS.md` 4.7 sollte vor einem Issue zu Annahme 4 aber der Entscheidungstext gelesen werden; der Sachverhalt steht oft nur dort. Meine zwei Suchen über `ris.py` fanden ihn nicht (siehe Werkzeuge).
* **Gesetzesbeschluss.** Laut Parlamentsseite ist der Beschluss gefasst, im Plenum ist kein Abänderungsantrag vermerkt. Der Bundesrat und die Kundmachung stehen aus. Das Modell trennt richtig zwischen `pvPerson2027` (Wortlaut im RIS) und `pvPerson2027Beschluss`, und Frage 4 nennt den offenen Stand.
* **Lesart der Stufen (Annahme 2).** Sie ist im Kopf, in `satzBei`, in `summe_schritt`, im Befund und in Frage 2 als Lesart ausgewiesen. `vwRoh_summe` und `satzBei_2026` sind als „ausgewiesen“ markiert. Die Stufengrenzen sind beidseitig abgesichert: `grenzbetrag_2026` nennt die Grenzen als Zahlen, eine verschobene Grenze in `vwSumme` würde den Satz brechen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3, Anhebung 2027 „höchstens 32,34 Euro“) | Befund, Docstring von `anhebung2027_allgemein` und `site/befunde.md` nennen die Bedingung (bis zur Höchstbeitragsgrundlage 2026). Der Satz hat einen weiteren Teil: an der Untergrenze der Höchstbeitragsgrundlage 2027 (8 260 Euro, `GSVG.Beitragsgrundlage.hbgMonat2027_mindestens`) sind es 33,04 Euro. Der Docstring von `aufschub2027_luecke_allgemein` nennt schon ausdrücklich die Höchstbeitragsgrundlage 2026; `site/befunde.md` sagt es jetzt ebenso. |
| 2 (Klasse 3, Zusatzbeitrag für Angehörige) | § 24b BSVG im RIS nachgelesen (`NOR40211466`): 3,4 Prozent, „entfällt zur Gänze auf den (die) Versicherte(n)“. `frage_hoechstens` fragt jetzt nach Beiträgen nach § 24 Abs 1 und 2 ohne mitversicherte Angehörige und nennt den Zusatzbeitrag (bis 274,89 Euro, nicht modelliert); Befund und Docstring von `eigenleistung2026_grenzen` ebenso. |
| 3 (Klasse 4, „Allgemeiner Teil“) | Berichtigt: „Besonderer Teil, zu Art. 1 Z 1 und 3“ (im PDF nachgesehen). |
| 4 (Klasse 4, § 25 statt § 24b) | Berichtigt in „Nicht modelliert“ von `BSVG/Beitrag.lean`. |
| 5 (Klasse 4, „bis 5 000 Euro“) | Befund im Kopf und Docstring von `grenzbetrag_2026` sagen jetzt „unter 5 000 Euro“, „ab 5 000 und unter 8 700 Euro“ usw. |
| 6 (Klasse 4, Beitragsgrundlage statt Versicherungswert) | `frage_grenzbetrag` fragt jetzt nach dem Versicherungswert; die Antwort sagt, dass die Beitragsgrundlage nur zwischen Mindest- und Höchstgrundlage mitsteigt. |
| Hinweis Integration | Die gemeinsamen Dateien kommen wie vorgesehen im letzten Commit „Integration: bsvg-versicherungswert-grenzen“. |
| Hinweis Entscheidungstext Ro 2014/08/0036 | Gesucht über `ris.py judikatur --gericht Vwgh --suchworte "2014/08/0036"`: nur die Rechtssätze (Ro 2014/08/0036 J01 und Ra 2014/08/0036 L01), kein Entscheidungstext. Annahme 4 bleibt eine Lesart; im PR als offener Punkt genannt. |

Keine Rechtsauskunft. Siehe README.
