# Semantische Prüfung: Wohnbauförderung Tirol, Kärnten, Vorarlberg, Salzburg

Geprüfte Dateien:
* `AustrianLawLean/TirWFG/Foerderungswerber.lean`
* `AustrianLawLean/KtnWBFG/Foerderungswerber.lean`
* `AustrianLawLean/VbgWBFG/Foerderungswerber.lean`
* `AustrianLawLean/SbgWFG/Foerderungswerber.lean`
* `AustrianLawLean/Fragen/WohnbaufoerderungVier.lean`

Prüfmaßstab: `SKILL.md` (Prüfachse 1: Rechtstext/Judikatur ↔ Lean-Modell; Prüfachse 2: Prosa ↔ Lean-Satz) gegen die beigefügten RIS-Normtexte unter `sources/`.

---

## Kurzbewertung der 10 Prüfpunkte

1. **Tirol §§ 7, 17:** Baurecht (`50 ≤ baurechtJahre`, Rand 49/50) und die Grundstruktur von § 7 passen, aber `staatsbuergerFehlt` vergisst natürliche Personen bei `.mietwohnbau` und `.wohnheim` (Klasse 2), `## Befunde` nennt ein nicht existierendes Theorem `beihilfe_fuenf_jahre` für nicht modellierte Beihilfen (Klasse 3) sowie zwei falsche Satznamen (Klasse 4), und `eigenmittel_pflicht` prüft weder Leasing noch Wohnheim (Klasse 3).
2. **Kärnten §§ 5 Z 21–22, 5a:** Kumulative Geltung von § 5 Z 21 lit a–f („und“ zwischen lit e und f), Beträge (48 000 / 74 000 / +7 000 €), ganzzahlige Staffelgrenzen (10/20/30 % mit `≤`) und Kürzungen (25/50/75 %, > 30 % `versagt`) stimmen mit dem Gesetzestext überein. Offen sind die ungeprüfte VPI-Verordnung und die ungenaue Aussage zur „ungeklärten“ Reichweite des § 25 Abs 2 Z 8 (je Klasse 4).
3. **Kärnten §§ 15 Abs 3, 22 Abs 1 Z 5, 12:** Die Tabellenwerte (50 bis 125 m²) und Ersterwerbsgrenzen (130/150 m²) stimmen. Der Docstring von `nutzflaeche_grenzen` widerspricht jedoch § 15 Abs 1 („unabhängig von der Nutzfläche“) und behauptet mehr als bewiesen (Klasse 2); die Lesart zu § 22 Abs 1 Z 12 ist ungenutzt und steht im Widerspruch zur Systematik von § 22 Abs 1 Z 5 (Klasse 3).
4. **Vorarlberg §§ 4 Abs 2 Satz 2, 10 Abs 1 lit a, VwGH Ra 2017/01/0013:** 20-Jahres-Grenze (19/20) stimmt. Schwerwiegende Modellfehler: `neubauFeststehendAusgeschlossen` verlangt bei `.mietwohnung` weiterhin `bedarfDringend` entgegen § 4 Abs 2 Satz 2 (Klasse 2), `ergebnis` ignoriert bei `.erneuerung` die Einkommensgrenze des § 10 Abs 2 vollständig (Klasse 2), und `Werber.anderer` umgeht § 4 Abs 1 (Klasse 2). Die Einordnung von VwGH Ra 2017/01/0013 im Befund enthält ein nicht belegtes Zitat (`„soziale Leistung“`) und ungenaue Bezeichnungen (Klasse 3).
5. **Vorarlberg § 16 (Wohnbeihilfe):** `wohnbeihilfe_fallend` hat die richtige Richtung (`e1 ≤ e2 → beihilfe e2 ≤ beihilfe e1`). Unschärfen bei der Einordnung von „nie negativ“ (folgt schon aus § 15, `wohnbeihilfe_nie_negativ` entfaltet nur `Nat`-Subtraktion), bei der Abrundung des Abzugs und beim konstant gehaltenen Hundertsatz (Klasse 4).
6. **Salzburg § 11 (Wohnnutzfläche):** Tabelle (55/65/80/90/+10 m²), Deckel 150 m², 9 → 140 / 10 → 150 m², Monotonie und Zählung („nahestehende Personen“) stimmen mit dem Wortlaut überein; Rechenbeispiele für 1–3 Personen fehlen (Klasse 4).
7. **Salzburg § 21 Abs 2 Z 3, Z 4 lit a:** `≤ 12` (12/13 Monate) und striktes `< 400` („unterschreitet“, 399/400 m²) sind gut begründet und beidseitig geprüft. Die gesetzliche Ausnahme für den Erwerb durch Erstmieter/Erstmieterin in Z 3 lit a wurde jedoch übersehen (Klasse 3).
8. **Salzburg § 8 Abs 1 Z 5, Abs 2 und Abs 3 (Aufgabefrist):** Die Fristerstreckung auf bis zu 3 Jahre steht in **§ 8 Abs 3 Satz 3**, nicht in § 8 Abs 2 (Klasse 2). Die gesetzlichen Absehensgründe des § 8 Abs 3 (Dienstnehmerwohnung, Miteigentum, Wohn-/Fruchtgenussrecht/Austragwohnung) fehlen vollständig (Klasse 3), und `frist_zwoelf_monate` beweist den mittleren Zweig (13–36 Monate) nicht (Klasse 3).
9. **Fragen:** Alle Antworten außer `frage_sbg_flaeche` beginnen mit Ja/Nein (Klasse 4). Die Kärntner Kürzungsrechnung (100 000 € bei 4 Personen = 88 000 € Grenze → +13,6 % → 50 % Kürzung) stimmt rechnerisch; `frage_ktn_cent`, `frage_sbg_uebergabe` und `frage_sbg_flaeche` enthalten jedoch zu weite Aussagen bzw. übersehene Ausnahmen (Klasse 3).
10. **Befunde und Docstrings:** Mehrere Abweichungen zwischen Prosa und Lean-Satz (fehlende/falsche Satznamen in Tirol, nur Einzelbeispiel in Salzburg `ohne_staatsbuerger_nein`, unbewiesene Teile in `nutzflaeche_grenzen`, `eigenmittel_pflicht` und `frist_zwoelf_monate`).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle geprüften Ungleichungen und Monotoniesätze (`grenze_monoton`, `wohnbeihilfe_fallend`, `flaeche_monoton`, `kuerzungProzent`, `grundstueckOk`, `uebergabeOk`, `fristWertung`) zeigen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Tirol: Staatsbürgerschaftserfordernis für natürliche Personen bei Mietwohnbau und Wohnheim fehlt im Modell
* **Datei / Deklaration:** `AustrianLawLean/TirWFG/Foerderungswerber.lean`, `staatsbuergerFehlt` (Z. 150–154), `## Befunde` (Z. 59–61)
* **Wortlaut der Quelle (`sources/LTI40051022.txt`, § 17 Abs 2 lit a TWFG 1991):**
  > „Förderungskredite dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen österreichischen Staatsbürgern 1. für die Errichtung, den Erwerb und die Vergrößerung von Eigenheimen und Wohnungen, 2. für die Sanierung von Eigenheimen und Wohnungen, […] 3. für die Errichtung und die Sanierung von Wohnheimen, […]“
* **Was Code und Prosa sagen:** `## Befunde` behauptet allgemein: „Bei Förderungskrediten für natürliche Personen ist das ein feststehender Ausschluss.“ Die Funktion `staatsbuergerFehlt` prüft `!f.staatsbuergerOderGleichgestellt` jedoch nur für `(.natuerlichePerson, .eigenheim)` und `(.natuerlichePerson, .verdichteteWohnung)` und gibt für alle anderen Kombinationen (`| _, _ => false`) `false` zurück.
* **Gegenbeispiel:** Für `f := { beispielEigenheim with vorhaben := .mietwohnbau, staatsbuergerOderGleichgestellt := false }` liefert `staatsbuergerFehlt f = false` und `ergebnis f = .ja`. Gleiches gilt für `.wohnheim` mit `eigenmittelAufgebracht := true`. Das widerspricht § 17 Abs 2 lit a Z 1 und Z 3 TWFG 1991 sowie dem Befund.

### 2.2 Kärnten: Docstring von `nutzflaeche_grenzen` widerspricht § 15 Abs 1 K-WBFG 2017 und dem eigenen Theorem
* **Datei / Deklaration:** `AustrianLawLean/KtnWBFG/Foerderungswerber.lean`, `nutzflaeche_grenzen` (Z. 254–257)
* **Wortlaut der Quelle (`sources/LKT40017392.txt`, § 15 Abs 1 und Abs 3 K-WBFG 2017):**
  > „(1) Förderungen für die Errichtung von Wohnraum nach § 14 dürfen unabhängig von der Nutzfläche der Wohnung gewährt werden. […] (3) Die förderbare Nutzfläche beträgt bei einer Haushaltsgröße von einer Person 50 m², […]“
* **Was Code und Prosa sagen:** Der Docstring lautet: „Nutzfläche § 15 Abs 3: bei einer Person 50 m² (zulässig) und 51 m² (nicht); bei sechs Personen 115 m², bei sieben 125 m².“
* **Warum das ein Fehler ist:** Erstens beweist `nutzflaeche_grenzen` nur `foerderbareNutzflaecheM2 1 = 50 ∧ foerderbareNutzflaecheM2 6 = 115 ∧ foerderbareNutzflaecheM2 7 = 125` — über 51 m² oder eine Unzulässigkeit steht im Theorem nichts. Zweitens widerspricht „51 m² (nicht)“ ausdrücklich § 15 Abs 1 K-WBFG 2017: Bei der Errichtung nach § 14 darf die Förderung unabhängig von der tatsächlichen Wohnungsnutzfläche gewährt werden; § 15 Abs 3 regelt nur die *förderbare* Nutzfläche (Bemessungsgrundlage), keine Zulässigkeitsgrenze.

### 2.3 Vorarlberg: Mietwohnungs-Ausnahme des § 4 Abs 2 Satz 2 nimmt auch lit a (dringender Wohnbedarf) aus
* **Datei / Deklaration:** `AustrianLawLean/VbgWBFG/Foerderungswerber.lean`, `neubauFeststehendAusgeschlossen` (Z. 149–151), `ergebnis` (Z. 166–172)
* **Wortlaut der Quelle (`sources/LVB40004993.txt`, § 4 Abs 2 WFG 1989):**
  > „Natürlichen Personen darf eine Förderung nur gewährt werden, wenn a) sie den geförderten Wohnraum zur Deckung ihres ständigen, dringenden Wohnbedarfes benötigen, und b) ihr monatliches Haushaltseinkommen die festgelegten Grenzen (§ 18 Abs. 1 lit. e) nicht übersteigt. Dies gilt nicht für Förderungen zur Errichtung und zum Ersterwerb von Mietwohnungen.“
* **Was der Code sagt:** `einkommensgrenzeGilt` nimmt `.mietwohnung` nur von lit b (Einkommensgrenze) aus. `neubauFeststehendAusgeschlossen` verlangt hingegen weiterhin `!f.bedarfDringend` (lit a) für jede natürliche Person — also auch bei `.mietwohnung`.
* **Gegenbeispiel:** Eine natürliche Person, die eine Mietwohnung zur Vermietung errichtet (`vorhaben := .mietwohnung`, `bedarfDringend := false`, alle übrigen Voraussetzungen `true`), erhält im Modell `ergebnis f = .nein`, obwohl „Dies gilt nicht“ in § 4 Abs 2 Satz 2 den gesamten Abs 2 (lit a und lit b) ausschließt. (Auch der Docstring von `beispielMietwohnungOffen`, Z. 201, formuliert irreführend „Eine Person mietet eine Mietwohnung zur Errichtung“.)

### 2.4 Vorarlberg: `ergebnis` ignoriert bei Erneuerung die Einkommensgrenze des § 10 Abs 2 vollständig
* **Datei / Deklaration:** `AustrianLawLean/VbgWBFG/Foerderungswerber.lean`, `ergebnis` (Z. 161–165)
* **Wortlaut der Quelle (`sources/LVB40033014.txt`, § 10 Abs 2 WFG 1989):**
  > „Eigentümer und Mieter, welche die geförderte Wohnung selbst bewohnen, können Förderungen nur erhalten, wenn sie die österreichische Staatsbürgerschaft besitzen oder nach dem Recht der Europäischen Union oder aufgrund eines Staatsvertrages gleichzustellen sind und das monatliche Haushaltseinkommen die festgelegten Grenzen (§ 18 Abs. 1 lit. e) nicht übersteigt.“
* **Was der Code sagt:** Im Zweig `| .erneuerung =>` prüft `ergebnis` nur `erneuerungFeststehendAusgeschlossen f` und `f.staatsbuergerOderGleichgestellt`, aber **nicht** `f.haushaltseinkommenInGrenze` (obwohl `einkommensgrenzeGilt` für `.erneuerung` sogar `true` liefert, aber in diesem Zweig nie aufgerufen wird).
* **Gegenbeispiel:** Für `f := { beispielErneuerung20 with haushaltseinkommenInGrenze := .nein }` (und ebenso für `.offen`) liefert `ergebnis f = .ja`, im direkten Widerspruch zu § 10 Abs 2 WFG 1989.

### 2.5 Vorarlberg: `Werber.anderer` umgeht die allgemeinen Voraussetzungen des § 4 Abs 1 (Finanzierung, Grund)
* **Datei / Deklaration:** `AustrianLawLean/VbgWBFG/Foerderungswerber.lean`, `neubauFeststehendAusgeschlossen` (Z. 149–151), `ergebnis` (Z. 166–172)
* **Wortlaut der Quelle (`sources/LVB40004993.txt`, § 4 Abs 1 WFG 1989):**
  > „Eine Förderung von Wohnraum (§ 3 Abs. 2) darf nur gewährt werden, wenn der Förderungswerber nachweist a) die gesicherte Finanzierung, […] e) das Eigentum oder das Baurecht am Baugrundstück.“
* **Was der Code sagt:** `neubauFeststehendAusgeschlossen` beginnt mit `f.werber = .natuerlichePerson && …`. Für `f.werber = .anderer` (Gemeinde, gemeinnützige Bauvereinigung usw.) ist `neubauFeststehendAusgeschlossen` daher stets `false`, und `ergebnis` gibt `.ja` zurück.
* **Gegenbeispiel:** Für `f := { beispielEigenheim with werber := .anderer, finanzierungGesichert := false, eigentumOderBaurecht := false }` liefert `ergebnis f = .ja`, obwohl § 4 Abs 1 lit a und e für alle Förderungswerber nach § 3 Abs 2 gelten. (Wenn `Werber.anderer` nicht geprüft werden soll, dürfte `ergebnis` nach `SKILL.md` Prüfachse 1 Punkt 4 nicht `.ja` ausgeben.)

### 2.6 Salzburg: Falsche Absatzangabe — die Fristerstreckung auf 3 Jahre steht in § 8 Abs 3, nicht in § 8 Abs 2
* **Datei / Deklaration:** `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, Zitat (Z. 19–21), `## Befunde` (Z. 56–57), `## Lesarten` (Z. 82), `Fall.erstreckungAbs2` (Z. 106–107), `fristWertung` (Z. 127–132), `frist_zwoelf_monate` (Z. 222)
* **Wortlaut der Quelle (`sources/LSB40028949.txt`, § 8 Abs 2 und Abs 3 S.WFG 2025):**
  > „(2) Von der Voraussetzung der Volljährigkeit (Abs 1 Z 2) kann aus wichtigen Gründen abgesehen werden. (3) Von der Voraussetzung der Aufgabe des Eigentumsrechtes (Abs 1 Z 5) ist bei Bezug einer Dienstnehmerwohnung abzusehen. Ebenso kann von dieser Voraussetzung abgesehen werden, wenn: 1. […] 2. […] In anderen Fällen als nach den Z 1 und 2 kann bei Vorliegen berücksichtigungswürdiger Gründe die Frist zur Aufgabe der Rechte an der bisherigen Wohnung – auch mehrmals – auf insgesamt drei Jahre erstreckt werden.“
* **Was Code und Prosa sagen:** Durchgängig wird die Erstreckung auf drei Jahre „§ 8 Abs 2“ bzw. „§ 8 Abs 2 Satz 3“ zugeschrieben (bis in den Feldnamen `erstreckungAbs2`). § 8 Abs 2 hat jedoch nur einen einzigen Satz (Ausnahme von der Volljährigkeit); die Fristerstreckung steht in **§ 8 Abs 3 Satz 3**.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / übersehene Ausnahmen

### 3.1 Tirol: Befund zu § 17 Abs 4 (`beihilfe_fuenf_jahre`) verweist auf nicht existierendes Theorem; Beihilfen nicht modelliert
* **Datei / Deklaration:** `AustrianLawLean/TirWFG/Foerderungswerber.lean`, `## Befunde` (Z. 62–64)
* **Was die Prosa sagt:** „**Die Beihilfe kennt eine andere Staatsbürgerregel** (`beihilfe_fuenf_jahre`): Neben Staatsbürgern genügen nach § 17 Abs 4 lit b fünf Jahre Hauptwohnsitz in Tirol.“
* **Was der Code enthält:** Es gibt weder ein Theorem `beihilfe_fuenf_jahre` noch irgendeine Modellierung von Beihilfen oder Hauptwohnsitzjahren in der Datei.

### 3.2 Tirol: `eigenmittel_pflicht` beweist weder Wohnheim noch Leasing
* **Datei / Deklaration:** `AustrianLawLean/TirWFG/Foerderungswerber.lean`, `eigenmittel_pflicht` (Z. 232–237), `## Befunde` (Z. 56–58)
* **Was die Prosa sagt:** `## Befunde` stützt auf `eigenmittel_pflicht`, dass Eigenmittel bei verdichteter Bauweise und beim Wohnheim verlangt werden und bei Eigenheim, Mietwohnbau und Leasing entfallen.
* **Was der Code beweist:** `eigenmittel_pflicht` prüft nur `beispielVerdichtetOhneEigenmittel`, `beispielEigenheim` und `beispielMietwohnbauOhneEigenmittel`. Weder `.wohnheim` noch `leasing := true` noch `istErrichtungOderErsterwerb := false` kommen in irgendeinem Beispiel oder Theorem vor.

### 3.3 Kärnten: Ungenutzte und systematisch fragwürdige Lesart zu § 22 Abs 1 Z 12
* **Datei / Deklaration:** `AustrianLawLean/KtnWBFG/Foerderungswerber.lean`, `## Lesarten` (Z. 70–71)
* **Wortlaut der Quelle (`sources/LKT40011842.txt`, § 22 Abs 1 Z 5 und Z 12 K-WBFG 2017):**
  > „5. die Nutzfläche jeder Wohnung 130 m², bei mehr als fünf im gemeinsamen Haushalt lebenden Personen 150 m² nicht übersteigt, […] 12. die förderbare Nutzfläche § 15 Abs. 3 entspricht.“
* **Warum das ein Fund ist:** Die Lesart „‚entspricht‘ in § 22 Abs 1 Z 12 heißt ‚nicht größer als‘“ ist im Lean-Code nirgends implementiert (es gibt keine Prüfung der Wohnungsgröße gegen `foerderbareNutzflaecheM2`). Zudem wäre Z 5 (Obergrenze 130/150 m²) praktisch gegenstandslos, wenn Z 12 die zulässige Wohnungsnutzfläche bereits auf 50–125 m² begrenzte; Z 12 verweist auf § 15 Abs 3 als Bemessungsgrundlage der *förderbaren* Nutzfläche.

### 3.4 Vorarlberg: Unbelegtes Zitat `„soziale Leistung“` und ungenaue Einordnung zu VwGH Ra 2017/01/0013
* **Datei / Deklaration:** `AustrianLawLean/VbgWBFG/Foerderungswerber.lean`, `## Rechtsprechung` (Z. 47–50), `## Befunde` (Z. 65–67)
* **Was die Prosa sagt:** Z. 47 spricht vom „Vorgänger ‚WFG Vlbg 1989‘ (Fassung bis 2015)“. Z. 65–66 behauptet im Befund: „Sie wird neben der Wohnbauförderung als ‚soziale Leistung‘ gewährt.“
* **Warum das ein Fund ist:** Erstens ist das WFG 1989 (LGBl. Nr. 31/1989) kein Vorgängergesetz, sondern das hier modellierte geltende Gesetz selbst (nur in früherer Fassung). Zweitens kommt die in Anführungszeichen gesetzte Wendung `„soziale Leistung“` weder im zitierten Rechtssatz VwGH Ra 2017/01/0013 noch in §§ 15–16 WFG 1989 vor. Drittens steht die Wohnbeihilfe nicht „neben der Wohnbauförderung“, sondern bildet den 4. Abschnitt des WFG 1989 selbst.

### 3.5 Salzburg: Übersehene gesetzliche Ausnahmen in § 8 Abs 3 (Absehen von der Aufgabepflicht)
* **Datei / Deklaration:** `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, `fristWertung` (Z. 127–132), `## Befunde` (Z. 55–57), `## Nicht modelliert` (Z. 65–76)
* **Wortlaut der Quelle (`sources/LSB40028949.txt`, § 8 Abs 1 Z 5 und Abs 3 S.WFG 2025):**
  > „5. sich verpflichtet, ihre Rechte an der Wohnung […] binnen einem Jahr nach Bezug der geförderten Wohnung vorbehaltlich Abs 3 aufzugeben […] (3) Von der Voraussetzung der Aufgabe des Eigentumsrechtes (Abs 1 Z 5) ist bei Bezug einer Dienstnehmerwohnung abzusehen. Ebenso kann von dieser Voraussetzung abgesehen werden, wenn: 1. an der Wohnung lediglich Miteigentum besteht oder 2. die Wohnung von den Voreigentümern auf der Grundlage eines grundbücherlich einverleibten Wohn- oder Fruchtgenussrechts oder künftig als Austragwohnung verwendet wird.“
* **Was Code und Prosa sagen:** `## Befunde` und `fristWertung` behaupten ohne Einschränkung, über 36 Monate sei die Frist „darüber nie“ zulässig. Die drei Absehenstatbestände des § 8 Abs 3 sind weder modelliert noch in `## Nicht modelliert` genannt.

### 3.6 Salzburg: `frist_zwoelf_monate` beweist den mittleren Zweig (13 bis 36 Monate) nicht mit
* **Datei / Deklaration:** `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, `frist_zwoelf_monate` (Z. 222–232)
* **Was der Docstring sagt:** „bis zwölf Monate `ja`, zwischen zwölf und sechsunddreißig Monaten die Erstreckung (Wertung), darüber `nein`.“
* **Was der Lean-Satz beweist:** Nur `(f.aufgabefristMonate ≤ 12 → fristWertung f = .ja) ∧ (36 < f.aufgabefristMonate → fristWertung f = .nein)`. Der mittlere Fall (`12 < f.aufgabefristMonate ∧ f.aufgabefristMonate ≤ 36 → fristWertung f = f.erstreckungAbs2`) fehlt im Theorem.

### 3.7 Salzburg: Übersehene Erstmieter-Ausnahme in § 21 Abs 2 Z 3 lit a
* **Datei / Deklaration:** `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, `uebergabeOk` (Z. 138–140), `## Nicht modelliert` (Z. 65–76); `AustrianLawLean/Fragen/WohnbaufoerderungVier.lean`, `frage_sbg_uebergabe` (Z. 105–111)
* **Wortlaut der Quelle (`sources/LSB40028962.txt`, § 21 Abs 2 Z 3 lit a S.WFG 2025):**
  > „3. im Zeitpunkt der Einbringung des Förderungsansuchens nicht länger als zwölf Monate zurückliegt: a) die Wohnungsübergabe im Fall des Abs 1 Z 1, ausgenommen im Fall des Erwerbs der Wohnung durch den Erstmieter bzw der Erstmieterin,“
* **Was Code und Prosa sagen:** Sowohl `uebergabeOk` als auch `frage_sbg_uebergabe` behandeln die 12-Monats-Frist als ausnahmslos; die Erstmieter-Ausnahme wird im Zitat (Z. 35) ausgelassen und in `## Nicht modelliert` nicht erwähnt.

### 3.8 Salzburg: `ohne_staatsbuerger_nein` beweist nur ein Einzelbeispiel statt der allgemeinen Behauptung
* **Datei / Deklaration:** `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, `ohne_staatsbuerger_nein` (Z. 249–251), `## Befunde` (Z. 62–63)
* **Was die Prosa sagt:** „Ohne Staatsbürgerschaft oder Gleichstellung nach § 9 gibt es keine Förderung (`ohne_staatsbuerger_nein`): Das ist ein feststehender Ausschluss (§ 8 Abs 1 Z 1), der die offene Einkommensfrage überlagert (`feststehend schlägt offen`).“
* **Was der Code beweist:** Im Gegensatz zu den Modulen für Tirol, Kärnten und Vorarlberg ist `ohne_staatsbuerger_nein` nicht allquantifiziert (`∀ f : Fall, f.staatsbuergerOderGleichgestellt = false → ergebnis f = .nein`), sondern prüft nur das einzelne Beispiel `ergebnis beispielOhneStaatsbuerger = .nein`.

### 3.9 Fragen (Kärnten): `frage_ktn_cent` verallgemeinert § 5a über seinen Anwendungsbereich hinaus
* **Datei / Deklaration:** `AustrianLawLean/Fragen/WohnbaufoerderungVier.lean`, `frage_ktn_cent` (Z. 67–72)
* **Wortlaut der Quelle (`sources/LKT40016129.txt`, § 5a Abs 1 K-WBFG 2017):**
  > „Wird in Fällen 1. der Förderung der Errichtung von Eigentum (II. Abschnitt), 2. der Förderung des Ersterwerbs von Wohnraum (IV. Abschnitt) oder 3. der Förderung der Sanierung […] jedoch ausschließlich im Bereich des § 25 Abs. 2 Z 8, die in § 5 Z 22 festgelegte höchstzulässige Jahreseinkommensgrenze geringfügig überschritten, so stellt dies keinen Versagungsgrund für die Förderung dar.“
* **Was Frage und Antwort sagen:** Die Frage fragt allgemein nach „eine Förderung“, die Antwort behauptet pauschal „Die Grenze selbst ist kein Versagungsgrund“, während das Theorem nur `ausgang .eigentum` prüft. Für andere Förderungen (z. B. Mietwohnungen nach dem III. Abschnitt oder allgemeine Sanierung) gilt § 5a nicht.

### 3.10 Fragen (Salzburg): `frage_sbg_flaeche` vermengt förderbare Nutzfläche mit höchstzulässiger Wohnungsgröße
* **Datei / Deklaration:** `AustrianLawLean/Fragen/WohnbaufoerderungVier.lean`, `frage_sbg_flaeche` (Z. 123–128)
* **Wortlaut der Quelle (`sources/LSB40028952.txt`, § 11 Abs 1–3 S.WFG 2025):**
  > „(1) Die förderbare Wohnnutzfläche beträgt: […] 4 [Personen] 90 [m²] […] (2) Abweichend zu Abs 1 beträgt die förderbare Wohnnutzfläche: 1. bei wachsenden Familien 90 m² […] 2. bei einem Alleinerzieher […] (3) Die förderbare Wohnnutzfläche gemäß Abs 1 und Abs 2 kann auf Ansuchen erhöht werden […]“
* **Warum das ein Fund ist:** Die Frage lautet „Wie groß darf eine geförderte Wohnung in Salzburg für vier Personen im Haushalt höchstens sein?“, die Antwort setzt dies mit „90 m² förderbare Wohnnutzfläche“ gleich, ohne klarzustellen, dass § 11 die *förderbare* Fläche regelt und Abs 2–3 Abweichungen/Erhöhungen (z. B. bei Pflegegeld oder Behinderung) vorsehen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Tirol: Zwei falsche bzw. verschriebene Satznamen in `## Befunde`
* **Datei / Deklaration:** `AustrianLawLean/TirWFG/Foerderungswerber.lean`, `## Befunde` (Z. 59 und Z. 65)
* **Befund:** Z. 59 nennt `kredit_natuerlich_staatsbuerger` (der Satz in Z. 247 heißt `ohne_staatsbuerger_nein` und gilt dort zudem nur für `f.vorhaben = .eigenheim`); Z. 65 nennt `begueunstigt_offen_bleibt` (Tippfehler; der Satz in Z. 254 heißt `beguenstigung_offen_bleibt`).

### 4.2 Tirol: § 7 Satz 1 verlangt Eigenmittel für Wohnheime nur bei Errichtung, nicht bei Ersterwerb
* **Datei / Deklaration:** `AustrianLawLean/TirWFG/Foerderungswerber.lean`, `eigenmittelNoetig` (Z. 136–142)
* **Wortlaut der Quelle (`sources/LTI40006180.txt`, § 7 Satz 1 TWFG 1991):** „für die Errichtung oder für den Ersterwerb von Wohnhäusern und von Wohnungen in verdichteter Bauweise oder für die Errichtung eines Wohnheimes“.
* **Befund:** Da `Fall.istErrichtungOderErsterwerb` beide Tatbestände zusammenfasst, löst auch ein (hypothetischer) Ersterwerb eines Wohnheimes im Modell die Eigenmittelpflicht aus.

### 4.3 Kärnten: VPI-Anpassungsverordnung nach § 5 Z 22 Satz 2–4 ungeprüft
* **Datei / Deklaration:** `AustrianLawLean/KtnWBFG/Foerderungswerber.lean`, `## Lesarten` (Z. 68–69), `hoechstEinkommenCent` (Z. 132–133)
* **Befund:** Der Dateikopf legt offen: „Ob eine Verordnung die Beträge inzwischen angepasst hat, ist nicht geprüft.“ Nach `SKILL.md` (Prüfachse 1 Punkt 6) ist bei gesetzlichen Indexierungs-/Verordnungsklauseln zu prüfen, ob eine Anpassungsverordnung die Beträge geändert hat.

### 4.4 Kärnten: § 25 Abs 2 Z 8 ist im Quellenbestand klar geregelt, nicht „ungeklärt“
* **Datei / Deklaration:** `AustrianLawLean/KtnWBFG/Foerderungswerber.lean`, `## Nicht modelliert` (Z. 77–78)
* **Wortlaut der Quelle (`sources/LKT40017394.txt`, § 25 Abs 2 Z 8 K-WBFG 2017):** „Erwerb von Bestandsobjekten mit höchstens zwei Wohnungen […] durch begünstigte Personen unter der Voraussetzung, dass das Bestandsobjekt die energetischen Mindeststandards aufweist oder eine zeitnahe energetische Sanierung des Bestandsobjektes erfolgt“.
* **Befund:** Die Beschränkung des Modells auf Eigentum und Ersterwerb ist nach § 5a Abs 1 Z 1–2 sachgerecht, aber die Formulierung „Die Reichweite dieser Einschränkung ist nicht geklärt (Lesart offen)“ trifft nicht zu, da § 25 (`LKT40017394`) im Dateikopf selbst zitiert ist und die Z 8 eindeutig beschreibt.

### 4.5 Kärnten & Salzburg: Fehlende Rechenbeispiele für Tabellen-Zwischenstufen
* **Datei / Deklaration:** `AustrianLawLean/KtnWBFG/Foerderungswerber.lean`, `nutzflaeche_grenzen` (Z. 254–257); `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, `flaeche_deckel` (Z. 244–247)
* **Befund:** Nach `SKILL.md` (Prüfachse 1 Punkt 2) braucht jeder Betrag in einer Formel ein Rechenbeispiel, in dem er das Ergebnis bestimmt. In Kärnten sind die Stufen für 2, 3, 4 und 5 Personen (65, 75, 90, 105 m²) in keinem Satz geprüft (Vorschlag: `foerderbareNutzflaecheM2 2 = 65 ∧ … ∧ foerderbareNutzflaecheM2 5 = 105`); in Salzburg fehlen Sätze für 1, 2 und 3 Personen (55, 65, 80 m²; Vorschlag: `wohnnutzflaecheM2 1 = 55 ∧ wohnnutzflaecheM2 2 = 65 ∧ wohnnutzflaecheM2 3 = 80`).

### 4.6 Vorarlberg: Wohnbeihilfe (§ 16) — Einordnung „nie negativ“, `Nat`-Rundung und implizite Annahme in `## Befunde`
* **Datei / Deklaration:** `AustrianLawLean/VbgWBFG/Foerderungswerber.lean`, `wohnbeihilfeHoehe` (Z. 180–182), `wohnbeihilfe_fallend` (Z. 244–250), `wohnbeihilfe_nie_negativ` (Z. 252–256), `## Befunde` (Z. 62–64), `## Lesarten` (Z. 90–92)
* **Befund:**
  1. Dass die Wohnbeihilfe nicht negativ wird, ergibt sich bereits aus § 15 WFG 1989 („durch den Wohnungsaufwand unzumutbar belastet“) und ist keine ungeprüfte Verwaltungs-Lesart.
  2. `wohnbeihilfe_nie_negativ` entfaltet lediglich die abgeschnittene `Nat`-Subtraktion (sollte nach `SKILL.md` Prüfachse 1 Punkt 6 als Definitionsentfaltung ausgewiesen werden) und wird im zugehörigen Befund (Z. 62) neben `wohnbeihilfe_fallend` nicht zitiert.
  3. Durch `anrechenbar - prozent * einkommen / 100` wird der zumutbare Abzug ganzzahlig abgerundet und die Beihilfe damit aufgerundet (z. B. `anrechenbar = 50000`, `prozent = 25`, `einkommen = 101`: `50000 - 25 = 49975` statt `49974,75`).
  4. `## Befunde` (Z. 64: „Mehr Einkommen heißt also nie mehr Beihilfe“) erwähnt nicht, dass `wohnbeihilfe_fallend` den Hundertsatz `prozent` konstant hält.

### 4.7 Salzburg: § 21 Abs 3 fehlt unter `## Nicht modelliert`
* **Datei / Deklaration:** `AustrianLawLean/SbgWFG/Foerderungswerber.lean`, `## Nicht modelliert` (Z. 65–76)
* **Wortlaut der Quelle (`sources/LSB40028962.txt`, § 21 Abs 3 S.WFG 2025):** Verlangt für Förderungen nach dem hier modellierten § 21 Abs 1 Z 1 zusätzlich, dass die Vollendungsanzeige höchstens drei Jahre zurückliegt und die Wohnung ungenutzt war bzw. vom Erstmieter erworben wird (Z 1) sowie dass der Verkäufer Bauträger mit Eigentum/Anspruch/Baurecht von mindestens 66 Jahren ist (Z 2).
* **Befund:** `## Nicht modelliert` nennt nur § 21 Abs 1 Z 2–6 und § 21 Abs 2 Z 2, nicht aber § 21 Abs 3.

### 4.8 Fragen (Salzburg): `frage_sbg_flaeche` beginnt nicht mit Ja oder Nein
* **Datei / Deklaration:** `AustrianLawLean/Fragen/WohnbaufoerderungVier.lean`, `frage_sbg_flaeche` (Z. 123–128)
* **Befund:** Anders als die übrigen elf Fragen (und entgegen der Vorgabe „Jede Antwort beginnt mit Ja oder Nein“) ist `frage_sbg_flaeche` als offene „Wie groß…“-Frage formuliert und beginnt mit „90 m² förderbare Wohnnutzfläche.“

---

Funde: Klasse 1: 0, Klasse 2: 6, Klasse 3: 10, Klasse 4: 8

---

## Erledigung

Alle Funde der Klassen 2 bis 4 sind behandelt; Klasse 1 war leer. Die Angaben „sources/…“ im Bericht beziehen sich auf eine
Kopie des Reviewers; die Prüfung erfolgte gegen die RIS-Abrufe unter `fleet/state/work/wbf-vier-laender/texte/` (Stand 14. 12. 2026).

| Fund | Erledigung |
|---|---|
| 2.1 Tirol, natürliche Personen | Angenommen. `staatsbuergerFehlt` gilt jetzt für jede natürliche Person (§ 17 Abs 2 lit a); `ohne_staatsbuerger_nein` allgemein. |
| 2.2 Kärnten, Docstring `nutzflaeche_grenzen` | Angenommen. Die förderbare Nutzfläche ist Bemessungsgröße, keine Grenze; `nutzflaeche_stufen` ergänzt. |
| 2.3 Vorarlberg, Mietwohnung | Angenommen als Lesart (Ausnahme für Abs 2 insgesamt); im Dateikopf als Lesart mit der engeren Gegenlesart benannt. |
| 2.4 Vorarlberg, Erneuerung und § 10 Abs 2 | Angenommen. Neues Feld `selbstBewohnt`; ohne Selbstbewohnung kein Staatsbürger- und Einkommenserfordernis, mit Selbstbewohnung Einkommen als Wertung. |
| 2.5 Vorarlberg, `anderer` | Angenommen. § 4 Abs 1 (Finanzierung, Grund) gilt für alle Werber. |
| 2.6 Salzburg, § 8 Abs 2 statt Abs 3 | Angenommen. Erstreckung ist § 8 Abs 3; Zitat korrigiert. |
| 3.1 Tirol, `beihilfe_fuenf_jahre` | Angenommen. Verweis gestrichen, Beihilfe unter „Nicht modelliert“. |
| 3.2 Tirol, Eigenmittel Wohnheim und Leasing | Angenommen. Theorem `eigenmittel_ausnahmen`. |
| 3.3 Kärnten, Lesart § 22 Z 12 | Angenommen. Lesart gestrichen; § 22 Abs 1 Z 12 unter „Nicht modelliert“. |
| 3.4 Vorarlberg, „soziale Leistung“ | Teilweise. Die Wendung steht im Rechtssatz selbst (dort in Anführungszeichen); angenommen ist die Korrektur „Vorgänger“ (es ist das hier modellierte Gesetz in früherer Fassung) und die Präzisierung „zusätzlich zur Wohnbauförderung“. |
| 3.5 Salzburg, Absehensgründe § 8 Abs 3 | Angenommen. Feld `aufgabeEntfaelltAbs3`; die Ermessens-Lesart für Miteigentum und Austragwohnung ist benannt. |
| 3.6 Salzburg, mittlerer Zweig | Angenommen. Theorem `frist_mittel`. |
| 3.7 Salzburg, Erstmieter | Angenommen. Feld `erstmieterErwerb` in `uebergabeOk`. |
| 3.8 Salzburg, `ohne_staatsbuerger_nein` | Angenommen. Jetzt für jeden Fall (`∀ f`). |
| 3.9 Fragen, Kärnten § 5a | Angenommen. Antwort auf die Eigentumsförderung eingeschränkt. |
| 3.10 Fragen, Salzburg Nutzfläche | Angenommen. Frage und Antwort umformuliert, Abs 2 und 3 ausdrücklich ausgenommen. |
| 4.1 Tirol, Satznamen | Angenommen. Namen korrigiert. |
| 4.2 Tirol, Ersterwerb Wohnheim | Angenommen als Grenze der Modellierung (unter „Nicht modelliert“), nicht geändert. |
| 4.3 Kärnten, VPI-Verordnung | Bereits im Modul genannt; zusätzlich unter „Nicht modelliert“ aufgeführt. |
| 4.4 Kärnten, § 25 Abs 2 Z 8 | Teilweise. Der Wortlaut der Z 8 ist klar; offen bleibt nur, ob die Einschränkung in § 5a Abs 1 Z 3 auch die übrigen Fälle betrifft. Formulierung entsprechend präzisiert. |
| 4.5 Stufen-Sätze | Angenommen. `nutzflaeche_stufen` (Kärnten) und `flaeche_stufen` (Salzburg). |
| 4.6 Vorarlberg, Wohnbeihilfe | Angenommen. Nicht-Negativität als Entfaltung der Nat-Subtraktion gekennzeichnet; Rundung als Lesart. |
| 4.7 Salzburg, § 21 Abs 3 | Angenommen. Unter „Nicht modelliert“ aufgeführt. |
| 4.8 Fragen, Ja/Nein-Anfang | Angenommen. Frage in Ja-Form umformuliert. |
