Gemini nicht verfügbar; Review durch ein Claude-Subagent.

# Review: `VersVG/BeendigungAllaussagen.lean` und `Fragen/VersicherungBeendigung.lean` (15. 12. 2026)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, nur Lesen: kein Lean, kein RIS (Zitate aus dem Kopf von `VersVG/Beendigung.lean`). Beweise wurden nicht neu gebaut, die Prüfung betrifft Aussage gegen Prosa gegen Gesetzeswortlaut.

## Gesamtbild

* Alle im Kopf genannten Sätze existieren (Abgleich der Namen: keine Aussage im Kopf ohne Satz, mit Ausnahme von Fund 1).
* Grenzen stimmen mit dem Wortlaut im Kopf von `Beendigung` überein: Rücktritt „spätestens am 14. bzw. 30. Tag“ (`≤`), Erlöschen nach Abs 5 „spätestens einen Monat nach Zugang“ (verfristet erst `plusMonate z 1 < abgesendet`), § 96 Abs 2 „bis zum Ablauf eines Monates“ (`≤ plusMonate verh 1`), § 8 Abs 3 Termin = Jahrestag (gleich, nicht davor) und Erklärung spätestens, wenn `plusMonate erkl 1 ≤ termin` (inklusive).
* Die beiden Modellgrenzen sind richtig belegt: `List.range 100` ergibt `n + 3 ≤ 102`, also der 102. Jahrestag (1. 3. 2128 ja, 1. 3. 2129 nein); das Vertragsende wird nicht verglichen (Termin 2035 bei 60 Monaten ab 2026 ja). Die Lesarten „Jahrestag = Ende des dritten Jahres“ und „Fristende ohne Verschiebung nach § 903 ABGB“ stehen in `Beendigung` (Annahmen 1 und 3, Nicht modelliert) und gelten hier über „Wie `Beendigung`“.

## Funde

1. **`AustrianLawLean/VersVG/BeendigungAllaussagen.lean`, Kopf (Befunde) und Kopfliste, Satz `verbraucher_termin_nicht_vor_drei_jahren`. Schwere: mittel (Kopf sagt mehr als der Satz).**
   Der Befund „Der Verbraucher kann zum dritten Jahrestag kündigen, nie davor“ gilt laut Kopf „für jeden Beginn ab 2000“. Bewiesen ist nur die Hälfte „nie davor“ (`(plusMonate beginn 36).toTag ≤ termin.toTag`). „Kann zum dritten Jahrestag kündigen“ ist nur an einem Beispiel (Beginn 1. 3. 2026) gezeigt, kein `∀`. Außerdem fehlt die Voraussetzung `gueltig` (nur „ab 2000“ steht da).
   Vorschlag: Überschrift auf „Der Verbraucher kann nie zu einem Termin vor dem dritten Jahrestag kündigen (`verbraucher_termin_nicht_vor_drei_jahren`)“ ändern; „kann zum dritten Jahrestag“ als Beispiel (`example`) kennzeichnen oder einen Satz `∀ beginn` (gültig, ab 2000, Erklärung ≥ 1 Monat davor, Laufzeit > 36) ergänzen; „Datum gültig und ab 2000“ nennen.

2. **`BeendigungAllaussagen.lean`, Kopf (Liste „Letzter Tag der Frist“) und Docstring von `rechtzeitig_am_letzten_tag`. Schwere: niedrig bis mittel.**
   Kopf und Docstring sagen „kein Erlöschen nach Abs 5“. Der Satz verlangt stärker `scheinMitBelehrung = none` (`hs`), nicht bloß `erloschen r = false`. Ein Leser nimmt an, dass auch ein Fall mit zugegangenem Schein, aber noch nicht abgelaufenem Monat abgedeckt ist; der Satz sagt dazu nichts (und `erloschen r = false` würde genügen, wenn man `erloschen` statt `hs` voraussetzt).
   Vorschlag: Voraussetzung auf `he : erloschen r = false` schwächen (Beweis dann `he` statt `simp [erloschen, hs]`) oder im Kopf „kein Schein mit Belehrung (`scheinMitBelehrung = none`)“ schreiben.

3. **`BeendigungAllaussagen.lean`, Kopf § 96 und Docstring `wirkung_versicherer_28_bis_31`. Schwere: niedrig (Formulierung).**
   „Die Kündigung des Versicherers wirkt 28 bis 31 Tage nach der Erklärung“ und „wirkt … frühestens 28 und höchstens 31 Tage danach“ sind widersprüchlich bzw. zu stark. Bewiesen wird nur, dass der **früheste** Wirkungstag (`fruehesteWirkungVersicherer`, Erklärung plus ein Monat) 28 bis 31 Tage nach der Erklärung liegt. Das Gesetz verlangt eine einzuhaltende Mindestfrist („hat eine Kündigungsfrist von einem Monat einzuhalten“); eine spätere Wirkung ist damit nicht ausgeschlossen.
   Vorschlag: „der früheste Wirkungstag der Kündigung des Versicherers liegt für jede Erklärung 28 bis 31 Tage nach der Erklärung“.

4. **`BeendigungAllaussagen.lean`, Kopf § 96 („endet … am Monatsende nach `plusMonate`“). Schwere: niedrig (missverständlich).**
   „Monatsende“ klingt nach Ende des Kalendermonats. Gemeint (und bewiesen) ist der Tag `plusMonate verh 1` (gleiche Zahl im Folgemonat bzw. letzter Tag des Monats), inklusive.
   Vorschlag: „endet für jeden Abschluss am Tag `plusMonate verh 1` (inklusive); ein Tag später ist die Kündigung unzulässig“.

5. **`BeendigungAllaussagen.lean`, Docstring `verlaengerung_gdw` (und `kuendigungsfrist_gdw`, `verzicht_gdw`). Schwere: niedrig.**
   „… sind genau die gesetzlichen Grenzen“ behauptet mehr, als bewiesen ist: Bewiesen ist die Gleichwertigkeit der Definition mit den Zahlenschranken. Dass diese Schranken dem Gesetz entsprechen (Abs 1 „mehr als ein Jahr“, Abs 2 Satz 2 und 3), ist Sache der Definition in `Beendigung`; Abs 2 gilt zudem nur für Versicherung auf unbestimmte Zeit, was `kuendigungsfristZulaessig` nicht abbildet (Parameter). Der Kopf nennt es richtig „ausgewiesen: entfalten die Definition“.
   Vorschlag: Docstring angleichen: „… sind genau die Zahlenschranken des § 8 Abs 1 und 2 (ausgewiesen …; die Beschränkung des Abs 2 auf dauernde Versicherung ist nicht modelliert)“.

6. **`BeendigungAllaussagen.lean`, Kopf § 8 (Jahrestag/Lesart). Schwere: niedrig (Auffindbarkeit).**
   Die Lesart „Jahrestag = Ende des dritten Jahres“ und „Erklärung bis `plusMonate erkl 1 ≤ termin`, ohne Verschiebung“ steht nur in `Beendigung` (Annahme 3). Im Kopf von `BeendigungAllaussagen` verweist nur „Wie `Beendigung`“. Da die Sätze `verbraucherKuendigung_gdw` und `verbraucher_termin_nicht_vor_drei_jahren` genau von dieser Lesart abhängen, sollte sie im Kopf dort in einem Satz wiederholt werden (Gesetz: „Ende des dritten Jahres“ des Wortlauts, Modell: dritter Jahrestag des Beginns; zugleich liegt der Beginn 1. 3. und das Ende des Versicherungsjahres rechnerisch einen Tag auseinander).

7. **`BeendigungAllaussagen.lean`, Kopf „Obergrenze von 102 Jahren“. Schwere: niedrig (Präzision).**
   „für einen Vertrag, der über 103 Jahre läuft, liefert das Modell ‚unzulässig‘“ ist ungenau: Betroffen ist der **Termin** ab dem 103. Jahrestag (bei jeder Laufzeit), nicht der Vertrag als solcher; ein Vertrag mit 103 Jahren Laufzeit kann zum 102. Jahrestag gekündigt werden. Der Satz `verbraucher_modellgrenze_103_jahre` zeigt genau das.
   Vorschlag: „für einen Termin ab dem 103. Jahrestag liefert das Modell ‚unzulässig‘, obwohl das Gesetz keine Obergrenze nennt“.

8. **`AustrianLawLean/Fragen/VersicherungBeendigung.lean`, `frage_verbraucher_kuendigung_zwei_jahre`. Schwere: niedrig.**
   (a) Die Antwort nennt „für jeden Beginn nie vor dem dritten Jahrestag“, der Satz verlangt aber gültiges Datum ab 2000 (Fund 1). Für die Alltagsfrage belanglos, aber als Annahme zu nennen. (b) „Erklärung spätestens am 1. Februar 2029“ folgt aus der Lesart Jahrestag plus Fristende ohne Verschiebung; die Annahme nennt nur den Jahrestag, nicht die Fristrechnung (Ende des dritten Jahres wäre bei strenger Lesart der 28. 2. 2029, die Erklärung dann bis 28. 1.).
   Vorschlag: Annahme ergänzen: „Die Monatsfrist wird rechnerisch (`plusMonate`, ohne Verschiebung) gerechnet.“

9. **`Fragen/VersicherungBeendigung.lean`, `frage_ruecktritt_ohne_bedingungen`. Schwere: niedrig.**
   Es fehlt die Annahme, dass die Erklärung am 10. März **abgesendet** wird (Abs 4: Absendung zählt) und dass kein Fernabsatzvertrag vorliegt, ist bereits genannt. Die Antwort „Nein“ beruht auf dem Wortlaut des Abs 5 (Erlöschen auch bei fehlenden Bedingungen); ob Unionsrecht (Rücktrittsrecht bei fehlender Information) das einschränkt, ist im Modul nicht untersucht und wurde hier nicht geprüft (kein RIS, keine Prüfung durch den Reviewer).
   Vorschlag: im Frage-Text „abgesendet“ nennen; in `Beendigung` unter `## Spannungen` prüfen, ob ein Eintrag zum Erlöschen nach Abs 5 bei fehlenden Informationen (Unionsrecht) belegt werden kann.

10. **`Fragen/VersicherungBeendigung.lean`, `frage_kuendigung_nach_schaden`. Schwere: nit.**
    Die Frage nennt als Voraussetzung den Eintritt eines Versicherungsfalls (Abs 1) nur indirekt („Schaden reguliert“); die Antwort „Ja für den 10. April, Nein für den 11. April“ beginnt mit Ja, ist aber doppelt. Beides ist verständlich; Vorschlag: eine Frage je Termin oder „Ja bis einschließlich 10. April, Nein ab 11. April“ am Anfang und Annahme „Versicherungsfall ist eingetreten (Abs 1)“.

11. **`BeendigungAllaussagen.lean`, `moeglich_bis_erloschen`. Schwere: nit.**
    Die Voraussetzung `h7 : r.ausgenommen = false` ist überflüssig, denn bei `ausgenommen = true` ist `moeglich (status r) = false`, die Prämisse `hm` also unerfüllbar. Das Docstring nennt sie nicht als Einschränkung; wirkungslos, aber harmlos. Vorschlag: streichen oder im Docstring als „(Ausschluss ist ohnehin nie möglich)“ erklären.

## Ohne Befund

* (1) Voraussetzungen sonst richtig: `status_*_gdw` ohne Voraussetzung; `verbraucher_termin_nicht_vor_drei_jahren`, `verbraucher_frueher_erklaert_bleibt_zulaessig`, `wirkung_versicherer_28_bis_31` mit `gueltig` und `2000 ≤ jahr` (sie stehen im Satz und im Annahmen-Absatz des Kopfes).
* (2) Rücktritt, § 96, § 8 Abs 3 und beide Modellgrenzen sind inklusive/exklusive richtig; Beispiele (24./25. Jänner, 20./21. Februar, 10./11. April, 1. 3. 2128/2129) passen zu Satz und Zitat. Kopf: „Keine eigene Rechtsprechung“ stimmt mit `Beendigung` überein.
* (3) Die Fragen beginnen mit Nein bzw. Ja, nennen Annahmen, und die Antworten decken sich mit dem Wortlaut (Abs 5 Erlöschen; § 8 Abs 3 Satz 1; § 96 Abs 2 Satz 1). Wochentage 10./11. April 2026 (Freitag/Samstag): die Fristende-Verschiebung nach § 903 ABGB würde die Antwort für den 11. April auf den 13. April verschieben, wenn das Fristende (10. April) auf einen freien Tag fiele; es fällt auf einen Freitag, die Aussage „ohne Verschiebung bei einem freien Tag“ ist daher für dieses Datum folgenlos.
* (4) Jede im Kopf genannte Aussage hat einen Satz oder ist ausdrücklich als Modellgrenze gekennzeichnet (Ausnahme: Fund 1, „kann zum dritten Jahrestag kündigen“ nur Beispiel).

Nicht geprüft: Kompilierbarkeit der Beweise (`tag_omega`, `decide +kernel`), `site/code-ohne-api.txt`-Einträge für Namen in Code-Schrift im Kopf (z. B. `List.range 100`, `informationenVollstaendig = none`), Gate-Läufe.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Überschrift im Kopf auf „nie vor dem dritten Jahrestag“ geändert, `gültig` genannt; „dritter Jahrestag möglich“ ausdrücklich als Beispiel, nicht als ∀-Satz. |
| 2 | `rechtzeitig_am_letzten_tag` verlangt jetzt `erloschen {r with abgesendet := a} = false` statt `scheinMitBelehrung = none`; Kopf und Docstring angepasst. |
| 3 | Formulierung: „früheste Wirkungstag“ im Kopf und im Docstring von `wirkung_versicherer_28_bis_31`. |
| 4 | „Monatsende“ ersetzt durch „Tag `plusMonate verh 1` (einschließlich)“. |
| 5 | Docstring von `verlaengerung_gdw`: Zahlenschranken der Definitionen, Abs 2 nur für dauernde Versicherung nicht modelliert. |
| 6 | Lesart (dritter Jahrestag, Fristrechnung ohne Verschiebung) im Annahmen-Absatz des Kopfes wiederholt. |
| 7 | 102-Jahre-Grenze: betrifft den Termin ab dem 103. Jahrestag, nicht den Vertrag. |
| 8 | Annahmen der Verbraucherfrage ergänzt (gültiges Datum ab 2000, Fristrechnung ohne Verschiebung). |
| 9 | „Absendung“ in die Rücktrittsfrage aufgenommen. Spannung zum Unionsrecht beim Erlöschen nach Abs 5: nicht untersucht, steht in `PR.md` als offener Punkt. |
| 10 | Antwort „Ja bis einschließlich 10. April, Nein ab 11. April“, Annahme Versicherungsfall (Abs 1). |
| 11 | `h7` bleibt (Klarheit); im Docstring als ohnehin erfüllt erklärt. |
