# Semantische Prüfung: Wiener Leichen- und Bestattungsgesetz (Wr. LBG) — Teil „Sätze“

Geprüfte Dateien:
- `AustrianLawLean/WrLBG/Totenbeschau.lean`
- `AustrianLawLean/WrLBG/Obduktion.lean`
- `AustrianLawLean/WrLBG/Bestattung.lean`
- `AustrianLawLean/WrLBG/Urne.lean`
- `AustrianLawLean/Fragen/Bestattung.lean`
- `AustrianLawLean/Faelle/Bestattung.lean`

Prüfungsmaßstab: `SKILL.md` (Teil „Sätze“: (1) leere Voraussetzungen, (2) Definitionsentfaltungen als Befund, (3) überzogene Prosa/Docstrings, (4) Ungleichungsrichtungen und Grenzen gegen den zitierten Gesetzestext, (5) still auf `Bool` projizierte Wertungen, (6) Voreinstellungen von Tatsachen in neuen Strukturen).

## Kurzüberblick der sechs Prüfpunkte

1. **Leere Voraussetzungen:** Keine Funde. Alle Hypothesen der geprüften Sätze sind erfüllbar und ganz überwiegend durch explizite Beispiele oder Nicht-Leerheits-Sätze belegt.
2. **Sätze aus der Definition als Befund:** Mehrere Sätze entfalten nur einzelne `if`-/`match`-Zweige der zugrundeliegenden Definition, ohne im Docstring als Definitionsentfaltung ausgewiesen zu sein, und werden in `## Befunde` geführt (siehe Klasse 4, Fund 4).
3. **Docstring/Prosa verspricht mehr als der Satz beweist:** Fünf Funde der Klasse 3 und zwei der Klasse 4 (siehe unten). In `Fragen/Bestattung.lean` und `Faelle/Bestattung.lean` decken die Beweise die jeweiligen Frage- und Fallbehauptungen ab.
4. **Ungleichungsrichtungen und Grenzen:** Keine Funde. Alle geprüften Grenzen (500 g, 120 mm, 28 Tage, 5-Tage-Frist + Verschiebung, 6 Monate inkl. Wortlautlücke, 3 Tage Untersagungsfrist, 14 Tage Entscheidungsfrist, 1 Monat Voranzeige, Kostenformel) stimmen in Richtung und Inklusivität/Exklusivität mit den im Dateikopf zitierten Normtexten überein.
5. **Wertungen auf `Bool` projiziert:** Die ausdrücklich wertenden Tatbestandsmerkmale (`raeumeGeeignet`, `verstoesstGegenAnstand`, `urnenhainEntsteht`, `oeffentlichesInteresseEntgegen`, `kleineSymbolischeMenge`) sind als `Wertung` modelliert; ein Grenzfall (`Bestattungsart.gefahrKrankheit`) ist unter Klasse 4, Fund 3 festgehalten.
6. **Voreinstellungen von Tatsachen in neuen Strukturen:** Keine Funde. Alle neuen Strukturen (`Leibesfrucht`, `Anwesenheit`, `Todesfall`, `Unterbringung`, `Angehoerige`, `Privatobduktion`, `Bestattungsart`, `Urnenantrag`, `Privatbegraebnis`) verwenden ausschließlich Pflichtfelder ohne Default-Werte.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/WrLBG/Obduktion.lean` — `## Befunde` (Z. 45–48) und `privatobduktion_hindernis_schlaegt_offen` (Z. 177–183)
- **Klasse:** 3
- **Behauptung in `## Befunde`:** „Die Privatobduktion hat vier voneinander unabhängige Hindernisse: fehlende Zustimmung (Abs 1), fehlende Todesbescheinigung oder bereits behördliche Obduktion (Abs 2), kein berechtigter Arzt (Abs 3), und Räume, die nicht geeignet sind (Abs 3). Ein festgestelltes Hindernis macht das Ergebnis ‚nein‘, auch wenn eine andere Voraussetzung noch offen ist (`privatobduktion_hindernis_schlaegt_offen`).“
- **Tatsächliche Aussage im Lean-Code:** `privatobduktion_hindernis_schlaegt_offen` setzt `h : p.todesbescheinigungAusgestellt = false` voraus und beweist den Vorrang eines Hindernisses vor offenen Wertungen nur für dieses eine Hindernis. Für die übrigen Hindernisse (fehlende Zustimmung, bereits behördliche Obduktion, kein berechtigter Arzt, ungeeignete Räume) existiert kein entsprechender Satz gegen offene Wertungen; die übrigen Sätze (`kind_verweigert`, `nach_behoerdlicher_obduktion_unzulaessig`, `kein_arzt_unzulaessig`, `raeume_nein_und_offen`, Z. 153–175) prüfen nur konkrete Abwandlungen von `muster`, in denen alle anderen Voraussetzungen bereits fest erfüllt sind.

### 3.2 `AustrianLawLean/WrLBG/Obduktion.lean` — `keine_angehoerigen_offen` (Z. 156–158), `nach_behoerdlicher_obduktion_unzulaessig` (Z. 164–166), `kein_arzt_unzulaessig` (Z. 168–170), `raeume_nein_und_offen` (Z. 172–175)
- **Klasse:** 3
- **Behauptung im Docstring:** Die vier Docstrings formulieren allgemeine Aussagen ohne Kennzeichnung als Beispiel, etwa zu `keine_angehoerigen_offen`: „Ist keine Angehörigengruppe vorhanden und fehlt die Zustimmung zu Lebzeiten, bleibt es offen.“
- **Tatsächliche Aussage im Lean-Code:** Alle vier Sätze sind bloße Einzelbeispiele auf `muster` (`by decide`). Bei `keine_angehoerigen_offen` trifft die uneingeschränkte Prosa-Aussage im Modell zudem nicht allgemein zu, sobald ein anderes Hindernis vorliegt.
- **Gegenbeispiel:** `{ muster with angehoerige := ⟨.nichtVorhanden, .nichtVorhanden, .nichtVorhanden⟩, obduzentBerechtigterArzt := false }` hat keine Angehörigengruppe und keine Zustimmung zu Lebzeiten, liefert aber `zulaessig = .nein` statt `.offen`.

### 3.3 `AustrianLawLean/WrLBG/Totenbeschau.lean` — `## Befunde` (Z. 72–73), `anzeigegruppe_erste` (Z. 204–205), `anzeigegruppe_none_gdw` (Z. 214–219) und `zusage_ersetzt_familie` (Z. 274–278)
- **Klasse:** 3
- **Behauptung in `## Befunde` / Docstring:** `## Befunde` behauptet: „Die Anzeigepflicht nach § 2 Abs 2 und 3 trifft immer höchstens eine Gruppe, und zwar die erste der Reihenfolge mit Kenntnis (`anzeigegruppe_erste`, `anzeigegruppe_none_gdw`).“ Zudem formuliert der Docstring von `zusage_ersetzt_familie` (Z. 274–275) allgemein: „Hat das Bestattungsunternehmen der verpflichteten Familie die Anzeige zugesagt, ist das Unternehmen verpflichtet und die Familie ist es nicht mehr (kein Anstaltstod, keine Totgeburt).“
- **Tatsächliche Aussage im Lean-Code:** `anzeigegruppe_erste` beweist den Vorrang nur für die erste Gruppe (`a.familie = true → anzeigegruppe a = some .familie`), nicht aber für die Gruppen 2 bis 5 (`mitbewohner`, `betreuung`, `beherbergung`, `jedermann`); auch `mitbewohner_nur_ohne_familie` (Z. 209–211) deckt nur eine Richtung für Gruppe 2 ab. `anzeigegruppe_none_gdw` betrifft nur den Fall `none`. `zusage_ersetzt_familie` beweist ohne Kennzeichnung als Beispiel lediglich einen einzigen konkreten `Todesfall` (`⟨false, ⟨true, true, false, false, true⟩, false, some (.gruppe .familie)⟩`) per `decide`.

### 3.4 `AustrianLawLean/WrLBG/Bestattung.lean` — `auftraggeber_ohne_verfuegung` (Z. 344–348)
- **Klasse:** 3
- **Behauptung im Docstring:** „§ 28 Abs 2 Satz 2: Ohne Verfügung entscheidet der Auftraggeber.“
- **Tatsächliche Aussage im Lean-Code:** Der Satz verlangt neben `h3 : b.verfuegung = none` zwei wesentliche, im Docstring nicht genannte Zusatzhypothesen: `h1 : b.gefahrKrankheit = false` und `h2 : b.magistratBestattung = false` (anders als beim unmittelbar vorangehenden Satz `verfuegung_geht_vor`, Z. 338–339, der beide Einschränkungen ausdrücklich nennt).
- **Gegenbeispiel:** Für `b = ⟨true, false, none, .erdbestattung⟩` gilt `massgeblich b = .feuerpflicht` und für `b = ⟨false, true, none, .erdbestattung⟩` gilt `massgeblich b = .nichtGeregelt` — in beiden Fällen entscheidet trotz fehlender Verfügung nicht der Auftraggeber.

### 3.5 `AustrianLawLean/WrLBG/Urne.lean` — `urne_offen` (Z. 180–183), `urne_urnenhain_und_anstand` (Z. 185–188), `privat_eigentuemer_lebensgefaehrte` (Z. 313–316), `privat_zweite_bewilligung` (Z. 318–320)
- **Klasse:** 3
- **Behauptung im Docstring:** Die vier Docstrings formulieren allgemeine Aussagen ohne Kennzeichnung als Beispiel („Sind Anstand und Urnenhain offen und alle Tatsachen erfüllt, bleibt das Ergebnis offen“, „Entsteht ein Urnenhain oder verstößt es gegen den Anstand, ist es nicht bewilligungsfähig“, „Ein Grundeigentümer, der kein naher Angehöriger ist (etwa ein Freund oder die Lebensgefährtin), sperrt die Bewilligung“, „Pro Grundstück nur eine; ist schon eine bewilligt, ist die zweite nicht bewilligungsfähig“).
- **Tatsächliche Aussage im Lean-Code:** Alle vier Sätze prüfen nur einzelne konkrete Abwandlungen von `musterUrne` bzw. `musterPrivat` (`by decide`), nicht allquantifiziert über beliebige Anträge (insbesondere nicht bei gleichzeitig offenen Wertungen in den übrigen Feldern). Bei `urne_offen` werden beide Wertungen zudem nur einzeln, nicht gemeinsam auf `.offen` gesetzt; bei `privat_eigentuemer_lebensgefaehrte` wird nur `.lebensgefaehrte`, nicht der im Docstring ebenfalls genannte „Freund“ (`.sonstige`) geprüft.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/WrLBG/Bestattung.lean` — `fristende_beispiel_werktag` (Z. 248–251)
- **Klasse:** 4
- **Behauptung im Docstring:** „Beispiel für ein Fristende an einem Werktag: Ausgestellt am Mittwoch, 2. Dezember 2026, endet die Frist am Montag, 7. Dezember 2026 (kein Verschieben); am 8. Dezember (Feiertag) ist die Frist abgelaufen.“
- **Tatsächliche Aussage im Lean-Code:** Das Theorem beweist nur `fristEnde (kalender 2026) false ⟨2026, 12, 2⟩ = Datum.toTag ⟨2026, 12, 7⟩`. Der zweite Teil („am 8. Dezember (Feiertag) ist die Frist abgelaufen“, also `magistratMussVeranlassen (kalender 2026) false ⟨2026, 12, 2⟩ ⟨2026, 12, 8⟩ false = true`) ist anders als in `fristende_beispiel_wochenende` (Z. 242–246) nicht Bestandteil des Satzes.

### 4.2 `AustrianLawLean/WrLBG/Totenbeschau.lean` — `einordnung_gewichtsgrenze` (Z. 139–144)
- **Klasse:** 4
- **Behauptung im Docstring:** „§ 1 Abs 3 Satz 2 und Abs 4: Gewichtsgrenze genau bei 500 Gramm (ohne Lebenszeichen): 500 Gramm ist Totgeburt, 499 Gramm Fehlgeburt.“
- **Tatsächliche Aussage im Lean-Code:** Der Satz trägt die im Docstring unerwähnte Zusatzhypothese `hmm : 120 ≤ mm` und beweist für 499 Gramm nur `einordnung ⟨false, 499, mm⟩ = .fehlgeburtMitBeschau`. Der Fall `mm < 120` (499 Gramm → `.fehlgeburtOhneBeschau`, ebenfalls eine Fehlgeburt) ist vom Satz nicht abgedeckt.

### 4.3 `AustrianLawLean/WrLBG/Bestattung.lean` — `Bestattungsart.gefahrKrankheit` (Z. 312–315)
- **Klasse:** 4
- **Behauptung / Modellierung:** Das Feld `gefahrKrankheit : Bool` modelliert § 30 Abs 2 („Krankheiten …, welche eine Lebensgefahr für die Allgemeinheit darstellen“).
- **Einordnung:** Für die fünf im Gesetz mit „jedenfalls“ aufgezählten Krankheiten ist dies eine harte Tatsache; außerhalb dieser Aufzählung verlangt § 30 Abs 2 aber eine medizinisch-normative Einschätzung („nach dem jeweiligen Stand der medizinischen Wissenschaft … Lebensgefahr für die Allgemeinheit“), die still auf `Bool` projiziert wird, ohne dass dies unter `## Lesarten` ausgewiesen wäre (anders als die ausdrücklich als `Wertung` modellierten Begriffe in `Obduktion.lean` und `Urne.lean`).

### 4.4 Nicht als Definitionsentfaltung ausgewiesene Sätze in `## Befunde`
- **Klasse:** 4
- **Betroffene Stellen:**
  - `AustrianLawLean/WrLBG/Totenbeschau.lean`: `lebenszeichen_ist_lebendgeboren` (Z. 135–137; `## Befunde` Z. 70–71), `anzeigegruppe_erste` (Z. 204–205; `## Befunde` Z. 72–73), `anzeigegruppe_none_gdw` (Z. 214–219; `## Befunde` Z. 72–73), `unterbringung_ausnahme` (Z. 328–330; `## Befunde` Z. 74–75)
  - `AustrianLawLean/WrLBG/Obduktion.lean`: `angehoerige_eine_verweigert` (Z. 93–96; `## Befunde` Z. 49), `lebzeiten_genuegt` (Z. 143–145; `## Befunde` Z. 50)
  - `AustrianLawLean/WrLBG/Bestattung.lean`: `fristende_werktag` (Z. 235–237; `## Befunde` Z. 91–92), `seuche_feuerpflicht` (Z. 335–336), `verfuegung_geht_vor` (Z. 340–342), `auftraggeber_ohne_verfuegung` (Z. 345–348; alle in `## Befunde` Z. 96–97)
  - `AustrianLawLean/WrLBG/Urne.lean`: `urne_ohne_eigentuemerzustimmung` (Z. 164–166; `## Befunde` Z. 88–90), `verstreuen_nur_im_streubereich` (Z. 361–363; `## Befunde` Z. 93–94), `beisetzung_nur_in_anlage_oder_privat` (Z. 367–369; `## Befunde` Z. 94–95), `urne_privatperson_ohne_bewilligung` (Z. 417–419; `## Befunde` Z. 96–97)
- **Begründung:** Diese Sätze entfalten jeweils unmittelbar einen einzelnen `if`- oder `match`-Zweig der zugehörigen Definition (`by simp [def, h]` bzw. `cases ... <;> rfl`/`simp`), sind aber entgegen `SKILL.md` („Sätze, die nur eine Definition entfalten, müssen im Docstring *ausgewiesen* sein“) im Docstring nicht als Definitionsentfaltung gekennzeichnet und werden in `## Befunde` als inhaltliche Befunde präsentiert.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 5, Klasse 4: 4

## Erledigung

Klasse 1 und 2: keine Funde. Klasse 3 (3.1 bis 3.5) und Klasse 4 (4.1, 4.2, 4.4) sind berechtigt und in den Docstrings und
`## Befunde` der Module behoben: Einzelbeispiele heißen „Beispiel zu …“, die Hypothesen von `auftraggeber_ohne_verfuegung`
und `einordnung_gewichtsgrenze` stehen im Docstring, `## Befunde` nennt, welches Hindernis allgemein bewiesen ist und welche
nur an Beispielen gezeigt sind, und dass die Sätze zur Anzeigegruppe Entfaltungen der Definition sind. Der zweite Teil von
`fristende_beispiel_werktag` steht nicht mehr im Docstring. Klasse 4.3 (`gefahrKrankheit` als Tatsache): bleibt, das Feld
beschreibt die im Gesetz aufgezählten Krankheiten als Tatsache; die Einschätzung außerhalb der Aufzählung ist Sache der
Eingabe (Lesart im Kopf von `WrLBG/Bestattung.lean` ergänzt unter `## Lesarten`).
