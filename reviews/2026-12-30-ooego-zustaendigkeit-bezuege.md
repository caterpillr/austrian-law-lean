# Review: Oö. GemO 1990, Zuständigkeit, Entschädigungen, Geschäftsgang (§§ 34, 43, 55 bis 59, 63a, 91)

Unabhängige Durchsicht. Keine Rechtsauskunft. Erst Wortlaut und Fragen blind beantwortet, dann Modell und Prüfskill gelesen.
Nachgeprüft: VwGH-Rechtssätze zu §§ 56, 58, 63a (§ 63a: keine), OGH zu § 867 ABGB, §§ 64 und 65 im RIS (über `ris_gate.py`), Randfälle mit
einer Prüfdatei außerhalb des Repos gegen die vorhandenen Build-Dateien. Nicht getan: Build, Gate, `tools/zitate.py`, Vorfassungen.

## Funde (Klasse 1 falsches Ergebnis, 2 irreführend, 3 fehlende Eingabe oder Lücke, 4 Prosa)

| Nr | Kl. | Datei, Deklaration | Fund |
|----|-----|--------------------|------|
| 1 | 1 | `OoeGO/Zustaendigkeit.lean`, `vertretungsmacht`, `buergermeister_vertritt_trotz_interner_zustaendigkeit` | „Bindet, auch wenn intern Vorstand oder Gemeinderat zuständig ist“ gilt für jede Erklärung, also auch für Verträge. Der OGH sagt für privatrechtliche Geschäfte das Gegenteil: RS0014664 (Vorbehalte der GemO beschränken die Vertretungsmacht, ausdrücklich gegen den VwGH), RS0014717, RS0014699, RS0014709 (schwebend unwirksam), zuletzt 2025 angewandt. Die gelesenen Sätze ergingen nicht zur Oö. GemO; § 65 Abs 3 Oö. GemO verlangt den Beschluss in der Urkunde (vgl. RS0014667). Vorschlag: `some true` nur für Verfahrenshandlungen, für Rechtsgeschäfte `offen`, dazu `## Spannungen`. `intern` wird nicht gelesen. |
| 2 | 1 | `OoeGO/Bezuege.lean`, `verzicht` | Fristende am freien Tag widersprüchlich: Einlangen 10.3.2027, Vorlage Sa 13.3. (Tag 28 = Sa 10.4.). Bescheid am Mo 12.4. ergibt `offen`, derselbe Stand am 12.4. ohne Bescheid ergibt `wirksam` (auch am 11.4.). Bis zum Ende des verschobenen Tages muss es `wirksamSchwebend` bleiben. |
| 3 | 2 | `Zustaendigkeit.lean`, `## Rechtsprechung` | Das Zitat »… eine unbeschränkte ist« aus 2005/07/0100 ist der fünfte Satz. Der Hinweis überträgt nur »die ersten vier Sätze« auf die GdO 1990. Direkt zu § 58 Abs 1 GdO 1990 ergangen ist VwGH 95/17/0206 (ECLI:AT:VWGH:1996:1995170206.X01, Beschwerde ohne Gemeinderatsbeschluss wirksam). |
| 4 | 3 | `Zustaendigkeit.lean`, `vergabe`; `Fragen/GemeindeOrganeOberoesterreich.lean`, `frage_auftrag` | § 58 Abs 2 Z 4 („zur Verwaltung zählen auch die zur laufenden Geschäftsführung erforderlichen Anschaffungen“, ohne Wertgrenze) ist keine Eingabe. Für eine solche Anschaffung über 2 000 € sagt das Modell trotzdem sicher `vorstand`, die Antwort „Nein“. „Nicht modelliert Z 1 bis 4“ genügt nicht: Eingabe mit `none` und Vorbehalt in der Antwort. |
| 5 | 3 | `Zustaendigkeit.lean`, `Stelle`, `aufnahme` | Die Stellvertretung der Amtsleitung fehlt. Nach § 37 Abs 1 bestellt sie der Gemeinderat; als `sonstige` geht sie an Vorstand bzw. Bürgermeister. |
| 6 | 3 | `OoeGO/Geschaeftsgang.lean`, `ausschussSchriftRechtzeitig` | § 55 Abs 5 nennt keinen Beginn der Woche (Sitzung oder Unterfertigung). Fest ab Sitzung: Tag 8 ist sicher `nein`, auch wenn erst dann unterfertigt wurde. Offene Lesart gehört auf `offen`. |
| 7 | 3 | `Bezuege.lean`, `sitzungsgeldAnspruch` | Mitgliedschaft (Vorstand, Gemeinderat, Ersatzmitglied) und Teilnahme an der Sitzung fehlen; jede Person ohne Entschädigung und Bezug bekommt `some true`. |
| 8 | 3 | `Bezuege.lean`, `anwendbar` bei Abs 5, 6, 8 | Art III Abs 3 führt nur § 34 Abs 2, 3, 4 und 6a alt weiter. Sitzungsgeld, Vertretung und Verzicht geben dennoch für frühere Angelobung oder Stichtage `none`; der Kopf behauptet die Bindung ohne Beleg. |
| 9 | 3 | `Bezuege.lean`, `verzicht` | Widerruf, befristeter und teilweiser Verzicht fehlen (nach Widerruf weiter `wirksam`; nicht unter „Nicht modelliert“). Ein Bescheid mit Datum nach `heute` gilt schon als erlassen; Vorlage vor Einlangen wird angenommen; offen bleibt, ob `bescheid` der Tag der Zustellung ist. |
| 10 | 3 | `Zustaendigkeit.lean`, `kurzfristig`; `Geschaeftsgang.lean`, `berichtZustellungRechtzeitig` | Unmögliche Eingaben nicht abgefangen: Ende vor Beginn ergibt `some true` (Bürgermeister); Einladung vor Unterfertigung ergibt `nein`. |
| 11 | 3 | `Geschaeftsgang.lean`, `schriftlichZuBeantworten`, `vorstandBeschlussfaehig` | § 63a Abs 1 (eigener Wirkungsbereich) ist keine Eingabe. Dass nach § 57 Abs 1a Vertretene nicht in `anwesend` zählen, steht nicht am Parameter. |
| 12 | 4 | `Zustaendigkeit.lean`, `keine_revision_als_behoerde` | „Kein Organ, das für sie Revision erheben könnte“: gemeint ist nur die Revision der Gemeinde nach Art 133 Abs 1 Z 1. Das belangte Organ kann Amtsrevision erheben (Abs 6 Z 2), die Gemeinde nach Art 119a Abs 9. |
| 13 | 4 | `Bezuege.lean`, Kopf | „Die Funktionen nehmen den Stichtag und `angelobtAb2021`“: `verzicht`, `widerrufWirktAb`, `vizeProzent`, `auszahlung` tun das nicht. |
| 14 | 4 | `Bezuege.lean`, `verzicht_nicht_nach_frist` | Docstring „sobald die Frist verstrichen ist“; die Hypothese ist nur `heute` ab dem Monatsersten. |
| 15 | 4 | `Zustaendigkeit.lean`, `## Befunde` | „Beim Bürgermeister gibt es keine Obergrenze“: gemeint ist kein fester Höchstbetrag in Euro. |
| 16 | 4 | `Geschaeftsgang.lean`, `uebergangAufGemeinderat` | Rechnet § 56 Abs 3 ab 1.9.2025; die genannte Fassung `LOO40027107` gilt laut Nachbarmodul ab 1.9.2026, der Kopf sagt zur Vorfassung nichts. |

In Ordnung: Grenzen in § 56 Abs 2 Z 2, 3, 7, 8, 13 und § 58 Abs 2 Z 7, 10 („jedenfalls“, „höchstens“, Schlussteil), Tabelle § 34 Abs 2,
1 bis 3 %, 40 und 25 %, Quoren, Viertel, ein Mitglied im Prüfungsausschuss, § 64 Abs 3, Fristen in §§ 59, 63a, 91.

## Blind gerechnete Grenzfälle

| Funktion | Eingabe | Eigenes Ergebnis | Modell |
|----------|---------|------------------|--------|
| `vergabe` (E = 3 Mio €) | 2 000 / 2 000,01 / 30 000 / 30 000,01 € | Bgm / Vorstand / Vorstand / GR; 2 500 € Vorstand, außer Z 4 | stimmt, Fund 4 |
| `vergabe` (E = 4 000 001 €) | 2 000,00 / 2 000,01 € | Bgm / Vorstand | stimmt |
| `foerderung` | 2 500 €; E = 2 Mio: 1 000 / 1 000,01 € | GR; Vorstand / GR | stimmt |
| `abschreibung` (E = 3 Mio €) | 15 000 / 15 000,01 € | Vorstand / GR | stimmt |
| `mahnklage` | 2 000 / 2 000,01 € | Bgm / Vorstand | stimmt |
| `vizeProzent` | 3 000 Einw., 1.; 1 000 Einw., 3. | 17 %; kein Satz | stimmt |
| `vizeAufwand` | Stichtag 30.9.2021 | alte Fassung | `none`, stimmt |
| `sitzungsgeldHoeheZulaessig` | 1 %, 3 %, 3 % + 1 Cent, 4 % | ja, ja, nein, nein | stimmt |
| `verzicht` | 10.3./15.3.2027, kein Bescheid | ab 1.4., bis 12.4. schwebend | stimmt, Fund 2 am freien Tag |
| `vorstandBeschlussfaehig` / Ausschuss | 4 von 8 | ja / nein | stimmt |
| `schriftlichRechtzeitig` | 4.1.2027; Antwort 4.3. / 5.3. | ja / nein | stimmt |
| `durchfuehrbar` | Beschluss 4.1.; 31.1. / 1.2. | nein / ab 1.2. (1. oder 2.2. vertretbar) | stimmt (Lesart) |
| `berichtZustellungRechtzeitig` | unterfertigt 4.1.; 1.3. / 2.3. | ja / nein; frühere Einladung zählt | stimmt |

Die sieben öffentlichen Fragen: Ja/Nein wie im Modell; Vorbehalt bei Frage 1 (Fund 4).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `vertretungsmacht` unterscheidet Verfahrenshandlung (ja, VwGH 95/17/0206) und Rechtsgeschäft (bei fremder Zuständigkeit offen); Abschnitt „Spannungen“ mit OGH RS0014664 |
| 2 | `verzichtOhneWiderruf`: am freien Fristende ohne und mit Bescheid gleich offen; ein Bescheid zählt erst ab seinem Tag |
| 3 | Zitat aus 2005/07/0100 ersetzt durch den Rechtssatz zu § 58 Abs 1 GdO 1990 (95/17/0206) |
| 4 | `vergabe` mit Eingabe `laufend` (§ 58 Abs 2 Z 4); Frage 1 nennt die Annahme |
| 5 | `Stelle.stellvertretung` |
| 6 | `ausschussSchriftRechtzeitig` mit Tag der Unterfertigung; offen, wenn die Rechnungen auseinandergehen |
| 7 | `sitzungsgeldAnspruch` mit Mitgliedschaft und Teilnahme |
| 8 | § 34 Abs 5, 6, 8 ohne `angelobtAb2021` |
| 9 | Eingabe `widerruf`; Befristung und teilweiser Verzicht unter „Nicht modelliert“; künftiger Bescheid zählt nicht |
| 10 | `kurzfristig` mit Ende vor Beginn `none`; Einladung vor Unterfertigung `offen` |
| 11 | Eingabe `eigenerWirkungsbereich`; Docstring zu § 57 Abs 1a |
| 12 bis 15 | Docstrings, Kopf und Befund berichtigt; Satz neu als `verspaeteter_bescheid_hindert_nicht` |
| 16 | Kopf nennt den Beginn für § 56 Abs 3 |
