# Review: StLBG Steiermark, Grab, Strafen, Totenbeschau (25. 12. 2026)

Gegenstand: `StmkLBG/Grab`, `StmkLBG/Strafen`, `StmkLBG/Totenbeschau` und die `frage_stmk_*`-Sätze in `Fragen/BestattungGrabStmkKtn`.
Erst ohne Kenntnis der Module aus dem RIS-Text beantwortet, dann verglichen. Inoffiziell, keine Rechtsauskunft.

Ohne Abweichung: Erddeckung (119/120, 179/180), Inkrafttreten samt Vortagen, Enterdigung (Zweck, behördliche Anordnung, Bedenken),
Befugnis nach § 30, Friedhofspflicht, Übertragung nach § 33 Abs 6 (auch Fristende am Wochenende), Siebenjahresfrist samt 29. Februar,
Anzeigen nach § 8, Obduktion nach § 12 Abs 2, 72 Stunden nach § 17 Abs 2, Überführung nach § 25, Strafrahmen und Ziffern des § 43,
der Verweis in Z 8 (gleich schon in der Vorfassung), die Vorfassung des § 41.

## Klasse 1: verdrehte Ungleichung oder Rundungsrichtung

Keine.

## Klasse 2: sachlicher Widerspruch

1. `StmkLBG/Totenbeschau.lean:157`, `aufbahrungZulaessig` (`.halle`): immer `ja`, auch ohne Zustimmung; das Beispiel Zeile 233 behauptet
   `aufbahrungZulaessig … .halle false .nein .nein = some .ja`. § 6 Abs 3: „Die Leiche darf erst nach Feststellung der Todesursache mit
   Zustimmung der Totenbeschauerin/des Totenbeschauers aufgebahrt oder eingesargt werden.“ Dass § 6 Abs 3 unter „Nicht modelliert“ steht,
   rechtfertigt kein „erlaubt“. Vorschlag: `zustimmung` (und Feststellung der Todesursache) auch für die Halle verlangen.
2. `Totenbeschau.lean:158`, `.sterbehausAbschied`: über zwölf Stunden immer `nein` (Beispiel Zeile 235, mit `brauchtum` und
   `bedenkenfrei` = `ja`). § 18 Satz 4 sagt nur, was bis zwölf Stunden keine Hausaufbahrung ist. Länger ist es eine Hausaufbahrung, und die
   ist außerhalb geschlossener Siedlungsgebiete nach Satz 2 möglich. Vorschlag: dem Ort das Merkmal `siedlung` geben und bei mehr als zwölf
   Stunden wie bei `.sonst` rechnen.
3. Kopf von `Grab`, `Strafen` (Zeile 45) und `Totenbeschau`, Abschnitt „Rechtsprechung“ (`Grab.lean:76`, `Totenbeschau.lean:65`):
   „Keine Entscheidung … gefunden“ trifft nicht zu. Die Abfrage nach der Norm ‚LeichenbestattungsG Stmk‘ (VwGH) liefert zehn Rechtssätze
   zum Vorgängergesetz 1992. Einschlägig:
   * VwGH 14. 5. 2009, 2008/11/0201 (ECLI:AT:VWGH:2009:2008110201.X01), zu § 23 Abs 4 (Vorgänger von § 24 Abs 3): »Primär ist also der
     Wille des Verstorbenen zu respektieren, soweit dies mit den bestehenden öffentlich-rechtlichen Vorschriften vereinbar ist.« Über die
     privatrechtliche Verfügung entscheiden die ordentlichen Gerichte, der Bescheid nur über die öffentlich-rechtliche Seite.
   * VwGH 22. 4. 2008, 2008/11/0025 (ECLI:AT:VWGH:2008:2008110025.X04), zu § 23 Abs 1 und 3: kein Verstreuen über dem Meer.
   Vorschlag: beide in `Grab` aufnehmen und als zum Gesetz 1992 ergangen kennzeichnen; Suche und Prüfblatt berichtigen (auch den
   Abschnitt in `Strafen` und `Totenbeschau`: gesucht wurde nur nach Suchworten).
4. `Grab.lean:143`, `vermischenZulaessig`: ohne Sammelbestattung immer `false`. § 24 Abs 5 zweiter Halbsatz nimmt Vergraben und Verstreuen
   in genehmigten Anlagen von den Vermischungsbestimmungen aus („dabei sind die Bestimmungen über die Vermischung von Aschenresten bzw.
   deren Verwahrung in Urnen nicht anzuwenden“); § 24 Abs 2 nimmt Aschen von Leichenteilen von Abs 1 aus. Das Zitat im Kopf
   (`Grab.lean:24`) bricht genau vor diesem Halbsatz ab. Vorschlag: Parameter für Abs 5 (und die Art der Asche), Zitat vervollständigen,
   Beispiele ergänzen.
5. `Fragen/BestattungGrabStmkKtn.lean:86`, `frage_stmk_eigengrund`: „Bestattung auf dem eigenen Grundstück“ wird pauschal mit `offen`
   beantwortet. Der Verweisfehler in Z 8 betrifft nur die Leiche (§ 21 Abs 3). Eine Urne ohne Bewilligung der Gemeinde nach § 24 Abs 3
   beizusetzen fällt klar unter Z 10 (`.aschenwidrig`: Übertretung). Vorschlag: in Frage und Antwort die Erdbestattung des Leichnams nennen
   und den Urnenfall als zweiten Teil beweisen.

## Klasse 3: überzogen oder nicht mitbewiesen

1. `Grab.lean:158`, `urneAusserhalb`, und `Fragen`, `frage_stmk_urne` (Zeile 55): `zuErteilen` ohne § 17 Abs 1, den § 24 Abs 3 Satz 4
   sinngemäß anwendet (Wille des Verstorbenen, sonst Rangfolge). Hat der Verstorbene ein Friedhofsgrab gewollt, ist „Ja … ist zu erteilen“
   falsch. Die „Lesarten“ erwähnen den Verweis nur bei der Enterdigung. Vorschlag: dritter Parameter (Wertung) oder ausgewiesene Annahme in
   Doc-Kommentar und Antwort.
2. `Grab.lean:125` und `132`, `privatstaette` / `Privatstaette.moeglich`: „Die notwendigen Bedingungen sind erfüllt“. § 21 Abs 3 wendet auch
   § 33 Abs 1 bis 4 sinngemäß an (Abs 4: u. a. Flächenwidmung, dauernder pietätvoller Betrieb, finanzielle Vorsorge). Vorschlag: Docstring
   auf „die vier Bedingungen des Satzes 2“ einschränken und § 33 Abs 4 als offen ausweisen oder als Wertung führen.
3. `Fragen`, `frage_stmk_enterdigung` (Zeile 78): „Werden Sie bestraft, wenn Sie … enterdigen lassen? Ja“. Z 13 trifft, wer die Enterdigung
   „vornimmt“; der Auftraggeber haftet höchstens als Anstifter (§ 7 VStG, Vorsatz). Zudem ist eine behördlich angeordnete Enterdigung
   ausgenommen, und § 29 Abs 1 erfasst nur Umbettung und Überführung. Vorschlag: nach dem Vornehmen fragen oder die Grenzen nennen.
4. `Totenbeschau.lean:103`, `veraenderungZulaessig` (Verdacht): Wiederbelebung oder zwingender Grund ergeben `ja` für „entfernt oder
   verändert“. Die Ausnahme in § 6 Abs 2 spricht von der Veränderung der Lage; für das Entfernen gilt Abs 1 daneben (Zustimmung, keine
   Zweifel, unzweckmäßig). Ohne Verdacht (Zeile 104) folgt umgekehrt aus Abs 1, der nur das Entfernen regelt, ein `nein` auch für eine
   bloße Lageänderung. Vorschlag: Entfernen und Verändern trennen; Ungeregeltes `offen`.
5. `Totenbeschau.lean:159`, `.sonst true`: immer `nein`. Verboten sind nur „Hausaufbahrungen“ in geschlossenen Siedlungsgebieten; eine
   Aufbahrung in einer Kirche dort bleibt nach Satz 2 möglich. Vorschlag: Konstruktor ausdrücklich als Haus benennen und den anderen Ort
   gesondert führen.
6. `Totenbeschau.lean:125`, `scheinAusstellbar`: ohne Anzeigefall immer `true`. § 13 Abs 3 letzter Satz: nach einer Obduktion ist der Schein
   erst auszustellen, wenn die Niederschrift bzw. Todesursache der Totenbeschau vorliegt („Erst danach“). Vorschlag: Eingabe oder Annahme.
7. `Grab.lean:240`, `genehmigt`: `verlaengertBis` vor dem Ende der drei Monate verkürzt die Frist (Antrag 2. 3. 2026, „Verlängerung“ bis
   3. 4. 2026: am 10. 4. 2026 `ja`). Abs 2 erlaubt nur Verlängern. Vorschlag: das spätere der beiden Daten nehmen oder `offen`.

## Klasse 4: kleinere Unschärfen

1. `Grab.lean:297`, Docstring `pruefintervall_verlaengert`: „Nach dem 1. März 2025 gelten sieben Jahre“. Die Grenze im Modell liegt bei
   letzter Prüfung ab 27. Februar 2023; das Datum ist nur das Beispiel.
2. `frage_stmk_aufbahrung`: Die Frage sagt „Wohngebiet“, das Gesetz „geschlossenes Siedlungsgebiet“. Antwort an den Begriff binden.
3. `frage_stmk_fiktion`: Der schriftliche Antrag (§ 41 Abs 3) fehlt in der Antwort.
4. `vertretungBrauchtZustimmung`: „Sofern die Vertretung nicht anders gesichert ist“ (§ 3 Abs 3) fehlt als Annahme.
5. Prüfblatt, § 12: „Abs 2 Funktionen ab Stammfassung 17.9.2010“; `obduktionZulaessig` und `darfObduzieren` liefern vor 2014 `none`.
6. Zum Befund Z 8: nach AGENTS.md 8a gehört ein vermuteter Textfehler auch auf die Seite „Fehler“ (`site/fehler/`) und in ein Issue;
   vorher Materialien und Vorgängerfassungen prüfen.

## Prüfblatt: Stichproben „no effect“ und Rechtsprechung

* § 13: Einordnung falsch (Ablauf), Abs 3 letzter Satz wirkt auf den Totenbeschauschein (Klasse 3, Punkt 6).
* § 1: Leichenteile und Aschenreste gelten als Leiche, außer das Gesetz sagt anderes; kein zusätzlicher Fund.
* § 31: regelt, dass die Überführungsbewilligung zugleich mit der Enterdigungsbewilligung zu erteilen ist; ändert keine Ausgabe der Module,
  die Einordnung ist vertretbar.
* Rechtsprechung wiederholt mit der Normbezeichnung: VwGH zehn Rechtssätze (Gesetz 1992), LVwG und Justiz null, zum Gesetz 2010 null
  (Klasse 2, Punkt 3).

## Erledigung

Alle Funde am Text geprüft; Zeilenangaben oben beziehen sich auf den Stand vor den Änderungen.

| Fund | Erledigung |
|---|---|
| K2.1 Halle ohne Zustimmung | behoben: `aufbahrungZulaessig` verlangt festgestellte Todesursache und Zustimmung (§ 6 Abs 3) |
| K2.2 Sterbehaus über 12 Stunden | behoben: als Hausaufbahrung beurteilt, mit Siedlungsmerkmal (Lesart im Kopf) |
| K2.3 Rechtsprechung zum Gesetz 1992 | behoben: 2008/11/0201 und 2008/11/0025 als Vorgängerrecht in `StmkLBG/Grab.lean`; Abfrage in den Köpfen berichtigt |
| K2.4 Vermischen | behoben: `vermischenZulaessig` mit § 24 Abs 2 und Abs 5, Zitat vervollständigt |
| K2.5 Frage Eigengrund | behoben: auf die Erdbestattung eingegrenzt, Urnenfall mitbewiesen |
| K3.1 § 17 Abs 1 | behoben: `willeGewahrt` in `urneAusserhalb` und `enterdigung` |
| K3.2 § 33 Abs 1 bis 4 | behoben: Wertung `paragraph33` in `privatstaette` |
| K3.3 Frage Enterdigung | behoben: neu gefasst |
| K3.4 Entfernen und Lageänderung | behoben: `entfernungZulaessig` und `lageAenderungZulaessig` getrennt, offene Punkte `offen` |
| K3.5 `.sonst true` | behoben: eigene Fälle für Hausaufbahrung und anderen Ort |
| K3.6 § 13 Abs 3 | behoben: Eingabe in `scheinAusstellbar` |
| K3.7 frühere Verlängerung | behoben: `genehmigt` verkürzt die Frist nicht; Beispiele |
| K4 Docstring Prüfintervall, Fragen Aufbahrung und Fiktion, Vertretung | behoben |
| K4 Prüfblatt § 12 und § 13 | behoben |
| K4 Seite unter `site/fehler/` zu Z 8 | nicht angelegt: Der Befund steht im Modulkopf als unbelegt; die Seite verlangt ein Issue, das der Maintainer anlegt. Offener Punkt für den Antrag |

