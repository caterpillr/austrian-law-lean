# Veranstaltungsfristen auf der Fristenübersicht

Zusatz zu PR #1596 (Entscheidungsbäume Veranstaltung), Stand 30. Dezember 2026.

## Inhalt

* 17 neue Zeilen auf `site/fristen.md` (Beitrag `VeranstaltungLaender`): Niederösterreich 2, Steiermark 3, Kärnten 3, Salzburg 1, Tirol 3,
  Vorarlberg 1, Wien 4 (nur Anzeigen). Dazu ein Hinweis mit Link auf den Entscheidungsbaum.
* § 21 und § 22 VerG standen schon unter „Firma: Jahresabschluss“; ergänzt ist nur der Link auf das Modell.

## Nicht aufgenommen

* `UGB.DiagrammRuege.frist`: „angemessen“ ist keine feste Frist.
* Wien, Anmeldung: Das Gesetz nennt keine Frist. Vorarlberg, eigene Bewilligung: ebenso.
* Burgenland und Oberösterreich: kein Fachmodul, daher keine Zeile. Der Hinweis führt zur Seite mit deren Fristen.

## Quelle

Jede Frist am Wortlaut im RIS gelesen, Fassung vom 30. Dezember 2026 und vom 2. Jänner 2027; beide sind gleich.

## Zweifel

* **Steiermark, Großveranstaltung:** Das Fachmodul nennt für die drei Monate keine Zahl. Der Satz bindet diese Zeile deshalb nicht an das Fachmodul.
* **Salzburg:** Die Spalte sagt „7 Tage“, das Gesetz zählt Werktage. Das steht im Text der Zeile und daneben in der Spalte „Ab wann“; die Übersicht kennt die Einheit Werktage nicht.
* **Tirol, Straßenmusik vor mehr als 1 000 Personen:** Welche der beiden Fristen gilt, sagt das Gesetz nicht. Die Zeile rät zur längeren.
* **Freie Tage:** Ob der letzte Tag vorrückt, ist bei allen Zeilen offen.

## Prüfungen

* `lake build --wfail` für das neue Modul (mit allen Modulen, die es importiert).
* Mutation von `dauer`: 34 von 34 gültigen Mutanten getötet. `beginn` und `frei` prüft nur der Vergleich mit der Seite.
* Alle 69 Prüfungen ohne Lean fehlerfrei; `stellen.py` 0 Fehler, 217 Warnungen.
