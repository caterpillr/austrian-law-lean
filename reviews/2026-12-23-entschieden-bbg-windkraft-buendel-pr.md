# Semantische Gegenprüfung: Entschiedene Eingaben, Behindertenpass, Windkraftabgabe, Übergangsrecht (23. 12. 2026)

Gegenstand: neue Sätze zu entschiedenen Eingaben (`ArbVG/BetriebsratsschutzAllaussagen`, `FMedG/Spende`, `FMedG/Zulaessigkeit`,
`StGB/Bausteine`, `WrBaumSchG/Bewilligung`, `WrBaumSchG/Schutz`), `BBG/Zusatzeintragungen` mit `Fragen/Behindertenpass`,
`LandesAbg/Windkraft`, die neuen Hinweise in `SchOG/Schulversuche` und `EuWO/Wahlvorschlag` sowie `EuWO.Wahlvorschlag.befund`.
Geprüft gegen `NOR40186879`, `NOR12015733`, `NOR40116112`, die gespeicherten RIS-Gesamtfassungen von SchOG und EuWO, Beilagen 2641 und
2671 (XXII. GP), Wortprotokolle, LGBl. Nr. 107/2024, AB 1707 BlgNR XXV. GP. Kein RIS-Abruf, kein Build. Keine Rechtsauskunft.

## Ergebnis

Klasse 1: keine. Klasse 2: ein Fund. Klasse 3: ein Fund. Klasse 4: zwei Punkte.

## Klasse 2: Widerspruch zum Text

### F1. Die Höchstdauer gilt nicht in dieser Höhe seit 1. September 2017
`SchOG/Schulversuche.lean`, `## Nicht modelliert`, Punkt zu § 130b.

Der Hinweis sagt: „Die hier gerechnete Höchstdauer und die Zustimmung gelten für § 7 in der Fassung seit 1. September 2017
(§ 131 Abs 36 Z 2).“ § 7 Abs 3 wurde durch BGBl. I Nr. 121/2024 neu gefasst (§ 131 Abs 51 Z 1; `NOR40264621`, seit 23. Juli 2024).
Die Fassung von 2017 ließ nach dem Gesetzestext in AB 1707 nur ‚die Zahl der Schulstufen … zuzüglich zwei Schuljahre‘ zu, das
Modell rechnet mit dem Doppelten. Gegenbeispiel: vier Schulstufen, 2020: höchstens 6 Schuljahre, `hoechstdauer` gibt 10.

Vorschlag: „Die hier gerechnete Höchstdauer (Doppeltes der Schulstufen zuzüglich zwei) gilt für Abs 3 in der Fassung BGBl. I
Nr. 121/2024 (§ 131 Abs 51 Z 1); die Fassung seit 1. September 2017 (§ 131 Abs 36 Z 2) ließ die einfache Zahl zuzüglich zwei zu.“
Ob die Zustimmung (Abs 7) seit 2017 unverändert ist, getrennt sagen.

## Klasse 3: offen, wo das Ergebnis feststeht

### F2. Bescheid vor der Verlautbarung: `offen` an jedem späteren Tag
`EuWO/Wahlvorschlag.lean`: `befund` (Zweig `z < verlautbarung`), `Fristbefund.offen`, `ziffern_rechtzeitig_gdw`.

Offen ist nur, ob die Woche ab der Zustellung `z` oder ab der Verlautbarung `v` läuft, mit `z < v`. Beide Lesarten enden spätestens
am Tag `v + 7` und beide lassen bis `z + 7` zu. Gegenbeispiel mit den Daten von `musterWegFrueherBescheid` (Zustellung 26. Juni,
Verlautbarung 27. Juni 2029): Eine Anfechtung, die 2030 einlangt, ist `offen`, ebenso eine am 28. Juni. Die erste ist nach beiden
Lesarten verspätet, die zweite nach beiden rechtzeitig (Regel „Feststehend schlägt offen“, beide Enden rechnen).

Vorschlag: im Zweig `z < v`: `verspaetet`, wenn `v + 7 < einlangen`; `rechtzeitig`, wenn `einlangen ≤ z + 7`; sonst `offen`.
In `ziffern_rechtzeitig_gdw` entfällt dann `v ≤ z`; Docstrings von `befund` und `offen`, den Befund ‚Zwei Wege‘ und Beispiele an
beiden Grenzen nachziehen.

## Klasse 4: kleinere Unschärfen

* **F3.** `EuWO/Wahlvorschlag.lean`, `## Nicht modelliert`, neuer Punkt: „§ 79 nennt als Fristbeginn nur die Verlautbarung“.
  § 79 Abs 1 betrifft die Frist des Einspruchs; die Frist der Anfechtung, um die es hier geht, steht in § 80. Vorschlag: „§ 80
  nennt als Beginn der Anfechtungsfrist nur die Verlautbarung“.
* **F4.** `LandesAbg/Windkraft.lean`, `## Materialien`: Nach der Klammer mit der Adresse des Ministerratsvortrags fehlt vor
  „der unter ‚Der Vollständigkeit halber‘“ der Beistrich.

## Geprüft und in Ordnung

* Sätze zu entschiedenen Eingaben: Jede Äquivalenz `…_entschieden_gdw` und jeder Satz `…_vollstaendig` sagt, was der Docstring sagt;
  die Felder sind vollständig erfasst, jede Voraussetzung ist durch ein Beispiel erfüllt.
* BBG: die sechs neuen Sätze, `gehoerlos_vorrang_beispiel`, `frage_hoeren_zwoelf` und der Befund passen zu
  `schwelleGehoerlos`, `schwelleSchwer` und zum Wortlaut von § 1 Abs 4 Z 1 lit c; die Lesarten sind als solche bezeichnet.
* Windkraft: Redezitate, Zitat aus den Erläuterungen zu LGBl. Nr. 76/2025, das Zitat aus dem Ministerratsvortrag und die Angaben zum
  Inhalt von Antrag und Ausschussbericht stimmen. Die Funde des ersten Reviews sind eingearbeitet.
* § 130b SchOG (Inhalt, Stichtag 31. August 2027, Verweis auf § 7 Abs 4) und § 91 Abs 7 EuWO stimmen mit den Gesamtfassungen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| F1 (Klasse 2) | `SchOG/Schulversuche.lean`, „Nicht modelliert“: Die Höchstdauer ist jetzt BGBl. I Nr. 121/2024 zugeordnet; die Fassung nach dem Bildungsreformgesetz 2017 (einfache Zahl zuzüglich zwei) ist genannt und als nicht modelliert bezeichnet. Zur Zustimmung sagt der Punkt nichts mehr. |
| F2 (Klasse 2) | `befund`: Bei Zustellung vor der Verlautbarung werden beide Fristbeginne gerechnet, `offen` nur, wo sie verschieden ausgehen. `ziffern_rechtzeitig_gdw`, Docstrings, Befund und Beispiel (beide Grenzen) nachgezogen. |
| F3 (Klasse 4) | Der Punkt zur Zustellung nennt jetzt § 80 als Fristbeginn der Anfechtung. |
| F4 (Klasse 4) | Beistrich in `LandesAbg/Windkraft.lean` ergänzt. |

Die Korrekturen selbst wurden gebaut und vom Projekt-Gate geprüft, aber von den beiden Reviews nicht erneut
begutachtet. Bei der abschließenden Durchsicht (23. 12. 2026, Claude) wurden sie gegen den Text gelesen; kein Fund, nur drei
sprachliche Verbesserungen in `EuWO/Wahlvorschlag.lean` und `LandesAbg/Windkraft.lean`.
