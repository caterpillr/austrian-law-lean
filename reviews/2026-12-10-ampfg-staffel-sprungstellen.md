# Semantisches Review vom 10. Dezember 2026: AMPFG, Sprungstellen der Staffel und Übergang

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3, dazu `PAKET.md` „Häufige Fehler“).
Gegenstand: der Beitrag „AMPFG: Sprungstellen der Staffel und Übergang allgemein bewiesen“, zwei Dateien:
`AustrianLawLean/AMPFG/Arbeitslosenversicherung.lean` (Kopf ergänzt, neue Abschnitte „Sprungstellen der Staffel“ und
„Selbständige nach dem 31. Dezember 2026“) und `AustrianLawLean/Fragen/Arbeitslosenversicherung.lean` (neu, fünf Fragen).
Kein `sorry`, kein `axiom`, kein `native_decide` im Diff. Keine Datei außer diesem Bericht geändert.

## Gesamturteil: übernehmen nach Korrekturen

Die Mathematik stimmt: Jeder neue Satz beweist, was sein Docstring in der Sache sagt. Alle Zahlen sind nachgerechnet:
16,48 Euro für den einen Cent, 1 639,76 und 1 623,29 Euro in `sprung_beispiel_2027`, die Randpunkte 1 664,63/64,
1 816,33/34 und 1 967,05/06 Euro, 16 und 8 Euro in `frage_neue_stelle_2027`, 47,20, 94,40 und 118 Euro bei den Selbständigen.
Die Ungleichungsrichtungen stimmen. Die Zitate von § 2a und § 11 Abs 6 sind wortgleich mit dem RIS.

Vier Dinge sind zu ändern. (1) Die neue Fragen-Datei ist nicht in `AustrianLawLean.lean` importiert, deshalb schlägt
`verify/check_sources.sh` fehl. (2) Die Sätze „für alle Jahre“ zur Monotonie hängen an der Lesart für die Jahre, die
§ 11 Abs 6 nicht nennt. Ohne diese Lesart sind sie falsch, gekennzeichnet sind sie nicht. (3) Das Beispiel der
Selbständigen mit 1 600 Euro ist keine mögliche Beitragsgrundlage nach § 2 Abs 1 Satz 4. (4) Dazu kommen Unschärfen
bei der „Nettofalle“ und in einzelnen Docstrings.

Funde: blockierend (Gate) 1, Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 7.

## Werkzeuge und Quellen

* **Diff** Zeile für Zeile gelesen, dazu der unveränderte Teil des Moduls (Definitionen `stufe`, `anteilDnUebergang`,
  `beitragSelbstStaffel`, `bglSelbst`).
* **Normtexte** über `tools/ris.py`: AMPFG § 2a (`NOR40227682`) und § 11 (`NOR40280212`), Fassung vom
  10. 12. 2026. Der zitierte Wortlaut von § 2a Abs 1 bis 3 und 5 und von § 11 Abs 6 stimmt Zeichen für Zeichen. Der
  letzte Satz von § 11 Abs 6 („Für Lehrlinge … höchstens 1,15 Prozent“) ist richtig unter „Nicht modelliert“ eingetragen.
* **Rechtsprechung:** `judikatur "AMPFG §11" --gericht Vwgh` ergab 0 Treffer, wie im Kopf angegeben.
* **Lean** (Scratch `paket/tmp-review/`, wieder gelöscht, mit `-M 2048`): `#eval` der exakten Fallenbreite für mehrere `g1`
  und Jahre und der Stufe des Viertels der GSVG-Höchstbeitragsgrundlage. Ergebnisse unten bei den Funden.
* **Gate, Teil:** `verify/check_sources.sh` gelaufen (Fund 0). Keine volle Bibliothek gebaut. Die beiden Dateien sind
  einzeln gebaut (`.olean` vom 10. 12. 2026, 22:55).

## Funde

### Blockierend (Gate)

0. **Fragen-Datei nicht importiert** (`AustrianLawLean/Fragen/Arbeitslosenversicherung.lean`, `AustrianLawLean.lean`):
   `verify/check_sources.sh` meldet `nicht in AustrianLawLean.lean importiert: AustrianLawLean.Fragen.Arbeitslosenversicherung`.
   Damit baut `lake build AustrianLawLean --wfail` die Fragen nicht mit, und CI und `verify/Axioms.lean` prüfen sie nicht.
   **Vorschlag:** `import AustrianLawLean.Fragen.Arbeitslosenversicherung` in `AustrianLawLean.lean` (bei den übrigen
   `Fragen.*`) eintragen, danach den ganzen Gate laufen lassen.

### Klasse 3: Überdehnung, nicht gekennzeichnete Lesart

1. **„Für alle Jahre“ steigt der Beitrag mit der Grundlage, aber nur nach der Lesart für nicht genannte Jahre**
   (`anteilDnJahr_monoton`, `beitragDn_monoton`, `letzte_sprungstellen`, Befund „Trotz der Sprünge steigt der Beitrag …“,
   `frage_mehr_verdienen_weniger_beitrag`; Spannung im Kopf).
   § 11 Abs 6 sagt, § 2a Abs 1 bis 4 und 7 sei „weiterhin mit der Maßgabe anzuwenden, dass der gemäß § 2a Abs. 1 zum
   31. Dezember 2026 geltende Beitragssatz im jeweiligen Kalenderjahr wie folgt beträgt“. Für Jahre und Stufen ohne
   Tabellenwert (bestehend Z 2 ab 2030, Z 3 ab 2028; neu Z 1 ab 2029, Z 2 ab 2028, Z 3 immer) lässt der Wortlaut zwei
   Lesarten zu. Lesart (a): Abs 1 gilt ohne Maßgabe weiter, also 0, 1 oder 2 vH. Lesart (b), die des Modells: der Satz
   nach § 2 Abs 3, 2,95 vH.
   Der Docstring von `anteilDnJahr_monoton` sagt „Gilt für alle Jahre, nicht nur für die genannten“. Der Befund sagt
   „Wer mehr verdient, zahlt nie weniger Beitrag, für alle Grenzen und Jahre“. Die Frage antwortet „Nein: Für alle
   Grenzen, jedes Jahr …“. Keine dieser Stellen nennt die Lesart. Nach Lesart (a) stimmen die Aussagen nicht.
   **Gegenbeispiel:** 2030, bestehendes Dienstverhältnis, Z 1 hat 2,0 vH, Z 2 nach (a) 1 vH. Auf der ersten Grenze
   (1 648 Euro bei den Grundbeträgen) beträgt der Beitrag 32,96 Euro, einen Cent darüber nur 16,48 Euro. Der Beitrag
   sinkt also. Ebenso hätten neue Dienstverhältnisse 2029 nach (a) wieder die volle Staffel 0, 1 und 2 vH. Das spricht in
   der Sache stark für (b), bleibt aber eine Lesart.
   Nur `keine_sprungstelle_spaet`, `anteilDnUebergang_spaet` und der Befund „Wann die Sprungstellen verschwinden“ nennen
   sie. `letzte_sprungstellen` (Docstring „Das letzte Jahr mit Sprungstelle“) hängt ebenso daran (2031: Z 2 = 2,95 vH)
   und nennt sie nicht. Die Spannung beschreibt nur die Lücke, nicht die Gegenlesart (a) und deren Folge.
   **Vorschlag:** In den vier genannten Docstrings, im Befund und in der Antwort der Frage „(Lesart für nicht genannte
   Jahre und Stufen, siehe Spannung)“ ergänzen. Die Spannung um Lesart (a) mit dem Beispiel 2030 erweitern, am besten mit
   einer Lean-Funktion `anteilDnUebergangWortlaut` (Abs 1 ohne Maßgabe) und einem Satz, dass `beitragDn` darunter 2030
   nicht monoton ist. Die Materialien zur Novelle, die § 11 Abs 6 eingefügt hat, sind ein Issue-Kandidat (siehe unten).

2. **Selbständige: 1 600 Euro ist keine mögliche Beitragsgrundlage** (`frage_selbstaendig_2027`,
   `selbstaendig_2026_2027`, `beitragSelbstJahr`, Befund „Selbständige verlieren die Staffel schon 2027“).
   Nach § 2 Abs 1 Satz 4 AMPFG ist die Beitragsgrundlage der nach § 3 Abs 1 AlVG Versicherten „ein Viertel, die Hälfte
   oder drei Viertel der Höchstbeitragsgrundlage gemäß § 48“ GSVG. Das ist im Modul `bglSelbst`, 2026 mindestens
   2 021,25 Euro (`selbstaendig_wahl`).
   Die Frage nimmt einen Selbständigen, dem „2026 die Staffel den Beitrag gemindert“ hat, und rechnet „bei 1 600 Euro
   also 94,40 Euro statt 47,20 Euro“. Diese Beitragsgrundlage kann er nicht haben. Bei den Grundbeträgen als Grenzen
   liegt schon das Viertel über der dritten Grenze. Nachgerechnet: `stufe grundbetraege (bglSelbst .viertel hbgMonat2026)`
   ergibt `.keine`. In der Rechnung des Moduls gibt es dann 2026 gar keine Minderung, die 2027 wegfallen könnte.
   `beitragSelbstJahr` nimmt eine freie Grundlage `b` statt der Wahl. Die Sätze stimmen formal, das Beispiel führt in der
   Sache aber in die Irre. (`selbstaendig_staffel` im unveränderten Teil hat dieselbe Schwäche, ist aber vorbestehend.)
   **Vorschlag:** Beispiel und Frage über `bglSelbst w hbg` rechnen, mit Grenzen als Parameter, etwa „liegt das Viertel
   2026 in der ersten Stufe, dann …“. Oder ausdrücklich sagen, dass 1 600 Euro nur Lesbarkeit dient und keine wählbare
   Grundlage ist. Ob das Viertel 2026 in der Staffel liegt, hängt an den aufgewerteten Grenzen. Das sagt der vorbestehende
   Befund richtig, die neue Frage sagt es nicht.

### Klasse 4: Unschärfen, Form

3. **„Nettofalle … rund 1 Prozent der Grenze breit“** (Befund-Titel, `nettofalle_eins_2026`, `nettofallen_grundbetraege`):
   Allgemein bewiesen ist nur eine Schranke zwischen `g1` und `2 · g1` Cent, also 1 bis 2 Prozent, und nur 2026 an der
   ersten Grenze. „Rund 1 Prozent“ stützen nur die drei Randpunkte der Grundbeträge.
   Für alle drei Grenzen sagt der Befund „Bei den Grundbeträgen … sind die drei Fallen 16,64, 18,34 und 19,06 Euro
   breit“. Dass die Falle dazwischen lückenlos ist, steht ehrlich nur im Docstring von `nettofallen_grundbetraege`. Es
   stimmt (`nachAlv` steigt innerhalb einer Stufe schwach), ist aber nicht bewiesen.
   Die genaue Breite ist leicht zu zeigen: Für `100 * g1 < b ≤ 100 * g2` gilt 2026
   `nachAlv b < nachAlv (100 * g1) ↔ d - d / 100 < g1` mit `d = b - 100 * g1`, also rund `g1 · 100/99` Cent.
   Nachgerechnet: g1 = 5, 100, 1 648, 2 400, 5 000 ergibt 5, 101, 1 664, 2 424 und 5 050 Cent.
   Der Titel ohne Jahr überdehnt außerdem: An der ersten Grenze ist die Falle 2027 16,73 Euro breit, 2030 16,13 Euro,
   2031 nur 7,64 Euro (rund 0,46 Prozent).
   Im ersten Teil von `nettofalle_eins_2026` nennt der Docstring die Voraussetzung `b ≤ 100 * g.g2` nicht, sie steht nur
   beim zweiten Teil.
   Und „Nettofalle“ (Titel, Satzname) klingt nach Nettolohn, während Annahme (8) sagt, `nachAlv` sei kein Nettolohn.
   Beim Nettolohn mindert der höhere Beitrag auch die Lohnsteuer-Bemessungsgrundlage, die echte Falle ist also schmaler.
   **Vorschlag:** Den Satz mit der genauen Bedingung ergänzen. Titel: „An der ersten Grenze ist die Falle 2026 rund
   1 Prozent der Grenze breit (bewiesen: zwischen 1 und 2 Prozent)“. Die Bedingung `b ≤ 100 · g2` in beiden Teilen
   nennen. Im Befund „Falle nach dem Arbeitslosenversicherungsbeitrag (kein Nettolohn)“ schreiben.

4. **„unter der aufgewerteten ersten Grenze“** (`frage_teilzeit_2029`): § 2a Abs 1 Z 1 lautet „bis 1 648 €“, die Grenze
   selbst gehört also zur ersten Stufe (`stufe`: `b ≤ 100 * g.g1`). **Vorschlag:** „nicht über der aufgewerteten ersten
   Grenze“ (Fachbegriff wie im Gesetz, vgl. AGENTS-Notiz AP 10).

5. **„Dienstnehmer behalten bis 2031 eine Ermäßigung“** (`selbstaendig_ab_2027_voll`, Docstring): Das gilt nur für am
   31. 12. 2026 bestehende Dienstverhältnisse. Neue haben nur bis 2028 eine Ermäßigung. Der Satz selbst sagt dazu
   nichts. **Vorschlag:** „Dienstnehmer in am 31. Dezember 2026 bestehenden Dienstverhältnissen behalten bis 2031, neue
   bis 2028 eine Ermäßigung (siehe `uebergang_bestehend_stufen`, `uebergang_neu`)“.

6. **Tabellenabfragen als „Befund“ ohne „ausgewiesen“** (`sprung_2026`, `letzte_sprungstellen`, `frage_teilzeit_2029`,
   `anteilDnUebergang_spaet`): `decide` beziehungsweise `unfold`/`split` über `anteilDn2026` und `anteilDnUebergang`
   ergeben nur die Tabelle des Gesetzes. Nach `PAKET.md` („Sätze, die nur eine Definition entfalten“) heißen solche Sätze
   im Docstring *ausgewiesen*. Die Hilfssätze tun das schon (`stufe_g1`, `anteilDnJahr_2026` …), diese vier nicht.
   **Vorschlag:** „Ausgewiesen (liest die Tabelle von § 2a Abs 1 und § 11 Abs 6 ab)“ ergänzen. Den eigentlichen Befund
   trägt `sprung_weniger_uebrig`.

7. **Jahre vor 2026 still mit den Werten von 2026** (`anteilDnJahr`, `beitragSelbstJahr`): Für `jahr < 2026` gibt das
   Modell den Satz von 2026 zurück. Der Docstring sagt zwar „Für Jahre vor 2026 gilt das Modell nicht“, aber
   `anteilDnJahr_monoton`, `beitragDn_monoton`, `sprung_weniger_uebrig` und `frage_mehr_verdienen_weniger_beitrag`
   quantifizieren über alle `jahr`. Die Frage antwortet „jedes Jahr“. Ein Leser kann das auf frühere Jahre beziehen, für
   die eine andere Fassung galt (`PAKET.md`: „Stichtag eines Betrags“). **Vorschlag:** in den Sätzen `2026 ≤ jahr` als
   Voraussetzung, oder in Docstrings und Frage „jedes Jahr ab 2026“. Wer es streng will, macht aus `anteilDnJahr` eine
   `Option` mit `none` vor 2026.

8. **Spannung ohne Beleg im verlangten Format** (Kopf, `## Spannungen`, durch den Diff ergänzt, Anlage vorbestehend):
   `**Art:** Lesart` steht nicht in der Liste von AGENTS.md 4.8 (Ergänzung, Einschränkung, Analogie, Unionsrecht,
   Höchstgericht, Materialien, Gerichte, Novelle). Der Eintrag hat weder Rechtsprechung noch Materialien. Eine Spannung
   verlangt „Wortlaut und Entscheidung (bzw. Materialien)“, hier liegt nur eine Lücke im Wortlaut vor. (Andere Module
   wie `StVO/Strafen.lean` und `GebG/Wettgebuehr.lean` nutzen „Lesart“ ebenso; das klärt der Hauptagent.)
   **Vorschlag:** Die Lücke als Annahme oder Lesart unter `## Annahmen` führen und als Issue eintragen, bis Materialien
   gefunden sind. Oder, falls man den Eintrag behält, Lesart (a) aus Fund 1 als Gegenpol nennen.

9. **Nicht-Leerheit und Modultabelle** (`nettofalle_eins_2026`, `keine_sprungstelle_spaet`, `site/module.md`):
   Kein Beispiel erfüllt die Voraussetzungen von `nettofalle_eins_2026`. Die Punkte von `nettofallen_grundbetraege`
   liegen 16,63 und 16,64 Euro über der Grenze, außerhalb beider Bereiche des Satzes (unter 16,48 Euro bzw. ab 32,96 Euro).
   Ebenso gibt es kein Beispiel für `keine_sprungstelle_spaet`. Beide Voraussetzungen sind offensichtlich erfüllbar, ein
   `example` gehört nach AGENTS 4.4 aber dazu. `sprung_beispiel_2027` zeigt die Voraussetzung `hs`, wendet
   `sprung_weniger_uebrig` aber nicht an. Die Zeile von `AMPFG/Arbeitslosenversicherung.lean` in `site/module.md` nennt
   die neuen Hauptsätze nicht (`sprung_weniger_uebrig`, `beitragDn_monoton`, `keine_sprungstelle_spaet`,
   `selbstaendig_ab_2027_voll`).
   **Vorschlag:** Je ein `example`, etwa `(nettofalle_eins_2026 grundbetraege .bestehend 165000).1 (by decide) (by decide) (by decide)` und
   `(nettofalle_eins_2026 grundbetraege .bestehend 170000).2 (by decide) (by decide)`,
   `keine_sprungstelle_spaet grundbetraege .neu 2029 …` und
   `sprung_weniger_uebrig grundbetraege .bestehend 2027 (by decide) (by decide) (by decide) .eins (by decide) (by decide)`.
   Die Zeile in `site/module.md` nachziehen.

## Gut gelöst (zur Kenntnis)

* `sprung_weniger_uebrig` ist wirklich allgemein: Grenzen als Parameter, die Voraussetzung `hs` trennt den
  Rechenschluss von der Tabelle, und `anteilDnJahr_abstand` deckt mit 0,45 Prozentpunkten den kleinsten Schritt
  (2,5 auf 2,95 vH) ab. Die Grenze „ab 5 Euro“ (`h0`, aus `445 ≤ G`) ist im Docstring genannt.
* `stufe_monoton` gilt ausdrücklich auch für ungeordnete Grenzen. Das stimmt, und der Docstring sagt es.
* Die Lesart zu Selbständigen ab 2027 (Annahme 7, `beitragSelbstJahr`) ist gekennzeichnet und folgt dem Wortlaut: § 11
  Abs 6 nennt nur Abs 1 bis 4 und 7 und nur „Dienstverhältnisse“. Die Abfrage, die nichts fand, ist mit Datum belegt.
* Annahme (8) (`nachAlv` ist kein Nettolohn) und Annahme (9) (keine Lehrlinge) sind sauber getrennt.

## Issue-Kandidaten

### AMPFG § 11 Abs 6: Welcher Satz gilt in Jahren und Stufen, für die die Tabelle keinen Wert nennt?

Beispiel: bestehendes Dienstverhältnis, zweite Stufe, 2030. Das Modell nimmt 2,95 vH an (Satz nach § 2 Abs 3), denkbar
ist nach dem Wortlaut auch 1 vH (§ 2a Abs 1 Z 2 ohne Maßgabe). Datei und Deklaration: `AMPFG/Arbeitslosenversicherung.lean`,
`anteilDnUebergang`, `nicht_genannt_normal`. Im RIS gesucht: VwGH „AMPFG §11“, 0 Treffer. Helfen würden die Erläuterungen
zur Regierungsvorlage oder der Abänderungsantrag der Novelle, die § 11 Abs 6 eingefügt hat (parlament.gv.at). Ebenso
erwünscht: eine Auskunft des Dachverbands oder der ÖGK zu den Beitragsgruppen ab 2027, als Wegweiser.

## Erledigung

| Fund | Was geschah |
|---|---|
| 0 | Erledigt im letzten Commit `Integration: ampfg-staffel-sprungstellen`: Import in `AustrianLawLean.lean`, `FRAGEN_GRUPPE` in `site/build.py` (gemeinsame Dateien stehen im Fork bewusst nur im Integrations-Commit). |
| 1 | Spannung um die Gegenlesart ergänzt (§ 2a Abs 1 ohne Maßgabe, Beispiel 2,5 auf 1 Prozent 2030) und dort die Sätze aufgezählt, die unter der Lesart des Modells stehen; Docstrings von `anteilDnJahr_monoton`, `beitragDn_monoton`, `sprung_weniger_uebrig`, Befunde und `frage_mehr_verdienen_weniger_beitrag` nennen die Lesart; `letzte_sprungstellen` als ausgewiesen mit Lesart. Die Frage selbst bleibt offen (Issue-Kandidat, im PR-Text für den Maintainer). |
| 2 | Beispiel auf die wählbare Beitragsgrundlage umgestellt: neuer Satz `selbstaendig_viertel` (Viertel der Höchstbeitragsgrundlage 2026, 2 021,25 Euro, unter der Annahme, dass es nicht über der ersten Grenze liegt: 59,62 Euro 2026, 119,25 Euro 2027); `selbstaendig_2026_2027` zeigt beide Ausgänge (frei gewählte Grenzen, ausdrücklich kein Kalenderjahr, und Grundbeträge: über der Staffel); Befund und `frage_selbstaendig_2027` angepasst. |
| 3 | Befund-Titel auf „Die Falle an der ersten Grenze ist 2026 zwischen 1 und 2 Prozent der Grenze breit“ gesetzt, Übergangsjahre ausdrücklich nicht allgemein bewiesen; Voraussetzung „nicht über der zweiten Grenze“ im Docstring; Sätze in `falle_eins_2026` und `fallen_grundbetraege` umbenannt („netto“ entfernt, „übrig heißt nach `nachAlv`“). Die genaue Bedingung `d − d/100 < g1` nicht eigens bewiesen: Sie ist nur die ausgerollte Definition; die beiden Schranken sagen dem Leser mehr. |
| 4 | „nicht über der aufgewerteten ersten Grenze“. |
| 5 | Docstring berichtigt: Ermäßigung der Dienstnehmer nach § 11 Abs 6, nicht Teil des Satzes. |
| 6 | `sprung_2026`, `letzte_sprungstellen`, `anteilDnUebergang_spaet` als „ausgewiesen“ gekennzeichnet. `frage_teilzeit_2029` bleibt: Fragen lesen bewusst Werte ab und heißen nicht Befund. |
| 7 | Docstrings von `anteilDnJahr`, `beitragSelbstJahr`, `anteilDnJahr_monoton`, `beitragDn_monoton` und der Frage sagen „ab 2026“ bzw. „für Jahre vor 2026 gilt das Modell nicht“. Die Sätze bleiben für alle `jahr` formuliert (sie sind über das Modell wahr). |
| 8 | Art auf „Novelle“ gesetzt; Gegenlesart und Suche nach Materialien (Websuche ohne Treffer) und Rechtsprechung (0 Treffer) im Eintrag. Ein Beleg, der die Lesart trägt, fehlt weiter; der Eintrag stellt die Lücke fest. |
| 9 | `sprung_beispiel_2027` wendet jetzt `sprung_weniger_uebrig` an; je ein `example` für beide Teile von `falle_eins_2026` und für `keine_sprungstelle_spaet`; Zeile in `site/module.md` im Integrations-Commit nachgezogen. |

**Nachtrag bei der Übernahme auf den aktuellen Stand (11. 12. 2026):** Der Hauptstrang hat am selben Tag Spannungen ohne Rechtsprechung in die Annahmen verschoben (keine neuen Spannungsarten; #655, #783), auch die zum AMPFG. Der in Fund 1 und 8 ergänzte Text (Gegenlesart, Beispiel 2030, Liste der Sätze unter der Lesart, Suche nach Materialien und Rechtsprechung) steht deshalb jetzt in Annahme (7) des Kopfes von `AustrianLawLean/AMPFG/Arbeitslosenversicherung.lean`; die Docstrings verweisen auf Annahme (7) statt auf die Spannung. Die bisherigen Annahmen (7) bis (9) des Beitrags heißen jetzt (8) bis (10).

## Rückmeldung an den Autor

Sauber bewiesen, und die allgemeinen Sätze sind ein echter Gewinn gegenüber Einzelwerten. Vor dem Commit: Import
nachtragen (Fund 0), dann die Lesart überall nennen, wo „alle Jahre“ steht (Fund 1), und das Beispiel der Selbständigen
an die wählbaren Beitragsgrundlagen binden (Fund 2). Die übrigen Funde sind Textarbeit.

Keine Rechtsauskunft. Siehe README.
