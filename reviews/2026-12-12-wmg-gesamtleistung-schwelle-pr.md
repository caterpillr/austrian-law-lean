# Semantisches Review vom 12. Dezember 2026: WMG, Fünf-Euro-Schwelle, Mietbeihilfe und Gesamtleistung (Branch-Stand)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Abschnitte 2 und 3, Meldekriterien, Berichtsformat), `AGENTS.md` Abschnitt 3 (Wertungen, Schnittstelle, Wortlauttreue,
Spannungen, Literatur ausgenommen) und `PAKET.md` „Häufige Fehler“. Den früheren Bericht zu diesem Paket habe ich erst gelesen,
nachdem meine eigenen Funde feststanden (Abschnitt „Frühere Erledigung“).

## Gegenstand

* `AustrianLawLean/WMG/Gesamtleistung.lean` (neues Modul, Kopf, alle Definitionen, Sätze und Beispiele, Spannung)
* `AustrianLawLean/WMG/Anrechnung.lean`, `AustrianLawLean/WMG/Mietbeihilfe.lean`, `AustrianLawLean/WMG/Mindeststandards.lean`
  (nur die geänderten Zeilen: Dokumentation, keine Definition und kein Satz geändert)
* `AustrianLawLean/Fragen/Sozialhilfe.lean` (drei neue Fragen am Ende, `frage_wien_unter_fuenf_euro`,
  `frage_wien_mietbeihilfe_weg`, `frage_wien_mietbeihilfe_offen`)
* Zusätzlich gelesen, weil die WMG-Prosa dort wiederkehrt: `site/befunde.md` (Absatz „Fünf Euro mehr Einkommen …“) und
  `stand.json` (Eintrag `LWI40004561`).
* Nicht geprüft: die FLAG-Dateien des Branches (anderer Reviewer).

## Werkzeuge und Quellen

* **Diff und Dateien gelesen:** Gesamtleistung.lean vollständig (alle Definitionen, Sätze, Beispiele und Docstrings), die
  Änderungen in Anrechnung, Mietbeihilfe, Mindeststandards und Sozialhilfe-Fragen Zeile für Zeile, dazu
  `Grundlagen/WertungSchnittstelle.lean` (`Verfeinerbar`, `Monoton`, `Exakt`) und `Grundlagen/Wertung.lean` (Typ `Wertung`,
  Ordnung `Verfeinert`).
* **Zahlen von Hand nachgerechnet:** Mindeststandard alleinstehend 2026 (122989), Grundbetrag 25 % (30747), Obergrenze
  alleinstehend (66778) und Paar (89931), Mietbeihilfe 36031 und 29253, Vermögensfreibetrag 737934 gegen WMG-VO 2026 Art. 1
  § 1 bis 3 (Wortlaut über das RIS gelesen, siehe unten). Alle Beträge im Lean und in den Docstrings stimmen. Die Schwelle
  „ab einem errechneten Mindestbetrag von fünf Euro“ ist inklusive (`500 ≤ …`), die Ränder 4,99 und 5,00 Euro sind beidseitig
  belegt (`leistung_gdw`, `frage_wien_unter_fuenf_euro`, `example` an den Rändern des Fensters). Richtungen und Rundung der
  Sätze gegen Zahlenbeispiele in beide Richtungen geprüft (`gesamt_sinkt_hoechstens`, `gesamt_sinkt_scharf`,
  `gesamt_sinkt_gdw`, `gesamt_mit_mietbeihilfe_sinkt_hoechstens` mit dem Beispiel an der Schranke).
* **RIS, Gesetz (über `tools/ris.py`):** WMG § 4 (`LWI40012397`) und § 9 (`LWI40017912`), geltende Fassung am 12. 12. 2026. Die
  wörtlichen Zitate im Kopf (§ 4 Abs 2, § 9 Abs 1 und 2) stimmen mit dem RIS-Text überein. Frühere Fassung § 9 mit Stichtag
  1. 1. 2016 (`LWI40004561`): der Abs 2 ist dort die Berechnungsregel ohne Satz zur Anspruchsberechtigung; das Zitat „bei durch
  unbedenkliche Urkunden nachgewiesenen tatsächlich höheren Kosten …“ stimmt wörtlich. Nicht nachgeprüft: die Stichtage 1. 10.
  2015 für `LWI40004561`, die Stichtage von `LWI40012416` und `LWI40016851` (1. 6. 2024).
* **RIS, Rechtsprechung (über `tools/ris.py`):** Volltexte LVwG Wien VGW-141/086/2746/2026 (3. 4. 2026; Normen „MSG Wr 2010 §21“),
  VGW-141/002/11919/2015 (27. 1. 2016; Rechtssatz zu § 9 Abs 2 Z 2), VGW-141/081/13582/2024 (19. 12. 2024). Trefferlisten:
  LVwG „WMG §9“ (82 Treffer, zehn gezeigt), VwGH „MSG Wr 2010 §9“ (2 Rechtssätze: Ra 2021/10/0039, Ra 2018/10/0059), VwGH zum
  wörtlichen Satz des § 9 Abs 2 (0), VfGH „MSG Wr 2010 §9“ (0).
* **Statutszitate-Werkzeug:** `tools/zitate.py` auf Gesamtleistung.lean, siehe Klasse 4, Fund 4.4.
* **Nicht gebaut, nicht ausgeführt:** Ich habe kein `lake`-Kommando gestartet und keine Testdatei übersetzt. Alle Aussagen über
  Beweise beruhen auf dem Lesen des Quelltextes und auf dem Nachrechnen der `decide`-Beispiele von Hand; die Beweise selbst
  habe ich nicht neu übersetzt.

## Gesamturteil: Mathematik sauber, zwei Prosa-Überziehungen, kleine Form

* **Mathematik:** Keine verdrehte Ungleichung, keine Rundungsfalle, keine `Nat`-Falle schlägt durch. Die Sätze
  `leistung_gdw`, `gesamt_eq`, `gesamt_sinkt_hoechstens`, `gesamt_sinkt_scharf`, `gesamt_sinkt_gdw`, `offen_gdw`,
  `gesamt_mit_mietbeihilfe_sinkt_hoechstens` sagen in Worten genau das, was ihre Docstrings sagen.
* **Offen-Ausgang:** `summeZaehlt : Wertung` ohne Voreinstellung, Tatfrage (Summe unter fünf Euro, Mindeststandard erreicht,
  Leistung allein mindestens fünf Euro) vor der Wertung entschieden, eigener Offen-Ausgang `Ergebnis.offen`, `Ergebnis.betrag`
  liefert dort `none`. `Verfeinerbar`-Instanz, `ergebnis_monoton` und `ergebnis_exakt` entsprechen den Definitionen in
  `WertungSchnittstelle` (beide Beweise prüfen den Fall `w = offen` richtig; `ergebnis_exakt` nimmt `ja` und `nein` als Zeugen,
  die verschieden und entschieden ausgehen).
* **Quellenlage:** Kein Höchstgericht hat den Fall des Modells entschieden (VwGH und VfGH geprüft). Die beiden LVwG-Entscheidungen
  sagen, was der Kopf sagt, siehe „Rechtsprechung“. Der Befund „Fünf Euro mehr können die ganze Mietbeihilfe kosten“ ruht auf
  dem Wortlaut des § 9 Abs 2 und auf der LVwG-Entscheidung vom 3. 4. 2026, die ein Einkommen deutlich über dem Mindeststandard
  betrifft; der Gleichstand ist eine Anwendung. Das sagt der Kopf richtig, nicht aber alle Docstrings und nicht das Befundsatz
  in `site/befunde.md` (Klasse 3, Fund 3.1).
* **Prosa:** Zwei Stellen sagen mehr, als die Quelle oder der Satz trägt (Klasse 3). Einige Befund-Labels beschreiben bloße
  Entfaltungen der ersten Zeile von `ergebnis` (Klasse 4).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 4.

## Rechtsprechung: geprüft

* **VGW-141/086/2746/2026 (3. 4. 2026):** Der Satz „Da das Einkommen den Richtsatz übersteigt, steht dem BF für Juli 2025 keine
  Leistung zur Deckung des Lebensunterhalts und Wohnbedarfs zu. Dementsprechend besteht auch kein Anspruch auf Mietbeihilfe (§ 9
  Abs. 2 WMG).“ steht wörtlich im Text. Der Fall: Rückforderung nach § 21 WMG für Juli 2025, Richtsatz 1 209,01 Euro, Einkommen
  991,02 und 1 248,65 Euro (zusammen weit über dem Richtsatz). Das Gericht beweist also die Wertung nur für ein Einkommen deutlich
  über dem Mindeststandard; der Gleichstand fällt nicht darunter. Der Kopf sagt das richtig; Mitte ist nur die Rückforderung.
* **VGW-141/002/11919/2015 (27. 1. 2016), Fassung `LWI40004561`:** Die Zitate „die zuletzt … zuerkannte Leistung mit 30.9.2015
  eingestellt“, „eine Invaliditätspension samt Ausgleichszulage in Höhe des Ausgleichszulagenrichtsatzes (= Mindeststandard)“ und
  „dass die für 1.10.2015 bis 30.11.2017 zuerkannte Mietbeihilfe monatlich (statt EUR 42,94) EUR 197,63 beträgt“ stehen wörtlich
  im Text. Die Entscheidung zeigt damit eine Mietbeihilfe ohne Leistung für den Lebensunterhalt unter der alten Fassung; ihr
  Gegenstand war die Teilung der Obergrenze wegen einer 24-Stunden-Pflegekraft. Die Spannung im Modul ist belegt.
* **VGW-141/081/13582/2024 (19. 12. 2024):** „idF. LGBl. Nr. 16/2024“ steht wörtlich im Text, und die Fassung des § 9 Abs 2
  mit dem Satz „… die eine Leistung nach § 8 Abs. 1 erhalten, anspruchsberechtigt“ ist dort zitiert. Die Nummer selbst ist also
  bekannt, das Landesgesetzblatt bleibt ungelesen (der Kopf sagt das).
* **Höchstgerichte:** VwGH „MSG Wr 2010 §9“ enthält nur die beiden Rechtssätze zu Ersparnissen aus Renten und zur Teilung des
  Ausgangswerts der früheren Fassung. Der wörtliche Satz „Anspruchsberechtigt sind Bedarfsgemeinschaften, die eine Leistung nach
  § 8 Abs. 1 erhalten“ hat im VwGH null Treffer, VfGH null zu „MSG Wr 2010 §9“. Die Angabe „ein Höchstgericht hat das nicht
  entschieden“ ist belegt.

## Klasse 1: Verdrehte Ungleichungen, falsche Rundung

Keine.

## Klasse 2: Sachliche Widersprüche

Keine.

## Klasse 3: Überzogene Behauptungen, versteckte Hypothesen

### 3.1 „Nach jeder Lesart“ beim Sprung und ein Befund ohne den Vorbehalt für den Gleichstand

* **Datei und Deklaration:** `AustrianLawLean/WMG/Gesamtleistung.lean`, Docstring und Satz `sprung_mietbeihilfe` (Befund „Fünf Euro
  mehr Einkommen können die ganze Mietbeihilfe kosten“; Docstring: „… beim Einkommen `ms` nichts, nach jeder Lesart.“). Zusätzlich
  Kopf, Punkt „Fünf Euro mehr Einkommen können die ganze Mietbeihilfe kosten“ (dort richtig mit „nach dem Wortlaut“ und dem
  Gleichstand als Anwendung). Ferner `site/befunde.md`, Absatz „Fünf Euro mehr Einkommen können die Wiener Mietbeihilfe kosten.“
  („… bei 1 229,89 Euro nichts …“; der Gleichstand fehlt dort, das LVwG-Zitat sagt richtig „über dem Mindeststandard“). Ferner
  `Fragen/Sozialhilfe.lean`, `frage_wien_mietbeihilfe_weg`, Antwort „Ja, im Modell“: sie hat den Vorbehalt, dass das LVwG über
  ein Einkommen über dem Mindeststandard entschied, aber nicht, dass der Gleichstand (die gefragte Konstellation) eine Anwendung
  ist.
* **Befund:** Die Aussage „nach jeder Lesart“ ist für den Fall `e = ms` falsch. Der Lean-Satz ist zwar über alle `w : Wertung`
  bewiesen (`w` taucht im ersten Zweig nicht auf). Die Null bei `e = ms` kommt aber aus dem ersten Zweig von `ergebnis`
  (`ms ≤ e → keineLeistung`), also aus der Lesart des § 9 Abs 2, nicht aus einer Wertung. Die alte Fassung des § 9 gab Mietbeihilfe
  ohne Leistung für den Lebensunterhalt (VGW-141/002/11919/2015, Einkommen gleich Ausgleichszulagenrichtsatz). Nach dieser Lesart
  gibt es beim Gleichstand die volle Mietbeihilfe, und der Sprung entfällt. Der Kopf (Annahme 2 und „Anwendung“) und der Docstring
  von `ueber_mindeststandard_nichts` sagen das richtig; nur `sprung_mietbeihilfe` und der Befund in `site/befunde.md` widersprechen dem.
  Dasselbe „nach jeder Lesart“ steht auch im Befund `wie_bisher` für den Fall `e + 500 ≤ ms` (dort stimmt die Aussage, weil die
  Leistung bei ihr nicht vom ersten Zweig abhängt) und im Docstring `ohne_mietbeihilfe_wie_monatsleistung`-Beispiel (stimmt).
* **Gegenbeispiel:** Unter der Lesart der alten Fassung (Mietbeihilfe unabhängig von der Leistung nach § 8 Abs 1) ist bei
  `ms = 122989`, `e = 122989`, `mb = 36031` das Ergebnis `leistung 0 36031` (betrag 36031), nicht `keineLeistung`. Das Modell
  kann diese Lesart heute nicht ausdrücken; deshalb muss der Satz den Gleichstand als Lesart ausweisen.
* **Vorschlag:** In `sprung_mietbeihilfe` den Zusatz „nach jeder Lesart“ streichen und ersetzen durch: „beim Einkommen `ms` nichts
  (Wortlaut des § 9 Abs 2; eine Anwendung der LVwG-Entscheidung vom 3. 4. 2026, die über den Gleichstand nichts sagt)“. Im Befund
  des Kopfes und in `site/befunde.md` nach „bei 1 229,89 Euro nichts“ anfügen: „(Anwendung des Wortlauts; das LVwG Wien hat das für
  ein Einkommen über dem Mindeststandard entschieden)“. In `frage_wien_mietbeihilfe_weg` in der Antwort ergänzen: „Die Entscheidung
  betraf ein Einkommen über dem Mindeststandard; bei genau gleichem Einkommen ist das Ergebnis eine Anwendung des Wortlauts.“
  Ein Satz, der die Konstellation `e = ms` mit der alten Fassung vergleicht (`LWI40004561`), würde den Gegensatz festhalten.

### 3.2 Kopf: „allgemein“ ohne die Hypothesen des Satzes

* **Datei und Deklaration:** `AustrianLawLean/WMG/Gesamtleistung.lean`, Kopf, Befund „Fünf Euro mehr Einkommen …“ (letzter Satz:
  „allgemein sinkt das Gesamteinkommen nie um mehr als die Mietbeihilfe und 4,99 Euro (`gesamt_mit_mietbeihilfe_sinkt_hoechstens`)“);
  Satz `gesamt_mit_mietbeihilfe_sinkt_hoechstens`.
* **Befund:** Der Satz gilt nur mit `w ≠ .offen` (Hypothese `hw`) und nur, wenn die Mietbeihilfe `mb` bei allen betrachteten
  Einkommen gleich ist (ein gemeinsamer Parameter `mb`). Der Docstring des Satzes sagt die erste Hypothese („Mit entschiedener
  Wertung“); der Kopf sagt sie nicht. Die zweite Hypothese ist die Lesart, dass die Mietbeihilfe nicht vom Einkommen abhängt
  (Annahme 2 des Kopfes), und wird im Satz nicht sichtbar. Das Ergebnis selbst ist richtig; die Prosa dehnt es aus.
* **Gegenbeispiel zur Lesart ohne Hypothese:** Mit `w = .offen` im Fenster unter fünf Euro (`fenster_beispiel`) ist
  `Ergebnis.betrag` `none`; der Satz trifft dort keine Aussage. Der Kopf ohne den Zusatz suggeriert aber eine Aussage für alle
  Wertungen.
* **Vorschlag:** Im Kopf „bei entschiedener Wertung und gleicher Mietbeihilfe (Annahme 2) sinkt das Gesamteinkommen …“ schreiben.

## Klasse 4: Form und Hinweise

### 4.1 Befund-Label für bloße Entfaltungen der ersten Zeile von `ergebnis`

* **Datei und Deklaration:** `AustrianLawLean/WMG/Gesamtleistung.lean`: `ueber_mindeststandard_nichts` (Beweis `simp [ergebnis, h]`),
  `ohne_mietbeihilfe_wie_monatsleistung` (Beweis durch Entfalten von `ergebnis` und `monatsleistung`), `sprung_mietbeihilfe`
  (Beweis `simp [ergebnis, Ergebnis.betrag, h1, h2, h3]`, der erste Zweig genügt für die Null).
* **Befund:** Diese Sätze folgen unmittelbar aus den Definitionen; der Sprung wäre bei einer anderen Reihenfolge der Zweige nicht
  da. SKILL, Abschnitt 2, verlangt dafür den Vermerk „ausgewiesen“ oder eine Erklärung, dass die Aussage die Modellentscheidung
  selbst ist. Gerade bei `ueber_mindeststandard_nichts` und `sprung_mietbeihilfe` ist das die Lesart, nicht ein Befund über das
  Recht.
* **Vorschlag:** Im Docstring „ausgewiesen: folgt aus dem ersten Zweig von `ergebnis`; die Aussage ist die Lesart des § 9 Abs 2“
  ergänzen (für `wie_bisher` und `ohne_mietbeihilfe_wie_monatsleistung` entsprechend, dort mit dem Hinweis, dass es sich um eine
  Konsistenzprüfung der Zusammensetzung handelt).

### 4.2 Silent Defaults im neuen Befund `anspruch_ohne_mietbeihilfe`

* **Datei und Deklaration:** `AustrianLawLean/WMG/Gesamtleistung.lean`, `anspruch_ohne_mietbeihilfe` (`anspruch {} (vo2026 .alleinstehend) 122600 1 0`).
* **Befund:** `Voraussetzungen` in `WMG/Anrechnung.lean` setzt alle vier Felder auf `:= true` (`personenkreis`,
  `lebensmittelpunktWien`, `bedarfUngedeckt`, `antragUndMitwirkung`). Die Struktur ist älter und bleibt so; die neue Aussage in
  einem neuen Modul stützt sich aber auf die stillen Voreinstellungen, obwohl die Vorgabe (AGENTS, Abschnitt 3.2) Tatsachen als
  Pflichtfelder verlangt und Voreinstellungen nur in ausdrücklichen `muster` stehen. Der Beweis selbst ist richtig.
* **Vorschlag:** Die vier Tatsachen ausschreiben (`{ personenkreis := true, lebensmittelpunktWien := true,
  bedarfUngedeckt := true, antragUndMitwirkung := true }`) oder eine `muster`-Definition einführen.

### 4.3 Konstruktor `keineLeistung` deckt den Fall `nein` nicht ab

* **Datei und Deklaration:** `AustrianLawLean/WMG/Gesamtleistung.lean`, `inductive Ergebnis`, Docstring des Konstruktors
  `keineLeistung`: „Kein Anspruch: der errechnete Betrag liegt unter fünf Euro (§ 4 Abs 2), oder das Einkommen erreicht den
  Mindeststandard …“.
* **Befund:** Die Wertung `nein` in der Schwelle (Leistung nach § 8 Abs 1 allein muss fünf Euro erreichen) liefert ebenfalls
  `keineLeistung`, obwohl der Summenbetrag fünf Euro erreicht. Dieser Fall steht im Docstring der Funktion `ergebnis` (Punkt 4),
  nicht beim Konstruktor. Wer nur den Typ liest, sieht die Mehrdeutigkeit nicht.
* **Vorschlag:** Im Konstruktor ergänzen: „oder die Leistung nach § 8 Abs 1 allein unter fünf Euro bleibt und die Wertung
  `summeZaehlt` mit `nein` entscheidet (`ergebnis`, Punkt 4)“.

### 4.4 `tools/zitate.py` meldet sechs Entscheidungszitate als nicht gefunden

* **Datei:** `AustrianLawLean/WMG/Gesamtleistung.lean`, Zeilen 45, 52, 55, 56, 69, 70 (Zitate aus den LVwG-Entscheidungen).
* **Befund:** Das Werkzeug prüft nur Normtexte (AGENTS, Abschnitt „Notizen“). Ich habe die sechs Zitate von Hand gegen die
  Volltexte geprüft: alle wörtlich, mit „[…]“ an den markierten Stellen. Das Modul braucht keine Änderung. Für künftige Pakete ist
  der Fehlalarm ein Argument, Entscheidungszitate im Werkzeug zu ergänzen.
* **Vorschlag:** Keine Änderung am Modul; das Werkzeug um Entscheidungstexte erweitern (eigene Notiz in AGENTS).

## Was richtig ist (Stichproben gegen häufige Fehler)

* **Schwelle inklusiv:** „ab einem errechneten Mindestbetrag von fünf Euro“ ist `e + 500 ≤ ms` (`leistung_gdw`). Der letzte Betrag mit
  Leistung ist `ms - 500`, der erste ohne `ms - 499` (Beispiel 2026 mit 122489 und 122490).
* **Richtung der Summenschwelle:** `ms - e + mb < 500` ist „Summe unter fünf Euro“, also `keineLeistung` (Befund 3 von `ergebnis`);
  `500 ≤ ms - e + mb` mit `e < ms < e + 500` ist offen (`offen_gdw`). Geprüft an 296,42 Euro (offen, `ja` gibt 296,42, `nein` 0)
  und an den Rändern 4,98 und 4,99 Euro Mietbeihilfe (`example` an den Rändern).
* **Gesamteinkommen:** `gesamt_sinkt_hoechstens` (Abstand höchstens 4,99 Euro), `gesamt_sinkt_scharf` (4,99 Euro erreicht),
  `gesamt_sinkt_gdw` (rechte Seite ist genau „vorher Leistung, nachher keine, Einkommen noch unter dem Mindeststandard“).
* **Mietbeihilfe 2026:** Restmiete 700 Euro gegen Obergrenze 667,78 Euro und Grundbetrag 307,47 Euro ergibt 360,31 Euro (`36031`).
  Restmiete 600 Euro ergibt 292,53 Euro (`29253`). Beides mit § 9 Abs 3 Z 2 und Z 3 und mit WMG-VO 2026 Art. 1 § 2 Abs 1 Z 1
  und Abs 4 (Obergrenze enthält den Grundbetrag). Die Mietbeihilfe mit Obergrenze ist nicht die Obergrenze selbst.
* **Fragen:** Alle drei beginnen mit „Nein“, „Ja, im Modell“ bzw. „Offen“, nennen ihre Annahmen (alleinstehend, 2026, Restmiete,
  Mietbeihilfe). Frage 1 ist mit Frage 3 verträglich (unter fünf Euro ohne Mietbeihilfe nichts; mit Mietbeihilfe 292,53 Euro offen).
* **Anrechnung und Mindeststandards:** Die geänderten Docstrings sagen nun „ohne Mietbeihilfe“ und verweisen auf
  `WMG.Gesamtleistung.offen_gdw` bzw. `fenster_beispiel`; die Definitionen sind unverändert.

## Frühere Erledigung (Review vom 11. 12. 2026) geprüft

| Fund | Stand im Branch | Urteil |
|---|---|---|
| 3.1 (Gleichstand als „Lesart des LVwG Wien 2026“) | Kopf, Docstring `ergebnis` (Punkt 1), `ueber_mindeststandard_nichts` und Spannung sagen „Anwendung“ und nennen die Entscheidung über ein Einkommen über dem Mindeststandard. Der Satz `sprung_mietbeihilfe` (Docstring „nach jeder Lesart“) und `site/befunde.md` sind nicht umgestellt. | Teilweise; Rest als Fund 3.1 hier. |
| 3.2 (Mindeststandards ohne Mietbeihilfe-Vorbehalt) | Befund und Beispiel in `WMG/Mindeststandards.lean` mit Vorbehalt; `Anrechnung.Ausgang.keineLeistung` mit „gerechnet ohne Mietbeihilfe“. | Hält. |
| 4.1 (Titel der Spannung) | „Seit der Novelle setzt die Mietbeihilfe eine Leistung nach § 8 Abs 1 voraus; vorher wurde sie auch ohne sie zuerkannt“. | Hält. |
| 4.2 (Fassung von 2016) | Kopf nennt `LWI40004561`, `stand.json` führt sie; die Abfrage mit Stichtag 2016-01-01 bestätigt den Abs 2 ohne Satz zur Anspruchsberechtigung. | Hält (Stichtag 1. 10. 2015 nicht nachgeprüft). |
| 4.3 (LGBl. Nr. 16/2024) | Nur als Angabe des LVwG; das Landesgesetzblatt als nicht gelesen vermerkt. Die Abfrage des LVwG-Volltextes bestätigt die Angabe. | Hält. |
| 4.4 (Suchumfang beim LVwG) | Trefferzahlen und die Verschlagwortung unter „MSG Wr 2010 §21“ stehen im Kopf. | Hält. |
| 4.5 (Summenschwelle beidseitig) | `example` an den Rändern (4,98/4,99/5,00 Euro, 122988/122989). | Hält. |
| 4.6 („Mietbeihilfe an der Obergrenze“) | Kopf: „mit einer Restmiete über der Obergrenze (Mietbeihilfe 360,31 Euro)“. | Hält. |
| 4.7 (Vermerk in `Mietbeihilfe.lean`) | Vermerk nennt `WMG.Gesamtleistung.ergebnis` und das offene Fenster. | Hält. |
| 4.8 (Annahme 2 nennt § 9 Abs 1 „eigene Mittel“) | Annahme 2 zitiert § 9 Abs 1 und ist als Lesart gekennzeichnet. | Hält. |
| 4.9 (§ 10 ohne Dokumentnummer, Frage 2 ohne Rechnung) | `LWI40017624` im Kopf; `frage_wien_mietbeihilfe_weg` enthält die Rechnung im Satz. | Hält. |

Der frühere Bericht hat die Restschwäche im Gleichstand (3.1) nicht vollständig erfasst: Er hat den Satz `sprung_mietbeihilfe`
für richtig gehalten, weil er über alle Wertungen gilt. Der Gleichstand ist aber eine Lesart der Mietbeihilfe, keine
Eigenschaft der Wertung.

## Erledigung

| Fund | Was geändert ist |
|---|---|
| 3.1 | `sprung_mietbeihilfe`: „nach jeder Lesart“ ersetzt durch „für jeden Wert der Wertung `summeZaehlt`“; der Docstring weist die Null beim Einkommen `ms` als Lesart des Modells zu § 9 Abs 2 aus (erster Zweig von `ergebnis`), nennt die Entscheidung des LVwG Wien für ein Einkommen über dem Mindeststandard und den Gleichstand als Anwendung und verweist auf die früheren Fassungen (`## Spannungen`). `frage_wien_mietbeihilfe_weg`: Die Antwort sagt jetzt, dass der gefragte Gleichstand eine Anwendung des Wortlauts ist. `site/befunde.md`: Vorbehalt „Anwendung des Wortlauts … für ein Einkommen genau in Höhe des Mindeststandards niemand“ ergänzt. Einen Satz mit der alten Fassung legt das Paket nicht an: Das Modell rechnet nur die geltende Fassung (unter „Nicht modelliert“). |
| 3.2 | Kopf, Befund zum Sprung: „bei entschiedener Wertung `summeZaehlt` und gleicher Mietbeihilfe (Annahme 2)“ ergänzt. |
| 4.1 | `ueber_mindeststandard_nichts`, `wie_bisher`, `ohne_mietbeihilfe_wie_monatsleistung` heißen nicht mehr „Befund“ und sind als ausgewiesen gekennzeichnet (Lesart des § 9 Abs 2 bzw. Konsistenzprüfung der Zusammensetzung); `sprung_mietbeihilfe` weist den ersten Zweig aus (siehe 3.1). |
| 4.2 | Neue Definition `musterVoraussetzungen` mit allen vier Feldern ausdrücklich `true`; `anspruch_ohne_mietbeihilfe` verwendet sie statt `{}`. Die Struktur in `WMG/Anrechnung.lean` bleibt unverändert (bestehendes Modul, Bestand im Kernlogik-Gate unverändert). |
| 4.3 | Docstring von `Ergebnis.keineLeistung` nennt jetzt auch den Fall, dass die Wertung `summeZaehlt` mit `nein` entschieden ist. |
| 4.4 | Keine Änderung (Werkzeug prüft nur Normtexte; die Zitate sind von Hand bestätigt). Zusätzlich stehen bei den Zitaten aus § 4 Abs 2 und § 9 WMG im Kopf und in den Fragen jetzt die Dokumentnummern. |

Keine Rechtsauskunft. Siehe README.
