# Review: Bündel Unfallversicherungsbeitrag, TabMG-Handelsspanne (Kette), SchOG-Mindestzahlen (Allaussagen)

Datum: 12. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den drei
älteren Reviews zu denselben Themen (nicht vorab gelesen). Geprüft: der Unterschied zu `upstream/main` unter
`AustrianLawLean/` (`ASVG/Unfallversicherungsbeitrag.lean`, `TabMG/Handelsspanne.lean`, `SchOG/MindestzahlenAllaussagen.lean`,
`Fragen/Unfallversicherung.lean`, `Fragen/Genussmittelsteuern.lean`, `Fragen/Schulorganisation.lean`) samt den benutzten
Definitionen in `ASVG/Beitragsgrundlage.lean`, `TabStG/Steuer.lean`, `SchOG/Mindestzahlen.lean`, `Grundlagen/Datum.lean`.
Gesetzestext nur aus `.ris-cache/` (`NOR40264337`, `NOR40280816`, `NOR40273446`) und den Zitaten in den Modulköpfen; kein
RIS-Aufruf, kein Build.

## Ergebnis

| Klasse | Zahl |
|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 |
| 2 Sachlicher Widerspruch | 0 |
| 3 Überzogene Behauptung / nicht mitbewiesen | 0 |
| 4 Kleinere Unschärfe | 9 |

Alle neuen Sätze beweisen die Richtung, die Docstring und Befund nennen; alle Zahlen in Docstrings und Fragen sind nachgerechnet
(Abschnitt „Nachgerechnet“ unten).

## Klasse 1

Keine.

## Klasse 2

Keine.

## Klasse 3

Keine.

## Klasse 4

**4.1 `ASVG/Unfallversicherungsbeitrag.lean:81` (und `:228`, `:233`): Aussage über § 108a Abs 1 ASVG ohne Zitat.**
„§ 108a Abs 1 ASVG: Die Aufwertungszahl darf 1 nicht unterschreiten; die Sätze mit `1000 ≤ az` folgen daraus.“ Diese Normaussage
steht in keinem Zitat des Kopfes, und `.ris-cache/` enthält § 108a nicht (nur Anmerkungen mit den Aufwertungszahlen in
`GSVG/Beitragsgrundlage.lean:81`). Auf sie stützen sich der Docstring von `selbstaendig2027_schritt` („ab 1,000 (§ 108a Abs 1 ASVG)“)
und das Beispiel mit 0,999 („Abwertung, kein Fall des Gesetzes“). Ich konnte sie ohne RIS nicht prüfen. Vorschlag: den Satz aus § 108a
Abs 1 wörtlich in die Zitate aufnehmen (mit `NOR…`); steht er nicht im Text, die Hypothese `1000 ≤ az` als Annahme kennzeichnen und das
„kein Fall des Gesetzes“ streichen.

**4.2 `ASVG/Unfallversicherungsbeitrag.lean:233-238` (`selbstaendig2027_schritt`) und `:243`: Hypothese für den ersten Teil überflüssig; Befund
„Alles unter den Annahmen 2 und 3“ zu weit.** Die Ungleichung `selbstaendig2027 (az + 1) ≤ selbstaendig2027 az + 2` gilt für jedes `az`
(1 295 < 2 000, die Abrundung von `(1295 · az + 500) / 1000` springt höchstens um 2); `1000 ≤ az` braucht nur der zweite Teil. Der
Docstring knüpft beide an „ab 1,000“. Ebenso hängen `dienstgeber_monoton` (nur Monotonie der Abrundung) und `selbstaendig_jahr_hoechstens`
(reine Multiplikation `1295 · m`) nicht an Annahme 2 und 3; der Befund `:64` („Alles unter den Annahmen 2 und 3 (Rundung)“) ist
richtig, aber gröber als nötig. Außerdem wiederholt `selbstaendig_jahr_hoechstens` im ersten Teil die schon bewiesene Monotonie aus
`selbstaendig_teiljahr` (`∀ m n, m ≤ n → …`) mit `n = 12`; neu ist nur der Gleichheitsfall. Kein Fehler, nur Hinweis.

**4.3 `ASVG/Unfallversicherungsbeitrag.lean:50-51`: Befund nennt `dienstgeber_hoechst` als Beleg für „höchstens 76,23 Euro“.**
„im Modell höchstens 76,23 Euro im Monat (laufendes Entgelt, ohne Sonderzahlung; `dienstgeber_hoechst`)“. `dienstgeber_hoechst` beweist
nur den Wert an der Höchstbeitragsgrundlage (`= 7623`), nicht „höchstens“. Das „höchstens“ beweist erst `dienstgeber_monat_hoechstens`
(`:191`). Vorschlag: dort auf `dienstgeber_monat_hoechstens` verweisen.

**4.4 `Fragen/Unfallversicherung.lean:90-99` (`frage_dienstgeberbeitrag`): Kernantwort nicht im Satz.** Die Frage lautet „Muss ich selbst
etwas zur Unfallversicherung zahlen?“, die Antwort „Nein, so der Wortlaut von § 51 Abs 3 ASVG […] diese Aussage steht nur im
Gesetzestext, nicht im Lean-Satz“. Der Satz beweist nur `dienstgeber 300000 = 3300` und die Schwelle 1 177,28 Euro. Ehrlich
ausgewiesen, daher kein Fund höherer Klasse; die Frage passt aber schlecht zu einem Satz, der ihre Hauptfrage nicht trägt. Vorschlag:
entweder eine Definition des Dienstnehmeranteils zur Unfallversicherung (`0`, § 51 Abs 3 Satz 1, „zur Gänze vom Dienstgeber“) mit
Satz, oder die Frage auf das umstellen, was der Satz zeigt („Wie viel zahlt der Dienstgeber?“). Nebenbei: Der Satz rechnet
`dienstgeber 300000` mit der Beitragsgrundlage direkt, nicht über `beitragsgrundlageMonat { laufend := 300000 }`; gleichwertig, weil
3 000 Euro unter der Höchstbeitragsgrundlage liegen.

**4.5 `TabMG/Handelsspanne.lean:62-63`: Rundung im Lesart-Absatz.** „würde Abs 5 (95 % der Spanne beim Durchschnittspreis, etwa
0,0378 Euro) daneben gelten“. Nachgerechnet beim Durchschnittspreis 0,3126 Euro (Dezember 2026, Normalsteuer 320 · 3 126 + 855 000 =
1 855 320 `u` je Stück): Nettopreis 3 126 000 − 1 855 320 − 521 000 = 749 680 `u`; 53 % davon 397 330,4 `u`; 95 % davon
377 463,9 `u` = 0,037746 Euro, auf vier Stellen 0,0377 Euro, nicht 0,0378. Die Aussage („lägen die Schwellen höher“) bleibt richtig, für
das Fachgeschäft (0,0377 > 0,0369) wie für die Verkaufsstelle (95 % von 28,75 % sind 204 756 `u` = 0,0205 Euro > 0,020).

**4.6 `TabMG/Handelsspanne.lean:169` (Abschnittskopf der Kette): „Die Sätze fügen den bestehenden Definitionen nichts an“.** Der
Abschnitt führt mit `spanneAusKvp` (`:174`) eine neue Definition ein. Gemeint ist wohl, dass keine bestehende Definition geändert wird;
so formulieren.

**4.7 `TabMG/Handelsspanne.lean:286` (`spanne_monoton_kvp`, Docstring): Bedingung, die der Satz nicht trägt, und „wächst um 32 Prozent“.**
„Ein höherer Kleinverkaufspreis macht die Handelsspanne je Zigarette nie niedriger, wenn die Tabaksteuer mit dem Preis wächst“. Der Satz
hat keine solche Hypothese, er gilt für jedes Paar von Preisen (stärker als der Docstring). Und „Die Tabaksteuer wächst um 32 Prozent des
Mehrpreises“ gilt nur im Bereich der Normalsteuer; im Bereich der Mindeststeuer (bis 0,3010 Euro) wächst sie nicht. Richtig wäre
„höchstens um 32 Prozent“ (die Steuer je Stück ist `max (Normalsteuer, Mindeststeuer)`, `stueck80`); dann wächst der Nettopreis um
mindestens 5/6 − 0,32 ≈ 51 Prozent des Mehrpreises. Vorschlag: „wenn …“ streichen, „höchstens 32 Prozent“.

**4.8 `SchOG/MindestzahlenAllaussagen.lean:33`: Annahme 3 fehlt in der Aufzählung.** „die Lesarten und Annahmen des Ausgangsmoduls
(Annahmen 1, 2, 4) gelten unverändert“. Gerade die Sätze zu zwei Dritteln (`zweiDrittel_iff`, `zweiDrittel_scharf`,
`zweiDrittel_mehrheit`, `verschraenkt_*`) hängen an Annahme 3 des Ausgangsmoduls („Zwei Drittel“ heißt `2 · gesamt ≤ 3 · zustimmende`).
Vorschlag: „Annahmen 1 bis 4“. Dazu kleiner: Der Kopf sagt (`:31-32`), die `…_gdw`-Sätze seien „ausgewiesen“; `konzeptFrist_none_gdw`
und `ethikGruppe_eigeneKlasse_gdw` heißen im Docstring aber „Befund (Kennzeichnung)“, `ethikGruppe_nichtErreichbar_gdw` „Befund“. Die
Bezeichnung einheitlich halten („Kennzeichnung (ausgewiesen)“ wie bei `verschraenkt_gdw`), wo der Satz nur die Definition entfaltet.

**4.9 `Fragen/Schulorganisation.lean:70` und `:78`: zwei ungenaue Allaussagen in den Antworten.** (a) „Allgemein ist es für jede
Klassengröße `(2 · Schüler + 2) / 3`“: `zweiDrittel_scharf` verlangt `0 < g`; bei einer leeren Gesamtheit ist `zweiDrittel` immer
`false`. Besser „für jede Klasse mit mindestens einem Schüler“. (b) „für jedes Jahr ab 2027 ist jeder Eingang im April oder später zu
spät“: gemeint ist „im April des Jahres, in dem das Schuljahr beginnt, oder später“ (`konzeptRechtzeitig_ab_2027_gdw`); ein Eingang im
April 2026 für das Schuljahr 2027/28 ist im Modell rechtzeitig. Der Befund im Modul (`MindestzahlenAllaussagen.lean:43`, „auch im April
des Jahres“) sagt es richtig.

## Nachgerechnet (ohne Fund)

* **ASVG.** `dienstgeber_mindestens_selbstaendig_gdw`: `1295 ≤ ⌊110 · bgl / 10000⌋` genau bei `bgl ≥ 117 727,3`, also ab 117 728 Cent;
  Richtung stimmt. `dienstgeber_monat_hoechstens`: `693 000 · 110 / 10 000 = 7 623` ohne Rest, daher Gleichheit genau ab 693 000 Cent;
  692 999 Cent ergeben 7 622. `selbstaendig2027_gleich_gdw`: `(1295 · az + 500) / 1000 = 1295` genau bei `999,61 ≤ az < 1000,39`, also
  `az = 1000`; Beispiele 1 001 → 1 296, 1 002 → 1 298, 999 → 1 294, 1 030 → 1 334 (Jahr 16 008) stimmen. `selbstaendig_jahr_hoechstens`
  stimmt. § 51 Abs 6 im Abschnitt „Nicht modelliert“ stimmt mit `NOR40264337` überein („für Lehrlinge für die Dauer des gesamten
  Lehrverhältnisses sowie für Personen, die das 60. Lebensjahr vollendet haben, der allgemeine Beitrag zur Unfallversicherung aus Mitteln
  der Unfallversicherung zu zahlen“); 1,1 % in Abs 1 Z 2 in beiden Fassungen (`NOR40264337`, `NOR40280816`).
* **TabMG.** Für `kvp ≥ 3011` (Normalsteuer, Dezember 2026) ist der Nettopreis in Sechsteln `3080 · kvp − 5 130 000`. Fachgeschäft:
  `5300 · (…) ≥ 22 140 000 000` genau ab `kvp ≥ 3021,87`, also 3 021 noch Mindestbetrag, 3 022 ergibt 22 142 128 000; Verkaufsstelle:
  `2875 · (…) ≥ 12 000 000 000` ab `kvp ≥ 3020,75`, 3 021 ergibt 12 002 205 000. Packung 6,05 Euro (`kvp` 3 025): 22 191 100 000 und
  12 037 625 000, wie in `frage_spanne_schwelle`. 8,50-Euro-Packung: 703 133 und 381 416 `u` (Dezember 2026), 692 533 `u` im Februar 2027
  (Stückbetrag 87,50 Euro), Differenz 10 600 `u` = 0,00106 Euro, wie im Befund. 10-Euro-Packung: 54 431 000 000. Richtungen von
  `spanne_sinkt_mit_steuer` (`st1 ≤ st2 → s2 ≤ s1`), `spanne_monoton_kvp`, `mindestspanne_monoton`, `spanne_fachgeschaeft_ge_verkaufsstelle`
  (`sV ≤ sF`, auch bei negativem Nettopreis über den Mindestbetrag) stimmen mit den Docstrings. Die Lesart „Abs 7 statt Abs 5“ stützt der
  Wortlaut „Abweichend von Abs. 5“ (`NOR40273446`) und ist offen gekennzeichnet. Die Annahme, dass Steuer und Lieferung im selben Monat
  liegen, steht im Kopf.
* **SchOG.** `zweiDrittel_scharf`: `(2g + 2) / 3 = ⌈2g/3⌉`; genügt, und eins weniger genügt bei `g > 0` nicht; Befundzahlen 20 → 14,
  21 → 14, 22 → 15 stimmen. `zweiDrittel_mehrheit` (`g < 2z`) heißt „mehr als die Hälfte“, richtig. Tagesbetreuung: drei Bereiche wie
  `tagesbetreuung` definiert. `konzeptRechtzeitig_ab_2027_gdw` und `_2026_gdw` entsprechen `Datum.le` mit der Frist 31. März `jahr` bzw.
  15. April 2026 (§ 8h Abs 3b, § 130e; Annahme 4). `ethikGruppe_stufen` zeigt für jede Stufe, dass die vorige Summe unter zehn blieb; mit
  `k ≤ k + g` folgt daraus auch, dass alle früheren Stufen fehlten.
* **Bezeichner.** Alle in `## Befunde` und Docstrings genannten Satznamen existieren (auch `TabStG.Steuer.mindeststeuer_greift_bis_kvp_3010`
  und der Fall `AustrianLawLean.Faelle.Genussmittelkauf`, der dieselbe Spanne 703 133 `u` nennt).

Keine Rechtsauskunft. Siehe README.

## Erledigung

* 4.1: Wortlaut § 108a Abs 1 ASVG (NOR40114513, im RIS nachgelesen: „Die Aufwertungszahl ist auf drei Dezimalstellen zu runden; sie darf den Wert 1 nicht unterschreiten.“) im Abschnitt „Nicht modelliert“ zitiert.
* 4.3, 4.5, 4.6, 4.7, 4.8 (Annahmen 1 bis 4), 4.9: Prosa berichtigt (Satzname, 0,0377 Euro, „keine bestehende Definition ändert sich“, „für jedes Paar von Preisen“, „höchstens 32 Prozent“, nichtleere Klasse, April des Jahres des Schuljahresbeginns).
* 4.2, 4.4 und die Bezeichnungsfrage in 4.8: bewusst nicht geändert; die Hypothese `1000 ≤ az` bleibt (der zweite Teil braucht sie, und sie ist nun belegt), `frage_dienstgeberbeitrag` weist selbst aus, dass „Nein“ nur im Gesetzestext steht.
