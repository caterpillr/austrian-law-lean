# Semantisches Review vom 25. Dezember 2026: SchFG Zulassung, Strafen, Alkohol, Konzession, Befähigung

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SchFG/Verkehr.lean`, `Strafen.lean`, `Zulassung.lean`, `Konzession.lean`, `Schiffsfuehrer.lean`, die Änderung in
`Befaehigung.lean` und `AustrianLawLean/Fragen/Schifffahrt.lean`.

## Prüfumfang

* Zuerst Gesetzestext (SchFG, Fassung 25. 12. 2026), Fragentexte und Signaturen gelesen und eigene Antworten und Grenzfälle notiert,
  dann mit dem Modell verglichen.
* Wörtliche Zitate der Module und Fragen gegen den gespeicherten Volltext verglichen: keine Abweichung. Kein Bau, keine Lean-Gegenproben;
  die Gegenbeispiele sind aus den Definitionen abgelesen.
* Rechtsprechung, Stichprobe: Justiz zu §§ 6 und 125 je 0 Rechtssätze; VwGH 2009/03/0105 (X02) und Ra 2017/03/0058 (L01) sagen, was
  die Modulköpfe zitieren.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 5.**

## Klasse 2: Sachliche Widersprüche

**2.1 § 125: Anlass wegen Alkohols nicht erst ab den Grenzen des Abs 2**
`Verkehr.lean` (`## Befunde`, erster Punkt; Docstrings von `alkoholAnlass` und `beeintraechtigt_ohne_aussetzungsanlass`),
`Fragen/Schifffahrt.lean`, `frage_privatboot_alkohol`, und der Eintrag zu den zwei Alkoholgrenzen in `site/befunde.md`.
Behauptet wird, ein Anlass für die Aussetzung wegen Alkohols sei es erst ab 0,8 g/l (gewerbsmäßig 0,5 g/l). § 125 Abs 1 nennt als
Aussetzungsgrund selbst den Alkohol: wer sich offenbar in einem durch Alkohol beeinträchtigten Zustand befindet und ein Fahrzeug führt
(„ist vorübergehend auszusetzen“). Gegenbeispiel: privat, 0,6 g/l, offenbar beeinträchtigt: nach Abs 1 auszusetzen. Nur die
Regeldauern des Abs 2 Z 1 und 2 beginnen bei den höheren Werten. „Nicht modelliert“ nennt Abs 1, der Befund schließt ihn trotzdem aus.
Vorschlag: überall „Anlass nach § 125 Abs 2 Z 1 oder 2“; in der Antwort sagen, dass bei offenbarer Beeinträchtigung Abs 1 auch darunter greift.

**2.2 „Das Zehnfache“ stimmt nicht**
`Strafen.lean`, `## Befunde` (erster Punkt) und Docstring von `rahmen_grenzen`. 72 Euro mal 10 sind 720 Euro, die Untergrenze des
§ 42 Abs 3 ist 726 Euro. Vorschlag: den Zusatz streichen.

## Klasse 3: Unvollständig oder überzogen

**3.1 Der örtliche Geltungsbereich fehlt ganz (§§ 1, 3, 99, 116)**
Weder Annahmen noch „Nicht modelliert“ nennen ihn. § 1 Abs 4: Für Bodensee und die genannten Rheinstrecken gelten vom 2., 6. und 7. Teil
nur einzelne Bestimmungen; § 6 Abs 1, §§ 100 bis 106, 117, 119, 155 und 156 sind nicht darunter. § 99 Abs 2 und § 116 Abs 2: Auf
sonstigen schiffbaren Privatgewässern gelten der 6. und 7. Teil nur für gewerbsmäßige Schifffahrt, Vermietung oder andere gewerbliche Zwecke
(§ 3 Abs 2 schränkt auch den 2. Teil ein).
Gegenbeispiel zu `frage_segelboot_kajuete`: 12 m Segelboot mit Kajüte, privat auf einem sonstigen Privatgewässer oder auf dem Bodensee,
braucht keine Zulassung nach § 100; die Antwort sagt „Ja“, und `ausgenommen` gibt `some false`. Ebenso `frage_privatboot_alkohol` auf dem Bodensee.
Vorschlag: in jedem Modul als Annahme „Gewässer, auf denen der jeweilige Teil gilt“ (mit §§ 1 Abs 4, 3, 99, 116) und in den Fragen „auf
der Donau“ o. ä.

**3.2 `finanziellAusgeschlossen` gilt nicht für alle Konzessionen**
`Konzession.lean`. § 78 Abs 3: Für Fährverkehr, Güterbeförderung bis 200 t Tragfähigkeit, Gelegenheitsverkehr mit Schwimmkörpern u. a.
genügt abweichend von Abs 2 die Voraussetzung des Abs 2 Z 5; finanzielle Leistungsfähigkeit ist dort nicht verlangt. Gegenbeispiel:
Fährkonzession mit Steuerrückständen: die Funktion antwortet `some true` („ausgeschlossen“). Auch § 78 Abs 5 (Gebietskörperschaften und
bestimmte Gesellschaften sind EWR-Staatsangehörigen gleichzuhalten) fehlt bei `ewrCent`. Vorschlag: Docstring und Annahmen ergänzen oder
die Konzessionsart als Eingabe.

**3.3 `.oesterreichischAlt` gilt ohne Ende, auch für österreichische Richtlinien-Patente**
`Schiffsfuehrer.lean`, `Altausweis`, `altausweisGilt`. § 156 Abs 6 geht Abs 1 vor und erfasst Ausweise entsprechend der Richtlinie
91/672/EWG bzw. von einem EU- oder EWR-Staat (auch Österreich) ausgestellte nach der Richtlinie 96/50/EG. Der Konstruktor heißt nur
„Patent oder Ausweis nach österreichischem Recht“; ein österreichisches Kapitänspatent nach 96/50/EG passt darauf und bekäme 2050
`some true`. Vorschlag: „der nicht unter Abs 6 oder 7 fällt“ in Konstruktor und `## Annahmen`.

**3.4 `frage_lehrteam_see` nennt die Voraussetzungen nicht**
`Fragen/Schifffahrt.lean`. Die Hälfte-Regel des § 5 Abs 2d gilt für die gewerbsmäßige Schulung mit Fahrzeugen, für die kein
Befähigungsausweis vorgeschrieben ist. Die Frage sagt weder das eine noch das andere; wer mit einem ausweispflichtigen Motorboot schult,
bekommt ein falsches „Ja“. Vorschlag: beides in die Frage schreiben.

## Klasse 4: Kleinere Unschärfen

**4.1 Vier Wochen: der 28. Tag** `mahnungenGenuegen` und `mahnungen_grenzen` lassen die zweite Mahnung und den Widerruf schon am 28. Tag
zu. „Zwischen und nach denen ein Zeitraum von wenigstens vier Wochen zu liegen hat“ kann auch 28 volle Tage dazwischen verlangen (nach
§ 902 ABGB bzw. § 32 Abs 2 AVG läuft die Wochenfrist an diesem Tag noch). Als Lesart benennen oder den Tag offen lassen. Verwandt:
`verlaesslichkeit` gibt `.nein`, obwohl § 79 Abs 4 eine zwingende Nachsicht kennt; das ist nur unter „Nicht modelliert“ genannt und
gehört auch in den Docstring.

**4.2 Segel und Ruder heißen „ausschließlich“** `Zulassung.lean`, `Antrieb`. § 2 Z 8 und 9 (Antrieb ausschließlich durch Wind bzw.
Muskelkraft), Z 7 (auch ein mitgeführter Motor macht das Motorfahrzeug). Ein Segelboot mit Hilfsmotor ist nicht `.segel`; das steht
nirgends.

**4.3 `frage_kleiner_motor`** „Nur ein Elektroantrieb mit Akkumulatoren unter 4,4 kW ist davon ausgenommen“ gilt nur für die Ausnahme nach
dem Antrieb; Beiboote, Rennsport und im Ausland zugelassene Sportfahrzeuge (§ 101 Abs 1 Z 2, 7, 8) sind auch mit Verbrennungsmotor
ausgenommen.

**4.4 `frage_gefahrgut_strafe`** Die Antwort auf „Wie hoch“ beginnt mit „Ja“, und der Vorbehalt der gerichtlich strafbaren Tat fehlt.

**4.5 Prüfblatt, „keine Wirkung“** Drei Stichproben. §§ 1, 2: trifft für § 1 nicht zu (3.1). §§ 7 bis 41: § 13 Abs 6 Z 3 nimmt
Angehörige und Fahrzeuge des Bundesheeres von § 5 aus, § 13 Abs 5 die Aufsichtsorgane bei Gefahr im Verzug vom ganzen 2. Teil; wirkt
auf die Funktionen zu §§ 5 und 6 und sollte als Annahme genannt sein. § 157: zutreffend (ersetzt nur die nicht modellierte Anzeige).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Befund, Docstrings, `frage_privatboot_alkohol` und `site/befunde.md` sprechen vom Anlass nach § 125 Abs 2 Z 1 oder 2 und nennen Abs 1. |
| 2.2 | ‚Zehnfache‘ gestrichen (`SchFG/Strafen.lean`). |
| 3.1 | Jedes Modul nennt den örtlichen Geltungsbereich (`## Geltungsbeginn`), die Fragendatei die Donau. |
| 3.2 | `finanziellAusgeschlossen` hat die Eingabe `nurAbs2Z5` (§ 78 Abs 3) mit Beispiel; § 78 Abs 5 im Docstring. |
| 3.3 | `.oesterreichischAlt` ist auf Ausweise außerhalb von § 156 Abs 6 und 7 eingeschränkt. |
| 3.4 | `frage_lehrteam_see` nennt die Voraussetzungen. |
| 4.1 | Der 28. Tag ist als Lesart benannt; `verlaesslichkeit` nennt die Nachsicht. |
| 4.2 | ‚Ausschließlich‘ Muskel- oder Windantrieb steht in den Annahmen (`SchFG/Zulassung.lean`). |
| 4.3, 4.4 | Beide Fragen neu gefasst. |
| 4.5 | § 13 Abs 5 und 6 als Ausnahme in `SchFG/Verkehr.lean`; § 1 als wirkender Paragraph genannt. |
