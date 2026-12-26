# ArbVG Paket 4: §§ 131a bis 172 (36 Bestimmungen)

Branch `arbvg-4`, 26. Dezember 2026. Kein Gate und kein Vollbau (Auftrag); einzeln gebaut mit `--wfail`.

## Module

| Modul | §§ | Modelliert | Nur benannt |
|---|---|---|---|
| `ArbVG.JugendOrgane131a` | 131a–131f | Einberufung, Vorsitz, Teilnahme, Mitgliederzahl, d'Hondt, Wahlvorstand, weitere Mitglieder, Dauer, Einvernehmen, Vertretung, Konzern | Verweise, Aufgabenbeschreibungen, Auskunftspflicht |
| `ArbVG.Tendenzbetriebe132` | 132 | Tabelle je Vorschrift für Abs 1 bis 4 | – |
| `ArbVG.Sonderbetriebe133` | 133, 133a, 134, 134a, 134b | Theater (Räte, Befristung, Nichtverlängerung, Ausnahmen), ORF, Verkehr, Forstbetriebe, Häuser | Verweise auf §§ 62, 64, 76, 77, 120 bis 122 |
| `ArbVG.Einigungsamt141` | 141, 142, 147–151, 153–155, 158 | Ernennung, Bindung an Vorschläge, Enthebung, Amtsdauer, Senat, Einigung, Schiedsspruch, Zuständigkeiten | §§ 147–151 (Verwaltung), Gelöbnisse, Beschwerde |
| `ArbVG.Schlichtungsstelle144` | 144–146, 159 | Errichtung, Sitz, Vorsitz, Beisitzer, Beschluss, Entscheidung, Fristen | Listenführung, Weisungsfreiheit, Verfahrensrecht |
| `ArbVG.Strafbestimmungen160` | 160–165, 170 | Strafrahmen, Privatankläger, Antragserfordernis mit Postlauf, Weitergeltung, § 170 Abs 3 | §§ 161, 162, 163 Abs 2, 160 Abs 3, 164 Abs 2 Satz 5, 170 Abs 4; § 170 Abs 1 und 2 stehen in `ArbVG.Fortdauer62b` und `ArbVG.Kuendigungsverfahren` |
| `ArbVG.EuropaGeltung171` | 171, 172 | Schwellen, Durchschnitt, zentrale Leitung, Reichweite, § 172 | – |
| `Fragen.TendenzbetriebUndSchlichtung` | – | 8 Fragen | – |

`stellen.py --streng`: 0 Fehler (16 Warnungen aus `BAO`). Die Gründe zu jedem `@nicht-modelliert` stehen beim Vermerk.

## Geänderte veröffentlichte Ergebnisse

| Modul/Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| `ArbVG.Kuendigungsverfahren.anfechtungsfrist`, Fristen mit Lauf zwischen 16. 3. und 30. 4. 2020 | wie in jedem anderen Jahr, z. B. Zugang 1. 4. 2020: 15. 4. 2020 | 14. 5. 2020; verschiebt nur § 33 Abs 2 AVG eine abgelaufene Frist in die Hemmung: `offen` | § 170 Abs 2 ArbVG |

Geänderte Signaturen von Sätzen (Voraussetzung „Fristbeginn nicht vor dem 30. 4. 2020“ neu): `anfechtung_zwei_wochen`, `arbeitnehmer_nach_widerspruch`,
`anfechtung_zugang_mono` (alle `ArbVG.KuendigungsverfahrenAllaussagen`), `Alltagsfristen.Uebersicht.wirkt_anfechtung`. Neu: `coronaFristEnde`, `anfechtungsfristAb`,
`coronaFristEnde_nach_hemmung`, `anfechtungsfristAb_nach_hemmung`, `coronaFristEnde_grenzen`. `Kuendigungsanfechtung` rechnet die Hemmung nicht; das steht jetzt unter
„Nicht modelliert“. `Wahlrecht` rechnet kein Ende der Tätigkeitsdauer, also kein Widerspruch zu § 170 Abs 1.

Nach dem Review geändert: `arbvgBefristetesEnde` (Betriebsart und zwei Merkmale in `Befristung`), `arbvgNebenstaetteEigenerBetrieb` (Einwohnerzahl, `Option`),
`arbvgSenderanlageIstBetrieb` (Eingaben), `arbvgHausBetriebsrat` und `arbvgKvFaehigkeitAlt` (neue Eingabe, `Option`), `arbvgZjvrSitze` (Los), `arbvgWahlvorstand`,
`arbvgSchiedsspruchZulaessig` (je Streitteil), `arbvgVerfolgbar` (jetzt `arbvgAntragsErfordernisErfuellt` mit Aufgabetag), `arbvgAltaktGilt` (Wertungen),
`arbvgErnennungOrdnungsgemaess` (jetzt `arbvgErnennungNachAnhoerung`). Entfernt: `arbvgCovidEnde`, `arbvgSchlichtungWirkung`, `arbvgEntscheidungNoetig`,
`arbvgZustaendigkeiten`. Einzelheiten im Abschnitt ‚Erledigung‘ des Reviews.

## Wortvergleich (Stelle und tragende Worte)

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `arbvgZjvrZahl` | § 131b Abs 1 | Stufen bis 250, bis 500, darüber |
| `arbvgWeitereMitglieder` | § 131b Abs 3 | „Höchstzahl der Mitglieder“ (zwei Lesarten, bei Abweichung `none`) |
| `Tendenzbetriebe132.regelAbs2` | § 132 Abs 2 | „insoweit nicht anzuwenden“ |
| `Tendenzbetriebe132.regelAbs4` | § 132 Abs 4 | „jedenfalls“ (innere Angelegenheiten) |
| `arbvgTheaterGetrennt` | § 133 Abs 2 | „mehr als 50“, „mindestens 20“ |
| `arbvgNichtverlaengerungWirksam` | § 133 Abs 4 | „Eine vor Ablauf dieser Frist ausgesprochene Nichtverlängerung ist rechtsunwirksam“ |
| `arbvgEinBetrieb` | § 134 Abs 1 Z 1 | „mehr als 500.000 Einwohnern“ |
| `arbvgForstZ7Ausgeschlossen` | § 134a Abs 4 | „nicht mehr als 35“ |
| `arbvgSenatBeschluss` | § 142 Abs 3 | „einfacher Mehrheit der Stimmberechtigten“ |
| `arbvgSchiedsspruchZulaessig` | § 155 | „nur fällen, wenn die Streitteile vorher eine schriftliche Erklärung abgeben“ |
| `arbvgVorsitzBestellung` | § 144 Abs 2 | „auf Antrag eines der Streitteile“ |
| `arbvgSchlichtungBeschluss` | § 146 Abs 1 | „zunächst der Stimme zu enthalten“ |
| `arbvgStrafantragFristEnde`, `arbvgAntragsErfordernisErfuellt` | § 160 Abs 2 | „binnen sechs Wochen ab Kenntnis“ |
| `ArbVG.Fortdauer62b.arbvgEnde2020` | § 170 Abs 1, BGBl II 460/2020 | „nach dem 31. Oktober 2020“ |
| `arbvgUnternehmenSchwellen` | § 171 Abs 1 | „mindestens 1 000“, „jeweils mindestens 150“ |

## Rechtsprechung

Die Köpfe nennen jeden herangezogenen Rechtssatz mit ECLI und Einordnung. Nicht herangezogen: RS0115538 (Verfahren nach § 59), RS0104170, RS0104171,
RS0104174 (deutsches Recht) sowie die Treffer zu §§ 150 und 162 (RS0051983, RS0108011). VwGH und VfGH wurden nur dort abgefragt, wo der Kopf es sagt.
Zu § 132 Abs 2 nichts gefunden (Justiz, Volltext, 0 Treffer). Zu §§ 131a–131f kein Rechtssatz.

## Spannungen

Keine Spannung als eigener Eintrag; die offenen Wortlautfragen stehen je Kopf unter „Wortlautfragen ohne eigenen Rechtssatz“ und kommen im Modell als `offen`,
`none` oder `Option` heraus.

## Prüfungen

`lake build --wfail` der acht neuen und der berührten Module samt direkten Aufrufern; `zitate.py` je neuer Datei online OK; `hinweise.py --nur-fehler`
(Repo) 0 Fehler; `check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`,
`kernlogik.py`, `module_erzeugen.py --pruefen` grün. Gate: nicht gelaufen.

## Mutation

Stand vor dem Review; die Nachprüfung der geänderten Funktionen steht im Abschnitt ‚Erledigung‘ des Reviews.

`mutiere.py -j 1` über die sieben neuen Module und `Kuendigungsverfahren` (zweiter Lauf, nach Ergänzung der Grenzfälle):

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| JugendOrgane131a | 92 | 91 | 1 |
| Tendenzbetriebe132 | 43 | 41 | 2 |
| Sonderbetriebe133 | 100 | 98 | 2 |
| Einigungsamt141 | 69 | 67 | 2 |
| Schlichtungsstelle144 | 75 | 75 | 0 |
| Strafbestimmungen160 | 55 | 54 | 1 |
| EuropaGeltung171 | 56 | 56 | 0 |
| Kuendigungsverfahren | 88 | 78 | 10 |

* Die acht Überlebenden in den neuen Modulen ändern kein Ergebnis: gleiche Werte in beiden Zweigen (`arbvgWeitereMitglieder`), vertauschte Argumente
  symmetrischer Verknüpfungen (`verbinde`, `min`, `arbvgTheaterGetrennt`), `<` statt `≤` bei gleichen Daten oder bei ungerader gegen gerade Zahl.
* Die zehn in `Kuendigungsverfahren` liegen in unverändertem Bestand (`kuendigungAusgesprochen` ohne Errichtungspflicht, `dritterArbeitstag`,
  Beispielkalender), keiner in `coronaFristEnde` oder `anfechtungsfrist`.
* Ohne gültigen Mutanten waren `arbvgZjvrSitze`, `arbvgListenFristEnde` und `anfechtungsfristAb`; je ein Mutant von Hand bricht den Bau.
* ‚Satz ohne brechenden Mutanten‘: `arbvg_covid_anfechtungsfrist` (prüft Funktionen eines anderen Moduls), `anfechtungsfristAb_nach_hemmung` (allgemeiner
  Hilfssatz), `uebereinstimmung_mit_tagen` (Bestand).

## Offen und nicht geprüft

* Kein Gate, kein Vollbau, keine Linkprüfung der Seite.
* Kalender für 2020 nur als Beispiel (`ArbVG.Kuendigungsverfahren.beispielKalender2020`), nicht gegen das Feiertagsruhegesetz geprüft.
* Ob eine Verordnung nach § 272 Abs 33 Satz 2 den Endtermin 30. April 2020 des § 170 Abs 2 verlängert hat: in der RIS-Suche (BgblAuth, Suchworte
  ‚170 Arbeitsverfassungsgesetz‘, 31 Treffer; Titelsuche ‚Arbeitsverfassungsgesetz‘ 1. März bis 31. Dezember 2020, 3 Treffer) keine gefunden. BGBl II
  Nr. 460/2020 betrifft nur § 170 Abs 1.
* Zum Beginn der Vierwochenfrist (§ 146 Abs 2a) sagt der Text nichts; der Aufrufer gibt ihn.
* Kein DOT-Diagramm zu § 132: die Tabelle je Vorschrift ist klarer, und das Werkzeug dafür hätte Änderungen unter `tools/` verlangt.

## Gate

Volles Gate am 26. Dezember 2026 auf `92cfe6e02`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
