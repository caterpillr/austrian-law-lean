# Review: Straßengesetze OÖ (§§ 19, 20, 38, 39) und Kärnten (§§ 38 Abs 4–6, 39, 50, 52–54, 56, 72), Teil 1

Datum: 24. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md`. Erst Normtext und Signaturen, dann der Code.
Geprüft: `OoeStrG/{Anrainer,Enteignung,Strafen}.lean`, `KtnStrG/{Anrainer,Enteignung,Strafen}.lean`, die OÖ- und Ktn-Fragen in
`Fragen/StrassenNachtrag.lean`. Kein Lean-Lauf, keine neue RIS-Abfrage (nur gespeicherte Texte und Seiten).

Klassen: 1 = falsches Rechtsergebnis, 2 = fehlende Voraussetzung oder Ausnahme, 3 = überzogene Behauptung in Doku oder Satznamen,
4 = Prosa und Unschärfen.

## Funde

### 1. Tafel-Delikt: Es gibt sehr wohl eine Ersatzfreiheitsstrafe, und ihr Höchstmaß ist höher (Klasse 1)
`OoeStrG/Strafen.lean`, `tafel_hoechststrafe`, `Rahmen.ersatzTage`, `rahmen`.
Der Doc-Kommentar sagt: „Die Tafel-Übertretung hat den viel niedrigeren Rahmen, ohne Ersatzfreiheitsstrafe.“ § 39 nennt für Z 2 keine,
aber nach § 16 Abs 1 VStG (`NOR12063098`) ist mit jeder Geldstrafe eine Ersatzfreiheitsstrafe festzusetzen. Ohne andere Bestimmung
beträgt sie nach Abs 2 bis zu zwei Wochen, also mehr als die eine Woche der Z 1.
Vorschlag: Z 2 mit 14 Tagen nach § 16 Abs 2 VStG führen (oder `none` ausdrücklich als „§ 39 nennt keine, es gilt § 16 VStG“ lesen), den
Satz und den Doc-Kommentar berichtigen und ein Beispiel ergänzen.

### 2. Pflügen außerhalb von vier Metern: Schweigen wird zu „zulässig“ (Klasse 1)
`KtnStrG/Anrainer.lean`, `pfluegen`, `ausserhalb_vier_meter_frei`, `## Befunde`.
§ 53 Abs 1 regelt nur „innerhalb einer Entfernung von vier Metern“. Darüber hinaus gibt das Modell `.zulaessig` (laut Typ „Nach der
Bestimmung erlaubt“) und behauptet im Befund „darf in jeder Richtung gepflügt werden“. Das ist ein Umkehrschluss (AGENTS.md, „Schweigen
des Textes ist nicht nein“, hier als „ja“). `stacheldraht` antwortet im gleich gebauten Fall (über 200 cm) richtig `.nichtErfasst`.
Vorschlag: `400 < abstandCm` → `.nichtErfasst`; Satz, Befund, Modultabelle und Beispiele anpassen. `gleichlaufend` innerhalb der vier
Meter bleibt `.zulaessig`.

### 3. Anschluss außerorts mit zu erwartender Beeinträchtigung: nicht nur „keine Pflicht“ (Klasse 2)
`OoeStrG/Anrainer.lean`, `anschlussZustimmung`.
`anschlussZustimmung false .ja .ja .nein = .keinePflicht`; der Konstruktor sagt, ob trotzdem erteilt werden dürfe, sei offen. § 20 Abs 2
sagt aber: außerorts darf die Zustimmung „zusätzlich zur dort genannten Voraussetzung nur erteilt werden, wenn überdies …“. Die
Voraussetzung des Abs 1 (keine Beeinträchtigungen) ist damit außerorts notwendig.
Vorschlag: außerorts und `beeintraechtigung = .ja` → `.darfNichtErteiltWerden`; `.keinePflicht` nur im Ortsgebiet.

### 4. Hecken: § 18 Abs 1 fehlt neben § 19 (Klasse 2)
`OoeStrG/Anrainer.lean`, `pflanzen`, Kopf; `frage_ooe_hecke`; PRUEFBLATT Zeile OÖ § 18.
§ 18 Abs 1 nennt „lebende Zäune, Hecken“ ausdrücklich: innerhalb von acht Metern neben dem Straßenrand nur mit Zustimmung der
Straßenverwaltung (soweit der Bebauungsplan nichts anderes festlegt). Die Frage behandelt die Hecke „wie einen Strauch“. Damit sagt
`pflanzen .sonstige false 350 false _ = .zulaessig` für eine Hecke ohne Zustimmung, was § 18 verbietet. Die Ja-Antwort der Frage bleibt
im Ergebnis haltbar (Zustimmung liegt vor), nennt aber weder § 18 noch den Bebauungsplan.
Vorschlag: im Kopf, unter „Nicht modelliert“ und in der Antwort sagen, dass `pflanzen` nur § 19 prüft und für Hecken § 18 dazukommt
(`OoeStrG.Bauabstand`); die Zeile im PRUEFBLATT berichtigen.

### 5. Laufende Ausführungsfrist: Antrag erscheint als „zulässig“ (Klasse 2)
`OoeStrG/Enteignung.lean`, `antrag`, Parameter `ausfuehrungsfristEingehalten`.
§ 38 Abs 3 kennt drei Lagen: keine Frist, Frist läuft (Verfahren ist auszusetzen), Frist eingehalten oder versäumt. Mit einem `Bool`
ergibt die laufende Frist `false` und damit `.zulaessig` („Alle Fristen sind gewahrt …“).
Vorschlag: dreiwertige Eingabe mit eigenem Ausgang `ausgesetzt`, oder die Annahme „keine Frist läuft“ im Doc-Kommentar und im Kopf nennen.

### 6. „Mit den Arbeiten begonnen“ ohne Fristbezug (Klasse 2)
`KtnStrG/Enteignung.lean`, `rueckuebereignung` (Parameter `begonnen`), `begonnen_kein_anspruch`.
§ 39 Abs 1 verlangt, dass „in der … Frist … nicht begonnen“ wurde. Weder Parameter noch Doc-Kommentar sagen das. Wer für einen Beginn zwei
Jahre nach Fristablauf `true` eingibt, erhält `.nein`, und der Satz sagt „Wurde mit den Arbeiten begonnen …, besteht kein Anspruch“.
Vorschlag: Parameter `fristgerechtBegonnen`, Doc-Kommentare entsprechend.

### 7. „Höchste zulässige Baubeginnfrist“ trotz „soll“ (Klasse 3)
`KtnStrG/Enteignung.lean`, `baubeginnFristHoechstJahre`.
§ 38 Abs 5: „Sie soll drei Jahre … nicht überschreiten“, die Verlängerung ist „um höchstens zwei Jahre“. Name und erster Satz des
Doc-Kommentars machen daraus Höchstwerte 3 und 5; der zweite Satz sagt das Gegenteil. Fest ist nur die Verlängerung um höchstens zwei.
Vorschlag: `baubeginnFristRegelJahre` bzw. `verlaengerungHoechstJahre = 2`.

### 8. § 20 Abs 3 zugleich modelliert und „nicht modelliert“ (Klasse 3)
`OoeStrG/Anrainer.lean`. `anschlussZustimmung` trägt `@key 10000313/p20/abs3` und erklärt den Aufruf für Gemeindestraßen; unter
`## Nicht modelliert` steht „§ 20 Abs 3 (sinngemäße Geltung des Abs 1 an Gemeindestraßen)“.
Vorschlag: Abs 3 dort streichen. Besser wäre außerdem ein Parameter für die Art der Verkehrsfläche statt der Anweisung, außerorts
„im Ortsgebiet“ einzugeben.

### 9. Identität und Konstante als Modell (Klasse 3)
* `KtnStrG/Anrainer.lean`, `zustimmungNoetig` gibt die Eingabe unverändert zurück, trägt aber `@key …/p54/abs1` (AGENTS.md: „eine
  Identität ist kein Modell“). Die Eingaben könnten die Verrichtung und die Gefährdung sein.
* `KtnStrG/Strafen.lean`, `keine_ersatzfreiheitsstrafe` (`rfl` auf eine Konstante) steht als Schlüsselsatz in Modultabelle und Befunden;
  nach AGENTS.md als ausgewiesen kennzeichnen. Dasselbe gilt für `veraeusserung_ohne_verzicht_unwirksam` (OÖ, `rfl`).

### 10. Frühe Aufforderung: Befundtext ungenau (Klasse 4)
`OoeStrG/Enteignung.lean`, `## Befunde`, `fruehe_aufforderung_…`.
„Weniger als fünf Jahre“: Der Code (`(a.plusJahre 1).le (rk.plusJahre 6)`) erfasst auch genau fünf Jahre. „das Modell antwortet dort
`offen`, nie ‚erloschen‘“: Nach zehn Jahren antwortet es `.erloschen` (`nach_zehn_jahren_erloschen`), vor sechs `.verfrueht`.
Vorschlag: „höchstens fünf Jahre“ und „in der Zeit zwischen sechs und zehn Jahren“.

### 11. Fertigstellung in der Zukunft und unbekannte Fertigstellung (Klasse 4)
`KtnStrG/Enteignung.lean`, `rueckuebereignung`. Bei Teilverwendung ergibt `fertigstellung = none` `.offen`, ein bekannter späterer Tag
dagegen `.nein`, obwohl beide Male am `tag` noch nicht fertig ist. § 39 Abs 2 sagt nur, wann die Frist „zu laufen beginnt“.
Vorschlag: vor der Fertigstellung einheitlich `.offen`, oder die Lesart „vorher kein Begehren“ nennen.

### 12. Fahrlässigkeit beim Entfernen oder Verändern einer Tafel (Klasse 4)
`OoeStrG/Strafen.lean`, `Tat.tafel`. § 39 Abs 2 gilt nur für die fahrlässige „Beschädigung“. Die Lesart steht im Doc-Kommentar von
`rahmen`, der Doc-Kommentar von `Tat` und der Parametername sagen es nicht; eine fahrlässig entfernte, gemeldete Tafel ergibt bei
`fahrlaessig := true` `none`.
Vorschlag: Parameter `fahrlaessigeBeschaedigung`.

### 13. Kleinigkeiten (Klasse 4)
* `KtnStrG/Enteignung.lean`, `bisEnde`: Für § 38 Abs 6 (Antrag beim Landesgericht) wird die Verschiebung mit § 33 Abs 2 AVG begründet und
  fest verdrahtet. Für ein Gericht ist das nicht der Rahmen; im Ergebnis wohl gleich, die Grundlage sollte benannt oder offen geführt werden.
* `KtnStrG/Enteignung.lean`, `mitHemmung`: „verspätet“ steht in „…“, ist aber kein Gesetzeswortlaut (Hausstil: ‚…‘).
* `KtnStrG/Enteignung.lean`, `## Rechtsprechung`: „§ 39, je 0 Treffer; ebenso …“ ist verstümmelt.
* `frage_ktn_ersatzfreiheitsstrafe`: Die Antwort setzt voraus, dass keine strengere andere Strafbestimmung greift (§ 72 Abs 1
  Einleitung); das sollte im Text stehen.
* PRUEFBLATT, Zeilen Ktn § 1, § 31, § 34: „module returns penalty for any § …“ ist überholt, `erfassteBestimmung` prüft die Absätze.

## Ohne Befund

* Wortlautzitate in „…“ der sechs Module stimmen mit den Normtexten überein (Ausnahme: Fund 13, kein Zitat).
* Rechtssätze 2001/10/0134 (X02) und 2011/06/0091 (X01) wörtlich und mit richtiger ECLI; Ro 2014/05/0086 richtig wiedergegeben.
* Geltungsbeginne und Fassungslisten (OÖ §§ 19, 20, 38, 39; Ktn §§ 38, 39, 56, 72) passen zu den gespeicherten Seiten; die Angabe „drei
  Jahre“ zur Fassung 1997–2008 von § 38 stimmt.
* Grenztage: Abstände 100/300/400/200/201 cm, Waldbreite 400/401, Sechs- und Zehnjahresfrist samt Wochenende, 29. Februar (Klemmung auf
  28.), Pauschale 1,5 vH und 365 Euro, Selbstanzeige, Subsidiarität: wie selbst hergeleitet.

## PRUEFBLATT: Stichprobe

* **OÖ § 18** („no effect … does not alter § 19/20“): nicht geteilt, siehe Fund 4.
* **OÖ § 21** („other duties“): für die modellierten Funktionen richtig. Hinweis: Abs 2 (Einackern, Pflügen innerhalb von vier Metern mit
  Ausnahme wegen örtlicher Verhältnisse) ist das Gegenstück zu Ktn § 53 und in OÖ nicht modelliert.
* **Ktn § 44** („applies § 38 sinngemäß to other expropriations only“): kein Einfluss auf die modellierten Ergebnisse; es geht um die
  Entschädigung bei Grünverbauungen und Alleebäumen nach §§ 37 und 38.
* **Wiederholte Abfrage** (gespeicherte Trefferliste `LStG OÖ 1991 §20`): 6 Rechtssätze (97/05/0118 zwei, 2001/05/1171, 2006/05/0233
  zwei, 2011/06/0091); außer dem letzten betreffen sie die Parteistellung. Wie im PRUEFBLATT.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | behoben: Tafel-Rahmen mit 14 Tagen Ersatzfreiheitsstrafe nach § 16 Abs 2 VStG; Befund und Satz-Doku berichtigt |
| 2 | behoben: über 4 m `nichtErfasst`, Satz umbenannt in `ausserhalb_vier_meter_nicht_erfasst` |
| 3 | behoben: außerorts auch bei feststehender Beeinträchtigung `darfNichtErteiltWerden` |
| 4 | behoben in Kopf, Frage und Prüfblatt: § 18 Abs 1 genannt; `pflanzen` prüft weiter nur § 19 |
| 5 | behoben: Eingabe `Ausfuehrungsfrist` mit eigenem Ausgang `ausgesetzt` |
| 6 | behoben: Parameter `fristgerechtBegonnen` samt Doku |
| 7 | behoben: `baubeginnFristRegelJahre`, „soll“ als Regel beschrieben |
| 8 | behoben: § 20 Abs 3 nicht mehr unter „Nicht modelliert“ |
| 9 | behoben: `zustimmungNoetig` aus drei Wertungen; die `rfl`-Sätze als Entfaltung gekennzeichnet und aus der Modultabelle genommen |
| 10 | behoben: Befundtext auf höchstens fünf Jahre und den Zeitraum zwischen sechs und zehn Jahren eingeschränkt |
| 11 | behoben: vor der Fertigstellung `offen` |
| 12 | behoben: Parameter `fahrlaessigeBeschaedigung` |
| 13 | behoben: Lesart zum Gerichtsantrag genannt, Anführungszeichen, Satzbau, Annahme in der Frage, Prüfblatt; VwGH Ra 2026/06/0065 ergänzt |
