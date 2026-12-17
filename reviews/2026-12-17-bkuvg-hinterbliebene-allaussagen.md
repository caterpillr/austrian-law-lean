# Review: B-KUVG Hinterbliebenenrente, Allaussagen (§§ 112, 115, 116)

Gemini nicht verfügbar. Unabhängiger Reviewer (Sonnet), offline: nur Dateien und `.ris-cache/NOR12095602.txt`; kein Lean-Lauf.

Geprüft: `AustrianLawLean/BKUVG/HinterbliebenenrenteAllaussagen.lean`, `AustrianLawLean/Fragen/Hinterbliebenenrenten.lean`, gegen das unveränderte Basismodul `AustrianLawLean/BKUVG/Hinterbliebenenrente.lean`.

Gesamturteil: Die Beweise sind im Kern richtig, und die Zahlen im Kopf stimmen (siehe Nachzählung). Es gibt keinen Fund der Klasse 1. Gefunden wurden mehrere Fälle, in denen Name oder Befund mehr sagt als der Beweis (Klasse 2 und 3), und fehlende Grenzbeispiele (Klasse 4).

## Nachzählung der Zahlen (von Hand gerechnet)

* **`verlust_zwei_erreicht`:** Höchstausmaß 3, Renten 2 und 2, Summe 4. Je 2·3/4 = 1, Summe 2, Verlust 1 = n−1. Stimmt.
* **`verlust_drei_erreicht`:** Höchstausmaß 2, Renten 1, 1, 1, Summe 3. Je 2/3 = 0, Verlust 2 = n−1. Stimmt.
* **`kuerzung_verlust_hoechstens`:** Aus `s·q + r = s·H` und `r ≤ n(s−1)` folgt `q ≥ H−n+1`. Der Satz ist richtig, und `n ≥ 1` folgt aus `H < s`.
* **„ab 10 Cent“ (`witwe_erhoeht_zwei_doppelte_gekuerzt`):** Die Rentensumme ist 40 + 30 + 30 v. H. Bei 10 Cent ist sie 4+3+3 = 10 gegenüber 8, also gekürzt. Bei 9 Cent ist sie 3+2+2 = 7 gegenüber 7, also nicht gekürzt. Die Schwelle ist für „alle ab N“ scharf. Die Klammer im Docstring (7 und 8 Cent ja, sonst nein unter 10) stimmt: bei 7 Cent 2+2+2 = 6 gegenüber 5, bei 8 Cent 3+2+2 = 7 gegenüber 6; bei 5 und 6 Cent 4 gegenüber 4, nicht gekürzt.
* **„ab 20 Cent“ (`witwe_vier_einfache_gekuerzt`):** Bei 20 Cent ist die Summe 5·4 = 20 gegenüber 16, bei 19 Cent 5·3 = 15 gegenüber 15 (nicht gekürzt). Die Schwelle ist für „alle ab N“ scharf. Es wird aber auch unter 20 Cent gekürzt, nämlich bei 5, 6, 10, 11, 12, 15, 16, 17 und 18 Cent; das steht nirgends (Fund 3.2).
* **Beispielzahlen:** 4·60 000 = 240 000 stimmt. 120 000 / 90 000 / 90 000 gekürzt auf 96 000 / 72 000 / 72 000 (Faktor 0,8), Summe 240 000. Die Euro-Angaben der Docstrings und der Fragen stimmen.

## Klasse 1 (Fehler im Modell oder falsche Aussage)

Keine gefunden.

## Klasse 2 (Aussage stärker als der Beweis)

**2.1 `witwe_drei_einfache_nie_gekuerzt`, Befund im Kopf: „mit bis zu drei einfach verwaisten Kindern“.** Bewiesen ist nur der Fall mit genau drei Kindern (`witweUndDreiEinfache`). „Bis zu drei“ folgt zwar leicht (Teilliste, kleinere Summe), ist aber nicht bewiesen, und `gekuerzt` ist für Teillisten nicht abgedeckt. Entweder „mit drei“ schreiben oder einen Satz für null bis drei Kinder (`List.replicate k (waisenrente bgl false)`, `k ≤ 3`) ergänzen.

**2.2 `witwe_erhoeht_eine_doppelte_nie_gekuerzt`, Name und Docstring „nicht gekürzt“.** Bewiesen ist nur `Summe ≤ Höchstausmaß`. Anders als beim Schwestersatz fehlt der Teil „jede Rente bleibt gleich“ (`gekuerzt … x = x`); der Name verspricht ihn. Außerdem rechnet der Satz mit `bgl * 40 / 100` direkt statt mit `witwenrente … (erhoeht = true)`; die Verbindung zu den Eingaben der erhöhten Rente (Alter oder Minderung der Erwerbsfähigkeit) fehlt, sie steht nur im Docstring. Vorschlag: gleiche Form wie `witwe_drei_einfache_nie_gekuerzt` und `witwenrente bgl .witwe 60 false false` verwenden.

**2.3 Kopf, Befund „Rundungsverlust scharf“.** Der Titel sagt „scharf“, belegt ist die Schärfe nur für n = 2 und n = 3 mit Beispielen aus Ein-Cent-Renten, die mit den Renten des Modells (20, 30, 40 v. H.) nichts zu tun haben. Für allgemeines n ist die Schärfe nicht bewiesen, und `verlust_zwei_erreicht` und `verlust_drei_erreicht` sind keine Sätze über Hinterbliebenenrenten. Vorschlag: Titel „Rundungsverlust: Schranke n−1, für n = 2 und n = 3 erreicht“ und im Text sagen, dass die Beispiele nicht aus §§ 112, 115 stammen; oder ein allgemeines `∀ n ≥ 1` mit `replicate` (Renten 1, Höchstausmaß n−1, Summe n) beweisen. Der zweite Aufzählungspunkt „Bei `n` Renten bleibt die Summe …“ nennt außerdem die Voraussetzung „Summe übersteigt das Höchstausmaß“ nicht (der erste Punkt und der Docstring nennen sie).

**2.4 `hoechstausmass_hoechstens`.** Der Satz entfaltet nur `min` und `bgl * 80 / 100` (`Nat.min_le_left`, `Nat.min_le_right`) und ist im Docstring nicht als „ausgewiesen“ gekennzeichnet (Regel „Namen halten, was bewiesen ist“). Der Kopf führt ihn als Befund zu § 116 Satz 1. Er beweist aber nicht, dass Satz 1 eingehalten wird, sondern nur, dass die Definition `hoechstausmass` ihn als `min` modelliert. Als „ausgewiesen: entfaltet die Definition“ kennzeichnen. `beispiel_hoechstausmass` beweist nur `≤ 150000`, sagt im Docstring aber „ist das Höchstausmaß 1 500 Euro“; hier fehlt die Gleichheit (die steht in `beispiel_hoechstausmass_versehrtenrente`).

## Klasse 3 (Lesarten, Annahmen, Verbindungen)

**3.1 Lesarten nicht vollständig ausgewiesen.** Der Kopf nennt als Lesart nur die Abrundung. Im Basismodul stehen zwei weitere Festlegungen, die die neuen Sätze tragen:
* *Satz 1 und Satz 3 verbunden:* Das Höchstausmaß der Kürzung ist `min(80 v. H., Versehrtenrente)` (`hoechstausmass`). Der Wortlaut „innerhalb des Höchstausmaßes“ in Satz 3 kann sich auch nur auf Satz 2 beziehen; ob die Versehrtenrente-Grenze in dieselbe Kürzung fließt, ist offen. Satz 1 gilt zudem „nach Empfängern von Versehrtenrenten“ (je Versehrten), Satz 2 „alle“. Der neue Kopf wählt „keine Versehrtenrente als zweite Grenze“ als Annahme der Schwellensätze, führt `hoechstausmass_hoechstens` aber im Befund so, als sei Satz 1 abgebildet.
* *Verteilungsschlüssel:* „verhältnismäßig“ ist als „im Verhältnis der Rentenhöhen“ gelesen (`gekuerzt`: `rente * hoechst / summe`). Das ist eine Lesart (andere: gleicher Abzug je Kopf, im Verhältnis der Prozentsätze der Bemessungsgrundlage; bei Abrundung gleich, ohne sie nicht notwendig). Unter „Nicht modelliert“ steht der Punkt in einem unklaren Konjunktiv („wenn der Wortlaut … zuließe“). Klar als Lesart nennen; `gekuerzt_mono` und `kuerzung_verlust_hoechstens` gelten nur für diese Lesart (der Docstring von `gekuerzt_mono` nennt nur „Abrundung“).

**3.2 `witwe_vier_einfache_gekuerzt`: „ab 20 Cent“ ohne den Hinweis des Schwestersatzes.** Beim Satz zu zwei doppelt Verwaisten steht, was unter der Schwelle gilt; hier nicht. Es wird auch bei 5, 6, 10 bis 12 und 15 bis 18 Cent gekürzt (bei 19 Cent nicht). Der Docstring sollte das sagen, sonst liest sich 20 Cent als Schwelle der Kürzung (der Kopf nennt sie „ab 20 Cent“). Beide Schwellen sind nur für „alle ab N“ die kleinste Zahl, nicht die Grenze des Eintritts.

**3.3 Die Beispielrenten von `beispiel_zwei_doppelte` sind Handwerte.** Die Liste `[120000, 90000, 90000]` und die Zahlen 240 000 und 300 000 stehen fest im Beispiel und werden nicht aus `witwenrente`, `waisenrente` und `hoechstausmass` berechnet. Es zeigt also die Kürzung, aber nicht, dass das Modell aus §§ 112, 115 diese Renten bildet. Ein Satz `witwenrente 300000 .witwe 60 false false = 120000 ∧ waisenrente 300000 true = 90000 ∧ hoechstausmass 300000 none = 240000` fehlt (`beispiel_hinterbliebene` und `beispiel_kuerzung` im Basismodul decken die Werte einzeln teilweise ab). Dasselbe gilt für `frage_witwe_zwei_doppelte`, die Antwort der Frage 2.

**3.4 Fragen.**
* *Frage 1* (Witwe mit drei Kindern, Antwort „Nein“): Die Antwort setzt die Grundrente voraus („mit der Grundrente von 20 v. H.“ im Text genannt). Die Frage nennt weder Alter noch Erwerbsfähigkeit der Witwe; bei erhöhter Rente (60 Jahre oder Minderung) wäre die Antwort „ja, gekürzt“ (40 + 60 = 100 v. H.). Das gehört in die Frage („… ich bin unter 60 und voll erwerbsfähig“) oder in die Antwort als zweiter Fall (mit Satz). Zudem sagt die Antwort „zusammen 80 v. H., das ist genau das Höchstausmaß“; wegen der Abrundung kann die Summe bis zu 3 Cent darunter liegen (der Satz beweist nur `≤`). Der Zusatz „Mit einem vierten Kind ginge es über das Höchstausmaß“ gilt laut Satz nur für Bemessungsgrundlagen ab 20 Cent und nicht für 5 bis 19 Cent im Einzelnen (3.2); für praktische Beträge richtig, aber „im Modell, ab 20 Cent“ sollte es heißen. Die Annahme „minderjährig“ (Waisenrente „je Kind unter 18“, Basismodul) ist als Eingabe nicht im Modell: `waisenrente` hat keinen Alterswert.
* *Frage 2* stimmt mit Satz und Gesetz überein (Rechnung nachgezählt); die Annahmen Abrundung und „doppelt verwaist ist Eingabe“ sind genannt. Die Annahme, dass die Witwe die erhöhte Rente nach § 112 Abs 2 hat (über 60), ist genannt. Das Theorem beweist nur die Liste der gekürzten Beträge, nicht die Summe 2 400 Euro (`beispiel_zwei_doppelte.2.2` hätte sie).
* Die erste Frage beweist in ihrer Theorem-Form nur die erste Hälfte (`.1`) von `witwe_drei_einfache_nie_gekuerzt`; die Antwort „wird nicht gekürzt“ hängt an der zweiten Hälfte.

**3.5 Fremde Inhalte im Modul.** `erhoeht_gdw_alter` (§ 112 Abs 2), `beispiel_altersgrenzen`, `beispiel_hoechstausmass_versehrtenrente` und `beispiel_ueberschuss` (§ 111 Abs 3) stehen im Modul, kommen aber im Kopf weder in den Befunden noch in der Modultabelle noch mit `@key`-Tag vor, und § 111 gehört nicht zum Titel („§§ 112, 115, 116“). Entweder in den Kopf aufnehmen (Befund „Altersgrenze scharf“ mit den Tests beidseitig) oder ins passende Modul verlegen. `erhoeht_gdw_alter` ist mit dem Zusatz „ohne Minderung der Erwerbsfähigkeit“ als Satz mit Voraussetzung gekennzeichnet (gut); die Seite der Minderung (nur mit mehr als drei Monaten) ist im Basismodul bewiesen.

## Klasse 4 (fehlende Sätze, Beispiele, Grenzen; was § 116 zusätzlich sagt)

**4.1 Fehlende Grenzbeispiele auf der Seite „kein Überschreiten“.**
* Bei `witwe_erhoeht_zwei_doppelte_gekuerzt` fehlt ein Beispiel für 9 Cent (nicht gekürzt) und 10 Cent (gekürzt); die Grenze steht nur im Docstring. Gleiches bei `witwe_vier_einfache_gekuerzt` für 19 und 20 Cent. Zwei `decide`-Beispiele je Satz genügen.
* Zu `witwe_erhoeht_eine_doppelte_nie_gekuerzt` und `witwe_drei_einfache_nie_gekuerzt` fehlt ein Gegenbeispiel auf der anderen Seite der Grenze mit erhöhter Rente plus drei einfach Verwaiste (40 + 60 = 100 v. H., Kürzung); die Aussage „drei Kinder und die Witwe bleiben genau im Höchstausmaß“ wird so erst scharf.

**4.2 Kein Satz zum Kernwort „verhältnismäßig“.** Satz 3 wird durch `gekuerzt` definiert; bewiesen sind Summe, Verlust und Ordnung, aber nicht, dass das Verhältnis zweier Renten erhalten bleibt (bis auf die Rundung, etwa `a * gekuerzt b ≤ b * gekuerzt a + …` oder `a ≤ b → gekuerzt a ≤ gekuerzt b`, Letzteres ist `gekuerzt_mono`). Als Verhältnisaussage fehlt die obere und untere Schranke der Abweichung je Rente (`rente * hoechst / summe − 1 < gekuerzt` ist die Definition). Entweder den Satz ergänzen oder im Befund festhalten, dass „verhältnismäßig“ nur als Definition steht (ausgewiesen).

**4.3 `kuerzung_summe_hoechstens` ohne Voraussetzung möglich.** Gilt `Summe ≤ Höchstausmaß`, bleibt jede Rente gleich und die Summe ist die Summe der Renten, also ebenfalls `≤ Höchstausmaß`. Der Satz ließe sich deshalb ohne `hgr : hoechst < l.sum` für alle Listen beweisen; so gelesen ist er die eigentliche Aussage von Satz 2 („dürfen zusammen nicht übersteigen“). Mit der Voraussetzung bleibt der Fall „keine Kürzung nötig“ für Listen ungezeigt (für zwei Renten im Basismodul vorhanden). Vorschlag: die Fassung ohne Voraussetzung zusätzlich beweisen, und ein Satz „ohne Überschreitung keine Änderung“ für Listen (`gekuerzt … x = x`, bereits Definition).

**4.4 Was § 116 zusätzlich sagt (und im neuen Modul fehlt).** Der Wortlaut (`NOR12095602`, Fassung ab 19. 1. 2024) hat drei Sätze:
1. Hinterbliebenenrenten nach Empfängern von Versehrtenrenten dürfen zusammen das Ausmaß der Versehrtenrente (zuzüglich einer allfälligen Zusatzrente) nicht übersteigen.
2. Alle Hinterbliebenenrenten zusammen höchstens 80 v. H. der Bemessungsgrundlage.
3. Innerhalb des Höchstausmaßes verhältnismäßig kürzen.

Im neuen Modul ist Satz 1 nur als `min` in `hoechstausmass` (Basismodul) und als triviale Folgerung `hoechstausmass_hoechstens` vertreten. Es fehlt: (a) ein Satz, dass die Kürzung mit Versehrtenrente `some v` die Summe unter `v` hält, also `kuerzung_summe_hoechstens` mit `hoechstausmass bgl (some v)` (Folgerung aus Satz und Definition, die der Wortlaut tatsächlich meint; ohne ihn ist Satz 1 in diesem Modul nur eine Annahme); (b) ein Beispiel mit Versehrtenrente unter 80 v. H. und Kürzung der Hinterbliebenenrenten (die Beispiele `beispiel_hoechstausmass*` zeigen nur den Betrag, nie die Kürzung); (c) die Zusatzrente („zuzüglich einer allfälligen Zusatzrente“) ist nur im Docstring von `hoechstausmass` (Basismodul) erwähnt, im neuen Kopf nicht; (d) „nach Empfängern von Versehrtenrenten“ (Mehrzahl: je Versehrten) ist nicht als Lesart genannt. Der Befund „Wann das Höchstausmaß greift“ sagt zu Recht „Annahme: keine Versehrtenrente“, der Satz `hoechstausmass_hoechstens` im selben Modul ist die einzige Gegenstelle.
Nicht abgebildet ist außerdem, dass nach Wortlaut Satz 2 „alle“ Hinterbliebenenrenten erfasst (auch Eltern und Geschwister, §§ 113, 114). Das Modul sagt das unter „Annahmen“ richtig (nur §§ 112, 115); die Aussage „nie gekürzt“ bezieht sich daher nur auf die abgebildeten Renten, im Titel der Sätze steht das nicht. Für den Befund „Wann das Höchstausmaß greift“ folgt: Mit Eltern- oder Geschwisterrenten (Summe aller Hinterbliebenenrenten) kann auch die Witwe mit drei Kindern gekürzt werden. Das gehört ausdrücklich in den Befund und in die Antwort auf Frage 1 („im Modell, ohne Eltern- und Geschwisterrenten“; die Antwort sagt nur „Grundrente“ und „ohne Versehrtenrente“).

## Zusammenfassung der Funde

* Klasse 1: keine.
* Klasse 2: 4 (2.1 „bis zu drei“, 2.2 `nie_gekuerzt` ohne Gleichheit, 2.3 „scharf“ nur für n = 2, 3, 2.4 triviale und schwach formulierte Sätze).
* Klasse 3: 5 (Lesarten Satz 1/Satz 3 und Verteilungsschlüssel, „ab 20 Cent“ ohne Hinweis, Handwerte im Beispiel, Annahmen der Fragen, fremde Inhalte im Modul).
* Klasse 4: 4 (Grenzbeispiele 9/10 und 19/20 Cent, Satz zu „verhältnismäßig“, Fassung ohne Voraussetzung, Satz 1 und Eltern-/Geschwisterrenten in § 116).

Die Zahlen „10 Cent“, „20 Cent“ und „n−1 Cent“ stimmen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: „bis zu drei“ Kinder | Kopf: „genau drei“ |
| Klasse 2: „scharf“ nur für n = 2, 3 | Kopf nennt die Voraussetzung (Summe übersteigt Höchstausmaß) und sagt, dass nur zwei und drei Renten als erreicht gezeigt sind |
| Klasse 2: `hoechstausmass_hoechstens` nicht ausgewiesen | im Kopf als „ausgewiesen: entfaltet `min`“ gekennzeichnet |
| Klasse 3: Lesarten (Satz 1 als `min`, „verhältnismäßig“, abgebildete Renten) | im Kopf unter „Annahmen und Lesarten“ ergänzt |
| Klasse 3: Frage 1 (Grundrente, „genau“, 4. Kind, §§ 113/114) | Frage nennt Alter und Erwerbsfähigkeit, „höchstens“, „ab 20 Cent“, Gegenbeispiel `beispiel_erhoeht_drei_einfache`, Hinweis auf §§ 113, 114 |
| Klasse 3: weitere Sätze nicht im Kopf | im Kopf unter „Weitere Sätze“ genannt |
| Klasse 4: Grenzbeispiele 9/10 und 19/20 Cent, Gegenbeispiel | `beispiel_schwellen`, `beispiel_erhoeht_drei_einfache` |
| Klasse 3: Handwerte in `beispiel_zwei_doppelte`, Frage 2 beweist nicht die Summe | nicht geändert (Rechenbeispiel mit ausgeschriebenen Beträgen; die Summe zeigt `beispiel_zwei_doppelte`) |
| Klasse 4: Satz zu „verhältnismäßig“, Satz 1 mit `some v`, Voraussetzung `hoechst < sum` entbehrlich | offen, steht in der Übergabe (PR.md) |
