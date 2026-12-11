# Semantisches Review vom 11. Dezember 2026: PR #626 (pzauner), AP 177 Teil 4: Wertungsfelder in MRG/Eintritt, MRG/Abloese, UWG/Ansprueche und EO/Gewaltschutz

Geprüft nach `AGENTS.md` (Abschnitte 3 und 4, besonders 3.2 Wertungen); Muster in Gliederung und Strenge: `reviews/2026-12-11-pr578-wertungen-teil3.md`, `reviews/2026-12-10-pr557-wertungen-teil2.md` und `reviews/2026-12-10-pr541-wertungen-folge.md`. Gegenstand: Branch `pr626` (Commit `8516346` von pzauner, Merge `3d421c2` mit `main`), lokal. `git diff main...pr626` zeigt **elf Dateien** (1136 Zeilen dazu, 287 weg): `EO/Gewaltschutz.lean`, `MRG/Abloese.lean`, `MRG/Eintritt.lean`, `UWG/Ansprueche.lean`, `Pruefungen/Mietvertragscheck.lean`, `Faelle/Altbauwohnung.lean`, `Faelle/Sonnenbrot.lean`, `Faelle/StreitInDerWohnung.lean`, `Fragen/Gewaltschutz.lean`, `Fragen/Miete.lean`, `site/module.md`. Nichts in `paket/`, kein `sorry`, kein neues Axiom, kein `native_decide`.

Die Funde sind im Arbeitsbaum behoben, soweit sie sich in der Sache klären ließen (geändert wurden nur zwei Docstrings in `UWG/Ansprueche.lean` und `EO/Gewaltschutz.lean`; kein Code, keine Beweise; keine git- oder gh-Aktion). Was offen bleibt, steht unter „Issue-Kandidaten“ und „Hinweise“.

## Gesamturteil: übernehmen mit kleinen Korrekturen

Der Verhaltenserhalt ist **belegt**. Für alle Eingaben mit entschiedenen Werten (`ja`/`nein`, Tatsachen) liefert jede geänderte Funktion dasselbe Ergebnis wie auf `main` (rund 125 000 Vergleiche in fünf Modulen, darunter 64 920 vollständige Berichte des Mietvertragschecks; null Abweichungen). Die Umstellung auf dreiwertige Eingaben ist korrekt (ein entschiedenes Ergebnis bleibt bei jeder Verfeinerung) und exakt (jeder Offen-Ausgang hat mindestens zwei verschiedene Ergebnisse unter seinen Verfeinerungen). Die Offen-Ausgänge (`Wertung.offen`, `none`, `some .offen`, `Eintretende.offen`, `Hinweis.abloeseOffen`) wirken nie wie „zulässig“, „zugestimmt“, „Eintritt“ oder „Wegweisung“, und ein feststehender Mangel schlägt Offen. Die früheren `Bool := true`-Voreinstellungen (`dringendesWohnbeduerfnis`, `gleichartig`, `interessenBeruehrt`, `interessenImAnderenStaat`, `zweckRechtfertigt`) und die `Bool := false`-Voreinstellungen im Gewaltschutz sind jetzt `.offen`; jeder Aufrufer, der sich darauf stützte, setzt die Annahme jetzt ausdrücklich und nennt sie im Docstring. Gefunden wurden nur kleine Lücken in Prosa und Beschreibung (ein verkürzter Rechtssatz-Auszug, eine veraltete Formulierung) und Hinweise.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 9 (2 behoben).

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen** (alle elf), je Funktion alt (`git show main:<Datei>`) gegen neu.
* **Alt gegen neu, maschinell** (Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/a29e2e99-5d27-4c27-8765-3c9656be0eee/scratchpad/rv626/`, nichts im Repo): die Dateien von `main` wurden unter den Namensräumen `EintrittAlt`, `AbloeseAlt`, `AnspruecheAlt`, `GewaltschutzAlt` und `MietvertragscheckAlt` übersetzt und neben die PR-Fassungen gelegt (`cmpEintritt.lean`, `cmpAbloese.lean`, `cmpAnsprueche.lean`, `cmpGewaltschutz.lean`, `cmpMvc*.lean`, je über `tools/begrenzt.sh`, `#eval`). Verglichen wird die `Repr`-Ausgabe nach Ersetzen der Namensräume; `Bool` (alt) gegen `Wertung.ofBool` (neu), bei `verbotenerBetrag`/`zulaessigerBetrag` `Nat` gegen `Option Nat`. Für die dreiwertige Prüfung gilt: **Korrektheit** (ein Ergebnis ≠ Offen bleibt bei jeder Verfeinerung gleich), **Exaktheit** (ein Offen-Ergebnis hat unter den vollständig entschiedenen Verfeinerungen mindestens zwei verschiedene Ergebnisse) und **Monotonie** (`a = offen ∨ a = b`).

  | Funktion | Eingaben | Abweichungen |
  |---|---|---|
  | `Eintritt`: `wohndauerAbtretung`, `abtretungBerechtigt`, `istLebensgefaehrte`, `eintrittsberechtigt`, `trittEin` (6 Verhältnisse × 7 Haushaltsjahre × 2⁴ `Bool` × dringendes Wohnbedürfnis/Wirtschaftsgemeinschaft ja/nein × Verzicht × 8 Wohnungen) | 43 008 Person×Wohnung-Eingaben (je Funktion; zusätzlich: kein Offen-Ausgang) | 0 |
  | `Eintritt.eintretende` (`feststehend` gegen alte Liste, `offen = []`) | 28 904 Listen × Wohnung | 0 |
  | `Abloese`: `verzichtAusnahme`, `verbotenerBetrag`, `verboten`, `zulaessigerBetrag` (alt `Bool`/`Nat`, neu `Wertung`/`Option Nat`) | 15 360 Eingaben je Funktion; dazu 18 für `verjaehrungJahre`/`strafeObergrenze` | 0 |
  | `Ansprueche.darfKlagen` und 40 Hilfsfunktionen (32 Kontexte × 10 Vorschriften × 5 Kl) | 1 640 | 0 |
  | `Gewaltschutz`: `Verhalten.genuegt`, `kann382b`, `kann382c` (256 Lagen) und `dauerZulaessig`/`beratungAuftragbar` | 298 | 0 |
  | `Mietvertragscheck`: vollständige Berichte, `zulaessigWertung`, `hinweise`, `maengel`, `verbotenerAbloeseBetrag` (2 Basen `muster`/`beispiel` × 2 560 Ablöse-Spezifikationen × 6 Wertungspaare × 2 Formblatt = 61 440; 12 × 12 Spezifikationen × 2 × 6 × 2 = 3 456 Paare; 24 leere Listen) | 64 920 Verträge | 0 |
  | Eintritt, neue Dreiwertigkeit: 12 096 Personen je Funktion (`istLebensgefaehrte` 528 offen; `eintrittsberechtigt` je Wohnung 1 608 offen, Wohnung 7: 1 272; `trittEin` 804 offen, Wohnung 7: 636) | je 33 600 Verfeinerungspaare × 17 Funktionsvarianten | 0 Korrektheit, 0 Exaktheit, 0 Monotonie |
  | Abloese, neue Dreiwertigkeit: 34 560 Vereinbarungen (4 032 offen), Konsistenz „`verboten = offen` genau dann, wenn `verbotenerBetrag = none`“ | 96 000 Paare | 0 / 0 / 0, Konsistenz 0 Verstöße |
  | UWG: 8 100 Kontext×Vorschrift×Kl (837 `some .offen`) | 62 500 Paare | 0 / 0 / 0 |
  | Gewaltschutz: 5 832 (Lage × 3 Funktionen; 774 offen) | 75 000 Paare | 0 / 0 / 0 |
  | Mietvertragscheck, nur neu: 5 652 Verträge (`zulaessigWertung` offen 723; `abloeseOffen` 2 376) | 616 300 Verfeinerungspaare (Ablöse-Spezifikationen, `intransparent`, `ausmalenGroeblich`) | 0 Monotonie, 0 Korrektheit, 0 unexakt; „`abloeseOffen` ⇒ `zulaessigWertung ≠ ja`“: 0 Verstöße; Berichtstext (bei `ja`: „Ergebnis: kein Mangel gefunden.“; bei `offen`: „…die Zulässigkeit ist nicht entschieden…“): 0 Verstöße |

  Zusammen rund 125 000 Vergleiche alt gegen neu (davon 64 920 vollständige Berichte) und rund 1,0 Millionen Schritte zur neuen Dreiwertigkeit. Meine erste Auswertung des Mietvertragschecks meldete 372 „Berichtstext-Verstöße“; das war ein Fehler meiner Prüfung (Punkt am Zeilenende, Offen-Zeile beginnt mit demselben Präfix) und ist korrigiert (danach 0).
* **Normtexte** (`tools/ris.py`, Fassung 11.12.2026): MRG §§ 12, 14, 27, UWG § 14, EO §§ 382b, 382c im Wortlaut gelesen. Die Zitate in Köpfen und Docstrings stimmen mit der aktuellen Fassung überein (`tools/zitate.py`: alle Norm-Zitate bestanden; die 44 gemeldeten „nicht gefunden“ sind ausnahmslos Rechtssatz- und Entscheidungszitate, bekannter Fehlalarm).
* **Rechtsprechung** (`tools/ris.py judikatur … --text`, Volltext): RS0107852, RS0069705, RS0107188, RS0069534, RS0069759, RS0069942, RS0079716, RS0079715, RS0032360, RS0110446, RS0110444, RS0121302, RS0079371, RS0037461, RS0118055, RS0121489, RS0112179 und RS0121487 stimmen mit den Aussagen in den Köpfen überein (Anmerkungen: Fund 1 für RS0121487, Fund 4 für RS0112179).
* **PR-Beschreibung** (`gh pr view 626`, nur lesend): Abgleich in (e).
* **Code-Namen:** `verify/check_links.sh` löst alle Verweise auf (siehe Gate).
* **Aufrufer** (`grep` im ganzen Repo außer `reviews/`): `MRG/Eintritt`, `MRG/Abloese`, `UWG/Ansprueche` und `EO/Gewaltschutz` werden nur von den Dateien des PR genutzt (`Fragen/Miete`, `Fragen/Gewaltschutz`, `Faelle/Altbauwohnung`, `Faelle/Sonnenbrot`, `Faelle/StreitInDerWohnung`, `Pruefungen/Mietvertragscheck`). `Fragen/Wettbewerb` nutzt `darfKlagen` nicht; `paper/*.tex` nennt nur den Typ `MRG.Abloese.Vereinbarung`. Im Diff wird keine Deklaration entfernt.
* **Gate** nach den Korrekturen: Ergebnisse am Ende.

## Die Prüfaufträge

### (a) Verhaltenserhalt und die beschriebenen Verhaltensänderungen

**Erhalt:** belegt (Tabelle). Die Umbauten, die bei entschiedenen Werten nichts ändern: `Bool` gegen `ja`/`nein` für die 13 Wertungsfelder; `istLebensgefaehrte`, `eintrittsberechtigt`, `trittEin`, `verboten`, `darfKlagen`, `Verhalten.genuegt`, `kann382b` und `kann382c` als Kleene-Rechnung (`und`, `oder`, `nicht`); `verbotenerBetrag`/`zulaessigerBetrag` als `some n` (bei `leistung = 0` stets `some 0`, damit ein Offen-Fall bei leerer Leistung nicht entsteht); `eintretende` liefert bei entschiedenen Personen die alte Liste in `feststehend` und `offen = []`.

**Beschriebene Änderungen bei offenen Eingaben** (die Beschreibung nennt sie, die Läufe bestätigen sie): `none` bei § 27 Abs 1 Z 3 oder Z 5 mit `leistung > 0` und offener Wertung; `some .offen` in `darfKlagen`; `Wertung.offen` in den Gewaltschutzmitteln; `Eintretende.offen`; `Hinweis.abloeseOffen` im Mietvertragscheck. Der 8-armige `match` in `bericht` ist bei `abloeseOffen = false` bytegleich zum Stand auf `main` (64 920 Berichte).

**Voreinstellungen `.offen`:** 13 Felder (2 in `Eintritt.Person`, 2 in `Abloese.Vereinbarung`, 4 in `UWG.KlContext`, 5 in `Gewaltschutz`). Frühere `Bool := true`: `dringendesWohnbeduerfnis`, `gleichartig`, `interessenBeruehrt`, `interessenImAnderenStaat`, `zweckRechtfertigt`. Frühere `Bool := false`: `wirtschaftsgemeinschaft` und die fünf Gewaltschutz-Felder. Folge: ein Z-1-Fall (Eintritt) oder ein Gewaltschutz-Mittel ohne ausdrückliche Angabe ist nicht mehr still verneint oder bejaht, sondern offen.

**Aufrufer mit stiller früherer Entscheidung** (alle mit grep gefunden und einzeln gelesen):

* `Fragen/Miete.eintritt_nach_tod_der_mutter` stützte sich auf `dringendesWohnbeduerfnis := true`: jetzt `.ja` ausdrücklich, plus zusätzlicher Offen-Fall; Annahme im Docstring.
* `Fragen/Miete.abloese_kueche`: nutzt `some` (Z 4, kein offenes Feld).
* `Fragen/Gewaltschutz.ev_dauer`: stützte sich auf die Voreinstellung `false` der Gewaltschutz-Felder: jetzt ausdrücklich gesetzt und im Docstring genannt.
* `Faelle/Sonnenbrot.leo_gratis_kaffee` stützte sich auf `gleichartig := true`: jetzt `.ja`; der Sachverhalt (beide Bäckereien mit Brot und Gebäck) deckt das.
* `Faelle/StreitInDerWohnung` (`lage`, `einstweilige_verfuegung`): vier Wertungen ausdrücklich als `.ja`/`.nein`; Annahmen im Docstring.
* `Faelle/Altbauwohnung.mia_abloese` und die Muster in `Pruefungen/Mietvertragscheck` nutzen nur `uebernahmeAbloese` (Z 4 oder Z 6, keine offenen Felder): unberührt.

Die Aussagen der Fälle und Fragen sind für entschiedene Werte gleich geblieben (von Hand verglichen; das Gate übersetzt alle `decide`-Sätze).

### (b) Wertungen

* **Offen-Ausgänge nie wie „zulässig/Eintritt/Wegweisung“:** `trittEin` und `eintrittsberechtigt` liefern bei offenem Wohnbedürfnis nie `ja` (`offenes_wohnbeduerfnis_nie_eintritt`); `kann382c` bei offenen schwerwiegenden Interessen nie `ja` (`kann382c_offene_interessen_nie_ja`); `darfKlagen` bei offener Wertung nie `some .ja` (`darfKlagen_offen_nie_ja`, nur für den Kontext `{}`, siehe Hinweis 7); `verboten` bei offener Z-3/Z-5-Wertung nie `nein`/`ja` (`verboten_offen_iff_betrag_none`); `zulaessigWertung` bei `abloeseOffen` nie `ja` (mechanisch: 0 Verstöße in 5 652 Verträgen). Der Bericht sagt bei `offen` „die Zulässigkeit ist nicht entschieden“ und nie „kein Mangel“.
* **Reihenfolge „sicherer Mangel vor Offen“:** in `eintrittsberechtigt` schlägt ein feststehender Ausschluss (kein Verhältnis, kein gemeinsamer Haushalt, Frist) die offenen Wertungen; in `verboten` gilt ein feststehendes `ja` aus einem anderen Tatbestand vor `offen`; in `kann382c` schlägt ein fehlender Antrag oder eine fehlende Voraussetzung das offene Feld; in `darfKlagen` schlägt der entschiedene Ausschluss (kein Mitbewerber, kein Verband) Offen; im Mietvertragscheck gilt ein feststehender Mangel vor `abloeseOffen` (8-armiger `match`).
* **Monotonie-Sätze und `…_bestimmt_bleibt`:** je Satz Voraussetzung und Folgerung nachgelesen; sie sind nicht trivial wahr, die Voraussetzungen sind nicht leer (Z-3-Beispiel in `Abloese`, Anwendungen in den Beispielen). Die mechanischen Läufe (Korrektheit, Exaktheit und Monotonie, rund 1,0 Mio. Paare) bestätigen sie für alle aufgezählten Eingaben. Die Exaktheit („hängt am offenen Feld, also offen“) ist in Lean nur für einzelne Fälle bewiesen (`darfKlagen_mitbewerber_offen`, Beispiele); mono und `…_bestimmt_bleibt` decken die Korrektheit. Siehe Hinweis 6.
* **`verbotener_betrag_monoton`** ist jetzt eine ∃-Aussage (`some`/`none`); `eintritt_braucht_wohnbeduerfnis_und_haushalt` hat jetzt die Hypothese und Folgerung `dringendesWohnbeduerfnis = .ja`. Beides ist sachlich gleich zu vorher und im Docstring erklärt.
* **Bool-Wertungen, die bleiben:** `gemeinsamerHaushalt := true` (Eintritt), `ursprungInOesterreich := true` (UWG), `antrag := true` (Gewaltschutz), `umstaendeNachgewiesen := false` (Abloese), `beiAbschlussFuerZ4oderZ6`, `koerperlicherAngriff`, `drohung`: im Kopf der Module als Tatsachen oder Verfahrensfragen begründet. `gemeinsamerHaushalt := true` ist permissiv und nach `AGENTS.md` 3.2 nur zulässig, wenn die Annahme am Ergebnis genannt wird; das tun die Aufrufer (`Fragen/Miete`). Issue-Kandidaten 1 und 5.

### (c) Docstrings, Modulköpfe, `site/module.md`

* Köpfe `MRG/Eintritt.lean`, `MRG/Abloese.lean`, `UWG/Ansprueche.lean`, `EO/Gewaltschutz.lean`: Wortlaute stimmen (MRG § 12 Abs 1 bis 3, § 14 Abs 3, § 27 Abs 1 Z 1 bis 6, Abs 2, 3; UWG § 14 Abs 1, 2; EO § 382b Abs 1, § 382c Z 1 bis 3). Beanstandet: Auszug aus RS0121487 in `UWG/Ansprueche` (Fund 1, behoben); „(Parameter)“ in „Nicht modelliert“ in `EO/Gewaltschutz` (Fund 2, behoben).
* `site/module.md`: Die Zeilen der vier Module und von `Pruefungen/Mietvertragscheck` stimmen, alle Namen gibt es. Die Zeile `MRG/Eintritt` nennt RS0069705 und RS0107852 nicht (stand vorher auch nicht, Hinweis).
* `Grundlagen/Wertung.lean`, Kopf: Der Satz „`sittenwidrig : Bool := false` im Markenschutz steht noch so“ ist seit PR #578 veraltet (Hinweis 8, nicht geändert, siehe pr578-Review Fund 7).

### (d) Code-Schrift

Keine Beanstandung: alle Namen in Code-Schrift in den hinzugefügten Zeilen sind echte Deklarationen, Konstruktoren, Felder oder Namensräume; `verify/check_links.sh` bestätigt es. In den von mir geänderten Sätzen gibt es keine neue Code-Schrift.

### (e) Beschreibung des PR

Gelesen wurde der Text des PR (`gh pr view 626`, nur lesend).

1. **Inventar:** die Zählung (13 Wertungsfelder, neue Typen und Signaturen `Eintretende`, `Option Nat`, `Option Wertung`, neuer Hinweis `Hinweis.abloeseOffen`, elf Dateien) stimmt mit dem Diff überein. Es werden keine Deklarationen entfernt; die Beschreibung nennt das nicht ausdrücklich, ist aber auch nicht falsch.
2. **Nicht genannt, aber im Diff:** (i) `verbotener_betrag_monoton` ist jetzt eine ∃-Aussage und `eintritt_braucht_wohnbeduerfnis_und_haushalt` hat jetzt `= .ja` statt `Bool` (Signaturänderungen bestehender Sätze); (ii) bei `eintretende` ändert sich der Rückgabetyp (genannt: „liefert `Eintretende`“); (iii) `Fragen/Miete.eintritt_nach_tod_der_mutter` hat einen neuen Offen-Fall. Bitte nachtragen (Hinweis 9).
3. **Zahlen nach dem Merge:** 2595 Jobs, 176 275 Deklarationen, 165 408 Einträge gelten vor dem Merge mit `main`; danach sind es 2621 Jobs, 178 255 Deklarationen und 166 771 Einträge im Index (`verify/check_links.sh`).
4. **Der „gewachsene Gesamtsatz“:** die Beschreibung nennt selbst, dass ein Gesamt-Verfeinerungssatz für die Ablösewertungen in `Mietvertragscheck` optional fehlt (`AT4-4`). Das Review bestätigt es mechanisch (616 300 Paare, 0 Verstöße); als Satz in Lean steht er noch aus (Hinweis 5).
5. **Läufe der Beschreibung:** die Läufe (395 284 Vergleiche, 29 952 von 31 680 Verträgen) sind im Repository nicht nachvollziehbar; das Review hat sie unabhängig wiederholt (Tabelle).
6. **Nach dem Merge:** `stand.json` (sechs neue Judikaturnormen), `PLAN.md` (AP 177) und `Grundlagen/Wertung.lean` (Kopf) sind nachzuziehen; die Beschreibung kündigt `stand.json` und `PLAN.md` an.

## Funde

Schwere: **Klasse 1** (verdrehte Richtung/Rundung), **Klasse 2** (direkter sachlicher Widerspruch), **Klasse 3** (stille Festlegung, Prosa ohne Annahme), **Klasse 4** (Form, Hinweise).

### Klasse 1

Keine.

### Klasse 2

Keine. Die Wortlaute von MRG §§ 12, 14, 27, UWG § 14 und EO §§ 382b, 382c stimmen mit den Köpfen überein; die Rechtssätze stimmen mit den Wiedergaben überein (bis auf die Kürzung in Fund 1).

### Klasse 3

Keine. Jede ehemalige permissive Voreinstellung ist jetzt `.offen`; wo ein Aufrufer sie brauchte, nennt er die Annahme im Docstring. Die übrigen `Bool`-Voreinstellungen (`gemeinsamerHaushalt := true`, `ursprungInOesterreich := true`, `antrag := true`) sind als Tatsachen im Kopf begründet (Issue-Kandidaten 1 und 5).

### Klasse 4

1. **`UWG/Ansprueche.lean`: Der Auszug aus RS0121487 lässt „erweitert nicht etwa … sondern“ weg.**
   * **Befund:** Der Rechtssatz sagt (Volltext): „Die Unterlassungsklagen-Richtlinie (innerstaatlich umgesetzt durch § 14 Abs 2 UWG) erweitert nicht etwa die Klagebefugnis der Verbraucherverbände des Schadenstaats auf Sachverhalte mit Auslandsberührung oder räumt ihnen Klagebefugnis ein, sondern anerkennt die Klagebefugnis der Verbraucherverbände des Schadensstaats im Handlungsstaat.“ Der Docstring kürzte mit „[…]“ vor „anerkennt“ und machte daraus eine bloße Aussage über die Anerkennung; die Verneinung gehört zur Aussage (die Richtlinie erweitert die Klagebefugnis nicht, sie ordnet sie dem Handlungsstaat zu).
   * **behoben (Prosa):** der Auszug nennt jetzt „erweitert nicht etwa die Klagebefugnis der Verbraucherverbände des Schadenstaats auf Sachverhalte mit Auslandsberührung […], sondern anerkennt die Klagebefugnis …“.
2. **`EO/Gewaltschutz.lean`, „Nicht modelliert“:** „(Parameter)“ war nach der Umstellung veraltet (die Fragen sind jetzt Wertungsfelder). **behoben:** „(Wertungsfelder, vom Aufrufer zu entscheiden)“.
3. **`RS0112179` bezieht sich auf § 382b Abs 2 aF** (Aufenthaltsverbot; RIS-Normen: „EO §382b Abs2; EO §382d Z3“). Der Docstring kennzeichnet das („zu § 382b Abs 2 EO aF; Einordnung des Modells: heute § 382c“); das „vom OGH fortgeführt z. B. 7Ob38/21w“ ist nur dadurch gedeckt, dass 7Ob38/21w in der Entscheidungsliste des Rechtssatzes steht. Ich habe den Volltext der Entscheidung nicht gelesen. Hinweis: der Zusatz könnte als „der Rechtssatz sagt es“ gelesen werden; Vorschlag „(Entscheidungsliste des Rechtssatzes)“.
4. **Reichweite des Vorbehalts „schwerwiegende Interessen“ in `kann382c`:** das Modell wendet den Vorbehalt auf alle drei Mittel an; `RS0112179` betrifft das Aufenthaltsverbot (Wortlaut des § 382c, ohne Absatzbezeichnung: der Vorbehalt „soweit dem nicht schwerwiegende Interessen des Antragsgegners zuwiderlaufen“ steht am Ende nach allen drei Ziffern; die Entscheidungen betreffen aber vor allem Z 1). Das Gesetz stützt das Modell; ob die Rechtsprechung es für Z 2 und Z 3 trägt, bleibt offen. Der PR nennt das selbst (Issue-Kandidat 3). Hier Issue-Kandidat 3.
5. **Gesamtsatz für `zulaessigWertung` fehlt:** der Docstring von `zulaessigWertung_bestimmt_bleibt` sagt, `MRG.Abloese.verboten_bestimmt_bleibt` decke die Ablöse-Verfeinerung ab; ein Satz, der die Ablöse-Verfeinerung in `zulaessigWertung` einbezieht, steht nicht da (AT4-4 der Beschreibung). Mechanisch bestätigt (616 300 Paare, 0 Verstöße). Nur Hinweis; Issue-Kandidat 4.
6. **Exaktheit nur als Beispiele:** `darfKlagen_mitbewerber_offen` und die `example`-Fälle beweisen die Exaktheit je für einen Fall; `…_mono` und `…_bestimmt_bleibt` decken nur die Korrektheit. Mechanisch für alle aufgezählten Eingaben bestätigt. Nur Hinweis.
7. **`darfKlagen_offen_nie_ja` gilt nur für den leeren Kontext `{}`** (nicht für alle Kontexte mit offener Wertung). Das ist nicht falsch, der Name verspricht aber mehr. Nur Hinweis; ein Satz „für alle `c` mit `c.gleichartig = .offen`“ wäre stärker.
8. **Kopf von `Grundlagen/Wertung.lean`:** „`sittenwidrig : Bool := false` im Markenschutz steht noch so“ ist seit PR #578 veraltet; nicht geändert, weil jede Änderung dort einen Neubau von rund 2600 Modulen auslöst (mit der nächsten Änderung dort nachzuziehen). Auch `PLAN.md` (AP 177) und `stand.json` (sechs Judikaturnormen: `EO §382c`, `MRG §14 Abs3`, `MRG §27 Abs1`, `MRG §27 Abs1 Z3`, `UWG §14 Abs1`, `UWG §14 Abs2`) sind nachzuziehen (nicht geändert, laut Auftrag).
9. **Beschreibung:** die unter (e) 2 genannten Punkte bitte ergänzen (Signaturänderung der Sätze `verbotener_betrag_monoton` und `eintritt_braucht_wohnbeduerfnis_und_haushalt`; neuer Offen-Fall in `eintritt_nach_tod_der_mutter`).

Zahlen: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 9 (1, 2 behoben; 3 bis 9 nur Hinweise).

## Gut gelöst (zur Kenntnis)

* **Tatsächlich unverändertes Verhalten bei entschiedenen Werten.** Rund 125 000 Vergleiche gegen `main` in fünf Modulen, darunter 64 920 vollständige Berichte des Mietvertragschecks, null Abweichungen, und kein Offen-Ausgang bei entschiedenen Eingaben.
* **Korrektheit, Exaktheit, Monotonie.** Rund 1,0 Mio. Verfeinerungspaare, null Verstöße; jeder Offen-Ausgang hat wirklich zwei verschiedene Verfeinerungen; die Konsistenz „`verboten = offen` genau dann, wenn `verbotenerBetrag = none`“ gilt für alle 34 560 Vereinbarungen.
* **`Option Nat` für den verbotenen Betrag.** Bei `leistung = 0` bleibt `some 0` (kein Offen-Fall ohne Leistung), bei offener Z-3/Z-5-Wertung ist `none` der einzige Ausgang; der Betrag wird nie geraten. Der Mietvertragscheck zählt offene Ablösen nicht in die Summe und meldet sie getrennt als `abloeseOffen`.
* **Neuer Hinweis `abloeseOffen`:** der Bericht unterscheidet alle acht Kombinationen und bleibt ohne `abloeseOffen` bytegleich.
* **Aufrufer:** alle früheren stillen Voreinstellungen sind ausdrücklich gesetzt und im Docstring genannt; `Eintretende` trennt `feststehend` und `offen` für den Aufrufer sichtbar.
* **Wortlaute und Rechtssätze** stimmen (bis auf die Kürzung in Fund 1).

## Issue-Kandidaten

Nur Fragen, die der Code nicht entscheiden kann.

### Soll `Person.gemeinsamerHaushalt` (MRG § 12 Abs 1, RS0069534, RS0069705, RS0107188) eine `Wertung` werden?
**Frage:** Das Feld ist `Bool := true` und wirkt bei Voreinstellung zugunsten des Eintritts. Ob ein gemeinsamer Haushalt vorliegt (und wie lange), hängt an Auslegung (Lebensmittelpunkt, vorübergehende Abwesenheit). Soll das Feld eine `Wertung` mit Voreinstellung `.offen` werden, oder bleibt es Tatsache mit ausdrücklicher Annahme am Ergebnis? Das ändert `eintrittsberechtigt`, `trittEin`, `eintretende` und den Aufrufer `Fragen/Miete`.

### Soll `Abloese.offenbarUebermaessig` (§ 27 Abs 1 Z 3 MRG) aus der gesetzlichen Höchstgrenze berechnet werden, und trägt RS0069942 das Modell „ganze Leistung“?
**Frage:** RS0069942 sagt, rückforderbar sei nur ein Entgelt, das gesetzlich festgelegte Höchstgrenzen übersteigt; das Modell setzt bei Z 3 mit `ja` die ganze Leistung als verbotenen Betrag. Soll der Betrag auf die Überschreitung der Grenze beschränkt werden (Anschluss an `MaklerG.Provision` und die geltende ImmMV), und ist „offenbar übermäßig“ aus dem Gesetz ableitbar oder bleibt es eine Wertung?

### Gilt der Vorbehalt „schwerwiegende Interessen des Antragsgegners“ in § 382c EO für alle drei Schutzmittel oder nur für Z 1 (RS0112179)?
**Frage:** `kann382c` wendet den Vorbehalt auf alle drei Mittel an; `RS0112179` betrifft das Aufenthaltsverbot (nach § 382b Abs 2 aF, jetzt Z 1). Gibt es Rechtsprechung zu Z 2 (Zusammentreffen und Kontaktaufnahme vermeiden) und Z 3 (Annäherungsverbot), und sollte der Vorbehalt dort anders modelliert werden?

### Soll ein Gesamt-Verfeinerungssatz `zulaessigWertung_bestimmt_bleibt` samt Ablöse-Wertungen formuliert werden?
**Frage:** Der heutige Satz deckt die Verfeinerung der Ablöse-Wertungen nur über den Verweis auf `MRG.Abloese.verboten_bestimmt_bleibt` im Docstring. Soll ein Lean-Satz die Verfeinerung über `Vertrag.abloesen` einschließen, damit der Mietvertragscheck die Dreiwertigkeit vollständig beweist (nicht nur mechanisch geprüft)?

### Sollen `ursprungInOesterreich := true` und `umstaendeNachgewiesen := false` Pflichtparameter werden?
**Frage:** Beide Voreinstellungen sind Tatsachen, wirken aber (die erste zugunsten der Klage, die zweite zu Lasten der Ablöse) nach einer Seite. Nach `AGENTS.md` 3.2 sind Tatsachen weniger streng geregelt; trotzdem: Sollen die Felder Pflichtparameter ohne Voreinstellung werden, oder reicht die ausdrückliche Annahme am Ergebnis? Gleiches gilt für `antrag := true` in `Gewaltschutz`.

## Rückmeldung für pzauner

Danke für den Umbau: Er ist sauber, und das Wichtigste stimmt. Ich habe die alten Fassungen von `MRG/Eintritt`, `MRG/Abloese`, `UWG/Ansprueche`, `EO/Gewaltschutz` und `Pruefungen/Mietvertragscheck` unter anderem Namen neben die neuen gelegt und gegeneinander laufen lassen (zum Beispiel 43 008 Person×Wohnung-Eingaben bei `Eintritt`, 15 360 bei `Abloese`, 1 640 bei `darfKlagen`, 298 bei `Gewaltschutz` und 64 920 vollständige Berichte des Mietvertragschecks): bei entschiedenen Werten keine einzige Abweichung. Dazu habe ich die neue Dreiwertigkeit auf Korrektheit, Exaktheit und Monotonie geprüft (rund eine Million Verfeinerungspaare, 0 Verstöße; auch „`abloeseOffen` ⇒ nicht `ja`“ und die Konsistenz `verboten = offen` ⇔ `verbotenerBetrag = none`). Die Offen-Ausgänge sind eigene Konstruktoren, ein feststehender Mangel schlägt Offen, und die früheren `Bool := true`-Voreinstellungen sind jetzt `.offen`; jeder Aufrufer, der sich darauf stützte, nennt die Annahme jetzt ausdrücklich. Die Wortlaute von MRG §§ 12, 14, 27, UWG § 14 und EO §§ 382b, 382c und die Rechtssätze habe ich im RIS nachgelesen: kein Widerspruch.

Was ich geändert habe (nur Docstrings, kein Code, kein Beweis): (1) In `UWG/Ansprueche` ließ der Auszug aus RS0121487 das „erweitert nicht etwa … sondern“ weg; jetzt steht die Verneinung im Auszug (bitte bei Auszügen mit „[…]“ prüfen, dass die gekürzte Stelle den Sinn nicht ändert). (2) In `EO/Gewaltschutz` stand bei „Nicht modelliert“ noch „(Parameter)“; jetzt „(Wertungsfelder, vom Aufrufer zu entscheiden)“.

Für die Beschreibung: bitte nachtragen, dass `verbotener_betrag_monoton` jetzt eine ∃-Aussage ist und `eintritt_braucht_wohnbeduerfnis_und_haushalt` jetzt `= .ja` hat, und dass `eintritt_nach_tod_der_mutter` einen neuen Offen-Fall bekommen hat. Die Zahlen nach dem Merge mit `main`: 2621 Jobs, 178 255 Deklarationen, 166 771 Einträge im Index. Nach dem Merge nachzuziehen: `stand.json`, `PLAN.md` und der Kopf von `Grundlagen/Wertung.lean` (die Zeile zu `sittenwidrig`, seit PR #578 veraltet). Zwei kleine Hinweise ohne Pflicht: `darfKlagen_offen_nie_ja` gilt nur für den leeren Kontext, der Name verspricht mehr; und bei „vom OGH fortgeführt z. B. 7Ob38/21w“ (RS0112179) wäre „Entscheidungsliste des Rechtssatzes“ genauer. Für die nächste Runde stehen fünf Fragen unter „Issue-Kandidaten“ (unter anderem `gemeinsamerHaushalt` als `Wertung`, der Vorbehalt in § 382c, ein Gesamtsatz für den Mietvertragscheck).

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung, alles grün (`GATE-OK`):

* `lake build AustrianLawLean --wfail`: Build completed successfully (2621 Jobs).
* `verify/check_sources.sh`: OK: Quellen.
* `lake env lean verify/Axioms.lean`: OK, 178 255 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK.
* `verify/check_links.sh`: OK, alle Verweise auflösbar (166 771 Einträge im Index); danach ein zweites Mal einzeln: OK.
* `grep` nach `sorry`, `native_decide`, `axiom`, `#exit`, `debug.` in den zehn geänderten Lean-Dateien des PR: keine Treffer.
* `git status`: geändert sind `AustrianLawLean/UWG/Ansprueche.lean` und `AustrianLawLean/EO/Gewaltschutz.lean` (beide unter den elf Dateien des PR; nur Prosa) und neu ist diese Review-Datei. Nichts in `paket/`; ich habe keine git- oder gh-Schreibaktion ausgeführt.
