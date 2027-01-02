# Review: Tiergesundheitsfonds Vorarlberg vor dem PR

Geprüft: Gesamttext des Tiergesundheitsfondsgesetzes (Gesetzesnummer 20000544) und der TGF-VO 2023 (20001721) in der
Fassung vom 2. Jänner 2027, danach `TGFVO/TGFVO.lean`, `TGFG/Tiergesundheitsfonds.lean` und
`Fragen/Tiergesundheitsfonds.lean`. Nicht gebaut. Die drei Tuberkulose-Verordnungen (20000392, 20000582, 20000584) wurden
nicht gelesen. Klassen nach der semantischen Prüfung: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch,
3 überzogene Behauptung oder nicht mitbewiesener Teil, 4 kleinere Unschärfe.

Keine Funde der Klasse 1.

| Nr. | Klasse | Datei und Deklaration | Befund und Quelle | Vorschlag |
| --- | --- | --- | --- | --- |
| 1 | 2 | `Fragen/Tiergesundheitsfonds.lean`, `frage_kalb_halbes_jahr` | Antwort „Ja, 1,80 Euro“ auf „Ich habe … ein Kalb … Zahle ich … einen Beitrag?“. § 10 Abs 4 TGFG: „Die Beitragspflicht entfällt im betreffenden Beitragsjahr, wenn die Summe der Beiträge für alle beitragspflichtigen Tiere eines Tierhalters den Betrag von fünf Euro im Beitragsjahr nicht überschreitet.“ Ein Kalb ergibt 180 Cent; wer nur dieses Tier hat, zahlt nichts (`entfaelltBagatell` sagt selbst `some true`). | Frage auf den Beitragssatz je Tier umstellen oder den Bestand nennen. Antwort: 1,80 Euro werden für das Kalb angesetzt, zu zahlen nur, wenn die Summe aller Beiträge fünf Euro überschreitet. Im Satz ergänzen: `entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.rind, 1)]) = some true` und `… [(.rind, 3)] … = some false`. |
| 2 | 2 | `TGFG/Tiergesundheitsfonds.lean`, Docstring `voraussetzungenAbs1`, lit a | „einer behördlichen Maßnahme, die in einem Gesundheitsprogramm festgelegt ist oder auf Gesetz beruht“. § 13 Abs 1 lit a: „aufgrund einer Tierkrankheit oder einer behördlich angeordneten oder in einem Gesundheitsprogramm festgelegten Maßnahme zur Bekämpfung einer Tierkrankheit“. Es sind zwei Alternativen; „auf Gesetz beruht“ steht nicht im Text, und eine behördlich angeordnete Maßnahme braucht kein Gesundheitsprogramm. | Wortlaut von lit a übernehmen. |
| 3 | 2 | `TGFVO/TGFVO.lean`, `entschaedigungsAltGenug` | Vor dem 1. Jänner 2023 ist das Ergebnis `false`, also „nicht alt genug“, auch für eine zehnjährige Kuh. Der Kopf sagt, das Modell antworte dort nicht; die frühere Verordnung ist nicht modelliert. Schweigen ist nicht „nein“. | Ergebnis `Option Bool`: `none` vor `geltungAb`, sonst `some (mindestalterMonate …)`; Beispiele anpassen und eines für `none` ergänzen. |
| 4 | 3 | `TGFG/Tiergesundheitsfonds.lean`, `andere_mittel_offen` | Docstring: „Liegen Voraussetzungen für andere Mittel vor oder greift eine Verordnungsregel, gibt es keine Höhe“. Bewiesen ist nur `andereMittel = true`; `verordnungGreift` ist im Satz beliebig, der zweite Fall hat nur ein Beispiel. | Zweiten Satz `entschaedigung d tw fw r m a true = none` ergänzen. |
| 5 | 3 | `Fragen/Tiergesundheitsfonds.lean`, `frage_alle_voraussetzungen` | „Die Höhe ist 75 % des Tierwertes abzüglich des Fleischwertes“ ohne Einschränkung. Bei erhöhtem Risiko sind es 30 v. H. weniger (§ 13 Abs 4 lit b), bei Paratuberkulose nach § 6 Abs 3 TGF-VO null, nach Abs 4 die Hälfte des Tierwertes; andere Landes-, Bundes- oder EU-Mittel verringern. § 5 TGF-VO verlangt keine „Zustimmung“, sondern dass die in einem Gesundheitsprogramm vorgesehenen Maßnahmen nicht verweigert wurden, und nur für Krankheiten mit einem solchen Programm. Der Rechtsanspruch (§ 13 Abs 5) fehlt. | „Im Regelfall 75 %“ mit den Ausnahmen; § 5 wie im Text; Rechtsanspruch nennen, wenn Abs 1 bis 3 erfüllt sind, soweit die Mittel reichen. |
| 6 | 3 | Abschnitte „Nicht modelliert“ beider Module | Gründe, die nicht tragen: TGF-VO § 1 ist keine bloße Aufzählung, an der Liste hängt, ob ein Verlust entschädigungsfähig ist. § 12 Abs 2 TGFG ist nicht Ermessen: Mittel, Tragung durch den Tierhalter und die Tierschutzstrafe im letzten Jahr sind harte Grenzen. § 11 Abs 1 TGFG (zwei Wochen, Anerkennung) und § 6 Abs 2 TGF-VO (Schlachterlös, höchstens 75 % des Tierwertes) sind mit Eingaben rechenbar. § 13 Abs 5 ist eine eigene Rechtsfolge (Abs 1 sagt nur „dürfen nur gewährt werden“). | Mindestens § 6 Abs 2 (kleinerer Wert aus Erlös und 3/4 Tierwert) und den Ausschluss nach § 12 Abs 2 modellieren; die übrigen Begründungen richtigstellen („nicht modelliert“ statt „keine Rechtsfolge“ oder „Ermessen“). |
| 7 | 4 | `TGFVO/TGFVO.lean`, `paratuberkuloseAnteil` | Ohne Tierart und Datum: Die Funktion antwortet auch für Einhufer und für Verluste vor 2023; die Beschränkung steht nur im Docstring. | Eingaben `Tierart` und Stichtag; `none` für Einhufer und vor `geltungAb`. |
| 8 | 4 | `TGFG/Tiergesundheitsfonds.lean`, Kopf und Docstring `entschaedigung` | § 6 TGF-VO wird als Regel „nach § 13 Abs 2“ geführt. Abs 2 erlaubt nur die Bedingung der Teilnahme an Gesundheitsprogrammen (§ 5 TGF-VO); die geringeren Ausmaße beruhen auf § 13 Abs 4 lit a zweiter Halbsatz. | Zuordnung berichtigen und diesen Halbsatz nennen. |
| 9 | 4 | `TGFG/Tiergesundheitsfonds.lean`, Lesarten und `entschaedigung_grund` | Für die beiden Lesarten (Klammerung, 30 v. H.) zeigt kein Satz den Unterschied an einem Beispiel; das im Docstring genannte Ergebnis 550 Euro ist nicht bewiesen. Satzfehler „Der Satz gilt für den Stichtag 1. Jänner 2026 bewiesen“. | Beispiele mit 1 000 und 200 Euro (550 gegen 600; mit Risiko 385 gegen die Gegenlesart) ergänzen, Satz berichtigen. |

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Frage fragt nach dem angesetzten Beitrag; Antwort und Satz nennen die Bagatellgrenze. |
| 2 | Wortlaut von lit a übernommen. |
| 3 | `entschaedigungsAltGenug` gibt vor dem Geltungsbeginn `none`. |
| 4 | Satz `verordnungsregel_offen` ergänzt. |
| 5 | Antwort nennt die Voraussetzungen, den Rechtsanspruch und die Ausnahmen von 75 %. |
| 6 | Begründungen berichtigt (‚noch nicht modelliert‘); § 6 Abs 2, § 11 Abs 1 und § 12 Abs 2 bleiben offen. |
| 7 | `paratuberkuloseAnteil` nimmt Tierart und Datum; `none` für Einhufer und vor 2023. |
| 8 | Zuordnung von § 6 zu § 13 Abs 4 lit a berichtigt. |
| 9 | Beispiel für 550 und 385 Euro ergänzt, Satz berichtigt. |
