# ArbVG Paket 3: §§ 83 bis 131 (26. Dezember 2026)

Stand nach dem Review; was sich geändert hat, steht im Review-Bericht unter ‚Erledigung‘.

Branch `arbvg-3`. Acht Module, eine Fragen-Datei, ein Eintrag in `FRAGEN_GRUPPE`, drei Punkte in `site/befunde.md`.
Kein DOT-Bild (die Sperre des § 104a ist im Text kürzer). Kein Gate und kein Vollbau (Auftrag).

## Module

| Modul | Paragrafen |
|---|---|
| `ArbVG/ZentralbetriebsratGeschaeft83` | §§ 83 bis 88, § 134a Abs 3 |
| `ArbVG/Konzernvertretung88a` | §§ 88a, 88b |
| `ArbVG/AllgemeineBefugnisse89` | §§ 89, 90, 92a, 92b, 93 |
| `ArbVG/SozialeMitwirkung94` | §§ 94, 95, 100, 102 bis 104a |
| `ArbVG/Aufsichtsratsentsendung110` | § 110 (geltende Fassung und Fassung bis 29. Juni 2026) |
| `ArbVG/Wirtschaftseinspruch111` | §§ 111, 112 |
| `ArbVG/Organzustaendigkeit113` | §§ 113, 114, 116, 118, 119 |
| `ArbVG/Jugendvertretung124` | §§ 124 bis 131 |
| `Fragen/BetriebsratRechteUndAufsichtsrat` | neun Fragen |

Stellen: `tools/stellen.py --streng`: 0 Fehler (einschließlich § 134a, § 169 und § 170). Nicht modelliert: je Stelle mit Grund im Kopf der Module (Einleitungssätze, Verweisungen,
Organisations- und Verfahrensschritte, bloße Befugnisse ohne Voraussetzung, Ordnungsgebote).

## Wortvergleich

| Funktion | Stelle (10008329) | Tragende Wörter |
|---|---|---|
| `jvrZahl` | p125/abs1/satz1 | „in Betrieben mit 5 bis 10 jugendlichen Arbeitnehmern aus einer Person“ |
| `jvrZahl` | p125/abs1/satz3 | „für je weitere 500 jugendliche Arbeitnehmer um eines“ |
| `waehlbarJvr` | p126/abs5/z1 | „das 23. Lebensjahr noch nicht vollendet haben“ |
| `mandatAbzuerkennen` | p127/abs4/satz1 | „abgesehen von der Vollendung des 21. Lebensjahres“ |
| `jvrBildungsfreistellungTage` | p130/abs3/satz1 | „bis zur Dauer von zwei Wochen innerhalb einer Funktionsperiode“ |
| `einwilligungNoetig` | p131/t1 | „nicht der Einwilligung des gesetzlichen Vertreters“ |
| `anfechtungsGrundJvr` | p130/abs4/z2 | „in seiner Bewerbung um die Bestellung zum Mitglied des Jugendvertrauensrates“ |
| `zustaendig` | p113/abs4/z2/satz1 | „soweit sie nicht nur die Interessen der Arbeitnehmerschaft eines Betriebes berühren“ |
| `baZustaendig` | p113/abs2/s1 | „können vom Betriebsausschuß nicht ausgeübt werden“ |
| `konzernDarfAusueben` | p114/abs3 | „durch zumindest zwei Zentralbetriebsräte“ |
| `uebertragungWirksam` | p114/abs4 | „erlangen erst mit der Verständigung Rechtswirksamkeit“ |
| `hoechstArbeitstage` | p118/abs1 | „bis zum Höchstausmaß von drei Wochen und drei Arbeitstagen“ |
| `freistellungBezahlt` | p118/abs1 | „dauernd weniger als 20 Arbeitnehmer beschäftigt sind“ |
| `nachrueckerAnspruch` | p118/abs6/satz2 | „dem Verhältnis der noch offenen zur gesamten Tätigkeitsdauer“ |
| `erweiterteFreistellung` | p119/abs1/satz1 | „In Betrieben mit mehr als zweihundert Arbeitnehmern“ |
| `einspruchGroesse` | p111/abs1/satz1 | „dauernd mehr als 200 Arbeitnehmer beschäftigt sind“ |
| `einspruchBis` | p111/abs1/s1/satz1 | „binnen drei Tagen ab Kenntnisnahme“ |
| `aufschiebendeWirkung` | p111/abs2 | „für einen Zeitraum von längstens vier Wochen“ |
| `schiedsspruchZulaessig` | p111/abs4/satz2 | „die schriftliche Erklärung abgeben, daß sie sich dem Schiedsspruch unterwerfen“ |
| `wirtschaftskommissionRecht` | p112/abs1/satz1 | „dauernd mehr als 400 Arbeitnehmer beschäftigt sind“ |
| `anzahlVertreter` | p110/abs1/satz2 | „ist ein weiterer Arbeitnehmervertreter zu entsenden“ |
| `anzahl40` | p110/abs2a/satz2 | „49 Prozent aber nicht überschreitet“ |
| `quoteMindest` | p110/abs2a/satz3 | „zu mindestens 20 Prozent aus Arbeitnehmerinnen bzw. Arbeitnehmern besteht“ |
| `kapitalMehrheit` | p110/abs3/satz4 | „der Zustimmung der Mehrheit der nach dem Aktiengesetz 1965 oder der Satzung bestellten Mitglieder“ |
| `ausschussVertreter` | p110/abs4/satz2 | „Beziehungen zwischen der Gesellschaft und Mitgliedern des Vorstandes“ |
| `konzernTeilnahme` | p110/abs6/s1/satz1 | „höchstens halb so viele Arbeitnehmer beschäftigt als alle beherrschten Unternehmen zusammen“ |
| `schlichtungBeiUneinigkeit` | p95/abs1/satz3 | „entscheidet auf Antrag eines der Streitteile die Schlichtungsstelle“ |
| `anfechtungWohlfahrt` | p95/abs3/z2 | „zum Errichtungs- und Erhaltungsaufwand der Wohlfahrtseinrichtung erheblich beigetragen haben“ |
| `disziplinar` | p102/t1/satz2 | „in einem Kollektivvertrag oder in einer Betriebsvereinbarung“ |
| `befoerderung` | p104/abs2 | „mit einer Höherreihung im Entlohnungsschema oder ansonsten mit einer Erhöhung des Entgeltes“ |
| `sperreNachP104a` | p104a/abs1 | „innerhalb von zwei Arbeitstagen nach diesem Verlangen“ |
| `schriftlichBis` | p104a/abs2/satz1 | „innerhalb einer Woche nach Ablauf der Frist“ |
| `gerichtlichBis` | p104a/abs2/satz2 | „innerhalb von drei Monaten nach Ablauf der Frist“ |
| `einsichtRecht` | p89/z4 | „bei Einverständnis des Arbeitnehmers Einsicht in dessen Personalakten“ |
| `bestellungUnwirksam` | p92a/abs3/satz3 | „ist rechtsunwirksam“ |
| `delegierungWirksam` | p92a/abs4/satz3 | „wird erst mit deren Verständigung rechtswirksam“ |
| `zbrUmlageZulaessig` | p85/abs1/satz2 | „höchstens zehn Prozent der Betriebsratsumlage“ |
| `zbrAnteil` | p87/t1/satz3 | „nach dem Verhältnis der Zahlen der zu den einzelnen Betriebsratsfonds beitragspflichtigen Arbeitnehmer“ |
| `zbrPrueferWaehlbar` | p88/abs1/satz2 | „dürfen dem Zentralbetriebsrat nicht angehören“ |
| `zbrPrueferDauerJahre` | p88/abs2/satz1 | „dauert fünf Jahre“ |
| `kvZustimmungReicht` | p88a/abs1/satz2 | „mindestens zwei Dritteln der Zentralbetriebsräte“ |
| `kvDelegierte` | p88a/abs6/satz2 | „für je weitere 500 von einem Zentralbetriebsrat vertretene Arbeitnehmer um jeweils einen Delegierten“ |
| `kvVorsitzGewaehlt` | p88b/abs2/satz2 | „zumindest die Hälfte der Delegierten“ |
| `kvBeendet` | p88b/abs5/z3 | „daß nicht mehr mehr als die Hälfte der Arbeitnehmer im Konzern repräsentiert ist“ |
| `kvKlageEnde` | p88b/abs5/z5 | „spätestens einen Monat nach Konstituierung“ |

## Rechtsprechung

Gelesen und zitiert (Justiz, Rechtssätze, abgefragt 26. Dezember 2026): RS0051078, RS0051077, RS0051098, RS0051087, RS0129697,
RS0132546, RS0117802, RS0051109, RS0035156, RS0127819, RS0114761, RS0051165, RS0053043, RS0051344, RS0029832, RS0051117,
RS0018047, RS0121278, RS0102111, RS0121160, RS0051198, RS0132767, RS0051311, RS0113032; Entscheidungen 9ObA56/23k und
9ObA137/14h (§ 104a). Entfallen: deutsche Entscheidungen (AUSL000) und Rechtssätze zu anderen Sachverhalten. VwGH (Rechtssätze je Norm, `ArbVG §89` fünf, `§115` 16, `§118` fünf Treffer) und VfGH (`ArbVG §110` drei, `§113` zwei Treffer) sind
abgefragt; zitiert werden davon VwGH 86/01/0170, 82/01/0014, 1844/77 und VfGH G215/01. Zusätzlich RS0101813 und RS0129120.
Nicht abgefragt: Schlichtungsstellen und Bundeseinigungsamt, die übrigen Entscheidungstexte zu § 104a. Suchen ohne Treffer:
siehe Kopf der Module.

## Spannungen

* § 110 Abs 2b: Redaktionsfehler. Art 3 Z 3 BGBl. I Nr. 25/2026 wollte die 30 Prozent auf nicht börsennotierte Unternehmen
  beschränken, traf aber den alten Wortlaut nicht. Bis 100 Arbeitnehmervertreter ändert das am Ergebnis nichts
  (`arbvg_quote_vierzig_genuegt`).
* § 110 Abs 2a Satz 1: ‚40 Prozent … Arbeitnehmerinnen bzw. Arbeitnehmer‘ trifft wörtlich auf alle zu (gelesen als je Geschlecht).
* § 127 Abs 4 nimmt die Vollendung des 21. Lebensjahres aus, § 126 Abs 5 Z 1 verlangt 23.

## Lesarten und offene Punkte

* d’Hondt für die Verteilung nach § 110 Abs 2 und 6 (Gesetz nennt kein Rundungsverfahren); das Verhältnis des § 110 Abs 6 ließe
  sich auch als h zu c lesen.
* § 111 Abs 2: aufschiebende Wirkung als 28 Tage ohne Verschiebung an freien Tagen.
* §§ 88b Abs 7, 118 Abs 4: rückwärts gerechnete Fristen (bei § 88b ohne Verschiebung als Lesart; bei § 118 am freien Tag offen).
* § 170 Abs 1: Ob eine Verordnung den Endtermin 31. Oktober 2020 verlängert hat, wurde nicht geprüft (offen bis Ende 2020).
* Allgemeine COVID-Regeln für Klagefristen im Frühjahr 2020 (§§ 88b, 104a) wurden nicht geprüft.
* ‚Arbeitstag‘ in § 104a ist nicht definiert; letzter Sperrtag ist Eingabe.
* Ob die Staatliche Wirtschaftskommission (§ 112) heute eingerichtet ist, wurde nicht am RIS nachgewiesen.
* §§ 111, 112 gelten nach §§ 132, 133 nicht für Theaterunternehmen, ORF und kircheninterne Verwaltungen (nicht gerechnet).

## Neue Altersgrenzen (nicht in `site/altersgrenzen.md` eingetragen)

* Jugendvertrauensrat wählbar: am Tag der Wahlausschreibung noch nicht 23 (§ 126 Abs 5 Z 1).
* § 127 Abs 4 nennt 21 (überholt, siehe Spannung).
* Jugendliche: unter 18, Lehrlinge unter 21 (§ 123 Abs 3, schon im Modell von `ArbVG.Betriebsrat`).

## Geänderte veröffentlichte Ergebnisse und Signaturen

Keine an veröffentlichten Ergebnissen: Alle geänderten Definitionen stammen aus diesem noch nicht veröffentlichten Paket.
Vorhandene Module sind unverändert.

## Prüfungen

* `lake build --wfail` der acht Module und der Fragen-Datei (ohne Wurzeldatei, ohne Gate): durchgelaufen.
* `tools/zitate.py` je Datei ohne `--offline`: OK. `tools/hinweise.py`: 0 Fehler, keine Hinweise zu den neuen Dateien.
* `verify/check_sources.sh --ohne-tests`, `verify/zitate_gate.py`, `verify/test_ris.py`, `test_gesetze.py`,
  `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`: durchgelaufen.
* `tools/integrieren.py --eintraege` in zwei Stufen (geltende Fassungen, dann Vorfassungen als `historisch`): in einem Lauf
  legt es Vorfassungen als eigene Einträge an, und `stellen.py` verlangt dann Schlüssel mit `@NOR`. Skript außerhalb des Repos.

## Mutation

Stand bei Abgabe: `tools/mutiere.py -j 1` über die acht Module, 671 von 699 gültigen Mutanten getötet. Nach dem Review wurden die
geänderten und neuen Definitionen erneut mutiert: 309 von 312 gültigen Mutanten getötet, die drei Überlebenden sind gleichwertig
(Einzelheiten im Review-Bericht unter ‚Erledigung‘).

## Gate

Volles Gate am 26. Dezember 2026 auf `bc87c27c7`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
