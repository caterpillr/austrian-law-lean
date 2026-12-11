# Review: SchBG, Nachprüfung der Volltexte

Datum: 2026-12-11
Reviewer: ein zweites Modell, GPT-5.5

Gegenstand: Die Ergänzungen im Abschnitt „## Rechtsprechung“ der Dateiköpfe von
`AustrianLawLean/SchBG/Anspruch.lean` (Einträge zu BVwG W203 2309164-1 und W203 2309164-2) und
`AustrianLawLean/SchBG/Hoehe.lean` (Eintrag zu VwGH 92/10/0434 mit dem Satz zu „Der Absetzbetrag“, Eintrag
„Weitere Entscheidungen des BVwG zu § 12“, Eintrag zu BVwG W129 2345433-1). Mitgeprüft: die Lean-Definitionen
`auswaertsNachZ1`, `Ergebnis.keineBeihilfe`, `verdoppelt`, `gebuehrendeZehntel`, die Annahmen-Absätze beider
Module, `AustrianLawLean/Fragen/Schuelerbeihilfe.lean` und `AustrianLawLean/Faelle/Schulbeihilfe.lean`.

Quellen (gesichert von der RIS-Webseite am 11. 12. 2026; nur diese Volltexte und Trefferlisten, keine weiteren Abfragen):
* VwGH 18. 4. 1994, 92/10/0434 (Volltext; Rechtssätze X02, X03, X05; ECLI-Form aus der Dokumentnummer)
* BVwG 14. 10. 2025, W203 2309164-1 (Beschluss; ECLI:AT:BVWG:2025:W203.2309164.1.00)
* BVwG 21. 5. 2026, W203 2309164-2 (Erkenntnis; ECLI:AT:BVWG:2026:W203.2309164.2.00)
* BVwG 9. 12. 2021, W129 2240878-2 (ECLI:AT:BVWG:2021:W129.2240878.2.00)
* BVwG 29. 8. 2019, W129 2221246-2 (ECLI:AT:BVWG:2019:W129.2221246.2.00)
* BVwG 10. 8. 2026, W129 2345433-1 (ECLI:AT:BVWG:2026:W129.2345433.1.00)
* BVwG 10. 5. 2022, W203 2232967-2 (nur zur Prüfung der Abfrage nach § 11)
* Trefferlisten zu § 11 und § 12 BVwG sowie zur Volltextsuche; Gesetzestext SchBG (geltende Fassung)

Methode: Jedes Zitat in „…“ wurde im Volltext der genannten Entscheidung gesucht; jede Paraphrase gegen den
Volltext gelesen (Gericht, Datum, Geschäftszahl, ECLI, wer spricht, welche Fassung); die Modellbehauptungen
gegen die Lean-Definitionen und Annahmen geprüft. Keine Quelle außerhalb dieser Dateien benutzt.

## Klasse 1

Keine Funde.

## Klasse 2

Keine Funde.

## Klasse 3

### 1. Zwei-Stunden-Grenze ohne Kennzeichnung der Analogie und ohne das Kriterium der reinen Fahrtzeit

**Stelle:** `AustrianLawLean/SchBG/Anspruch.lean:94-95` (Eintrag zu W203 2309164-2); im Abschnitt `## Spannungen`
(ab Zeile 150) fehlt ein Eintrag dazu.

**Befund:** Der Eintrag nennt öffentliche Verkehrsmittel und die Dauer von „durchschnittlich mehr als zwei
Stunden“, verschweigt aber drei Dinge, die die Entscheidung selbst sagt. (a) Das Gericht stellt auf die reine
Fahrtzeit ab: „ausschließlich die reine Fahrtzeit maßgeblich ist“; Wartezeiten und Fußwege zählen nicht. (b) Die
Schwelle stammt aus den Durchführungsrichtlinien, nicht aus dem Gesetz. (c) Das Gericht stellt fest, dass zu der
Frage „keine höchstgerichtlichen Entscheidungen vorliegen“, und zieht die StudFG-Judikatur als Auslegungshilfe
heran: „kann als Auslegungshilfe die Judikatur zur Frage der Auswärtigkeit von Studierenden nach dem
Studienförderungsgesetz herangezogen werden“. Dort heißt es: „eine Fahrzeit von mehr als je einer Stunde“ sei
„jedenfalls als nicht mehr zumutbar“ anzusehen (VwGH 31. 7. 2013, 2009/13/0132). Das ist eine Analogie und
nach AGENTS Abschnitt 3 (Lesarten, Rechtsprechung vs. Gesetzessatz) als solche zu kennzeichnen. Der Eintrag
ist zudem der Fall, für den `## Spannungen` gedacht ist (Art: Analogie).

**Quelle:** BVwG W203 2309164-2, Rechtliche Beurteilung 3.1.2 und 3.2.2 (Zitate oben).

**Vorschlag:** Im Eintrag ergänzen: „Die Schwelle (zwei Stunden) steht in den Durchführungsrichtlinien (Erlass, für
Gerichte nicht bindend); das Gericht überträgt zusätzlich die StudFG-Judikatur (VwGH 2009/13/0132) als Analogie.
Gezählt wird nur die reine Fahrtzeit mit öffentlichen Verkehrsmitteln.“ Außerdem einen Eintrag „### …“ mit
**Art:** Analogie in `## Spannungen` aufnehmen, mit dem Modell-Satz, dass `auswaertsNachZ1` die Schwelle nicht
enthält und die Zumutbarkeit eine `Wertung` bleibt.

### 2. „Das Modell folgt dem Wortlaut“ überdehnt die Formalisierung

**Stelle:** `AustrianLawLean/SchBG/Anspruch.lean:95-97` (Satz „Das Modell folgt dem Wortlaut: `auswaertsNachZ1`
fragt nach dem Weg, nicht danach, wo die Schülerin wohnt“).

**Befund:** Für die Z 1 stimmt das: `auswaertsNachZ1` nimmt nur die Wertung „Weg nicht zumutbar“ und die Tatsache
„Aufnahme in eine nähere Schule nicht möglich“ auf. Die Einleitung des § 11 Abs 1 („wenn der Schulbesuch
außerhalb des Wohnortes der Eltern erfolgt“), die beide W203-Entscheidungen zitieren, ist im Modell aber nicht
gerechnet. Sie geht als Wertung in `Antrag.auswaerts` ein (Dokumentation: „auswärtiger Schulbesuch … (Wertung)“).
Die Formulierung „folgt dem Wortlaut“ sagt daher mehr, als das Modell einlöst. Außerdem liest das BVwG (W203
2309164-1) die Einleitung als Frage nach dem Schulort: Die Schülerin müsse „eine Schule zu besuchen hat, die sich
außerhalb des Ortes, in dem die Eltern wohnen, liegt“. Das Modell sagt dazu nichts, und der Eintrag sollte es
sagen, damit niemand die Eingabe `auswaerts` für eine berechnete Größe hält.

**Quelle:** BVwG W203 2309164-1, Rechtliche Beurteilung 3.2 (Zitat oben).

**Vorschlag:** Den Satz ersetzen durch: „`auswaertsNachZ1` bildet die Z 1 ab (Weg als Wertung, Aufnahme als
Tatsache). Die Einleitung (Schulbesuch außerhalb des Wohnortes der Eltern) wird nicht gerechnet, sondern geht als
Wertung `auswaerts` ein; das BVwG liest sie als Frage nach dem Schulort.“

### 3. Die Angabe „gelesen“ zu den sechs Treffern des § 11 ist nicht für alle Treffer belegt

**Stelle:** `AustrianLawLean/SchBG/Anspruch.lean:97-99` (Satz „sagen die Entscheidungen des BVwG zu § 11 (Abfrage
nach der Norm § 11, sechs Treffer, gelesen auf der RIS-Webseite am 11. 12. 2026) nichts“).

**Befund:** Die Trefferliste nennt sechs Entscheidungen. Vorliegend sind vier: W129 2345433-1, W203 2309164-2,
W203 2309164-1 und W203 2232967-2. Nicht vorliegend und damit nicht gelesen sind W277 2316443-1 und W128
2235160-2. Für diese beiden ist die Aussage „nichts“ nicht geprüft. Die Feststellung für die vier gelesenen
stimmt: Die Sonderschule erscheint in W203 2232967-2 und W203 2309164-2 nur im Gesetzeszitat, nicht in der
Begründung.

**Quelle:** Trefferliste „Dokument 1 bis 6 von 6“ (§ 11); Volltexte der vier genannten Entscheidungen.

**Vorschlag:** „vier der sechs Treffer gelesen (…); W277 2316443-1 und W128 2235160-2 nicht gelesen“, oder die
beiden nachlesen, bevor der Satz bleibt.

## Klasse 4

### 4. Erlass ohne Fundstelle

**Stelle:** `AustrianLawLean/SchBG/Anspruch.lean:94` („Durchführungsrichtlinien des Ministeriums (Erlass, bindet
Gerichte nicht)“).

**Befund:** Die Einordnung als Erlass ist eine Zuordnung des Moduls. Das Gericht nennt nur „die einschlägigen
Durchführungsrichtlinien“ mit der Angabe „Bundesministerium für Bildung und Frauen (2014): Durchführungsrichtlinien
zum Verfahren nach dem Schülerbeihilfengesetz 1983, S. 15“. Die Fundstelle fehlt im Eintrag.

**Quelle:** BVwG W203 2309164-2, Rechtliche Beurteilung 3.1.2 („gemäß den einschlägigen Durchführungsrichtlinien“).

**Vorschlag:** Fundstelle nennen („BMBF 2014, S. 15“) und die Erlass-Einordnung als Zuordnung des Moduls kennzeichnen.

### 5. Beispielfall ohne Fahrzeit

**Stelle:** `AustrianLawLean/Faelle/Schulbeihilfe.lean:9-11` (Sachverhalt: „Ihre Eltern wohnen 60 km vom Schulort
entfernt; der tägliche Hin- und Rückweg ist nicht zumutbar“).

**Befund:** Nach den Entscheidungen hängt die Zumutbarkeit an der reinen Fahrtzeit mit öffentlichen
Verkehrsmitteln (Klasse 3, Nr. 1), nicht an Kilometern. Der Fall begründet die Wertung „nicht zumutbar“ nur mit
der Entfernung und kann deshalb falsch verstanden werden.

**Quelle:** BVwG W203 2309164-2, Rechtliche Beurteilung 3.1.2.

**Vorschlag:** Im Sachverhalt die Fahrzeit mit öffentlichen Verkehrsmitteln angeben (etwa „mehr als zwei Stunden“)
oder die Entfernung weglassen; die Annahme „Wertung ja“ bleibt.

### 6. Suchbegriff und Trefferzahl nicht überprüfbar

**Stelle:** `AustrianLawLean/SchBG/Hoehe.lean:149-151` (Volltextsuche „Schülerbeihilfe zweiten Elternteil Absetzbetrag“
beim BVwG, „4 Treffer“).

**Befund:** Die gesicherte Volltext-Trefferliste gehört zu einer anderen Suche („Schulbeihilfe Heimbeihilfe zumutbare
Unterhaltsleistung“) und hat 13 Treffer. Die Liste zu dem im Modul genannten Suchbegriff liegt nicht vor; „4 Treffer“
ist damit nicht belegt.

**Quelle:** Trefferliste „Dokument 1 bis 13 von 13“ mit Suchworten „Schulbeihilfe+Heimbeihilfe+zumutbare+Unterhaltsleistung“.

**Vorschlag:** Suchbegriff und Trefferzahl gegen die Abfrage prüfen und den Satz entsprechend anpassen.

### 7. „Zweiter Elternteil“ als Lesart, nicht als Feststellung

**Stelle:** `AustrianLawLean/SchBG/Hoehe.lean:152-154` (VwGH 92/10/0434: „dem Ehegatten (Z. 3)“, „obwohl beide Eltern
Einkommen bezogen“).

**Befund:** Die Entscheidung nennt den Absetzbetrag „dem Ehegatten (Z. 3)“, nicht „zweiter Elternteil“. Dass es der
zweite Elternteil ist, folgt aus dem Sachverhalt (die Ehegattin des Vaters ist die Mutter, deren Einkommen ebenfalls
zählt), und diesen Sachverhalt trägt das Gericht als Vorbringen der Beschwerde vor. Die Gleichsetzung ist also eine
Lesart. Stützend ist die Fassung der Entscheidung W129 2240878-2 (2021), die sagt: „Für den zweiten Elternteil ist
jedenfalls ein Absetzbetrag in der Höhe gemäß Z 3 zu berücksichtigen.“ Die Gleichsetzung ist damit plausibel,
gehört aber gekennzeichnet. Außerdem fehlt die Z 4, die der Volltext in der Klammer nennt („mit Ausnahme der in
Z. 4 genannten“).

**Quelle:** VwGH 92/10/0434, Volltext (Berechnung „c) dem Ehegatten (Z. 3)“); BVwG W129 2240878-2, Volltext.

**Vorschlag:** Den Satz so fassen: „Die Entscheidung zieht den Absetzbetrag „dem Ehegatten (Z. 3)“ ab; dass der
Ehegatte hier der zweite Elternteil ist, ist eine Lesart aus dem Sachverhalt.“

### 8. Halbe Verminderung: Voraussetzung „nur eine Beihilfe“ nicht wörtlich in der Entscheidung

**Stelle:** `AustrianLawLean/SchBG/Hoehe.lean:124-125` („Im Volltext rechnet der VwGH für einen Schüler, dem nur die
Heimbeihilfe zusteht, selbst nach“).

**Befund:** Die Entscheidung sagt nicht ausdrücklich, dass nur die Heimbeihilfe zusteht. Sie wendet aber „§ 12 Abs. 1
zweiter Halbsatz“ an, der die halbe Verminderung für den Fall „steht nur die Schulbeihilfe oder nur die
Heimbeihilfe zu“ vorsieht. Die Schlussfolgerung ist also sachgerecht, sollte aber als solche gekennzeichnet sein.

**Quelle:** VwGH 92/10/0434, Volltext (Zitat „Gemäß § 12 Abs. 5 in Verbindung mit § 12 Abs. 1 zweiter Halbsatz SchBG“).

**Vorschlag:** „…rechnet der VwGH unter der Regel des § 12 Abs 1 zweiter Halbsatz (nur eine Beihilfe) selbst nach…“.

### 9. Wiedereinsetzung fehlt

**Stelle:** `AustrianLawLean/SchBG/Hoehe.lean:160-165` (Eintrag zu W129 2345433-1); `## Nicht modelliert` fehlt der
Punkt.

**Befund:** Das BVwG sagt: „Bei einer materiell-rechtlichen Fallfrist kommt eine Wiedereinsetzung in den vorigen Stand
grundsätzlich nicht in Betracht.“ Der Eintrag nennt die Frist, die fehlende Ausnahme für Minderjährige und
Fremdunterbringung, aber nicht diesen Punkt. Für den Befund zum Antrag im Jänner ist er wichtig.

**Quelle:** BVwG W129 2345433-1, Rechtliche Beurteilung 3.

**Vorschlag:** Einen Satz im Eintrag ergänzen (mit dem Hinweis, dass es sich um die Ansicht des BVwG handelt) und
den Punkt in `## Nicht modelliert` aufnehmen.

### 10. Befund zum Antrag im Jänner nennt die neue Entscheidung nicht

**Stelle:** `AustrianLawLean/SchBG/Hoehe.lean:169-173` (Befund „Der Antrag im Jänner statt im Dezember kostet vier
Zehntel“).

**Befund:** Die Lesart „der Antragsmonat zählt mit“ stützt sich auf W128 2235160-2 (Halbjahr) und eine Analogie
(Unterrichtsjahr). W129 2345433-1 sagt nur, verspätete Anträge seien „nur für Zeiträume ab Antragseinbringung
anspruchsbegründend“, und entscheidet die Frage des Antragsmonats nicht. Das passt zur Lesart, wird aber nicht gesagt.

**Quelle:** BVwG W129 2345433-1, Rechtliche Beurteilung 3 (Zitat oben).

**Vorschlag:** Im Befund ergänzen: „W129 2345433-1 (2026) lässt die Frage des Antragsmonats offen.“

### 11. Annahme 3 stützt sich auf den Zweck, ohne Quelle

**Stelle:** `AustrianLawLean/SchBG/Anspruch.lean:126-128` (Annahmen (Lesarten), Punkt 3: „das Modell folgt dem Zweck der
Heimbeihilfe“).

**Befund:** Der Zweck ist eine eigene Lesart des Modells ohne Fundstelle. Zur Novelle BGBl. I 54/1999 gibt es nach dem
BVwG „keine erläuternden Bemerkungen“. Der Eintrag zu W203 2309164-1 sollte das sagen, weil der Zweck-Schluss sonst
wie ein Materialien-Schluss aussieht, den das Gericht ausdrücklich nicht für zulässig hält (dort: die Materialien zur
alten Fassung).

**Quelle:** BVwG W203 2309164-1, Rechtliche Beurteilung 3.2: „Zur durch BGBl. I 54/1999 erfolgten Novellierung existieren
zwar keine erläuternden Bemerkungen“.

**Vorschlag:** In Annahme 3 ausdrücklich als eigene Lesart kennzeichnen und auf die fehlenden Materialien zur Novelle 1999
verweisen.

## Geprüft ohne Fund

* Alle Zitate in „…“ der Ergänzungen stehen wörtlich in den genannten Entscheidungen oder Rechtssätzen: W203 2309164-1
  („wenn der Schulbesuch außerhalb des Wohnortes der Eltern erfolgt“; „Damit wurde der Normtext nach Ansicht des
  Bundesverwaltungsgerichts inhaltlich (und nicht nur sprachlich) verändert.“), W203 2309164-2 („durchschnittlich mehr
  als zwei Stunden“), VwGH 92/10/0434 (Volltext zu § 12 Abs 5 und Abs 9; „gebührt daher keine Heimbeihilfe“; Rechtssatz
  X03 und X05 wörtlich), W129 2345433-1 („materiell-rechtliche Fallfrist“, „nur für Zeiträume ab
  Antragseinbringung anspruchsbegründend sein“).
* Daten, Geschäftszahlen und ECLI stimmen: W203 2309164-1 (14. 10. 2025), W203 2309164-2 (21. 5. 2026), VwGH 92/10/0434
  (18. 4. 1994; ECLI-Form aus der Dokumentnummer JWR_1992100434_19940418X05), W129 2240878-2 (9. 12. 2021), W129 2221246-2
  (29. 8. 2019), W129 2345433-1 (10. 8. 2026).
* Gerichtsart und Entscheidungsart stimmen: W203 2309164-1 ist ein Beschluss (Aufhebung und Zurückverweisung), W203
  2309164-2 ein Erkenntnis, W129 2345433-1 ein Erkenntnis des Verwaltungsgerichts, der VwGH 92/10/0434 ein Erkenntnis.
* Die Revision-Begründung des W203 2309164-1 („weil … Rechtsprechung des Verwaltungsgerichtshofs zur nunmehr in Geltung
  stehenden Fassung … fehlt“) ist richtig wiedergegeben.
* Die Fassung im VwGH 92/10/0434 („idF BGBl. Nr. 468/1990“) ist richtig angegeben; § 12 Abs 1 (halbe Verminderung und
  halbe Erhöhung bei nur einer Beihilfe) lautet in der 1990er Fassung wie in den BVwG-Entscheidungen 2019 und 2021.
  Das Kundmachungsdatum von BGBl. Nr. 640/1994 ist in den Quellen nicht angegeben; „vor der Novelle“ folgt aus dem
  Entscheidungsdatum und ist plausibel, aber nicht belegt.
* Der Halbsatz-Zusammenhang „Verminderung um die Hälfte … daher keine Heimbeihilfe“ stützt die Annahme (2) und
  `Ergebnis.keineBeihilfe`: Der VwGH prüft die Bedürftigkeit nach § 2 Abs 1 Z 1 und verneint sie über die Berechnung.
* Die Lean-Namen existieren: `auswaertsNachZ1` (Anspruch.lean:281), `Ergebnis.keineBeihilfe` (Hoehe.lean:650),
  `verdoppelt` (Hoehe.lean:630), `gebuehrendeZehntel` (Hoehe.lean:905). Die Zehntel-Regel passt zum Wortlaut des § 18
  Abs 3 in W129 2345433-1 (Dezember: zehn, Jänner: sechs; `antrag_ende_dezember_voll`, `antrag_jaenner_sechs_zehntel`).
* Die Fragen und der Fall (`Fragen/Schuelerbeihilfe.lean`, `Faelle/Schulbeihilfe.lean`) widersprechen den Volltexten
  nicht; die Aussage „Hälfte der zumutbaren Unterhaltsleistung ist mehr als der Grundbetrag“ folgt der Halbierungsregel
  des VwGH.
* Die Aussage, dass der Volltext keine Entscheidung zur Bemessung der Heimbeihilfe mit beiden Beihilfen enthält, wird durch
  die gelesenen Entscheidungen nicht widerlegt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Geändert (`SchBG/Anspruch.lean`, Eintrag W203 2309164-2): die reine Fahrtzeit und die Übertragung der Judikatur zum Studienförderungsgesetz „als Auslegungshilfe“ wörtlich genannt und als Analogie des Gerichts gekennzeichnet; Zwei-Stunden-Grenze und Fahrtzeit ausdrücklich nicht modelliert. Keine Spannung: Der Wortlaut („nicht zumutbar“) lässt die Grenze offen, das Gericht füllt ihn aus und widerspricht ihm nicht; das Modell lässt die Zumutbarkeit als `Wertung`. |
| 2 | Geändert: Statt „folgt dem Wortlaut“ steht jetzt, was das Modell tut (auswärtiger Schulbesuch als `Wertung`, für Z 1 aus `auswaertsNachZ1`; nach dem Wohnort der Schülerin fragt es nicht). |
| 3 | Geändert: Die vier nicht zitierten Treffer sind als auf der RIS-Webseite gelesen bezeichnet; W277 2316443-1 und W128 2235160-2 sind die schon zitierten Entscheidungen, deren Volltexte der Autor bei der Ausarbeitung gelesen hat (Verweis auf die Stellen im Modul). |
| 4 | Geändert: Fundstelle wie in der Entscheidung (Durchführungsrichtlinien 2014, S. 15) und Hinweis „ein Erlass, der Gerichte nicht bindet“. |
| 5 | Nicht geändert: Der Fall nimmt die Wertung „Weg nicht zumutbar“ ausdrücklich als Annahme mit `ja` an (Kopf des Falls); die Fahrzeit ist nicht modelliert (siehe Fund 1). |
| 6 | Nicht geändert: Die Trefferzahl (4) gehört zu einer anderen, schon bei der Ausarbeitung mit `tools/ris.py` gestellten Volltextabfrage („Schülerbeihilfe zweiten Elternteil Absetzbetrag“); die neu genannte Abfrage mit 13 Treffern steht im eigenen Eintrag ohne Trefferzahl, die vier Schülerbeihilfe-Treffer sind genannt bzw. schon zitiert. |
| 7 | Geändert: „also dem anderen Elternteil (Lesart des Zusammenhangs …)“. |
| 8 | Geändert: Die Voraussetzung steht jetzt als Wiedergabe des Bescheids („nur die Heimbeihilfe in Betracht käme“). Außerdem „vor der Novelle BGBl. Nr. 640/1994“ gestrichen (Hinweis unter „Geprüft ohne Fund“); es bleibt die Fassung, die die Entscheidung selbst nennt. |
| 9 | Geändert: Satz zur Wiedereinsetzung wörtlich ergänzt, als Verfahrensfrage nicht modelliert. |
| 10 | Geändert: Befund zum Antrag im Jänner nennt, dass W129 2345433-1 die Frage offenlässt. |
| 11 | Geändert: Annahme 3 als eigene Lesart gekennzeichnet, mit dem Hinweis, dass es zur Novelle BGBl. I 54/1999 nach W203 2309164-1 keine Materialien gibt. |
