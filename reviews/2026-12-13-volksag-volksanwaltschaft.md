# Semantische Prüfung: Paket `VolksAG` (VAG 1982, Art 148a und 148g B-VG)

Geprüfte Dateien:
* `AustrianLawLean/VolksAG/Kollegium.lean`
* `AustrianLawLean/VolksAG/Kommissionen.lean`
* `AustrianLawLean/VolksAG/Beschwerde.lean`
* `AustrianLawLean/Fragen/Volksanwaltschaft.lean`

## Überblick nach Prüfschwerpunkten

1. **Zitate, Fassungsdaten und NOR-Nummern:** Alle wörtlichen Zitate im Dateikopf der drei Module stimmen wortwörtlich mit den herangezogenen Gesetzestexten (`NOR40180903`, `NOR40278023`, `NOR12010195`, `NOR40278017`, `NOR40231531`, `NOR40135059`, `NOR40135060`, `NOR40277962`, `NOR40135048`, `NOR40135050`) überein; Fassungsdaten („ab …“) und NOR-Nummern sind korrekt. In `Kommissionen.lean` wird jedoch der geltende Satz 4 des § 12 Abs 1 VAG (`NOR40231531`, ab 26. 3. 2021) ausgelassen, was zu einem sachlichen Widerspruch mit der dort referierten Judikatur von 2020 führt (siehe Klasse 2, Fund 3).
2. **Rechtssätze:** Die wörtlichen Zitate aus VwGH Ro 2018/03/0009 (J02, J15, J22), VwGH Ra 2020/03/0003 (L02) sowie VfGH KV1/91, KV1/95, B1669/95 und E7/2020 stimmen mit dem RIS-Wortlaut überein. Bei VfGH E7/2020 und VwGH Ra 2020/03/0003 wird jedoch die nachfolgende Gesetzesänderung durch BGBl. I Nr. 56/2021 (§ 12 Abs 1 Satz 4 VAG) übergangen (Klasse 2, Fund 3).
3. **Lesarten:** `wiederwahlZulaessig`, `mehrheit`, Einstimmigkeit, Empfehlungsfrist (`empfehlungsfristEnde` / `empfehlungsfristEndeAvg`) und Stichentscheid im Menschenrechtsbeirat bei Abwesenheit des Vorsitzes sind als Lesarten ausgewiesen und juristisch vertretbar. Bei `vorsitz` widerspricht jedoch die Behauptung, das Gesetz sage die Anfangsreihenfolge bzw. das beginnende Mitglied nicht, dem Wortlaut des Art 148g Abs 3 B-VG (Klasse 2, Fund 2).
4. **Ungleichungen und Grenzen:** `gesamtvorschlagMoeglich` (`mitglieder ≤ 2 * anwesend`), `mindestzahlErfuellt` (`6 ≤ kommissionen ∧ 42 ≤ mitglieder`), `beirat_beschlussfaehig` (`7 ≤ weitere`), `wiederwahlZulaessig` (`bisherigeWiederwahlen < 1`) und `hatVorschlagsrecht` (`length < 3`) verwenden durchwegs die richtigen Operatoren und sind jeweils beidseitig durch Beispielsätze abgesichert.
5. **Ehrliche Ergebnistypen und „feststehend schlägt offen“:** `Pruefung` und `vonAmtsWegenPruefbar` geben für nicht modellierte Gegenstände (`landesverwaltung`, `sonstiger`) ehrlich `landesverwaltungNichtModelliert`/`nichtModelliert` bzw. `none` zurück. In `eignung` und `abberufung` schlägt ein feststehender Mangel bzw. Ausschluss zuverlässig offene Wertungen (`ausschluss_schlaegt_offen`, `abberufung_mangel_schlaegt_offen`), und Monotonie sowie Exaktheit sind nachgewiesen. Abweichungen zwischen Prosa und Theorem bestehen bei `empfehlungsfrist_avg_nie_frueher` (Klasse 2, Fund 1; Klasse 4, Fund 1) und `von_amts_wegen_ohne_beschwerde` (Klasse 3, Fund 1).
6. **Beschwerde (Art 148a Abs 1 und 4 B-VG):** Die Modellierung von Betroffenheit und Rechtsmittelverfügbarkeit (als ausgewiesene Lesart „ordentliches Rechtsmittel“) in Abs 1 sowie der Entfall der Rechtsmittelbedingung bei Gerichtssäumnis in Abs 4 („Unbeschadet des Abs. 1“) sind mit dem Wortlaut vereinbar.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

1. **Datei:** `AustrianLawLean/VolksAG/Kollegium.lean`, Deklaration `empfehlungsfrist_avg_nie_frueher` (Z. 367–371)
   * **Behauptung im Docstring:** „Die AVG-Lesart verlängert die Frist nie und verkürzt sie nie (gegenüber der Rohfrist).“
   * **Tatsächliche Aussage im Lean-Code:** `empfehlungsfristEnde zugang ≤ empfehlungsfristEndeAvg k zugang` — der Satz beweist nur, dass die AVG-Lesart die Frist nie *verkürzt* (nie früher endet). Sie *verlängert* (verschiebt) die Frist hingegen sehr wohl, wenn der achtwöchige Endtag auf einen freien Tag fällt.
   * **Gegenbeispiel:** Unmittelbar darunter beweist `empfehlungsfrist_beispiel` (Z. 383–388) für den Zugang am 13. 10. 2026: `empfehlungsfristEnde = tagNr 2026 12 8` (8. 12. 2026, Feiertag), `empfehlungsfristEndeAvg kalender2026 = tagNr 2026 12 9` (9. 12. 2026). Die AVG-Lesart verlängert die Frist um einen Tag; „verlängert die Frist nie“ ist sachlich falsch.

2. **Dateien:** `AustrianLawLean/VolksAG/Kollegium.lean`, `## Befunde` (Z. 67–68) und Deklaration `vorsitz` (Z. 199–202); `AustrianLawLean/Fragen/Volksanwaltschaft.lean`, Deklaration `frage_vorsitz` (Z. 69–75)
   * **Behauptung in der Prosa:** „die Anfangsreihenfolge sagt das Gesetz nicht“ (`Kollegium.lean`, Z. 67–68), „die Anfangsreihenfolge und das erste Mitglied sagt das Gesetz nicht“ (`Kollegium.lean`, Z. 201) sowie „wer anfängt, sagt das Gesetz nicht“ (`Volksanwaltschaft.lean`, Z. 71).
   * **Widerspruch zum Gesetzestext:** Art 148g Abs 3 Satz 1 B-VG (`NOR40180903`, im Dateikopf von `Kollegium.lean`, Z. 22–24, selbst wörtlich zitiert) legt ausdrücklich fest: „Der Vorsitz in der Volksanwaltschaft wechselt jährlich zwischen den Mitgliedern in der Reihenfolge der Mandatsstärke, bei Mandatsgleichheit der Stimmenstärke, der die Mitglieder namhaft machenden Parteien.“ Das Gesetz bestimmt also sowohl die Reihenfolge als auch das beginnende Mitglied (jenes der mandatsstärksten, bei Gleichheit stimmenstärksten Partei); offen bleibt lediglich der in `## Nicht modelliert` (Z. 103–104) gesondert erwähnte Fall völligen Gleichstands von Mandaten und Stimmen.

3. **Datei:** `AustrianLawLean/VolksAG/Kommissionen.lean`, `## Rechtsprechung` (Z. 56–59, 64–65) und `## Nicht modelliert` (Z. 91)
   * **Behauptung in der Prosa:** „Das Kollegium der Volksanwaltschaft handelt bei der Abberufung eines Kommissionsmitglieds ‚als Verwaltungsorgan des Bundes‘; ihm fehlt die Legitimation zur Beschwerde an den VfGH“ (Z. 64–65, zu VfGH E7/2020) sowie „Der Rechtsschutz gegen die Abberufung (VwGH Ra 2020/03/0003: Entscheidung durch das Bundesverwaltungsgericht überprüfbar; VfGH E7/2020)“ (Z. 91).
   * **Widerspruch zum geltenden Gesetzestext und Rechtssatz:** Beide Entscheidungen ergingen im Februar 2020 zur damaligen Rechtslage. Die im Dateikopf zitierte geltende Fassung des § 12 Abs 1 VAG (`NOR40231531`, ab 26. 3. 2021, BGBl. I Nr. 56/2021) ordnet jedoch in Satz 4 ausdrücklich an: „Die Einsetzung der Kommissionen sowie alle damit zusammenhängenden Akte der Volksanwaltschaft, insbesondere die Bestellung und die Abberufung der Mitglieder der Kommissionen, sind der Gesetzgebung zuzurechnen.“ Die Darstellung im Präsens, das Kollegium handle bei der Abberufung „als Verwaltungsorgan des Bundes“ und die Entscheidung sei durch das Bundesverwaltungsgericht überprüfbar, widerspricht der geltenden Rechtslage nach § 12 Abs 1 Satz 4 VAG. Zudem nennt der Rechtssatz `ECLI:AT:VWGH:2020:RA2020030003.L02` nicht das Bundesverwaltungsgericht, sondern eine „letztlich von den Gerichtshöfen des öffentlichen Rechts überprüfbare Entscheidung“.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **Datei:** `AustrianLawLean/VolksAG/Beschwerde.lean`, `## Befunde` (Z. 65–66) und Deklaration `von_amts_wegen_ohne_beschwerde` (Z. 175–184)
   * **Behauptung in Prosa und Docstring:** `## Befunde` (Z. 65–66) behauptet: „Wo kein Prüfanspruch besteht, kann die Volksanwaltschaft bei Bundesverwaltung dennoch von Amts wegen prüfen; es besteht aber keine Pflicht und kein Anspruch der Person (`von_amts_wegen_ohne_beschwerde`; VfGH KV1/95).“ Der Docstring (Z. 175) lautet: „Von Amts wegen darf die Volksanwaltschaft die Bundesverwaltung auch ohne Beschwerde prüfen; wo eine Pflicht besteht, besteht auch dieses Recht; …“
   * **Tatsächliche Aussage im Lean-Code:** Der erste Teil von `von_amts_wegen_ohne_beschwerde` beweist lediglich `pruefen b = .mussGeprueftWerden → vonAmtsWegenPruefbar b.gegenstand = some true` — also nur den Fall, dass ein Prüfanspruch *besteht*. Für Fälle *ohne* Prüfanspruch (z. B. `b = ⟨.bundesHoheitlich, true, true⟩` mit `pruefen b = .keinePflichtRechtsmittel` oder `b = ⟨.bundesHoheitlich, false, false⟩` mit `pruefen b = .keinePflichtNichtBetroffen`) ist die Implikation leer wahr und beweist nicht, dass `vonAmtsWegenPruefbar .bundesHoheitlich = some true` und `vonAmtsWegenPruefbar .bundesPrivatrecht = some true` gelten.

### Klasse 4 — Kleinere Unschärfen

1. **Datei:** `AustrianLawLean/VolksAG/Kollegium.lean`, `## Befunde` (Z. 76–77) zu `empfehlungsfrist_avg_nie_frueher`
   * **Behauptung:** „fällt das Ende auf einen freien Tag, verschiebt sie § 33 Abs 2 AVG (`empfehlungsfrist_avg_nie_frueher`).“
   * **Tatsächliche Aussage im Lean-Code:** `empfehlungsfrist_avg_nie_frueher` (Z. 368–371) beweist nur die schwache Ungleichung `empfehlungsfristEnde zugang ≤ empfehlungsfristEndeAvg k zugang` (nie früher), nicht die tatsächliche Verschiebung an einem freien Tag; diese zeigt erst `empfehlungsfrist_beispiel` (Z. 383–388).

2. **Datei:** `AustrianLawLean/Fragen/Volksanwaltschaft.lean`, Dateikopf (Z. 8)
   * **Behauptung:** „Beispielfragen an die Module zum Volksanwaltschaftsgesetz 1982 und zu Art 148a bis 148g B-VG“.
   * **Unschärfe:** Modelliert sind nur Art 148a und Art 148g B-VG, nicht Art 148b bis 148f B-VG.

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 1, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, 1: `empfehlungsfrist_avg_nie_frueher`, Docstring „verlängert nie“ | Docstring korrigiert („verkürzt nie“); neuer Satz `empfehlungsfrist_avg_verschiebt` (freier Endtag ergibt ein späteres Ende, für alle Kalender und Zugangstage); Befund in `Kollegium.lean` angepasst. |
| Klasse 2, 2: Reihenfolge und Anfangsmitglied des Vorsitzes | Zutreffend, soweit „Anfangsreihenfolge“ gesagt wurde: Art 148g Abs 3 legt die Reihenfolge (Mandatsstärke) fest. Offen bleibt nur, wer im ersten Jahr beginnt (der Wortlaut sagt es nicht ausdrücklich). Texte in `Kollegium.lean` (Befunde, `vorsitz`) und `Fragen/Volksanwaltschaft.lean` entsprechend umformuliert; Lesart bleibt gekennzeichnet. |
| Klasse 2, 3: § 12 Abs 1 Satz 4 VAG (seit BGBl. I Nr. 56/2021) | Zutreffend, ein Versäumnis. Satz 4 und § 1 Abs 2 Z 6 VAG wörtlich in den Kopf von `Kommissionen.lean`; die Entscheidungen VwGH Ro 2018/03/0009, Ra 2020/03/0003 und VfGH E7/2020 als Rechtsprechung zur Fassung vor 2021 gekennzeichnet; neuer Abschnitt `## Spannungen` (Art: Novelle); Rechtsschutz-Aussage („Bundesverwaltungsgericht“) gestrichen; Docstrings von `abberufung` und `abberufung_braucht_kollegium_und_grund` unterscheiden Wortlaut (Kollegialbeschluss, schriftlich und begründet) und Rechtsprechung zu den Gründen. |
| Klasse 3, 1: `von_amts_wegen_ohne_beschwerde` leer wahr | Ersetzt durch `von_amts_wegen_bundesverwaltung` (für alle Bundes-Gegenstände und die Gerichtssäumnis, nicht an eine Pflicht geknüpft), `rechtsmittel_offen_aber_von_amts_wegen` (Beispiele ohne Prüfanspruch) und `von_amts_wegen_sonst`; Befunde und Verweise angepasst. |
| Klasse 4, 1: Befund verweist auf `empfehlungsfrist_avg_nie_frueher` | Befund verweist jetzt auf `empfehlungsfrist_avg_verschiebt` und nennt `…nie_frueher` für die andere Richtung. |
| Klasse 4, 2: Dateikopf der Fragen „Art 148a bis 148g“ | Auf „Art 148a und 148g B-VG“ geändert. |
