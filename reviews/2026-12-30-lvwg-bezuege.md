# Review 30. 12. 2026: Bezüge der Landesverwaltungsrichter (Bgld §§ 24, 37a; Ktn § 24)

Geprüft gegen die Textabzüge `Bgld-20000946.txt` und `Krnt-20000253.txt` (ohne RIS, ohne Judikatur, kein `lake`).

## Schritt 1: eigene Antworten (vor dem Lesen des Modells)

* § 37a Abs 1: 3 010,00 → 3 068,30; 3 010,01 → 3 050,41, gerundet **3 050,40**; 6 163,00 → 6 203,40; 6 163,01 → **6 183,60**.
* § 37a Abs 2: 3 068,30 → 3 127,50; 3 068,31 → **3 113,50**; 4 311,00 → 4 356,20; 4 311,01 → **4 344,20**; 6 203,40 → 6 236,60; 6 203,41 → **6 224,60**. „bis zu“ ist einschließlich.
* 1 %, nach Abs 3 „jeweils“ nach jeder Erhöhung auf 10 Cent: Präsident 2 941,60 / 2 971,00; Vizepräsident 1 335,10 / 1 348,50; Aufwandsentschädigung **47,00 / 47,50**.
* Ktn: nach 6 Jahren Stufe 1 (6 620,68), nach 7 und 10 Stufe 2 (6 964,35), nach 11 Stufe 3 (7 358,56), nach 43 Stufe 11 (9 925,97). Vizepräsident 993,102, Dienstalterszulage 662,068 (keine Rundungsregel in § 24); Zulage vier Jahre nach Stufe 11.
* Muss vorkommen: Ktn Anlage Art. II Abs 2 bis 4 (LGBl 51/2025: neue Tabelle nur für Neuernannte oder bei Option); Bgld §§ 25, 25a, 26, Überleitungsbeträge (auf Cent).

## Funde (Klasse 1 falsches Ergebnis, 2 falsche Behauptung oder fehlende Bedingung, 3 Wortlaut oder fehlende Lesart)

| Nr | Kl | Datei, Deklaration | Gesetz | Code | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | Bgld `zulage2028`, Kopf „Lesart (Rundung)“ | Abs 3: „nach der Erhöhung gemäß Abs. 1 und 2 **jeweils** … gerundet“; Abs 2 erhöht die „gemäß Abs. 1 erhöhten“ Zulagen | rundet nur einmal (×10201). `zulage2028 4650` = 47,40 statt 47,50 | `runde10 (zulage2027 z * 10100)`; Lesart und „Wortlaut legt keine Zwischenrundung fest“ streichen; Satz für 4650 → 4750; PRUEFBLATT und ABGLEICH nachziehen |
| 2 | 1 | Bgld `gehalt2027`, `gehalt2028`; Docstrings zu `gehalt2027_nicht_monoton`, `erhoehung2028_nicht_stetig`; Frage `frage_bgld_nicht_stetig` | Abs 3: Gehälter auf ganze 10 Cent | 3 010,01 → 3 050,41; dazu 3 113,51 und 6 183,61 (keine Rundung, „rundet nie“ gilt nur für 10-Cent-Eingaben) | Gehalt ebenfalls runden (`runde10 (… * 10000)`), Zahlen auf 3 050,40 / 3 113,50 / 6 183,60 |
| 3 | 2 | Fragen `frage_bgld_nicht_stetig` | § 24 Abs 4: neun feste Beträge (ab 5 872,50) | „Ja“, eine Richterin könne weniger haben als eine Kollegin mit 0,01 Euro weniger; solche Gehälter gibt es nicht | als rein rechnerische Frage zu den Bandgrenzen stellen oder mit „Nein“ (Tabellenbeträge kehren sich nicht um) beantworten. Auch Frage 1 nennt das Band bis 3 010, das kein Tabellengehalt trifft |
| 4 | 1 | Fragen `frage_ktn_vizepraesident` | § 24 Abs 3: „gebührt eine Verwendungszulage … Vizepräsident 15 %“ | Frage „Bekommt er …?“, Antwort „Das ist offen“ | „Ja. … Offen ist nur, wie 993,102 Euro auf Cent gerundet werden.“ |
| 5 | 2 | Ktn Kopf, `gehaltsstufe`, `frage_ktn_vorrueckung` | Anl. Art II Abs 2, 3: § 24 neu „gilt für … neu ernannte“; früher Ernannte behalten die alte Tabelle (18 Stufen), außer bei Option (Abs 4 bis 6) | Bedingung fehlt ganz; PRUEFBLATT: „Übergangsbestimmungen nicht gelesen“ | lesen; Bedingung in Kopf, Docstring und Frage nennen (oder Eingabe „neu ernannt oder optiert“), Altrecht unter „Nicht modelliert“ |
| 6 | 2 | Bgld `zeitraumAm`, `gehaltAm`, `zulageAm` | Tabelle und Zulagen in dieser Fassung ab 1. 7. 2026 (§ 39 Abs 23) | jeder frühere Stichtag (z. B. 2020) liefert die heutigen Beträge; Kopf sagt „nicht modelliert“ | `Option`, vor 1. 7. 2026 `none` |
| 7 | 2 | Bgld Kopf | § 25 (Altfälle: § 24 Abs 3 bis 10 nicht anzuwenden), § 25a und § 37a Abs 1, 3 (Wahrungszulage, Überleitungsbeträge auf Cent), § 26 (Entfall, 75 %) | kein „Nicht modelliert“, kein Wort dazu; auch „Keine Rechtsauskunft“ fehlt | Abschnitte ergänzen; § 25 als Voraussetzung der Tabelle nennen |
| 8 | 3 | Bgld `zulageFuer .ab2027/.ab2028 aufwandsentschaedigung` | Schlussteil nennt „Zulagen und Vergütungen“; § 24 Abs 9 „Aufwandsentschädigung“ | Einordnung stillschweigend | als Lesart im Kopf ausweisen (Gegenlesart: bleibt 46,50) |
| 9 | 3 | Fragen `frage_ktn_vorrueckung`, `frage_ktn_vizepraesident` | Projektform: Antwort mit Ja/Nein/Offen | „Nach sieben …“, „Das ist offen“ | als Ja/Nein-Frage formulieren; Antwort mit „Ja.“ beginnen |
| 10 | 3 | Bgld Kopf „Modell“, `frage_bgld_erhoehung_2027` | — | „Tausendstel-Cent (10000 je Cent, also Zehntausendstel)“; „stehen fest, weil das Gesetz sie nennt“ | „Zehntausendstel-Cent“; Füllsatz streichen |

## PRUEFBLATT Tabelle 1: Zeilen mit falscher oder ungedeckter Begründung

* Bgld „21–23“: § 23 heißt nicht „Dienstbeschreibung-Allgemeines“, sondern Allgemeines des Dienst-, Besoldungs- und Pensionsrechts; er erklärt das Landesbeamtenrecht für sinngemäß anwendbar und wirkt auf Bezüge („ändert ein Ergebnis“).
* Bgld „27–36 … ohne Betragsregel“: § 34 ist laut eigener Zeile „nicht gelesen im Detail“; „ohne Wirkung“ ist dafür nicht belegt.
* Ktn „21–23 … ohne Wirkung“: § 21 Abs 1 und 4 (Dienstverhältnis, Vorschriften für Landesbeamte gelten) reicht in die Bezüge hinein.
* Ktn „28–31“: Die Übergangsbestimmungen, die das Ergebnis ändern, stehen in der Anlage (Art II, Fund 5); die Anlage fehlt in der Tabelle.
* Ktn „0–5“: neben § 5 entfallen Bezüge auch nach § 3 Abs 4.
* ABGLEICH nennt `stufe_grenzen`, `stufe_beschraenkt`, `stufe_monoton`; die Sätze heißen `vorrueckung_…`.

Ohne Fund: Bandgrenzen beider Absätze, Tabellen und Zulagenbeträge beider Länder, `runde10`, Vorrückungszählung (als Lesart gekennzeichnet), `none` bei 15 % und 10 %.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1 Zulage 2028 nur einmal gerundet („jeweils“) | `zulage2028` rundet nach jeder Erhöhung; `aufwand_beispiel` (47,50 statt 47,40); Lesart im Kopf |
| K1 Gehälter nicht gerundet (3 050,41 statt 3 050,40) | `gehalt2027`/`gehalt2028` mit `rundeCent`; `gehalt2027_nicht_monoton` mit gerundeten Werten; Befund umformuliert |
| K1 Vizepräsident-Frage „offen“ statt „Ja dem Grunde nach“ | Frage umformuliert: „Ja, dem Grunde nach … Die Höhe ist offen“ |
| K2 Kärnten-Übergangsrecht fehlt | Geltungsbereich im Kopf (Art II LGBl. 51/2025, Abs 2 bis 7); Modell nur für neu ernannte Richter; Widerspruch Inkrafttreten 1. 9. 2025 zu RIS-Fassung 1. 1. 2026 als offen genannt |
| K2 „0,01 weniger, also Ja“ bei neun Tabellengehältern nicht möglich | Frage „Nein, bei den Tabellenstufen“; `tabelle_monoton` belegt die Reihenfolge |
| K2 `gehaltAm`/`zulageAm` liefern vor 1. 7. 2026 heutige Beträge | geben jetzt `none` bis 30. 6. 2026 (`vor_fassung_offen`) |
| K2 Bgld-Kopf ohne „Nicht modelliert“ und „Keine Rechtsauskunft“ | Kopf ergänzt (Nicht modelliert: siehe PRUEFBLATT, Abschnitt 1, §§ 21, 25, 25a, 26, 34) |
| K3 Aufwandsentschädigung als Vergütung nicht als Lesart | Lesart im Kopf |
| K3 Fragen ohne Ja/Nein/Offen | alle Antworten beginnen mit Ja, Nein oder Offen (Kärnten-Frage 3 und 4 umformuliert) |
| PRUEFBLATT: §§ 21–23, § 34 falsch; § 3 Abs 4 und Anlagen übersehen | Zeilen korrigiert; Anlagen als Lücke im PRUEFBLATT benannt (nicht gelesen) |
