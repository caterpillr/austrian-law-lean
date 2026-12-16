# Review: ArbVG Betriebsratsschutz, Allaussagen (§§ 120 bis 122, 169 ArbVG)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Claude-Subagenten.

Geprüft (nur Dateien gelesen, kein RIS, kein Build; die `.olean` des Moduls liegt vor, das Modul baut also):
`AustrianLawLean/ArbVG/BetriebsratsschutzAllaussagen.lean`, `AustrianLawLean/Fragen/Betriebsratsschutz.lean`, dazu der Wortlaut im Kopf von
`AustrianLawLean/ArbVG/Betriebsratsschutz.lean`, `Grundlagen/Datum.lean` (`monate_laenge`, `monateUntergrenze`/`monateObergrenze`), `AVG/Fristen.lean`
(`verschiebe`, `maxVerschiebung = 14`, `fristEndeMonate`), `Grundlagen/Wertung.lean` (Kleene `und`/`oder`/`nicht`, `Verfeinert`) und
`Grundlagen/WertungSchnittstelle.lean` (`Verfeinerbar`, `Monoton`, `flach`, `EntschiedenMaximal`).

## Ergebnis in Kürze

Kein Fund der Klasse 1. Die Schranken 89 und 92, die Verschiebung von höchstens 14 Tagen (als Modellgrenze ausgewiesen), die Genau-dann-Sätze zu § 121 Z 1 bis 3 und
§ 122 Abs 1 und 2, die Monotonie-Sätze und die Instanzen `Verfeinerbar` stimmen mit Definitionen und Wortlaut überein. Gefunden wurden eine überzogene Aussage
zur Mandatsschutzklausel, eine irreführende Überschrift und drei Prosa-Unschärfen.

## Was nachgeprüft wurde (ohne Fund)

* **Schranken:** `schutzende_untergrenze` folgt aus `monate_laenge` (`monateUntergrenze 3 = 89`) und `verschiebe_nie_frueher`; `schutzende_obergrenze` aus
  `monateObergrenze 3 = 92` und `verschiebe_hoechstens` (`≤ t + n`, `n = maxVerschiebung = 14`). Die Richtungen stimmen (Ende frühestens `e + 89`, spätestens `e + 92 + 14`).
  `fristEndeMonate` ist `verschiebe k maxVerschiebung (plusMonate e 3).toTag`, die `rfl`-Gleichung im Beweis passt. Die 14 Tage heißen im Satz und im Kopf Modellgrenze, nicht Gesetz.
  Gegenprobe der unteren Schranke: 31. 1. plus drei Monate = 30. 4. (28 + 31 + 30 = 89 Tage).
* **Schutzsätze:** `schutz_am_erloeschenstag`, `schutz_mindestens_89_tage`, `kein_schutz_nach_obergrenze`, `schutz_bei_einstellung`, `schutz_laufend`, `schutz_intervall` tragen genau die
  Hypothesen, die die Docstrings nennen (`le_iff_toTag` gilt für gültige Daten ab 2000; `schutz_intervall` für beliebige Werte, nur Transitivität). Das Beispiel
  (Erlöschen 30. 9. 2026, Ende 30. 12. 2026) ist richtig: 30. 12. 2026 ist ein Mittwoch und kein freier Tag; ebenso der 30. 6. 2027 (Mittwoch) in der Frage.
* **Zustimmung:** `kuendigung_unwirksam_gdw` (`g ∧ z ≠ vorher`), `entlassung_nachtraeglich_gdw` (genau Z 2 und Z 5), `nachtraeglich_zwei_von_fuenf`,
  `wirkung_nur_bei_nachtraeglich_vom_grund_abhaengig`, `entlassung_nie_strenger_als_kuendigung`, `entlassung_milder_moeglich` stimmen mit den Definitionen und mit § 120 Abs 1 und § 122 Abs 3 überein.
* **§ 121:** Die rechte Seite von `voraussetzung121_erfuellt_gdw` entspricht Z 1 (Einstellung und Nachweis), Z 2 (unfähig, Wiederherstellung nicht zu erwarten, Weiterbeschäftigung nicht zumutbar) und Z 3
  (beharrlich, unzumutbar aus Gründen der Arbeitsdisziplin, Klausel verneint). `voraussetzung121_nichtErfuellt_gdw` ist die richtige Kleene-Dualisierung
  (`nicht a = nein ↔ a = ja`; Klausel `ja` schließt Z 3 aus). `klausel_schliesst_z3_aus_auch_bei_offenem_rest` verlangt Z 1 und Z 2 verneint; die Hypothesen genügen, und der Befundtext nennt sie.
* **§ 122:** `voraussetzung122_erfuellt_gdw` gibt die sieben Alternativen (Z 1, Z 2, Z 3 erster Satzteil mit Klausel, Vorteile, Z 4 erster Satzteil mit Klausel, Nebengeschäft, Z 5 mit Klausel) und
  Abs 2 richtig wieder; das deckt sich mit § 120 Abs 1 Satz 3 („§§ 121 Z 3 und 122 Abs. 1 Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5“). `zumutbarkeit_schliesst_entlassung_aus` und
  `voraussetzung122_kein_grund` sind richtig (`und a nein = nein`; alle Gründe `nein` ergibt `nein`).
* **Feststehend schlägt offen:** Umgesetzt durch Kleene-Verknüpfung (`nein` schlägt `offen` in `und`); die Sätze weisen es ohne Zusatzannahme nach, soweit die Hypothesen reichen.
* **Schnittstelle:** Die Instanzen `Verfeinerbar Kuendigung121`/`Entlassung122` (punktweise `Wertung.Verfeinert`, entschieden = keine Wertung `offen`) und
  `Verfeinerbar.flach GerichtsVoraussetzung.offen` sind korrekt; `voraussetzung121_monoton`/`122_monoton` folgen den Ausdrücken (alle acht bzw. neun Felder, `h8` dreimal bei § 122 richtig); `…_bestimmt_bleibt`
  nutzt `flach_maximal` richtig. Die Aussage „§ 121 ist read-once, § 122 nicht (Klausel dreimal)“ stimmt mit den Definitionen. „Nicht bewiesen: Exaktheit“ ist ehrlich ausgewiesen.
* **Fragen:** Alle drei Antworten (Ja/Nein, Daten 30. 6. und 1. 7. 2027, Untreue Nein / Straftat Ja, zumutbar trotz offener Tätlichkeit Nein) stimmen mit den Theoremen überein; die Zitate aus § 120 Abs 1,
  § 120 Abs 3, § 122 Abs 2 und 3 stimmen mit dem Wortlaut im Kopf von `Betriebsratsschutz.lean`; die genannten Sätze existieren und stützen die Antworten.

## Funde

### 1. Klasse 3 (Lücke): Mandatsschutzklausel, Irrtum und zweite Satzteile nicht bewiesen

Datei `AustrianLawLean/ArbVG/BetriebsratsschutzAllaussagen.lean`, Deklaration `klausel_beruehrt_straftat_nicht`, dazu Kopf (Aufzählung „Voraussetzungen“) und Befund „Die Klausel des § 120 Abs 1 Satz 3 trifft nur drei der fünf Entlassungsgründe“.

Der Docstring sagt: „Die Klausel berührt die Straftat (Z 2) und den Irrtum (Z 1) nicht“. Der Befund sagt: „Bei einer Straftat nach Z 2 und bei Irrtum nach Z 1 ändert sie nichts“. Der Kopf schreibt dem Satz zu:
„die Mandatsschutzklausel gilt für Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5, nicht für Z 1 und Z 2“. Der Satz beweist nur: `straftat = ja` und `weiterbeschaeftigungZumutbar = nein` ergeben `erfuellt`
(für jede Klausel). Für Z 1 (Irrtum) steht kein Satz da; ebenso keiner dafür, dass Vorteile (Z 3 zweiter Satzteil) und Nebengeschäft (Z 4 zweiter Satzteil) von der Klausel unberührt bleiben, und keiner dafür, dass sie bei
Untreue, Geheimnisverrat und Tätlichkeit tatsächlich wirkt (`klausel = ja` und sonst nur dieser Grund ergibt `nichtErfuellt`). Das Letzte steht nur als Einzelbeispiel in `Betriebsratsschutz.voraussetzung122_faelle` (Tätlichkeit mit Klausel; Vorteile mit Klausel).
Alles folgt zwar aus `voraussetzung122_erfuellt_gdw` (der Satz zeigt, wo `mandatsklausel` vorkommt), aber das ist nicht der benannte Satz. Vorschlag: einen Satz „Klausel betrifft nur …“ (Variation der Klausel bei `irrtum = ja`, `vorteile = ja`,
`nebengeschaeft = ja` ändert nichts; bei `untreue`/`geheimnisverrat`/`taetlichkeit = ja` und sonst `nein` ergibt `klausel = ja` `nichtErfuellt`) ergänzen oder die Prosa auf die Straftat beschränken und auf `voraussetzung122_erfuellt_gdw` verweisen.
Außerdem „trifft nur drei der fünf Entlassungsgründe“: Z 3 und Z 4 trifft die Klausel nur zur Hälfte; der Wortlaut „erster Satzteil“ sollte im Befundtitel stehen.

### 2. Klasse 2 (irreführend): Überschrift „89 bis 106 Tage“

Datei `AustrianLawLean/ArbVG/BetriebsratsschutzAllaussagen.lean`, Kopf, Befund „Der Schutz dauert nach dem Erlöschen 89 bis 106 Tage, nie weniger als drei Kalendermonate“.

Die 106 sind 92 plus die Modellgrenze `maxVerschiebung = 14`, nicht ein Wert des Gesetzes oder ein scharfer Wert des Modells (so viele freie Tage in Folge gibt es nicht; die Schranke wird nicht erreicht). Der Text darunter nennt die 14 Tage richtig als
Modellgrenze, die fett gesetzte Aussage nicht. Auf der Webseite wird die Überschrift allein gelesen. Vorschlag: „89 bis 92 Tage plus Verschiebung über freie Tage (im Modell höchstens 14 Tage)“. Ebenso steht „nie weniger als drei Kalendermonate“
neben `schutzende_untergrenze`, der Satz beweist aber nur `≥ e + 89` (das ist für drei Monate zwar die scharfe untere Schranke, aber nicht „drei Kalendermonate“ als solche).

### 3. Klasse 4 (Prosa): Aufzählung im Kopf unvollständig

Datei `AustrianLawLean/ArbVG/BetriebsratsschutzAllaussagen.lean`, Kopf. Der Satz `voraussetzung122_kein_grund` fehlt in der Aufzählung „Voraussetzungen“ (er ist ein eigener inhaltlicher Satz: kein Grund ergibt `nichtErfuellt`, was auch immer Klausel und
Zumutbarkeit sind; kein Hilfssatz). Auch die Sätze `schutzAm_erloschen_iff`, `le_iff_toTag`, `le_trans'`, `verschiebe_hoechstens` sind Hilfssätze und im Kopf nicht genannt; das ist unschädlich, aber ihr Docstring sagt es bei `schutzAm_erloschen_iff` („Hilfssatz“) nur
im Wort, nicht im Kopf.

### 4. Klasse 4 (Prosa): Lesart „Schutz bis einschließlich Endtag“ in den Sätzen und im ersten Befund nicht gekennzeichnet

Datei `AustrianLawLean/ArbVG/BetriebsratsschutzAllaussagen.lean`, Docstrings von `schutzende_nach_erloeschen`, `schutz_am_erloeschenstag`, `schutz_mindestens_89_tage`, `kein_schutz_nach_obergrenze` und der erste Befund.

Die Lesart steht im Kopf („Annahmen und Lesarten sind die des Moduls …“) und in der Frage 1, nicht aber an den Stellen, an denen „der Schutz endet frühestens 89 Tage nach dem Erlöschen“ / „jeder … Tag ist geschützt“ gelesen wird. Bei Zählung ohne den Endtag verschöben sich
alle Tageszahlen um einen Tag (89 bis 106 Tage würden 88 bis 105 geschützte Folgetage). Zusätzlich: `schutz_am_erloeschenstag` schließt mit „Der Schutz endet also nie vor dem Erlöschen“; das gilt nur für nicht dauernd eingestellten Betrieb und unter
`annahmeDerWahl ≤ e` (bei dauernder Einstellung steht das Ende bei `ablaufTaetigkeitsdauer`, das vor `e` liegen kann).

### 5. Klasse 4 (Prosa): „wirksam“ in der Antwort der Frage 2

Datei `AustrianLawLean/Fragen/Betriebsratsschutz.lean`, `frage_nachtraegliche_zustimmung`.

Die Frage lautet „Ist die Entlassung jetzt wirksam?“, die Antwort „ja bei der Straftat“. Das Modell zeigt nur `nichtWegenSchutzUnwirksam` (nicht wegen § 120 rechtsunwirksam; „andere Gründe bleiben offen“, Docstring von `Wirkung120`).
Der Antworttext sollte das sagen („nicht wegen § 120 unwirksam; andere Mängel sind nicht geprüft“), damit „wirksam“ nicht als Gesamtergebnis gelesen wird. Das Nein bei der Untreue ist durch das Modell gedeckt.

## Zählung

Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3) `klausel_beruehrt_straftat_nicht` | Docstring auf die Straftat beschränkt; neue Sätze `klausel_beruehrt_irrtum_nicht`, `klausel_beruehrt_vorteile_nebengeschaeft_nicht`, `klausel_wirkt_bei_z3_z4_z5`; Kopf und Befund nennen sie |
| 2 (Klasse 2) „89 bis 106 Tage“ | Befund-Überschrift: mindestens 89, höchstens 92 Tage plus Verschiebung über freie Tage |
| 3 (Klasse 4) `voraussetzung122_kein_grund` im Kopf | im Kopf ergänzt |
| 4 (Klasse 4) Lesart Endtag | im Befund und im Satz `schutz_am_erloeschenstag` gekennzeichnet |
| 5 (Klasse 4) „wirksam“ in Frage 2 | Frage und Antwort sagen „wegen § 120 nicht mehr rechtsunwirksam“ |
