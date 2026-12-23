# Bericht: FinStrG Paket 6, §§ 89 bis 97 (Beschlagnahme, Datenträger, Durchsuchung), 23. 12. 2026

Branch `finstrg-paket-6`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Beschlagnahme.lean`: §§ 89 bis 92, 96 (Voraussetzungen, Berufsgeheimnis, Verteidigung, Bankgeheimnis, Briefe und Post, Versiegelung, Freigabe, Verwertung, Rückgabe, Einsicht in die Bücher, Beschwerde).
* `FinStrG/Datentraeger.lean`: §§ 92a bis 92h, § 265 Abs 10 lit b (Handy und Computer, seit 2026).
* `FinStrG/Durchsuchung.lean`: §§ 93 bis 95, 97 (Hausdurchsuchung, Personendurchsuchung, Vertrauenspersonen, Beschwerde).
* `Fragen/FinanzstrafrechtErmittlung.lean`: sieben Fragen.
* `site/fehler/finstrg-92a-92b-92d-92g-verweise-datentraeger.md`: vier Verweise auf die falsche Stelle.

Wiederverwendet: `StGG.Hausrecht` (24 Stunden, Raumarten), `BAO.Fristen` (14 Tage), das Bankgeheimnis nach § 38 BWG (Brücke `bankgeheimnis_wie_38_bwg`), `Geltung`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `geboten`, `formGedeckt` | § 89 Abs 1, 2, § 96 | „wenn dies zur Sicherung des Verfalls oder zur Beweissicherung geboten ist“; „ohne daß es hiezu einer besonderen Anordnung bedarf“ |
| `schutzLaesstZu` | § 89 Abs 3 | „begründeter Verdacht besteht, daß dieser selbst Beteiligter, Hehler oder Begünstigender in bezug auf das Finanzvergehen ist“ |
| `verteidigungsschutz` | § 89 Abs 4 Satz 1 | „in keinem Fall der Beschlagnahme“; „auch wenn sich diese Gegenstände in der Verfügungsmacht des Beschuldigten oder anderer an der Tat Beteiligten befinden“ |
| `bankgeheimnisLaesstZu` | § 89 Abs 4 Satz 2 | „ausgenommen Finanzordnungswidrigkeiten, die mit Finanzvergehen, für die das Bankgeheimnis aufgehoben ist, unmittelbar zusammenhängen“ |
| `sendungLaesstZu` | § 89 Abs 8, 9 | „nur in den Fällen einer Hausdurchsuchung oder Festnahme“; „eines Schmuggels oder einer Hinterziehung von Eingangs- oder Ausgangsabgaben“ |
| `zuVersiegeln` | § 89 Abs 5 | „ohne weitere Untersuchung unter Siegel“; „oder der Beschuldigte“ |
| `freigabeErlaubt` | § 89 Abs 7 | „wenn ein Geldbetrag erlegt wird, der dem Wert dieser Gegenstände entspricht“; „hat insbesondere zu unterbleiben“ |
| `verwertungErlaubt` | § 90 Abs 2, 3 | „raschem Verderben oder einer erheblichen Wertminderung“; „für Beweiszwecke benötigt werden“ |
| `rueckgabepflicht` | § 91 Abs 2 | „unverzüglich zurückzugeben, wenn die Aufrechterhaltung der Beschlagnahme nicht gerechtfertigt ist“ |
| `buechereinsicht`, `abschrift` | § 92 | „sofern hiedurch die Tatbestandsermittlung nicht beeinträchtigt und das Verfahren nicht ungebührlich verzögert wird“; „wenn nicht Verdunkelungsgefahr oder Verabredungsgefahr besteht“ |
| `geltungsumfang` | § 265 Abs 10 lit b | „In allen anderen Fällen gelten § 92e, § 92g und § 92h sinngemäß.“ |
| `datenbeschlagnahme`, `sofortigeEinsicht` | § 92b Abs 1, 3, 5 | „bedarf einer schriftlichen Anordnung des Vorsitzenden eines Spruchsenates (§ 65 Abs. 1)“; „wenn andernfalls der Verlust des Datenträgers und der darauf oder an anderen Speicherorten (Abs. 1 Z 2) gespeicherten Daten zu befürchten wäre“ |
| `berichtSpaetestens`, `nachBericht` | § 92b Abs 5 | „längstens jedoch binnen 14 Tagen“; „nicht vorgelegen oder weggefallen sind“ |
| `ergebnisseZuVernichten` | § 92b Abs 10 | „weil festgestellt wird, dass kein Verdacht vorgelegen ist“ |
| `jetztZuLoeschen` | § 92d Abs 3 | „nach rechtskräftiger Beendigung des Verfahrens“ |
| `alsBeweisVerwertbar` | § 92f Abs 1 | „wenn die Ermittlungsmaßnahme rechtmäßig angeordnet (§ 92b Abs. 3 und Abs. 5) wurde“ |
| `zugriffErlaubt` | § 92g | „außer im Fall des § 92b Abs. 5 nicht zugegriffen werden“ |
| `hausdurchsuchung` | § 93 Abs 1, 2, 4 | „eine eines Finanzvergehens, mit Ausnahme einer Finanzordnungswidrigkeit, verdächtige Person“ |
| `personendurchsuchung`, `durchfuehrungKorrekt` | § 93 Abs 3, § 95 | „hohe Wahrscheinlichkeit für die Innehabung“; „nur von Personen desselben Geschlechts“ |
| `zuzuziehen`, `aufVertrauenspersonWarten` | § 93 Abs 5 | „bis zu zwei“; „sofern hiedurch nicht die Amtshandlung unangemessen verzögert oder ihr Erfolg gefährdet wird“ |
| `beschwerdestelle` | § 93 Abs 7 | „in seinem Hausrecht betroffen ist“ |

Nach dem Review kamen dazu: `bankschranke` (§ 89 Abs 4 Satz 2), `ohneAnordnungMoeglich` (§ 92b Abs 5 Satz 1), `abgesondertAnfechtbar` (§ 92 Satz 3, § 92b Abs 9, § 92e Abs 6), `nachVernichtungsantrag` (§ 92h Abs 5 Satz 2) und die Gegenlesarten unten.

Nicht aus dem Gesetz, sondern aus der Rechtsprechung: wer den Bescheid bekämpfen darf (`darfBeschlagnahmeAnfechten`, VwGH Ra 2026/16/0048, VfGH E 555/2020), an wen zurückzugeben ist (VwGH 2003/16/0119), dass eine Finanzordnungswidrigkeit auch für die Suche nach Beweismitteln nicht reicht (VwGH 97/14/0153, als Nebenbemerkung 97/14/0111), dass die Hausdurchsuchung (VwGH 97/14/0154) und die Beschlagnahme zur Sicherung des Verfalls (VwGH 88/16/0075) verhältnismäßig sein müssen.

## Befunde

* **Handy seit 2026 nur mit Anordnung des Vorsitzenden eines Spruchsenates.** In laufenden Verfahren gilt das für jede Beschlagnahme, die ab 1. Jänner 2026 angeordnet wird.
* **Kein sofortiger Zugriff auf Daten ohne zulässige Beschlagnahme.** Bei Gefahr im Verzug und drohendem Verlust darf die Finanzstrafbehörde vorläufig hineinschauen.
* **Unterlagen zur Information der Steuerberaterin waren bis 1. August 2016 auch ohne Bezug zur Verteidigung geschützt,** seither nicht mehr.
* **Verweise im Gesetz, die nicht passen:** § 92g verweist auf § 92b Abs 5; das Vorbild § 115k StPO meint die neuerliche Anordnung, und die steht im FinStrG in Abs 6. Drei weitere falsche Verweise (§ 92a Abs 2 Z 1, § 92b Abs 5, § 92d Abs 1) ändern am Ergebnis nichts.
* **Geschäftsräume sind bei der Hausdurchsuchung wie Wohnungen geschützt.**
* **Der Eigentümer darf den Bescheid bekämpfen, der Leasingnehmer nicht;** zurückgegeben wird die Sache dem, dem sie abgenommen wurde.

## Auslegungen, bitte prüfen

* **Verteidigungsunterlagen beim Beschuldigten (§ 89 Abs 4):** weit gelesen, nach den Materialien. Gegenlesart `verteidigungsschutzEng`.
* **Zugriff nach § 92g:** Abs 6 mitgelesen. Gegenlesart `zugriffErlaubtWortlaut`.
* **Beweis nach späterer Aufhebung (§ 92f):** `offen`.
* **Personendurchsuchung bei bloßer Finanzordnungswidrigkeit:** zulässig, weil § 93 Abs 3 sie nicht ausnimmt. Gegenlesart `personendurchsuchungEng`.
* **Bank selbst verdächtig (§ 89 Abs 4 Satz 2):** seit August 2016 `offen`, wo sich die Lesarten trennen (`bankschranke`).
* **Abwesenheit bei der Beschlagnahme (§ 89 Abs 5):** zählt nur beim Verschwiegenen. Gegenlesart `zuVersiegelnWeit`.
* **Verschlossener Brief bei der Post:** § 89 Abs 9 geht Abs 8 vor. Gegenlesart `sendungLaesstZuNebeneinander`.
* **Abschrift aus den Büchern (§ 92 Satz 2):** nur Verdunkelungs- und Verabredungsgefahr zählen. Gegenlesart `abschriftMitEinsicht`.
* **24 Stunden** ab der mündlichen Anordnung oder ab der Beschlagnahme oder Durchsuchung: `offen`, wo es darauf ankommt.
* **Suche nach Beweismitteln für eine Finanzordnungswidrigkeit:** nach dem VwGH unzulässig. Gegenlesart `hausdurchsuchungWortlaut`.
* **Unvollständige schriftliche Anordnung (§ 92b Abs 4), Daten in der Cloud ohne Anordnung (§ 92b Abs 5), Rechtsmittel Nichtbeschuldigter gegen Entscheidungen zur Auswertung:** `offen`.
* **Gefahr im Verzug:** Der VwGH verwendet zwei Formeln, in 96/16/0227 beide im selben Absatz; das Modell nimmt das Ergebnis als Eingabe.

## Gesucht

OGH, VwGH und VfGH nach Norm, beim VwGH auch nach Absätzen, und im Volltext; Suchworte, Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Verwertungsverbote nach § 98 Abs 4 (Paket 7), Mitwirkung beim Entsperren (§ 92c), Technik der Aufbereitung (§ 92d Abs 1), Befugnisse nach den Zollvorschriften (§ 97), Bankgeheimnis bei Daten einer Bank.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Sieben Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren, auf dem Stand mit eingemischtem main: ohne Fehler und Warnung.
* **Mutation** nach den Änderungen aus dem Review, getötete von gültigen Mutanten: Beschlagnahme 89 von 101, Datenträger 87 von 95, Durchsuchung 46 von 54. Alle Überlebenden bis auf einen vertauschen nur die Seiten von `Wertung.und` oder `Wertung.oder` und sind gleichwertig. Der eine (`zuVersiegelnWeit`, Ort des Gegenstandes verneint) ist danach durch zwei Beispiele in `versiegelung_lesarten` abgedeckt. Ohne gültigen Mutanten blieb `gelegenheitZurHerausgabe`; sie gibt nur eine Wertung weiter und ist durch Beispiele belegt.
* **Stille Ausnahmen:** Nach dem Review zu Paket 5 ist jede Funktion noch einmal darauf durchgesehen, ob eine Ausnahme oder eine offene Eingabe verloren geht. Behoben: Wer drei Vertrauenspersonen nennt, bekommt zwei; für die Versiegelung genügt der Einwand; Daten bleiben verwertbar, auch wenn das Gerät zurückzugeben ist, weil eine Kopie genügt; die Verhältnismäßigkeit ist Eingabe bei Personendurchsuchung und Datenträgern.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `zitate.py` für die neuen Module ohne Fehlzitat; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
