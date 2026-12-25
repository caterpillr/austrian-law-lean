Inoffiziell, keine Rechtsauskunft.

# Semantisches Review vom 25. Dezember 2026: TVG 2012 Tierversuch, Betriebe, Projekt, Übergang (zweite, unabhängige Durchsicht)

Reviewer: ein KI-Modell, unabhängig vom Autor und vom ersten Review. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Gegenstand

`AustrianLawLean/TVG/Tierversuch.lean`, `Betriebe.lean`, `Projekt.lean`, `Uebergang.lean`, `AustrianLawLean/Fragen/Tierversuche.lean`,
die Änderungen an `AustrianLawLean/TVG/Genehmigung.lean`.

## Prüfumfang

* Zuerst Gesetzestext (TVG 2012, Fassung 25. 12. 2026) und Fragen gelesen, Antworten und Grenztage notiert, dann die Module verglichen,
  zuletzt das erste Review gelesen.
* Die Zitate in „…“ der sechs Dateien (ohne `Genehmigung.lean`) gegen die Gesamtfassung verglichen (Leerraum nicht beachtet, an
  Auslassungen getrennt): keine Abweichung.
* Aus dem Prüfblatt die als ohne Wirkung geführten §§ 34, 36 und 44 nachgelesen.
* Nicht geprüft: Lean-Build und `#eval` (die Gegenbeispiele sind von Hand aus den Definitionen abgeleitet), Rechtsprechung, frühere Fassungen.

**Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 6, Klasse 4: 3.**

## Klasse 2: Widerspruch zum Gesetzestext

### 2.1 `Betriebe.taetigkeitZulaessig .durchfuehrung`: Sachkunde beendet die Aufsicht nicht

§ 19 Abs 3 hat nach Z 1 und Z 2 den gemeinsamen Schlussteil „bis sie die erforderliche Sachkunde nachweisen“. Er gilt damit auch für die
Durchführung von Tierversuchen (Z 1); ebenso allgemein § 19 Abs 1 Z 3 (beaufsichtigt, „bis es die erforderliche Sachkunde nachgewiesen hat“).
Das Modell gibt für `.durchfuehrung true false true true false` (ausgebildet, sachkundig, nicht unter einer Projektleitung) `false`. Die Lesart
im Kopf, Z 1 stehe „immer“ unter Aufsicht, hat im Satzbau keine Stütze und ist fest verdrahtet.
Vorschlag: `| .durchfuehrung => unterProjektleitung || sachkundeNachgewiesen`; Lesart streichen, Docstring und das Beispiel
`.durchfuehrung … = false` anpassen (neues Gegenbeispiel: `sachkundeNachgewiesen := false`).

### 2.2 `Betriebe.kennzeichnungsStand`: Übernahme vor dem Absetzen wird nie `verletzt`

§ 24 Abs 2 gibt dem Empfänger nur eine Aufzeichnungspflicht, „solange …, bis die Tiere gekennzeichnet sind“; die Frist des Abs 1 („spätestens
zum Zeitpunkt des Absetzens“) hebt er nicht auf. Im Modell ist jede spätere Kennzeichnung `.erfuellt`
(`.vorAbsetzenKennzeichnungUnmoeglich ⟨2026,5,4⟩ ⟨2027,6,1⟩ (some ⟨2027,1,1⟩)`), und ohne Kennzeichnung bleibt es unbegrenzt bei
`.aufzeichnungenBisKennzeichnung`. Außerdem gibt `.nachAbsetzenUngekennzeichnet` auch für ein bereits gekennzeichnetes Tier
`.sobaldAlsMoeglich` („noch zu kennzeichnen“).
Vorschlag: bei Abs 2 vor dem Absetzen `.aufzeichnungenBisKennzeichnung`; danach ist die Folge für den Empfänger nicht geregelt, also ein
eigener offener Ausgang (nicht `.erfuellt`). Bei Abs 3 mit `some k` ein eigener Ausgang „nachträglich gekennzeichnet“ (ob „so bald als
möglich“, ist offen).

### 2.3 `Uebergang.altesProjektFortfuehrbar`: `nein` für Tage vor dem 1. Jänner 2013

Vor 2013 galt das TVG 2012 nicht; alte Projekte liefen nach dem Gesetz von 1989. `altesProjektFortfuehrbar ⟨2012,12,31⟩ = .nein` sagt „darf
nicht weitergeführt werden“. Die anderen Stichtagsfunktionen geben dort `offen` oder `none`.
Vorschlag: `if Datum.lt tag ⟨2013,1,1⟩ then .offen else ofBool (Datum.le tag ⟨2017,12,31⟩)`; Beispiel anpassen.

### 2.4 `Uebergang.fortfuehrungBisEntscheidung`: Voraussetzung des alten Rechts fehlt weiter

Teil von 2.6 des ersten Reviews, nur zur Hälfte erledigt. § 42 Abs 1 setzt eine Genehmigung nach §§ 6 oder 15a Abs 2 des Gesetzes von 1989
voraus, Abs 6 eine Tätigkeit, die damals genehmigungsfrei war und jetzt genehmigungspflichtig ist. `fortfuehrungBisEntscheidung ⟨2013,6,1⟩ true
false = .ja` gilt auch für eine Tätigkeit, für die 1989 eine Genehmigung nötig gewesen wäre und fehlte; weder Eingabe noch Docstring nennen das.
Vorschlag: Eingabe `alteGenehmigungOderDamalsFrei : Bool` (sonst `.nein` bzw. `.offen`).

## Klasse 3: überzogene oder nicht gedeckte Behauptungen

* **3.1 `Projekt.lean`, Befunde:** „Ohne Zusammenfassung … ist der Antrag unvollständig … Fehlt eine der Angaben Z 1 bis 7“ nennt den
  Normalfall nicht, obwohl die Erledigung des ersten Reviews das so angibt. Gegenbeispiel im Modul selbst:
  `antragVollstaendig { musterAntrag with zusammenfassung := false } .nein .ja = .offen`. Vorschlag: „Außerhalb des § 26 Abs 3 …“.
* **3.2 `Betriebe.gremium_tierzahl_genuegt`:** Der Befund sagt „gleich wie viele Arbeitnehmer er hat“, bewiesen ist nur
  `arbeitnehmer = 0`. Vorschlag: `theorem gremium_tierzahl_genuegt (a n : Nat) : gremiumPflicht .verwender a (51 + n) = true`; Beispiel anpassen.
* **3.3 `Tierversuch.versuchBeendet`:** § 11 Abs 1 Z 2 gilt nur für „die in Z 1 lit. b genannten Tiere“ (Nachkommenschaft genetisch
  veränderter, neuer Tierlinien). Ohne solche Linie kann man `keineBelastungNachkommen = true` leer erfüllt sehen, und der Versuch gilt trotz
  laufender Beobachtungen als beendet. Vorschlag: Eingabe `neueGvLinie`;
  `keineBeobachtungenMehr || (neueGvLinie && keineBelastungNachkommen)`.
* **3.4 `Projekt.lean`, Kopf:** „§ 28 Abs 1 und 2“ steht unter „Modellierte Bestimmungen“ mit dem Zitat des Abs 1, aber keine Deklaration
  bildet Abs 1 ab (nachteilige Änderung: neuer Antrag), und „Nicht modelliert“ nennt ihn nicht. Vorschlag: Funktion mit ehrlichem Ergebnis
  (`neuer Antrag` / `hier nicht geregelt`, Eingabe als `Wertung` „kann sich nachteilig auswirken“) oder unter „Nicht modelliert“ führen.
* **3.5 `Tierversuch.primatenVersuch`:** Ein Parameter `begruendung` dient zwei verschiedenen Merkmalen: § 13 Abs 1 Z 2 (Zweck nicht durch
  „andere Tierarten“ erreichbar) und, in der offen gelassenen Lesart, § 12 Abs 1 Z 2 (nicht durch „andere als gefährdete Tierarten“).
  `primatenVersuch false true .arterhaltung false .ja .ja = .ja` setzt voraus, dass beide zugleich bejaht sind. Vorschlag: zweite Wertung
  `begruendungGefaehrdet`; bei gefährdeten Primaten `.ja` nur, wenn beide und der Zweck des § 12 feststehen, sonst `offen`.
* **3.6 `Projekt.antragVollstaendig`, Feld `einrichtungen`:** § 26 Abs 2 Z 3 verlangt die Einrichtungen, „in denen das Projekt
  gegebenenfalls durchgeführt wird“. Ein Antrag ohne solche Einrichtung (Feldstudie) ergibt `.nein`. Vorschlag: im Docstring festlegen, dass
  `true` auch „keine Einrichtung zu nennen“ heißt, und den Befund entsprechend fassen.

## Klasse 4: kleinere Unschärfen

* „Nicht modelliert“ unvollständig: § 11 Abs 2 Sätze 1 und 2 und Abs 3, § 13 Abs 3, § 14 Abs 2 und 3 (`Tierversuch.lean`); § 16 Abs 1 bis 3,
  § 19 Abs 1 (`Betriebe.lean`); § 27 Abs 3 (`Projekt.lean`).
* `Uebergang.taeterKommtInFrage`: „die übrigen knüpfen an »wer« an“ trifft für § 39 Abs 2 Z 1 nicht zu („als Züchter, Lieferant oder
  Verwender“); Z 19 verlangt das Organ eines Verwenders. Vorschlag: im Docstring die Rolle als Annahme nennen.
* Prüfblatt (außerhalb des Repos): § 34 steht unter „ohne Wirkung für Betroffene“, erlaubt aber die Schließung von Betrieben von Züchtern,
  Lieferanten und Verwendern (Abs 1) mit Schutz der Tiere (Abs 2). Das Modul führt §§ 33 bis 38 ehrlich als nicht modelliert; nur die
  Begründung im Prüfblatt ist falsch. §§ 36 und 44: kein Fund.

## Erledigung des ersten Reviews

Nachgeprüft am heutigen Code. Erledigt: 2.1, 2.2, 2.3, 2.4 (Code und Frage), 2.7, 3.2, 3.3, 3.4, 3.1 (Satz). Teilweise: 2.4 (Befundsatz, oben
3.1), 2.5 (neue Ausgänge, aber oben 2.2), 2.6 (Vollständigkeit ergänzt, aber oben 2.4).

## Ohne Befund

§ 1, § 2 Z 1, die Und/Oder-Struktur des § 4, § 5, § 7, § 9, § 10, § 11 Abs 2 letzter Satz, §§ 14 und 15, § 21, § 26 Abs 3, 7 und 9, § 27
Abs 1 und 2, § 28 Abs 2, § 31 Abs 1 und 3, die Höchstbeträge des § 39, § 40, die Ziffern des § 42 Abs 5 und die Antworten in
`Fragen/Tierversuche.lean` stimmen mit der Blindlösung überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | `taetigkeitZulaessig` gibt eine `Wertung`; Durchführung mit Sachkunde ohne Projektleitung ist `offen` (Lesart im Kopf). |
| 2.2 | Neue Ausgänge `absetzfristOffen` und `nachgeholt`; vorhandene Aufzeichnungspflicht bleibt. |
| 2.3 | `altesProjektFortfuehrbar` vor 2013 `offen`. |
| 2.4 | `fortfuehrungBisEntscheidung` hat die Eingabe `altfall` (§ 42 Abs 1 oder 6). |
| 3.1 | Befund auf die Fälle außerhalb des § 26 Abs 3 beschränkt. |
| 3.2 | `gremium_tierzahl_genuegt` für jede Zahl von Arbeitnehmern bewiesen. |
| 3.3 | `versuchBeendet` mit der Eingabe `neueGvLinie`. |
| 3.4 | § 28 Abs 1 steht unter „Nicht modelliert“. |
| 3.5 | `primatenVersuch` hat für § 12 Abs 1 Z 2 eine eigene Begründung. |
| 3.6 | Docstring von `Projektantrag` nennt die Bedeutung bei Z 3. |
| 4 | „Nicht modelliert“ ergänzt; Docstring von `taeterKommtInFrage` nennt die Annahmen. § 34 steht weiter unter „Nicht modelliert“. |
