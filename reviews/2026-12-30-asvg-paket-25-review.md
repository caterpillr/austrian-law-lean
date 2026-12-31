# Review ASVG Paket 25 (§§ 774 bis 828, Anlagen 1 bis 12), Branch asvg-25

Stand 30. Dezember 2026, nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

| Klasse | Zahl |
|---|---|
| K1 falsches Rechtsergebnis | 0 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 5 |
| K3 fehlende Prüfung | 4 |
| K4 Text | 5 |

Keine Abweichung bei den Werten 2023 bis 2027 (Prozent, Grenze „nicht mehr als/über“, Fixbetrag), bei allen 73 Einträgen der Anlage 1 (Nummer, Unternehmen, Bedingung), bei § 798 Abs 2 (Daten), § 817 (Daten), § 810 Abs 5 / § 824 Abs 3 (alle drei Jahre, auch laufende Leistungen) und § 795 Abs 3.

## K2

### K2.1 Haut und Asthma: „ja“ ohne tatsächliche Aufgabe der Tätigkeit
`AustrianLawLean/ASVG/Berufskrankheitenliste.lean:289, 301` (`aufgabeDerTaetigkeitErzwungen`, `voraussetzungen`).
Das Modul zitiert selbst RS0084346 (am RIS geprüft): „Die Aufgabe der schädigenden Erwerbstätigkeit ist daher Voraussetzung für den Eintritt des Versicherungsfalles, sie bildet ein Tatbestandsmerkmal dieser beiden Berufskrankheiten.“ Wer zur Aufgabe gezwungen wäre, aber weiterarbeitet, bekommt `ja`.
Vorschlag: zweite Eingabe `taetigkeitAufgegeben` (Nr 1.6 und 2.1, nicht bei der Ausnahme Allgemeinerkrankung), oder Feld und Docstring ausdrücklich als „erzwungen und erfolgt“ fassen. Befunde-Zeile (`site/beitraege/befunde/ASVG-25.md`) und `frage_hautausschlag`: „erst, wenn Sie die Tätigkeit deshalb aufgeben (müssen)“.

### K2.2 Falscher Satz zu Versicherungsfällen vor dem 1. März 2024
`Berufskrankheitenliste.lean:7`: „Ein früherer Versicherungsfall wird nur nach § 798 Abs 2 beurteilt.“ Ebenso der Bericht unter „Offen“ („nur nach § 798 Abs 2 beurteilt, nicht nach der alten Liste“).
§ 798 Abs 2 gilt nur für Krankheiten, „die erst auf Grund des Bundesgesetzes BGBl. I Nr. 18/2024 als Berufskrankheit gilt (Anlage 1, Lfd. Nr. 5.2.2., 5.2.3., 7.4.2. und 7.7.1.)“. Für alle anderen sagt er nichts; alte Fälle und Anerkennungen werden dadurch nicht ausgeschlossen. Die Funktion liefert dort richtig `none`, der Text behauptet das Gegenteil (Leser: „Lärm 2010 zählt nicht“).
Vorschlag: „Für die vier neuen Nummern wirkt die Liste auf frühere Versicherungsfälle nur nach § 798 Abs 2; die übrigen Fälle richten sich nach der damaligen Fassung, hier nicht gerechnet.“

### K2.3 Gesamtpensionseinkommen 2027 falsch beschrieben
`Pensionsanpassung2023bis2026.lean:186, 213` (`Posten`, `zaehlt`). Das Modul führt 2023 bis 2027; der Docstring sagt „Ab 2024 heißt `anzupassen`: nach dem jeweiligen Materiengesetz“. § 823 Abs 2 Satz 3 verlangt 2027 **keine** Anpassung: „wenn die pensionsbeziehende Person am 31. Dezember 2026 darauf Anspruch hat.“ `zaehlt (.sonderpension true false) = false` ist für 2027 falsch. Außerdem fehlt § 823 Abs 2 Z 3 (Teilpension nach § 4a APG, geteilt durch den Faktor der Arbeitszeitreduktion): eine Rechenregel ab 1. Jänner 2027; der Grund „es ist Eingabe“ (`Pensionsanpassung2027.lean`, p823/abs2) trägt dafür nicht.
Vorschlag: Docstring auf „2024 bis 2026“ begrenzen (oder `zaehlt` das Jahr geben) und Z 3 rechnen oder eigens benennen.

### K2.4 `@key` für nicht gerechneten Satz
`Pensionsanpassung2023bis2026.lean:152`: `anteil` trägt `@key 10008147/p775/abs3/satz2` („Auf den so ermittelten Anteil des Erhöhungsbetrages ist § 108h Abs. 1a erster Satz entsprechend anzuwenden.“). Die Funktion wendet den Satz nicht an; Docstring und Annahmen sagen das selbst.
Vorschlag: Marke streichen, `@nicht-modelliert p775/abs3/satz2` mit dem Grund aus den Annahmen.

### K2.5 Frage zur ersten Anpassung 2026: „Nein“ ohne die Ausnahme für Hinterbliebene
`Fragen/AsvgRehageldBerufskrankheit.lean:46`. „Ihre Pension hat 2025 begonnen“ umfasst auch eine Witwen-, Witwer- oder Waisenpension. § 108h Abs 1a Satz 2: „Für die erstmalige Anpassung von Hinterbliebenenpensionen, die aus einer bereits zuerkannten Leistung abgeleitet sind, ist der Stichtag dieser Leistung maßgebend.“ § 814 Abs 1 verweist nur auf den ersten Satz; `Pensionsanpassung2027` führt das als offene Wortlautfrage, und `site/betraege.md` weist auf die eigene Regel hin.
Vorschlag: „Bei Ihrer eigenen Pension: Nein, …“ und ein Satz „Bei einer Hinterbliebenenpension kann der frühere Beginn der Pension der verstorbenen Person zählen; fragen Sie beim Pensionsversicherungsträger.“ Die Einzelangabe zu 2023/2024 kann dafür entfallen (höchstens fünf Sätze).

## K3

### K3.1 § 817: Frist läuft morgen ab, fehlt in Fristen-Seite und Fragen
§ 817 Abs 2: „… gebührt diese Leistung ab 1. Jänner 2025, wenn der Antrag bis zum 31. Dezember 2026 gestellt wird, sonst ab dem auf die Antragstellung folgenden Monatsersten.“ Abs 3 ebenso für die Erhöhung bestehender Ansprüche, **nur auf Antrag**.
Betroffen: nach § 500 begünstigte Personen, die unter die neue Fassung des § 502 Abs 5 (BGBl. I Nr. 103/2025) fallen (Aufenthalt in Österreich nach dem 9. Mai 1945, danach ausgewandert, spätestens 15. Mai 1955), und Personen mit am 31. Dezember 2025 bestehenden Ansprüchen. Wer später kommt, verliert zwei Jahre Nachzahlung. Die Begründung im Bericht („einmalige Stichtage“) trägt nicht: Die Frist ist offen und betrifft Privatpersonen.
Vorschlag: sofort eine Zeile in `site/fristen.md` (Antrag beim Pensionsversicherungsträger bis 31. Dezember 2026, Wirkung ab 1. Jänner 2025; danach ab dem folgenden Monatsersten), dazu eine Frage mit `beginn817`. Wer nach dem Jahreswechsel liest, braucht den zweiten Halbsatz.

### K3.2 stand/: § 810 und § 824 nicht mit `Zuschlaege113` verknüpft
`ASVG/Zuschlaege113.lean:10` schreibt die Nummern in eine Klammer mit Zusatz: „§ 108i (`NOR40248133`; …, § 810 Abs 5 `NOR40269758` und § 824 Abs 3 `NOR40279637`)“. PAKET.md verlangt die Form „§ 810 (`NOR…`)“. In `stand/ASVG-10008147.json` fehlt `Zuschlaege113.lean` bei § 810 und § 824; eine Änderung der Aussetzung würde das Modul nicht melden.
Vorschlag: Zitat in die verlangte Form bringen, stand/ neu erzeugen.

### K3.3 `voraussetzungen` ohne die Kapitelausschlüsse
`Berufskrankheitenliste.lean:312, 327`. Die Ausschlüsse (Kapitel 6 gegen 7, Nr 7.2.2 gegen 5.3.1, Nr 7.6.1 gegen 3.1) stehen nur in eigenen Funktionen; `voraussetzungen ⟨7,6,1⟩ …` antwortet `ja`, auch wenn Hepatitis schon nach 3.1 gemeldet ist. Die Annahmen nennen sie „Eingaben“, die Funktion hat aber keine dafür.
Vorschlag: in `voraussetzungen` mitrechnen oder im Docstring sagen, dass `ja` nur gilt, wenn `kapitelZulaessig = ja` und `bereitsUnterAndererNummer = nein`.

### K3.4 Deckel der Sonderpensionen im ersten Jahr
`Pensionsanpassung2023bis2026.lean:169`: `sonderErhoehungZulaessig 2026 …` kennt die erste Anpassung nicht und sagt `some true` bis zum vollen Anteil, obwohl § 814 Abs 1 (auf den § 815 verweist) die Halbierung enthält.
Vorschlag: Stichtag als Eingabe oder bei Stichtag im Vorjahr `none`; mindestens im Docstring nennen.

## K4

1. `Uebergang782bis828.lean:101`, p810/abs4: „das Jahr ist abgelaufen“ – am Stand 30. Dezember 2026 nicht; der Satz wirkt auch für die Rückforderung eines zu Unrecht eingehobenen Entgelts. Grund anders fassen.
2. Bericht, „Offen“: „Korridorpension, Teilpension und Krankenversicherungsbeitrag der Pensionisten stehen nicht in diesem Paragrafenbereich“ – Teilpension steht in § 823 Abs 2 Z 3, der Beitrag nach § 73 in § 809 (Abs 1 Z 2: neue Sätze ab 1. Juni 2025; Abs 6: 2025 bei Ausgleichszulage). Korridorpension: stimmt.
3. `Fragen/AsvgRehageldBerufskrankheit.lean:46`: „Wessen Stichtag … lag, bekam“ – „Lag Ihr Stichtag 2023 oder 2024, bekamen Sie …“.
4. `bereitsUnterAndererNummer` (`ja` = ausgeschlossen) ist gegenläufig zu `kapitelZulaessig` (`nein` = ausgeschlossen); umdrehen oder umbenennen.
5. `frage_hautausschlag`: die Ausnahme verlangt eine Allgemeinerkrankung „durch Aufnahme … schädigender Stoffe in den Körper“; „in den Körper aufgenommen“ ergänzen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `werte`, `erhoehung` | §§ 775, 790, 807, 814, 823 Abs 1 | stimmt |
| `erstmalig` | § 775 Abs 6, § 783 Abs 3, § 814 Abs 1, § 108h Abs 1a | stimmt; 2023 über der Grenze richtig `offen` |
| `anteil` | Abs 3 je Jahr | Rechnung stimmt; K2.4 |
| `sonderErhoehungZulaessig` | §§ 775 Abs 7, 790 Abs 6, 807 Abs 6, 815 | K3.4 |
| `hinterbliebeneOhneAuszahlung` | Abs 4 | stimmt |
| `zaehlt`, `hoeheImDezember` | Abs 2 (2023 bis 2026) | stimmt; 2027: K2.3 |
| `abs11AufAltePension` | § 782 Abs 2 | stimmt, sonst richtig `offen` |
| `beginn817`, `monatsersterNach` | § 817 Abs 2, 3 | stimmt |
| `liste`, `bedingungErfuellt` | Anlage 1 (alle 73 gelesen) | stimmt; K2.1 |
| `kapitelZulaessig`, `bereitsUnterAndererNummer` | Anlage 1 Kap. 6, 7 | stimmt; K3.3 |
| `erfasst798`, `fruehesterBeginn798` | § 798 Abs 2 | stimmt; `none` für andere Nummern richtig |
| `angepasst` | §§ 108i, 774, 810 Abs 5, 824 Abs 3 | stimmt; einziger Aufrufer außerhalb des Moduls ist die neue Frage |
| `honorarnotenPflicht` | § 795 Abs 3, § 32b Abs 2 | stimmt; CORRECTIONS richtig |

## Weitere Schwerpunkte

* **§ 177 Abs 2:** `none` heißt nur „nicht in der Liste“, kein `nein`; die Annahmen nennen die Generalklausel. In den zwei Fragen nicht nötig (beide Krankheiten stehen in der Liste).
* **Zweiter § 828** (BGBl. I Nr. 96/2026): Vermerk reicht inhaltlich (§ 89 Abs 7 ist in `Ruhen89` als Behördenpflicht begründet). stand/ verfolgt `NOR40281494` damit nicht.
* **Nicht modelliert:** Stichprobe an §§ 795, 796, 799, 800, 809, 810, 812, 816, 817, 819, 820, 822, 824, 825 – Gründe tragen bis auf p810/abs4 (K4) und p823/abs2 (K2.3). Anlage 5 führt das RIS nicht.
* **Außerhalb des Pakets:** Die Anlagen 13 und 14 gibt es im RIS auch; in Modulen und stand/ habe ich sie nicht gefunden.
* **Judikatur:** RS0084346, 10 ObS 21/26z (Wortlaut des Zitats) und 10 ObS 23/24s (Hinweis auf VfGH G 197/2023) am RIS geprüft.
* **Übersichtsseiten:** eine fehlende Zeile: § 817 (K3.1).

## Werkzeuge

`vorpruefung.py --gegen origin/main`: 1 Hinweis (`verjaehrtUeberschreitenderTrinkgeld`, einmalig, kein Fund). `stellen.py`: 0 Fehler; `--streng` über die drei neuen Module: 0/0. `hinweise.py`: 0/0. `zitate.py --offline`: OK (13 Dokumente ohne Zwischenspeicher nicht geprüft). `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: nur Treffer in fremden Modulen (KSchG, MRG).

## Nicht geprüft

Bau, Gate, Mutationstest; RS0134626, RS0084375, RS0130959; VwGH, VfGH; BGBl. I Nr. 145/2026 an der Kundmachung; die Anlagen 2 bis 4 und 6 bis 12 im Wortlaut; die Einzelstellen der §§ 784 bis 794, 797, 801 bis 808, 813, 821.
