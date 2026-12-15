Gemini nicht verfügbar. Review nur durch einen Agenten, ohne RIS-Zugriff (Zitate gegen die Köpfe von `BierStG/Steuer.lean` gelesen) und ohne Lean-Build (`lake` nicht im Pfad); Beweise nur von Hand nachvollzogen.

# Review: BierStG § 3, Allaussagen zu Staffel, Erstattung, Rundung, Abs 4 und 6

Geprüft: `AustrianLawLean/BierStG/SteuerAllaussagen.lean`, `AustrianLawLean/Fragen/Biersteuer.lean`, gegen `AustrianLawLean/BierStG/Steuer.lean`.
Ergebnis: 1 Fund der Klasse 1, 3 der Klasse 2, 6 der Klasse 4. Die Staffelgrenzen, alle Zahlenbeispiele und die Antworten der vier Fragen stimmen.

## Nachgerechnet und in Ordnung

* 12 500 hl = 1 250 000 l; die Grenzen 2 500 000, 3 750 000, 5 000 000 stimmen mit Abs 3 und `staffelProzent`. `staffel_gdw` deckt alle fünf Stufen beidseitig ab.
* `gesamtsteuer_sprung_beispiel`: 1 249 999 · 12 · 2 · 60 = 1 799 998 560 hc = 179 999,856 Euro; 1 250 000 · 12 · 2 · 70 = 2 100 000 000 hc = 210 000 Euro. Die Frage rundet richtig auf 179 999,86.
* `erstattung_beispiele`: 10 000 · 12 · 2 · 40 = 9 600 000 (40 vH von 24 000 000); bei 90 vH 2 400 000 (10 vH); Lizenz genau die Hälfte: 0. `erstattung_hoechstens_40_vh` wird im ersten Beispiel scharf angenommen.
* `erstattung_faellt_an_sprungstelle` und `frage_erstattung_faellt`: 1 199 999 040 gegen 900 000 000 hc, Richtung stimmt.
* `erstattung_formel`, `erstattung_gdw` (Faktor 100 − Satz ≥ 10 wegen Satz ≤ 90 bei kleiner Brauerei), `grosse_brauerei_keine_erstattung`, `lizenz_ab_haelfte_keine_kleine_brauerei` (passt zu Abs 5 Satz 2, „weniger als die Hälfte“ = `2 * lizenz < gesamt`): Aussage und Beweisidee stimmen.
* `erstattung_rundung_gleich` ist mathematisch richtig: Die ermäßigte Steuer 20·Y hat den Rest 0, 20, 40, 60 oder 80 hc modulo 100, nie 50. Damit gilt `inCent(200X − 20Y) = 2X − inCent(20Y)` bei kaufmännischer Rundung. Die Begründung im Docstring und Befund (volle Steuer ganze Cent, ermäßigte Vielfaches von 0,2 Cent, nie genau ein halbes Cent) trifft zu.
* `gesamtsteuer_streng_monoton`: Satz und Beweisidee stimmen (a < b, Satz monoton, Satz ≥ 60 > 0). Die Annahme „ganze Gesamtjahreserzeugung zur Staffel“ steht in den Annahmen (siehe aber Fund 2.1).
* Die wörtlichen Zitate im Kopf (Abs 2 Satz 2, Abs 3, Abs 6, Abs 7 Satz 1) stimmen mit dem Kopf von `BierStG/Steuer.lean` überein.

## Klasse 1 (Fehler im Satz, Docstring gegen Theorem)

**1.1 `gesamtjahreserzeugung_monoton`, `SteuerAllaussagen.lean`, Abschnitt „Gesamtjahreserzeugung (Abs 4)“: beide Richtungen im Docstring verdreht.**
Docstring: „Mehr versteuerte, weggebrachte oder verwendete Menge erhöht die Gesamtjahreserzeugung nie, mehr zurückgelangte Menge senkt sie nie.“
Der Satz beweist für v ≤ v', u ≤ u', m ≤ m', z' ≤ z: `gesamtjahreserzeugung v u m z ≤ gesamtjahreserzeugung v' u' m' z'`.
In Worten: Mehr v, u, m senkt die Gesamtjahreserzeugung nie; mehr z erhöht sie nie (es senkt sie höchstens). Der Docstring behauptet beide Male das Gegenteil: „erhöht nie“ steht für „senkt nie“, „senkt nie“ steht für „erhöht nie“.
Gegenbeispiel zum zweiten Halbsatz: v = 100, u = m = 0: bei z = 0 sind es 100 l, bei z = 50 nur 50 l; mehr z senkt also.
Vorschlag: „Mehr versteuerte, weggebrachte oder verwendete Menge senkt die Gesamtjahreserzeugung nie, mehr zurückgelangte Menge erhöht sie nie.“

## Klasse 2 (Prosa behauptet mehr als bewiesen)

**2.1 Befund „Mehr Erzeugung heißt nie weniger Steuer“ (`gesamtsteuer_streng_monoton`), Kopf `SteuerAllaussagen.lean`.**
Der Satz beweist nur die Staffel auf die Steuer `steuerHc (staffelProzent l) l grad`. Es gibt also eine Menge, die ganz zum Satz der Staffel gestellt wird, kein Lizenzbier, alles unter Steueraussetzung gebraut und versteuert.
Nach Abs 4 enthält die Gesamtjahreserzeugung aber Lizenzbier, steuerfreie und unter Aussetzung weggebrachte Mengen, die entweder nicht ermäßigt oder noch nicht besteuert sind.
Die Überschrift klingt allgemein; die Annahme im Abschnitt „Annahmen“ nennt nur „Menge = Gesamtjahreserzeugung“, nicht den Ausschluss von Lizenzbier und nicht ermäßigt Besteuertem.
Auch „Die Staffel erzeugt also keine Klippe“ gilt nur für diese Rechnung bei festem Grad. Der Satz sagt nichts zur Klippe bei den Voraussetzungen des Abs 5 (Lizenzhälfte, 50 000 hl).
Vorschlag: Annahme ergänzen („kein Lizenzbier, keine steuerfreien oder nur weggebrachten Mengen, alles unter Steueraussetzung gebraut“) und die Überschrift auf „Bei gleichem Grad und ganzer Erzeugung zur Staffel“ einschränken.

**2.2 Befund „Verbundene Brauereien nie besser gestellt als allein“ und `verbunden_kostet_ermaessigung`.**
Das Beispiel nennt „Allein bekommen 30 000 hl 80 vH und 20 000 hl und ein Liter 70 vH“. Der Vergleichsfall „allein“ ist aber nur dann der Gesetzesfall, wenn die Brauereien unabhängig wären. Voneinander abhängige Brauereien sind nach Abs 5 nicht „unabhängig“; Abs 6 lässt sie für die Ermäßigung als eine Brauerei gelten und gewährt ihnen die Ermäßigung dadurch erst.
„Die Zusammenfassung kann eine Ermäßigung kosten, nie eine verschaffen“ ist daher im Verhältnis zum Satz einer hypothetisch unabhängigen Einzelbrauerei richtig, im Verhältnis zur abhängigen Brauerei nach Abs 5 allein aber nicht (Abs 6 verschafft sie). Bewiesen wird nur `staffelProzent x ≤ staffelProzent l.sum`.
Außerdem steht nirgends, dass die zusammengefasste Brauerei im Modell mit `unabhaengig := true` eingegeben werden muss, damit `erstattungHc` überhaupt etwas ausgibt (ein abhängiges `b` hat `kleineUnabhaengigeBrauerei = false`, Erstattung 0). Das stützt sich auf `Steuer.lean`; im neuen Modul ist es nicht ausgewiesen.
Vorschlag: Formulierung „…ist nie niedriger als der Satz, den jede einzelne bei Unabhängigkeit hätte; Abs 6 gewährt Abhängigen die Ermäßigung überhaupt erst, und zwar nur bis zusammen 50 000 hl“.

**2.3 Befund „Rundung … die Wahl wirkt aber nicht“ und Docstring von `erstattung_rundung_gleich`.**
Der Satz ist nur für die kaufmännische Rundung `inCent` (+50 vor Division) bewiesen. Bei Abrunden oder Aufrunden stimmen beide Wege nicht überein: Bei einem Rest r = 20 hc der ermäßigten Steuer liefert der Weg über die gerundete Differenz `⌊(200X − 20Y)/100⌋`, der Weg über die einzelnen gerundeten Beträge `2X − ⌊20Y/100⌋`; die beiden unterscheiden sich um 1 Cent.
Der Wortlaut „die Wahl wirkt nicht“ und „Eine Lesart, die erst je Betrag rundet, kommt daher zum selben Cent-Betrag“ ist ohne den Zusatz „bei kaufmännischer Rundung (Annahme 1)“ zu weit. Die Wahl der Rundungsregel wirkt sehr wohl. Der Einschub „Annahme 1“ im Befund reicht nicht, weil die Rundungsart selbst die Annahme ist.
Die Anwendung von § 204 BAO auf die Biersteuer steht in `Steuer.lean` und wurde hier nicht nachgeprüft.

## Klasse 4 (Kleinigkeiten)

**4.1 „ausgewiesen“ nicht durchgängig gesetzt.** Nur `staffel_gdw` trägt „ausgewiesen“. Nach der Konvention in `Steuer.lean` (Definitionssatz, ausgewiesen) wären zumindest `erstattung_formel` (Entfalten plus Arithmetik), `nachkommastelle_ohne_wirkung` (entfaltet `ganzeGrad`), `gesamtjahreserzeugung_monoton` und `gesamtjahreserzeugung_ueberschuss_null` (nur entfaltet, aber als Modellgrenze benannt) als Folgerung aus der Definition zu kennzeichnen. Die Befunde zu `erstattung_formel` und `nachkommastelle_ohne_wirkung` lesen sich sonst wie Rechtsaussagen. `gesamtjahreserzeugung_monoton` steht gar nicht in den Befunden.

**4.2 Befund „Staffel“: „80 darüber bis 3 750 000 l“.** Bei genau 2 500 000 l gilt 80 (`2500000 ≤ l`); „darüber“ liest man als „größer“. Bei den 70 vH steht „(eingeschlossen)“, bei den 80 vH nicht. Besser: „80 ab 2 500 000 l bis unter 3 750 000 l“.

**4.3 `erstattung_gdw`, Docstring: „für eine kleine Brauerei“.** Der Satz gilt für jede `Brauerei`, auch große oder abhängige. „Kleine“ ist missverständlich. Der Befund „Genau dann …“ gilt im Modell; die Erstattung nach Abs 7 setzt außerdem einen Antrag dessen voraus, der die Steuer entrichtet hat (Antragsteller, volle Kalenderjahre, Frist). „Antragsfristen des Abs 7 und 8“ steht unter „Nicht modelliert“, der Antragsteller (Entrichter) nicht. Dort ergänzen.

**4.4 `erstattung_faellt_an_sprungstelle`, Befund „fällt an den Sprungstellen“.** Bewiesen ist nur die Sprungstelle bei 12 500 hl (und bei 12 Grad). Der Plural lässt die Stellen 25 000, 37 500 und 50 000 hl (hier fällt die Erstattung sogar auf 0) offen; sie gelten, sind aber nicht bewiesen. Ein Satz dazu oder die Einschränkung „am Beispiel der ersten Sprungstelle“ wäre ehrlicher.

**4.5 `erstattung_rundung_beispiel` führt den Kernfall nicht vor.** 5 l, 1 Grad, 60 vH ergibt volle ganze Cent (1 000 hc, 600 hc, 400 hc); die Rundung wirkt also gar nicht. Ein Beispiel, in dem die ermäßigte Steuer ein Bruchteil eines Cents ist (etwa 1 l, 1 Grad, 70 vH: 140 hc → 1 Cent, 200 hc → 2 Cent, Erstattung 60 hc → 1 Cent; oder 1 l, 1 Grad, 80 vH: 160 hc → 2, Erstattung 40 hc → 0) würde den Kern des Satzes zeigen. Außerdem fehlt eine Gegenprobe außerhalb des Gesetzes (z. B. Satz 50 vH, wo der Rest genau 50 hc sein kann), die zeigt, dass die Voraussetzung „Satz Vielfaches von 10 vH“ tatsächlich trägt.

**4.6 `Fragen/Biersteuer.lean`, Antworten berufen sich auf Allaussagen, die der Frage-Satz nicht enthält.** `frage_wachsen_zahlt_mehr` beweist nur den Einzelfall bei 12 Grad („Für beliebige Mengen gilt: …“ steht in `gesamtsteuer_streng_monoton`); `frage_ueber_50000_hl` beweist nur den Wert 10 000 l/12 Grad („gleich wie viel Bier und welcher Grad“ steht in `grosse_brauerei_keine_erstattung`). Beides wäre mit einem zusätzlichen Konjunkt oder einer Namensnennung im Antworttext belegbar, sonst hängt die Allaussage in der Luft.
Außerdem liest man in `frage_erstattung_faellt` das „Annahme: ein Grad ab 1“, bewiesen sind 12 Grad.

## Zu den sechs Prüfpunkten der Aufgabe

1. Richtung und „ausgewiesen“: ein Fund der Klasse 1 (1.1), „ausgewiesen“ lückenhaft (4.1). Alle übrigen Ungleichungen gehen in der Richtung auf, die der Docstring nennt.
2. Zahlenbeispiele und Antworten der Fragen: alle richtig (siehe oben).
3. `gesamtsteuer_streng_monoton`: Satz richtig, Annahme unvollständig beschrieben (2.1).
4. `erstattung_rundung_gleich`: Satz und Grund richtig, aber Geltung nur für die kaufmännische Rundung (2.3).
5. Abs 4, 5, 6: Abs 4 und 5 passen zum Wortlaut; bei Abs 6 trägt der Befund den Vergleich mit der Einzelbrauerei zu weit (2.2).
6. Fehlende Beispiele und Grenzen: 4.4, 4.5, 4.6; zu `gesamtjahreserzeugung_monoton` fehlt ein Befund und ein Beispiel für den Satz.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | Docstring von `gesamtjahreserzeugung_monoton` umgedreht (senkt nie / erhöht nie), als ausgewiesen gekennzeichnet, Befund ergänzt. |
| 2.1 | Befund und Annahme eingeschränkt: gleicher Grad, ganze Erzeugung zur Staffel, kein Lizenzbier, keine steuerfreien oder nur weggebrachten Mengen; Abs 5 ausdrücklich nicht berührt. |
| 2.2 | Befund zu Abs 6 umformuliert (Vergleich bei Unabhängigkeit, Abs 6 gewährt Abhängigen die Ermäßigung erst; Eingabe `unabhaengig := true`). |
| 2.3 | „bei kaufmännischer Rundung (Annahme 1)“ in Befund und Docstring; Abrunden/Aufrunden ausdrücklich nicht abgedeckt; Gegenprobe `rundung_gegenprobe`. |
| 4.1 | „ausgewiesen“ bei `erstattung_formel`, `nachkommastelle_ohne_wirkung`, `gesamtjahreserzeugung_*` ergänzt. |
| 4.2 | „80 ab 2 500 000 l bis unter 3 750 000 l“. |
| 4.3 | Docstring „für jede `Brauerei`“; Antragsteller unter „Nicht modelliert“. |
| 4.4 | Befund auf die erste Sprungstelle (bei 12 Grad) beschränkt. |
| 4.5 | `erstattung_rundung_beispiel` mit Fällen, in denen die Rundung wirkt (70 und 80 vH), und Gegenprobe. |
| 4.6 | Antworten der Fragen nennen den Allsatz und sagen, was das Beispiel zeigt. |
