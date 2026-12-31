# Nacharbeit zum Review Entscheidungsbäume Thema E (29. 12. 2026, Branch `baum-e`)

Grundlage: `2026-12-29-baum-e-review.md`. Jeden Punkt am Normtext (RIS-Fassung 29. 12. 2026) geprüft. Kein Punkt abgelehnt; wo anders gelöst als vorgeschlagen, steht der Grund dabei.

## K1
| Punkt | Geändert | Abweichung |
|---|---|---|
| 1 Geschiedene | Erste Frage in `pflichtteil-wer` fragt nach Ehe/Partnerschaft **beim Tod** und ohne Scheidungsverfahren mit fertiger Aufteilungsvereinbarung; Kasten ‚kein Anspruch‘ nennt Geschiedene und diesen Fall. | Keine eigene Frage: Das Bild wäre zu breit (926 pt). |
| 2 Später geborenes Kind | Frage nach dem Vorbild von § 782 Abs 2 (‚ein Kind‘). | |
| 3 Lebende | Alle Fragen (Erbfolge Bild 2 bis 4, Enkel im Pflichtteil) fragen nach dem Todestag; Hinweis ‚wer erst danach stirbt‘ in Kästen und Seite. | |
| 4 Vermächtnisse | Frage und Kasten nennen Vermächtnisse und Pflichtteile. | Zur Haftung für Pflichtteile sagt der Kasten nur, dass Erben sie zahlen müssen (§ 764 Abs 1), nicht, dass die Haftung unbeschränkt ist (nicht belegt). |
| 5 § 815 | ‚bedingt‘, ‚verwalten‘, Seite: Gläubigeraufforderung (§ 813) beantragen, bis Fristende nicht zahlen. § 815 ist mit RS0015489 belegt (Rechtssatz gelesen). | |
| 6 § 14 WEG | Neues Bild 5 (gemeinsame Eigentumswohnung, nicht schlichtes Miteigentum; ‚weiß nicht‘ → Grundbuch und Notar), bisheriges Bild 5 wird Bild 6. Kästen ‚Kinder‘ und Ehegatte verweisen darauf; kein Rat zum Verzicht. Modell `WEG.Partnerschaft` bestand, unverändert; `wohnung_wie_modell` bezieht Übergang und Versteigerung ein. | Eigenes Bild wegen der Breite. Die Vereinbarung mit den Erben (§ 14 Abs 1 Z 2) steht nur auf der Seite. |
| 7 Widerruf | Frage nennt ausdrücklich, Widerruf des Testaments, spätere letztwillige Zuwendung (§ 773 Abs 1); Kasten ‚wohl widerrufen‘; ‚enterbt-offen‘ nennt Abs 2 (Verzeihen) und § 777. | |

## K2
1. Ungeborenes Kind: in den Kinderfragen und auf der Seite.
2. Bauernhof: Seiten Erbfolge und Pflichtteil (§ 751; Sondergesetze nicht gelesen).
3. ‚Warten‘: Kasten rät, sich jetzt zu melden (§ 158 AußStrG, 6 Monate); ‚schriftlich‘ gestrichen.
4. Mietwohnung: 14 Tage, Eintritt und Haftung für Rückstände in allen drei Kästen, ‚meist‘, nur Angehörige mit dringendem Bedarf; Seite nennt, dass das MRG nicht für jede Wohnung gilt. Verweis auf den Baum ‚Mieter gestorben‘ stand schon auf der Seite.
5. Erwachsenenvertretung jeder Art (§ 258 Abs 4); bedingt ‚oft ohne Gericht, nicht immer‘.
6. Erlass der Anrechnung (§ 785) im Kasten.
7. Verzicht auch vor Gericht (§ 551 Abs 1).
8. (a) § 748 Abs 2 mit ‚eng verbunden‘; (b) Bild 6 fragt nach Ehe beim Tod, Geschiedene kommen zur Lebensgefährtenfrage.
9. ‚Verwalten‘: Außergewöhnliches braucht das Gericht (§ 810 Abs 2), Gläubigeraufforderung.

Dieselbe Schwäche wie K1-1 stand in Erbfolge Bild 2 (‚weiß nicht‘ zur Aufteilungsvereinbarung führte zu einer Quote): jetzt ‚offen‘.

## K3
1 Modulkopf auf § 164 AußStrG statt RS0007926; 2 Ausschlagung schriftlich oder zu Protokoll, Minderjährige; 3 ‚ändern‘ auf § 806 eingeschränkt; 4 Einantwortung auf der Seite; 5 ‚Nachkommen‘; 6 Adoption: ‚weiß nicht‘ in der Elternfrage, Absatz auf der Seite (§ 199); 7 Auskunft, Stiftungen, Fruchtgenuss auf der Seite; 8 Minderung 20 Jahre und bis zum Tod auf der Seite; 9 Stundung im Kasten, § 777; 10 ‚Was bewiesen ist‘ eingeschränkt (kein neuer Satz); 11 30-Jahre-Grenze in den ‚alt‘-Kästen; 12 drei Hinweise in `site/fristen.md` (§ 158 AußStrG, § 1487a nach Einantwortung, § 14 WEG), als Text, nicht als Tabellenzeilen: Die Tabellen hängen am Modul `Alltagsfristen.Uebersicht`, und § 14 WEG hat keine feste Dauer. `test_uebersicht_fristen.py` (Zahlen, Belege, Prüfsumme des Textes) angepasst; die Tabellen sind unverändert.

## Modelländerungen
Keine an Rechtsmodellen. Nur Bäume: neues Bild `erbe-eigentum`, neue Lagefelder und Blätter, `p-aus` mit ‚weiß nicht‘.

## Offene Zweifel
* Haftet der unbedingt erklärte Erbe für Pflichtteile mit eigenem Vermögen? Die RIS-Suche fand nur Altrecht (RS0012951).
* § 815: Nach RS0015478 kommt es auf den Nachlassstand bei der Einantwortung an; die Kästen raten vorsichtiger.
* Das Scheidungsverfahren mit Aufteilungsvereinbarung steckt in der Frage in Klammern; schwer zu lesen.
* Schenkungssatz belegt Modellfelder, nicht die Frage im Bild (so auf der Seite gesagt).
* Sondererbrecht für Höfe und das Recht vor 2017 nicht geprüft.

## Was lief
Bau der Baum-Module und ihrer Abhängigkeiten, `dot_export.sh` und `--pruefen`, `alle.sh ABGB` mit den geänderten Modulen (69 Prüfungen, alle grün), `vorpruefung.py --gegen origin/main`. Alle Bilder unter 800 pt, mehrere als PNG (Graphviz) angesehen.

Nicht gelaufen: Mutation (keine Modellfunktion geändert), `check_snapshots.sh` (keine Prüfungsseite betroffen), Gate, Vollbau, npm-Bau, Ansicht der gebauten Seite im Browser.

## Kontrolle vor dem PR (Stand mit `main`, nichts Neues seit dem Einmischen)
- Bilder und Seitentexte gegen das Review gelesen. Zwei Texte geändert: Die Frage zu § 782 Abs 2 nennt jetzt ‚die verstorbene Person‘ (‚die Person‘ stand direkt nach einer Frage zur beschenkten Person und war verwechselbar). Der Kasten zur Ehewohnung sagt, dass bei neuer Ehe das **Wohnrecht** endet; RS0134927 sagt nichts zum Hausrat.
- Danach neu gebaut: die drei Baum-Module, der Hausrat und alle Bild-Module, ohne Fehler und Warnungen. `dot_export.sh --pruefen` OK, breitestes Bild 780 pt. `alle.sh ABGB`: 69 Prüfungen, alle 0. `vorpruefung.py`: fünf Hinweise (gleiche Satznamen wie in anderen Baum-Modulen; zwei Baum-Module mit Fristen, die die Fristenseite aus den Modellmodulen führt).
