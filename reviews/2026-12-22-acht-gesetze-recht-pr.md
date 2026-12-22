# Semantisches Review (Recht): HG, IntG, Stmk. Fischereigesetz, TÄG, ZTG, Landtagswahl Salzburg, Tirol, Kärnten

Geprüft: Modelle, Befunde, Fragen und Fälle gegen die Gesamtfassungen (Gesetz, Modell, Prosa). Kein Netz, kein Build;
Rechtsprechung nicht neu abgefragt. Klasse 1 = falsches Ergebnis, 2 = wesentliche Lücke oder Überbehauptung, 3 = klein.

## Gelesene Übergangsbestimmungen

* Übergang gelesen: HG 2005 §§ 80 (Abs 12 bis 27, auszugsweise), 82a bis 84
* Übergang gelesen: IntG §§ 27, 28 (dazu § 16c Abs 2)
* Übergang gelesen: Stmk. Fischereigesetz 2000 §§ 28 bis 30
* Übergang gelesen: TÄG §§ 42, 43
* Übergang gelesen: ZTG 2019 §§ 115 bis 117
* Übergang gelesen: Sbg. LTWO 1998 §§ 111 bis 113 (Inkrafttreten); kein Tatzeit-Übergang zum Wahlausschluss gefunden
* Übergang gelesen: Tir. LWO 2017 § 4 und Inkrafttretensbestimmungen am Ende; kein Tatzeit-Übergang gefunden
* Übergang gelesen: Ktn. LTWO §§ 90, 91 und die Novellenartikel XV (LGBl 25/2017), LVI (47/2025), VII (65/2026)

## Klasse 1

### 1.1 IntG: § 28 Abs 1 gilt beim Sozialhilfebezug nicht (§ 16c Abs 2)

Dateien: `IntG/Zielgruppen.lean` (`anwendbar4bis6`, `deutschkursParagraph4`, `mitwirkungspflichtParagraph6`,
`erklaerungspflichtParagraph6`, Satz `altfall_wertekurs_mit_sozialhilfe`, Befund „Altfälle“, Kopf); mitbetroffen
`Faelle/Integrationspflicht.lean` (Teil „Person B“, `person_b_altfall`).

Wortlaut: § 16c Abs 1: „Asylberechtigte (§ 3 Z 1), subsidiär Schutzberechtigte (§ 3 Z 2) und Drittstaatsangehörige (§ 3 Z 3),
die Leistungen der Sozialhilfe … in Anspruch nehmen …, haben sich im Rahmen einer verpflichtenden Integrationserklärung …
zu verpflichten und unterliegen während des aufrechten Bezugs von Leistungen der Sozialhilfe, die an die Bereitschaft zum
Einsatz der eigenen Arbeitskraft geknüpft sind, der Pflicht …“. Abs 2: „Auf Personen gemäß Abs. 1 ist § 28 Abs. 1 dieses
Bundesgesetzes nicht anzuwenden.“

Modell: Ein Altfall (Status vor dem 1. 1. 2015) mit `sozialhilfeMitArbeitsbereitschaft := true` bekommt für Deutschkurs,
Mitwirkungspflicht und Erklärung `nein`, und der Satz beweist das. Nach § 16c Abs 2 ist § 28 Abs 1 auf ihn nicht anzuwenden;
die §§ 4 bis 6 gelten also. Dass § 16c „nicht modelliert“ ist, deckt ein hartes `nein` nicht.

Vorschlag: In `anwendbar4bis6` den Sozialhilfebezug nach § 16c Abs 2 berücksichtigen (dann `ja`), Satz, Befund, Kopf und
Fall berichtigen. Die Personen nach § 16c Abs 1 sind alle Bezieher von Sozialhilfe, die Arbeitsbereitschaft begrenzt erst den
zweiten Halbsatz: Das Feld `sozialhilfeMitArbeitsbereitschaft` ist dafür zu eng (Bezug ohne diese Knüpfung: eigene Eingabe
oder `offen`).

### 1.2 Kärnten: Wahlausschluss ohne Tatzeit

Dateien: `KtnLWO/Wahlrecht.lean` (`ausschluss`, `waehlbar`, `Urteil`), `LTWO/Ausschluss.lean` (`schliesstAus`), soweit für
Kärnten verwendet.

Wortlaut: Art. XV Abs 2 (LGBl 25/2017): „§ 39 K-LTWO in der Fassung des Gesetzes LGBl. Nr. 85/2013 ist auf bis zum Tag des
Inkrafttretens des Art. V Z 6 mit Vorsatz begangene und von Amts wegen zu verfolgende gerichtlich strafbare Handlungen
anzuwenden. § 39 K-LTWO in der Fassung des Art. V Z 6 ist nur auf nach dem Tag des Inkrafttretens des Art. V Z 6 mit Vorsatz
begangene … Handlungen anzuwenden.“

Modell: Es gibt keine Eingabe zur Tatzeit; alte Taten werden nach den heutigen Schwellen mit `nein` oder `ja` beantwortet.
Weder Kopf noch „Nicht modelliert“ nennen den Übergang.

Vorschlag: Tatzeit als Eingabe; für Taten bis zum Inkrafttreten `offen` (die frühere Fassung liegt nicht vor) und den
Übergang im Kopf nennen. Das Datum des Inkrafttretens (Monatserster nach der Kundmachung) vorher an der Kundmachung prüfen.

### 1.3 HG: Mindeststudienleistung erst für Zulassungen ab Wintersemester 2022/23

Dateien: `HG/Erloeschen.lean` (`erloeschenMindest`, `erloeschenStichtag`, `erlischt`, Befund zum Vergleich mit dem UG),
`Fragen/PaedagogischeHochschule.lean` (`frage_mindeststudienleistung`), `site/befunde.md` („Pädagogische Hochschule und
Universität rechnen …“); über den Grund auch `HG/Zulassung.neuzulassung .mindeststudienleistung`.

Wortlaut: § 80 Abs 20 Z 6 HG: „§ 63a, § 63b Abs. 1 und 2 und § 59 Abs. 1 Z 2a sind für jene Studierenden anzuwenden, die ab
dem Wintersemester 2022/23 zu einem Bachelorstudium zugelassen werden.“

Modell: Keine Eingabe zum Zulassungssemester; bei früher Zugelassenen mit zu wenigen Punkten ergibt sich `ja` (erloschen).
Genannt ist nur das Übergangsrecht des UG.

Vorschlag: Zulassungssemester als Eingabe (vorher `nein`), Sätze, Frage und Befunde anpassen.

## Klasse 2

### 2.1 IntG: Integrationsvereinbarung vor dem 1. 10. 2017

`IntG/Vereinbarung.lean` (`Modul1Fall.verzug`, `fristEnde`), `IntG/Strafen.lean` (`tatbestandsmaessigAbs1`). § 27 lässt die
§§ 7 bis 16 erst mit 1. Oktober 2017 in Kraft treten („§ 9 Abs. 1 bis 4 … tritt mit 1. Oktober 2017 in Kraft“). Bei einer
Ersterteilung davor liefert das Modell Verzug `ja`, obwohl dafür früheres Recht und die Übergangsregel maßgeblich sein
können. Vorschlag: für solche Fälle `offen` und den Übergang im Kopf nennen.

### 2.2 HG: „alle Voraussetzungen erfüllt“ ohne § 52a

`HG/Zulassung.lean` (`voraussetzungen`): Der Doc-Kommentar sagt „`ja` = alle Voraussetzungen erfüllt“. Für Masterstudien
verlangt § 52a zusätzlich den Bachelorabschluss (beim Lehramt „zusätzlich zu § 52 Abs. 2“). Das steht auch nicht unter
„Nicht modelliert“. Vorschlag: auf Bachelorstudien beschränken und § 52a ausweisen.

### 2.3 HG: hartes `nein` nach der Nachfrist trotz abweichender allgemeiner Frist

`HG/Fristen.lean` (`zulassungMoeglich`, `nach_nachfrist_nein`, Befund „Erst nach dem Ende der Nachfrist … steht nein“).
§ 51 Abs 2 erlaubt dem Rektorat eine „abweichende Regelung für die allgemeine Zulassungsfrist“ auch für Bachelorstudien
(Z 2 ergänzende Studien, Z 3 Mobilitätsprogramme, Z 4 Aufnahme- und Eignungsverfahren). Das steht unter „Nicht modelliert“,
Funktion und Befund sagen aber ohne Vorbehalt `nein`. Vorschlag: Eingabe „abweichende Frist“ (dann `offen`) oder den
Vorbehalt in Befund, Satz und Frage.

### 2.4 TÄG: „ohne Eintragung nie befugt“ trotz § 5 Abs 3

`TAeG/Berufsberechtigung.lean` (`ergebnis`, `ohne_eintragung_nicht_befugt`, Befund), `site/befunde.md`. § 5 Abs 3 nimmt von
Abs 1 auch Personen aus, die im Herkunftsstaat berechtigt sind und ausschließlich als Universitätspersonal der
Vetmeduni Wien oder in einem internationalen Austauschprogramm tätig werden. Das Modell kennt dafür keine Eingabe und
antwortet `nichtBefugt`; `site/befunde.md` nennt als Ausnahme nur die Dienstleistung. Vorschlag: Eingabe mit Ergebnis
`nichtModelliert`, sonst den Vorbehalt in Satz und beide Befunde.

## Klasse 3

* `Fragen/FreieBerufeZugang.frage_teilzeit_sechs_jahre`: Die Antwort auf „Reicht das für die Befugnis?“ beginnt nicht mit
  Nein. Zudem reicht die Praxis allein nie für die Befugnis (weitere Voraussetzungen des § 6). Vorschlag: „Nein: …“ und „für
  die Praxis“.
* `Fragen/PaedagogischeHochschule.frage_neuzulassung_nach_wiederholung`: „Darf ich …?“ wird mit „Für Studien, bei denen …“
  beantwortet. Vorschlag: „Nein für Studien, … ; für andere sperrt Abs 6 nicht“.
* `site/befunde.md`, „Drei Wahlzahlen für denselben Wahlkreis“: Es sind zwei (286 und 334), wie im Kopf von
  `LTWO/Mandate.lean`. Vorschlag: „Zwei Wahlzahlen“.
* `ZTG/Befugnis.lean`: § 117 Abs 5 (Zulassung zur Prüfung nach dem Gesetz von 1957: Befugnis „ist … zu verleihen“) ist nicht
  erwähnt. Außerdem ist die Nummer „(7)“ unter den Annahmen zweimal vergeben.
* `StmkFischG/Fischerkarte.lean` (`ermaessigung`): Die Weitergeltung alter ermäßigter Karten nach § 28a Abs 1 ist nicht
  erwähnt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1.1 IntG § 16c Abs 2 | Behoben: Eingabe `sozialhilfe`, `anwendbar4bis6` berücksichtigt den Bezug; Satz `altfall_mit_sozialhilfe` ersetzt den bisherigen Satz. Bei der Schlussprüfung nachgezogen: Kopf, Modultabelle und der Fall `Faelle/Integrationspflicht.lean` nannten § 16c Abs 2 noch nicht; das Inkrafttreten (1. 6. 2019) ist als Annahme genannt. |
| 1.2 Kärnten, Tatzeit | Behoben: Eingabe `tatNachNovelle`; laufendes Urteil wegen einer alten Tat ergibt `offen` (`ktn_alte_tat_offen`), Abschnitt „Übergang“. Ein Datum wird nicht gerechnet. |
| 1.3 HG § 80 Abs 20 Z 6 | Behoben: Eingabe `zulassungAbWs2022` in `erloeschenStichtag`, Satz `vor_ws2022_kein_erloeschen`; Frage und Befund ergänzt. |
| 2.1 IntG vor 1. 10. 2017 | Behoben: Verzug höchstens `offen` (`verzug_vor_2017_offen`). |
| 2.2 HG § 52a | Prosa: auf Abs 1 und 2 (Bachelor) beschränkt, § 52a unter „Nicht modelliert“. |
| 2.3 HG § 51 Abs 2 | Als Annahme im Kopf genannt, Funktion unverändert. |
| 2.4 TÄG § 5 Abs 3 | Behoben: Eingabe `ausnahmeAbs3`, Ergebnis `nichtModelliert`. |
| Klasse 3 | Fragen, „Zwei Wahlzahlen“, ZTG-Nummerierung und § 117 Abs 5, § 28a Abs 1 Stmk. FischG ergänzt. |

Eine Schlussprüfung hat die Behebungen zu 1.1 bis 1.3, 2.1 und 2.4 gegen den Wortlaut in der Gesamtfassung gelesen und keinen Widerspruch gefunden.
