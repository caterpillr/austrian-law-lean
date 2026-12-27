# BMSVG Paket 4 (§§ 68 bis 72, Anlagen 1 und 2, zwölf Übergangsartikel)

Stand 27. Dezember 2026, Zweig `bmsvg-4`. Durchsicht siehe unten.

## Inhalt

* `BMSVG/SelbstaendigenKonto68` (§§ 68 bis 72): Frist der Kontonachricht ab den Daten (auch von einer Kammer
  oder vom Berechtigten), Information über die Verfügungen, ruhende Konten, Verwaltungskosten (§ 26
  sinngemäß, Rahmenvertrag der Rechtsanwälte). Gerechnet wird mit den vorhandenen Funktionen aus
  `Selbstaendigenvorsorge49`, `Kontonachricht25` und `Kassenkosten26`.
* `BMSVG/FormblaetterUebergang`: Anlagen als Vordrucke, Umsetzungshinweise, Art. 79 über
  `StGB.Uebergang2009Nr135`.
* Zwei neue Fragen in `Fragen/Selbstaendigenvorsorge` (Kontonachricht bis März, gleicher Satz im
  Rahmenvertrag).
* `stand/`: 20 neue Einträge; bei § 72 `bekannt` `NOR40280922` (ab 2028).

`stellen.py --streng` für die zwei Module: 87 von 87 Absätzen und 205 von 205 Sätzen zugeordnet, 0 Fehler,
0 Warnungen. `hinweise.py`: 0 Fehler, 0 Hinweise; `--nur-fehler` im ganzen Repo 0 Fehler.

## Wortvergleich

| Funktion oder Satz | Stelle | Tragende Worte |
|---|---|---|
| `kontonachrichtRechtzeitig` | § 69 Abs 2 | „binnen drei Monaten nachdem die Daten der BV-Kasse vom Dachverband oder einer Kammer der freien Berufe, wenn eine Zustimmung des Anwartschaftsberechtigten eingeholt wurde, oder durch den Anwartschaftsberechtigten, zur Verfügung gestellt wurden“ |
| `verfuegungsInfoRechtzeitig` | § 69 Abs 3 Satz 1 | „zwei Jahre nach“, „die eine Verfügung nach § 67 begründet, binnen eines Monats nach der Verständigung“ |
| `bmsvg_konto69_angaben` | § 69 Abs 2 Z 1 bis 6, Abs 3 Satz 2 | „mit den Angaben gemäß Abs. 2 Z 1 bis 5“ |
| `bmsvg_konto69_zinshinweis` | § 69 Abs 2 Schlussteil Satz 4 | „nicht effektiv der Anwartschaft aus der Selbständigenvorsorge (Z 6) gutgeschrieben“ |
| `bmsvg_konto69_weg` | § 69 Abs 4 | „auf Verlangen des Anwartschaftsberechtigten einmal jährlich kostenlos auf Papier“, „Nach Zustimmung“ |
| `leistungOhneBeitraege` | § 69 Abs 6 | „nach der Ruhendstellung der Gewerbeausübung oder der Beendigung der betrieblichen Tätigkeit“, „mindestens zwölf Monaten“, „jeweils nach jedem dritten Bilanzstichtag“, „um mehr als 30 €“, „jährlich ein Kontoauszug“ |
| `kostenregel`, `satzZulaessig` | § 70 Satz 1 | „durch einen Sozialversicherungsträger eingehoben (§ 64 Abs. 4 bis 6), so ist § 26 anzuwenden“ |
| `kostenersatzHoechstensCent` | § 70 Satz 1 | „der in § 26 Abs. 5 geregelte Kostenersatz dem jeweiligen Sozialversicherungsträger (§ 64) zusteht“ |
| `rahmenvertragErfuellt` | § 70 Satz 2 | „in einem Rahmenvertrag“, „prozentmäßig gleich sein müssen“ |
| `bmsvg_art79_wie_stgb` | Art. 79 | „treten mit 1. Jänner 2010 in Kraft“, „vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt“ |

## Nicht modelliert

§ 68 (Berechtigung der Kasse), § 69 Abs 1, Begriff der wesentlichen Daten, Abs 5 (Haftung ohne Umfang), § 71
(wie § 61), § 71a (Weisungen), § 72 (Vollziehung), Anlagen 1 und 2 (Vordrucke; Fußnote 1 der Anlage 1 ist
benannt), Art. 16 und die zehn Umsetzungshinweise. Jede Stelle mit eigenem Grund im Modulkopf.

## Geänderte Ergebnisse und Signaturen

Keine. Bestehende Funktionen sind unverändert, `CORRECTIONS.md` braucht keine Zeile.

## Übersichtsseiten und Befunde-Seite

Nichts ergänzt: Fristen und Kostenregeln dieser Paragraphen treffen die Kasse, nicht die Leute. Kein Punkt in
`site/befunde.md`: Für Laien sagen die §§ 68 bis 72 nichts, was nicht schon die Fragen abdecken.

## Offen

* **§ 46 Abs 2 bis 4** (7 Stellen; ORF-Journalisten, Weitergelten der alten Abfertigung bei
  Wiedereinstellung, Konzernwechsel und Kollektivvertrag, Parlamentsmitarbeiter) sind in keinem Paket
  gerechnet. Nicht miterledigt: eigene Rechenregeln mit Alltagsbezug, dazu gehört eine Abfrage der
  Rechtsprechung. Vorschlag: kleines Folgepaket.
* **§ 73:** die meisten Inkrafttretensbestimmungen sind nicht als Stellen zugeordnet; sie werden in den
  Modulen als Stichtage benützt.
* § 22a ist in `Vorsorgekasse18` begründet ausgenommen.
* Wortlautfragen im Kopf von `SelbstaendigenKonto68`: die Ereignisse in § 69 Abs 3, Abs 6 und § 67 Abs 1
  decken sich nicht; § 70 Satz 1 zählt das Notariat zu den Sozialversicherungsträgern.
* Schreibfehler im Gesetz, ohne eigene Seite: § 69 Abs 5 ‚zu Verfügung‘ (wie § 60 Abs 5) und ‚von der
  Sozialversicherungsträgern‘; Anlage 1 ‚betriebliche Betriebliche Vorsorgekassen‘.

## Rechtsprechung

13 Suchabrufe ohne Volltexte, dazu vier Entscheidungstexte; Suchformen und Trefferzahlen im Kopf von
`SelbstaendigenKonto68`. Nichts Einschlägiges gefunden. Nicht alle Treffer der Textsuchen sind gelesen, VwGH
nur nach den Normenzeilen der ersten zehn. Für die Vordrucke und Übergangsartikel nicht abgefragt.

## Mutation

`tools/mutiere.py -j 1` auf `SelbstaendigenKonto68`: 45 Mutanten, 35 gültig, 34 getötet, 1 überlebt. Der
Überlebende ist gleichwertig (`l true` durch `l false` ersetzt, wo beide gleich sind). Drei Sätze ohne
brechenden Mutanten (`bmsvg_konto69_angaben`, `bmsvg_konto69_zinshinweis`, `bmsvg_konto69_weg`): Sie prüfen
die wiederverwendeten Funktionen anderer Module, das mutierte Modul enthält dafür keine Definition.
`FormblaetterUebergang` hat keine Definition.

## Prüfungen

Geänderte Module mit `--wfail` gebaut. `check_sources.sh --ohne-tests`, `zitate_gate.py` (1500, Bestand
1581), `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py` (0 harte
Verstöße): OK. `zitate.py` mit RIS für die zwei Module und die Fragen: OK.

## Durchsicht

27. Dezember 2026, durch die Hauptsitzung (KI-Agent, kein zweiter Agent, weil das Paket klein ist). Beide Module
und die zwei neuen Fragen ganz gelesen und mit den im Kopf zitierten Texten der §§ 69 und 70 und des Art. 79
verglichen; § 46 im RIS gelesen. Keine Einwände. Bestätigt ist die Lücke bei § 46 Abs 2 bis 4 (Weitergelten der
alten Abfertigung); sie kommt in ein Folgepaket. Nicht nachgeprüft: die Suchen in der Rechtsprechung und die
Mutation.

## Gate

Volles Gate am 27. Dezember 2026 auf `b224c9973`: alle Spalten 0, die Negativkontrollen waren nicht nötig und sind nicht gelaufen (kein Prüfcode geändert).
