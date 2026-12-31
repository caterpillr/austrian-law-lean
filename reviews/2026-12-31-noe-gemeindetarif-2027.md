# Review: NÖ Gemeinde-Verwaltungsabgabentarif 2026 und 2027

Geprüft gegen §§ 1 bis 11 NÖ LGVwAbgG (Fassung 31. 12. 2026), Tarif 2026 (`LNO40083566`) und LGBl. Nr. 71/2026; erst nur der Text, dann die Module.
Klasse 1 = falsches Ergebnis, 2 = irreführend oder überzogen, 3 = klein, 4 = Prosa. Alle festen Beträge, Höchst- und Mindestbeträge beider Jahre
stimmen mit den Tarifen überein; die Gesetzeszitate und der Rechtssatz Ra 2019/02/0041 stimmen im Wortlaut. Die eigenen Antworten zu den Fragen
und Grenzfällen (206/207/2436/2437/1219 m², Straßenarbeiten, Feilbietung, Jahreswechsel, Totenbeschau) decken sich mit dem Modell bis auf Fund 1.

## Befunde

1. **Klasse 1.** `Totenbeschau.deckend`/`totenbeschau`: Bei `vortage = []` fällt der unbekannte Nachtanteil still weg. Mit `#eval` (Tarif 2027):
   `.wochentag [] 420` ergibt 148 Euro (um 7:00 ist es nach `randminute` offen), `.sonntag [] 420` ergibt 223 Euro (nach einer Samstagnacht wäre
   auch lit c möglich). Der Docstring sagt „ein Nachtzeitpunkt ohne Angabe des Vortags ist offen“. Ebenso gelten Tagesstunden an Sonn- und Feiertagen
   mit fehlender oder vor dem letzten Werktag abbrechender Liste als „kein Feiertag davor“ (`.sonntag [] 720` = 223). Vorschlag: offen, wenn die
   Liste endet, bevor ein Werktag erreicht ist, und das Ergebnis davon abhängt; dazu je ein Beispiel.
2. **Klasse 2.** `Valorisierung`, Befund „2027 passt zu 2026 unter einem gemeinsamen Faktor“ / `tarife_vereinbar`: `vereinbar` lässt jedem Posten
   einen eigenen Faktor. Gemeinsam ist im Satz nur das Intervall aus dem Höchstbetrag. Die Aussage trifft zu (alle Paare erlauben etwa 1,032), ist
   aber nicht bewiesen. Vorschlag: Satz mit einem festen Faktor q (etwa 1032/1000) für alle Paare, oder der Befund sagt „je Post ein Faktor aus dem Intervall“.
3. **Klasse 2.** `Berechnung.strassenarbeiten_deckel`: „Ein Jahr Arbeiten auf der Straße kostet nicht mehr als der Höchstbetrag“ beweist nur den
   einen Zeitraum 1. 1. bis 31. 12. 2027 (als Gleichung). Vorschlag: für alle Jahre und Daten beweisen (über `gedeckelt`/`min`) oder als Beispiel benennen.
4. **Klasse 2.** `Tarif` (Befund „Dieselbe Nummer, anderer Inhalt“), `Berechnung.ansatz29`: Tarifpost 29 heißt 2027 „Neu- und Zubauten **von Gebäuden**“,
   2026 nur „Neu- und Zubauten“. Die Einschränkung fehlt in Befund und Docstrings (nur das Prüfblatt nennt sie); ein Neubau einer anderen baulichen
   Anlage fällt 2027 nicht mehr unter Nr. 29. Vorschlag: ergänzen.
5. **Klasse 3.** `Berechnung` („Rechtsprechung“) und Prüfblatt Abschnitt 3: Zu § 1 wurde nur der VwGH abgefragt. „LGdVwAbgG NÖ 1975 §1“ beim LVwG
   ergibt 12 Treffer, darunter LVwG-AV-412/001-2026 (ein teilweises Privatinteresse reicht). Passt zu `Fall.privatinteresse`, fehlt aber.
   Vorschlag: Rechtssatz aufnehmen (am besten als Rechtsprechungssatz mit ECLI) und das Prüfblatt ergänzen.
6. **Klasse 3.** `neubau`, `neubauNachtraeglich`, `verlaengerung29`: Bruchteile sind auch dort `offen`, wo das Ergebnis feststeht (150,5 m²: Mindestbetrag;
   3000,5 m²: Höchstbetrag). Regel „feststehend schlägt offen“. Vorschlag: auf- und abgerundet rechnen, bei Gleichheit den Betrag geben.
7. **Klasse 3.** `strassenarbeiten`/`angefangeneMonate`: Dass der erste Tag der Befristung mitzählt (1. 3. bis 8. 3. ist länger als eine Woche), steht
   nur im Docstring als „bis einschließlich“ und nicht als Lesart im Dateikopf; „Zählung des § 902 Abs 2 ABGB“ zählt ab dem Tag des Ereignisses, nach
   dem 8. 3. noch innerhalb der Woche ab 1. 3. läge. Vorschlag: Annahme samt Gegenlesart im Kopf nennen.
8. **Klasse 3.** Wortlautfrage fehlt: Nr. 31 erfasst jede Bewilligung im vereinfachten Verfahren; § 15 Z 9 NÖ BO 2014 nennt eigenständige Bauwerke
   bis 10 m². Ist ein solches ein Gebäude, treffen Nr. 29 (mindestens 124 Euro) und Nr. 31 (51 Euro) zusammen. Vorschlag: unter „Spannungen“ als
   Wortlautfrage nennen. `frage_haus` (150 m²) ist nicht betroffen.
9. **Klasse 4.** Testlücken: `strassenarbeiten_grenzen` für 2026 trifft mit 6 × 59 genau den Höchstbetrag 354, der Deckel ist dort nicht sichtbar (7 Monate
   ergänzen); `verlaengerung29` hat nur ein Beispiel am Mindestbetrag (eines darüber und eines am Deckel ergänzen).
10. **Klasse 4.** `frage_nachtraeglich`: nennt nicht, dass schon ab 1219 m² weniger als das Doppelte zu zahlen ist. `frage_noegemeindeabgaben_gemeinsam`
    beweist nur „einmal“, nicht die Gesamtschuld (ebenso `gemeinsamGesamt`; „jede Person haftet“ als nicht im Ergebnis kennzeichnen).
    `gebuehr`: „Die fester Ansatz“. `ansatz` 2027: der Zweig `.tp32 => 0` ist unerreichbar. `Tarif`, `Totenbeschau`, `Valorisierung` ohne `## Rechtsprechung`.

## Lesarten und Prüfblatt

Deckel je einzelner Abgabe (auch je Quadratmeter und verdoppelt), Vorrang des Feiertags vor „Montag bis Freitag“ in Nr. 20 und Nr. 14 lit b/d als
offene Frage sind vertretbar und ausgewiesen. Im Prüfblatt nachgelesen: §§ 6, 7 und 11 („keine Wirkung“) stimmen. Abfrage zu § 5 wiederholt
(VwGH 1, LVwG 1 Treffer): stimmt.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| 1 | `deckend` gibt `none`, wenn die Vortagsliste für das Ergebnis zu kurz ist; Beispiele für 180, 420 und 720 Minuten. |
| 2 | `vereinbar` nimmt den Faktor als Eingabe; `tarife_vereinbar` beweist einen gemeinsamen Faktor 1,032; Befund angepasst. |
| 3 | `strassenarbeiten_deckel` gilt jetzt für beide Jahre und jede Befristung mit mindestens sechs angefangenen Monaten, mit Anwendung. |
| 4 | Einschränkung ‚von Gebäuden‘ in `Tarif` und `Berechnung`. |
| 5 | LVwG-AV-412/001-2026 in `Berechnung` und im Feld `Fall.privatinteresse`; Prüfblatt ergänzt. |
| 6 | `flaechenGebuehr`: Bruchteile nur offen, wenn sie den Betrag ändern. |
| 7 | Zählannahme im Dateikopf von `Berechnung`, Verweis auf § 902 ABGB entfernt. |
| 8 | Wortlautfrage Nr. 29 gegen Nr. 31 unter Spannungen. |
| 9 | Beispiele für den 2026-Deckel und für `verlaengerung29` über dem Mindestbetrag und am Deckel. |
| 10 | `frage_nachtraeglich` ergänzt, Gesamtschuld als nicht im Ergebnis gekennzeichnet, Tippfehler und toter Zweig behoben, Abschnitte Rechtsprechung ergänzt. |
