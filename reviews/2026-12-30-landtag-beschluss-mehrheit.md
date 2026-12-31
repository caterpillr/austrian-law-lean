# Review: Landtage, Beschlussfähigkeit und Mehrheiten (30. 12. 2026)

**Ergebnis: nicht freigeben.** Die Zahlen und Ungleichungen der Definitionen stimmen. Falsch ist die „offene“ Lesart zur Stimmenthaltung: Alle drei Geschäftsordnungen regeln sie ausdrücklich.
Klasse 1: 4 Funde (Nr. 1–4). Klasse 2: 7 Funde (Nr. 5–11). Klasse 3: 5 Funde (Nr. 12–16).
Geprüft nur gegen die drei Texte unter `fleet/state/topics/landtag-1/`, ohne RIS und ohne Lean-Lauf. Fassungsdaten und Dokumentnummern sind nicht geprüft.
Aus dem Text richtig: Anwesenheit im Landtag mindestens die Hälfte (alle drei); Ausschuss K und Sbg mindestens die Hälfte (§ 68a Abs 1; § 51 Abs 1 iVm § 37 Abs 1), Stmk mehr als die Hälfte (§ 34 Abs 2);
K § 68a Abs 2 zwei Drittel Anwesenheit; die Mehrheiten in `art`, `landtagGueltig`, `verfassungGueltig`, `untersuchungsEinsetzbar`, `geheimVerlangen`; Gleichstand abgelehnt.

| Nr. | Datei, Deklaration | Kl. | Gesetz | Datei sagt | Vorschlag |
|---|---|---|---|---|---|
| 1 | `Fragen/Landtag`, `frage_enthaltung_offen` | 1 | Sbg § 38 Abs 4: „Keinem bei der Abstimmung anwesenden Mitglied des Landtages ist es gestattet, sich der Stimme zu enthalten.“ Stmk § 59 Abs 2: „Stimmenthaltung ist unzulässig.“ K § 65 Abs 2: „Stimmenthaltung gilt als Gegenstimme.“ | „Offen. Die Geschäftsordnungen sagen nicht ausdrücklich …“, gefragt für Salzburg | Salzburg: Nein, Enthaltung ist nicht zulässig. Frage besser für Kärnten: 2 Ja, 2 Enthaltungen, Antwort Nein, Satz `mehrheitErreicht .mehrAlsHaelfte 2 2 = false` |
| 2 | `Landtag/Mehrheit`, Kopf „Lesart: abgegebene Stimmen“; Verweise darauf in `KLTGO`, `SLTGOG`, `StmkLTGO` („Lesart, offen“) | 1 | wie Nr. 1; für Ausschüsse K § 38 Abs 3 (§§ 65 bis 67 sinngemäß), Sbg § 51 Abs 1, Stmk § 34 Abs 11 | Enthaltungen „zählen hier nicht mit“, Frage offen; Beispiel 2 Ja, 2 Enthaltungen ergibt Mehrheit (für K falsch, in Sbg/Stmk unzulässig) | Lesart streichen. `nein` enthält in K die Enthaltungen; Sbg und Stmk: keine Enthaltung. Vorschriften zitieren |
| 3 | `KLTGO/Beschluss`, Kopf „Lesart, Ausschüsse“ | 1 | K § 68a Abs 1: „Zu einem Beschluss des Landtages oder seiner Ausschüsse …“; Abs 4 lit a bis d: zwei Drittel | „für den Ausschuss gilt dieselbe Zahl nur, wo Abs 4 lit a sie ausdrücklich wiederholt“ | Abs 1 gilt unmittelbar für Ausschüsse; Abs 4 nennt vier Ausnahmen mit zwei Dritteln |
| 4 | `StmkLTGO/Beschluss`, „Nicht modelliert“ | 1 | § 58 hat nur Abs 1 und 2 | „§ 58 Abs 3 bis 5 (Wahlen, … Bundesrat, … Wahlvorschläge)“ | Die richtigen Paragraphen nach § 60 nennen oder Zeile streichen |
| 5 | `KLTGO` und `StmkLTGO`, Befunde | 2 | – | nennen Sätze `anwesenheit_haelfte` und `untersuchung_drittel`, die es nicht gibt | Sätze beweisen oder vorhandene Namen bzw. Beispiele nennen |
| 6 | `KLTGO`, Befund „Anwesenheit der Hälfte“ | 2 | § 68a Abs 2 verlangt eine Anwesenheit, keine Mehrheit | „Die Mehrheit von zwei Dritteln beim Gesetzesvorschlag (Abs 2)“ | „Die Anwesenheit von zwei Dritteln …“ |
| 7 | `KLTGO`, `gesetzVerteiltAnders`; `frage_kaernten_verteilfrist` | 2 | § 68a Abs 2 / § 20 Abs 2: erhöht ist die Anwesenheit nur für den Beschluss, die Verteilfrist anders festzusetzen | liest sich, als brauche der Beschluss über den nicht rechtzeitig verteilten Gesetzesvorschlag zwei Drittel Anwesende | „Beschluss, von der Zweitagesfrist abzuweichen“; Frage ebenso stellen |
| 8 | `SLTGOG.verfassung_zwei_drittel`, Befund | 2 | § 37 Abs 6 | Befund „brauchen zwei Drittel“; der Satz zeigt nur: daraus folgt mehr als die Hälfte | Satz umbenennen oder Gleichung `gueltig .verfassungOderGO … = … .zweiDrittel …` beweisen |
| 9 | `StmkLTGO`, Ausschüsse | 2 | § 34 Abs 11: „mit Stimmenmehrheit der anwesenden Ausschussmitglieder“; „Bei Stimmengleichheit gilt der Antrag als abgelehnt“ | Titel „des Landtages und der Ausschüsse“, modelliert nur die Beschlussfähigkeit | modellieren oder unter „Nicht modelliert“ nennen |
| 10 | `frage_steiermark_untersuchung`, `untersuchungsEinsetzbar` | 2 | § 31 Abs 1 Satz 2: wer einen Antrag unterstützt hat, darf bis zum Ende dieses Ausschusses keinen weiteren unterstützen | „Zwölf ja“ ohne Bedingung | Bedingung in Antwort und „Nicht modelliert“ aufnehmen (auch: schriftlicher Antrag) |
| 11 | `SLTGOG`, „Nicht modelliert“ Ausschüsse | 2 | § 51 Abs 1 wendet § 37 Abs 1 bis 5, 8, 9 an, nicht Abs 6 | nur „nicht hier“, namentliche Abstimmung genannt | nennen, dass Anwesenheit, einfache Mehrheit und Gleichstand auch im Ausschuss gelten |
| 12 | `Landtag/Mehrheit`, Kopf „mindestens zwei Drittel“ | 3 | Sbg § 37 Abs 6 sagt „wenigstens zwei Drittel“ | Grenzfall allgemein als nicht eindeutig | Lesart auf die Stellen ohne „wenigstens“ beschränken |
| 13 | `Landtag/Mehrheit`, Kopf „Gleichstand“ | 3 | Stmk § 59 Abs 3: „Stimmengleichheit gilt als Ablehnung.“ | für Stmk nur aus „mehr als die Hälfte“ abgeleitet | § 59 Abs 3 und § 34 Abs 11 zitieren |
| 14 | Zitate in „…“ (`Mehrheit`, `SLTGOG.geheimVerlangen`-Abschnitt) | 3 | „eines Viertels“, „nicht weniger als einem Drittel“, „abgegebenen Stimmen“ | „ein Viertel“, „Nicht weniger als ein Drittel“, „abgegebene Stimmen“ | wörtlich zitieren oder ohne Anführungszeichen; `Mehrheit` nennt K § 41 Abs 1, den `KLTGO` nicht modelliert |
| 15 | `StmkLTGO`, „Nicht modelliert“ § 38 | 3 | § 38: Beschlussfähigkeit des Hauses; Stimmabgabe steht in § 59 | „§ 38 (Stimmabgabe, …)“ | berichtigen |
| 16 | `Fragen/Landtag`, Steiermark | 3 | Titel: Geschäftsordnung des Landtages Steiermark 2005 | „Geschäftsordnung des Steiermärkischen Landtages“ | Titel angleichen |

Die längeren Normzitate der Modulköpfe (K § 68a Abs 1, 2, § 19 Abs 6; Sbg §§ 37, 29, 41; Stmk §§ 58, 34, 31) stimmen wörtlich. Die Beispiele sind rechnerisch richtig.
Die Fragen zu Dringlichkeit, Salzburger Gleichstand und steirischem Ausschuss sind richtig beantwortet.
Nicht im Modell, was man erwarten könnte: Wahlen (K § 71, Sbg § 42 Abs 4, Stmk § 58 Abs 1 Satz 2), weitere Zweidrittelfälle im Ausschuss (K § 68a Abs 4 lit b bis d).
