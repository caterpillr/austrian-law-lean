Gemini nicht verfügbar (Kontingent)

# Review: FSVG § 8 ab 2027, Allaussagen (BeitragAllaussagen, Fragen/FsvgBeitragAllaussagen)

Geprüft: `AustrianLawLean/FSVG/BeitragAllaussagen.lean`, `AustrianLawLean/Fragen/FsvgBeitragAllaussagen.lean` gegen `AustrianLawLean/FSVG/Beitrag.lean`
(`teile2026`, `teile2027`) und `GSVG.Beitrag.pvPerson2027`. Nach `.agents/skills/semantische-pruefung/SKILL.md`. Dateien nicht geändert, `lake` nicht aufgerufen.

## Was stimmt (Nachrechnung)

* Richtung und Schärfe der Sätze: `⌊a⌋+⌊b⌋+⌊c⌋ ≤ ⌊a+b+c⌋ ≤ ⌊a⌋+⌊b⌋+⌊c⌋+2` (drei Teile), `+1` bei zwei Teilen, `⌊x+y⌋-⌊x⌋ ∈ {⌊y⌋, ⌊y⌋+1}` (Abstand). Alle Docstrings und Satznamen
  nennen die Richtung richtig (`nie_mehr` = Summe ≤ Gesamt; `hoechstens_zwei_cent` = Gesamt ≤ Summe + 2). Kein `…_gdw` ohne Äquivalenz, kein „immer“ mit versteckter Hypothese.
* Zahlen: 11,01 − 10,18 = 0,83; 8,99 − 8,32 = 0,67; 0,83 + 0,67 = 1,5 = 20 − 18,5; 1101 + 899 = 2000. Beispiel 71 Cent: Gesamt 16, Teile 7 + 6 + 1 = 14 (zwei Cent);
  10 000 Cent: kein Unterschied. 8 085,00 Euro: 184 338 gegenüber 89 015 + 72 684 + 22 638 = 184 337; Person und PV 161 699 gegenüber 161 700. 400 000 Cent: 44 040 − 40 720 = 3 320.
  Beide Enden von `abs6_abstand_person_erreicht` (100 Cent: 11 − 10 = 0 + 1; 10 000 Cent: 1101 − 1018 = 83) stimmen.
* Die Rundungs-Lesart (jeder Teil für sich abgerundet, Normtext regelt Rundung nicht) steht im Modulkopf und im Kopf der Fragen als Annahme.
* Keine Scheinparameter (`teile2027_mono` nutzt `h`; `pflege`/`abs6` werden gelesen), kein Umkehrschluss, keine stille Wertung auf `Bool`.
* Die Fragen beginnen alle mit Nein bzw. Ja; die Antworten stimmen mit den Sätzen überein.

## Funde

### Klasse 3 (überzogene Behauptung / nicht ausgewiesene Lesart)

1. **`BeitragAllaussagen.lean`, Befund „Der Anteil der Person samt Pensionsversicherung bleibt bei 20 %“ (Zeilen 21 bis 22) und `abs6_bund_unveraendert`.**
   Der Befund sagt „der Bund zahlt in den Fällen des § 27 Abs 6 GSVG dasselbe wie sonst“ ohne Hinweis, dass das eine Lesart ist (Wortlaut: die Maßgabe nennt nur den
   „auf die Person entfallende[n] Teil“; der Text schweigt zum Bund). Die Lesart steht nur im Docstring des Satzes und in `frage_bund`, nicht dort, wo der Leser den Befund liest
   (AGENTS 3.2: Lesart als Annahme dort nennen, wo das Ergebnis gelesen wird). Außerdem zeigt kein Satz oder Beispiel den Unterschied der anderen Lesart (Bund erhält
   die 2,8 % auf andere Weise), wie es für fest verdrahtete Lesarten verlangt ist. Vorschlag: Befund um „(Lesart, siehe `teile2027`)“ ergänzen und in „Nicht modelliert“ die
   andere Lesart nennen.
2. **`pflege_abs6_unerheblich` (Befund „Pflegefall: § 27 Abs 6 GSVG ist unerheblich“) und die zwei weiteren Entfaltungssätze `abs6_bund_unveraendert`, `ohne_abs6_wie_2026`.**
   Alle drei werden durch `simp [teile2027]`/`cases … simp` bewiesen, also durch Entfalten der Definition; der Docstring weist das nicht als „ausgewiesen (Entfaltung von …)“
   aus (AGENTS: solche Sätze sind zu kennzeichnen, nicht als Schlüsselsatz zu führen). Bei `pflege_abs6_unerheblich` kommt hinzu: „unerheblich“ klingt wie eine Aussage des Gesetzes,
   ist aber die Reihenfolge der `if`-Zweige in `teile2027` (Pflegefall vor `abs6`); ob § 8 Satz 3 (Anwendung des § 33 Abs 9 GSVG) die Maßgabe des Satzes 4 verdrängt, sagt der
   Wortlaut nicht. Als Lesart kennzeichnen. Die Frage `frage_bund` gibt dazu eine Tatsachenantwort („ohnehin den ganzen Beitrag“) ohne „im Modell“ für diesen Teil.

### Klasse 4 (kleinere Unschärfen)

3. **`BeitragAllaussagen.lean`, Befund „Abstand zum GSVG ab 2027, genau bestimmt“ (Zeile 23).** Bewiesen ist eine Einschließung (Untergrenze `bgl·83/10000`, Obergrenze plus ein Cent),
   nicht der Abstand selbst; „genau bestimmt“ ist stärker. Besser „auf einen Cent genau eingegrenzt“. Zudem ist „Beide Enden werden erreicht“ nur für die Person bewiesen
   (`abs6_abstand_person_erreicht`); für die Pensionsversicherung (`abs6_abstand_pv`) gibt es keinen Erreichtsatz, der Befund sagt „entsprechend“. Entweder Satz ergänzen
   (z. B. 100 Cent: 8,99 − 8,32 gibt 9 − 8 = 1 gegenüber `100·67/10000 = 0`; 10 000 Cent: 67) oder „entsprechend“ auf die Schranken beschränken.
4. **`Fragen/FsvgBeitragAllaussagen.lean`: `frage_abrundung`, `frage_mehrbetrag`, `frage_bund`.** Die Antworten sagen „für jede Beitragsgrundlage“ bzw. „für jede …“
   und verweisen auf Allsätze, die Fragetheoreme selbst beweisen nur den Wert bei 8 085,00 bzw. 4 000,00 Euro (`decide`). Das Beispiel trägt die Antwort „Nein, höchstens zwei Cent“
   nicht allein (Allsatz nur im Verweis). Vorschlag: im Fragetheorem den Allsatz mit anführen (`⟨dreiteilung_hoechstens_zwei_cent _, …⟩`) oder die Antwort auf „im Beispiel … ; allgemein siehe …“ beschränken.
   `frage_bund` enthält zudem zwei Sachverhalte (Bund bei Abs 6; Pflegefall) in einer Frage.
5. **Wortwahl.** (a) Befund 1 „höchstens zwei Cent Verlust“ und Frage 1 „gekürzt“: wer verliert (Person, PV, Bund) ist nicht gesagt; es geht um die Abweichung der Summe der Teile
   vom abgerundeten Gesamtbeitrag. (b) „Jeder Teil wächst mit der Beitragsgrundlage“ (Befund, Docstring `teile2027_mono`) liest sich streng; bewiesen ist schwache Monotonie
   („kein Teil wird kleiner“, wie im Befund selbst steht). (c) Außerhalb der geprüften Dateien: In `FSVG/Beitrag.lean` (Befunde, Zeilen 63 bis 65 und 72 bis 73) steht noch
   „eine allgemeine Ober- und Untergrenze dafür ist nicht bewiesen“ und „die Differenz von 0,83 Prozentpunkten ist hier nicht bewiesen“; das ist durch dieses Modul überholt und
   sollte einen Verweis auf `BeitragAllaussagen` bekommen (Berührungsregel).

## Zählung

Klasse 1: 0. Klasse 2: 0. Klasse 3: 2. Klasse 4: 3.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3, Bund-Lesart) | Befund in `FSVG/BeitragAllaussagen.lean` nennt die Lesart und kennzeichnet `abs6_bund_unveraendert` als ausgewiesen; die Frage `frage_bund` nennt sie ebenfalls. |
| 2 (Klasse 3, Entfaltungssätze) | `abs6_bund_unveraendert`, `ohne_abs6_wie_2026` und `pflege_abs6_unerheblich` sind im Docstring und im Befund als ausgewiesen gekennzeichnet; die Pflegefall-Reihenfolge ist als Lesart genannt. |
| 3 (Klasse 4, „genau bestimmt“) | Befundtitel jetzt „auf einen Cent eingeschlossen“; neuer Satz `abs6_abstand_pv_erreicht` (beide Enden auch für die Pensionsversicherung). |
| 4 (Klasse 4, Fragen) | Antworten nennen, dass das Beispiel einen Einzelwert zeigt und der Satz den Allgemeinfall; `frage_bund` benennt die Lesart. Die Frage bleibt bei zwei Sachverhalten, die beide ausgewiesen sind. |
| 5 (Klasse 4, Wortlaut) | „wächst“ durch „ist monoton“ ersetzt; die veralteten Stellen „nicht bewiesen“ im Befund von `FSVG/Beitrag.lean` verweisen jetzt auf die neuen Sätze (nur Prosa). |
