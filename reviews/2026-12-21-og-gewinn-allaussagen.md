# Review OG Gewinn, Entnahme, Gesamthand: Allaussagen (§§ 120, 121, 122, 124 UGB)

Gelesen: `AustrianLawLean/UGB/OGGewinnVertretungAllaussagen.lean` und `AustrianLawLean/Fragen/OGGewinn.lean` vollständig, dazu `AustrianLawLean/UGB/OGGewinnVertretung.lean` (Definitionen, Kopf mit den Zitaten) als Grundlage. Der Gesetzestext stammt aus den wörtlichen Zitaten im Kopf von `OGGewinnVertretung`; es gab keine RIS-Abfrage. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3.2.

Technisch: `lake build AustrianLawLean.UGB.OGGewinnVertretungAllaussagen --wfail` läuft ohne Fehler und Warnung. `tools/zitate.py` meldet für das Allaussagen-Modul „OK: Zitate“. Die Zitate in „…“ stehen im Normwortlaut (§ 120, § 121 Abs 1 Satz 2, Abs 3 Satz 2, § 122 Abs 1 Satz 2, Abs 2, § 124 Abs 1, Abs 3 Satz 2). Beide Module sind in `AustrianLawLean.lean` und `site/module.md` eingetragen. Die Satznamen der Datei sind projektweit eindeutig.

**Urteil: nach Fixes übernehmen.** Kein Befund der Klasse 1. Die Sätze sind für sich richtig bewiesen, die Beweise haben keine versteckten Lücken. Die Schwächen liegen in der Prosa: zwei Behauptungen sagen mehr als der Satz, eine versteckte Hypothese, eine Frage mit zu weitem Fragetext und fehlende Beispiele.

## Befunde

### Klasse 1 (falsches Recht oder falscher Satz)

Keine.

### Klasse 2 (Prosa sagt mehr oder anderes als der Satz beweist; Ergebnistyp oder Frage irreführend)

1. **`auszahlbar_punkt_gdw`: versteckte Hypothese in Docstring und Befund.**
   - Der Satz verlangt `hb : s.anderesBeschlossen = false`. Docstring („Die Spanne ist genau dann ein Punkt, wenn …“) und Befund (Abschnitt „Auszahlbarer Betrag“) nennen sie nicht.
   - Ohne die Hypothese stimmt die Äquivalenz nicht. Bei Beschluss ist die Spanne immer der Punkt (0, 0) (`auszahlbar_beschluss`). Die rechte Seite kann dabei falsch sein, etwa bei Schaden `offen`, Schadensbetrag > 0 und Gewinnanteil > 0.
   - Fix: im Docstring und im Befund „ohne Beschluss der Gesellschafter“ ergänzen. Alternativ die Aussage durch die Fallunterscheidung ersetzen (Beschluss: Punkt (0, 0); sonst die Bedingung).

2. **Befund „Entnahme“: „mehr ist nur mit Einwilligung überhaupt möglich“ stimmt nicht.**
   - `entnahmeZulaessig` gibt auch ohne Einwilligung `offen` (nicht `nein`), solange der Betrag im offenen Bereich liegt (`b ≤ a.2`). Das zeigt das Beispiel `entnahmeZulaessig 1 (0, 1000) false = .offen` im selben Modul.
   - Bewiesen ist `entnahme_nein_gdw`: `nein` genau dann, wenn `a.1 < b`, keine Einwilligung und `a.2 < b`. Die Einwilligung ist also nur ab `a.2` überhaupt von Belang.
   - Fix: Satz im Befund an `entnahme_nein_gdw` anpassen („ohne Einwilligung ist eine Entnahme über dem größten möglicherweise auszahlbaren Betrag `nein`; dazwischen `offen`“).

3. **Befund „Entnahme“: „Annahme: die Spanne ist geordnet (`auszahlbar_le`)“ ist ein Scheinparameter.**
   - Weder `entnahme_ja_gdw` noch `entnahme_nein_gdw` noch `entnahme_monoton` brauchen sie. Die Sätze gelten für jedes `a : Nat × Nat`.
   - Die Annahme erweckt den Eindruck einer Bedingung der Aussage. Gebraucht wird sie nur in `entnahme_ueber_gewinnanteil_nie_ja`, das `auszahlbar_le` selbst benutzt.
   - Fix: streichen oder auf `entnahme_ueber_gewinnanteil_nie_ja` beziehen.

4. **Docstring `entnahme_einwilligung_aendert_ja_nicht`: „sie kann nur ein `nein` zu einem `offen` machen“.**
   - Der Satz beweist nur `ja ↔ ja` und `true ≠ nein`. Dass genau `nein` zu `offen` wird, folgt zwar daraus, steht aber nicht im Satz.
   - Fix: den Halbsatz streichen oder als eigene Aussage beweisen (`entnahmeZulaessig b a false = .nein → entnahmeZulaessig b a true = .offen`).

5. **`Fragen/OGGewinn.lean`, `frage_entnahme_ohne_einwilligung`: Fragetext weiter als Beweis, Aussage „nie ein sicheres `ja`“ falsch verallgemeinert.**
   - Gefragt ist „über den auszahlbaren Gewinn hinaus“. Der Beweis nimmt den Fall ohne Sperre (Spanne (1000, 1000), Entnahme 1001).
   - Bei offenem Schaden gilt für Entnahmen zwischen `a.1` und `a.2` ohne Einwilligung `offen`, nicht `nein`. Die Antwort „Nein“ gilt dann nicht.
   - „mit Einwilligung … nie ein sicheres `ja`“ stimmt nur für Beträge über dem sicher auszahlbaren Betrag. Mit Einwilligung und `b ≤ a.1` gibt es `ja` (Gewinnanspruch).
   - Die Annahmen (kein Beschluss, kein Einlagenrückstand, Schaden entschieden `nein`, Entnahme über dem Gewinnanteil) stehen nicht in der Frage.
   - Fix: Frage auf „über meinen gesamten Gewinnanteil hinaus“ eingrenzen und die Annahmen nennen. Alternativ die Antwort auf `offen`/`nein` je nach Bereich ausdehnen. Den Halbsatz „nie ein sicheres `ja`“ durch „über dem Gewinnanteil nie ein `ja` (`entnahme_ueber_gewinnanteil_nie_ja`)“ ersetzen.

6. **`Fragen/OGGewinn.lean`, `frage_anteil_an_dritten`: Antwort „Offen“ trägt der Fragetext nicht.**
   - Die Frage („wenn alle Gesellschafter zustimmen“) erwähnt den Beitretenden nicht. Der bewiesene Wert `offen` gilt nur mit dessen Zustimmung. Ohne sie ist die Antwort `nein` (zweiter Teil des Beweises).
   - Die Antwort muss mit „Offen, wenn auch der Beitretende zustimmt; sonst Nein“ beginnen. Die Frage soll den Beitretenden als Annahme nennen.
   - Dass `nein` ohne seine Zustimmung nur aus einem Umkehrschluss zu RS0061550 folgt, ist im Docstring als „über den Wortlaut hinaus“ gekennzeichnet. Es sollte dort als Lesart (Umkehrschluss: der Rechtssatz nennt, was genügt, nicht ausdrücklich, was fehlt) stehen. Auch der Satz `verfuegung_nie_ja_ohne_vertrag` führt die RS-Lesart im dritten Konjunkt.

7. **Rechtsprechungsabschnitt: RS0061550 dem falschen Satz zugeordnet.**
   - Dort steht, `verfuegung_ja_nur_mit_vertrag` „führe die Zustimmung des Beitretenden mit“. Das tut er nicht. Dieser Satz hat mit `anDritten` und `zustimmungBeitretender` nichts zu tun. Der Beitretende kommt nur im dritten Konjunkt von `verfuegung_nie_ja_ohne_vertrag` vor.
   - Außerdem: Der Rechtssatz stammt aus 5Ob308/76 (1977, ältere Rechtslage). Die jüngste Entscheidung im Rechtssatz ist von 2016. Der Docstring sollte sagen, dass der Rechtssatz zu einer Zeit vor dem UGB-Wortlaut des § 124 erging. Eine Rechtssatz-Lesart zum geltenden Wortlaut darf nicht schon als Wortlaut gelten (AGENTS 3.2, Fassung und Reichweite).

### Klasse 3 (Lesart nicht genannt oder nicht gezeigt; Schweigen des Textes)

8. **Beschluss der Gesellschafter sperrt „alles“ (`auszahlbar_beschluss`, Befund „Auszahlbarer Betrag“).**
   - § 122 Abs 1 Satz 2: „soweit … die Gesellschafter ein anderes beschließen“. Das „soweit“ gilt auch für den Beschlussgrund. Ein Beschluss kann nur einen Teil des Gewinnanteils sperren.
   - Das Modell kennt nur `anderesBeschlossen : Bool` und sperrt dann alles. Im Befund steht „ein Beschluss der Gesellschafter sperrt alles“ ohne Hinweis, dass das eine Vereinfachung ist.
   - Im Kopf von `OGGewinnVertretung` ist es nur beim Schaden als „soweit“ erwähnt. Fix: bei Docstring und Befund als Lesart oder Vereinfachung kennzeichnen („Beschluss wird als Sperre des ganzen Gewinnanteils gelesen; ein Teilbeschluss ist nicht modelliert“). Im Kopf unter Wortlautfragen eintragen, oder `anderesBeschlossen` zu einem Betrag machen.

9. **Zweifelsregel: Rückfall auf die Kapitalanteile ohne Prüfung der Mitwirkung (`gewichte_nur_gewinn`, `gewichte_nur_verlust`, Befund „Zweifelsregel“).**
   - Der Docstring nennt die Lesart „ohne Abrede nach § 121 Abs 1 Satz 1“. Satz 1 gilt aber nur, wenn alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind. Das ist die Bedingung, die `verteilung` im Fall `.keine` prüft.
   - Im Zweig `.nurGewinn`/`.nurVerlust` prüft `verteilung` die Mitwirkung nicht. Wenn feststeht, dass die Abrede nur für den Gewinn gilt, und die Mitwirkung ist ungleich, gibt das Modell für den Verlust still die Kapitalanteile (`.zugewiesen`), nicht `offen`.
   - Der Befund „Bei jeder vertraglichen Abweichung gibt das Modell immer eine Verteilung“ (`verteilung_offen_gdw`) folgt daraus. Das ist die bestehende Definition, aber die neue Prosa macht das nicht sichtbar.
   - Fix: bei `verteilung_offen_gdw` und im Befund ausdrücklich sagen, dass auch beim Rückfall auf die Kapitalanteile die ungleiche Mitwirkung nicht geprüft wird. Das ist eine Lesart, kein Wortlaut. Ein Beispiel (`verteilung false (.nurGewinn …) … true false …` gibt `.zugewiesen`, obwohl `gleich = false`) zeigt den Unterschied. Besser wäre `offen` in dem Fall, aber das wäre eine Änderung der Definition außerhalb dieses Auftrags.

10. **`arbeitsgesellschafter_summe_le`: Die Schranke „nie größer als der Jahresgewinn“ beruht auf der Begrenzung durch `min`.**
    - Das ist eine Annahme des Modells („Übersteigt er den Jahresgewinn, wird er auf den Jahresgewinn begrenzt (Annahme)“, Kopf von `OGGewinnVertretung`). Der Text sagt dazu nichts.
    - Docstring und Befund geben die Eigenschaft als Gesetzesinhalt aus. Fix: „im Modell (Begrenzung auf den Jahresgewinn als Annahme)“ ergänzen.

11. **`verbotUebertragungPfaendung_gdw`: „die Ausnahmen des Satzes 2 sind also abschließend“ (Docstring) und Befund „Das Verbot gilt genau dann nicht, wenn …“.**
    - Bewiesen ist nur, dass die Definition keine weiteren Ausnahmen kennt. Das sagt der Satz zu Recht als „ausgewiesen: entfaltet die Definition“.
    - „abschließend“ und der Befund ohne „im Modell“ klingen wie eine Aussage über das Gesetz. Das Gesetz lässt Raum für weitere Ausnahmen, etwa durch Zustimmung oder Vertrag (Satz 1 ist nicht zwingend). Das Modell nimmt `sonstiger` als „Verbot gilt“, ohne dass dazu etwas im Text steht.
    - Fix: Docstring „im Modell abschließend“, Befund „im Modell“, und ein Hinweis in „Nicht modelliert“.

12. **Rundung: Der Unterschied der Lesarten wird nicht an einem Beispiel gezeigt.**
    - Das Modell lässt den Rest unverteilt (abgerundet, Rest bleibt). Der Docstring nennt das als Lesart, und `anteilsbetraege_rest_lt_laenge` zeigt die Größe des Rests.
    - Eine andere Lesart (Rest an einen Gesellschafter, Aufrundung, Rest in die Gesamthand) ist nicht gegenübergestellt. AGENTS 3.2 verlangt für eine fest verdrahtete Lesart ein Beispiel, das den Unterschied zeigt, nicht nur ihre Folge. Das Beispiel `100 / [1, 1, 1]` zeigt nur die Folge.
    - Fix: Satz oder Beispiel, das einen Aufteilungsrest von 1 Cent zeigt, der in diesem Modell nicht zugewiesen wird, und im Befund sagen, dass die Summe der Anteile nach dem Modell nicht den Betrag ergibt (`anteilsbetraege_summe_le` ist eine Ungleichung, keine Gleichheit).
    - Gleichzeitig: Bei Gewichtssumme 0 wird der ganze Betrag nicht verteilt (Rest = Betrag), aber `verteilung` liefert `.zugewiesen [0, …]`, nicht `offen`. Der Befund erwähnt das nur über die Hypothese `0 < gewichte.sum` von `anteilsbetraege_rest_lt_laenge`. Es braucht einen Satz mit Beispiel (Gewichte alle 0, Betrag > 0: `.zugewiesen` mit Summe 0), damit der Befund „verteilt nie mehr als den Betrag“ nicht als „verteilt den Betrag fast ganz“ gelesen wird.

13. **`entnahme_ja_gdw`: Docstring „Die Entnahme ist genau dann zulässig, wenn …“.**
    - `.ja` heißt „steht als zulässig fest“; `offen` und `nein` bedeuten nicht „unzulässig“. „genau dann zulässig“ ist in dieser Form eine Lesart des `Wertung.ja`-Ergebnisses.
    - Fix: „genau dann `ja` (feststehend zulässig als Gewinnanspruch, Lesart)“. Die Lesart ‚Entnahme bis zum sicheren Betrag = Gewinnanspruch‘ ist im Docstring und in der Satzüberschrift genannt, aber der Befund „Entnahme“ nennt sie nicht als Lesart.

### Klasse 4 (Beispiele, Form, kleine Prosa)

14. **Fehlende Beispiele (`example`) zu allgemeinen Sätzen:** `anteilsbetraege_length`, `gewichte_nur_verlust`, `gewichte_beide` (der Satz über beide Abreden hat nur ein Beispiel zu `gewichte_nur_gewinn`), `arbeitsgesellschafter_none_gdw` (kein Beispiel mit `none`), `auszahlbar_beschluss`, `auszahlbar_punkt_gdw`, `entnahme_monoton`, `verfuegung_ja_nur_mit_vertrag` (kein Beispiel erreicht `.ja`; Nicht-Leerheit der Hypothese `= .ja` ist nur im Basismodul belegt), `entnahme_einwilligung_aendert_ja_nicht` (kein Fall mit `ja` in beiden Richtungen). Nach AGENTS braucht jeder allgemeine Satz mindestens ein Nicht-Leerheits-Beispiel.

15. **`gewichte_beide`: Docstring nennt „§ 121 Abs 1 Satz 1, Abrede über beide“.**
    - Die Abrede steht in § 121 Abs 1 Satz 2 und § 108. Satz 1 ist die Grundregel nach Kapitalanteilen. Die Stellenangabe ist falsch.

16. **Befund „Verteilung verteilt nie mehr als den Betrag“: „(höchstens ein Cent je Gesellschafter weniger eins)“ im Docstring von `anteilsbetraege_rest_lt_laenge`.**
    - Klarer: „der Rest ist höchstens `n - 1` Cent“.

17. **Kopf: „Keine eigene“ Rechtsprechung neben der Verwendung von RS0061550 im Satz `verfuegung_nie_ja_ohne_vertrag`.**
    - Der Satz trägt die Rechtssatz-Lesart im Docstring, im Kopf steht „Keine eigene“. Besser: „RS0061550 wird im Satz `verfuegung_nie_ja_ohne_vertrag` als Lesart angewandt (siehe Kopf von `OGGewinnVertretung`)“.

18. **`verfuegung_ja_nur_mit_vertrag`, Docstring: „ausdrücklich erlaubt“.**
    - `v = some true` heißt „der Vertrag bestimmt die Verfügung als erlaubt“. „ausdrücklich“ steht nicht im Text („soweit im Gesellschaftsvertrag nichts anderes bestimmt ist“) und nicht im Modell. Streichen.

## Zu den Prüfpunkten des Auftrags

1. **Aussagen gegen Beweise:** Die Sätze selbst beweisen genau, was ihr Name sagt. `_gdw` stehen nur bei Äquivalenzen (`verteilung_offen_gdw`, `arbeitsgesellschafter_none_gdw`, `auszahlbar_punkt_gdw`, `entnahme_ja_gdw`, `entnahme_nein_gdw`, `verbotUebertragungPfaendung_gdw`). Allquantoren sind echt (alle Beträge, alle Gewichte). Ausnahme: die versteckte Hypothese in Nr 1, überdehnte Befundsätze in Nr 2 bis 4, 10 und 11.
2. **Gesetzestext:** Die Sätze treffen §§ 120, 121, 122, 124 im Rahmen des Modells. Auffällig sind nur das „soweit“ beim Beschluss (Nr 8) und der Rückfall der Zweifelsregel (Nr 9).
3. **Lesarten:** Abrunden und Rückfall sind im Docstring genannt (Nr 12 und 9 für das, was fehlt). Entnahme bis zum sicheren Betrag als Gewinnanspruch ist beim Satz als Lesart genannt, im Befund nicht (Nr 13). RS0061550 ist als „über den Wortlaut hinaus“ gekennzeichnet, aber als Umkehrschluss und im Rechtsprechungsabschnitt falsch zugeordnet (Nr 6 und 7).
4. **Beispiele:** Die Hauptsätze haben je ein Beispiel; die Lücken stehen in Nr 14.
5. **Zitatformen und Fragen:** Alle Zitate in „…“ sind Normwortlaut; ‚…‘ für eigene Wörter wird richtig benutzt, »…« kommt nicht vor (keine wörtliche Rechtsprechung, richtig). Alle vier Fragen beginnen mit Ja, Nein oder Offen. Die Fragen 3 und 4 nennen ihre Annahmen nicht vollständig (Nr 5 und 6), Frage 1 und 2 sind in Ordnung (Frage 2: Annahme „Mitwirkung gleich“ nicht genannt, siehe Nr 9).

## Erledigung

| Nr | Erledigt |
|---|---|
| 1 | Docstring und Befund von `auszahlbar_punkt_gdw` nennen „ohne Beschluss“; Beispiel ergänzt. |
| 2, 3, 4 | Befund „Entnahme“ neu gefasst nach `entnahme_nein_gdw`; Scheinannahme der geordneten Spanne auf `entnahme_ueber_gewinnanteil_nie_ja` bezogen; Halbsatz „nein zu offen“ gestrichen. |
| 5, 6 | Fragen 3 und 4 mit Annahmen und Fallunterscheidung neu gefasst; RS0061550 als Umkehrschluss-Lesart gekennzeichnet. |
| 7 | Rechtsprechungsabschnitt: RS0061550 beim richtigen Satz, Rechtssatz von 1977 als solcher benannt. |
| 8 | Beschluss als Vereinfachung („soweit“) in Docstring, Befund und „Nicht modelliert“. |
| 9 | Rückfall ohne Mitwirkungsprüfung als Lesart im Befund; Satz `verteilung_nurGewinn_ohne_mitwirkungspruefung` zeigt den Unterschied. Definition unverändert. Später überholt: Definition korrigiert, der Satz ersetzt durch `verteilung_rueckfall_ungleich_offen` (`CORRECTIONS.md`). |
| 10, 11, 13 | „im Modell“ bei Arbeitsgesellschafter und Verbot; `ja` als „feststehend zulässig“; Hinweis in „Nicht modelliert“. |
| 12 | Befund sagt, dass die Summe nicht immer den Betrag ergibt; neuer Satz `anteilsbetraege_gewichte_null` mit Beispiel. |
| 14 | Beispiele zu den genannten Sätzen ergänzt. |
| 15, 16, 17, 18 | Stellenangabe, „höchstens n - 1 Cent“, Rechtsprechungsabschnitt, „ausdrücklich“ gestrichen. |
