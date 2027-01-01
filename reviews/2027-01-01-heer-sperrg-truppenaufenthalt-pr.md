# Review SperrG 2002 / TrAufG (semantische Prüfung, 2027-01-01)

S = AustrianLawLean/SperrG/Sperrgebiet.lean, T = AustrianLawLean/TrAufG/Aufenthalt.lean, F = AustrianLawLean/Fragen/Bundesheer.lean.
Nicht gebaut, RIS nicht abgefragt. Zahl: Klasse 1: 2, Klasse 2: 7, Klasse 3: 5, Klasse 4: 6.

## Klasse 1 (falsches Ergebnis)
1.1 S `versuchStrafbar`: `versucht || vollendet` gibt `versuchStrafbar false true = true`, also "strafbar" für jede vollendete Handlung, auch befugtes Betreten (Rechnungshof, Gestattung); weder Verbot noch "unbefugt" noch Stichtag geprüft. § 5 Abs 2 sagt nur: der Versuch (der Tat nach Abs 1) ist strafbar.
    Fix: `versuchStrafbar (versucht : Bool) (verbot : Verbot) (tag) : Wertung` (versucht und `.verboten` = ja, `.offen` = offen, sonst nein; vollendete Tat bleibt bei `uebertretung`).
1.2 S `bescheidZustaendig`: `false` (dieses Militärkommando hat das Gebiet weder ganz noch überwiegend) gibt `offen`. Liegt das Gebiet zu 80 % bei einem anderen Kommando, sagt § 6a Abs 1 klar: dieses ist nicht zuständig. Die Begründung "Wer dann zuständig ist, sagt der Text nicht" ist falsch; offen ist nur der Fall, dass KEIN Kommando überwiegt.
    Fix: zweite Eingabe `anderesUeberwiegt` (oder Lage als Typ: dieses / anderes / keines): dieses = ja, anderes = nein, keines = offen; Docstring und Beispiel anpassen.

## Klasse 2 (falsche oder überzogene Prosa)
2.1 F `frage_sperrg_befristung_foto` (und S `## Befunde` 3): der Satz beweist die Übertretung mit `fotoGetan = false`, allein über `auflageVerletzt`: ohne jedes Foto. Wer nach Ablauf fotografiert, hat keine Gestattung mehr und fotografiert unbefugt (§ 5 Abs 1 Z 2); ob zugleich Z 3 vorliegt, ist Lesart.
    Fix: `uebertretung false true .verboten (fotografierenErgebnis …) false … = .ja`; Antwort auf Z 2 stützen, Z 3 höchstens als Lesart nennen.
2.2 S Kopf "Nicht modelliert": "§ 1 Abs 1 Satz 1 und § 1 Abs 3 … Organisation" widerspricht "Modelliert" (§ 1 Abs 1 Z 1, Z 2, Verfügbarkeit in `erklaerungZulaessig`). Fix: nur § 1 Abs 3 nennen.
2.3 S `anschlagLaeuft` und `## Lesarten`: "aus 31. August wird 29. Februar" gilt nur vor Schaltjahren, sonst 28. Februar. Fix: "im Beispiel 2027/28 der 29. Februar".
2.4 S `sperrg_nicht_verfuegbar_nie_erklaerbar`: Name und Docstring sagen "nie", bewiesen nur `.scharferSchuss`, `gefahr = false`, 1. 1. 2027. Fix: `∀ art gefahr e` (cases) und "am 1. Jänner 2027".
2.5 T Kopf "Nicht modelliert": "Für § 3 Abs 1 bedeutsam sind allein Z 4 und Z 5" ist nicht gedeckt: § 3 Abs 1 lässt jede andere Regel eines Übereinkommens zu, § 4 zählt nur mögliche Elemente auf ("können"). Ebenso `## Befunde` 2: der Vorbehalt gilt für Z 1 bis 8, nicht nur Z 7 und 8. Fix: "ausdrücklich erwähnen Z 4 und Z 5 …"; Befund für alle Ziffern.
2.6 T Kopf "Modelliert" § 3 Abs 2: "Kraftfahrrecht" zu weit; erfasst sind nur Zulassungsvorschriften und das Lkw-Fahrverbot. `kfzVorschriftAnwendbar false = nein` wäre für andere Kfz-Regeln falsch. Fix: Wortlaut im Kopf, Funktion z. B. `zulassungOderLkwFahrverbotAnwendbar`.
2.7 Unverständlich bzw. widersprüchlich: S `## Lesarten` 2 ("ob sie vor der Befristung schon Wirkung hat, ist die Lesart"); T `## Lesarten` 4 ("ist offen: das Modell zählt es nicht als solches"). Fix: S "Zustimmung und Widerruf sind Tatsachen zum Stichtag `tag`; ein Beginn ist nicht modelliert." T "Das Modell entscheidet das nicht; die Eingabe setzt der Anwender."

## Klasse 3 (fehlende Grenze oder Lesart)
3.1 S `uebertretung`: `auflageVerletzt = true` gibt `ja` auch bei `.nichtSperrgebiet` oder `.ausgenommen` (Beispiel `… .nichtSperrgebiet .nichtSperrgebiet true = .ja`). Z 3 setzt eine Gestattung nach § 3 Abs 4 / § 4 Abs 3 voraus, also ein Sperrgebiet und eine nicht ausgenommene Person. Fix: Gestattung als Eingabe bzw. bei diesen Verboten nicht `ja`; Beispiel ersetzen.
3.2 S `anschlagLaeuft`: der letzte Tag ist ausgeschlossen, die Gegenlesart (gleicher Tag des sechsten Monats zählt mit, wie bei Monatsfristen nach § 32 Abs 2 AVG) ist nicht genannt. Fix: Gegenlesart in `## Lesarten`.
3.3 T `gestattenErgebnis`: zwei Merkmale (völkerrechtliche Verpflichtungen; überwiegende außenpolitische Interessen) in einer Wertung `entgegen` (AGENTS: eine Wertung je Merkmal). Fix: zwei Wertungen oder als Zusammenfassung ausweisen.
3.4 S `zeitraumZulaessig`: `erklaertBis` vor `erklaertVon` gibt `ja`. Fix: `erklaertVon.le erklaertBis` verlangen (sonst `offen`).
3.5 T Kopf: § 1 Abs 2 (Aufenthalt umfasst Grenzübertritt, Verweilen, Verlassen) steht weder unter "Modelliert" noch "Nicht modelliert". Fix: eintragen.

## Klasse 4 (Stil)
4.1 S: Docstrings der Sätze `sperrg_rechnungshof_…` und `sperrg_strafart_…` sind `--`-Zeilen mit `-/` am Ende; als `/-- … -/` schreiben.
4.2 S Modultabelle nennt `sperrg_betreten_ohne_sperrgebiet` (bloßes `rfl`) als Schlüsselsatz; ersetzen durch `sperrg_rechnungshof_…`.
4.3 S, T Kopf: "Thema `heer-2`", "Index des Themas" sind interne Werkzeugnamen (öffentliches Repo; Backtick-Name kann den Link-Check brechen). Streichen.
4.4 S `## Geltungsbeginn`: "Bool-Funktionen ohne Datum (… `vollziehungDarf`, `aussenwirkungDarf`)" haben Datumsargumente und `versuchStrafbar` fehlt. Fix: "ohne Fassungsstichtag".
4.5 S `geldstrafeHoechstCent`, `freiheitsstrafeHoechstTage`: nirgends verwendet, kein Grenzbeispiel. Fix: Strafrahmen-Prüfung mit beidseitigen Beispielen oder als reine Konstanten ausweisen.
4.6 S `Gestattung.widerrufen` nennt nur § 3 Abs 4 (auch § 4 Abs 3 Satz 3); F `frage_sperrg_tourist_betreten` nennt Gestattung ohne § 3 Abs 4.

## Ohne Befund
Zitate im Wortlaut, Ausnahmelisten § 3 Abs 2 / § 4 Abs 2 (Rechnungshof, Inspektionen), Befristung 31. 3./1. 4., Z-2-Kundmachung (Folgetag), 2 200 Euro / 42 Tage, Verfall (vorliegen vs. überwiegen getrennt), § 7 Abs 1, Ziffern § 3 Abs 1.

## Erledigung

* 1.1, 1.2: behoben (`versuchStrafbar` hängt am Verbot; Zuständigkeit mit drei Lagen).
* 2.1 bis 2.7: behoben.
* 3.1: Eine verletzte Auflage zählt nicht, wo weder Betreten noch Fotografieren ein Sperrgebiet betrifft.
* 3.2: Gegenlesart genannt. 3.3: als Zusammenfassung ausgewiesen. 3.4, 3.5: behoben.
* 4.1 bis 4.4, 4.6: behoben. 4.5: als ausgewiesene Konstanten gekennzeichnet.
