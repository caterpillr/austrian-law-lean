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

Aufarbeiten heißt: die Änderung lesen, das Modell anpassen oder begründen, warum es unberührt bleibt, dann
die neue Dokumentnummer als `dokumentnummer` (Modell zitiert sie) oder unter `bekannt` (gesichtet, Modell
unberührt) eintragen, gesichtete Rechtsprechung mit ihrem Schlüssel unter `gesichtet`. Dann erneut
`--speichern`. Die Quellenprüfung stellt sicher, dass jede in einer Lean-Datei zitierte Dokumentnummer in
`stand.json` steht.

Neue Bestimmungen in einem Gesetz, die wir noch nicht modellieren, erfasst der Abgleich nur für Gesetze unter
`abdeckung`.

Der Abgleich läuft von Hand, vorläufig nicht automatisiert (kein geplanter Lauf, keine Issues).

## Reihenfolge

1. ~~**Werkzeuge:** `tools/ris.py` ohne Doppeltext (Vorlesefassung), Unterbefehl `judikatur`.~~ Erledigt.
2. ~~**EStG, Tarif (§ 33 Abs 1).**~~ Erledigt bis auf die Rechtsprechung als Satz: Der Progressionsvorbehalt
   (VwGH Ra 2024/15/0009) braucht die Progression des Durchschnittssteuersatzes. Das ist nichtlinear und
   ohne Mathlib mühsamer; Prüfstein für die Mathlib-Frage.
3. ~~**Altersgrenzen im Bundesrecht**~~: Erledigt (`Grundlagen/Lebensalter`, `ABGB/Geschaeftsfaehigkeit`
   inkl. § 171, `ABGB/Testierfaehigkeit`, `EheG/Ehefaehigkeit`, `JGG/Strafmuendigkeit`, `FSG/Mindestalter`,
   `KJBG/Altersgrenzen`, Übersicht `Altersgrenzen.lean`, Fragen, Fall 2 `Faelle/Lehrling.lean`).
4. ~~**Jugendschutz (Querschnitt der anderen acht Länder).**~~ Erledigt: ~~Wien (WrJSchG 2002)~~ vollständig
   (alle 17 Bestimmungen), die übrigen acht Länder (`BgldJSchG`, `KJSG`, `NOeJG`, `OoeJSchG`, `SJG`, `StJG`,
   `TJG`, `VbgKJG`) im Querschnitt für Ausgehzeiten, Alkohol und Tabak (übrige Bestimmungen in `stand.json`
   als `offen`), gemeinsame Begriffe in `Grundlagen/Jugendschutz.lean`, Ländervergleich-Sätze in
   `Jugendschutz.lean` und Fragen. Volle Abdeckung je Land (Strafen, Medien, Glücksspiel) später.
5. ~~**Vereinsgesetz 2002 (VerG) und Dokumentenprüfung (Prüfung 1: Vereinsstatuten).**~~ Erledigt:
   `VerG/Statuten.lean` (§§ 1, 3, 4, 5, 6, 8, 21 VerG + vier OGH-Rechtssätze), `Pruefungen/Vereinsstatuten.lean`
   (erfundene Musterstatuten + sechs Gegenbeispiele), eigene Webseite `pruefungen.html`, Abdeckung in
   `stand.json` (Rest offen).
6. ~~**NRWO, Mandatsverteilung**~~: Erledigt (`NRWO/Mandatsverteilung.lean` für §§ 1, 96, 97, 100, 101,
   107 NRWO 1992 samt VfGH VfSlg 18.036/2006; `mitglieder := 183` aus `BVG/Verfassungsgesetz.lean` hierher
   verlagert; bewiesen sind Restmandate in jedem Landeswahlkreis, Nicht-Monotonie im 1./2. Verfahren vs.
   Grundmandat-Monotonie, exakte Summe 183 und volle Stimmenmonotonie im D'Hondt-Verfahren).
7. ~~**EStG, Absetzbeträge**~~: Erledigt (`EStG/Absetzbetraege.lean` für § 33 Abs 2, 3a, 4–8 EStG 1988
   samt Fassung ab 1. Jänner 2027 `NOR40279911`, Inflationsanpassungsverordnung 2027 § 3 `NOR40280617`
   sowie VwGH Ro 2023/13/0017, Ra 2022/15/0057 und VfGH VfSlg 19.517/2011; bewiesen sind u. a. die
   Vorteilhaftigkeit der Abzugsreihenfolge, der 2027er 75/25-Verlust von 500,04 €, die 6-Monats-Lücke
   zwischen AVAB und AEAB, die Grenzbelastung > 55 % im Einschleifbereich und alle 22 VO-2027-Beträge).
8. **Kleinere offene Punkte und weitere Gesetze / Dokumentenprüfungen:**
   - ~~**Mietvertrag-Prüfung (Prüfung 2):**~~ Erledigt (`MRG/Mietvertrag.lean`, `Pruefungen/Mietvertrag.lean`,
     Fragen: MRG §§ 1, 3, 16b, 21, 29, 30 inkl. 5-vs-3-Jahres-Befristung ab 2026, ABGB §§ 879, 1096, 1109,
     KSchG § 6 inkl. Novelle 2026, sieben OGH-Rechtssätze).
   - LVwG-Wien-Erkenntnisse zum WrJSchG als Testfälle (VGW-001/047/26232/2014, VGW-001/010/10204/2015,
     VGW-001/027/14810/2015, VGW-001/101/10070/2023).
   - EStG-Progressionsvorbehalt (VwGH Ra 2024/15/0009) als Prüfstein für die Mathlib-Frage.
   - Bestehende Module nachrüsten (Fassungsdatum, Rechtsprechung, Fallsammlung, Befund): `BVG/Kompetenz`,
     `BVG/Verfassungsgesetz`, `NRWO/Wahlrecht`.
   - Eigentum ausbauen: Miteigentum (§ 361 ABGB) und Eigentümerpartnerschaft (§ 13 Abs 2 WEG 2002: je ein
     halber Mindestanteil, 50 : 50, Anteile als `Rat`). Schon erfasst: ~~Beschlüsse der Eigentümergemeinschaft
     (§ 24 Abs 4 WEG 2002)~~.
   - VerG 2002 weiter vervollständigen (Gründungsverfahren §§ 2, 11–13, große Vereine § 22, Haftung §§ 23–26).
   - Danach: gesetzliche Erbfolge (ABGB), Gesetzgebungsverfahren (Art 42 B-VG), Fristen (§ 902 ABGB, § 32 AVG).
9. **Fälle**, laufend: ~~Fall 1, das E-Bike der Großmutter~~ und ~~Fall 2, Lukas' Lehre und sein 16. Geburtstag~~.
   Weitere Fälle, sobald neue Module sie tragen, etwa mit Jugendschutz-Ländervergleich, Vereinsrecht,
   Schadenersatz, Gewährleistung oder Miteigentum.

Später, bei Bedarf: ein Skript, das den zitierten Wortlaut mit dem aktuellen RIS-Text vergleicht (Fassungsdrift),
nur von Hand gestartet.
