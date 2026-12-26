# ArbVG Paket 5: Europäischer Betriebsrat (§§ 173 bis 207)

Bericht vom 26. Dezember 2026, Zweig `arbvg-5`.

## Module

| Modul (`AustrianLawLean/ArbVG/`) | Inhalt |
| --- | --- |
| `EuropaGruppe176` | §§ 173 bis 176: Pflichten, länderübergreifende Angelegenheit, herrschendes Unternehmen |
| `Verhandlungsgremium177` | §§ 177 bis 182: Antrag, Sitze, Entsendung, Konstituierung |
| `GremiumEnde183` | §§ 183 bis 188: Mehrheiten, Tätigkeit, Mitgliedschaft, Kosten, Sperrfrist |
| `EuropaVereinbarung189` | §§ 189 bis 193: Mindestinhalt, Betriebsrat kraft Gesetzes, Entsendung |
| `EuropaRat194` | §§ 194 bis 201: Amtszeit, Ausschuss, Rechte, Neuverhandlung |
| `EuropaSchluss202` | §§ 202 bis 207: Tendenz, Strukturänderung, Verschwiegenheit, Altvereinbarungen, Strafen |

Dazu `AustrianLawLean/Fragen/EuropaeischerBetriebsrat` (8 Fragen), ein Eintrag in `FRAGEN_GRUPPE` und drei Punkte in
`site/befunde.md`. `stand/ArbVG-10008329.json` hat 36 neue Einträge. Stand nach den Fixes zum Review
(`2026-12-26-arbvg-paket-5-review.md`, Abschnitt „Erledigung“).

Vorausgesetzt wird als Eingabe, dass der V. Teil anwendbar ist (§ 171; eigenes Paket). § 172 liegt ebenfalls dort.

## Wortvergleich

| Funktion | Stelle | Schlüsselwörter |
| --- | --- | --- |
| `arbvgLaenderuebergreifend` | § 173 Abs 5 | „mindestens zwei Betriebe oder Unternehmen“, „jedenfalls“, „Verlagerung von Tätigkeiten“ |
| `arbvgAuskunftErfuellt` | § 174 Abs 2 | „Dies betrifft insbesondere die Informationen über“ |
| `arbvgVermutet`, `arbvgBeherrscht` | § 176 Abs 3, 6, 7 | „bis zum Beweis des Gegenteils“, „mehr als die Hälfte“, „nicht allein schon“ |
| `arbvgVorrang` | § 176 Abs 4 | „gilt das Unternehmen, das das in Abs. 3 Z 1 genannte Kriterium erfüllt“ |
| `arbvgAntragWirksam` | § 177 Abs 1 | „schriftlichen Antrages von mindestens 100 Arbeitnehmern“ |
| `arbvgSitze` | § 178 Abs 1, § 192 | „10% der Gesamtzahl“, „oder einen Bruchteil davon“ |
| `arbvgEntsendeorgan` | § 180 | „Betriebsausschusses“, „Zentralbetriebsrates“, „Konzernvertretung“, „gesetzliche Interessenvertretung“ |
| `arbvgAbschlussmehrheit` | § 183 Abs 2 | „mit einfacher Mehrheit der abgegebenen Stimmen“ |
| `arbvgBeendigungsbeschluss` | § 188 Abs 1 | „mit mindestens zwei Dritteln seiner Stimmen“ |
| `arbvgNeuerAntrag` | § 188 Abs 2 | „frühestens zwei Jahre nach“, „kürzere Frist“ |
| `arbvgKlagefristEnde` | § 184 Abs 2 Z 3, § 185 Abs 2 Z 6 | „spätestens einen Monat nach Konstituierung“ |
| `arbvgBetriebsratKraftGesetzes` | § 191 Abs 1 | „verweigert“, „binnen sechs Monaten“, „binnen drei Jahren“ |
| `arbvgEntsendbar193` | § 193 | „sofern diese Betriebsratsmitglieder gemäß § 53 Abs. 4 sind“ |
| `arbvgDauerJahre`, `arbvgImAmt` | § 196 Abs 1 | „beträgt fünf Jahre“ |
| `arbvgAusschussOk` | § 195 | „höchstens vier weiteren Mitgliedern“ |
| `arbvgTendenzAnwendbar` | § 202 | „insoweit nicht anzuwenden“, „jedenfalls anzuwenden“ |
| `arbvgMindestgroesse203a` | § 203a Abs 1 | „zusätzlich mindestens drei Mitglieder“ |
| `arbvgAltvereinbarung`, `arbvgTeilVGilt` | § 206 | „vor dem 22. September 1996“, „zwischen dem 5. Juni 2009 und dem 5. Juni 2011“ |
| `arbvgHoechststrafe`, `arbvgAntragsErfordernisErfuellt207` | § 207 | „bis zu 20 000 Euro“, „binnen sechs Wochen ab Kenntnis“ |

## Spannungen

* § 183 Abs 2: einfache Mehrheit statt Mehrheit aller Mitglieder (Art 6 Abs 5 Richtlinie 2009/38/EG).
* § 193 mit § 180 Abs 3a: beim Betriebsrat kraft Gesetzes ist ohne Betriebsrat offen, wer entsendet werden kann
  (Anhang I Nr 1 lit b).
* § 180 Abs 3a: ohne Betriebsrat entsendet die Interessenvertretung, nicht die Belegschaft (Art 5 Abs 2 lit a).
* § 201 Abs 1: fünf statt vier Jahre (Anhang I Nr 1 lit f).

## Nicht modelliert

In den Modulköpfen einzeln begründet. Außerdem: die Sonderregeln 2020 (§ 170 Abs 1, Hemmung von Gerichtsfristen) werden
nicht gerechnet, die betroffenen Fälle sind `offen`. Nicht modelliert ist auch die Richtlinie (EU) 2025/2450 (Umsetzung bis 1. Jänner 2028, Anwendung ab 2. Jänner 2029; das Modell folgt dem
geltenden ArbVG).

## Rechtsprechung

Gelesen und eingeordnet: RS0121874, RS0121875 (zur Fassung vor BGBl I 101/2010), RS0134580 bis RS0134582.
Nicht verwendet: RS0051897 (Sozialvergleich), RS0116025 (Lohngleichheit). VwGH und VfGH nicht je Norm abgefragt.

## Prüfungen

* `stellen.py --streng`: 112/112 Absätze, 206/206 Sätze zugeordnet, 0 Fehler, 0 Warnungen.
* `hinweise.py` (neue Module und `--nur-fehler`): 0 Fehler. `zitate.py` je Datei ohne `--offline`: OK.
* `check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`,
  `hash_gate.py`, `kernlogik.py`: alle mit Exit 0. Die neuen Module und die Fragen bauen mit `--wfail`.
* Mutation: erster Lauf 543 Mutanten (4 überlebt); für die nach dem Review geänderten und neuen Definitionen siehe
  „Erledigung“ im Review.

## Offen

* Kein Gate und kein Vollbau (Vorgabe des Auftrags); `verify/ApiIndex.lean` braucht den Vollbau und lief nicht.
* EuGH C-62/99, C-440/00, C-349/01 nicht selbst geladen; C-440/00 nur über RS0121875.

## Gate

Volles Gate am 26. Dezember 2026 auf `f190cab24`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
