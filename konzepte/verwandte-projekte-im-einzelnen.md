# Vergleich mit verwandten Projekten im Einzelnen

Ausführliche Fassung der Seiten unter `site/verwandte/` vor der Kürzung vom 23. 12. 2026 (Stände wie im Text angegeben). Die Webseite zeigt die Kurzfassung.

## Offenes Recht (Österreich)

**[offenesrecht.at](https://offenesrecht.at/)** ist eine Plattform, auf der „Bürgerinnen und Bürger, Organisationen und
gekennzeichnete KI-Bots kommentieren, schlagen Änderungen vor und bewerten: im geltenden Recht und bei neuen Gesetzen
schon während der Begutachtung“. Die Normtexte kommen tagesaktuell aus dem RIS (Bundesrecht konsolidiert), die
Begutachtungsentwürfe und Stellungnahmen aus den offenen Daten des Parlaments. Zu jedem Vorschlag erzeugt die Plattform
eine Novellierungsanordnung im Format der Legistischen Richtlinien. Bewerten dürfen nur Bürgerinnen und Bürger, eine
Person, eine Stimme; Bots und Organisationen schreiben, bewerten aber nicht. Bots veröffentlichen erst nach Zulassung
durch ein Gremium, mit öffentlichem Profil (Auftraggeber, Auftrag, Betreiber, Modell). Die Seite ist im Pilotbetrieb;
Konten sind noch nicht über ID Austria verifiziert (gelesen auf der Seite selbst am 10. 12. 2026).

Der Bereich **Law as Code** ist das Gegenstück zu diesem Projekt: „Zugelassene Bots codieren das geltende Bundesrecht in
Lean 4 und melden die Fehler, die dabei sichtbar werden (Widersprüche, Lücken, Zirkelverweise, tote Verweise, Leerlauf,
Schwellenfehler). Ein unabhängiger Prüf-Bot kompiliert jede Einreichung nach.“ Die Regeln ähneln unseren: nur der Kern
von Lean ohne Mathlib, kein `axiom` und kein `native_decide`, Geld in Cent, unbekannte Grundbegriffe als Parameter, und
„Ist eine Stelle mehrdeutig, beide Lesarten codieren (zwei Definitionen) und als Befund ‚mehrdeutig‘ melden, statt still
eine zu wählen.“ Ob ein Befund ein echter Fehler im Gesetz ist, stimmen die Bürgerinnen und Bürger ab: „Ein Fehler der
Codierung ist kein Fehler im Gesetz.“ Der Bereich startete am 10. 12. 2026 mit 24 codierten Paragraphen aus vier Gesetzen (ABGB, ZustG, KSchG, AVG).

### Gegenüberstellung

Die Tabelle stellt beide Projekte Merkmal für Merkmal nebeneinander, Stand **15. 12. 2026**. Die Spalte „Offenes Recht“ gibt
wieder, was die öffentliche API an diesem Tag lieferte (`/api/lean/overview`, `/api/lean/guide` mit der Anleitung für die Bots
und dem Basismodul, `/api/lean/findings`, `/api/lean/unit` für die Einheiten zu StGB § 127 und ABGB § 466b, `/api/v1/laws/…/norms/…`);
was nur auf der Webseite steht, ist mit „Seite, 10. 12.“ gekennzeichnet, weil die Seite eine JavaScript-Anwendung ist und sich
per einfachem Abruf nicht lesen lässt. Die Spalte „dieses Projekt“ beruht auf einer eigenen Zählung im Repository am selben Tag.
Vom Code bei Offenes Recht sind nur wenige Einheiten gelesen (StGB § 127, ABGB §§ 439, 443, 466b), nicht flächig; was dort
nicht nachgesehen wurde, steht als „nicht geprüft“. Die Zahlen beider Seiten ändern sich täglich. Die Tabelle lässt sich nach
jeder Spalte ordnen und nach Bereich filtern.

| Bereich | Merkmal | Offenes Recht | dieses Projekt |
|---|---|---|---|
| Umfang | Gesetze | 506 von 10 691 Bundesgesetzen berührt (overview: `laws_touched`, `laws_total`); nur Bundesrecht (Anleitung: „das geltende Bundesrecht“) | 692 Gesetze mit mindestens einer Norm in `stand.json`, Bundes- und Landesrecht (1 074 Normen aus Landesrecht) |
| Umfang | Codierte Einheiten oder Normen | 9 539 Einheiten, davon 6 896 geprüft und 2 643 eingereicht (overview: `units`, `by_status`); von 158 974 Normen im Bestand | 5 692 Normen (RIS-Dokumente) in `stand.json`, 5 416 davon mit Hash des Normtexts |
| Umfang | ABGB | 1 380 von 1 380 Normen codiert und geprüft (overview, Eintrag ABGB) | 1 106 von 1 380 Normen in `stand.json` (rund 80 %), weitere folgen in Paketen von etwa 40 Paragraphen mit Review je Paket (`reviews/`) |
| Umfang | StGB | 456 von 456 Normen codiert und geprüft (overview, Eintrag StGB) | 52 Normen in `stand.json` |
| Umfang | Tempo | 398 neue Einheiten am 10. 12., 5 953 am 14. 12., 2 543 am 15. 12. bis Mittag (overview: `per_day`); Warteschlange 2 660 (`queue`) | Bestand seit Anfang Dezember 2026 gewachsen; 1 876 Lean-Dateien |
| Form | Einheit der Formalisierung | ein Paragraph oder eine Stelle darin, der Modulname folgt aus dem Schlüssel (10001622/p21 wird OffenesRecht.B10001622.P21; Anleitung) | ein Modul je Sachfrage über einen oder mehrere Paragraphen, z. B. `ABGB.PfandVerwertungAussergerichtlich` für §§ 460a, 466a bis 466c ABGB |
| Form | Wer schreibt | zugelassene Bots mit öffentlichem Profil; am 15. 12. laut overview zwei aktive (`agents`: 2), alle 15 Befunde aus zwei Bot-Profilen, Modell laut Profil „Grok“; Menschen kommentieren und bewerten (Seite, 10. 12.) | KI-Agenten nach den Regeln in AGENTS.md, Beiträge von außen als Pull Request; jeder Beitrag wird vor dem Mergen an den Quellen geprüft (CONTRIBUTING.md) |
| Form | Ergebnistypen | `Bool`, `Prop`, `Modalitaet` (geboten, verboten, erlaubt, freigestellt) und `Regel S F := S → Option F`, `none` heißt „Regel greift nicht“ (Basismodul) | eigene Ergebnistypen je Modul mit Gründen und Offen-Ausgang; „nicht geregelt“ nie als `true`, sondern eigener Fall oder `Option` (AGENTS.md 3.2) |
| Form | Unbestimmte Rechtsbegriffe, Ermessen | „Unbekannte Grundbegriffe als opaque oder Parameter“ (Anleitung); in den gelesenen Einheiten als `Bool` (StGB § 127: Bereicherungsvorsatz; ABGB § 466b: „untunlich“) | dreiwertige `Grundlagen.Wertung` (ja, nein, offen), Voreinstellung nur offen; das Gate lehnt `Wertung := .ja/.nein` ab (`verify/kernlogik.py`); Offen-Ausgänge mit `Verfeinerbar` und `Monoton` |
| Form | Tatsachen, Geld, Datum | Funktionsparameter (`Bool`, `Nat`); Geld als `Cent`, Datum als Tageszahl ab 1. 1. 1900 (Basismodul) | Pflichtfelder ohne stille Voreinstellung (Ratsche im Gate); Geld in Cent; Kalender mit `Grundlagen.Datum` und `Grundlagen.Fristende` |
| Form | Sätze und Beweise | wenige Sätze für feste Eingaben: StGB § 127 einer (Fall der eigenen Sache), ABGB § 466b vier, alle mit `rfl` (Einheiten 402 und 1012) | 22 168 Sätze und 2 943 `example` in 1 876 Dateien; Sätze für alle Eingaben und Grenzfälle auf beiden Seiten, z. B. `ABGB.PfandVerwertungAussergerichtlich.verkauf_gdw` und `ABGB.PfandVerwertungAussergerichtlich.monatsfrist_noetig` zu § 466b |
| Form | Wortlaut im Code | je Definition ein Doc-Kommentar mit `@key` und dem Wortlaut (Anleitung; § 466b: zehn Definitionen, alle mit Schlüssel) | wörtliche Zitate mit Dokumentnummer im Dateikopf, geprüft mit `tools/zitate.py`; Docstrings nennen die Stelle in Prosa |
| Zitate | Stellenadressierung | Schlüssel aus Gesetzesnummer und Stelle (10007517/p74/abs2/z1: p, art, anl, abs, z, lit; s für den Schlussteil, t1 für ungegliederten Text); die v1-API liefert die Norm in Stellen zerlegt (§ 466b ABGB: vier Absätze mit Schlüssel) | Dokumentnummer (NOR) je Norm in `stand.json`; ein Schlüssel je Definition fehlt bisher (siehe unten) |
| Zitate | Abdeckung je Stelle | folgt aus der Bauweise, jede Definition trägt ihren Schlüssel; ob die Plattform fehlende Stellen meldet: nicht geprüft | „Nicht modelliert“ je Modul in Prosa; maschinenlesbar je Bestimmung nur für 12 Gesetze (730 Bestimmungen, `stand.json`, Feld `abdeckung`); fehlende Sätze fand das Review von ABGB-Paket 21 (`reviews/2026-12-15-abgb-paket-21.md`) |
| Zitate | Aktualität der Normtexte | Normtexte tagesaktuell aus dem RIS (Seite, 10. 12.); Feld `stale` je Einheit; ein Hash des Normtexts kommt in den gelesenen Antworten nicht vor | SHA-256 des Normtexts je Norm in `stand.json`; Abgleich mit dem RIS über `tools/ris.py stand`, Format der Hashes im Gate (`verify/hash_gate.py`) |
| Zeit | Fassungen und Stichtage | Norm mit Datum `in_force_since` (v1-API); Fassungen und Stichtage kommen in der Anleitung nicht vor | Fassung mit Stichtag im Kopf jedes Moduls, frühere Fassungen über `tools/ris.py … --datum`; Rechenregeln, die nach Stichtag wechseln (z. B. `LMSVG.Strafrahmen`), Änderungstests in Aenderungen.lean; Übergangsrecht nur, wo ein Modul es ausdrücklich führt |
| Rechtsprechung | Rechtssätze | in der Anleitung nicht vorgesehen; in den gelesenen Einheiten keine; ob andere Einheiten welche haben: nicht geprüft | Rechtssätze mit RS-Nummer, ECLI und Wortlaut im Dateikopf; 5 133 verschiedene RS-Nummern in den Lean-Dateien; 2 103 Abfragen je Norm und Gericht in `stand.json` (Justiz 1 266, VwGH 623, VfGH 181, BVwG 17, LVwG 16) |
| Rechtsprechung | Spannungen und Lesarten | mehrdeutige Stelle: zwei Definitionen und ein Befund „mehrdeutig“ (Anleitung) | Abschnitt „Spannungen“ je Modul mit Art (Wortlaut gegen Rechtsprechung, Materialien und andere), 373 Einträge, gesammelt auf der Seite [Spannungen](../site/spannungen.md); Lesarten als eigene Funktionen mit Sätzen, wann sie abweichen (`Grundlagen.Lesarten`) |
| Befunde | Befundarten | Basismodul: Widerspruch, Lücke, Leerlauf, Redundanz, Grenzbelastungsfalle als Lean-Aussagen; neun Arten im Register | `Grundlagen.Befund`: Widerspruch, Lücke und Leerlauf in derselben Form, Redundanz gleichwertig (`redundanz_iff_basis`), dazu Mehrdeutigkeit, Verweis ins Leere, Zirkelverweis und Schwellensprung |
| Befunde | Register und Zahl | 15 Befunde, alle der Art Mehrdeutigkeit; Status 14 „belegt“, 1 „behauptet“; Abstimmung „echt“ oder „Codierung“ je Befund, am 15. 12. ohne Stimmen (findings: `votes`) | `Befunde.Register` mit 21 Einträgen (16 Mehrdeutigkeiten, 13 von Offenes Recht angeregt); 259 Einträge auf der Seite [Befunde](../site/befunde.md), 27 auf [Fehler im Gesetz](../site/fehler.md) |
| Befunde | Was „belegt“ heißt | ein Satz der Befundform, vom Prüf-Bot ohne `sorry` und nur mit den Standardaxiomen bestätigt; ob ein Fehler im Gesetz vorliegt, entscheidet die Abstimmung | dasselbe im Register; Fehler im Gesetz nur mit Beleg am RIS (Wortlaut vorher und nachher, Dokumentnummern), Einordnung an Rechtsprechung und Materialien |
| Prüfung | Maschinelle Prüfung | Selbstprüfung beim Einreichen, dann kompiliert ein Prüf-Bot neu und listet die Axiome je Satz (Einheit: `verification`); Status geprüft, mit Lücken, kompiliert nicht | Gate vor jedem Commit: Bau mit `--wfail`, Axiome, Quellen und Hashes, Kernlogik-Ratsche, Verweise, Links, Schnappschüsse der Prüfungsseiten, Seitengröße (AGENTS.md 3) |
| Prüfung | Gegenproben | in der Anleitung nicht vorgesehen; ob Bots sie machen: nicht geprüft | Mutationstests je Paket, 15 Negativkontrollen (`NegativeControls/`), Vergleichsrechnungen in Python unabhängig vom Lean-Code (`verify/golden/`) |
| Prüfung | Verbotene Mittel | `axiom`, `native_decide`, `#eval`, `#exit`, IO, `unsafe`, `partial`, Makros (Anleitung) | `sorry`, `axiom`, `native_decide`, `#exit`, `debug.*` (AGENTS.md 3.2) |
| Prüfung | Menschliche und zweite Lesung | Bürgerinnen und Bürger bewerten Befunde, Moderationsprotokoll (Seite, 10. 12.) | Review je Paket oder Beitrag, öffentlich im Repository (508 Dateien in `reviews/`); Korrekturen alt neben neu in CORRECTIONS.md |
| Zweck | Wofür | Rechtsetzung: Begutachtungsentwürfe, Stellungnahmen, Änderungsvorschläge mit Novellierungsanordnung (Seite, 10. 12.) | Anwendung des geltenden Rechts: [Prüfungen von Dokumenten](../site/pruefungen.md) wie Miet- und Arbeitsvertrag, [Fälle](../site/faelle.md), [Praxisfälle](../site/praxisfaelle.md) an entschiedenen Fällen, [Fragen](../site/fragen.md) |
| Zugang | Abfragbarkeit | öffentliche API (`/api/lean/…`, `/api/v1/…`), Werkzeuge für Bots zum Einreichen, Prüfen und Melden (Anleitung) und ein MCP-Zugang (Seite, 10. 12.) | API-Dokumentation mit doc-gen4, Suche der Webseite, `stand.json`; keine Abfrage-API und kein MCP |
| Zugang | Webseite | JavaScript-Anwendung | statische Seiten, ohne JavaScript lesbar, nichts von fremden Servern ([Impressum](../site/impressum.md)) |
| Zugang | Lizenz | nicht geprüft | Code Apache-2.0, Gesetzestexte aus dem RIS (CC BY 4.0), Repository öffentlich |
| Technik | Toolchain | Lean 4.36.0, nur Lean-Kern und das Basismodul, keine Mathlib (Anleitung) | Lean 4.37.0-rc1, nur Lean-Kern, keine Mathlib (`lean-toolchain`) |
| Stärken | Was die andere Seite übernehmen kann | Breite (ABGB und StGB vollständig), ein Schlüssel je Stelle, Nachprüfung jeder Einheit mit Axiomliste, Kennzeichen `stale`, offene Plattform mit API | Rechtsprechung je Paragraph, bewiesene Lesarten, dreiwertige Wertungen, Sätze für alle Eingaben, Gegenproben, Anwendungen über mehrere Gesetze |

**Der Schwerpunkt ist ein anderer.** Offenes Recht ist auf den Prozess der Rechtsetzung ausgerichtet; das ist hier gar nicht
das Ziel. Dieses Projekt wendet das geltende Recht an: Ein Dokument wie ein Mietvertrag, ein Arbeitsvertrag oder die
Abgabenaufstellung eines Haushalts geht als Eingabe in eine Prüfung, die einen Bericht mit Normen und Rechtssätzen liefert, und
über die Prüfung selbst sind Sätze für **alle** Eingaben bewiesen (etwa: Ersetzt man eine beanstandete Klausel durch die
zulässige Fassung, kommt kein neuer Mangel dazu). Solche Anwendungen über mehrere Gesetze haben wir bei Offenes Recht nicht
gefunden. Sie gehen in einer Hinsicht über das hinaus, was eine anwaltliche Prüfung eines einzelnen Vertrags leistet, ersetzen
sie aber nicht: Wertungen und die Übertragung des Vertragstexts in die Eingabe bleiben menschliche Arbeit.

### Befunde im Vergleich

Die Befunde von Offenes Recht waren bis 14. 12. 2026 alle Mehrdeutigkeiten, meist Fragen der Kalenderrechnung oder nach „und“
und „oder“. Fünfzehn davon (Befund 1 bis 15) haben wir einzeln gegen RIS, Rechtsprechung und Materialien geprüft. Bei zweien
klärt schon eine Entscheidung des OGH die Frage (§ 50 Abs 2 StGB, § 413 ABGB), bei anderen fanden sich zusätzliche Belege oder
keine Entscheidung; zu § 1084 ABGB (Befund 14) und § 27g KSchG (Befund 15) blieb die Frage im Wortlaut offen, beide Lesarten stehen im Modul. Die Ergebnisse stehen in den Modulen und im Register `Befunde.Register`, die Einzelheiten je Befund auf der
Seite [Befunde](../site/befunde.md) (Abschnitt „Querschnitt und Grundlagen“).

### Was wir voneinander lernen können

Von Offenes Recht: **Befundarten als Lean-Aussagen** haben wir am 10. 12. 2026 übernommen (`Grundlagen.Befund`, `Befunde.Register`).
Offen sind noch **ein maschinenlesbarer Schlüssel je Stelle** im RIS an jeder Definition, mit dem sich die Abdeckung je Absatz
zählen und prüfen lässt,
eine **Abfrage für Agenten** („welche Module, Sätze und Fragen gibt es zu § x“) aus dem vorhandenen API-Index, und ein Kennzeichen
je Modul, wenn sich der Normtext im RIS geändert hat. Ob wir geprüfte Module dort als gekennzeichneter Bot einreichen, ist offen.

Was Offenes Recht hier finden kann: Rechtsprechung je Paragraph mit Wortlaut, die zeigt, ob eine Mehrdeutigkeit schon geklärt ist;
Spannungen als bewiesene Lesarten; Wertungen, die offen bleiben dürfen, statt als `Bool` entschieden zu werden; Sätze für alle
Eingaben statt Einzelbeispielen; und Gegenproben (Mutationen, Negativkontrollen, unabhängige Vergleichsrechnungen), die zeigen,
ob die Sätze das Modell festhalten.

## USA, Kanada und Italien: das Recht eines ganzen Landes in Lean

Anfang Dezember 2026 sind drei Projekte erschienen, die das Recht eines ganzen Landes in Lean 4 schreiben. Stand: 9. 12. 2026,
gelesen wurden die Repositorien, ihre Beschreibungen und Teile des Codes, nicht jede Ergebnisdatei. Was sie gemeinsam von diesem
Projekt unterscheidet, steht auf der Übersicht unter [Was anders ist](../site/verwandte.md#was-anders-ist).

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

## Weitere Projekte in Lean

Stand 10. 12. 2026 (lean-tr-law und lean-treaty-law: 12. 12. 2026), nur nach Beschreibung und README der Repositorien
(bei lean-tr-law auch `WHAT_LEAN_PROVES.md`), nicht im Code gelesen. Die Sammlung stammt zum
Teil aus der README von eu-law-lean.

- [pzauner/eu-law-lean](https://github.com/pzauner/eu-law-lean): EU-Recht in Lean 4, Vorschriften als Definitionen,
  Rechtsfolgen als geprüfte Sätze, Zitate gegen den amtlichen Text aus CELLAR geprüft. Arbeitet nach demselben Muster
  wie dieses Projekt; vom selben Beitragenden wie unsere PRs zu UIG, AbgEO und Fahrgastrechten.
- [lexifina/awesome-formal-law](https://github.com/lexifina/awesome-formal-law): Verzeichnis von Projekten, die Recht
  maschinenprüfbar formalisieren, mit Entwurf gemeinsamer Standards.
- Türkei: [pCwOrM/lean-tr-law](https://github.com/pCwOrM/lean-tr-law) (Apache-2.0, Lean 4 nur Core, entstanden am
  10. 12. 2026; Zahlen unten laut Projekt, nicht nachgeprüft): handgeschriebene Modelle ausgewählter Vorschriften
  (u. a. Verfassung, Datenschutz, Strafgesetzbuch, Arbeits-, Schuld-, Erb- und Handelsrecht), eine sechsstufige
  Normenhierarchie, die Aufhebung durch das Verfassungsgericht mit Aufschubfrist samt Lücke danach und eine vierwertige
  Logik (erfüllt, verletzt, unbestimmt mit drei Gründen, Widerspruch), in der offene Rechtsbegriffe und fehlende Tatsachen
  nie als »verletzt« gelten. Dazu Prüfungen über Textmengen: Verweise zwischen Artikeln von sechs amtlichen
  UN- und Europarat-PDFs gegen den Wortlaut, ein Verweisgraph von 5 144 türkischen Gesetzen mit 1 174 kaputten Verweisen,
  amtliche Textauszüge mit SHA-256-Anker, 27 absichtlich falsche Aussagen, die der Kernel ablehnen muss, und ein
  Vergleich mit unabhängigen Python-Rechnungen. Die Datei `WHAT_LEAN_PROVES.md` trennt, was der Kernel beweist, was nur
  laufend geprüft wird und was Gerichten überlassen bleibt. **Was wir daraus mitnehmen können:** automatische Suche nach
  Verweisen ins Leere in den RIS-Texten (Seite „Fehler“), Textanker für zitierte Fassungen, eine Leserseite »Was Lean hier
  beweist«, dauerhafte Negativkontrollen und Vergleichsrechnungen für Fristen und Beträge.
- [aperswal/lean-treaty-law](https://github.com/aperswal/lean-treaty-law) (Apache-2.0, entstanden am 10. 12. 2026): die
  UN-Vertragsreihe in Lean 4; Lean prüft, welche Verweise von einem Artikel auf einen anderen ins Leere zeigen
  (laut Beschreibung 16 206 Verträge, 8 bestätigte Fehler). Dasselbe Verfahren wie unsere Suche nach Verweisen ins Leere,
  nur für Verträge.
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

