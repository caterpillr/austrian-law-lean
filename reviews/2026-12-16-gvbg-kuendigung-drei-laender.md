Gemini nicht verfügbar

Ein Subagent (Sonnet/Haiku-Gegenprüfung) hat das Paket nach dem Skill geprüft.

# Semantische Gegenprüfung: Gemeinde-Vertragsbedienstete (Steiermark, Salzburg, Tirol)

Geprüft: `GVBG/Kuendigungsfrist.lean`, `GVBG/Befristung.lean`, `StmkGVBG/Kuendigung.lean`, `SbgGVBG/Kuendigung.lean`, `TGVBG/Kuendigung.lean`, `Fragen/Gemeindebedienstete.lean` (alle unter `AustrianLawLean/`). Grundlage: die RIS-Textdateien vom 16. 12. 2026 (Stmk, Sbg, Tirol). Keine RIS-Abfragen, keine Änderungen an Dateien außer diesem Bericht.

## Bestätigt (ohne Fund)

* **Kündigungsfrist-Tabelle** (`kuendigungsfrist`): Stufen und Schwellen stimmen mit Stmk § 36 Abs 1, Sbg § 117 und Tirol § 95 Abs 1 überein. Alle Grenzen (5/6, 11/12, 23/24, 59/60, 119/120, 179/180 Monate) sind in `kuendigungsfrist_grenzen` richtig. Die Monatszählung ist als Lesart gekennzeichnet.
* **Probe und Befristung** (`probeZulaessig`, `verlaengerungZulaessig`, `befristungZulaessig`): Die Ungleichungen entsprechen dem Wortlaut (Stmk § 8 Abs 4, Sbg §§ 10a, 11 Abs 1, Tirol § 6 Abs 4 bis 6). Die Grenzfälle sind beidseitig abgesichert.
* **Tirol § 94 Abs 1** (`kuendigungsform`, Grenze bei zwölf Monaten): Die Stufe stimmt.
* **Stmk § 35 Abs 1** (`schutzfristMonate`, `kuendigungNurMitGrund`): Schwelle 12 bzw. 24 Monate stimmt mit dem Wortlaut überein.
* **Zitate und Dokumentnummern** in den Dateiköpfen stimmen mit den Textdateien überein (bis auf die Ziffern, siehe unten).
* **Fragen:** Alle acht Antworten beginnen mit Ja oder Nein, und die Antworten stimmen mit den Modellen überein.
* **`kuendigungsfrist_monoton`** ist ein echter Satz für alle Eingaben (der Beweis erfasst `rang`, die Richtung ist „nicht kürzer“).

Nicht geprüft: die Angaben „Rechtsprechung: keine Treffer“ in allen Dateiköpfen. Ohne RIS-Zugang lässt sich das nicht nachvollziehen.

## Funde

### 1. Fehler: `GVBG/Kuendigungsfrist.lean`, `kuendigungsfrist_monoton` (Docstring, Zeile 74)

Der Docstring sagt: „Die Frist wächst nicht, wenn das Dienstverhältnis länger gedauert hat.“ Das ist verdreht. Der Satz `(kuendigungsfrist a).rang ≤ (kuendigungsfrist b).rang` für `a ≤ b` besagt, dass die Frist mit längerer Dienstzeit nicht kürzer wird, also nicht gleichbleibt oder fällt. Richtig wäre etwa: „Die Frist wird nicht kürzer, wenn das Dienstverhältnis länger gedauert hat.“

Gesetzesgrundlage (Stmk § 36 Abs 1): „nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche, 6 Monaten 2 Wochen, …“ Die Frist steigt also nur, sie fällt nie.

### 2. Fehler: `GVBG/Kuendigungsfrist.lean`, Befund `kuendigungsfrist_monoton` (Zeile 35)

Der Befund sagt: „Je länger das Dienstverhältnis gedauert hat, desto länger ist die Frist.“ Das behauptet strenges Wachstum. Der Satz beweist aber nur schwache Monotonie (`≤`). Gegenbeispiel: 0 und 5 Monate ergeben beide „1 Woche“ („weniger als 6 Monaten 1 Woche“), ebenso 12 und 23 Monate („1 Monat“). Richtig: „Eine längere Dienstzeit verkürzt die Frist nie; die Frist steigt nur an den Stufen.“ Der zweite Satz des Befunds ist korrekt, der erste nicht.

### 3. Hinweis: `GVBG/Kuendigungsfrist.lean`, Kopf „Nicht modelliert“ (und Lesart „angefangener Monat“)

Die Kündigungsfrist wird nur aus der Dauer berechnet, die als Eingabe kommt. Die Berechnung der Dauer selbst bleibt unerwähnt. Tirol § 95 Abs 2 Satz 2: „Für die Berechnung der Kündigungsfrist gilt § 70 Abs. 9 sinngemäß.“ Sbg § 117 Satz 3: „Bei der Berechnung der Kündigungsfrist ist § 113 Abs. 10 sinngemäß anzuwenden.“ Beide Vorschriften rechnen Vordienstzeiten bei Gebietskörperschaften zu, wenn die Lücke höchstens sechs Wochen beträgt. Das Modul nennt diese Anrechnung nicht (nur das Tirol-Modul nennt § 70 Abs 9). Die Lesart „ein angefangener Monat zählt nicht mit“ ist im Kopf als Lesart markiert, nicht aber mit dem Hinweis auf die Anrechnung.

### 4. Hinweis: `GVBG/Befristung.lean`, Kopf (Zitierung)

a) „§ 8 Abs 4 Satz 2 und 3“: Satz 3 betrifft die Karenzvertretung („Bei Beendigung einer Karenzvertretung kann … eine zweite Karenzvertretung vereinbart werden.“), nicht die Verlängerungsregel. Die Verlängerungsregel ist Satz 2 („… kann auf bestimmte Zeit zweimal verlängert werden; diese Verlängerungen dürfen insgesamt zwei Jahre nicht überschreiten.“).

b) Der Ausnahmekatalog nennt bei Salzburg „Karenzvertretungen, auch über sechs Jahre“. Sbg § 11 Abs 2 sagt aber: „Wird das Dienstverhältnis über die im Abs 1 und 1a geregelten Zeiträume fortgesetzt, wird es von da ab so angesehen, wie wenn es von Anfang an auf unbestimmte Zeit eingegangen worden wäre. Dies gilt auch dann, wenn die Dauer der Karenzvertretung(en) einen Zeitraum von sechs Jahren übersteigt.“ Das ist eine Folgeregel (unbefristet), keine Ausnahme von der Verlängerungsgrenze. Die Formulierung im Kopf ist daher irreführend.

### 5. Hinweis: `StmkGVBG/Kuendigung.lean`, Befund `kuendigung_grund_ab_zwoelf_monaten` und Lesart „Angabe des Grundes“

a) Der Befund sagt: „Ab zwölf Monaten Dienstzeit ist eine Kündigung nur schriftlich und mit Grund zulässig.“ Das Modell bildet nur den Grund ab (`kuendigungNurMitGrund`). Die Schriftform wird nicht modelliert. Der Befund sollte das sagen oder die Schriftform ergänzen.

b) Stmk § 35 Abs 1 verlangt „nur schriftlich und mit Angabe des Grundes“. Das Sbg-Modul liest „Angabe der Gründe“ ausdrücklich als Lesart (Grund muss bestehen). Im Stmk-Modul wird dieselbe Wendung ohne Lesart-Hinweis als „ohne Grund nicht möglich“ dargestellt (auch in `Fragen`). Die Behandlung ist also ungleich. Stmk § 35 Abs 2 hat den gleichen Bezug („Ein Grund, der den Dienstgeber nach Ablauf der im Abs. 1 genannten Frist zur Kündigung berechtigt, liegt insbesondere vor, …“). Entweder beide Lesarten kennzeichnen oder beide begründen.

### 6. Hinweis: `SbgGVBG/Kuendigung.lean`, Kopf, Lesart „Der Grund muss bestehen“

Die Lesart stützt sich auf „Ein Grund, der den Dienstgeber … zur Kündigung berechtigt“ (Sbg § 116 Abs 2). Der Wortlaut sagt nicht ausdrücklich, dass der Grund bestehen muss. Er definiert den Grund. Außerdem ist der Satz „Diese Lesart entscheidet, ob ein Vergleich mit Steiermark gleich ausgeht (dort braucht es schon ab einem Jahr einen Grund, § 35 Abs 1)“ verwirrend: Der Unterschied zu Steiermark liegt in der Schwelle (ein Jahr gegen zwei Jahre), nicht in der Lesart. Die Lesart ändert nur, was der Grund leisten muss.

### 7. Hinweis: `SbgGVBG/Kuendigung.lean`, Kopf (Zitierung)

„§ 116 Abs 1 Satz 4 und 5“: Der zitierte Text ist ein einziger Satz (Satz 4): „Von Seiten der Gemeinde können befristete Dienstverhältnisse nach Ablauf eines Jahres binnen eines weiteren Jahres ohne Angabe von Gründen und danach unter der Angabe von Gründen durch Kündigung aufgelöst werden.“ Satz 5 existiert nicht. Richtig: Satz 4.

### 8. Hinweis: `SbgGVBG/Kuendigung.lean`, Befund `begruendung_ab_zwei_jahren` und Theorem `salzburg_zwischen_einem_und_zwei_jahren_ohne_begruendung`

Der Befund sagt: „eine Kündigung davor braucht keine Gründe.“ Für unbefristete Verhältnisse stimmt das. Für befristete Verhältnisse gilt aber: Die Gemeinde kann nur „nach Ablauf eines Jahres“ ohne Angabe von Gründen kündigen (Sbg § 116 Abs 1 Satz 4, siehe Fund 7). Vor dem ersten Jahr ist eine solche Kündigung im Text nicht vorgesehen. Der Theorem-Satz `∀ m, m < 24 → begruendungNoetig m = false` ist dafür formal richtig (er betrifft nur die Begründungspflicht), aber die Prosa suggeriert eine Kündigungsmöglichkeit, die der Wortlaut für befristete Verhältnisse nicht gibt. Der Befund sollte auf unbefristete Verhältnisse begrenzt werden.

### 9. Hinweis: `SbgGVBG/Kuendigung.lean`, Befund `salzburg_zwischen_einem_und_zwei_jahren_ohne_begruendung` (auch `Fragen`, Frage zu Salzburg achtzehn Monate)

Der Befund sagt: „Das ist der Abstand zu Steiermark, wo ab einem Jahr ein Grund verlangt wird.“ Das gilt nur für Vollzeit. Stmk § 35 Abs 1 Satz 2: „An Stelle des einjährigen Zeitraumes tritt ein solcher von 2 Jahren, wenn das Ausmaß der Wochenarbeitszeit weniger als die Hälfte der für einen vollbeschäftigten Vertragsbediensteten vorgeschriebenen Arbeitszeit beträgt.“ Im Frage-Text fehlt der Hinweis „Vollzeit“ ebenfalls. Das Modell rechnet mit `false` (Vollzeit), das ist im Text nicht gesagt.

### 10. Hinweis: `TGVBG/Kuendigung.lean`, Typ `Kuendigungsform` und `kuendigungsform`

Tirol § 94 Abs 1 Satz 2: „… so kann der Dienstgeber das Dienstverhältnis auch mündlich und ohne Angabe des Grundes kündigen.“ Das Wort „auch“ heißt: schriftlich ohne Grund ist ebenfalls zulässig. Der Typ hat aber nur den Konstruktor `muendlichOhneGrund`. Die Schriftform ohne Grund fehlt, obwohl der Docstring „Form und Grund der Kündigung“ sagt. Der Befund „davor genügt eine mündliche Kündigung ohne Grund“ ist als Mindestaussage richtig, die Typfassung aber nicht vollständig.

### 11. Hinweis: `TGVBG/Kuendigung.lean`, Befund `kuendigung_ab_zwoelf_monaten_nur_mit_grund`

Der Bezeichner existiert nicht. Das Theorem heißt `ab_zwoelf_monaten_nur_mit_grund` (ohne Präfix). Bitte den Befund angleichen.

### 12. Hinweis: `Fragen/Gemeindebedienstete.lean`, `frage_tirol_probezeit_drei_monate` (Antwort) und `TGVBG/Kuendigung.lean`, `probezeitZulaessig`

Die Antwort „Nein. Eine Probezeit kann in Tirol nur für den ersten Monat vereinbart werden“ stellt die Lesart „Probezeit höchstens ein Monat“ als gesichert dar. Sie ist im Modul als Lesart markiert. Der Gesetzeswortlaut lautet: „Für den ersten Monat des Dienstverhältnisses kann eine Probezeit vereinbart werden.“ Die Lesart ist plausibel, die Antwort sollte sie aber nennen. Die Befunde zur Probezeit in Tirol sind ebenfalls ohne Lesart-Hinweis formuliert.

### 13. Hinweis: `Fragen/Gemeindebedienstete.lean`, `frage_frist_fuenf_jahre_zwei_monate`

Die Frage-Antwort sagt: „Die Frist endet dann mit dem Ablauf eines Kalendermonats; wann genau das ist, rechnet das Modell nicht (`kuendigungsfrist_grenzen`).“ Der Verweis passt nicht: `kuendigungsfrist_grenzen` betrifft die Stufenwechsel der Dauer, nicht das Fristende. Die Aussage, dass das Fristende nicht berechnet wird, ist richtig, sie braucht aber einen anderen Verweis (etwa auf den Kopf von `GVBG.Kuendigungsfrist`, Abschnitt „Nicht modelliert“).

## Zusammenfassung

Insgesamt 13 Funde: 2 Fehler (`kuendigungsfrist_monoton` im Docstring und `kuendigungsfrist_monoton` im Befund, beide Schwäche bzw. Verdrehung der Ungleichung), 11 Hinweise (Zitierungen, nicht modellierte Anrechnung von Vordienstzeiten, Lesarten ohne Kennzeichnung, ein falscher Bezeichner, zu weit gefasste Befunde für befristete Verhältnisse). Die Kernstufen, die Grenzen und die Probe- und Befristungsregeln sind wortgetreu umgesetzt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (`kuendigungsfrist_monoton`, Docstring) | Docstring korrigiert: „wird nicht kürzer“, schwache Monotonie ausdrücklich genannt. |
| 2 (Befund „desto länger“) | Befund auf schwache Monotonie begrenzt; Gegenbeispiel (0 und 5 Monate) im Kopf genannt. |
| 3 (Vordienstzeiten, § 70 Abs 9 / § 113 Abs 10) | Unter „Nicht modelliert“ ergänzt; die Dauer kommt als Eingabe. Inhalt der Anrechnung nicht behauptet. |
| 4a (Stmk § 8 Abs 4 „Satz 2 und 3“) | Auf Satz 2 korrigiert (Satz 3 betrifft die Karenzvertretung). |
| 4b (Sbg § 11 Abs 2 als „Ausnahme“) | Umformuliert: Karenzausnahmen (Abs 1a) und Fortsetzungsregel (Abs 2) getrennt genannt. |
| 5a (Stmk Befund, Schriftform) | Befund sagt jetzt: nur die Schwelle wird geprüft; Schriftform und Bestehen des Grundes nicht modelliert. |
| 5b (Stmk „Angabe des Grundes“ ohne Lesart) | Lesart ergänzt (Grund muss bestehen), wie in Salzburg. |
| 6 (Sbg Lesart-Satz) | Lesart unverändert; verwirrenden Vergleichssatz durch Hinweis ersetzt, dass die Schwelle davon unabhängig ist. |
| 7 (Sbg „Satz 4 und 5“) | Auf Satz 4 korrigiert. |
| 8 (Sbg Befund bei befristeten Verhältnissen) | Befund auf unbefristete Verhältnisse begrenzt; Theorem umbenannt in `begruendung_fehlt_unter_zwei_jahren`. |
| 9 (Stmk-Vergleich ohne Vollzeit-Hinweis) | Befund nennt Vollzeit (ein Jahr) und Teilzeit (zwei Jahre) ausdrücklich. |
| 10 (Tirol „auch mündlich“) | Konstruktor umbenannt zu `formfreiOhneGrund` (mündlich oder schriftlich, ohne Grund). Fragen angepasst. |
| 11 (falscher Bezeichner) | Befund nennt `ab_zwoelf_monaten_nur_mit_grund`. |
| 12 (Tirol-Probezeit als gesichert) | Antwort nennt die Lesart und verweist auf den Kopf des Moduls. |
| 13 (Verweis Fristende) | Verweis auf den Abschnitt „Nicht modelliert“ statt `kuendigungsfrist_grenzen`. |

Die Gegenprüfung hat keine Fehler in der Stufentabelle, den Grenzen, den Probe- und Verlängerungsregeln und den Dokumentnummern gefunden; die Befunde zur Rechtsprechung sind nicht per RIS nachgeprüft (Abfragen ohne Treffer, siehe Dateiköpfe).
