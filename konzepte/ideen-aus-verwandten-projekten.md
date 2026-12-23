# Ideen aus verwandten Projekten

Arbeitsnotiz vom Dezember 2026, bis 23. 12. 2026 Teil der Seite „Verwandte Projekte“. Einiges davon ist inzwischen umgesetzt (Mutationstests,
öffentliche Korrekturen, Stand je Paragraph).

## Was wir übersehen

Die drei Projekte zeigen vier blinde Flecken dieses Projekts.

1. **Wir prüfen den Gesetzestext selbst nicht.** Die Module nehmen an, dass der Text in sich stimmig ist, und
   modellieren, was er sagt. Verweise ins Leere und Redaktionsversehen fallen nur auf, wenn ein Agent zufällig
   darüber stolpert (§ 19 Abs 2 Z 4 EPG, das Redaktionsversehen im WTBG in AP 148g). Die Lean-Dateien zitieren über
   4 000 verschiedene Bestimmungen; ob jede davon am Stichtag existiert und gilt, prüft kein Werkzeug. stand.json
   verfolgt nur die Fassungen mit Dokumentnummer.
2. **Unsere Prüfung ist nicht unabhängig.** Italien räumt ein, dass zwei Lesungen desselben Agenten nur begrenzt
   unabhängig sind. Für die Reviews hier gilt Ähnliches: Ein Sprachmodell liest Code und Text, den ein Sprachmodell
   geschrieben hat, und kennt dabei die Lesart des Modells. Kanada trennt Erzeuger, Prüfer und Richter, und der Prüfer
   schreibt eigenen Code, ohne den des Erzeugers zu benutzen. Übertragen hieße das: Ein zweiter Agent rechnet eine
   Bestimmung nur aus dem Wortlaut nach, ohne das Modul zu sehen, und beide Fassungen werden an vielen Eingaben
   verglichen. Jede Abweichung ist entweder ein Fehler oder eine Lesart, die das Modul ausweisen muss.
3. **Wir kennen unsere eigene Fehlerquote nicht.** Die Reviews finden Fehler, aber niemand weiß, wie viele sie
   übersehen. Kanada misst seine Quote an Zufallsstichproben und veröffentlicht sie. Hier ginge das mit einer
   Zufallsstichprobe aus Sätzen, Befunden und Antworten auf Fragen, die gegen das RIS nachgeprüft wird.
4. **Wir wissen nicht, ob die Sätze die Modelle festnageln.** Die USA testen den Bau selbst, unter anderem mit
   veränderten Beweisen. Das Gegenstück hier wären Mutationstests: einen Betrag, eine Frist oder einen Vergleich im
   Modell verändern (25 % statt 20 %, 15 statt 14 Tage, kleiner statt kleiner-gleich) und prüfen, ob dann ein Satz,
   ein Fall oder eine Frage fehlschlägt. Überlebt eine Mutation, ist diese Stelle des Modells durch nichts geprüft. Indien (leanvidhan) hat das für seine Änderungsgeschichte
getan: Jede der 710 Änderungen wurde absichtlich verfälscht, und Lean musste das Ergebnis zurückweisen.

## Was wir mitnehmen können

Nach Nutzen geordnet.

1. **Verweisprüfung über das ganze Bundesrecht und Landesrecht.** Das RIS liefert das konsolidierte Recht je
   Paragraph, mit Inkrafttreten und Außerkrafttreten; tools/ris.py kann es schon abfragen. Damit lassen sich prüfen:
   Verweise auf aufgehobene oder nicht vorhandene Bestimmungen, Verweise, die mit einem schon kundgemachten
   Außerkrafttreten brechen werden, doppelte Nummern, wiederholte Wörter, unmögliche Daten. Ein Beispiel hat das
   Formalisieren schon zutage gebracht: § 19 Abs 2 Z 4 EPG verweist noch auf die gestrichene Z 3 des § 5 Abs 1 (siehe
   [Befunde](befunde.md)). Das Beispiel zeigt auch die Grenze einer reinen Strukturprüfung: Für Partnerschaften, die
   vor dem 1. August 2025 begründet wurden, gilt nach § 45 Abs 5 Z 2 die alte Fassung mit Z 3 weiter, und der Verweis
   trifft sein Ziel. Ins Leere geht er nur für Partnerschaften, die seither begründet wurden. Eine Prüfung, die nur
   die geltende Fassung kennt, meldet ihn ohne diese Einschränkung; Übergangsrecht sieht sie nicht. Die Funde einer
   solchen Prüfung sind deshalb Kandidaten, die erst am Übergangsrecht gemessen werden. Anders als in Kanada sind die Verweise im RIS nicht ausgezeichnet; sie müssen aus dem Text
   gelesen werden wie in Italien und in der kanadischen Prüfung des Fließtexts („§ 5 Abs 1 Z 3 des …“, „dieses
   Bundesgesetzes“, „der vorstehende Absatz“). **Technischer Hinweis für die Umsetzung (Anregung aus lean-hungarian-law, HuLaw/Basic.lean):**
   Dort existiert neben der Array-Prüfung auch refOkAt, das jedes Gesetz als Indexfunktion abbildet (String → Nat → Option String),
   um das Ausrollen unbeteiligter Bestimmungen zu vermeiden (eine Messung an großen RIS-Beständen steht noch aus). Eine erste
   Vorarbeit mit ehrlichem Ergebnistyp und Brücke zu `Grundlagen.Befund.VerweisInsLeere` samt EPG-Übergangsrechts-Beispiel steht
   in `Grundlagen.Verweispruefung`. Die RIS-weite Prüfung selbst wäre ein eigenes Arbeitspaket, getrennt von den Modulen, mit einem
   Ergebnis als Liste und je Fehler einem Satz.
2. **Präzision messen und ausweisen.** Für jede maschinelle Prüfung eine geschichtete Zufallsstichprobe mit festem
   Startwert, von Hand beurteilt, Urteile mit Begründung im Repo; erst ab einer gesetzten Schwelle wird eine Klasse
   veröffentlicht. Einstufung „sicher“ und „wahrscheinlich“ wie in Italien. Gilt vor allem für Punkt 1, aber auch für
   tools/zitate.py (wie oft ist eine Meldung ein Fehlalarm?).
3. **Entwürfe vor dem Beschluss prüfen.** Kanada hat einen Gesetzentwurf geprüft, bevor er beschlossen war. Hier
   gibt es dafür schon die Grundlage: Änderungstests (Aenderungen.lean) und tools/ris.py aenderungen für kundgemachte
   Novellen. Der nächste Schritt wäre ein Ministerialentwurf in Begutachtung: Novellierungsanordnungen auf die
   betroffenen Module anwenden und zeigen, welche Sätze sich ändern, welche Verweise ins Leere gehen und welche Fälle
   anders ausgehen. Das passt zur Entschließung des Nationalrates zu Law as Code vom 15. 10. 2026 und wäre eine
   Stellungnahme mit bewiesenen Befunden. Indien (leanvidhan) hat vier Gesetzentwürfe als Lean-Dateien und eine Sprache,
   mit der man einen Entwurf gegen 39 Tests der Verfassung laufen lässt; das ist das nächste Vorbild neben Kanada.
4. **Abdeckung je Paragraph beweisen.** In den USA zeigt ein Satz je Paragraph, dass jeder Unterabsatz mit eigenem
   Text entweder modelliert oder ausdrücklich als „nicht gelesen“ markiert ist. Hier steht die Abdeckung in Prosa
   (Dateikopf, „Offen:“ in PLAN.md, Karte). Eine maschinell geprüfte Liste je Modul (Absatz, Ziffer: modelliert,
   bewusst ausgelassen, offen) würde die Karte genauer und die Lücken ehrlich machen.
5. **Art des Befunds als zweite Achse.** Die fünf Familien der USA (Verweis, Nummerierung, Wortlaut, Logik,
   überholt) passen gut zu dem, was hier unter Befunde steht, das bisher nur nach Themen geordnet ist. Eine Art je
   Befund (etwa Verweis ins Leere, Redaktionsversehen, Widerspruch, Lücke, unerfüllbare Bedingung, überholt) macht
   sie international vergleichbar. Die Spannungen haben schon Arten.
6. **Korrekturen öffentlich nebeneinander stellen (umgesetzt).** Die Reviews hier halten fest, was korrigiert wurde.
   Eine kurze öffentliche Liste „alt neben neu“ samt Abgrenzung gegen Hinweise, die kein Modellfehler waren (wie in Kanada
   und Ungarn), steht jetzt in [CORRECTIONS.md](https://github.com/haraldschilly/austrian-law-lean/blob/main/CORRECTIONS.md).

Nicht übernehmen sollten wir: Inhaltsfehler aus einer einzigen Lesung durch ein Sprachmodell als Zählung zu
veröffentlichen, und Hochrechnungen aus Doppellesungen desselben Agenten. Beides steht im Widerspruch zur Regel hier,
dass jede Aussage am Wortlaut oder an einer Entscheidung belegt ist.
