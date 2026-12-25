# Semantische Prüfung: G-VBG 2012 (Tirol), Dienstverhinderung, Urlaub, Ende

25. Dezember 2026. Unabhängiges Review nach `.agents/skills/semantische-pruefung/SKILL.md`. Geprüft:
`TirGVBG/Entgeltfortzahlung.lean`, `TirGVBG/Urlaub.lean`, `TirGVBG/Ende.lean`, `Fragen/GemeindeBediensteteTirol.lean`, die
Änderung an `TirGVBG/Dienstverhaeltnis.lean`. Quelle: die gespeicherte RIS-Gesamtfassung vom 25. 12. 2026 und die früheren
Fassungen. Zuerst wurden Antworten aus Gesetzestext, Fragen und Signaturen gebildet, dann die Module verglichen.
`tools/zitate.py` über die drei Module: OK. Die Gegenbeispiele zu 1 bis 4 wurden mit `#eval` nachgerechnet.
Keine Rechtsauskunft.

Klasse 1: falsches Ergebnis. Klasse 2: irreführend oder fehlende Voraussetzung. Klasse 3: Benennung, Text.

## Klasse 1

1. **§ 151 Abs 5 hebt auch die Kündigung durch den Dienstgeber auf** (`Ende.lean`, `abfertigungDemGrunde`, Zweig
   `.kuendigungDienstgeber`). Abs 5 gilt, wenn das Verhältnis „durch den Vertragsbediensteten gekündigt oder einvernehmlich
   aufgelöst wird“ (bei lit b ausdrücklich, nach dem Satzbau auch bei lit a). Das Modell rechnet `abs5 || !litACF`.
   Gegenbeispiel: `abfertigungDemGrunde ⟨2027,1,1⟩ ⟨2000,1,1⟩ 320 (.kuendigungDienstgeber true) .nein false (abs5 320 false true)`
   gibt `some .ja`; nach Abs 2 lit b gebührt nichts. Der Kopf (‚auch bei Kündigung oder einvernehmlicher Auflösung‘) und der
   Doc-Kommentar von `abs5` lassen ‚durch den Vertragsbediensteten‘ weg.

2. **Sterbekostenbeitrag auch für Dienstverhältnisse ab dem 1. Juli 2003** (`Ende.lean`, `sterbekostenbeitragHalbe`). § 151
   ist Übergangsrecht für Beginn vor dem 1. 7. 2003; Abs 12 gewährt den Beitrag „anstelle der Abfertigung“. Die Funktion hat
   keinen Parameter `beginn`: `sterbekostenbeitragHalbe ⟨2027,1,1⟩ 60 true = some 3` (60 Monate, also Beginn etwa 2022). Das
   Beispiel im Modul und `tir_abfertigung_kurz` (35 Monate, 2027) beschreiben solche Verhältnisse. Der Befund ‚Sterbekostenbeitrag
   unter drei Jahren … Anders als in der Steiermark‘ betrifft damit einen Fall, den es unter § 151 praktisch nicht gibt, und
   sollte entfallen oder neu gefasst werden.

3. **Vorjahresurlaub trotz Ausschlusses** (`Ende.lean`, `ersatzVorjahr`). Die Funktion kennt die Beendigungsart nicht.
   Abs 3 (Übernahme: „Eine Ersatzleistung gebührt nicht“) gilt auch für Abs 5; ebenso der Austritt ohne wichtigen Grund in der
   alten Fassung und das Erlöschen nach § 96 Abs 3 und 4. `ersatzVorjahr .nein = .ja` auch bei Übernahme.

4. **Verbrauchsgrenze nach den ersten sechs Monaten** (`Urlaub.lean`, `hoechstverbrauch`). § 76 Abs 2 begrenzt nur „In den
   ersten sechs Monaten“. Wegen `min begonnen 6` gibt `hoechstverbrauch ⟨2027,1,1⟩ 200 10 = some (1200, 12)`, also 100 Stunden,
   obwohl keine Grenze mehr besteht. Ab `7 ≤ begonnen` sollte kein Höchstwert kommen (eigener Ausgang), mit Satz an 6 und 7.

## Klasse 2

5. **§ 70 Abs 8 bei einem Grund nach Abs 7** (`Entgeltfortzahlung.lean`, `endeAbs8`). Abs 8 gilt auch für eine Verhinderung
   „aus einem im Abs. 7 genannten Grund“. Die Funktion hat keine Eingabe für den Grund und verlangt `dienstunfaehig` und
   `ersatzarbeit` (Rechtsprechung zur Krankheit). Wer bei einem Grund nach Abs 7 wahrheitsgemäß `dienstunfaehig = .nein`
   angibt, erhält `.keines`.

6. **Ersatzarbeitsplatz: Ursächlichkeit fehlt** (`endeAbs8`, Parameter `ersatzarbeit`, `tir_kein_ende`). Die Entscheidung
   verlangt außerdem »hätte der Dienstnehmer bei dieser zuzuweisenden Aufgabe keinen Krankenstand gehabt« (9 ObA 12/24s).
   Der Doc-Kommentar beschreibt `ersatzarbeit` nur als ‚vorhanden und nicht angeboten‘; so gelesen endet das Verhältnis auch
   dann nicht, wenn die Person die andere Aufgabe ebenfalls nicht hätte leisten können. Die Bedingung gehört in den Parameter.

7. **Begünstigt behindert, Ausschuss noch nicht verständigt** (`endeAbs8`, `ausschuss : Option Datum`). `none` heißt ‚nicht
   begünstigt behindert‘. Der Fall ‚begünstigt, aber keine Verständigung beim Behindertenausschuss‘ ist nicht darstellbar;
   wer `none` eingibt, erhält ein Ende, das nach § 8a BEinstG (laut der Entscheidung) nicht wirksam wäre.

8. **§ 70 Abs 7 ohne Verschuldens- und Wichtigkeitsprüfung** (`andererGrund`). „ohne sein Verschulden“ und „wichtigen“ sind
   weder Eingabe noch Annahme im Doc-Kommentar (anders als bei `fortzahlung`); die Funktion gibt stets `.voll` bis Tag 15.

9. **§ 7 (eingetragene Partner) fehlt** (`Ende.lean`, Kopf, `sonder`, `innerhalbSechsMonate`; Frage
   `frage_tir_abfertigung_eigenkuendigung`). § 151 Abs 3 (ohne lit b Z 2) und Abs 4 bis 11 sind auf eingetragene Partner
   sinngemäß anzuwenden. Kein Modul nennt das; die Frage schließt nur ‚Heirat‘ aus, mit Begründung der eingetragenen
   Partnerschaft wäre die Antwort nicht ‚Nein‘. § 7 fehlt auch im Prüfblatt.

10. **Einvernehmliche Auflösung im Alter ohne Vereinbarung** (`abfertigungDemGrunde`, `.einvernehmlich`). Abs 2 lit g nimmt
    nur „Abs. 5 lit. b“ (Pension) aus; Abs 5 selbst nennt die einvernehmliche Auflösung auch für lit a (Alter und drei Jahre).
    Das Modell entscheidet die Spannung still zugunsten von `ja`. Als Lesart mit Gegenlesart ausweisen oder `.offen` geben
    (dafür muss `abs5` Alter und Pension trennen).

11. **§ 150-Altfall in `jahresausmass`** (`Urlaub.lean`). Die Funktion nimmt keinen Dienstbeginn und gibt auch für Altfälle
    200 Stunden; der Kommentar bei `altfall` sagt ‚das Ausmaß rechnet `jahresausmass` dann nicht‘, was nirgends erzwungen ist.
    `altfall` hat zudem keinen Stichtag, obwohl § 150 nur in der seit 2026 geltenden Fassung gelesen wurde.

## Klasse 3

12. `EndeAbs8.mitAblauf` trägt nach § 8a BEinstG auch einen späteren Tag (`tir_behindertenausschuss`: 15. Mai 2028); der
    Konstruktorkommentar ‚Mit Ablauf der Jahresfrist‘ passt dann nicht.
13. § 70 Abs 8 Satz 2 (jede Verhinderung binnen sechs Monaten zählt zur Jahresfrist) ist weiter als Abs 5. Der Kopf zitiert
    den Satz nicht; `fortsetzung` sollte sagen, dass es nicht für die Jahresfrist gilt.
14. Kopf von `Ende.lean`: ‚§ 94 und § 95 ab 2012‘, aber `alterGeschuetzt`, `grundAenderung`, `endtermin` und
    `entlassungsfolge` haben keinen Stichtag. Die Wiedergabe von lit g lässt ‚Arbeitsbedingungen‘ weg.
15. `innerhalbSechsMonate`: der Satz ‚`none` nicht nötig: …‘ ist ein Rest aus der Entwicklung.
16. `ersatzJahr` gibt bei `.verlust` `unionsrechtOffen`; dazu fehlt ein Eintrag unter `## Spannungen`, und ‚§ 96‘ steht unter
    ‚Nicht modelliert‘. Der Doc-Kommentar nennt nur Abs 3, der Konstruktor umfasst auch Abs 4.
17. `jahrMit240`: ‚Vollendung am Tag vor dem Geburtstag‘ steht nur im Doc-Kommentar; unter `## Lesarten` fehlt es (bei § 94
    steht es dort), `tir_urlaub_grenze` legt den 1. Jänner darauf fest.
18. Die Abfrage nach ‚G-VBG 2012‘ (10 Treffer) und ‚Gemeinde-Vertragsbedienstetengesetz 2012‘ (4 Treffer) wurde wiederholt,
    die Zahlen stimmen. OGH 8 ObA 29/20b behandelt § 93 Abs 3 und 4 (Kündigung eines befristeten Dienstverhältnisses
    rechtsunwirksam) und fehlt im Abschnitt `## Rechtsprechung` von `Ende.lean`, das § 93 Abs 3 modelliert.
19. Prüfblatt: § 157 Abs 2 ist nicht ohne Wirkung (günstigere Abreden in Verträgen von vor 2012 bleiben als Sonderregelungen
    nach § 101 bestehen). Ein Vorbehalt ‚Sonderverträge (§§ 101, 157 Abs 2) nicht berücksichtigt‘ fehlt in den drei Köpfen.

## Ohne Befund

Neu gelesen und als wirkungslos bestätigt: § 69 (Verjährung, die Funktionen geben keine Durchsetzbarkeit an), § 121 (betrifft
nur den 3. Abschnitt Entlohnung), § 142a (nur Beitragsgrundlage BMSVG). Die Grenztage zu § 70 Abs 1, 3, 5, 7, § 74 Abs 2,
§ 78 Abs 1, § 79, § 81 Abs 3 und § 151 Abs 6 entsprechen den vorab gebildeten Antworten. Die Aussage zur Steiermark beim
43. Lebensjahr trifft zu. Die Zitate aus 9 ObA 12/24s stimmen; 9 ObA 5/23k ist richtig wiedergegeben.

Hinweis außerhalb der Semantik: Der geprüfte Stand enthält noch keine Einträge in `stand/`, `AustrianLawLean.lean` und
`site/module.md`. Falls die Integration nach dem Review vorgesehen ist, ist nichts zu tun.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `abfertigungDemGrunde`: bei Kündigung durch den Dienstgeber nach lit a, c, f gibt Abs 5 nur `offen` (der Wortlaut ‚durch den Vertragsbediensteten‘ lässt beide Lesarten), Kopf, Lesarten und Sätze angepasst. |
| 2 | `sterbekostenbeitragHalbe` verlangt den Beginn vor dem 1. Juli 2003; Befund und Satz zum Steiermark-Vergleich entfernt. |
| 3 | `ersatzVorjahr` nimmt Stichtag und Beendigungsart; Übernahme `nein`, Amtsverlust und alter Austritt `offen`; Satz `tir_vorjahr`. |
| 4 | `hoechstverbrauch`: nach sechs begonnenen Monaten `some none` (keine Grenze aus Abs 2). |
| 5 | `endeAbs8` nimmt, ob Unfall oder Krankheit; bei Abs-7-Gründen ohne die beiden Voraussetzungen. |
| 6 | Docstring von `ersatzarbeit` um die Bedingung ‚kein Krankenstand‘ ergänzt. |
| 7 | Typ `Behindert` mit `nichtVerstaendigt` (kein Ende). |
| 8 | `andererGrund` nimmt `wichtig` und `verschuldet` als Wertungen, neuer Ausgang `offen`. |
| 9 | § 7 im Kopf von `Ende` und in der Frage zur Eigenkündigung. |
| 10 | Einvernehmliche Auflösung ohne Vereinbarung mit bloßem Alter: `offen`; Lesart ausgewiesen. |
| 11 | `jahresausmass` verlangt `altfall`; nur bei `nein` wird gerechnet. |
| 12, 13 | Docstring `endeAbs8` und Kopf (Satz 2 zur Jahresfrist) ergänzt. |
| 14 bis 17 | Kopf zu §§ 93 bis 95 und lit g berichtigt, Textrest entfernt, Spannung zum Erlöschen nach § 96 Abs 3 und 4 ergänzt, Lesart zum 1. Jänner ergänzt. |
| 18 | OGH 8 ObA 29/20b im Abschnitt Rechtsprechung von `Ende`. |
| 19 | Vorbehalt Sonderverträge (§ 101, § 157 Abs 2) in den Köpfen. |

Die Einträge in `stand/`, die Importe und die Modultabelle folgen im Integrations-Commit.
