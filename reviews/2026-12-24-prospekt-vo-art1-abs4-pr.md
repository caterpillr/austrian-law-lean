# Semantische Gegenprüfung: Prospekt-VO Art 1 Abs 4 (`KMG/ProspektVO.lean`, `KMG/Prospektpflicht.lean`)

Stand 24. 12. 2026. Geprüft gegen den konsolidierten Verordnungstext (Fassung 5. 6. 2026) und Art 4 der Verordnung (EU) 2024/2809. Nichts gebaut, kein RIS.

## Ergebnis

Die Tatbestände der lit. a bis k, die Grenzwerte (weniger als 30 %, 18 Monate, weniger als 150 und 150 000 000 Euro, ab 100 000 Euro, lit. k „nicht übersteigt“), Abs 6a und 6b und der Stichtag 4. 12. 2024 stimmen mit dem Text überein. Die beiden neuen Fragen sind richtig beantwortet. Die Hypothesen der Sätze sind erfüllbar. Ein sachlicher Fund betrifft die Kombination der Ausnahmen, der Rest die Prosa.

## Klasse 2

**F1. Kombination der Ausnahmen (Abs 6) fehlt, das Modell kommt zu „Pflicht“.** `ProspektVO.Weitere.tatfrage` (Docstring: „die Ausnahmen können kombiniert werden, eine genügt“), `Prospektpflicht.befreiungNachVOTatfrage`, `tatfrage_nein_gdw`, `anlageD_nur_bei_verneinung`.
Abs 6 sagt mehr als „eine genügt“: Verschiedene Teile eines Angebots dürfen unter verschiedene Buchstaben fallen. Jeder Test im Modell verlangt aber, dass ein Buchstabe das ganze Angebot deckt.
Gegenbeispiel: 8 Millionen Euro Aktien an 300 nicht qualifizierte Personen je Staat. 200 sind Beschäftigte und bekommen das Dokument (lit. i), 100 sind Außenstehende mit kleinen Beträgen (lit. b, weniger als 150). Die Verordnung befreit die Kombination. Im Modell ist `z5` falsch (300), `z2` falsch, und wer je Buchstabe fragt, ob das Angebot darunter fällt, verneint alle. Die Tatfrage ist dann `nein`, das Ergebnis `prospektAnlageD`. Dasselbe gilt für lit. b zusammen mit lit. d.
Umgekehrt verlangen die Eingaben von `litI`, `litH` und anderen nicht, dass das ganze Angebot erfasst ist. Ein teilweises Mitarbeiterangebot kann so das ganze Angebot befreien.
Vorschlag: eine Eingabe für die Kombination (Voreinstellung offen) oder mindestens unter „Nicht modelliert“ und in den Docstrings festhalten, dass jeder Wert das ganze Angebot meint und eine Kombination nicht gerechnet wird; die Umschreibung „eine genügt“ berichtigen.

**F2. Befund widerspricht dem Code.** `Prospektpflicht.lean`, Kopf, Befund „Tatfrage und Rechtsfrage sind getrennt“: „Steht keine Befreiung fest oder verneint der Aufrufer die Rechtsfrage, ist das Ergebnis `prospektAnlageD`, auch wenn der andere Teil offen ist.“ Seit der Änderung ist das falsch: Bei acht Millionen Euro, 300 Personen und `weitere` offen steht keine Befreiung fest, das Ergebnis ist aber `anlageDVorbehaltlichVO` (so auch im Beispiel zu `tatfrage_grenzfaelle` und in `frage_prospekt_zwei_millionen`). Richtig: „Ist eine Befreiung ausgeschlossen (Tatfrage `nein`) oder …“. Dieselbe Formulierung „Steht keine Befreiung fest (Tatfrage `nein`)“ steht im Docstring von `prospektpflichtWertpapierMitVO`.

## Klasse 3

**F3.** `site/befunde.md`, Kapitalmarkt: „dass der vereinfachte Prospekt feststeht, verlangt, dass sie verneint sind (`anlageD_nur_bei_verneinung`)“. Der Satz hat die Hypothese `w ≠ .nein`. Mit verneinter Rechtsfrage steht `prospektAnlageD` ohne jede Verneinung fest (`mitVO_nein_wie_bisher`). Ergänzen: „solange die Rechtsfrage nicht verneint ist“.

**F4. Entfaltende Sätze als Befund.** `weitere_nein_gdw`, `weitere_ja_gdw`, `litJ_genau_150_mio_nein`, `litDb_grenze`, `litDb_ab_18`, `litF_nur_dividendenwerte`, `litG_nur_dividendenwerte` entfalten nur die Definition. Ausgewiesen ist nur `weitere_vor_fassung_offen`, die anderen stehen in „Befunde“ und in der Modultabelle, `weitere_nein_gdw` auch in `site/befunde.md`. Im Docstring als ausgewiesen kennzeichnen und nicht als Schlüsselsatz führen. Die Überschrift „Ein einziger verneinter Buchstabe reicht nicht“ beschreibt nur das Kleene-„oder“.

## Klasse 4

**F5.** `CORRECTIONS.md`, neue Zeile, „Vorher“: „lag keine der lit. a und b vor, hieß es ‚nein‘“. Mit Mindestbetrag oder Mindeststückelung (lit. c, d) hieß es vorher `offen`. Richtig: „lag keine der lit. a bis d vor“.

**F6.** `mitVO_kein_tatbestand_schlaegt_offen`, Docstring: „Steht nach den Feldern von `Angebot` keine Befreiung … fest (Tatfrage `nein`)“. `nein` folgt nicht aus den Feldern allein, es braucht zusätzlich `weitere = .nein` (`tatfrage_nein_gdw`).

**F7.** `mitVO_offen_nie_pflicht`, Docstring: „es ist `anlageDVorbehaltlichVO`, wenn …“. Bewiesen sind nur die beiden Ungleichungen.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | Neue Eingabe `kombination` in `Weitere` (Voreinstellung offen, Abs 6); `tatfrage` `nein` braucht auch ihre Verneinung. Jeder Wert heißt jetzt: der Tatbestand deckt das ganze Angebot (Lesart im Kopf, Beispiel). |
| F2 | Befund und Docstring in `KMG/Prospektpflicht.lean` berichtigt. |
| F3 | Satz in `site/befunde.md` auf die nicht verneinte Rechtsfrage eingeschränkt. |
| F4 | Die Grenzsätze sind als ausgewiesen gekennzeichnet; Schlüsselsätze sind `weitere_nein_gdw`, `weitere_ja_gdw`, `litDa_weniger_bleibt`. |
| F5 bis F7 | `CORRECTIONS.md` und die beiden Docstrings berichtigt. |

