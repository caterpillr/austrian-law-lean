# Semantische Prüfung: Rettungsdienst Tirol, Kärnten, NÖ, Steiermark, Vertiefung (25. 12. 2026)

Geprüft: `TRDG/Finanzierung`, `KtnRDG/Beitraege`, `NoeRDG/Beitrag`, `StmkRDG/Verfahren`, `Fragen/RettungsdienstVertiefung` und die
geänderten Abschnitte „Nicht modelliert“ gegen den RIS-Wortlaut. Zusätzlich im RIS gelesen: die früheren Fassungen von K-RDG § 9
(`LKT40016694`) und § 10 (`LKT12002248`), StRDG § 11 (`LST40019700`), NÖ RDG §§ 10 und 11 (`LNO40021531`, `LNO40021532`). Die Abfrage
‚RettungsdienstG Krnt‘ (Vwgh, Rechtssätze) ergab wie im Modulkopf keine Treffer.

Die acht Antworten der Fragen stimmen unter den genannten Annahmen mit dem Text überein. Die nachgerechneten Grenztage (Tiroler
Raten, Kärntner 30. Juni, NÖ vier Wochen, Steiermark sechs Wochen) stimmen; die Ausnahme ist der erste Punkt. Keine verdrehte
Ungleichung und keine falsche Rundungsrichtung.

Zeilenformat: Klasse · Datei:Zeile · Deklaration · Stelle · Begründung und Vorschlag.

## Klasse 1

Keine.

## Klasse 2

- 2 · StmkRDG/Verfahren:92-93 · `covidBeruehrt` · § 11 Abs 4 · Geprüft wird das rechnerische Ende (`plusTage 42`), nicht das nach § 33
  Abs 2 AVG verschobene. Zustellung am 8. Februar 2020: rechnerisches Ende Samstag, 21. März, verschoben auf Montag, 23. März; die Frist
  lief am 22. März also noch. Das Modell hält sie für unberührt und gibt für einen Antrag am 4. Mai 2020 `nein`. Vorschlag: mit
  `fristendeAvg33 (zustellung.plusTage 42)` vergleichen; Grenzbeispiele 7. Februar (Antwort) und 8. Februar (`none`).
- 2 · KtnRDG/Beitraege:289-296 · `nachweisRechtzeitig` · § 10 Abs 3 · Der Geltungsbeginn hängt nur am Tag der Vorlage, nicht am
  Nachweisjahr. `nachweisRechtzeitig 2021 ⟨2022, 7, 1⟩` gibt `some .nein`, obwohl die Unterlagen nach Art. II Abs. 2 LGBl. Nr. 58/2022
  (Anlage 1) „erstmals zum 30. Juni 2023 für das Jahr 2022 vorzulegen“ sind und § 10 vorher keinen Abs 3 hatte. Vorschlag: `none` für
  `jahr < 2022`, Satz für 2021 und 2022, Übergangsregel im Kopf zitieren. Im Prüfblatt ist die Anlage 1 mit „k“ und nur als Übergang
  2015 bis 2017 vermerkt; auch das berichtigen.
- 2 · NoeRDG/Beitrag:122-127 · `bescheidFaellig` · § 11 Abs 3 · Die Bedingung ist „nicht innerhalb von vier Wochen entrichtet“. Die
  Eingabe `gezahlt` heißt laut Docstring „bis dahin“ (bis `heute`): Wer am 35. Tag zahlt, bekommt am 36. Tag `nein`, obwohl nicht
  innerhalb der Frist gezahlt wurde. Vorschlag: Eingabe `zahltag : Option Datum` oder `gezahltInnerhalbDerFrist`; ob nach verspäteter
  Zahlung noch ein Bescheid ergeht, sagt der Text nicht (dann `offen`). Dabei als Annahme nennen: `aufforderung` ist der Tag, ab dem
  die Frist läuft, und eine Ersatzpflicht besteht (§ 11 Abs 4: Drittzahlung, Tod auf dem Weg), denn beides prüft die Funktion nicht.

## Klasse 3

- 3 · KtnRDG/Beitraege:267-284 · `gewichtet_durchschnitt`, `gewichtet_mindestens_halb`, `gewichtet_monoton` · § 9a Abs 2 · Die drei
  Sätze erwähnen `gewichtet` nicht; sie sind reine Rechengesetze für `Nat` (`(d + d) * v = 2 * d * v`). `gewichtet` könnte falsch
  rechnen, und alle blieben wahr. Der erste steht als Schlüsselsatz in der Modultabelle mit der Aussage „zählt genau ihre
  Volkszahl“. Vorschlag: über `gewichtet` formulieren, etwa `gewichtet tag d d v = some (2 * d * v, 2 * d)`.
- 3 · TRDG/Finanzierung:178-213 · `anteil_monoton`, `anteil_summe_hoechstens` · § 11 Abs 2 · Dasselbe: Beide Sätze reden nur über
  Divisionen, nicht über `anteilCent`. Vorschlag: über `anteilCent` formulieren.
- 3 · TRDG/Finanzierung:54-55 · Befund „Der Finanzkraftbeitrag aller Gemeinden bleibt ein Rest übrig“ · § 11 Abs 2 · Bewiesen ist nur
  „Summe höchstens Gesamtbetrag“ und nur für zwei Gemeinden; dass ein Rest bleibt, ist nicht gezeigt (bei glatter Teilung bleibt
  keiner), und `anteil_monoton` belegt dazu nichts. Vorschlag: „Abgerundete Anteile übersteigen zusammen den Gesamtbetrag nicht (für
  zwei Gemeinden bewiesen); im Beispiel 1 zu 2 bleibt 1 Cent übrig.“

## Klasse 4

- 4 · KtnRDG/Rettungsdienst:84 · Nicht modelliert · § 10 · Veraltet: „Aufsicht, Rechnungslegung bis 30. Juni … keine Rechtsfolge im
  Modell“. § 10 Abs 3 steht jetzt in `nachweisRechtzeitig`.
- 4 · NoeRDG/Beitrag:13-14 · Geltungsbeginn · „davor war die Gemeinde Beitragsschuldnerin eines Vertrags“ ist unverständlich. Nach
  `LNO40021531` hatte die Gemeinde den Rettungsdienstbeitrag an die Organisation zu entrichten, mit der sie einen Vertrag
  geschlossen hatte; nach `LNO40021532` schrieb sie den Kostenersatz mit Bescheid vor.
- 4 · NoeRDG/Beitrag:73-74 · `beitrag_nie_unter_2021` · § 10 Abs 1 · „Kein Folgejahr senkt den Beitrag“ gilt nur, weil der „Faktor“
  als nichtnegative Erhöhung (`Nat`) gelesen wird; diese Lesart im Docstring nennen.
- 4 · KtnRDG/Beitraege:228-232 · `valorisiertCent` · § 9 Abs 4 lit b · Eine negative Inflationsrate ist mit `Nat` nicht darstellbar,
  der Text sagt „anzupassen“; als Grenze des Modells nennen.
- 4 · StmkRDG/Verfahren:95-110 · `gemeindeantragRechtzeitig` · § 11 Abs 4 · Nicht gesagt ist, was der Tag `antrag` ist (Aufgabe zur
  Post oder Einlangen; vgl. § 33 Abs 3 AVG). Als Annahme nennen.
- 4 · TRDG/Finanzierung:154-157 · `mutwillig_neben_vorrang` · § 10 Abs 2 · Der Satz gibt nur die Eingabe zurück; als bloße
  Entfaltung der Definition ausweisen (ebenso `ersatzpflichtig_grenze`).
- 4 · Modultabellen-Zeilen in NoeRDG, StmkRDG, KtnRDG · Unter „Beispiele für Sätze“ stehen Definitionen (`beitrag2021Cent`,
  `antragsfristEnde`, `entschaedigung`); durch Satznamen ersetzen (`beitrag_beispiel`, `gemeindeantrag_grenze`,
  `entschaedigung_ausschluesse`).

Gesamt: 13 Befunde (Klasse 1: 0, Klasse 2: 3, Klasse 3: 3, Klasse 4: 7)

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `covidBeruehrt` rechnet mit dem nach § 33 Abs 2 AVG verschobenen Ende; Beispiele für 7. und 8. Februar 2020. |
| 2 | `nachweisRechtzeitig` antwortet erst ab dem Jahr 2022; Art. II Abs 2 LGBl. Nr. 58/2022 ist zitiert. |
| 3 | `bescheidFaellig` nimmt den Zahlungstag; Zahlung nach Ablauf ergibt nicht mehr „nein“; Annahmen im Docstring. |
| 4 | Die drei Sätze sprechen jetzt über `gewichtet`. |
| 5 | `anteil_monoton` und `anteil_summe_hoechstens` sprechen über `anteilCent`; die Rechenschritte heißen `…_nat`. |
| 6 | Befund auf zwei Gemeinden und „nicht überschreiten“ begrenzt. |
| 7, 8 | Texte berichtigt. |
| 9, 10, 11 | Lesart bzw. Grenze im Docstring genannt. |
| 12 | Als ausgewiesen gekennzeichnet. |
| 13 | Modultabellen nennen Sätze. |
