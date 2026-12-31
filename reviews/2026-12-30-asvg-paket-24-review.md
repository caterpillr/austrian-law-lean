# Review ASVG Paket 24 (§§ 713 bis 773), Branch asvg-24

Inoffiziell, keine Rechtsauskunft. Nur gelesen: nichts gebaut, nichts geändert.

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 1 |
| K2 (unehrlicher Typ, Umkehrschluss, Widerspruch) | 4 |
| K3 (fehlende Prüfung) | 2 |
| K4 (Text) | 4 |

## K1

### K1.1 § 747 gilt nur bis 30. März 2027; Funktion und Frage sagen unbefristet „Nein“
`AustrianLawLean/ASVG/Anwendungsregeln718.lean:209` (`zuzahlung747`, `honorar747`), `AustrianLawLean/Fragen/PensionUebergang745.lean:28`; Modulkopf und Berichtstabelle „Heute noch wirksam“.

§ 809 Abs 2 ASVG (BGBl. I Nr. 20/2025): „§ 747 samt Überschrift tritt mit 31. März 2027 außer Kraft.“ RIS `NOR40269466`: 1. April 2025 bis 30. März 2027; die Abfrage zum 31. März 2027 liefert nichts.

Die Funktion hat keinen Tag und gibt auch ab 31. März 2027 „nein“ und das Honorar aus. Die Frage verspricht ohne Frist, dass keine Zuzahlung verlangt werden darf und die ÖGK zahlt.

Vorschlag: Tag als Eingabe, ab 31. März 2027 `offen`; Ende im Modulkopf („Fassung“, Geltung) und in der Antwort nennen („bis 30. März 2027“); Grenzbeispiel beidseitig. Vor dem 1. April 2025 galt eine andere Fassung (`NOR40262589`): vergleichen oder `offen`.

## K2

### K2.1 `zuzahlung747`: „nein“ allein wegen des Impfstoffs
`Anwendungsregeln718.lean:209`. § 747 Abs 1: „Die im niedergelassenen Bereich tätigen Ärztinnen und Ärzte, Gruppenpraxen bzw. Primärversorgungseinheiten sowie die selbständigen Ambulatorien sind berechtigt, Impfungen gegen SARS-CoV-2 mit dem vom Bund zur Verfügung gestellten und finanzierten Impfstoff … durchzuführen.“ Abs 2a nennt zusätzlich nur öffentliche Impfstellen von Land oder Gemeinde. Der Docstring zählt diese Stellen auf, die Funktion fragt sie nicht ab. Bundesimpfstoff im Spital oder Betrieb ergibt trotzdem „nein“.
Vorschlag: Impfstelle als Eingabe; außerhalb der genannten Stellen `offen`.

### K2.2 `iefSchuldet` sagt „false“, wo § 733 Abs 12 schweigt
`BeitragsrueckstandCorona733.lean:204`. „Abweichend von § 13a Abs. 2 IESG schuldet der Insolvenz-Entgelt-Fonds für die Beitragszeiträume Februar 2020 bis Mai 2021 … Dienstnehmerbeitragsanteile für nach § 733 gestundete Beiträge oder offene Ratenzahlungen …“. Außerhalb dieser Ausnahme (anderer Zeitraum, nicht gestundet) gilt § 13a Abs 2 IESG; der Fonds kann also sehr wohl schulden. `false` liest sich als „der Fonds schuldet nichts“.
Vorschlag: `Wertung` mit `offen` statt `false`, oder Name und Docstring auf „schuldet nach der Ausnahme des Abs 12“ und ein Satz dazu, was `false` nicht heißt.

### K2.3 Zwei Funktionen, zwei Zinssätze für 1. Juli 2021 bis 30. September 2022
`BeitragsrueckstandCorona733.lean:130` (`zinssatzAmTag`: Basiszinssatz + 2) gegen `ASVG/Verzugszinsen59.lean:85` (`zinssatzBp`: + 4 für 2021 und 2022, ohne Hinweis auf § 746 Abs 4). § 746 Abs 4: „Abweichend von § 59 Abs. 1 dritter Satz …“. PAKET.md: eine ältere Funktion zur selben Frage aus der neuen definieren, nicht widersprechen. Der neue Kopf vermerkt selbst, dass `Verzugszinsen59` den ermäßigten Satz nicht rechnet.
Vorschlag: Docstring und „Nicht modelliert“ in `Verzugszinsen59` auf `zinssatzAmTag` verweisen (oder dort die Datumsweiche einbauen) und das Ergebnis in `CORRECTIONS.md` vermerken.

### K2.4 § 131 Abs 1 Satz 2: `Kostenerstattung` führt eine aufgeschobene Fassung als geltend
`ASVG/Kostenerstattung.lean:15, :105, :141` gegen § 718 Abs 4: „§ 131 Abs. 1 tritt zu dem Zeitpunkt in Kraft, den die Bundesministerin … durch Verordnung festsetzt.“
Ich habe keine Verordnung gefunden (RIS BgblAuth, Suchwort „§ 718 Abs. 4“: 0 Treffer; Websuche ohne Ergebnis; kein Beweis des Fehlens). Ohne Verordnung gilt heute der Wortlaut davor (`NOR40196106`, Fassung 2018): 80 vH des Kassentarifs und Pauschbeträge, **ohne** den Satz „Abweichend davon … bei ärztlicher Hilfe in der Satzung die Höhe der Kostenerstattung … festzusetzen“.
Folge für `ASVG.Kostenerstattung`: Die Rechnung mit 80 % bleibt gleich. Falsch sind das Zitat als geltendes Recht, die Spannung bzw. der Befund zur Satzungshöhe nach Abs 1 Satz 2 und der Grund bei `@nicht-modelliert …/p131/abs1/satz2`. Der Fehler bestand schon vor dem Paket; das Paket benennt ihn im Bericht, lässt aber beide Module nebeneinander stehen.
Vorschlag: im selben Paket in `Kostenerstattung` vermerken (Satz 2 nach § 718 Abs 4 noch nicht in Kraft, keine Verordnung gefunden) und das Zitat als aufgeschobene Fassung kennzeichnen.

## K3

### K3.1 § 745 Abs 4 / § 236 Abs 4b: Rechtsprechung nicht gefunden, Präsenzdienst fehlt
`PensionStichtag745.lean:23, :99`; Frage `PensionUebergang745.lean:16`.
Der Kopf meldet für „540 Beitragsmonate“ 0 Treffer, gesucht nur in Rechtssätzen. PAKET.md verlangt dann `--entscheidungstexte`. Damit liefert „236 Abs 4b“ 19 Treffer (Justiz). Gelesen (auszugsweise):
* **OGH 10 ObS 118/21g** (16. 11. 2021), Rz 19 und 21: Die Abschlagsfreiheit gilt bei allen Pensionsarten (auch Schwerarbeit, Sonderruhegeld, geminderte Arbeitsfähigkeit) und nur für Stichtage ab 1. Jänner 2020.
* **OGH 10 ObS 35/23d** (25. 4. 2023): 537 Erwerbsmonate und 8 Monate Präsenzdienst reichen nicht; Ersatzzeiten für den Präsenzdienst zählen nicht (mit Verweis auf 10 ObS 175/21i und 10 ObS 24/22k).

Das Modell rechnet hier nicht falsch, aber weder Docstring noch Frage sagen, dass Präsenz- und Zivildienst nicht zählen. Auf der Altersgrenzen-Seite (`ASVG-22`) zählen sie für die „540 Beitragsmonate“ einer anderen Pension mit. Wer das verwechselt, hält sich fälschlich für abschlagsfrei.
Zur Kernfrage „Anspruchsvoraussetzungen“: Die Lesart „nur die 540 Monate, Alter und Stichtag dürfen später liegen“ ist in Spannungen und Annahmen gekennzeichnet. Dazu passen zwei Gewerkschafts-Merkblätter von 2021 (keine amtlichen Quellen). Ich habe keine Entscheidung gefunden, die die Frage behandelt; die OGH- und OLG-Texte wiederholen nur den Wortlaut. `offen` halte ich nicht für nötig.
Vorschlag: beide Entscheidungen ins Modul; Präsenz-/Zivildienst im Docstring und in der Antwort ausschließen („Präsenz- und Zivildienst zählen nicht“, Satzgrenze beachten); Satz mit 537 + 8; die Gegenlesart (auch Alter bis Ende 2021) als Satz oder Halbsatz benennen.
Nur nennen: Parallelregeln § 120 Abs 7 GSVG, § 111 Abs 8 BSVG.

### K3.2 § 745 Abs 4: „dabei nicht anzuwenden“ ohne Gegenlesart
`PensionStichtag745.lean:114`. Wer die 540 Monate hat, aber erst zum Regelpensionsalter geht (kein Abschlag möglich, viele Frauen der älteren Jahrgänge), bekommt nach dem Modell und Befund keinen Frühstarterbonus. Ob „dabei“ auch gilt, wenn § 236 Abs 4b gar nichts bewirkt, ist eine Auslegung; sie steht nirgends als Annahme.
Vorschlag: als Lesart mit Gegenlesart ausweisen, Materialien zu BGBl. I Nr. 28/2021 lesen.

## K4

1. `PensionStichtag745.lean:54`: Grund zu § 727 Abs 1 Z 2 ist falsch („Vorschrift über Betriebspensionen“). § 689 Abs 9: „Für Meldeverstöße nach § 114 Abs. 1 Z 2 bis 6 im Zeitraum vom 1. Jänner 2019 bis zum Ablauf des 31. März 2020 sind keine Säumniszuschläge vorzuschreiben.“
2. `Anwendungsregeln718.lean:89`: „nur in damals offenen Verfahren“ steht nicht in § 725: „… ist auch auf Sachverhalte anzuwenden, die vor seinem Inkrafttreten verwirklicht wurden.“ Die Einschränkung auf offene Verfahren hat nur § 722 Abs 2.
3. `PensionStichtag745.lean:193` (ebenso das Beispiel): 28,80 € sind nicht der „neue Bonus“ laut 10 ObS 83/21k, sondern der vom Kläger selbst errechnete Betrag (Rz 27); die Versicherung hatte den Bonus abgelehnt, der OGH ließ ihn offen. Vorschlag: als Beispielwert bezeichnen.
4. `BeitragsrueckstandCorona733.lean:123` (Docstring `zinsfrei733`): „Für andere Zeiträume und spätere Tage sagt § 733 nichts“ stimmt nicht; Abs 9 macht Beiträge beliebiger Zeiträume mit Beihilfe- oder Vergütungsanspruch verzugszinsenfrei. Vorschlag: „diese Funktion rechnet nur Abs 1, 2, 5 und 7“.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `verschonung` | § 236 Abs 4b (2021), § 745 Abs 4 | stimmt (540, höchstens 60, „sich nicht decken“ als Annahme); Präsenzdienst K3.1 |
| `pensionNach` | § 236 Abs 4b | stimmt |
| `bonus262a` | § 745 Abs 4, 5; § 262a | Stichtag „nach dem 31. Dezember 2021“ stimmt; „dabei“ K3.2 |
| `ersteAnpassungGestaffelt` | § 745 Abs 3 | stimmt |
| `zaehle`, `schwerarbeitsmonate` | § 736 Abs 10 Satz 1 | stimmt für heutige Stichtage (240, nur Kurzarbeit ohne Schwerarbeit) |
| `bonus726` | § 726 Abs 3 | stimmt (bis 31. 12. 2020, günstiger) |
| `zinsfrei733` | § 733 Abs 1, 2, 5, 7 Satz 1 | stimmt; Docstring K4.4 |
| `zinssatzAmTag` | § 746 Abs 4 | stimmt (+2, beide Tage eingeschlossen); Widerspruch K2.3 |
| `faelligNachVerguetung`, `folgenlosNachVerguetung` | § 733 Abs 9 | stimmt |
| `anfechtungAusgeschlossen` | § 733 Abs 11, RS0134278, RS0134282 (Zitate nicht neu geladen) | stimmt mit Wortlaut |
| `iefSchuldet` | § 733 Abs 12 Satz 1 | Zeiträume, vier Jahre (Annahme) stimmen; `false` K2.2 |
| `faelligBeiInsolvenz` | § 733 Abs 12 Satz 2 | stimmt |
| `altesErstattungsrecht` | § 718 Abs 3 | stimmt |
| `neueFassung131`, `verordnungZuErlassen` | § 718 Abs 4 | stimmt; „und“ richtig |
| `kuendigungVerboten` | § 718 Abs 15 Satz 1 | stimmt |
| `telearbeitsRegel` | §§ 734, 752 Abs 1, 3 | stimmt (11. 3. 2020 bis 31. 3. 2021) |
| `zuzahlung747` | § 747 | K1.1, K2.1 |
| `honorar747` | § 747 Abs 2, 2a, 3 | Beträge stimmen; Befristung K1.1 |

## Weitere Schwerpunkte

* **§ 718 Abs 3, 15, § 726 Abs 3, Telearbeit:** Bedingungen vollständig. Offene Anträge zu § 726 Abs 3 und §§ 739, 762 sind zeitlich vorbei (Antragsjahr); Unfallleistungen nach der COVID-Telearbeitsfassung können noch laufen, das Modul erfasst den Zeitraum.
* **§ 735:** nicht „fehlt im RIS“, sondern heute außer Kraft; zum 1. September 2022 liefert das RIS `NOR40246244` (Risiko-Attest). Satz im Paketbericht berichtigen.
* **„Nicht modelliert“:** rund 25 Tags am Normtext (§§ 716, 718, 722, 724, 725, 727, 729, 730, 733, 736, 737, 738, 739, 744, 752 bis 756, 759a, 760, 761, 768 bis 773). Falsch: K4.1, K4.2. Pensionsanpassungen: Grund trägt für laufende Leistungen (im Betrag enthalten).
* **stand/:** 55 neue Einträge, keiner entfernt, keine Dokumentnummer und kein Hash geändert. § 236: nur `historisch: NOR40218686` ergänzt, geltende `NOR40228013` unverändert; der Zwischenspeicher zeigt 1. 1. 2020 bis 31. 12. 2021. In Ordnung.
* **Fragen und Befunde:** Frage 1 siehe K3.1; „was bleibt“ (Antrittsalter und Pensionsvoraussetzungen ändern sich nicht) wäre ein nützlicher Halbsatz. Frage 2 und beide Befunde sind für Laien in Ordnung. Frage 3 siehe K1.1.
* **Übersichtsseiten:** keine fehlende Zeile gefunden.
* **Werkzeuge:** `vorpruefung.py` 0 Hinweise; `stellen.py --streng` (drei Module) 188/188, 377/377, 0/0; `stellen.py` 0 Fehler (217 Warnungen im Gesamtbestand); `hinweise.py` 0; `zitate.py --offline` OK; `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` kein Treffer zu §§ 718, 733, 745.

## Nicht geprüft

* Bau, Beweise, Mutation, Gate, Link-Prüfung.
* Materialien (BGBl. I Nr. 28/2021, 98/2019); VwGH, VfGH.
* Wortlaut von RS0133765, RS0134278, RS0134282 gegen das RIS.
* §§ 70, 70a in der Fassung 2019; § 341-Gesamtvertrag und Leistungskatalog.
* § 736 Abs 10: Fall, in dem Kurzarbeitsmonate vor dem (verlängerten) Fenster liegen (erst bei Stichtagen um 2040).
* „Behobene Funde“ früherer Reviews: keine mitgeliefert.
