# Review: Kinder- und Jugendhilfeeinrichtungen Burgenland und Tirol

Geprüft: `AustrianLawLean/BgldKJHEV/Einrichtungen.lean`, `AustrianLawLean/TirKJHEV/Voraussetzungen.lean`,
`AustrianLawLean/Fragen/KjhVerordnungen.lean`, dazu die Zeilen der Übersichtsseiten (`Meldepflichten/BgldKJHEV`,
`Alltagsfristen/BgldKJHEV`). Vorgehen: zuerst Verordnungstexte, Fragen und Signaturen mit eigenen Antworten, danach das
Modell. Inoffiziell, keine Rechtsauskunft.

Ohne Befund: Die Tabelle in § 13 Abs 1 Bgld. KJHEV (`LBG40026774`) hat die Spaltenüberschrift ‚Vollzeitäquivalente (VZÄ):
betreute Personen‘ und die Zeilen 1:1,75, 1:1,25, 1:0,75. `betreutePersonenJeVZAE` liest das richtig. Die Werte 5,5 VZÄ,
12/10/10/8/6/4/4/10 Plätze, fünf Familien, 50 und 75 %, 10, 14 und 20 m², 14 Plätze, 100 Stunden, 18 Monate und sechs
Monate stimmen mit dem Text. `tools/zitate.py` meldet für die drei Dateien keine Fehler. Kein Fund der Klasse 1
(Ungleichungen, Rundung).

## Klasse 2: sachliche Widersprüche

### 2.1 `TirKJHEV.ausbildungsEinsatz`, Dienstart `sonst`: § 6 Abs 7 mit den Regeln des Abs 5 gerechnet
Der Doc-Kommentar von `Einsatzart` nennt `sonst` die ‚übrigen Leistungen (§ 5 Abs 2 lit b)‘. Das ist der Fall des § 6 Abs 7:
Er verlangt **zwei Drittel** der Ausbildung und Abs 2 samt ordnungsgemäßer Besorgung, kennt aber **weder** die Höchstzahl drei
**noch** die 20 v. H. (beides steht nur in Abs 5, für stationäre Krisen- und Übergangseinrichtungen).
Gegenbeispiele: `ausbildungsEinsatz ⟨2026,1,1⟩ 3 (1/5) .sonst false false false .ja = .ja` (Beispiel im Modul; nach Abs 7
ohne zwei Drittel unzulässig); `… 4 (1/5) .sonst …  = .nein` (Abs 7 hat keine Höchstzahl).
Die Lesart im Kopf ‚Bei den übrigen Leistungen ist die Zahl von drei die einzige Grenze‘ trägt nicht.
**Vorschlag:** `sonst` als übrige Fachleistungsstunden der Krisen- und Übergangseinrichtung (Abs 5 Satz 1) beschreiben und den
Verweis auf § 5 Abs 2 lit b streichen; für Abs 7 eine eigene Funktion, etwa
`hilfenAlltagEinsatz (stichtag) (zweiDrittel : Bool) (absatz2 : Wertung)`, mit Beispielen auf beiden Seiten. Im Doc-Kommentar
von `ausbildungsEinsatz` sagen, dass es nur Krisen- und Übergangseinrichtungen betrifft.

### 2.2 `TirKJHEV.platzzahlZulaessig` und `frage_tir_platzzahl`: Deckel auf alle privaten Einrichtungen ausgedehnt
§ 4 Abs 4 gilt nur für **soziale Dienste** (§ 20 TKJHG) mit stationären Angeboten. Private Einrichtungen sind nach § 1 Abs 2
auch solche der Unterstützung der Erziehung (§ 41 TKJHG, etwa Eltern-Kind Wohnen, § 5 Abs 2 lit c); sozialpädagogische
Einrichtungen nach § 22 TKJHG sind nach § 1 Abs 1 ganz ausgenommen. Die Frage nach einer ‚privaten Einrichtung mit
stationärem Angebot‘ wird trotzdem mit ‚Nein‘ beantwortet, und die Funktion hat dafür keine Eingabe. Die Ausnahme des § 1 Abs 1
steht auch nicht im Modulkopf.
**Vorschlag:** Parameter `sozialerDienst : Bool` (sonst `none`); Frage auf ‚ein privater sozialer Dienst mit stationärem
Angebot‘ umstellen; statt ‚Mit 14 Plätzen ist das stationäre Angebot zulässig‘ schreiben ‚an der Platzzahl scheitert es
nicht‘; § 1 Abs 1 unter ‚Nicht modelliert‘ als Voraussetzung nennen.

### 2.3 Kopf von `BgldKJHEV`, Lesart ‚Bestandsfrist (§ 22)‘: Satz verkehrt, Personenkreis zu weit
‚`gruppe` und `gesamtVZAEStationaer` gelten für Einrichtungen, die nach dem 19. Juli 2024 bewilligt sind **oder deren
Bestandsfrist noch läuft**.‘ Gerade solange die Frist läuft, binden §§ 13 und 15 nicht: Für eine bestehende Einrichtung mit 13
Personen am 1. 1. 2025 liefert `gruppe` `.unzulaessig`. Außerdem erfasst § 22 nur Einrichtungen, die ‚bei Inkrafttreten‘ des
Bgld. KJHG in der Fassung LGBl. Nr. 4/2019 schon bewilligt waren, nicht jede vor Juli 2024 bewilligte.
**Vorschlag:** ‚Die Funktionen wenden §§ 13 und 15 n. F. an, ohne die Übergangsfrist zu prüfen. Für Einrichtungen, die § 22
erfasst (bewilligt schon bei Inkrafttreten des Bgld. KJHG idF LGBl. Nr. 4/2019), gelten ihre Ergebnisse erst ab dem 20. Juli
2025 (`bestandMussErfuellen`).‘ Dieselbe Einschränkung in den Doc-Kommentar von `bestandMussErfuellen` und in die Antwort von
`frage_bgld_bestand_frist` (‚eine von § 22 erfasste Einrichtung‘).

### 2.4 Kopf von `BgldKJHEV`, ‚Nicht modelliert‘: falsche Angaben zum Gesetz
* ‚§ 13 Abs 3, 5 und 10 sowie § 15 Abs 3: Festlegung durch Bescheid‘. § 13 Abs 3 verlangt die Abstimmung mit der
  Bezirksverwaltungsbehörde, § 13 Abs 10 regelt die Dienstübergabe. **Vorschlag:** ‚§ 13 Abs 5, § 11 Abs 10 und § 15 Abs 3:
  Bescheid; § 13 Abs 3: Abstimmung mit der Behörde; § 13 Abs 9 bis 11: Dienstplan, Übergabe, Rufbereitschaft.‘
* ‚§ 10 Abs … 4 (Strafregister und Gesundheitsnachweis alle zwei Jahre)‘. Abs 4 nennt nur die Strafregisterbescheinigungen;
  der Gesundheitsnachweis (Abs 6) ist nicht alle zwei Jahre zu erneuern. **Vorschlag:** ‚und Gesundheitsnachweis‘ streichen.

### 2.5 Zeile der Seite ‚Meldepflichten‘ (§ 18): Empfänger
`site/beitraege/meldepflichten/BgldKJHEV.md` nennt für alle Anlässe ‚Landesregierung und Bezirksverwaltungsbehörde‘. An die
fallführende Bezirksverwaltungsbehörde geht zusätzlich nur der Fall der Z 9 (grenzüberschreitendes Verhalten und
Anschuldigungen). **Vorschlag:** ‚Landesregierung, schriftlich; bei grenzüberschreitendem Verhalten auch die fallführende
Bezirksverwaltungsbehörde‘, danach die Prüfsumme in `verify/beitraege/meldepflichten/BgldKJHEV.json` erneuern.

## Klasse 3: überzogen oder unvollständig

* **Eltern-Kind-Einrichtungen** sind nach § 2 Z 9 ‚Einrichtungen im Sinne der Z 4‘, also sozialpädagogische Formen.
  `fachkraftQuote .elternKind = none` mit ‚kein fester Anteil im Text‘ und ebenso `intensivBesetzungMindest` übergehen diese
  Lesart (§ 11 Abs 5 Z 1, § 13 Abs 8). Als offene Lesart nennen.
* `fachkraftQuote`: § 11 Abs 9 bezieht die 75 % im Krisenzentrum auf das **Betreuungspersonal**, nicht auf die ‚Fachkräfte‘.
  Doc-Kommentar ergänzen.
* `gruppe_ueber_hoechst_nicht_zulaessig`: ‚ohne Zustimmung nie zulässig‘; bewiesen ist nur `≠ .zulaessig`, für jedes `z`.
  Dass ohne Zustimmung auch `.mitZustimmung` ausscheidet, fehlt. Konjunkt ergänzen (`z = .nein → … ≠ .mitZustimmung`).
* `frage_tir_gruenflaeche`: § 3 Abs 3 knüpft an das **Angebot** für Minderjährige bis 14. ‚Ab dem 2. Juni 2026 nicht mehr‘
  gilt nur, soweit dieses Kind der einzige Anknüpfungspunkt ist; ein Angebot für jüngere bleibt verpflichtet. Antwort ergänzen.
* `frage_tir_ausbildung_nacht`: Der Satz zur Bezugsbetreuung steht nicht im Theorem (nur als Beispiel im Modul).
* Seite ‚Fristen‘: ‚Die Voraussetzung für die Tätigkeit ist nicht nachgewiesen‘ als Folge; die Verordnung nennt keine
  Rechtsfolge des Versäumnisses. Als ‚keine eigene Folge genannt‘ führen.

## Klasse 4: kleinere Unschärfen

* Kopf `BgldKJHEV`: Verweis ‚siehe PR-Text‘ zeigt auf eine Datei, die es im Repository nicht gibt; streichen. In beiden Köpfen
  ist ‚Nachtabruf‘ Arbeitssprache (‚Abfrage vom 30. Dezember 2026‘).
* Kopf `BgldKJHEV`: ‚19, 20 Abs 7 und 22‘; für § 20 Abs 7 gibt es keine Funktion (gemeint § 19 Abs 7). ‚Ob das Gegenlesart ist,
  steht offen‘ ist unverständlich. ‚Als Spannung zu führen‘ ist eine Arbeitsnotiz; zwei Definitionen sind eine Wortlautfrage.
* Kopf `BgldKJHEV`: Nicht genannt sind § 11 Abs 4 Satz 1 (fünf Jahre Berufserfahrung der Leitung), § 11 Abs 6 Z 1 Satz 2 (drei
  Jahre), § 11 Abs 7, 8 und 10, § 19 Abs 5 Schlussteil (Einfachbelegung ab zwölf Jahren). Die Begründung ‚keine Frist und
  keine Zahl‘ passt nicht zu § 8 Abs 3 und § 17 Abs 5, 6 (‚einmal jährlich‘); § 9 Abs 3 (Psychopharmaka nur durch Fachärztin
  oder Facharzt für Kinder- und Jugendpsychiatrie) ist eine modellierbare Ja/Nein-Regel.
* Kopf `TirKJHEV`: § 8 Satz 2 (Einnahmen müssen die Ausgaben decken) ist eine rechenbare Voraussetzung, unter ‚Nicht
  modelliert‘ nur als Finanzierungsplan geführt. § 6 hat keinen ‚Stellenschlüssel‘.
* Kopf `TirKJHEV`: Die Rufbereitschaft ohne eigenes Team steht in § 6 Abs 5 **dritter** Satz, nicht im vierten. ‚der Befund
  nennt es als offen‘: Es gibt keinen Befund-Abschnitt. Der Absatz zum Frühjahr 2020 ist unverständlich und die Prüfung in
  `zusatzqualifikationFristEnde` wirkungslos.
* `weiterbetriebPflicht` am Monatsende: `⟨2026,8,31⟩ ⟨2027,2,28⟩ .nein` ergibt `.nein`, rückwärts gerechnet wäre die Anzeige
  spät. Im Kopf als offen genannt; nach der Hausregel zu Rückwärtsfristen wäre `.offen` richtig.
* `krisenMindestVZAE`: Dass Leitung und Biografiearbeit auch zu den neun plus ein VZÄ des Abs 4 hinzukommen, ist eine Lesart
  (‚zusätzlich‘ nennt nur Abs 1); im Kopf ergänzen. Der Doc-Kommentar hängt an `krisenBetreuungVZAE`.
* `hauptverantwortlichAb`: Die Gegenlesart (Monat endet erst mit Ablauf des 1. April, frei ab 2. April) nennen.
* Fehlende Grenzbeispiele: `aussenwohnenFlaecheErfuellt` (keines), `intensivBesetzungErfuellt` bei drei,
  `schlafzimmerGroesseErfuellt` knapp unter 10 m², `fortbildungFristEnde`, `leitungsausbildungBeginnFrist` und
  `…AbschlussFrist`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | behoben: `sonst` sind die übrigen Fachleistungsstunden nach Abs 5 Satz 1; eigene Funktion `litBEinsatz` für Abs 7 mit Beispielen |
| 2.2 | behoben: Eingabe `sozialerDienst`, Frage auf den sozialen Dienst gestellt, § 1 Abs 1 im Kopf |
| 2.3 | behoben: Lesart im Kopf, Doc-Kommentar `bestandMussErfuellen` und Frage auf von § 22 erfasste Einrichtungen beschränkt |
| 2.4 | behoben |
| 2.5 | behoben, Prüfsumme erneuert |
| 3 Eltern-Kind, § 11 Abs 9 | als offene Lesart bzw. im Doc-Kommentar genannt |
| 3 `gruppe_ueber_hoechst_nicht_zulaessig` | Konjunkt ergänzt |
| 3 Grünfläche, Bezugsbetreuung, Fristenzeile | behoben |
| 4 Arbeitsnotizen, Verweise, nicht genannte Stellen, Satzzählung | behoben |
| 4 Monatsende bei `weiterbetriebPflicht` | behoben: dort `offen` |
| 4 Grenzbeispiele, Krisenzentrum, Gegenlesart Einschulung | ergänzt |
| 4 Doc-Kommentar an `krisenBetreuungVZAE` | belassen (nur Ort des Kommentars) |
