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
   `KJBG/Altersgrenzen`, Übersicht `Altersgrenzen.lean`, Fall 2 `Faelle/Lehrling.lean`.
4. ~~**Jugendschutz (alle neun Bundesländer):**~~ Wien vollständig (`WrJSchG`), übrige acht Länder im
   Querschnitt (Ausgehzeiten, Alkohol, Tabak), Ländervergleich `Jugendschutz.lean`.
5. ~~**Vereinsgesetz 2002 & Prüfung 1 (Vereinsstatuten):**~~ `VerG/Statuten.lean`, `Pruefungen/Vereinsstatuten.lean`,
   Webseite `pruefungen.html`.
6. ~~**Mietrecht & Prüfung 2 (Wohnungsmietvertrag):**~~ `MRG/Mietvertrag.lean`, `Pruefungen/Mietvertrag.lean`.
7. ~~**NRWO (Wahlrecht & Mandatsverteilung):**~~ `NRWO/Wahlrecht.lean`, `NRWO/Mandatsverteilung.lean`
   (inkl. Verlagerung von `mitglieder := 183` aus `BVG/Verfassungsgesetz.lean`).
8. ~~**Eigentum & Wohnungseigentum (Einstieg):**~~ `ABGB/Eigentum.lean`, `WEG/Beschluss.lean`, Fall 1 `Faelle/EBike.lean`.

### Ring 1 — Alltag natürlicher Personen (aktuelle Arbeitspakete)

- ~~**AP 1 — Strafrecht (StGB: Allgemeiner Teil & Alltagsdelikte):**~~ Erledigt (`StGB/AllgemeinerTeil.lean`
  für §§ 3, 7, 10, 15, 16, 17, 57 StGB, `StGB/Delikte.lean` für §§ 83, 84, 88, 105, 107, 125–129, 141, 142,
  146, 147 StGB samt neun OGH-Rechtssätzen, Fall 3 `Faelle/EinbruchUndNotwehr.lean` im Zusammenspiel mit
  `JGG/Strafmuendigkeit` und vier neuen Fragen).
- ~~**AP 2 — Verbraucherrecht, Fernabsatz & Gewährleistung (FAGG, ABGB §§ 922–933b, VGG, KSchG):**~~
  Erledigt (`FAGG/Verbraucherkauf.lean` für FAGG §§ 11, 12, 14, 15, 18, VGG §§ 3, 10–12 inkl. „Recht auf
  Reparatur“ 2026 § 10 Abs 2a, ABGB §§ 922, 924, 932, 933, KSchG § 9 samt sechs OGH-Rechtssätzen,
  **Prüfung 3** `Pruefungen/OnlineShopAGB.lean`, Änderungstest 6 in `Aenderungen.lean` und vier Fragen).
- ~~**AP 3 — Gesetzliche Erbfolge, Pflichtteil, Erbunwürdigkeit, grober Undank & Schenkungsanrechnung
  (ABGB §§ 539–542, 730–789, 948–949; StGB § 166):**~~ Erledigt (`ABGB/Erbrecht.lean`,
  `ABGB/Erbunwuerdigkeit.lean`, `ABGB/Schenkungsanrechnung.lean` samt siebzehn OGH-Rechtssätzen;
  **Fall 5** `Faelle/ErbfallPatchwork.lean`, **Fall 6** `Faelle/GroberUndankUndEnterbung.lean`,
  **Fall 7** `Faelle/SchenkungVorDemTod.lean` und neun Fragen; Fall 4 `Faelle/Prothese.lean`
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
  samt § 132 Abs 37; **Fall 8** `Faelle/Verkehrskontrolle.lean`, Änderungstest 8 in `Aenderungen.lean`
  und vier Fragen). Offen: **KHVG** (Mindestversicherungssummen, Direktanspruch) und § 99 Abs 2 lit c
  StVO, wiederholte Z-3-Übertretungen, Beschlagnahme und Verfall von Fahrzeugen.
- **AP 6 — Wohnen, Eigentum & Alltag vertiefen:** Miteigentum (§ 361 ABGB) und Eigentümerpartnerschaft
  (§ 13 WEG), Nachbarrecht (§ 364 ABGB), Schadenersatz-Grundstruktur (§§ 1295 ff ABGB), MeldeG,
  Fristenberechnung (§ 902 ABGB), sowie Vervollständigung VerG 2002 und LVwG-Wien-Testfälle zum WrJSchG.

### Ring 2 — Bürger gegenüber Verwaltung, Staat und Sozialsystem

- **AP 7 — Verwaltungsverfahren & Rechtsschutz (AVG, VStG, VwGVG):** Fristen (§§ 32–33 AVG),
  Beschwerdefristen (4 Wochen), Säumnisbeschwerde (6 Monate), Rechtsmittelbelehrung.
- **AP 8 — Staatsorganisation & Grundrechte (B-VG Art 42 Gesetzgebungsverfahren, StGG, EMRK):**
  Gesetzgebungsweg im Nationalrat und Bundesrat (Einspruchs-/Zustimmungsrechte), Grundrechts-Eingriffsprüfung.
- **AP 9 — Sozialversicherung, Arbeit & Datenschutz (ASVG, AlVG, DSG/DSGVO):** Geringfügigkeitsgrenze,
  Arbeitslosengeld-Anwartschaft, DSGVO-Betroffenenrechte und Auskunftsfristen.

### Ring 3 — Juristische Personen, Unternehmen und Wirtschaftsrecht

- **AP 10 — Unternehmens- und Gesellschaftsrecht (UGB, GmbHG, FlexKapGG, AktG):** Unternehmerbegriff,
  Mängelrüge (§ 377 UGB), GmbH-/FlexKapG-Gründung (Mindeststammkapital 10 000 €, Stammeinlagen) samt
  **Dokumentenprüfung: Gesellschaftsvertrag**.
- **AP 11 — Unternehmenssteuern & Insolvenzrecht (KStG, UStG, IO):** Körperschaftsteuer, USt-Sätze und
  Kleinunternehmergrenze, Privatkonkurs / Schuldenregulierungsverfahren (IO).

### Querschnitt (laufend)

- Bestehende ältere Module nachrüsten (`BVG/Kompetenz`, `NRWO/Wahlrecht`), EStG-Progressionsvorbehalt
  (VwGH Ra 2024/15/0009), weitere Prüfungsfälle (`Faelle/`) und Dokumentenprüfungen (`Pruefungen/`),
  sowie fortlaufende Aufarbeitung neuer BGBl.-Kundmachungen über `tools/ris.py aenderungen` samt
  Änderungstests in `Aenderungen.lean`.
