# Semantisches Review vom 13. Dezember 2026: ArbVG Betriebsratswahl, Allaussagen (§§ 52, 53, 55, 62)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Prüfachse 1 und 2, Meldekriterien) und `AGENTS.md` Abschnitt 3 (Wertungen, Lesarten, Wortlauttreue, Fragen).

## Gegenstand

* `AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean` (neues Modul, nur Sätze und Beispiele über die Definitionen von `ArbVG.Wahlrecht`)
* `AustrianLawLean/Fragen/Betriebsratswahl.lean` (drei Fragen: `frage_kandidatur_sechs_monate`,
  `frage_wahlvorschlag_kandidaten_unterschreiben`, `frage_betriebsrat_ein_mitglied_weg`)
* Gelesen als Grundlage (unverändert): `AustrianLawLean/ArbVG/Wahlrecht.lean` (Kopf mit Wortlaut, alle Definitionen),
  `mitgliederzahl` in `AustrianLawLean/ArbVG/Betriebsrat.lean`, `und`/`oder`/`ofBool` in `AustrianLawLean/Grundlagen/Wertung.lean`,
  `monate_laenge`, `monateUntergrenze`, `monateObergrenze`, `monate_untergrenze_erreicht`, `monate_obergrenze_erreicht` in
  `AustrianLawLean/Grundlagen/Datum.lean`.

## Werkzeuge und Quellen

* **Gebaut:** `lake build AustrianLawLean.ArbVG.WahlrechtAllaussagen AustrianLawLean.Fragen.Betriebsratswahl --wfail` (über
  `tools/begrenzt.sh`, 4G): erfolgreich, keine Warnung.
* **RIS, Gesetz:** ArbVG § 55 (`NOR40123092`), Fassung vom 13. 12. 2026. Abs 4 Satz 2 bis 4 stimmen wörtlich mit dem Kopf von
  `ArbVG.Wahlrecht` überein („mit weniger als 101 Arbeitnehmern … doppelt so vielen wahlberechtigten Arbeitnehmern …“, „nur bis zur
  Hälfte dieser Zahl angerechnet“, „nächstniedrigere ganze Zahl“).
* **RIS, Rechtsprechung:** RS0050976 (OGH 9ObA60/94, 6. 4. 1994, Normen „ArbVG §50 Abs1; ArbVG §68 Abs1“): Wortlaut „Scheidet bei einem
  Betriebsrat mit nur zwei Mitgliedern ein Mitglied aus, wird der Betriebsrat funktionsunfähig.“ stimmt mit dem Zitat überein; ein
  Entscheidungstext ist im RIS nicht abrufbar (Suche nach der Geschäftszahl liefert nur RS0050974 und RS0050976), es bleibt also
  offen, ob der Fall ein Nachrücken von Ersatzmitgliedern ausschloss. RS0120847 (Normen „ArbVG §50; ArbVG §62; ArbVG §120“, zuletzt
  9ObA40/23g, 18. 3. 2024) besteht unter dieser Nummer. Judikatur zu „ArbVG §53“ (Justiz): vier Rechtssätze (RS0121025, RS0050989,
  RS0050980, RS0083151), keiner zum Stichtag der Sechsmonatsfrist; die Lesart in `ArbVG.Wahlrecht` („ein Rechtssatz zum Stichtag der
  Z 2 wurde nicht gefunden“) bleibt damit zutreffend beschrieben.
* **Von Hand nachgerechnet:** 31. 1. → 31. 7. 2026 = 181 Tage; 31. 8. 2026 → 28. 2. 2027 = 181 Tage; 1. 3. → 1. 9. 2027 =
  184 Tage; 1. 7. → 1. 1. = 184 Tage (also sind 181 und 184 die richtigen Schranken für sechs Monate);
  `2 m ≤ u + min w m ⇔ m ≤ u ∧ 2 m ≤ u + w` (Grundlage von `wahlvorschlag_iff`); alle `decide`-Beispiele (20 Arbeitnehmer:
  3 Mitglieder, 6 Unterschriften; 2 + 3 = 5 < 6; Indiz bei 1/0, 2/1, 3/2, 4/3, 4/2, 4/1).

## Gesamturteil

Die Mathematik ist sauber: Keine verdrehte Ungleichung, keine Rundungs- oder `Nat`-Falle. Jeder Satz des Moduls sagt in Worten,
was sein Docstring sagt (Richtungstest bei `unterschriften_mono`, `wahlvorschlag_mono`, `sechsMonate_unter_181`,
`sechsMonate_ab_184`, `sechsMonate_mono_ausschreibung`, `sechsMonate_mono_beginn`, `indiz_ab_drei_mitgliedern` mit
Zahlenbeispielen in beide Richtungen bestanden). Die Abrundung des § 55 Abs 4 Satz 4 wirkt bis 100 Arbeitnehmer tatsächlich nicht
(`2 * m / 2 = m`), der Docstring von `wahlvorschlag_iff` sagt das richtig. Die Lesarten von `ArbVG.Wahlrecht` (Stichtag und
Monatsrechnung der Sechsmonatsfrist, RS0050976 auf § 62 Z 2) sind im Kopf und in `indiz_ja_iff` ausdrücklich weitergegeben.

Schwächen liegen bei den Fragen und bei der Einbindung: Die dritte Frage beantwortet mehr, als ihr Satz beweist, die erste setzt
Tatsachen voraus, die nicht im Sachverhalt stehen, ein Docstring verknüpft Sollzahl und Arbeitnehmerzahl ohne Beweis und unscharf,
und beide Dateien sind nicht in `AustrianLawLean.lean` importiert (das Gate `verify/check_sources.sh` schlägt damit fehl).

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 3, Klasse 4: 4.

## Funde

| Nr. | Klasse | Datei, Deklaration | Kurz |
| --- | --- | --- | --- |
| 2.1 | 2 | `Fragen/Betriebsratswahl.lean`, `frage_betriebsrat_ein_mitglied_weg` | Frage nach dem Ende der Tätigkeitsdauer, Satz zeigt nur das Indiz; Ersatzmitglieder fehlen im Sachverhalt |
| 2.2 | 2 | `ArbVG/WahlrechtAllaussagen.lean`, `indiz_ein_ausscheiden` | Docstring knüpft an Arbeitnehmerzahl („Mindestzahl von 5/10“), Satz spricht nur von der Sollzahl; Lesart nicht markiert |
| 2.3 | 2 | `Fragen/Betriebsratswahl.lean`, `frage_kandidatur_sechs_monate` | Sachverhalt nennt nicht alle Tatsachen und Wertungen, die `beispielKandidat` festlegt |
| 3.1 | 3 | beide Dateien, `AustrianLawLean.lean`, `site/module.md` | Module nicht importiert: `check_sources.sh` schlägt fehl, `lake build AustrianLawLean` prüft sie nicht |
| 3.2 | 3 | `ArbVG/WahlrechtAllaussagen.lean` | Keine Allaussage über `wahlbar` (§ 53), obwohl der Titel §§ 52, 53 nennt |
| 3.3 | 3 | `ArbVG/WahlrechtAllaussagen.lean`, Beispiel nach `sechsMonate_mono_beginn` | Obere Schranke 184 nur auf einer Seite belegt (kein 183-Tage-Gegenbeispiel) |
| 4.1 | 4 | `ArbVG/WahlrechtAllaussagen.lean`, `le_iff_toTag`, `jahr_plusMonate`, `oder_eq_ja`, `oder_eq_nein` | Allgemeine Hilfssätze im ArbVG-Namensraum, `le_iff_toTag` doppelt |
| 4.2 | 4 | `ArbVG/WahlrechtAllaussagen.lean`, `unterschriften_mono`, `wahlvorschlag_mono` | Überflüssige Hypothesen; Docstring von `wahlvorschlag_mono` ohne Bereich |
| 4.3 | 4 | `Fragen/Betriebsratswahl.lean`, `frage_betriebsrat_ein_mitglied_weg` | Antwort beginnt nicht mit Ja/Nein/Offen |
| 4.4 | 4 | `ArbVG/WahlrechtAllaussagen.lean`, Kopf und `sechsMonate_unter_181` | Kleine Unschärfen in der Prosa |

### Klasse 2: Prosa sagt mehr als der Satz

**2.1 `frage_betriebsrat_ein_mitglied_weg` (Fragen/Betriebsratswahl.lean, Zeilen 38 bis 46).** Die Frage lautet „Ist er jetzt
funktionsunfähig, sodass seine Tätigkeitsdauer endet?“, die Antwort „Bei zwei Mitgliedern ja“. Der Satz beweist nur
`funktionsunfaehigkeitsIndiz 2 1 = ja` (und die Werte bei vier Mitgliedern); über `endetVorzeitig` oder `taetigkeitEndet` sagt er
nichts. Der zweite Teil der Doppelfrage ist also nicht mitbewiesen.
Zweitens fehlt im Sachverhalt, dass kein Ersatzmitglied nachrückt. `ArbVG.Wahlrecht` definiert `verbleibend` ausdrücklich als Zahl
„nach einem etwaigen Nachrücken (§ 64, nicht modelliert)“. „Eines ist ausgetreten“ mit nachrückendem Ersatzmitglied heißt im Modell
`funktionsunfaehigkeitsIndiz 2 2 = offen` (`zwei_mitglieder_eines_weg`), nicht `ja`. Der Leser der Frage erfährt das nicht; ob der
Fall des RS0050976 ohne Ersatzmitglied lag, lässt sich im RIS nicht nachlesen (kein Entscheidungstext abrufbar).
*Vorschlag:* Sachverhalt um „kein Ersatzmitglied rückt nach“ ergänzen und einen Teil aufnehmen, der das Ende der Tätigkeitsdauer
zeigt, etwa für alle übrigen Gründe `g`:
`endetVorzeitig { g with funktionsunfaehig := funktionsunfaehigkeitsIndiz 2 1 } = ja` (folgt aus `endetVorzeitig_ja_iff`), mit dem
Hinweis, dass auch dieser Schritt an der Lesart „funktionsunfähig = dauernd funktionsunfähig“ hängt.

**2.2 `indiz_ein_ausscheiden` (WahlrechtAllaussagen.lean, Zeilen 332 bis 338).** Der Docstring sagt: „Ein Betriebsrat mit der
Mindestzahl von 5 Arbeitnehmern (ein Mitglied) oder 10 Arbeitnehmern (zwei Mitglieder) ist also nach dem Ausscheiden eines Mitglieds
funktionsunfähig“. Der Satz `funktionsunfaehigkeitsIndiz soll (soll - 1) = ja ↔ soll ≤ 2` (mit `1 ≤ soll`) spricht nur von der
Sollzahl; `mitgliederzahl` und die Zahl der Arbeitnehmer kommen nicht vor. „Mindestzahl von 5 bzw. 10 Arbeitnehmern“ lässt außerdem
lesen, es gehe nur um genau 5 oder 10 Arbeitnehmer; nach § 50 Abs 1 (und `mitgliederzahl`) betrifft es Betriebe mit 5 bis 9 (ein
Mitglied) und 10 bis 19 Arbeitnehmern (zwei Mitglieder). Und „ist funktionsunfähig“ steht ohne Einschränkung, obwohl das Ergebnis bei
zwei Mitgliedern nur das Indiz nach der **Lesart** zu RS0050976 ist (der Kopf und `indiz_ja_iff` markieren sie, dieser Docstring
nicht).
*Vorschlag:* „Bei einer Sollzahl von 1 (Betriebe mit 5 bis 9 Arbeitnehmern) oder 2 (10 bis 19 Arbeitnehmer, nach der Lesart zu
RS0050976) ist das Indiz nach dem Ausscheiden eines Mitglieds `ja`, ab 3 Sollmitgliedern `offen`.“ Wer die Arbeitnehmerzahl behalten
will, beweist dazu `∀ n, 5 ≤ n → n < 20 → funktionsunfaehigkeitsIndiz (mitgliederzahl n) (mitgliederzahl n - 1) = ja`.

**2.3 `frage_kandidatur_sechs_monate` (Fragen/Betriebsratswahl.lean, Zeilen 14 bis 24).** Der Sachverhalt nennt Beschäftigungsbeginn,
Alter und „kein Angehöriger des Inhabers“. Der Satz rechnet mit `beispielKandidat`, der zusätzlich `arbeitnehmer := ja`,
`angehoerigerEinesOrganmitglieds := false`, `heimarbeiter := false` und die Wertung `neuerrichtetOderSaisonbetrieb := nein` festlegt.
Nur die letzte erscheint, und zwar in der Antwort („der Betrieb ist weder neuerrichtet noch ein Saisonbetrieb“), nicht in der Frage;
Heimarbeit (§ 53 Abs 3 Z 3) und Organmitglieder (Z 2) fehlen ganz. Der Kopf der Fragen-Datei verspricht aber: „was dem Modell als
Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage“. Gegenbeispiel: Ist die Person Heimarbeiter, ist sie an beiden
Tagen nicht wählbar (`wahlbar_nahe_angehoerige`), die Antwort „ja am 31. Juli“ stimmt dann nicht.
Daneben verkürzt „Kürzer als 181 Tage reicht für niemanden, 184 Tage genügen immer“ die Voraussetzungen der zitierten Sätze
(gültige Daten ab 2000, Lesart der Monatsrechnung); „nach dem Modell“ steht nur am Anfang der Antwort.
*Vorschlag:* Sachverhalt: „… Arbeitnehmerin, keine Heimarbeiterin, mit niemandem aus Inhaberfamilie oder Geschäftsführung verwandt;
der Betrieb ist nicht neu und kein Saisonbetrieb.“

### Klasse 3: fehlende Beispiele, Grenzen, Einbindung

**3.1 Nicht eingebunden.** Weder `AustrianLawLean.ArbVG.WahlrechtAllaussagen` noch `AustrianLawLean.Fragen.Betriebsratswahl` steht in
`AustrianLawLean.lean`. `verify/check_sources.sh` (Punkt 1, Zeilen 3 bis 32) meldet dann „nicht in AustrianLawLean.lean importiert“
und bricht ab; `lake build AustrianLawLean --wfail` und `verify/Axioms.lean` prüfen beide Dateien nicht, und die Namen in den
Docstrings der Fragen kann `verify/check_links.sh` nicht gegen die API auflösen. `site/module.md` nennt nur `ArbVG/Wahlrecht.lean`.
*Vorschlag:* beide Importe in `AustrianLawLean.lean` (bei den ArbVG- bzw. Fragen-Importen), Zeile oder Spalte in `site/module.md`,
danach das ganze Gate.

**3.2 Keine Allaussage über `wahlbar`.** Titel und Kopf versprechen Allaussagen zu §§ 52, 53, für § 53 gibt es aber nur Sätze über
`sechsMonateBeschaeftigt`; `wahlbar` selbst ist weiter nur an Einzelwerten geprüft (`wahlbar_grenzen_alter` mit 17/18,
`wahlbar_nahe_angehoerige` an `beispielKandidat`). Gerade Frage 2.3 lebt davon, dass die übrigen Merkmale nichts verderben.
*Vorschlag (alle für jeden `k : Kandidat`):*
`k.alterAmTagDerAusschreibung < 18 → wahlbar k = nein`;
`k.angehoerigerDesBetriebsinhabers = true ∨ k.angehoerigerEinesOrganmitglieds = true ∨ k.heimarbeiter = true → wahlbar k = nein`;
`sechsMonateBeschaeftigt k = false → k.neuerrichtetOderSaisonbetrieb = nein → wahlbar k = nein`;
und positiv: ab 18, kein Ausschlussgrund, `sechsMonateBeschaeftigt k = true` → `wahlbar k = k.arbeitnehmer` (Gegenstück zu
`aktiv_ab_sechzehn`), dazu die Abs-5-Variante mit `neuerrichtetOderSaisonbetrieb = ja`.

**3.3 Schranke 184 nur einseitig belegt.** Das Beispiel nach `sechsMonate_mono_beginn` zeigt die untere Schranke beidseitig
(31. 1. → 30. 7. nein, 31. 7. ja), die obere nur mit „1. März → 1. September (184 Tage): ja“. Dass 183 Tage dort nicht reichen,
belegt kein Beispiel des Moduls (die Schärfe steht nur in `Grundlagen.Datum.monate_obergrenze_erreicht`).
*Vorschlag:* `sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2027, 3, 1⟩, ausschreibung := ⟨2027, 8, 31⟩ } = false`
(183 Tage) ins Beispiel aufnehmen.

### Klasse 4: Stil

**4.1 Hilfssätze am falschen Ort.** `le_iff_toTag` gibt es mit derselben Aussage schon als `Pflichtschablone.le_iff_toTag`
(`Grundlagen/Pflichtschablone.lean`, Zeile 634); `jahr_plusMonate`, `oder_eq_ja` und `oder_eq_nein` sind allgemeine Aussagen über
`Datum` bzw. `Wertung`. Sie gehören nach `Grundlagen.Datum` bzw. `Grundlagen.Wertung`, damit sie nicht in jedem Fachmodul neu
entstehen.

**4.2 Überflüssige Hypothesen.** In `unterschriften_mono` folgen `hu` und `hv` aus `unterschriften_doppelte_mitgliederzahl`; die
Aussage wäre als `2 * mitgliederzahl n ≤ 2 * mitgliederzahl m` bzw. mit `Option`-Vergleich ohne sie klarer. `wahlvorschlag_mono`
braucht `h1`, `h2` nicht (außerhalb von 5 bis 100 ist der Wert `none`, die Hypothese `h` also unerfüllbar); sein Docstring nennt den
Bereich nicht. Der Docstring ist richtig, der Satz nur enger als nötig.

**4.3 Antwortbeginn.** Die Antwort von `frage_betriebsrat_ein_mitglied_weg` beginnt mit „Bei zwei Mitgliedern ja, bei vier offen“
statt mit Ja/Nein/Offen. Vorschlag: „Ja bei zwei Mitgliedern (nach der Lesart zu RS0050976), offen bei vier.“

**4.4 Kleine Prosa-Unschärfen.**
* Kopf, Spiegelstrich zu § 55: die Beschreibung von `wahlvorschlag_iff` nennt den Bereich „5 bis 100 Arbeitnehmer“ nicht (der
  Docstring des Satzes tut es).
* `sechsMonate_unter_181`: „181 Tage kommen bei einem Beginn am 31. Jänner bis 31. Juli vor“ lässt sich als „Beginn zwischen 31. Jänner
  und 31. Juli“ lesen; gemeint ist der Zeitraum 31. Jänner bis 31. Juli 2026. Besser: „etwa vom 31. Jänner bis 31. Juli 2026“.

## Ohne Befund geprüft

* `aktiv_unter_sechzehn`, `aktiv_nicht_am_wahltag`, `aktiv_nicht_am_stichtag`, `aktiv_ab_sechzehn`: ∀ im Docstring, ∀ im Satz;
  „feststehend schlägt offen“ folgt aus `und nein _ = nein`; Grenzen 15/16 im Beispiel beidseitig.
* `unterschriften_doppelte_mitgliederzahl`, `unterschriften_none_iff`: Bereich 2 bis 8 und `none` außerhalb 5 bis 100 stimmen mit
  `mitgliederzahl` und § 55 Abs 4 Satz 2 überein.
* `wahlvorschlag_iff`, `wahlvorschlag_wahlwerber_allein`, `wahlvorschlag_wahlwerber_deckel`: entsprechen dem Wortlaut („nur bis zur
  Hälfte dieser Zahl angerechnet“); Gegenbeispiele 20/2/4 und 20/0/10 nachgerechnet.
* `sechsMonate_iff_tage`, `sechsMonate_unter_181`, `sechsMonate_ab_184`, `sechsMonate_mono_ausschreibung`, `sechsMonate_mono_beginn`:
  Richtungen und Voraussetzungen (gültige Daten ab 2000) stehen im Docstring; Lesart im Kopf weitergegeben.
* `endetVorzeitig_ja_iff`, `endetVorzeitig_nein_iff`: als Rechenregel der Kleene-Verknüpfung ausgewiesen; stimmt mit „taxativ“
  (RS0120847) zusammen, weil die Zahl der Arbeitnehmer nicht eingeht.
* `indiz_ja_iff`, `indiz_sonst_offen`, `indiz_ab_drei_mitgliedern`: stimmen mit „unter die Hälfte“ (§ 62 Z 2) überein (4 Soll, 2
  verbleibend: `offen`; 1 verbleibend: `ja`); nie `nein` wegen „insbesondere“; Lesart in `indiz_ja_iff` markiert.
* `frage_wahlvorschlag_kandidaten_unterschreiben`: „Nein, nicht allein“ und „drei weitere Unterstützer“ sind richtig
  (`wahlvorschlagGueltig 20 0 3 = some false`, `20 3 3 = some true`; `wahlvorschlag_iff` verlangt mindestens drei Nicht-Wahlwerber).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Frage umformuliert: Sachverhalt nennt „kein Ersatzmitglied“, Antwort sagt ausdrücklich, dass der Satz nur das Indiz des § 62 Z 2 prüft, nicht das Ende der Tätigkeitsdauer. |
| 2.2 | Docstring von `indiz_ein_ausscheiden` auf Sollzahl bezogen, Lesart genannt, 5 bis 9 bzw. 10 bis 19 Arbeitnehmer über `mitgliederzahl`. |
| 2.3 | Sachverhalt der ersten Frage nennt Arbeitnehmer, keinen Heimarbeiter, keinen Angehörigen, nicht neuerrichtet/Saisonbetrieb. |
| 3.1 | Einbindung im Integrationscommit (`AustrianLawLean.lean`, `site/module.md`, `site/build.py`). |
| 3.2 | Neu: `wahlbar_unter_achtzehn`, `wahlbar_ausgeschlossen` mit Beispiel. |
| 3.3 | Neu: Beispiel mit 183 Tagen (`false`). |
| 4.1 | Eigenes `le_iff_toTag` entfernt, `Pflichtschablone.Pflicht.le_iff_toTag` verwendet; die kleinen Hilfssätze bleiben im Modul (kein Eingriff in `Grundlagen`). |
| 4.2 | Hypothesen von `unterschriften_mono` bleiben (sie sind Teil der Aussage über 5 bis 100 Arbeitnehmer); Bereich im Docstring von `wahlvorschlag_mono` ergänzt. |
| 4.3 | Antwort beginnt jetzt mit „Ja“. |
| 4.4 | Bereich im Kopf ergänzt, Docstring von `sechsMonate_unter_181` eindeutig gefasst. |
