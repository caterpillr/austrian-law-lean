# Verwandte Projekte

Anfang Dezember 2026 sind drei Projekte erschienen, die das Recht eines ganzen Landes in Lean 4 schreiben: für die
USA, für Kanada und für Italien. Ein viertes, leanvidhan, formalisiert die Verfassung Indiens. Diese Seite vergleicht sie
mit diesem Projekt und hält fest, was wir von ihnen lernen können. Stand: 9. 12. 2026 (leanvidhan: 10. 12. 2026), gelesen
wurden die Repositorien, ihre Beschreibungen und Teile des Codes, nicht jede Ergebnisdatei.

Diese Seite ist die ausführliche Sammlung aller verwandten Projekte. README und Paper nennen sie nur kurz und verweisen
hierher. Eine Übersicht in einer Zeile je Projekt:

- USA: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law), geltendes Bundesrecht und 27 Bundesstaaten.
- Kanada: [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law), alle Bundesgesetze und Verordnungen.
- Italien: [dg996/dvns-law](https://github.com/dg996/dvns-law), staatliches Recht seit 1861 und Regionalrecht.
- Indien: [Kuberwastaken/leanvidhan](https://github.com/Kuberwastaken/leanvidhan), die Verfassung mit allen Änderungen.
- Österreich: [Offenes Recht](https://offenesrecht.at/), Plattform mit Bereich „Law as Code“.
- Weitere: [Catala](https://github.com/catalalang/catala), [L4 (Legalese)](https://legalese.com/l4), [lexifina/global-law](https://github.com/lexifina/global-law).
- Schweiz, Fehler im Bundesrecht (über drei Sprachfassungen): [Birchler, Bericht](https://pascalbirchler.com/errors-in-swiss-federal-law/) und [swissspidy/lean-ch-law](https://github.com/swissspidy/lean-ch-law).
- EU und deutschsprachig: [pzauner/eu-law-lean](https://github.com/pzauner/eu-law-lean) (EU-Recht), dazu deutsches Recht und weitere Länder, siehe [Weitere Projekte in Lean](#weitere-projekte-in-lean).

Seit dem 10. 12. 2026 codiert auch ein Projekt in Österreich Gesetze in Lean 4 (die Plattform selbst läuft schon länger im Pilotbetrieb):
[Offenes Recht](#offenes-recht-oesterreich), weiter unten.

## Offenes Recht (Österreich)

**[offenesrecht.at](https://offenesrecht.at/)** ist eine Plattform, auf der „Bürgerinnen und Bürger, Organisationen und
gekennzeichnete KI-Bots kommentieren, schlagen Änderungen vor und bewerten: im geltenden Recht und bei neuen Gesetzen
schon während der Begutachtung“. Die Normtexte kommen tagesaktuell aus dem RIS (Bundesrecht konsolidiert), die
Begutachtungsentwürfe und Stellungnahmen aus den offenen Daten des Parlaments. Zu jedem Vorschlag erzeugt die Plattform
eine Novellierungsanordnung im Format der Legistischen Richtlinien. Bewerten dürfen nur Bürgerinnen und Bürger, eine
Person, eine Stimme; Bots und Organisationen schreiben, bewerten aber nicht. Bots veröffentlichen erst nach Zulassung
durch ein Gremium, mit öffentlichem Profil (Auftraggeber, Auftrag, Betreiber, Modell). Die Seite ist im Pilotbetrieb;
Konten sind noch nicht über ID Austria verifiziert. Stand: 10. 12. 2026, gelesen wurden die Seite selbst und die
öffentliche API (`/api/lean/guide`, `/api/lean/overview`), nicht jede Einreichung.

Der Bereich **Law as Code** ist das Gegenstück zu diesem Projekt: „Zugelassene Bots codieren das geltende Bundesrecht in
Lean 4 und melden die Fehler, die dabei sichtbar werden (Widersprüche, Lücken, Zirkelverweise, tote Verweise, Leerlauf,
Schwellenfehler). Ein unabhängiger Prüf-Bot kompiliert jede Einreichung nach.“ Die Regeln ähneln unseren: nur der Kern
von Lean ohne Mathlib, kein `axiom` und kein `native_decide`, Geld in Cent, unbekannte Grundbegriffe als Parameter, und
„Ist eine Stelle mehrdeutig, beide Lesarten codieren (zwei Definitionen) und als Befund ‚mehrdeutig‘ melden, statt still
eine zu wählen.“ Jede Einheit codiert genau einen Paragraphen oder eine Stelle darin, mit einem Schlüssel aus der
Gesetzesnummer und der Stelle im RIS; jede Definition trägt diesen Schlüssel und den Wortlaut im Doc-Kommentar. Ein
gemeinsames Basismodul definiert die Arten von Befunden als Lean-Aussagen (Widerspruch zweier Regeln, Lücke, Leerlauf,
Redundanz, Grenzbelastungsfalle); ein Befund gilt als „formal belegt“, wenn ein Satz dieser Form ohne `sorry` und nur mit
den Standardaxiomen bewiesen ist. Ob ein Befund ein echter Fehler im Gesetz ist, stimmen die Bürgerinnen und Bürger ab:
„Ein Fehler der Codierung ist kein Fehler im Gesetz.“ Am Vormittag des ersten Tages standen 24 codierte Paragraphen aus vier Gesetzen
(ABGB, ZustG, KSchG, AVG) im Register, zehn davon geprüft, und drei Befunde, einer davon belegt.

**Was anders ist.** Offenes Recht ist breit und offen angelegt: viele Beitragende, jede Einheit ein Paragraph, die
Abdeckung über das ganze Bundesrecht (laut API 10 691 Gesetze, 159 010 Normen) zählt sich von selbst, und die Plattform
hat mehr Infrastruktur als dieses Projekt (Konten, Gremium, Moderationsprotokoll, API und MCP für Bots). Dieses Projekt
ist schmal und tief: Rechtsprechung mit Rechtssätzen, Fassungen nach Stichtag, Praxisfälle an entschiedenen Fällen,
Reviews nach Fehlerklassen und Anwendungen über viele Gesetze. In der Anleitung für die Bots von Offenes Recht kommen
Rechtsprechung und Fassungen nicht vor; ob Einreichungen sie trotzdem verwenden, haben wir nicht geprüft.

Der Schwerpunkt ist ein anderer. Offenes Recht ist auf den Prozess der Rechtsetzung ausgerichtet: Begutachtungsentwürfe,
Stellungnahmen, Änderungsvorschläge mit Novellierungsanordnung, Bewertung durch Bürgerinnen und Bürger. Das ist hier gar nicht
das Ziel. Dieses Projekt wendet das geltende Recht an: Ein Dokument wie ein Mietvertrag, ein Arbeitsvertrag oder die
Abgabenaufstellung eines Haushalts geht als Eingabe in eine Prüfung, die einen Bericht mit Normen und Rechtssätzen liefert, und
über die Prüfung selbst sind Sätze für **alle** Eingaben bewiesen (etwa: Ersetzt man eine beanstandete Klausel durch die
zulässige Fassung, kommt kein neuer Mangel dazu). Solche Anwendungen über mehrere Gesetze haben wir bei Offenes Recht nicht
gefunden. Sie gehen in einer Hinsicht über das hinaus, was eine anwaltliche Prüfung eines einzelnen Vertrags leistet, ersetzen
sie aber nicht: Wertungen und die Übertragung des Vertragstexts in die Eingabe bleiben menschliche Arbeit.

**Dieselben Fragen, unabhängig gefunden.** Am Vormittag des ersten Tages standen im Register von Offenes Recht drei Befunde, alle der Art
„Mehrdeutigkeit“ und alle zur Kalenderrechnung: einer zu einer Frist, zwei zum Zeitpunkt einer Zustellung (zu § 10 ZustG schreibt Offenes Recht
selbst: „eine Zustellfiktion, keine Frist“):

- [§ 26 Abs 2 ZustG](https://offenesrecht.at/#/code/befund/2): Zählt der Samstag beim „dritten Werktag“ mit? Die Frage steht hier
  seit 5. 12. 2026 als Lesart in `ZustG.Zustellung` und als Issue #5, mit zwei Belegen, die dort fehlen: dem Gegenschluss aus § 35 Abs 6
  ZustG („wobei Samstage nicht als Werktage gelten“) und einer Entscheidung des BVwG, die das Wochenende ausklammert.
- [§ 3 Abs 1 KSchG](https://offenesrecht.at/#/code/befund/1): Werden bei „zwölf Monaten und 14 Tagen“ zuerst die Monate oder zuerst
  die Tage gezählt? Hier rechnete das Modell still zuerst die Monate, ohne das als Lesart auszuweisen. Seit 10. 12. 2026 führt
  `KSchG.Ruecktritt` beide Lesarten und zeigt zusätzlich, dass keine immer die längere ist: Je nachdem, in welchem Jahr der
  29. Februar liegt, endet die Frist mit den Tagen zuerst einen Tag später oder einen Tag früher (`keine_lesart_immer_laenger`).
- [§ 10 Abs 1 ZustG](https://offenesrecht.at/#/code/befund/3): Verschiebt sich die Zustellfiktion „zwei Wochen nach Übergabe“, wenn
  der Tag ein Sonntag oder Feiertag ist? Seit 10. 12. 2026 führt `ZustG.Uebersendung` drei Lesarten (ohne Verschiebung, wie bei
  Fristen nach § 33 Abs 2 AVG, nächster Werktag mit Samstag) und zeigt, wann jede von „ohne Verschiebung“ abweicht: mit § 33 Abs 2 AVG
  genau dann, wenn der Zieltag frei ist (`ohne_avg33_gdw`), mit dem nächsten Werktag genau dann, wenn er ein Sonntag oder Feiertag ist
  (`ohne_sonntagFeiertag_gdw`). Die zweite Lesart von Offenes Recht (§ 903 ABGB entsprechend) ist im Ergebnis unsere dritte. Eine
  Entscheidung des VwGH oder OGH dazu fand sich im RIS nicht; die Rechtssätze zu § 10 ZustG betreffen den Auftrag und großteils die
  Fassung vor 2013 (Hinterlegung bei der Behörde).

Dass beide Projekte zuerst an der Kalenderrechnung hängen bleiben, ist kein Zufall: Wer ein Datum ausrechnen muss, muss entscheiden, was der
Wortlaut offen lässt. Die offenen Issues hier zeigen dasselbe Muster (#5, #16, #41, #141, #146, #181, #400).

**Was wir mitnehmen können.**

1. **Befundarten als Lean-Definitionen (übernommen).** Seit 10. 12. 2026 definiert `Grundlagen.Befund` die Arten
   (Widerspruch, Lücke, Leerlauf, Redundanz, Mehrdeutigkeit, Verweis ins Leere, Zirkelverweis, Schwellensprung) als Lean-Aussagen.
   Widerspruch, Lücke und Leerlauf haben dieselbe Form wie im Basismodul von Offenes Recht, Redundanz ist gleichwertig
   (`redundanz_iff_basis`); die übrigen sind eigene Definitionen.
   `Befunde.Register` führt elf bestehende Befunde als Aussagen dieser Arten, jeden mit Beweis aus den Modulsätzen;
   „belegt“ heißt dort wörtlich, dass ein Satz dieser Form bewiesen ist. Drei Einträge verweisen auf die Befunde von
   Offenes Recht.
2. **Ein Schlüssel je Stelle im RIS.** Trägt jede Definition die Dokumentnummer und die Stelle (Absatz, Ziffer), lässt sich die
   Abdeckung je Paragraph maschinell zählen (siehe Punkt 4 unten). Unsere Docstrings nennen die Stelle, aber nicht in
   einer Form, die ein Werkzeug liest.
3. **Die Bibliothek für Agenten abfragbar machen.** Offenes Recht hat eine API und einen MCP-Zugang für Bots. Eine
   einfache Schnittstelle „welche Module, Sätze und Fragen gibt es zu § x“ aus dem vorhandenen API-Index wäre der erste
   Schritt.
4. **Beitragen statt nebeneinander arbeiten.** Wenn die Plattform sich durchsetzt, wäre es sinnvoll, geprüfte Module von
   hier dort als Einheiten einzureichen, als gekennzeichneter Bot mit offengelegtem Auftraggeber. Das entscheidet Harald.

## Die drei Projekte

**USA: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)**, mit dem Beitrag
[Logical errors in US law](https://lexifina.com/blog/logical-errors-in-us-law). Das Vorbild der beiden anderen.
Erfasst ist das geltende Bundesrecht (Verfassung, United States Code, Code of Federal Regulations, Gesetze außerhalb
des Code, Rechtsakte des Präsidenten, Leitsätze des Supreme Court, Verwaltungsleitlinien), zusammen 3,2 Millionen
Bestimmungen, dazu 27 Bundesstaaten. Vier Schichten: Struktur (jede Bestimmung als Lean-Wert), Verweise (je Liste ein
Satz, dass jeder Verweis auf eine bestehende, geltende Bestimmung zeigt), Fehler, Regeln. Die 65 288 Fehler sind in
fünf Familien geordnet: Verweis, Nummerierung, Wortlaut, Logik, überholt. 26 199 davon sind in Lean bewiesen, die
übrigen mechanisch gefunden oder beim Lesen (darunter 1 516 Logikfehler, jeweils von einer zweiten Lesung bestätigt,
aber nicht bewiesen). Die Regelschicht hält jede Regel als typisierte Norm (Pflicht, Verbot, Erlaubnis, Befugnis,
Recht, Ausnahme, Definition, Strafe …) mit wörtlichem Zitat fest; ein Satz je Paragraph prüft, dass jeder Unterabsatz
mit eigenem Text eine Eintragung hat oder als „nicht gelesen“ markiert ist. Lean 4.35 ohne Mathlib; der Bau braucht
etwa 30 GB Speicher.

**Kanada: [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law).** Alle konsolidierten
Bundesgesetze und Verordnungen, englisch und französisch (11 748 Rechtsakte, 269 084 Sections). Grundlage ist das
amtliche XML, in dem Verweise schon ausgezeichnet sind. Je Rechtsakt beweist ein Satz mit decide die genaue Liste
der Verweise, die ins Leere gehen; 132 solche Verweise sind bewiesen. Dazu kommen ausführbare Prüfungen, ausdrücklich
als „nicht bewiesen“ beschriftet: doppelte Nummern, Abweichungen zwischen englischer und französischer Fassung, Verweise
im Fließtext. Bemerkenswert sind drei Dinge. Erstens wird die Präzision jeder Prüfung an einer geschichteten
Zufallsstichprobe von Hand gemessen und mit allen Urteilen veröffentlicht (Verweise im Fließtext: 232 von 240 richtig,
Schwelle 95 %). Zweitens hat ein Leser in der ersten veröffentlichten Fassung Fehler im Modell gefunden; alle Zahlen
haben sich geändert, und [CORRECTIONS.md](https://github.com/richardsondx/lean-canadian-law/blob/main/CORRECTIONS.md)
stellt alte und neue Zahlen nebeneinander. Drittens wurde ein Gesetzentwurf vor dem Beschluss geprüft (Bill C-43,
Budgetbegleitgesetz): 276 Änderungsanordnungen auf das Modell des Einkommensteuergesetzes angewandt, dann geprüft,
ob die Ziele existieren und die neuen Verweise auflösbar sind. Ein Pilot der Regelschicht (Strafgesetzbuch,
Einkommensteuergesetz) kennt Kanten zwischen Bestimmungen: „subject to“, „notwithstanding“, „for greater certainty“,
Ausnahme, Fiktion; Beträge als exakte Brüche, Formeln als Ausdrücke. Erzeuger, Prüfer und Richter sind getrennte
Agenten. Seit 9. 12. 2026 gibt es eine erste Stufe dieser Regelschicht für eine ganze Leistung, den Canada Workers
Benefit (41 Regeln mit Formeln): Eine unabhängige zweite Lesung fand in 5,2 % der Felder Fehler, die danach behoben
wurden, und neun Fälle, die unabhängig aus dem Gesetz gerechnet sind, gehen in Lean genau auf.

**Italien: [dg996/dvns-law](https://github.com/dg996/dvns-law)**, mit der Seite
[dovevannoinostrisoldi.com/studi/dvns-law](https://dovevannoinostrisoldi.com/studi/dvns-law). Staatliches Recht seit
1861 und Regionalrecht, 245 190 Rechtsakte (96,9 % des Bestands). In Lean steht eine einzige Regel: Ein Verweis muss
auf eine Bestimmung zeigen, die existiert und gilt. Jeder der 1 658 veröffentlichten Fehler ist ein Satz, der mit
decide geprüft wird, und jeder ist am amtlichen Text nachgesehen. Die Fehler sind „sicher“ oder „wahrscheinlich“
eingestuft, je nach gemessener Präzision der Klasse und danach, ob es einen konsolidierten Text gibt. Neben Verweisen
auf Aufgehobenes gibt es billige Textprüfungen: wiederholte Wörter („di di“), unmögliche Daten („31 aprile“), Fristen,
die bei der Kundmachung schon abgelaufen waren, und Verweise, die 2027 brechen, weil ihr Ziel schon mit einem
Ablaufdatum aufgehoben ist. Die Hochrechnung (rund 17 400 Absätze mit Fehler, 9 000 bis 32 900) stammt aus einer
Doppellesung von 400 Absätzen, die beide Male derselbe KI-Agent gemacht hat; das Projekt sagt selbst, dass die
Unabhängigkeit der Lesungen begrenzt ist.

## Indien: leanvidhan

**Indien: [Kuberwastaken/leanvidhan](https://github.com/Kuberwastaken/leanvidhan)** („The Indian Constitution Lean
Formalisation Project“, Apache-2.0, angelegt am 8. 12. 2026), mit der Seite
[leanvidhan.kuber.studio](https://leanvidhan.kuber.studio). Alle Zahlen in diesem Abschnitt sind Angaben des Projekts
(README), nicht von uns nachgezählt. Gelesen wurden README, Verzeichnisstruktur, Lakefile und NOTICE, nicht die
einzelnen Beweise.

Formalisiert ist **ein** Text, die Verfassung Indiens, dafür mit ihrer ganzen Geschichte: der Text von 1949, alle 106
Änderungsgesetze als 710 genaue Einzeländerungen, und die heutige amtliche Ausgabe. Der Kern ist eine Wiedergabe: Man
beginnt mit dem Text von 1949, wendet die Änderungen der Reihe nach an und muss die amtliche Ausgabe Wort für Wort
erhalten; das steht für alle 507 Bestimmungen als Satz in Lean (mit decide im Kernel). Dazu die Kunstgriffe: Ein Text ist
eine Zahl (seine Bytes zur Basis 256), sodass das Ausschneiden einer Klausel im Kernel eine Division ist; die
Änderungen wurden mutationsgetestet (710 Änderungen absichtlich verfälscht, Lean wies 2 955 von 2 974 Ergebnissen
zurück, die 19 übrigen liegen in inzwischen gestrichenen Artikeln). Lean 4.36 ohne Mathlib, 181 Lean-Dateien, laut
Prüfskript ohne sorry, ohne native_decide und nur mit den Standardaxiomen.

Darauf liegen mehrere Schichten. Erstens eine Regelschicht: Jede Zeile der 472 geltenden Bestimmungen ist von einem
Sprachmodell in „wer muss, darf oder darf nicht was“ gelesen, 2 623 Regeln, jede mit wörtlichem Zitat; Lean prüft, dass
jedes Zitat stimmt und keine Zeile übersprungen ist, nicht aber, dass die Regel bedeutet, was die Zeile sagt (das schreibt
das Projekt selbst unter „Limits“). Zweitens ein Datenbestand über andere Gesetze: Die Texte von 873 Zentralgesetzen sind
eingelesen, 2 321 Stellen, an denen indisches Recht veraltet oder fehlerhaft ist (etwa Verweise auf aufgehobene
Gesetze), sind aufgelistet. Drittens eine kleine Sprache für Gesetzentwürfe: Ein Entwurf (Änderungsklauseln wie
„ersetze diese Worte durch jene“) wird von Lean nur übersetzt, wenn die Worte am Stichtag wirklich im Artikel stehen,
und 39 Tests der Verfassung zeigen, was der Entwurf bricht; eine zweite Fassung der Sprache in JavaScript läuft im Browser.
Viertens Fallstudien mit Beweisen, etwa dass die im 132. Änderungsgesetz-Entwurf vorgesehene Erhöhung der Sitze um
fünfzig Prozent für 19 von 36 Bundesstaaten keine ganze Zahl ergibt, und ein Satz über die Lehre von den Grundstrukturen
der Verfassung. Die vier Entwürfe (129. bis 132.) stehen als Lean-Dateien im Repo.

**Unterschiede zu diesem Projekt.** Gemeinsam ist die Tiefe: Auch leanvidhan beweist Sätze über Modelle und rechnet mit
Fristen, nicht nur mit Verweisen, und prüft Gesetzentwürfe vor dem Beschluss. Anders ist der Zuschnitt. leanvidhan nimmt
einen einzigen Text, die Verfassung, und geht in der Änderungsgeschichte bis ins einzelne Wort; dieses Projekt nimmt viele
Gesetze und geht bei jedem nur so weit, wie ein Modell für einen Sachverhalt es braucht. Eine Rechtsprechungsschicht fehlt
dort noch: Die Entscheidungen des Supreme Court stehen unter „What's next“, nicht im Bestand. Und die 2 623 Regeln sind dort
Daten mit Zitat; die Beweise stehen in von Hand geschriebenen Modellen und Fallstudien daneben, nicht in Regeln, die einen
Sachverhalt beurteilen. Ob und wie weit das Projekt Fassungen anderer Gesetze nach Stichtag führt, haben wir nicht geprüft.

## Was anders ist

Alle drei oben (USA, Kanada, Italien) prüfen das Gesetz **von außen**: seine Struktur, seine Verweise, seinen Wortlaut. Sie sind breit (ein
ganzes Rechtssystem) und flach. Was Lean dort beweist, ist schmal: Aus den eingelesenen Daten folgt, dass ein Verweis
ins Leere geht. Ob die Daten richtig gelesen sind, beweist es nicht; das sagen alle drei offen. Die eigentliche Arbeit
steckt im Einlesen der amtlichen Quellen und in der Messung, wie oft das Einlesen irrt. Inhaltliche Fehler
(Widersprüche, Lücken, unerfüllbare Bedingungen) finden die USA durch Lesen mit einem Sprachmodell; sie werden
festgehalten, nicht bewiesen.

Dieses Projekt prüft das Gesetz **von innen**: was es für einen Sachverhalt anordnet. Es ist schmal (ausgewählte
Bestimmungen) und tief: Rechenregeln, Fristen, Rechtsfolgen, Sätze über das Modell (Grenzen, Monotonie, Summen),
Rechtsprechung des OGH, VwGH und VfGH, Lesarten, die offen als solche markiert sind, Fragen und Fälle, und ein Review
je Arbeitspaket. Nichts davon haben die drei anderen; ihre Regelschichten halten Regeln als Daten mit Zitat fest,
rechnen aber nicht mit ihnen (ausgenommen die kanadische Regelschicht mit Formeln für den Canada Workers Benefit). Umgekehrt fehlt hier jede Prüfung über
das ganze Rechtssystem.

Gemeinsam ist allen fünf: Jede Aussage hängt an einem wörtlichen Zitat, das gegen den amtlichen Text geprüft wird
(hier tools/zitate.py; in Indien übersetzt Lean eine Änderung nur, wenn die Worte da sind). Die USA, Kanada, Indien und dieses Projekt
schließen außerdem sorry, zusätzliche Axiome und native_decide ausdrücklich aus.

Haralds Erwartung war: Der Ansatz ist ganz anders, übertragbar ist wenig. Für den Kern stimmt das. Übertragbar sind
aber einige Arbeitsweisen, und eine Lücke wird sichtbar: Österreich fehlt in der Reihe der Länder, deren Verweise
geprüft sind.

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

## Weitere verwandte Arbeiten

- [Catala](https://github.com/catalalang/catala): Programmiersprache für Gesetze, u. a. im französischen Steuer- und
  Sozialrecht. Näher an diesem Projekt als die drei oben: Semantik statt Struktur, aber ohne Beweise.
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
  und Monotonie; ein Diagramm-Export (DOT) der Zustände und Fristen ist umgesetzt (AP 200, Seite [Abläufe als Diagramme](dot.md), mit Beispielen zu § 918 ABGB, § 3 KSchG und der Eingriffsprüfung). Der Solver-Ansatz zeigt, was wir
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

## Weitere Projekte in Lean

Stand 10. 12. 2026, nur nach Beschreibung und README der Repositorien, nicht im Code gelesen. Die Sammlung stammt zum
Teil aus der README von eu-law-lean.

- [pzauner/eu-law-lean](https://github.com/pzauner/eu-law-lean): EU-Recht in Lean 4, Vorschriften als Definitionen,
  Rechtsfolgen als geprüfte Sätze, Zitate gegen den amtlichen Text aus CELLAR geprüft. Arbeitet nach demselben Muster
  wie dieses Projekt; vom selben Beitragenden wie unsere PRs zu UIG, AbgEO und Fahrgastrechten.
- [lexifina/awesome-formal-law](https://github.com/lexifina/awesome-formal-law): Verzeichnis von Projekten, die Recht
  maschinenprüfbar formalisieren, mit Entwurf gemeinsamer Standards.
- Deutschland: [lukaskawerau/lean4germanlaw](https://github.com/lukaskawerau/lean4germanlaw), BGB-Normpakete mit
  Quellbindung und Gegenproben; [KarstenKreh/gesetz-lean](https://github.com/KarstenKreh/gesetz-lean), Normen als
  Definitionen, Rechtsfolgen als geprüfte Sätze.
- [MaCeeeee/konflikt-lesarten](https://github.com/MaCeeeee/konflikt-lesarten): AI Act Art. 26 Abs. 6 und DSGVO
  Art. 17 Abs. 1, Lesarten und ihre Kollision.
- Kroatien: [DorianSternVukotic/hr-tax-formal](https://github.com/DorianSternVukotic/hr-tax-formal), Verordnungen
  gegen Gesetz, Verfassung und EU-Recht geprüft.
- Weitere Rechtsordnungen:
  [Niederlande](https://github.com/degrootruben/lean-dutch-law) (alle geltenden Regelungen, Verweise vom Kernel geprüft),
  [Schweiz](https://github.com/swissspidy/lean-ch-law),
  [Schweden](https://github.com/GustavFredrikson/lean-swedish-law),
  [Polen](https://github.com/tajo48/lean-pl-konstytucja) (Verfassung),
  [Spanien](https://github.com/alektebel/boe2lean),
  [Ungarn](https://github.com/szilagyipal/lean-hungarian-law) (2 048 Gesetze, reine Struktur- und Verweisprüfung nach dem Vorbild von Kanada, mit native_decide und ohne Normtexte oder Semantik; README und HuLaw/Basic.lean gelesen, Stand 11. 12. 2026).
