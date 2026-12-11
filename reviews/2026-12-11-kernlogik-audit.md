# Kernlogik-Audit: Dreiwertige Wertungen, stille Defaults, Monotonie und Fristen

* **Datum:** 2026-12-11
* **Stand der Codebasis:** `main` (1 405 Lean-Dateien unter `AustrianLawLean/`, nach AP 200, AP 206, PR #738 Teil 6, PR #739, PR #749, PR #762, PR #771)
* **Anlass:** Häufung strukturell gleichartiger Kernlogik-Issues aus jüngsten Reviews (`#573`, `#574`, `#601`, `#605`, `#618`, `#619`, `#629`, `#636`, `#637`, `#675`, `#737`, `#744`, `#750`, `#751`, `#752`, `#780`).
* **Methode:** Statischer Audit-Scan über alle 1 405 Dateien unter `AustrianLawLean/` sowie Prüfung von `verify/check_sources.sh` und `AustrianLawLean/Grundlagen/Wertung.lean` (ohne Lean-Codeänderungen).

---

## 1. Zusammenfassung: Worum es geht und warum es alsbald behoben werden muss

Mit dem Wachstum der Bibliothek auf über 1 400 Module zeigen sich **fünf wiederkehrende Architektur- und Kernlogik-Muster**, die nicht an einzelnen Gesetzen liegen, sondern an der Schnittstelle zwischen `Grundlagen/Wertung.lean` (Kleene-Dreiwertigkeit `ja`/`nein`/`offen`), den Fachmodulen und dem Pre-Commit-Gate:

1. **Das Gate (`verify/check_sources.sh`) ist für die Kernlogik komplett blind:** Keine einzige der Regeln aus `AGENTS.md` § 3.2 (keine stillen Wertungs-Defaults, keine stillen `Bool`-Projektionen) wird automatisiert geprüft. Neue Module können daher unbemerkt gegen die Regeln verstoßen.
2. **1 533 stille `Bool := true/false`-Defaults in `structure`-Definitionen über 272 Dateien** (`true`: 214, `false`: 1 319) — darunter **mindestens 45–50 wahrscheinliche Wertungs-Altlasten** (unbestimmte Rechtsbegriffe mitten in Ring 1 und in `Pruefungen/Arbeitsvertragscheck.lean`), die stillschweigend eine juristische Wertung treffen.
3. **Monotonie- und Exaktheitslücken in Fachmodulen:** 91 Module importieren `Grundlagen.Wertung`, aber **57 davon (63 %) haben keinen Monotonie- oder Verfeinerungssatz**. Es existieren **263 eigene `| offen`-Konstruktoren über 126 Dateien** ohne gemeinsame Schnittstelle (`Verfeinerbar`) in `Grundlagen/Wertung.lean`.
4. **Fristen- und Kalenderlogik ist zersplittert:** 143 Module importieren `Grundlagen.Datum` und 62 `AVG.Fristen`, doch Grundregeln (§ 902 ABGB *dies a quo*, § 903 Satz 3 ABGB / FristHG Werktagsverschiebung, scharfe Monatslängen `#737`) sind nicht zentral gebündelt und erzeugen in jedem neuen Gesetz dieselben Folge-Issues.

**Warum alsbald fixen (vor weiterem Breiten-Ausbau)?**
Jedes weitere Arbeitspaket und jeder externe PR baut auf den bestehenden Schablonen und Regeln auf. Wenn das Gate (`check_sources.sh`), `Grundlagen/Wertung.lean` und die Fristen-Basis **jetzt** gehärtet werden, verhindert das hunderte gleichartige Review-Funde in künftigen Paketen und schützt die zentrale wissenschaftliche Aussage des Projekts („bestimmt bleibt bestimmt“ / keine stillen Wertungen).

---

## 2. Positiver Kontrollbefund (was bereits sauber ist)

* **Verbotene `Wertung`-Struktur-Defaults (`: Wertung := .ja` / `:= .nein`):** **0 Treffer** in `structure`-Definitionen (alle 7 Texttreffer im Scan waren zulässige konstante `def`-Definitionen wie `EMRK/Leben.lean:176`).
* **`mitVoreinstellung`:** Wird produktiv nirgends mehr eingesetzt (nur noch 1 Beispiel in `Fragen/Wertung.lean:67`).
* **Wildcard-Matches `| .ja => … | _ =>` auf `Wertung`:** Die 4 gefundenen Stellen (`PersFrBVG/Festnahme.lean:242`, `StGG/Art12.lean:123`, `StVStGermain/Grundsaetze.lean:215`, `StVWien/Minderheitenrechte.lean:228`) wurden im Detail geprüft und sind alle sauber (bewusst `.offen` im `_`-Zweig bzw. innerer `match` auf `Normart`).

---

## 3. Detaillierte Funde nach Fehlerklasse

### Klasse A: Stille `Bool := true/false`-Defaults in `structure`-Definitionen

* **Gesamtumfang:** **1 533 Felder** in **272 Dateien** (`:= true`: 214, `:= false`: 1 319).
* **Schwerpunkte nach Verzeichnis (Top 15):** `ABGB` (92), `StPO` (50), `WaffG` (47), `MRG` (44), `KFG` (43), `WEG` (37), `KSchG` (31), `IFG` (30), `UStG` (30), `KartG` (29), `BKUVG` (28), `EStG` (27), `SMG` (27), `PassG` (26), `GSpG` (25).

#### A1. Hochprioritäre Wertungs-Altlasten (unbestimmte Rechtsbegriffe als `Bool := false`/`true`)

Der Schlüsselwort-Scan fand **54 Treffer in 42 Dateien**; nach Aussortierung reiner Tatsachen-Treffer (z. B. `kinderbetreuungsgeld`) verbleiben **rund 45 echte Wertungs-Altlasten**, die gegen `AGENTS.md` § 3.2 verstoßen — darunter besonders kritische Ring-1- und Prüfungsmodule:

| Modul | Zeile | Feld (`structure.feld`) | Default | Juristische Wertung |
|---|---|---|---|---|
| `Pruefungen/Arbeitsvertragscheck.lean` | L345 | `Konkurrenz.unbilligeErschwerung` | `Bool := false` | Unbillige Erschwerung (§ 36 AngG) |
| `StGB/FahrlaessigeToetung.lean` | L256 | `Sachverhalt.auffallendSorgfaltswidrig` | `Bool := false` | Grobe Fahrlässigkeit (§ 6 Abs 3 StGB) |
| `ArbVG/Kuendigungsanfechtung.lean` | L192 | `Kuendigung.wesentlicheInteressenBeeintraechtigt` | `Bool := false` | Sozialwidrigkeit (§ 105 Abs 3 Z 2 ArbVG) |
| `KSchG/Heimvertrag.lean` | L388 | `Kuendigung.unzumutbar` | `Bool := false` | Unzumutbarkeit der Fortsetzung |
| `VGG/Behelfe.lean` | L136, L138 | `Abhilfelage.unverhaeltnismaessigImVergleich`, `unverhaeltnismaessigAbsolut` | `Bool := false` | Unverhältnismäßigkeit (§ 12 VGG) |
| `WEG/Aenderung.lean` | L228 | `Aenderung.wichtigesInteresse` | `Bool := false` | Wichtiges Interesse (§ 16 Abs 2 WEG) |
| `ABGB/Fund.lean` | L206, L208 | `Fund.schuldhaftPflichtverletzung`, `ohneGefaehrdungSonstWiedererlangt` | `Bool := false` | Schuldhafte Pflichtverletzung / Gefährdung |
| `ABGB/VerjaehrungHemmung.lean` | L290 | `Prozess.triftigerGrundBewiesen` | `Bool := false` | Triftiger Grund (§ 1497 ABGB) |
| `IFG/Geheimhaltung.lean` | L126, L182 | `Z7.ueberwiegt`, `Lage.erforderlichUndVerhaeltnismaessig` | `Bool := false` | Abwägung / Verhältnismäßigkeit (`#750`) |
| `PRG/Begriff.lean` | L129, L132 | `Kombination.erheblicherAnteil`, `wesentlichesMerkmal` | `Bool := false` | Erheblicher Anteil / wesentliches Merkmal |
| `PRG/Gewaehrleistung.lean` | L232, L234 | `wederVorhersehbarNochVermeidbar`, `unvermeidbarAussergewoehnlich` | `Bool := false` | Unvermeidbare außergewöhnliche Umstände |
| `PatVG/Patientenverfuegung.lean` | L135 | `Verfuegung.wissenschaftWesentlichGeaendert` | `Bool := false` | Wesentliche Änderung des Standes der Wissenschaft |
| `BAO/Saeumnis.lean` | L172 | `Zahlung.keinGrobesVerschulden` | `Bool := false` | Grobes Verschulden (§ 217 Abs 7 BAO) |
| `StudFG/Studienwechsel.lean` | L130 | `Ausnahmen.unabwendbaresEreignis` | `Bool := false` | Unabwendbares Ereignis |
| `UGB/Maengelruege.lean` | L71 | `Kauf.verkaeuferVorsatzOderGrobFahrlaessig` | `Bool := false` | Vorsatz / grobe Fahrlässigkeit (§ 377 UGB) |
| `UWG/Geschaeftspraktik.lean` | L296, L306 | `Praktik.sonstWesentlichesFehlt`, `sorgfaltswidrig` | `Bool := false` | Berufliche Sorgfalt / Wesentlichkeit |
| `UrhG/Nutzung.lean` | L125 | `Kopie.vorlageOffensichtlichRechtswidrig` | `Bool := false` | Offensichtliche Rechtswidrigkeit |
| `VbVG/Verantwortlichkeit.lean` | L198, L207 | `Tat.rechtswidrig` (`:= true`), `mitarbeiterSorgfaltswidrig` (`:= false`) | `Bool := true/false` | Rechtswidrigkeit & Sorgfaltswidrigkeit |
| `VOG/Ausschluss.lean` | L111 | `Verhalten.grobAusgesetzt` | `Bool := false` | Grobe Fahrlässigkeit / Aussetzung |
| `PassG/Versagung.lean` | L168 | `Versagungsfakten.versagungErforderlich` | `Bool := false` | Erforderlichkeit der Versagung |
| `DMSG/Veraenderung.lean` | L244 | `Zerstoerungsgrund.wirtschaftlichUnzumutbar` | `Bool := false` | Wirtschaftliche Unzumutbarkeit |
| `NAeG/Namensaenderung.lean` | L199 | `Hindernisse.gewichtigeGruende` | `Bool := false` | Gewichtige Gründe |
| `AUeG/Grenzueberschreitend.lean` | L157 | `Antrag.erheblicheVerletzung` | `Bool := false` | Erhebliche Verletzung |
| `SMG/Gesundheit.lean` | L165 | `Anlass.missbrauchVerdacht` | `Bool := false` | Missbrauchsverdacht |
| `NOeKGG/Pflichtjahr.lean` | L194 | `Kind.gefaehrdung` | `Bool := false` | Kindeswohlgefährdung |
| `WaffG/Dokumente.lean` | L258, L274, L276 | `verfassungsgefaehrdung`, `berufErforderlich`, `jagdErforderlich` | `Bool := false` | Verfassungsgefährdung / Bedarf |
| `WaffG/Kategorien.lean` | L214, L246 | `verfassungsgefaehrdung`, `gewichtigeGegeninteressen` | `Bool := false` | Gewichtige Gegeninteressen |
| `WaffG/Registrierung.lean` | L202 | `MunitionErwerber.munitionGeeignet` | `Bool := false` | Eignung |
| `NOeJagdG/Jagdkarte.lean` | L163 | `Bewerber.verurteilungErforderlich` | `Bool := false` | Erforderlichkeit |

*(Weitere bekannte Altlasten außerhalb der obigen Schlüsselwortliste: `DSG/Grundrecht.lean` `#574`, `Faelle/Versammlung.lean` `#573`, `IFG/Pflicht.lean` `interesseAngenommen := true` `#750`, `IFG/Zugang.lean` `wettbewerb` `#750`.)*

#### A2. Stille Tatsachen-Defaults (`Bool := true`/`false` in Eingabe-Strukturen)

Neben den Wertungen setzen zahlreiche Eingabe-Strukturen zentrale **Tatsachen** still auf `true` oder `false` (z. B. `ABGB/Adoption.lean:L245` `entscheidungsfaehig := true`, `ABGB/Erwachsenenschutz.lean:L223` `volljaehrig := true`, `ABGB/TestamentForm.lean:L265` `unterschriftAmSchluss := true`, `AMG/Rezeptpflicht.lean:L90` `formgerecht := true`, `ASVG/Krankengeld.lean:L187` `anspruchsberechtigt := true`, `VZKG/Basiskonto.lean:L198` `rechtmaessigerAufenthaltEU := true`, `WWBG/Wohnbeihilfe.lean:L202` `anspruchsberechtigt := true`, `WaffG/Registrierung.lean:L125` `besitzBerechtigt := true`).
Diese Grauzone ist Gegenstand von `#605`, `#618`, `#637` und braucht eine klare Grundsatzentscheidung in `AGENTS.md` § 3.2 (Pflichtparameter in Prüf-Eingaben; Defaults nur in expliziten `muster`-Hilfsfunktionen).

---

### Klasse B: Stille `Bool`-Projektion / Bruch der Kleene-Monotonie

* **Bekannter aktiver Bug:** `DSG/Beschraenkung.lean:L82` (`Lage.istBeschraenkung : Bool := !(decide (l.zustimmung = .ja) || decide (l.lebenswichtig = .ja))`, Issue `#752`). Eine offene Zustimmung wird wie „nein“ (Beschränkung liegt vor) behandelt; verfeinert man `.offen` auf `.ja`, kippt das Ergebnis von „Beschränkung“ auf „keine Beschränkung“ (Bruch von `bestimmt_bleibt`).
* **Verwandte Baustellen:** `EMRK/Doppelbestrafung.lean` (`#629`), `DSG/Grundrecht.lean` (`#574`).
* **Strukturelles Risiko:** In 38 Dateien kommen `== .ja` / `== .nein` / `= .ja`-Ausdrücke auf `Wertung` vor (128 Stellen). Derzeit prüft kein Skript, ob eine `def … : Bool`-Funktion eine `Wertung` still projiziert, ohne `…Festgestellt` oder `…Feststehend` zu heißen.

---

### Klasse C & D: „`offen` schlägt feststehenden Ausschluss“ & Vermischung von Tat- und Rechtsfrage

* **Aktive Bugs / Review-Funde:**
  * `KMG` (`#780`): `befreitNachVO` vermischt die aus `Angebot` berechenbare Tatfrage (z. B. 1000 Kleinanleger → Art 1 Abs 4 Prospekt-VO scheidet sicher aus) mit der Rechtsfrage; ein feststehender Tatbestand wird von `.offen` verdrängt.
  * `SchUG/Kopftuchverbot` (`#601`): `verbot` liefert bei feststehend fehlendem Tatbestand oder Verbotsrecht ein offenes Etikett statt einer definitiven Aussage.
  * `BTVG/Ratenplan.lean` (`#777`): Fehlender Test im Kleene-Zweig vor Baubeginn (feststehender Mangel schlägt Offen).
  * `Genugtuung.Lage` (`#619`): Widersprüchliche Eingabekombinationen (`rechtswidrig = .ja` mit `nurNachtraeglichUngerechtfertigt = true`) sind nicht ausgeschlossen.
* **Ursache:** Handgeschriebene `match`-Ketten über Fach-Ergebnistypen prüfen oft zuerst die `Wertung`-Felder statt zuerst alle harten Ausschlüsse/Mängel („feststehend schlägt `offen`“).

---

### Klasse E: Fehlende gemeinsame Schnittstelle in `Grundlagen/Wertung.lean` & Verifikationslücke

* **Zahlen:**
  * **91 Module** importieren `AustrianLawLean.Grundlagen.Wertung`.
  * Davon enthalten nur **34 Module** Monotonie- oder Verfeinerungssätze (`Verfeinert`, `⊑`, `_mono`, `bestimmt_bleibt`).
  * **57 Module (63 %)** haben **keinen** solchen Satz.
  * Es gibt **263 eigene `| offen`-Konstruktoren** über **126 Dateien** — jeder Fach-Ergebnistyp definiert `offen` isoliert.
* **Auswirkung:** Issues wie `#636` (Gesamt-Verfeinerungssatz für den Mietvertrags-Check), `#675` (Exaktheit der Offen-Ausgänge: `offen` ⇔ zwei verschiedene Verfeinerungen) und `#751` (fehlende `_entschieden`-Sätze in `UIG`, `IFG`, `LFG`) müssen jedes Mal von Hand neu erfunden werden, weil `Grundlagen/Wertung.lean` keine Typklasse bzw. generische Schnittstelle für Fach-Ergebnistypen mit `offen`-Ausgang bereitstellt.

---

### Querschnitt: Fristen- und Kalender-Zersplitterung

* **Zahlen:** **143 Module** importieren `Grundlagen.Datum`, **62 Module** importieren `AVG.Fristen`.
* **Wiederkehrende offene Fragen in fast jedem neuen Gesetz:**
  * Scharfe Monatslängen > 24 Monate inkl. Schalttage (`#737`).
  * Zählt der Ereignistag (*dies a quo*) mit (§ 902 Abs 1 ABGB vs. Sonderregeln: `#773` BTVG, `#763` BPräsWG).
  * Werktagsverschiebung an Wochenende/Feiertag/Karfreitag (§ 903 Satz 3 ABGB + FristHG auf gesetzliche Rücktritts- und Präklusivfristen: `#772` BTVG, `#755` TNG, Pflichten-Schablone AP 200).

---

## 4. Konkreter Maßnahmenplan (Punkte 1–4, sofort umsetzbar)

### Punkt 1: Statisches Kernlogik-Gate in `verify/check_sources.sh` einbauen (`#744`)
* **Harter Fehler (sofort blockierend):**
  * Verbot von `: Wertung := .ja` / `:= .nein` in `structure`-Feldern und Funktionsparametern.
  * Warnung/Fehler bei `def … : Bool` auf `Wertung`-Parametern, die nicht `…Festgestellt` / `…Feststehend` / `…Entschieden` heißen.
* **Bestandsliste (Allowlist / Ratchet) für `Bool := true/false` in `structure`-Definitionen:**
  * Bestehende 272 Dateien als temporäre Bestandsliste einfrieren, damit **kein einziges neues Modul** stille `Bool`-Defaults mehr einführt, während die 45 Wertungs-Altlasten aus Tabelle A1 (Ring 1 zuerst: `Pruefungen/Arbeitsvertragscheck`, `StGB`, `ArbVG`, `KSchG`, `VGG`, `WEG`, `ABGB`, `IFG`, `DSG`) schrittweise abgebaut werden.

### Punkt 2: Drei klare Modellierungsregeln in `AGENTS.md` § 3.2 ergänzen
1. **Tatsachen-Defaults (`#618`, `#605`, `#637`):** Eingabe-Strukturen für Rechtsprüfungen tragen keine stillen `Bool := true/false`-Defaults (Defaults gehören in explizite `muster`-/`beispiel`-Definitionen).
2. **Kurzschluss-Regel („feststehend schlägt `offen`“, `#780`, `#601`, `#777`):** Feststehende Tatbestandsausschlüsse oder Mängel werden immer **vor** offenen Wertungen ausgewertet; Tatfragen und Rechtsfragen werden nicht in einer einzigen `Wertung` vermischt.
3. **Keine stille `Bool`-Projektion (`#752`, `#629`):** Eine `Wertung` darf nie über `== .ja` in ein `Bool` kollabieren, wenn `.offen` ein anderes Ergebnis verlangt als `.nein`.

### Punkt 3: Gemeinsame Schnittstelle in `Grundlagen/Wertung.lean` (`#636`, `#675`, `#751`)
* Eine leichtgewichtige Typklasse (z. B. `class Verfeinerbar (α : Type)` mit `⊑` und `istOffen : α → Bool`) oder ein generischer Wrapper `MitOffen α` für Fach-Ergebnistypen einführen.
* Standard-Prädikate für `Monoton`, `Exakt` (`offen` ⇔ mindestens zwei verschiedene Verfeinerungen) und `Entschieden` bereitstellen, damit die 57 Module ohne Monotoniesatz und der Mietvertrags-Check (`#636`) einheitlich abgesichert werden können.

### Punkt 4: Zentrales Fristen-Mini-Review (`Grundlagen/Datum.lean` + `AVG/Fristen.lean`)
* Gemeinsame Bausteine und Sätze für:
  1. scharfe Monatslängen inkl. Schalttage (`#737`),
  2. § 902 Abs 1 ABGB (Tagesfristen ohne Ereignistag, `#773`, `#763`),
  3. § 903 Satz 3 ABGB + FristHG (Werktagsverschiebung mit sauberem `Wertung`-Parameter für strittige Präklusivfristen, `#772`, `#755`).
* Neue Gesetzesmodule (BTVG, TNG, KSchG, BPräsWG) greifen dann einheitlich darauf zurück, statt dieselben Fristenfragen je Gesetz neu zu öffnen.
