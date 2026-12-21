# Review StPO-Diagramme (Commit e409376c, Branch stpo-diagramme), 21. 12. 2026

Nur gelesen, Worktree danach sauber. Geprüft gegen die Module und `tools/saetze.py` (offline). Eine kleine Probedatei (Scratchpad) mit `lake env lean -j 2` hat K1.1, K1.2 und K3.1 bestätigt.

## K1: falsche Rechtsaussage

**1. Berufungsausführung: „28 Tage“ ohne Verschiebung (Punkt 6).**
Stelle: `Beendigung.ausfuehrungsfristEnde`; `DiagrammRechtsmittel.ausfuehrungsKante` (drei Berufungskanten); `DiagrammAblauf` (Kante „binnen 28 Tagen ab Anmeldung oder Zustellung“); `site/stpo-diagramme.md`, Abschnitt Rechtsmittel („die der Berufung im Bild als 28 Tage ohne Verschiebung“).
Beleg: § 294 Abs 2 Satz 2, § 467 Abs 1 und § 285 Abs 1 sagen gleichlautend „binnen vier Wochen“. § 84 Abs 1 Z 5 verschiebt ein Fristende am Samstag, Sonntag, Feiertag oder Karfreitag auf den nächsten Werktag, § 84 kennt für die Berufung keine Ausnahme. **Falsch ist `Beendigung`**, `AusfuehrungNichtigkeitsbeschwerde` ist richtig. Beispiel: Anmeldung 4. 12. 2026: `Beendigung` 1. 1. 2027 (Feiertag), richtig 4. 1. 2027. Die Seite stellt die Modelllücke wie einen Rechtsunterschied zwischen Berufung und Nichtigkeitsbeschwerde dar. Im Ablaufbild steht die 28-Tage-Kante zudem hinter „Rechtsmittel angemeldet (§§ 284, …)“, also auch für die Nichtigkeitsbeschwerde. § 294 und § 467 sind auf der Seite nicht zitiert, der Leser sieht „vier Wochen“ nie.
Vorschlag: in `Beendigung` über `Fristberechnung84.wochenfristEnde` rechnen (oder die Funktion durch eine mit Kalender ersetzen), Kanten überall „vier Wochen“.
Berührte Stellen: `Beendigung` (Funktion, `ausfuehrungsfrist_mindestens_28_tage`, `beispiele_rechtsmittel`, Kopf mit Annahmen 1 und 2, Befunde); `AusfuehrungNichtigkeitsbeschwerde` (Brückensatz `ausfuehrung_nie_frueher_als_beendigung`, Befund, Kopf); `ProtokollHauptverhandlungUrteil` (Z. 113, 517, Beispiel um Z. 561); `Faelle/RaufereiDiversion.lean:232–236`; `Fragen/Strafprozess.lean:99–101` (nur wegen K1.2); `DiagrammAblauf.ausfuehrungsfrist`, `rechtsmittelfristen_diagramm`; `DiagrammRechtsmittel` (Label, Kopf); DOT, SVG, Seite, `site/module.md`.

**2. Anmeldefrist: `anmeldungRechtzeitig` sagt „verspätet“, wo die Frist noch läuft (Altbefund, vom Autor nicht gemeldet).**
Stelle: `Beendigung.anmeldungRechtzeitig` (`decide (anmeldungTag ≤ beginn + f)`).
Beleg: Urteil Donnerstag 10. 12. 2026, Anmeldung Montag 14. 12.: Ergebnis `some false`; `Fristberechnung84.fristende` gibt den 14. 12. (§ 84 Abs 1 Z 5). Beides per `#eval` bestätigt.
Vorschlag: zusammen mit K1.1 beheben.

**3. Falscher Paragraph am Knoten „Landesgericht (Senat)“.**
Stelle: `DiagrammRechtsmittel`, Knoten `lg`, `NOR40263194`.
Beleg: Das ist § 33 (Oberlandesgericht). Das Landesgericht als Rechtsmittelgericht steht in § 31 Abs 6 Z 1 (`NOR40279849`), so auch der Docstring von `rechtsmittelgericht`.
Vorschlag: `NOR40279849`.

## K2: irreführend, Umkehrschluss, Widerspruch

**4. Strafantrag → Hauptverhandlung ohne jede Bedingung.**
Stelle: Ablaufbild, Kante `strafantrag → hauptverhandlung`.
Beleg: § 485 Abs 1: Das Gericht prüft zuerst: Unzuständigkeit (§ 450), Zurückweisung (§ 212 Z 3, 4, 8), Zurückweisung und Einstellung (Z 1, 2, 7), erst „im Übrigen“ Hauptverhandlung. Beim Bezirksgericht §§ 450, 451 Abs 2; außerdem § 491 Strafverfügung ohne Hauptverhandlung. Die Seite erwähnt davon nur § 491.
Vorschlag: Prüfknoten „Gericht prüft den Strafantrag (§§ 450, 451, 485)“ mit den Ausgängen, mindestens Kantentext „wenn das Gericht nicht zurückweist oder einstellt“.

**5. „Kein fristgerechter Einspruch → rechtswirksam“ sagt zu viel.**
Beleg: § 213 Abs 4: nur „sofern es keine Bedenken gegen seine Zuständigkeit hat“; sonst geht die Sache auch ohne Einspruch ans Oberlandesgericht (Abs 6 Satz 2). Außerdem hat der Knoten „Einspruch“ nur drei Ausgänge; § 215 Abs 4 (§ 212 Z 5, 6: Zuweisung an das zuständige Gericht) fehlt im Bild (steht nur unter „Nicht modelliert“), so sieht es aus, als ende jeder Einspruch in Einstellung, Zurückweisung oder Abweisung.
Vorschlag: Kantentext ergänzen; grauer Knoten „anderes Gericht (§ 215 Abs 4)“.

**6. Nach der Anmeldung: „Berufung → Oberlandesgericht“ und „→ OGH“ nebeneinander ohne Bedingung.**
Beleg: § 296 Abs 1: Ist auch über eine Nichtigkeitsbeschwerde zu entscheiden, entscheidet der OGH über die Berufung; § 285i: dann doch das OLG, wenn der OGH die Beschwerde nichtöffentlich zurückweist. Die OLG-Kante trägt nur die Frist, die OGH-Kante nennt § 285i nicht.
Vorschlag: „allein: OLG“ / „neben Nichtigkeitsbeschwerde: OGH, außer § 285i“.

**7. „Nichtigkeitsbeschwerde nicht zulässig“ ohne den Weg für Nichtigkeitsgründe.**
Beleg: § 464 Z 1 (Bezirksgericht) und § 489 Abs 1 (Einzelrichter): Nichtigkeitsgründe werden mit **Berufung** geltend gemacht. Ein Laie liest, sie seien dort nicht anfechtbar. Umgekehrt fehlt, dass gegen den Schuldspruch von Schöffen und Geschworenen keine Berufung geht (§ 283 Abs 1, § 346).
Vorschlag: Kantentext „Berufung (auch wegen Nichtigkeit)“ bzw. „Berufung nur Strafe und Ansprüche“, ein Satz auf der Seite. Die durchgezogene Kante Urteil → „nicht zulässig“ sieht wie ein möglicher Verfahrensausgang aus; besser ohne Kante, als Text.

**8. Fristen ohne oder mit unvollständigem Fristbeginn.**
Beleg: Rechtsmittelbild nennt nirgends den Beginn (Anmeldung: ab Verkündung, bei Abwesenheit ab Verständigung, § 284 Abs 1, § 466 Abs 2; Ausführung: ab Anmeldung, bei späterer Zustellung der Urteilsabschrift ab dieser). Ablaufbild: „binnen 3 Tagen“ ohne Beginn; „binnen 14 Tagen“ bei §§ 191, 192 ohne Beginn; § 195 Abs 2 kennt auch „ab Zustellung der Begründung“ und drei Monate ohne Verständigung. Der Einspruch gegen Abwesenheitsurteile (§ 427 Abs 3) fehlt unter „Nicht modelliert“ der Seite.

**9. Erste Phase: nach „Verfolgung geht weiter“ nur ein Ausgang; Wertungen als ja/nein.**
Beleg: `weiterVerfolgung` enthält auch `nichtGeklaert` (Sachverhalt nicht geklärt: weiter ermitteln). § 210 Abs 1 verlangt ausreichend geklärten Sachverhalt, naheliegende Verurteilung und keinen Einstellungs- oder Rücktrittsgrund; die Kante nennt nur „Verurteilung nahe liegend“. „Geringfügigkeit?“ und „Diversion geboten?“ sind Wertungen ohne sichtbaren offenen Ausgang (im Modul Bool). Auf der Seite steht, alles nach der weiteren Verfolgung sei von Hand gesetzt; dass daraus keine Vollständigkeit folgt, steht nicht da.
Vorschlag: Kante „Sachverhalt geklärt und Verurteilung nahe liegend“, Schleife „sonst: weiter ermitteln“, Satz zu den Wertungen.

**10. Bilder, die Alternativen verschweigen.**
a) „Antrag auf Fortführung“ ist eine Sackgasse (kein „Gericht ordnet Fortführung an / weist ab“, § 195, § 31 Abs 6 Z 3), und die Einstellungsknoten sind als Endknoten gezeichnet, haben aber Ausgänge.
b) Haftfristen: „verhängt → erste Fortsetzung → weitere“ ohne „oder Enthaftung“ (§ 175 Abs 1 Satz 2).
c) Höchstdauer: „12 Monate“ und „24 Monate“ ohne Hinweis auf § 178 Abs 2 im Bild (nur im Seitentext). Vorschlag: „höchstens 12 Monate (über 6 nur nach Abs 2)“.

## K3: fehlende Prüfung

**11. `kanten_nur_mit_frist` beweist die Kanten zu „nicht zulässig“ nicht.** Die linke Seite der Disjunktion gilt auch bei `none` (`false = false`); der Satz hält, wenn man alle Kanten nach `kein` entfernt (mit Lean bestätigt). Der Docstring behauptet das Gegenteil. Vorschlag: zwei Sätze mit `∧` / getrennt nach `isSome`.

**12. `form_kanten` sagt nichts über das Diagramm.** Die Aussage enthält nur `anklageform`; Docstring („Die Kante ‚Kollegialgericht‘ führt zur Anklageschrift …“) und Seite („die Form der Anklage die von `anklageform` (`form_kanten`)“) behaupten eine Bindung. Kanten umhängen oder vertauschen bricht den Satz nicht. Vorschlag: `hatKante ablaufDiagramm "form" …` je Form, Label aus der Funktion.

**13. Rechtsmittelbild: keine Gegenrichtung.** `instanz_kanten` verlangt nur das Vorhandensein der Kante; zusätzliche oder falsche Kanten (wie `kber → ogh`) sind nicht ausgeschlossen. Der dritte Teil von `nb_und_berufung_an_ogh` prüft nur die Existenz, nicht das Label. Vorschlag: Satz „jede Kante in eine Instanz ist entweder die der Funktion oder die § 296-Kante“.

## K4: Text

**14.** „Einstellung nach § 192 (oder anderer Grund) gemeldet?“: „gemeldet“ ist Modellsprache; § 192 ist zudem Ermessen und betrifft nur einzelne von mehreren Taten.
**15.** Verweisbild: Die Seite sagt nicht, dass Bereichsverweise je Paragraph zählen (30 der 70 Paare 15→14 stammen allein aus „§§ 280 bis 296a“ in § 344) und dass unsichere Verweise fehlen (z. B. § 438 → § 173).
**16.** Zuständigkeit: Seite nennt nicht, dass besondere Bestimmungen (§ 30 Abs 1 Z 10, § 31 Abs 2 Z 12, Abs 3 Z 7, Abs 4 Z 3, etwa Jugendstrafsachen) im Bild nicht vorkommen.
**17.** `Beendigung` ist veraltet, aber nicht (nur) im Modulkopf: Docstring Z. 164 „(Anklage nicht modelliert)“; im Kopf „Nicht modelliert“ stehen §§ 193 bis 195 und die Ausführung nach § 285, beides gibt es inzwischen.
**18.** (nur Meldung) `tools/stpo_verweise.py` wiederholt aus `tools/zpo_verweise.py` `ohne_fassung`, das Gerüst von `main`/`erzeugen` und die Kantensammlung; `build.py` hat `stpo_ohne_verweis` neben `zpo_ohne_verweis`. Gemeinsamer Baustein wäre besser.

## Ohne Befund
Die neun wörtlichen Zitate der Seite stehen so im Gesetzestext, mit richtigen Dokumentnummern. Zuständigkeitsbaum und U-Haft-Baum entsprechen Modul und Text; ihre Weg-Sätze sind echt (genau dann / Endknoten = Prüffunktion). Haftfristen (14 Tage, 1, 2 Monate) und Höchstdauer (2, 6, 12, 24 Monate) stimmen. Einspruch 14 Tage, § 215 Abs 2, 3, 6 richtig. Verweiszahlen nachgezählt: 4→3 = 11, 23→22 = 14, 21→9 = 12 (sichere Verweise); `--pruefen` OK; Schwelle 8 und die ausgelassenen Schlussbestimmungen sind benannt. „Keine Rechtsauskunft“ vorhanden.

## Nicht geprüft
Ansicht im Browser und Dunkelmodus; `docs/`-Links, `check_links.sh`, Seitenbau und HTML; `dot_export.sh --pruefen` und ob SVG zu DOT passt (PNG aus dem DOT angesehen); Gate, Vollbau, Bauzeiten, Python-Tests; die übrigen Kanten des Verweisbilds einzeln; Rechtsprechung; Nebengesetze (JGG u. a.).
