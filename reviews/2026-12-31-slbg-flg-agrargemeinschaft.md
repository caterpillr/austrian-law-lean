# Semantische Prüfung: Salzburger Flurverfassungs-Landesgesetz 1973, Agrargemeinschaften (§§ 37 bis 40)

Umfang: `SbgFLG/Agrargemeinschaft.lean` und `Fragen/FlurverfassungSalzburg.lean` gegen den lokalen RIS-Text (§§ 37 bis 40, 123); ohne Build und ohne RIS-Abruf. Die Kernergebnisse (Anerkennung 15. 1. 2027 ja; Frist bis 19. 1. 2027; Samstagsende offen bis Montag; Grenze 10 000 m²) stimmen.

1. **Klasse 1**, `veraeusserung`. Kopf: alle Funktionen mit Stichtag antworten vor dem 1. 11. 2026 `offen`. Bei höchstens 10 000 m² greift `inFassung` aber nicht: `veraeusserung ⟨2010,1,1⟩ 5000 …` gibt `keineGenehmigungNoetig`, obwohl die Vorfassung nicht geprüft ist.
2. **Klasse 1**, Docstring `anerkennung`. § 37 Abs 3: Absonderung nur, wenn „die Anerkennung aus Gründen des § 38 Abs 5 lit b und c versagt“ wird. Der Docstring knüpft sie an jedes `nein`, also auch an fehlende 20 Jahre, fehlendes Grundbuch oder `nichtVerfuegt = .nein`. Im letzten Fall ist der Anteil schon bescheidmäßig bezeichnet, und `nein` („nicht anerkannt“) wäre eher ‚nicht anwendbar‘.
3. **Klasse 2**, `frage_beschwerde_zwei_wochen`. Die Frage nennt nur „ein Beschluss der Agrargemeinschaft“, die Antwort rechnet `.sonst`. Bei einem Beschluss der Vollversammlung läuft die Frist „ab Beschlussfassung“ (geladen: zwei Wochen, sonst drei Monate), und Geladene müssen anwesend oder vertreten gewesen sein und dagegen gestimmt haben. Die Bedingung fehlt in Frage und Antwort.
4. **Klasse 2**, `absonderungZulaessig`/`absonderungBewilligt`. § 38 Abs 4: „auf Antrag des Eigentümers der Stammsitzliegenschaft“; diese Voraussetzung fehlt. § 37 Abs 3 lässt nach Versagung der Anerkennung die Verbindung mit einer fremden Liegenschaft ohne „die Zustimmungserfordernisse des § 38 Abs 4 lit c“ zu und auch den Antrag des Erwerbers; `.anFremde` mit `.nein` gibt dort fälschlich `nein`. Die Ausnahme ist weder gerechnet noch ausgewiesen.
5. **Klasse 2**, „Nicht modelliert“. Es fehlen § 40 Abs 6 Ablehnung der Beschwerde und Bescheidbegehren „binnen zwei Wochen ab Mitteilung der Ablehnung“ (eine eigene Frist), § 38 Abs 7 sowie § 38 Abs 8 Sätze 4 bis 7 (Ausübung auf der Trennfläche, Abs 5 und Abs 4 sinngemäß).
6. **Klasse 2**, `beschwerdeRechtzeitig`/`fristRechtzeitig`. Gerechnet wird nur § 33 Abs 2 AVG. Ob Tage des Postlaufs (§ 33 Abs 3 AVG) zählen, ist nicht erwähnt: `tag` ist nicht als Tag des Einlangens oder der Postaufgabe bestimmt, ein `nein` kann bei rechtzeitiger Postaufgabe falsch sein. Außerdem gibt ein `tag` vor `ereignis` bzw. `verstaendigung` `ja`.
7. **Klasse 2**, `veraeusserung`, `walzendBewilligt`. Der Text sagt nur, wann „zu versagen“ ist; `ja` (erteilt), wenn kein Grund vorliegt, ist eine Lesart, die im Kopf nicht steht.
8. **Klasse 2**, `frage_veraeusserung_ja`. § 39: Wirtschaftsbetrieb „der Agrargemeinschaft oder der berechtigten Liegenschaften“. Frage und Antwort nennen nur den Betrieb der Gemeinschaft („wenn der Betrieb nicht gefährdet ist“).
9. **Klasse 3**, Kopf „Rechtsprechung“. Er behauptet, die Suche nach Rechtssätzen (VwGH, LVwG, OGH) zum Gesetz und nach VwGH-Entscheidungen sei ohne Treffer. Der lokale `dem Index` zum Thema weist für dieses Gesetz 96 VwGH- und 6 LVwG-Treffer aus (z. B. VwGH Ra 2024/07/0108, Ra 2023/07/0071). Die Angabe ist zu berichtigen, und die Rechtssätze zu §§ 37 bis 40 sind zu sichten (hier nicht geprüft, Wortlaut liegt nur zum LVwG-Erkenntnis 2014 vor).
10. **Klasse 3**, Kopf „Lesarten“ und Docstring `beschwerdebefugt`. Beide nennen die Einschränkung den „letzten Satz“ von § 40 Abs 6. Es ist der vierte; der letzte lautet „Im Verfahren haben die Agrargemeinschaft und der Beschwerdeführer Parteistellung.“
11. **Klasse 3**, „Befunde“. Die Satznamen `teilung_grenze` und `beschwerde_wochenende` gibt es nicht (richtig: `sbg_teilung_grenze`, `sbg_beschwerde_wochenende`).
12. **Klasse 3**, Prosa. `anerkennung`: falsches Anführungszeichenpaar (‚nicht anerkannt“). `walzendBewilligt`: „Die Bindung der walzenden Anteile“ ist falsch, die Funktion rechnet die Bewilligung; „Bindung“ meint in Abs 6 den dritten Satz (nach Veräußerung). `mitteilungRechtzeitig`: „Ende der Mitteilung“ und ohne den Hinweis, dass die Frist nur im Verfahren von Amts wegen gilt. Befund zu `anerkennung_versagung`: Die Überschrift „ehe die Wertung zählt“ trifft nicht zu, der Versagungsgrund ist selbst die Wertung.
13. **Klasse 3**, `frage_beschwerde_zwei_wochen`. Die Frage „Bis wann“ ist keine Ja-Nein-Frage, die Antwort beginnt trotzdem mit „Ja“.
14. **Klasse 3**, Nicht-Leerheit. Zu `absonderungBewilligt`, `absonderungZulaessig`, `versagung` und `walzendBewilligt` gibt es kein Beispiel und keinen Satz. `absonderungBewilligt` kann nie `ja` werden; das sollte ausdrücklich gesagt und bewiesen sein.

## Erledigung

| Nr | Befund | Erledigung |
|---|---|---|
| 1 | `veraeusserung` vor dem 1. 11. 2026 | behoben: neuer Fall `ungeklaert` (Beispiel `sbg_veraeusserung_vor_fassung`) |
| 2 | Docstring `anerkennung` knüpft jedes `nein` an die Absonderung | behoben: Absonderung nur bei Versagung lit b oder c |
| 3 | Frage Beschwerde ohne Vollversammlung | behoben: Frage nennt den Beschluss außerhalb der Vollversammlung, Antwort nennt die andere Frist |
| 4 | § 37 Abs 3 zweiter Satz (Zustimmung § 38 Abs 4 lit c entfällt), Antrag des Erwerbers | behoben als Nicht modelliert; Antrag des Eigentümers als Annahme (VwGH Ra 2023/07/0149) |
| 5 | Ablehnung der Beschwerde und Bescheidbegehren binnen zwei Wochen, § 38 Abs 7, § 38 Abs 8 Sätze 4 bis 7 | nicht behoben: in Nicht modelliert genannt, keine Rechenregel in diesem Paket |
| 6 | Postlauf (§ 33 Abs 3 AVG) | behoben als Lesart im Kopf; die Regel selbst ist nicht gerechnet |
| 7 | `walzendBewilligt` ohne Lesart | behoben: Lesart im Docstring, Beispiel `sbg_walzend_beispiel` |
| 8 | Frage Veräußerung nennt nur den Betrieb der Gemeinschaft | behoben: Frage und Antwort nennen auch die berechtigten Liegenschaften |
| 9 | Rechtsprechung: „ohne Treffer“ | behoben: die Abkürzung ergibt 96 VwGH und 6 LVwG Treffer; zehn VwGH-Rechtssätze gelesen, übrige offen im Kopf |
| 10 | „letzter Satz“ statt vierter Satz in § 40 Abs 6 | behoben |
| 11 | Satznamen `teilung_grenze`, `beschwerde_wochenende` im Befund | behoben (`sbg_` …) |
| 12 | Prosa und Anführungszeichen | behoben: ‚…‘ für eigene Wörter, Docstrings von `walzendBewilligt` und `mitteilungRechtzeitig` korrigiert, „ehe die Wertung zählt“ entfernt |
| 13 | Frage „Bis wann“ mit „Ja“ | behoben: Frage als Ja/Nein-Frage umformuliert |
| 14 | fehlende Beispiele für `absonderungBewilligt`, `absonderungZulaessig`, `versagung`, `walzendBewilligt` | behoben: Beispiele und Satz `sbg_absonderung_nie_ja` (ja nie) |

Klasse 1: 2
Klasse 2: 6
Klasse 3: 6
