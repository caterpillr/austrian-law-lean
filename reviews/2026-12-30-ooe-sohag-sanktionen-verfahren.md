# Review: Oö. SOHAG, Arbeitskraft, Sanktionen, Verfahren, Rückerstattung (30. 12. 2026)

**Geprüft:** `AustrianLawLean/SOHAG/{Arbeitskraft,Sanktionen,Verfahren,Rueckerstattung}.lean`, `Fragen/SozialhilfeOoe.lean`, Textänderung in `SOHAG/Richtsaetze.lean`.
**Vorgehen:** Zuerst blind aus dem geltenden Gesetzestext, Art III LGBl. Nr. 98/2025 und den alten Fassungen der §§ 12, 19, 24, 28 eigene Antworten samt Grenztagen; dann Vergleich mit dem Diff.
VwGH-Rechtssätze zu §§ 13, 19, 23, 24, 27, 28 nachgefragt (die angeführten ECLI und Inhalte stimmen). Befunde 1, 3, 5 und 6 mit `#eval` bestätigt. Kein Build, keine Änderung am Code.
**Ohne Befund:** die Antworten der acht Fragen, Stufen 30/1 und 50/3, Ruhen im Eintritts- und Austrittsmonat, Verjährung 31. 12. / 1. 1., 14-Tage- und Drei-Monats-Grenztage, 15 %, 50 %, 220 Euro.

| Nr | Klasse | Datei, Deklaration | Begründung | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Sanktionen.wiedergewaehrungNichtGesperrt` | § 19 Abs 3b sperrt das **Gewähren** („dürfen frühestens nach Ablauf von sechs Monaten … erneut gewährt werden“), nicht den Antrag. Mit `antrag` als Stichtag ergibt ein Antrag am 31. 8. für eine Leistung ab 5. 9. (Einstellung 1. 3.) sicher `nein`. | Parameter auf den Tag der Gewährung bzw. des Leistungsbeginns umstellen; Doc und Beispiele nachziehen. Der Tag der Antragstellung zählt nur für den § 12-Abs-3-Nachweis. |
| 2 | 1 | ebenda | Keine Datumsschranke: Abs 3b gibt es erst seit 1. 2. 2026 (fehlt in `LOO40020521`, `LOO40023702`). Einstellung 1. 3. 2025, Stichtag 1. 5. 2025 gibt `nein`, obwohl damals nichts sperrte. | Stichtag vor `novelle2026` → `ja`; Einstellung vor, Gewährung nach der Novelle → `offen`. |
| 3 | 2 | `Sanktionen.richtsatzNachAbs4a` | § 7 Abs 4a knüpft an den Nachweis „bei der Antragstellung“ (§ 21 Abs 4a, neu). `tag` ist nicht erklärt; für eine vor 2/2026 beantragte Leistung, Zahltag März 2026, wird halbiert (`some 50000`). | `tag` als Antragstag benennen; laufende Altanträge `none`. Doc: auch der Nachweis eines Falls des § 12 Abs 3 genügt. |
| 4 | 2 | `Rueckerstattung.pflichtAlt`, `Unrecht`, Befund „Seit 2026 ohne Vorsatz“ | Die alte Z 2 erfasste bei falschen Angaben nur die „eigenen Einkommens-, Vermögens- und Wohnverhältnisse“, die neue „wesentlicher Tatsachen“. Ein Feld für beide: eine bewusst falsche andere Angabe (z. B. zur Arbeitsbereitschaft) gibt im Altfall `ja`. | Feld `nurEigeneVerhaeltnisse` (oder zwei Felder) und die zweite Änderung in Befund und Doc nennen. |
| 5 | 2 | `Sanktionen.folge` | Nach Annahme 2 setzt die Einstellung eine weitere Verletzung voraus; bei `.nein` kommt `offen`. Im Ausbildungsfall kommt trotzdem sicher `kuerzungUmHalbe` (§ 19 Abs 3a tritt nur „an die Stelle der Einstellung“), auch mit Voreinstellung `.offen`. | `weitereVerletzung` vor `ausbildungspflichtFall` auswerten. |
| 6 | 2 | `Verfahren.interesseRechtzeitig`; Abschnitt „Geltungsbeginn“ | Der Kopf sagt, Fristen über 22. 3. bis 30. 4. 2020 ergäben `offen`; hier fehlt die Schranke: Tod 10. 1. 2020, Geltendmachung 20. 4. 2020 gibt `nein`. | `beruehrtFruehjahr2020` wie bei den anderen Fristen. |
| 7 | 2 | `Verfahren.ruhtAuswaerts`, `mehr_als_zwei_wochen_ruht` | § 17 Z 2 lässt „für die Dauer des Aufenthalts“ ruhen. Ob bei 15 notwendigen Tagen auch die ersten 14 (frühere Reisen des Jahres) ruhen, ist offen; das Modell entscheidet still `ja`. | Als Lesart im Doc nennen (mit Gegenlesart) oder für die ersten 14 notwendigen Tage `offen`. |
| 8 | 2 | `Rueckerstattung.kinder_zahlen_nie`, Befund „Kinder und Enkel zahlen nie“ | § 31 Abs 2 gilt nur für den Ersatz als Unterhaltspflichtige. Als Erben haften Kinder bis zum Nachlasswert (§ 30 Abs 3), auch § 32 bleibt. Titel, Satzname, Doc „dürfen nie zum Ersatz herangezogen werden“ und Modultabelle gehen weiter. | „als Unterhaltspflichtige nie“; Satz z. B. `kinder_kein_unterhaltsersatz`. |
| 9 | 2 | `Rueckerstattung`, Annahme (1) und (3) | (1) „6-Wochen-Grenze des § 30 Abs 2 Z 2“ ist falsch, es ist das Sechsfache des Richtsatzes. (3) „Die Verjährung beginnt nach der ersten Hilfe in jedem Kalenderjahr eigens“ ist unverständlich. | „Sechsfaches-Grenze“; „Die Frist läuft für die Hilfe jedes Kalenderjahres gesondert ab dessen Ende.“ |
| 10 | 3 | `Sanktionen`, Befund „Neue Stufen“ | „danach wird eingestellt“ ohne Abs 3a (Ausbildungspflicht) und ohne Annahme 2. | Beides ergänzen. |
| 11 | 3 | `Sanktionen.kuerzung`/`tabelleAlt` | 2020 bis 2022 führte die erste Verletzung nach Z 1 nur zur Ermahnung (§ 19 Abs 2 alt); das Modell gibt `some ⟨10, 1⟩`. Unter „Nicht modelliert“ genannt. | Im Doc-Kommentar der Funktion nennen oder Verletzungen vor 2023 `none`. |
| 12 | 3 | `Sanktionen`, Befunde „Zwischenfälle“, „addiert“ | „ein Rückwirkungsverbot steht daneben“ nennt keine Quelle. „Drei Verletzungen der ersten Stufe“ meint wohl gleichzeitige, verschiedene Verletzungen (Wiederholung führt zur nächsten Stufe). | Quelle nennen oder streichen; „drei gleichzeitige“. |
| 13 | 3 | `Rueckerstattung.rueckerstattung`; `Verfahren` (Ruhen) | Vor 2020 `offen`, obwohl § 44 Abs 5 (im Kopf zitiert) dieses Gesetz anwendet. Die Ruhensfunktionen haben gar keine Schranke vor 2020. | Doc begründen bzw. Geltung nennen. |
| 14 | 3 | `Rueckerstattung.geltendmachungRechtzeitig` | Kopf: Fristen über das Frühjahr 2020 „werden nie mit `nein` beantwortet“; Hilfe 2017, Zugang 5. 1. 2021 gibt `nein`. | Satz im Kopf auf die betroffenen Funktionen einschränken. |
| 15 | 3 | `Fragen`: `frage_saeumig`, `frage_alte_kuerzung`, `frage_versehen`, `frage_kind_ersatz` | „Ist es zu spät“ klingt nach eigener Frist (gemeint: Ist die Behörde säumig?). Alte Sätze nur, wenn 2025 nach § 19 **Abs 1** gekürzt wurde (nicht Abs 5). „in Österreich, in Oberösterreich“ doppelt. Kind: „wegen Ihrer Unterhaltspflicht“. | Fragen so fassen. |

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `wiedergewaehrungNichtGesperrt` stellt auf den Tag der Gewährung ab (`gewaehrung`), nicht auf den Antrag; Docstring nennt das. |
| 2 | Gewährung vor dem 1. Februar 2026: keine Sperre. Einstellung davor mit Gewährung danach: `offen`. Beispiele ergänzt. |
| 3 | `richtsatzNachAbs4a` nimmt Antragstag und Bezugstag; Antrag vor, Bezug nach der Novelle ohne Nachweis: `none`. |
| 4 | Feld `eigeneVerhaeltnisse`, nur für die Fassung bis 31. Jänner 2026 erheblich; Beispiel dazu, Befund ergänzt. |
| 5 | In `folge` wird die Stufenfolge vor der weiteren Verletzung ausgewertet. |
| 6 | `interesseRechtzeitig` behandelt das Frühjahr 2020 wie die anderen Fristen (`offen`), Beispiel ergänzt. |
| 7 | `ruhtAuswaerts`: notwendig und über 14 Tage ist `offen` (zwei Lesarten), nicht notwendig `ja`; Satz angepasst. |
| 8 | Satz und Befund heißen `kinder_kein_unterhaltsersatz`; die Erbenhaftung nach § 30 Abs 3 ist genannt. |
| 9 | Annahmentexte zur Grenze des § 30 Abs 2 Z 2 und zur Verjährung berichtigt; COVID-Satz auf die betroffenen Fristen beschränkt. |
| 10 | Befund „Neue Stufen“ nennt die Folge bei weiterer Verletzung samt Ausnahme des Abs 3a. |
| 11 | Docstring von `kuerzung` nennt die Ermahnung der Jahre 2020 bis 2022. |
| 12 | „Rückwirkungsverbot“ gestrichen; „drei gleichzeitige, verschiedene Verletzungen“. |
| 13 | Ruhen: Vermerk, dass vor 2020 nicht unterschieden wird; Rückerstattung: § 44 Abs 5 genannt. |
| 14 | COVID-Satz im Kopf der Rückerstattung nennt nur §§ 28 und 35. |
| 15 | Fragen zu Säumnis, alter Kürzung, Versehen und Kindern umformuliert. |
