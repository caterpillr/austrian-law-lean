# Semantische Prüfung: Campingplatz-Familie (NÖ CPG 1999, K-CPG, S.CampG)

Geprüfte Dateien:
- `AustrianLawLean/NOeCPG/Errichtung.lean`
- `AustrianLawLean/NOeCPG/Ausstattung.lean`
- `AustrianLawLean/KtnCPG/Bewilligung.lean`
- `AustrianLawLean/SbgCampG/Begriff.lean`
- `AustrianLawLean/SbgCampG/Stellplatz.lean`
- `AustrianLawLean/Fragen/Campingplatz.lean`

Gegengeprüft gegen die RIS-Gesetzestexte (Fassung 14. Dezember 2026) und die gespeicherten VwGH-Rechtssätze (`2011/06/0159`, `Ro 2020/06/0006`, `Ra 2019/01/0312`).

---

## Überblick zu den Prüfpunkten 1–3

1. **Grenzen, Operatoren und Rundung:** Alle Ungleichungsrichtungen (`≤` vs. `<`) in allen fünf Fachmodulen stimmen mit dem zitierten Gesetzeswortlaut überein:
   - `NOeCPG/Errichtung.lean`: `42 ≤ tageVorher` (§ 3 Abs 1), `standplaetze ≤ kfzStellplaetze` (§ 5 Abs 3), `meter ≤ 40` (§ 7 Abs 2), `220 ≤ euro ∧ euro ≤ 7300` (§ 11 Abs 2).
   - `NOeCPG/Ausstattung.lean`: `(n + 7) / 8`, `(n + 19) / 20`, `(n + 29) / 30` bilden das Aufrunden `⌈n / k⌉` für alle `n : Nat` (einschließlich `0 ↦ 0` und aller Übergänge `k ↦ 1`, `k + 1 ↦ 2`) ohne Rundungsfehler ab; `meter ≤ 200` (§ 6 Abs 4).
   - `KtnCPG/Bewilligung.lean`: `10 < gaeste` (§ 1 Abs 1), `verlaengerungen ≤ 2` mit `2 + 2 * verlaengerungen` (§ 10), `letzteJahr + 5` (§ 14 Abs 1), `euro ≤ 2500` (§ 15 Abs 1).
   - `SbgCampG/Begriff.lean`: `7 < tageImJahr`, `10 ≤ gaeste`, `6 ≤ stellplaetze`, `1 ≤ mobilheimStellplaetze` (§ 2 Z 2), `5 < jahreSeitRechtskraft` (§ 7 Abs 2), `3 < jahreOhneBetrieb` (§ 12 Abs 1 lit c).
   - `SbgCampG/Stellplatz.lean`: `stellplaetze ≤ kfzAbstellplaetze` (§ 5 Abs 2 Z 4), exakte Kreuzmultiplikation `100 * mobilheime ≤ 30 * stellplaetze` (§ 7c Abs 1, auch bei `stellplaetze = 0` sauber), `quadratmeter ≤ 45` (§ 7b Abs 3), `quadratmeter ≤ 60` (§ 7c Abs 3).
2. **Lesarten:**
   - „je angefangene“ als Aufrunden (`NOeCPG/Ausstattung.lean`): im Wortlaut gedeckt und als Lesart ausgewiesen.
   - „länger als eine Woche“ als mehr als 7 Tage (`SbgCampG/Begriff.lean`): im Wortlaut gedeckt und als Lesart ausgewiesen.
   - Mobilheim-Erleichterung in `SbgCampG/Begriff.lean` (Stellplatz-Zahl, nicht Gästezahl): grammatikalisch durch den Singular „diese Voraussetzung“ und den direkten Kontrast „bereits ab dem ersten Stellplatz mit Mobilheim“ zu „mindestens sechs Stellplätze“ vertretbar und als Lesart (2) ausgewiesen. Sachlich besteht allerdings eine nicht erwähnte Spannung, weil ein einzelner Mobilheim-Stellplatz typischerweise nicht auf mindestens 10 Gäste ausgerichtet ist (die alternative Lesart, wonach der Mobilheim-Satz die gesamte Mengenschwelle ersetzt, wird nicht erwähnt).
   - Gültigkeitsdauer des K-CPG in `KtnCPG/Bewilligung.lean` (2 + 2×2 = 6 Jahre): durch § 10 Abs 1 und 2 K-CPG gedeckt; ganze Jahre und Ausblendung des Versagungsgrunds sind unter `Annahmen (Lesarten)` offengelegt.
3. **Rechtsprechungsangaben:** Alle drei VwGH-Entscheidungen (`2011/06/0159`, `Ro 2020/06/0006`, `Ra 2019/01/0312`) stimmen in Datum, Geschäftszahl, ECLI (soweit angegeben) und Inhalt mit den RIS-Rechtssätzen überein, tragen die jeweils genannten Aussagen und sind klar als Auslegung gekennzeichnet (samt Hinweis, ob das Modell sie übernimmt oder nicht).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_kaernten_zehn` (Z. 34–38)
- **Behauptung (Frage/Antwort):** Die Frage lautet auf „**zehn Zelte** für Gäste“ auf einer Wiese in Kärnten. Die Antwort verneint die Bewilligungspflicht mit „bei **zehn Campinggästen** ist die Grenze des § 1 Abs 1 K-CPG (mehr als zehn) nicht überschritten“; als Annahme steht nur „Die Zahl der Gäste ist die, für die der Platz bestimmt ist.“
- **Lean-Code:** `bewilligungspflichtig 10 = false ∧ bewilligungspflichtig 11 = true`.
- **Warum Klasse 2:** Zehn Zelte sind nicht gleich zehn Campinggäste. Die Antwort setzt stillschweigend 1 Zelt = 1 Gast voraus, obwohl weder Frage noch Annahme das sagen.
- **Gegenbeispiel:** Zehn Zweipersonenzelte sind für 20 Campinggäste bestimmt; dann gilt `bewilligungspflichtig 20 = true` (bewilligungspflichtig).

### 2.2 `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_salzburg_begriff` (Z. 50–54)
- **Behauptung (Frage/Antwort):** Die Frage beschreibt einen Bauern in Salzburg, der „**neun Mobilheime** auf einer Wiese bereit[stellt], die er an 14 Tagen im Kalenderjahr an Gäste vermietet“. Die Antwort lautet „Nein, **neun Gäste** sind zu wenig …“.
- **Lean-Code:** `istCampingplatz ⟨14, 9, 0, 9⟩ = false`.
- **Warum Klasse 2:** Die Frage nennt nur neun Mobilheime, keine Gästezahl. Das Theorem unterstellt ohne Begründung und ohne entsprechende Annahme 9 Mobilheime = 9 Gäste (1 Gast pro Mobilheim).
- **Gegenbeispiel:** Sind neun Mobilheime auch nur auf je 2 Gäste ausgerichtet (18 Gäste), ergibt das Modell `istCampingplatz ⟨14, 18, 0, 9⟩ = true` (Campingplatz).

### 2.3 `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_nieder_anzeige` (Z. 25–29)
- **Behauptung (Frage/Antwort):** „Wir wollen am 1. Juni **eröffnen** und die Errichtungsanzeige am 20. April einreichen. Ist das rechtzeitig …?“ — Antwort: „Ja, vom 20. April bis zum 1. Juni sind es 42 Tage, also genau sechs Wochen, und das reicht.“
- **Lean-Code:** `anzeigeRechtzeitig 42 = true`.
- **Warum Klasse 2:** Die Tageszählung (20. April bis 1. Juni = 42 Tage) stimmt, aber § 3 Abs 1 NÖ CPG verlangt die Anzeige mindestens sechs Wochen vor der **Errichtung** (bzw. Erweiterung), nicht vor der **Eröffnung**. Vor der Betriebsaufnahme sind zudem die Fertigstellungsanzeige und die behördliche Feststellung nach § 4 NÖ CPG erforderlich (§ 11 Abs 1 Z 2 NÖ CPG).

### 2.4 `AustrianLawLean/SbgCampG/Begriff.lean`, `## Befunde` (Z. 28) vs. `leerstandErloeschen` / `leerstand_grenze` (Z. 85–91)
- **Behauptung im Befund:** „Der Betrieb erlischt nach mehr als drei Jahren Stillstand (`leerstand_grenze`), aber erst mit Bescheid; **das Modell sagt nur, ob die Schwelle überschritten ist.**“
- **Lean-Code:** `def leerstandErloeschen (jahreOhneBetrieb : Nat) (festgestellt : Bool) : Bool := decide (3 < jahreOhneBetrieb) && festgestellt` und `leerstand_grenze` beweist `leerstandErloeschen 4 false = false`.
- **Warum Klasse 2:** Direkter Widerspruch zwischen Befund und Lean-Definition: Das Modell prüft nicht „nur, ob die Schwelle überschritten ist“, sondern verknüpft die Schwelle ausdrücklich mit der Bescheid-Feststellung (`&& festgestellt`).
- **Gegenbeispiel:** Bei `jahreOhneBetrieb = 4` ist die Schwelle überschritten, dennoch liefert `leerstandErloeschen 4 false = false`.

### 2.5 `AustrianLawLean/SbgCampG/Stellplatz.lean`, `## Nicht modelliert` (Z. 30)
- **Behauptung:** „und die Strafen nach § 15 (Verwaltungsübertretungen, **Strafrahmen von 1 000 bis 25 000 Euro**).“
- **Gesetzestext (§ 15 Abs 2 S.CampG):** Z 1 „Geldstrafe bis zu 25.000 €“, Z 2 „Geldstrafe bis zu 10.000 €“, Z 3 „Geldstrafe bis zu 1.000 €“.
- **Warum Klasse 2:** § 15 Abs 2 S.CampG kennt keine Mindeststrafe von 1 000 Euro, sondern drei getrennte Strafobergrenzen je nach Deliktsgruppe. Die Formulierung „Strafrahmen von 1 000 bis 25 000 Euro“ widerspricht dem Normtext.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/SbgCampG/Begriff.lean`, `bewilligungErlischt`, `erlischt_grenze` und `## Befunde` (Z. 27, 74–80)
- **Behauptung:** Docstring (Z. 74): „die Bewilligung erlischt, wenn das Vorhaben nicht binnen fünf Jahren nach Rechtskraft verwirklicht ist“; Befund (Z. 27): „Die Bewilligung erlischt nach fünf Jahren und ist **nie** vorher unwirksam (`erlischt_grenze`)“.
- **Lean-Code:** `def bewilligungErlischt (jahreSeitRechtskraft : Nat) : Bool := decide (5 < jahreSeitRechtskraft)` und `theorem erlischt_grenze : bewilligungErlischt 5 = false ∧ bewilligungErlischt 6 = true`.
- **Warum Klasse 3:**
  1. Die wesentliche Tatbestandsvoraussetzung „nicht verwirklicht“ fehlt im Modell (kein Parameter `verwirklicht : Bool`) und wird weder unter `Annahmen` noch unter `Nicht modelliert` als ausgeblendet genannt. Für ein fristgerecht verwirklichtes Vorhaben liefert `bewilligungErlischt 6 = true` fälschlich ein Erlöschen.
  2. Der Befund behauptet „nie vorher unwirksam“, `erlischt_grenze` beweist aber nur die zwei Einzelwerte `5` und `6` statt `∀ j, j ≤ 5 → bewilligungErlischt j = false`.

### 3.2 `AustrianLawLean/SbgCampG/Begriff.lean`, `leerstandErloeschen` (Z. 11, 84–91)
- **Gesetzestext (§ 12 Abs 3 S.CampG, in Z. 11 zitiert):** „Die Fristen gemäß **Abs 1 lit c** und Abs 2 können über Ansuchen einmalig um zwei Jahre verlängert werden, wenn dafür besonders berücksichtigungswürdige Gründe glaubhaft gemacht werden.“
- **Lean-Code:** `leerstandErloeschen` kennt nur die feste 3-Jahres-Grenze (`3 < jahreOhneBetrieb`), ohne Verlängerungsparameter (anders als `beseitigungsFristJahre` für Abs 2).
- **Warum Klasse 3:** Eine im Dateikopf ausdrücklich zitierte gesetzliche Ausnahme/Verlängerungsmöglichkeit (Verlängerung der Frist nach § 12 Abs 1 lit c auf 5 Jahre) bleibt im Modell unberücksichtigt und wird unter `Annahmen` bzw. `Nicht modelliert` nicht offengelegt.
- **Gegenbeispiel:** Bei nach § 12 Abs 3 verlängerter Frist erlischt das Betriebsrecht nach 4 Jahren Stillstand noch nicht; `leerstandErloeschen 4 true` gibt dennoch `true` aus.

### 3.3 `AustrianLawLean/Fragen/Campingplatz.lean`, `frage_kaernten_dauer` (Z. 41–45)
- **Behauptung (Frage/Antwort):** „Unsere Errichtungsbewilligung ist rechtskräftig, und wir haben beide möglichen Verlängerungen **beantragt**. Gilt sie danach noch?“ — Antwort: „**Ja**, sie gilt höchstens sechs Jahre ab Rechtskraft … **Annahme:** Die Jahre sind ganze Jahre (Lesart).“
- **Lean-Code:** `wirksamkeitsdauerJahre 2 = some 6 ∧ wirksamkeitsdauerJahre 3 = none`.
- **Warum Klasse 3:** Ein bloßer Antrag verlängert die Bewilligung noch nicht; § 10 Abs 2 K-CPG setzt voraus, dass „in der Zwischenzeit kein Versagungsgrund eingetreten ist“ (was hier nicht einmal als Annahme der Frage genannt wird). Außerdem beweist `frage_kaernten_dauer` nur zwei Einzelwerte (`2` und `3`), nicht die allgemeine Obergrenze „höchstens sechs Jahre“ (diese steht erst in `KtnCPG.Bewilligung.dauer_hoechstens_sechs`).

### 3.4 `AustrianLawLean/NOeCPG/Ausstattung.lean`, `## Befunde` (Z. 20–21) vs. `achter_genuegt`, `achter_knapp`, `achter_monoton` (Z. 62–74)
- **Behauptung im Befund:** „Die Anzahl deckt jede Zahl von Standplätzen, und ein Gerät weniger deckte nicht mehr alle“ (`achter_genuegt`, `achter_knapp`) sowie „Mehr Standplätze verlangen nie weniger Einrichtungen“ (`achter_monoton`).
- **Lean-Code:** Alle drei allgemeinen Theoreme sind ausschließlich für `achterGruppe` bewiesen, nicht für `zwanzigerGruppe` (Duschen) und `dreissigerGruppe` (Geschirr-/Wäschespülbecken). Zudem trägt `achter_knapp` die Zusatzhypothese `h : 0 < n`, die der Befund verschweigt (für `n = 0` gilt `8 * (0 - 1) = 0`, nicht `< 0`).
- **Warum Klasse 3:** Der Befund formuliert allgemein für alle Einrichtungen und alle Standplatzzahlen, die Theoreme decken aber nur eine der drei Gruppen ab und setzen für die Knappheit `0 < n` voraus.

### 3.5 `AustrianLawLean/SbgCampG/Stellplatz.lean`, `mobilheimZulaessig` (Z. 10, 28–30, 99–100)
- **Gesetzestext (§ 7c Abs 2 S.CampG):** Satz 1 verlangt jederzeitige Ortsbeweglichkeit von Mobilheimen samt Zubehör, Satz 2 verbietet bauliche Anlagen im Zusammenhang mit Mobilheimen, Satz 3 (im Dateikopf Z. 10 ungenau als „Satz 3 und 4“ bezeichnet) verlangt freistehend, eingeschossig, nicht unterkellert, kein Vorzelt.
- **Lean-Code:** `Mobilheim` und `mobilheimZulaessig` prüfen nur die vier Merkmale aus Satz 3.
- **Warum Klasse 3:** Satz 1 und Satz 2 des § 7c Abs 2 S.CampG sind weder modelliert noch unter `## Nicht modelliert` ausgewiesen; ein nicht ortsbewegliches Mobilheim oder eines mit baulicher Anlage gilt im Modell als zulässig (`mobilheimZulaessig = true`).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/SbgCampG/Stellplatz.lean`, `## Befunde` (Z. 24)
- **Befund:** Verweist auf `` `kfz_genuegt` ``.
- **Lean-Code:** Dieser Bezeichner existiert nicht; die Definition heißt `kfzGenuegt` (Z. 40), der Grenzsatz `kfz_grenze` (Z. 43).

### 4.2 `AustrianLawLean/SbgCampG/Stellplatz.lean`, `mobilheimZulaessig` / `## Befunde` (Z. 23, 102–116)
- **Befund/Sätze:** Der Befund nennt nur `mobilheim_zulaessig` (Positivfall) und behauptet „Fehlt eine Eigenschaft, ist das Mobilheim unzulässig“. Die Negativ-Sätze decken `unterkellert`, `vorzelt` und `eingeschossig` ab, aber `freistehend = false` fehlt.
- **Vorschlag:** `theorem mobilheim_nicht_freistehend_unzulaessig : mobilheimZulaessig ⟨false, true, false, false⟩ = false := by decide`.

### 4.3 `AustrianLawLean/KtnCPG/Bewilligung.lean`, `dauer_none_ab_drei` (Z. 63–64)
- **Theoremname vs. Aussage:** `dauer_none_ab_drei` beweist nur den Einzelwert `wirksamkeitsdauerJahre 3 = none`, nicht `∀ v, 3 ≤ v → wirksamkeitsdauerJahre v = none`.
- **Vorschlag:** Allquantifizieren (`theorem dauer_none_ab_drei (v : Nat) (h : 3 ≤ v) : wirksamkeitsdauerJahre v = none`).

### 4.4 `AustrianLawLean/SbgCampG/Begriff.lean`, `beseitigungsFristJahre` (Z. 94–101) und `mobilheim_ab_erstem` (Z. 68–70)
- **Fehlende Randfall-Sätze:**
  - Für `beseitigungsFristJahre` fehlen der konkrete Wert bei Verlängerung (`beseitigungsFristJahre true = 5`; `beseitigung_hoechstens_fuenf` beweist nur `≤ 5`). Vorschlag: `theorem beseitigung_mit_verlaengerung : beseitigungsFristJahre true = 5 := by decide`.
  - `mobilheim_ab_erstem` prüft bei `mobilheimStellplaetze = 1` nur die Gäste-Grenze (`10` vs. `9`), nicht den Übergang `mobilheimStellplaetze = 0` vs. `1` bei gleicher Stellplatzzahl (`< 6`). Vorschlag: `theorem mobilheim_schwelle : istCampingplatz ⟨8, 10, 0, 0⟩ = false ∧ istCampingplatz ⟨8, 10, 0, 1⟩ = true := by decide`.

### 4.5 `AustrianLawLean/NOeCPG/Ausstattung.lean`, Dateikopf (Z. 2, 6–7) und Aufrundungsfunktionen (Z. 37–57)
- **Fehlendes Zitat & unterer Rand:** § 6 Abs 4 NÖ CPG (200-m-Abstand, `wasserWegGenuegt`) wird im Modul modelliert, fehlt aber in Titel und `Zitat:`-Abschnitt des Dateikopfs. Bei `achterGruppe`, `zwanzigerGruppe` und `dreissigerGruppe` ist jeweils der Übergang `1 → 2` (`8/9`, `20/21`, `30/31`) abgesichert, nicht aber der untere Übergang `0 → 1`.
- **Vorschlag:** § 6 Abs 4 im Dateikopf zitieren und z. B. `theorem gruppen_null_eins : achterGruppe 0 = 0 ∧ achterGruppe 1 = 1 ∧ zwanzigerGruppe 0 = 0 ∧ zwanzigerGruppe 1 = 1 ∧ dreissigerGruppe 0 = 0 ∧ dreissigerGruppe 1 = 1 := by decide` ergänzen.

### 4.6 `AustrianLawLean/NOeCPG/Errichtung.lean`, `## Befunde` (Z. 23) und `## Nicht modelliert` (Z. 29)
- **Textunschärfen:**
  - `## Befunde` Z. 23 behauptet „Alle Beträge dazwischen sind im Rahmen“ unter Verweis auf `strafe_grenzen`, das nur die vier Randwerte `220, 7300, 219, 7301` beweist (kein Allquantor).
  - `## Nicht modelliert` Z. 29 spricht von „die Mehrheit der Übertretungstatbestände in § 11 Abs 1“, tatsächlich ist jedoch keiner der Tatbestände des § 11 Abs 1 (und auch nicht die Ersatzfreiheitsstrafe bis zu 2 Wochen aus § 11 Abs 2) modelliert.

### 4.7 `AustrianLawLean/KtnCPG/Bewilligung.lean`, Dateikopf `Zitate` (Z. 11)
- **Falsche Stellenangabe:** Das Zitat aus § 15 Abs 1 K-CPG („… begeht eine Verwaltungsübertretung und ist … mit einer Geldstrafe bis 2.500 Euro zu bestrafen.“) wird als `(Einleitung)` bezeichnet, ist im Gesetz aber der Schlussteil nach lit. a bis g.

---

Funde: Klasse 1: 0, Klasse 2: 5, Klasse 3: 5, Klasse 4: 7

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Frage „zehn Zelte“ | Frage auf „Platz für zehn Campinggäste“ umgestellt; Annahme nennt die Gästezahl, nicht die Zelte (`Fragen/Campingplatz.lean`). |
| 2.2 Salzburg „neun Mobilheime“ | Frage nennt die Ausrichtung auf neun Gäste (`Fragen/Campingplatz.lean`). |
| 2.3 „eröffnen“ statt „Errichtung“ | Frage auf den Beginn der Errichtung umgestellt; Fertigstellung und § 4 als nicht Gegenstand benannt. |
| 2.4 Befund „sagt nur, ob die Schwelle überschritten ist“ | Befund korrigiert: die Schwelle ist mit der Bescheid-Feststellung verknüpft (`SbgCampG/Begriff.lean`). |
| 2.5 „Strafrahmen 1 000 bis 25 000“ | Nicht-modelliert-Angabe auf drei Strafobergrenzen (25 000, 10 000, 1 000) korrigiert (`SbgCampG/Stellplatz.lean`). |
| 3.1 Erlöschen ohne „nicht verwirklicht“ | `bewilligungErlischt` nimmt die Tatsache `verwirklicht` auf; `erlischt_vor_ablauf_nie` allquantifiziert. |
| 3.2 Verlängerung nach § 12 Abs 3 für lit c fehlt | `leerstandErloeschen` nimmt `verlaengert` auf; Schwelle 5 bei Verlängerung (`leerstand_verlaengert`). |
| 3.3 „beantragt“ und nur Einzelwerte | Frage auf „bewilligt“ umgestellt, Annahme „kein Versagungsgrund“ ausgewiesen; Obergrenze bleibt in `dauer_hoechstens_sechs`. |
| 3.4 Allgemeinsätze nur für achter-Gruppe | Befund auf die achter-Gruppe eingeschränkt; `zwanzig_genuegt`, `dreissig_genuegt`, `gruppen_null_eins` ergänzt. |
| 3.5 Satz 1 und 2 des § 7c Abs 2 | Im Kopf als nicht modelliert ausgewiesen; `mobilheim_nicht_freistehend_unzulaessig` ergänzt. |
| 4.1 `kfz_genuegt` | Verweis auf `kfz_grenze` korrigiert. |
| 4.2 freistehend fehlt im Gegenbeispiel | `mobilheim_nicht_freistehend_unzulaessig` ergänzt. |
| 4.3 `dauer_none_ab_drei` nur Einzelwert | Allquantifiziert (`∀ v, 3 ≤ v → …`). |
| 4.4 Randfälle fehlen | `beseitigung_mit_verlaengerung`, `mobilheim_schwelle` ergänzt. |
| 4.5 § 6 Abs 4 nicht im Kopf, Null-Übergang | § 6 Abs 4 zitiert; `gruppen_null_eins` ergänzt. |
| 4.6 „alle Beträge dazwischen“ und § 11 Abs 1 | `strafe_intervall` allquantifiziert; Nicht-modelliert-Angabe auf § 11 Abs 1 Z 1 bis 4 und Ersatzfreiheitsstrafe korrigiert. |
| 4.7 „(Einleitung)“ | Zitat als „Schluss nach lit a bis g“ bezeichnet. |
