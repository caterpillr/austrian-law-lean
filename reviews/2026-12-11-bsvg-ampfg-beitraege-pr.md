# Review: BSVG-Beiträge und AMPFG-Staffel (PR-Prüfung)

**Datum:** 2026-12-11
**Reviewer:** ein zweites Modell (frische Gegenprüfung, nicht auf die beiden früheren Berichte gestützt)
**Gegenstand:** der ganze Beitrag gegenüber dem Hauptstrang: BSVG (Sprungstellen der Beitragsgrundlage für jeden Einheitswert, Grenzbetrag je Stufe, Beiträge für jede Beitragsgrundlage, Gesetzesbeschluss des Nationalrates vom 10. 12. 2026 zu § 24 Abs 6) und AMPFG (Sprungstellen der Staffel nach § 2a, Übergang nach § 11 Abs 6), dazu die Fragen und die geteilten Einträge.
**Dateien:** `AustrianLawLean/BSVG/Beitragsgrundlage.lean`, `AustrianLawLean/BSVG/Beitrag.lean`, `AustrianLawLean/Fragen/Bauernbeitraege.lean`, `AustrianLawLean/AMPFG/Arbeitslosenversicherung.lean`, `AustrianLawLean/Fragen/Arbeitslosenversicherung.lean`; geteilt: `AustrianLawLean.lean`, `stand.json`, `site/befunde.md`, `site/module.md`, `site/build.py`, `CORRECTIONS.md`; die zwei früheren Berichte unter `reviews/` wurden gelesen, das Urteil ist eigenes.
**Methode:** `.agents/skills/semantische-pruefung/SKILL.md`, dazu `AGENTS.md` Abschnitte 3 und 4 und `CONTRIBUTING.md`. Kein Lean-Aufruf (der Build lief anderswo); die Aussagen der Sätze wurden am Lean-Text gelesen und die Zahlen unabhängig nachgerechnet.

**Quellen:** zwischengespeicherte RIS-Normtexte (`NOR40225019`, `NOR40219099`, `NOR40280824`, `NOR40217519`, `NOR40272992`, `NOR40272993`, `NOR40227682`, `NOR40257466`, `NOR40280212`); VwGH Ro 2014/08/0036 (eine Abfrage, Rechtssatz im Wortlaut gelesen); 592 d.B., 815 d.B. und Initiativantrag 1166/A XXVIII. GP (die drei PDF der Parlamentsseite, mit `pdftotext` gelesen); Gegenstandsseiten zu 1166/A und zum Abänderungsantrag 68/AAA auf parlament.gv.at.

**Vorgehen im Einzelnen:**
1. `tools/zitate.py` über die drei Modul-Dateien: Alle Normzitate werden gefunden. Gemeldet werden 17 Zitate aus Entscheidungen und Materialien, die das Werkzeug nicht prüfen kann (bekannte Grenze). Davon selbst gegen die Quelle gelesen: der Rechtssatz Ro 2014/08/0036 (wörtlich richtig), die Erläuterungen 592 d.B. (Absatz „Es ist daher der Beitragsteil …“, Seite 2 f., und die Tabelle „GSVG 18,5 % / 8,32 % / 10,18 %; BSVG 17 % / 7,64 % / 9,36 %; FSVG 20 % / 8,99 % / 11,01 %“ wörtlich richtig), 815 d.B. (Austausch 9,36 → 9,58 und 7,64 → 7,82; § 424 mit In-Kraft-Treten 1. Jänner 2027, wörtlich richtig) und die Begründung zu 1166/A („In Summe ergibt dies … 17% …; … auf 17,4% … erhöht“, wörtlich richtig). Nicht erneut geprüft: die schon früher vorhandenen Zitate (VwGH Ro 2022/08/0008, Ra 2023/08/0141, Ra 2023/08/0148, Ro 2022/08/0014, Ra 2018/08/0197).
2. Jede Zahl der neuen Befunde, Sätze und Fragen nachgerechnet (Versicherungswert 2 000, 2 099/2 100, 4 099/4 100, 87 799/87 900 Euro; Grenzbeträge je Stufe; 131,16 und 1 924,23 Euro; 32,34 und 33,04 Euro; 44,956-Prozent-Regel mit 1 700, 1 740, 1 850, 2 000; die Randpunkte der Fallen 16,63 / 18,33 / 19,05 Euro; Beispiel 2027 mit 1 639,76 und 1 623,29 Euro). Alle stimmen.
3. Jede Ungleichung mit Zahlen in beide Richtungen gelesen (Abschnitt Klasse 1).
4. Die Stufenzuordnung (`satzBei`, `stufe`) gegen den Wortlaut geprüft: „bis 1 648 €“ ist `≤`, „über 1 648“ ist `<`; „für je weitere 100 € Einheitswert bei Einheitswerten von 5 100 € bis 8 700 €“ ordnet den Schritt von 5 000 auf 5 100 Euro dem Satz der Z 2 zu, den Schritt von 4 900 auf 5 000 Euro dem der Z 1 (`satzBei`: `x < 5000` ist Satz 1, ab `x = 5000` Satz 2). Das ist die im Kopf ausgewiesene Lesart (Annahme 2).
5. Kernlogik-Regeln (AGENTS 3.2): Keine neue `structure` mit `Bool := …`-Voreinstellung, keine `Wertung`, keine Projektion einer Wertung auf `Bool`; die neuen Eingaben (`abs6`, `dv`, `Grenzen`) sind Pflichtparameter. Kein Fund.
6. Dokumentnummern: Alle `NOR…` der drei Modulköpfe stehen in `stand.json` (neun Nummern, je mindestens einmal).

---

## Klasse 1: verdrehte Ungleichungen, Rundungsfehler

Keine Funde.

Geprüft (Auswahl):
- `vw_monoton`, `bgl_monoton`: „steigt nie, wenn der Einheitswert sinkt“ entspricht `a ≤ b → f a ≤ f b`. Richtig, schwach monoton, so auch gesagt.
- `mindest_genau`: 2 099 Euro Einheitswert → abgerundet 2 000 → 532,66 Euro, unter 551,10; 2 100 → 559,29 Euro, darüber. Beide Seiten bewiesen, Richtung stimmt. Ebenso `uv_mindest_genau` (1 065,32 / 1 091,95 Euro gegen 1 091,21) und `hoechst_genau` (8 084,80 / 8 089,06 Euro gegen 8 085). Die Abrundung auf volle 100 Euro (§ 23 Abs 3 letzter Satz) ist in den Grenzen berücksichtigt: Die Grenze liegt bei einem Vielfachen von 100, also stimmen „unter“ und „ab“ für jeden Einheitswert.
- `grenzbetrag_satz`: Satz in Hunderttausendsteln Prozent mal 100 Euro ergibt Cent mal 1 000; die Schranken `⌊s/1000⌋ ≤ g ≤ ⌊s/1000⌋ + 1` sind für die Rundung auf Cent je Versicherungswert richtig (zwei Rundungen, Unterschied höchstens ein Cent). `grenzbetrag_2026`: alle neun Bereiche gegen die Hundertsätze 2026 nachgerechnet.
- `anhebung2027_allgemein`: 8 085 Euro mal 17,4 % = 1 406,79 Euro, mal 17 % = 1 374,45 Euro, Unterschied 32,34 Euro; 8 260 Euro: 33,04 Euro. Die Obergrenze gilt, weil der Beitrag monoton ist.
- `beschluss_schliesst_luecke`: 9,58 + 7,82 = 17,40; die dritte Aussage (`pvPerson2027 … ≤ pvPerson2027Beschluss …`) deckt „nie weniger“ richtig ab.
- `sprung_weniger_uebrig`: Die Richtung `nachAlv (G+1) < nachAlv G` ist richtig herum; das Beispiel `sprung_beispiel_2027` zeigt 1 639,76 → 1 623,29 Euro. `falle_eins_2026`: untere Seite (`b < 101 g1` Cent: weniger übrig) und obere Seite (`b ≥ 102 g1` Cent: mindestens gleich viel) von Hand nachgeprüft. Innerhalb einer Stufe ist der Rest `b − ⌊b·r⌋` mit `r ≤ 1` schwach steigend; deshalb folgt aus den Randpunkten in `fallen_grundbetraege` (16,63 / 18,33 / 19,05 Euro), dass dazwischen überall weniger übrig bleibt. Der Docstring sagt zu Recht, dass geprüft sind nur die Randpunkte.
- `keine_sprungstelle_spaet`: bestehend ab 2032, neu ab 2029, passt zu den Tabellen des § 11 Abs 6 (bestehend Z 1 bis 2031, neu Z 1 bis 2028) unter der ausgewiesenen Lesart (7).

---

## Klasse 2: direkte sachliche Widersprüche

Keine Funde.

Geprüft: Die Hundertsätze und festen Beträge 2026 stimmen mit Art. 1 § 5 und § 6 der Verordnung überein; die Sätze 9,36 / 7,64 (RIS, ab 2027) und 9,58 / 7,82 (Beschlusstext) stimmen mit den Quellen; die Tabelle des § 11 Abs 6 AMPFG ist in `anteilDnUebergang` vollständig und richtig übertragen (bestehend Z 1: 0,5 bis 2,5 vH 2027 bis 2031, Z 2: 1,5 bis 2,5 vH 2027 bis 2029, Z 3: 2,5 vH 2027; neu Z 1: 1,0 und 2,0 vH, Z 2: 2,0 vH). Die Zuordnung „Art: Materialien“ in der Spannung zu § 24 Abs 6 BSVG ist durch die Erläuterungen und die Begründung des Initiativantrags gedeckt; die Sätze, die dem Beschluss und den Materialien zugeschrieben werden, stehen in deren Wortlaut (die Rechenregel 44,956 % ist ausdrücklich als Regel der Erläuterungen mit ihrem Wortlaut zitiert, die Rundungsart als Annahme gekennzeichnet).

---

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

Keine Funde.

Geprüft: Die Befunde „Für jeden Einheitswert“ (`grenzbetrag_2026`, `mindest_genau`, …) tragen echte Allquantoren; die Voraussetzungen der Sätze (`h0 : 5 ≤ g.g1`, strenge Ordnung der Grenzen, `hs`) stehen im Befundtext. Der Befund „Trotz der Sprünge steigt der Beitrag mit der Beitragsgrundlage“ nennt „für alle Grenzen und Jahre ab 2026“; der Satz gilt sogar für jedes Jahr (Jahre vor 2026 rechnet das Modell mit 2026 und sagt das im Docstring von `anteilDnJahr`). Die Voraussetzungen von `sprung_weniger_uebrig` sind erfüllbar (`sprung_beispiel_2027`, Fragen `frage_ein_cent_mehr`), also nicht leer.

---

## Klasse 4: kleinere Unschärfen

### F4.1 Der Beschlusstext ist dem Ausschussbericht entnommen, nicht einem Gesetzesbeschluss

- **Stelle:** `BSVG/Beitrag.lean`, Abschnitt `## Spannungen` (Zeilen 85 bis 92), `pvPerson2027Beschluss` und `frage_aufschub_beschluss` (`Fragen/Bauernbeitraege.lean`).
- **Befund:** Belegt ist: 1166/A wurde am 10. 12. 2026 in der 110. Sitzung in zweiter und dritter Lesung angenommen (Gegenstandsseite), und der Gesetzestext im Bericht 815 d.B. enthält 9,58 / 7,82 und § 424. Ein eigenes Dokument „Gesetzesbeschluss“ ist auf der Seite nicht verlinkt, und der Abänderungsantrag 68/AAA (laut Seite im Ausschuss beschlossen; Bericht: behebt ein redaktionelles Versehen bei der Paragraphennummer) liegt nur als Scan vor und wurde nicht gelesen. Dass das Plenum nichts mehr geändert hat, ist daher nicht belegt, sondern angenommen (wahrscheinlich richtig: Der Wortlaut in 815 d.B. trägt schon die berichtigte Nummer 424).
- **Vorschlag:** Im Spannungs-Eintrag einen Satz: „Der beschlossene Text ist dem Gesetzestext des Ausschussberichts 815 d.B. entnommen; ein Plenarantrag wurde nicht gesucht.“ Beim Kundmachen den RIS-Text gegen den Modelltext abgleichen.

### F4.2 `site/befunde.md`: alter Hinweis „Spannung der Art Novelle“

- **Stelle:** `site/befunde.md`, Eintrag „Ein Aufschub der Pension wird für Selbständige 2027 teurer …“ („eine Spannung der Art Novelle“); das Modul führt die Spannung jetzt mit `**Art:** Materialien`.
- **Vorschlag:** In diesem Eintrag „Novelle“ durch „Materialien“ ersetzen (der neue Eintrag darunter spricht schon von den Materialien).

### F4.3 Befund „Unfallversicherung: genau unter 4 100 Euro“ ohne den Zusatz „ohne Option“

- **Stelle:** `BSVG/Beitragsgrundlage.lean`, Befund „Die Grenzen genau, für jeden Einheitswert“ und Docstring von `uv_mindest_genau`.
- **Befund:** Der Satz rechnet den Betriebsbeitrag ohne Option mit der Mindestgrundlage 1 091,21 Euro (sublit ab) und, getrennt, die Pensionsversicherung bei Option bis zum ersten Einkommensteuerbescheid. Für die Unfallversicherung bei Option gilt nach der Lesart in `BSVG.Beitrag` (Annahme 4, `uvMindestOption`) die Krankenversicherungsgrenze 551,10 Euro, also dieselbe Grenze von 2 100 Euro Einheitswert wie in der Kranken- und Pensionsversicherung; nach der SVS-Tabelle (Wegweiser) wären es 2 050,52 Euro. Der Befundtext sagt „in der Unfallversicherung (und bei Option bis zum ersten Einkommensteuerbescheid in der Pensionsversicherung) genau unter 4 100 Euro“ und schränkt nicht auf „ohne Option“ ein.
- **Vorschlag:** „in der Unfallversicherung ohne Option“ schreiben und auf `uv_option_mindest` verweisen.

### F4.4 Der Rechtssatz Ro 2014/08/0036 wird als „Anwendung“ ausgewiesen, trägt aber nur den Gesetzeswortlaut

- **Stelle:** `BSVG/Beitragsgrundlage.lean`, `## Rechtsprechung` und Docstring von `mindest_genau` („Anwendung von VwGH Ro 2014/08/0036“).
- **Befund:** Der Rechtssatz („Es ist das Wesen der Mindestbeitragsgrundlage …, dass sie gerade dann heranzuziehen ist, wenn sich aus dem Versicherungswert … eine niedrigere Beitragsgrundlage ergeben würde“) wiederholt § 23 Abs 10 („mindestens“) ohne Auslegung. Nach AGENTS 3 ist das Quelle im Kopf, kein Rechtsprechungssatz. Der Kopf ordnet es richtig als Stütze für `bgl` ein und nennt keinen „Rechtsprechungssatz“; nur der Docstring von `mindest_genau` klingt, als sei der Satz eine Rechtsprechungsanwendung.
- **Vorschlag:** Im Docstring „Der Rechtssatz Ro 2014/08/0036 bestätigt nur den Wortlaut von Abs 10 (Quelle im Kopf)“.

### F4.5 Fehlende konkrete Anwendungen allgemeiner Sätze

- **Stelle:** `bgl_monoton`, `hoechst_genau` (`BSVG/Beitragsgrundlage.lean`), `beitragDn_monoton` (`AMPFG/Arbeitslosenversicherung.lean`).
- **Befund:** `mindest_genau` und `uv_mindest_genau` werden in `frage_mindest_2050` konkret angewandt, `eigenleistung2026_grenzen` in `frage_hoechstens`, `sprung_weniger_uebrig` und `falle_eins_2026` in eigenen Beispielen. Für `bgl_monoton`, `hoechst_genau` und `beitragDn_monoton` gibt es keinen `example`, der den Satz mit Zahlen aufruft (die Frage `frage_mehr_verdienen_weniger_beitrag` ist nur eine Umbenennung des Satzes; `hoechstgrenze_ew` rechnet dieselben Werte, ruft aber `hoechst_genau` nicht auf).
- **Vorschlag:** Je ein Beispiel, etwa `(hoechst_genau 87899).1 (by decide)` und `(hoechst_genau 87900).2 (by decide)`, `beitragDn_monoton grundbetraege .bestehend 2027 (b := 164800) (b' := 164801) (by decide)`.

### F4.6 Die Befunde sagen „immer 0,4 Prozentpunkte“ für Rundungsbeträge

- **Stelle:** `BSVG/Beitrag.lean`, Befund „Aufschub bis 2026 und 2027, für jede Beitragsgrundlage“ („Ab 2027 fehlen … immer 0,4 Prozentpunkte (bis auf zwei Cent Rundung)“).
- **Befund:** Der Satz `aufschub2027_luecke_allgemein` bewiesen ist die Beziehung mit `beitrag b 40` und zwei Cent Spielraum; bei Beitragsgrundlagen unter 1,25 Euro ist `beitrag b 40 = 0`. Die Aussage ist als Satz über die Sätze (Prozentpunkte) gemeint und mit „bis auf zwei Cent“ eingeschränkt; praktisch ohne Folgen, nur sehr knapp ausgedrückt.
- **Vorschlag:** keine Änderung nötig, höchstens „in den Sätzen: immer 0,4 Prozentpunkte“.

---

## Fragen

Alle Fragen beginnen mit Ja oder Nein, benutzen die Begriffe des Gesetzes (Einheitswert, Versicherungswert, Beitragsgrundlage, Dienstverhältnis, Unterrichts- und Beitragsjahr entfallen hier), nennen ihre Annahmen und sind in der ersten Person der Fragenden formuliert wie die übrigen Fragen des Repositorys (kein „du“). Die Antwort stimmt jeweils mit dem Satz überein; die Zahlen (16,48 Euro, 29,60 und 26,63 Euro, 1 924,23 und 131,16 Euro, 374,40 und 383,20 Euro, 16 und 8 Euro, 59,62 und 119,25 Euro) wurden nachgerechnet. `frage_hoechstens` bewiesen ist „unter 2 000 Euro“, genannt ist zusätzlich die genaue Spanne; der Satz dahinter (`eigenleistung2026_grenzen`) trägt beide Grenzen. `frage_selbstaendig_2027` und `frage_aufschub_beschluss` kennzeichnen Lesart bzw. fehlende Kundmachung ausdrücklich.

## Gesamturteil

Kein Fund der Klassen 1 bis 3. Die Sprungstellen- und Grenzbetragssätze sind richtig herum, die Zahlen stimmen, die Quellen (Rechtssatz, Erläuterungen, Ausschussbericht, Initiativantrag) sind wörtlich richtig zitiert, Lesarten sind als solche ausgewiesen (Stufen des Hundertsatzes, Jahre ohne Angabe in § 11 Abs 6, Wegfall der Staffel für § 3 AlVG). Nach den Korrekturen von F4.1 bis F4.3 (je ein Satz) ist der Beitrag zur Übernahme geeignet; F4.4 bis F4.6 sind Schönheitsfragen.

## Erledigung

| Fund | Erledigung |
|---|---|
| F4.1 | Satz im Spannungs-Eintrag von `BSVG/Beitrag.lean`: Der Text des Beschlusses ist der des Ausschussberichts; ob das Plenum ihn geändert hat, ist nicht geprüft (Abänderungsantrag nur als Scan, nicht gelesen); maßgeblich wird erst die Kundmachung. Im RIS am 11. 12. 2026 abends noch einmal nachgesehen: § 24 BSVG mit Stichtag 2. 1. 2027 nennt weiter 9,36 und 7,64 Prozent. |
| F4.2 | `site/befunde.md`: „Spannung der Art Materialien“. |
| F4.3 | Befund im Kopf von `BSVG/Beitragsgrundlage.lean`, Docstring von `uv_mindest_genau` und Antwort von `frage_mindest_2050`: „Unfallversicherung ohne Option“, mit Hinweis auf Annahme 4 und `uv_option_mindest`. |
| F4.4 | Kopf und Docstring von `mindest_genau`: Der Rechtssatz gibt den Wortlaut des § 23 Abs 10 wieder und steht als Quelle, nicht als Anwendung. |
| F4.5 | Je ein `example` am Ende von `BSVG/Beitragsgrundlage.lean` (`grenzbetrag_satz`, `bgl_monoton`, `hoechst_genau`), von `BSVG/Beitrag.lean` (`anhebung2027_allgemein`, `aufschub2026_haelfte_allgemein`, `aufschub2027_luecke_allgemein`, `beschluss_schliesst_luecke` bei 4 000 Euro) und in `AMPFG/Arbeitslosenversicherung.lean` (`beitragDn_monoton` über die erste Grenze). |
| F4.6 | Keine Änderung (der Text nennt die Rundung von zwei Cent). |

Außerdem bei der Übernahme: Die Antworten in `Fragen/Arbeitslosenversicherung.lean` sind unpersönlich formuliert („ich zahle“ entfernt); im Kopf von `BSVG/Beitragsgrundlage.lean` „den monatlichen Versicherungswert“ statt „die“; eine Zeile in `CORRECTIONS.md` zum berichtigten Befund „die Grenzabgabe sinkt“.
