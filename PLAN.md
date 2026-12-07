# Plan

Wohin dieses Projekt will und nach welchen Regeln es wächst. Haftungsausschluss: siehe [README](README.md).
Alle rechtlichen Aussagen unten sind **Arbeitshypothesen**, bis sie gegen den RIS-Text geprüft und modelliert sind.

## Zweck

1. **Erklären (Hauptziel).** Zeigen, was beim Formalisieren über ein Gesetz sichtbar wird: Verweise, Lücken,
   versteckte Annahmen, Stellen, an denen ein unbestimmter Begriff alles entscheidet.
   Beispiel: Das Quorum des Art 44 B-VG hängt an der Zahl 183, die in der NRWO steht, nicht im B-VG.
2. **Law as Code, wo das Recht rechnet.** Ausführbare Modelle mit bewiesenen Eigenschaften, etwa ein Steuertarif
   mit dem Beweis, dass mehr Einkommen nie weniger netto bedeutet.

Prüfen im großen Stil (Lücken und Widersprüche in ganzen Rechtsgebieten) und eine wiederverwendbare Methode
ergeben sich nebenbei, sind aber nicht das Ziel.

**Nicht-Ziele:** keine Rechtsauskunft, kein Rechner für Bürgerinnen und Bürger, kein Anspruch auf Vollständigkeit
eines Modells.

**Unionsrecht: nur der Kern** (Harald, 6. 12. 2026). Der Inhalt des EU-Rechts ist uferlos und wird nicht
flächendeckend formalisiert. Modelliert werden nur der Rahmen (Rechtsakte nach Art 288 AEUV, unmittelbare
Geltung und Wirkung, Vorrang, unionsrechtskonforme Auslegung; `Grundlagen/Stufenbau`, AP 102) und einzelne
Unionsrechtsakte dort, wo ein österreichisches Modul sie braucht (etwa die DSGVO oder Richtlinien, die ein
Gesetz umsetzt).

## Wann ein Modul fertig ist

1. Zitierter Wortlaut aus dem RIS mit **Fassungsdatum** und eine Liste dessen, was **nicht** modelliert ist.
2. Mindestens ein **nicht trivialer Satz**, nicht bloß das Ausrollen einer Definition.
3. **Nicht-Leerheit:** Die Annahmen der Hauptsätze sind erfüllbar, gezeigt an einem konkreten Fall.
4. Mindestens ein **Fall aus der Rechtsprechung** (siehe unten), mit ECLI.
5. Ein **Befund** in zwei, drei Sätzen: Was hat das Formalisieren gezeigt? Er steht in der Tabelle der README.

## Struktur

```
AustrianLawLean/
  Grundlagen/      Gemeinsames (Bundesland, Uhrzeit; später Betrag, Frist, Datum)
  EStG/
    Tarif.lean
    Absetzbetraege.lean
    Faelle.lean    Testfälle aus der Rechtsprechung
  ABGB/ …
  BVG/ …
  NRWO/ …
  WrJSchG/ …       Landesgesetze ebenso: ein Ordner pro Gesetz
  Jugendschutz.lean  wählt nach dem Bundesland das Gesetz aus (`none`, wo noch nicht modelliert)
  Fragen.lean      einzelne Fragen an das Gesetz
  Faelle/          Fälle über mehrere Gesetze, eine Datei pro Fall
  Pruefungen/      Dokumentenprüfungen (Musterdokument + Gegenbeispiele gegen zwingendes Recht & OGH)
```

- **Ein Ordner pro Gesetz**, benannt nach der Abkürzung im RIS.
- **Eine Datei pro Sinneinheit**, nicht pro Paragraph. Wird eine Datei zu groß, wird sie zu einem Unterordner.
- **Verweise zwischen Gesetzen sind Imports.** Verweist das B-VG auf die NRWO, importiert `BVG/…` die Datei
  `NRWO/…`. Ein fehlender Import ist ein fehlender Verweis.
- Bezeichner deutsch, ohne Umlaute in Dateinamen (`Absetzbetraege.lean`).

## Rechtsprechung

Gerichte legen fest, wie unbestimmte Begriffe gemeint sind. Ohne sie wäre ein Modell nur unsere eigene Lesart.
Rechtsprechung kommt an drei festen Stellen vor:

1. **Als Quelle:** Im Dateikopf beim betroffenen Begriff, mit RS-Nummer und ECLI, wo ein Rechtssatz eine
   Modellierungsentscheidung begründet.
2. **Als Satz:** Ein Rechtssatz wird zu einem Lean-Satz, in derselben Datei wie die Regel, die er auslegt,
   unter der Überschrift `## Rechtsprechung`, RS-Nummer im Docstring. Lässt er sich im Modell nicht beweisen,
   ist das ein Befund und kommt auf die Liste dessen, was nicht modelliert ist.
3. **Als Testfall:** In `<Gesetz>/Faelle.lean`. Sachverhalt hinein, das Modell muss zum Ergebnis des Gerichts
   kommen. Die Datei gehört zur Bibliothek, die CI prüft sie mit.

Dazu kommen **Fälle** in `Faelle/`: ausgedachte Sachverhalte im Stil von Prüfungsfällen, deren Lösung mehrere
Gesetze und Rechtssätze braucht. Ein Fall importiert die Module, die er braucht, und beweist seine Lösung, wie sie
von offenen Umständen abhängt, und Sätze über alle Varianten. Echte Prüfungsangaben werden nicht übernommen;
Sachverhalte aus Gerichtsentscheidungen dürfen verwendet werden (Entscheidungen sind nach § 7 Abs 1 UrhG frei).
Jeder Fall nennt im Kopf die verwendeten Normen mit Dokumentnummer und was nicht modelliert ist. Auf der Webseite
hat jeder Fall einen Abschnitt auf der Seite „Fälle“.

Dazu kommen **Dokumentenprüfungen** in `Pruefungen/`: konkrete (frei erfundene) Dokumente wie Vereinsstatuten
oder Mietverträge, die als Datenstruktur abgebildet und zweistufig geprüft werden — zuerst auf Vollständigkeit
der gesetzlichen Pflichtinhalte, dann auf Rechtskonformität gegen zwingendes Gesetzesrecht und
OGH-Rechtsprechung, samt gezielten fehlerhaften Gegenbeispielen. Auf der Webseite hat jede Prüfung einen
Abschnitt auf der Seite „Prüfungen“.

Auswahl: Höchstgerichte (OGH, VfGH, VwGH). Zwei, drei gezielt gewählte Fälle pro Modul, abgefragt mit
`tools/ris.py judikatur`, nicht als Massenabruf. Das BFG ist über die OGD-Schnittstelle des RIS nicht abrufbar;
im Steuerrecht stützen wir uns daher auf VwGH und VfGH.

## Grundsätze der Modellierung

- **Fassung:** Jedes Modell gilt für eine Fassung, das Datum steht im Dateikopf. Jährlich angepasste Werte
  (etwa Tarifstufen) sind Parameter, ein konkretes Jahr ist eine Instanz davon.
- **Geld** in ganzen Cent als `Int`. `Rat` nur für Quoten und Anteile.
- **Unbestimmte Rechtsbegriffe und Ermessen** sind Parameter und werden nicht ausdefiniert.
- **Gemeinsame Bausteine** erst, wenn zwei Module dasselbe brauchen.
- **Personen und Kontext.** Jedes Modul legt fest, was es über eine Person wissen muss (wie
  `Wahlrecht.Person`), statt einer großen Person für alles. Gemeinsame Begriffe (Bundesland, Datum,
  Lebensalter an einem Tag, Staatsbürgerschaft) kommen nach `Grundlagen/`. Für Fragen über mehrere Gesetze
  gibt es einen allgemeinen Sachverhalt mit vielen Eigenschaften und pro Modul eine Übersetzung in dessen
  Sicht. Welcher Zeitpunkt und welcher Ort zählt (Wahltag oder Stichtag, Wohnsitz oder Aufenthalt), steht im
  jeweiligen Gesetz und wird nicht vorausgesetzt.
- **Landesrecht** ist über das RIS genauso abrufbar (`LrKons`). Wo neun Landesgesetze dieselbe Frage regeln
  (etwa der Jugendschutz), wird jedes einzeln modelliert; Sätze über alle Länder zeigen dann, ob und wo sie
  sich unterscheiden.
- **Kein Mathlib**, solange es ohne geht. Lean-Core hat `Int`, `Rat`, `omega` und `grind` (lineare Arithmetik).
  Neu bewerten, falls nichtlineare Beweise zu mühsam werden.

## Aktualität

Gesetze ändern sich laufend. [`stand.json`](stand.json) hält fest, was wir modellieren und welchen Stand wir
kennen:

- `normen`: jede modellierte Bestimmung mit Gesetzesnummer und der Dokumentnummer (`NOR…`) der zitierten
  Fassung. Jede Fassung hat im RIS eine eigene Dokumentnummer. `bekannt` listet weitere Fassungen, die wir
  schon gesichtet haben (etwa eine angekündigte künftige Fassung), `notiz` was dabei herauskam.
- `judikatur`: beobachtete Normen pro Gericht; `gesichtet` hält Dokumente fest, die schon angesehen wurden.
- `abdeckung`: Gesetze, die vollständig bearbeitet werden. Jede Bestimmung hat einen Status: `modelliert`,
  `modelliert: <Einschränkung>`, `nicht modelliert: <Grund>`. Der Abgleich zählt sie und meldet Bestimmungen,
  die neu dazukommen oder wegfallen.
- `stand`: bis zu diesem Tag ist alles aufgearbeitet. `geprueft` und `offen`: letzter Abgleich und was dabei
  liegen blieb.

Abgleich: `python3 tools/ris.py stand` meldet
1. eine neue **geltende Fassung** einer Bestimmung,
2. **angekündigte Fassungen**, die schon kundgemacht sind, aber später in Kraft treten (über die Kette der
   Außerkrafttretensdaten),
3. **Rechtsprechung**, die seit dem Stand ins RIS kam oder geändert wurde (Rechtssätze ändern sich, wenn sich
   eine neue Entscheidung auf sie stützt).

Pro Norm sind das eine bis zwei Abfragen, kein Massenabruf. Mit `--speichern` landet das Ergebnis in
`stand.json`; ist nichts offen, rückt `stand` auf heute vor.

Zusätzlich sucht `python3 tools/ris.py aenderungen --tage 30 --pakete` im Bundesgesetzblatt (`BgblAuth`) nach
neuen Bundesgesetzen und Novellen und ordnet sie direkt als Aktualisierungs- oder Ergänzungs-Arbeitspakete ein.
Jede eingepflegte Gesetzesänderung erhält einen Vorher/Nachher- oder Grenzfall-Test in
[`AustrianLawLean/Aenderungen.lean`](AustrianLawLean/Aenderungen.lean); die Werkzeug- und
`stand.json`-Konsistenz prüft `python3 verify/test_ris.py`. Regeln für autonome Agenten stehen in
[`AGENTS.md`](AGENTS.md).

Aufarbeiten heißt: die Änderung lesen, das Modell anpassen oder begründen, warum es unberührt bleibt, dann
die neue Dokumentnummer als `dokumentnummer` (Modell zitiert sie) oder unter `bekannt` (gesichtet, Modell
unberührt) eintragen, gesichtete Rechtsprechung mit ihrem Schlüssel unter `gesichtet`. Dann erneut
`--speichern`. Die Quellenprüfung stellt sicher, dass jede in einer Lean-Datei zitierte Dokumentnummer in
`stand.json` steht.

Neue Bestimmungen in einem Gesetz, die wir noch nicht modellieren, erfasst der Abgleich nur für Gesetze unter
`abdeckung`.

Der Abgleich läuft von Hand, vorläufig nicht automatisiert (kein geplanter Lauf, keine Issues).

## Reihenfolge und Langfrist-Plan (Ringe bis zum Leuchtturm-Ziel 100 %)

**Leuchtturm-Ziel (Stretch Goal):** Langfristig 100 % der österreichischen Gesetze in Lean samt
Beispielfragen, Prüfungsfällen, Dokumentenprüfungen und laufender Aktualisierung gegen das RIS.
**Priorisierung:** Von den alltagsnächsten Gesetzen für **natürliche Personen** (Ring 1) über
Verwaltung und Soziales (Ring 2) bis zu **juristischen Personen und Wirtschaftsrecht** (Ring 3).

### Bisher erledigt (Basis)

1. ~~**Werkzeuge & Änderungs-Check:**~~ `tools/ris.py` (`bestimmung`, `gesetz`, `judikatur`, `stand`,
   `aenderungen` über `BgblAuth`), Offline-Tests `verify/test_ris.py`, Änderungstests `Aenderungen.lean`,
   Agenten-Leitfaden `AGENTS.md`.
2. ~~**EStG (§ 33 Abs 1, 2, 3a, 4–8, § 39 Abs 3):**~~ Tarif (`EStG/Tarif.lean`) und Absetzbeträge /
   Familienbonus Plus 2026 & 2027 (`EStG/Absetzbetraege.lean`) samt VO 2027. *(Offen: Progressionsvorbehalt
   als Mathlib-Prüfstein.)*
3. ~~**Altersgrenzen im Bundesrecht:**~~ `Grundlagen/Lebensalter`, `ABGB/Geschaeftsfaehigkeit` inkl. § 171,
   `ABGB/Testierfaehigkeit`, `EheG/Ehefaehigkeit`, `JGG/Strafmuendigkeit`, `FSG/Mindestalter`,
   `KJBG/Altersgrenzen`, Übersicht `Altersgrenzen.lean`, Fall 2.3 `Faelle/Lehrling.lean`.
4. ~~**Jugendschutz (alle neun Bundesländer):**~~ Wien vollständig (`WrJSchG`), übrige acht Länder im
   Querschnitt (Ausgehzeiten, Alkohol, Tabak), Ländervergleich `Jugendschutz.lean`.
5. ~~**Vereinsgesetz 2002 & Prüfung 1 (Vereinsstatuten):**~~ `VerG/Statuten.lean`, `Pruefungen/Vereinsstatuten.lean`,
   Webseite `pruefungen.html`.
6. ~~**Mietrecht & Prüfung 2 (Wohnungsmietvertrag):**~~ `MRG/Mietvertrag.lean`, `Pruefungen/Mietvertrag.lean`.
7. ~~**NRWO (Wahlrecht & Mandatsverteilung):**~~ `NRWO/Wahlrecht.lean`, `NRWO/Mandatsverteilung.lean`
   (inkl. Verlagerung von `mitglieder := 183` aus `BVG/Verfassungsgesetz.lean`).
8. ~~**Eigentum & Wohnungseigentum (Einstieg):**~~ `ABGB/Eigentum.lean`, `WEG/Beschluss.lean`, Fall 4.1 `Faelle/EBike.lean`.

### Ring 1 — Alltag natürlicher Personen (erledigte Arbeitspakete 1–5)

- ~~**AP 1 — Strafrecht (StGB: Allgemeiner Teil & Alltagsdelikte):**~~ Erledigt (`StGB/AllgemeinerTeil.lean`
  für §§ 3, 7, 10, 15, 16, 17, 57 StGB, `StGB/Delikte.lean` für §§ 83, 84, 88, 105, 107, 125–129, 141, 142,
  146, 147 StGB samt neun OGH-Rechtssätzen, Fall 6.1 `Faelle/EinbruchUndNotwehr.lean` im Zusammenspiel mit
  `JGG/Strafmuendigkeit` und vier neuen Fragen).
- ~~**AP 2 — Verbraucherrecht, Fernabsatz & Gewährleistung (FAGG, ABGB §§ 922–933b, VGG, KSchG):**~~
  Erledigt (`FAGG/Verbraucherkauf.lean` für FAGG §§ 11, 12, 14, 15, 18, VGG §§ 3, 10–12 inkl. „Recht auf
  Reparatur“ 2026 § 10 Abs 2a, ABGB §§ 922, 924, 932, 933, KSchG § 9 samt sechs OGH-Rechtssätzen,
  **Prüfung 3** `Pruefungen/OnlineShopAGB.lean`, Änderungstest 6 in `Aenderungen.lean` und vier Fragen).
- ~~**AP 3 — Gesetzliche Erbfolge, Pflichtteil, Erbunwürdigkeit, grober Undank & Schenkungsanrechnung
  (ABGB §§ 539–542, 730–789, 948–949; StGB § 166):**~~ Erledigt (`ABGB/Erbrecht.lean`,
  `ABGB/Erbunwuerdigkeit.lean`, `ABGB/Schenkungsanrechnung.lean` samt siebzehn OGH-Rechtssätzen;
  **Fall 1.2** `Faelle/ErbfallPatchwork.lean`, **Fall 1.3** `Faelle/GroberUndankUndEnterbung.lean`,
  **Fall 1.4** `Faelle/SchenkungVorDemTod.lean` und neun Fragen; Fall 6.2 `Faelle/Prothese.lean`
  ebenfalls umgesetzt).
- ~~**AP 4 — Arbeitsrecht für Arbeitnehmer (AngG, ABGB § 1159, UrlG, AZG, AVRAG):**~~ Erledigt
  (`AngG/Arbeitsvertrag.lean` für AngG §§ 20, 22, 25–27, ABGB § 1159 inkl. Abs 6 für freie
  Dienstnehmer ab 1. 1. 2026, UrlG §§ 2, 4, 5, 7, 12, AZG §§ 3, 9–12, AVRAG § 2 i. d. F. 2024
  samt acht OGH-Rechtssätzen und expliziten Kollektivvertrags-Parametern; **Prüfung 4**
  `Pruefungen/Arbeitsvertrag.lean`, Änderungstest 7 in `Aenderungen.lean` und vier Fragen).
- ~~**AP 5 — Straßenverkehr & Kfz (StVO, FSG, KFG):**~~ Erledigt (`StVO/Alkohol.lean` für StVO §§ 5,
  99 Abs 1–1b und FSG §§ 4 Abs 7, 14 Abs 8, 20 Abs 4, 26, 37a; `StVO/Geschwindigkeit.lean` für StVO
  §§ 20, 99 Abs 2d–2f und FSG §§ 4 Abs 6, 7 Abs 3, 26 Abs 2a–4; `StVO/Vorrang.lean` für § 19 StVO;
  `FSG/Vormerksystem.lean` für §§ 30a, 30b FSG; `FSG/Entziehung.lean` samt VwGH Ra 2025/11/0054 und
  Ra 2025/11/0097; `KFG/Begutachtung.lean` für § 57a Abs 3 KFG in der Fassung bis und ab 19. Mai 2027
  samt § 132 Abs 37; **Fall 6.3** `Faelle/Verkehrskontrolle.lean`, Änderungstest 8 in `Aenderungen.lean`
  und fünf Fragen). Offen: **KHVG** (Mindestversicherungssummen, Direktanspruch) und § 99 Abs 2 lit c
  StVO, wiederholte Z-3-Übertretungen, Beschlagnahme und Verfall von Fahrzeugen.
- Offene kleinere Reste aus Ring 1 (je bei passender Gelegenheit, kein eigenes AP): Meldegesetz
  (39), Patientenverfügungs-Gesetz (25), Erwachsenenschutz (ABGB §§ 239 ff), Schadenersatz-Grundstruktur
  (§§ 1295 ff ABGB über die vorhandenen §§ 1295, 1323, 1325 hinaus), VerG-Rest, LVwG-Wien-Testfälle zum
  WrJSchG, KHVG 1994 (53) aus AP 5.

### Wo wir stehen (RIS-Zählung vom 4. Dezember 2026)

Im RIS gelten 158 977 konsolidierte Dokumente im Bundesrecht (57 607 in Bundesgesetzen, 38 985 in
Verordnungen, 617 in Verfassungsgesetzen) und 110 533 im Landesrecht (Wien 8 809). Ein Dokument ist
meist ein Paragraph oder Artikel. Mit 220 Bestimmungen in 32 Gesetzen deckt das Projekt also rund
0,1 % des Ganzen ab, rund 0,4 % der Bundesgesetze.

Die Paragraphenquote ist für das Projekt aber die falsche Messgröße: Wenige hundert Bestimmungen
entscheiden die Fragen, die Menschen tatsächlich stellen (Wie lange Karenz? Darf mein Kind mit einem
Fünfer aufsteigen? Was kostet der Wohnungskauf neben dem Kaufpreis?). Die Arbeitspakete unten
nehmen aus jedem Gesetz die 10 bis 30 Bestimmungen, die solche Antworten rechnen, nicht das ganze
Gesetz. Die Zahl in Klammern nach einem Gesetz ist sein Umfang in RIS-Dokumenten am 4. 12. 2026;
sie zeigt, wie viel für spätere Vollständigkeit übrig bleibt.

**Wichtig:** Die Paragraphenlisten unten sind Kandidaten aus der Planung, nicht geprüftes Recht. Zu
Beginn jedes Arbeitspakets wird mit `tools/ris.py gesetz` und `bestimmung` geprüft, welche
Bestimmungen gelten, wie sie nummeriert sind und welche Novellen anstehen (`ris.py aenderungen`).
Ein AP ist so groß wie eine Sitzung; ist es zu groß, wird es geteilt (a/b), nicht verdichtet.

**Arbeitsweise ab 4. 12. 2026 (Entscheidung Harald): Breite vor Tiefe.** Alle Pakete unten werden
formalisiert, schlicht und ehrlich statt vollständig im Detail; Reviews und Vertiefung folgen später,
die fachliche Kontrolle ist Sache von Fachleuten. Die Pakete bearbeiten Subagenten nach `PAKET.md`,
mehrere gleichzeitig; jeder legt nur eigene Dateien an und übergibt das Gemeinsame in
`paket/APnn.json`. Der Hauptagent pflegt es mit `tools/integrieren.py` ein, prüft mit dem ganzen
Gate und committet je Paket. Pflicht bleiben RIS-Zitate (`tools/zitate.py`), Nicht-Leerheit und
Fragen (`AustrianLawLean/Fragen/<Thema>.lean`).

### Ring 1 — Menschen: Wohnen, Eigentum, Schule, Studium, Arbeit, Familie, Schulden (nächste Arbeitspakete)

- ~~**AP 6 — Eigentum, Miteigentum & Nachbarn (ABGB):**~~ Erledigt (`ABGB/Dienstbarkeiten.lean`, `ABGB/Miteigentum.lean`, `ABGB/Nachbarrecht.lean`, `Faelle/GeerbtesHaus.lean`, `Fragen/Nachbarn.lean`). Offen: Eigentumsklage und Besitzschutz im Detail, Ersitzung, Grundbuch (AP 7), Fruchtgenuss und Gebrauchsrecht im Einzelnen, Erlöschen von Dienstbarkeiten, Vorkaufsrechte unter Miteigentümern, Kündigung durch die Mehrheit (RS0013440), Verwalter und Rechnungslegung (§ 837), Realteilung nach § 841, Wegehalterhaftung § 1319a, Baumschutzrecht der Länder, Wohnungseigentum (WEG). *Ursprünglicher Plan:* Eigentum und Eigentumsfreiheitsklage (§§ 353 ff,
  § 523), Nachbarrecht (§ 364 Abs 2 Immissionen, § 364 Abs 3 Entzug von Licht und Luft, § 422 Äste und
  Wurzeln), Miteigentum und Gemeinschaft (§§ 825 ff; Mehrheit nach Anteilen § 833, wichtige
  Veränderungen § 834, Teilungsanspruch § 830, Zivilteilung § 843), Dienstbarkeiten (§§ 472 ff,
  Wohnungsrecht § 521), Gebäudehaftung § 1319. *Lieferung:* `ABGB/Miteigentum.lean`,
  `ABGB/Nachbarrecht.lean`, **Fall „Das geerbte Haus zu dritt“** (anschließend an Fall 1.2), Fragen zum
  Nachbarbaum und zum Vermieten durch einen Miteigentümer.
- ~~**AP 7 — Immobilienkauf, Grundbuch & Nebenkosten:**~~ Erledigt (`ABGB/Kauf.lean`, `ABGB/Pfandrecht.lean`, `EStG/Immobilienertragsteuer.lean`, `Faelle/ErsteWohnung.lean`, `Fragen/Wohnungskauf.lean`, `GBG/Eintragung.lean`, `GBG/Rangordnung.lean`, `GGG/Eintragungsgebuehr.lean`, `GrEStG/Steuer.lean`, `MaklerG/Provision.lean`, `Pruefungen/Wohnungskaufvertrag.lean`). Offen: GrEStG: Zusammentreffen vertikaler und horizontaler Zusammenrechnung (Aufteilung der Stufen nach Grundstückswerten, VwGH Ro 2023/16/0008), land- und forstwirtschaftliche Grundstücke (Einheitswert), Betriebsübergabe-Freibetrag (§ 3 Abs 1 Z 2), Umgründungen, Anteilsvereinigung, Stiftungen, Wertermittlung (§ 6 Abs 4), Gegenleistung im Einzelnen (§ 5 Abs 2, 3). GGG: Eingabengebühr (TP 9 lit a), Vormerkung (Z 2), Anmerkungen und Ermäßigungen, Rundung. GBG: Verfahren (§§ 94 ff), Vormerkung und Rechtfertigung, Löschung, Aufsandungserklärung in besonderer Urkunde (§ 32 Abs 2), Rangordnungserklärung (§ 53 Abs 4). EStG: Verluste (§ 30 Abs 7), Regelbesteuerungsoption, betriebliche Veräußerung, Umwidmungszuschlag, § 30c. MaklerG: Höchstsätze der Immobilienmaklerverordnung, Doppelmakler (§ 6 Abs 5), Verwaltungsstrafen. Lastenfreistellung, Treuhand und Wohnungseigentum (WEG) im Kaufvertrag. *Ursprünglicher Plan:* ABGB Kauf (§§ 1053 ff), Titel und Erwerbsart
  (§§ 425, 431), Hypothek (§§ 447 ff); Allgemeines Grundbuchsgesetz 1955 (147: Eintragungsgrundsatz
  § 4, Arten der Eintragung §§ 8 ff, Urkunden §§ 26 ff mit Aufsandungserklärung § 32, Rangordnung
  §§ 53 ff); Grunderwerbsteuergesetz 1987 (21: §§ 1, 3, 4, 7 samt Stufentarif in der Familie);
  Gerichtsgebührengesetz (68: Eintragungsgebühr TP 9); EStG § 30 (Immobilienertragsteuer,
  Hauptwohnsitzbefreiung); Maklergesetz (46: §§ 6, 7, 17a Erstauftraggeberprinzip). *Lieferung:*
  `GBG/Eintragung.lean`, `GrEStG/Steuer.lean`, **Prüfung „Kaufvertrag über eine
  Eigentumswohnung“** (Aufsandungserklärung, Beglaubigung, Lastenfreistellung, Treuhand),
  **Fall „Die erste Wohnung“** mit berechneten Nebenkosten (GrESt, Eintragungsgebühr, Provision).
  Grundverkehrsgesetze der Länder als späterer Ländervergleich.
- ~~**AP 8 — Wohnungseigentum vertiefen (WEG 2002, 70):**~~ Erledigt (`Faelle/Wallbox.lean`, `Fragen/Wohnungseigentum.lean`, `Pruefungen/Umlaufbeschluss.lean`, `WEG/Aenderung.lean`, `WEG/Ausschluss.lean`, `WEG/Begruendung.lean`, `WEG/Beschluss.lean`, `WEG/Frist.lean`, `WEG/Minderheit.lean`, `WEG/Partnerschaft.lean`, `WEG/Verwaltung.lean`). Offen: AP 8 bleibt offen bei: Verwaltervertrag und Bestellung (§§ 19, 21 bis 23), Abrechnung und Rücklagenverwaltung (§§ 31 Abs 2 bis 4, 34), Gemeinschaftsordnung und Vereinbarungen (§§ 17, 26, 38), Wohnungseigentum an Zubehör (§ 2 Abs 3, § 5 Abs 3 und 4), Wohnungseigentumsorganisator (§§ 37 ff), vorläufiges Wohnungseigentum (§§ 40 ff), gerichtliches Verfahren (§§ 52 ff), Heizkosten (HeizKG), Erhaltung und Verbesserung (§ 28 Abs 1 Z 1, § 3 MRG), Änderungen im Bestand aneinandergrenzender Objekte (§ 16 Abs 4), Zusammentreffen von Verbrauchsbeschluss, Vereinbarung und Altmieter bei § 32, Stimmrechtsausschluss und Mehrheitsberechnung (§ 24 Abs 3), Zustimmungsfiktion in anderen Gesetzen (MRG). *Ursprünglicher Plan:* Begriffe und Begründung (§§ 2, 3, 5),
  Nutzwert (§ 9), Eigentümerpartnerschaft und Tod eines Partners (§§ 13, 14), Änderungen durch einen
  Eigentümer (§ 16), Verwalter (§ 20), Willensbildung und Minderheitsrechte (§§ 24–30, an das
  vorhandene `WEG/Beschluss.lean` anschließend), Rücklage (§ 31), Aufteilungsschlüssel (§ 32),
  Ausschluss (§ 36). *Lieferung:* **Prüfung „Umlaufbeschluss der Eigentümergemeinschaft“**,
  Fall „Wallbox in der Tiefgarage“, Fragen zur Betriebskostenaufteilung.
- ~~**AP 9 — Miete vertiefen & Makler (MRG, Richtwertgesetz):**~~ Erledigt (`Faelle/Altbauwohnung.lean`, `Fragen/Miete.lean`, `MRG/Abloese.lean`, `MRG/Anwendungsbereich.lean`, `MRG/Eintritt.lean`, `MRG/Kuendigung.lean`, `MRG/Mietzins.lean`, `MRG/Wertsicherung.lean`, `Pruefungen/Mietzins.lean`, `RichtWG/Richtwert.lean`). Offen: MRG: §§ 2 bis 11 (Haupt- und Untermiete, Erhaltung, Verbesserung), §§ 12a (Unternehmensveräußerung), 13 (Wohnungstausch), 15 bis 26 (Mietzins, Betriebskosten), 16b (Kaution: nur in Prüfung 2), 29 (Befristung: nur in Prüfung 2), 31 bis 37, Erhöhungen nach §§ 18 ff, Übergangsrecht vor 1994. Richtwerte ab 1.4.2024 und deren Kundmachung (nicht im RIS, Statistik Österreich), Kategoriebeträge nach Valorisierung, Mietrechtsgesetz-Verfahren (AußStrG), Kündigungsgründe Z 2, 7, 10 bis 16, WGG § 20. Wertsicherung: Altverträge (§ 4 MieWeG), Betragsklauseln. *Ursprünglicher Plan:* Anwendungsbereich Voll-, Teil- und
  Ausnahme (§ 1 Abs 2–5), Hauptmietzins (§ 16: Richtwert, Kategorie, Befristungsabschlag), Eintritt
  nach dem Tod (§ 14), Abtretung (§ 12), verbotene Ablösen (§ 27), Kündigungsgründe (§ 30) und
  Verfahren (§ 33); Richtwertgesetz (13); Wertsicherung nach den Mietrechtsnovellen 2025/2026 (vorher mit
  `ris.py aenderungen` prüfen). *Lieferung:* `MRG/Mietzins.lean`, Erweiterung von Prüfung 2, Fall
  „Altbauwohnung in Wien, befristet“.
- ~~**AP 10 — Schule:**~~ Erledigt (`APflG/Ausbildungspflicht.lean`, `Faelle/ZweiFuenfer.lean`, `Fragen/Schule.lean`, `SchPflG/Schulpflicht.lean`, `SchUG/Aufsteigen.lean`, `SchUG/Fernbleiben.lean`, `SchUG/Widerspruch.lean`, `SchZG/Schuljahr.lean`). Offen: Semestrierte Oberstufe (§ 25 Abs 10 und 11, § 23 ab 10. Schulstufe), 1. und 2. Schulstufe, Sonderschulen, leistungsdifferenzierte Gegenstände, Wiederholungsprüfung beim Schulartwechsel (§ 23 Abs 2 und 3), Notenbildung (§ 18, § 20), Berufsschulpflicht (SchPflG §§ 20 ff), Schulorganisationsgesetz als Parameter, Strafverfahren, Höchstdauer des Schulbesuchs (§ 32). Neue Fassungen ab 1. September 2027 von SchUG §§ 18, 20, 45, 71 sind kundgemacht und noch nicht modelliert. *Ursprünglicher Plan:* Schulpflichtgesetz 1985 (34: §§ 1–3, 5, 9 Fernbleiben, 11 häuslicher Unterricht,
  24 Strafen), Ausbildungspflichtgesetz (22: Ausbildungspflicht bis 18), Schulunterrichtsgesetz (212:
  Leistungsbeurteilung § 18, Frühwarnung § 19, Zeugnis § 22, Wiederholungsprüfung § 23, Aufsteigen
  § 25, Wiederholen § 27, Fernbleiben § 45, Widerspruch §§ 70, 71), Schulorganisationsgesetz (122)
  nur als Parameter (Schularten, Dauer), Schulzeitgesetz (Ferien). Pädagogisches Ermessen bleibt
  Parameter. *Lieferung:* `SchUG/Aufsteigen.lean`, `SchPflG/Schulpflicht.lean`, **Fall „Zwei Fünfer im
  Juni“**, Fragen: Aufsteigen mit einem Nicht genügend, Dauer der Schulpflicht, häuslicher Unterricht.
- ~~**AP 11 — Universität & Studienförderung:**~~ Erledigt (`Faelle/Studienwechsel.lean`, `Fragen/Studium.lean`, `HSG/Beitrag.lean`, `StudFG/Beihilfe.lean`, `StudFG/Studienwechsel.lean`, `UG/Pruefungen.lean`, `UG/Studienbeitrag.lean`, `UG/Studium.lean`). Offen: UG § 51 (Begriffe), §§ 63, 64 (Zulassung), § 67 (Beurlaubung), §§ 59b, 78, 79; Studienbeitragsverordnung (Semesterzählung bei Wechsel, Erweiterungsstudien); StudFG §§ 8 bis 15, 19, 21 bis 25, 27 bis 29 (Einkommen, Bemessung, Eltern), § 26 Abs 8, Fahrtkostenzuschuss; Familienbeihilfe nach § 17 StudFG (FLAG); Studiengebühren der Fachhochschulen und Pädagogischen Hochschulen; Höhe des ÖH-Beitrags 2026/27 (nicht im Gesetzestext). *Ursprünglicher Plan:* Universitätsgesetz 2002 (198: Begriffe § 51, ECTS § 54,
  Mindeststudienleistung § 59a, Zulassung §§ 61–64, StEOP § 66, Erlöschen § 68, Prüfungen und
  Wiederholungen §§ 76–79, Studienbeitrag und Erlass §§ 91, 92), Studienförderungsgesetz 1992 (88:
  Voraussetzungen §§ 6, 7, Studienwechsel § 17, Studienerfolg §§ 18, 20, Höhe §§ 30–32, Rückforderung),
  Hochschülerinnen- und Hochschülerschaftsgesetz 2014 (72) nur für den ÖH-Beitrag. *Lieferung:*
  `UG/Studium.lean`, `StudFG/Beihilfe.lean`, **Fall „Studienwechsel nach drei Semestern“**, Fragen:
  wie oft eine Prüfung wiederholt werden darf, wann Studienbeitrag fällig ist.
- ~~**AP 12 — Arbeit II: Krankenstand, Kündigungsschutz & Abfertigung:**~~ Erledigt (`AngG/AbfertigungAlt.lean`, `AngG/Entgeltfortzahlung.lean`, `ArbVG/Kuendigungsanfechtung.lean`, `BAG/Aufloesung.lean`, `BMSVG/Abfertigung.lean`, `EFZG/Krankenstand.lean`, `Faelle/KrankenstandKuendigung.lean`, `Fragen/Krankenstand.lean`, `GlBG/Beendigung.lean`). Offen: EFZG: Kur- und Rehabilitationsaufenthalte, Betriebsübergang, Kalenderjahr-Umstellung, Krankengeld (ASVG). AngG § 23a: Pension, Invalidität, Väter. BMSVG: Selbständigenvorsorge, Übertritt nach § 47, Kleinstanwartschaften. ArbVG: Entlassungsanfechtung (§ 106), ältere Arbeitnehmer (§ 105 Abs 3a, 3b), Klagsrücknahme, Rechtsfolgen der Anfechtung. GlBG: Behinderung (Schlichtung), Höhe des Schadenersatzes, Verhältnis zu ArbVG. BAG: Entlassungsfristen, Rechtsfolgen unberechtigter Auflösung, § 15a Abs 8, Behaltefrist (§ 18). Rechtsprechung des OGH zu §§ 8, 9 AngG und § 105 ArbVG nicht aufgenommen. *Ursprünglicher Plan:* Entgeltfortzahlungsgesetz (13:
  §§ 2, 4, 5) und AngG §§ 8, 9 (Angestellte), Betriebliches Mitarbeiter- und Selbständigenvorsorgegesetz
  (94: Beitrag § 6, Anspruch § 14, Verfügung § 17), Abfertigung alt (AngG § 23) für Altverträge,
  Arbeitsverfassungsgesetz (285: Kündigungsanfechtung §§ 105–107), Gleichbehandlungsgesetz
  (Privatwirtschaft: Diskriminierungsverbot, Fristen), Berufsausbildungsgesetz (143: Auflösung des
  Lehrverhältnisses §§ 15, 15a). *Lieferung:* `EFZG/Krankenstand.lean`, `BMSVG/Abfertigung.lean`,
  **Fall „Krankenstand, dann Kündigung“** an Prüfung 4 anschließend.
- ~~**AP 13 — Familie & Familienleistungen:**~~ Erledigt (`ABGB/Obsorge.lean`, `ABGB/Unterhalt.lean`, `EheG/Aufteilung.lean`, `EheG/Scheidung.lean`, `FLAG/Familienbeihilfe.lean`, `Faelle/EinKindKommt.lean`, `Fragen/Familie.lean`, `KBGG/Kinderbetreuungsgeld.lean`, `MSchG/Mutterschutz.lean`, `VKG/Karenz.lean`). Offen: Ehegesetz: Verschuldensgründe §§ 47, 48 im Einzelnen, Ehewohnung § 87, Unterhalt nach Scheidung (§§ 66 ff); ABGB: Doppelresidenz, Großeltern- und Elternunterhalt (§§ 232, 234), Unterhaltsvorschuss; MSchG: Entlassungsschutz § 12, Wochengeld, Karenz-Meldefristen, aufgeschobene Karenz § 15b, Teilzeit im Einzelnen; VKG: Vater ohne Anspruch der Mutter, Elternteilzeit § 8; KBGG: Einkünfte § 8 mit 30-Prozent-Zuschlag, § 8b, Z 5 der Höhe (Selbständige), Härtefälle, jährliche Anpassung nach § 108f ASVG; FLAG: weitere Gründe der Verlängerung (lit c bis e, g bis l), Studienbehinderung, § 2a, Waisen; Kinderabsetzbetrag. *Ursprünglicher Plan:* Ehegesetz (142: Scheidungsgründe §§ 49, 55, einvernehmlich
  § 55a, Aufteilung mit Ehewohnung §§ 81 ff), ABGB Unterhalt (§ 94 Ehegatten, § 231 Kinder; die
  Prozentsatzmethode der Rechtsprechung als Lehre/Parameter), Obsorge und Kontaktrecht (§§ 177–187),
  Mutterschutzgesetz 1979 (63: Beschäftigungsverbot § 3, Kündigungsschutz § 10, Karenz § 15,
  Elternteilzeit § 15h), Väter-Karenzgesetz (34), Kinderbetreuungsgeldgesetz (rund 60: Konto- und
  einkommensabhängiges Modell, Partnerschaftsbonus), Familienlastenausgleichsgesetz 1967 (119:
  Familienbeihilfe §§ 2, 8, 10). *Lieferung:* **Fall „Ein Kind kommt“** (Mutterschutz, Karenzteilung,
  Kinderbetreuungsgeld, Familienbeihilfe, mit dem vorhandenen Familienbonus Plus), Fragen zur
  einvernehmlichen Scheidung.
- ~~**AP 14 — Schulden, Pfändung & Privatkonkurs:**~~ Erledigt (`EO/Existenzminimum.lean`, `EO/Unterhaltsexekution.lean`, `Faelle/Lohnpfaendung.lean`, `Fragen/Schulden.lean`, `IO/Abschoepfung.lean`, `IO/Schuldenregulierung.lean`, `VKrG/Verbraucherkredit.lean`). Offen: Abgleich der Rundungsannahmen mit der amtlichen Existenzminimum-Tabelle des Justizministeriums (je Person abgerundeter Unterhaltsgrundbetrag, Steigerungsbetrag gemeinsam gerundet). § 292 ff EO (Zusammenrechnung, Herabsetzung nach § 292b), § 206 IO (Exekutionssperre), Insolvenzverfahren selbst, § 214 ff IO (Wirkung der Restschuldbefreiung), Fristberechnung nach § 902 ABGB im VKrG, verbundene Kreditverträge (§ 26 VKrG), § 20 Informationspflichten. *Ursprünglicher Plan:* Exekutionsordnung (631: unpfändbarer Freibetrag
  §§ 290 ff, insbesondere § 291a, und die Besonderheiten bei Unterhaltsexekution), Insolvenzordnung (399:
  Schuldenregulierungsverfahren §§ 181 ff, Zahlungsplan §§ 193 ff, Abschöpfungsverfahren
  §§ 199 ff), Verbraucherkreditgesetz 2026 (50: Rücktritt, vorzeitige Rückzahlung). *Lieferung:*
  `EO/Existenzminimum.lean` (Tabellen als Parameter samt Kundmachung), **Fall „Lohnpfändung mit zwei
  Unterhaltspflichten“**.

### Ring 2 — Bürger gegenüber Verwaltung, Staat und Sozialsystem

- ~~**AP 15 — Bauen am eigenen Grund (Landesrecht, Ländervergleich):**~~ Erledigt (`Bauordnung.lean`, `BgldBauG/Querschnitt.lean`, `Faelle/Gartenhaus.lean`, `Fragen/Bauen.lean`, `Grundlagen/Bauen.lean`, `KBO/Querschnitt.lean`, `NOeBO/Querschnitt.lean`, `OoeBauO/Querschnitt.lean`, `SbgBauPolG/Querschnitt.lean`, `StmkBauG/Querschnitt.lean`, `TBO/Querschnitt.lean`, `VbgBauG/Querschnitt.lean`, `WrBO/Querschnitt.lean`). Offen: Schutzzonen und Ortsbild sind nur für Wien, NÖ und Salzburg modelliert, in den übrigen Ländern ergibt Schutzzone none. Schwimmbecken (Salzburg, Tirol), Photovoltaik (Tirol, Burgenland), Carport (NÖ, Salzburg, Tirol, Vorarlberg) none. Weitere Vorhaben (Zu- und Umbauten, Abbruch, Wärmepumpen, Terrassen, Pergolen), Gartenhäuser außerhalb des Baulands, mehrere Vorhaben je Wohnung, Bauvorschriften (Abstände, Höhen), Strafen bei Schwarzbau, Bauführerpflicht. Kurzbezeichnungen für Judikaturabfrage in Wien und Kärnten ergaben keine Treffer: händisch nachprüfen. *Ursprünglicher Plan:* Bewilligungspflicht,
  Bauanzeige und bewilligungsfreie Vorhaben (Gartenhaus, Pool, Photovoltaik, Carport) in allen neun
  Bauordnungen, Wien vollständig, die übrigen Länder im Querschnitt wie beim Jugendschutz.
  *Lieferung:* `Bauordnung.lean` (Ländervergleich), Fragen „Brauche ich für das Gartenhaus eine
  Bewilligung?“.
- ~~**AP 16 — Verwaltungsverfahren & Rechtsschutz (AVG 108, VStG 89, VwGVG):**~~ Erledigt (`AVG/Bescheid.lean`, `AVG/Fristen.lean`, `Faelle/Strafverfuegung.lean`, `Fragen/Verwaltungsverfahren.lean`, `VStG/Strafverfahren.lean`, `VStG/Verjaehrung.lean`, `VwGVG/Beschwerde.lean`, `ZustG/Zustellung.lean`). Offen: Ermessen nach § 19 VStG, Dauerdelikte, Ersatzzustellung (§§ 13 bis 16 ZustG), Beschwerdevorentscheidung und Entscheidung des Verwaltungsgerichts (§§ 14, 28 VwGVG), Vollstreckung (§ 54b VStG), Feiertagsruhegesetz statt Feiertagsliste, Anwendung von § 33 Abs 2 AVG auf die Verjährungsfrist (nicht durch Rechtsprechung geklärt gefunden), Samstag als Werktag bei § 26 ZustG. *Ursprünglicher Plan:* Fristen (§§ 32, 33 AVG),
  Zustellung, Beschwerdefrist (4 Wochen), Säumnisbeschwerde, Rechtsmittelbelehrung, Strafbemessung und
  Verjährung im VStG (schließt die Lücken aus AP 5).
- ~~**AP 17 — Sozialversicherung, Pension & Pflege:**~~ Erledigt (`APG/Pension.lean`, `APG/Pensionskonto.lean`, `ASVG/Beitragsgrundlage.lean`, `ASVG/Pflichtversicherung.lean`, `AlVG/Arbeitslosengeld.lean`, `AlVG/Notstandshilfe.lean`, `BPGG/Pflegegeld.lean`, `Faelle/Pflegegeld.lean`, `Fragen/Sozialversicherung.lean`). Offen: Rahmenfristerstreckung (§ 15 AlVG), Anrechnung von Einkommen bei der Notstandshilfe, Einstufungsverordnung und Erschwerniszuschlag (BPGG), Ausgleichszulage (§ 292 ASVG), Kontoerstgutschrift und Parallelrechnung (APG), Sonderzahlungen (§ 54 ASVG), GSVG/BSVG, Krankenversicherungsleistungen, Beitragsgrundlage der Selbstversicherung nach § 18b, Judikatur zu § 12 APG (keine im RIS) und § 18 AlVG. Geringfügigkeitsgrenze 2026 ist mit § 810 Abs 3 ASVG belegt (Review ap16-ap17); 2027 (§ 824 Abs 2a ASVG) nicht modelliert. Korridorpension: Übergangsrecht nach § 38 Abs 2 APG modelliert (`korridor_tabelle`); § 38 Abs 3 und 4 (Altersteilzeit, BUAG) offen. Judikatur zu § 18 AlVG. *Ursprünglicher Plan:* ASVG (1121: Pflichtversicherung § 4,
  Geringfügigkeit § 5 Abs 2, Beitragsgrundlage § 49), Allgemeines Pensionsgesetz (49: Regelpension,
  Korridor, Pensionskonto), Arbeitslosenversicherungsgesetz 1977 (rund 90: Anwartschaft § 14, Höhe
  § 21, Notstandshilfe), Bundespflegegeldgesetz (79: Stufen nach Stundenwerten).
- ~~**AP 18 — Staatsorganisation & Grundrechte (B-VG Art 42 ff, StGG, EMRK):**~~ Erledigt (`BVG/Bundesrat.lean`, `BVG/Gesetzgebung.lean`, `BVG/Verfassungsgesetz.lean`, `EMRK/Eingriff.lean`, `Faelle/Versammlung.lean`, `Fragen.lean`, `Fragen/Grundrechte.lean`, `StGG/Grundrechte.lean`). Offen: Art 42a (Zustimmung der Länder), Geschäftsordnung von Nationalrat und Bundesrat, Staatsverträge (Art 50), Art 49 Abs 2 bis 4, Mehrheitserfordernis beim Beharrungsbeschluss, Wechselwirkung Art 42 Abs 5 und Art 44 Abs 2; Grundrechte: Art 3, 4, 7, 9, 10, 10a, 14 bis 20 StGG, 1. ZP EMRK, Art 6 und 14 EMRK, Art 2 StGG mit Art 7 B-VG und Sachlichkeitsprüfung, Versammlungsgesetz im Ganzen (§§ 7, 13 Abs 2, 14 ff), Vereinsgesetz. *Ursprünglicher Plan:* Gesetzgebungsweg,
  Einspruchs- und Zustimmungsrechte des Bundesrats, Grundrechts-Eingriffsprüfung als Schema.
- ~~**AP 19 — Datenschutz, Meldung & Staatsbürgerschaft:**~~ Erledigt (`DSG/Grundrecht.lean`, `DSGVO/Betroffenenrechte.lean`, `Faelle/Einbuergerung.lean`, `Fragen/Datenschutz.lean`, `MeldeG/Meldepflicht.lean`, `StbG/Lebensunterhalt.lean`, `StbG/Verleihung.lean`, `StbG/Verlust.lean`). Offen: DSGVO: Art 13, 16, 18 bis 22, 82, 83; DSG § 24 Abs 5, 6; MeldeG §§ 5, 6, 7, 17; StbG §§ 13, 16 bis 20, 28, 32 bis 37, Erstreckung auf Kinder, Fristberechnung tagesgenau, Richtsätze für Ehepaare und Kinder, Kinderbetreuungsgeld und Freibetrag nach § 292 Abs 3 ASVG; Ermessen nach § 11 StbG. *Ursprünglicher Plan:* Datenschutzgesetz (77) und DSGVO (EU-Recht,
  Quelle EUR-Lex statt RIS: Auskunft Art 15, Löschung Art 17, Fristen Art 12),
  Staatsbürgerschaftsgesetz 1985 (77: Verleihung §§ 10, 11a, 12).

### Ring 3 — Juristische Personen: Firmen, die Menschen gehören

- ~~**AP 20 — GmbH & FlexCo gründen und führen:**~~ Erledigt (`Faelle/FlexCo.lean`, `FlexKapGG/Anteile.lean`, `Fragen/GmbH.lean`, `GmbHG/Gesellschafter.lean`, `GmbHG/GesellschafterGeschaeftsfuehrer.lean`, `GmbHG/Gruendung.lean`, `GmbHG/Organe.lean`, `Pruefungen/Gesellschaftsvertrag.lean`, `WiEReG/Eigentuemer.lean`). Offen: FlexKapGG §§ 13 bis 26 (Stückanteile, eigene Anteile, Optionen, genehmigtes Kapital, Einziehung, Umwandlung), GmbHG Kapitalerhöhung und -herabsetzung, Nachschüsse, Auflösung, §§ 70 ff Haftung, §§ 16, 17 Abberufung; WiEReG §§ 2a, 6, 10 ff und mehrstufige Beteiligungsketten; Kommunalsteuer und Dienstgeberbeitrag bei Gesellschafter-Geschäftsführern; Fassung des WiEReG ab 10. Juli 2027. *Ursprünglicher Plan:* GmbH-Gesetz (154: Errichtung §§ 3, 4,
  Stammkapital und Einlagen §§ 6, 6a, 10, Geschäftsführer §§ 15, 18, 20, Haftung § 25,
  Gesellschafterbeschlüsse §§ 34–36, 39, Abtretung mit Notariatsakt § 76, Kapitalerhaltung § 82),
  Flexible-Kapitalgesellschafts-Gesetz (30: Unternehmenswert-Anteile, Übertragung, Beschlüsse in
  Textform), Wirtschaftliche Eigentümer Registergesetz (33: wer wirtschaftlicher Eigentümer ist).
  *Lieferung:* `GmbHG/Gesellschaft.lean`, `FlexKapGG/Anteile.lean`, **Prüfung
  „Gesellschaftsvertrag einer GmbH“**, **Fall „Zwei Freundinnen gründen eine FlexCo“** mit
  Unternehmenswert-Anteilen für die erste Mitarbeiterin.
- ~~**AP 21 — Unternehmer, Gewerbe & Kleinunternehmer:**~~ Erledigt (`EStG/Gewinnermittlung.lean`, `EStG/Pauschalierung.lean`, `Faelle/Nebenberuflich.lean`, `Fragen/Gewerbe.lean`, `GewO/Gewerbe.lean`, `UGB/Maengelruege.lean`, `UGB/Rechnungslegung.lean`, `UGB/Unternehmer.lean`, `UStG/Kleinunternehmer.lean`). Offen: Kleinunternehmer mit Betrieb in einem anderen Mitgliedstaat (100 000 Euro unionsweit), Teilgewerbe und die Ausnahmen des § 2 GewO im Einzelnen, Anbieten an einen größeren Kreis (§ 1 Abs 4 Satz 2), Wirtschaftsjahr und Sperrfristen bei der Pauschalierung, Basispauschalierung für Jahre vor 2026 und Pauschalierungsverordnungen, investitionsbedingter Gewinnfreibetrag, GSVG-Beiträge, Rechnungsangaben des Kleinunternehmers (AP 22), Mängelrüge im Einzelnen (Untersuchung, Beweislast). *Ursprünglicher Plan:* UGB (775: Unternehmer §§ 1–4,
  Rechnungslegungspflicht § 189, Größenklassen § 221, Mängelrüge § 377), Gewerbeordnung 1994 (364:
  Gewerbsmäßigkeit § 1, Ausnahmen § 2, freie und reglementierte Gewerbe §§ 5, 94, Ausschlussgründe
  § 13), UStG Kleinunternehmerbefreiung (§ 6 Abs 1 Z 27), EStG Einnahmen-Ausgaben-Rechnung (§ 4
  Abs 3) und Pauschalierung (§ 17). *Lieferung:* **Fall „Nebenberuflich selbständig“** (Gewerbe,
  Umsatzsteuer, Einkommensteuer mit dem vorhandenen Tarif).
- ~~**AP 22 — Unternehmenssteuern & Rechnung:**~~ Erledigt (`EStG/Kapitalertraege.lean`, `FLAG/Dienstgeberbeitrag.lean`, `Fragen/Unternehmenssteuern.lean`, `KStG/Koerperschaftsteuer.lean`, `KStG/Vergleich.lean`, `KommStG/Kommunalsteuer.lean`, `Pruefungen/Rechnung.lean`, `UStG/Rechnung.lean`, `UStG/Steuersatz.lean`, `UStG/Vorsteuer.lean`). Offen: UStG: Anlagen 1 bis 3 (Satzzuordnung der Gegenstände), Steuerbefreiungen § 6, Bemessungsgrundlage §§ 4 und 5, Ort der Leistung, Istbesteuerung § 17, Berichtigung von Rechnung und Vorsteuer (§ 12 Abs 10 bis 12, § 16), Gutschriften, Anzahlungen. KStG: Verlustvortrag § 8 Abs 4, Gruppenbesteuerung, Beteiligungserträge § 10, Privatstiftung, Umgründungen. KESt: Veräußerungsgewinne, Verlustausgleich, Missbrauchsvorbehalt § 94 Z 2. Vergleich GmbH/Einzelunternehmen ohne Sozialversicherung, Gewinnfreibetrag, Geschäftsführerbezug; Folgearbeit: Geschäftsführerbezug (Lohnsteuer, KommSt, DB) in den Vergleich aufnehmen. KommStG: Betriebsstätte und Gemeinde, Ausnahmen der Bemessungsgrundlage. FLAG: die übrigen Ausnahmen des Abs 4. *Ursprünglicher Plan:* Körperschaftsteuergesetz 1988 (52: Steuerpflicht § 1,
  Einkommen § 7, Steuersatz § 22, Mindestkörperschaftsteuer § 24), KESt auf Ausschüttungen (EStG
  §§ 27, 27a), Umsatzsteuergesetz 1994 (rund 70: Steuersätze § 10, Rechnung § 11, Vorsteuer § 12,
  Reverse Charge § 19), Kommunalsteuergesetz 1993 (23), Dienstgeberbeitrag (FLAG § 41). *Lieferung:*
  **Prüfung „Rechnung nach § 11 UStG“**, Satz „GmbH oder Einzelunternehmen: was bleibt vom Gewinn“
  als bewiesener Vergleich KöSt + KESt gegen den EStG-Tarif.
- ~~**AP 23 — Immobilien in Gesellschaften & Privatstiftungen:**~~ Erledigt (`EStG/Vermietung.lean`, `Faelle/Zinshaus.lean`, `Fragen/Immobiliengesellschaft.lean`, `GrEStG/Anteile.lean`, `PSG/Grunderwerb.lean`, `PSG/Privatstiftung.lean`, `UStG/Vermietung.lean`). Offen: Umgründungen nach dem UmgrStG (Einbringung des Zinshauses in die GmbH, § 4 Abs 3 Z 2 und Abs 4, § 7 Abs 1 Z 2 lit c); Zuschlag nach § 7 Abs 2 GrEStG bei Widmung von Anteilen an eine Stiftung (Bemessung unklar); Erwerbergruppe und Personenkreis des § 26a GGG als Einzelfallbegriffe; Liebhaberei bei der Vermietung; Stiftungs-Körperschaftsteuer (Zwischenbesteuerung); gemischt genutzte Gebäude bei AfA und Immobiliengesellschaft; Landesrecht und Grundbuchseintragung beim Share Deal. *Ursprünglicher Plan:* GrEStG § 1 Abs 2a, 3 (Share Deal,
  Anteilsvereinigung), Vermietung (EStG § 28, Umsatzsteuer-Option § 6 Abs 2 UStG),
  Privatstiftungsgesetz (47: Errichtung, Begünstigte, Widerruf). *Lieferung:* Fall „Das Zinshaus in
  der Familien-GmbH“ (anschließend an AP 7 und AP 20).
- ~~**AP 24 — Krise & Insolvenz der Gesellschaft:**~~ Erledigt (`EKEG/Eigenkapitalersatz.lean`, `Faelle/Insolvenzantrag.lean`, `Fragen/Insolvenz.lean`, `IO/InsolvenzGmbH.lean`, `IO/Insolvenzgruende.lean`, `IO/Sanierung.lean`, `URG/Reorganisation.lean`). Offen: Prüfpflicht (§ 268 UGB) und Bewertung der Aktiva; Sanierungsplan im Einzelnen (§§ 142, 149 bis 156), Stimmrechte (§ 93); Eigenverwaltung im Vierten Teil (§§ 171 ff); EKEG §§ 6 bis 13, 15 ff (Konzern, Treuhand, stille Gesellschaft, Sanierungsprivileg, Sicherheiten); URG Reorganisationsverfahren (§§ 4 ff); Haftung der Geschäftsführer gegenüber Gläubigern wegen Insolvenzverschleppung (OGH RS0122035) und die Lesart zum Beginn des Zahlungsverbots an einem Tag; Insolvenzverfahren natürlicher Personen siehe AP 14. *Ursprünglicher Plan:* Insolvenzordnung (Zahlungsunfähigkeit § 66,
  Überschuldung § 67, Antragspflicht § 69, Sanierungsplan §§ 140 ff, Sanierungsverfahren mit
  Eigenverwaltung §§ 169 ff), GmbHG § 25 Abs 3, Unternehmensreorganisationsgesetz (Eigenmittelquote und
  fiktive Schuldentilgungsdauer), Eigenkapitalersatz-Gesetz. *Lieferung:* Fall „Wann muss die
  Geschäftsführerin zum Gericht?“.
- ~~**AP 25 — Personengesellschaften, Verein, Genossenschaft, AG:**~~ Erledigt (`ABGB/Gesellschaft.lean`, `AktG/Grundzuege.lean`, `Faelle/Kommanditgesellschaft.lean`, `Fragen/Gesellschaften.lean`, `GenG/Genossenschaft.lean`, `UGB/Personengesellschaften.lean`, `VerG/Organe.lean`). Offen: Vorstand und Aufsichtsrat der Genossenschaft, Gründung der AG im Einzelnen, Kapitalmaßnahmen, Hauptversammlungsablauf und Anfechtung, GmbH & Co KG, stille Gesellschaft, Auseinandersetzung der GesbR (§§ 1200 ff), Sondervertreter im Verein (§ 25). *Ursprünglicher Plan:* ABGB-Gesellschaft (§§ 1175 ff),
  OG und KG (UGB §§ 105 ff, 161 ff: Haftung des Kommanditisten), Vereinsgesetz-Rest, Kernstücke des
  Aktiengesetzes (318) und des Genossenschaftsgesetzes.

### Ring 4 — Weitere Gebiete (seit 4. 12. 2026)

Harald will nach AP 25 weitere neue Gebiete in die Breite aufmachen, wieder je Paket ein
Sonnet-Subagent nach `PAKET.md`, seriell: ein Paket nach dem anderen, nach jedem Paket Commit. Die Paragraphenlisten sind Kandidaten aus dem
Gedächtnis; maßgeblich ist das RIS. Vor jedem Paket prüfen, was schon modelliert ist (`grep -rl`), und
nur Neues anlegen.

- ~~**AP 26 — Schadenersatz & Haftung (ABGB, EKHG):**~~ Erledigt (`ABGB/HaftungDritte.lean`, `ABGB/Schadenersatz.lean`, `EKHG/Haftung.lean`, `Faelle/HundUndFahrrad.lean`, `Fragen/Schadenersatz.lean`). Offen: Nicht modelliert: § 1295 Abs 2, § 1323, § 1327 (Tötung), Schmerzengeldbemessung, Verjährungsunterbrechung (§§ 1494 ff), mehrere Schädiger (§ 1302), Deliktsfähigkeit (§ 1308), Dienstnehmerhaftung (DHG), Produkthaftung (PHG), EKHG §§ 6, 9a, 10 bis 14, § 11, Höchstbeträge für Busse, LKW und Gefahrgut (§ 15 Abs 3 Z 2 und 3, § 16 Abs 1 Z 2), Eisenbahn im Einzelnen, Reihenfolge Mitverschulden und Höchstbetrag (offen, Issue-Entwurf), § 1489 Höchstfrist bei später Kenntnis (offen, Issue-Entwurf), § 9 Abs 2 EKHG Ausweichen vor Tieren (offen, Issue-Entwurf), § 3 EKHG (beförderte Personen). *Ursprünglicher Plan:* Verschulden und Rechtswidrigkeit (§§ 1293 bis
  1297), Beweislast (§ 1296, § 1298), Mitverschulden (§ 1304), Gehilfenhaftung (§§ 1313a, 1315),
  Tierhalter (§ 1320), Wegehalter (§ 1319a), Gebäude (§ 1319), Schmerzengeld (§ 1325), Verjährung
  (§ 1489). EKHG: Gefährdungshaftung (§§ 1, 5), Ausschluss bei unabwendbarem Ereignis (§ 9),
  Mitverschulden (§ 7), Haftungshöchstbeträge (§ 15). *Lieferung:* Fall 4.3 „Der Hund und das Fahrrad“
  oder ähnlich (Gruppe 4).
- ~~**AP 27 — Erwachsenenschutz & Patientenverfügung (ABGB, PatVG):**~~ Erledigt (`ABGB/Erwachsenenschutz.lean`, `ABGB/ErwachsenenschutzBehandlung.lean`, `Faelle/Vorsorge.lean`, `Fragen/Erwachsenenschutz.lean`, `PatVG/Patientenverfuegung.lean`). Offen: Nicht modelliert: Erwachsenenvertreter-Verfügung (§ 244), Gerichtsverfahren, Berichts- und Rechnungslegung (§ 259), Entschädigung (§ 276), Kuratel (§§ 277 ff), Vertretung vor Gericht bei gewählter Vertretung (§ 265), Registrierung im ÖZVV im Einzelnen (ErwSchVG), Ersetzung der Zustimmung durch das Gericht (§ 254 Abs 2), Übergangsrecht § 1503 Abs 27, PatVG §§ 12 bis 14d (Behandlungssituation, Register, ELGA), § 7 Abs 5 PatVG Zeitpunkt des Verlusts der Entscheidungsfähigkeit (offen, Issue-Entwurf). *Ursprünglicher Plan:* Vorsorgevollmacht (§§ 260 ff),
  gewählte, gesetzliche und gerichtliche Erwachsenenvertretung (§§ 264 ff, 268 ff, 271 ff),
  Entscheidungsfähigkeit (§ 24), Wirkungsbereich und Dauer (§ 246, Erneuerung), medizinische Behandlung
  (§§ 252 ff), Registrierung im ÖZVV. PatVG: verbindliche und andere Patientenverfügung (§§ 4 ff,
  8), Errichtung, Geltungsdauer (§ 7). *Lieferung:* Fall 1.6 (Gruppe 1).
- ~~**AP 28 — Strafprozess für Beschuldigte und Opfer (StPO):**~~ Erledigt (`Faelle/RaufereiDiversion.lean`, `Fragen/Strafprozess.lean`, `StPO/Beendigung.lean`, `StPO/Diversion.lean`, `StPO/Haft.lean`, `StPO/Rechte.lean`). Offen: Haftverhandlung und Höchstdauer der Untersuchungshaft (§§ 176, 178), Hausarrest (§ 173a), gelindere Mittel im Einzelnen, Tatbegehungs-Haftgründe lit a bis d, §§ 206 bis 209 im Einzelnen, Ermittlungsverfahren (§§ 193 bis 195), Nichtigkeitsbeschwerde und Berufung am Bezirksgericht im Übrigen, Fristberechnung der StPO (§ 84), Prozessbegleitung (§ 66b), Verfahrenshilfe (§§ 61 bis 63), Zuständigkeit nach Deliktskatalog (§§ 30, 31 Abs 2, Abs 3 Z 2 bis 7, Abs 4 Z 2, 3), Jugendstrafsachen, Einstellung nach § 192 (nur als Parameter gemeldet), Rechtsmittel gegen Urteile des Bezirksgerichts bei abwesendem Angeklagten (§ 463). Review vom 4. 12. 2026 eingearbeitet (`reviews/2026-12-04-ap28-ap29.md`); der Haftantrag (`Haftlage.antrag`) hat weiterhin den Default `true`. *Ursprünglicher Plan:* Beschuldigtenrechte (§§ 49, 50, 58, 59),
  Opferrechte und Privatbeteiligung (§§ 65 bis 67), Diversion (§§ 198 bis 209: Voraussetzungen,
  Geldbetrag, gemeinnützige Leistungen, Probezeit), Festnahme und Untersuchungshaft (§§ 170, 173, 174,
  175: Haftgründe, Fristen), Einstellung (§§ 190, 191), Rechtsmittelfristen (§§ 284, 294, 466).
  *Lieferung:* Fall 6.5 (Gruppe 6).
- ~~**AP 29 — Gewaltschutz & Polizei (SPG, EO, WaffG):**~~ Erledigt (`EO/Gewaltschutz.lean`, `Faelle/StreitInDerWohnung.lean`, `Fragen/Gewaltschutz.lean`, `SPG/Betretungsverbot.lean`, `SPG/Normverdeutlichung.lean`, `WaffG/Vorlaeufig.lean`, `WaffG/Waffenverbot.lean`). Offen: Voraussetzungen im Einzelnen (gefährlicher Angriff § 16 SPG, bestimmte Tatsachen, Unzumutbarkeit) sind Parameter; nicht modelliert: Pflichten bei der Anordnung (§ 38a Abs 2 Z 1 bis 5, Abs 4, 6), Aufhebung nach Abs 7 Satz 2, Rechtsschutz (§ 88 SPG), § 382e Abs 3 EO (zusätzliche Befristung), § 382a, § 382g bis § 382i EO, § 391 EO, § 12 Abs 2, 6 und 8 WaffG, § 13 Abs 1 Z 1 und 2, Abs 3. Offene Rechtsfragen (Issue-Entwürfe in `paket/tmp-review-ap28-ap29/issues.md`): Ende des vorläufigen Waffenverbots bei vorzeitiger Aufhebung des Betretungsverbots (§ 13 Abs 4 WaffG, § 38a Abs 7 SPG), § 33 Abs 2 AVG bei § 12 Abs 4 und 5 WaffG, Berechnung der Fünftagefrist des § 382f Abs 4 EO, Obergrenze bei Zurückziehung des Antrags (§ 38a Abs 10 Satz 2 SPG). Weitere Gewaltschutzbereiche (§ 107a StGB, § 38 SPG Wegweisung, § 49e SPG, Sicherheitsgebühren) fehlen. *Ursprünglicher Plan:* Betretungs- und Annäherungsverbot (§ 38a SPG:
  Dauer, Verlängerung, Gewaltpräventionsberatung), einstweilige Verfügungen zum Schutz vor Gewalt
  (§§ 382b bis 382e EO), vorläufiges Waffenverbot (§ 13 WaffG), Wegweisung, Meldepflichten.
- ~~**AP 30 — Urheber-, Bild- und Medienrecht (UrhG, MedienG, ECG):**~~ Erledigt (`ECG/Informationspflichten.lean`, `Faelle/Wanderblog.lean`, `Fragen/Urheberrecht.lean`, `MedienG/Entschaedigung.lean`, `MedienG/Gegendarstellung.lean`, `MedienG/Impressum.lean`, `UrhG/Bildnis.lean`, `UrhG/Nutzung.lean`, `UrhG/Schutzdauer.lean`, `UrhG/Werk.lean`). Offen: Nicht modelliert: Verwertungsrechte und Urheberpersönlichkeitsrecht (§§ 14 ff, 19 ff UrhG), Werke zweiter Hand und Miturheber (§§ 5, 11), Film- und Lieferungswerke (§§ 62, 63), Übergangsrecht der Schutzfristen (§ 66), Vergütungen (§ 42b), freie Werknutzungen für Forschung, Kulturerbe und weitere Unterrichtszwecke (§ 42 Abs 2, 3, 7, § 42g), Regelbeispiele und Parodie in § 42f, Rechtsfolgen und Ansprüche (§§ 81 ff UrhG), Impressum Art und Weise der Veröffentlichung (§ 24 Abs 2 bis 5, § 25 Abs 1), Form der Gegendarstellung (§ 13 Abs 2 bis 8) und gerichtliches Verfahren (§§ 14 ff MedienG), weitere Entschädigungstatbestände (§§ 7 bis 7c), ECG §§ 6 ff, §§ 13 ff (Verantwortlichkeit), DSGVO beim Bildnis. Offene Rechtsfrage: Fristende der Zweimonatsfrist des § 11 Abs 1 Z 10 MedienG nach § 902 ABGB (Annahme, kein Rechtssatz gesucht). *Ursprünglicher Plan:* Werk und Urheber (§§ 1, 10), Dauer
  (§§ 60 ff), Lichtbild (§ 74), Bildnisschutz (§ 78), Privatkopie (§ 42), Zitat (§ 42f), freie
  Werknutzungen im Unterricht; Impressum und Offenlegung (§§ 24, 25 MedienG), Informationspflichten des
  Diensteanbieters (§ 5 ECG), Gegendarstellung (§§ 9 ff MedienG).
- ~~**AP 31 — Zivilprozess & Gerichtskosten (JN, ZPO, GGG):**~~ Erledigt (`Faelle/Werklohnklage.lean`, `Fragen/Zivilprozess.lean`, `GGG/Pauschalgebuehr.lean`, `JN/Zustaendigkeit.lean`, `ZPO/Kosten.lean`, `ZPO/Verfahrensgang.lean`, `ZPO/Verfahrenshilfe.lean`). Offen: Nicht modelliert: Tarifpost 2 und 3 (Rechtsmittelgebühren), relative Anwaltspflicht (§ 29 ZPO), Fristende an Samstag, Sonntag, Feiertag (§ 126 Abs 2 ZPO) und Hemmung der Notfristen (§ 222 ZPO), Handelsgerichte (§ 51 JN), Zahlungsauftrag, Gerichtsstandsklauseln mit Verbrauchern (KSchG § 14), § 55 JN Zusammenrechnung, Kostentarife (RATG, AHK), Verfahrenshilfe im Einzelnen (§§ 66 bis 70). Offene Rechtsfragen (Issue-Entwürfe): Kostenteilung nach § 43 Abs 1 ZPO (Saldierung oder Kompensation), § 43 Abs 2 ZPO zweiter Fall, § 27 Abs 2 ZPO im Rechtsmittelverfahren, Zuschlag der Anm. 13 zu Tarifpost 1 GGG. *Ursprünglicher Plan:* Zuständigkeit des Bezirksgerichts
  (§ 49 JN, Wertgrenze), Gerichtsstand (§§ 65 ff, 87 ff), Anwaltspflicht (§ 27 ZPO), Mahnverfahren
  (§§ 244 ff ZPO), Kostenersatz (§§ 41, 43 ZPO), Verfahrenshilfe (§§ 63 ff ZPO), Berufungsfrist und
  Bagatellberufung (§§ 464, 501 ZPO), Pauschalgebühr (GGG TP 1). *Lieferung:* Fall 7.4 (Gruppe 7).
- ~~**AP 32 — Versicherungsvertrag & Pauschalreise (VersVG, PRG):**~~ Erledigt (`Faelle/UrlaubKreta.lean`, `Fragen/VersicherungReise.lean`, `PRG/Begriff.lean`, `PRG/Gewaehrleistung.lean`, `PRG/Preis.lean`, `PRG/Ruecktritt.lean`, `VersVG/Beendigung.lean`, `VersVG/Obliegenheit.lean`, `VersVG/Praemienverzug.lean`). Offen: Nicht modelliert: § 9 PRG (Rechte bei Preiserhöhung über 8 vH und erheblicher Änderung), § 11 Abs 5 und 6 Satz 2 und 3 (andere Vorkehrungen, Rückbeförderung), § 12 Abs 4 Satz 1 und Abs 5 (Haftungsgrenzen, Fluggastrechte-VO), Höhe des Schadenersatzes und der entgangenen Urlaubsfreude, Insolvenzabsicherung und Verbundene Reiseleistungen (§§ 15 ff PRG), VersVG: Anzeigepflicht und Gefahrerhöhung, Verjährung (§ 12 VersVG, ab 1. Juni 2027 neue Fassung), Fernabsatz-Versicherungen (FAGG §§ 13a, 18b, 18c), Sparten (Haftpflicht, Kfz, Rechtsschutz), Beweislast; § 902/903 ABGB (Fristende) nur als Rechenregel. Offene Rechtsfragen (Issue-Entwürfe, Review 4. 12. 2026): Kündigungszwang des § 6 Abs 1 VersVG bei Kenntnis erst nach dem Versicherungsfall (RS0080523, Reichweite über die Führerscheinklausel hinaus), Mitverschulden und Preisminderung (§ 12 Abs 2 Satz 3 PRG), Wirkung der Rücktrittsfiktion des § 38 Abs 1 Satz 2 VersVG bei späterer Zahlung, Zulässigkeitsvoraussetzung des § 8 Abs 1 Satz 2 PRG. *Ursprünglicher Plan:* Obliegenheiten (§ 6 VersVG),
  Prämienverzug (§§ 38, 39), Kündigung (§ 8, § 96), Rücktritt (§ 5c); PRG: Begriff (§ 2), Preisänderung
  (§ 8), Rücktritt vor Reisebeginn (§ 10), Gewährleistung und Preisminderung (§§ 11, 12).
- ~~**AP 33 — Unlauterer Wettbewerb, Marken & Vergabe (UWG, MSchG, BVergG):**~~ Erledigt (`BVergG/Direktvergabe.lean`, `BVergG/Schwellenwerte.lean`, `BVergG/Zuschlag.lean`, `Faelle/Sonnenbrot.lean`, `Fragen/Wettbewerb.lean`, `MarkSchG/Schutz.lean`, `MarkSchG/Verletzung.lean`, `UWG/Ansprueche.lean`, `UWG/Geschaeftspraktik.lean`). Offen: UWG: §§ 2a, 3, 4, 10, 13, 21 ff., Abs 3 und 5 des § 2 (Verwechslungsgefahr, Verhaltenskodex, Umweltaussagen), Inhalt der einzelnen Anhangsziffern. MSchG: Registrierungsverfahren, Widerspruch, § 10 Abs 2a bis 6, Lizenzen, Unionsmarke. BVergG: Verfahrenswahl im Ober- und Unterschwellenbereich (§§ 31 ff.), Eignung und Zuschlagskriterien, Rechtsschutz, Wettbewerbe, Sektoren- und Konzessionsvergabe, Verhältnis der Anhang-XVI-Schwelle zu § 12 Abs 1 Z 1, Lose bei Dienstleistungen (§ 16 BVergG). Offene Rechtsfragen (Issue-Entwürfe, Review 4. 12. 2026): Reichweite des Entlastungsbeweises bei § 7 UWG (RS0078856), schwarze Liste und § 1 Abs 1 Z 2 UWG (Relevanzprüfung), Gratis-Kaffee-Kopplung als Z 20 des Anhangs, Verhältnis von § 13 Abs 5 zu §§ 14, 15 BVergG bei Teilung von Aufträgen. *Ursprünglicher Plan:* Generalklausel und
  irreführende Geschäftspraktiken (§§ 1, 2 UWG), schwarze Liste (Anhang), Markenschutz und
  Verletzung (§§ 10, 10a MSchG), Schwellenwerte und Direktvergabe (§§ 12, 46 BVergG 2018).
  *Lieferung:* Fall 5.6 (Gruppe 5).

### Ring 5 — Weitere Alltagsgebiete (seit 4. 12. 2026)

Harald hat nach Ring 4 zehn weitere Gebiete genannt. Ablauf wie bei Ring 4: je Paket ein
Sonnet-Subagent nach `PAKET.md`, seriell, nach jedem Paket Commit; danach Review aller Pakete.
Die Paragraphenlisten sind Kandidaten aus dem Gedächtnis; maßgeblich ist das RIS. Vor jedem Paket
prüfen, was schon modelliert ist, und nur Neues anlegen.

- ~~**AP 34 — Testament & Verlassenschaftsverfahren (ABGB, AußStrG):**~~ Erledigt (`ABGB/Erbantritt.lean`, `ABGB/TestamentForm.lean`, `ABGB/TestamentVermaechtnis.lean`, `ABGB/TestamentWiderruf.lean`, `AussStrG/Verlassenschaftsverfahren.lean`, `Faelle/HermannsTestament.lean`, `Fragen/Testament.lean`). Offen: Nicht modelliert: § 713 Abs 1 Satz 2 und 3 und § 715 ABGB (Teilverfügung, unklare Reihenfolge), §§ 581, 582 gibt es im RIS nicht; Notariatsordnung (§§ 67, 70 bis 75 NO) nur als Parameter; AußStrG §§ 146 bis 152, 155, 156, 159, 160, 162, 163, 166 bis 176, 179 bis 189 (Gläubigerkonvokation, Erbteilungsübereinkommen, Absonderung, Rechtsmittel); Erbvertrag und Vermächtnisse jenseits §§ 647 bis 653; Kürzung von Vermächtnissen bei Überschuldung. *Ursprünglicher Plan:* Formen der letztwilligen
  Verfügung (§§ 577 bis 583 ABGB: eigenhändig, fremdhändig mit drei Zeugen, Nottestament, Zeugen),
  Widerruf (§§ 713 ff), Vermächtnis (§§ 647 ff), Erbantrittserklärung bedingt/unbedingt (§§ 799 ff),
  Einantwortung (§ 797), Verlassenschaftsverfahren (AußStrG §§ 143 ff: Todesfallaufnahme,
  Verlassenschaft ohne Abhandlung bei geringem Wert § 153, Überlassung an Zahlungs statt § 154,
  Inventar § 165). Nicht doppelt: `ABGB/Erbrecht`, `ABGB/Testierfaehigkeit`, `ABGB/Erbunwuerdigkeit`.
  *Lieferung:* Fall 1.7.
- ~~**AP 35 — Lohnsteuer & Arbeitnehmerveranlagung (EStG):**~~ Erledigt (`EStG/Belastung.lean`, `EStG/Lohnsteuer.lean`, `EStG/Sonderausgaben.lean`, `EStG/Sonderzahlungen.lean`, `EStG/Veranlagung.lean`, `EStG/Werbungskosten.lean`, `Faelle/Arbeitnehmerveranlagung.lean`, `Fragen/Lohnsteuer.lean`). Offen: Lohnsteuertarif des Arbeitgebers (§ 66) und Lohnzettel; Verlustausgleich; Abs 4 bis 8 des § 67 im Einzelnen (BUAG, Vergleichssummen, Nachzahlungen); § 18 Abs 1 Z 1 bis 4 und Z 8 bis 11 im Einzelnen; Pendlerverordnung (Zumutbarkeit, Entfernung); Telearbeitspauschale (§ 26 Z 9); Durchschnittssätze (§ 17); Behinderung: Grad und Bescheinigung; Fristberechnung nach der BAO. *Ursprünglicher Plan:* Pflicht- und Antragsveranlagung (§ 41),
  Sonderzahlungen und Jahressechstel (§ 67 Abs 1 und 2), Werbungskosten und Pauschale (§ 16, § 16
  Abs 3), Pendlerpauschale und Pendlereuro (§ 16 Abs 1 Z 6, § 33 Abs 5 Z 4), Sonderausgaben (§ 18),
  außergewöhnliche Belastung und Selbstbehalt (§§ 34, 35), Frist für die Antragsveranlagung (fünf
  Jahre). Nicht doppelt: `EStG/Tarif`, `EStG/Absetzbetraege`. *Lieferung:* Fall 2.6.
- ~~**AP 36 — Aufenthalt & Rot-Weiß-Rot-Karte (NAG, AuslBG):**~~ Erledigt (`AuslBG/Punkte.lean`, `Faelle/Elektrikerin.lean`, `Fragen/Aufenthalt.lean`, `NAG/DauerFamilie.lean`, `NAG/RWRKarte.lean`, `NAG/Titel.lean`, `NAG/Voraussetzungen.lean`). Offen: NAG: §§ 42 (Blaue Karte EU), 43, 43c, 47 ff., 58 ff. (Aufenthaltsbewilligungen), Quote (Niederlassungsverordnung), Integrationsvereinbarung (IntG Module 1 und 2), Rückstufung (§ 28), Erlöschen. AuslBG: Fachkräfteverordnung (Mangelberufe), §§ 4, 4b (Arbeitsmarktprüfung, § 4 Abs 1), § 20d/20e Verfahren, §§ 12d, 12e (Stammmitarbeiter, Grenzgänger), Beschäftigungsbewilligung, Kollektivvertrags-Mindestentgelte. Zu prüfen durch Fachleute: Auslegung der Anlage A (Berufserfahrung in Österreich 10 Punkte je Halbjahr; B1 bei Deutsch/Englisch), Altersgrenzen als vollendete Lebensjahre, Rundung der halben Anrechnung bei § 45 Abs 2. *Ursprünglicher Plan:* Aufenthaltstitel (§ 8 NAG), allgemeine
  Voraussetzungen (§ 11 NAG, Unterhaltsmittel nach ASVG-Richtsatz), Gültigkeitsdauer und Verlängerung
  (§§ 20, 24), Rot-Weiß-Rot-Karte und RWR-Karte plus (§§ 41, 41a NAG), Daueraufenthalt EU (§ 45),
  Familienzusammenführung (§ 46); AuslBG: Punktesystem für besonders Hochqualifizierte, Fachkräfte in
  Mangelberufen und sonstige Schlüsselkräfte (§§ 12 bis 12c, Anlagen A bis C), Mindestentgelt.
  *Lieferung:* Fall 7.5.
- ~~**AP 37 — Sozialhilfe & Wohnbeihilfe (SH-GG, Landesrecht):**~~ Erledigt (`Faelle/Alleinerziehend.lean`, `Fragen/Sozialhilfe.lean`, `SHGG/Anrechnung.lean`, `SHGG/Bezugsberechtigung.lean`, `SHGG/Hoechstsaetze.lean`, `SOHAG/Anrechnung.lean`, `SOHAG/Richtsaetze.lean`, `Sozialhilfe.lean`, `WMG/Anrechnung.lean`, `WMG/Mietbeihilfe.lean`, `WMG/Mindeststandards.lean`, `WWBG/Wohnbeihilfe.lean`). Offen: Sieben Länder (Bgld, Ktn, NÖ, Sbg, Stmk, Tirol, Vbg) und Wohnbeihilfe in anderen Ländern; Netto-Ausgleichszulagenrichtsatz als Basiswert des SH-GG aus der Kundmachung; Haushaltsgemeinschaft und Bedarfsgemeinschaft im Einzelnen; Einsatz der Arbeitskraft, Sanktionen (§ 9 SH-GG); Ausnahme von der Deckelung (20 Prozent je Person); Wohnbeihilfe bei Wohnungen über der angemessenen Fläche und der aktuelle Wiener Richtwert; Anrechnung von Vermögen über dem Freibetrag. *Ursprünglicher Plan:* Sozialhilfe-Grundsatzgesetz
  (Höchstsätze § 5, Anrechnung von Einkommen und Vermögen § 7, Schonvermögen), Ausführung in zwei
  Ländern (etwa Wien: WMG; Steiermark oder Oberösterreich: Sozialhilfegesetz), Wohnbeihilfe in Wien
  (WWFSG: zumutbarer Wohnungsaufwand, anrechenbare Fläche). Länderauswahl nach Muster
  `Jugendschutz.lean` (`none`, wo nicht modelliert). *Lieferung:* Fall 2.7.
- ~~**AP 38 — Tierhaltung & Hunde (TSchG, Landesrecht):**~~ Erledigt (`Faelle/RottweilerImOrtsbereich.lean`, `Fragen/Hunde.lean`, `HAG/Hundeabgabe.lean`, `Hundehaltung.lean`, `NOeHHG/Fuehren.lean`, `NOeHHG/Gefaehrlichkeit.lean`, `TSchG/Hundehaltung.lean`, `TSchG/Tierquaelerei.lean`, `WrTHG/Hundefuehrschein.lean`, `WrTHG/Leinenpflicht.lean`, `WrTHG/Strafen.lean`). Offen: Weitere sieben Länder (Hundehaltung, Listenhunde); Wiener Hundeführschein-Verordnung (welche Hunde), Hundezonen-Verordnungen, Wiener Hundeabgabe-Verordnung (tatsächliche Beträge) und Valorisierung ab 2027 (§ 3 Abs 2 HAG); NÖ Hundehalte-Sachkundeverordnung und die authentischen Interpretationen; TSchG Verordnung zu § 13 Abs 4 (Ausnahmen, Anerkennung), §§ 6, 7, 39 (Tötung, Eingriffe, Tierhalteverbot), Zuchtkatzen; Auslegung der Verdoppelung der Hundeabgabe für Hunde nach § 5a (je Hund oder für alle, kein Beleg gefunden). *Ursprünglicher Plan:* Tierquälerei und Haltungspflichten (§§ 5, 13
  TSchG), Kennzeichnung und Registrierung von Hunden (§ 24a TSchG), Hundehaltung im Landesrecht
  (Wien: Tierhaltegesetz mit Hundeführschein für Listenhunde, Leinen- und Maulkorbpflicht;
  Niederösterreich: Hundehaltegesetz, auffällige Hunde), Hundeabgabe (Wien). Nicht doppelt:
  § 1320 ABGB in `ABGB/HaftungDritte`. *Lieferung:* Fall 6.7.
- ~~**AP 39 — Arbeitskräfteüberlassung (AÜG):**~~ Erledigt (`AUeG/Begriff.lean`, `AUeG/Entgelt.lean`, `AUeG/Grenzueberschreitend.lean`, `AUeG/Haftung.lean`, `AUeG/Pflichten.lean`, `AUeG/Vereinbarung.lean`, `Faelle/Leiharbeit.lean`, `Fragen/Leiharbeit.lean`). Offen: Verwaltungsstrafen (§ 22 AÜG), Gewerbe und Meldepflichten (§ 17), Aufzeichnungen (§ 13), Verordnungen nach § 15 (Höchstanteile, Höchstdauer, Staaten), Überlasserverpflichtungen zur Weiterbildung (§ 12 Abs 5), Arbeitnehmerschutz im Einzelnen (§ 6a), Betriebspensionen im Einzelnen (§ 10 Abs 1a Satz 2 bis 5), Vergleichbarkeit nach § 10 Abs 4, Subüberlassung, Konzernprivileg (§ 1), Entsendung (LSD-BG), kollektivvertragliche Entgelte der Zeitarbeit. *Ursprünglicher Plan:* Begriff (§ 3), Entgelt und Vergleichbarkeit mit dem
  Beschäftigerbetrieb (§ 10), Vereinbarungen (§ 11), Mitteilungspflichten (§ 12), Fürsorgepflichten
  des Beschäftigers (§ 6), Haftung des Beschäftigers (§ 14), grenzüberschreitende Überlassung im
  Überblick. *Lieferung:* Fall 2.8.
- ~~**AP 40 — Verbandsverantwortlichkeit (VbVG):**~~ Erledigt (`Faelle/Geruest.lean`, `Fragen/Verband.lean`, `VbVG/Geldbusse.lean`, `VbVG/Ruecktritt.lean`, `VbVG/Verantwortlichkeit.lean`). Offen: Finanzvergehen (§ 28a FinStrG, eigene Bemessung der Geldbuße), Rechtsnachfolge und Verjährung (§§ 10, 11 VbVG), Verfahren (§§ 12 ff, 22 VbVG), Weisungen und Maßnahmen (§ 8), Widerruf der Nachsicht (§ 9), Vorgehen nach § 18, Zusammenspiel mit Haftung der GmbH-Organe und mit Verwaltungsstrafen. *Ursprünglicher Plan:* Verband (§ 1), Entscheidungsträger und Mitarbeiter
  (§ 2), Zurechnung (§ 3 Abs 2 und 3), Verbandsgeldbuße in Tagessätzen (§ 4: Zahl nach Strafdrohung,
  Höhe nach Ertragslage, Höchstbetrag), Milderung und Erschwerung (§ 5), bedingte Nachsicht (§§ 6, 7),
  Diversion (§ 19). *Lieferung:* Fall 5.7.
- ~~**AP 41 — Energie & Strom (ElWOG bzw. ElWG, ggf. EAG):**~~ Erledigt (`ElWG/Eigenerzeugung.lean`, `ElWG/Lieferung.lean`, `ElWG/Versorgung.lean`, `Faelle/Stromvertrag.lean`, `Fragen/Strom.lean`). Offen: ElWG: § 21 Abs 1 Satz 2, Abs 4, 7 und 8 (Preisgleitklauseln, Vertragsende nach Widerspruch, Berichte), §§ 22, 23 (dynamische Preise, Aggregierung), 27 (Vergleichsinstrument), 29 (Prepayment), 32, 33 (Auffangversorgung nach Lieferantenausfall), 35 bis 40 (Beratungsstellen, gestützter Preis), 49 bis 60 (intelligente Messgeräte, Daten), 67, 69, 71, 72 (Bürgerenergiegemeinschaft, Lieferantenverpflichtungen, Messung), 75a (Versorgungsinfrastrukturbeitrag), Netzzugang und Netzanschluss (§§ 84 ff), Netzentgelte; EAG: Förderungen (Marktprämie, Investitionszuschuss), Bürgerenergie im Einzelnen; ElWOG 2010 nicht mehr geltend, Übergangsrecht nicht modelliert. *Ursprünglicher Plan:* im RIS prüfen, welches Gesetz gilt (das
  neue Elektrizitätswirtschaftsgesetz löst das ElWOG 2010 ab); Grundversorgung, Abschaltung bei
  Zahlungsverzug (Mahnung, Fristen), Preisänderung und Kündigungsrecht, Wechsel des Lieferanten,
  Energiegemeinschaften, Netzbereitstellung und Eigenerzeugung (PV). *Lieferung:* Fall 3.5.
- ~~**AP 42 — Waffenbesitzkarte & Waffenpass (WaffG):**~~ Erledigt (`Faelle/Jungjaeger.lean`, `Fragen/Waffen.lean`, `WaffG/Anzahl.lean`, `WaffG/Dokumente.lean`, `WaffG/Kategorien.lean`, `WaffG/Registrierung.lean`, `WaffG/Verlaesslichkeit.lean`). Offen: Prognose nach § 8 Abs 1 und Rechtfertigung/Bedarf sind Parameter; nicht modelliert: § 17 Abs 3a bis 3c, § 21 Abs 1a Satz 2 und Abs 3 Satz 2 (Vermerk bis 25), § 20 Abs 3 bis 5 (EU-Wohnsitz, Feuerwaffenpass), § 23 Abs 2c, § 41 (Gutachten), § 41b bis 41e, § 33 für juristische Personen, Munition in großem Umfang (§ 16), § 12 Abs 2, 6, 8 und § 13 (andere Pakete) und das Strafrecht der §§ 50 ff. *Ursprünglicher Plan:* Kategorien (§§ 17 bis 19, 30 ff), Verlässlichkeit
  (§ 8), Mindestalter (§ 11), Waffenbesitzkarte und Waffenpass (§§ 20, 21), Rechtfertigung und Bedarf
  (§ 22), Anzahl der Waffen (§ 23), Überprüfung der Verlässlichkeit (§ 41a; ein § 25 gibt es nicht mehr), Registrierung Kategorie C
  (§ 33), Führen und Verwahren (§§ 7, 15, 16; ein § 16b gibt es nicht). Nicht doppelt: `WaffG/Waffenverbot`, `WaffG/Vorlaeufig`.
  *Lieferung:* Fall 6.8.
- ~~**AP 43 — Fischerei (Landesrecht):**~~ Erledigt (`Faelle/Angelurlaub.lean`, `Fischerei.lean`, `Fragen/Fischerei.lean`, `NOeFischG/Fischereirecht.lean`, `NOeFischG/Fischerkarte.lean`, `OoeFischG/Legitimation.lean`, `OoeFischG/Schonzeit.lean`). Offen: Kärnten (K-FG) und die übrigen sieben Länder; Verordnungen zu Schonzeiten und Brittelmaßen (NÖ: Verordnung der Landesregierung, OÖ: Fischereiordnungen/Verordnung nach § 30); Abgabenhöhen; Pacht und Reviere (NÖ §§ 19 bis 24, OÖ §§ 5 bis 9); Fischereischutzorgane. Mindestalter der NÖ-Fischerkarte ist im Gesetz nicht geregelt (Frage an Fachleute: Unmündige und eigene Fischerkarte, § 9 Abs 4 mit § 11 Abs 1). *Ursprünglicher Plan:* Fischereigesetze zweier bis dreier Länder (etwa Niederösterreich,
  Oberösterreich, Kärnten): Fischerkarte und Gastfischerkarte, Prüfung, Fischereirecht und
  Fischereiberechtigter, Schonzeiten und Brittelmaße (meist Verordnung), Mindestalter. Länderauswahl
  nach Muster `Jugendschutz.lean`. *Lieferung:* Fall 4.5.

### Ring 6 — Lücken im Alltag und Anschlüsse (seit 4. 12. 2026)

Harald will nach Ring 5 weiter in die Breite, immer an Vorhandenes anschließend: je Paket ein
Sonnet-Subagent nach `PAKET.md`, seriell, nach jedem Paket Commit. Reviews kommen gesammelt, wenn die
Breite steht und quer verknüpft werden kann (Liste unter „Review-Stand“). Paragraphen sind Kandidaten
aus dem Gedächtnis; maßgeblich ist das RIS.

- ~~**AP 44 — Urlaub & Arbeitszeit (UrlG, AZG, ARG):**~~ Erledigt (`ARG/Feiertage.lean`, `ARG/Wochenruhe.lean`, `AZG/Arbeitszeit.lean`, `AZG/Ruhezeiten.lean`, `Faelle/UrlaubUeberstunden.lean`, `Fragen/Urlaub.lean`, `UrlG/Anspruch.lean`, `UrlG/Ersatzleistung.lean`, `UrlG/Urlaubsentgelt.lean`). Offen: Teilzeit und Karenz bei der Ersatzleistung (§ 10 Abs 4), Zusatzurlaub (§ 10a), Umstellung auf Kalenderjahr (§ 2 Abs 4), Gleitzeit und Durchrechnung der Normalarbeitszeit (§§ 4 bis 5a AZG), Sonderbranchen (§§ 13b, 18, 19a AZG), Kurzpausen und Nachtschwerarbeit, durchlaufende Mehrschichtarbeit und Ausnahmen der Wochenend- und Feiertagsruhe (§§ 10 bis 18 ARG), Strafen (§ 28 AZG, § 27 ARG), Fristen und Verjährung der Ersatzleistung. *Ursprünglicher Plan:* Urlaubsausmaß und Steigerung (§ 2 UrlG),
  Verbrauch und Vereinbarung (§ 4), Verjährung (§ 4 Abs 5), Erkrankung im Urlaub (§ 5), Urlaubsentgelt
  (§ 6), Ersatzleistung (§ 10); AZG: Normalarbeitszeit (§ 3), Höchstgrenzen (§ 9), Überstunden und
  Zuschlag (§§ 6, 10), Ruhepausen und tägliche Ruhezeit (§§ 11, 12); ARG: Wochenend- und Feiertagsruhe
  (§§ 3, 7), Feiertage (§ 7 Abs 2), Feiertagsentgelt (§ 9). Anschluss: `AngG/`, `EFZG/`, `KJBG/`.
  *Lieferung:* Fall 2.9.
- ~~**AP 45 — Konsumentenschutz (KSchG):**~~ Erledigt (`Faelle/Kuechenkauf.lean`, `Fragen/Konsumentenschutz.lean`, `KSchG/Geltungsbereich.lean`, `KSchG/Gerichtsstand.lean`, `KSchG/Klauseln.lean`, `KSchG/Ruecktritt.lean`, `KSchG/Wiederkehrend.lean`). Offen: KSchG § 6 Abs 1 Z 2, 3, 6, 8, 10 bis 12, 14 und Abs 2 Z 2, 5, 6; Rechtssätze zu § 6 Abs 3 und Abs 1 Z 5 nicht ausgewertet; §§ 4, 5a bis 5d, 6b, 6c, 7 bis 8, 9a bis 9d, 10 bis 13a (neu 2026), 25 ff, 28 ff; Abgrenzung zum FAGG (§ 3 Abs 3 Z 4) nur als Parameter; JN §§ 89, 93 Abs 2 fehlen im Modul JN/Zustaendigkeit; Kalenderfristen (Monate als 365 bzw. 30 Tage vereinfacht). *Ursprünglicher Plan:* Verbraucherbegriff (§ 1), Rücktritt bei Haustürgeschäften
  (§ 3), Rücktritt bei Nichteintritt von Umständen (§ 3a), Kostenvoranschlag (§ 5), unzulässige
  Vertragsbestandteile (§§ 6, 6a), Gewährleistung (§ 9), Dauerschuldverhältnisse (§ 15), Gerichtsstand
  (§ 14). Ohne §§ 27b ff (Heimvertrag, AP 52). Anschluss: `FAGG/`, `ABGB/Kauf`, `JN/`. *Lieferung:* Fall 4.6.
- ~~**AP 46 — ORF-Beitrag (ORF-Beitrags-Gesetz 2024):**~~ Erledigt (`BgldKFBG/Kulturfoerderungsbeitrag.lean`, `Faelle/OrfBeitragWG.lean`, `Fragen/ORFBeitrag.lean`, `ORFBeitrG/Befreiung.lean`, `ORFBeitrG/Beitragspflicht.lean`, `ORFBeitrG/Verfahren.lean`, `Rundfunkabgabe.lean`). Offen: Rundungsausgleich der Länder nach § 3 Abs 2 Z 2 lit b und c Bgld. KFBG; Landes-Rundfunkabgabe Salzburg (Gesetz knüpft noch an das RGG an, Weitergeltung unklar); Richtsatz 2027 (Ausgleichszulage); Befreiungsgrund im Einzelnen (vergleichbare Leistungen), unterjährige Einkommensminderung (§ 5 Abs 5), Gründungsjahr im betrieblichen Bereich (§ 8 Abs 3). *Ursprünglicher Plan:* Beitragspflicht je Hauptwohnsitz, Höhe,
  Befreiungen (Verweis auf Rundfunkgebühren- bzw. Fernmeldegebührenrecht), Landesabgaben, Unternehmen
  (Kommunalsteuer-Bezug), Zahlungsfristen. Anschluss: `MeldeG/`, `KommStG/`. *Lieferung:* Fall 7.6.
- ~~**AP 47 — Suchtmittel & Rauchverbot (SMG, TNRSG):**~~ Erledigt (`Faelle/JointAmSchulhof.lean`, `Fragen/Suchtmittel.lean`, `SMG/Gesundheit.lean`, `SMG/Ruecktritt.lean`, `SMG/Suchtgift.lean`, `TNRSG/Jugendliche.lean`, `TNRSG/Rauchverbot.lean`). Offen: SMG: Anbau, psychotrope Stoffe (§§ 30, 31, 31a, 31b), Vorläuferstoffe, NPSG; Grenzmengenwerte im Anhang der SGV (laufend geändert, zuletzt BGBl. II Nr. 320/2026); § 35 Abs 2 Satz 2, Abs 7 bis 9, § 38 Abs 1a; Zusammentreffen mehrerer Taten (RS0131597); Jugendstrafrecht (JGG-Diversion) für Suchtmitteldelikte. TNRSG: arbeitsrechtliche Rauchverbote, § 13c und Inhaberpflichten (§ 14 Abs 4), Werbung (§ 11, neue Fassung ab 31. 12. 2026), §§ 2 bis 10i; Landesrecht zu Rauschmitteln außerhalb des SMG. *Ursprünglicher Plan:* Erwerb und Besitz (§ 27 SMG), Grenzmenge
  (§ 28b), Vorgehen bei Eigengebrauch (§§ 12 ff, 35 SMG: vorläufiger Rücktritt), gesundheitsbezogene
  Maßnahmen; TNRSG: Rauchverbote (§§ 12, 13), Abgabe an Jugendliche, Strafen. Anschluss:
  `Grundlagen/Jugendschutz`, `StPO/Diversion`, `StGB/`. *Lieferung:* Fall 6.9.
- ~~**AP 48 — Kryptowährungen (EStG):**~~ Erledigt (`EStG/Krypto.lean`, `EStG/KryptoAbzug.lean`, `Faelle/Kryptowaehrungen.lean`, `Fragen/Krypto.lean`, `KryptowaehrungsVO/Anschaffungskosten.lean`). Offen: Einstufung als Kryptowährung und Staking gegen Mining (Parameter), Betriebsvermögen jenseits des Schwerpunkts, Verlustausgleichsoption § 97 Abs 2, Einschränkung des Besteuerungsrechts (§ 27a Abs 3 Z 4 lit b), mehrere Wallets und Reihenfolge im Neubestand (§ 2 Abs 3 VO), tagesgenaue Fristen, Übergangsrecht 2022 (§ 124b Z 384 lit b und c) und der Zeitpunkt für `laufend`. Keine VwGH-Rechtsprechung zu Kryptowährungen gefunden. *Ursprünglicher Plan:* Begriff (§ 27b Abs 4), laufende Einkünfte und Überschuss
  (§ 27b Abs 2 und 3), Tausch Krypto gegen Krypto (§ 2 KryptowährungsVO), Altbestand vor 1. 3. 2021
  (§ 124b), Sondersteuersatz 27,5 % und Regelbesteuerungsoption (§ 27a), Verlustausgleich,
  KESt-Abzug durch inländische Dienstleister (§ 93). Anschluss: `EStG/Kapitalertraege`, `EStG/Tarif`.
  *Lieferung:* Fall 5.8.
- ~~**AP 49 — Heizkostenabrechnung (HeizKG):**~~ Erledigt (`Faelle/Heizkostenabrechnung.lean`, `Fragen/Heizkosten.lean`, `HeizKG/Abrechnung.lean`, `HeizKG/Aufteilung.lean`, `HeizKG/Verhaeltnis.lean`). Offen: Bezugsgröße der Grenze "mehr als 10 vH" in § 21 Abs 4 (Wortlaut nennt keine; Modell: Vorauszahlungen, Parameter). Hemmung der Ausschlussfrist durch Verfahren (§ 25 Abs 4), Abrechnungsübersicht (§ 18), Zwischenermittlung (§ 23 Abs 1 bis 4), § 9 Abs 2, § 10 Abs 2 (Wärmelieferverträge, § 4 Abs 2), Rechtsprechung zu §§ 5, 6, 10 und 24 nicht ausgewertet (ris.py judikatur "HeizKG §10" und "HeizKG §24" ohne Treffer, "HeizKG" allgemein 32 Treffer, zehn gesichtet). Ob ein Mehrheitsbeschluss innerhalb des Rahmens des § 10 als Widerspruch nach § 4 Abs 1 gilt, ist nicht entschieden. *Ursprünglicher Plan:* Anwendungsbereich, Aufteilung Grund- und
  Verbrauchsanteil (§§ 9, 10), Abrechnung und Fristen (§§ 17, 18), Einwendungen, Verhältnis zu MRG
  und WEG. Anschluss: `MRG/`, `WEG/`. *Lieferung:* Fall 3.6.
- ~~**AP 50 — Telekom (TKG 2021):**~~ Erledigt (`Faelle/Handyvertrag.lean`, `Fragen/Telekom.lean`, `TKG/Entgelt.lean`, `TKG/Vertrag.lean`, `TKG/Wechsel.lean`). Offen: TKG-Ausbau: § 129 Abs 1 bis 3 (Informationspflichten), § 130 und Verordnung der RTR zur Kostenbeschränkung, § 132 und § 133 (Widerspruchsverfahren der RTR), § 136 (Bündelprodukte), § 142 Abs 1 (entgeltfreie Sperre), § 145 Abs 3 bis 5, § 205 (Schlichtung), § 4 (Definitionen Verbraucher, Kleinstunternehmen), § 135 Abs 2, 3, 6 bis 7, 9, 10, 16; Mindestqualität und Verordnungen der RTR; Verhältnis der Rufnummernübertragung zur Mindestvertragsdauer; Abschlag nach Abs 13 (Wortlaut-Lesart ohne Rechtsprechung); § 15 KSchG und Telekom-Verträge (Lehrfrage). *Ursprünglicher Plan:* Vertragsdauer und Bindung (höchstens 24 Monate), Kündigung,
  einseitige Vertragsänderungen und Widerspruchsrecht, Rechnung und Einspruch, Sperre bei
  Zahlungsverzug, Rufnummernmitnahme. Anschluss: `KSchG` (AP 45), `FAGG/`. *Lieferung:* Fall 4.7.
- ~~**AP 51 — Auto-Abgaben (NoVAG, VersStG, Wiener Parkometerabgabe):**~~ Erledigt (`Faelle/Autokauf.lean`, `Fragen/AutoAbgaben.lean`, `NoVAG/Abgabe.lean`, `NoVAG/Tarif.lean`, `VersStG/Motorbezogen.lean`, `WrParkG/Parkometer.lean`). Offen: NoVAG: § 6 Abs 6 Z 4 (Wohnmobile), Abs 8 (Gebrauchtfahrzeuge aus dem Unionsgebiet), §§ 7 bis 16 (Entstehung, Fälligkeit, Vergütung, Leasing), Fassung des § 3 ab 1. Jänner 2027. VersStG: Krafträder (Z 1), Wohnmobile, Z 3 lit b und c, Abs 4, Abs 8, Fassungen ab 2027 (§ 6) und 2028 (§ 4); § 5 und §§ 7 ff. Parkometergesetz: Abgabenhöhe (Parkometerabgabeverordnung, nicht im RIS), Pauschalierungsverordnung, Kontrolleinrichtungenverordnung, Anlage zu W-ANOP (PDF), § 5a Datenschutz. Lesart der Rundung in § 1 Abs 1a (Änderungsbetrag oder neuer Tarif) offen. *Ursprünglicher Plan:* NoVA-Steuersatz nach
  CO2-Ausstoß und Malus, Befreiungen (E-Autos), motorbezogene Versicherungssteuer nach kW und
  CO2, Kurzparkzonen und Parkometerabgabe in Wien (Gesetz und Verordnung). Anschluss: `KFG/`, `StVO/`.
  *Lieferung:* Fall 6.10.
- ~~**AP 52 — Pflege zu Hause und im Heim (HBeG, KSchG §§ 27b ff):**~~ Erledigt (`Faelle/DaheimOderHeim.lean`, `Fragen/Pflege.lean`, `HBeG/Betreuung.lean`, `HBeG/Foerderung.lean`, `KSchG/Heimvertrag.lean`). Offen: HGHAG (Arbeitsverhältnis zu Privathaushalten), Landes-Betreuungs- und Heimgesetze, HeimAufG (Freiheitsbeschränkungen), echte Beträge der Förderrichtlinie (nicht im RIS), KSchG § 27b Abs 2, § 27c, § 27g Abs 2 bis 5, § 27i Abs 2 und 3, Klauselkontrolle von Heimverträgen nach § 6 KSchG, GewO §§ 159 und 161 (Personenbetreuung als Gewerbe). *Ursprünglicher Plan:* Hausbetreuungsgesetz
  (Arbeitszeit, Ruhezeit, Betreuungsverhältnis), Förderung der 24-Stunden-Betreuung (Richtlinie nur als
  Parameter), Heimvertrag (§§ 27b bis 27i KSchG: Inhalt, Entgeltminderung bei Abwesenheit,
  Kündigung). Anschluss: `BPGG/`, `ABGB/Erwachsenenschutz`. *Lieferung:* Fall 2.10.
- ~~**AP 53 — Jagd (Landesrecht):**~~ Erledigt (`Faelle/Jagdrevier.lean`, `Fragen/Jagd.lean`, `Jagd.lean`, `NOeJagdG/Jagdkarte.lean`, `NOeJagdG/Wild.lean`, `OoeJagdG/Jagdkarte.lean`, `OoeJagdG/Wild.lean`). Offen: Weitere Länder (Jagdgesetze der übrigen sieben Länder). NÖ: § 60 (Jagdprüfung), § 63 (Jagdkartenabgabe), §§ 74 bis 79 (Ausnahmen, Horstschutz), §§ 98 bis 100, 103 bis 124 (Schadensverfahren, Schlichter), Strafbestimmungen § 135; Jagdgebiete und Pacht. OÖ: § 34 im Einzelnen, § 43 (Ausnahmen von Schonzeiten), §§ 62, 65 bis 69 (Schadensverfahren), § 89 (Strafen). Schonzeiten-Verordnungen der Länder (nur Parameter). Jagdgesetz-Querbezüge zu WaffG § 21 und § 22 nur im Fall. *Ursprünglicher Plan:* Jagdgesetze zweier bis dreier Länder: Jagdkarte (Voraussetzungen,
  Verweigerung, Verlässlichkeit), Jagdgastkarte, Schonzeiten (meist Verordnung), Wildschaden.
  Länderauswahl nach Muster `Hundehaltung.lean`. Anschluss: Fischerei (AP 43), Waffen (AP 42),
  `ABGB/HaftungDritte`. *Lieferung:* Fall 4.8.
- ~~**AP 54 — Reisepass & Personalausweis (PassG):**~~ Erledigt (`Faelle/Reisepaesse.lean`, `Fragen/Reisepass.lean`, `GebG/Reisedokumente.lean`, `PassG/Ausstellung.lean`, `PassG/Versagung.lean`). Offen: PassG: Gründe Z 3 lit b bis f im Einzelnen, Dienst- und Diplomatenpass-Berechtigte (§§ 5, 6), weitere Pässe (§ 10), Pässe für Anlassfälle (§ 4a), Geltungsbereich (§ 13), Expresspass (§ 17 Abs 2, 3) im Verfahren, Strafbestimmungen (§ 24), Datenschutz (§§ 22a bis 22e), Verfahren der Entziehung, Passabnahme nach § 107 AußStrG, Passersatz im Ausland, Teilobsorge, Stichtag für § 8 Abs 5 (Gesetz offen), Werktagsverschiebung der Frist, Gültigkeit für Kinder (§ 11 Abs 1 Z 3 nur als Parameter), Konsulargebühren im Ausland, Fremdenpass und Konventionsreisepass, BVwAbgV (Tarifpost 8 ff. noch auf das Paßgesetz 1969 bezogen, nach TP 9 Abs 3 ersetzt). *Ursprünglicher Plan:* Ausstellung, Gültigkeitsdauer (Kinder,
  Erwachsene), Versagung und Entziehung, Gebühren (Gebührengesetz), Personalausweis als Reisedokument.
  Anschluss: `StbG/`, `MeldeG/`. *Lieferung:* Fall 7.7.
- ~~**AP 55 — Abgabenverfahren (BAO):**~~ Erledigt (`BAO/Beschwerde.lean`, `BAO/Fristen.lean`, `BAO/Saeumnis.lean`, `BAO/Verjaehrung.lean`, `BAO/Wiederaufnahme.lean`, `Faelle/Steuerbescheid.lean`, `Fragen/Abgabenverfahren.lean`). Offen: BAO-Ausbau: §§ 3 bis 5 (Entstehung des Abgabenanspruchs, § 4 nur als Parameter), § 97 (Bekanntgabe, ab 1. 1. 2027 neue Fassung), §§ 85, 86a (Mängel), 93, 134 (Erklärungsfristen), 135 (Verspätungszuschlag), 200 (vorläufige Bescheide), 205 (Anspruchszinsen), 211, 212a (Aussetzung), 213 bis 216, 226 bis 230, 235, 236 (Nachsicht), 243, 250, 254, 255, 256, 260, 263, 273 bis 280 (Bundesfinanzgericht), 294 bis 302 (Aufhebung, Berichtigung), 305 bis 307; Wiederaufnahme: Rechtsprechung zum Ermessen und zum Begriff 'neu hervorgekommen', ob die Kausalität auch für lit a gilt; Stichtag des dritten Säumniszuschlags (Vereinfachung), Zinsrechnung bei Stundung; Hemmung nach § 245 Abs 4 (Tag der Einbringung und Tag der Zustellung einschließlich) ohne Rechtssatz; § 209 Abs 1 'in einem Jahr, bis zu dessen Ablauf' nur nach Wortlaut; Rechtsprechung zu §§ 210, 212, 238 nicht abgefragt. *Ursprünglicher Plan:* Fristen (§§ 108 ff), Bescheid und Bescheidbeschwerde
  (§§ 243 ff, Frist § 245), Beschwerdevorentscheidung und Vorlageantrag (§§ 262, 264), Wiederaufnahme
  (§ 303), Verjährung (§§ 207 ff), Säumniszuschlag (§ 217), Stundung und Raten (§ 212). Anschluss:
  `EStG/Veranlagung`, `AVG/`. *Lieferung:* Fall 5.9.
- ~~**AP 56 — Finanzstrafrecht (FinStrG):**~~ Erledigt (`Faelle/AngekuendigtePruefung.lean`, `FinStrG/Selbstanzeige.lean`, `FinStrG/Strafrahmen.lean`, `FinStrG/Tatbestand.lean`, `FinStrG/Verband.lean`, `FinStrG/Verjaehrung.lean`, `FinStrG/Zustaendigkeit.lean`, `Fragen/Finanzstrafrecht.lean`). Offen: FinStrG-Ausbau: Schmuggel und Hehlerei (§§ 35 bis 38a), Abgabenbetrug im Tatbestand (§ 39 Abs 1 und 2 nur als Strafrahmen), Finanzordnungswidrigkeiten §§ 49 Abs 1 lit b, 49a bis 49e, 51a, 51b (nur Strafrahmen bzw. Verjährung), § 33 Abs 1 Verluste und Abs 3a, Abs 3 lit c bis f, Konsumtion Abs 1/Abs 2 (OGH RS0086719), Beteiligung (§ 11), Strafbemessung (§ 23 Abs 1 bis 3), bedingte Nachsicht (§ 26), Ersatzfreiheitsstrafe (§ 20), Verfall (§§ 17 bis 19), Zusatzstrafen (§ 21 Abs 3), Verfahren (Spruchsenat, Verfahrensabläufe, Rechtsmittel), Hemmungsgründe des § 31 Abs 4 im Einzelnen, § 32 (Vollstreckungsverjährung), Selbstanzeige: Aufteilung auf Taten, Wiederaufleben, Verhältnis zum Rücktritt vom Versuch, Werktagsverschiebung der Monatsfrist, Zusammenrechnung mehrerer Selbstanzeigen, Verjährung der Abgabenerhöhung (VwGH Ro 2022/16/0020); Zuständigkeit: Summenregel bei gemischten Fällen (Abs 1 mit Abs 2) ohne Rechtsprechung; Verband: Nachsicht und gesonderte Geldbußen, VbVG-Geldbuße im Einzelnen. *Ursprünglicher Plan:* Abgabenhinterziehung (§ 33), fahrlässige Verkürzung
  (§ 34), Selbstanzeige (§ 29), Zuständigkeit Gericht/Finanzstrafbehörde (§ 53), Strafrahmen,
  Verbandsverantwortlichkeit (§ 28a). Anschluss: `VbVG/`, `BAO` (AP 55). *Lieferung:* Fall 5.10.

### Ring 7 — Querverbindungen im Alltag (seit 5. 12. 2026)

Harald will möglichst breite Abdeckung, immer an Vorhandenes anschließend. Ring 7 wählt Gesetze, die
mehrere schon modellierte Gebiete verbinden. Ablauf wie Ring 6 (Sonnet seriell, Reviews später).

- ~~**AP 57 — Arbeitsvertragsrecht-Anpassung (AVRAG):**~~ Erledigt (`AVRAG/Ausbildungskosten.lean`, `AVRAG/Betriebsuebergang.lean`, `AVRAG/Konkurrenzklausel.lean`, `Faelle/Werkstattverkauf.lean`, `Fragen/AVRAG.lean`). Offen: Weiterbildungszeit und Bildungsteilzeit (AVRAG §§ 11 ff, AP 59). Nicht modelliert: § 2e Mäßigungsrecht, § 5 Abs 2 bis 4 (Unverfallbarkeitsbetrag), § 6 Abs 2 Satz 3 ff (Wertpapierdeckung), Abs 6 des § 3, Altvereinbarungen (§ 19 Abs 1 Z 18), Lohn- und Sozialdumping (LSD-BG), All-in (§ 2g), Abrechnung (§ 2f). Frage an Fachleute: die Entgeltgrenze als 20 mal tägliche Höchstbeitragsgrundlage (Lesart nach § 45 Abs 1 ASVG, keine Rechtsprechungsstelle gefunden). *Ursprünglicher Plan:* Betriebsübergang (§§ 3 ff), Konkurrenzklausel
  und Entgeltgrenze (§ 2c), Ausbildungskostenrückersatz (§ 2d), Dienstzettel-Anschluss, Lohn- und
  Sozialdumping nur als Verweis. Anschluss: `AngG/`, `AUeG/`, `Pruefungen/Arbeitsvertrag`. *Lieferung:* Fall 2.11.
- ~~**AP 58 — Behinderteneinstellung (BEinstG):**~~ Erledigt (`BEinstG/Beschaeftigungspflicht.lean`, `BEinstG/Diskriminierung.lean`, `BEinstG/Kuendigung.lean`, `Faelle/Behindertenquote.lean`, `Fragen.lean`, `Fragen/Behinderung.lean`). Offen: Nachweis der Begünstigung und Verfahren (§§ 12 bis 14, 16), Entlassung und § 8a, § 6 Förderungen und §§ 10, 10a Ausgleichstaxfonds, Beamte und Landeslehrer (§§ 7l bis 7s), Belästigung im Einzelnen (§ 7d), Rechtfertigung und angemessene Vorkehrungen (§ 7c), Ausgleichstaxe 2027 (noch nicht kundgemacht), Opferfürsorge-Anrechnung, Verordnung nach § 1 Abs 2, Behindertenvertrauensperson (§§ 22 ff). *Ursprünglicher Plan:* begünstigte Behinderte (§ 2), Beschäftigungspflicht und
  Ausgleichstaxe (§§ 1, 9), besonderer Kündigungsschutz (§ 8), Diskriminierungsverbot (§§ 7a ff).
  Anschluss: `AngG/`, `GlBG/`, `EStG/Belastung` (Behinderung). *Lieferung:* Fall 2.12.
- ~~**AP 59 — Weiterbildungszeit und Bildungsteilzeit (AVRAG, AlVG):**~~ Erledigt (`AMSG/Weiterbildungsbeihilfe.lean`, `AVRAG/Weiterbildung.lean`, `AlVG/Weiterbildungsgeld.lean`, `Faelle/Bildungsteilzeit.lean`, `Fragen/Weiterbildung.lean`). Offen: Richtlinie des AMS zu § 37e (Stufenmodell, Höhe bei Bildungsteilzeit, Dauer; nicht gelesen), Aufwertungsfaktor der Grenzen 40,40 und 67,94 Euro ab 2026, Ermessensgründe, § 37e Abs 7 Sätze 4 und 5, Abs 8 Satz 1 und 2, § 34 Abs 6 AMSG; AVRAG § 11 Abs 2 (§ 15f MSchG) und § 12; § 26 Abs 2 bis 8 und § 26a Abs 4 bis 6 AlVG; Bildungsteilzeit bei Ausbildungskosten. *Ursprünglicher Plan:* Voraussetzungen, Dauer,
  Weiterbildungszeitgeld, Fassung seit 2026 gegen die alte Bildungskarenz. Anschluss: `AlVG/`, AP 57.
  *Lieferung:* Fall 2.13.
- ~~**AP 60 — Unterhaltsvorschuss (UVG):**~~ Erledigt (`Faelle/Unterhaltsvorschuss.lean`, `Fragen/Unterhaltsvorschuss.lean`, `UVG/Hoehe.lean`, `UVG/Voraussetzungen.lean`). Offen: Verfahren (§§ 9 bis 17), § 19 mit Monatsersten, § 22 Abs 2 und 3, §§ 23, 31 bis 33, Auslandsfälle des § 3 Z 2, Wahl zwischen Titel- und Haftvorschuss, Wieder-in-Geltung-Setzen (§ 7 Abs 2), Tauglichkeit des Exekutionsantrags (RS0126246, RS0135229); Fachleute prüfen: Zuordnung des Verweises in § 6 Abs 1 UVG ("c bb erster Fall") zur heutigen Gliederung des § 293 ASVG. *Ursprünglicher Plan:* Voraussetzungen (§§ 3, 4), Höhe und Richtsatz (§§ 5, 6),
  Dauer, Rückersatz. Anschluss: `ABGB/Unterhalt`, `EO/`, `Faelle/Lohnpfaendung`. *Lieferung:* Fall 1.8.
- ~~**AP 61 — Namensrecht (ABGB §§ 155 ff, NÄG):**~~ Erledigt (`ABGB/Name.lean`, `Faelle/Namensrecht.lean`, `Fragen/Namensrecht.lean`, `NAeG/Namensaenderung.lean`). Offen: Vornamen (§ 2 Abs 2, § 3 Abs 1 Z 7 NÄG), Verfahren und Gebühren (nicht in §§ 1 bis 3, im RIS gesondert zu belegen), Geschlechtsanpassung (§ 93a Abs 3), Zusammenspiel § 93a Abs 1 mit § 93b, §§ 4 ff NÄG (Wirkung auf Kinder und Ehegatten), Passrecht-Anschluss. *Ursprünglicher Plan:* Familienname bei Ehe und Geburt, Doppelnamen,
  Namensänderung auf Antrag (Gründe, Gebühren). Anschluss: `EheG/`, `ABGB/Obsorge`, `PassG/`. *Lieferung:* Fall 1.9.
- ~~**AP 62 — Tilgung von Verurteilungen (TilgG):**~~ Erledigt (`Faelle/AltesUrteil.lean`, `Fragen/Tilgung.lean`, `TilgG/Anschluss.lean`, `TilgG/Auskunft.lean`, `TilgG/Tilgungsfrist.lean`). Offen: Ausländische Verurteilungen (§ 7), Jugendstraftaten in § 3 Abs 1 Z 2, Gruppenbildung nach § 4 Abs 5, mehrere nach § 4a verlängerte Verurteilungen, Ausnahme § 1 Abs 5 Satz 2 (§§ 9b, 10a StRegG), Kennzeichnung nach § 2 StRegG, Staatsbürgerschaft, Passversagung, Fremdenrecht und Jagd als weitere Folgen der Tilgung, tagesgenaue Fristen, Praxis der Gewerbebehörde bei beschränkter Auskunft. *Ursprünglicher Plan:* Tilgungsfristen (§ 3), Beginn (§ 4), Zusammentreffen
  mehrerer Verurteilungen, beschränkte Auskunft (§ 6), Strafregisterbescheinigung. Anschluss: `StGB/`,
  `WaffG/Verlaesslichkeit`, `PassG/Versagung`, `GewO/` (Ausschlussgründe), `StbG/`. *Lieferung:* Fall 6.11.
- ~~**AP 63 — Kfz-Haftpflichtversicherung (KHVG):**~~ Erledigt (`Faelle/Kfzhaftpflicht.lean`, `Fragen/Kfzversicherung.lean`, `KHVG/Direktanspruch.lean`, `KHVG/Laufzeit.lean`, `KHVG/Obliegenheit.lean`, `KHVG/Versicherungssumme.lean`). Offen: Verkehrsopfer-Entschädigungsfonds (VOEG) bei fehlendem Versicherungsschutz, mehrere Geschädigte bei erschöpfter Summe, Gefährdung/Gefahrerhöhung (§ 7 Abs 1 nennt sie), Lesarten zu § 7 Abs 2 (Vermögensvorteil, Anerkenntnis), § 14a Abs 1 Satz 3 (Beginn des Monats) und § 24 Abs 2 (Tagesende der Nachfrist), Rechtsprechung zu §§ 14, 14a, 24 Abs 2 nicht gelesen; Verordnung nach § 9 Abs 7, §§ 15, 16 Abs 2 bis 4, 17 ff, 25, 30 ff KHVG, Verwaltungsstrafen (§ 134 KFG), Bonus-Malus nur als Vertragsbedingung. *Ursprünglicher Plan:* Versicherungspflicht, Mindestversicherungssummen,
  Direktklage, Regress bei Obliegenheitsverletzung (Alkohol, Führerschein), Leistungsfreiheit
  gegenüber dem Versicherungsnehmer. Anschluss: `EKHG/`, `VersVG/`, `FSG/`, `KFG/`. *Lieferung:* Fall 4.9.
- ~~**AP 64 — Grundsteuer (GrStG) und Mietvertragsgebühr (GebG § 33 TP 5):**~~ Erledigt (`Faelle/Mietshaus.lean`, `Fragen/Grundsteuer.lean`, `GebG/Mietvertrag.lean`, `GrStG/Befreiung.lean`, `GrStG/Steuer.lean`). Offen: Grundsteuer: Hebesatz-Höchstgrenze nach FAG, Haupt- und Neuveranlagung, Fälligkeit (§§ 28 ff), § 2 Z 3 lit a, Z 5 lit b bis d, Z 6, 7, 9 lit b bis e, Z 11, §§ 3 Abs 1 Z 1 bis 6, 6, 7, Zerlegungsmaßstäbe (§§ 13 bis 17, 25), Einheitswert (BewG) und Reform; Aufteilung auf Mieter (§ 17 MRG). Mietvertragsgebühr: § 16, § 28 GebG (Entstehen, Schuldner), gemischte Verträge, Wertsicherung, Abs 5 Z 2, 3, 5, 6, Gebührenerhöhung. *Ursprünglicher Plan:* Steuermessbetrag,
  Hebesatz (Parameter je Gemeinde), Befreiungen; Bestandvertragsgebühr (Wohnraummiete befreit seit
  2017?) aus dem RIS. Anschluss: `GrEStG/`, `MRG/`, `GebG/`. *Lieferung:* Fall 3.7.
- ~~**AP 65 — Kindergarten (Landesrecht, Art 15a B-VG):**~~ Erledigt (`Faelle/Kindergartenpflicht.lean`, `Fragen/Kindergarten.lean`, `NOeKGG/Anschluss.lean`, `NOeKGG/Besuch.lean`, `NOeKGG/Pflichtjahr.lean`, `NOeKGG/Strafe.lean`). Offen: Weitere Länder (Wien: im Wiener Kindergartengesetz keine Besuchspflicht im Text gefunden, Regelung nicht ermittelt; Burgenland und andere nicht gelesen); Nachfolge der Vereinbarung nach 2026/27 (im RIS nichts kundgemacht); Indexanpassung des Mindestbeitrags nach § 25 Abs 2 und heutiger Betrag; § 19a Abs 1 Satz 3 und Abs 7, 9, 10; Abs 4 Verfahren; Wohnsitzwechsel und Kindergartenjahr innerhalb des Jahres (erster Montag im September, Hauptferien); Frage an Fachleute: Beginnt die Schulpflicht für am 1. September geborene Kinder am selben 1. September (Modell, damit genau ein Pflichtjahr) oder ein Jahr später (dann zwei Pflichtjahre)? Siehe `reviews/2026-12-05-ap65-ap86-lebensalter.md`. *Ursprünglicher Plan:* verpflichtender Kindergartenbesuch,
  Beitragsfreiheit, Ausnahmen, Strafen, in zwei Ländern. Anschluss: `SchPflG/`, `FLAG/`,
  `Grundlagen/Lebensalter`. *Lieferung:* Fall 2.14.
- ~~**AP 66 — Schenkungsmeldung und Erbschaftsfolgen (BAO § 121a, EStG § 30 Erbe):**~~ Erledigt (`BAO/Schenkungsmeldung.lean`, `EStG/Unentgeltlich.lean`, `Faelle/HertasSchenkungen.lean`, `FinStrG/Schenkungsmeldung.lean`, `Fragen/Schenkung.lean`). Offen: Zusammenrechnung ab dem ersten Erwerb (Gleitfenster) statt rückwärts vom letzten Erwerb; Schenkungsbegriff und gemeiner Wert; Befreiungen § 15 ErbStG 1955 (lit c) und Stiftungseingangssteuer (lit d) nur als Parameter; Mindeststrafe und § 23 Abs 4 FinStrG für § 49a, Lesart des 'nicht angezeigten Vorgangs' bei Zusammenrechnung; § 49a Abs 3 (§ 109b EStG); Steuerverfangenheit (Stichtag, Spekulationsfrist alten Rechts) als Parameter, Höhe der Anschaffungskosten des Erben, Hauptwohnsitzbefreiung des Erben; Behaltefristen bei Betriebsübergabe; GrESt-Befreiung § 3 Abs 1 Z 7 (Ehegatte, Hauptwohnsitz); künftige Fassung § 121a BAO (ab 2028, Inkrafttreten prüfen). *Ursprünglicher Plan:* Meldepflicht,
  Schwellen, Frist, Strafe (FinStrG § 49a); steuerliche Folgen geerbter Immobilien (Anschaffung,
  Altvermögen). Anschluss: `BAO/`, `FinStrG/`, `EStG/Immobilienertragsteuer`, `ABGB/Erbrecht`.
  *Lieferung:* Fall 1.10.

### Ring 8 — Weitere Lücken im Alltag (seit 5. 12. 2026)

Fortsetzung der Breite (Harald, 4. 12. 2026): Gebiete, die im Alltag oft vorkommen und noch kein
eigenes Modul haben, jeweils mit Anschluss an Vorhandenes. Ablauf wie Ring 7 (Sonnet seriell,
Reviews gesammelt später).

- ~~**AP 67 — Genossenschaftswohnung (WGG):**~~ Erledigt (`Faelle/Genossenschaftswohnung.lean`, `Fragen/Genossenschaftswohnung.lean`, `WGG/Eigentum.lean`, `WGG/Entgelt.lean`, `WGG/Finanzierungsbeitrag.lean`, `WGG/Mietrecht.lean`). Offen: Valorisierte Beträge (§ 14d Abs 2, § 14 Abs 7a, § 15c lit a: 0,50, 2, 1,75 und 50 Euro) nicht im RIS gefunden, nur Nominalwerte als Parameter; Preisbildung nach §§ 13 Abs 2, 15d, 23; Verfahren nach § 22; Kündigungsgründe § 20 Abs 2; Rückzahlung bei Eintritt (§ 14 MRG); §§ 15f bis 15i; Anschluss an MRG.Eintritt und MRG.Kuendigung; Rechtsprechung zur Lesart des 6. Jahres in § 14d Abs 2 und zu Teiljahren in § 17 Abs 4. *Ursprünglicher Plan:* Kostendeckung und Entgelt (§§ 13, 14), Finanzierungsbeitrag
  und Rückzahlung bei Auszug (§ 17), Kaufoption nach zehn Jahren (§ 15c ff), Anschluss: `MRG/`,
  `WEG/`, `RichtWG/`. *Lieferung:* Fall 3.8.
- ~~**AP 68 — Informationsfreiheit (IFG):**~~ Erledigt (`Faelle/Informationsbegehren.lean`, `Fragen/Informationsfreiheit.lean`, `IFG/Geheimhaltung.lean`, `IFG/Pflicht.lean`, `IFG/Verfahren.lean`, `IFG/Zugang.lean`). Offen: Informationsregister (§ 4 Abs 2, § 5, Inkrafttreten erst drei Monate nach Kundmachung der Verfügbarkeit); Zuständigkeit und Form (§§ 3, 9 Abs 1); Beschwerdevorentscheidung (drei Wochen), Wiedereinsetzung gegen Private (§ 14 Abs 2 mit § 71 AVG), Verfahren nach § 14 Abs 3 bis 7; Zuständigkeit des BVwG oder LVwG gegen Bescheide von Verwaltungsorganen (Art 131 B-VG); Abwägung nach § 6 (nur Parameter); BVwG-Rechtsprechung zu § 6 (41 Treffer, nicht ausgewertet); Verhältnis zu Auskunftspflichtgesetzen und § 16 IFG; ob § 33 Abs 2 AVG die Fristen des IFG verschiebt (hier angewendet, nicht durch Rechtsprechung belegt). *Ursprünglicher Plan:* Recht auf Zugang zu Informationen, Frist, Ausnahmen,
  proaktive Veröffentlichung, Rechtsschutz. Anschluss: `AVG/`, `VwGVG/`, `DSG/`. *Lieferung:* Fall 7.8.
- ~~**AP 69 — Wehrpflicht und Zivildienst (WG 2001, ZDG):**~~ Erledigt (`APSG/Fristen.lean`, `APSG/Kuendigungsschutz.lean`, `Faelle/Zivildienst.lean`, `Fragen/Wehrpflicht.lean`, `WG/Aufschub.lean`, `WG/Stellung.lean`, `WG/Wehrpflicht.lean`, `ZDG/Dauer.lean`, `ZDG/Zivildiensterklaerung.lean`). Offen: Nicht modelliert: Ausbildungsdienst und Zeitsoldat im Einzelnen (WG §§ 23, 37 ff), Einberufung und Zuweisung (WG §§ 21 ff, ZDG §§ 8 ff), Widerruf der Befreiung, außerordentlicher Zivildienst, Gerichtsverfahren nach APSG §§ 14 ff, Abschnitt III und IV APSG, Entgelt und Urlaub (APSG §§ 9 ff), FLAG § 2 Abs 1 lit g (Verlängerung der Familienbeihilfe), AVRAG § 11 Abs 3, WG § 18a bis 18b. *Ursprünglicher Plan:* Stellungspflicht, Tauglichkeit, Dauer,
  Zivildiensterklärung und Fristen, Aufschub. Anschluss: `AVRAG/`/`APSG` (Arbeitsplatzsicherung),
  `StudFG/`. *Lieferung:* Fall 7.9.
- ~~**AP 70 — Basiskonto und Zahlungskonto (VZKG):**~~ Erledigt (`Faelle/Basiskonto.lean`, `Fragen/Basiskonto.lean`, `VZKG/Basiskonto.lean`, `VZKG/Kontowechsel.lean`). Offen: Valorisierte Beträge nach § 26 Abs 3 VZKG (Kundmachung im BGBl.) und die Verordnung nach § 26 Abs 2 (schutzbedürftige Gruppen) sind im RIS nicht auffindbar gewesen und fehlen; Entgeltinformation und Entgeltaufstellung (§§ 5 bis 9), Vergleichswebsite (§§ 10 bis 13), Aufgaben der FMA (§§ 28 bis 31) und die Verbindung zum Pfändungsschutz auf Konten (EO) sind nicht modelliert. *Ursprünglicher Plan:* Recht auf ein Basiskonto, Ablehnungsgründe,
  Entgeltgrenzen, Kontowechsel. Anschluss: `KSchG/`, `EO/` (Pfändungsschutzkonto, falls vorhanden).
  *Lieferung:* Fall 4.10.
- ~~**AP 71 — Öffnungszeiten (ÖZG 2003):**~~ Erledigt (`Faelle/Adventsgeschaeft.lean`, `Fragen/Oeffnungszeiten.lean`, `OeZG/Geltung.lean`, `OeZG/Offenhaltezeiten.lean`). Offen: Inhalt der Landesverordnungen nach §§ 4a, 5 Abs 2 bis 4 (Parameter), § 4a Abs 1 Z 4 (Marktnähe), § 5 Abs 3 und 4 (Beschäftigung), § 7 Z 2 und 3, §§ 12 und 13; Strafrahmen nach § 11 Satz 1 (Verweis auf die GewO, im RIS-Text der §§ 366 bis 368 GewO nicht benannt; § 368 passt wohl nicht); Täterschaft nach VStG; Lesart des § 4 Abs 2 mit § 4a Abs 1 Z 1 (Bäckerei am Samstag) und ob § 4 Abs 3 die Verordnungszeiten mitzählt; ob Samstag Werktag im Sinn des § 6 ist. *Ursprünglicher Plan:* Rahmenöffnungszeiten, Wochenhöchstmaß, Ausnahmen,
  Verordnungen der Länder als Parameter. Anschluss: `ARG/`, `GewO/`. *Lieferung:* Fall 5.11.
- ~~**AP 72 — Arbeitnehmerschutz (ASchG):**~~ Erledigt (`ASchG/Bildschirmarbeit.lean`, `ASchG/Gefahrenermittlung.lean`, `ASchG/Praeventivdienste.lean`, `ASchG/Sicherheitsvertrauenspersonen.lean`, `ASchG/Strafbestimmungen.lean`, `Faelle/Planungsbuero.lean`, `Fragen/Arbeitnehmerschutz.lean`). Offen: Mindestanzahl der Sicherheitsvertrauenspersonen (Verordnung), Bildschirmarbeitsverordnung, §§ 74 bis 76, 78, 79 bis 82, 82b, 82c, 84 bis 86 (Präventivfachkräfte, Unternehmermodell, Arbeitsschutzausschuss), §§ 6 bis 9, 11 bis 16 (Unterweisung, Koordination), AUVAsicher als Betreuungsmodell (nicht im Wortlaut §§ 77a, 78a), weitere Strafziffern des § 130 und die Täterschaft nach § 9 VStG; Lesart der Rundung in § 82a Abs 2 mit Abs 3. *Ursprünglicher Plan:* Evaluierung, Sicherheitsvertrauensperson und
  Präventivdienste nach Betriebsgröße, Bildschirmarbeit. Anschluss: `AZG/`, `ArbVG/`. *Lieferung:* Fall 2.15.
- ~~**AP 73 — Asyl (AsylG 2005, GVG-B):**~~ Erledigt (`AsylG/Aufenthaltsberechtigung.lean`, `AsylG/Familienverfahren.lean`, `AsylG/Schutzstatus.lean`, `Faelle/Bleiberecht.lean`, `Fragen/Asyl.lean`). Offen: Voraussetzungen, Ausschluss- und Entzugsgründe der Statusverordnung und Verfahrensverordnung (EU, nicht im RIS-Bundesrecht); Versagungsgründe § 60; § 9 BFA-VG; Dauer des ersten Titels nach Asyl (Art 24 Statusverordnung); § 34 Abs 3 Satz 3; Grundversorgung (GVG-B 2005) nur im Fall erwähnt; Anschluss an AuslBG nur über die Erwerbsberechtigung des § 54; Anrechnung der Asylverfahrenszeit in § 11a Abs 7 StbG; Rechtsprechung zur Lesart des § 56 Abs 1 Z 2 (Hälfte und drei Jahre); Rechtsprechung zu § 3 und § 8 hauptsächlich zur Rechtslage vor der Statusverordnung und nicht ausgewertet. *Ursprünglicher Plan:* Asyl und subsidiärer Schutz (§§ 3, 8), Aberkennung,
  Aufenthaltsberechtigung (§§ 54 ff), Grundversorgung als Verweis. Anschluss: `NAG/`, `StbG/`,
  `AuslBG/`. *Lieferung:* Fall 7.10.
- ~~**AP 74 — Organspende (OTPG):**~~ Erledigt (`Faelle/Spenderniere.lean`, `Fragen/Organspende.lean`, `OTPG/Grundsaetze.lean`, `OTPG/Lebendspende.lean`, `OTPG/Strafbestimmungen.lean`, `OTPG/Verstorbene.lean`). Offen: Kriterien der Todesfeststellung (Hirntod; im OTPG nicht geregelt); wer 'gesetzlicher Vertreter' nach § 5 Abs 1 ist (Eltern, Erwachsenenvertreter) und wie ein Vertreter im Register nach § 6 Abs 2 unterfertigt; wie einer Ärztin eine Erklärung 'vorliegt'; Inhalt der Aufklärung (§ 8 Abs 3) im Einzelnen; Zeitpunkt der Nachkontrolle nach § 9; Datensicherheit und Zugriffe nach §§ 6, 7 Abs 2 und 3; Qualität, Charakterisierung, Transport, Vigilanz und Berichte (§§ 10 bis 17) nur als Verstoßarten in § 18; Täterschaft und Verfahren; Strafrecht außerhalb des OTPG; Rechtsprechung zum OTPG im RIS nicht vorhanden (Justiz, Vwgh, Vfgh: 0 Treffer, 5.12.2026). *Ursprünglicher Plan:* Widerspruchslösung, Widerspruchsregister, Lebendspende.
  Anschluss: `PatVG/`, `ABGB/Erwachsenenschutz`. *Lieferung:* Fall 1.11.
- ~~**AP 75 — Glücksspiel (GSpG):**~~ Erledigt (`Faelle/Wirtshausautomat.lean`, `Fragen/Gluecksspiel.lean`, `GSpG/Begriffe.lean`, `GSpG/Spielbank.lean`, `GSpG/Strafen.lean`). Offen: Ziffern 3, 4, 5, 10, 11 des § 52 Abs 1 ohne Tatbestandsprüfung; Beschlagnahmeverfahren (§ 53 Abs 2 bis 4) und Einziehungsverfahren (§ 54 Abs 2); Verfall; Landesausspielungen (§ 5) und Konzessionen (§§ 14 ff, Spielbankenkonzession, § 21); Werbung (§ 56), Glücksspielabgaben (§§ 57 ff) und steuerliche Behandlung von Gewinnen (EStG; Wortlaut nicht ausgewertet); Wiener Spielapparategesetz und Sportwetten (Landesrecht); Täterschaft nach VStG; Rechtsprechung zu § 52 (692 Treffer VwGH, nur die ersten gelesen); EuGH-Rechtsprechung zum Monopol; Anschluss an GewO. *Ursprünglicher Plan:* Monopol, Ausspielungen, Spielerschutz, Strafen gegen Veranstalter und
  Werbung. Anschluss: `VStG/`, `GewO/`. *Lieferung:* Fall 6.12.
- ~~**AP 76 — Verbrechensopfer (VOG):**~~ Erledigt (`Faelle/Konzertueberfall.lean`, `Fragen/Verbrechensopfer.lean`, `VOG/Anspruch.lean`, `VOG/Antrag.lean`, `VOG/Ausschluss.lean`, `VOG/Leistungen.lean`). Offen: Beweismaß und Verfahren (§ 9), Höhe der übrigen Leistungen (§§ 3 bis 7, Verdienstentgang, Pflegezulage, Zusatzleistung), Krisenintervention (§§ 4 Abs 5, 4a), Minderung nach § 8 Abs 5, Menschenhandel (§ 1 Abs 7 Satz 2), Hilfsmittel (§ 1 Abs 8), Einbruchsdiebstahl (§ 1 Abs 9), Handlungen vor dem 1. April 2013 (§ 16), Rückersatz (§ 11); Lesart zu § 10 Abs 1 Satz 2 (Pauschale, Krisenintervention und Bestattungskosten bei verspätetem Antrag); § 85 StGB (schwere Dauerfolgen) im StGB-Modul nicht vorhanden (hier Parameter). *Ursprünglicher Plan:* Anspruchsberechtigte, Leistungen (Pauschalentschädigung für
  Schmerzengeld), Fristen. Anschluss: `StPO/` (Opferrechte), `ABGB/Schadenersatz`. *Lieferung:* Fall 6.13.

### Ring 9 — Haftung, Sozialversicherung und Mitbestimmung (seit 5. 12. 2026)

Fortsetzung der Breite (Harald, 5. 12. 2026), Ablauf wie Ring 7 und 8 (Sonnet seriell, Reviews
gesammelt später). Paragraphen sind Kandidaten aus dem Gedächtnis; maßgeblich ist das RIS.

- ~~**AP 77 — Zahlungsdienste und Phishing (ZaDiG 2018):**~~ Erledigt (`Faelle/Phishing.lean`, `Fragen/Zahlungsdienste.lean`, `ZaDiG/NichtAutorisiert.lean`). Offen: Grobe Fahrlässigkeit beim Phishing (kein Rechtssatz zu § 68 ZaDiG 2018 im RIS gefunden, OGH-Rechtsprechung außerhalb der Rechtssatzdatenbank prüfen); Schadensteilung nach § 68 Abs 4 und § 1304 ABGB; Zahlungsauslösedienste, Kleinbetragsinstrumente (§ 57), fehlerhafte Zahlungen (§§ 79, 80), Strafrecht (§ 148a StGB). *Ursprünglicher Plan:* Nicht autorisierte Zahlungen, Erstattung,
  Haftung des Zahlers (Selbstbehalt, grobe Fahrlässigkeit, Betrug), starke Kundenauthentifizierung,
  Anzeigefrist. Anschluss: `VZKG/`, `KSchG/`, `StGB/` (Betrug). *Lieferung:* Fall 4.11.
- ~~**AP 78 — Produkthaftung (PHG):**~~ Erledigt (`Faelle/Akkubrand.lean`, `Fragen/Produkthaftung.lean`, `PHG/Haftung.lean`). Offen: Neufassung nach der Richtlinie (EU) 2024/2853 (Software als Produkt, Offenlegung, Beweiserleichterungen) sobald im RIS kundgemacht; § 10 Solidarhaftung, § 12 Abs 2 und 3, § 16 Deckungsvorsorge, § 17 Importeur, § 19 Übergangsrecht; Fehlerbegriff im Einzelnen (RS0107610, RS0071549); Reihenfolge von Selbstbehalt und Mitverschulden (keine Fundstelle). *Ursprünglicher Plan:* Hersteller, Importeur, Händler als Haftende, Fehlerbegriff,
  Selbstbehalt bei Sachschäden, Haftungsausschlüsse, Verjährung. Anschluss: `ABGB/Schadenersatz`,
  `KSchG/`. *Lieferung:* Fall 4.12.
- ~~**AP 79 — Amtshaftung (AHG):**~~ Erledigt (`AHG/Haftung.lean`, `Faelle/Betriebsuntersagung.lean`, `Fragen/Amtshaftung.lean`). Offen: Beliehene und juristische Personen des Privatrechts (RS0124590), Abgrenzung Hoheits- und Privatwirtschaftsverwaltung, Bindung des Amtshaftungsgerichts an den VwGH (RS0050218), Hemmung nach §§ 1494 ff ABGB und Feststellungsklage (RS0109755), Höhe der Mäßigung (§ 2 Abs 2 DHG), Verfahrenshilfe (§ 8 Abs 1 Satz 2), Rückersatzklage nach ASGG (§ 9 Abs 3), Delegierung (§ 9 Abs 4), §§ 4, 5, 7, 10 bis 17 AHG, Fristverschiebung bei Feiertagen (§ 903 ABGB). *Ursprünglicher Plan:* Haftung des Rechtsträgers für Organe, Verschulden, Rettungspflicht
  (Rechtsmittel), Aufforderungsverfahren, Verjährung, Regress. Anschluss: `ABGB/Schadenersatz`,
  `SPG/`, `VwGVG/`. *Lieferung:* Fall 7.11.
- ~~**AP 80 — Maut und Vignette (BStMG 2002):**~~ Erledigt (`BStMG/Mautprellerei.lean`, `BStMG/Vignette.lean`, `Faelle/Vignette.lean`, `Fragen/Maut.lean`). Offen: Mautordnung (Betrag der Ersatzmaut, Preise 2027 per Verordnung, Tarife je km, Wirksamkeitsbeginn der digitalen Vignette) steht nicht im RIS Bundesrecht-Abfrage und ist Parameter; Probefahrt- und Überstellungskennzeichen (§ 6 Satz 2, § 10 Abs 3), Anhänger, § 20 Abs 3 (Emissionsklasse), automatische Überwachung (§ 19a), Lenkerauskunft (§ 103 KFG, KFG-Modul fehlt). *Ursprünglicher Plan:* Mautpflicht, Vignette und digitale Vignette,
  Streckenmaut, Ersatzmaut, Verwaltungsstrafen. Anschluss: `VStG/`, `KFG/`, `StVO/`.
  *Lieferung:* Fall 6.14.
- ~~**AP 81 — Krankenversicherung (ASVG, Leistungen):**~~ Erledigt (`ASVG/Kostenerstattung.lean`, `ASVG/Krankengeld.lean`, `ASVG/Rezeptgebuehr.lean`, `Faelle/Krankengeldbezug.lean`, `Fragen/Krankenversicherung.lean`). Offen: Bemessungsgrundlage (§§ 125, 126 ASVG), Satzungsleistungen (§ 139 Abs 2 bis 78 Wochen, § 141 Abs 3 und 4), § 139 Abs 2a bis 6 (Pension, neuer Anspruch), übrige Ruhensgründe § 143 Abs 1 Z 4 bis 8 und Wiedereingliederungsgeld (§ 143d), Rezeptgebühr 2026 und Obergrenze (Richtlinien § 30a Abs 1 Z 15), Satzungsbeträge der Kostenerstattung und Notfall § 131 Abs 3, Wochengeld. *Ursprünglicher Plan:* Krankengeld (Höhe, Dauer, Ruhen bei
  Entgeltfortzahlung), Kostenerstattung bei Wahlärzten, Rezeptgebühr als Parameter. Anschluss:
  `ASVG/`, `EFZG/`, `AngG/`. *Lieferung:* Fall 2.16.
- ~~**AP 82 — Unfallversicherung (ASVG, Arbeits- und Wegunfall):**~~ Erledigt (`ASVG/Arbeitsunfall.lean`, `ASVG/Dienstgeberhaftung.lean`, `ASVG/Versehrtenrente.lean`, `Faelle/Wegunfall.lean`, `Fragen/Unfallversicherung.lean`). Offen: Übrige Wegetatbestände § 175 Abs 2 Z 2 bis 9 (Arztweg, Bankweg, Arbeitspause, Fahrgemeinschaft), Abs 3 bis 5 (Land- und Forstwirtschaft, Schüler); § 176 Abs 1 Z 3 bis 15; Anlage 1 (Berufskrankheiten); Bemessungsgrundlage §§ 178 bis 182, Höchstbeitragsgrundlage UV; § 205 Abs 3 (Erhöhung bei Arbeitslosigkeit), Rentenänderung § 183, Integritätsabgeltung § 213a; § 333 Abs 3 (§ 477, Versicherungssumme nur Parameter), Rückgriff §§ 332, 334, 335, 337, Arbeitskollegen und Zweitschädiger; Zusammenspiel von Krankengeld und Unfallversicherung. *Ursprünglicher Plan:* Arbeitsunfall und Wegunfall
  (§§ 175, 176), Berufskrankheit, Versehrtenrente ab Minderung der Erwerbsfähigkeit, Dienstgeberhaftungs-
  privileg (§ 333). Anschluss: `ASVG/`, `ASchG/`, `ABGB/Schadenersatz`. *Lieferung:* Fall 2.17.
- ~~**AP 83 — Adoption (ABGB §§ 191 ff):**~~ Erledigt (`ABGB/Adoption.lean`, `ABGB/AdoptionEnde.lean`, `ABGB/AdoptionWirkung.lean`, `Faelle/Stiefkindadoption.lean`, `Fragen/Adoption.lean`). Offen: Wirkung von VfGH G247/2021 auf § 200 Abs 1 Z 3 (Lesart, Issue #92); Verfahren nach AußStrG (Bewilligung, Rechtsmittel, Folgen unterbliebener Anhörung); Wertungen (Kindeswohl, gerechtfertigte Weigerung, überwiegendes Anliegen eines leiblichen Kindes) sind Parameter; Erbfolge nur zweite Linie, Pflichtteil, Unterhaltshöhe; Auslandsadoptionen; Erlöschen der Beziehungen zu Verwandten der leiblichen Eltern im Einzelnen; Altersstichtag der §§ 193 (seit Issue #36 Tag der Beschlussfassung erster Instanz, nach OGH 2 Ob 201/06g und RS0048768 auf § 193 übertragen, keine Entscheidung ausdrücklich zu § 193). *Ursprünglicher Plan:* Voraussetzungen (Alter, Altersabstand), Zustimmungen und
  Anhörungen, Wirkungen (Name, Unterhalt, Erbrecht), Widerruf und Aufhebung. Anschluss:
  `ABGB/Obsorge`, `ABGB/Name`, `ABGB/Erbrecht`, `AussStrG/`. *Lieferung:* Fall 1.12.
- ~~**AP 84 — Fund und Verjährung (ABGB):**~~ Erledigt (`ABGB/Fund.lean`, `ABGB/Verjaehrung.lean`, `Faelle/Geldboerse.lean`, `Fragen/FundUndVerjaehrung.lean`). Offen: Fund: Aufwandsersatz (§ 392), Ermessen des Finderlohns (§ 393 Abs 2), Abgabe bei Dritten (RS0011012, RS0011013), Fundtiere, Denkmalfund (AP 86), Rechtsprechung zur Fassung nach der Neuregelung der §§ 388 ff. Verjährung: §§ 1495, 1496, Hemmung bei Vergleichsgesprächen, § 1489 im Einzelnen, Anerkenntnis bei 30-jährigen Fristen (RS0032394 nennt nur drei Jahre), Feiertagsverschiebung nach § 903 Satz 3 für Klagen, Verjährung nach rechtskräftigem Urteil, Verbraucherrecht. *Ursprünglicher Plan:* Fund (§§ 388 ff: Anzeige, Finderlohn, Eigentumserwerb),
  Verjährung (§§ 1478 ff: lange und kurze Fristen, Beginn, Hemmung und Unterbrechung). Anschluss:
  `ABGB/Eigentum`, `ABGB/Schadenersatz`, `ZPO/`. *Lieferung:* Fall 4.13.
- ~~**AP 85 — Volksbegehren und direkte Demokratie (VoBG 2018, Art 41 ff B-VG):**~~ Erledigt (`Faelle/Volksbegehren.lean`, `Fragen/Volksbegehren.lean`, `VAbstG/Volksabstimmung.lean`, `VBefrG/Volksbefragung.lean`, `VoBG/Einleitung.lean`, `VoBG/Eintragung.lean`). Offen: Anfechtung der Feststellung beim VfGH (§ 16 VoBG), Behandlung im Nationalrat, Anmeldung und Zulassung (§§ 3 Abs 3, 4), Eintragungsorte und -zeiten (§ 8 Abs 1, § 11), Höchstdauer der Auslandsösterreicher-Eintragung (§ 2 Abs 3 WEviG), Wählerevidenz im Einzelnen, Zuordnung zum Land bei Wohnsitzwechsel, Kostenbeträge 2027 (§ 18 VoBG, Indexanpassung per Kundmachung), Rest von VAbstG und VBefrG (Stimmlisten, Ermittlung, Anfechtung), EU-Bürgerinitiative. *Ursprünglicher Plan:* Unterstützung,
  Eintragung, 100 000 Stimmen, Behandlung im Nationalrat, Volksabstimmung und Volksbefragung.
  Anschluss: `NRWO/`, `BVG/`. *Lieferung:* Fall 7.12.
- ~~**AP 86 — Denkmalschutz (DMSG):**~~ Erledigt (`DMSG/Bodenfunde.lean`, `DMSG/Strafen.lean`, `DMSG/Unterschutzstellung.lean`, `DMSG/Veraenderung.lean`, `Faelle/Denkmalbauernhaus.lean`, `Fragen/Denkmalschutz.lean`). Offen: Neufassung BGBl. I Nr. 41/2024 im Einzelnen: Parks und Gärten (§ 1 Abs 12, § 3 Abs 4), Abwägungskriterien § 5 Abs 2a, Denkmalpflegeplan (§ 5 Abs 4), Aufhebung des Schutzes (§ 5 Abs 7), Verfahrenskonzentration (§ 5 Abs 8), Veräußerung und Sammlungen (§ 6), Haftung (§ 4a), Verfahren und Parteistellung (§ 26), Sicherungsmaßnahmen (§ 31), Wiederherstellung (§ 36), Ausfuhr (§§ 16 bis 22), Bewilligung der Nachforschung (§ 10 Abs 3 bis 10), Fundverwahrung (§ 11), Verjährungsbeginn (§ 37 Abs 9); Rechtsprechung zu § 8 fehlt im RIS; Adressat des Verbots (VwGH Ra 2025/09/0024); Verhältnis von Verfall (§ 37 Abs 3) und Schatzteilung; Werktagsbegriff in § 9. *Ursprünglicher Plan:* Unterschutzstellung (öffentliches Interesse), Veränderungs- und
  Zerstörungsverbot, Bewilligung, Fundmeldung bei Bodenfunden, Strafen. Anschluss: Bauordnungen,
  `ABGB/Eigentum`, AP 84 (Fund). *Lieferung:* Fall 3.9.

### Ring 10 — Vertiefung an Vorhandenem (seit 5. 12. 2026)

Pakete, die vorhandene Module zu einem Gebiet abrunden. Ablauf: Sonnet-Paket, danach gleich ein
Review (Skill), dann Push.

- ~~**AP 87 — Kapitalvermögen: Wertpapiere, Altbestand, Verlustausgleich (EStG, InvFG):**~~ Erledigt (`EStG/Altbestand.lean`, `EStG/Verlustausgleich.lean`, `EStG/Wegzug.lean`, `EStG/Wertpapiere.lean`, `Faelle/Wertpapierdepot.lean`, `Fragen/Wertpapiere.lean`, `InvFG/Ausschuettungsgleich.lean`). Offen: Forderungswertpapiere vor dem 1. 4. 2012 (Z 185 lit c, altes Recht), wesentliche Beteiligung nach § 31 alt (Wortlaut nicht abrufbar), Z 185 lit a zweiter Halbsatz, Nachweis ausschüttungsgleicher Erträge und Meldung, ausländische Fonds (§ 188 InvFG), Immobilienfonds, Verlustausgleich zwischen mehreren Banken ohne Option im Detail, Wegzug im Einzelnen (AP 88), DBA-Anrechnung. *Ursprünglicher Plan:*
  Veräußerungsgewinne aus Aktien und Fonds (§ 27 Abs 3), Derivate (§ 27 Abs 4), Altbestand vor
  2011 und Spekulationsfrist alt (§ 124b Z 185, § 30 alt), gleitender Durchschnittspreis (§ 27a Abs 4),
  Verlustausgleich und Depot-Verlustausgleich (§ 27 Abs 8, § 93 Abs 6), Wegzug und Depotübertrag
  (§ 27 Abs 6), ausschüttungsgleiche Erträge (InvFG 2011 § 186), Quellensteuer und Anrechnung als
  Parameter; prüfen, ob eine neue Behaltefrist im RIS kundgemacht ist. Anschluss: `EStG/Kapitalertraege`,
  `EStG/Krypto`, `EStG/KryptoAbzug`, `EStG/Tarif`, `EStG/Unentgeltlich`. *Lieferung:* Fall 5.12.
- ~~**AP 88 — Wegzugsbesteuerung (EStG):**~~ Erledigt (`EStG/WegzugBetrieb.lean`, `EStG/WegzugFolgen.lean`, `Faelle/Wegzugsbesteuerung.lean`, `Fragen/Wegzug.lean`). Offen: Wegzug einer Körperschaft, Doppelbesteuerungsabkommen und ausländische Wegzugsbesteuerung, Verlustausgleich der Wegzugsverluste im Einzelnen, Raten für natürliche Personen ohne Antrag bei EU-Wegzug (Zweifelsfrage), Umgründungen (§ 16 Abs 1a UmgrStG), lit f und g des § 6 Z 6 (Zuzug) im Einzelnen, Derivate, Anspruchszinsen und Verjährung. *Ursprünglicher Plan:* Einschränkung des Besteuerungsrechts bei Kapitalvermögen
  und Kryptowährungen (§ 27 Abs 6 Z 1), Betriebsvermögen (§ 6 Z 6), Beteiligungen und Wegzug in
  EU/EWR-Staaten mit Nichtfestsetzung oder Ratenzahlung, Wiedereinreise und Verlustberücksichtigung.
  Anschluss: AP 87 (`EStG/Wegzug.lean`), `EStG/Krypto`, `BAO/`, `NAG/`/`MeldeG/` (Wohnsitz).
  *Lieferung:* Fall 5.13.
- ~~**AP 89 — Steuern und Gebühren auf Vermögen (Querschnitt):**~~ Erledigt (`BWAG/Abgabe.lean`, `StiftEG/Eingangssteuer.lean`, `ErbStG/Rest.lean`, `Vermoegen/Belastung.lean`, `Faelle/Vermoegensbelastung.lean`, `Fragen/Vermoegen.lean`; RIS-Kürzel BWAG, StiftEG-Satz seit 1. 1. 2026 3,5 vH). Vermögensteuer: § 25a VStG 1954 idF Art. XII StRefG 1993 (BGBl. Nr. 818/1993), nicht mehr anzuwenden ab 1994 (#90). Offen: Lesart BWAG § 4 Abs 2, StiftEG vor 2026, ErbStG-Altrecht bis 31. 7. 2008, Hauptwohnsitzbefreiung beim Verkauf nach Erbe, § 26a GGG bei Erwerb von Todes wegen. *Ursprünglicher Plan (BWAbgG, StiftEG, ErbStG-Rest, GrStG, GrEStG, GGG, EStG):* Alles, was der Staat am Vermögen und am Wert mitnimmt, in einem Überblick:
  beim Erwerb (Grunderwerbsteuer entgeltlich und Stufentarif unentgeltlich, Eintragungsgebühr 1,1 %
  und Pfandrechtseintragung nach GGG TP 9, Stiftungseingangssteuer), beim Halten (Grundsteuer,
  Bodenwertabgabe auf unbebaute Grundstücke), beim Verkauf (Immobilienertragsteuer, KESt auf
  Wertpapiere und Krypto) und beim Erben (keine Erbschaftssteuer mehr, Rest des ErbStG nach den
  VfGH-Aufhebungen; Grunderwerbsteuer und Eintragung auch beim Erben). Keine Vermögensteuer seit 1994
  (Aufhebung im RIS belegen oder als offen benennen). Neu zu modellieren sind BWAbgG, StiftEG und der
  ErbStG-Rest; das Übrige wird an die vorhandenen Module angeschlossen (`GrStG/`, `GrEStG/`,
  `GGG/Eintragungsgebuehr`, `EStG/Immobilienertragsteuer`, `EStG/Kapitalertraege`, `EStG/Krypto`,
  AP 87, `PSG/`, `BAO/Schenkungsmeldung`), mit Sätzen, die die Belastung je Vorgang vergleichen (etwa
  Haus kaufen, schenken, erben, halten, verkaufen). Das Review prüft dabei auch die bisher ungeprüften
  Module aus AP 7 (`GGG/`, `GrEStG/`, `GBG/`). *Lieferung:* Fall 3.10 und eine Fragen-Seite.
- ~~**AP 90 — Zulassungsbesitzer und Lenkerauskunft (KFG 1967):**~~ Erledigt (`Faelle/Lenkerauskunft.lean`, `Fragen/Zulassung.lean`, `KFG/Lenkerauskunft.lean`, `KFG/Strafen.lean`, `KFG/Zulassung.lean`, `KFG/Zulassungsbesitzer.lean`). Offen: Verschulden (§ 5 VStG) bei der Lenkerauskunft, Aufbewahrungsdauer der Aufzeichnungen (keine Rechtssatzstelle gefunden), Voraussetzungen der Wiedereinsetzung (§ 71 AVG), verstärkte Mitwirkung bei Lenkern im Ausland, Tatort und Verjährung, §§ 40 bis 40b, 47 bis 49 KFG (Zulassungsstellen, Kennzeichentafeln), § 103a KFG (Mieter), Abs 1a bis 1d, 3, 3a, 3b, 4a bis 8 des § 134 KFG, Anschluss an BStMG (Zulassungsbesitzer als Mautschuldner). *Ursprünglicher Plan:* Pflichten des Zulassungsbesitzers
  (§ 103 Abs 1), Lenkerauskunft (§ 103 Abs 2: Frist zwei Wochen, Aufzeichnungspflicht, Verfassungsbestimmung),
  Zulassung, Abmeldung und Kennzeichen (§§ 37, 43, 44, 49), Haftpflichtversicherung als Voraussetzung
  (§ 59, § 61), Strafen (§ 134 Abs 1, Abs 3a ff, Organmandat), Verhältnis zur Ersatzmaut und
  Radarstrafe (VStG § 5, StVO § 99). Anschluss: `KFG/Begutachtung`, `BStMG/`, `StVO/`, `KHVG/`, `VStG/`.
  *Lieferung:* Fall 6.15.
- ~~**AP 91 — Bemessungsgrundlagen in Kranken- und Unfallversicherung (ASVG):**~~ Erledigt (`ASVG/BemessungKrankengeld.lean`, `ASVG/BemessungUnfall.lean`, `Faelle/Bemessungsgrundlagen.lean`, `Fragen/Bemessung.lean`). Offen: Satzungshundertsatz für Sonderzahlungen (§ 125 Abs 3; Satzung der Träger nicht gelesen), Reihenfolge von Anpassung und Kappung (§ 179 Abs 5, § 178 Abs 2), Kappung des Krankengeldes bei der Höchstbeitragsgrundlage (Lesart), Vergleichsperson (§ 179 Abs 4), billiges Ermessen (§ 182), § 181 Abs 3 und 4, § 181a, Höherversicherung, § 181b für Kinder unter 15 Jahren (Lücke), Beträge 2027 (Kundmachung steht aus), Zählweise der Versicherungstage, Zusammenrechnung mehrerer Tätigkeiten im Einzelnen. *Ursprünglicher Plan:* Bemessungsgrundlage des
  Krankengeldes (§ 125: letzter Beitragszeitraum, Sonderzahlungen), Höchstbeitragsgrundlage 2026
  (Kundmachung BGBl. II, § 108), Bemessungsgrundlage der Unfallversicherung (§§ 178 bis 181a: Jahresarbeitsverdienst,
  Mindestbemessungsgrundlage, Schüler und Studierende), Versehrtenrente der Höhe nach (§ 205), damit
  Krankengeld und Versehrtenrente echte Beträge liefern. Anschluss: `ASVG/Krankengeld`,
  `ASVG/Versehrtenrente`, `ASVG/Beitragsgrundlage`. *Lieferung:* Fall 2.18.
- ~~**AP 92 — Mutterschutz und Wochengeld (MSchG, ASVG):**~~ Erledigt (`ASVG/Wochengeld.lean`, `Faelle/Wochenbett.lean`, `Fragen/Mutterschutz.lean`, `MSchG/Entlassungsschutz.lean`, `MSchG/Schutzfristen.lean`). Offen: Wochengeld im Einzelnen: Berechnung des Nettos, Verlängerung des Beobachtungszeitraums bei nur neutralen Zeiten (Abs 3 Satz 7), Bezug von ALVG und KBGG im Beobachtungszeitraum, Lehrlinge, § 122 Abs 3, freie Dienstnehmerinnen (§ 21 Abs 3 AlVG), Sonderwochengeld im Einzelnen (§ 163), Abs 5 Z 3, Betrag nach Abs 3b Z 1 für 2027 (Kundmachung nicht gefunden), Satzungen anderer Träger als der ÖGK (BVAEB, SVS), aktuellere ÖGK-Satzung als Verlautbarung Nr. 68/2025. MSchG: Freistellung nach § 3 Abs 3 unter acht Wochen im Zusammenhang mit § 5 Abs 1 (kein Rechtssatz), Ende der Viermonatsfrist des § 10 Abs 1 (§ 902 Abs 2 ABGB oder volle Monate; kein Rechtssatz gefunden), Ende des 22. Lebensmonats (Zählung), Wahlrecht der Entlassenen und Mitteilungsobliegenheit (RS0101984), Gründe des § 12 Abs 2 im Einzelnen, § 5 Abs 2 (Arbeitsunfähigkeit nach der Entbindung), § 10a, § 15n. *Ursprünglicher Plan:* Beschäftigungsverbote vor und nach der Geburt
  (§§ 3, 5 MSchG: acht Wochen, verlängert bei Früh-, Mehrlings-, Kaiserschnittgeburt), Kündigungs- und
  Entlassungsschutz (§§ 10, 12), Wochengeld (§§ 162 bis 166 ASVG: Höhe aus dem Nettoarbeitsverdienst,
  Sonderzahlungszuschlag, geringfügig Beschäftigte), Freistellung bei Gefährdung (§ 3 Abs 3), Anschluss
  an Karenz und Kinderbetreuungsgeld. Anschluss: `MSchG/Mutterschutz`, `KBGG/`, `ASVG/Krankengeld`,
  `AngG/`. *Lieferung:* Fall 1.13.
- ~~**AP 93 — Körperverletzungsdelikte vertieft (StGB):**~~ Erledigt (`Faelle/Zugbegleiterin.lean`, `Fragen/Koerperverletzung.lean`, `StGB/Koerperverletzung.lean`). Offen: Ob § 88 Abs 2 Z 1 und 3 (Angehörige, Gesundheitsberuf) auch die schwere Körperverletzung des § 88 Abs 4 Satz 1 ausnimmt (kein Rechtssatz, keine Entscheidung gefunden; Modell: offenAbs2Abs4). Nicht modelliert: Kausalität und Zurechnung, fahrlässige Tötung § 80, § 81 Abs 2 in § 88 Abs 3, echte Konkurrenz von § 85 Abs 2 und § 87 Abs 1 (RS0134127), Konkurrenz der Abs 2, 3, 5 des § 84 untereinander, Beamtenbegriff (§ 74), Strafzumessung. Offene Frage: Sind erfolgsqualifizierte Delikte (§§ 85, 86, 87) vorsätzliche Handlungen im Sinn des § 17 Abs 1 (Verbrechen)? Das Modell nimmt das an (Modellannahme, kein Beleg). *Ursprünglicher Plan:* §§ 83 bis 88 StGB im Zusammenhang: schwere
  Körperverletzung (§ 84: Dauer über 24 Tage, Beamte, Waffe), schwere Dauerfolgen (§ 85), mit tödlichem
  Ausgang (§ 86), absichtlich schwer (§ 87), fahrlässig (§ 88: grobe Fahrlässigkeit, Angehörigenprivileg
  Abs 2), Strafrahmen und Abgrenzung; Anschluss an das VOG (§ 85 dort bisher Parameter), Diversion und
  Notwehr. Anschluss: `StGB/Delikte`, `StGB/AllgemeinerTeil`, `VOG/`, `StPO/`. *Lieferung:* Fall 6.16.

- ~~**AP 94 — Erben und Stiften nach altem Recht, Steuern rund ums Erbe (ErbStG bis 2008, StiftEG, GGG, EStG):**~~ Erledigt (`EStG/GeerbteWohnung.lean`, `ErbStG/Altrecht.lean`, `Faelle/ErbeAltUndNeu.lean`, `Fragen/ErbeUndStiften.lean`, `GGG/ErwerbVonTodesWegen.lean`, `StiftEG/Fassungen.lean`). Offen: Besitzzeit des Erblassers bei § 30 Abs 2 Z 1 EStG seit 1. 4. 2012: kein VwGH-Rechtssatz, nur das BFG-Obiter RV/7105679/2015 und die ErläutRV zu Abs 1 Satz 3 (Modell: zwei Lesarten); die EStR (Rz zu § 30 Abs 2 Z 1) wurden nicht im Original gelesen. § 26a Abs 2 GGG in der Fassung ab 1. 5. 2022 (Vorstellung als spätester Zeitpunkt): keine Rechtsprechung gefunden. Pflichtteil nach dem Stichtag: Folgerung aus Wortlaut und Fristsetzung, keine Entscheidung. Nicht modelliert: Vorerwerbe (§ 11 ErbStG), land- und forstwirtschaftliches Vermögen (§ 8 Abs 6), Familienstiftung (§ 8 Abs 3 lit c), Zwischensteuer (KStG § 13 Abs 3), Nachversteuerung, Befreiungen des StiftEG § 1 Abs 6 in den alten Fassungen, Vermächtnisnehmer bei § 26a GGG, wirtschaftliches Eigentum bei § 30 EStG, Altvermögen. *Ursprünglicher Plan:*
  Erbschafts- und Schenkungssteuer für Erwerbe bis 31. 7. 2008 (Steuerklassen, Freibeträge, Tarif nach
  ErbStG 1955 idF vor der Aufhebung durch den VfGH, G 54/06 und G 23/07; Stichtag nach § 12), StiftEG vor
  2026 (Satz 2,5 vH, Zwischensteuer und Erhöhung auf 25 vH), Eintragungsgebühr bei Erwerb von Todes wegen
  (§ 26a GGG: begünstigter Personenkreis, dreifacher Einheitswert), Hauptwohnsitzbefreiung beim Verkauf
  einer geerbten Wohnung (§ 30 Abs 2 Z 1 EStG: zählt die Besitzzeit des Erblassers?), Lesart BWAG § 4 Abs 2.
  Anschluss: AP 89 (`ErbStG/Rest`, `StiftEG/Eingangssteuer`, `BWAG/`, `Vermoegen/Belastung`),
  `GGG/Eintragungsgebuehr`, `EStG/Immobilienertragsteuer`, `ABGB/Erbrecht`. *Lieferung:* Fall 1.14.
- ~~**AP 95 — Fahrlässige Tötung und Verkehrsunfall (StGB §§ 80, 81, 88, StPO):**~~ Erledigt (`Faelle/Weihnachtsfeier.lean`, `Fragen/FahrlaessigeToetung.lean`, `StGB/FahrlaessigeToetung.lean`, `StGB/Verkehrsunfall.lean`, `StPO/Hinterbliebene.lean`). Offen: Nicht modelliert: Vollrausch (§ 287 StGB), Gemeingefährdung (§ 177 StGB) und ihre Konkurrenz mit § 81 (RS0106575), Mitverschulden und Eigenverantwortung des Opfers über die Stichworte hinaus, Strafzumessung, Suchtmittel statt Alkohol, andere Straßenverkehrsregeln (§ 20 StVO, Vorrang, Überholen), Wertung nach § 7 Abs 1 und 4 FSG, Höhe der Hinterbliebenenansprüche. Offen: Für „größere Zahl“ in § 81 Abs 3 habe ich im RIS keinen Rechtssatz gefunden (Abfrage StGB §81 Abs3: ein Treffer, LG Klagenfurt 2006), sie bleibt Parameter; zu § 198 Abs 2 Z 3 StPO (Tod eines Angehörigen) fand ich in den 40 Treffern zu § 198 keinen Rechtssatz. *Ursprünglicher Plan:* fahrlässige Tötung (§ 80
  Abs 1 und 2: mehrere Menschen), unter besonders gefährlichen Verhältnissen und grob fahrlässig (§ 81:
  Alkohol, Berauschung), Verhältnis zu § 88 Abs 3 und 4, objektive Sorgfaltswidrigkeit und
  Vertrauensgrundsatz als Parameter (Rechtsprechung belegen), Privatbeteiligung der Hinterbliebenen
  (§ 67 StPO), Diversion, Führerscheinentzug (Anschluss FSG), Regress des Haftpflichtversicherers (KHVG §
  7). Anschluss: AP 93 (`StGB/Koerperverletzung`), `StGB/Delikte`, `StGB/AllgemeinerTeil`, `FSG/`,
  `KHVG/`, `EKHG/Haftung`, `StPO/`. *Lieferung:* Fall 6.17.
- ~~**AP 96 — Verjährung im Einzelnen (ABGB §§ 1478 ff):**~~ Erledigt (`ABGB/VerjaehrungHemmung.lean`, `ABGB/VerjaehrungSchadenersatz.lean`, `Faelle/Wasserschaden.lean`, `Fragen/Verjaehrungsfristen.lean`). Offen: Samstag als Fristende nach Aufhebung des BGBl Nr 37/1961 (Rechtsprechung seit 2012 nicht abgefragt); Verjährung der Gewährleistung im VGG nach Fristablauf; Anwendbarkeit des § 933 auf den Werkvertrag (§ 1167); Anerkenntnis der 30-Jahres-Frist; Teilschäden und Dauerschäden; Beweislast; 30 Jahre der Judikatsschuld ausdrücklich im OGH-Text belegen. *Ursprünglicher Plan:* Schadenersatz nach § 1489 (Kenntnis von
  Schaden und Schädiger, lange Frist 30 Jahre, Verbrechen), §§ 1495 und 1496 (Hemmung zwischen
  Angehörigen, bei Minderjährigen, durch Verhinderung), Hemmung durch Vergleichsgespräche
  (Rechtsprechung), Unterbrechung durch Klage und gehörige Fortsetzung (§ 1497), Anerkenntnis,
  Feiertagsverschiebung nach § 903 Satz 3, Judikatsschuld (§ 1478 Satz 2), Gewährleistungsfristen im
  Vergleich (§ 933, VGG). Anschluss: AP 84 (`ABGB/Verjaehrung`), `ABGB/Schadenersatz`,
  `FAGG/Verbraucherkauf` (Gewährleistung), `ZPO/`. *Lieferung:* Fall 4.14.
- ~~**AP 97 — Kennzeichen, Mietfahrzeuge und Maut beim Zulassungsbesitzer (KFG, BStMG):**~~ Erledigt (`BStMG/Mautschuldner.lean`, `Faelle/Mietwagenurlaub.lean`, `Fragen/KennzeichenMiete.lean`, `KFG/Kennzeichen.lean`, `KFG/Mietfahrzeug.lean`, `KFG/Strafrahmen.lean`, `KFG/Zulassungsstelle.lean`). Offen: Rechtsprechung zum Autovermieter als Mautschuldner (BStMG § 4) und zur Straflosigkeit des Lenkers bei Zahlung durch den Zulassungsbesitzer fehlt; Mautordnung nicht gelesen (Rechtsnatur offen); VfGH G 180/2023 zu § 19 nicht gelesen; Vermietung gleich Überlassen nach § 23 ungeprüft; Probefahrt-, Überstellungs- und historische Kennzeichen; Verfahren der Entziehung von Kennzeichen. *Ursprünglicher Plan:* Kennzeichen und
  Kennzeichentafeln (§§ 48, 49 KFG: Wunschkennzeichen, Hinterlegung, Verlust), Zulassungsstellen (§§ 40
  bis 40b), Wechselkennzeichen, Mieter als Auskunftspflichtiger (§ 103a), Zulassungsbesitzer als
  Mautschuldner und Haftung bei der Ersatzmaut (BStMG), restliche Absätze des § 134 KFG mit Strafrahmen,
  Abmeldung und Rückgabe der Tafeln. Anschluss: AP 90 (`KFG/Zulassung`, `KFG/Zulassungsbesitzer`,
  `KFG/Lenkerauskunft`, `KFG/Strafen`), `BStMG/`, `VStG/`. *Lieferung:* Fall 6.18.
- ~~**AP 98 — Versammlung und Einzelkundgebung (VersG 1953, StVO § 82, Art 12 StGG, Art 11 EMRK):**~~ Erledigt (`Faelle/Einzelkundgebung.lean`, `Fragen/Kundgebung.lean`, `StVO/Verkehrsfremd.lean`, `VersG/Anzeige.lean`, `VersG/Begriff.lean`). Offen: Keine Entscheidung zur Mindestzahl gefunden (Parameter `mindestpersonen`, Untergrenze 2). Keine Entscheidung zur Strafbarkeit der unterlassenen Anzeige bei Spontanversammlungen (im Modell offen). VfSlg 11.866/1988 und 15.170/1998 im Review gelesen (nichts zur Zahl), 17.600/2005 liefert die Konkurrenzregel des § 86 StVO, 20.610/2023 nicht gebraucht. § 4 VersG (Wahlbesprechung) ohne Rsp. Aktueller Anlass als Merkmal der Ausnahme nach 92/02/0204 im Review ergänzt (`aktuellerAnlass`). § 82 Abs 5 liest „oder“ wörtlich, ohne geprüfte Rsp. Bannmeile, Ordner, § 6 Abs 2 und § 19a VersG sowie die Untersagung nach § 6 nur in Fall 7.2. *Ursprünglicher Plan:*
  Versammlungsbegriff nach der Rechtsprechung des VfGH (Zusammenkunft mehrerer Menschen, gemeinsames
  Wirken, Assoziation; VfGH B706/89, V1/2018), Abgrenzung zur Einzelkundgebung und zur bloßen
  Meinungskundgabe mehrerer, Spontanversammlung, Anzeigepflicht (§ 2: 48 Stunden, Inhalt, Ausnahmen wie
  § 5), Veranstalter und Strafen (§ 19), Untersagung und Auflösung (§§ 6, 13, 14), Bewilligungspflicht für
  verkehrsfremde Straßenbenützung (§ 82 StVO, Menschenansammlungen, Flugblätter, Infostände) und ihr
  Verhältnis zur Versammlungs- und Meinungsfreiheit (§ 86 StVO, Art 10 EMRK). Anschluss:
  `Faelle/Versammlung` (Fall 7.2), `StGG/Grundrechte`, `EMRK/Eingriff`, `SPG/`. *Lieferung:* Fall 7.13.
- ~~**AP 99 — Der Mietvertrags-Check als Anwendung der Bibliothek (MRG, ABGB, KSchG, MieWeG, RichtWG):**~~ Erledigt (`Fragen/Mietvertragscheck.lean`, `Pruefungen/Mietvertragscheck.lean`). Offen: Die Wertungen (Transparenz, Gröblichkeit) sind Parameter. Befristungsabschlag nur bei wirksamer Befristung (Lesart, keine Entscheidung gelesen). Erneuerung und Verlängerung der Befristung (§ 49k Abs 4 MRG) nicht modelliert, nur der Abschlusstag. Teilanwendungsbereich und Vollausnahme nur soweit Prüfung 2 und 9 sie kennen. Rechtssätze sind eine Auswahl; zu Einzelmängeln (Zinsminderungsverzicht, Kündigungsverzicht, § 30 Abs 3) wurde kein Rechtssatz gelesen. Kautionsmonatsmieten werden aus Betrag und Zins ganzzahlig gerundet. Fristende ohne Hemmung. *Ursprünglicher Plan:*
  Grundlage für das technische Paper (Abschnitt „Papers“). Prüfung 2 (`Pruefungen/Mietvertrag`) und
  Prüfung 9 (`Pruefungen/Mietzins`) werden zu einer Gesamtprüfung zusammengeführt, die auf der Bibliothek
  aufbaut statt vorgefertigte Wahrheitswerte abzufragen: Anwendungsbereich aus Tatsachen abgeleitet
  (`MRG/Anwendungsbereich`: Baujahr, Gebäudeart, Förderung), anwendbare Fassung aus dem Tag des
  Vertragsabschlusses (Mindestbefristung drei oder fünf Jahre seit 1. 1. 2026, MieWeG), Klauseln
  strukturiert (Befristung und Kündigungsverzicht in Monaten, Kaution in Cent und Veranlagung,
  Betriebskosten als Liste gegen § 21 MRG, Wertsicherung nach MieWeG und KSchG, Ausmalpflicht mit Umfang,
  Vertragserrichtungskosten als Betrag), Mietzinshöhe über Prüfung 9. Rechtsfolgen und Fristen:
  Rückforderung nach § 27 MRG und ihre Verjährung, Geltendmachung der Zinsüberschreitung (§ 16 Abs 8),
  Anschluss an AP 96 (`ABGB/VerjaehrungHemmung`). Jeder Mangel nennt seine Norm mit RIS-Dokumentnummer
  und, wo vorhanden, den OGH-Rechtssatz (Satz: die Zuordnung ist total). Metasätze: Abwärtsverträglichkeit
  mit den Beispielen der Prüfungen 2 und 9, Monotonie (eine unzulässige Klausel zu streichen, erzeugt
  keinen neuen Mangel), Stichtagsabhängigkeit (derselbe Vertrag vor und nach dem 1. 1. 2026). Ein
  vollständiges erfundenes Mustervertragsformular mit etwa fünfzehn Klauseln und ein lesbarer Prüfbericht
  (`#eval`). Anschluss: `MRG/`, `RichtWG/`, `KSchG/Klauseln`, `ABGB/`, Prüfungen 2 und 9. *Lieferung:*
  Prüfung 10.

### Papers (seit 6. 12. 2026)

Zwei deutsche Papers in LaTeX (A4, KOMA-Script `scrartcl`, Zitate von Hand in den Fußnoten), Autoren
Harald Schilly und Claude (Opus 5.5), Veröffentlichung auf aiXiv wie im Schwesterprojekt
`math-convex-analysis`. Hochgeladen
wird erst nach Haralds Freigabe.

**Builds (`.github/workflows/paper.yml`):** Ein Tag `<paper>-vN.M` baut das Paper und legt zwei Releases an:
`<paper>-vN.M` (feste Version) und `<paper>-neueste` (bei jedem Tag ersetzt, stabiler Link
`https://github.com/haraldschilly/austrian-law-lean/releases/download/<paper>-neueste/<datei>.pdf`). Der PDF-Name
ist der Name der .tex-Datei. Papers: `bericht` (`paper/oesterreichisches-recht-in-lean4.tex`, Upload mit
`paper/aixiv-publish.sh`) und `huber-2018` (`Literatur/huber-2018/dual-use-vertraege-formalisiert.tex`).

- **Technisches Paper (`paper/`):** Die Bibliothek als Grundlage, wie Mathlib für die Mathematik (Aufbau,
  Fassungen und Stichtage, Fristen, Geld in Cent, Wertungen als Parameter, Lesarten, Quellendisziplin,
  Spannungen, Reviews), und der Mietvertrags-Check (AP 99) als Anwendung; Grenzen; Zahlen mit Commit-Stand.
  Danach ein unabhängiges Review des Papers.
- **Literatur-Paper (`Literatur/<kurzname>/`):** Ein frei zugänglicher Aufsatz, der an vorhandene Module
  oder offene Issues anschließt und eine Argumentationskette hat, wird formalisiert: Prämissen als
  Annahmen, Folgerungen als Sätze, Abgleich mit Modell und Rechtsprechung. Der Aufsatz ist Gegenstand der
  Untersuchung, nie Beleg (AGENTS.md Abschnitt 4 Punkt 9). Die Suche (6. 12. 2026) fand fünf Kandidaten;
  Harald hat gewählt: **Katharina Huber, Dual-Use-Verträge: Überlegungen zum Verbraucherbegriff und zur
  rechtsaktübergreifenden Auslegung, ALJ 2018, 89–113** (CC BY, uniPUB Graz). These: Ein Vertrag mit
  gemischtem Zweck ist Verbrauchergeschäft, solange der berufliche Zweck nicht überwiegt, gegen den
  Vernachlässigbarkeitstest des OGH (7 Ob 94/14w).
- ~~**AP 100 — Gemischter Zweck und Verbraucherbegriff; Formalisierung von Huber 2018:**~~ Erledigt (`Fragen/GemischterZweck.lean`, `KSchG/GemischterZweck.lean`, `Literatur/Huber2018/Argument.lean`). Offen: Hubers Annahmen sind nicht auf Wahrheit geprüft; Zweckanteile (333, 200 Promille) angenommen; keine EuGH-Entscheidung zum Warenkauf gesucht; Lizenzangabe des Aufsatzes (CC BY 3.0 im PDF, 4.0 bei uniPUB) bei der Redaktion klären; Literaturstand des Aufsatzes nicht im Original gelesen. *Ursprünglicher Plan:* (a) Modell:
  Verbraucherbegriff bei gemischtem Zweck nach § 1 KSchG, § 344 UGB, OGH (7 Ob 94/14w und spätere
  Entscheidungen bis 2026), EuGH Gruber (C-464/01), Erwägungsgrund 17 der Verbraucherrechte-RL; Lesarten
  (Ausschließlichkeit, Vernachlässigbarkeit, Überwiegen, Aufspaltung) als Funktionen eines Zweckanteils,
  abwärtsverträglich mit `KSchG/Geltungsbereich`. (b) `AustrianLawLean/Literatur/Huber2018/`: die
  Argumentationsschritte des Aufsatzes als Prämissen und Folgerungen; welche Folgerung aus welchen Prämissen
  folgt, welche Prämisse stillschweigend mitläuft, wo das Ergebnis vom Modell und der Rechtsprechung
  abweicht. (c) Notizen für das Paper. Danach Review, dann das Paper in `Literatur/huber-2018/`.
- ~~**AP 101 — Stufenbau der Rechtsordnung und Derogationsregeln:**~~ Erledigt (`Fragen/Stufenbau.lean`, `Grundlagen/Stufenbau.lean`). Offen: Harald erinnert sich an eine frühere Erklärung des Stufenbaus mit logischen Begriffen, wahrscheinlich aus einer Sitzung auf seinem Laptop (nicht auf werk); findet er sie, kommt sie in eine neue Fassung des Berichts (Abschnitt „Stufenbau und Unionsrecht“); Kein VfGH-Rechtssatz zum Anwendungsvorrang gegenüber Verfassungsrecht und Baugesetzen gefunden (Annahme); kein ausdrücklicher OGH-Rechtssatz zu lex specialis derogat legi generali; kein VfGH-Rechtssatz zum Fehlerkalkül gefunden; ob Verwaltungsbehörden rechtswidrige Verordnungen selbst unangewendet lassen dürfen; Länder nicht unterschieden; Baugesetze nicht inhaltlich modelliert; Beleg für Verfassung als Maßstab der Gesetzesprüfung (Art 140) nennt nicht, welche Verfassung. *Ursprünglicher Plan:* `Grundlagen/Stufenbau.lean`. Stufen
  (Unionsrecht, Baugesetze, Bundes- und Landesverfassung, Bundes- und Landesgesetze, Verordnungen, Bescheide und
  Urteile) mit Belegen aus dem B-VG (Art 10–15, 18, 44, 50, 99, 139, 140); Rang als strikte Halbordnung, nicht
  total (Bundes- und Landesgesetz unvergleichbar); lex superior, lex posterior, lex specialis als Relationen, ihr
  möglicher Konflikt mit der Vorrangfrage als Parameter; Fehlerkalkül (rechtswidrige Norm gilt bis zur Aufhebung);
  Anwendungsvorrang des Unionsrechts getrennt von der Derogation. Für den technischen Bericht: `bericht-v1.0`
  wartet auf dieses Paket (Harald, 6. 12. 2026).
- ~~**AP 102 — Unionsrecht: Kern:**~~ Erledigt (`Fragen/Unionsrecht.lean`, `Grundlagen/Unionsrecht.lean`). Offen: Kein VfGH-Rechtssatz zum Anwendungsvorrang gegenüber Verfassungsrecht (der EuGH sagt es in Rs 11/70 Rn 3, dort belegt); die Grenze „contra legem“ steht ausdrücklich in C-282/10 Dominguez Rn 25 (beim Review gelesen; Pfeiffer nennt nur die nationalen Auslegungsmethoden); Weg des OGH in 8 ObA 23/23z (Charta oder konforme Auslegung) steht nicht im Entscheidungstext; Verallgemeinerung der Charta-Wirkung unter Privaten auf andere Bestimmungen als Art 31 Abs 2 und Art 21 Abs 1 (C-414/16 Rn 76) nicht belegt; Ausnahme der Unanwendbarkeit unter Privaten (CIA Security, Unilever Italia) nicht modelliert; Beschlüsse nach Art 288 Abs 4, Dreieckskonstellationen, Staatshaftung (Francovich), Vorabentscheidungsverfahren nicht modelliert; Umsetzungsfrist für Art 7 RL 2003/88 mit dem 23. 11. 1996 der RL 93/104 angesetzt (Art 18 Abs 1, bei Pfeiffer Rn 13). *Ursprünglicher Plan:* Erweiterung von `Grundlagen/Stufenbau` (oder `Grundlagen/Unionsrecht.lean`).
- ~~**AP 103 — Arbeitsvertrags-Check (Prüfung 11):**~~ Erledigt (`Pruefungen/Arbeitsvertragscheck.lean`). Offen: Entscheidungen zur Rechtsfolge einer Probezeit über einem Monat, zur Rechtsfolge einer Verfallsfrist unter drei Monaten (RS0016688: Beisätze nennen drei bis vier Monate unbedenklich, darunter „Bedenken“), zum Zusammentreffen der Jahresgrenze und des Sechsfachen bei der Konventionalstrafe und zu einer vereinbarten Bindung über vier Jahre bei § 2d AVRAG wurden nicht gelesen. Die Höchstbeitragsgrundlage ist nur für 2015, 2016 und 2026 aus den Kundmachungen belegt (andere Abschlussjahre: Hinweis, Entgeltgrenze nicht prüfbar). Nicht modelliert: Kollektivverträge, Betriebsvereinbarungen, Arbeitskräfteüberlassung, Lehrlinge, freie Dienstnehmer, Deckung einer All-in-Vereinbarung, Teilzeit (Mehrarbeit), Entwicklung der Kündigungsfrist mit den Dienstjahren, ältere Fassungen vor dem 28. 12. 2015 und die Arbeitszeit-Höchstgrenzen vor dem 1. 9. 2018 (nur Hinweis). *Ursprünglicher Plan:* Nach dem Muster des Mietvertrags-Checks: Arbeitsvertrag, wie er vorliegt (Art, Abschlusstag, Klauseln mit Zahlen), Befunde mit Norm in der Fassung des Abschlusstags, Rechtssatz, Rechtsfolge und Frist; Abwärtsverträglichkeit zu Prüfung 4, Konkurrenzklausel und Ausbildungskosten.
- ~~**AP 104 — Auslegungsquellen ohne Rang („Praxis“):**~~ Erledigt (Review `reviews/2026-12-07-ap104.md`; `Grundlagen/Auslegungsquellen.lean`, `Fragen/Auslegungsquellen.lean`, `OTPG/Verstorbene.lean`, `EStG/Wertpapiere.lean`, `GGG/Eintragungsgebuehr.lean`, `ABGB/Name.lean`, `WrBO/Querschnitt.lean`). Offen: Annahmen, die sich (ganz oder teilweise) nur auf Verwaltungsinformation, Erlässe oder Richtlinien stützen und noch nicht umgestellt sind (Modul, Annahme, Quelle): (1) EStG/Verlustausgleich: der durch die KESt-Gutschrift nicht verbrauchte Verlustrest bleibt für spätere Gewinne offen; EStR 2000 Rz 7751 Beispiel D (Erlass BMF-AV Nr. 66/2025); das Kalenderjahr als Grenze ist eine Lesart, gestützt auf Verordnung und Gesetz und die BMF-Informationsseite zu Verlusten aus Kapitalvermögen. (2) HBeG/Foerderung: die ganze Förderung der 24-Stunden-Betreuung beruht auf Richtlinien des Sozialministeriums (nicht im RIS, Zahlen Platzhalter); das ist keine Auslegung, sondern eine freiwillige Leistung ohne Gesetz. (3) Faelle/Wertpapierdepot: übernimmt die FIFO-Voreinstellung (EStR Rz 6103e) aus EStG/Wertpapiere. (4) EStG/Wertpapiere: Investmentfonds ohne öffentliches Angebot unterliegen nach InvFR 2018 Rz 149, 154 und EStR Rz 6225a dem Satz von 27,5 %; für den Verkauf von Anteilen nur diese Erlässe, für Ausschüttungen zusätzlich der Wortlaut des § 27a Abs 1. (5) EStG/Unentgeltlich: Erbfall als unentgeltliche Übernahme (§ 6 Z 9 lit a EStG) "entspricht der Verwaltungspraxis und der Lehre", Quelle nicht benannt. (6) GGG/ErwerbVonTodesWegen: übernimmt `Verhaeltnis` aus GGG/Eintragungsgebuehr (GGG-Richtlinie TP 9). (7) EStG/GeerbteWohnung: EStR Rz 6642 nur mittelbar gelesen (Issue 100). Nur zur Bestätigung herangezogen, nicht tragend (keine Umstellung nötig): SchPflG/Schulpflicht und NOeKGG/Pflichtjahr (oesterreich.gv.at stimmt mit der Wortlautlesart überein), BWAG/Abgabe (BMF-Seite zum Satz von 1 Prozent), UVG/Hoehe (BMJ-Erlass bestätigt Betrag aus ASVG § 293), EStG/Sonderausgaben (LStR-Wartungserlass deckt sich mit § 124b), EStG/WegzugBetrieb (EStR Rz 2518b sagt dasselbe wie lit c), KFG/Kennzeichen (Erlass nur in einem Rechtssatz zitiert). Umgestellt (nur Doc-Text, kein Satz): EStG/Wertpapiere (FIFO, EStR Rz 6103e), GGG/Eintragungsgebuehr (Stiefkind, GGG-Richtlinie TP 9), ABGB/Name (Wiederannahme als eigener Tatbestand: Erlass und Erläuterungen), WrBO/Querschnitt (Photovoltaik über 15 kW, Richtlinie MA 37). Offene Rechtsfragen: Wirkung gefestigter Rechtsprechung und von Rechtssätzen über den Einzelfall hinaus (kein Beleg gelesen); ob ein nicht gehörig kundgemachter Erlass mit Außenwirkung bis zur Aufhebung durch den VfGH anzuwenden ist (Art 89 Abs 1 B-VG: "gehörig kundgemachter"); ob die VwGH-Rechtssätze zu den EStR (keine beachtliche Rechtsquelle) auch für BVwG und Landesverwaltungsgerichte gelten; Vertrauensschutz bei Auskünften (Treu und Glauben, VwGH 2003/17/0334). Die Erlassqualifikation (materieller Verordnungsbegriff) ist nur an Erlässen von Bundesministern belegt; Landesbehörden und Gemeinden nicht abgefragt. Ob Richtlinien wie die EStR im Einzelnen Weisungen sind, ist nicht belegt und Parameter (`Quelle.weisung`). Issue #47 bleibt offen (keine Rechtsprechung oder Materialien zum Boten-Fall). *Ursprünglicher Plan:* Haralds Entscheidung vom 7. 12. 2026 (zu #47): Der Stufenbau bleibt unverändert; Quellen, die das Recht erklären, aber nicht binden, bekommen einen eigenen Typ neben den Stufen, keine eigene Stufe. Erfasst: Erlässe (intern bindend über die Weisung, Art 20 Abs 1 B-VG, nach außen unverbindlich), Richtlinien der Ministerien (etwa EStR), Informationsseiten von Behörden (etwa oesterreich.gv.at), Erläuterungen zu Regierungsvorlagen; ob Rechtsprechung (Rechtssätze) hier einzuordnen ist oder getrennt bleibt, im Paket entscheiden. Sätze: eine Auslegungsquelle hat keinen Rang und verdrängt keine Norm; eine Modellannahme, die nur auf Auslegungsquellen beruht, wird als solche ausgewiesen; ein Erlass mit Außenwirkung ist nach dem materiellen Verordnungsbegriff des VfGH eine Verordnung (vor dem Modellieren an einer Entscheidung belegen, AGENTS.md 4.7). Danach #47 (`OTPG/Verstorbene.lean`, Boten-Fall) auf den neuen Typ umstellen und prüfen, welche anderen Annahmen sich nur auf Verwaltungsinformation stützen. Reihenfolge: nach den Aktualisierungspaketen aus Quelle A, vor Ring 11.
- ~~**AP 111 — Praxisfälle (Tests aus der echten Welt):**~~ Erledigt (`Praxisfaelle/BAOVerjaehrung1.lean`, `Praxisfaelle/BestandvertragGebuehr.lean`, `Praxisfaelle/EntziehungMindestdauer.lean`, `Praxisfaelle/KschgRuecktritt1.lean`, `Praxisfaelle/KuendigungMahnung.lean`, `Praxisfaelle/KuendigungsfristStichtag1.lean`, `Praxisfaelle/MietzinsPraeklusion.lean`, `Praxisfaelle/PflichtteilSchenkung1.lean`, `Praxisfaelle/SchadenersatzVerjaehrung1.lean`, `Praxisfaelle/VStGStrafbarkeit1.lean`, `Praxisfaelle/VStGVerfolgung1.lean`, `Praxisfaelle/ZustGHinterlegung1.lean`, `VStG/Verjaehrung.lean`; Review `reviews/2026-12-07-ap111.md`). Offen: [Teil A] 1) VStG/Verjaehrung.lean: `pruefe` verschob die Dreijahresfrist (§ 31 Abs 2 VStG) nicht nach § 33 Abs 2 AVG; VwGH Ra 2021/17/0092 Rz 21: Fristablauf Sonntag 11. 4. 2021, Fristende Montag 12. 4. 2021. Behoben (strafbarkeitsfristEndeKal, Satz strafbarkeit_verschiebung, Praxisfall 1). 2) VStG/Verjaehrung.lean (Kopf): VwGH Ra 2017/17/0456 war als Strafbarkeitsverjährung nach § 31 Abs 2 VStG beschrieben, betrifft aber § 43 Abs 1 VwGVG (Außerkrafttreten nach 15 Monaten, Hemmung 114 Tage nach § 86a VfGG). Beschreibung berichtigt; § 43 VwGVG ist nicht modelliert (Kandidat für ein Modul VwGVG/Strafverfahren, Fristrechnung identisch mit AVG.Fristen). 3) Hemmung nach § 31 Abs 2 Z 4 VStG bei Abtretung durch den VfGH: Ra 2021/17/0092 (2021) rechnet VfGH- und VwGH-Verfahren als zusammenhängenden Zeitraum (365 Tage), die spätere Entscheidung Ra 2021/02/0198 (27. 1. 2022, RIS `JWR_2021020198_20220127L06`) rechnet beide getrennt (Ra 2022/16/0034 beruft sich darauf nur für den Beginn der Hemmung beim VwGH, ohne Abtretung); das Modell nimmt die Tage als Eingabe. Als Spannung (Art Höchstgericht) in den Kopf von `VStG/Verjaehrung.lean` eingetragen, Satz `hemmung_tage_entscheiden`; ob Praxisfall 1 nach der getrennten Zählung noch aufgeht, hängt am Tag der Vorlage der Revision, den der Text nicht nennt. 4) VStG: Beginn der Verfolgungsverjährung bei Unterlassungsdelikten (Stammrechtssatz Ra 2018/04/0134 RS 5) und Dauerdelikten ist im Modell Eingabe (Tat.abgeschlossen); ein Konstruktor für die Art des Delikts (Begehung, Unterlassung, Dauerdelikt, fortgesetztes Delikt) fehlt. 5) ZPO/Verfahrensgang: fristEnde (vier Wochen) verschiebt nicht nach § 125 ZPO bei Wochenende/Feiertag; keine passende Entscheidung gefunden, nicht geprüft. [Teil B] Keine Modellfehler gefunden. Offene Lücken: Fall 7: Der Stichtag (letztmöglicher Kündigungstag für den Endtermin) wird nicht aus dem Endtermin berechnet, sondern als Eingabe übergeben; die Quartalstermine nach § 20 Abs 2 AngG sind nicht als Rechnung vorhanden. Fall 8: Das Modell liefert den Anteil des Enkels (39.240,85 Euro), nicht den Spruch auf den Klagebetrag von 35.000 Euro; der Todestag ist im RIS anonymisiert, die Zeit seit der Schenkung ist als Untergrenze 37 Monate angesetzt. [Teil C] Kein Modellfehler in den vier Fällen. Hinweise: (1) FSG/Entziehung.lean, Dateikopf: Der angezeigte Text des Rechtssatzes Ra 2025/11/0054 L01 nennt die Verlängerung über die Mindestdauer nur für § 26 Abs 1 und 2 (der RIS-Hinweis auf den Stammrechtssatz vermerkt dagegen für den zweiten Satz „Abs. 1 bis 3“); der Entscheidungstext Ra 2025/11/0054 (8. 7. 2026) sagt in Randzahl 17 ausdrücklich „Die in § 26 Abs. 1 bis 3 FSG normierten Mindestentziehungszeiten stehen […] dem Ausspruch einer Entziehung für einen längeren Zeitraum“ nicht entgegen und wendet das auf § 26 Abs 3 zweiter Satz an. Der Vermerk 'Analogie für Abs 2a und Abs 3' im Kopf ist für Abs 3 damit durch den Entscheidungstext belegt; Abs 2a ist weiter Analogie. Beim Review von AP 111 im Kopf von FSG/Entziehung.lean nachgezogen. (2) MRG/Kuendigung.lean: Eine vor der Aufkündigung zugestellte Mietzinsklage ersetzt die Mahnung (RS0021216 laut 1 Ob 156/15w); das Modell hat dafür nur den Parameter mahnungNachFaelligkeit, die Gleichsetzung steht nicht im Modul. Zudem ist der Zeitpunkt der Zustellung (RS0070232) nicht als eigene Größe modelliert. (3) MRG/Mietzins.lean: ueberpruefungRechtzeitig nimmt die Befristung als Bool; die Wirksamkeit der Befristung (Schriftform, RS0112243, Vollmacht RS0017983) ist in MRG/Mietvertrag.lean (giltAlsUnbefristet) modelliert, beide sind nicht verbunden. Die Regel von RS0126514 (Frist beginnt bei nicht durchsetzbarer Befristung mit dem Vertragsabschluss) steht nur als Eigenschaft des Bool-Parameters, nicht als eigener Satz. Außerdem ist die Vollmacht auf Vermieterseite (mündlich genügt) und das Aneinanderreihen befristeter Verträge (RS0119647) nicht modelliert. (4) GebG/Mietvertrag.lean: bestimmtDannUnbestimmt stimmt auf den Cent mit Ro 2025/16/0004; die Linie ist neu (zwei Erkenntnisse vom 15. 12. 2025 und Ra 2022/16/0042 vom 29. 8. 2024), die frühere Verwaltungspraxis rechnete mit dem 18-fachen Deckel (Randzahl 13 der Entscheidung). *Ursprünglicher Plan:* Haralds Vorschlag vom 7. 12. 2026. Entschiedene Fälle mit bekanntem Ergebnis werden im Modell nachgerechnet: Sachverhalt so, wie das Gericht ihn festgestellt hat, Wertungsparameter so, wie das Gericht sie gewertet hat, Ergebnis per `decide` oder Beweis gegen den Spruch. Auswahl: nur bindende Quellen (Entscheidungen der Höchstgerichte, VfGH, VwGH, OGH, EuGH; Zahlen aus Kundmachungen im BGBl.), keine Auslegungsquellen ohne Rang (AP 104; die geben höchstens Befunde); nur gefestigte Rechtsprechung (Rechtssatz mit mehreren Entscheidungen, keine Einzelentscheidung gegen die Linie); keine Abhängigkeit von Nicht-Modelliertem. Widersprüchliche Entscheidungen werden kein Test, sondern eine Spannung (AGENTS.md 4.8). Geht ein Praxisfall nicht auf, ist das entweder ein Modellfehler (beheben) oder eine Spannung (festhalten), nie ein angepasster Fall. **Keine Namen von Privatpersonen** (AGENTS.md 4.12): Beteiligte heißen nach ihrer Rolle oder werden durchnummeriert bzw. buchstabiert (Person A, Person B). Ort: `AustrianLawLean/Praxisfaelle/` (je Fall Geschäftszahl, ECLI, Datum, Fundstelle im RIS, wörtliches Zitat des Spruchs oder Rechtssatzes), Übersichtsseite auf der Webseite, Kennzahl „Praxisfälle je Modul“. Pilot: etwa 15 Fälle aus vorhandenen Modulen (Mietzins, Kündigung, Urlaub, Verjährung, Gewährleistung, Steuer- und Beitragsberechnungen mit Zahlen aus dem BGBl.). Reihenfolge: nach AP 104, vor AP 105. Issues: #115 (Zählung der Hemmung bei Abtretung durch den VfGH), #116 (zweiter Beleg für Praxisfall 7). Haralds Entscheidung vom 7. 12. 2026: Praxisfall 7 (RS0134935, nur 8 ObS 5/23b) und 12 (GebG, Linie seit 2024) bleiben mit Vorbehalt im Kopf; die Kontrolle aller Fälle auf „gefestigt“ kommt später.
- ~~**AP 105 — Kleines Papier zu #78 (Klebevignette nach dem 1. Dezember 2026):**~~ Erledigt (`BStMG/Vignette.lean`, `paper/vignette/vergessene-uebergangsregel.tex`, `.github/workflows/paper.yml`). Offen: Issue 78 bleibt offen (keine Rechtsprechung; ob die Mautordnung Punkt 1.5 mit § 11 Abs 2 Satz 2 BStMG vereinbar ist, ist nicht belegt). Ob die Formel in § 11 Abs 2 dasselbe meint wie in § 12 Abs 5 und den Preisverordnungen (Entrichtung statt Preis; § 11 Abs 1 trennt Gültigkeit und Berechtigung). Review des Modells: `reviews/2026-12-07-ap105.md`; Review des Papers (AGENTS.md 4.11): `reviews/2026-12-07-paper-vignette.md`; beide haben die Rechtsnatur der Mautordnung berichtigt (VfGH V 3/2025 und OGH 8 Ob 102/25w von 2025: Rechtsakt des Privatrechts bzw. Allgemeine Geschäftsbedingungen; der VwGH 2022 sah eine Durchführungsverordnung; als Spannung im Kopf von `BStMG/Vignette.lean`). Tag vignette-vN.M und Release erst nach Haralds Entscheidung; kein aiXiv. Kommentar zu #78 (Entwurf paket/tmp-AP105/issue78-kommentar.md) erst nach Review und Push. Nicht geprüft: Folgen für Lenker (Strafbarkeit nach § 20 BStMG, Vertrauensschutz), Vorrang und Außerkrafttreten der Preisverordnungen im Modell, Verkaufsschluss der Klebevignette (nur Mautordnung Punkt 2.1). *Ursprünglicher Plan:* Haralds Vorschlag vom 7. 12. 2026. These: „Vergessene Übergangsregel oder eingebaute Formel?“ Wortlaut von § 11 Abs 2 Satz 2 BStMG (BGBl. I Nr. 83/2025) ohne Übergangsbestimmung gegen die gleichlautende Formel in § 6 Abs 2 Vignettenpreisverordnung 2025 („für Vignetten, die ab dem 1. Dezember 2025 zur Benützung der Mautstrecken berechtigen“, dort nur als Beginn der Gültigkeit sinnvoll; ältere Preisverordnungen prüfen) und Mautordnung Teil A I Punkt 1.5.1 (Verordnung nach VwGH Ra 2020/06/0156, RS0124049). Lean: beide Lesarten in `BStMG/Vignette.lean` (Muster `LesartZ4` im WaffG), Satz über die Fälle, in denen sie abweichen (Vignetten, die vor dem 1. 12. 2026 beginnen und danach gelten, auch Zehntages- und Zweimonatsvignetten), Satz, dass die wörtliche Lesart die Preisverordnung unsinnig macht. Papier nach AGENTS.md 4.11 (Zahlen über `tools/paper_zahlen.py`, Review vor dem Tag). Den Fund zur Preisverordnung nach dem Review als Kommentar in #78. Reihenfolge: nach AP 111.
- ~~**AP 112 — Übersicht aller Steuern, Abgaben und Gebühren („Steuern in Österreich“):**~~ Erledigt (Review `reviews/2026-12-07-ap112.md`; `site/steuern.json`, `site/steuern.md`, `site/build.py`, `site/start.md`, `site/style.css`, `verify/check_sources.sh` Regel 6). Offen: 0) Nach dem Review: 98 Zeilen (Punzierungsgebühren nach Punzierungsgesetz 2000 § 13 ergänzt); die Paketsteuer steht im konsolidierten RIS (Gesetzesnummer 20013257); Beträge, die eine Verordnung oder Kundmachung anpasst (GGG Tarifpost 1, Oö Ortstaxe, Studierendenbeitrag), stehen mit dem geltenden Wert und dem Grundbetrag; vor jedem Stand-Update die Anmerkungen zu den Beträgen (RIS „Anm.“) lesen. 1) Lücken der Liste (nicht aufgenommen, weil keine geltende Rechtsgrundlage gefunden oder nicht gelesen): Weinsteuer (FAG 2024 § 10 Abs 1 nennt sie, kein Gesetz im RIS gefunden), Kapitalverkehrsteuern/Gesellschaftsteuer (FAG nennt sie, im BMF-Verzeichnis als Abgabenart; im RIS nur die Änderungsartikel Art I BGBl. Nr. 158/1966, Wertpapiersteuer ab 1968 nicht mehr zu erheben, und Art XVI BGBl. Nr. 818/1993, kein Gesetzestext der Gesellschaftsteuer), Sicherheitsbeitrag (Abgabenart SI im BMF-Verzeichnis; das FAG 2024 § 9 Z 2 nennt eine „Sicherheitsabgabe“; in beiden Fällen Gesetz nicht gefunden), Einmalzahlungen CH/FL (Abkommen), Beihilfenäquivalent, Beitrag von land- und forstwirtschaftlichen Betrieben (FLAG), Nachtschwerarbeitsbeitrag, Wiener Abfallgebühr (Norm der Gebühr nicht gefunden), Landwirtschaftskammerumlagen und weitere Kammern (Landesrecht), Jagd- und Fischereiabgaben der anderen Länder, Ortstaxen und Tourismusbeiträge der anderen Länder, Hundeabgaben, Parkabgaben, Kanal- und Wassergebühren der anderen Länder (je Abgabenart nur ein Landesgesetz erfasst), Straßenbenützungsabgaben der Länder. 2) Zu mehreren Zeilen sind Sätze nicht gelesen (satz null): Tabaksteuer, Alkoholsteuer, Zwischenerzeugnissteuer, Elektrizitäts-, Erdgas- und Kohleabgabe, Werbeabgabe, Flugabgabe, Kraftfahrzeugsteuer, Versicherungssteuer, Bodenwertabgabe, Mindeststeuer, Stabilitätsabgabe, NEHG-Preis, Kommunalsteuer-Befreiungen, Wohnbauförderungsbeitrag, BSVG, Eingabengebühr VwGH, Wiener Gebrauchsabgabe. 3) Große Abgaben ohne Modell (nach Aufkommen, Kandidaten für Ring 11): Mineralölsteuer, Tabaksteuer, Kraftfahrzeugsteuer, Versicherungssteuer, Werbeabgabe, Alkoholsteuer, Wohnbauförderungsbeitrag, Kammerumlagen, Zölle, Altlastensanierungsbeitrag, Elektrizitäts- und Erdgasabgabe, Glücksspielabgaben (nur Spielbank-Zutritt modelliert, nicht die Abgaben), Flugabgabe, Digitalsteuer. 4) Ob Maut, Studienbeitrag und ORF-Beitrag Abgaben im Sinn des F-VG sind, ist nicht entschieden (die Zeilen sagen es). 5) Die Einordnung von Wiener Dienstgeberabgabe nach dem FAG ist nicht geprüft. 6) Die FAG 2024 nennt § 9 Z 2 weiter eine „Straßenbenützungsabgabe“, deren Gesetz nicht gefunden wurde; das BStMG ist nicht gleichgesetzt. 7) Frage an Harald: Soll die Seite auch Abgaben je Bundesland vollständig führen (neun Länder mal ein Dutzend Abgabenarten), oder bleibt es bei einem Beispiel je Art? *Ursprünglicher Plan:* Haralds Vorschlag vom 7. 12. 2026, auch für Laien gedacht (es heißt, Österreich habe über 100 Steuern; die Zahl ist zu belegen, nicht zu übernehmen). Neue Seite der Webseite mit einer Tabelle aller Abgaben, je Zeile: Name, Art (Einkommen- und Ertragsteuer, Verbrauchsteuer, Verkehrsteuer, Gebühr, Beitrag, Zoll, Landes- oder Gemeindeabgabe), Rechtsgrundlage (Gesetz, Paragraph, Link ins RIS), wer erhebt (Bund, Land, Gemeinde, Sozialversicherung), Bemessungsgrundlage, Satz oder Betrag mit Stand, **Modul im Modell** (Link auf die Modulseite, Satz) oder „nicht modelliert“. Kennzahl „modelliert: X von Y“. Quelle der Liste: Abgabenübersicht des BMF und das Gesetzesregister im RIS, mit Websuche gegengeprüft (AGENTS.md 4.7); jede Zeile mit Fundstelle, keine Liste aus dem Gedächtnis. Daten in einer Datei (etwa `site/steuern.json`), die Seite wird von `site/build.py` erzeugt, damit sich Satz und Modul nicht auseinanderentwickeln; `verify/check_sources.sh` prüft, dass jedes genannte Modul und jede Norm in `stand.json` existiert. Erster Schritt (Recherche, ohne Lean): vollständige Liste mit Rechtsgrundlagen erstellen und mit den vorhandenen Modulen abgleichen; danach ergibt sich, welche Abgaben als Module fehlen (Kandidaten für Ring 11). Sozialversicherungsbeiträge, Kammerumlagen und Gebühren (Verwaltungsabgaben, Gerichtsgebühren, Rundfunkgebühr) kommen in eigenen Gruppen, weil sie keine Steuern im engeren Sinn sind. Reihenfolge: nach AP 105, vor Ring 11.
- ~~**AP 113 — Steuernseite: Landes- und Gemeindeabgaben vollständig, mit Volksmund-Namen:**~~ Erledigt (`site/steuern.json`, `site/steuern.md`, `site/build.py`, `site/style.css`, `verify/check_sources.sh`; Review: `reviews/2026-12-07-ap113.md`, Funde eingearbeitet). Offen: 1) Issue #117: alle fünf Punkte sind aufgenommen (Weinsteuer 0 Euro, Beitrag land- und forstwirtschaftlicher Betriebe, Straßenbenützungsabgabe, Sicherheitsabgabe und Erbschaftssteueräquivalent je als Zeile in „Abgeschaffte Abgaben“, nach dem Review; Entwurf eines Kommentars in paket/tmp-AP113/issue117.md, nicht gepostet). 2) Landes- und Gemeindeabgaben: die Liste ist je Land nicht vollständig. Nicht aufgenommen, weil nicht gelesen oder im RIS-Landesrecht nicht gefunden (je Land zu prüfen): Jagd- und Fischereiabgaben (nur die Fischerkartenabgabe Niederösterreich geführt; im RIS-Landesrecht gibt es Jagdabgaben in Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol und Vorarlberg, Fischereiabgaben in Tirol und im Burgenland), Wohnbauförderungsbeitrags-Tarife (nur das Burgenland geführt; im RIS-Landesrecht auch NÖ, Kärnten, OÖ, Salzburg, Steiermark, Tirol, Wien), Mautabgaben für Höhenstraßen (Tirol), Abgaben von freiwilligen Feilbietungen und Eingabengebühren im Vergabe-Nachprüfungsverfahren (FAG 2024 § 16 Abs 1 Z 13 und 18; kein Landesgesetz gelesen), Ankündigungs- und Anzeigenabgaben, Hundeabgaben und Gebrauchsabgaben einzelner Länder (je Land siehe site/steuern.json), Tourismusbeiträge und Ortstaxen einzelner Länder, Abfall-, Kanal- und Wassergebühren (je Land nur die gelesene Norm), Gemeinderecht einzelner Gemeinden außer Wien und Linz (Gemeinden regeln Tarife und Verordnungen selbst; die Zahl der Gemeinden macht eine vollständige Erfassung ohne Gemeinde-Auswahl nicht möglich), Kammerumlagen der Länder. 3) Sätze nicht gelesen (satz null) bei 97 Zeilen (davon 10 abgeschaffte), darunter die Tarife der Wiener Gebrauchsabgabe, der Parkometerabgabe, der Wiener Wasser- und Abwassergebühren, der Landes- und Gemeindeverwaltungsabgaben und aller Kanal- und Wasserbeiträge (Tarife stehen meist in Verordnungen der Gemeinden). 4) Die Rechtsnatur der Linzer „Entgelte“ (Tarifordnung Sondernutzung) und die Tarife der Linzer Gebrauchsabgabenordnung sind nicht eingeordnet. 5) Die Zuordnung der neuen Zeilen zu den Modulen der Lean-Dateien ist nicht erfolgt (Modelle für Landes- und Gemeindeabgaben fehlen; zwei Landeszeilen und vier Gemeindezeilen sind modelliert). 6) Aus AP 112 weiter offen: die dort genannten Lücken und nicht gelesenen Sätze des Bundes, soweit nicht oben erledigt (Weinsteuer, Beitrag land- und forstwirtschaftlicher Betriebe, Straßenbenützungsabgabe, Sicherheitsabgabe, Erbschaftssteueräquivalent sind aufgenommen). *Ursprünglicher Plan:* Haralds Wunsch vom 7. 12. 2026 (Beispiel: die „Luftsteuer“ der Stadt Wien; umgangssprachlich die Gebrauchsabgabe, Wr. Gebrauchsabgabegesetz 1966, Abgabe für Vorbauten, Markisen, Werbeschilder, Schanigärten; auch Linz wird so genannt, Quelle prüfen). Die Zeilen der Landes- und Gemeindeabgaben in `site/steuern.json` bisher nur ein Beispiel je Art; jetzt alle Länder und, wo es Gemeindeabgaben nach Landesrecht gibt, je Land die Rechtsgrundlage; neues Feld `volksmund` (Liste) für umgangssprachliche Namen, nur mit Quelle; Seite: Spalte oder Zusatz „auch genannt“, Tabellen je Land lesbar auf dem Handy. Ungewöhnliche Abgaben (Zweitwohnsitz-, Freizeitwohnsitzabgabe, Seilbahn-, Schotter-, Naturschutzabgabe, Kanal-, Anzeigen- und Ankündigungsabgabe, Vergnügungs- und Lustbarkeitsabgabe u. a.) werden nicht bewertet („absurd“ steht nirgends), nur sachlich geführt; Auffälliges kommt in den Befund. Dazu Issue #117 abarbeiten, soweit die Quellen es hergeben. Reihenfolge: vor Ring 11.
- ~~**AP 106 — Aktualisierung Jahreswechsel 2027: Sozialversicherung und Arbeit (Quelle A, 7. 12. 2026):**~~ Erledigt (`ASVG/Beitragsgrundlage.lean`, `ASVG/Pflichtversicherung.lean`, `AlVG/Arbeitslosengeld.lean`, `AlVG/Weiterbildungsgeld.lean`, `BEinstG/Beschaeftigungspflicht.lean`, `FLAG/Dienstgeberbeitrag.lean`, `Faelle/Behindertenquote.lean`, `Pruefungen/Arbeitsvertragscheck.lean`, `Aenderungen.lean`; Review `reviews/2026-12-07-ap106.md`). Offen: Die Verordnung „Aufwertung und Anpassung 2027“ (Aufwertungszahl, Höchstbeitragsgrundlage, feste Beträge, Pflegegeld) ist am 7. 12. 2026 im RIS nicht kundgemacht; sobald sie da ist: ASVG/Beitragsgrundlage (hbgTag2027), Pruefungen/Arbeitsvertragscheck (hbgTagFuer 2027, Issue #114), ASVG/BemessungUnfall, ASVG/Wochengeld, BPGG/Pflegegeld, UVG/Hoehe und die 2026-Werte der übrigen Module mit Stichtag 2027 nachziehen. Die Beträge der Ausgleichstaxe 2027 stehen noch nicht in den Anmerkungen von BEinstG § 9 Abs 2 (konsolidierte Fassung der Verordnung noch ohne NOR-Nummer). BMSVG § 17 ab 1. 1. 2028 (Einmalprämie in Lebensversicherung, neuer Abs 4: Übertragung in ein Pensionskassen-Standardprodukt) und KBGG § 51 Abs 3 (ab 4. 3. 2028) nur in stand.json. *Ursprünglicher Plan:* Angekündigte Fassungen ab 1. 1. 2027: ASVG §§ 44, 49, 51, 108 (BGBl. I Nr. 62/2026, 88/2026), ASVG § 5 ab 1. 4. 2027 (BGBl. I Nr. 89/2026), AlVG § 1; AlVG §§ 26, 26a gelten nicht mehr (prüfen: Weiterbildungsgeld weggefallen?); Ausgleichstaxe 2027 (BGBl. II Nr. 360/2026; die Verordnung 2026 tritt mit 31. 12. 2026 außer Kraft); Aufwertung und Anpassung 2026 (BGBl. II Nr. 263/2025) tritt mit 31. 12. 2026 außer Kraft, die Verordnung für 2027 ist im RIS noch nicht kundgemacht (Stand 7. 12. 2026, `ris.py aenderungen --teil 2`); dazu die Höchstbeitragsgrundlage 2027 für #114. Später wirksam, nur `stand.json` (`bekannt`, `notiz`): BMSVG § 17, FLAG § 41 (2028), KBGG § 51 (4. 3. 2028). Je Änderung ein Satz in `Aenderungen.lean`.
- ~~**AP 107 — Aktualisierung Jahreswechsel 2027: Steuern (Quelle A):**~~ Erledigt (Review `reviews/2026-12-07-ap107.md`; `Aenderungen.lean`, `EStG/Gewinnermittlung.lean`, `EStG/Lohnsteuer.lean`, `EStG/Sonderzahlungen.lean`, `EStG/Veranlagung.lean`, `EStG/Werbungskosten.lean`, `Faelle/Autokauf.lean`, `KStG/Koerperschaftsteuer.lean`, `NoVAG/Abgabe.lean`). Offen: Telearbeitspauschale (§ 26 Z 9 EStG, ab 1. 1. 2027 ebenfalls geändert laut § 124b Z 497) und Aktivitätsfreibetrag (§ 105a EStG, BGBl. I Nr. 88/2026, ab 1. 1. 2027; Abs 2 und § 41 Abs 1 Z 12 lit m verweisen darauf) sind nicht modelliert. NoVAG § 3 Abs 2 Z 3: Gebietskörperschaften (Polizei, Zoll, Justizwache, Bundesheer) und die Voraussetzungen der Bekanntgabe der Fahrzeugidentifizierungsnummer und der Sperre in der Genehmigungsdatenbank sind nicht modelliert. KStG § 22 Abs 1: Die Staffel ab 2028 setzt das Modell beim Jahr an (Wirtschaftsjahre, die nach dem 31. 12. 2027 beginnen), ausländische ausgenommene Einkünfte bleiben außer Ansatz (nicht modelliert), ebenso § 22 Abs 1a (beschränkt Steuerpflichtige nach § 1 Abs 3 Z 2 und 3). *Ursprünglicher Plan:* EStG §§ 2, 10, 16, 41 ab 1. 1. 2027 (BGBl. I Nr. 62/2026, 88/2026), EStG § 67 und KStG § 24 ab 1. 1. 2028, BAO § 211 ab 1. 1. 2027, NoVAG (BGBl. I Nr. 104/2026, 2. 12. 2026), Mitteilungen nach § 109a EStG (BGBl. II Nr. 336/2026). Je Änderung ein Satz in `Aenderungen.lean`.
- ~~**AP 108 — Aktualisierung Verfahren und Sonstiges (Quelle A):**~~ Erledigt (Review `reviews/2026-12-07-ap108.md`; `ABGB/Erwachsenenschutz.lean`, `Aenderungen.lean`, `Faelle/Werklohnklage.lean`, `GGG/Pauschalgebuehr.lean`, `ORFBeitrG/Verfahren.lean`, `StPO/Diversion.lean`, `WiEReG/Eigentuemer.lean`, `ZPO/Verfahrensgang.lean`). Offen: ZPO § 517 Abs 1 (Rekursgrenze) und § 518 Abs 3 (Endbeschluss im Besitzstörungsverfahren) werden ab Entscheidungen 2027 ebenfalls von 2 700 auf 3 500 Euro angehoben (`NOR40279837`, `NOR40279838`), sind im Modell nicht modelliert. ZPO § 502 Abs 5 Z 5 (§ 549) entfällt ab Klagen 2031, die Ausnahmen nach Abs 5 sind im Modell Parameter. WiEReG 2027 (Gesetzesnummer 20013323, ab 10. 7. 2027) ersetzt das WiEReG: das Modul `WiEReG/Eigentuemer.lean` gilt nur bis 9. 7. 2027, ein Stichtag fehlt (nur der Vergleich `mindestensViertel`); Meldepflichten und Fristen des neuen Gesetzes (§§ 3, 6) sind nicht modelliert. StPO § 199 hat ab 2029 keine Fassung, ob der Gesetzgeber verlängert, ist offen; die Vereinbarung Elementarpädagogik hat keine Nachfolgevereinbarung im RIS (Stand 7. 12. 2026), die Besuchspflicht nach Art 5 gilt ab 1. 9. 2027 nur, wenn eine neue Vereinbarung oder Landesrecht sie trägt (im Modell nicht entschieden). *Ursprünglicher Plan:* ZPO § 501 ab 1. 1. 2027 (BGBl. I Nr. 62/2026); nur `stand.json` für die fernen Termine: ZPO § 502 (2031), GGG § 32 (2034), ABGB § 274 (2029), StPO § 199 (außer Kraft mit 31. 12. 2028), WiEReG §§ 2, 5 (außer Kraft mit 9. 7. 2027, keine Folgefassung), ORF-Beitrags-Gesetz § 9 (2028), Vereinbarung Elementarpädagogik (außer Kraft mit 31. 8. 2027).
- ~~**AP 109 — Neue Rechtsprechung Zivilrecht (Quelle A):**~~ Erledigt (Review `reviews/2026-12-07-ap109.md`; `MRG/Mietzins.lean`). Offen: Nahe liegende, im Modell nicht abgebildete Fragen aus der neuen Rechtsprechung (Stand 7. 12. 2026): (1) MRG § 30 Abs 2 Z 13 und § 29 Abs 1 Z 3 lit a: Schriftform mit Unterschrift beider Parteien auch für den vereinbarten Kündigungsgrund (RS0068994, 5 Ob 106/26p), Z 13 ist nur über `weitere` abgebildet. (2) Rechtsmissbrauch (venire contra factum proprium, RS0128483) gegen die Berufung auf einen Formmangel: Nach 5 Ob 106/26p (Pkt 3.3) geht das Interesse an der Einhaltung des Formzwangs vor, anders nur bei absichtlicher sittenwidriger Vereitelung der Form oder arglistiger Irreführung; die Mietvertragsprüfung kennt den Einwand nicht. (3) Unbedingter Staffelmietzins mit Angemessenheitsgrenze je Staffel (RS0111097), höherer Mietzins nach Ende der Förderungsdauer (RS0119201), Anwendungsbereich von § 6 Abs 1 Z 5 KSchG (nur einseitige nachträgliche Erhöhung) und Vordatierung des Basismonats einer Wertsicherung (1 Ob 145/26v Rz 9 bis 19): weder Staffelmiete noch Basismonat sind modelliert. (4) EO § 382d Z 3: Interessenabwägung beim Aufenthaltsverbot (RS0112179, 6 Ob 126/26m Pkt 3.5.1); `kann382c` kennt sie, für § 382d gibt es keine Voraussetzungsfunktion. (5) WEG § 24 Abs 6: Heilung von Beschlussmängeln durch unterbliebene Anfechtung, auch gegenüber dem Verwalter, und unheilbare Nichtigkeit ohne Rechtsschein (RS0118450, RS0122765, 5 Ob 134/26f Pkt 2.2). (6) VersVG § 6: Abgrenzung Obliegenheit und Risikobegrenzung (RS0080166, 7 Ob 100/26w): Das Modell nimmt die Einordnung (`Zweck`) als Parameter. Außerdem: § 12 Abs 3 VersVG vom VfGH aufgehoben (G 176/2025, Ablauf 31. 5. 2027), Verjährung nach § 12 VersVG nicht modelliert. *Ursprünglicher Plan:* neue oder geänderte Rechtssätze und Entscheidungen (`ris.py stand` am 7. 12. 2026, nach der Korrektur, die alle Seiten liest; Liste im Bericht des Hauptagenten): ABGB §§ 7 (2), 179 (2), 246 (2), 253, 833, 879 (11), WEG § 24 (5), MRG §§ 16 (5), 21, 29 (2), 30, KSchG §§ 3, 6 (4), VersVG § 6 (2), PHG §§ 1, 2, 5 (2), EO § 382b, ZPO § 41. Je Dokument lesen; bestätigt es das Modell, nur `gesichtet` in `stand.json`, sonst Modell und Befund anpassen.
- ~~**AP 110 — Neue Rechtsprechung Öffentliches Recht, Arbeit, Wettbewerb (Quelle A):**~~ Erledigt (Review `reviews/2026-12-07-ap110.md`; `BEinstG/Diskriminierung.lean`, `GSpG/Begriffe.lean`). Offen: Nahe liegende, im Modell nicht abgebildete Fragen aus der neuen Rechtsprechung (Stand 7. 12. 2026): (1) Parteiantrag auf Normenkontrolle (Art 140 Abs 1 Z 1 lit d B-VG) und sein Ausschluss im Exekutionsverfahren (Art 140 Abs 1a B-VG, § 62a Abs 1 Z 9 VfGG; VfGH G223/2026 ua): Grundlagen/Stufenbau kennt weder Partei- noch Individualantrag. (2) ASVG § 333 Abs 1: Rechtsmissbrauch (venire contra factum proprium, RS0128483 T1, 2 Ob 214/11a) bei Geltendmachung des Haftungsprivilegs durch den Dienstgeber; ASVG/Dienstgeberhaftung kennt den Einwand nicht. (3) AZG § 10: Zeitausgleich ist nur eine andere Verteilung der Arbeitszeit, kein Entgelt; ein Geldanspruch auf das Zeitguthaben besteht während des Dienstverhältnisses nur in Ausnahmefällen (RS0051784, 9 ObA 26/26b Rz 8, 8 ObA 61/25s Pkt 3.5); nicht modelliert. (4) § 12 VersVG: Verjährung (Abs 1 und 2) und die vom VfGH aufgehobene Klagefrist des Versicherers (Abs 3, G 176/2025, Aufhebung mit Ablauf des 31. 5. 2027, BGBl. I Nr. 34/2026; ab 1. 6. 2027 NOR40277940 ohne Abs 3) sind nicht modelliert; Stichtag und Änderungstest wären bei Aufnahme von § 12 VersVG (PLAN AP 32 nennt ihn unter „Offen“) nachzuholen. *Ursprünglicher Plan:* B-VG Art 140 (5 VfGH-Rechtssätze September und Oktober 2026), ASVG § 333, AZG § 10, BEinstG § 7b, MuttSchG § 10, GSpG §§ 1, 52, UrhG § 78, UWG § 14; wie AP 109.
  Rechtsakte nach Art 288 AEUV (Verordnung, Richtlinie, Beschluss); unmittelbare Geltung der Verordnung;
  Wirkung einer Richtlinie nur nach Ablauf der Umsetzungsfrist, unbedingt und hinreichend genau, nur gegen den
  Staat (vertikal), nicht zwischen Privaten; unionsrechtskonforme Auslegung; Primärrecht (EUV, AEUV,
  Grundrechte-Charta, Art 6 EUV) nur als Stufe. Anschluss an DSGVO, KSchG (umgesetzte Richtlinien) und die
  Spannung zur Urlaubsverjährung. Belege aus dem Vertragstext und EuGH-Urteilen im Original (EUR-Lex, curia).
  Inhalt des EU-Rechts nicht (siehe „Zweck“). Der technische Bericht wartet auch auf dieses Paket.

### Ring 11 — Steuern, Abgaben und Gebühren: die Lücken schließen (seit 7. 12. 2026)

Anlass: Die Seite „Steuern und Abgaben“ (AP 112/113, `site/steuern.json`) führt 212 Zeilen, davon 32 im Modell
(Stand 7. 12. 2026). Haralds Auftrag vom 7. 12. 2026: die Lücken schließen. Ziel von Ring 11: Jede geltende
Abgabe der Liste hat ein Modul mit Rechenregel (Bemessungsgrundlage, Satz mit Stand, Betrag), oder die Zeile
sagt ehrlich, warum nicht („nicht modelliert“ mit Grund). Die Kennzahl „modelliert: X von Y“ ist der Fortschritt.

Regeln für jedes Paket in Ring 11 (zusätzlich zu PAKET.md):
1. **Rechenregel, nicht nur Satz:** Eine Funktion von Sachverhalt (Menge, Wert, Fahrzeug, Aufenthalt …) zum Betrag, mit
   Fassungsstichtag und, wo die Sätze zum 1. 1. 2027 (oder später) gesetzlich feststehen, mit beiden Fassungen
   (Muster `Aenderungen.lean`). Beträge nur aus dem RIS im Wortlaut; Aufwertungs- und Valorisierungswerte nur aus der
   Kundmachung.
2. **`site/steuern.json` pflegen:** Je Abgabe des Pakets `module`, `satzname`, `satz` (mit Stand) und `anmerkung`
   nachtragen; Regel 6 in `verify/check_sources.sh` prüft das. Die Kennzahl auf der Startseite zieht die Zahlen selbst.
3. **Landesrecht als Tabelle:** Abgaben der Länder und Gemeinden als Parameter je Land (neun Länder, Fundstelle je Eintrag),
   nicht neun Module; wo die Gemeinde frei regelt (Hundeabgabe, Parkgebühr, Gebühren), Ermächtigung und Obergrenze des
   Landes modellieren, den Satz der einzelnen Gemeinde nur als Eingabe (Wien und Linz als Beispiel).
4. **Praxisfälle** nach AGENTS.md 4.12 und AP 111: Wo gefestigte Rechtsprechung mit Zahlen vorliegt (VwGH, VfGH, BFG nur
   mit Vorbehalt), ein Praxisfall; sonst keiner (nicht erzwingen).
5. **Je Paket:** 3 bis 5 Fragen (`Fragen/`), ein Fall mit Zahlen (`Faelle/`), wo es sich anbietet; Befund auf
   `site/befunde.md`; Review (Skill) und Push; Issues nur für echte offene Rechtsfragen.
6. **Reihenfolge nach Relevanz für Privatpersonen und Aufkommen** (BMF-Abgabenerfolg; das erste Paket holt die Zahlen
   und legt die Reihenfolge fest, die Liste unten ist der Vorschlag).

- ~~**AP 114 — Abgabenarten (Grundlagen):**~~ Erledigt (Review `reviews/2026-12-07-ap114.md`; `Fragen/Abgabenarten.lean`, `Grundlagen/Abgabenarten.lean`). Offen: (1) Issue-Kandidat: Verhältnis des Äquivalenzprinzips (Erträge höchstens gleich Aufwendungen, VfGH E 248/2019) zur Grenze des § 17 Abs 3 Z 4 FAG (doppeltes Jahreserfordernis): Das Modell hat beide nebeneinander (`aequivalenz_genuegt_fag`, `fag_grenze_nicht_aequivalent`); ein Rechtssatz, der sie zueinander ins Verhältnis setzt, wurde nicht gefunden (V 31/2019 prüft die Grenze des Gesetzes; V 435/2020 misst die Kostenüberdeckung am einfachen Jahreserfordernis und fragt nach dem „Charakter einer Steuer“, ohne die Grenze des § 17 Abs 3 Z 4 FAG dazu ins Verhältnis zu setzen; Review 7. 12. 2026). (2) Issue-Kandidat: Abgrenzung Steuer, Gebühr und Beitrag; kein VfGH-Rechtssatz gefunden, `Art` ist Angabe des Aufrufers. (3) Studienbeitrag: Abgabe im Sinn des F-VG? Keine Entscheidung gefunden; Kammerumlagen und Hochschülerschaftsbeitrag ebenso (nur die Beschreibung der Kammerumlage in V 8/12). (4) Die Vignette (zeitabhängige Maut) ist nicht entschieden; G 26/05 betrifft die fahrleistungsabhängige Maut, eine Übertragung wäre Analogie. (5) Landesumlage und Bezirksumlage (§ 3 Abs 2 F-VG, Landesumlagegesetze) im Modell `ungeklaert` (Ertragshoheit nicht in § 6 Abs 1 eingeordnet). (6) Wiener Dienstgeberabgabe, Wettterminal- und Glücksspielautomatenabgaben (Wien): Einordnung nach FAG § 15/16 (Zuschlag, Z 9 oder gleichartig) nicht geprüft, in steuern.json bleibt es dabei. (7) Gemischte Zeilen der Gruppe Landesabgaben (Z 17: Land und Gemeinden) sind im Modell wegen der Ertragshoheit mehrdeutig (`Fag16.landesVerwaltung` und `gemeindeVerwaltung`). (8) Nicht modelliert: § 6 Abs 1 Z 2 lit c und Z 4, § 7 Abs 3 und 4, § 8 Abs 2, 6, Ertragsanteile (§§ 11 bis 14 FAG). (9) Kein Praxisfall und kein Fall mit Zahlen: keine gefestigte Rechtsprechung mit Zahlen gefunden; die Zahlenbeispiele stehen in den Fragen und Beispielen des Moduls. *Ursprünglicher Plan:* `Grundlagen/Abgabenarten.lean`: Typ der Abgabe (Steuer, Gebühr, Beitrag, Zoll,
  Umlage), wer erhebt, wem der Ertrag zusteht (ausschließliche Bundes-, Landes-, Gemeindeabgabe, gemeinschaftliche
  Bundesabgabe), Abgabenhoheit nach F-VG 1948 und FAG 2024 §§ 9, 10, 15, 16, 17; Sätze (Landesabgaben nur nach
  Ermächtigung des Bundesgesetzgebers, Gemeindeabgaben nur nach Landesgesetz, Gebühren sind Entgelte, Beiträge sind
  Zwangsbeiträge der Mitglieder). Die Gruppen der Steuernseite hängen damit am Modell; Beleg am VfGH (Abgabenbegriff,
  Steuererfindungsrecht). Danach: die Spalte „Art“ der Seite aus dem Modell prüfen.
- ~~**AP 115 — Mineralölsteuer und CO2-Bepreisung (MinStG, NEHG):**~~ Erledigt (Review `reviews/2026-12-07-ap115.md`; `Faelle/Tankfuellung.lean`, `Fragen/Kraftstoff.lean`, `MinStG/Agrardiesel.lean`, `MinStG/Steuersaetze.lean`, `MinStG/Steuerschuld.lean`, `NEHG/Entlastung.lean`, `NEHG/Inverkehrbringen.lean`, `NEHG/Literpreis.lean`, `NEHG/Preis.lean`). Offen: 1) Faktoren: Anlage 1 NEHG nennt die Emissionsfaktoren nur für die Einführungsphase bis 2024; für die Überführungsphase ab 2025 verweist § 3 Abs 1 Z 1 und 2 auf Anlage 3 und die IPCC-Leitlinien ohne Faktoren; das Modell rechnet 2025 bis 2027 mit den Faktoren der Anlage 1 (so auch NEHG-DV § 28 Abs 4 für die Befreiung); Kandidat für ein Issue: Welche Faktoren gelten für die Zertifikatspflicht ab 2025 tatsächlich? 2) Ausgabewert 2026 und 2027: § 10 Abs 1 nennt Beträge nur bis 2025; 55 Euro folgen aus § 19 Satz 2 (Fortsetzung der Überführungsphase) und § 9 (Handel bis 31.12.2027); eine Kundmachung des Preisstabilitätsmechanismus (§ 10 Abs 2 und 3) ist im RIS nur für 2023 zu finden (BGBl. II Nr. 460/2022), für 2024 bis 2027 keine (im Review gesucht); Modell ohne Anpassung. 3) Entlastung der Land- und Forstwirtschaft: Betrag je Liter 2026 und 2027 nicht im RIS (§ 25 Abs 3 letzter Teil, Verordnung § 4a); die Kundmachung des beihilfenrechtlichen Inkrafttretens nach § 34 Abs 7 ist BGBl. I Nr. 102/2026 (5. November 2026, § 24 Abs 2 und § 25 Abs 3 in Kraft ab 6. November 2026; im Review gelesen); § 26 (energieintensive Betriebe), § 27, §§ 7 bis 10 der Verordnung und die Befreiungsverfahren (DV §§ 27 und 28) nicht modelliert. 4) Nicht modelliert: Steueraussetzungsverfahren (§§ 25 bis 38 MinStG), Einfuhr und gewerbliches Verbringen (§§ 39 bis 42), Versandhandel (§ 44), § 21 Abs 1 Z 2 bis 4 und weitere Schuldner nach § 22, § 3 Abs 1 Z 9 (andere Mineralöle), Erdgas als Kraftstoff und Kohle (AP 116), Strafen. 5) Praxisfall: keiner; die VwGH-Rechtssätze zu § 21 und § 22 MinStG (Ro 2023/16/0006, Ro 2014/16/0070, Ra 2016/16/0087) nennen keine Zahlen; zu NEHG 2022 und zu § 7 MinStG 2022 gibt es keine Entscheidung (Vwgh, Vfgh, Justiz: 0 Treffer). 6) Rechtsfragen, die das Gesetz offenlässt (Kandidaten für Issues): Rundung der Mineralölsteuer und der Zertifikatskosten bei kleinen Mengen; ob die Untergrenze von 20 Euro (§ 7 Abs 3 Satz 4) vor oder nach der aliquoten Kürzung gilt; ob und wie die Agrardieselvergütung nach § 7 MinStG und die Entlastung nach § 25 NEHG angerechnet werden (nur § 24 Abs 4 NEHG schließt §§ 25 bis 27 gegeneinander aus); ob Reservebehälter in § 43 Abs 1 auch den Reservekanister meint; ob die „ordnungsgemäße“ Entnahme in § 2 Abs 2 Z 1 lit a NEHG eine unrechtmäßige Wegbringung nach § 21 Abs 1 Z 1 MinStG vom Inverkehrbringen ausnimmt (das Modell setzt Inverkehrbringen und Steuerentstehung gleich). 7) Spannung: Die Aufgabe sprach von MinStG 1995 und von §§ 5 und 6 als Steuerschuldner; das Gesetz heißt seit 2022 MinStG 2022 (RIS-Kurztitel), der Steuerschuldner steht in § 22, die Agrardieselvergütung in § 7, § 5 regelt die Erstattung. *Ursprünglicher Plan:* Kraftstoffe (Benzin, Diesel, Heizöl, Flüssiggas, Erdgas als
  Kraftstoff), Steuersätze je 1000 l mit Schwefelgehalt, Steuerbefreiungen und Vergütungen (Landwirtschaft), Preis je
  Tonne CO2 (NEHG § 10) und Umrechnung auf den Literpreis; Fall: Tankfüllung mit Steuer, CO2-Preis und USt.
- **AP 116 — Energieabgaben (Elektrizitäts-, Erdgas-, Kohleabgabe, Energieabgabenvergütung):** Sätze je kWh bzw. Nm³, Befreiung
  für den Eigenverbrauch, Vergütung für Produktionsbetriebe; Energiekrisenbeiträge nur als historisch (abgeschafft, falls
  belegt); Fall: Jahresrechnung Strom und Gas eines Haushalts.
- **AP 117 — Tabak-, Alkohol-, Bier-, Schaumwein-, Zwischenerzeugnis- und Weinsteuer:** Steuer je 1000 Stück plus
  Wertanteil (Tabaksteuer), Alkoholsteuer je Liter reinen Alkohols, Biersteuer nach Stammwürze und Brauereigröße,
  Schaumwein, Wein (0 Euro); die Doppelregelung im Schaumweinsteuergesetz 1995 und im Biersteuergesetz 2022 (Issue #120).
- **AP 118 — Kraftfahrzeuge: Kraftfahrzeugsteuer, motorbezogene Versicherungssteuer, Versicherungssteuer:** Berechnung
  nach Hubraum und Leistung, Klassen, Anschluss an `NoVAG/Abgabe`, `KFG/Kennzeichen`; Versicherungssteuer (VersStG § 6,
  Sätze nach Versicherungszweig); Fall: Kosten eines Pkw im Jahr.
- **AP 119 — Glücksspielabgaben (GSpG, Wettgebühr):** Glücksspielabgabe (§ 57), Bundesautomaten- und VLT-Abgabe,
  Konzessionsabgabe (§§ 17, 28), Spielbankabgabe, Wettgebühr (GebG § 33 TP 17), Zuschläge der Länder (FAG 2024 § 15 Abs 2:
  150 %), Wettterminalabgaben der Länder; Anschluss `GSpG/Begriffe`.
- **AP 120 — Einfuhr: Zölle, Einfuhrumsatzsteuer, Paketsteuer, Flugabgabe:** Zollwert und Zollsatz (Zollkodex-Verweise),
  Wertfreigrenze, Einfuhrumsatzsteuer, Paketsteuer ab 1. 10. 2026 (BGBl. I Nr. 62/2026), Flugabgabe nach Strecke und
  Beförderungsart; Fall: Bestellung aus einem Drittland.
- **AP 121 — Selbständige und Landwirte: GSVG und BSVG Beiträge, AUVA, ALV, IESG, Wohnbauförderung:** Beitragsgrundlage,
  Mindest- und Höchstbeitragsgrundlage, Beitragssätze, Unfallversicherungsbeitrag, Zuschlag nach dem IESG, Wohnbauförderungs-
  beitrag der Länder (Tabelle, Issue #119); nach der Aufwertung 2027 (Issue #114) mit Stichtag 2027; Anschluss `ASVG/Beitragsgrundlage`.
- **AP 122 — Kammerumlagen:** Umlage 1 und 2, Grundumlage der Fachgruppen, Arbeiterkammerumlage, Landwirtschaftskammern;
  Sätze, Bemessungsgrundlagen, Befreiungen und Höchstgrenzen.
- **AP 123 — Unternehmensabgaben:** Werbeabgabe (§ 3), Digitalsteuer, Stabilitätsabgabe, Mindestbesteuerungsgesetz
  (Ergänzungssteuer), Abzugsteuer bei beschränkter Steuerpflicht, Abgabe von Zuwendungen, Abgabe von land- und
  forstwirtschaftlichen Betrieben; Anschluss `KStG/Koerperschaftsteuer`.
- **AP 124 — Bundesgebühren und -abgaben:** Eingabengebühren beim VfGH und VwGH (Valorisierung), Bundesverwaltungsabgaben
  (BVwAbgV), Konsulargebühren, Punzierungsgebühren, Verwaltungskostenbeitrag für Auskunftsbescheide, Feuerschutzsteuer.
- **AP 125 — Tourismusabgaben der Länder:** Ortstaxe, Nächtigungs-, Aufenthalts- und Kurabgabe, Tourismusbeiträge und
  Interessentenbeiträge in allen neun Ländern (Tabelle je Land, Stand 2026 und Änderungen 2027), Befreiungen (Kinder, Jugendliche);
  Fall: Wochenende in Wien, Urlaubswoche in Tirol und Kärnten.
- **AP 126 — Gemeindeabgaben I (Verkehr, Tiere, Vergnügen):** Hundeabgabe, Parkgebühr und Kurzparkzonenabgabe (Wiener
  Parkometerabgabe), Gebrauchsabgabe für Sondernutzung des öffentlichen Grundes (Wien „Luftsteuer“, Linz; Issue #118),
  Vergnügungs- und Lustbarkeitsabgaben, Automaten- und Wettterminalabgaben der Länder und Gemeinden.
- **AP 127 — Gemeindeabgaben II (Wasser, Kanal, Abfall, Aufschließung):** Wasser-, Kanal- und Abfallgebühren (Äquivalenzprinzip,
  Kostendeckung als Grenze, Sätze je Gemeinde als Eingabe, Landesrahmen), Interessenten- und Anschlussbeiträge,
  Aufschließungs- und Erschließungsbeiträge, Anliegerleistungen, Ausgleichsabgaben für Stellplätze, Spielplätze und
  Baumschutz; Anschluss an die Bauordnungs-Module (`WrBO`, `NOeBO` …).
- **AP 128 — Landesabgaben, Rest:** Zweitwohnsitz-, Freizeitwohnsitz- und Leerstandsabgaben, Naturschutz- und
  Landschaftsabgaben, Windkraft- und Photovoltaikabgabe (Burgenland), Motorbootabgabe (Kärnten), Seuchenvorsorgeabgabe
  (Niederösterreich), Landes- und Bezirksumlagen, Landes-Rundfunkabgabe, Umweltabgabe auf Wasser (Wien), Kultur- und
  Sportförderungsabgaben; dazu Jagd- und Fischereiabgaben (Issue #119).
- **AP 129 — Abschluss Ring 11: die Steuernseite schließen:** Zeile für Zeile prüfen, ob `module` und `satzname` stimmen und
  ob jede nicht modellierte Zeile ihren Grund nennt; Issues #117 bis #120 abarbeiten; Kennzahl und Befund aktualisieren;
  Gesamtreview der Sätze gegen die Aufwertung und Valorisierung 2027; ein Fall „Abgaben einer Familie im Jahr“
  (`Faelle/Abgabenjahr.lean`: welche Abgaben fallen für Haushalt, Pkw, Hund, Urlaub, Einkauf aus dem Ausland an) und
  eine Prüfung „Welche Abgaben treffen mich?“ (Eingabe: Lebenslage, Ausgabe: Liste der Abgaben mit Betrag und Norm),
  wenn die Module das tragen.

### Empfohlene Reihenfolge

Abwechselnd Menschen und Firmen, beginnend mit dem, was die meisten Menschen am meisten Geld kostet:

1. AP 6 Eigentum & Nachbarn → AP 7 Immobilienkauf & Grundbuch (Wohnen und Eigentum zuerst)
2. AP 20 GmbH & FlexCo (erste juristische Person, mit Prüfung Gesellschaftsvertrag)
3. AP 10 Schule → AP 11 Universität
4. AP 12 Arbeit II → AP 13 Familie
5. AP 22 Unternehmenssteuern & Rechnung → AP 21 Kleinunternehmer
6. AP 8 WEG → AP 9 Miete → AP 14 Schulden
7. AP 23 Immobilien in Gesellschaften → AP 24 Insolvenz der Gesellschaft
8. Ring 2 (AP 15–19), dann AP 25

Nach diesen zwanzig Paketen kämen rund 500 Bestimmungen dazu. Gemessen an allen Paragraphen bleibt
das unter einem halben Prozent; gemessen an den Alltagsfragen aus Schule, Studium, Arbeit, Familie,
Wohnen und eigener Firma wäre der Kern abgedeckt. Danach wächst das Projekt in die Breite: jedes
Gesetz, das schon einen Kern hat, Paragraph für Paragraph bis zur Vollständigkeit.

### Nächste Sitzung (Stand 7. 12. 2026)

- Alle Pakete bis AP 103 sind reviewt, alle offenen Issues bis #110 einmal neu geprüft und kommentiert
  (`reviews/2026-12-06-issues-1.md` bis `-5.md`); #111 bis #114 sind neu.
- Haralds Entscheidungen vom 7. 12. 2026: #47 und #78 bleiben offen (Kommentare an den Issues); für
  Verwaltungsinformation wie bei #47 kommt AP 104 (Auslegungsquellen ohne Rang).
- Quelle A am 7. 12. 2026 erledigt: AP 106 bis AP 110 eingepflegt und reviewt, `ris.py stand` meldet
  0 offene Punkte, Stand jetzt 2026-12-07. Werkzeug korrigiert (Artikel vor Paragraphen im RIS,
  Rechtsprechung über alle Seiten). Noch nicht kundgemacht: Verordnung „Aufwertung und Anpassung 2027“
  (dann AP 106 nachziehen, #114). Neues Gesetz WiEReG 2027 ab 10. 7. 2027 (Modul `WiEReG/Eigentuemer.lean`
  gilt nur bis 9. 7. 2027).
- Als Nächstes: Ring 11 (AP 114 bis AP 129, Steuern und Abgaben: die Lücken der Seite „Steuern und Abgaben“ schließen), AP 114 und AP 115 sind erledigt, als Nächstes AP 116 (Energieabgaben). AP 104, 105, 111 und 112 sind erledigt und reviewt; das Paper `paper/vignette` wartet auf Haralds Freigabe für den Tag `vignette-v1.0`. AP 104 und AP 111 sind erledigt und reviewt.

### Querschnitt (laufend)

- Bestehende ältere Module nachrüsten (`BVG/Kompetenz`, `NRWO/Wahlrecht`), EStG-Progressionsvorbehalt
  (VwGH Ra 2024/15/0009), weitere Prüfungsfälle (`Faelle/`) und Dokumentenprüfungen (`Pruefungen/`),
  sowie fortlaufende Aufarbeitung neuer BGBl.-Kundmachungen über `tools/ris.py aenderungen` samt
  Änderungstests in `Aenderungen.lean`.

### Review-Stand (für den Reviewer)

Semantisches Review nach `.agents/skills/semantische-pruefung/SKILL.md` mit Ablage in `reviews/`
(Ablauf: AGENTS.md Abschnitt 4 Punkt 5). Stand 5. 12. 2026:

- **Geprüft und eingearbeitet:** AP 8, 9, 13 bis 19, 23 bis 33 (`reviews/2026-12-04-*.md`), AP 34 bis 86
  in 16 Gruppen (`reviews/2026-12-05-*.md`, Sonnet-Reviewer nach dem Skill, je Gruppe Review und
  Korrektur, offene Fragen als Issues #31 bis #83), dazu ein Querschnitt zum Lebensalter
  (`reviews/2026-12-05-ap65-ap86-lebensalter.md`).
- **Geprüft seit 5. 12. 2026:** AP 7 (mit AP 89, `reviews/2026-12-05-ap89.md`), AP 6 und AP 12
  (`reviews/2026-12-06-ap6-ap12.md`), AP 10 und AP 11 (`reviews/2026-12-06-ap10-ap11.md`), AP 20 bis 22
  (`reviews/2026-12-06-ap20-ap22.md`), AP 90 und AP 93 (`reviews/2026-12-06-ap90-ap93.md`), AP 91 und AP 92
  (`reviews/2026-12-06-ap91-ap92.md`), AP 94 und AP 96 (`reviews/2026-12-06-ap94-ap96.md`),
  AP 95 und AP 97 (`reviews/2026-12-06-ap95-ap97.md`), AP 98 (`reviews/2026-12-06-ap98.md`), AP 99 (`reviews/2026-12-06-ap99.md`), AP 100 (`reviews/2026-12-06-ap100.md`), AP 101 (`reviews/2026-12-06-ap101.md`), AP 102 (`reviews/2026-12-06-ap102.md`), AP 103 (`reviews/2026-12-06-ap103.md`). Damit sind alle Pakete bis AP 103 geprüft.
- Jedes weitere neue Paket kommt nach der Integration zu „noch nicht geprüft“. Seit Ring 5 werden Reviews gesammelt, wenn die Breite steht (Harald, 4. 12. 2026); bis dahin wird nicht gepusht, was nicht reviewt ist.
- Offene Fragen aus Reviews stehen als GitHub-Issues (AGENTS.md Abschnitt 4 Punkt 6).
