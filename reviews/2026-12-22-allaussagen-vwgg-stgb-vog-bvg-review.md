# Review PR #1242 (Branch pr-1242, main eingemergt)

Ergebnis in Kürze: Die neuen Sätze beweisen, was sie formal aussagen, und alle Module bauen mit `--wfail`. Die Änderung an `massgeblicherAusgang` ist richtig. Vor dem Merge zu beheben: Gate-Spalte `stellen` ist rot (Nr. 1), die VOG-Ausnahme des § 10 Abs 1 Satz 4 ist falsch zugeordnet (Nr. 2 und 3).

## Befunde

### 1. K3: `tools/stellen.py` schlägt fehl (8 Fehler, 10 Warnungen)
`AustrianLawLean/VOG/AntragAllaussagen.lean:33–35` und Kopf. Die Kurzform `p10/…` wird verwendet, aber der Kopf nennt keine Gesetzesnummer. Damit zählt keine Zuordnung, und § 10 Abs 1, 1a, 2, 3, 4 gelten als ohne Zuordnung. Gesamtlauf: „8 Fehler, 10 Warnungen“, alle aus dieser Datei.
Vorschlag: Gesetzesnummer `10008273` in die Zeile „Fassung“ setzen, danach die verbleibenden Stellen (Abs 1 Satz 1 und 2, Abs 1a, Abs 3, Abs 4) mit `@key` an den Sätzen oder `@nicht-modelliert` zuordnen.

### 2. K1: Frage „Heilfürsorge nach 40 Monaten“ übergeht Abs 1 Satz 4
`AustrianLawLean/Fragen/VerbrechensopferAntrag.lean:14–20`; Basis `VOG/Antrag.lean:131–135`.
Normtext § 10 Abs 1 Satz 4: „Anträge auf Leistungen gemäß § 4 Abs. 5 unterliegen keiner Frist.“
§ 4 Abs 5 betrifft die Kosten **psychotherapeutischer Krankenbehandlung** („Erbringt der Träger der Krankenversicherung auf Grund der Satzung dem Opfer oder dem Hinterbliebenen einen Kostenzuschuß für psychotherapeutische Krankenbehandlung …“). § 4 ist die Heilfürsorge. Wer 40 Monate danach Psychotherapiekosten beantragt, bekommt laut Frage und Modell die Leistung erst ab Monat 41, nach dem Text gilt keine Frist.
Vorschlag: Frage ausdrücklich auf Heilfürsorge ohne § 4 Abs 5 einschränken und den Vorbehalt nennen. Sauberer: Eingabe `nachParagraph4Abs5 : Bool` in `Antrag`, dann `.abMonat a.monatVoraussetzungen` (Basismodul, Ergebnis ändert sich: CORRECTIONS.md). Der Fehler steckt schon im Bestand, die Frage ist neu.

### 3. K2: Satz 4 wird der Krisenintervention zugeordnet (falsch)
`VOG/AntragAllaussagen.lean:26` („`VOG.Leistungen` ordnet die Krisenintervention diesem Absatz zu … nicht das Ergebnis nach dem Gesetz“); im Bestand `VOG/Antrag.lean:58` („Anträge nach § 4 Abs 5 (Krisenintervention, keine Frist)“) und `:176`.
Die Krisenintervention steht in **§ 4a**: „§ 4a. Die Kosten einer Krisenintervention …“ (§ 4 Abs 5 wird dort nur für die Höhe zitiert). `VOG/Leistungen.lean:91` nennt „(§§ 4 Abs 5, 4a)“ gesammelt. § 2 Z 2a steht nicht in der Liste des Satz 2, `nichtGeregelt` für die späte Krisenintervention ist also **textgetreu**. Falsch ist die Modellgrenze an der anderen Stelle (Nr. 2). Die erste offene Frage des PR-Textes zu Satz 4 beruht darauf.
Vorschlag: alle drei Stellen und den VOG-Punkt in `site/befunde.md:405` auf Psychotherapiekosten (§ 4 Abs 5) berichtigen.

### 4. K1 (Bestand, im PR als Lesart ausgewiesen): Leistung beginnt vor den Voraussetzungen
`VOG/Antrag.lean:134` (`.abMonat (a.monatAntrag + 1)`); `AntragAllaussagen.lean:201` (`spaeter_antrag_kann_frueher_beginnen`: Antrag 30 → Monat 60, Antrag 40 → Monat 41, Voraussetzungen erst in Monat 60).
Satz 1: „Leistungen nach § 2 dürfen nur von dem Monat an erbracht werden, in dem die Voraussetzungen hiefür erfüllt sind, sofern …“; Satz 2: „… mit Beginn des auf den Antrag folgenden Monates zu erbringen.“ Satz 2 verschiebt den Beginn, er ersetzt nicht die Voraussetzungen.
Vorschlag: `.abMonat (max (a.monatAntrag + 1) a.monatVoraussetzungen)`; `verspaetet_beginn_nach_antrag`, `…_monoton`, `beginn_fallunterscheidung`, Gegenbeispiel, Kopf, `befunde.md` anpassen; CORRECTIONS.md. `Faelle/Konzertueberfall` bleibt gleich (Voraussetzungen Monat 1, Antrag 9 bzw. 48). Wird das nicht in diesem PR behoben, ist wenigstens kein Satz als Befund zu führen, der den Fehler als Ergebnis darstellt.

### 5. K2: VOG ohne Vorbehalt für ältere Taten
`Fragen/VerbrechensopferAntrag.lean:14–29`, Kopf `AntragAllaussagen.lean`, `site/befunde.md:405`.
§ 16 Abs 22: „Die §§ 1 Abs. 9 und 10 Abs. 1 erster Satz in der Fassung des Gewaltschutzgesetzes 2019 … sind auf Handlungen im Sinne des § 1 Abs. 1 anzuwenden, die ab dem Inkrafttreten dieses Bundesgesetzes begangen wurden.“ (1. 1. 2020). Die Dreijahresfrist gilt also nur für Taten ab 2020; § 16 Abs 13 hat eine weitere Staffel (1. 4. 2013). Ein Leser mit einer Tat von 2018 bekommt die falsche Frist. Den älteren Wortlaut habe ich nicht gelesen.
Vorschlag: „Taten ab 1. 1. 2020“ in Annahmen von Frage, Modulkopf und Befund.

### 6. K2: `gesamtvorschlagBeschlussfaehig` nimmt unmögliche Eingaben an
`BVG/VolksanwaltschaftOrganisation.lean:252`; `…Allaussagen.lean:133–157`.
Art 148g Abs 2 Satz 2: „… bei Anwesenheit von mindestens der Hälfte seiner Mitglieder.“ `n = 28, anwesend = 40` ergibt `true`, ebenso `0 0`.
Vorschlag: `decide (0 < n ∧ anwesend ≤ n ∧ n ≤ 2 * anwesend)`; `beschlussfaehig_gdw`, `_mono` (braucht `b ≤ n`), `_null_mitglieder` anpassen; CORRECTIONS.md (veröffentlichtes Modul).

### 7. K3: Korruption ohne zeitlichen Vorbehalt
`StGB/KorruptionAllaussagen.lean:6,28–56`, `Fragen/KorruptionAllaussagen.lean:6`, `site/befunde.md:403`.
Nur „Fassung vom 13. Dezember 2026“. Das Basismodul (`Korruption.lean:95`) führt „die Fassungen vor dem Korruptionsstrafrechtsänderungsgesetz“ als nicht modelliert; in Frage und Befund fehlt das. Für ältere Taten gilt §§ 1, 61 StGB (die Stufe über 300 000 Euro ist nach meinem Wissen erst mit dem KorrStrÄG 2023, 1. 9. 2023, dazugekommen; **nicht am RIS geprüft**).
Vorschlag: ein Satz „gilt für Taten unter der geltenden Fassung; ältere Fassungen nicht modelliert“.

### 8. K3: Fahrtkosten: Voraussetzungen aus § 49 Abs 3 Satz 1 fehlen
`VwGG/Aufwandersatz.lean:317–328` (`@key p49/abs3/satz1`), Nicht modelliert ab `:93`.
„Fahrtkosten im Inland (§ 48) sind in dem bei Inanspruchnahme der öffentlichen Verkehrsmittel notwendigen Ausmaß zu ersetzen.“ Weder „Inland“ noch „notwendig“ ist Eingabe oder als Annahme genannt; `fahrkostenErsatz` gibt Tarif minus Ermäßigung für jede Fahrt.
Vorschlag: als Annahme im Docstring und unter „Nicht modelliert“ nennen (kein geändertes Ergebnis).

### 9. K4: `weitesteEntfernung` trägt `@key …/satz4`, modelliert die Zahlung nicht
`VwGG/Aufwandersatz.lean:392–399`. Satz 4: „Der so errechnete Betrag für Reisekostenersatz ist an diesen Mitbeteiligten zu zahlen.“ Rückgabe sind nur Kilometer.
Vorschlag: `satz4` als `@nicht-modelliert` führen (Ergebnis bleibt gleich).

### 10. K4: Kopf von `Grundlagen/DatumJahre.lean` überholt
`:8–10`, `:42–45` („ohne dass das bewiesen ist“) und „Nicht modelliert“ (obere Schranke über 103 „nicht als scharf bewiesen“). Seit diesem PR ist die Schärfe für jedes `k` geklärt (`jahre_untergrenze_scharf`, `jahre_obergrenze_scharf`; die einfache obere Formel bis 196).
Vorschlag: Verweise auf die zwei neuen Module nachziehen (nur Kommentar; baut die Abhängigen neu).

### 11. K4: Befund weiter als der Satz
`site/befunde.md:403`: „steht eine Voraussetzung des § 304 als `nein` fest“. `beurteile304_nein_schlaegt_offen` (`KorruptionAllaussagen.lean:335`) deckt nur `eigenschaft`, `vorteil`, `pflichtwidrig`, `zusammenhang`.
Vorschlag: die vier nennen.

### 12. K4: Entfaltungen in Modultabellen
`UnterlassungVerhinderungAllaussagen.lean:43` führt `strafeZulaessig_gdw` (Docstring: zum Teil „ausgewiesen als Entfaltung“) und `indiz_monoton` (Kopf `:32`: „Ausgewiesen als Entfaltung“) als Schlüsselsätze; `VolksanwaltschaftOrganisationAllaussagen.lean:49` führt `beschlussfaehig_gdw` (Entfaltung, nicht ausgewiesen).
Vorschlag: aus der Tabelle nehmen bzw. ausweisen.

### 13. K4: Fragen ohne „Ja/Nein/Offen“ am Anfang
`Fragen/KorruptionAllaussagen.lean:25` („Im Modell nein“), `:36` („Im Modell nicht“). Vorschlag: „Nein, im Modell …“.

## Zu den Punkten im Einzelnen

**§ 51 VwGG (`massgeblicherAusgang`): richtig.** Wortlaut: „In Fällen, in denen die Revision nach der Vorlage an den Verwaltungsgerichtshof oder die außerordentliche Revision nach der Einleitung des Vorverfahrens zurückgewiesen oder zurückgezogen wurde, …“. Die Vorlage zählt jetzt nur für die ordentliche Revision. §§ 47–49 sind nur über `anspruchNach47bis51` berührt; alle Aufrufer bauen. CORRECTIONS-Eintrag trifft zu.

**Jahresfristen:** Mit Python über alle Beginntage eines 400-Jahre-Zyklus für k = 0–12, 99–105, 196, 197, 199–201, 204, 300, 399–401, 500, 800, 1000 nachgerechnet: Minimum und Maximum sind exakt `365k + schalttageMin k` bzw. `+ schalttageMax k`. 104 Jahre 37 984–37 986, 196 Jahre 71 587–71 589, 400 Jahre 146 097. „196 statt 104“ stimmt (verschiedene Schranken: untere einfache Formel bis 103, obere bis 196). Für k = 104 bis 199 999 liegt `schalttageMin` stets unter `(k−4)/4`.

**Art 148g Periode:** 2190–2192 Tage nachgerechnet; 2190 erstmals bei Beginn 29. 2. 2096: stimmt.

## Antworten zu Punkt 4

| Frage | Empfehlung |
|---|---|
| VOG Abs 1 Satz 2, Voraussetzungen erst nach verspätetem Antrag | Ja, das Modell beginnt früher; das ist ein Fehler. `max (Antrag+1) Voraussetzungen` (Nr. 4). |
| VOG Abs 1 Satz 4 | Ausnahme nötig, aber für § 4 Abs 5 (Psychotherapie), **nicht** für die Krisenintervention (§ 4a). Nr. 2, 3. |
| `gesamtvorschlagBeschlussfaehig` | Ändern, `anwesend ≤ Mitglieder`; CORRECTIONS.md (Nr. 6). |
| `weitesteEntfernung` | Definition genügt; `@key satz4` entfernen (Nr. 9). Aufrufer: eigenes Modul und Allaussagen. |
| `fahrkostenErsatz` | Definition belassen, Annahme „Inland, notwendiges Ausmaß“ ausweisen (Nr. 8). |

**Lesarten:** 3,0 Promille ist als Lesart markiert (RS0089898 sagt „können“); Funktionsperiode, Einwohnerschwellen und 50 vH sind vom Text getragen und geprüft, kein Befund. VOG-Leistungsbeginn: Nr. 4.

**Übergangsrecht sonst:** VwGG-Beträge sind Eingaben, nicht Konstanten: kein Befund. Art 127a (10 000 Einwohner) gilt seit 1. 1. 2011 (Art 151 Abs 44); die Fragen betreffen die heutige Zuständigkeit: kein Befund.

## Modul × Ergebnis

| Modul | Ergebnis |
|---|---|
| VwGG/Aufwandersatz (Änderung) | richtig; Nr. 8, 9 (Bestand) |
| VwGG/AufwandersatzAllaussagen + Fragen | in Ordnung |
| Grundlagen/DatumJahreUnter-/Obergrenze + Fragen | in Ordnung; Nr. 10 |
| StGB/KorruptionAllaussagen + Fragen | Sätze und Staffeln in Ordnung; Nr. 7, 11, 13 |
| StGB/UnterlassungVerhinderungAllaussagen + Fragen | in Ordnung; Nr. 12 |
| VOG/AntragAllaussagen + Fragen | Nr. 1–5 |
| BVG/RechnungshofPruefungAllaussagen + Fragen | in Ordnung |
| BVG/VolksanwaltschaftOrganisationAllaussagen + Fragen | Nr. 6, 12 |

## Prüfläufe
* `lake build --wfail` aller neuen und geänderten Module: erfolgreich (92 Aufträge).
* `mutiere.py`: `massgeblicherAusgang` 25/25 getötet; UnterlassungVerhinderungAllaussagen 5/5; KorruptionAllaussagen 5/5; DatumJahreUntergrenze 36/36 gültige (2 ungültig); DatumJahreObergrenze: 39/39 gültige (2 ungültig).
* `stellen.py`: rot (Nr. 1). `zitate.py --offline` auf den PR-Dateien: OK (4 Dokumente ohne Text, ungeprüft). `zitate_gate.py`: 1579 (Bestand 1581), keine neuen. `hinweise.py`: 0/0. `kernlogik.py`: 0 harte Verstöße, 2 Warnungen (Bestandsdateien). `grundrechte_karte.py --pruefen`: 0 Fehler.

## Nicht geprüft
* Kein Gate, kein Vollbau, keine Negativkontrollen, kein Webseitenbau, keine RIS-Abrufe.
* Ältere Fassungen von § 10 VOG und §§ 304–309 StGB (nicht im Zwischenspeicher gelesen).
* Rechtsprechungszitate (RS-Nummern) der Basismodule nicht neu gelesen.
* `stand/` nur gesichtet (`ris.py stand` nicht gelaufen).
* Doppelungen mit bestehenden Allaussagen-Modulen nur stichprobenhaft.
