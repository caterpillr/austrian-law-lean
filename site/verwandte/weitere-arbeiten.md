# Weitere verwandte Arbeiten: Catala, L4, Schweiz und andere

[← Verwandte Projekte](verwandte.md)

Projekte und Arbeiten, die Recht formalisieren, aber keine Rechtsordnung eines Landes in Lean abbilden: eigene Sprachen (Catala, L4),
eine Fehlersuche in den Sprachfassungen des Schweizer Bundesrechts, Vorarbeiten und Arbeiten aus Österreich. Die Projekte, die
Recht in Lean schreiben, stehen unter [Weitere Projekte in Lean](lean-projekte.md).

- [Catala](https://github.com/catalalang/catala): Programmiersprache für Gesetze, u. a. im französischen Steuer- und
  Sozialrecht. Näher an diesem Projekt als die drei Projekte für [USA, Kanada und Italien](usa-kanada-italien.md): Semantik statt Struktur, aber ohne Beweise.
- [L4 (Legalese)](https://legalese.com/l4), [Referenz](https://legalese.com/l4/reference): eine eigene Sprache für Verträge und
  Regeln, gedacht für Juristinnen und Juristen ohne Programmierkenntnisse (Apache-2.0, Stand 11. 12. 2026). Laut Referenz gibt es
  Typen und Regeln in klassischer Logik (`DECIDE … MEANS … UNLESS`), Pflichten und Rechte mit Fristen und Folgen
  (`PARTY … MUST/MAY/SHANT … WITHIN … HENCE/LEST`, Endzustände erfüllt oder verletzt, `#TRACE` über eine Ereignisliste),
  Direktiven (`#EVAL`, `#CHECK`, `#ASSERT`), Bibliotheken für Datum, Währung und Verträge sowie Werkzeuge (Web-IDE, VS Code,
  Bereitstellung als API oder MCP-Server, eine KI, die Prosa in L4 übersetzt). Gelesen wurden die Referenzseiten (als
  Zusammenfassung abgerufen) und die Anleitung [Proving assertions](https://legalese.com/l4/tutorials/getting-started/proving-assertions),
  nicht der Quellcode. **Beweisen:** `l4 prove` übergibt jede `#ASSERT` an einen SMT-Solver (z3, bei Zeitüberschreitung cvc5) und
  prüft sie „at every input there is“; bei einer Widerlegung gibt es ein Gegenbeispiel, das der Auswerter bestätigt, bei einem
  Beweis läuft der Auswerter an bis zu 64 Stichproben mit („the solver's answer … proves“). Im Umfang sind Wahrheitswerte, Zahlen (exakt),
  Records, Auswahltypen und Fallunterscheidungen; **nicht** unterstützt sind Datumsangaben, Listen, Text, Rekursion und die
  Pflichten-Schicht (Ergebnis „undecided, out of fragment“). Wertungen und Ermessen sind auf den gelesenen Seiten nicht behandelt,
  kodierte Gesetze und der Sprachraum stehen dort nicht.
  **Unterschied:** L4 ist eine eigene Sprache, deren Aussagen ein Solver automatisch prüft; das ist für Juristen bequem, weil kein
  Beweis geschrieben werden muss. Dieses Projekt schreibt in Lean 4 und lässt den Kernel prüfen: Das Ergebnis hängt an einer
  kleinen, unabhängig geprüften Basis statt am Solver, und es reicht über das Fragment hinaus (Daten und Fristen, Listen,
  Rekursion, Induktion). Dafür schreibt hier ein Agent oder Mensch den Beweis; Lean hat Automatik (decide, omega), aber keine
  vollautomatische Prüfung wie ein SMT-Solver. Dreiwertigkeit (ja, nein, offen) für Wertungen und Normtexte und Rechtssätze aus
  dem RIS kommen nur hier vor. Eine eigene, lesbare Syntax hilft, wo Menschen die Regeln schreiben; hier schreibt eine KI den
  Lean-Code, und Lean lässt sich in der Sprache selbst erweitern, eine feste Sprache nicht. **Anregung:** Die Pflichten-Schablone
  (Partei, Handlung, Frist, Folge, Ausgang erfüllt, verletzt oder offen) bauen wir in Lean selbst, mit Beweisen über Eindeutigkeit
  und Monotonie; ein Diagramm-Export (DOT) der Zustände und Fristen ist umgesetzt (Seite [Abläufe als Diagramme](dot.md), mit Beispielen zu § 918 ABGB, § 3 KSchG und der Eingriffsprüfung). Der Solver-Ansatz zeigt, was wir
  zusätzlich brauchen könnten: Gegenbeispiele für falsche Aussagen (in Lean etwa durch Prüfen über endliche Bereiche mit decide).
- Schweiz, Fehler im Bundesrecht: [Finding errors in Swiss federal law with Lean and AI](https://pascalbirchler.com/errors-in-swiss-federal-law/)
  (Pascal Birchler, 11. 12. 2026; Code: [swissspidy/lean-ch-law](https://github.com/swissspidy/lean-ch-law), Apache-2.0, Befunde auf
  [swissspidy.github.io/lean-ch-law](https://swissspidy.github.io/lean-ch-law/)). Gelesen wurde der Bericht, nicht der Code. Laut Bericht lädt
  das Projekt die über 2 000 geltenden Bundeserlasse (und über 200 künftige Fassungen) als XML von Fedlex in allen drei Amtssprachen,
  zieht über 52 000 Querverweise und prüft mit Lean den Verweisgraphen (kaputte Verweise, Nummerierungslücken); Skripte suchen
  dazu Abweichungen zwischen den Sprachfassungen bei Beträgen, Fristen, Verneinungen, „und“ gegen „oder“ und Strafen, und ein
  KI-Reviewer bewertet jeden nicht redaktionellen Fund einzeln gegen alle drei Fassungen. Ergebnis: 690 Befunde, davon 365 echte
  Fehler und 51 substanzielle (etwa: im Militärstrafgesetz „mindestens ein Jahr“ in der deutschen und französischen, „bis zu
  drei Jahren“ in der italienischen Fassung), dazu 36 Fehler in noch nicht geltenden Konsolidierungen; von 100 zufällig gewählten
  bestätigten Befunden hielten bei einer blinden Zweitbewertung 97 stand. Die substanziellen Befunde wurden laut Bericht der
  Bundeskanzlei gemeldet. Der Autor betont, das Schweizer Recht sei nicht „kaputt“ und die Befunde seien keine Rechtsberatung.
  **Unterschied:** Das Projekt sucht Fehler im Gesetzestext selbst, über die drei Sprachfassungen hinweg; wir modellieren den Inhalt
  einzelner Bestimmungen und bemerken Fehler im Gesetz nur nebenbei (Seite „Fehler“, AP 207). Da Österreich nur eine
  verbindliche Sprachfassung hat, fällt dieser Vergleich weg; übertragbar sind das Vorgehen (Befunde einzeln von einem zweiten
  Prüfer bewerten, Stichprobe blind neu bewerten und die Quote nennen) und die Meldung der Funde an die zuständige Stelle.
- [lexifina/global-law](https://github.com/lexifina/global-law): Dach der US-Arbeit, mit einem Lean-Modell für
  Gesetzesänderungen über die Zeit und Beweisen zu toten Verweisen.
- Im Paper zitiert, ohne eigenes Repository: das britische Staatsangehörigkeitsgesetz als Logikprogramm (Sergot u. a.,
  1986), Catala (Merigoux, Chataing, Protzenko, ICFP 2021) und Arbeiten zu Argumentationsschemata der Auslegung (Sartor
  u. a., JURIX 2014).
- Österreich, aus der Verwaltung und der Forschung: ein Prototyp des Bundesministeriums für Finanzen,
  [Grants4Companies (arXiv 2406.15293)](https://arxiv.org/html/2406.15293v1), der aus formalisierten Bedingungen von
  Förderungen die passenden für ein Unternehmen ermittelt (Common Lisp und Scryer Prolog, kein Lean), und ein
  [digitaler Zwilling des oö. Tourismusabgabe-Gesetzes der JKU Linz (CEUR-WS, PDF)](https://ceur-ws.org/Vol-4064/SEMDEV-paper5.pdf).

[← Verwandte Projekte](verwandte.md)
