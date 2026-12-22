# Review: EStG-Allaussagen §§ 72–82a, 128, 129 (Teil A), 22. 12. 2026

Umfang: `EStG/{AbfuhrHaftung,Arbeitgebererklaerung,Jahresausgleich,LohnkontoEinbehaltung}Allaussagen.lean` und die vier `Fragen/`-Dateien, gegen die Texte in `.ris-cache/`. Kein Build, keine RIS- oder Judikaturabfrage. Keine Rechtsauskunft.

## Klasse 1 (verdrehte Ungleichungen, Rundungsrichtung)

Kein Fund.

## Klasse 2 (sachliche Widersprüche)

- **A1** `JahresausgleichAllaussagen.lean` Z. 11–13 und `Fragen/JahresausgleichAllaussagen.lean`: §§ 72, 73, 74 (`NOR12051440`, `NOR12052255`, `NOR12050395`) tragen „Ende des Bezugszeitraums: bis 31.12.1993“ (§ 127 Abs 1 idF BGBl 818/1993). Kopf und Fragen nennen das nicht, sprechen von „geltender Fassung“, rechnen die Jahre 2026/2027 (`antragRechtzeitigW_beispiel_2026/2027`) und antworten in Ich-Form „Ja, … noch rechtzeitig“. Bezugszeitraum in Kopf, Fragen und Befund nennen, Beispiele als rein rechnerisch kennzeichnen (betrifft auch das Ausgangsmodul).
- **A2** `JahresausgleichAllaussagen.lean` Z. 22/26 gegen Z. 33: „Keine eigene Abfrage“ und „keine Rechtsprechung gelesen“, zugleich „die ersten 10 VwGH-Treffer zu BAO § 108 betreffen Abs 4“. Eines davon stimmt nicht (das Ausgangsmodul: VwGH nicht abgefragt).
- **A3** `AbfuhrHaftungAllaussagen.lean` Z. 27: „die Rechtssätze zu §§ 82 und 82a stehen im Kopf“. Das Ausgangsmodul führt nur RS0030848 und RS0115086 zu § 82; zu § 82a steht dort „0 Treffer“.
- **A4** `Fragen/AbfuhrHaftungAllaussagen.lean`, `frage_haftung_entfaellt_ein_cent_weniger`: „bei einem Cent weniger sagt der Text nicht, dass sie bleibt“. § 82a Abs 1 ordnet die Haftung an („so haftet“), Abs 3 ist die Ausnahme, deren Betrag hier nicht erreicht ist. Das `offen` ist eine Lesart des Ausgangsmoduls; die Antwort muss sie so benennen und Abs 1 erwähnen (oder das Modell ändern).
- **A5** `LohnkontoEinbehaltungAllaussagen.lean`, `berufsverband_gdw`: Docstring „sind … genau dann zu berücksichtigen“. § 77 Abs 3 sagt „können … berücksichtigt werden“: kein Muss.

## Klasse 3 (überzogen, nicht mitbewiesen, Definition als Befund)

- **B1** `ArbeitgebererklaerungAllaussagen.lean` Befunde Z. 22: „der Monat des 18. Geburtstags selbst ist nie gesperrt“. Falsch: `fbpSperre (2028,5) ⟨2010,5,20⟩ true false .ganz (some (2026,8)) false = .gesperrt`, ebenso ohne Familienbeihilfe. `fbpSperre_monat18_frei` verlangt Anspruch und `a ≠ .ganz`. Beim Z-5-Satz derselben Zeile fehlt „ohne neue Erklärung nach Z 5“.
- **B2** `Fragen/ArbeitgebererklaerungAllaussagen.lean`, `frage_zwei_elternteile`: „Legte ich dieselbe Erklärung … auch einem zweiten Arbeitgeber vor, wäre sie unzulässig“ ohne Vorbehalt. Für aufeinanderfolgende Arbeitgeber ist das nach `vorlagen_zulaessig_gdw` nur eine Lesart. Zudem „angewendet“ `vorlagen_neues_paar`, bewiesen wird aber mit `decide` an zwei Listen.
- **B3** `ArbeitgebererklaerungAllaussagen.lean` Befunde: `aenderungWirksamAb_folgejahr` (`rfl`), `monat18_gleicher_monat` (Entfaltung) und die Haftungsobergrenze (`Nat`-Differenz) stehen als Befunde; AGENTS.md lässt Entfaltungen dort nicht als Schlüsselsatz zu.
- **B4** `LohnkontoEinbehaltungAllaussagen.lean`: `aufrollung_abs10_ergibt_kontrollsechstel` und `aufrollung_abs1_ergibt_kontrollsechstel` stellen nur `aufrollung` um, tragen aber allein den Befund „danach … genau auf dem Kontrollsechstel“. Beiden Docstrings fehlt „ausgewiesen“ (die Liste im Kopf nennt nur den ersten). `einbehaltungszeitpunkt_wie_lohnkonto` vergleicht zwei gleiche Datumsausdrücke und steht als Schlüsselsatz in der Modultabelle.
- **B5** `JahresausgleichAllaussagen.lean` Befunde Z. 41–43: „Vorschreibung genau dann, wenn sie niedriger ist“ verschweigt § 72 Abs 5 (bis 100 S keine Festsetzung): `ausgleich 1000 1050 none = .vorschreibung 50`, `festsetzungUnterbleibt 50 = true`.
- **B6** `JahresausgleichAllaussagen.lean`: `zustaendigkeit_arbeitgeber_gdw`, `unterbleibt_bei_veranlagung`, `amtswegig_vorrang_vor_antrag`, `arbeitgeber_vor_veranlagung` entfalten die if-Kette von `zustaendigkeit` und stehen ohne „ausgewiesen“ als Befund. Ebenso `haftbar_machen_faelle` (selbst „Tabelle“) als Schlüsselsatz in der Modultabelle von `AbfuhrHaftungAllaussagen`.

## Klasse 4 (kleinere Unschärfen)

- `JahresausgleichAllaussagen` Befunde Z. 53–54: „Ohne die Beschränkung auf gültige Daten gelten die Sätze nicht“; `antragRechtzeitig_mono` und `offene_ausgaenge_nie_nein` gelten für beliebige Daten.
- `erstattung_antiton`: „desto niedriger“, bewiesen ist nur `b' ≤ b`. `bemessungAbs4_eigenschaften` im Befund: „steigt/sinkt“ ist nur schwach (Klemmung bei 0).
- `antragRechtzeitigW_beispiel_2026`: Docstring nennt `antragRechtzeitig` am 1. und 2. 1. 2029 `false`; bewiesen ist nur der 1. 1.
- `aufrollung_ausnahme_nie_abs10`: Überschrift „eine Ausnahme befreit nie zum Aufrollen nach Abs 10“ ist verdreht formuliert; gemeint: mit Ausnahme nie `nachAbs10`.
- `AbfuhrHaftungAllaussagen` Befund zu `aufteilung_erhaelt_betrag`: beim 20-%-Satz fehlt „ohne Verrechnungsweisung und mit ASVG-Pflichten“.
- `vorjahresbezug_fenster`: „bei Bezügen nicht für das Vorjahr `none`“ und „Ergebnis stets der 15. Februar“ folgen aus den Äquivalenzen nicht vollständig.
- `aenderungWirksamAb_nach`: „Erklärung über eine Änderung“ ohne „der Höhe“ und „bei gleichbleibenden Verhältnissen“ (Z 3).

## Geprüft ohne Befund

Zitate in „…“ stimmen mit §§ 79, 108 BAO, 72, 73, 129 überein. Wochentage (28. 2. 2026, 31. 1. 2027, 15. 11. 2026, 31. 12. 2028), Zahlenbeispiele zu 5/8 %, 80/20, § 77 Abs 4 und die Hypothesen der Hauptsätze (erfüllbar) sind in Ordnung.

## Erledigung

| Fund | Erledigung |
|---|---|
| A1 | behoben: Bezugszeitraum (bis 31. 12. 1993) in beiden Modulköpfen, in den Fragen und in der Befundzeile; spätere Jahre als Rechenbeispiele gekennzeichnet |
| A2 | behoben: eigene Abfrage zu §§ 72 bis 74 und Sichtung zu § 108 BAO getrennt benannt |
| A3 | behoben |
| A4 | behoben: Antwort nennt § 82a Abs 1 und das `offen` als Lesart des Ausgangsmoduls; Definition unverändert |
| A5 | behoben („können“) |
| B1 | behoben: Voraussetzungen ergänzt |
| B2 | behoben: Vorbehalt und „nachgerechnet“ |
| B3 | behoben: als ausgewiesen gekennzeichnet |
| B4 | behoben: ausgewiesen; Modultabelle nennt `neuberechnungAbs4_some_gdw` |
| B5 | behoben: § 72 Abs 5 im Befund |
| B6 | behoben: ausgewiesen; Modultabelle ohne `haftbar_machen_faelle` |
| Klasse 4 | alle Punkte durch Textänderung behoben (Docstrings und Befunde an das Bewiesene angepasst) |
