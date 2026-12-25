# Gegenprüfung: G-VBG 2012 (Tirol), Dienstverhinderung, Urlaub, Ende (zweiter Durchgang)

25. Dezember 2026. Review nach `.agents/skills/semantische-pruefung/SKILL.md`. Geprüft: `TirGVBG/Entgeltfortzahlung.lean`,
`TirGVBG/Urlaub.lean`, `TirGVBG/Ende.lean`, `TirGVBG/Dienstverhaeltnis.lean`, `Fragen/GemeindeBediensteteTirol.lean`.
Zuerst wurden Antworten aus Gesetzestext, Fragen und Signaturen gebildet, dann die Module verglichen, zuletzt das frühere
Review `reviews/2026-12-25-tgvbg-bezug-urlaub-ende.md` gelesen. Kein Lean-Lauf.
Keine Rechtsauskunft.

Klassen nach dem Skill: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder
übersehene Ausnahme, 4 kleinere Unschärfe.

## Klasse 1

Kein Fund.

## Klasse 2

1. **Falsches Zitat OGH 8 ObA 4/20a** (`Urlaub.lean`, `## Rechtsprechung`: ‚betrifft die Urlaubsvereinbarung nach § 76
   Abs 1‘). Der Entscheidungstext (24. April 2020) behandelt die Rufbereitschaft eines Klärwärters und § 30 Abs 3 G-VBG; das
   Wort ‚Urlaub‘ kommt darin nicht vor. Vorschlag: Satz streichen (auch im Prüfblatt, Abschnitt Rechtsprechung).

2. **‚Zu § 151 … nichts gefunden‘ trifft nicht zu** (`Ende.lean`, `## Rechtsprechung`). Unter den Treffern zu ‚G-VBG 2012‘
   steht OGH 27. Jänner 2022, 9 ObA 138/21s (ECLI:AT:OGH0002:2022:009OBA00138.21S.0127.000): zur Abfertigung nach der
   Vorgängerbestimmung (damals § 124 Abs 9 G-VBG). Die in § 37 genannten Zulagen zählen zum Monatsentgelt,
   Nebengebühren wie die Erschwerniszulage nicht. Vorschlag: Entscheidung mit diesem Inhalt anführen (Übertragung auf § 151
   Abs 6 als solche kennzeichnen) und bei `abfertigungCent` sagen, dass `entgeltCent` die Zulagen nach § 37 Satz 2 enthält und
   Nebengebühren nicht.

## Klasse 3

3. **Fragen ohne Vorbehalt für Kinderbetreuung und Schule** (`Fragen/GemeindeBediensteteTirol.lean`, Fragen zu Urlaub und
   Austritt). Nach §§ 104, 111, 113, 114 tritt etwa das Kinderbetreuungsjahr an die Stelle des Kalenderjahres, und
   Ferienzeiten gelten als verbrauchter Urlaub. Die Modulköpfe nennen das, die Fragen und der Kopf der Fragendatei nicht.
   Vorschlag: im Dateikopf und in den Antworten ‚nicht für pädagogische Fachkräfte, Assistenz-, Schulassistenz- und
   Freizeitpädagogik-Kräfte‘.

4. **Krankenstand: ‚Nein, 91 Kalendertage‘ ohne Voraussetzungen** (`frage_tir_krankheit_sieben_jahre`). Mit zugerechneten
   Zeiten nach § 70 Abs 9 können sieben Jahre bei der Gemeinde zehn Dienstjahre sein (dann 182 Tage); nach § 70 Abs 5 kann
   ein Teil der 91 Tage schon verbraucht sein. Vorschlag: ‚ohne zugerechnete Vordienstzeiten und ohne Vorerkrankung, deren
   Fortsetzung das ist‘.

5. **Abfertigung ab 2010: ‚Nein‘ nach dem G-VBG** (`frage_tir_abfertigung_neu`). Auch die Abfertigung nach dem BMSVG ist im
   G-VBG angeordnet (§ 98 Abs 1, mit Abweichungen). Nein gilt nur für § 151. Zudem belegt `none` kein Nein, sondern nur, dass
   `abfertigungDemGrunde` nicht rechnet. Vorschlag: Frage auf ‚eine Abfertigung nach § 151, ausgezahlt von der Gemeinde‘
   richten und § 98 in der Antwort nennen.

6. **Teilzeit beim Urlaubsausmaß** (`Urlaub.lean`, `jahresausmass`, `eintrittsjahr`). Nach § 49 gebührt nicht
   Vollbeschäftigten nur der der Wochendienstzeit entsprechende Teil (§§ 74 und 75). Weder Kopf noch Doc-Kommentar nennen
   § 49; `nachBeschaeftigung` ist nur dem § 74 Abs 5 zugeordnet. Vorschlag: ‚bei Vollbeschäftigung‘ in den Doc-Kommentar,
   § 49 in den Kopf und ins Prüfblatt.

## Klasse 4

7. **Bundesland fehlt in Fragen** (Urlaub Dezember, Verfall, Austritt, Eigenkündigung; bei der späten Verständigung steht nur
   ‚Ihre Gemeinde‘). Vorschlag: jeweils ‚bei einer Tiroler Gemeinde‘.

8. **Späte Verständigung: Bedingung fehlt** (`frage_tir_spaete_verstaendigung`). Bei begünstigt Behinderten kann das Ende
   später liegen (§ 8a BEinstG laut 9 ObA 12/24s). Vorschlag: ‚kein begünstigter Behinderter‘ in die Klammer.

9. **Austritt ‚Ende 2027‘, Satz rechnet Juli** (`frage_tir_austritt`: `⟨2027, 7, 1⟩`, 182 Tage). Vorschlag: ‚Ende Juni 2027‘.

10. **Rückwärtsfristen über Feiertage** (`verstaendigungRechtzeitig`, `rechtzeitigVorKarenzEnde`). `offen` wird nur für
    Wochenenden vorgesehen. Beispiel: Ablauf 1. April 2027, letzter Tag 1. Jänner 2027 (Freitag, Feiertag), Verständigung am
    Montag, 4. Jänner: `.nein`, obwohl bei Verschiebung auf den nächsten Werktag rechtzeitig. Vorschlag: Feiertage in die
    offene Lesart aufnehmen oder im Doc-Kommentar als nicht berücksichtigt nennen.

11. **`alterspensionKuerzt 2026 true`** gilt für das ganze Jahr 2026, die Novelle erst ‚ab dem 1. September 2026‘
    (Art. 12 Abs 2). Der Doc-Kommentar nennt das Datum; dass Zeiten vor dem 1. September nicht zählen und dass nach § 104 das
    Kinderbetreuungsjahr gilt, gehört als Annahme dazu.

## Nachprüfung der Korrekturen des früheren Reviews

Die Erledigungen 1 bis 19 stehen im Code bzw. in den Köpfen: Kündigung durch den Dienstgeber nach lit a, c, f bei Abs 5
`offen`; `sterbekostenbeitragHalbe` mit Beginn; `ersatzVorjahr` mit Beendigungsart; `hoechstverbrauch` ohne Grenze ab dem
7. Monat; `endeAbs8` mit Ursache und `Behindert`; `andererGrund` mit Wertungen; § 7 (Wortlaut geprüft); `jahresausmass` mit
`altfall`; Vorbehalt Sonderverträge; Spannung zu § 96 Abs 3 und 4. Daraus kein neuer Fehler.

## Ohne Befund

Grenzen zu § 70 Abs 1, 3, 5, 7, 8, § 74 Abs 2, § 78 Abs 1, § 79, § 81 Abs 3 und § 151 Abs 6 entsprechen den vorab gebildeten
Antworten. Als wirkungslos nachgelesen und bestätigt: § 69, § 73, §§ 139 bis 141. Abfrage der Entscheidungstexte der Justiz
zu ‚G-VBG 2012‘ wiederholt (10 Treffer, Zahl stimmt). Satznamen der Form `tir_…` und `frage_tir_…` sind nicht doppelt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Am Entscheidungstext geprüft (Rufbereitschaft, kein Urlaub): Satz in `TirGVBG/Urlaub.lean` gestrichen. |
| 2 | 9 ObA 138/21s in `TirGVBG/Ende.lean` angeführt, Übertragung als Anwendung; `abfertigungCent` sagt, was zum Entgelt zählt. |
| 3, 4, 7, 8, 9 | Fragen ergänzt: Vorbehalt §§ 104, 111, 113, 114, Annahmen zu § 70 Abs 5 und 9, Bundesland, Behinderung, Tag des Austritts. |
| 5 | `frage_tir_abfertigung_neu` fragt nach § 151 und nennt § 98 G-VBG. |
| 6 | § 49 (Teilzeit) unter „Nicht modelliert“ in `TirGVBG/Urlaub.lean`. |
| 10 | Feiertage in die offene Lesart aufgenommen (`freierTagDavorRechtzeitig`, `verstaendigung_nach_feiertag_offen`, auch `rechtzeitigVorKarenzEnde`). |
| 11 | Annahme für 2026 im Doc-Kommentar von `alterspensionKuerzt`. |
