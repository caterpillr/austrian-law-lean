Inoffiziell, keine Rechtsauskunft.

# Review vor dem PR: G-VBG 2012 Tirol (Dienstzeit, Freistellungen, Karenz, Ausscheiden), 26. 12. 2026

Geprüft: `TirGVBG/{Arbeitszeit,Freistellung,Karenz,Ausscheiden}.lean` und `Fragen/TirGemeindedienst.lean` gegen die
zwischengespeicherten Normtexte (§§ 22 bis 28, 69, 83 bis 90, 92, 96, 97, 97a) und die Gesamtfassung vom 26. 12. 2026.
Zuerst eigene Antworten aus Text und Signaturen, dann das Modell, danach das Review vom 25. 12. `tools/zitate.py`: ohne
Fehler. Abfrage wiederholt (Justiz, Volltext, ‚Gemeinde-Vertragsbedienstetengesetz‘ und Tirol): 8 Treffer wie angegeben.
Abschnitte „ohne Wirkung“: §§ 7, 21, 91 nachgelesen, Einordnung trägt. Übergangsbestimmungen (§§ 144 bis 159): keine
zu den modellierten Stellen gefunden (Novellenartikel nicht gelesen).

## Klasse 1 (verdrehte Richtung, falsche Rundung)

1. `Karenz.lean:173` `abberufung`: Beide Dauern werden einzeln auf angefangene Monate aufgerundet und dann addiert.
   3 Monate und 1 Tag (4) plus 2 Monate und 1 Tag (3) ergibt `some true`, obwohl zusammen 5 Monate und 2 Tage sechs
   Monate nicht übersteigen. § 87 Abs 1: „Mit dem Antritt eines die Dauer von sechs Monaten übersteigenden
   Karenzurlaubes …“, die früheren Zeiten „sind … zusammenzuzählen“. Fix: Eingabe als Summe (`gesamtMonate`,
   erst zusammenzählen, dann aufrunden).
2. `Ausscheiden.lean:166` Docstring von `ersatz_faellt`: „Jeder volle Monat mehr senkt den Ersatz nie“ sagt das
   Gegenteil. Bewiesen ist: Er erhöht ihn nie. § 97 Abs 2: „verringert sich für jeden vollen Monat“. Fix: „senkt“
   durch „erhöht“ ersetzen.

## Klasse 2 (fehlende Voraussetzung, Widerspruch)

3. `Freistellung.lean:95` `kinderFreistellungTage`: Das Zeitfenster des § 88 Abs 1 fehlt, im Kopfzitat ist es
   weggeschnitten und unter „Nicht modelliert“ steht es nicht. Für ein vor Jahren geborenes Kind kommt `some 31`.
   § 88 Abs 1: „für den Zeitraum von der Geburt seines Kindes … bis längstens zum Ende des Beschäftigungsverbotes der
   Mutter“. Fix: Eingabe `imSchutzzeitraum` im Konstruktor `geburt`, Zitat und Frage `frage_babymonat` ergänzen.
4. `Karenz.lean:157` `vorrueckungHalbeTage`: Der Fix zu Fund 3 des ersten Reviews ist halb. Der alte Satz „früherer
   Karenzen derselben Gruppe“ steht noch da und widerspricht dem neuen. § 86 Abs 5 nennt „Zeiten eines früheren
   Karenzurlaubes, die … berücksichtigt worden sind“, ohne Gruppe. Fix: alten Satz streichen.

## Klasse 3 (Überbehauptung, nicht genannte Lesart)

5. `Karenz.lean:127` `bildungskarenz`: Antritt 1. 9. 2022, neuer Beginn 1. 9. 2026 gilt als zulässig. Nach § 902 Abs 2
   ABGB kann die Vierjahresfrist auch erst mit Ablauf des 1. 9. 2026 enden. § 85 Abs 1: „frühestens nach dem Ablauf
   von vier Jahren ab dem Antritt“. `verbot` (§ 97a) zählt den entsprechenden Tag noch zur Frist. Die Lesart ist
   nirgends genannt. Fix: am Jahrestag `offen`, oder die Lesart im Docstring nennen.
6. `Freistellung.lean:162` `rehaZulaessig`: Gibt `ja` („zulässig“), prüft aber nur die Dauer (§ 89a Abs 2 und 3), nicht
   Kind unter 14, Bewilligung und Notwendigkeit (Abs 1). Fix: im Docstring „nach der Dauer zulässig; Abs 1 siehe
   `rehaAnspruch`“.
7. `Arbeitszeit.lean:136` `normaldienstplan`: Verlangt für jeden 17 mal 40 Stunden. Ein rechtmäßiger Teilzeitplan
   (§§ 32 ff, Herabsetzung der Wochendienstzeit) bekommt `some false`. Die Annahme Vollbeschäftigung fehlt. Fix: im
   Docstring und unter „Nicht modelliert“ nennen.
8. `Arbeitszeit.lean:142` `pausenGenuegen`: Sicheres `nein` auch im Pflegedienst, wo § 24 Satz 3 den Ersatz durch
   verlängerte Ruhezeit anordnet (nur im Dateikopf genannt). „Ist die Gewährung von Ruhepausen aus organisatorischen
   Gründen im Pflegedienst … nicht möglich, so ist … eine Ruhezeit entsprechend zu verlängern.“ Fix: im Docstring
   „ohne den Pflegedienst nach Satz 3“.
9. `Ausscheiden.lean:53` Befund: „Der Ersatz sinkt linear“ (`ersatz_faellt`). Der Satz beweist nur schwache Monotonie und
   null ab 60 Monaten. Fix: „sinkt nie wieder an“ oder ein Satz für die Differenz je Monat.

## Klasse 4 (Prosa, Randbeispiele)

10. `Freistellung.lean:58`: „Jede Funktion nimmt einen Stichtag“ stimmt nicht (`rehaZulaessig`, `pflegeRestStunden`,
    `umgerechnet`, `abzugDreissigstel`, `bezuegeHundertstel`, `urlaubOhneVereinbarung`, `unterZwoelf`). Fix: „Jede
    Funktion mit Stichtag“. Ebenso `Ausscheiden.lean:47`: `demGrunde` und `ersatzSechzigstel` (§ 97) nehmen kein Datum.
11. `Freistellung.lean:63` und `:210`: Der Befund sagt „für alle Gründe des Abs 1“ mit Verweis auf `pflege_wochen`; der
    Satz deckt `spitalsbegleitung` nicht ab, und kein Beispiel zeigt unter zwölf `some 1` (nur das Nein am
    Geburtstag). Fix: Beispiel `pflegeWochen ⟨2026,6,14⟩ (.spitalsbegleitung ⟨2014,6,15⟩) = some 1`.
12. `Ausscheiden.lean:157` `rechtzeitigGeltend`: Vor dem 1. 5. 2020 entstanden gibt auch innerhalb der drei Jahre
    `offen`, obwohl eine Hemmung die Frist nur verlängern kann. Fix: erst `Datum.le tag (plusJahre entstehung 3)` auf
    `ja` prüfen.
13. `Fragen/TirGemeindedienst.lean:28` `frage_wochenruhe`: Antwort „Ja“ ohne die Voraussetzung, dass § 28 Abs 1, 2 und 4
    nicht greift. Fix: einen Halbsatz ergänzen.

## Stand der Funde vom 25. 12.

Nachgeprüft und behoben: 1, 2, 4, 7 bis 10, 12, 14, 15, 18; 5, 6, 11 mit dem Modul entfallen. Nicht vollständig: 3
(oben Fund 4), 13 (die Klarstellung „angefangene Monate“ führt zu Fund 1), 19 (das Fenster des § 88 Abs 1, oben Fund 3).

## Erledigung

| Fund | Behandlung |
|---|---|
| 1 | `abberufung` nimmt die zusammengezählte Dauer (`gesamtMonate`). |
| 2 | Docstring berichtigt. |
| 3 | Eingabe `imSchutzzeitraum`, Zitat, Frage und Beispiele ergänzt. |
| 4 | Alten Satz gestrichen. |
| 5 | Am vierten Jahrestag `offen`, mit Beispiel. |
| 6 | Docstring: `ja` nur nach der Dauer. |
| 7 | Annahme Vollbeschäftigung, unter Nicht modelliert. |
| 8 | Docstring nennt die Ausnahme des Satzes 3. |
| 9 | »linear« gestrichen. |
| 10 | Geltungsbeginn berichtigt. |
| 11 | Befund ergänzt, Beispiel zur Spitalsbegleitung. |
| 12 | Vor dem 1. Mai 2020: innerhalb von drei Jahren `ja`, danach `offen`. |
| 13 | Vorbehalt § 28 in der Antwort. |
