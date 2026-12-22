Gemini nicht beteiligt; Review durch einen Claude-Subagenten (Sonnet).

# Review: Allaussagen zur Prüfzuständigkeit des Rechnungshofes (Art 126b, 127, 127a, 127c B-VG)

Geprüft: `AustrianLawLean/BVG/RechnungshofPruefungAllaussagen.lean` und `AustrianLawLean/Fragen/RechnungshofPruefung.lean` gegen `AustrianLawLean/BVG/RechnungshofPruefung.lean` (Definitionen und Wortlaut-Zitate im Kopf dieser Datei). Kein RIS-Abruf: Die Zitate im Kopf des Ausgangsmoduls genügten für alle Grenzen. Nur gelesen, nichts gebaut, nichts am Code geändert. Die Beweise wurden nicht übersetzt; geprüft wurde, ob jede Aussage nach Lesen der Definitionen stimmt.

## Gesamtbild

Keine Fehler der Klassen 1 und 2. Alle Grenzen stimmen mit dem Wortlaut im Kopf des Ausgangsmoduls:
* 50 vH: „mindestens 50 vH“ ist `5000 ≤ basispunkte` (inklusiv), `unternehmung_ja_gdw` und `unternehmung_nein_gdw` sind richtig und decken sich mit `Wertung.oder` (Kleene).
* 10 000 Einwohner: Abs 1 und 3 „mindestens“ (`10000 ≤ e`, inklusiv), Abs 7 und 8 „weniger als“ (`e < 10000`), Art 127c Z 2 „weniger als“, Z 3 „mindestens“. Alle Sätze (`gemeinde_zugang_gdw`, `ersuchen_ab_grenze_nein`, `lvg_z2_z3_genau_eine`, `koerperschaft_ja_gdw`) haben die Seiten richtig.
* Drittel: „die ein Drittel nicht übersteigen darf“ ist `3 * anzahl ≤ mitglieder`, äquivalent zu `anzahl ≤ mitglieder / 3`; Beispiele 37 (12 ja, 13 nein) und 39 (13 ja, 14 nein) stimmen.
* 31. Dezember: „spätestens bis“ ist inklusiv; `Datum.le` ist lexikographisch, der Satz stimmt (die Hypothesen `monat ≤ 12`, `tag ≤ 31` sind nötig: `⟨jahr, 12, 32⟩` und `⟨jahr, 13, 1⟩` wären sonst Gegenbeispiele).
* Drei Monate: „innerhalb von“ ist inklusiv am Fristende (`le`); Beispiele 15. 3. zu 15. 6. richtig.
* Ungleichungsrichtungen: alle Sätze und Docstrings stimmen mechanisch überein (`besonderer_akt_land_mono` gilt für `ja` bei mehr Verlangenden; `unternehmung_mono_beteiligung` für `ja` bei mehr Beteiligung; `mitteilung_rechtzeitig_frueher` für früheren Eingang).
* Satznamen sind projektweit eindeutig (geprüft per Suche).

Die drei Fragen sind im Modell richtig beantwortet (Nein / Offen / Nein). Fragen und Antworten gehen mit einer Ausnahme (Klasse 3, Fund 1) nicht über das Modell hinaus.

## Klasse 1 (verdrehte Ungleichung / falsche Rundungsrichtung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

Keine.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile, Umkehrschluss)

1. **`Allaussagen`, `gemeinde_zugang_gdw` (Docstring „darunter bleibt nur der Weg über Ersuchen oder Beschluss“), Kopf („teilt die Einwohnerzahlen genau in zwei Wege“), Befund „Für jede Einwohnerzahl ist genau einer der beiden Wege eröffnet“; `Fragen/RechnungshofPruefung.lean`, `frage_gemeinde_9999` („darunter bleibt nur der Weg …“).** Der Satz beweist nur `gemeindeZugang e = .unmittelbar ↔ 10000 ≤ e`. Daraus folgt, dass der unmittelbare Zugang genau ab 10 000 besteht. Nicht bewiesen und vom Text nicht gesagt:
   * dass der zweite Weg „eröffnet“ ist: `ersuchenZulaessig` hängt zusätzlich an der Zahl der Ersuchen und an der Auffälligkeit (`n < 2`, `w`), das ist bei kleinen Gemeinden gerade nicht für jede Eingabe `ja`;
   * dass es „nur“ diesen Weg gibt: Das Ausgangsmodul führt für kleine Gemeinden `gemeindeGebarungPruefpflicht`, `gemeindeUnternehmungPruefbar` und `koerperschaftBefugt` ausdrücklich als `offen` (Wortlautfrage zu Stiftungen, Fonds und Anstalten; Beteiligung anderer Rechtsträger; Abs 7 Satz 2 „sinngemäß“). „Nur“ ist ein Umkehrschluss aus dem Schweigen.
   Die Antwort „Nein“ in `frage_gemeinde_9999` stimmt für die Frage „von sich aus, wie bei 10 000 Einwohnern“ (nicht unmittelbar nach Abs 1), aber der Satz „darunter bleibt nur der Weg über Ersuchen“ widerspricht dem eigenen Befund des Ausgangsmoduls (`gemeinde_gebarung_grenzen`: 9 999 mit Kerngebarung ist `offen`). Vorschlag: „Nein, nicht unmittelbar nach Abs 1; für kleinere Gemeinden sieht das B-VG das Ersuchen der Landesregierung und den Beschluss des Landtages vor (Abs 7 und 8). Ob daneben anderes gilt, sagt der Text nicht (im Modell `offen`).“ Befund und Kopf entsprechend: „Der unmittelbare Zugang besteht genau ab 10 000; sonst ist nur der Weg nach Abs 7 und 8 vorgesehen“, ohne „genau einer der beiden Wege eröffnet“. Zusätzlich als Allsatz die andere Richtung beweisen (`gemeindeZugang e = .nurAufErsuchenOderBeschluss ↔ e < 10000`), weil der Name `…_gdw` und „genau in zwei Wege“ beide Seiten nennen.

2. **`Allaussagen`, `ersuchen_ab_grenze_nein`, `zugang_und_ersuchen_getrennt` (Docstring „nie zulässig“, „Beide Wege sind nie zugleich eröffnet“).** „Nie zulässig“ liest sich wie ein Verbot im Text. Der Text nennt in Abs 7 und 8 nur „Gemeinden mit weniger als 10 000 Einwohnern“ (positive Abgrenzung des Anwendungsbereichs, `nein` heißt im Modell „dieser Weg besteht nicht“), sagt aber nirgends „unzulässig“; Art 127c Z 3 spricht außerdem von „Abs. 7 und 8 entsprechenden Bestimmungen betreffend Gemeinden mit mindestens 10 000 Einwohnern“ (für Landesrechnungshöfe, anderer Prüfer, daher kein Gegenbeweis, aber ein Grund, „nie“ zu erläutern). Vorschlag: im Docstring „im Modell kein Ersuchen nach Abs 7 oder 8“ und die Bedeutung von `nein` („dieser Weg besteht nicht“, kein Verbot) nennen.

3. **`Allaussagen`, `mitteilung_rechtzeitig_frueher`, Befund „… gelten für alle Daten“.** Der Satz ist richtig und trivial (Transitivität der Ordnung), hat aber eine unbeabsichtigte Folge: Eine Mitteilung, die vor der Bekanntgabe des Prüfungsergebnisses eingeht (`m' < bek`), ist im Modell „rechtzeitig“, obwohl Art 127 Abs 5 Satz 2 und Art 127a Abs 5 Satz 2 Maßnahmen „auf Grund des Prüfungsergebnisses“ verlangen, die es vor der Bekanntgabe nicht gibt. Der Satz sagt „für beliebige Daten“. Vorschlag: im Docstring ausdrücklich sagen, dass das Modell keine Untergrenze (Bekanntgabe) kennt, oder die Hypothese `bek ≤ m'` ergänzen. Dasselbe gilt für `bericht_rechtzeitig_gdw`: „für jedes Datum bis zum 31. Dezember rechtzeitig“ schließt Daten aus Vorjahren ein (die Vorlage kann nicht vor dem Ende des Tätigkeitsjahres liegen); das ist Modellannahme, kein Rechtssatz.

4. **`Allaussagen`, Befund „Fristen: `bericht_rechtzeitig_gdw` und `mitteilung_rechtzeitig_frueher` gelten für alle Daten“.** Für `bericht_rechtzeitig_gdw` ist das falsch: Der Satz trägt die Hypothesen `v.monat ≤ 12` und `v.tag ≤ 31` (Gegenbeispiel: `berichtRechtzeitig 2026 ⟨2026, 13, 1⟩ = false`, obwohl `2026 ≤ 2026`; ebenso `⟨2026, 12, 32⟩`). Der Docstring nennt die Hypothese, der Befund und der Kopf („für jedes Datum bis zum 31. Dezember“) nicht. Vorschlag: „für jeden Kalendertag (Monat höchstens 12, Tag höchstens 31)“.

5. **`Allaussagen`, `unternehmung_nein_gdw` und Befund „Das Ergebnis `nein` verlangt …“.** Der Satz ist eine korrekte Äquivalenz zur Definition. Aber `nein` heißt hier „keiner der drei Gründe des Abs 2 Satz 1 und 2 liegt vor“, nicht „der Rechnungshof darf die Unternehmung nicht prüfen“. Art 126b Abs 2 Satz 1 sagt „jedenfalls mit mindestens 50 vH“ und schweigt zu weniger; Satz 3 (weitere Stufen), Abs 1 (Stiftungen, Fonds, Anstalten) und Abs 3 (Körperschaften) sind in `unternehmungPruefbar` nicht enthalten. Der Befund sollte das wie das Ausgangsmodul als Modellausgang kennzeichnen („im Modell der Sätze 1 und 2, ohne weitere Stufen und ohne Abs 1 und 3“). Ohne diesen Zusatz liest sich `unternehmung_nein_gdw` als Aussage über das Recht (Schweigen ≠ nein).

6. **`Fragen/RechnungshofPruefung.lean`, `frage_gmbh_49_99`: Antwort „Offen“ mit zwei Sätzen, die der Fragensatz nicht beweist.** Das Theorem beweist `4999/offen = offen` und `5000/offen = ja`. Die Antwort sagt zusätzlich „Steht die Beherrschung fest, ist es ein Ja bei jeder Beteiligung“; das ist durch Verweis auf `unternehmung_beherrscht_ja` gedeckt, steht aber nicht im Fragensatz. Annahmen fehlen: die GmbH sei eine Unternehmung, an der das Land allein oder mit anderen der Zuständigkeit des Rechnungshofes unterliegenden Rechtsträgern beteiligt ist; die 49,99 Prozent seien das Stamm-, Grund- oder Eigenkapital (Art 127 Abs 3 Satz 1). Vorschlag: eine Annahme-Zeile wie bei Frage 1 und den zweiten Teil in den Satz aufnehmen (`unternehmungPruefbar ⟨4999, false, .ja⟩ = .ja`).

## Klasse 4 (kleinere Unschärfen)

1. **Nicht existierende Bezeichner im Befund.** `Allaussagen`, Kopf `## Befunde`, Punkt „Drittel-Grenze“: „(Beispiel `verlangen_beispiel`)“. Es gibt kein Theorem dieses Namens; das Beispiel ist ein anonymes `example` (Zeilen 197 bis 199). Die Linkprüfung (`verify/check_links.sh`) meldet den Namen, außer er steht in `site/code-ohne-api.txt`. Vorschlag: Beispiel zu einem benannten Satz machen (`theorem verlangen_beispiel`) oder den Namen aus dem Befund nehmen.

2. **Docstring-Beispiel nennt mehr, als das Beispiel prüft.** `Allaussagen`, Docstring zum Beispiel bei `verlangen_anzahl_gdw`: „bei 36 ebenfalls 12“. Das `example` enthält 37 und 39, nicht 36 (36 steht in `verlangen_anzahl_grenzen` des Ausgangsmoduls). Vorschlag: `verlangenAnzahlZulaessig 36 12 = true ∧ … 36 13 = false` ins `example` oder den Halbsatz streichen.

3. **Entfaltende Sätze ohne Kennzeichnung.** `unternehmung_ja_gdw` ist als „Umformung von `unternehmungPruefbar`“ ausgewiesen, aber `unternehmung_nein_gdw`, `gemeinde_zugang_gdw` (entfaltet `if`), `koerperschaft_ja_gdw`, `besonderer_akt_bund_nein_gdw` und `veroeffentlichung_gdw` sind ebenfalls Entfaltungen der Definition (Fallunterscheidung bzw. `omega`), tragen aber keinen Hinweis. Nach AGENTS.md (Abschnitt 3.2, „Namen, Überschriften und Befunde halten, was bewiesen ist“) sollen Entfaltungen im Docstring als ausgewiesen gekennzeichnet sein und nicht als Schlüsselsätze in der Modultabelle stehen. Die Modultabelle nennt `unternehmung_ja_gdw`, `gemeinde_zugang_gdw`, `verlangen_anzahl_gdw`, `bericht_rechtzeitig_gdw`; davon sind die ersten beiden reine Entfaltungen, `verlangen_anzahl_gdw` ist zumindest eine nichttriviale Umformung (`3*anzahl ≤ m` gegen `anzahl ≤ m/3`, Rundung). Vorschlag: inhaltliche Sätze nach vorne (`unternehmung_mono_beteiligung`, `unternehmung_beherrschung_verfeinert`, `lvg_z2_z3_genau_eine`, `gemeinde_gebarung_nie_nein`).

4. **`ersuchen_zwei_im_jahr_nein`, Docstring „zwei solche Ersuchen oder Anträge“.** Der Text zählt Ersuchen (Abs 7 Satz 3) und Anträge (Abs 8 Satz 3) je in eigener Bestimmung; ob sie zusammen oder je Weg gezählt werden, ist laut Ausgangsmodul offen (`n` ist, „was der Aufrufer für den jeweiligen Weg übergibt“). „Ersuchen oder Anträge“ nahe legt die gemeinsame Zählung. Vorschlag: „zwei solche Ersuchen (bzw. Anträge, je für den Weg gezählt, den `n` abbildet)“.

5. **`gemeinde_unternehmung_nie_nein_klein`, Befund „er sagt nichts“.** Art 127a Abs 7 Satz 2 und Abs 8 Satz 2 wenden Abs 3 „sinngemäß“ an; ganz „nichts“ sagt der Text also nicht. Das Ausgangsmodul formuliert genauer („begründet die unmittelbare Zuständigkeit nicht, sagt aber auch nichts dagegen“). Befund anpassen.

6. **Kopf, Annahmen: „offen, ob § 32 AVG anwendbar ist“.** Eine Verfahrensvorschrift, die weder im Ausgangsmodul noch im Wortlaut steht; ob und welche Fristenregel für die Mitteilung nach Art 127 Abs 5 gilt, ist nicht belegt (Reviews zu Fristen verlangen den Rahmen als Parameter, nicht als ungeprüfte Norm). Vorschlag: „ob ein Aufschub bei Wochenende oder Feiertag gilt und nach welcher Regel, sagt der Text nicht“ ohne § 32 AVG, oder die Norm im RIS lesen und belegen. Dazu: `stellungnahmeFristEnde` rechnet mit `Datum.plusMonate` und nicht mit den Bausteinen von `Grundlagen/Fristende.lean` (AGENTS.md, „Fristen nie von Hand rechnen“); das ist Altbestand des Ausgangsmoduls, kein Fehler der neuen Dateien, die Allaussagen sollten das aber in der Annahmenzeile erwähnen.

7. **Der Kopf nennt nicht alle Sätze.** Nicht im Kopf oder Befund: `koerperschaft_ja_gdw`, `lvg_ohne_lrh_nein`, `besonderer_akt_bund_nein_gdw`, `zugang_und_ersuchen_getrennt`, `ersuchen_zwei_im_jahr_nein`, `gemeinde_unternehmung_ab_grenze`. Das ist kein Fehler; wer nur den Kopf liest, erfährt jedoch von `…_nie_nein_klein`-Sätzen mehr als von den Sätzen, die `ja` und `nein` bewirken.

8. **Hinweis zum Gate.** Die neuen Module stehen noch nicht in `AustrianLawLean.lean` und `site/module.md` (`python3 tools/module_erzeugen.py` fehlt; im Ausgangsmodul steht die Zeile, die beiden neuen Dateien tragen `-- Modultabelle:` nur das Allaussagen-Modul). Die Fragen-Datei hat keine Zeile, was nach AGENTS.md erlaubt ist (Fragen stehen nicht in der Tabelle). Nach dem Erzeugen `python3 tools/module_erzeugen.py --pruefen`.

## Zum Nachweis (was geprüft wurde und stimmt)

* `unternehmung_ja_gdw`, `unternehmung_nein_gdw`: Wahrheitstafel von `Wertung.oder` (`ja, _ ⇒ ja`; `_, ja ⇒ ja`; `nein, nein ⇒ nein`; sonst `offen`) mit `ofBool (5000 ≤ b || t)` gegen die rechte Seite; stimmt für alle 12 Fälle (b ≥ 5000 oder nicht, t, w).
* `unternehmung_mono_beteiligung`, `unternehmung_beherrscht_ja`, `unternehmung_beherrschung_verfeinert`: Aussage und Docstring stimmen; „Beteiligung mehr, nie weniger prüfbar“ gilt nur für `ja` (Docstring sagt das, Kopf und Befund sagen „nie schwächer“ ohne Einschränkung; vertretbar, aber im Kopf besser „`ja` geht nicht verloren“).
* `ersuchen_ja_voraussetzungen`: Notwendige Bedingungen (`e < 10000`, `n < 2`, `w = .ja`) stimmen mit `ersuchenZulaessig` (`n < 2` heißt „höchstens ein Ersuchen im Jahr schon gestellt“, richtig nach „nur zwei“); Name ohne `gdw`, korrekt, weil nur eine Richtung.
* `gemeinde_gebarung_nie_nein`, `koerperschaft_nie_nein`: ja oder offen für alle Eingaben, richtig; Namen sagen nicht mehr als bewiesen. Der Satz „der Text verneint sie nirgends“ ist eine Aussage über den Text, die der Satz nicht beweist, aber mit dem Schweigen-Grundsatz des Ausgangsmoduls übereinstimmt.
* `lvg_z2_z3_genau_eine` (Hypothese „Landesrechnungshof eingerichtet“ steht im Docstring und im Satz), `lvg_ohne_lrh_nein`.
* `verlangen_anzahl_gdw`, `besonderer_akt_land_mono`, `besonderer_akt_bund_nein_gdw`.
* `bericht_rechtzeitig_gdw` (mit Hypothesen, siehe Klasse 3, Fund 4), `mitteilung_rechtzeitig_frueher`, `veroeffentlichung_gdw` (die drei Teile sind Äquivalenzen und schließen sich nach der Definition aus).
* Fragen: Frage 1 (Nein, Fund 1), Frage 2 (Offen, richtig; Zusatz „mit genau 50 vH ein Ja“ im Fragensatz bewiesen), Frage 3 (Nein, 13 > 12,33; richtig).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, Nr. 1 (`gemeinde_zugang_gdw`, Frage Gemeinde) | Kopf, Befund und Frage sagen nur noch: unmittelbarer Zugang genau ab 10 000; Ersuchensweg „kommt in Betracht“ mit seinen Bedingungen; Gegenrichtung ausdrücklich nicht behauptet. |
| Klasse 3, Nr. 2 (`ersuchen_ab_grenze_nein`, `zugang_und_ersuchen_getrennt`) | Docstrings: `nein` heißt „kein Weg nach Abs 7 oder 8“, kein eigenes Verbot. |
| Klasse 3, Nr. 3 (keine Untergrenze) | In Kopf und Docstrings von `mitteilung_rechtzeitig_frueher` und `bericht_rechtzeitig_gdw` als Modellannahme genannt. |
| Klasse 3, Nr. 4 (Befund „alle Daten“) | Befund nennt die Hypothese Monat ≤ 12, Tag ≤ 31. |
| Klasse 3, Nr. 5 (`unternehmung_nein_gdw`) | Befund: `nein` nur für Satz 1 und 2, ohne weitere Stufen, Abs 1 und 3. |
| Klasse 3, Nr. 6 (`frage_gmbh_49_99`) | Antwort beschränkt auf bewiesenen Teil, Annahmen ergänzt. |
| Klasse 4 | Name `verlangen_beispiel` entfernt, 36er-Beispiel aus dem Docstring gestrichen, Entfaltungssätze im Kopf als ausgewiesen gekennzeichnet, Schlüsselsätze der Modultabelle ersetzt, Zählung Abs 7/8 und `Fristende`-Altbestand in Annahmen, „er sagt nichts“ korrigiert. Die sechs fehlenden Sätze stehen jetzt im Kopf über die Sammelnennung der ausgewiesenen und der Allaussagen (`koerperschaft_ja_gdw`, `besonderer_akt_bund_nein_gdw` ausgewiesen; die übrigen in den Punkten oben); `module_erzeugen.py` läuft in der Integration. |
