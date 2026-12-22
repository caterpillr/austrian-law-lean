# Review PR #1244 (caterpillr): Allaussagen KlGG, BPGG, K-SHG § 12

Stand 22. 12. 2026, Worktree `~/p/austrian-law-lean-p1244` (Branch pr-1244, main eingemergt). Nur gelesen.

**Gesamt:** Alle neuen Sätze bauen mit `--wfail`. In den Ungleichungen und Quantoren habe ich keinen falschen Satz gefunden, die
Hypothesen sind erfüllbar. Keine Definition ist geändert. Die Funde betreffen zwei Stellen, an denen der Beitrag ein fragliches
Ergebnis der Ausgangsmodule in neuen Sätzen und Fragen festschreibt, sowie Text.

**Zahl je Klasse:** K1: 0 · K2: 2 · K3: 0 · K4: 5. Dazu zwei Änderungen an veröffentlichten Modulen (Punkt 4c, 4d), außerhalb
des PR-Umfangs.

## Befunde

### 1 (K2) Überleitung: Frage und Befund behaupten ‚nicht erfasst‘, wo § 43 Abs 2 sinngemäß überleitet

* `AustrianLawLean/Fragen/PflegegeldUeberleitung1993.lean:22`
  (`ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 1⟩, .ja⟩ = .nichtErfasst`)
* `AustrianLawLean/BPGG/Uebergang1993BPGGAllaussagen.lean:52` (Befund ‚Feststehendes schlägt Offenes‘), `:235`, `:262`
* `site/befunde.md:554` (Überschrift ‚Feststehendes schlägt Offenes‘)

§ 43 Abs 2 Satz 1: „Allen am 1. Juli 1993 noch nicht rechtskräftig abgeschlossenen Verfahren sind für die Zeit bis zum
30. Juni 1993 die bis zu diesem Zeitpunkt jeweils für die Beurteilung des Anspruches geltenden Bestimmungen der im § 3 genannten
Normen zugrunde zu legen; § 38 Abs. 1 erster Satz und Abs. 2 gelten sinngemäß.“

Für eine erst nach dem 30. Juni rechtskräftige Zuerkennung in einem offenen Verfahren steht die Nichterfassung also nicht fest.
Die Prosa schränkt ehrlich auf Satz 1 ein. Der Lean-Wert heißt aber `nichtErfasst`, und die Frage schreibt ihn für den 1. Juli
als zweite Hälfte des Satzes fest, obwohl das Modell Rechtskraft am 1. Juli sonst als offen behandelt.

**Vorschlag:** Das zweite Konjunkt aus `frage_ueberleitung_stufe2` streichen. Befund und `befunde.md` nicht als ‚Feststehendes‘
für die späte Zuerkennung führen, nur für das Landesrecht. Die eigentliche Korrektur steht unter 4d.

### 2 (K2) § 19: neue Frage und neues Beispiel schreiben `offen` fest, wo der Wortlaut den Nachlass ergibt

* `AustrianLawLean/Fragen/BPGGAnspruchsuebergang.lean:42` (`frage_pflegender_allein`, zweites Konjunkt)
* `AustrianLawLean/BPGG/AnspruchsuebergangNachlassAllaussagen.lean:393`

Person 2 ist dort bloß beteiligt, Person 1 hat überwiegend gepflegt und nicht beantragt. Wortlaut siehe 4c. Die Antwort sagt
selbst, dass der Nachlass naheliegt.

**Vorschlag:** Mit 4c zusammen korrigieren, sonst das zweite Konjunkt und den Antwortsatz aus der Frage nehmen.

### 3 (K4) Satzname doppelt

`BPGG/Uebergang1993BPGGAllaussagen.lean:300` `nach_anrechnung_null_gdw`; derselbe Name steht in
`AlVG/LeistungshoeheAllaussagen.lean:313`. CONTRIBUTING „Inhalt“: „Satznamen sind im ganzen Projekt eindeutig.“

**Vorschlag:** `nach_anrechnung_null_gdw_bpgg` (samt Verweisen im Kopf, in der Frage und im `example`).

### 4 (K4) Entfaltungen als Schlüsselsätze in der Modultabelle

* `Uebergang1993BPGGAllaussagen.lean:69`: `stichtag_offen_beide` und `nach_anrechnung_antitone`. Der Modulkopf sagt selbst,
  diese Entfaltungen (`stichtag_offen_beide`, `anrechnung_*`) seien „keine Schlüsselsätze“.
* `AnspruchsuebergangNachlassAllaussagen.lean:72`: `uebergang14a_le_nachzuzahlen` (laut Kopf `uebergang14a_*` ausgewiesen).
* `KtnSHG/LebensunterhaltAllaussagen.lean:50`: `summe_zerlegung` (im Befund als Rechenregel der Abrundung ausgewiesen).

**Vorschlag:** In der Modultabelle durch Sätze mit Gehalt aus demselben Modul ersetzen oder streichen. Danach
`tools/module_erzeugen.py`.

### 5 (K4) Befund § 14a: verschachtelter Text und ‚bleibt dem Bezieher‘

* `AnspruchsuebergangNachlassAllaussagen.lean:53`: „(ausgewiesen: `…le_nachzuzahlen`, `…laesst_dem_bezieher` ist ausgewiesen:
  …)“ ist kaputt formuliert.
* `:109` `uebergang14a_laesst_dem_bezieher` ist `(n - x) + x = n` mit `x ≤ n`. Das Modell kennt keinen Empfänger des Rests;
  die Antwort in `Fragen/BPGGAnspruchsuebergang.lean:20` („bleibt im Modell dem Bezieher“) ist durch den Satz nicht getragen.

§ 14a Abs 1 Satz 2: „… jedoch nur bis zur Höhe des nachzuzahlenden Betrages.“

**Vorschlag:** Satz und Halbsatz in der Antwort streichen; Klammer richten.

### 6 (K4) § 18a: Zweifel an der eigenen Lesart überzogen

* `AnspruchsuebergangNachlassAllaussagen.lean:55-56` („Halbsatz … läuft leer … Lesart fraglich“)
* `Fragen/BPGGAnspruchsuebergang.lean:28` („Ohne Abzug stünde ihm der Betrag der Stufe 4 zu“)

§ 18a Abs 3 Satz 2: „Ein bereits rechtskräftig zuerkanntes Pflegegeld und die gemäß § 7 anrechenbaren Geldleistungen sind bei
der Berechnung des Vorschusses zu berücksichtigen.“ Einzelheiten unter Punkt 5.

**Vorschlag:** Im Befund: „Für Stufe 4 bis 7 ergibt sich aus dem Halbsatz unter dieser Lesart kein zusätzlicher Mindestbetrag;
er wirkt bei zuerkannter Stufe 3.“ In der Frage den Satz „Ohne Abzug stünde ihm …“ streichen (ein Nichtabzug widerspräche
Satz 2).

### 7 (K4) Ablöse: an wen gezahlt?

`Fragen/KleingartenFristen.lean:30`: „Ich habe vor zwei Jahren eine überhöhte Ablöse gezahlt. Kann ich sie noch
zurückfordern?“ Antwort „Nein“.

§ 11 Abs 5 Satz 1 und 2: „Bei Abschluß des Unterpachtvertrages ist der Generalpächter berechtigt, den Ersatz einer dem
bisherigen Unterpächter nach § 16 Abs. 1 geleisteten Entschädigung vom neuen Unterpächter zu verlangen. Ablöseleistungen, die
dieses Ausmaß übersteigen, können innerhalb eines Jahres, gerechnet vom Zeitpunkt der Leistung, zurückgefordert werden.“

Die Frist ist im Zusammenhang der Zahlung an den Generalpächter geregelt. Eine private Ablöse an den Vorpächter kann ein Leser
für miterfasst halten; das ist nicht entschieden und im Modell nicht geprüft.

**Vorschlag:** „… beim Abschluss des Unterpachtvertrags dem Generalpächter eine überhöhte Ablöse gezahlt“.

## Zu Punkt 4: die vier offenen Fragen

### 4a `KlGG.Pachtzins.vorausschauRechtzeitig` (§ 11a Abs 3): **Ergebnis lassen**

„Der Generalpächter hat spätestens vor Ablauf des laufenden Kalenderjahres mindestens vier Wochen lang … eine Vorausschau
aufzulegen, in der für das folgende Kalenderjahr …“

„spätestens vor Ablauf“ setzt nur eine Obergrenze; „laufend“ benennt, welches Jahresende gemeint ist, nicht einen frühesten
Beginn. Die Grenze nach unten zu ziehen, wäre ein Umkehrschluss. Empfehlung: im Docstring als **Lesart** führen und dazusagen,
dass der Inhalt (Angaben für `jahr + 1`) nicht geprüft wird. Keine CORRECTIONS.md. Aufrufer: nur `KlGG/Pachtzins.lean`
(`vorausschauRechtzeitigW`, `vorausschau_grenze`, `_lesarten`, `_frueher_beginn`, `_jahresende_regeln`); die gleichnamige
Funktion in `WGG` ist eine andere. Der PR berührt sie nicht.

### 4b ‚länger als‘ in `KlGG/Kuendigung.lean`: **Verschiebung lassen, kein Widerspruch zu lit d**

§ 12 Abs 2 lit a: „… trotz einer … Mahnung länger als einen Monat im Rückstande bleibt“. Lit d: „den Kleingarten ohne
zwingenden Grund länger als ein Jahr nicht im Sinne des § 1 Abs. 1 verwendet“. § 12 Abs 4: „… wenn seither mehr als ein halbes
Jahr verstrichen ist.“

Beim Rückstand ist vor Fristablauf zu zahlen, bei der Verfristung zu kündigen: Handlungsfristen, die nach der Projektregel
rücken. Lit d (erster Fall) ist ein Zustand ohne befristete Handlung: reiner Zeitablauf, rückt nicht. Empfehlung: Ergebnis
lassen, die Einordnung als Handlungsfrist an `rueckstandUeberFrist` (`:559`) und `verhaltenVerfristet` (`:686`) als **Lesart**
nennen. Keine CORRECTIONS.md. Aufrufer: `rueckstandUeberFrist`, `…W`, `unterpaechter…`, `generalpaechter…` in `Kuendigung`,
`Fragen/Kleingartengesetz`, `Fragen/KleingartenFristen`, `KlGG/FristenAllaussagen`; `verhaltenVerfristet` nur im Modul. Die
neuen Allaussagen gelten für jede Regel und hängen nicht an der Entscheidung.

### 4c `AnspruchsuebergangNachlass.berechtigte` (§ 19, bloß Beteiligte): **ändern auf `nachlass`**

§ 19 Abs 1 Schlussteil: „Liegt ein Überwiegen im Sinne der Z 1 oder 2 nicht vor, besteht die Bezugsberechtigung zu gleichen
Teilen.“ Abs 2: „Wird innerhalb von sechs Monaten … von bezugsberechtigten Personen gemäß Abs. 1 kein Antrag auf Auszahlung
gestellt oder sind keine solchen Personen vorhanden, fällt die noch nicht ausgezahlte Geldleistung in den Nachlaß.“

Liegt ein Überwiegen vor, ist ein bloß Beteiligter nicht bezugsberechtigt; sein Antrag zählt nicht. Offen bleibt nur der
Antrag der Z-2-Person neben einer Z-1-Person (Rangordnung). Empfehlung: in `:313` die Bedingung auf
`p.kamUeberwiegendAuf` einschränken, Docstring von `Berechtigte.offen` und Kopf anpassen, **CORRECTIONS.md**. Mitzuändern:
`berechtigte_beispiele` (Fall mit `false true` = bloß beteiligt), `AnspruchsuebergangNachlassAllaussagen` (Beispiel `:393`,
Kopf, Befund, Beweise von `berechtigte_nachlass_ohne_antrag`), `Fragen/BPGGAnspruchsuebergang` (`frage_pflegender_allein`).
Andere Aufrufer gibt es nicht.

### 4d `Uebergang1993BPGG.ueberleitung` (§ 43 Abs 2 Satz 1 zweiter Halbsatz): **ergänzen**

Wortlaut siehe Befund 1. `:260` gibt für jede Rechtskraft nach dem 30. Juni `nichtErfasst`. Empfehlung: Eingabe, ob das
Verfahren am 1. Juli 1993 anhängig war (oder `verfahrensstand`): anhängig und Personenkreis bejaht → sinngemäß `stufe2Ab`;
Rechtskraft genau am 1. Juli oder Anhängigkeit unbekannt → `offen`; nicht anhängig → `nichtErfasst`. Mindestlösung ohne neue
Eingabe: späte Rechtskraft → `offen`. In beiden Fällen **CORRECTIONS.md**. Mitzuändern: `ueberleitung_stufe2_gdw`,
`_spaet_nie`, `_offen_gdw`, ihre Beispiele, `frage_ueberleitung_stufe2`, `befunde.md`. Außerhalb dieser Dateien und
`Uebergang1993BPGG` ruft niemand `ueberleitung` auf.

## Zu Punkt 5: § 18a Abs 3

„… Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 3 zu gewähren; sollte bereits ein Pflegegeld mindestens in Höhe
der Stufe 3 rechtskräftig zuerkannt sein, sind Vorschüsse mindestens in Höhe des Pflegegeldes der Stufe 4 zu gewähren.“

Der Wortlaut trägt die Lesart ‚Abzug‘: Bei Stufe 3 ergibt sie zusammen genau Stufe 4 (295,90 Euro Vorschuss, 2026), bei Stufe
4 bis 7 ist der Mindestbetrag durch das Zuerkannte schon erreicht. Die Gegenlesart ‚Stufe 4 zusätzlich‘ passt schlecht zu
Satz 2. Ganz zwingend ist es nicht, das Gesetz sagt nicht, wie zu berücksichtigen ist. Die Formulierungen mit
‚**Mindest**vorschuss null‘ samt „ein höherer ist nicht ausgeschlossen“ halte ich nicht für irreführend; `befunde.md` sagt das
auch. Nur Befund 6 ist zu glätten.

## Zeitliche Geltung

* BPGG §§ 14a bis 19: geltende Fassung; § 18a zuletzt BGBl. I Nr. 32/2026 (in Kraft). Kein Altfallproblem gefunden.
* BPGG §§ 38 bis 43: Module, Fragen und Befund nennen 1993 und vergangene Tage. Ein Leser kann sie nicht gut für heutiges Recht
  halten. Kein Befund.
* K-SHG § 12: Fassung ab 1. 1. 2025 (LGBl. Nr. 82/2024) laut Zwischenspeicher und `stand/` (17. 12. 2026). Ohne eigenen
  RIS-Abruf kein Hinweis auf eine neuere Fassung.
* KlGG: §§ 5, 11 in der Fassung seit 22. 3. 1990. Übergangsbestimmungen der Novellen nicht geprüft (kein Text).

## Modul × Ergebnis

| Modul | Sätze richtig | Funde |
|---|---|---|
| `KlGG/FristenAllaussagen` | ja | keine |
| `KlGG/PachtzinsAllaussagen` | ja | keine |
| `BPGG/AnspruchsuebergangNachlassAllaussagen` | ja | 2, 4, 5, 6 |
| `BPGG/Uebergang1993BPGGAllaussagen` | ja (im Modell) | 1, 3, 4 |
| `KtnSHG/LebensunterhaltAllaussagen` | ja | 4 |
| `Fragen/BPGGAnspruchsuebergang` | baut | 2, 5, 6 |
| `Fragen/PflegegeldUeberleitung1993` | baut | 1 |
| `Fragen/KleingartenFristen` | Rechnung richtig | 7 |
| `Fragen/KleingartenRueckforderung` | Daten und Wochentage richtig | keine |
| `Fragen/SozialhilfeKaernten` | Rechnung richtig | keine |
| Kommentaränderungen in vier Modulen | nur Kommentare | keine |
| `stand/` | nur Dateilisten ergänzt, kein Eintrag verloren (auch die BPGG-Zeilen) | keine |
| `site/build.py`, `site/module.md`, `site/befunde.md` | Gruppenzuordnung plausibel, Befunde vom Text getragen | 1 |

## Werkzeuge

* `lake build --wfail` (neue und geänderte Module samt Fragen): erfolgreich.
* `tools/stellen.py --streng`: 0 Fehler, 0 Warnungen.
* `tools/zitate.py --offline` über die geänderten Lean-Dateien: OK.
* `tools/hinweise.py`: 0 Fehler. Ein neuer Hinweis `[umkehrschluss]` zu `anspruchsuebergang_gdw`: Fehlalarm (`false` ist dort
  das Ergebnis eines Datumsvergleichs).
* `verify/kernlogik.py`: 0 harte Verstöße, zwei Warnungen außerhalb des PR.
* `site/build.py --check-only` (über `uv`, wie `verify/bau_webseite.sh`): Exit 0. `tools/module_erzeugen.py --pruefen`: OK.
* Mutation: nicht gelaufen, die neuen Module haben keine eigenen Definitionen (`def`, `structure`, `inductive`: 0). Es wurde
  kein Mutationsverzeichnis angelegt.

## Nicht geprüft

* Gate und Vollbau (Vorgabe), `verify/Axioms.lean`.
* Wortlaut von § 13 K-SHG (nicht im Zwischenspeicher gefunden). Ob die Deckelung nur Volljährige trifft, habe ich nur aus dem
  Review des Beitragenden. Falls sie nach § 13 greift, sagt die ältere `Fragen/SozialhilfeLaender3` für drei Erwachsene
  ‚2 060 Euro‘ ohne Hinweis darauf (außerhalb dieses PR, nachsehen).
* Rechtsprechung (RS-Nummern), keine RIS-Abrufe.
* KlGG-Übergangsbestimmungen, §§ 48 ff BPGG im Einzelnen.
* Die Berichte unter `reviews/` des PR nur überflogen.
