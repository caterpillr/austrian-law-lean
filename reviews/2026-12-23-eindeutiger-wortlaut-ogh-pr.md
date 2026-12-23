# Semantische Gegenprüfung: Eindeutiger Wortlaut bei OGH und VwGH (§§ 6, 7 ABGB)

Gegenstand: `ABGB/AuslegungWortlaut.lean`, `Fragen/AuslegungWortlaut.lean`, Prosa in `ABGB/Auslegung.lean`; auch die Korrekturen aus dem
ersten Review. Geprüft offline gegen gespeicherte RIS-Seiten; nichts gebaut, nichts abgefragt.

## Eigene Antworten zu den Fragen

Die Blindantworten wurden nicht vor dem Öffnen des Diffs niedergeschrieben; die Unabhängigkeit ist daher eingeschränkt. Klarer Wortlaut
allein: Offen (RS0008768 verlangt mehr, RS0031382 spräche dafür). Sinnlose Bestimmung: Nein (anders denkbar, wenn die abweichende Lesart den
äußersten Wortsinn überschritte, RS0008788). VwGH: grundsätzlich Nein (Ausnahme durch ‚grundsätzlich‘). Keine unübersteigbare Grenze: Offen
ohne Wertung (Beisatz T2).

## Klasse 1

Kein Fund. `keineGrenze` bildet T2 richtig ab (Ausschluss nur, wenn alle drei Umstände fehlen).

## Klasse 2 (sachliche Widersprüche)

1. **Antwort zu `frage_wortlaut_allein`** (`Fragen/AuslegungWortlaut.lean`, Zeile 18): ‚Dass der klare Wortlaut allein genügt, sagt keiner
   von ihnen, dass er nicht genügt, ebenso wenig.‘ Das widerspricht dem Modul: RS0031382 sagt, Auslegung brauche es nur bei Mehrdeutigkeit,
   Missverständlichkeit oder Unvollständigkeit; RS0008788 sagt, die Auslegung dürfe nicht bei der Wortinterpretation stehen bleiben.
   Vorschlag: ‚Offen: RS0008768 verlangt für den Ausschluss mehr; die allgemeinen Rechtssätze zeigen in beide Richtungen (RS0031382 gegen
   RS0008788) und sind in `korrekturAusgeschlossen` nicht abgebildet.‘

## Klasse 3 (überzogen oder unvollständig)

1. **Antwort zu `frage_sinnlose_bestimmung`:** ‚Nein, nach OGH RS0010053‘ ohne die Lesart. RS0010053 spricht weder von einem klaren
   Wortlaut noch von einem Zivilgericht oder einer Korrektur; Docstring und Befund sagen das, die Antwort nicht. Vorschlag: ‚in der Lesart des
   Modells‘ ergänzen.
2. **RS0031382 ist gekürzt** (`ABGB/AuslegungWortlaut.lean`, Zeilen 34 und 71). Der gespeicherte Text hat einen zweiten Satz: »Dabei
   begründet der äußerste mögliche Wortsinn die Grenze jeglicher Auslegung.« Er stimmt mit RS0008788 überein; der Gegensatz betrifft nur
   dessen ersten Satz. Vorschlag: Satz ergänzen und das in der Spannung sagen.
3. **Bloße Entfaltungen als Schlüsselsätze:** `korrektur_ja_gdw`, `ogh_und_vwgh_in_spannung`, `keineGrenze_ja_gdw`,
   `keineGrenze_nein_gdw` folgen allein aus den eigenen Definitionen, sind nicht als ausgewiesen gekennzeichnet und stehen in Modultabelle
   bzw. Befunden. Bei `ogh_und_vwgh_in_spannung` ist das erste Konjunkt `vwghKeinRaum .ja = .ja`. Die Uneinigkeit belegen die
   Rechtssatzwortlaute, nicht der Satz. Vorschlag: Docstrings ‚ausgewiesen‘, Befund auf die Wortlaute stützen.

## Klasse 4 (Unschärfen)

1. `ABGB/Auslegung.lean`, Zeile 109: ‚Auslegung brauche es nur bei mehrdeutigen Bestimmungen‘ lässt ‚mißverständlich oder unvollständig‘
   weg.
2. `ABGB/Auslegung.lean`, Zeile 130 (schon vorher): RS0008768 ohne ‚relativ jung‘; das neue Modul nennt drei Voraussetzungen.

## Korrekturen aus dem ersten Review

Die dort beschriebenen Änderungen sind im Text vorhanden (beide Richtungen beim OGH, ASVG, Lesart zu RS0010053 in Docstring und Befund,
RS0008788 Satz 1, Frage 4 ohne Aussage zur Analogie). Offen blieben die Lesart in der Antwort zu Frage 2 (Klasse 3 Punkt 1) und die
Antwort zu Frage 1 (Klasse 2).

## Zitate und Prüfblatt

RS0008765 (Stammsatz und T2 samt 5 Ob 6/11k, 9 ObA 27/24x), RS0008768 (T4), RS0008788, RS0010053, die beiden VwGH-ECLI und 4 Ob 72/26f
stimmen mit den gespeicherten Seiten in Wortlaut und Richtung. Die Zeilen ‚no effect‘ zu §§ 8, 10 und 12 sind nach Gegenstand plausibel.
Abfrage nachkontrolliert: Norm ‚ABGB §6‘, 202 Treffer, erste 100; die beiden Kombinationen mit Suchworten ergaben 0 Treffer. Dieselbe
Liste enthält RS0008806 und RS0008790 (Zweck bzw. Absicht erst bei zweifelhafter Ausdrucksweise), also weitere Sätze auf der Seite des VwGH.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2: Antwort zu `frage_wortlaut_allein` widersprach RS0031382 und RS0008788 | Satz ersetzt: die allgemeinen Rechtssätze zeigen in beide Richtungen und sind nicht abgebildet. |
| K3: Lesart in `frage_sinnlose_bestimmung` | ‚in der Lesart des Modells‘ mit Begründung. |
| K3: RS0031382 gekürzt | zweiter Satz ergänzt und in der Spannung genannt. |
| K3: Entfaltungen als Befund | als ausgewiesen gekennzeichnet; Modultabelle und Befund nennen `wortlaut_allein_nie_ja`, `korrektur_monoton`; die Uneinigkeit stützt sich auf die Wortlaute. |
| K4: `ABGB/Auslegung.lean` (RS0031382, RS0008768) | beide Umschreibungen vervollständigt. |

## Nachtrag aus einer weiteren Durchsicht

Eine weitere Durchsicht durch einen KI-Agenten fand noch vier Punkte, an den gespeicherten RIS-Seiten nachgeprüft:

| Fund | Erledigung |
|---|---|
| RS0008768 nennt eine hinreichende Lage (‚dann ist … kein Raum‘), Befund, Antwort und Befundliste lasen sie als notwendig (‚erst‘, ‚nur‘) | umformuliert; dass nur diese Lage `.ja` ergibt, steht jetzt als Eigenschaft des Modells da. |
| Beisatz T2: 5 Ob 6/11k steht im RIS mit ‚Vgl‘, spätere Entscheidungen (ab 10 ObS 82/23s) ohne T2 | unter ‚Rechtsprechung‘ ergänzt. |
| RS0031382 in der Befundliste auf ‚Mehrdeutigkeit‘ verkürzt | vollständig umschrieben, RS0008788 daneben genannt. |
| `ABGB/Auslegung.lean` nannte T2 eine ‚Gegenausnahme‘ | ‚Ausnahme‘. |
