# Semantische Gegenprüfung: Theaterarbeitsgesetz §§ 8, 18, 21, 41, 46 und Gutsangestelltengesetz §§ 21 bis 23, 22a, 27, 29 bis 34

Stand 30. 12. 2026. Ablauf: Zuerst wurden Gesetzestext, Fragen und Signaturen gelesen und die Antworten und Grenztage selbst bestimmt, dann die
Module verglichen. Keine Rechtsauskunft.

Ergebnis: 2 Funde der Klasse 1, 2 der Klasse 2, mehrere der Klasse 3. Die Antworten Ja/Nein der zehn Fragen und die nachgerechneten
Grenztage zu §§ 21 TAG, 23 Abs 1, 27, 34 und 22a GutsAngG stimmen mit der eigenen Rechnung überein.

## Klasse 1 (falsches Ergebnis)

### 1.1 `TAG.Gastvertrag.gilt`: § 34 Abs 2 gilt für alte Gastverträge angeblich weiter

`gilt ⟨2024, 9, 1⟩ .p34abs2 _ = some .ja`. § 46 Abs 8 letzter Satz (`NOR40263210`): „§ 34 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I
Nr. 138/2013 tritt mit dem der Kundmachung des Bundesgesetzes BGBl. I Nr. 94/2024 folgenden Tag außer Kraft.“ Die Bestimmung ist also seit
19. 7. 2024 außer Kraft (der heutige § 34 hat nur einen Absatz ohne Nummer). Im Beispiel beginnt der Vertrag erst nach dem Außerkrafttreten.
Der Stichtag des Modells ist der Vertragsbeginn, ein Außerkrafttreten kennt es nicht; § 46 Abs 8 letzter Satz steht weder im Kopf noch unter
„Nicht modelliert“. Betroffen sind auch die Beispiele mit `.p34abs2` (Sätze `alt_entgeltunabhaengig` bleibt richtig).
Vorschlag: `.p34abs2` für Beginn ab 19. 7. 2024 `nein` bzw. `none`, für früheren Beginn `offen` oder mit Ereignistag; in der neuen Fassung den
Konstruktor nicht als eigenen „Absatz“ führen oder im Kopf erklären.

### 1.2 `GutsAG.Dienstwohnung.hoechstesEnde` mit `n = 3`: festes Ende zu früh

§ 23 Abs 2 gibt zwei Schritte: eine Verlängerung um höchstens zwei Monate und „eine weitere Verlängerung um höchstens einen Monat“. Die
Funktion addiert die drei Monate in einem Zug (ab Fristende, ab verschobenem Fristende, ab Todestag). Nicht gerechnet ist, dass die weitere
Verlängerung am (auf den Werktag verschobenen) Ende der ersten anschließt. Gerade diese Anschlussfrage behandelt das Modul beim ersten Schritt als offen.
Nachgerechnet (`#eval`):

* `hoechstesEnde ⟨2026, 1, 1⟩ false 3` = `.am` 15. 4. 2026. Zweistufig: Frist 15. 1.; zwei Monate: 15. 3. (Sonntag), verschoben 16. 3.; ein
  weiterer Monat: **16. 4.**
* `hoechstesEnde ⟨2026, 1, 4⟩ true 3` = `.am` 4. 5. 2026. Zweistufig: Frist 4. 2.; zwei Monate: 4. 4. (Karsamstag), verschoben 7. 4.; ein
  weiterer Monat: **7. 5.**

Das Modell sagt also sicher, nach dem 15. 4. bzw. 4. 5. dürfe nicht mehr verlängert werden. Vorschlag: bei `n = 3` auch den Weg
„verschoben(verschoben(Fristende + 2) + 1)“ in `spaet` aufnehmen, dazu ein Beispiel mit `offen`. Die Beispiele prüfen derzeit nur `n = 2`.

## Klasse 2 (irreführend oder nicht gedeckt)

### 2.1 § 29: Anrechnung nur ab dem vierten Monat und zeitraumbezogen

* Antwort in `Fragen/TheaterUndGutsdienst.lean` (fünf Monate): „den Rest zur üblichen Zeit und gekürzt um das, was Sie inzwischen verdienen oder
  sparen“. „Inzwischen“ schließt den Verdienst der ersten drei Monate ein.
* `GutsAG.Ersatz.restCent`: `anrechnungCent` ist nicht auf den Zeitraum nach dem dritten Monat beschränkt; auch Kopf und Docstring sagen nichts dazu.

Zum gleich gebauten § 29 AngG (Übertragung auf § 29 GutsAngG ist Analogie): RS0028296: »Eine Einrechnung kommt nach dem klaren Wortlaut des
Gesetzes überhaupt erst ab dem Beginn des vierten Monates in Betracht«; RS0028317: Vorteile sind »immer retrospektiv für die jeweils
deckungsgleichen Zeiträume« gegenüberzustellen. Wer Verdienst der Monate 1 bis 3 einsetzt, bekommt einen zu kleinen Rest. Die Rechtssätze
fehlen auch in der Abfrage des Pakets (nur die GutsAngG-Liste). Vorschlag: Eingabe als „Anrechenbares aus der Zeit nach dem dritten Monat“
benennen, Antwort entsprechend fassen, RS nennen.

### 2.2 `TAG.Gastvertrag.uebersteigtDurchschnitt`: Rechenweg der neuen Fassung ohne Stichtag

Die 1/26-Umrechnung und die Cent-Rundung stehen nur in der seit 1. 9. 2025 geltenden Fassung (§ 41 Abs 1 Z 2 lit b); `NOR40123192` kennt beides
nicht. Die Funktion hat keinen Stichtag, und `gastvertrag` nennt sie im Docstring allgemein als Quelle für `ueber`, auch für `.alt` (bei
`fiktivGenug` steht „nur neue Fassung“, hier nicht). Vorschlag: im Docstring auf die neue Fassung beschränken oder `fassung` prüfen.

## Klasse 3 (kleiner)

1. `TAG.Beschaeftigung.anwendbar` gibt für `schauspielerVertrag = true` auch bei Gastverträgen vor 2011 `true`; nach § 46 Abs 3 zweiter Satz gilt
   dort § 52 SchauspG. Docstring und „Geltungsbeginn“ sollten das sagen (`monatlicheGewaehrleistung`, `aufloesungZulaessig` geben bei
   `gastvertrag = true` ohnehin `none`). `rechtzeitigAbgeholt` knüpft zudem an den Aufführungstag an, nicht an den Vertragsbeginn (§ 46 Abs 1).
2. `monatlicheGewaehrleistung` liefert `Rat` (z. B. 25/2), `spielgeldCent` nimmt nur `Nat`: Der Fall des § 8 Abs 3 lässt sich nicht durchrechnen.
   Kopf: „für einen Monat oder weniger gilt die vereinbarte Zahl“: Zeiträume unter einem Monat sind mit ganzen Monaten nicht eingebbar, und § 8
   Abs 3 regelt nur längere.
3. `darfGaenzlichVerhalten false _ = .ja`: Während der Kündigungsfrist verlangt § 21 Abs 1, dass ein genügender Teil belassen wird. Der Docstring
   schränkt `ja` ein; wegen des Funktionsnamens wäre `.offen` oder der Zusatz „außer § 21 Abs 1“ klarer.
4. `klageRechtzeitig … false` gibt auch für Ansprüche `nein`, die nicht unter § 34 fallen (nur Ersatzansprüche nach §§ 28, 29, 31); ausgenommen ist
   nur die Abfertigung. Voraussetzung im Docstring nennen.
5. `ruecktrittsErsatzCent`: Der Docstring nennt nur den Rücktritt des Dienstgebers ohne wichtigen Grund; § 31 Abs 1 erfasst auch den vom
   Dienstgeber verschuldeten Rücktritt des Dienstnehmers.
6. Frage zu § 22a (Frau, 2027, „nach zwölf Jahren“, „Abfertigung alten Rechts“): Altes Recht setzt nach § 41 Abs 2 einen Beginn vor 2003 voraus;
   zwölf Jahre bis 2027 passen dazu im Regelfall nicht. Besser etwa „nach 25 Jahren“.
7. Antwort zur Räumung nach Tod: Die Verlängerung durch das Gericht steht zweimal hintereinander („Das Gericht kann sie …“ und „Haben Sie …, kann
   das Bezirksgericht …“).
8. `GutsAG/Dienstwohnung.lean`: `@nicht-modelliert p23/abs4` widerspricht der eigenen Begründung („gerechnet in `darfGaenzlichVerhalten`“); ein
   `@key` an der Funktion wäre richtig.

## Stichproben zum Prüfblatt

* Erneut gelesen und als „ohne Wirkung auf ein Ergebnis“ bestätigt: § 15 GutsAngG (Verweisung auf das Urlaubsrecht), § 43 GutsAngG (Vollziehung),
  § 43 TAG (Verweisung auf AngG bzw. ABGB für andere Theaterarbeitnehmer). § 42 GutsAngG enthält keine Übergangsregel, die §§ 21, 23, 27, 29 oder
  34 betrifft.
* Rechtsprechung wiederholt: `GAngG §30` (Justiz): ein Rechtssatz, RS0028184, wie im Modul. Zusätzlich die Wortsuche „Kündigungsentschädigung UND
  Anrechnung UND "drei Monate"“: 4 Treffer, daraus Fund 2.1.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 (§ 34 Abs 2) | Beginn ab 19. 7. 2024 `nein`, davor `offen`. |
| 1.2 (drei Monate) | zweistufiger Rechenweg in der oberen Grenze; Beispiel mit `offen`. |
| 2.1 (Anrechnung ab dem vierten Monat) | Docstring mit RS0028296 und RS0028317 (Analogie), Antwort berichtigt. |
| 2.2 (Rechenweg nur neue Fassung) | im Docstring von `uebersteigtDurchschnitt`. |
| Klasse 3 | Docstrings (§ 34, § 31), Frage zu § 22a (25 Jahre), doppelter Satz, `@key` für § 23 Abs 4. `Rat` beim Spielgeld und `darfGaenzlichVerhalten` bleiben. |
