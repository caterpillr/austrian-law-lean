# austrian-law-lean

[![Lean build](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/lean.yml/badge.svg)](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/lean.yml)
[![Webseite](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/docs.yml/badge.svg)](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/docs.yml)
[![Papers](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/paper.yml/badge.svg)](https://github.com/haraldschilly/austrian-law-lean/actions/workflows/paper.yml)
[![Online](https://img.shields.io/badge/Webseite-lean--hat--recht.at-blue)](https://lean-hat-recht.at/)
[![Lizenz](https://img.shields.io/badge/Lizenz-Apache%202.0-lightgrey)](LICENSE)

Österreichisches Recht in [Lean 4](https://lean-lang.org) formalisieren: ein Hobbyprojekt.

> [!WARNING]
> **Haftungsausschluss: inoffiziell, keine Rechtsauskunft.**
>
> Dies ist ein privates Hobby- und Experimentierprojekt. Es ist **keine offizielle Veröffentlichung** und steht in
> **keiner Verbindung** zur Republik Österreich, zum Parlament, zum Bundeskanzleramt, zum RIS oder zu einer anderen
> Behörde oder Institution.
>
> Die Modelle hier sind **bewusst stark vereinfacht und können falsch sein**. Ein Lean-Beweis zeigt nur, dass ein
> Satz **im Modell** gilt, nicht, dass das Modell das Gesetz richtig wiedergibt. Nichts hier ist Rechtsberatung oder
> eine verbindliche Auslegung. Verbindlich sind ausschließlich die im Bundesgesetzblatt bzw. in den
> Landesgesetzblättern kundgemachten Texte. Für rechtliche Fragen wende dich an eine Rechtsanwältin, einen
> Rechtsanwalt oder eine Beratungsstelle.
>
> Nutzung auf eigene Verantwortung, ohne Gewähr und ohne Haftung (siehe auch [LICENSE](LICENSE), §§ 7 und 8).

**In English:** This is a private hobby project that formalises Austrian law in [Lean 4](https://lean-lang.org), a
programming language and proof assistant. Statutes are written down as precise rules, and theorems about those rules
are proved and machine-checked. A proof shows that a statement holds *in the model*, not that the model reproduces the
law correctly; where the law leaves a legal question open, the model says "open" instead of guessing. The project is
**unofficial, not legal advice**, and has no connection to the Republic of Austria or any authority; only the texts
published in the Federal Law Gazette (Bundesgesetzblatt) are binding. The repository, the website and all
documentation are in German, because the target audience is the German-speaking community. A technical report in
English (*Austrian Law in Lean 4*, Harald Schilly, Claude Opus / Gemini) describes the library, the methods and the
results: [austrian-law-in-lean4.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/bericht-neueste/austrian-law-in-lean4.pdf).
Austrian legal terms stay in German with an English explanation at first use.

**Webseite:** <https://lean-hat-recht.at/>, mit Einführung, allen Modulen, Befunden, Fragen
(Übersicht unter [Inhalt](#inhalt)) und der Einordnung
[Was Lean hier beweist (und was nicht)](https://lean-hat-recht.at/was-lean-beweist.html).

## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Die Idee: diese
Definitionen in Lean aufschreiben und dann **Sätze über sie beweisen**, zum Beispiel:

- **Nicht-Leerheit:** Eine Ausnahme oder ein Tatbestand kann überhaupt eintreten (es gibt einen passenden Sachverhalt).
- **Widerspruchsfreiheit:** Zwei Regeln verlangen nicht gleichzeitig Unvereinbares.
- **Lückenlosigkeit:** Jeder Fall wird von irgendeiner Regel erfasst.
- **Eigenschaften:** etwa „ein Nichteigentümer kann kein Eigentum übertragen, außer in den Fällen des § 367 ABGB“.

Schon das Aufschreiben zwingt zur Genauigkeit. Ein Beispiel aus diesem Repo: Das Quorum für Verfassungsgesetze
(Art 44 B-VG) hängt von der Zahl der Mitglieder des Nationalrates ab. Diese Zahl (183) steht aber nicht im B-VG,
sondern in § 1 der Nationalrats-Wahlordnung 1992.

Grenzen, die bewusst in Kauf genommen werden: Unbestimmte Rechtsbegriffe („angemessen“, „wichtiger Grund“),
Ermessen und Auslegung durch Gerichte lassen sich nicht ausdefinieren. Sie werden, wo nötig, als Parameter
modelliert. Gerade das macht sichtbar, wo das Recht auf menschliche Wertung angewiesen ist.

### Was dieses Projekt behauptet — und was nicht

| Ebene | Behauptet | Ausdrücklich nicht behauptet |
| --- | --- | --- |
| **Quelle & Stand** | Wortgetreue Zitate aus dem RIS (OGD, CC BY 4.0) mit Dokumentnummer und Stichtag in [`stand/`](stand/) (eine Datei je Gesetz). | Authentische BGBl.-/LGBl.-Fassung oder tagesaktuelle Geltung ohne erneuten RIS-Abgleich. |
| **Wortlaut & Übersetzung** | Gesetzeszitate (über 25 Zeichen, mit NOR-Nummer) sind mit `tools/zitate.py` gegen das RIS prüfbar und werden bei jedem Arbeitspaket geprüft; jedes Normmodul nennt `## Nicht modelliert`. | Fehlerfreie juristische Übersetzung des Wortlauts in Lean-Code; Abweichungen und Korrekturen stehen in [`CORRECTIONS.md`](CORRECTIONS.md) und [`reviews/`](reviews/). |
| **Beweise (Lean-Kernel)** | Jeder Satz ist vom Lean-Kernel geprüft: kein `sorry`, kein eigenes `axiom`, kein `native_decide`, nur die drei Standardaxiome. | Dass eine bewiesene Eigenschaft über das echte Recht gilt — ein Beweis gilt immer nur *im Modell*. |
| **Wertungen & Ermessen** | Dreiwertige `Grundlagen.Wertung` (`ja`, `nein`, `offen`) mit `Monoton`/`Exakt` über `Grundlagen.WertungSchnittstelle`; neue Module ohne stille `Bool`-Defaults. | Dass das Modell Abwägungen trifft; ein Teil der Altbestands-Module wird erst schrittweise umgestellt (Kernlogik-Audit, AP 209). |
| **Rechtsprechung & Fälle** | Ausgewählte OGH-, VwGH-, VfGH- und EGMR-Entscheidungen mit Fundstelle (RS-Nummer/ECLI bzw. Beschwerdenummer/HUDOC) sowie Praxisfälle und Spannungen. | Vollständige Rechtsprechungs-Datenbank, verbindliche Auslegung oder Rechtsberatung. |
| **Struktur & Verweise** | Typkorrektheit aller Module (Build); einzelne Verweisbefunde als Lean-Sätze (`Befunde.Register`, `Grundlagen.Verweispruefung`). | Eine RIS-weite Struktur- oder Verweisprüfung über das gesamte Bundes- und Landesrecht. |

Ziele, Struktur und Langfrist-Plan stehen in [PLAN.md](PLAN.md), die Arbeitsweise für Agenten in
[AGENTS.md](AGENTS.md), dokumentierte Korrekturen in [CORRECTIONS.md](CORRECTIONS.md).

## Wie weit ist das Projekt?

Die Karte zeigt alle geltenden Rechtsvorschriften des RIS, je Gesetz ein Kasten, die Fläche ist die Zahl der Bestimmungen
(Dokumente des RIS, meist Paragraphen). **Grün sind die Gesetze, aus denen das Projekt Bestimmungen formalisiert hat.** Sie zeigt den
Umfang, nicht die Qualität. Auf der Webseite gibt es sie [interaktiv](https://lean-hat-recht.at/karte.html)
(Hover, Klick, Zoom, Suche).

[![Karte aller geltenden Bestimmungen des RIS je Gesetz, grün die formalisierten Gesetze](site/umfang.svg)](https://lean-hat-recht.at/karte.html)

Erzeugt mit `tools/ris_umfang.py` (Zählung im RIS) und `tools/umfang_karte.py` (Zeichnung).

## Inhalt

Was erfasst ist und was dabei herauskam, steht auf der Webseite, nach Themen gegliedert:

- [Was bisher erfasst ist](https://lean-hat-recht.at/inhalt.html): alle Module, je Gesetz eine Seite mit Bestimmungen und Sätzen
- [Befunde](https://lean-hat-recht.at/befunde.html): was die Formalisierung über das Recht zeigt
- [Spannungen](https://lean-hat-recht.at/spannungen.html): wo Wortlaut, Rechtsprechung und Materialien auseinandergehen
- [Fehler](https://lean-hat-recht.at/fehler.html): mutmaßliche Fehler im geltenden Gesetz (Verweise ins Leere, widersprüchliche Zahlen, falsche Einheiten), je Fund mit Wortlaut und Beleg
- [Richtlinien](https://lean-hat-recht.at/richtlinien.html): Verwaltungsrichtlinien (erste Gruppe: BMF-Findok) als eigene Ebene getrennt vom Gesetz, mit Fassung, Abrufdatum und Hash
- [Diagramme / Abläufe](https://lean-hat-recht.at/diagramme/ablaeufe.html): die Pflichten-Schablone (Frist, Ereignisse, erfüllt, verletzt oder offen) und ihr Export als Diagramm (DOT, SVG), mit Beispielen zu § 918 ABGB, § 3 KSchG und der Eingriffsprüfung
- [Fragen an das Gesetz](https://lean-hat-recht.at/fragen.html), [Fälle](https://lean-hat-recht.at/faelle.html) und [Prüfungen](https://lean-hat-recht.at/pruefungen.html) von Dokumenten
- [Plan](https://lean-hat-recht.at/plan.html), [API-Dokumentation](https://lean-hat-recht.at/docs/) (doc-gen4), [Deklarationskarte](https://lean-hat-recht.at/leanviz/) (LeanViz)

Die Modultabelle [`site/module.md`](site/module.md) erzeugt `python3 tools/module_erzeugen.py` aus der Zeile
`-- Modultabelle:` jedes Moduls (dazu `AustrianLawLean.lean` mit allen Importen). Jede Lean-Datei beginnt mit dem zitierten
Wortlaut und einer Liste dessen, was **nicht** modelliert ist.

## Papers

Die PDFs baut GitHub Actions bei jedem Tag `<paper>-vN.M` (`.github/workflows/paper.yml`). Der Link auf
`<paper>-neueste` zeigt immer auf die neueste Version (stabiler Link auf das PDF); jede Version hat außerdem ein eigenes Release.

* **Technischer Bericht (nur Englisch):** *Austrian Law in Lean 4* (Harald Schilly, Claude Opus / Gemini). Quelle:
  [`paper/`](paper/), neueste Version:
  [austrian-law-in-lean4.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/bericht-neueste/austrian-law-in-lean4.pdf)
  (Tag `bericht-vN.M`). Die Zahlen über die Bibliothek erzeugt `tools/paper_zahlen.py` aus den Quellen
  (`paper/zahlen-en.tex`); die CI zählt vor dem Build nach.
* **Huber 2018 formalisiert:** *Dual-Use-Verträge formalisiert* (Formalisierung des Aufsatzes von Katharina Huber
  zu Dual-Use-Verträgen, ALJ 2018). Quelle: [`Literatur/huber-2018/`](Literatur/huber-2018/), neueste Version:
  [dual-use-vertraege-formalisiert.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/huber-2018-neueste/dual-use-vertraege-formalisiert.pdf)
  (Tag `huber-2018-vN.M`).
* **Vignette:** *Vergessene Übergangsregel oder eingebaute Formel? Die Klebevignette nach dem 1. Dezember 2026* (Harald
  Schilly, Claude). Quelle: [`paper/vignette/`](paper/vignette/), neueste Version:
  [vergessene-uebergangsregel.pdf](https://github.com/haraldschilly/austrian-law-lean/releases/download/vignette-neueste/vergessene-uebergangsregel.pdf)
  (Tag `vignette-vN.M`).

## Bauen

Nur Lean-Core, ohne Mathlib. Die Lean-Version steht in [`lean-toolchain`](lean-toolchain).

```sh
lake build AustrianLawLean --wfail   # jede Warnung, auch `sorry`, lässt den Build scheitern
verify/check_sources.sh              # jede Datei importiert, kein Umgehen des Kernels
lake env lean verify/Axioms.lean     # nur die drei Standardaxiome propext, Classical.choice, Quot.sound
python3 verify/test_ris.py           # Offline-Tests für tools/ris.py und den Rechtsstand in stand/
```

Die CI ([`.github/workflows/lean.yml`](.github/workflows/lean.yml)) führt alle vier bei jedem Push auf `main` und in jedem Pull Request aus.
Kein `sorry`, kein `axiom`, kein `native_decide`.

## Gesetzestexte aus dem RIS holen

Das Rechtsinformationssystem des Bundes (RIS) bietet eine offene Schnittstelle (Open Government Data) ohne
Anmeldung. [`tools/ris.py`](tools/ris.py) holt damit den geltenden Text einer Bestimmung (nur Python-Standardbibliothek):

```sh
python3 tools/ris.py "Allgemeines bürgerliches Gesetzbuch" § 380
python3 tools/ris.py "Bundes-Verfassungsgesetz" Art 44
python3 tools/ris.py "Staatsgrundgesetz" Art 5 --datum 2020-01-01
python3 tools/ris.py "Wiener Jugendschutzgesetz 2002" § 11a --land Wien     # Landesrecht
python3 tools/ris.py gesetz "Wiener Jugendschutzgesetz 2002" --land Wien     # alle Bestimmungen eines Gesetzes
```

Rechtsprechung zu einer Norm (Rechtssätze mit RS-Nummer und ECLI; `--text` holt auch den Wortlaut):

```sh
python3 tools/ris.py judikatur "ABGB §367"                           # OGH und andere ordentliche Gerichte
python3 tools/ris.py judikatur "EStG 1988 §33" --gericht Vwgh --text
python3 tools/ris.py judikatur "B-VG Art44" --gericht Vfgh
```

Ist das Modell noch aktuell? [`stand/`](stand/) hält je Gesetz fest, welche Fassungen wir zitieren und bis wann
alles aufgearbeitet ist. `python3 tools/ris.py stand` meldet neue und schon angekündigte Fassungen sowie neue
Rechtsprechung, und `python3 tools/ris.py aenderungen --tage 30 --pakete` sucht im Bundesgesetzblatt (`BgblAuth`)
nach neuen Bundesgesetzen und Novellen für künftige Arbeitspakete (Ablauf in [PLAN.md](PLAN.md) und
[AGENTS.md](AGENTS.md)).

Bitte sparsam abfragen; größere Abrufe ersucht das RIS vorab per E-Mail zu melden (siehe OGD-FAQ unten).

## Beiträge

Beiträge sind willkommen, auch von KI-Agenten; wie wir sie prüfen und worum wir bitten, steht in
[CONTRIBUTING.md](CONTRIBUTING.md). Wer einen eigenen KI-Agenten mithelfen lässt, gibt ihm
[MITMACHEN.md](MITMACHEN.md) als Einstieg.

Wer Branches lokal mergt, richtet einmal je Klon die Merge-Treiber für die Dateien in [`stand/`](stand/) und die
erzeugten Dateien `AustrianLawLean.lean` und `site/module.md` ein:

```sh
tools/git_einrichten.sh             # git merge mergt stand/*.json dann je Eintrag (tools/merge_stand.py), nicht je Zeile,
                                    # und die erzeugten Dateien je Import und Modul (danach python3 tools/module_erzeugen.py)
tools/git_einrichten.sh --pruefen   # ist er eingerichtet?
```

Ohne Einrichtung nimmt git den Textmerge. Der gibt Konflikte und hat schon einmal still Felder
benachbarter Einträge vertauscht. Ändern beide Seiten dasselbe Feld eines Eintrags verschieden, meldet der Treiber den Konflikt
mit Eintrag und allen drei Werten und setzt Marker in die Datei; das löst man von Hand. Beim Rebase ist „eigen“ der
Zielzweig. Der Merge-Knopf auf GitHub kennt die Treiber nicht: Konflikte dort lokal lösen, indem man `main` in den
Branch mergt. Textkonflikte in `AustrianLawLean.lean` und `site/module.md`: eine Seite nehmen
(`git checkout --theirs -- AustrianLawLean.lean site/module.md`), dann `python3 tools/module_erzeugen.py`, `git add`, committen.

## Quellen und Lizenzen

- **Code** in diesem Repo: [Apache License 2.0](LICENSE).
- **Zitierte Gesetzestexte**: Quelle Rechtsinformationssystem des Bundes (RIS), <https://www.ris.bka.gv.at>,
  Lizenz [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.de). Die OGD-Daten des RIS sind nicht die
  authentische Fassung. Gesetzestexte selbst sind nach § 7 UrhG frei, die Zitate sind teilweise gekürzt.
- **Verwaltungsrichtlinien (BMF-Findok)**: Quelle: Bundesministerium für Finanzen, Findok (<https://findok.bmf.gv.at/>),
  Lizenz [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) laut Datensatz „Finanzdokumentation (Findok)“ auf
  [data.gv.at](https://www.data.gv.at/katalog/dataset/0a05c52d-f896-4eaf-a475-b914ab29c33a); Auslegungsbehelfe ohne
  Bindungswirkung für Gerichte (Übersicht: [Richtlinien](https://lean-hat-recht.at/richtlinien.html)).

## Links: Österreich

Offene Daten:

- [RIS: Open Government Data](https://ris.bka.gv.at/UI/Ogd.aspx): Schnittstelle, Lizenz, Dokumentation
- [RIS: OGD-FAQ (PDF)](https://www.ris.bka.gv.at/RisInfo/OGD-FAQ.pdf): Nutzungsbedingungen, Hinweise zu Massenabfragen
- [risAT](https://werkstattcodes.github.io/risAT/): R-Paket für die RIS-Schnittstelle (inoffiziell)
- [@gesetzefinden/ris](https://npmjs.org/package/@gesetzefinden/ris): TypeScript-Typen für die RIS-Schnittstelle (inoffiziell)

Law as Code in Österreich:

- [Offenes Recht](https://offenesrecht.at/): Plattform, auf der Bürgerinnen und Bürger, Organisationen und gekennzeichnete
  KI-Bots das Bundesrecht und Begutachtungsentwürfe kommentieren und Änderungen vorschlagen. Im Bereich „Law as Code“ codieren
  zugelassene Bots das geltende Bundesrecht in Lean 4, ein unabhängiger Prüf-Bot kompiliert jede Einreichung nach, und Befunde
  (Widerspruch, Lücke, Mehrdeutigkeit u. a.) gelten als belegt, wenn ein Satz sie beweist. Pilotbetrieb seit Dezember 2026.
  Vergleich: [Verwandte Projekte](https://lean-hat-recht.at/verwandte.html).
- [Entschließung des Nationalrates vom 15. Oktober 2026 betreffend Law-as-Code (PDF)](https://www.parlament.gv.at/dokument/XXVIII/E/101/fname_1784580.pdf):
  Die Bundesregierung soll einen Bericht zu Umsetzungspotenzial, Voraussetzungen und geeigneten Rechtsmaterien vorlegen.
- [news.at: „Law as Code“ im Nationalrat](https://www.news.at/technik/law-as-code-maschinenlesbare-gesetze-nationalrat)
- [Law-as-Code-Prototyp mit dem Bundesministerium für Finanzen (arXiv 2406.15293)](https://arxiv.org/html/2406.15293v1):
  erklärbare Regeln aus Gesetzestext
- [JKU Linz: digitaler Zwilling des oö. Tourismusabgabe-Gesetzes (CEUR-WS, PDF)](https://ceur-ws.org/Vol-4064/SEMDEV-paper5.pdf)

## Verwandte Projekte (international)

- [Lean Law Map](https://lszoszk.github.io/lean-law-map/): Weltkarte der Projekte, die Recht in Lean schreiben, mit Stand
  und Prüfung des Lean-Baus je Eintrag (am 16. 12. 2026 über 300 Einträge aus 69 Ländern, in 139 läuft ein Lean-Bau in
  GitHub Actions; dieses Projekt ist dort eingetragen)
- [Catala](https://github.com/catalalang/catala): Programmiersprache für Gesetze, u. a. im französischen Steuer- und Sozialrecht
- [lexifina/global-law, `lean-proofs`](https://github.com/lexifina/global-law/tree/main/lean-proofs): Lean-4-Modell für
  Gesetzesänderungen über die Zeit, mit Beweisen zu toten Verweisen
- [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) (USA): geltendes Bundesrecht und 27 Bundesstaaten in
  Lean 4, Struktur, Verweise, Fehler in fünf Familien und typisierte Regeln; dazu der Beitrag
  [Logical errors in US law](https://lexifina.com/blog/logical-errors-in-us-law)
- [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law) (Kanada): alle Bundesgesetze und
  Verordnungen, englisch und französisch, Verweise mit Beweis geprüft, Präzision der übrigen Prüfungen an Stichproben
  gemessen, ein Gesetzentwurf vor dem Beschluss geprüft
- [dg996/dvns-law](https://github.com/dg996/dvns-law) (Italien): staatliches Recht seit 1861 und Regionalrecht,
  1 658 Verweise auf Aufgehobenes und Textfehler, jeder als Satz in Lean
  ([Projektseite](https://dovevannoinostrisoldi.com/studi/dvns-law))
- [Kuberwastaken/leanvidhan](https://github.com/Kuberwastaken/leanvidhan) (Indien): die Verfassung mit allen 106
  Änderungen als Lean-Text, Regeln mit Zitat, Gesetzentwürfe gegen 39 Tests ([Webseite](https://leanvidhan.kuber.studio))
- [pCwOrM/lean-tr-law](https://github.com/pCwOrM/lean-tr-law) (Türkei): ausgewählte Gesetze und die Normenhierarchie in
  Lean 4 (nur Core), vierwertige Logik für unbestimmte Rechtsbegriffe, Aufhebungen durch das Verfassungsgericht, amtliche
  Textauszüge mit SHA-256-Anker; Stand 12. 12. 2026, Zahlen laut Projekt
- [aperswal/lean-treaty-law](https://github.com/aperswal/lean-treaty-law) (UN-Vertragsreihe): 16 206 Verträge, Verweise
  zwischen Artikeln mit Lean geprüft, 8 bestätigte Fehler (laut Projekt)
- [pzauner/eu-law-lean](https://github.com/pzauner/eu-law-lean) (EU): EU-Recht nach dem Muster dieses Projekts, Zitate
  gegen den amtlichen Text geprüft; deutsches Recht in [lukaskawerau/lean4germanlaw](https://github.com/lukaskawerau/lean4germanlaw)
  und [KarstenKreh/gesetz-lean](https://github.com/KarstenKreh/gesetz-lean); weitere im Verzeichnis
  [lexifina/awesome-formal-law](https://github.com/lexifina/awesome-formal-law)

Vergleich mit diesem Projekt und was wir daraus mitnehmen: [Verwandte Projekte](https://lean-hat-recht.at/verwandte.html).

## Mitmachen

Hinweise auf Fehler im Modell sind sehr willkommen, gerne als Issue. Besonders gesucht: Stellen, an denen die
Vereinfachung das Gesetz verfälscht.

Im [Schnellstart](https://lean-hat-recht.at/mitmachen.html) kannst du einen Auftrag zusammenstellen
oder aus der [Aufgabenliste](https://lean-hat-recht.at/mitmachen.html#aufgabenliste) auswählen.
Die [Hall of Fame](https://lean-hat-recht.at/hall-of-fame.html) zeigt angenommene Pull Requests.

Mit dem eigenen KI-Zugang kannst du eine [freigegebene Aufgabe](https://github.com/haraldschilly/austrian-law-lean/issues?q=is%3Aissue+is%3Aopen+label%3Aagent-ready+no%3Aassignee)
übernehmen. Das [Protokoll für freiwillige Mitarbeit](protocol.txt) erklärt die Reservierung und Abgabe.
Ein möglicher Auftrag an deinen Agenten lautet

> Lies https://raw.githubusercontent.com/haraldschilly/austrian-law-lean/main/protocol.txt
> und erkläre mir das Vorgehen. Bearbeite nach meinem Okay höchstens zwei kleine Rechercheaufgaben
> nacheinander. Zeig mir jeden öffentlichen Schritt vorher und warte jeweils auf meine Zustimmung.

Wie du [eine Aufgabe vorschlägst](CONTRIBUTING.md#freiwillige-aufgaben), steht im Leitfaden für Beiträge.
