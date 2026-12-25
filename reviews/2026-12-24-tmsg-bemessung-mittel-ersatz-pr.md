# Review (vor dem PR): Tiroler Mindestsicherung, Höhe, eigene Mittel, Kürzung und Ersatz

Gegenstand: `AustrianLawLean/TMSG/Bemessung.lean`, `Mittel.lean`, `Kuerzung.lean`, `Ersatz.lean`,
`AustrianLawLean/Fragen/MindestsicherungTirol.lean`, Änderung in `TMSG/Anspruch.lean`. Zuerst aus Gesetzestext, Fragen und
Signaturen beantwortet, dann mit dem Modell verglichen; erst danach das frühere Review gelesen. Nicht gebaut. Abfrage
`MSG Tir §5a` beim LVwG wiederholt (10 Treffer, wie angegeben). Nachgelesen: §§ 1 und 2 sowie die Novellierungsanordnungen
zu § 21 und § 35 der LGBl. Nr. 38/2026 (im Prüfblatt „ohne Wirkung“ bzw. nur als Begriffe geführt). `tools/stellen.py`:
die TMSG-Module tragen keine Stellen-Tags und werden deshalb nicht geprüft.

## Funde

### Klasse 1

1. **`AustrianLawLean/TMSG/Bemessung.lean`, `pauschale`: mehr als der Höchstanspruch.** § 5c Abs 2 und 3: höchstens
   70 bzw. 40 v.H. und höchstens der Verordnungsbetrag, jeweils „unter Einbeziehung des Pauschales“. Liegt der
   Höchstanspruch unter 15 v.H., gibt die Funktion das volle Pauschale (`pauschale 100000 none 10000 true false = 15000`);
   der Docstring nennt das „nach dem Wortlaut“, der Wortlaut sagt das Gegenteil. Abhilfe: in beiden Zweigen
   `min … hoechst`, Docstring berichtigen.
2. **`AustrianLawLean/TMSG/Ersatz.lean`, `inSechsMonaten`: Randtage still entschieden.** § 26 Abs 2 („innerhalb von sechs
   Monaten vor der Geltendmachung“) sagt nichts zu freien Tagen und Monatsenden. Kosten vom 1. 11. 2026, Geltendmachung
   Montag 3. 5. 2027 (6 Monate nach den Kosten ist Samstag, 1. 5.): `some false`, mit Verschiebung rechtzeitig. Kosten vom
   28. 2. 2027, Geltendmachung 31. 8. 2027: `some true`, vorwärts gezählt (§ 902 Abs 2 ABGB, auch mit Verschiebung auf
   30. 8.) verspätet. Abhilfe: beide Zählungen und die Verschiebung rechnen, bei Abweichung `offen`.

### Klasse 2

3. **`Bemessung.lean`, `unterhaltJeVolljaehrige` gegen `## Befunde`.** Der Befund sagt, ab neun Volljährigen entscheide das
   Modell nicht, ob die 20 v.H. oder die Deckelung vorgehen. Die Funktion entscheidet: `unterhaltJeVolljaehrige 9 = 18000`,
   also je 20 v.H., zusammen 180 v.H. Abhilfe: `Option Nat` mit `none`, sobald `deckel < n * mindestbelassung`.
4. **`AustrianLawLean/TMSG/Kuerzung.lean`, `erloschen`: „nein“, wo frühere Ruhenstage zählen können.** § 19a Abs 4 stellt
   auf „die Dauer des Ruhens“ ab, Abs 2 zählt mehrere Aufenthalte zusammen. Eingabe sind nur verbrauchte freie Tage;
   frühere Ruhenstage gehen verloren: `erloschen ⟨2027,1,1⟩ 30 100 none = some nein`, obwohl zuvor schon weit mehr als
   sechs Wochen ruhend. Ob je Ruhenszeitraum oder je Jahr zu rechnen ist, ist offen. Abhilfe: Eingabe „frühere Ruhenstage“,
   beide Lesarten, bei Abweichung `offen`.
5. **`Kuerzung.lean`, `massnahmenVorschreiben`: „soweit“ fehlt.** § 16a Abs 1: vorzuschreiben, „soweit“ die Voraussetzungen
   nicht schon erfüllt sind. Bei erfülltem A2 und fehlendem Kurs sagt `some true` auf die Docstring-Frage „Deutsch (A2) und
   Kurs vorzuschreiben?“, obwohl nur der Kurs vorzuschreiben ist. Abhilfe: Paar (Deutsch, Kurs) zurückgeben oder Docstring
   und Satz auf „mindestens eine der beiden Maßnahmen“ ändern.

### Klasse 3

6. **`AustrianLawLean/TMSG/Mittel.lean`, `beweglichEinsetzen`, `frage_ersparnisse`: § 15 Abs 6 bei Ersparnissen.** Abs 6
   erfasst alles bewegliche Vermögen außer Abs 5 lit a bis d, also auch Ersparnisse nach lit e, und sieht „vorerst“ nur bis
   sechs Monate ab. Das Modell lässt Ersparnisse bis zum Freibetrag unbefristet frei (`monate` wird nicht gelesen). Das ist
   mit „jedenfalls“ in Abs 5 vertretbar, aber als Lesart nirgends genannt. Abhilfe: unter „Wortlautfragen“ und im Docstring
   nennen, mit Beispielsatz.
7. **`Kuerzung.lean`, `grundGreift .zweckwidrig`: kein Stichtag.** Lit i ist erst durch LGBl. Nr. 38/2026 (ab 1. 7. 2026)
   angefügt; die Funktion bejaht den Grund zeitlos. Abhilfe: Stichtag oder Hinweis „erst seit 1. Juli 2026“ im Docstring.
8. **`Mittel.lean`, `Vorbezug.zaehlt`: unmögliche Eingaben.** Ein Vorbezug, der nach dem neuen Beginn anfängt oder vor
   seinem Beginn endet, gibt `ja` (`zaehlt ⟨⟨2030,1,1⟩,⟨2029,1,1⟩,5⟩ ⟨2028,1,1⟩`). Abhilfe: abfangen (`offen`).
9. **`Bemessung.lean`, `zuschlagBehinderung`: „bezugsberechtigte“ fehlt.** § 5d Abs 1 lit b gilt „für bezugsberechtigte“
   Personen; das ist weder Eingabe noch Annahme. LVwG Tirol LVwG-2026/21/2427-9 hält die Auslegung dieses Begriffs für
   höchstgerichtlich ungeklärt (Revision zugelassen). Abhilfe: Eingabe oder ausgewiesene Annahme, Erkenntnis nennen.

### Klasse 4

10. `Kuerzung.lean`, `grundGreift`: lit b verlangt „Belehrung und Ermahnung“, der Docstring sagt „Belehrung oder
    schriftliche Ermahnung“. Je Buchstabe getrennt nennen.
11. `Mittel.lean`, `## Befunde`: „nicht verwertet, aber ersatzpflichtig“. Nach § 15 Abs 7 entsteht die Pflicht, sich zum
    Ersatz zu verpflichten und eine Sicherstellung anzubieten; so auch in der Überschrift sagen.
12. `AustrianLawLean/TMSG/Anspruch.lean`: „§§ 16 bis 19a“ und „§§ 20 bis 26“ schließen §§ 17, 21 und 24 ein, die nicht
    modelliert sind.
13. `Ersatz.lean`, `helferErsatz`: Der Docstring enthält den Schluss doppelt und mit abgebrochenem Satzbau.
14. `Mittel.lean`, `Aufnahmefreibetrag`: nicht gesagt, ob Abzüge nach § 15 Abs 3 lit b der Fassung vor dem 1. 7. 2026 als
    „erstmals“ und „abgezogene Monate“ zählen; das Gesetz regelt es nicht.

## Ohne Abweichung

Sätze der §§ 5a, 5b, 5d, 5e; März-Regel (Geburtstag am Ersten `offen`); Freibetrag 35 v.H. und dritter Jahrestag; sechs und
sieben Monate (§ 15 Abs 6 und 7); Kürzungsstufen; 14/15, 42/43 und 55/56/57 Tage; Verjährung Ende 2030 und Sonntag
31. 12. 2028; Kreis der nicht Ersatzpflichtigen. Alle Antworten der Fragen beginnen mit Ja oder Nein und tragen (zu
Ersparnissen siehe Fund 6). Keine Übergangsbestimmung in Art II der LGBl. Nr. 38/2026, wie angegeben.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `pauschale` in beiden Zweigen auf den Höchstanspruch begrenzt; Docstring berichtigt, Beispiel ergänzt. |
| 2 | `inSechsMonaten` rechnet rückwärts und vorwärts (mit Verschiebung) und gibt bei Abweichung `offen`; Beispiele angepasst. |
| 3 | `unterhaltJeVolljaehrige` gibt `none`, wenn die Mindestbelassung den Deckel übersteigt. |
| 4 | `erloschen` hat die früheren Ruhenstage als Eingabe und gibt bei abweichenden Lesarten `offen`. |
| 5 | `massnahmenVorschreiben` gibt Deutsch und Kurs getrennt zurück. |
| 6 | Lesart zu § 15 Abs 5 und 6 im Docstring genannt. |
| 7 | Docstring nennt, dass lit i erst seit 1. Juli 2026 gilt und kein Tag geprüft wird. |
| 8 | `Vorbezug.zaehlt` gibt bei unmöglichen Angaben `offen`. |
| 9 | Eingabe `bezugsberechtigt`; LVwG-2026/21/2427-9 im Text nachgelesen und genannt. |
| 10 | Docstring zu lit b berichtigt. |
| 11 | Befund-Überschrift berichtigt. |
| 12 | Paragraphenaufzählung in `Anspruch.lean` berichtigt. |
| 13 | Docstring von `helferErsatz` neu gefasst. |
| 14 | Offene Frage zum früheren Abzug im Docstring genannt. |

## Nachtrag aus der Schlussdurchsicht

* **Klasse 2:** Die Spannung zu § 5c Abs 5 zitierte aus lit b nur „rechnerisch gleichmäßig“, nicht den Satz davor („ein aliquoter
  Anteil“), der zur Rechnung des Landesverwaltungsgerichts passt. Beide Sätze stehen jetzt im Eintrag, und der Webseitentext sagt nicht
  mehr, das Gericht teile anders als das Gesetz. Das Modell war davon nicht betroffen: Es rechnet beide Lesarten.
