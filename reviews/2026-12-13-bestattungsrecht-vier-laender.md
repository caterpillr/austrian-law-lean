# Semantische Gegenprüfung: Paket `bestattungsrecht-vier-laender`

Geprüfte Dateien:
- `AustrianLawLean/StmkLBG/Fristen.lean`
- `AustrianLawLean/StmkLBG/Angehoerige.lean`
- `AustrianLawLean/OoeLBG/Fristen.lean`
- `AustrianLawLean/KtnBStG/Fristen.lean`
- `AustrianLawLean/KtnBStG/Angehoerige.lean`
- `AustrianLawLean/BgldLBG/Fristen.lean`
- `AustrianLawLean/Fragen/BestattungLaender.lean`

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

1. **`AustrianLawLean/StmkLBG/Fristen.lean`, `erlaubt_fruehere_bestattung` (Zeilen 87–94)**
   - **Behauptung im Docstring (Zeilen 87–88):** „Wurde die Frist gewahrt und ist der Schein da, ist jede **spätere** Bestattung bis zum Ende der Frist ebenso zulässig, sofern sie nicht vor dem Tod liegt (Monotonie in den Tagen zwischen Tod und Frist).“
   - **Tatsächliche Aussage im Lean-Satz:** Aus `hb : erlaubt true tod b = true`, `ha : tod.toTag ≤ a.toTag` und `hab : a.toTag ≤ b.toTag` folgt `erlaubt true tod a = true`. Die Ungleichung `a.toTag ≤ b.toTag` erfasst jede **frühere** (oder tagesgleiche) Bestattung zwischen Todestag und `b`, nicht jede spätere Bestattung bis zum Fristende. (Name und `## Befunde`, Zeilen 38–40, sprechen zutreffend von „frühere Bestattung“.)
   - **Gegenbeispiel zur Docstring-Aussage:** Für `tod = ⟨2026, 12, 13⟩`, `b = ⟨2026, 12, 20⟩` (`erlaubt true tod b = true`) und eine spätere Bestattung innerhalb der Frist `a = ⟨2026, 12, 25⟩` ist `hab` (`a.toTag ≤ b.toTag`, also `25 ≤ 20`) falsch; der Satz ist darauf nicht anwendbar.

---

## Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/StmkLBG/Angehoerige.lean`, `## Rechnung (Lesart)` (Zeilen 18–19)**
   - **Behauptung in der Prosa:** „innerhalb einer Gruppe entscheidet das Gesetz nach dem Alter bzw. nach dem Ausmaß der Nähe nicht ausdrücklich, das Modell bildet das nicht ab.“
   - **Widerspruch zum Gesetzestext:** Der unmittelbar darüber zitierte § 17 Abs 1 StLBG (Zeilen 9–10) ordnet für die Gruppe der volljährigen Kinder ausdrücklich die Reihung **„den volljährigen Kindern dem Alter nach“** an. Nur für Eltern und sonstige nahestehende Personen im Haushalt trifft der Wortlaut keine interne Reihung.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/StmkLBG/Angehoerige.lean`, `eltern_nur_ohne_vorrang` (Zeilen 83–88) und `## Befunde` (Zeilen 31–34)**
   - **Behauptung:** Satzname (`eltern_nur_ohne_vorrang`), Docstring (Zeile 83) und `## Befunde` (Zeilen 33–34) behaupten: „Die Eltern kommen **erst** zum Zug, **wenn** weder Ehegatte noch volljährige Kinder da sind“ (Notwendigkeit / Ausschluss bei Vorrang). Außerdem wird die Einigung nicht als Voraussetzung genannt (ebenso wenig im Befund zu `ehegatte_vor_kindern`, Zeilen 31–32).
   - **Tatsächliche Aussage im Lean-Satz:** `eltern_nur_ohne_vorrang` beweist nur die umgekehrte Implikation (hinreichende Bedingung): Sind weder Ehegatte noch Kinder vorhanden, aber Eltern, **und** gilt `einig = true`, dann liefert `bestimmung vorhanden true = .gruppe .eltern`. Die Notwendigkeit (`bestimmung vorhanden einig = .gruppe .eltern → vorhanden .ehegatteOderPartner = false ∧ vorhanden .volljaehrigeKinder = false`) ist nicht bewiesen.
   - **Gegenbeispiel zur ausgelassenen Hypothese:** Bei `vorhanden = (fun g => g == .eltern)` und `einig = false` liefert `bestimmung vorhanden false = .erdbestattungKraftGesetzes`, obwohl weder Ehegatte noch Kinder vorhanden sind. Gleiches gilt im Modell für `ehegatte_vor_kindern` bei `einig = false`.

2. **`AustrianLawLean/OoeLBG/Fristen.lean`, `untergrenze` (Zeilen 52–55) und `## Befunde` (Zeile 32)**
   - **Behauptung:** Der Docstring zu `untergrenze` (Zeile 52) behauptet universell „Vor 48 Stunden **nie** im Regelfall, die Stunde 48 ist es, mit und ohne Kühlung“ (ebenso die Überschrift in `## Befunde`, Zeile 32).
   - **Tatsächliche Aussage im Lean-Satz:** Bewiesen wird nur das Einzelpaar `erlaubt kuehlung 47 = false ∧ erlaubt kuehlung 48 = true`, nicht die All-Aussage `∀ stunden, stunden < 48 → erlaubt kuehlung stunden = false`.

---

## Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/StmkLBG/Fristen.lean`, `rechtzeitig` und Beispiele (Zeilen 55–56, 74–81)**
   - **Befund:** Die Untergrenze `tod.toTag ≤ bestattung.toTag` ist nur auf der zulässigen Seite (`⟨2026, 12, 13⟩`, Zeile 81) belegt; `rechtzeitig_plusTage` deckt wegen `n : Nat` nur `bestattung ≥ tod` ab. Ein Satz oder Beispiel für den ersten unzulässigen Tag vor dem Tod fehlt.
   - **Vorschlag:** `example : rechtzeitig ⟨2026, 12, 13⟩ ⟨2026, 12, 12⟩ = false := by decide`.

2. **`AustrianLawLean/OoeLBG/Fristen.lean`, `erlaubt` (Zeilen 47–48)**
   - **Befund:** Verrutschter, in sich widersprüchlicher Wortlaut im Docstring: „und vor Ablauf von 96 Stunden bzw. **ohne Kühlung** vor Ablauf von zehn Tagen (240 Stunden) mit geeigneter Kühlung“. Gemeint ist: „vor Ablauf von 96 Stunden ohne Kühlung bzw. vor Ablauf von zehn Tagen (240 Stunden) mit geeigneter Kühlung“.

3. **`AustrianLawLean/KtnBStG/Angehoerige.lean`, `## Nicht modelliert` (Zeilen 43–44) sowie Sätze/Beispiele (Zeilen 78–105)**
   - **Befund:** `## Nicht modelliert` nennt nur die Feinreihung innerhalb der Nachkommen und der Vorfahren, nicht aber der volljährigen Geschwister („nach dem Alter gereihten Geschwistern“, § 14 Abs 3 Satz 2 K-BStG). Zudem prüft kein Satz oder Beispiel die Zwischenränge (`volljaehrigeNachkommen` vor `vorfahren` und `vorfahren` vor `volljaehrigeGeschwister`).
   - **Vorschlag:** Zwei Beispiele ergänzen, etwa `obsorge (fun s => s == .volljaehrigeNachkommen || s == .vorfahren) = .stufe .volljaehrigeNachkommen` und `obsorge (fun s => s == .vorfahren || s == .volljaehrigeGeschwister) = .stufe .vorfahren`.

4. **`AustrianLawLean/Fragen/BestattungLaender.lean`, `frage_stmk_kinder_vor_eltern` (Zeilen 34–39)**
   - **Befund:** Die Frage ist eine Wer-Frage („Wer bestimmt Art und Ort der Bestattung, wenn sich die Berechtigten einig sind?“), die Antwort beginnt jedoch mit „**Ja**, die volljährigen Kinder: …“. Außerdem erwähnt die Frage nur „keine Ehegattin und kein Ehegatte“, obwohl der Lean-Term auch eingetragene Partnerinnen und Partner ausschließt.

5. **`AustrianLawLean/Fragen/BestattungLaender.lean`, `frage_ktn_ehegattin_vor_kindern` (Zeilen 67–73) und `frage_stmk_ohne_schein` (Zeilen 41–45)**
   - **Befund:** `frage_ktn_ehegattin_vor_kindern` verwendet im Fragetext den umgangssprachlichen Ausdruck „erwachsene Kinder“ statt des Gesetzesbegriffs „volljährige Nachkommen“ (§ 14 Abs 3 K-BStG). In `frage_stmk_ohne_schein` antwortet die Prosa allgemein („nie zulässig“), der Satz prüft aber nur das Einzeldatum `⟨2026, 12, 15⟩` statt die bereits bewiesene All-Aussage `ohne_schein_nie` zu verwenden.

---

## Geprüft ohne Beanstandung

- **Grenzen und Operatoren:**
  - `StmkLBG/Fristen.lean` (`rechtzeitig`, `rechtzeitig_plusTage`): Kalendertagsrechnung mit § 902 Abs 1 ABGB (`NOR12018626` wortgetreu zitiert) ist klar als Lesart ausgewiesen; 14. Tag (`27.12.`) zulässig, 15. Tag (`28.12.`) unzulässig.
  - `OoeLBG/Fristen.lean` (`erlaubt`, `obergrenze_ohne_kuehlung`, `obergrenze_mit_kuehlung`, `kuehlung_verlaengert`): Stundenrechnung (`48 ≤ stunden`, `< 96` bzw. `< 240`) stimmt mit „nach Ablauf von 48 Stunden“ und „vor Ablauf von 96 Stunden / zehn Tagen“ überein; die Lesart, dass Satz 2 die Obergrenze unter Beibehaltung der 48-Stunden-Untergrenze ersetzt, ist sachlich vertretbar und als Lesart ausgewiesen.
  - `KtnBStG/Fristen.lean` (`fruehestensZulaessig`, `untergrenze`, `keine_obergrenze`): `36 ≤ stunden` („nicht vor Ablauf von 36 Stunden“) ist beidseitig (`35`/`36`) abgesichert; Fehlen einer gesetzlichen Obergrenze korrekt dargestellt.
  - `BgldLBG/Fristen.lean` (`erlaubt`, `erlaubtAbTotenbeschau`, `untergrenze`, `obergrenze`, `anker_totenbeschau`, `zulaessig_nichtleer`): Anker Totenbeschau, Grenzen `24 ≤ stunden ≤ 192` („frühestens 24 Stunden und längstens acht Tage“, als 192 Stunden als Lesart ausgewiesen) beidseitig (`23`/`24`, `192`/`193`) abgesichert; `Nat`-Subtraktion für Bestattung vor Totenbeschau klemmt sicher auf `0` (`false`) und ist dokumentiert.
- **Rangfolgen und Auffangregeln:** `rangfolge` in `StmkLBG/Angehoerige.lean` (Ehegatte/Partner → volljährige Kinder → Eltern → Haushaltsgemeinschaft; Auffang Erdbestattung) und in `KtnBStG/Angehoerige.lean` (Ehegatte/Partner → volljährige Nachkommen → Vorfahren → volljährige Geschwister → Haushalt; Auffang Gemeinde) entsprechen der gesetzlichen Reihenfolge; `haushalt_nur_ohne_angehoerige` beweist die echte Notwendigkeit.
- **Rechtsprechung:** Alle sechs Gesetzesmodule weisen die Abwesenheit von Judikatur korrekt als „Keine Entscheidung gefunden“ mit Abfragedatum (13. 12. 2026), Gerichten (`Vwgh`, `Lvwg`, `Vfgh`, `Justiz`) und Suchbegriff aus.

Funde: Klasse 1: 1, Klasse 2: 1, Klasse 3: 2, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1, `StmkLBG/Fristen.lean`, `erlaubt_fruehere_bestattung` | Docstring sagte „spätere“, der Satz beweist „frühere“ (Tag `a` zwischen Tod und `b`). Docstring korrigiert; Lean-Satz unverändert. |
| Klasse 2, `StmkLBG/Angehoerige.lean`, Rechnung | Zutreffend: § 17 Abs 1 ordnet die volljährigen Kinder „dem Alter nach“. Rechnung korrigiert: nur die Reihung innerhalb der Kinder ist nicht modelliert; für Eltern und Haushaltsperson sagt der Wortlaut nichts dazu. |
| Klasse 3.1, `StmkLBG/Angehoerige.lean`, `eltern_nur_ohne_vorrang` | Zutreffend, Satz war nur hinreichend. Jetzt beide Richtungen: `eltern_nur_ohne_vorrang` (notwendig, beweist aus `bestimmung … = .gruppe .eltern`) und `eltern_ohne_vorrang_bestimmen` (hinreichend). Befund angepasst. |
| Klasse 3.2, `OoeLBG/Fristen.lean`, `untergrenze` | Zutreffend: nur Einzelwerte. Neu `vor_48_nie`: für jede Stunde unter 48 unzulässig, beweisbar für alle Stunden. Befund angepasst. |
| Klasse 4.1, `StmkLBG/Fristen.lean`, Untergrenze | Beispiel für den Tag vor dem Tod ergänzt (`rechtzeitig ⟨2026,12,13⟩ ⟨2026,12,12⟩ = false`). |
| Klasse 4.2, `OoeLBG/Fristen.lean`, Docstring von `erlaubt` | Wortlaut korrigiert: „mit geeigneter Kühlung vor Ablauf von zehn Tagen“. |
| Klasse 4.3, `KtnBStG/Angehoerige.lean`, Nicht modelliert | Geschwister ergänzt; Beispiele für die Zwischenränge (Nachkommen vor Vorfahren, Vorfahren vor Geschwistern) ergänzt. |
| Klasse 4.4, `Fragen/BestattungLaender.lean`, Kinder vor Eltern | Frage umformuliert: Ja-/Nein-Frage mit Ausschluss von Ehegatte und eingetragenem Partner; Antwort beginnt mit „Ja“. |
| Klasse 4.5, `Fragen/BestattungLaender.lean` | „erwachsene Kinder“ durch „volljährige Nachkommen“ ersetzt; die Frage zum Totenbeschauschein stützt sich nun auf `ohne_schein_nie` (alle Daten). |

Gate nach den Änderungen: siehe Commit-Nachricht und `PR.md`.
