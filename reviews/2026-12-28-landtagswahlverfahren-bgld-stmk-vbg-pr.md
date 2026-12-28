# Review: Burgenländische Landtagswahlordnung 1995, Wahlverfahren (§§ 1, 3, 21, 25 bis 29, 35 bis 41, 54c, 60 bis 62, 75 bis 86, 88)

Inoffiziell, keine Rechtsauskunft. Unabhängige semantische Prüfung eines KI-Agenten.

Geprüft: `BgldLTWO/{Mandate,Stimme,Verzeichnis,Vorschlag}.lean`, `Wahlen/Stichzeit.lean` und `Fragen/LandtagswahlVerfahren.lean`
gegen die RIS-Texte (Gesetzesnummer 10000427). Die Rechtsprechungsabfragen zu § 61 (VfGH, Rechtssätze) und ‚Vorzugsstimme‘
(VfGH, Entscheidungstexte) wurden wiederholt: je kein Treffer. Die Module wurden nicht gebaut; die Gegenbeispiele zu F1 und F2
sind an den verwendeten Bausteinen (`dhondt`, Verschiebung nach `zpo126`) nachgerechnet.

## Befunde

### F1 (K1) `restmandate` gibt bei gleichem Anspruch von drei Parteien ein festes Ergebnis
`BgldLTWO/Mandate.lean`, `restmandate`.
§ 82 Abs 5: „Wenn nach dieser Berechnung zwei Parteien auf ein Restmandat den gleichen Anspruch haben, entscheidet das Los.“
Verglichen wird nur die Reihenfolge mit der umgekehrten Reihenfolge. Die mittlere Partei steht in beiden an derselben Stelle:
`restmandate 3 1 (fun _ => 10) 1 = some 0` und `restmandate 3 2 (fun _ => 10) 1 = some 1`, obwohl alle drei Parteien denselben
Anspruch haben und das Los auch anders fallen kann.
Vorschlag: je Partei `i` die beste und die schlechteste Stellung rechnen (`i` an den Anfang bzw. ans Ende tauschen) und nur bei
Gleichheit `some` geben. Beispiel mit drei gleichen Parteien: alle drei `none`.

### F2 (K1) Briefwahlkarte, die nach dem Wahltag einlangt, ist „offen“
`Wahlen/Stichzeit.lean`, `rueck`; `BgldLTWO/Stimme.lean`, `rechtzeitig` und `briefwahlNichtig`.
§ 54c Abs 3 Z 1: nichtig, wenn die Wahlkarte „nicht spätestens am zweiten Tag vor dem Wahltag bis 14 Uhr bei der zuständigen
Gemeinde eingelangt ist“.
Wahltag Sonntag, 28. Oktober 2029: Der zweite Tag davor ist der Nationalfeiertag, die verschobene Lesart rückt auf Montag, den 29.,
also hinter den Wahltag. `briefwahlNichtig ⟨2029,10,28⟩ (.gemeinde ⟨toTag 2029-10-29, 600⟩) k` ist `offen`; richtig ist `ja`.
§ 54c Abs 4 verlangt die Übergabe der eingelangten Karten vor Beginn der Wahlhandlung.
Vorschlag: `| .gemeinde e => if wahltag ≤ e.tag then .nein else rueck wahltag 2 840 e`, mit diesem Beispiel als Satz.

### F3 (K2) Überzählige Vorzugsstimmen und ein Kreuz bei einer anderen Partei: fest gültig ohne Stütze im Wortlaut
`BgldLTWO/Stimme.lean`, `nachUeberzahl` (letzter Zweig) und Satz `ueberzahl`.
`pruefe ⟨[2], [1,1], [1,1,1,1]⟩ = .gueltig 2` und `pruefe ⟨[2], [1,1], []⟩ = .gueltig 2`.
§ 61 Abs 4 Z 2 gilt hier nicht („und zusätzlich keine andere Partei gewählt“), Z 1 nicht (keine gültige Vorzugsstimme), Z 3 nennt
als Voraussetzung: „Der Wähler hat keinem Wahlwerber eine Vorzugsstimme gegeben“. Ob das Kreuz trotz der widersprechenden
Zeichen eindeutig ist, hängt an § 62 Abs 1 Z 5 („nicht eindeutig hervorgeht, welche Partei er wählen wollte“). § 62 nennt sonst
keinen Ungültigkeitsgrund; dass das Kreuz zählt, ist gut vertretbar, aber eine Lesart.
Vorschlag: in diesem Zweig `.offen q` (mit `q` als angezeichneter Partei), oder die Lesart als eigene Annahme im Kopf nennen und
im Docstring von `ueberzahl` als Lesart kennzeichnen.

### F4 (K2) Rückzug einer Unterstützung: „nach Einlangen“ fehlt
`BgldLTWO/Vorschlag.lean`, `unterstuetzungsRueckzugWirksam`.
§ 38 Abs 2: „Eine Zurückziehung einzelner Unterstützungserklärungen nach Einlangen des Kreiswahlvorschlages ist von der
Kreiswahlbehörde nicht zur Kenntnis zu nehmen, es sei denn, …“
Ein Rückzug vor dem Einlangen ohne Irrtum, Täuschung oder Drohung ergibt `nein`; dazu sagt die Stelle nichts.
Vorschlag: Eingabe `nachEinlangen : Bool`; bei `false` `.offen`.

### F5 (K3) Fristen und Befunde ohne Absicherung
* `Vorschlag.lean`: `Frist.landesvorschlag`, `.ergaenzung` und `.erklaerungSelberKreis` kommen in keinem Satz und keinem Beispiel
  vor, `.unterstuetzungZurueck` nicht an der Grenze 16:00/16:01. Vorschlag: je ein Paar letzter/erster Zeitpunkt für die Wahl am
  19. Jänner 2025 (§§ 81 Abs 1, 39, 38 Abs 4, 38 Abs 2).
* `Stimme.lean`, Befund ‚Überzählige Stimmen der einen Liste schaden der anderen nicht‘: `ueberzahl_schadet_nicht` sind drei
  Zahlenbeispiele. Vorschlag: Allsatz (eine gültige Stimme der einen Liste, beliebig viele derselben oder einer anderen Partei über
  der Höchstzahl auf der anderen) oder im Befund „zum Beispiel“.

### F6 (K4) Frage mit falschem Wahltag und ohne Land
`Fragen/LandtagswahlVerfahren.lean`.
* `frage_bgld_vorschlag_13_uhr` nennt die „burgenländische Wahl am 26. Jänner 2025“. Gewählt wurde im Burgenland am
  19. Jänner 2025 (26. Jänner war der Wahltag 2020). Vorschlag: 19. Jänner 2025 und Eingang am 13. Dezember 2024.
* `frage_bgld_alt_offen`: Weder Frage noch Antwort nennen das Burgenland. Vorschlag: „bei der burgenländischen Landtagswahl vom
  Jänner 2020“.

### F7 (K4) Prosa weiter als der Satz
* `Verzeichnis.lean`, `vor_giltAb_offen`: „ab diesem Tag nicht“ gilt nicht allgemein (`aufnahmeNachAusschluss` und
  `berichtigungRechtzeitig` können auch danach `offen` sein); geprüft ist nur `einwendungRechtzeitig` an zwei Tagen.
  Vorschlag: so benennen.
* `Verzeichnis.lean`, Befund ‚Ein Fristende am freien Tag rückt‘: `frist_nie_frueher` beweist nur, dass es nie früher liegt.
  Vorschlag: Befund entsprechend umformulieren oder das Samstagsbeispiel nennen.
* `Stimme.lean`, `verschiedene_parteien`: „ist keine bezeichnet, ist der Zettel ungültig“ gilt nicht, wenn eine der Listen über der
  Höchstzahl liegt (`⟨[], [1], [2,2,2,2]⟩` ist gültig für 1). Vorschlag: „innerhalb der Höchstzahlen“ ergänzen.
* `Wahlen/Stichzeit.lean`, Kopf: ‚für die Landtagswahlordnungen (`BgldLTWO`)‘; es ist nur die burgenländische.

## Ohne Befund

Wahlzahl, Vier-Prozent-Grenze, Teilnahme am zweiten Verfahren, Restmandate der Wahlkreise (§ 3 Abs 4), Reihung nach § 77,
Vorzugsstimmenschwelle (§ 83), die Tage und Uhrzeiten der Fristen, die übrigen Zweige der Gültigkeit (§ 61 Abs 3, 5, 6, § 62) und
die Mängel der Wahlkarte.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| F1 | `restmandate` rechnet jede Partei einmal an der ersten und einmal an der letzten Stelle (`tausche`); Beispiel mit drei gleichen Parteien. |
| F2 | `rechtzeitig`: Einlangen bei der Gemeinde am Wahltag oder später ist `nein`; Satz `briefwahl_nach_wahltag`. |
| F3 | Überzahl mit genau einer anderen angezeichneten Partei ist `offen` (Lesart 5 in `Stimme`); Satz `ueberzahl` angepasst. |
| F4 | `unterstuetzungsRueckzugWirksam` hat die Eingabe `nachEinlangen`; davor `offen`. |
| F5 | Beispiele an den Grenzen für Landeswahlvorschlag, Ergänzung, Erklärung nach § 38 Abs 4 und Rückzug 16:00/16:01; Befund zur Überzahl als „zum Beispiel“ formuliert. |
| F6 | Wahltag 19. Jänner 2025 (RIS, Verordnung über die Landtagswahl 2025, § 2, `LBG40027136`), Eingang 13. Dezember 2024; die zweite Frage nennt das Burgenland. |
| F7 | Docstring von `vor_giltAb_offen`, Befund zu `frist_nie_frueher`, Docstring von `verschiedene_parteien` und Kopf von `Stichzeit` enger gefasst. |

## Nachtrag: Schlussprüfung (28. 12. 2026)

| Fund | Erledigung |
|---|---|
| `pruefe`: Vorzugsstimmen für verschiedene Parteien, keine davon gültig, und ein Kreuz für genau eine Partei ergaben „gültig“. § 61 Abs 4 nennt den Fall nicht, ebenso wenig wie den in F3. | `offen` (Lesart 5, `nurKreuz`); Satz `verschiedene_parteien` angepasst |
| `kuvert`: Zwei offene Zettel verschiedener Parteien ergaben immer „ungültig“. Das stimmt nur, wenn beide an derselben Lesart 3 hängen. | sonst `offen`; Satz `kuvert_offen` ergänzt |
| `aufnahmeNachAusschluss`: „ja“ auch für ein Begehren vor dem Ende des Ausschlusses, wozu § 21 Abs 2 nichts sagt | `offen`, mit Beispiel |
