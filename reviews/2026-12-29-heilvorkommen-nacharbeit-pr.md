# Review: Heilvorkommen und Kurorte, Prüfung vor dem PR

Geprüft ohne Netz und ohne Build (Beispielwerte aus den Definitionen nachvollzogen, nicht gerechnet): die fünf Ländermodule, `Heilvorkommen/Fristen.lean`, `Fragen/Heilvorkommen.lean`, die Volltexte der fünf Gesetze, ältere Fassungen im `.ris-cache` (stichweise) und die Erledigung der zweiten Prüfung. Keine Rechtsauskunft. Siehe README.

## Blindantworten

Einschränkung: Beim Suchen der Fragetexte standen die Zeilen der Sätze (mit den Ergebnissen) mit in der Ausgabe; die Antworten sind aus den Gesetzestexten begründet, aber nicht streng blind.

* K: Nachweis vom 1. 3. 2026 am 2. 3. 2027 zu alt; am 1. 3. 2027 noch gut. Kurort mit 1000 Gästen: Arzt im Ort.
* NÖ: Nachweis vom 15. 3. 2026 am 16. 6. zu alt. Zertifikat über 13 Tage: offen („insbesondere“). Versiegter Altbestand: nur „kann“.
* Oö.: Erfolgserwartung unzulässig; schwerer Mangel nach § 18 Z 4 Pflicht; Werbung für Altbestand offen (eher ja).
* Sbg.: Fiktion bei Antrag am 31. 3. 2026 ab 1. 7.; Klimagutachten ja.
* Tir.: Weiterbetrieb ohne Bewilligung verboten; ohne behindertengerechten Betrieb keine Nutzungsbewilligung; § 18 Abs 2 bei Anzeige am 2. 3. 2026: Ende Samstag 2. 5., am 4. 5. offen, am 5. 5. genehmigt.
* Grenzfälle: Anträge vor dem 28. 12. 2009 (Sbg. § 35 Abs 1), Ende am Wochenende und Frühjahr 2020 (offen), Bescheid mit Auflagen statt Untersagung (Oö. § 2 Abs 5), laufender Anpassungsantrag am 1. 1. 2030 (K), Beginn der Anzeigefrist für Kurorte (NÖ § 16 Abs 3).

Die Antworten decken sich mit dem Modell. Abweichungen stehen unten (P1, P3, P10).

**Kein Fund der Klasse 1.**

## Funde

### Klasse 2

**P1 · `KHKG/Heilvorkommen.lean`, `altbewilligungZuWiderrufen`: offene Lesart im Code entschieden.**
Anl. 1 Art II Abs 3: Bewilligungen „sind bis 1. Jänner 2030 auf Antrag an Art. I dieses Gesetzes anzupassen. Erfolgt keine Anpassung, sind die entsprechenden Bewilligungen zu widerrufen.“ Der Text sagt nicht, ob bis zum Stichtag der Antrag oder die Anpassung selbst vorliegen muss. Die Funktion kennt nur `angepasst`; bei rechtzeitig gestelltem, noch unerledigtem Antrag ergibt `false` am 3. 1. 2030 `some .ja` (zu widerrufen).
Vorschlag: Eingabe für den rechtzeitigen Antrag ergänzen; Antrag ohne Anpassung ergibt `offen`; Satz dazu.

**P2 · `KHKG/Heilvorkommen.lean`, § 3: als modelliert geführt, aber an keiner Deklaration.**
Modultabelle, Dokumentnummern, Geltungsbeginn und Zitat nennen § 3; keine Deklaration setzt ihn um, „Nicht modelliert“ schweigt. § 3 Abs 1 Z 4 und Z 5 verlangen Analyse und Gutachten „nicht älter als ein Jahr“, ohne Bezugstag (anders als § 8 Abs 2a). Z 5 (Gutachten) fehlt ganz.
Vorschlag: wie in Oö. und Salzburg eine Funktion mit Bezugstag als Eingabe (oder die Lesart „Antragstellung“ im Docstring von `nachweisAktuell` nennen) und Z 5 erwähnen.

**P3 · `NoeHKG/Heilvorkommen.lean`, „Nicht modelliert“ und `indikationenAnzeigeRechtzeitig`: § 16 Abs 3 ist keine „Wertung oder Organisation“.**
§ 16 Abs 3: Für Luft- und heilklimatische Kurorte und Kuranstalten außerhalb von solchen gilt Abs 1 sinngemäß, „daß die Frist nach Abs. 1 mit Erhalt der Entscheidung über die Anerkennung als Kurort bzw. mit Erhalt der Entscheidung über die Betriebsbewilligung beginnt“. Das ist eine eigene Fristregel. Parameter und Docstring kennen nur die Anerkennung als Heilvorkommen.
Vorschlag: Parameter `fristbeginn` mit Docstring zu Abs 1 und 3 (Muster Sbg. § 10); Abs 3 aus der Liste nehmen.

**P4 · `SbgHKG` und `TirHKG`, „Nicht modelliert“: Fristen und Sperre als Wertungen abgetan.**
Sbg. § 25 Abs 5 (Auftrag zur Beseitigung; im Wiederholungsfall oder bei nicht fristgerecht behebbaren Missständen „kann“ gesperrt werden) steht unter „§ 25 … Voraussetzungen als Wertungen“, während die vier anderen Länder eine Sperre haben. Sbg. § 30 Abs 1 (zwei Jahre nach Aufforderung) und Abs 4 lit c (ein Jahr bis zum Gericht) sowie Tir. § 23 Abs 1 (zwei Jahre) sind Fristen, die in Kärnten modelliert sind (`ausnuetzungRechtzeitig`, `entschaedigungBegehrenRechtzeitig`).
Vorschlag: modellieren oder ehrlich als offen nennen („Frist bzw. Sperre nicht modelliert“).

### Klasse 3

**P5 · `SbgHKG` Kopf:** § 8 steht nur als „(Bezeichnung)“. § 8 Abs 3 verbietet marktschreierische und irreführende Werbung und Laienurteile (strafbar nach § 31 Abs 1); Oö. und Tirol modellieren die entsprechende Regel. Vorschlag: nennen oder modellieren.

**P6 · Falsche Absatzangaben und Überschriften:** `OoeHKG` „§ 11 Abs 1 bis 4 und 6 ff.“ (§ 11 hat nur fünf Absätze); `SbgHKG` „§ 32, § 33a (Behörden, Verfahren)“ (§ 32 sind Verweisungen auf Bundesrecht).

**P7 · Modultabellen nach den Korrekturen nicht nachgezogen:** Oö. ohne §§ 11 und 12 (B4), Tirol ohne §§ 7 und 12 (B5), Kärnten ohne § 9 und Anlage 1 (A1, A2). Im Kärntner Kopf fehlen für § 9 auch Dokumentnummer (`LKT40015501`) und Geltungsbeginn.
Vorschlag: Zeilen ergänzen, `python3 tools/module_erzeugen.py`.

**P8 · Abschnitte „Geltungsbeginn“ unvollständig oder unrichtig:**
* Kärnten: `vollanalyseSpaetestens` hat keinen Stichtag und fehlt in der Aufzählung (Rest von A7).
* Oö.: `sperre` (§ 11, Fassung seit 25. 4. 2020) hat keinen Stichtag; genannt sind nur §§ 16 und 18; §§ 11 und 12 fehlen.
* Tirol: `werbung`, `verabreichungsstelleGenuegt`, `klimagutachtenSpaetestens` haben keinen Stichtag; genannt sind nur § 6 Abs 5 und § 17.
* Salzburg: „geben für ältere Sachverhalte `none` aus“ gilt für `fiktionStand` nicht (Antrag vor dem 28. 12. 2009 wird beurteilt, nach § 35 Abs 1 richtig).

**P9 · `NoeHKG` Kopf, mutmaßliche Verweisfehler (A5 nur teilweise erledigt):** Genannt ist nur § 12. Es fehlen § 26 Abs 1 lit g („§ 25 Abs. 3“; § 25 hat keine Absätze) und lit i („§ 16 Abs. 3“ für die Untersagung, die in Abs 2 steht).

**P10 · `Fragen`, `frage_tirol_sperre`:** Gefragt ist, ob weiterbetrieben werden darf („Nein“); der Satz beweist `sperre … = .pflicht`, also nur die Pflicht zur Sperre. Vorschlag: „Muss die Behörde eine ohne Bewilligung betriebene Kuranstalt sperren?“ – „Ja“.

**P11 · `SbgHKG`, `fiktionStand`, Parameter `bescheidAm`:** § 6 Abs 4a stellt darauf ab, dass „der Bescheid erlassen wird“; maßgeblich ist die Erlassung (Zustellung), nicht das Bescheiddatum. Der Satz zur Zustellung im Ausland (fünfter Werktag) ist nirgends genannt. Vorschlag: Docstring ergänzen.

### Klasse 4

**P12 · `Fristen.vorlauf`:** rechnet das Frühjahr 2020 nicht (im Docstring genannt), die Köpfe von NÖ (Annahme 7) und Tirol (Annahme 6) sagen aber, `Heilvorkommen.Fristen` behandle es. Vorschlag: Ausnahme in den Köpfen nennen.

**P13 · `TirHKG`:** `uebergangGenehmigt` und `kuranstaltsordnungGenehmigt` verwenden `geltungsbeginnStrafe`; eigene Bezeichnung wäre klarer.

**P14 · Reihenfolge der Argumente von `nachweisAktuell`** ist in K (und `nachweisEinJahr` in NÖ) „Nachweis, Antrag“, in Oö., Salzburg und Tirol umgekehrt. Vertauscht kommt meist `none` heraus. Vorschlag: vereinheitlichen.

## Ältere Fassungen (stichweise)

| Bestimmung | ältere Fassung | Unterschied | Modell für Altfälle |
| --- | --- | --- | --- |
| K § 3 | `LKT12000063` (bis 31. 3. 2021) | kein Gutachten (Z 5); Abs 2 regelte die Art der Analyse; Jahresalter gleich | keine Funktion für § 3 (P2) |
| K § 7 | `LKT40009305` (2014 bis 2021) | Gutachten eines ärztlich-balneologischen Sachverständigen; Fristen gleich | rechnet ab 2014, richtig |
| K § 24a | `LKT12000085` (bis 31. 3. 2021) | Indikationen auch für Luftkurorte; Zehnjahres-Gutachten nur für diese und heilklimatische Kurorte, kein Nachweis für alle Kurorte | Meldefrist `none`; `kurortNachweisSpaetestens` gibt die heutige Regel (im Kopf genannt) |
| K § 21 | `LKT40009312` | ist die geltende Fassung (seit 2014) | ohne Stichtag (genannt) |
| NÖ § 12 | `LNO40005156` (2015 bis 17. 11. 2020) | „eigenberechtigt“ statt „volljährig und entscheidungsfähig“; drei Monate gleich | `none` |
| NÖ § 16 | `LNO40005160` (2015 bis 2019) | Fiktion in Abs 3 statt Abs 2, Untersagung an das Gutachten des Landeshauptmannes geknüpft; sechs Monate gleich | `none` |
| Tir. § 18 | `LTI40013547` (14. 4. 2004 bis 31. 12. 2023) | Verweis auf § 16 Abs 5 lit f; Fiktion nach zwei Monaten gleich | `none` (vorsichtig; die Grenze könnte auf 14. 4. 2004 gehen) |

Kein Fall gefunden, in dem eine Funktion mit Datum auf einen Altfall still die heutige, abweichende Regel anwendet.

## Erledigung der zweiten Prüfung, nachgeprüft

* In Ordnung: A3, A4, A6, A8 bis A12, B1, B2, B3, B6 bis B12.
* Mit Rest: A1 (P1), A2 (P7), A5 (P9), A7 (P8), B4 (P6 bis P8), B5 (P7, P8).
* Ohne Fund außerdem: Schwellen Arzt, Apotheke, Große Analyse, Säuerlinge; Sperren NÖ § 11 Abs 6, Oö. § 11 Abs 5, Tir. § 17 Abs 1; Fiktionen an den Grenztagen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| P1 | Behoben: rechtzeitiger Antrag ohne Anpassung ergibt `offen`. |
| P2 | § 3 aus der Modultabelle genommen und mit Z 4 und Z 5 unter „Nicht modelliert“ genannt. |
| P3 | Behoben: Parameter `fristbeginn`, Abs 3 im Docstring. |
| P4, P5, P6, P7, P8, P9, P11, P12 | Behoben (Listen, Tabellen, Docstrings). |
| P10 | Behoben: Frage auf die Sperrpflicht umgestellt. |
| P13, P14 | Nicht geändert: Bezeichnung und Argumentreihenfolge ohne Wirkung auf die Sätze. |
