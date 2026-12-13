# Semantische Prüfung: Landes-Grundverkehrsgesetze (Oö, Bgld, NÖ, Kärnten)

Geprüfte Dateien:
- `AustrianLawLean/OoeGVG/Genehmigung.lean`
- `AustrianLawLean/BglGVG/Genehmigung.lean`
- `AustrianLawLean/NoeGVG/Genehmigung.lean`
- `AustrianLawLean/KGVG/Genehmigung.lean`
- `AustrianLawLean/Fragen/Grundverkehr4.lean`

Prüfmaßstab: `SKILL.md` (Achse 1: Rechtstext ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz) sowie die sechs Prüfschwerpunkte (Grenzwerte/`≤` vs. `<`, dreiwertige Logik `Wertung`, Prosa vs. Lean, Lesarten, Fragen, ausgelassene Bestimmungen). Keine Rechtsauskunft; die Prüfung gilt ausschließlich dem formalen Modell.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle numerisch modellierten Flächengrenzen entsprechen im Operator dem zitierten Wortlaut („nicht mehr als“ / „nicht übersteigt“ → `≤`: Oö § 4 Abs 1 lit e `≤ 1000`, NÖ § 5 Abs 1 Z 7 `≤ 3000` bzw. `≤ 1000`, NÖ § 5 Abs 1 Z 8 `≤ 20000`, K-GVG § 8 Abs 2 lit c `≤ 20000`, K-GVG § 8 Abs 3 lit b `≤ 500`).

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/BglGVG/Genehmigung.lean` — `ergebnis` (Z. 174–186) und Beispiel (Z. 252–258): Offener Untersagungsgrund wird zu `.genehmigen` gepresst
* **Behauptung / Gesetzestext:** `Ergebnis.genehmigen` (Z. 166) dokumentiert „Voraussetzung erfüllt, **kein Untersagungsgrund**“; § 4 Abs 3 ordnet an, dass bei Vorliegen eines Untersagungsgrundes „jedenfalls zu untersagen“ ist. Auch das Beispiel in Z. 252 behauptet „kein Untersagungsgrund: `genehmigen`“.
* **Lean-Code:** `ergebnis` (Z. 180–186) verzweigt mit `match abs3 with | .ja => .untersagen | _ => match abs2 with | .nein => .versagen | .ja => .genehmigen | .offen => .offen`. Der Wildcard-Zweig `| _ =>` fasst `abs3 = .nein` und `abs3 = .offen` zusammen.
* **Gegenbeispiel:** Für jeden genehmigungspflichtigen Erwerb `e` und `w := { zielGewahrt := .ja }` sind alle vier Untersagungsgründe (Spekulation, überhöhter Verkehrswert, Agrarstörung, Umgehung) `.offen`, sodass `abs3 = .offen` — dennoch liefert `ergebnis e w = .genehmigen`. Selbst im Beispiel Z. 253–258 sind drei von vier Untersagungsgründen (`verkehrswertUeberschritten`, `agrarStoerung`, `umgehung`) `.offen` und nicht `.nein`.

### 2.2 `AustrianLawLean/KGVG/Genehmigung.lean` — `Rechtsgeschaeft.keinLandwirtOhneAusnahme` (Z. 123–124) und `ergebnis` (Z. 165–167): Wertung zu `Bool` gepresst
* **Behauptung / Gesetzestext:** § 10 Abs 2 lit b K-GVG lautet „der Rechtserwerber kein Landwirt im Sinne des Abs. 4 ist, es sei denn, dass bei einer Beurteilung nach lit. l kein Versagungsgrund vorliegt“. Das umfasst sowohl die Rechtsfrage „Landwirt iSd Abs. 4“ als auch die volle Wertung nach lit l.
* **Lean-Code:** Anders als die übrigen Versagungsgründe (und anders als `keinLandwirtMitInteressent : Wertung` in `NoeGVG`) ist `keinLandwirtOhneAusnahme` als `Bool` in `Rechtsgeschaeft` modelliert und wird in `ergebnis` (Z. 167) per `if r.keinLandwirtOhneAusnahme then .ja else .nein` in `Wertung` umgewandelt.
* **Folge / Gegenbeispiel:** Der Zustand `.offen` ist für § 10 Abs 2 lit b nicht darstellbar. Bei `keinLandwirtOhneAusnahme := false` wird automatisch `.nein` angenommen, sodass `ergebnis` `.genehmigen` zurückgeben kann, obwohl die Beurteilung nach lit b / lit l tatsächlich offen ist.

### 2.3 `AustrianLawLean/BglGVG/Genehmigung.lean` — `## Befunde` (Z. 52–54): „bei allen drei Voraussetzungen“ statt Alternativen
* **Behauptung:** `## Befunde` (Z. 52): „Die Genehmigung darf nur bei **allen drei** Voraussetzungen erteilt werden (`versagen_wenn_keine_voraussetzung`)“.
* **Gesetzestext & Lean-Code:** § 4 Abs 2 verbindet Z 1, Z 2 und Z 3 mit „oder“; Annahme (4) (Z. 66–67) und `ergebnis` (Z. 177: `Wertung.oder w.zielGewahrt (Wertung.oder w.neueVerwendung w.geldinstitut)`) behandeln die drei Voraussetzungen konsequent als Alternativen. Eine einzige erfüllte Voraussetzung genügt.

### 2.4 `AustrianLawLean/BglGVG/Genehmigung.lean` — `## Befunde` (Z. 57–58) und `Erwerb.gartenflaeche` (Z. 120–121): Nicht existierende „beidseitig gesicherte“ 0,2-ha-Schwelle und falscher Grenzbegriff
* **Behauptung:** `## Befunde` (Z. 57–58): „Die Schwelle von 0,2 ha ist beidseitig gesichert (`gartenflaeche_grenze`): Z 9 nennt ‚nicht mehr als 0,2 ha‘; das Modell verlangt eine Fläche **unterhalb** dieser Grenze als Tatsache“.
* **Lean-Code & Gesetzestext:** (1) Weder ein Satz noch ein `example` namens `gartenflaeche_grenze` existiert; es gibt im gesamten Modul überhaupt kein Beispiel zu `gartenflaeche`. (2) `gartenflaeche` ist ein `Bool`, keine numerische Fläche, sodass die 0,2-ha-Grenze im Modell gar nicht gerechnet oder beidseitig abgesichert wird. (3) „unterhalb dieser Grenze“ (`< 0,2 ha`) widerspricht dem zitierten Wortlaut „nicht mehr als 0,2 ha“ (`≤ 0,2 ha`).

### 2.5 `AustrianLawLean/BglGVG/Genehmigung.lean` — Dateikopf (Z. 14) und `## Nicht modelliert` (Z. 71–73) vs. `Art` (Z. 87–95) und `genehmigungspflichtFestgestellt` (Z. 152–156)
* **Behauptung:** Z. 14 erklärt „(Z 2, 3, 5 bis 7 nicht modelliert.)“ und zitiert § 4 Abs 1 Z 2 und Z 3 nicht; `## Nicht modelliert` (Z. 71) führt „§ 4 Abs 1 Z 2 (Fruchtnießung, …), Z 3 (Baurecht)“ ebenfalls als nicht modelliert auf — unmittelbar bevor Z. 72–73 schreibt „Das Modell kennt nur Eigentum, Fruchtnießung, Baurecht und Bestandnahme (Z 1, 2, 3 und 4 als Art)“.
* **Lean-Code:** `Art` enthält `.fruchtgenuss` und `.baurecht` und `genehmigungspflichtFestgestellt` liefert für beide `true`. Z 2 und Z 3 sind also modelliert, obwohl sie als nicht modelliert ausgewiesen und im Dateikopf nicht zitiert sind.

### 2.6 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `## Nicht modelliert` (Z. 79–80) vs. `Rechtsgeschaeft.agrarbehoerde` (Z. 120–121) und `ausnahmeFestgestellt` (Z. 145)
* **Behauptung:** `## Nicht modelliert` (Z. 79–80): „Z 9 Agrarbehörde (Zuteilungen und Flurbereinigung) als Tatsachen: nur als Hinweis, nicht als Pflichtfelder.“
* **Lean-Code:** `agrarbehoerde : Bool` (§ 5 Abs 1 Z 9) ist Pflichtfeld in `Rechtsgeschaeft` (Z. 121) und wird in `ausnahmeFestgestellt` (Z. 145) als genehmigungsfreier Ausnahmetatbestand ausgewertet.

### 2.7 `AustrianLawLean/KGVG/Genehmigung.lean` — `Rechtsgeschaeft.arrondierungM2` (Z. 121–122) und `ausnahmeFestgestellt` (Z. 143) vs. `Fragen/Grundverkehr4.lean` (`frage_ktn_arrondierung_501`, Z. 97–105)
* **Behauptung / Gesetzestext:** § 8 Abs 3 lit b K-GVG stellt darauf ab, dass „das Ausmaß des nach diesem Absatz genehmigungsfreien Grunderwerbes innerhalb von zehn Jahren 500 m2 nicht übersteigt“ (also einschließlich des gegenständlichen Erwerbs). Der Docstring von `arrondierungM2` (Z. 121–122) definiert das Feld jedoch als „genehmigungsfreier Grunderwerb innerhalb von zehn Jahren in m² **(ohne diesen Erwerb)**“.
* **Widerspruch:** Bei wörtlicher Befolgung des Feld-Docstrings würde `decide (r.arrondierungM2 ≤ 500)` (Z. 143) einen Erwerb von z. B. 5.000 m² ohne Vorerwerbe (`arrondierungM2 := 0`) als genehmigungsfrei einstufen. Tatsächlich verwendet `frage_ktn_arrondierung_501` (Z. 104) das Feld mit `arrondierungM2 := 501` *einschließlich* des aktuellen Kaufs — im direkten Widerspruch zum Feld-Docstring.

### 2.8 `AustrianLawLean/KGVG/Genehmigung.lean` — `ausnahmeFestgestellt` (Z. 143): Arrondierungsausnahme ohne Prüfung auf Eigentumserwerb
* **Gesetzestext:** § 8 Abs 3 K-GVG (Z. 30–33) gilt für „die Vergrößerung eines bereits im Eigentum des Erwerbers stehenden Grundstückes“, sofern „der Grundstücks**kauf**“ (lit a) bzw. „Grunderwerb“ (lit b) 500 m² nicht übersteigt.
* **Lean-Code:** `ausnahmeFestgestellt` (Z. 143) prüft lediglich `(r.arrondierungZweck && decide (r.arrondierungM2 ≤ 500))`, ohne `r.art == .eigentum` zu verlangen.
* **Gegenbeispiel:** Ein Baurechts- oder Fruchtgenussgeschäft (`art := .baurecht`, `arrondierungZweck := true`, `arrondierungM2 := 500`) ergibt `ausnahmeFestgestellt = true` und damit `.frei`.

### 2.9 `AustrianLawLean/Fragen/Grundverkehr4.lean` — `frage_bgld_pacht_vier_ha` (Z. 45–54): Antwort beginnt mit „Ja“ statt „Nein“
* **Behauptung:** Frage: „Braucht es dafür eine Genehmigung?“ — Antwort (Z. 47–48): „**Ja**, nach § 4 Abs 1 Z 4 Bgld. GVG 2007 nur dann, wenn die überlassene Fläche fünf ha überschreitet. Bei vier ha ist sie nicht genehmigungspflichtig.“
* **Widerspruch:** Die Antwort auf die Entscheidungsfrage ist „Nein“ (entsprechend dem Lean-Ergebnis `genehmigungspflichtFestgestellt ... = false`), nicht „Ja“. Außerdem fehlt im Docstring die nach § 4 Abs 1 Z 4 erforderliche Annahme, dass keine bereits überlassenen Grundstücke hinzuzurechnen sind („allein oder in Verbindung mit bereits überlassenen Grundstücken“).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / fehlende Lesarten

### 3.1 `AustrianLawLean/OoeGVG/Genehmigung.lean` — `Wertungen.ueberwiegendesInteresse` (Z. 149) und `ergebnis` (Z. 180–188): Totes Feld für § 4 Abs 5
* **Behauptung:** `ergebnis` (Z. 178) kündigt „Ergebnis nach § 4 Abs 1 bis 6“ an, `Wertungen` führt `ueberwiegendesInteresse : Wertung := .offen` (Z. 149) für § 4 Abs 5, und Annahme (2) (Z. 76–77) nennt Abs 5 als Wertungsparameter.
* **Lean-Code:** `w.ueberwiegendesInteresse` wird in `ergebnis` (Z. 180–188) nirgends gelesen. Selbst wenn `abs2 = .nein`, `ueberwiegendesInteresse = .ja` und `untersagungsgrund = .nein` sind (oder `ueberwiegendesInteresse = .nein`), hat der Parameter keinerlei Wirkung.

### 3.2 `AustrianLawLean/OoeGVG/Genehmigung.lean` — `zweitwohnsitz_ohne_ausnahme_nicht_frei` (Z. 293–299): Docstring deckt `.offen` mit ab, Satz beweist nur `.nein`
* **Behauptung:** Docstring (Z. 293–294): „Im Vorbehaltsgebiet ist ein Freizeitwohnsitz an einem Baugrundstück unzulässig, wenn keine Ausnahme greift und die Ortslage **nicht ausdrücklich eine Genehmigung nach Abs 3 ergibt**.“
* **Lean-Code:** Der Satz beweist nur `freizeitErgebnis f .nein = .unzulaessig`. Ist `ortslage = .offen` (ergibt also ebenfalls nicht ausdrücklich eine Genehmigung nach Abs 3), liefert `freizeitErgebnis f .offen` das Ergebnis `.offen`, nicht `.unzulaessig`.

### 3.3 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `ergebnis` (Z. 168–183), Lesart (Z. 65–68) und `Fragen/Grundverkehr4.lean` (`frage_noe_ueberhoehter_preis`, Z. 81–92): Fehlende ergebnisrelevante Lesart zu § 6 Abs 1 vs. Abs 2 sowie unzitiertes § 6 Abs 2 Satz 2
* **Befund:**
  1. Im Modell schlagen die Versagungsgründe des § 6 Abs 2 Z 1–4 (`versagungsgrund`) auch die Erteilungsgründe des **§ 6 Abs 1** (Z 1 Wohnbau/öffentlich, Z 2 Gewerbe/Industrie). Das führt z. B. dazu, dass in `frage_noe_ueberhoehter_preis` ein Gewerbebetrieb (`gewerblich := .ja`) über § 6 Abs 2 Z 4 versagt wird — und dass ein Gewerbebetrieb oder Wohnbauträger nach § 6 Abs 2 Z 1 („kein Landwirt und Interessent vorhanden“) scheitern würde. Ob die Demonstrativtatbestände des Abs 2 („insbesondere nicht zu erteilen“) auch auf Abs 1 durchschlagen, ist eine ergebnisändernde Lesart, die weder in `NoeGVG` noch in `frage_noe_ueberhoehter_preis` ausgewiesen ist. (Umgekehrt ist die ausgewiesene Lesart in Z. 65–66, ob Abs 1 und Abs 2 Satz 1 kumulativ gelten, angesichts der sachlich verschiedenen Zwecke kaum streitig.)
  2. `Wertungen.grundbesitzNichtWidersprochen` (Z. 132–133) modelliert § 6 Abs 2 Satz 2 als eigenständigen alternativen Erteilungsgrund in `erteilung` (Z. 176), obwohl § 6 Abs 2 Satz 2 im Dateikopf (Z. 37–39) gar nicht zitiert (durch `[…]` ausgelassen) und in `## Befunde` (Z. 62) sowie in der Lesart (Z. 65) nicht erwähnt wird.

### 3.4 `AustrianLawLean/OoeGVG/Genehmigung.lean` — `Wertungen.untersagungsgrund` (Z. 39–41, 146–147): Fehlende Lesart zu „wenn anzunehmen ist“ und nicht ausgewiesene Auslassung von § 4 Abs 6 Z 1, 2, 5
* **Befund:** § 4 Abs 6 knüpft die zwingende Untersagung an den Prognosemaßstab „wenn **anzunehmen ist**“; das Modell bündelt alle Untersagungsgründe in ein Feld `untersagungsgrund : Wertung` ohne auszuweisen, wie sich dieser Maßstab zu `.ja` / `.offen` verhält (Lesart). Zudem werden im Dateikopf nur Z 3 und Z 4 zitiert, während Z 1, 2 und 5 weder zitiert noch unter `## Nicht modelliert` genannt sind.

### 3.5 `AustrianLawLean/BglGVG/Genehmigung.lean` — `## Befunde` (Z. 55–56) vs. `untersagen_geht_vor` (Z. 206–210): Nur für Spekulation bewiesen
* **Behauptung:** `## Befunde` (Z. 55–56): „Liegt **ein Untersagungsgrund** nach Abs 3 vor, ist ‚jedenfalls zu untersagen‘“.
* **Lean-Code:** `untersagen_geht_vor` beweist den Vorrang nur unter `hs : w.spekulation = .ja` (Abs 3 Z 1), nicht für `verkehrswertUeberschritten` (Z 2), `agrarStoerung` (Z 4) oder `umgehung` (Z 5).

### 3.6 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `## Befunde` (Z. 61–63) vs. `versagen_geht_vor` (Z. 238–242): Nur für überhöhten Preis bewiesen
* **Behauptung:** `## Befunde` (Z. 61–63): „Ist **einer der vier Versagungsgründe** des § 6 Abs 2 […] gegeben, ist die Genehmigung nicht zu erteilen“.
* **Lean-Code:** `versagen_geht_vor` beweist den Vorrang nur unter `hv : w.preisUeberhoeht = .ja` (Z 4), nicht für Z 1, Z 2 oder Z 3.

### 3.7 `AustrianLawLean/KGVG/Genehmigung.lean` — `## Befunde` (Z. 58–59) vs. `spekulation_versagt` (Z. 187–191) sowie unvollständige Auslassungsliste zu § 8 Abs 2 lit a
* **Behauptung:** `## Befunde` (Z. 58–59): „Liegt **einer der Gründe lit a, b, c oder k** vor, ist das Ergebnis `versagen`“.
* **Lean-Code:** `spekulation_versagt` beweist den Vorrang nur unter `hs : w.spekulativ = .ja` (lit k); für lit b gibt es nur ein Einzelbeispiel (Z. 240), für lit a und lit c keinen Beweis. Außerdem erfasst `Rechtsgeschaeft.agrarverfahren` (Z. 109–110) nur den ersten Fall des § 8 Abs 2 lit a (Agrarverfahren), während der zweite Fall (Geh-, Fahr-, Bringungs- und Leitungsrechte, Z. 22) weder modelliert noch unter `## Nicht modelliert` genannt ist.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/OoeGVG/Genehmigung.lean` — `## Befunde` (Z. 64–73): Nicht existierende Bezeichner
* `ausnahme_fest_bei_freigebiet` (Z. 64) existiert nicht; der Satz in Z. 193 heißt `freigebiet_frei`.
* `flaeche_grenze_e` (Z. 66) existiert nicht; Z. 224–242 sind unbenannte `example`s.
* `freizeit_genehmigung_bei_ortslage` (Z. 70) existiert nicht; es gibt nur ein unbenanntes `example` (Z. 309–313), keinen allgemeinen Satz für `freizeitErgebnis f .ja = .genehmigen`.

### 4.2 `AustrianLawLean/BglGVG/Genehmigung.lean` — `## Befunde` (Z. 59–60) und Z. 214–225: Bezeichner, `Bool`-Schwelle und ungenaue Grenzprosa
* `bestand_erst_ueber_fuenf_ha` (Z. 59) existiert nicht; Z. 215 und Z. 221 sind unbenannte `example`s.
* Die 5-ha-Grenze ist nur als `ueberFuenfHa : Bool` (Z. 105) modelliert; die Beispiele prüfen daher nur `false`/`true`, nicht `50000` vs. `50001` m² (entgegen der Formulierung „genau fünf ha …, 5,01 ha schon“ in Z. 214).
* Z. 60 schreibt „**Unter** fünf ha gibt es nach diesem Modell keine Genehmigungspflicht“; richtig ist „bis einschließlich fünf ha“.

### 4.3 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `## Befunde` (Z. 55–60): Nicht existierende Bezeichner
* `eigentum_3000_nutzung_2ha` (Z. 55) existiert nicht.
* `flaeche_grenze_3000` (Z. 59) existiert nicht; der Satz in Z. 192 heißt `eigentum_grenze_3000`.

### 4.4 `AustrianLawLean/NoeGVG/Genehmigung.lean` — Z. 213–218: Weinbauflur-Grenze (1.000 m²) nicht beidseitig abgesichert
* Z. 214–218 prüft nur `flaecheM2 := 1001, weinbauflur := true` (`= true`). Das Gegenstück `flaecheM2 := 1000, weinbauflur := true` (`= false`) fehlt, obwohl `## Befunde` (Z. 59–60) „genau 1.000 m² bei Weinbaufluren ebenso“ beansprucht.
* *Vorschlag fehlender Satz:* `example : genehmigungspflichtFestgestellt { ..., flaecheM2 := 1000, weinbauflur := true, ... } = false := by decide`.

### 4.5 `AustrianLawLean/NoeGVG/Genehmigung.lean` — Z. 222–227: Docstring nennt 3.001 m², Beispiel prüft 20.000 m²
* Z. 222 schreibt „Überlassung von **3.001 m²** zur Nutzung bleibt wegen Z 8 (2 ha) genehmigungsfrei“, der Lean-Code in Z. 226 setzt jedoch `ueberlassungM2 := 20000`.

### 4.6 `AustrianLawLean/KGVG/Genehmigung.lean` — `## Befunde` (Z. 58–63): Alle drei Bezeichner existieren nicht
* `widerspruch_geht_vor` (Z. 58) heißt tatsächlich `spekulation_versagt` (Z. 187).
* `arrondierung_500` (Z. 60) und `pacht_zwei_ha` (Z. 62) existieren nicht (Z. 196–219 sind unbenannte `example`s).

### 4.7 `AustrianLawLean/KGVG/Genehmigung.lean` — Z. 62, 208–219: 2-ha-Grenze nicht beidseitig abgesichert und verkürzte Gebäudebeschreibung
* Z. 209–219 prüft `ueberlassungM2 := 20000` für `.ueberlassung` (`= true`) und für `.eigentum` (`= false`); der erste Wert oberhalb der Schwelle (`art := .ueberlassung, ueberlassungM2 := 20001`, `= false`) fehlt.
* *Vorschlag fehlender Satz:* `example : ausnahmeFestgestellt { ..., art := .ueberlassung, ohneWirtschaftsgebaeude := true, ueberlassungM2 := 20001, ... } = false := by decide`.
* Z. 62 und Z. 208 schreiben „ohne Wohngebäude“ statt „ohne landwirtschaftliches Wohn- oder Wirtschaftsgebäude“ (§ 8 Abs 2 lit c).

### 4.8 `AustrianLawLean/BglGVG/Genehmigung.lean` — Z. 252: „Selbstbewirtschaftung“ nicht vom Gesetzestext gedeckt
* Das Beispiel in Z. 252 nennt „Glaubhafte **Selbst**bewirtschaftung (Z 1 ja)“; § 4 Abs 2 Z 1 (Z. 16–18) verlangt jedoch nur, dass das Grundstück „der weiteren land- und forstwirtschaftlichen Nutzung nicht entzogen wird“, nicht zwingend Selbstbewirtschaftung.

### 4.9 `AustrianLawLean/Fragen/Grundverkehr4.lean` — `frage_ooe_freizeit_ortslage` (Z. 32–34), `frage_ktn_arrondierung_501` (Z. 97–105), `frage_ktn_spekulation` (Z. 108–118): Unschärfen und fehlende Annahmen in Frage-Docstrings
* `frage_ooe_freizeit_ortslage` (Z. 33): „die Ortslage hat **laut Verordnung** die Voraussetzungen des § 6 Abs 1 Z 2 und 3 nicht“ ist unzutreffend — die Verordnung nach § 6 Abs 1 legt das Vorbehaltsgebiet fest, während § 7 Abs 3 eine Einzelfallbeurteilung des unmittelbaren örtlichen Bereichs betrifft.
* `frage_ktn_arrondierung_501` (Z. 97–105) und `frage_ktn_spekulation` (Z. 108–118): Die Docstrings weisen nicht die im Lean-Term gesetzte Annahme aus, dass keine sonstige Ausnahme nach § 8 Abs 2 oder Abs 3 K-GVG eingreift.

---

Funde: Klasse 1: 0, Klasse 2: 9, Klasse 3: 7, Klasse 4: 9

---

## Erledigung

Alle Funde wurden gegen den Code und den RIS-Wortlaut geprüft (die Gesetzestexte liegen im Cache der Module). Die Zahlen
der Funde stehen in der Reihenfolge des Berichts.

| Fund | Erledigung |
|---|---|
| 2.1 Bgld `ergebnis`: offener Untersagungsgrund wurde zu `genehmigen` | behoben: `ergebnis` verzweigt nun nach `abs3, abs2`; `abs3` offen ergibt `offen` (Versagung nur bei `abs2 = nein`); Beispiele angepasst |
| 2.2 KGVG `keinLandwirtOhneAusnahme` als Bool | behoben: Feld ist `keinLandwirt : Wertung` in `Wertungen`, Voreinstellung `offen`; Beispiele und Frage angepasst |
| 2.3 Bgld „allen drei Voraussetzungen“ | behoben: Befund sagt, dass Z 1 bis 3 Alternativen sind |
| 2.4 Bgld 0,2-ha-Grenze „beidseitig gesichert“ | behoben: Befund korrigiert; die Grenze ist Tatsache der Eingabe, das Modell rechnet sie nicht nach |
| 2.5 Bgld Z 2 und 3 „nicht modelliert“ und zugleich als Art modelliert | behoben: Dateikopf und `## Nicht modelliert` stimmen mit `Art` überein |
| 2.6 NÖ Z 9 als „nur Hinweis“ und zugleich Pflichtfeld | behoben: Z 9 ist als Tatsache erfasst, die Zuteilung wird nicht geprüft |
| 2.7 KGVG `arrondierungM2` ohne/mit diesem Erwerb | behoben: Feld zählt einschließlich dieses Erwerbs (Lesart im Docstring) |
| 2.8 KGVG Arrondierung ohne Eigentumserfordernis | behoben: Ausnahme nur bei `art == .eigentum` |
| 2.9 Bgld Frage „Ja“ bei Pacht von vier ha | behoben: Antwort „Nein“, Annahme zu früheren Überlassungen ergänzt |
| 3.1 Oö `ueberwiegendesInteresse` ohne Wirkung | behoben: Feld entfernt; `offen` bleibt Ausgang; Nicht-modelliert-Eintrag für Abs 5 |
| 3.2 Oö Docstring „nicht ausdrücklich“ | behoben: Satz nur für `.nein` beschrieben, `.offen` ausdrücklich ausgeschlossen |
| 3.3 NÖ Versagungsgründe auch für Abs 1 (Lesart); § 6 Abs 2 Satz 2 nicht zitiert | behoben: Zweite Lesart im Modul ausgewiesen; Satz 1 bis 2 des § 6 Abs 2 zitiert |
| 3.4 Oö „wenn anzunehmen ist“ ohne Lesart; Z 1, 2, 5 nicht genannt | behoben: Bündelung im Feld und die fehlenden Ziffern unter `## Nicht modelliert` genannt |
| 3.5 Bgld Vorrang nur für Spekulation bewiesen | behoben: zweiter Satz `untersagen_geht_vor_verkehrswert`; Z 4 und 5 als unbewiesen ausgewiesen |
| 3.6 NÖ Vorrang nur für Preis bewiesen | behoben: Befund nennt nur den bewiesenen Fall |
| 3.7 KGVG Vorrang nur für lit k bewiesen; Dienstbarkeiten in § 8 Abs 2 lit a nicht genannt | behoben: Befund nennt den bewiesenen Fall; zweiter Fall des lit a unter `## Nicht modelliert` |
| 4.1 bis 4.3, 4.6 Befunde mit nicht existierenden Satznamen | behoben: Befund-Abschnitte neu geschrieben, nur vorhandene Namen |
| 4.2 Bgld 5-ha-Grenze als Bool, „unter fünf ha“ | behoben: Feld `ueberlassungM2 : Nat` mit Grenze 50.000 m²; Beispiele 50.000 und 50.001 |
| 4.4 NÖ Weinbau 1.000 m² nur einseitig | behoben: Beispiel mit 1.000 m² (Ausnahme) ergänzt |
| 4.5 NÖ Docstring 3.001 m² bei 20.000 m² Beispiel | behoben: Docstring nennt 20.000 m² und 20.001 m² |
| 4.7 KGVG 2-ha-Grenze einseitig; „ohne Wohngebäude“ | behoben: Beispiel 20.001 m² ergänzt; Wortlaut „landwirtschaftliches Wohn- oder Wirtschaftsgebäude“ |
| 4.8 Bgld „Selbstbewirtschaftung“ im Beispiel | behoben: Beispiel heißt „Sicherung der Nutzung (Abs 2 Z 1)“ |
| 4.9 Fragen: Oö „laut Verordnung“; KGVG Annahmen | behoben: Einzelfallbeurteilung als Tatsache; Annahmen ergänzt |

Nicht übernommen: keine. Klasse 1 hatte keine Funde.
