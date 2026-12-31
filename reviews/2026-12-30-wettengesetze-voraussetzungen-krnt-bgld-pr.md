# Review vor dem PR: Wettengesetze Kärnten und Burgenland (Voraussetzungen, Terminals, Strafen)

**K1: 0 · K2: 2 · K3: 3 · K4: 3**

Geprüft: `KrntTBWG/Voraussetzungen.lean`, `KrntTBWG/Terminals.lean`, `BgldWettGebG/Voraussetzungen.lean`, `Fragen/WettenVoraussetzungen.lean`. Zuerst wurden die Fragen und Grenztage allein am Gesetzestext beantwortet, dann mit dem Code verglichen, erst danach mit dem früheren Review. Keine Abfrage beim RIS; Normtexte, VStG, §§ 2a und 11 Bgld sowie die gespeicherten Entscheidungen aus dem Zwischenspeicher. K1: falsches Ergebnis, K2: schwerwiegend, K3 und K4: kleiner. Inoffiziell, keine Rechtsauskunft.

## Ergebnis des eigenen Durchgangs

Gleich wie im Code: Handelsakademie, Lehre mit elf Monaten, Praxis 12 und 24 Monate, zwei Strafen, Fünfjahresgrenze, Ablauftag der Bankbestätigung, Anzeige eine Woche vorher, Ende der sechs Wochen (13. und 14. Juli 2026, Wochenende offen), Verjährung 3 und 5 Jahre samt Verschiebung, Arrestgrenzen 1, 2, 3, 14, 15, 42, 43 Tage (§§ 11, 12, 20 VStG), Verfall bei Abs 1 und 2 und offen bei Abs 3, Aufbewahrung, Anzeigerlohn. Die wörtlichen Zitate der drei Modulköpfe aus den beiden Landesgesetzen stehen in den Normtexten.

Die nach dem Modell gefundenen Entscheidungen zu getilgten Strafen (81/04/0044, 90/04/0053, 2012/04/0151, 98/03/0299, alle zur Gewerbeordnung bzw. zum Taxigewerbe) ändern kein Ergebnis: Z 3 bleibt `offen`, die Würdigung ist `zweifel`. Art 3 Abs 2 des BVG über den Schutz der persönlichen Freiheit bestätigt die sechs Wochen. Die Entscheidung des VGW Wien ist falsch wiedergegeben (K2-1).

Drei als wirkungslos vermerkte Abschnitte nachgelesen: § 2 K-TBWG (Arten der Bewilligung) und § 14 K-TBWG (Übergang) ohne Wirkung auf die Funktionen; § 11 Bgld ist nicht wirkungslos für die Strafen (K3-3).

## K2 (schwerwiegend)

**K2-1 `BgldWettGebG/Voraussetzungen.lean`, `## Rechtsprechung`: Das VGW Wien hat keinen Verfall ausgesprochen.**
Behauptet: VGW-002/069/7083/2016 „erklärte nach § 2 Abs 4 in Verbindung mit § 17 Abs 1 VStG einen Wettautomaten und Wetteinsätze für verfallen“. Der Satz „werden … für verfallen erklärt“ steht im wiedergegebenen Spruch des **angefochtenen** Straferkenntnisses der Landespolizeidirektion vom 17. März 2016. Das VGW hat dieses Straferkenntnis ersatzlos behoben (res iudicata, Doppelbestrafungsverbot). Es berichtet, dass ein früheres, wortgleiches Straferkenntnis vom 19. Februar 2016 Terminal und Wetteinsätze für verfallen erklärt hatte und das VGW mit Erkenntnis vom 7. März 2017, VGW-002/069/4286/2016, die Beschwerde dagegen bis auf Strafhöhe und Tatzeitraum abgewiesen hat.
Vorschlag: „VGW-002/069/7083/2016 (23. Mai 2017) behob ein zweites Straferkenntnis in derselben Sache; nach seinen Feststellungen blieb der mit dem ersten Straferkenntnis ausgesprochene Verfall eines Wettterminals und der Wetteinsätze durch VGW 7. März 2017, VGW-002/069/4286/2016 (nicht gelesen), aufrecht. Wien, **Analogie**.“

**K2-2 `fortsetzen` und `frage_bgld_meldestelle`: `ja`, wo § 2a Abs 4 das Abwarten verlangt.**
§ 2a Abs 4: Bei begründetem Verdacht ist „bis zur Entscheidung der Geldwäschemeldestelle jede weitere Abwicklung des Wettvorgangs (Annahme der Wette, Ausbezahlung des Gewinns etc.) zu unterlassen“ (Ausnahme: Die Verzögerung würde die Ermittlung erschweren). § 2h Abs 1 Satz 3: „Im Zweifel … sind Geldausgänge zu unterlassen.“ Der Kopf nennt den Widerspruch zu § 2a Abs 4, die Funktion entscheidet ihn trotzdem und liefert nach dem Schweigen `ja`; die Antwort auf die Frage nach einer Auszahlung beginnt mit „Ja“ und hebt das im nächsten Satz für den Verdachtsfall wieder auf. AGENTS.md: Offene Lesarten werden nicht im Code entschieden.
Vorschlag: Eingabe `begruendeterVerdacht : Wertung`; nach dem Fristablauf `ja` nur, wenn sie `nein` ist, sonst `offen`. Antwort: „Nicht sicher. § 2h Abs 1 erlaubt die Fortsetzung nach dem Schweigen; bei begründetem Verdacht verlangt § 2a Abs 4, die Entscheidung abzuwarten.“ Satz und Beispiele anpassen.

## K3

**K3-1 `Tat.mitwirkenImRaum`, `arrestDroht`, `arrestZulaessig`: Überschneidung mit Abs 1.**
§ 2 Abs 1 bestraft mit Arrest auch, wer ohne Bewilligung „bei diesem Abschlusse (dieser Vermittlung) mitwirkt“, ohne Einschränkung auf den Ort. Abs 3 Z 1 nennt für das Mitwirken bei den Wetten im Betriebsraum nur die Geldstrafe. Für jemanden, der in einem Gasthaus an Wetten ohne Bewilligung mitwirkt, passen beide; das Modell gibt je nach gewähltem Konstruktor Arrest oder keinen und nennt das nicht.
Vorschlag: unter `## Lesarten` nennen und bei `mitwirkenImRaum` in den Docstring schreiben, dass Mitwirken an Wetten ohne Bewilligung unter `.wetten` (Abs 1) fallen kann; oder `arrestDroht` dort als offen führen.

**K3-2 `## Befunde` (Burgenland): Der genannte Satz beweist die Aussage nicht.**
Befund: Die Duldung ist „strafbar, ohne eigenen Arrest“, belegt mit `kein_arrest_fuer_dulden`. Der Satz sagt nur `arrestDroht = some true → t = .wetten`; über die Strafbarkeit sagt er nichts (`geldstrafeHoechstbetrag` hat keine Tat als Eingabe).
Vorschlag: Befund als „Mit Arrest ist nur das Wetten selbst bedroht (`kein_arrest_fuer_dulden`); für das Dulden nennt § 2 Abs 3 die Geldstrafe“.

**K3-3 `BgldWettGebG/Voraussetzungen.lean`, `## Nicht modelliert`: § 11 Abs 2 und 3 fehlen.**
Verstöße gegen die §§ 2a bis 2h, also auch gegen die in diesem Modul modellierten §§ 2h Abs 1 und 6, sind nach § 11 Abs 2 bei schwerwiegenden, wiederholten oder systematischen Übertretungen mit Geldstrafe bis zum Zweifachen des Gewinns oder bis zu einer Million Euro bedroht (juristische Personen: Abs 3). Das Modul heißt „Strafen“ und nennt das nirgends.
Vorschlag: unter `## Nicht modelliert` nennen.

## K4

**K4-1** `KrntTBWG/Voraussetzungen.lean`, `## Nicht modelliert`: § 3 (volle Geschäftsfähigkeit, Staatsangehörigkeit, Wettreglement, Präventionsbeauftragter) fehlt.

**K4-2** `bewilligungMoeglich .abschliessen` ist stets `some true`; § 1 Abs 3 (volle Vertrauenswürdigkeit) ist nur als Wertung ausgeschlossen. Der Docstring grenzt auf Abs 2 ein; besser wäre eine Eingabe `vertrauenswuerdig : Wertung`.

**K4-3** `erloschen` sperrt nach dem Stichtag, nicht nach dem Ablauftag: Eine 2017 ausgelaufene Bestätigung wird an einem Stichtag ab 2018 nach der geltenden Fassung beurteilt (`ja`), deren Vorfassung nicht gelesen ist. Vorschlag: `none` auch bei `ablauf` vor dem 1. Jänner 2018.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| K2-1 (VGW Wien) | Am Entscheidungstext nachgelesen und berichtigt: Die Entscheidung behob das zweite Straferkenntnis samt Verfallsausspruch wegen entschiedener Sache |
| K2-2 (begründeter Verdacht) | `fortsetzen` hat die Eingabe `begruendeterVerdacht`; `ja` nur bei `nein`, sonst `offen`; Frage angepasst |
| K3-1 (Mitwirken im Raum) | Zuerst als Lesart ohne Arrest geführt; in der Endkontrolle auf `offen` geändert (`arrestDroht`, `arrestZulaessig`) |
| K3-2 (Befund) | Befund sagt nur noch, was der Satz trägt |
| K3-3 (§ 11) | Unter „Nicht modelliert“ mit Verweis auf `BgldWettGebG.Strafen` |
| K4-1 (§ 3 K-TBWG) | Unter „Nicht modelliert“ genannt |
| K4-2 (`abschliessen` stets `true`) | Unverändert: Der Docstring sagt, dass `ja` nur heißt, § 1 Abs 2 steht nicht entgegen |
| K4-3 (Ablauf vor 2018) | `erloschen` gibt `none` |
