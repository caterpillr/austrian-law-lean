# Review: Bgld. Jagdgesetz 2017, Betreten, Fütterung, Wildfolge, Jagdprüfung (§§ 63, 88, 89 Abs 1, 91, 96, 100, 101, 104)

Inoffiziell, keine Rechtsauskunft.

Geprüft gegen den RIS-Text im Zwischenspeicher und die gesicherten früheren Fassungen der §§ 63, 88, 89, 96 und 101; keine Abfrage beim RIS. Die Antworten auf die Fragen und die Grenzfälle wurden vor dem Lesen des Modells aus dem Gesetzestext notiert; die Ja/Nein-Richtung aller Fragen stimmt damit überein. Kein Lake-Build.

Pfade relativ zu `AustrianLawLean/`. Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch zwischen Rechtstext und Modell oder Prosa, 3 überzogene Behauptung oder fehlender Teil, 4 kleine Unschärfe.

## Funde

### Klasse 1

Keine.

### Klasse 2

1. **`BgldJagdG/Fuetterung.lean`, `ablenkungNachAbs8`: frühere Fassung falsch beantwortet.** Die Funktion nimmt mit `tag` ein Datum, prüft aber `geltungAb` nicht (anders als `schalenwildFuetternAm`). Die bis 26. Februar 2021 geltende Fassung sagte in § 88 Abs 5: „in der Zeit von 1. März bis 1. November“. Für `{ musterAblenkung with tag := ⟨2019, 11, 1⟩ }` ergibt das Modell `some .nein`, obwohl der Tag damals im Zeitraum lag. Der Abschnitt `## Geltungsbeginn` sagt, für frühere Tage gebe es `none`. Vorschlag: vor `geltungAb` `none`, mit Beispiel für den 26. und 27. Februar 2021. Für `kirrungZulaessig` (kein Datum) im Doc-Kommentar den Zeitraum nennen.
2. **`BgldJagdG/Betreten.lean`, `imHofErlaubt`; `Fragen/JagdBurgenlandWild.lean`, `frage_fuchs_im_garten`: Zweck fehlt.** § 101 Abs 5 beginnt: „Zum Schutze des Eigentums ist den Besitzerinnen und Besitzern von Häusern, Gehöften und dazugehörenden Höfen und Hausgärten gestattet …“. Der Zweck ist weder Eingabe noch unter `## Nicht modelliert` oder `## Lesarten` genannt. Die Antwort erlaubt das Fangen und Töten eines Fuchses, der nur im Garten sitzt, ohne Vorbehalt. Vorschlag: Eingabe `zumSchutzDesEigentums` (Wertung); Antwort: „Nein, soweit es dem Schutz Ihres Eigentums dient. …“.

### Klasse 3

3. **`Fuetterung.lean`, `schalenwildFuettern`: `.zugelassen` trotz Verbot.** § 88 Abs 7: „Verboten ist das Verabreichen von Futter und Salz in Niederwaldbeständen unter zehn Jahren und in Hochwaldbeständen unter 30 Jahren.“ Dazu § 89 Abs 1: Futterstellen „nur mit Zustimmung der Grundeigentümerin oder des Grundeigentümers“ (oder Bewilligung). Beides ist keine Eingabe: Heu für Rehe im Oktober in einem 20 Jahre alten Hochwald ergibt `some .zugelassen`. Der Doc-Kommentar stellt die Frage „Darf Schalenwild gefüttert werden?“. Vorschlag: Eingaben für Jungbestand und Zustimmung (wie bei `kirrungZulaessig`), oder die Funktion als „nach § 88 Abs 1 zugelassen“ benennen und die beiden weiteren Voraussetzungen im Doc-Kommentar nennen.
4. **Alle drei Module zu §§ 88, 91 und 100: § 94 Abs 2 fehlt.** „Die Landesregierung kann … durch Verordnung Maßnahmen zur Vorbeugung oder Bekämpfung von ansteckenden Wildkrankheiten festlegen; insbesondere können Ausnahmen von den Bestimmungen der §§ 88, 89 Abs. 3, § 91 Abs. 1, § 95 Abs. 1 und § 100 Abs. 1 angeordnet werden.“ Weder Eingabe noch Vorbehalt; `sommer_nie_zugelassen` und `ohne_vertrag_nie_weiterbejagen` klingen ausnahmslos. Vorschlag: in `## Nicht modelliert` von `Betreten`, `Fuetterung` und `Wildfolge` und in den beiden Befunden nennen.
5. **`Fuetterung.lean`, `kirrungZulaessig` und `schalenwildFuettern`: Begriffe des § 3 fehlen.** § 3 Abs 6: „Eine Kirrung dient der punktuellen Anlockung von Wild außerhalb von Fütterungen durch Vorlage geringer Mengen artgerechter Futtermittel, um das Wild zu beobachten oder zu erlegen.“ Das Modell verlangt geringe Mengen nur bei Trommel oder Futterkiste (`nurLockmenge`) und den Zweck gar nicht; `musterKirrung` (offene Vorlage, `nurLockmenge := .offen`) ergibt `some .ja`. Auch die Begriffsbestimmung der Notzeit (§ 3 Abs 7) wird nicht genannt. Vorschlag: den Begriff als Wertung aufnehmen (geringe Menge und Zweck) oder als Lesart mit Gegenlesart ausweisen; § 3 Abs 7 beim Feld `notzeit` nennen.
6. **`Betreten.lean`: zwei Pflichten weder modelliert noch als nicht modelliert genannt.** § 100 Abs 3 nach der Erlaubnis für land- und forstwirtschaftliche Arbeit: „Der oder die Jagdausübungsberechtigte ist davon rechtzeitig in Kenntnis zu setzen.“ § 101 Abs 2 (Mitteilung und Zurverfügungstellung von Wild im Besitz Jagdfremder) steht in den Zitaten und in der Antwort zu `frage_rehkitz`, hat aber keine Definition und fehlt unter `## Nicht modelliert`. Vorschlag: beide dort nennen; die Verständigung auch am Feld `lufwArbeit` und in der Antwort zu `frage_treibjagd`.

### Klasse 4

7. **`BgldJagdG/Jagdpruefung.lean`, `zulassung`.** § 63 Abs 1 Z 2 verweist auf alle Gründe des § 64; dessen Abs 1 Z 1 (fehlende Voraussetzung nach § 61) wird weggelassen. Das ist vertretbar (sonst Zirkel), steht aber nur im Doc-Kommentar. Vorschlag: unter `## Lesarten` aufnehmen.
8. **`Jagdpruefung.lean`, `wiederholung` und `nurPraktischerTeil`.** Keine Schranke `geltungAb` und keine Form `…Am`: Für 2019 gilt eine eingegebene Verlängerung (`verlaengertBis`), die es erst seit LGBl. Nr. 8/2021 gibt. Unmögliche Daten werden nicht abgefangen (Termin `⟨2027, 13, 1⟩` liefert eine Antwort); ebenso gibt `ablenkungNachAbs8` bei ungültigem Tag `nein` statt `none`. Vorschlag: `gueltig` prüfen (`none`) und den Zeitraum im Doc-Kommentar oder über `…Am` begrenzen.
9. **`BgldJagdG/Wildfolge.lean`, `## Rechtsprechung`.** Zur Volltextsuche heißt es, die Treffer seien Entscheidungen zum Jagdgesetz 2004. Einer der Treffer (LVwG Burgenland E 025/10/2022.003/007) ergeht zum Gesetz von 2017 (§ 13 Abs 5), nicht zur Wildfolge. Vorschlag: so nennen.

## Prüfblatt

* § 97 und § 103: nachgelesen, die Einordnung (betrifft die Jagenden) trifft zu.
* § 102: Abs 1 bis 3 nachgelesen; „keine Wirkung“ ist vertretbar. Die Behörde kann nach Abs 3 und Abs 7 Z 3 auch Maßnahmen zur Ernährung des Wildes vorschreiben; das Verhältnis zu § 88 regelt der Text nicht.
* § 3: Die Angabe, er wirke nicht auf die neuen Module, trifft nicht zu (Fund 5).
* § 94 kommt im Prüfblatt nicht vor (Fund 4).

## Ohne Befund

Grenzwerte 1 kg, 200 m, drei Kirrungen je angefangene 100 ha, Bestandsalter 10 und 30, 48 Stunden, Alter 16 und 18, höchstens drei Wiederholungen und die Frist von drei Monaten; Strafrahmen nach § 162 (Treibjagd über die Auffangziffer richtig erklärt); Schlussteil des § 91 Abs 3 (Z 1 bis 7 nur bei grundsätzlicher Einräumung); Wege und Ausnahmen des § 96 Abs 2. Die Frühjahrssperren von 2020 berühren keine der gerechneten Regeln in ihrer geltenden Fassung.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 `ablenkungNachAbs8` vor dem Geltungsbeginn | `none` vor dem 27. Februar 2021 und für unmögliche Tage, Beispiele beiderseits; der Kopf sagt, für welche Fassung `kirrungZulaessig` gilt. |
| 2 Zweck „Schutz des Eigentums“ | `imHofErlaubt` hat die Wertung `zumSchutz`; Frage und Antwort nennen den Zweck. |
| 3 Fütterung nach § 88 Abs 1 | Ausgang in `nachAbs1Zugelassen` umbenannt; Docstring und Lesarten sagen, dass § 88 Abs 7 und § 89 Abs 1 gesondert zu prüfen sind. Keine neuen Eingaben. |
| 4 § 94 Abs 2 | Unter „Nicht modelliert“ in Betreten, Fuetterung und Wildfolge, in den Befunden und in der Frage zum Juli genannt. |
| 5 Zweck der Kirrung (§ 3 Abs 6) | Wertung `zweckNachAbs6`, mit Zitat und Beispielen; § 3 Abs 7 bei der Notzeit genannt. |
| 6 § 100 Abs 3 und § 101 Abs 2 | Unter „Nicht modelliert“ genannt; Docstring von `lufwArbeit` und Antwort zur Treibjagd nennen die Verständigung. |
| 7 § 64 Abs 1 Z 1 | Als Lesart im Kopf von Jagdpruefung. |
| 8 Wiederholung ohne Geltungsbeginn | `wiederholung` und `nurPraktischerTeil` geben `none` für Termine vor dem 4. Juli 2024 und für unmögliche Tage, mit Beispielen. |
| 9 Volltextsuche Wildfolge | Die Entscheidung zum Gesetz 2017 ist genannt. |
