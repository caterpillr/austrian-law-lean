# Offenes Recht (Österreich)

[← Verwandte Projekte](verwandte.md)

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

## Gegenüberstellung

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
| Rechtsprechung | Spannungen und Lesarten | mehrdeutige Stelle: zwei Definitionen und ein Befund „mehrdeutig“ (Anleitung) | Abschnitt „Spannungen“ je Modul mit Art (Wortlaut gegen Rechtsprechung, Materialien und andere), 373 Einträge, gesammelt auf der Seite [Spannungen](spannungen.md); Lesarten als eigene Funktionen mit Sätzen, wann sie abweichen (`Grundlagen.Lesarten`) |
| Befunde | Befundarten | Basismodul: Widerspruch, Lücke, Leerlauf, Redundanz, Grenzbelastungsfalle als Lean-Aussagen; neun Arten im Register | `Grundlagen.Befund`: Widerspruch, Lücke und Leerlauf in derselben Form, Redundanz gleichwertig (`redundanz_iff_basis`), dazu Mehrdeutigkeit, Verweis ins Leere, Zirkelverweis und Schwellensprung |
| Befunde | Register und Zahl | 15 Befunde, alle der Art Mehrdeutigkeit; Status 14 „belegt“, 1 „behauptet“; Abstimmung „echt“ oder „Codierung“ je Befund, am 15. 12. ohne Stimmen (findings: `votes`) | `Befunde.Register` mit 21 Einträgen (16 Mehrdeutigkeiten, 13 von Offenes Recht angeregt); 259 Einträge auf der Seite [Befunde](befunde.md), 27 auf [Fehler im Gesetz](fehler.md) |
| Befunde | Was „belegt“ heißt | ein Satz der Befundform, vom Prüf-Bot ohne `sorry` und nur mit den Standardaxiomen bestätigt; ob ein Fehler im Gesetz vorliegt, entscheidet die Abstimmung | dasselbe im Register; Fehler im Gesetz nur mit Beleg am RIS (Wortlaut vorher und nachher, Dokumentnummern), Einordnung an Rechtsprechung und Materialien |
| Prüfung | Maschinelle Prüfung | Selbstprüfung beim Einreichen, dann kompiliert ein Prüf-Bot neu und listet die Axiome je Satz (Einheit: `verification`); Status geprüft, mit Lücken, kompiliert nicht | Gate vor jedem Commit: Bau mit `--wfail`, Axiome, Quellen und Hashes, Kernlogik-Ratsche, Verweise, Links, Schnappschüsse der Prüfungsseiten, Seitengröße (AGENTS.md 3) |
| Prüfung | Gegenproben | in der Anleitung nicht vorgesehen; ob Bots sie machen: nicht geprüft | Mutationstests je Paket, 15 Negativkontrollen (`NegativeControls/`), Vergleichsrechnungen in Python unabhängig vom Lean-Code (`verify/golden/`) |
| Prüfung | Verbotene Mittel | `axiom`, `native_decide`, `#eval`, `#exit`, IO, `unsafe`, `partial`, Makros (Anleitung) | `sorry`, `axiom`, `native_decide`, `#exit`, `debug.*` (AGENTS.md 3.2) |
| Prüfung | Menschliche und zweite Lesung | Bürgerinnen und Bürger bewerten Befunde, Moderationsprotokoll (Seite, 10. 12.) | Review je Paket oder Beitrag, öffentlich im Repository (508 Dateien in `reviews/`); Korrekturen alt neben neu in CORRECTIONS.md |
| Zweck | Wofür | Rechtsetzung: Begutachtungsentwürfe, Stellungnahmen, Änderungsvorschläge mit Novellierungsanordnung (Seite, 10. 12.) | Anwendung des geltenden Rechts: [Prüfungen von Dokumenten](pruefungen.md) wie Miet- und Arbeitsvertrag, [Fälle](faelle.md), [Praxisfälle](praxisfaelle.md) an entschiedenen Fällen, [Fragen](fragen.md) |
| Zugang | Abfragbarkeit | öffentliche API (`/api/lean/…`, `/api/v1/…`), Werkzeuge für Bots zum Einreichen, Prüfen und Melden (Anleitung) und ein MCP-Zugang (Seite, 10. 12.) | API-Dokumentation mit doc-gen4, Suche der Webseite, `stand.json`; keine Abfrage-API und kein MCP |
| Zugang | Webseite | JavaScript-Anwendung | statische Seiten, ohne JavaScript lesbar, nichts von fremden Servern ([Impressum](impressum.md)) |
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

## Befunde im Vergleich

Die Befunde von Offenes Recht waren bis 14. 12. 2026 alle Mehrdeutigkeiten, meist Fragen der Kalenderrechnung oder nach „und“
und „oder“. Fünfzehn davon (Befund 1 bis 15) haben wir einzeln gegen RIS, Rechtsprechung und Materialien geprüft. Bei zweien
klärt schon eine Entscheidung des OGH die Frage (§ 50 Abs 2 StGB, § 413 ABGB), bei anderen fanden sich zusätzliche Belege oder
keine Entscheidung; zu § 1084 ABGB (Befund 14) und § 27g KSchG (Befund 15) blieb die Frage im Wortlaut offen, beide Lesarten stehen im Modul. Die Ergebnisse stehen in den Modulen und im Register `Befunde.Register`, die Einzelheiten je Befund auf der
Seite [Befunde](befunde.md) (Abschnitt „Querschnitt und Grundlagen“).

## Was wir voneinander lernen können

Von Offenes Recht: **Befundarten als Lean-Aussagen** haben wir am 10. 12. 2026 übernommen (`Grundlagen.Befund`, `Befunde.Register`).
Offen sind noch **ein maschinenlesbarer Schlüssel je Stelle** im RIS an jeder Definition, mit dem sich die Abdeckung je Absatz
zählen und prüfen lässt,
eine **Abfrage für Agenten** („welche Module, Sätze und Fragen gibt es zu § x“) aus dem vorhandenen API-Index, und ein Kennzeichen
je Modul, wenn sich der Normtext im RIS geändert hat. Ob wir geprüfte Module dort als gekennzeichneter Bot einreichen, ist offen.

Was Offenes Recht hier finden kann: Rechtsprechung je Paragraph mit Wortlaut, die zeigt, ob eine Mehrdeutigkeit schon geklärt ist;
Spannungen als bewiesene Lesarten; Wertungen, die offen bleiben dürfen, statt als `Bool` entschieden zu werden; Sätze für alle
Eingaben statt Einzelbeispielen; und Gegenproben (Mutationen, Negativkontrollen, unabhängige Vergleichsrechnungen), die zeigen,
ob die Sätze das Modell festhalten.

[← Verwandte Projekte](verwandte.md)
