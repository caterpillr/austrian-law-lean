# Review: § 918 ABGB, Rücktritt ohne Nachfrist bei Erfüllungsverweigerung (#952)

Gegenstand: `ABGB/Verzug.lean` und `Fragen/Pflichten.lean`. Zuerst eigene Antworten aus §§ 918 bis 921 und 1052 ABGB und den gespeicherten
Rechtssätzen, dann Vergleich mit dem Code. Rechtsprechungsabfrage nicht wiederholt, Lean nicht neu gebaut.

**Ergebnis:** Die Grundfälle gehen wie erwartet aus (Verweigerung vor Fälligkeit: ja; Leistung am 31. 3.: nein; am 1. 4.: offen; ohne
Verweigerung und ohne Nachfrist: nein). Die wörtlichen Zitate aus RS0018371 (mit T2), RS0018416 (T3), RS0024465, RS0018400 und RS0016326
stimmen. Kein Fund der Klasse 1.

## Funde

1. **Klasse 2, RS0016326 ohne seine Ausnahmen (`Lage.glaeubigerVertragstreu`, Kopf `## Rechtsprechung`).** Derselbe Rechtssatz sagt in T4
   »Es sei denn, die eigene Leistungsstörung ist die Sanktion auf die Nichtleistung des anderen Teils.« und in T6 (»Vgl aber«), dem selbst in
   einer Leistungsstörung Verfangenen stehe das Rücktrittsrecht zu, wenn ihm die Aufrechterhaltung des Vertrags nicht mehr zugemutet werden
   kann. Der Docstring definiert die Wertung nur als „steht zum Vertrag und ist selbst zu erfüllen bereit“. Fall: Der Gläubiger hält nach
   langem Ausbleiben der Leistung auch die eigene zurück oder ist selbst säumig, die Aufrechterhaltung ist unzumutbar. Wer nach dem Docstring
   `.nein` setzt, erhält `nein`. Vorschlag: T4 und T6 in Docstring und Kopf nennen (`.ja` auch in diesen Fällen) oder als Spannung führen.
2. **Klasse 2, unzutreffende Begründung für `offen` (`Lage.ohneNachfrist`, Kopf „Weg ohne Nachfrist“).** „die gelesenen Rechtssätze entscheiden den
   Fall nicht“ (etwas wurde erbracht) stimmt so nicht. RS0018400 spricht von der Nachholung der „bedungenen Eigenschaften“, setzt also eine
   Leistung voraus; T3 betrifft vier Verbesserungsversuche und einen Austausch; in 2 Ob 166/25p (RS0018371 T3) lagen unbrauchbare Entwürfe vor,
   und der Rücktritt ohne Nachfrist war zulässig. Offen ist nur die verspätete, ordnungsgemäße Leistung trotz Verweigerung. Das Modell kann
   mangelhafte Versuche nicht von einer Erfüllung unterscheiden (`Handlung` kennt nur `erfuellung`). Vorschlag: so sagen und unter
   „Nicht modelliert“ aufnehmen, dass mangelhafte Versuche nicht als `erfuellung` einzutragen sind.
3. **Klasse 2, Stichtag und Rücktrittserklärung (`Lage.ruecktrittsvoraussetzungen`, `ruecktritt_bei_verweigerung`, `beispiel_leistung_trotz_verweigerung`).**
   Verweigerung am 10. 3., Rücktritt am selben Tag erklärt, Lieferung trotzdem am 31. 3.: Mit Stichtag 2. 4. liefert das Modell `nein`. Das darf
   nicht als Wegfall eines erklärten Rücktritts gelesen werden. Die Antwort gilt nur, wenn noch nicht erklärt wurde. Vorschlag: im Docstring
   sagen, dass der Stichtag der Tag der Erklärung ist und eine spätere Leistung nicht zurückwirkt (nicht gerechnet).
4. **Klasse 3, `nein` neben RS0018395 (`Lage.ruecktrittsvoraussetzungen`; schon vor der Änderung).** Ohne Nachfrist und ohne Ausnahme ist das
   Ergebnis `nein`, obwohl nach RS0018395 die Erklärung nach angemessener Frist wirksam werden kann. „Nicht modelliert“ sagt das offen, das
   `nein` bleibt aber am Ergebnis ohne Hinweis. Vorschlag: Hinweis am Docstring von `beispiel_ablauf` bzw. Eintrag unter `## Spannungen`.
5. **Klasse 3, fehlende Abgrenzung (Kopf „Nicht modelliert“, `Lage.erfuellungVerweigert`).** § 920 (verschuldete Vereitelung, eigener Weg ohne
   Nachfrist) und die Unsicherheitseinrede des § 1052 zweiter Satz werden nicht genannt. Eine berechtigte Weigerung ist im Feld nicht
   ausgeschlossen: „unberechtigt“ ergänzen.
6. **Klasse 3, Diagramm (`ablaufDiagramm`, Knoten `fruchtlos`).** „Rücktritt, wenn entgeltlich, angemessen und angedroht“ lässt die nun
   verlangte Vertragstreue aus; der Docstring weist darauf hin, der veröffentlichte Knoten nicht.
7. **Klasse 4, Kopf `## Rechtsprechung`.** „Das Modul rechnet nur den Ablauf nach dem Wortlaut“ gilt seit dem Weg ohne Nachfrist nicht mehr.
8. **Klasse 4, Formulierungen.** Docstring von `Lage.ruecktrittsvoraussetzungen`: Bei `nein` fehlt die Vertragstreue in der Aufzählung.
   „Verweigerung wirkt sofort“ im Kopf sagt mehr als der Satz (Voraussetzungen erfüllt, nicht Vertrag aufgelöst).

## Nachgelesen

§ 921 betrifft nur die Folgen des Rücktritts (ohne Wirkung auf die Voraussetzungen, richtig eingeordnet). § 920 und § 1052 siehe Fund 5.
Frage und Befunde zur Verweigerung nennen ihre Annahmen; die Lesart „etwas erbracht: höchstens offen“ ist als Anwendung markiert.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Beisätze T4 und T6 zu RS0016326 im Docstring von `Lage.glaeubigerVertragstreu` und im Kopf genannt. |
| 2 | Begründung in `Lage.ohneNachfrist` auf die nachgeholte ordnungsgemäße Leistung eingeschränkt; `erbracht` meint die vollständige Leistung; mangelhafte Versuche unter „Nicht modelliert“. |
| 3 | Docstring von `Lage.ruecktrittsvoraussetzungen`: Stichtag ist der Tag der Erklärung. |
| 4 | Zweiter Eintrag unter `## Spannungen` (RS0018395), nicht modelliert. |
| 5 | § 920, § 1052 Satz 2 unter „Nicht modelliert“; `erfuellungVerweigert` meint die unberechtigte Weigerung. |
| 6 | Unverändert: der Docstring von `ablaufDiagramm` sagt, dass das Diagramm die Vertragstreue nicht zeigt; der Knotentext bleibt, die Grafik ist nicht neu gezeichnet. |
| 7 | Einleitung von `## Rechtsprechung` geändert. |
| 8 | Docstring ergänzt, Befundtitel geändert. |
