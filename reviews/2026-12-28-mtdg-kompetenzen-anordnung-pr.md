# Review vor dem PR: MTD-Gesetz 2024, Kompetenzbereiche, Anordnung, Notfall, Tätigkeitsvorbehalt (28. 12. 2026)

Geprüft: `MTDG/Kompetenzen.lean`, `MTDG/Anordnung.lean`, `MTDG/Notfall.lean`, `MTDG/Vorbehalt.lean`, `Fragen/MtdKompetenzen.lean`
und die Änderungen an `MTDG/Ausuebung.lean`, `MTDG/Berechtigung.lean` und `MTDG/Pflichten.lean`. Zuerst wurden Gesetzestext, Fragen und
Signaturen gelesen und die Fragen samt Randtagen selbst beantwortet, dann der Code. Das frühere Review
`reviews/2026-12-28-mtdg-kompetenzen-anordnung.md` wurde erst danach gelesen. Nichts wurde neu vom RIS geholt, nichts gebaut.

**Ergebnis:** Keine verdrehte Ungleichung. Die Antworten zu den Randtagen (31. 8./1. 9. 2024, 31. 8./1. 9. 2025, 31. 12. 2029/1. 1. 2030)
und zu den Fragen stimmen mit den eigenen überein, bei der Schiene nur mit dem Vorbehalt aus Fund 3. Die Zitate der vier Modulköpfe
stehen wortgleich im gespeicherten Gesamttext. Zwei Funde der Klasse 2, drei der Klasse 3, vier der Klasse 4.

## Klasse 2: sachlicher Widerspruch

### 1. § 59 Abs 6 ist zweimal modelliert, mit verschiedenen Ergebnissen

`MTDG/Kompetenzen.lean`, `alteSonderausbildungWeiter`; `MTDG/Ausuebung.lean`, `alteSonderausbildungZulaessig`.

`Ausuebung.lean` hat die Regel schon, mit demselben `@key 20012653/p59/abs6`. Für eine nicht bewilligte Sonderausbildung sagt die alte
Funktion `some false`, die neue `some .offen`: `alteSonderausbildungZulaessig ⟨2029, 1, 1⟩ false = some false`, dagegen
`alteSonderausbildungWeiter ⟨2027, 1, 1⟩ false = some .offen`. Die Bibliothek gibt damit zwei Antworten auf dieselbe Frage.

Vorschlag: `alteSonderausbildungWeiter` samt Beispielen streichen und im Kopf von `Kompetenzen.lean` auf
`Ausuebung.alteSonderausbildungZulaessig` verweisen (Modultabelle und Vermerk in `Pflichten.lean` mitziehen). Soll die dreiwertige
Antwort gelten (der Absatz schweigt zu nicht bewilligten), dann die bestehende Funktion darauf umstellen. In beiden Fällen bleibt eine.

### 2. „Steht eine Ärztin zur Verfügung, gibt § 26 nichts“ widerspricht § 26 Abs 1 Z 1

`MTDG/Notfall.lean`, `## Befunde`, `sofortmassnahmeErlaubt`, `arzt_verfuegbar_nichts_aus_26`, `ohne_notfall_nichts_aus_26`.

§ 26 Abs 1 Z 1 umfasst „das Erkennen und Einschätzen von Notfällen und Setzen entsprechender Maßnahmen“, ohne die Einschränkung
„solange und soweit eine Ärztin / ein Arzt nicht zur Verfügung steht“. Diese steht nur in Z 2 (lebensrettende Sofortmaßnahmen). Befund
und Docstrings sagen aber, die Notfallkompetenz gebe bei verfügbarem Arzt nichts. Der Grund unter `p26/abs1/z1` („ohne Voraussetzung“)
nennt das Setzen der Maßnahmen nicht.

Vorschlag: überall „§ 26 Abs 1 Z 2“ statt „§ 26“ bzw. „Notfallkompetenz“ (Befund, beide Sätze mit Namen wie `…_nichts_aus_26_z2`,
Docstring der Funktion), und im Vermerk zu Z 1 sagen, dass das Setzen entsprechender Maßnahmen dort bleibt und nicht modelliert ist.

## Klasse 3: fehlende Voraussetzungen, überzogene Behauptungen

### 3. Hilfsmittel: die Bindung an den Prozess und seine Ziele fehlt

`MTDG/Kompetenzen.lean`, `Leistung`, `genannt`, `imKompetenzbereich`; Zitate zu § 10 und § 19; `Fragen/MtdKompetenzen.lean`,
`frage_schiene`.

§ 10 Abs 2 Z 5 und § 19 Abs 2 Z 5 beginnen mit „im Rahmen des ergotherapeutischen [physiotherapeutischen] Prozesses zwecks Erreichung der
darin festgelegten Ziele“. Das Modell prüft nur, ob die Person selbst behandelt wird, und antwortet sonst `ja`. Die Zitate im Kopf setzen
erst nach dieser Bedingung ein. Eine Schiene für eine behandelte Klientin außerhalb der Behandlungsziele ergibt `ja`.

Vorschlag: die vier `hilfsmittel…`-Konstruktoren um `imProzessFuerZiele : Bool` ergänzen (bei `false` `.offen`), die Zitate vollständig
führen, die Antwort von `frage_schiene` nachziehen.

### 4. Biomedizinische Analytik: Verordnen ohne die Grenze des funktionsdiagnostischen Prozesses

`MTDG/Kompetenzen.lean`, `verordnenNachVerordnung`; `MTDG/Anordnung.lean`, `verordnenOhneAnordnung`, `weiterverordnen`.

§ 4 Abs 2 Z 4 erlaubt das Verordnen nur „im Bereich des funktionsdiagnostischen Prozesses“. Die Funktionen kennen keinen Beruf, und
`erfasst` ist nur als Inhalt der Verordnung nach § 6 beschrieben. `verordnenNachVerordnung ⟨2026, 12, 28⟩ .ja = some .ja` gilt damit auch
für eine Verordnung der Analytikerin außerhalb der Funktionsdiagnostik, obwohl `@key 20012653/p4/abs2/z4` die Stelle beansprucht. Bei Z 3
führt das Modell dieselbe Grenze als Eingabe.

Vorschlag: eine Eingabe für Beruf und Bereich (oder ein Konstruktor in `Leistung` für Z 4), mindestens aber im Docstring von `erfasst`
sagen, dass die Wertung bei der Analytik auch den funktionsdiagnostischen Bereich umfasst, mit Beispiel.

### 5. `zahnarzt_lesarten` zeigt keine Gegenlesart

`MTDG/Anordnung.lean`, `zahnarzt_lesarten`.

Docstring: „Zählte die zahnärztliche Anordnung als ärztliche, gäbe die Ergotherapie `ja` statt `nein`.“ Der Satz vergleicht aber nur zwei
Anordner unter derselben Lesart (`some ⟨.zahnarzt, false⟩` gegen `some ⟨.arzt, false⟩`). Die Gegenlesart kommt im Code nicht vor; AGENTS.md
verlangt für eine fest verdrahtete Lesart einen Satz, der den Unterschied zeigt.

Vorschlag: eine `def anordnungGenuegtZahnarztAlsArzt` (oder einen Parameter für die Lesart) und
`anordnungGenuegt … .zahnarzt ≠ anordnungGenuegtZahnarztAlsArzt … .zahnarzt`; sonst Name und Docstring auf den Unterschied der Anordner
zurücknehmen.

## Klasse 4: kleinere Unschärfen

6. `MTDG/Anordnung.lean`, `weiterverordnen`: Die Eingabe ist nur der Anordner. Eine bloß generelle Überweisung ergibt mit `.ja` ein `ja`,
   während `anordnungGenuegt` für dieselbe Überweisung `offen` sagt. Vorschlag: `Option Anordnung` wie dort, oder die Annahme nennen.
7. `MTDG/Vorbehalt.lean`, `ausbildungsbezeichnungNachAbs3`: § 3 Abs 3 erlaubt die Bezeichnung und die Abkürzung „in der Sprache dieses
   Staates“. Das fehlt als Feld oder Annahme (eine übersetzte Bezeichnung ergibt `true`).
8. Modultabellen (`Kompetenzen.lean`, `Notfall.lean`, `Vorbehalt.lean`, beide Namen je Zeile) und `## Befunde`: Die Sätze sind nach der
   Erledigung des früheren Reviews als ‚Ausgewiesen‘ gekennzeichnet, stehen aber weiter als Schlüsselsätze da, was AGENTS.md ausschließt.
   `verweis_orthoptik_ohne_folge` belegt zudem nur die Folgenlosigkeit unter einer eingesetzten Annahme, nicht den toten Verweis, hinter
   dessen Überschrift er steht. Vorschlag: Beispielsätze mit Grenzfällen nennen und den Satznamen im Befund hinter die Aussage zur
   Folgenlosigkeit setzen.
9. Rechtsprechung: Zu den 14 Treffern der Suche ‚MTD-Gesetz Anordnung‘ liegen als Texte nur 10ObS91/26v und der Rechtssatz RS0106558 vor
   (dazu die Rechtssätze aus der Normsuche). Die Köpfe sollten sagen, dass die übrigen Entscheidungstexte nicht gelesen sind.

Weiter offen aus dem früheren Review (Fund 10): Für den Verweis in § 60 auf ‚16 Abs. 4 Z 4‘ gibt es keine Seite unter `site/fehler/`,
weil sie ein Issue braucht.

## Geprüft ohne Fund

* §§ 5, 8, 11, 14, 17, 20, 23: Anordner und Ausnahme für Prävention je Beruf stimmen; vor dem 1. September 2024 `none`.
* § 60 Abs 2: Z 4 und die Ermächtigungen ab 1. September 2025, übereinstimmend mit der Fassung vom 1. September 2024.
* § 5 Abs 2, § 23 Abs 2: Weiterdelegieren nur `ja` oder `offen`, kein `nein` aus Schweigen. Nicht genannte Kompetenzen ebenso.
* § 32 Abs 3, § 33 Abs 2, § 57 Abs 1 Z 4, § 2 Abs 2 und 3.
* RS0106558, RW0000478, RW0000477 und RS0118088 (Beisatz T7) stimmen mit den gespeicherten Seiten.

## Stichproben zum Prüfblatt

* § 41, §§ 54 bis 56 und § 58 nachgelesen: §§ 54, 55 und 58 ohne Ergebnis. § 56 Abs 2 (Fassung der Verweise auf das MTD-Gesetz 1992) ändert
  keine Funktion. § 41 Abs 3 schließt Rechte nach der DSGVO aus, hat also eine Rechtsfolge; außerhalb dieses Pakets.
* Judikaturabfrage Justiz, Norm ‚MTD-Gesetz §2‘, gegen die gespeicherte Liste: 5 Treffer, wie angegeben.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 (§ 59 Abs 6 doppelt) | `alteSonderausbildungWeiter` entfernt; es gilt `MTDG/Ausuebung.lean` `alteSonderausbildungZulaessig`. |
| 2 (§ 26 zu weit) | Befund, Satznamen (`…_z2`) und Docstrings auf § 26 Abs 1 Z 2 eingeschränkt; Z 1 als nicht modelliert beschrieben. |
| 3 (Prozessbedingung bei Hilfsmitteln) | Zweite Eingabe `imProzessFuerZiele`; fehlt sie, `offen`. Zitate und Frage ergänzt. |
| 4 (Grenze der Z 4) | Im Docstring von `verordnenNachVerordnung` als Teil von `erfasst` genannt. |
| 5 (`zahnarzt_lesarten`) | Satz und Docstring zeigen beide Ergebnisse und nennen die Gegenlesart. |
| 6 (generelle Überweisung bei Weiterverordnung) | `weiterverordnen` nimmt die ganze Anordnung; bloße Überweisung `offen`. |
| 7 (Sprache des Staates) | Feld `inSpracheDesStaates`. |
| 8 (ausgewiesene Sätze als Schlüsselsätze) | Aus Modultabellen und Befunden genommen. |
| 9 (nicht gelesene Entscheidungstexte) | In den Köpfen genannt. |
