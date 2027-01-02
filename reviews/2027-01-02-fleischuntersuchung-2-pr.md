# Unabhängige Prüfung: Fleischuntersuchung Salzburg (S.FlUGebVO 2024) und Steiermark (StFlUEV 2024)

Erst eigene Antworten aus dem Text, dann Modell. Nicht gebaut, keine RIS-Abfragen, keine Datei im Repo geändert.
Sb = SlbgFleischUGV/Gebuehren.lean, St = StmkFleischUEV/Entschaedigung.lean, Fr = Fragen/FleischuntersuchungLaender.lean.
Ein früheres Review liegt vor; 1 bis 4 hat es teils gesehen und offen gelassen, ich halte die Begründungen nicht für tragfähig.

## Klasse 1
1. Sb `zuschlagProzent`, Lesart 5, `zuschlag_samstag_nacht_offen`, Befund, Fr `frage_slbg_samstag_nacht`: Samstag 22:30 ist `offen`.
   § 1 Abs 1 „an Werktagen, ausgenommen Samstage“ zeigt, dass Samstage Werktage sind; § 2 Abs 1 „an Werktagen in der Zeit
   zwischen 22:00 und 5:30 Uhr ... um 100 %“ erfasst also die Samstagnacht. Richtig: 100 %.
   Dazu Widerspruch in der Bibliothek: StmkFleischUGV/Gebuehren.lean, Lesart 4 und `Zeitfenster.werktagNacht`, rechnet bei
   gleich gebautem Wortlaut die Samstagnacht mit 100 %. Dasselbe in St `zuschlagProzent` (Abs 2 Z 1 bis 3: `none`).
2. Fr `frage_stmk_samstag_verlangt`: „Bekommen Sie einen Zuschlag, wenn der Betrieb nichts verlangt hat?“ Antwort „offen“.
   § 2 Abs 2 erhöht nur bei Untersuchungen „auf ausdrückliches Verlangen“: ohne Verlangen kein Zuschlag, sicher Nein.
   Offen ist höchstens der Grundbetrag (Lesart 1). Auch StmkFleischUGV `zuschlagAufVerlangen false _ = 0`.
   Richtig: Antwort „Nein, kein Zuschlag; ob am Samstag der Grundbetrag gebührt, regelt der Text nicht ausdrücklich“.
3. Sb `mindestentschaedigung`: `mindestentschaedigung 4111` (die Mindestgebühr selbst) ist `offen`. § 3 Abs 1 „mindestens
   jedoch 38,67 €“; 60 % = 24,666 liegt bei jeder Rundung darunter, Ergebnis sicher 3867. Gleiches Muster in
   `gebuehrArbeitsgang`: Schwein über 25 kg am Samstag (1087,5) ist `offen`, obwohl nach Lesart 3 sicher 4111.
   Richtig: `offen` nur, wo die Rundung das Ergebnis ändert (`max` vor der Ganzzahlprüfung).
4. Sb `gebuehrArbeitsgang`, Lesart 3: Zuschlag vor der Mindestgebühr fest verdrahtet. Ferkel am Sonntag: Modell 41,11.
   Die Mindestgebühr (§ 1 Abs 2) ist selbst eine Gebühr gemäß § 1, die § 2 Abs 1 erhöht: 82,22. Der Docstring nennt die
   Reihenfolge selbst „nicht ausdrücklich“; nach AGENTS.md dann `offen` (wo beide Lesarten abweichen) oder Eingabe, mit Satz.

## Klasse 2
5. Sb `gebuehrArbeitsgang`: leere `posten` oder Anzahl 0 geben 4111 (Gebühr ohne Untersuchung). Richtig: `offen`.
6. St Kopf und „Nicht modelliert“: § 7a Abs 3 StmkFleischUGG (jährliche Valorisierung nach VPI, auf 10 Cent, Kundmachung im
   LGBl) fehlt; er erklärt LGBl 117/118 und warum Beträge nur 2026 gelten. Kein falsches Ergebnis (2027 ist `offen`).
7. St `zeitGesamt .mobil`: rechnet jede Dauer zu 98,60. § 2 Abs 1 Z 3 lit b vergütet nur die Lebenduntersuchung nach Zeit, die
   Fleischuntersuchung mit der halben Pauschale. Die Signatur nimmt die Art nicht auf; im Docstring von `zeitGesamt` steht
   nichts (der Kommentar hängt an `zeitSatz`). Lit g (Zeit, 98,60) fehlt dort und in „Nicht modelliert“.

## Klasse 3
8. Sb „Nicht modelliert“: TP 4 (30,21 je Viertelstunde) fehlt; § 2 Abs 3 hängt an ihm (15,60 je Kontrolle), ist also nicht ohne
   Voraussetzung. § 3 Abs 2 hat eine Schwelle (mehr als 2 km) und braucht bei ganzen Kilometern keine Rundung.
   St „Nicht modelliert“: Z 3 lit b fehlt.
9. Sb Lesart 2 sagt, TP 2 werde je Einheit gerechnet; `gebuehrArbeitsgang` rechnet TP 2 nicht.
10. Sb Kopf: Fassungsliste meldet, das FlUGG 2008 stehe nicht in der Liste geltender Normen (nicht nachgeprüft); weder Modul noch
    Fragen sagen dazu etwas. „Der Text sieht keine Valorisierung vor“ gilt nur für die Verordnung; FlUGG nicht gelesen.
11. Sb: Docstring und `@key p2/abs1` von `zuschlagProzent` hängen an `inductive Tagesart`.

## Geprüft ohne Befund
Tarifbeträge TP 1.1 bis 1.12 und Ermäßigung; Rückstandssätze § 2 Abs 2; Zeitfenster 5:30/19:30/22:00; Pauschale 45,90 / 22,95 /
12,00 und Grenze sechs; Stundensätze; Fr Ferkel (41,11), Schafe (64,80 / 75,60), zwei Einheiten (34,95).
Gegenprobe die Suche nach Nachbarnormen (mit Land und Nummer): Salzburg nichts Einschlägiges, Steiermark UGG § 7a und StFlUGV (oben).
Gazette: LGBl 117 und 118/2026 (Stmk, Texte nicht vorhanden); Oö 102/2026 betrifft dieses Paket nicht.
Drei „ohne Wirkung“-Zeilen des Arbeitsblatt der Autorens: Sb § 4 (Verweisungen) und St § 1 (Anwendungsbereich) stimmen. „§ 2 Abs 3, 4: feste
Zahlen, keine Voraussetzung“ stimmt für Abs 3 nicht (Punkt 8). Der LMSVG-Bezug (§ 24 Abs 4) steht im Kopf von St.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben für Salzburg: Samstage sind Werktage, die Samstagnacht zählt mit 100 % (Lesart 5, `zuschlag_samstag_nacht_hundert`). Für die Steiermark nicht geändert: ohne Satz bleibt sie `offen`. |
| 2 | Behoben: Die Frage lautet jetzt, ob der Betrag feststeht (Nein); die Antwort sagt, dass es ohne Verlangen keinen Zuschlag gibt. |
| 3 | Behoben: `mindestentschaedigung` und `gebuehrArbeitsgang` geben den Mindestbetrag auch, wenn der gerechnete Anteil keine ganzen Cent hat. |
| 4 | Behoben: Wo die Reihenfolge von Zuschlag und Mindestgebühr den Betrag ändert, ist das Ergebnis `offen`. |
| 5 | Behoben: ohne Posten `offen`. |
| 6, 7 | Unter „Nicht modelliert“ bzw. im Docstring von `zeitGesamt` genannt. |
| 8, 9, 11 | Behoben: TP 4 genannt, Lesart 2 berichtigt, Docstring versetzt. |
| 10 | Nicht geändert: Das FlUGG 2008 ist nicht gelesen. |
