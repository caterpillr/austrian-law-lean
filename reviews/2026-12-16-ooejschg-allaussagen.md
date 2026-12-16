Gemini nicht verfügbar (Gegenprüfung nur durch einen Agenten, ohne zweites Modell).

# Review: Oö. JSchG, Allaussagen (§§ 5, 8)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/OoeJSchG/QuerschnittAllaussagen.lean`,
`AustrianLawLean/Fragen/OoeJugendschutzAllaussagen.lean`, gegen das Modell `AustrianLawLean/OoeJSchG/Querschnitt.lean`
und `Grundlagen/Uhrzeit.lean`, `Grundlagen/Jugendschutz.lean`. Nur gelesen; kein Build, kein RIS (die Wortlaute stehen im
Kopf von `Querschnitt.lean` und wurden nicht neu abgefragt).

## Ergebnis in Kürze

Keine Funde der Klassen 1 und 2. Die Richtungen aller Ungleichungen und Implikationen stimmen, die Zählungen 1021 und 1141
stimmen, die Fragenantworten sind im Modell richtig. Offen sind drei Unschärfen der Klasse 3 und fünf der Klasse 4.

## Nachgerechnet

* 1021: Minuten 300 bis 1320 einschließlich = 1320 - 300 + 1 = 1021 (5:00 bis 22:00 = 17 h 0 min plus die Endminute). Stimmt.
* 1141: Minuten 300 bis 1439 = 1140, dazu Minute 0 = 1141; 1440 - 1141 = 299 Minuten = 4:59 Stunden (0:01 bis 4:59). Stimmt zu
  „der Tag minus 4:59 Stunden“ und „verboten sind 0:01 bis 4:59“.
* `Uhrzeit.zwischen (um 5 0) (um 22 0)`: `a ≤ b`, also `300 ≤ t ∧ t ≤ 1320`. `zwischen (um 5 0) (um 0 0)`: `a > b`, also
  `300 ≤ t ∨ t ≤ 0`, also `t = 0`. Passt zu `erlaubteZeit_unter14_gdw` und `erlaubteZeit_14_bis_15_gdw`.
* Altersstufen: `alter < 14` (bis zum vollendeten 14. Lebensjahr), `14 ≤ alter < 16`, `16 ≤ alter` entsprechen § 5 Abs 1 Z 1 lit a, b, c.
* `erlaubteZeit_gdw`, `erlaubteZeit_mono`, `aufenthaltErlaubt_mono`: Richtung richtig (jünger erlaubt, dann älter erlaubt;
  `stoffVerboten_anti`: höher verboten, dann niedriger verboten). `mitBeruf_hoechstens`: mit Ausnahme verboten, dann auch ohne;
  Richtung richtig und im Docstring richtig benannt.
* `begleitet_erziehungsberechtigt_erlaubt`: Die Hypothesen (`erziehungsberechtigt = true`, keine behördliche Beschränkung) sind im
  Docstring genannt; die Bedingung „Ziele § 1 Abs 1 Z 1 / Wohl“ steht als Lesart im Kopf und in „Nicht modelliert“. Das ist als Lesart gekennzeichnet.
* Beidseitige Grenzen: 22:00/22:01, 5:00/4:59, 0:00/0:01, 4:59/5:00 (je als `example`), Bier 15/16, Schnaps und Nikotin 17/18 (als `example`)
  und als Allaussage über `_gdw`. Alter 13/14 und 15/16 sind nur über die Allaussagen (`erlaubteZeit_gdw`, `erlaubteZeit_ab16`) abgesichert, siehe Fund 8.

## Funde

### Klasse 3 (überzogen oder nicht mitbewiesen)

**F1. Kopf und `stoffVerboten_gdw`: „genaue Altersgrenzen der Verbote“ für sonstige Rauschmittel (§ 8 Abs 4).**
`QuerschnittAllaussagen.lean` Zeilen 16 und 169 bis 178: Der Docstring führt die Rauschmittel unter „§ 8 Abs 1 und 1a“ und gibt
„unter 18, soweit nicht medizinisch“ als genaue Grenze aus. Das Gesetz (Wortlaut im Kopf von `Querschnitt.lean`, Abs 4) verbietet
die „missbräuchliche Verwendung“ von Drogen und Stoffen, nicht den Erwerb, den Besitz und den Konsum; Abs 4 nennt keine Altersgrenze
außer „Jugendlichen“ (2 Z 1: bis 18). Das Modell ignoriert `Handlung` und `Ort` (`stoffVerboten` nimmt sie als `_h`, `_o`), also
beweist die Allaussage für `.rauschmittel` auch für `.erwerben`, dass es verboten ist. Die Zuordnung Erwerb gleich missbräuchliche Verwendung
ist eine Lesart des Modells, im neuen Modul nicht ausgewiesen. Vorschlag: im Docstring Abs 4 getrennt nennen und den Zweig `.rauschmittel`
ausdrücklich als Modellentscheidung (Handlung egal, „missbräuchlich“ gleich „nicht medizinisch“) kennzeichnen; im Kopf „genaue Altersgrenzen“
auf Alkohol und Tabak einschränken oder dasselbe vermerken.

**F2. Die Zählsätze `erlaubteMinuten_unter14` und `erlaubteMinuten_14_bis_15` zählen nicht das Modell.**
Zeilen 100 bis 109: Gezählt wird `(List.range 1440).filter (fun m => 300 ≤ m ∧ m ≤ 1320)`, eine Kopie des Prädikats aus `erlaubteZeit_unter14_gdw`, nicht
`erlaubteZeit`. Die Befunde sagen „im Modell also 1021 Minuten (`erlaubteMinuten_unter14`)“ und „1141 erlaubte Minuten“. Die Verbindung zum Modell
ist nur gedanklich (über `_gdw`), kein Satz stellt sie her. Dasselbe Argument tragen die Wörter „Zählung über alle Minuten des Tages“ im Docstring.
Vorschlag: ein Satz der Form
`((List.range 1440).filter (fun m => ∃ h : m < 1440, erlaubteZeit 13 ⟨m, h⟩ = true)).length = 1021` (oder über `Fin 1440` mit `decide +kernel`), jeweils für 13 und 15;
alternativ im Docstring ausweisen, dass die Zählung das aus `_gdw` abgelesene Prädikat zählt.

**F3. Frage 3: das „Mischgetränk mit Wodka“ ist nicht im Satz.**
`Fragen/OoeJugendschutzAllaussagen.lean` Zeilen 36 bis 46: Der Satz prüft `.spirituose` mit 16, 17, 18, nicht „Mischgetränk“. Die Gleichung „Mischgetränk mit Wodka
gleich `Stoff.spirituose`“ steht nur im Doc von `Stoff.spirituose` in `Grundlagen/Jugendschutz.lean` („Alkopops mit Spirituosen“), und der Wortlaut „auch in Form von
Mischgetränken“ (§ 8 Abs 1 Satz 2) deckt das. Der Antworttext benennt die Zuordnung aber nicht als Modellannahme. Vorschlag: einen Halbsatz „Mischgetränke mit gebranntem
Alkohol zählen im Modell als `Stoff.spirituose`“ in die Antwort aufnehmen. Die Antwort selbst (Nein) ist richtig.

### Klasse 4 (kleinere Unschärfen)

**F4. Mehrere Sätze rollen nur eine Definition aus und sind nicht so ausgewiesen.**
`erlaubteZeit_unter14_gdw`, `erlaubteZeit_14_bis_15_gdw`, `erlaubteZeit_ab16`, `stoffVerboten_gdw`, `abgabeVerboten_gdw`, `mitBeruf_gdw` und
`begleitet_erziehungsberechtigt_erlaubt` sind im Kern Entfaltungen von `erlaubteZeit`, `stoffVerboten`, `abgabeVerboten`, `stoffVerbotenMitBeruf`,
`aufenthaltErlaubt` in Mengenform. Das ist nützlich (Normalform für die Monotoniesätze), soll aber nach AGENTS.md im Docstring als „entfaltet die Definition“
stehen. Nur `erlaubteZeit_gdw` trägt „Hilfssatz“. Der Kopf nennt sie „genaue Menge“ und „Allaussage“, nicht aber, dass sie die Definition umformen. Die
nicht-trivialen Sätze sind `erlaubteZeit_mono`, `aufenthaltErlaubt_mono`, `stoffVerboten_anti`, `abgabeVerboten_anti`, `mitBeruf_hoechstens`. Vorschlag: je Satz
„(entfaltet `…`)“ im Docstring und im Kopf einen Satz dazu.

**F5. Befundüberschrift „Genau 17 Stunden und eine Minute am Tag“ klingt wie eine Aussage über das Gesetz.**
Zeile 26: Das ist eine Folge der Minutenmodellierung (22:00 einschließlich); der Fließtext sagt „im Modell“, die Überschrift nicht. Vorschlag: „im Modell“ in die Überschrift.

**F6. `abgabeVerboten_gdw`: „sonstige Rauschmittel sind im Modell nicht erfasst (`false`)“.**
Zeilen 182 bis 190: Ein `false` für „nicht modelliert“ ist nach AGENTS.md (ehrliche Ergebnistypen) heikel; der Satz `… ↔ False` verfestigt es. Sachlich bleibt es richtig,
denn § 8 Abs 2 verweist nur auf Abs 1 und 1a, und Abs 4 enthält kein Abgabeverbot. Der Docstring begründet es mit „nicht erfasst“ statt mit dem Wortlaut von Abs 2.
Vorschlag: Begründung im Docstring auf den Wortlaut von Abs 2 stützen (Verweis nur auf Abs 1 und 1a). Die Berufsausnahme (Abs 3) für die Abgabe fehlt im Modell
(`abgabeVerboten` hat keinen Parameter dafür); der Kopf „Nicht modelliert“ nennt das nicht ausdrücklich.

**F7. Frage 2: Antwort „Ja“ für die Begleitung, ohne Hinweis auf die Annahme „keine behördliche Beschränkung“, und nicht als bedingtes Ja formuliert.**
`Fragen/OoeJugendschutzAllaussagen.lean` Zeilen 25 bis 34: Das Modell setzt `behoerdlichBeschraenkt := false` und `rechtfertigenderGrund := false`; der Text nennt nur die
Bedingung aus Z 2 („sofern vereinbar …“), nicht die Annahme „keine Beschränkung“. Gesetzesgemäß lautet die Antwort „grundsätzlich Ja, wenn mit den Zielen vereinbar und
das Wohl nicht gefährdet“. „Ja (Modell)“ ist vereinbar, aber knapp. Auch ist die Mutter als Erziehungsberechtigte der einfachste Fall; für Aufsichtspersonen nach § 2 Z 4 lit a bis c
(betraut, beruflich) fehlt eine Aussage (und Abs 1a, schriftliche Einverständniserklärung, steht nur unter „Nicht modelliert“). Vorschlag: Antwort umformulieren in
„im Modell Ja; im Gesetz Ja unter der Bedingung der Z 2“.

**F8. Beidseitige Absicherung an den Altersgrenzen 13/14 und 15/16 ohne konkretes Beispiel.**
Der Kopf behauptet für „13/14 Jahre, 15/16 Jahre“ beide Seiten für alle Minuten; das stimmt über `erlaubteZeit_gdw` und `erlaubteZeit_ab16`, aber die `example`s decken nur 12/13 und 15 ab
(das Beispiel zu `erlaubteZeit_mono` zeigt 13 und 14 um 22:00, das ist die erlaubte Seite beider; die verbotene Seite 14 um 4:59 und die Stufe 15 um 0:30 gegen 16 um 0:30 fehlen). Vorschlag: ein `example`
`erlaubteZeit 13 (um 22 30) = false ∧ erlaubteZeit 14 (um 22 30) = true ∧ erlaubteZeit 15 (um 0 30) = false ∧ erlaubteZeit 16 (um 0 30) = true`.

## Beantwortung der Prüffragen im Auftrag

* Docstring und Befund gegen Sätze (∀ gegen Stichprobe): Die Aussagen „für jede Uhrzeit“, „für jedes Alter“ werden von den Sätzen getragen (alle Quantoren stehen im Satz, Hypothesen
  `alter < 14`, `14 ≤ alter < 16`, `16 ≤ alter` im Docstring benannt). Ausnahmen: F1 (Rauschmittel) und F2 (Zählung).
* Zählungen 1021 und 1141: richtig (siehe oben).
* Grenzen beidseitig: ja für Uhrzeiten und Stoffe; Altersgrenzen der Ausgehzeit nur über die Allaussage (F8).
* Fragenantworten: 13 Jahre 22:30 Nein, 22:00 Ja (Modellentscheidung genannt); 15 Jahre 0:30 allein Nein, mit Mutter Ja (Lesart genannt, F7); 16 Jahre Bier Ja, Schnaps Nein, 17 Jahre
  Wodka-Mischgetränk Nein, im Modell richtig (F3).
* Begleitungsklausel Z 2: Als Lesart gekennzeichnet (Kopf, „Nicht modelliert“, Docstring `begleitet_erziehungsberechtigt_erlaubt`); nach dem Wortlaut („in Begleitung einer Aufsichtsperson bis zum
  vollendeten 16. Lebensjahr ohne zeitliche Begrenzung, sofern …“) ist die Wirkung unter 16 richtig, ab 16 ohnehin gegenstandslos. Das Modell macht aus der Z-2-Bedingung nichts (Parameter fehlt, kein
  `Wertung`), erwähnt aber den Mangel ehrlich.
* 22:00 und 24:00: Die Modellentscheidung (Endminute eingeschlossen; „24.00“ gleich Minute 0:00) ist im Kopf von `Querschnitt.lean` und im neuen Modul genannt und rechnerisch konsistent
  (gleiche Behandlung beider Endzeiten). Vorbehalt: 0:00 ist zugleich Beginn der Nacht (0:01 bis 4:59 verboten); ein Leser kann „0:00 erlaubt“ für Tagesbeginn halten. Das ist im Befund erklärt.
* Sätze, die nur eine Definition ausrollen: F4.
* Weitere Prüfungen ohne Fund: keine Voreinstellungen von Tatsachenfeldern im neuen Modul; kein `sorry`, `axiom`, `native_decide`; `decide +kernel` nur für die Minutenzählung (1440 Fälle, klein); Bezeichner
  in Backticks (`erlaubteZeit_unter14_gdw`, `erlaubteZeit_14_bis_15_gdw`, `erlaubteMinuten_unter14`, `erlaubteMinuten_14_bis_15`, `erlaubteZeit_mono`, `aufenthaltErlaubt_mono`, `stoffVerboten_anti`,
  `abgabeVerboten_anti`, `stoffVerboten_gdw`, `abgabeVerboten_gdw`, `mitBeruf_hoechstens`, `begleitet_erziehungsberechtigt_erlaubt`) existieren und beweisen die danebenstehende Aussage; Importe
  in `AustrianLawLean.lean` vorhanden.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Rauschmittel-Zeile in `stoffVerboten_gdw` als Modellentscheidung gekennzeichnet |
| F2 | Zählsätze zählen jetzt über `erlaubteZeit` selbst |
| F3 | Einstufung des Mischgetränks als `.spirituose` in der Antwort genannt |
| F4 | Die `_gdw`-Sätze sind Charakterisierungen der Definition; Docstrings sagen das ("genau dann"), kein weiterer Zusatz |
| F5 | Überschrift „Im Modell genau …“ |
| F6 | Abgabe/Berufsausnahme und Abs 2 für Rauschmittel in „Nicht modelliert“ ergänzt |
| F7 | Frage 2: Bedingung „keine behördliche Beschränkung“ genannt |
| F8 | `example` zu 13/14 und 15/16 ergänzt |
