# Review vor dem PR: FamZeitbG Personenkreis (26. 12. 2026)

Geprüft: `FamZeitbG/Personenkreis.lean`, `Fragen/FamilienzeitbonusPersonen.lean`, Änderung in `FamZeitbG/Anspruch.lean`. Kein Lake-Build.

## Schritt 1 (vor dem Modell niedergeschrieben)

Späte Adoption (Tag 70): nein. Pflegekind ab Tag 20: ab Tag 20, nur bei Dauerpflege (auf Dauer angelegt und mehr als 182 Tage). 182 Tage Pflege: nein. Frau nach § 144 ABGB: ja. Zwei Frauen, Adoption: nach dem Wortlaut nicht klar (§ 2 Abs 5 erfasst nur § 144). Früherer Antrag: Vorrang. VKG-Karenz: schadet nicht, wenn davor 182 Tage gearbeitet, das Kind unter zwei ist und die Unterbrechung vorübergehend ist. Präsenzdienst: nicht gleichgestellt.
Grenztage: Übernahme 63 ja / 64 nein; Pflege 182 nein / 183 ja; Geburt 28. 2. 2017 nein / 1. 3. ja; Kind vom 10. 3. 2024: 9. 3. 2026 zählt, 10. 3. unsicher, 11. 3. nicht; Kind vom 29. 2. 2024: 27. 2. 2026 zählt, 28. 2. unsicher, 1. 3. nicht.
Abgleich: Antworten und Grenztage stimmen mit dem Modell überein, bis auf die Funde unten.

## Funde

Klasse 1 und 2: keine.

1. **Klasse 3, `zaehlt (.karenzVKG …)` und `## Annahmen`.** § 2 Abs 7 verlangt eine „vorübergehenden Unterbrechung dieser zuvor mindestens 182 Kalendertage andauernden Erwerbstätigkeit“. Das Modell zählt jeden Tag einer VKG-Karenz mit `.ja`, ohne dass „vorübergehend“ als Eingabe oder Annahme vorkommt (etwa Dienstverhältnis endet während der Karenz, keine Rückkehr). `## Annahmen` nennt nur „Karenz nach dem VKG“ und die Länge davor, `## Nicht modelliert` nur die Voraussetzungen des VKG. Abhilfe: in `## Annahmen` und im Docstring von `Tagesstatus.karenzVKG` sagen, dass der Konstruktor eine vorübergehende Unterbrechung voraussetzt (aufrechtes Dienstverhältnis, Rückkehr). Die ErläutRV 1110 sagen das zum nachgebildeten § 24 Abs 2 KBGG (Teil zu Art. 2, nicht zum FamZeitbG).

2. **Klasse 4, `frage_pflegekind`.** Die Frage nennt keine Dauer der Pflege, der Satz setzt 365 Tage ein, und die Antwort nennt als einzige Unsicherheit, ob die Pflege „auf Dauer angelegt ist“. § 2 Abs 6 verlangt außerdem mehr als 182 Tage (`giltAlsVater .pflegevater ⟨182, .ja, false⟩ = .nein`). Abhilfe: „solange nicht feststeht, dass die Pflege auf Dauer und auf mehr als 182 Tage angelegt ist“.

3. **Klasse 4, Docstrings `beginnMoeglich` und `fruehe_uebernahme_bonus`.** „Es gibt für diese Übernahme überhaupt einen Beginn mit der Dauer `dauer`“: Die Funktion prüft den angegebenen Tag `beginn` (`beginnMoeglich (some 20) 19 31 = false`, obwohl es einen Beginn gibt). „gibt es immer einen Bezug“ prüft nur Übernahme, Dauer und Rahmen. Abhilfe: „Ein Bezug ab Tag `beginn` über `dauer` Tage liegt nicht vor der Übernahme, hat eine zulässige Dauer und liegt in den 91 Tagen“ bzw. „passt nach § 3 Abs 2 und 3 immer ein Bezug“.

4. **Klasse 4, Spannung „183 statt 182 Tage“ (Ergänzung, freiwillig).** Dieselben ErläutRV rechnen im Teil zum KBGG (Antrag am 5. Jänner 2018, 182 Tage zurück) selbst bis zum 7. Juli 2017. Ein Satz dazu stützt `fensterAnfang`.

## Ohne Fund

* Erledigung des Reviews vom 25. 12.: Funde 1 bis 9 sind im Code bzw. Text umgesetzt (`Rolle.pflegemutter` liest die Dauerpflege; `erfasst` stellt auf die Geburt ab; `beginnWert` offen ohne Übernahmetag; keine Karenz vor der Geburt; Zivildienst gestrichen). `python3 tools/module_erzeugen.py --pruefen` ist grün, `tools/zitate.py` für `Personenkreis.lean` auch. Die Zitatkorrektur im Kopf (‚…‘ statt „…“) liegt im Arbeitsbaum noch nicht committet.
* Sätze zu Übernahme, Dauerpflege, Vorrang, Karenz und Fenster sagen nicht mehr, als bewiesen ist; die Antworten zu den übrigen Fragen passen.
* ErläutRV 1110 (parlament.gv.at, Teil zu Art. 1) nachgelesen: Dauerpflege, Krisenpflege, Gleichstellung der Adoptiv- und Pflegemütter, 91. Tag mit Mitzählen des Geburtstags und das Beispiel 6. 7. 2017 bis 4. 1. 2018 stehen dort.
* OGH 10 ObS 38/19i nachgelesen: Präsenzdienst nicht gleichgestellt, keine planwidrige Lücke. Abfrage „Familienzeitbonus Karenz Väter-Karenzgesetz“ wiederholt: 3 Treffer (5/21i, 99/20m, 38/19i), keiner widerspricht dem Modell.
* Prüfblatt: § 4, § 6 und § 8 gelesen, „no effect“ trifft für § 2 Abs 5 bis 7 und § 3 Abs 3 Satz 1 zu.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Voraussetzung der vorübergehenden Unterbrechung in Annahmen und Docstring. |
| 2 | Antwort zur Pflegekind-Frage nennt die 182 Tage. |
| 3 | Zwei Docstrings auf das begrenzt, was geprüft wird. |
| 4 | Satz zum KBGG-Teil der Erläuterungen ergänzt. |
