# Review: WEviG § 2 Abs 1 Satz 2, Abs 2, Abs 3 Satz 1 (Verlegung, Anhaltung, Auslandsführung)

Geprüft: `WEviG/Verlegung.lean`, `Fragen/WaehlerevidenzVerlegung.lean`, die Änderung in `WEviG/Eintragung.lean` und das Prüfblatt,
gegen `NOR40251002` und `NOR40251003` aus dem Zwischenspeicher (RIS geschlossen, keine neue Judikaturabfrage).

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Keine. Die Zehnjahresgrenze (`le`, `plusJahre`) passt zu Docstring und Beispiel.

## Klasse 2 (Widerspruch zu Gesetz oder Prosa)

1. **`verlegung`, Anhaltung: Doppeleintragung.** `verlegung p d true true` ergibt `⟨true, false⟩`, das Beispiel schreibt das fest
   („neu eingetragen, alt nicht gestrichen“). Abs 2 Satz 4 sagt, die Person bleibt in der alten Gemeinde eingetragen; Abs 5:
   „Jede Person darf nur einmal in den Wählerevidenzen eingetragen sein.“ Nach Abs 1 Satz 2 gilt während der Anhaltung zudem der
   frühere Hauptwohnsitz als Hauptwohnsitz, für die Eintragung in der neuen Gemeinde fehlt also die Voraussetzung.
   Vorschlag: bei `angehalten` ist `neuEingetragen = false` (mit Satz); Beispiel und Befund anpassen.
2. **„Erfasste Personen“ ist keine Eingabe.** Die Annahme im Kopf sagt, das sei „eine Tatsache der Eingabe“. Weder `verlegung` noch
   `imAuslandGefuehrt` haben diesen Parameter. Eine nie erfasste Person wird „gestrichen“ bzw. mit `some true` „geführt“.
   Vorschlag: Parameter `erfasst` (ohne Erfassung keine Streichung, keine Führung) und in den Fragen als Annahme nennen.
3. **§ 3 Abs 4 ist nicht die Wiedereintragung.** `## Nicht modelliert` sagt, die Wiedereintragung nach der Rückkehr stehe in
   § 3 Abs 4. Dort (`NOR40251003`) steht die Mitteilung von Adressänderungen im Ausland. Die Angabe folgt dem letzten Satz von
   § 2 Abs 3 („Für deren Wiedereintragung gilt § 3 Abs. 4.“), der offenbar ins falsche Ziel weist. Zudem sagt der Text „deren
   Wiedereintragung“, nicht „nach der Rückkehr“. Als möglichen Verweisfehler vermerken (vorher Fassungsgeschichte prüfen).
4. **Unbelegte Aussage.** Letzter Punkt unter `## Nicht modelliert`: die Abmeldung müsse „bei Festnahme nicht erfolgen“. Das sagt
   § 2 nicht; Satz 4 regelt gerade den Fall der Abmeldung. Streichen.

## Klasse 3 (überzogen, nicht offengelegt, fehlende Fälle)

1. **Streichung ohne neue Eintragung** (`ausschluss_streicht_trotzdem`, `frage_ausschluss_umzug`): Satz 2 sagt „unter einem
   gestrichen“. Das lässt auch die Lesart zu, dass nur zusammen mit der Eintragung nach Satz 1 gestrichen wird. Das Modell
   entscheidet fest und nennt keine Lesart. Als Lesart mit Gegenlesart ausweisen. Der Satz folgt zudem nur aus der Definition
   (`altGestrichen` liest den Ausschluss nicht) und ist kein eigener Befund.
2. **Grenztag:** Der Kopf sagt selbst, kein Satz zeige die Gegenlesart; `AGENTS.md` verlangt ihn bei fest verdrahteter Lesart.
   § 13 Abs 1 WEviG (Fristen nach §§ 32, 33 AVG) fehlt im Modul; § 32 Abs 2 AVG stützt den gewählten Tag oder ist als
   nicht anwendbar zu begründen.
3. **`imAuslandGefuehrt` prüft weder spätere Ausschlüsse noch Verlust der Staatsbürgerschaft** und steht nicht unter
   `## Nicht modelliert`. `some false` bei `imAusland = false` heißt nur „keine Führung nach Abs 3“, nicht „nicht eingetragen“.
4. **Frage zum Ausschluss:** „Ja“ ohne die Ausnahme Abs 2 Satz 4 und ohne die Annahme, dass die Person erfasst ist.

## Klasse 4 (Unschärfen)

* Die Befunde `anhalt_gilt_vorher`, `ohne_anhalt_gilt_aktuell`, `ohne_anzeige_nichts_geregelt`, `ausland_bis_zehn_jahre` sind
  Entfaltungen der Definition und nicht als solche ausgewiesen.
* „nein“ und „tatsächlich“ stehen in „…“, sind aber kein Wortlaut des Gesetzes (Hausstil: ‚…‘). Die Gesetzeszitate sind wörtlich.
* Das Zitat „§ 2 Abs 2“ im Kopf enthält nur Satz 1 und 2; die modellierten Sätze 4 und 5 fehlen.
* Docstring von `verlegung`: „folgt der Verlegung und an keine weitere Voraussetzung gebunden“ (Wort fehlt, und die Anhaltung
  ist eine Ausnahme).
* `## Nicht modelliert` nennt Abs 3 Satz 2 ff. „die Gemeinde, die … die Verständigung vornimmt“; Satz 2 ist eine
  Mitteilungspflicht der erfassten Person.
* Kopf: „Für Verlegungen vor dem Inkrafttreten der Fassung rechnet das Modell nicht“; die Funktionen prüfen kein Datum.

## Prüfblatt, drei Zeilen „no effect“

* § 2 Abs 5: **falsch.** Die Einmaligkeit trifft das Ergebnis von `verlegung` bei Anhaltung (Klasse 2 Nr. 1).
* § 2 Abs 3 Satz 2 ff.: **unvollständig.** Der letzte Satz regelt die Wiedereintragung und verweist auffällig (Klasse 2 Nr. 3).
* § 2 Abs 6: für die Funktionen vertretbar; die Beschreibung lässt aber weg, dass Abs 2 selbst zu den Ausnahmen zählt.
* Außerdem fehlen in der Tabelle „Alle Abschnitte“ die §§ 4 bis 12 und 15 ff.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| Klasse 2 Nr. 1 | Bei Anhaltung mit Abmeldung keine neue Eintragung (`anhaltung_bleibt`), als Lesart aus Abs 5 und Abs 1 Satz 2 ausgewiesen. |
| Klasse 2 Nr. 2 | ‚Erfasst‘ ist jetzt als Annahme der beiden Funktionen ausgewiesen, nicht als Eingabe bezeichnet. |
| Klasse 2 Nr. 3 | Verweis auf § 3 Abs 4 wird nur als Verweis des Gesetzes wiedergegeben; Ziel ungeprüft, offene Frage. |
| Klasse 2 Nr. 4 | Satz gestrichen. |
| Klasse 3 | Gegenlesart zur Streichung und zum Grenztag genannt (mit Beispiel), Grenzen der Auslandsführung offengelegt, Frage zum Ausschluss ergänzt. |
| Klasse 4 | Docstrings, Zitate, Kopf und Geltungsbeginn berichtigt. |
