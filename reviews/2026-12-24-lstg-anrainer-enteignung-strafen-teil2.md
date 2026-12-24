# Review: Straßengesetze Steiermark und Tirol, Anrainer, Enteignung, Strafen (Teil 2)

Gegenstand: `StmkStrG/{Anrainer,Enteignung,Strafen}.lean` (§§ 25, 25a, 26, 52, 56), `TirStrG/{Anrainer,Enteignung,Strafen}.lean`
(§§ 50, 51, 73, 74, 76), die zugehörigen Fragen in `Fragen/StrassenNachtrag.lean` und drei Zeilen des Prüfblatts.

Vorgehen: zuerst nur Normtexte und Signaturen (eigene Antworten und Grenztage), dann Vergleich mit dem Modell; Rechtsprechung
und frühere Fassungen gegen die gespeicherten RIS-Seiten. `tools/zitate.py` über die sechs Module: ohne Beanstandung. Einzelne
Ergebnisse mit `#eval` nachgerechnet. Keine neue RIS-Abfrage.

Ergebnis: kein Fund der Klasse 1, fünf der Klasse 2, drei der Klasse 3, drei der Klasse 4.

## Klasse 2: fehlende Voraussetzung oder Ausnahme

### 1. § 25 Abs 8: Wenderaum wird nur innerhalb von 4 m geprüft

* Datei: `AustrianLawLean/StmkStrG/Anrainer.lean`, `pfluegen` (Z. 90).
* Code: `400 < abstandCm` ergibt `.zulaessig`, bevor Winkel und Wenderaum betrachtet werden.
  `pfluegen ⟨2025,1,1⟩ 500 false false true .nein = some .zulaessig`.
* Text: Satz 2 knüpft an das Pflügen „im Winkel zur Straße“ an und verlangt genügenden Raum „zwischen der Straßengrenze und
  dem Bruchfeld“. Er nennt die 4 m nicht. Wer in 5 m Abstand im Winkel pflügt und dort mit Gespann und Pflug nicht wenden kann,
  wird nach dieser Lesart von Satz 2 erfasst.
* Vorschlag: Ob Satz 2 nur eine Ausnahme von Satz 1 ist oder auch außerhalb der 4 m gilt, als offene Lesart führen (außerhalb
  von 400 cm, nicht gleichlaufend, ohne Bewilligung und `wenderaum = .nein`: `.offen`), samt Beispiel.

### 2. § 26 Abs 3 und 4: Die Entscheidung nach § 27 Abs 1 fehlt

* Datei: `StmkStrG/Anrainer.lean`, `raeumungZulaessig` (Z. 116), `heckeZuAendern` (Z. 136); `Fragen/StrassenNachtrag.lean`,
  `frage_stmk_hecke`.
* Text: Über „die Notwendigkeit und den Umfang der nach § 26 in Betracht kommenden Maßnahmen“ entscheidet nach § 27 Abs 1 die
  Landesregierung bzw. die Gemeinde (bei Abs 3 nach Anhörung der Bezirksforstinspektion). Abs 3 verlangt außerdem ein Verlangen
  der Straßenverwaltung und eine „den Erfordernissen des Verkehrs und der Erhaltung der Straße im Einzelfall“ entsprechende
  Entfernung.
* Code: `raeumungZulaessig false false e = true` für jedes `e ≤ 600`, ohne Verlangen, Erforderlichkeit oder Entscheidung. Der
  Docstring fragt „Darf die Räumung in dieser Entfernung verlangt werden?“; geprüft ist nur der Deckel und der Waldtyp. § 27 steht
  nur unter „Nicht modelliert“, als betreffe er bloß Entscheidung und Entschädigung.
* Vorschlag: Erforderlichkeit als `Wertung` aufnehmen (oder die Funktion in „innerhalb des Deckels“ umbenennen und den Docstring
  anpassen), § 27 Abs 1 im Kopf und bei der Frage nennen. Im Prüfblatt die Zeile zu § 27 berichtigen (siehe unten).

### 3. § 56: verschuldenslose, erhebliche Beschädigung gilt als strafbar

* Datei: `StmkStrG/Strafen.lean`, `strafbarkeit` (Z. 78).
* Text: § 55 verbietet nur die „vorsätzliche oder durch Mangel pflichtgemäßer Aufmerksamkeit verursachte Beschädigung“. § 56
  Abs 2 schränkt das weiter ein.
* Code: `strafbarkeit ⟨2025,1,1⟩ 55 false .ja = some (.strafbar rahmen)`. `vorsaetzlich = false` umfasst auch den schuldlosen
  Unfall. „Verschulden … nicht modelliert“ reicht nicht, weil die Sorgfaltswidrigkeit hier Tatbestandsmerkmal des § 55 ist.
* Vorschlag: für `p = 55` eine Eingabe zur Sorgfaltswidrigkeit (`Wertung`), mit Beispiel „erheblich, aber schuldlos“.

### 4. § 51 Abs 3 Tirol: „nach Abs. 1 angezeigt“ ist auf ein `Bool` verkürzt

* Datei: `TirStrG/Anrainer.lean`, `fortsetzungUntersagen` (Z. 90).
* Text: Untersagt wird, wenn die Arbeiten durchgeführt werden, „ohne daß sie nach Abs. 1 angezeigt wurden“. Abs 1 verlangt
  Schriftform und mindestens zwei Wochen Vorlauf.
* Code: `angezeigt : Bool` ohne Erläuterung; der Docstring sagt nur „nicht angezeigt wurden“. Wer eine mündliche oder verspätete
  Anzeige als `true` eingibt, erhält `.nein` (keine Untersagung). Ob eine solche Anzeige genügt, ist eine offene Lesart und darf
  nicht still entschieden werden. Die Verbindung zu `anzeigeRechtzeitig` fehlt.
* Vorschlag: getrennte Angaben „angezeigt“ und „form- und fristgerecht“, bei „angezeigt, aber nicht nach Abs 1“ `offen`; Beispiel
  dazu.

### 5. § 73 Abs 5: Schweigen wird zu „nein“

* Datei: `TirStrG/Enteignung.lean`, `enteignerTraegtVerfahrenskosten` (Z. 97) und das Beispiel `… false = false` (Z. 154).
* Text: „Wird dem Antrag auf Rückübereignung stattgegeben, so hat der Enteigner die Verfahrenskosten zu tragen.“ Für Abweisung
  oder Zurückweisung sagt § 73 nichts.
* Code: `false`, also „der Enteigner trägt sie nicht“ (Umkehrschluss).
* Vorschlag: `Option Bool` (`none` ohne Stattgabe) oder eine `Wertung` mit `.offen`.

## Klasse 3: Doc-Texte und Satznamen sagen mehr als belegt

### 6. „Freier Tag“ bei der Anzeigefrist trifft den Samstag nicht

* Datei: `TirStrG/Anrainer.lean`, Befund (Z. 31) und Docstring von `anzeigeRechtzeitig` (Z. 72).
* Behauptet: Fällt der letzte Tag auf einen freien Tag, ist offen, ob die Anzeige schon am Werktag davor vorliegen muss.
* Tatsächlich: `vorangehenderWerktag` zählt den Samstag (auch Karfreitag und 24. 12.) als Werktag.
  `anzeigeRechtzeitig {} true ⟨2025,6,14⟩ ⟨2025,6,28⟩ = some .ja`, obwohl der 14. 6. 2025 ein Samstag ist. Offen ist es nur bei
  Sonntag oder anerkanntem Feiertag.
* Vorschlag: „Sonntag oder Feiertag (der Samstag zählt als Werktag)“; ein Samstagsbeispiel ergänzen.

### 7. „mit ihr nicht“ ist nur für die Bewilligung bewiesen

* Datei: `TirStrG/Anrainer.lean`, `ohne_bewilligung_und_anzeige` (Z. 111) und Befund (Z. 32).
* Docstring: „Ohne Bewilligung bzw. Anzeige … wird die Fortsetzung untersagt; mit ihr nicht.“ Der zweite Teil des Satzes lautet
  nur `fortsetzungUntersagen true true true false w = .nein` (Bewilligungsfall). Der Fall „bewilligungsfrei und angezeigt“ fehlt.
* Der Befund sagt außerdem „kann … untersagt werden“; § 51 Abs 3 sagt „hat … zu untersagen“. „Ohne Bewilligung und ohne Anzeige“
  liest sich als kumulativ; je nach Arbeit zählt nur das eine oder das andere.
* Vorschlag: dritte Konjunktion `fortsetzungUntersagen true false b true w = .nein`; Befund umformulieren.

### 8. „Ebenso“ für einen Rechtssatz mit anderem Inhalt

* Datei: `StmkStrG/Strafen.lean`, Rechtsprechung (Z. 18).
* 1376/77 (X02) sagt: Fehlt ein Merkmal wie die Öffentlichkeit, ist das Strafverfahren einzustellen. Ra 2014/06/0010 sagt
  dagegen, dass der Verlauf über private Grundstücke der Qualifikation als öffentlicher Weg nicht entgegensteht und es auf die
  Ersitzungsvoraussetzungen nicht ankommt. Von der Einstellung sagt der Rechtssatz nichts.
* Vorschlag: „Zum Begriff der Öffentlichkeit VwGH Ra 2014/06/0010 (…)“ mit dessen Aussage.

## Klasse 4: Prosa

9. `TirStrG/Enteignung.lean`: Z. 111 nennt `abgewiesenOderZurueckgezogen`; der Parameter heißt
   `abgewiesenOderZurueckgewiesen`. Z. 20 hat „…X01, :“ (überzähliges Komma).
10. `Fragen/StrassenNachtrag.lean`: `frage_tir_pauschale` nennt „weder abgewiesen noch … zurückgezogen“ und lässt
    „zurückgewiesen“ und die teilweise Abweisung („soweit“) weg. `frage_tir_anzeige` nennt nicht die Annahme, dass keine
    straßenpolizeiliche Bewilligung nötig ist (sonst gibt es keine Anzeigepflicht), und nicht den Adressaten (Straßenverwalter).
11. Je eine `Wertung` für zwei Merkmale: `ausnahmeAnspruch` (`StmkStrG/Enteignung.lean`, Z. 69: „erheblich erschweren oder
    wesentlich verteuern“) und `widerspruch` in `anschlussZustimmungZuErteilen` (künftige Verkehrsentwicklung und § 16). Die
    Kernlogik-Regel verlangt eine Wertung je Merkmal.

## Ohne Befund geprüft

* Geltungsbeginn und Fassungsgeschichte (§§ 25, 25a, 26, 52, 56 Stmk; §§ 50, 51, 73, 74, 76 Tir) stimmen mit den gespeicherten
  Seiten überein; die Aussagen zu den älteren Fassungen der §§ 56 Stmk und 76 Tir ebenfalls.
* Grenzwerte: 400 cm, 600/300 cm, Hecke 200/100 cm, 500 cm Tirol, 14 Tage (auch 29. 2. 2024), Pauschale 1,5 vH mit 500 und
  7 500 Euro, 720 Euro, 2 180 Euro und 6 Wochen, zwei plus zwei Jahre.
* § 73 Abs 1: Zweijahresfrist, Zehnjahresgrenze, Ende am Wochenende als `offen`.
* Die wörtlich angeführten Rechtssätze zu 2001/06/0051 und 1376/77 stimmen.

## Prüfblatt: drei „no effect“-Zeilen und eine Rechtsprechungsabfrage

* **Stmk § 27** („decision and compensation; listed as not modelled“): **nicht zutreffend.** Abs 1 bestimmt, wer über
  Notwendigkeit und Umfang der Maßnahmen nach § 26 entscheidet; das berührt `raeumungZulaessig` und `heckeZuAendern` (Fund 2).
* **Stmk § 16a** (Teil der Zeile §§ 14 bis 16a, „road keeper duties“): zutreffend; Pflichten bei Planung und Bau, Einlösung nur
  mit Zustimmung.
* **Tir §§ 53 und 54** („tolerance duties“): zutreffend; Duldung und Vergütung, keine Wirkung auf §§ 50, 51, 76.
* **Abfrage `LStG Tir §50` und `LStVwG Stmk 1964 §56`** (gespeicherte Trefferlisten neu ausgezählt): 47 bzw. 6 Treffer, wie
  angegeben. Bei § 50 Tir sind die sechs jüngsten Rechtssätze gelesen; alle sechs betreffen das Gesetz von 1951. Über die übrigen 41 ist damit nichts festgestellt; die Modulzeile „Zu den modellierten
  §§ 50 und 51 ist kein Rechtssatz gefunden“ ist in diesem Rahmen zu lesen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | behoben: jenseits von 4 m beim erzwungenen Winkelpflügen ohne Wenderaum `offen` |
| 2 | behoben: § 27 Abs 1 in Doku und „Nicht modelliert“; Funktion in `raeumungDeckelEingehalten` umbenannt |
| 3 | behoben: `strafbarkeit` verlangt Vorsatz oder mangelnde Aufmerksamkeit |
| 4 | behoben: Parameter `ordnungsgemaessAngezeigt` mit Doku (schriftlich und rechtzeitig) |
| 5 | behoben: `Option Bool`, bei anderen Ausgängen `none` |
| 6 | behoben: Sonntag oder Feiertag statt freier Tag |
| 7 | behoben: Satz deckt beide Fälle, Befund sagt „ist zu untersagen“ |
| 8 | behoben: Satz zu Ra 2014/06/0010 berichtigt |
| 9 | behoben |
| 10 | behoben: beide Fragen ergänzt |
| 11 | behoben: je eine Wertung pro Merkmal |
