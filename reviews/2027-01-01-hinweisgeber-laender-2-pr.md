# Semantische Prüfung (zweiter Durchgang): Hinweisgeberschutz Niederösterreich und Vorarlberg (1. 1. 2027)

Gelesen: beide Gesetzestexte (RIS), dann nur Fragen und Signaturen mit eigenen Antworten, danach `NOeHSchG/Hinweisgeber.lean`,
`VbgHSchG/Hinweisgeber.lean`, `Fragen/HinweisgeberLaender2.lean`, Prüfblatt, Übersichtszeilen und das erste Review. Ohne Build; die
Ergebnisse unten sind am Code abgelesen. Klassen nach `.agents/skills/semantische-pruefung/SKILL.md`.

Zum Datum: „Fassung 1. Jänner 2027“ ist der Abfragestichtag. NÖ gilt seit 4. 11. 2022 (§ 22 zuletzt geändert mit 30. 6. 2023,
Abs 1 und 2 gleich), Vorarlberg seit 14. 6. 2022. Keine neue Fassung, kein erstmaliges Inkrafttreten, keine Übergangsregel für alte
Meldungen. Die Module sagen das richtig.

## Klasse 2: Widersprüche

1. **`NOeHSchG.identitaetOffenlegbar`: offene Zustimmung ergibt `nein`.** `match zustimmung` behandelt `.offen` wie `.nein`.
   Gegenbeispiel: `identitaetOffenlegbar .offen .nein .ja .ja = .nein`. Ist die Zustimmung erteilt, darf nach § 6 Abs 1 offengelegt
   werden; solange das offen ist, ist es kein sicheres Nein. Fix: drei Zweige (`.ja => .ja`, `.nein =>` wie bisher, `.offen => .offen`)
   und im Satz `noe_identitaet_offenlegbar` den Fall `.offen .nein .ja .ja = .offen` ergänzen.
2. **`NOeHSchG`, Dateikopf, „Lesart (§ 6 Abs 2)“: „Ein Ergebnis ist nie `ja`“.** Mit Zustimmung liefert die Funktion `ja`
   (`noe_identitaet_offenlegbar`, letzter Fall). Fix: „Ohne ausdrückliche Zustimmung ist das Ergebnis nie `ja`; …“. Der Halbsatz
   „eine einzelne Wertung für beide fehlt im Text“ ist unverständlich (streichen). Im Docstring steht „das Ermessen der Behörde“;
   § 6 nennt keines.
3. **Rechtsprechung: „keine Treffer“ stimmt nicht** (Kopf beider Module, Prüfblatt Abschnitt 3, PR-Text). Wiederholt am 1. 1. 2027
   mit `judikatur --suchworte`: „Hinweisgeber“ Justiz (Rechtssätze) 1 Treffer (RS0133423, StPO § 43), Lvwg 3 Treffer;
   „Hinweisgeberschutzgesetz“ Lvwg 1 Treffer (LVwG NÖ LVwG-AV-1193/002-2025, Vollstreckungssache, die Partei beruft sich auf
   Hinweisgeberschutz), Justiz Entscheidungstexte 1 Treffer (OLG Graz 7 Ra 39/25x, nennt das Wiener Gesetz). Keiner der gesichteten
   Anlässe legt NÖ oder Vorarlberger Recht aus (die irrelevanten Treffer nur nach Titel und Normen beurteilt). Das gezielte
   `judikatur "Hinweisgeber"` ohne `--suchworte` sucht nach einer *Norm* und ergibt deshalb 0; vermutlich kam die Angabe daher.
   Fix: Abfragen mit `--suchworte` wiederholen und Treffer samt Grund der Nichtverwertung eintragen.

## Klasse 3: überzogen oder unvollständig

4. **`NOeHSchG.offenlegungNachFrist`: feststehende Nichtschutzwürdigkeit ergibt `offen`.** Im Zweig `none` wird `schutzwuerdig`
   nicht gelesen: `offenlegungNachFrist .nein none tag .nein = .offen`, obwohl § 8 den Schutz nur „unter der Voraussetzung ihrer
   Schutzwürdigkeit“ gibt. Fix: `| none => Wertung.und schutzwuerdig .offen`, ebenso im Zweig `!zaehlbar tag`; Satz
   `… .nein none … = .nein`.
5. **`VbgHSchG.strafbar`: `@key 20001698/p21/abs1` ohne Modell.** Die Funktion ist `vollendet ∨ versucht`; die fünf Tatbestände
   (lit a bis e, samt „wissentlich“ und „als meldeberechtigte Person“) kommen nicht vor. NÖ führt die Ziffern des § 17 richtig als
   nicht modelliert. Fix: `@nicht-modelliert 20001698/p21/abs1: Tatbestände lit a bis e als Sammelwertung` und nur `abs2` taggen.
   Docstring „`ja`, wenn der Versuch strafbar ist“ zu „`versucht`: ein Versuch liegt vor“.
6. **`Fragen.frage_vbg_anspruch`: unbedingtes „Nein“.** § 17 gilt nur für das Verbot des § 16 (Organe von Land, Gemeinden usw. in
   Landesangelegenheiten). Die Frage nennt den Benachteiligenden nicht, und andere Anspruchsgrundlagen sind nicht geprüft. Fix: Frage
   „… Benachteiligung durch Ihre Gemeinde in einer Landesangelegenheit …“, Antwort „Nach § 17 nicht mehr.“
7. **Übersichtszeilen.** (a) „Unwirksamkeit für Dienstnehmer“ ohne die Bedingung des § 18 Abs 1: nur Dienstverhältnisse, deren
   Regelung Landessache ist. Wer in einem privaten Betrieb arbeitet, läse eine Monatsfrist, die ihm nicht hilft. Dasselbe im Befund
   von `VbgHSchG` („Dienstnehmer können …“). (b) „Schadenersatz“: „durch Organe von Land oder Gemeinde u. a., Landesangelegenheit“
   ergänzen. (c) Die Zeilen stehen nur in der Vorschlagsdatei; `site/beitraege/fristen/` und `…/betraege/` haben nichts zu diesen
   beiden Gesetzen, obwohl AGENTS.md sie im selben Paket verlangt (Form wie `site/beitraege/fristen/KrntHSchG.md` mit allen Spalten,
   dazu Lean-Modul und `verify/beitraege/…json`), oder der PR-Text sagt, warum nicht.
8. **`VbgHSchG.benachteiligungUntersagt`: Docstring zu eng.** `zulaessig` heißt nach § 16 Abs 1 Gebrauch nach diesem Gesetz
   *oder gleichartigen Vorschriften zur Richtlinie*, auch Offenlegung nach Art 15; der Docstring sagt „(§ 3)“ und „Meldung“. `nein`
   heißt nur „nicht nach § 16“, nicht „erlaubt“. Fix: beides in den Docstring.

## Klasse 4: Unschärfen

9. Anonyme Meldungen (`Meldung.anonym` in beiden Modulen, Befund „Anonyme Meldungen“ NÖ): „der Text sagt nichts“ zu den Fristen
   stimmt nicht. § 5 Abs 2 NÖ und § 1 Abs 7 Vlbg beschränken das Gesetz bei anonymen Meldungen auf den Schutz nach dem 4. Abschnitt.
   `none` bleibt; Begründung ersetzen.
10. `schutzberechtigt` (beide): Der Parameter `identitaetBekannt` verschweigt „ohne ihr Zutun“; wer sich selbst zu erkennen gibt und
    `true` einsetzt, erhält `ja`. Fix: `identitaetOhneZutunBekannt`. Docstring auch: Die Ausnahmen (§ 4 Abs 5 NÖ, § 1 Abs 6 Vlbg)
    sind nicht geprüft.
11. Fehlende Sätze: `massnahmeUnwirksam`, `VbgHSchG.benachteiligungUntersagt` und `externeBestaetigungEnde` haben keinen Satz;
    `noe_gemeinde_grenze` prüft `selbstverwaltung` gar nicht und Verband 50 / sonstige 49 nicht. Kein Feiertagsfall, obwohl der
    PR-Text einen nennt (Vorschlag Vlbg: Eingang 25. 2. 2026, Ende Pfingstmontag 25. 5.: 25. 5. `ja`, 26. 5. `offen`, 27. 5. `nein`).
12. Prüfblatt: „no effect“ bzw. „ohne Frist“ steht bei Bestimmungen mit eigener Rechtsfolge (Vlbg § 7 Abs 1 und 2, § 3 Abs 2,
    § 16 Abs 3 und 5; NÖ § 8 Z 2 und 3). Sie sind im Kopf als nicht modelliert ausgewiesen; die Begründung sollte „nicht modelliert“
    heißen. Vlbg § 7 Abs 2 (Offenlegung der Identität) ist das Gegenstück zum modellierten NÖ § 6 Abs 2. In Abschnitt 4 steht
    „begründet“ bei der Zeile „Di 2. Juni ja, Mi 3. Juni nein“, gemeint ist ohne Begründung.
13. NÖ-Befund „ein Gemeinde“ (Tippfehler). „Keine Anspruchsfrist in NÖ“: ergänzen „im Gesetz selbst; allgemeine Verjährung nicht
    geprüft“. Vlbg-Modultabelle nennt §§ 1, 3 und 12 nicht, die modelliert sind.

## Geprüft und richtig

* Schwellen (NÖ § 9 Abs 1, Vlbg § 4 Abs 1 mit Ausnahme Landtag/LVwG), Fristbeginn (NÖ ab Bestätigung, Vlbg ab Eingang), 7 Tage,
  3 und 6 Monate, Vlbg 6 Monate und 1 Monat ab Kenntnis, 18. 12. 2023 mit 249/250, Strafen 5 000 und 10 000 Euro, Beweislast.
* Die Antworten der übrigen fünf Fragen stimmen mit den vorab selbst gefundenen überein.
* Prüfblatt „no effect“ nachgelesen: NÖ § 12 (Soll-Vorrang, kein Ausschluss), NÖ § 4 (wirkt über `geltungAnzunehmen`; Abs 5 siehe
  Nr. 10), NÖ § 7 (Dokumentationspflichten, keine bezifferte Frist).
* Abkürzung „NÖ HGSG“ entspricht dem RIS; Vorfassung und geltende Fassung von § 22 verglichen.

Keine Rechtsauskunft.

## Erledigung

| Nr | Was geschehen ist |
|---|---|
| 1 | behoben: offene Zustimmung ergibt `offen` |
| 2 | Kopf und Docstring berichtigt |
| 3 | Suchwortabfragen wiederholt; Treffer in beiden Modulköpfen, Prüfblatt und PR-Text, mit dem Vorbehalt, dass nur Kopfdaten gesichtet sind |
| 4 | behoben, Satz `noe_offenlegung_ohne_schutzwuerdigkeit` |
| 5 | Abs 1 als nicht modelliert ausgewiesen, Docstring zu `versucht` |
| 6 | Frage und Antwort ergänzt |
| 7 | Übersichtszeilen zu §§ 17 und 18 Abs 1 angelegt, Reichweite genannt; Strafrahmen nicht aufgenommen |
| 8 | Docstring ergänzt |
| 9 | Begründung ersetzt (§ 5 Abs 2 bzw. § 1 Abs 7) |
| 10 | Parameter `identitaetOhneZutunBekannt`, Ausnahmen als ungeprüft genannt |
| 11 | Sätze ergänzt, auch der Feiertagsfall |
| 12 | Prüfblatt berichtigt |
| 13 | berichtigt |

## Nachtrag aus der Schlussdurchsicht

* `Rechtstraeger.sonstige` trug in beiden Modulen die Angabe ‚privatrechtlich‘, die `internePflicht` nicht las; sie ist gestrichen. Den
  Übergang für private Stellen rechnen `uebergangPrivat` und `abschnitt2Zeitlich` mit eigener Eingabe.
