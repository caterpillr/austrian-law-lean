# Bericht: HeizKG Paket 2 (§§ 16 bis 19, 21 bis 23, 24a bis 30, Art. 9, Art. 10 § 2, Art. 32), 22. 12. 2026

Branch `heizkg-2`. Vier neue Module in `AustrianLawLean/HeizKG/` (`Uebergang`, `AbrechnungInfo`, `Ausgleich`, `Verfahren`); `Abrechnung`, `Aufteilung`, `Verhaeltnis`, `Erfassung`, `Ausstattung`, `Begriffe`, `Fragen/Heizkosten` und `Faelle/Heizkostenabrechnung` geändert.

## Ergebnis

Mit diesem Paket hat jede Stelle der Module des HeizKG eine Zuordnung: `tools/stellen.py --streng` für `HeizKG/*.lean`: 143/143 Absätze, 302/302 Sätze, 0 Fehler, 0 Warnungen (im ganzen Projekt ebenfalls 0/0). `stand/HeizKG-10007277.json` ist ergänzt (`tools/integrieren.py --eintraege`, `tools/ris.py stand --hash-nachtragen`: 15 neu, 23 unverändert, 0 abweichend; §§ 26 bis 28 ohne Normtext mit `notiz`; § 0 meldet wie bisher ‚nicht gefunden‘). Vorfassungen der §§ 16, 17, 18, 21, 22, 23, 24a, 25 stehen als `historisch`, `notiz` bei §§ 16, 17, 19, 21, 22, 23 ist berichtigt. Judikatur-Einträge für §§ 21 und 25 sind ergänzt.

| Modul | §§ | gerechnet | nur zitiert (`@nicht-modelliert`) |
|---|---|---|---|
| `Uebergang` | 26 bis 30, Art. 9, 10 § 2, 32 | § 29 Abs 1 bis 10 als Regime je Periode, Art. 9 Z 9 und 11, Art. 32 Z 14 | §§ 26 bis 28, 29a, 30 (RIS-Vermerke, Vollziehung); § 29 Abs 3 Satz 2 (Grundbuch), Abs 6 (in `Aufteilung`); übrige Ziffern und Absätze der Artikel (andere Gesetze oder Zuordnung im Dokument nicht genannt) |
| `AbrechnungInfo` | 17 Abs 4 und 5, 18, 19, 24b, 3 Abs 2 Z 2 | Häufigkeit der Informationen, Pflichtangaben je Fassung, Empfänger, Kosten, Belege, Gleichgestellte | § 3 Abs 2 Z 1 (vereinbarte Preise), § 19 Abs 3 Satz 5 und 6 (RIS-Anmerkung) |
| `Ausgleich` | 21 Abs 1 und 2, 22 Abs 1 und 2, 23 | Vorschreibung, Berichtigungsfristen, Zwischenermittlung, Zuordnung | RIS-Anmerkungen |
| `Verfahren` | 24a, 25 | Zusatzheizung, Zuständigkeit, Antragsberechtigte, Beiziehung, Parteistellung, Hemmung, Säumnis | § 25 Abs 2 Satz 2 (Verweis ins MRG), Abs 5 und 6 (Verordnungsermächtigungen) |
| `Abrechnung` | 16, 17 Abs 1 bis 3, 19 Abs 3, 20, 21 Abs 3 bis 6, 22 Abs 3, 23 Abs 5, 24 | Periode, Ablesefenster, Rechtzeitigkeit, Abgrenzung, Fristen auf freien Tagen, Zinsen, Ausschlussfrist mit Hemmung | |
| `Aufteilung` (Tags neu) | 3, 12, 13 | dazu `flaechenSchluessel` (§ 13 Abs 1 Z 3) | § 3 Abs 3 und 4 (Verweis auf § 29) |

Kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug.` oder `implemented_by`.

## Brücken zu vorhandenen Modulen

* `Ausgleich.zwischenermittlung_bei_wechsel` zu `WechselGrundbuch.regelnBeiWechsel` (§ 14 Abs 3).
* `Abrechnung` und `Aufteilung`, `Erfassung`, `Begriffe` fragen `Uebergang` nach dem zeitlichen Regime; `Abrechnung.nachforderungInFrist` nimmt die Hemmung nach § 25 Abs 4 als Eingabe.
* `Abrechnung` rechnet Fristen über `Grundlagen.Fristende` (`Regel.zivilrecht`).
* Zu MRG §§ 37 ff besteht keine Brücke.

## Geänderte Ergebnisse

| Modul / Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| `Faelle/Heizkostenabrechnung`, `einwendung_frist` | Fristende 15. 1. 2028 (Samstag); am 16. 1. 2028 genehmigt | Fristende 17. 1. 2028; am 17. 1. nicht, am 18. 1. genehmigt | § 24 HeizKG, § 903 ABGB, Art 5 EuFrÜb |
| `Fragen`, `frage_standard_aufteilung` (Beispiel Altperiode 2020 statt 2021) | ‚Ja, 70 vH‘ ohne Vorbehalt | nur für Perioden ab 31. 12. 2021 ohne Ausspruch | § 29 Abs 10, § 5 Abs 2 |
| `Fragen`, `frage_neunzig_prozent` | ‚Wohnungseigentümer und Hausverwaltung‘ | ‚Abnehmer und Abgeber‘; ab 2025, mit Vorbehalt Arbeitspreis | § 13 Abs 1, § 10 Abs 2 |
| `Aufteilung.verbrauchsprozent`, mit Ausspruch | 70 bzw. 90 (kein Ausspruchsparameter) | 0 | § 5 Abs 2 |
| `verbrauchsprozent`, `trennungsprozent`, Periode vor 31. 12. 2021 | heutiger Standard, ohne Periodenende | Periodenende nötig; vor 5. 6. 2021 beendet: letzte Grundsätze (vor 1994: § 29 Abs 3), sonst `none`; offen (Ende ab 5. 6. 2021): nur gleiches Ergebnis, sonst `none` | § 29 Abs 3, 10 |
| `verbrauchsprozent`, Versorgung nach § 4 Abs 2 mit Arbeitspreis | Obergrenze 85 | Obergrenze 100; der Satz gilt nur dem Arbeitspreis (`aufteilungArbeitspreis`) | § 10 Abs 2, § 12 |
| `jedenfallsUnwirtschaftlich`, Entscheidung vor 5. 6. 2021 | ja/nein | `none` | § 5 Abs 4, § 29 Abs 1e |
| `periodeZulaessig` | Monatszahl und Bool | Daten und Wertung; ältere Perioden ohne Grenze von 16 Monaten, übergreifende offen | § 16 Abs 1, § 29 |
| `abrechnungsfrist`, `rechtzeitig`, `rueckzahlungBis`, `nachzahlungBis`, `nachforderungInFrist`, `genehmigung` | Fristende auch an freien Tagen | rückt auf den nächsten Werktag (etwa 30. 6. 2029, Samstag, auf 2. 7.) | § 903 ABGB, Art 5 EuFrÜb |
| `nachforderungInFrist` vor Periodenende | `false` | offen | § 21 Abs 6 |
| `rechtzeitig` am letzten Periodentag oder davor | `true` | `offen` | § 17 Abs 1 |
| `nachforderungInFrist` am letzten Periodentag | `true` | `offen` | § 21 Abs 6 |
| `Erfassung.trennverfahren`, `anteilPruefen`, Periode mit Beginn vor 1. 10. 1992 | ‚altes Recht‘ | ‚Übergang offen‘ | § 29 Abs 2 |
| `Ausstattung.unwirtschaftlich`, Entscheidung vor 5. 6. 2021 und Messkosten über Energiekosten | `.ja` | sonstige Wertung | § 5 Abs 4 |
| Fristen und `genehmigung`, deren Ende am Karfreitag hängt | Ja oder Nein | `offen` | § 903 ABGB, Art 5 EuFrÜb |
| `genehmigung` ohne wirksame Einwendung vor Fristablauf | `.genehmigt` | `.nochOffen` (Stichtag ist Eingabe) | § 24 |
| `Abrechnung.istAdressat`, `Fragen`, `frage_verwalter`: Wohnungseigentümer gegen die Hausverwaltung | nein | ja (Antrag direkt bei Gericht) | § 20 Abs 3 WEG 2002, OGH 5 Ob 39/18y, RS0132061 |
| `Verhaeltnis.kostenregime` im Altfall ohne Vereinbarung | HeizKG | Regime des Rechtsverhältnisses, offen bleibt offen | § 29 Abs 7 |

## Die Liste ‚Vorhandene Module, die etwas nicht beachten‘ aus Paket 1

| Punkt | Erledigung |
|---|---|
| `verbrauchsprozent`/`aufteilung` und ‚Der Rahmen hält immer‘: Ausspruch ‚zur Gänze‘ | Ausspruch ist Eingabe, ergibt 0; der Satz gilt für neue Perioden ohne Ausspruch |
| `verbrauchsprozent`, `trennungsprozent` ohne Periodenbeginn | Periodenbeginn ist Eingabe |
| `Vereinbarung`: Voreinstellungen `true` | entfernt |
| `jedenfallsUnwirtschaftlich` ohne Zeitpunkt | Entscheidungstag ist Eingabe |
| keine Eingabe für § 4 Abs 2 in `Aufteilung` | `arbeitspreisFall` (§ 10 Abs 2) |
| `Faelle`: falscher Satz zu § 10 Abs 1 | berichtigt (§ 9 verlangt die Trennung) |
| `frage_standard_aufteilung` | Vorbehalte, siehe Tabelle oben |
| `frage_neunzig_prozent` | Abnehmer und Abgeber |
| § 29 Abs 7 in `Aufteilung`, `Abrechnung`, `Verhaeltnis` | gerechnet in `Uebergang.geltungNachAbs7`; `Verhaeltnis.kostenregime` nimmt das Ergebnis. `Aufteilung` und `Abrechnung` fragen die Geltung nicht selbst |
| `Abrechnung` ohne Zeitpunkt | Regime aus `Uebergang`; wo die Vorfassung inhaltlich gleich ist, rechnet die Funktion ohne Weiche (verglichen mit dem Stand 1. 6. 2021: §§ 17 Abs 1 und 2, 21 Abs 3 bis 6, 22, 23 alter Abs 2) |

## Rechtsprechung

RIS Justiz; zu § 25 sind zehn Rechtssätze im Modulkopf von `Verfahren` im Wortlaut zitiert (RS0111294, RS0134298, RS0132061, RS0117385, RS0116552, RS0118538, RS0113451, RS0062932, RS0125916, RS0116551), zu §§ 16 bis 24 die bisherigen (RS0107091, RS0111294, RS0111295). §§ 26 bis 30: je 0 Treffer. Art. 9, 10 § 2, 32: nicht abgefragt. VwGH und VfGH nicht abgefragt. Die Rechtssätze stammen überwiegend aus der Zeit früherer Fassungen.

## Spannungen

Keine formale Spannung. Wortlautfragen in den Modulköpfen, unter anderem:

* § 29 Abs 10 gegen Abs 1e (Perioden zwischen 5. 6. und 31. 12. 2021).
* § 29 Abs 3 und 4 knüpfen nur an das Periodenende an; Abs 7 sagt nicht, ob eine Periode 1993/94 erfasst ist.
* § 18 Abs 1 Z 1b: Reichweite der Einschränkung auf Fernwärme über 20 MW (offen).
* § 18 Abs 4 gegen Abs 5 (Kosten aufteilbar, Information kostenfrei); § 17 Abs 4 gegen Abs 5 (Häufigkeit).
* § 23 Abs 5 Satz 3: Wer trägt den Verbrauch, wenn der Wechsel nicht in der Vorperiode lag (`none`).
* § 22 Abs 1: vier Wochen ab rechnerischem oder verlängertem Fristende.
* § 25: RS0116552 gegen die Z 8a der geltenden Fassung (Alter des Rechtssatzes nicht nachgeprüft); Folge einer unvollständigen Ladung (Abs 7).

## Annahmen, die eine Gegenprüfung verdienen

* Kundmachungstag ist der Tag vor dem Inkrafttretensdatum des RIS.
* Informationspflichten in neuer Fassung für Perioden ab 5. 6. 2021; § 18 Abs 1 Z 6 und Abs 1a nach dem Tag der Übersendung.
* § 21 Abs 4: Bezugsgröße der 10 vH sind die Vorauszahlungen (wie bisher, Issue #61).
* § 25 in geltender Fassung für ab 5. 6. 2021 anhängige Verfahren; Antragsrecht des Abgebers auch bei Z 9.
* § 21 Abs 3 bis 6, § 22: Fristende nach § 903 ABGB, weil Handlungsfristen.

## Mutationstest (`tools/mutiere.py`, `-j 1`)

Erster Lauf über die neuen und geänderten Module:

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Uebergang` | 187 | 176 | 175 | 1 | 11 |
| `AbrechnungInfo` | 164 | 152 | 134 | 18 | 12 |
| `Ausgleich` | 85 | 62 | 58 | 4 | 23 |
| `Verfahren` | 109 | 101 | 101 | 0 | 8 |
| `Abrechnung` | 150 | 132 | 120 | 12 | 18 |
| `Aufteilung` | 98 | 92 | 75 | 17 | 6 |
| `Verhaeltnis` | 2 | 1 | 1 | 0 | 1 |
| `Ausstattung` | 125 | 113 | 109 | 4 | 12 |
| `Erfassung` | 98 | 87 | 83 | 4 | 11 |
| Summe | 1018 | 916 | 856 | 60 | 102 |

* 49 Überlebende sind durch neue Grenzfälle getötet (Nachlauf der betroffenen Definitionen in `fix/`: nur noch die drei gleichwertigen unten).
* Elf sind gleichwertig: `abstand` mit `<` statt `≤` und mit vertauschten Operanden; der Rahmen des `arbeitspreisFall` in der Untergrenze (für beide Werte gleich); vier vertauschte Operanden symmetrischer Verknüpfungen in `Ausstattung`, zwei in `Erfassung`; dort zwei vertauschte Periodengrenzen, die für Beginn vor Ende dasselbe Ergebnis geben.
* Sätze ohne brechenden Mutanten: `altvertrag_unerheblich` und die Definition `zinsbeginn` (ohne gültigen Mutanten) werden von je einem Mutanten von Hand gebrochen. `sum_zipWith_add_le` ist ein Hilfslemma; `standard_im_rahmen` und drei ältere Sätze in `Verhaeltnis` sind allgemeine Eigenschaften, die die Werkzeug-Mutanten nicht brechen.

**Nach der Behebung der Review-Befunde** (geänderte Definitionen, `-j 1`): 240 gültige Mutanten, 234 getötet, 6 gleichwertig.

| Modul | gültig | getötet |
|---|---|---|
| `Uebergang` | 57 | 57 |
| `Aufteilung` | 11 | 10 |
| `Erfassung` | 6 | 6 |
| `Abrechnung` | 49 | 44 |
| `AbrechnungInfo` | 65 | 65 |
| `Ausgleich` | 7 | 7 |
| `Verfahren` | 45 | 45 |

## Prüfungen

`lake build` der geänderten und neuen Module; `tools/zitate.py` je Modul (zwei Meldungen in `Abrechnung`, Zitate aus den Erläuterungen, schon vorher vorhanden); `verify/check_sources.sh --ohne-tests`, `verify/zitate_gate.py`, `verify/test_ris.py`, `verify/test_gesetze.py`, `verify/test_rechtsprechung.py`, `verify/hash_gate.py`, `verify/kernlogik.py` (0 harte Verstöße) ohne Fehler; `tools/hinweise.py`: 0 Fehler, im Paket ein Hinweis (`Verfahren.zusatzheizung_beispiele`: `some false` ist der geregelte Fall ‚allein wegen der Zusatzheizung‘, `none` der ungeregelte).

Der Bestand für `Aufteilung.lean` in `verify/bool_defaults.json` ist von 3 auf 0 gesenkt. `verify/zitate_gate.py` meldet eine mögliche Senkung seines Bestands.

Nach der Behebung zusätzlich: `tools/stellen.py --streng` und `tools/module_erzeugen.py --pruefen` ohne Fehler.

## Nicht geprüft und offen

* Beim Schreiben ohne Gate, Vollbau und Linkprüfung (laut Auftrag); das Gate steht am Ende.
* `PLAN.md`, `CORRECTIONS.md` unverändert.

## Gate

Volles Gate am 22. 12. 2026 auf a2578a7d (main bis 8036526d eingemischt): alle 18 Prüfungen grün, samt Negativkontrollen.
