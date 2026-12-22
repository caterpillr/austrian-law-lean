# Review: VOG § 10 (36./37. Monat) und KlGG § 11a Abs 3 (Beginn im Vorjahr)

Grundlage: Diff, § 10 VOG (`NOR40218028`), § 11a KlGG (`NOR40021790`), § 16 Abs 22 Satz 2 VOG nur nach dem Zitat im
Modulkopf. Kein RIS- oder Webabruf, kein Build (die Beweise sind hier nicht geprüft). Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klassen 1 und 2. Die geänderten Definitionen passen zum Wortlaut:

* `fristwahrung`: Ereignis im Monat e; bis e+35 `ja`, e+36 und e+37 `offen`, ab e+38 `nein`. Unter der ausgewiesenen
  Annahme, dass `monatAntrag` der für die Frist zählende Monat ist, stimmt das für Abs 1 Satz 1 und Abs 1a.
* `beginn`, `beginnAbs1`, `abs1aErfuellt`: Bei offener Frist steht das Ergebnis nur fest, wenn beide Wege gleich
  ausgehen; Abs 1a offen bei Handlung vor 2020 gibt `fristOffen`, wie beschrieben.
* `vorausschauRechtzeitigW`: Beginn vor dem 1. Jänner des Jahres `offen`, sonst wie zuvor. „spätestens vor Ablauf“
  nennt nur eine Obergrenze, `nein` wäre ein Umkehrschluss.
* Hypothesen der geänderten Sätze (`< e+36`, `e+37 <`) sind erfüllbar. In `Fragen/`, `Faelle/` und `site/` wurde kein
  Satz gefunden, der den neuen Ergebnissen widerspricht (die Beispiele liegen bei Monat 9, 40 und 48).
* Die zwei Zeilen in `CORRECTIONS.md` geben alt und neu richtig wieder; der Stand im Arbeitsbaum hat keine
  Konfliktmarken (die vorgelegte Diff-Datei enthält in diesem Abschnitt noch welche).

## Klasse 3

1. `VOG/AntragAllaussagen.lean`, Befund „Vollständige Fallunterscheidung“: Die Prosa sagt, wann `fristOffen` herauskommt
   (36./37. Monat und beide Wege verschieden). `beginn_fallunterscheidung` beweist im siebten Zweig nur „Monat der
   Voraussetzungen oder `fristOffen`“. Die Aussage trifft nach der Definition zu, ist aber nicht für alle Eingaben
   bewiesen. Vorschlag: Satz `fristOffen_gdw`, oder den Halbsatz als Beschreibung der Definition kennzeichnen.

## Klasse 4

2. `site/befunde.md`, Punkt „VOG § 10“: „genau bei verspätetem Antrag wenn Abs 1a sicher nicht erfüllt ist“ ist
   sprachlich verrutscht; gemeint: „genau bei sicher verspätetem Antrag, wenn Abs 1a sicher nicht erfüllt ist, …“.
   Am Ende desselben Punkts fehlt, dass „36. oder 37. Monat“ bei Abs 1a ab dem Ende des Strafverfahrens zählt.
3. `VOG/Antrag.lean`, Befund „Verspätung kostet Rückwirkung“: „wer später beantragt“ gilt im Satz nur ab dem 38. Monat
   (`e + 37 < spaet`); „sicher später“ schreiben. Ebenso „zwei verspäteten“ bei `verspaetet_beginn_monoton`.
4. `VOG/AntragAllaussagen.lean`: „der siebte … überschneidet sich mit dem der sicher gewahrten“; er überschneidet sich
   auch mit dem Zweig Abs 1a `ja` (bei offener Frist des Abs 1). „ab dem 38. nicht mehr“ zeigt `abs1a_grenze` nur für
   den 38. Monat (folgt aus der Definition).
5. `KlGG/Pachtzins.lean`, `vorausschau_frueher_beginn`: Der Docstring nennt die Bool-Sicht auch für den 31. Dezember
   2025 und den 1. Jänner 2027; `vorausschauRechtzeitig` ist für diese zwei Tage nicht im Satz. Zwei Konjunkte
   ergänzen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (Prosa zu `fristOffen`) | Prosa in `VOG/AntragAllaussagen.lean` auf das Bewiesene gekürzt; wann welcher Ausgang kommt, wird der Definition zugeschrieben. |
| 2 (`site/befunde.md`) | Satz berichtigt; bei Abs 1a die Zählung ab Ende des Strafverfahrens genannt. |
| 3 („später beantragt“) | „sicher zu spät (ab dem 38. Monat)“ in `VOG/Antrag.lean` und bei `verspaetet_beginn_monoton`. |
| 4 (Überschneidung, 38. Monat) | Zweig Abs 1a `ja` genannt; „im 38. nicht mehr“. |
| 5 (Bool-Sicht im Docstring) | Die beiden Tage stehen jetzt in `vorausschau_frueher_beginn`. |

## Nachtrag bei der Endprüfung (22. 12. 2026)

**Der KlGG-Teil ist nicht übernommen.** `reviews/2026-12-22-klgg-bpgg-ktnshg-allaussagen-review.md` (Punkt 4a) und
`reviews/2026-12-17-pr1161-review.md` (Befund 7) haben die Frage schon entschieden: „spätestens“ nennt nur eine Obergrenze, ein
Beginn im Vorjahr bleibt `ja` (als Lesart ausgewiesen). Dieser Bericht hatte die beiden Reviews nicht herangezogen.
`KlGG/Pachtzins.lean` bleibt unverändert, die Zeile dazu in `CORRECTIONS.md` entfällt; was oben zu § 11a KlGG steht, betrifft
nur den verworfenen Entwurf. Der VOG-Teil bleibt, wie er oben geprüft ist.
