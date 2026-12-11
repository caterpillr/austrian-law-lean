# Semantisches Review vom 11. Dezember 2026: HGG 2001, Bezüge der Grundwehrdiener, Familienunterhalt und Wohnkostenbeihilfe

Reviewer: unabhängiges zweites Modell, geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` (Abschnitte 2 und 3), AGENTS.md
Abschnitt 3 und PAKET.md („Was du lieferst“, „Häufige Fehler“).

## Gegenstand

* `AustrianLawLean/HGG/Bezuege.lean` (§§ 2, 3, 4, 5, 7, 8, 54 HGG 2001; Vergleich mit § 25a, § 26 ZDG)
* `AustrianLawLean/HGG/Familienunterhalt.lean` (§§ 23 bis 26, 29 bis 32, 35, 54 HGG 2001)
* `AustrianLawLean/Fragen/Heeresgebuehren.lean` (sechs Fragen)
* `AustrianLawLean/Faelle/Einrueckung.lean` (Fall 7.23)

Geprüft wurde der erste Stand des Pakets; Zeilennummern beziehen sich darauf. Was danach geändert wurde, steht unter
„Erledigung“ am Ende.

## Werkzeuge und Quellen

* **RIS:** Verwendet wurden die am 11. 12. 2026 von der RIS-Webseite gespeicherten Seiten: HGG 2001 gesamt (Fassung 11. 12. 2026 und 1. 1. 2027), Titelliste mit den
  Dokumentnummern aller Paragraphen, Einzelseiten §§ 2, 3, 4, 5, 7, 8, 23, 24, 25, 29, 30, 31, 32, 35 samt Versionslisten,
  § 31 in den Fassungen `NOR40113026` und `NOR40218287`, BGBl. II Nr. 220/2026 und 84/2025 (authentisch), ZDG gesamt und § 25a,
  BGBl. II Nr. 112/2026 und 418/2024, VwGH-Volltexte Ra 2020/11/0191, 2013/11/0096, 2012/11/0150, Rechtssätze
  Ra 2020/11/0191 L01 und L03, 2012/11/0150 X01, 2013/11/0096 X01, 2011/11/0188 X02, 2003/11/0164 X01, die Trefferlisten; dazu der
  Beschluss des Nationalrates zum WDRG (740 d.B. XXVIII. GP, parlament.gv.at, gespeichert).
* **Zitate:** Jedes Zitat in „…“ der vier Dateien wurde maschinell (Python, Normalisierung der RIS-Gliederung „(1)Absatz eins,“
  und „1.Ziffer eins“) und bei jedem Fehltreffer von Hand gegen die gespeicherten Texte geprüft.
* **Zahlen:** Alle Beträge, Rundungen, Schranken und Kalenderdaten mit Python nachgerechnet (exakte Brüche,
  `rundeKaufm` nachgebaut); die Schranken `zivildiener_hoechstens_zehn_cent_mehr` und `getrennt_gerundet_hoechstens_ein_cent`
  zusätzlich für alle Referenzbeträge von 0 bis 20 000,00 € durchgezählt (Spannen −1 bis +10 Cent bzw. −1 bis +1 Cent, beide Ränder
  werden erreicht).
* **Lean:** `lake build AustrianLawLean.HGG.Familienunterhalt AustrianLawLean.Fragen.Heeresgebuehren
  AustrianLawLean.Faelle.Einrueckung --wfail` grün. Gegenbeispiele mit `#eval` in einer Testdatei (danach gelöscht). `verify/kernlogik.py` meldet für die HGG-Dateien nichts.

## Gesamturteil

Die Arbeit ist sorgfältig. Alle wörtlichen Gesetzeszitate stimmen mit dem RIS-Text überein. Ebenso stimmen alle 16
Dokumentnummern des HGG 2001 und die Fassungsdaten, soweit sie auf den gespeicherten Seiten stehen. Die Beträge beider
Feststellungsverordnungen sind richtig übernommen und werden aus den Hundertsätzen exakt nachgerechnet
(`verordnungen_nachgerechnet`, `abrunden_traefe_nicht`). Der Vergleich mit dem Zivildienst ist richtig und an beiden Rändern scharf.
Grenzen sind beidseitig abgesichert. Die Wertungsregeln aus AGENTS.md 3.2 sind bis auf die fehlende Schnittstelle (3.3) eingehalten:
keine Voreinstellungen, Feststehendes vor Offenem, keine Bool-Projektion. Die VwGH-Zitate sind wörtlich und richtig zugeordnet.

Kein Satz beweist die Gegenrichtung dessen, was seine Prosa sagt (Klasse 1: keiner). Es gibt einen sachlichen Widerspruch: Der Fall
und ein Befund zählen bei der Freiwilligenprämie volle Monatsbeträge, obwohl das Modell § 54 Abs 2 sonst je Leistung tageweise
anwendet. Drei Funde betreffen die Grundprüfung der Wohnkostenbeihilfe. Der einzige Rechtsprechungssatz sagt mehr, als die
Entscheidung trägt. Für nicht modellierte Ausnahmen (§ 31 Abs 2 Z 4 und 5) gibt `anspruch` ein festes „nein“ aus. Zum neuen
Ergebnistyp mit Offen-Ausgang fehlt die Schnittstelle nach AGENTS.md 3.2. Der Rest sind kleinere Unschärfen.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 12.**

## Geprüft ohne Fund

* **Zitate:** §§ 2 Abs 3, 3 Abs 1, 4, 5 Abs 1 bis 3, 7 Abs 3, 8 Abs 1 und 2, 23 Abs 1 bis 3, 24 Abs 1 und 3, 25 Abs 1, 26 Abs 1 und 5,
  29, 30 Abs 1 bis 4, 31 Abs 1 bis 3, 32, 35 Abs 3, 54 Abs 1 bis 3 HGG 2001; § 31 in den Fassungen `NOR40113026` und
  `NOR40218287`; § 25a Abs 2, § 26 Abs 2 ZDG; BGBl. II Nr. 220/2026 § 1 Einleitung und § 2, Nr. 84/2025 § 2 Abs 1, Nr. 112/2026;
  WDRG (§ 5 Abs 1 neu, § 60 Abs 2y, § 61 Abs 21). Alle wörtlich.
* **Dokumentnummern und Fassungen:** § 2 `NOR40249190`, § 3 `NOR40249191`, § 4 `NOR40218277`, § 5 `NOR40249193`, § 7 `NOR40218279`,
  § 8 `NOR40109877`, § 23 `NOR40155501`, § 24 `NOR40155502`, § 25 `NOR40262481`, § 26 `NOR40262482`, § 29 `NOR40113024`,
  § 30 `NOR40155503`, § 31 `NOR40249194`, § 32 `NOR40155504`, § 35 `NOR40218289`, § 54 `NOR40262484`, alle laut Titelliste. Die
  Fassungsdaten der Einzelseiten stimmen, ebenso ZDG § 25a `NOR40249161` ab 1. 1. 2023 und die Verordnung 2026
  (`NOR40280188`, `NOR40280189`, Gesetzesnummer 20013253).
* **Beträge:** Alle neun Felder von `feststellung2025` und `feststellung2026` und beide Listen der Dienstgradzulagen (je 20 Werte)
  stimmen mit den Verordnungstexten überein. ZDG 605,60 € (ab 1. 1. 2025) und 625,60 € (ab 1. 7. 2026) stehen in den Verordnungen.
* **Rechnungen:** `monatsbezug_2026` (625,57; 1 148,99; 1 410,70; 1 013,38; 3 753,42 €), `juli_2026_ab_sechstem`
  (249,93 / 274,74 / 259,54 €), `zivildiener_schranken_scharf` (355,30 gegen 355,20 €; 22,20 gegen 22,21 €, exakt 17,76 % von
  125,00 € = 22,20 €), `getrennt_gerundet_weicht_ab`, `dienstgradzulage_im_rahmen` (2 % = 70,447 €, 17 % = 598,7995 €; Gegenprobe
  70,44/70,45 € richtig), `familienunterhalt_beispiele` (1 014,44 / 1 352,58 €), `wkb_mindestbemessungsgrundlage_2026`
  (30 % = 507,219 € → 507,22 €; 2 303,616 € → 2 303,62 €), `kosten_beispiele`, `spannung_untermiete_wohngemeinschaft` (523,83 €),
  `lesart_verminderung` (150 € gegen 250 €). Im Fall: Grundbetrag 5 600 €/3 = 1 866,666… € → 1 866,67 €, Zuschlag 17 % (5 200 € =
  zwei Monatsbezüge > 1,5), 2 184,00 €, 30 % = 655,20 €, 584,66 €, Juli 26/31 = 490,36 €, Verlust 2 244,34 €.
* **Kalender:** 5. 7. 2026 und 2. 8. 2026 sind Sonntage; 15. 8. 2026 Samstag und Feiertag (→ Freitag 14. 8.); 15. 11. 2026 Sonntag,
  14. 11. Samstag (→ 13. 11.); 15. 8. 2027 Sonntag (→ 13. 8.); `antrag_grenze` mit Klemmregel 30. 11. 2026 → 28. 2. 2027, Antrag am
  1. 3. → Beginn 1. 4. 2027 („nachfolgenden Monatsersten“).
* **Operatoren:** „mehr als zwei Kilometer“ → `2000 < meter`; „bis zum Höchstausmaß von 320 Kilometern“ → `min km 320`;
  § 26 Abs 5 „höchstens einem halben / einem / eineinhalb Monatsbezügen“, „mehr als eineinhalb“ → `2s ≤ m`, `s ≤ m`, `2s ≤ 3m`, sonst;
  § 29 Abs 2 und 3 → `min (max b mind) hoechst`; § 30 Abs 1 Z 3 „nicht mehr als 20 vH“ → `min`; § 30 Abs 4 → `min … (80 * bg)`.
  Die Richtungen von `praemie_spaeter_nie_mehr`, `anteil_monoton`, `einsatz_nie_weniger`, `mehr_im_haushalt_nie_weniger`,
  `hoechstens_achtzig`, `wkb_hoechstens_dreissig`, `wkb_hoechstens_zwanzig` stimmen mit ihren Docstrings.
* **§ 30 Abs 3 (Lesart (4)):** Die Obergrenze „Ehegatte und Kinder“ (50 + 10n vH) liegt immer genau 20 vH über dem Anspruch nach
  Abs 2 (10n + 30 vH), unabhängig von der Kinderzahl. Die Vereinfachung auf „höchstens 20 vH“ ist also exakt.
* **VwGH:** Zitate aus Ra 2020/11/0191 (Rn 12, 13), 2013/11/0096 (Punkt 2.1, „sowohl für Haupt- als auch für Untermietverträge“),
  2012/11/0150 (RS X01 und Volltext, Sachverhalt 1 023 € / 511,50 €, Untermieter beim Bruder), 2011/11/0188 X02 und
  2003/11/0164 X01 sind wörtlich, die ECLI stimmen. Ra 2020/11/0191 wandte die Fassung BGBl. I Nr. 102/2019 an (Volltext Rn 7);
  dort ist die Erwerbsregel § 31 Abs 1 Z 2, heute gleichlautend Abs 2 Z 3.
* **Spannung:** Das Format nach AGENTS.md 4.8 ist eingehalten (Titel als Aussage, Art „Novelle“, Felder durch Leerzeilen getrennt,
  Modell-Satz genannt).
* **Fall 7.23:** Die Nummer ist frei, die Gruppe 7 passt (ZDG/WG). Die Person ist erfunden („Lukas“, zulässig in `Faelle/`). Die
  Fragen beginnen mit Ja oder Nein, Lesarten und Annahmen stehen dabei. Keine echten Privatpersonen.

## Die Funde

### Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

### Klasse 2: Direkte sachliche Widersprüche

**2.1 Freiwilligenprämie: volle Monatsbeträge für den Rumpfmonat Jänner, entgegen der eigenen Lesart (3) zu § 54 Abs 2**
(`AustrianLawLean/Faelle/Einrueckung.lean`, „Was der Fall zeigt“ Z. 19 bis 22 und `lukas_praemie`;
`AustrianLawLean/HGG/Bezuege.lean`, Befund Z. 117 bis 120, `praemienMonate`, `praemie_meldung_monatsende`)

* *Behauptung:* „Kommt er für die Freiwilligenprämie in Betracht …, bekommt er sie für Oktober bis Jänner, viermal 523,42 Euro =
  2 093,68 Euro“ (Fall). Im Befund: „bekommt bei einem Grundwehrdienst bis 5. Jänner 2027 vier Monatsprämien“.
* *Tatsächlich:* Der Grundwehrdienst endet am 5. 1. 2027. § 5 Abs 2 gewährt die Prämie „für jeden Kalendermonat bis zum Ende des
  Grundwehrdienstes“, und nur der Meldemonat ist ausdrücklich „einzurechnen“. Für den Rumpfmonat am Ende gilt § 54 Abs 2
  („Erstreckt sich ein Anspruch auf monatlich auszuzahlende Leistungen nur auf einen Teil des Kalendermonates … der verhältnismäßige
  Teil“). Das Modell wendet diese Regel nach seiner Lesart (3) „je Leistung“ an und rechnet so beim Monatsgeld im Juli. Konsequent
  angewandt gäbe der Jänner 5/31 × 523,42 € = 84,42 € (`anteil feststellung2026.freiwilligenpraemie 5 31 = 8442`, mit `#eval`
  geprüft). Die Summe wäre 3 × 523,42 + 84,42 = 1 654,68 € statt 2 093,68 €. Dasselbe gilt für das dritte Beispiel in
  `praemie_meldung_monatsende` („sieben Kalendermonate“ bei Meldung vor dem Antritt): Juli (ab dem 6.) und Jänner sind Rumpfmonate.
* *Einschränkung:* § 11 Abs 1 HGG 2001 zählt unter den am 15. auszuzahlenden Bezügen nur Monatsgeld, Dienstgradzulage,
  Grundvergütung und Monatsprämie auf, die Freiwilligenprämie nicht. Ob sie eine „monatlich auszuzahlende Leistung“ im Sinn des § 54
  Abs 2 ist, ist daher nicht eindeutig. Dann ist es aber eine Lesart, die genannt werden muss. Derzeit widerspricht der Betrag im
  Fall der eigenen Lesart (3).
* *Vorschlag:* Entweder den Jänner nach § 54 Abs 2 anteilig rechnen (Fall: 1 654,68 €; Befund: „drei volle Monate und fünf Tage“)
  oder ausdrücklich als Lesart festhalten, dass § 54 Abs 2 für die Prämien nicht gilt (mit Hinweis auf § 11 Abs 1), und den
  Docstring von `praemienMonate` auf „berührte Kalendermonate“ einschränken.

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

**3.1 Der Rechtsprechungssatz `vwgh_offerte_entscheidet` sagt mehr als Ra 2020/11/0191 und ist ein reines `rfl`**
(`AustrianLawLean/HGG/Familienunterhalt.lean` Z. 571 bis 575, Feld `Wohnung.vertrag` Z. 501 bis 502, Kopf Z. 121 bis 123)

* *Behauptung:* „Für die Einleitung des Erwerbs zählt allein die verbindliche Offerte; der Tag des späteren Vertragsabschlusses
  ändert das Ergebnis nie.“
* *Tatsächlich:* Der VwGH sagt nur, dass es „nicht darauf an[kommt]“, dass der Kauf durch die Vermieter und der schriftliche
  Mietvertrag *nach* der Zustellung lagen (Rn 12). Ein Vertragsschluss *vor* der Einberufung leitet den Erwerb jedenfalls ein. Das
  Modell liest `vertrag` gar nicht. Wer `offerte := none` lässt und einen früheren Vertrag einträgt, bekommt ein festes „nein“:
  `anspruch ⟨2020, 5, 27⟩ ⟨.hauptmiete, true, false, none, some ⟨2020, 4, 1⟩, false, .offen⟩ = .nein .nichtRechtzeitig`
  (mit `#eval` geprüft). Der Satz ist zudem nur `rfl` über ein unbenutztes Feld. Der Docstring sagt „*Strukturell*“, PAKET.md
  verlangt für solche Sätze die Kennzeichnung „*ausgewiesen*“. Als einziger Rechtsprechungssatz des Pakets trägt er wenig.
* *Vorschlag:* Den Satz auf „ein Vertrag *nach* der Einberufung ändert nichts“ einschränken oder `erwerbVorEinberufung` den früheren
  der beiden Tage nehmen lassen (ein Vertragsschluss setzt eine Erklärung voraus). Den Satz als *ausgewiesen* kennzeichnen. Einen
  Rechtsprechungssatz mit Inhalt ergänzen, etwa: Bei einer Offerte vor der Einberufung entscheidet kein späterer Vertragstag über
  das Ergebnis, an einem Beispiel mit Offerte vor und Vertrag nach der Einberufung als `∀`-Satz.

**3.2 `anspruch` gibt für nicht modellierte Ausnahmen ein festes „nein“ und für nicht geprüfte Voraussetzungen ein „ja“**
(`AustrianLawLean/HGG/Familienunterhalt.lean` Z. 509 bis 549, `Mangel.nichtRechtzeitig`, `Anspruch.ja`)

* *Behauptung:* `Mangel.nichtRechtzeitig` heißt „Weder bei der Einberufung bewohnt noch der Erwerb davor eingeleitet (§ 31 Abs 2 Z 1
  und 3)“, und `Anspruch.nein` heißt „Kein Anspruch, mit dem feststehenden Mangel“.
* *Tatsächlich:* § 31 Abs 2 Z 5 gibt einen Anspruch auch dann, wenn das Nutzungsrecht erst nach der Einberufung durch Eintritt in
  den Mietvertrag nach § 14 Abs 2 MRG, von Todes wegen oder durch Scheidung entstanden ist. Z 4 gibt beim Wohnungswechsel die Kosten
  der früheren Wohnung. Beides steht unter „Nicht modelliert“. Die Funktion liefert dort trotzdem `.nein .nichtRechtzeitig`. Beispiel
  für Z 5: `anspruch ⟨2026, 5, 4⟩ ⟨.hauptmiete, true, false, none, none, false, .offen⟩ = .nein .nichtRechtzeitig`. Das widerspricht
  der Regel „nicht modelliert ist nie ein Ergebnis“ (AGENTS.md 3.2, ehrliche Ergebnistypen; dort für „erlaubt“ formuliert, hier in
  der Gegenrichtung). Umgekehrt ist `.ja` „Anspruch dem Grunde nach“, obwohl die Voraussetzungen „erforderliche Beibehaltung“ und
  „nachweislich“ (§ 31 Abs 1 Satz 1) keine Eingabe sind. Das steht nur unter „Nicht modelliert“, nicht beim Ergebnis.
  `frage_wohngemeinschaft` antwortet darauf mit „Ja“.
* *Vorschlag:* Ein Feld für den Erwerb nach Z 5 (Tatsache) und eine Wertung für „erforderlich“ aufnehmen. Oder einen Konstruktor
  „Ausnahme nicht geprüft“ statt `.nein .nichtRechtzeitig` vorsehen und im Docstring von `Anspruch.ja` die ungeprüften
  Voraussetzungen nennen.

**3.3 Neuer Ergebnistyp mit Offen-Ausgang ohne Schnittstelle `Verfeinerbar`/`Monoton`**
(`AustrianLawLean/HGG/Familienunterhalt.lean`, `Anspruch` Z. 521 bis 529)

* *Regel:* AGENTS.md 3.2 (seit 11. 12. 2026, AP 209b/203): „Neue Fach-Ergebnistypen mit offenem Ausgang bekommen eine Instanz
  `Verfeinerbar` und einen Satz `… : Monoton …` aus `Grundlagen.WertungSchnittstelle`“, wo exakt auch `… : Exakt …`.
* *Tatsächlich:* `Anspruch` hat den Konstruktor `offen`, aber keine Instanz und keinen Monotonie- oder Exaktheitssatz.
  `anspruch` hängt nur an der einen Wertung `abgeschlosseneEinheit` (read-once). Monotonie und Exaktheit sollten sich mit
  `Verfeinerbar.flach` direkt zeigen lassen.
* *Vorschlag:* `instance : Verfeinerbar Anspruch := Verfeinerbar.flach …`, dazu `anspruch_monoton` und `anspruch_exakt` (Vorbild
  `IFG.Geheimhaltung.geheim_monoton_exakt`).

### Klasse 4: Kleinere Unschärfen

**4.1 Fehlende Dokumentnummer** (`AustrianLawLean/HGG/Bezuege.lean` Z. 16): „§ 26 (`NOR…`, RIS-PENDING)“ ist ein Platzhalter für
§ 26 ZDG. Die gespeicherte Gesamtfassung des ZDG enthält keine Dokumentnummern. Nachtragen oder als „nicht abgefragt“ kennzeichnen.

**4.2 Zitat nicht wörtlich** (`AustrianLawLean/HGG/Bezuege.lean`, Docstring `freiwilligenpraemie` Z. 390 bis 391): „auf Grund
seiner Eignung …“; § 5 Abs 2 lautet „auf Grund ihrer Eignung“.

**4.3 „Alle neun … Beträge sind der Hundertsatz“** (`AustrianLawLean/HGG/Bezuege.lean` Befund Z. 100 bis 102): Von den neun Feldern
ist eines der Referenzbetrag selbst. Aus Hundertsätzen gerechnet sind acht Beträge, der Satz `verordnungen_nachgerechnet` vergleicht
neun Felder. „Acht Beträge und der Referenzbetrag“ wäre genau.

**4.4 Sachverhalt von Ra 2020/11/0191 ungenau** (`AustrianLawLean/HGG/Familienunterhalt.lean`, Docstring
`vwgh_offerte_beide_varianten` Z. 577 bis 579): „Mietvertrag am 7. 7. 2020, die Wohnung erst danach bezogen“. Laut Entscheidung
begann die Miete am 1. 7. 2020, die Meldung war am 3. 7. 2020, also vor dem schriftlichen Vertrag. Richtig wäre „nach der
Einberufung bezogen“. Dass eine Offerte am 27. 5. 2020 nicht genügt, folgt aus Lesart (7) und sollte dort als Lesart stehen.

**4.5 VwGH-Wortlaut als Gesetzeswortlaut gesetzt** (`AustrianLawLean/HGG/Familienunterhalt.lean` Z. 138 bis 140): „(§ 23 Abs 1:
„nur für die Dauer des dort näher bezeichneten Wehrdienstes“)“. Das sind die Worte des Rechtssatzes 2003/11/0164 X01, nicht des
§ 23 Abs 1 („für die Dauer eines solchen Wehrdienstes“).

**4.6 Offerte-Regel auf den Kauf übertragen, ohne Kennzeichnung** (`AustrianLawLean/HGG/Familienunterhalt.lean`, Feld
`Wohnung.offerte` Z. 498 bis 500): „Tag der ersten nachweislich verbindlichen Erklärung (Offerte), die Wohnung zu erwerben oder zu
mieten“. Ra 2020/11/0191 und die dort zitierte 2003/11/0053 betreffen Mietwohnungen. Für den Kauf ist das eine **Analogie**.

**4.7 Lesart (1) zu § 23 Abs 2 schweigt zum Fristende am Wochenende** (`AustrianLawLean/HGG/Familienunterhalt.lean` Z. 187 bis 188):
Für § 7 Abs 3 sagt `Bezuege.lean` ausdrücklich, dass sich die Frist nicht nach § 33 Abs 2 AVG verschiebt. Für § 23 Abs 2 und § 24
Abs 3 fehlt die Aussage, obwohl sie den Ausgang ändert. Antritt 7. 8. 2026, die drei Monate enden am Samstag 7. 11. 2026, Antrag am
Montag 9. 11. 2026: Das Modell liefert den Beginn 1. 12. 2026 (mit `#eval` geprüft). Bei Verschiebung wäre es der 7. 8. 2026.

**4.8 Teiler in § 54 Abs 2 nicht als Lesart genannt** (`AustrianLawLean/HGG/Bezuege.lean`, `anteil`, Lesart (3)): Das Modell teilt
durch die Kalendertage des Monats (26/31). Das ist naheliegend, steht aber nicht im Wortlaut („für jeden Kalendertag der
verhältnismäßige Teil“). Das ZDG rechnet in § 25a Abs 3 mit Dreißigsteln. Für den Vergleich mit dem Zivildienst ist der
Unterschied sichtbar.

**4.9 Die Spannung überspringt die Fassung 2019 bis 2022** (`AustrianLawLean/HGG/Familienunterhalt.lean` Z. 142 bis 161,
`frage_wohngemeinschaft`): In der Fassung `NOR40218287` (1. 12. 2019 bis 31. 12. 2022) war ohne abgeschlossene Einheit nur
eigene Wohnung, was „als Eigentümer oder Miteigentümer oder Hauptmieter“ mit weiteren Personen bewohnt wurde. Der Untermieter einer
Wohngemeinschaft hatte auch danach keine eigene Wohnung; das ändert erst die Fassung ab 1. 1. 2023. Die Frage sagt „Nach der Fassung
bis 2019 verlangte der VwGH …“ und lässt so vermuten, die Änderung komme 2019. Die Spannung sollte die Zwischenfassung in einem Satz
nennen. Die Frage sollte „bis 2022“ oder „vor 2023“ sagen.

**4.10 WDRG: Einschränkung fehlt im Befund** (`AustrianLawLean/HGG/Bezuege.lean` Befund Z. 105 bis 111, `feststellungAm`): Nach
dem beschlossenen, noch nicht kundgemachten WDRG beträgt die Grundvergütung ab 1. 1. 2027 19,94 vH, für Wehrpflichtige mit erster
Tauglichkeit vor dem 1. 1. 2027 gilt die alte Fassung (§ 61 Abs 21 neu). Der Kopf sagt das. Der Befund „derselbe Hundertsatz wie
der Zivildiener“ und `feststellungAm` bis 31. 7. 2027 gelten aber nach Kundmachung nur noch für diese Altfälle. Ein Halbsatz im
Befund genügt.

**4.11 Fall und Fragen: Annahmen** (`AustrianLawLean/Faelle/Einrueckung.lean` Sachverhalt Z. 9 bis 11;
`AustrianLawLean/Fragen/Heeresgebuehren.lean`, `frage_viertes_kind`): Im Fall besteht Lukas die Lehrabschlussprüfung im Mai 2026
und „arbeitet seither als Geselle“. Das Nettoeinkommen Februar bis April (1 850 bis 1 900 €) stammt aber aus der Lehrzeit, was nicht
zusammenpasst. Die Rechnung berührt das nicht. Die Frage zum vierten Kind nennt nicht die Annahmen, dass für die Kinder
Familienunterhalt zusteht (§ 25 Abs 1 Z 2: Familienbeihilfe) und die Ehegattin nicht dauernd getrennt lebt (§ 30 Abs 1 Z 1).

**4.12 Integration unvollständig** (keine Datei des Pakets): HGG steht nicht in `THEMA_GESETZ` in `site/build.py`. Die Spannung
landet damit unter „Weitere“ (AGENTS.md 4.8), passend wäre Gruppe 7 wie ZDG und WG. `stand.json`, `AustrianLawLean.lean` und
`site/module.md` kennen die neuen Module noch nicht. Das ist Aufgabe des Integrationsschritts, hier nur zur Erinnerung.

Am Rande, ohne eigene Nummer: Dass auch der Grundgebührenpauschbetrag „anteilig“ abgegolten wird (`kosten`, `kosten_beispiele`,
`spannung_untermiete_wohngemeinschaft`), ist eine vertretbare Lesart („die Kosten“ in § 31 Abs 3 umfasst Z 4). Sie ist aber nicht als
Lesart genannt.

## Nicht geprüft

* Das Datum des Nationalratsbeschlusses zum WDRG („am 9. 12. 2026“) steht nicht im gespeicherten Beschlusstext.
* Die Fassungsdaten von § 26 HGG 2001 und § 54 HGG 2001 („ab 1. 9. 2024“). Gespeichert sind nur die Dokumentnummern (Titelliste),
  nicht die Versionslisten dieser Paragraphen.
* Die Dokumentnummer und das Fassungsdatum von § 26 ZDG (siehe 4.1).
* Die Herleitung des Referenzbetrags aus der Gehaltstabelle (`GehG.Gehaltsschema.referenzbetrag`, A 2 Stufe 8, Faktor 1,0506)
  und die Anmerkung zu § 3 Abs 4 GehG. Sie liegen außerhalb der gespeicherten Quellen und stammen aus einem bestehenden Modul.
* Die Feiertage nach § 7 Abs 2 ARG (`ARG.Feiertage.istFeiertag`) und § 32 bis § 33 AVG; nicht gespeichert.
* Ob unter den 89 bzw. 31 VwGH-Treffern wirklich keine Entscheidung die Hundertsätze, die Rundung des § 54 Abs 3, die Rechnung
  des § 30 oder die Frist des § 23 Abs 2 auslegt. Gelesen wurden nur die Trefferlisten (Geschäftszahlen) und die gespeicherten
  Volltexte, nicht alle Entscheidungen der Liste.

## Gut gelöst

* **Grundbetrag und geltender Wert** sind beide geführt: die Hundertsätze des Gesetzes und die festgestellten Beträge mit Stichtag.
  Ein Satz zeigt, dass sie übereinstimmen, und ein Gegensatz zeigt, dass Abrunden nicht passen würde.
* **Zivildienst-Vergleich:** Die beiden Rundungsregeln (kaufmännisch je Teil gegen Aufrunden auf 10 Cent) sind exakt modelliert.
  Die Schranke −1 bis +10 Cent ist für alle Referenzbeträge bewiesen und an beiden Rändern mit Beispielen scharf.
* **Lesart (5) zu § 32 Abs 2** wird mit der Gegenlesart an einem Zahlenbeispiel verglichen (`lesart_verminderung`), wie es die
  Regel zur Äquivalenz verlangt.
* **Feststehend vor offen:** `anspruch` prüft alle feststehenden Mängel vor der Wertung des § 31 Abs 2 Z 2
  (`feststehend_vor_offen`). `freiwilligenpraemie` liefert ohne Meldung „nein“ für jede Wertung.
* **Stichtage** sind an allen vier Rändern abgesichert (`stichtag_feststellung`). Außerhalb des Modells kommt `none`, nicht
  „kein Betrag“.

## Erledigung

| Fund | Was geändert wurde |
|---|---|
| 2.1 Prämie im Rumpfmonat | Als offene Lesart (5) im Kopf von `HGG/Bezuege.lean` festgehalten, mit Zitat von § 11 Abs 1 (`NOR40155495`): Die Prämien stehen dort nicht unter den monatlich am 15. auszuzahlenden Bezügen. `praemienMonate` zählt jetzt ausdrücklich „berührte“ Kalendermonate; neuer Satz `praemie_rumpfmonat_lesarten` mit beiden Beträgen (2 093,68 € und 1 654,68 €); Befund, Fall 7.23 (`lukas_praemie`) und `praemie_meldung_monatsende` nennen beide Lesarten. |
| 3.1 `vwgh_offerte_entscheidet` | `erwerbVorEinberufung` zählt jetzt Offerte *oder* Vertrag vor der Einberufung (Lesart (7) ergänzt). Der Satz ist ein ∀-Satz mit Inhalt: Liegt die Offerte vor der Einberufung, ergibt jeder Vertragstag (auch nach der Einberufung, auch keiner) dasselbe Ergebnis. Beweis über `simp`, nicht mehr `rfl` über ein unbenutztes Feld. |
| 3.2 festes „nein“ bei Z 4 und 5, „ja“ trotz ungeprüfter Voraussetzungen | Neue Tatsachenfelder `andereEigeneWohnungBeiEinberufung` (§ 31 Abs 2 Z 4) und `eintrittNachEinberufung` (Z 5), Satz `anspruch_wechsel_und_eintritt`; Wortlaut der Z 4 und 5 im Kopf. Der Docstring von `Anspruch.ja` nennt die ungeprüften Voraussetzungen („erforderlich“, „nachweislich“), ebenso Lesart (10), die Frage zur Wohngemeinschaft und der Fall. Eine zweite Wertung für „erforderlich“ wurde bewusst nicht eingeführt: Mit zwei Wertungen und zwei verschiedenen Mängeln wäre das Ergebnis nicht mehr monoton (eine offene Erforderlichkeit neben einer verneinten abgeschlossenen Einheit könnte je nach Reihenfolge zu verschiedenen Mängeln verfeinert werden). |
| 3.3 Schnittstelle | `instance : Verfeinerbar Anspruch := Verfeinerbar.flach Anspruch.offen`; die Prüfung ist über `kern` gebaut (feststehender Mangel vor der Wertung); Sätze `kern_monoton`, `kern_exakt`, `anspruch_monoton_exakt` (für jede Einberufung und alle Tatsachen). |
| 4.1 `NOR…` | `NOR40021220` (§ 26 ZDG, Fassung ab 1. 1. 2002), im RIS auf der Paragraphenseite gelesen. |
| 4.2 „seiner“ | Wörtlich „auf Grund ihrer Eignung und des voraussichtlichen militärischen Bedarfes“ … „in Betracht kommen“. |
| 4.3 „neun“ | „Die acht … Beträge … vom jeweiligen Referenzbetrag (dem neunten Feld)“. |
| 4.4 Sachverhalt Ra 2020/11/0191 | Docstring: Mietbeginn 1. 7., Meldung 3. 7., schriftlicher Vertrag 7. 7. 2020, „nach der Einberufung bezogen“; die Offerte am Zustelltag ist als Lesart (7) gekennzeichnet; zusätzlich der 26. 5. 2020 als rechtzeitige Variante. |
| 4.5 VwGH-Wortlaut als Gesetz | Jetzt als Worte des Rechtssatzes 2003/11/0164 zitiert, daneben der Wortlaut des § 23 Abs 1. |
| 4.6 Kauf | Als **Analogie** gekennzeichnet (Feld `offerte` und Kopf). |
| 4.7 Fristende am Wochenende | Lesart (1) ergänzt (keine Verschiebung); Satz `frist_ende_samstag` mit dem Beispiel des Reviews. |
| 4.8 Teiler | Lesart (3) in `HGG/Bezuege.lean`: Kalendertage des Monats, mit Hinweis auf die Dreißigstel des § 25a Abs 3 ZDG. |
| 4.9 Zwischenfassung | Die Spannung zitiert jetzt auch `NOR40218287` (1. 12. 2019 bis 31. 12. 2022); die Frage sagt „vor 2023“. |
| 4.10 WDRG | Halbsatz im Befund zum Zivildienstvergleich. |
| 4.11 Fall und Frage | Lehrabschluss im Jänner 2026 (Einkommen Februar bis April als Geselle); die Frage zum vierten Kind nennt die Annahmen. |
| 4.12 Integration | Im Integrationsschritt: `stand.json`, `AustrianLawLean.lean`, `site/module.md`, `site/befunde.md`, `THEMA_GESETZ` (Gruppe 7) und `FRAGEN_GRUPPE` in `site/build.py`. |
| Am Rande: Grundgebühren anteilig | Als Lesart (9) genannt. |
| Nicht geprüft: Datum des NR-Beschlusses | Im Kopf jetzt als Angabe der Seite des Parlaments gekennzeichnet; der Beschlusstext selbst trägt kein Datum. |
| Nicht geprüft: Fassungsdaten von § 26 und § 54 HGG | Aus der Titelliste des RIS (Spalte Inkrafttreten der geltenden Fassung, 1. 9. 2024). |
