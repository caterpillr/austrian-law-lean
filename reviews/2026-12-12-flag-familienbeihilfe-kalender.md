# Semantisches Review vom 12. Dezember 2026: Familienbeihilfe nach dem Kalender, Kürzungsgrenze und Geschwisterstaffel (FLAG 1967)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3 (Prüfachsen 1 und 2, Meldekriterien, Berichtsformat), und nach `AGENTS.md` Abschnitt 3 (Lesarten, ehrliche Ergebnistypen, Rechtsprechungssätze, Wortlauttreue, „ausgewiesen“).

## Gegenstand

* `AustrianLawLean/FLAG/Kalender.lean` (neues Modul: Kopf, Definitionen, Sätze, Beispiele, Spannung)
* `AustrianLawLean/FLAG/Familienbeihilfe.lean` (neuer Kopftext zu § 5 Abs 1, neue Befunde, neue Sätze zu § 5 Abs 1 und § 8 Abs 3)
* `AustrianLawLean/Fragen/Familie.lean` (vier neue Fragen am Ende)
* `site/befunde.md` (ein Absatz), `site/module.md` (zwei Zeilen), `stand.json` (drei Normen ergänzt, zwei Judikatur-Abfragen), `AustrianLawLean.lean` (ein Import)

## Werkzeuge und Prüfungen

* **Wortlaut, Normen (RIS, geltende Fassung am 12. 12. 2026):** § 2 (`NOR40280887`, lit b und lit h), § 5 (`NOR40269644`), § 8 (`NOR40269646`) und § 10 (`NOR40169865`) FLAG 1967 neu abgefragt. Alle Zitate in beiden Dateiköpfen stimmen wörtlich, auch „das 25 Lebensjahr“ (ohne Punkt) in lit h, wie im RIS. Die Gesetzesübersicht nennt für § 8 „ab 2026-01-01“ ohne Enddatum; die Angabe im Kopf von `FLAG.Kalender`, § 8 gelte am 1. Jänner 2027 unverändert, passt dazu. Eine eigene Abfrage mit Stichtag 2027 habe ich nicht gemacht.
* **Wortlaut, Rechtsprechung:** `judikatur "FamLAG 1967 §10 Abs2" --gericht Vwgh --text` (37 Treffer, alle gelesen) und `judikatur --suchworte "2601/1977" --gericht Vwgh --text` (ein Treffer: 95/08/0240). Wörtlich geprüft, Geschäftszahl, Datum und ECLI richtig:
  * Ra 2023/16/0125, 28. 8. 2025, `…RA2023160125.L01`: Zitat wörtlich.
  * Ra 2018/16/0003, 26. 4. 2018, `…RA2018160003.L01`: Zitat wörtlich.
  * 2601/77, 29. 9. 1978, `…1977002601.X01`: Zitat wörtlich, die Normen (ABGB §§ 902, 903, FamLAG § 2, § 5 Abs 1, § 10 Abs 2) wie im Kopf angegeben.
  * 95/08/0240, 19. 3. 1996, `…1995080240.X02`: „Demnach ist das zweite Lebensjahr …“ wörtlich. Auch der Klammerverweis „anders E 29.9.1978, 2601/1977, VwSlg 5301 F/1978, ergangen zu § 5 Abs 1 FamLAG“ steht so im Rechtssatz. Die Normen sind AlVG, KarenzurlaubserweiterungsG, ABGB, AVG und MSchG; „zum AlVG“ ist richtig.
  * 2011/16/0086, 29. 9. 2011, `…2011160086.X06`: Das Bruchstück ab „ist für die Antwort …“ ist wörtlich. Der Folgesatz („alle in dieses Kalenderjahr fallenden Zeiten …“) trägt die Rechnung mit der Jahresbeihilfe zusätzlich.
  * Ro 2021/16/0003, 20. 4. 2023, `…RO2021160003.J03`: Alle drei Bruchstücke wörtlich. Der Satz „Das Modell … sagt über Folgejahre nichts“ behauptet nicht mehr, als der Rechtssatz trägt.
* **Lean:** `lake build AustrianLawLean.FLAG.Kalender AustrianLawLean.Fragen.Familie --wfail` grün. Mit einer Testdatei außerhalb des Repositorys habe ich die Aussagen nachgeprüft, die in Prosa stehen, aber nicht im Satz (siehe Klasse 4, Fund 4 und 5). In den beiden Modulen gibt es kein `sorry`, `axiom`, `native_decide`, `#exit` oder `debug.*`. `verify/kernlogik.py`: Bestand unverändert (1492), keine harten Verstöße. Das neue Modul hat keine `structure` und keine `Wertung`.
* **Bestehende Definitionen in `FLAG.Familienbeihilfe`:** Der Diff ändert keine bestehende Definition, keinen bestehenden Satz und kein bestehendes Beispiel. Er streicht nur drei Prosazeilen im alten Befund „Einkommen des Kindes“ und ersetzt sie durch eine erweiterte Fassung.
* **Zahlen:** Alle Cent-Beträge nachgerechnet (siehe „Geprüft ohne Fund“).

## Gesamturteil

Das Paket ist sorgfältig. Ich habe keine verdrehte Ungleichung, keine falsche Rundungsrichtung und keine `Nat`-Falle gefunden, die eine Aussage leer macht. Alle zitierten Normen und Rechtssätze stehen wörtlich im RIS. Die Kalenderrechnung (`monatsnummer`, `vortag` über den Jahreswechsel, die Schalttag-Regel) ist richtig. Die geschlossene Formel `vollendungsmonat_formel` trägt die übrigen Sätze.

Die Funde betreffen zwei Dinge. Erstens hängt die Spannung zwischen den beiden Lesarten an einem Zwischenschritt, den das Modul nicht ausweist: In welchen Kalendermonat fällt der Zeitpunkt „mit Ablauf des Vortags“, der zugleich 0 Uhr des Geburtstags ist? Zweitens sagt der Befund „kein Fallbeil“ auf der Webseite mehr als das Modell. § 8 Abs 6a FLAG kennt einen solchen Sprung für Kinder mit dauernder Erwerbsunfähigkeit. Dazu kommen kleinere Unschärfen in Fragen und Befunden.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 6.** Ein Hinweis außerhalb der Zählung steht am Ende.

## Geprüft ohne Fund

* **`monatsnummer`:** Dezember des Jahres `j` ist `j * 12 + 12 = (j + 1) * 12`, Jänner danach `(j + 1) * 12 + 1`. Die Zählung ist lückenlos. `monatVon_vortag` ist richtig, auch am 1. Jänner (31. Dezember des Vorjahres). Die Bedingung `1 ≤ d.jahr` ist nötig und steht im Satz.
* **`vollendungsmonat_formel`:** Mit `geburtstag_tag_eins` (jeder Monat hat mindestens 28 Tage) ist richtig, dass die Verschiebung nur bei Geburt am Ersten eintritt. Für den 29. Februar ist der Geburtstag in Nicht-Schaltjahren der 28. Februar, der Vortag der 27. Februar, also nach beiden Lesarten Februar (`neunundzwanzigster_februar`). Das stimmt auch mit 95/08/0240 überein („um 0,00 Uhr des nach § 902 Abs 2 ABGB errechneten letzten Tages“).
* **`stufenwechsel`:** Alle sechs Konjunktionen sind beidseitig (Monat der Vollendung und Monat davor). Die Subtraktion `- 1` ist unbedenklich, weil `vollendungsmonat ≥ 13` ist. Die Reihenfolge der Stufen (19 vor 10 vor 3) in `stufenalter` verdeckt keinen Zweig, weil die Vollendungsmonate streng steigen. Der Befundtext („im Monat davor noch der niedrigere“, „Kind, das am 31. Geburtstag hat, bekommt den höheren Betrag für den ganzen Monat“) entspricht § 8 Abs 2 („ab Beginn des Kalendermonats, in dem“).
* **`grundbetrag_wie_lebensalter_am_monatsende`:** Der Satz gilt nur für Monate, deren letzter Tag nicht vor der Geburt liegt (`hgeb`). Der Befund sagt „ab dem Geburtsmonat“, das ist richtig. `erster_des_monats_reicht_nicht` zeigt das Gegenbeispiel, die Zahlen stimmen (2 Jahre am 1. Mai, 3 Jahre am 31. Mai 2026).
* **`lesarten_genau_am_ersten`, `altersgrenze_monate`:** Die Quantoren stimmen („für jedes gültige Geburtsdatum ab dem Jahr 1“). 288 + 1 = 289 Monate einschließlich beider Enden, nach `mitAblaufVortag` bei Geburt am Ersten 288. Das ist richtig gezählt.
* **`altersgrenzeImMonat`, `altersgrenze_letzter_monat`:** § 10 Abs 2 Satz 2 und Ra 2023/16/0125 tragen, dass der Monat, in dem die Grenze erreicht wird, noch ganz zählt. Der Satz ist als „folgt aus der Definition“ ausgewiesen. Das Ergebnis `Bool` steht für eine berechnete Tatsache (Altersgrenze), nicht für eine Wertung. Der Docstring sagt, dass die übrigen Voraussetzungen nicht geprüft werden.
* **Anwendung und Analogie:** 2601/77 auf § 8 Abs 2 ist als **Anwendung** gekennzeichnet, 95/08/0240 auf das FLAG als **Analogie**. Die Spannung hat das verlangte Format (Art, Wortlaut, Rechtsprechung, Modell, mit Leerzeilen).
* **§ 5 Abs 1:** `kuerzung_grenze_beidseitig` (17 212 € keine Kürzung, 17 213 € ein Euro). `mehr_einkommen_nie_mehr_beihilfe` hat die richtige Richtung (`e ≤ e'` → Beihilfe bei `e'` höchstens die bei `e`). `euro_fuer_euro` mit der Hypothese „noch Beihilfe übrig“ entspricht dem Docstring. `hoechstens_ein_euro_je_euro`: `f(e) ≤ f(e+1) + 100`, also „kostet nie mehr als einen Euro“, richtig. `wegfall_genau_ab_grenze`: Für `jb > 0` ist `jb ≤ 100 · (e − 17212)` genau dann, wenn `e ≥ 17212 + ⌈jb/100⌉`. Die Aufrundung `(jb + 99) / 100` ist die richtige Richtung. Beispiele: 240 480 Cent → 19 617 €, bei 19 616 € bleiben 80 Cent; 467 520 Cent → 21 888 €, bei 21 887 € bleiben 20 Cent. Beides stimmt. Die Rechnung in ganzen Euro ist als Lesart gekennzeichnet.
* **§ 8 Abs 3:** Zuwächse nachgerechnet: 2 · 8,60 = 17,20; 3 · 21,10 − 17,20 = 46,10; 4 · 32,10 − 63,30 = 65,10; 5 · 38,90 − 128,40 = 66,10; 6 · 43,40 − 194,50 = 65,90; 7 · 63,10 − 260,40 = 181,30; ab dem achten Kind 63,10. `zuwachs_ab_sieben` gilt für `n ≥ 7` (das achte und jedes weitere Kind), wie der Docstring sagt. `zuwachs_nicht_gleichmaessig` ist ein echter Allsatz. `zuschlagZuwachs` schneidet wegen `zuschlagSumme_monoton` nichts ab. `weiteres_kind_mindestens` ist scharf (Neugeborenes als erstes Kind). Die Beispielrechnung 6 · 171,80 + 6 · 43,40 stimmt.
* **Fragen 1 und 4:** Sie beginnen mit Ja bzw. Nein und stimmen mit den Sätzen überein. Frage 2 beginnt mit „Offen“ und zeigt beide Lesarten. Das ist ehrlich.
* **`site/module.md`:** Alle genannten Satznamen gibt es, und sie beweisen, was die Spalte nahelegt. `stand.json`: Die drei Normen bekommen das neue Modul als Datei, die zwei Judikatur-Abfragen sind im üblichen Format eingetragen.

## Die Funde

### Klasse 3: Überzogene Behauptungen und nicht gekennzeichnete Lesarten

**1. „Ein Fallbeil gibt es nicht“: § 8 Abs 6a FLAG kennt eines** (`site/befunde.md`, Absatz „Familienbeihilfe nach dem Kalender“; `AustrianLawLean/FLAG/Familienbeihilfe.lean`, Befund „Euro für Euro bis null“ Zeilen 97 bis 104, Docstring von `hoechstens_ein_euro_je_euro` Zeile 478, Beispiel Zeilen 499 bis 509)

* *Behauptung:* Auf der Webseite steht ohne Einschränkung: „Über der Einkommensgrenze von 17 212 € kostet jeder Euro genau einen Euro Beihilfe, ein Fallbeil gibt es nicht.“ Im Modul steht richtig „kommt im Modell nicht vor“, aber ohne Hinweis darauf, was im Gesetz außerhalb des Modells steht.
* *Gesetz:* § 8 Abs 6a FLAG (`NOR40269646`): „Für eine Person, bei der eine dauernde Erwerbsunfähigkeit nach § 2 Abs. 1 lit. c festgestellt wurde, besteht kein Anspruch auf die erhöhte Familienbeihilfe, wenn sie in einem Kalenderjahr ein Einkommen bezieht, das die in § 5 Abs. 1 festgelegte Grenze übersteigt.“ Für diese Kinder entfällt der ganze Erhöhungsbetrag nach § 8 Abs 4 (12 · 189,20 € = 2 270,40 € im Jahr), sobald die Grenze um einen Euro überschritten ist. Das ist genau der Sprung, den der Befund ausschließt.
* *Auswirkung:* Das Beispiel „Ist es erheblich behindert (12 mal 389,60 €) …, bleiben bei 21 887 € Einkommen 20 Cent, ab 21 888 € nichts“ stimmt nur für ein Kind nach lit h (Berufsausbildung, unter 25). Für ein Kind nach lit c fiele die Erhöhung schon ab 17 213 € weg. Ab dann ist nur noch der Grundbetrag zu kürzen, und die Beihilfe wäre schon ab 19 617 € null. Lit c steht unter „Nicht modelliert“, § 8 Abs 6a nicht.
* *Vorschlag:* In `site/befunde.md` „ein Fallbeil gibt es nicht“ ersetzen durch „im Modell gibt es kein Fallbeil (außer Betracht bleibt § 8 Abs 6a: bei dauernder Erwerbsunfähigkeit nach lit c entfällt die erhöhte Beihilfe ganz)“. Im Modul § 8 Abs 6a unter „Nicht modelliert“ aufnehmen und den Befund und den Docstring von `hoechstens_ein_euro_je_euro` auf „im Modell (ohne § 8 Abs 6a)“ beschränken. Das Beispiel mit 389,60 € auf ein Kind nach lit h beschränken („erheblich behindert, in Berufsausbildung, unter 25“).

**2. Die Spannung hängt daran, in welchen Monat der Zeitpunkt „mit Ablauf des Vortags“ fällt; dieser Schritt ist nicht als Lesart ausgewiesen** (`AustrianLawLean/FLAG/Kalender.lean`, Kopf „Rechtsprechung“ Zeilen 50 bis 54, „Spannungen“ Zeilen 58 bis 77, `Vollendung.mitAblaufVortag` und `vollendungstag` Zeilen 129 bis 138; `AustrianLawLean/Fragen/Familie.lean`, `frage_beihilfe_vierundzwanzig_am_ersten`; `site/befunde.md`)

* *Problem:* Nach 95/08/0240 ist das Lebensjahr „mit Ablauf des dem … Geburtstag VORANGEHENDEN Tages vollendet“. Derselbe Rechtssatz sagt, die Frist ende „um 0,00 Uhr des nach § 902 Abs 2 ABGB errechneten letzten Tages“. Bei Geburt am 1. März ist das derselbe Zeitpunkt: Ende des 28./29. Februar und Beginn des 1. März. Das Modell ordnet ihn dem Februar zu (`vortag`, dann `monatVon`). Ordnet man ihn dem März zu (0 Uhr des Geburtstags), fallen beide Lesarten in jedem Monat zusammen, und die Spannung entfällt für das FLAG. Dasselbe gilt für die Altersgrenze: An jedem Tag des Februars ist das Lebensjahr noch nicht vollendet, ab dem 1. März schon. Ob die Voraussetzung „im“ Februar oder „im“ März wegfällt (§ 10 Abs 2), entscheidet derselbe Zuordnungsschritt.
* *Was gekennzeichnet ist:* Die Übertragung von 95/08/0240 auf das FLAG (Analogie). *Was fehlt:* Die Zuordnung des Grenzzeitpunkts zum Monat des Vortags ist ein eigener Schritt des Modells. Kein Rechtssatz trifft sie, und sie allein trägt die Monatsverschiebung. Die Lesart ist vertretbar (der Ablauf eines Tages gehört sprachlich zu diesem Tag), aber sie muss ausgewiesen sein. Auf der Seite „Spannungen“ erscheint der Unterschied sonst als Folge der Rechtsprechung.
* *Gegenprobe:* Unter `amGeburtstag` stimmt das Modell mit `lebensalter` am Monatsende überein (`grundbetrag_wie_lebensalter_am_monatsende`). `Grundlagen.Lebensalter` sagt aber, dass `vollendetAmAnfang` (Grundlage von `lebensalter`) „dem Ablauf des Vortags nach 95/08/0240“ entspricht. Auf Tagesebene sind also gerade die Bibliotheksrechnung und 95/08/0240 gleich. Erst die Zuordnung zum Monat trennt sie. Das zeigt, dass der Schritt nicht selbstverständlich ist.
* *Vorschlag:* Im Docstring von `Vollendung.mitAblaufVortag` und im Feld **Modell:** der Spannung ergänzen: „Lesart: Der Zeitpunkt ‚mit Ablauf des Vortags‘ wird dem Monat des Vortags zugeordnet. 95/08/0240 nennt denselben Zeitpunkt auch ‚0,00 Uhr‘ des Geburtstags; ordnet man ihn dem Monat des Geburtstags zu, fallen beide Lesarten zusammen.“ Frage 2 bekommt denselben Halbsatz. Vor einem Issue (AGENTS.md 4.6 und 4.7) nach einer Fundstelle zur Verwaltungspraxis oder zum BFG suchen (Durchführungsrichtlinien zum FLAG, Erlass, als solcher zu kennzeichnen; Entscheidungen des BFG zu Kindern, die am Ersten eines Monats geboren sind). Erst dann ein Issue „Fällt die Vollendung bei Geburt am Monatsersten in den Vormonat?“ anlegen.

### Klasse 4: Kleinere Unschärfen

**3. „Kind ab 19, das ganze Jahr 2026“ ist zu weit** (`AustrianLawLean/FLAG/Familienbeihilfe.lean`, Befund Zeilen 101 bis 103; Docstring des Beispiels Zeile 499)

* Ein Kind, das im Jänner 2026 das 19. Lebensjahr vollendet, bekommt das ganze Jahr 2026 den Betrag von 200,40 € (`stufenalter .amGeburtstag ⟨2007, 1, 20⟩ (monatsnummer 2026 1) = 19`, geprüft). 2026 ist aber das Jahr, in dem es 19 wird, und § 5 Abs 1 kürzt nur in Kalenderjahren „nach dem Kalenderjahr“ der Vollendung. Für dieses Kind bleibt die ganze Beihilfe. Die Rechnung mit `true` ist richtig, nur die Beschreibung des Kindes passt nicht.
* *Vorschlag:* „ein Kind, das das 19. Lebensjahr spätestens 2025 vollendet hat und das ganze Jahr 2026 Beihilfe bezieht“. Frage 3 (21 Jahre) ist richtig.

**4. Fragen 1 und 2: Ein Teil der Antwort ist nicht mitbewiesen** (`AustrianLawLean/Fragen/Familie.lean`, `frage_beihilfe_dritter_geburtstag_ende_mai`, `frage_beihilfe_vierundzwanzig_am_ersten`)

* Frage 1 nennt für April 2026 138,40 € ohne Einschränkung. Der Satz zeigt das nur für `amGeburtstag`. Frage 2 sagt „Für Februar 2026 ja nach beiden Lesarten“, der Satz zeigt aber nur `mitAblaufVortag`. „Wäre sie am 2. März geboren, … nach beiden Lesarten ja“: Auch hier zeigt der Satz nur `mitAblaufVortag`. Alle drei fehlenden Aussagen sind wahr (mit `decide` in einer Testdatei geprüft), stehen aber nicht im Satz.
* Frage 2 sagt „die übrigen Voraussetzungen sind erfüllt“. Dazu könnte eine Verlängerung bis 25 nach lit g, i, j oder k gehören, die das Modell nicht kennt.
* *Vorschlag:* Die Konjunktionen `grundbetragImMonat .mitAblaufVortag ⟨2023, 5, 31⟩ (monatsnummer 2026 4) = 13840`, `altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 1⟩ 24 (monatsnummer 2026 2) = true` und `altersgrenzeImMonat .amGeburtstag ⟨2002, 3, 2⟩ 24 (monatsnummer 2026 3) = true` ergänzen. In Frage 2 „keine Verlängerung nach § 2 Abs 1 lit g, i, j oder k“ hinzufügen.

**5. „Kein Kind bringt mehr als das siebente“ gilt nur für den Zuschlag** (`AustrianLawLean/FLAG/Familienbeihilfe.lean`, Befund Zeile 111)

* `zuwachs_nicht_gleichmaessig` vergleicht nur `zuschlagZuwachs`. Der Satzteil „und kein Kind bringt mehr als das siebente“ steht für sich und lässt sich als Gesamtbetrag lesen. Dann ist er falsch. Gegenbeispiel (geprüft): Ein erheblich behindertes Kind von 19 Jahren als zweites Kind erhöht den Monatsbetrag um 406,80 € (200,40 + 189,20 + 17,20), ein Neugeborenes als siebentes nur um 319,70 €.
* *Vorschlag:* „… und kein Kind bringt mehr Zuschlag als das siebente“.

**6. Frage 3: „Bleibt uns noch etwas von der Beihilfe?“ gilt nur für den Teil nach § 8 Abs 2 und 4** (`AustrianLawLean/Fragen/Familie.lean`, `frage_beihilfe_einkommen_wegfall`)

* § 5 Abs 1 Satz 2 kürzt nur „die Familienbeihilfe, die für dieses Kind nach § 8 Abs. 2 einschließlich § 8 Abs. 4 gewährt wird“. Hat die Familie weitere Kinder, bleibt der Geschwisterzuschlag für diesen Sohn ungekürzt. Die Antwort „Ja, aber nur 80 Cent“ stimmt dann nicht. Die Frage sagt nichts über Geschwister.
* *Vorschlag:* In der Frage „Er ist unser einziges Kind“ ergänzen oder in der Antwort „vom Betrag nach § 8 Abs 2 (der Geschwisterzuschlag wird nicht gekürzt)“.

**7. Absatz auf der Webseite: Qualifizierungen fehlen** (`site/befunde.md`, Absatz „Familienbeihilfe nach dem Kalender“)

* „mit Ablauf des Vortags (VwGH 95/08/0240)“ nennt nicht, dass die Entscheidung zum AlVG erging und ihre Übertragung eine Analogie ist (im Modul steht das). „macht nur bei Kindern einen Unterschied“ gilt im Modell (siehe Fund 2). „kostet jeder Euro genau einen Euro Beihilfe“ lässt „solange noch Beihilfe übrig ist“ weg und sagt nicht, dass nur der Betrag nach § 8 Abs 2 und 4 gekürzt wird. Zum Fallbeil siehe Fund 1.
* *Vorschlag:* „mit Ablauf des Vortags (VwGH 95/08/0240 zum AlVG, Analogie)“, „macht im Modell nur …“, „kostet jeder weitere Euro genau einen Euro der Beihilfe nach § 8 Abs 2 und 4, bis sie aufgebraucht ist“.

**8. Fehlender Fall: Die zwei Lesarten verschieben bei Geburt am 1. Jänner das Kalenderjahr der Kürzung nach § 5 Abs 1** (`AustrianLawLean/FLAG/Kalender.lean`, „Spannungen“ und „Nicht modelliert“; `AustrianLawLean/FLAG/Familienbeihilfe.lean`, Parameter `jahrNachNeunzehntem` von `kuerzungEuro`)

* § 5 Abs 1 kürzt in Kalenderjahren „nach dem Kalenderjahr, in dem das Kind das 19. Lebensjahr vollendet hat“. Für ein Kind, geboren am 1. Jänner 2007, ist das 19. Lebensjahr nach `mitAblaufVortag` am 31. Dezember 2025 vollendet (dann wird schon 2026 gekürzt), nach `amGeburtstag` am 1. Jänner 2026 (dann erst ab 2027). Das Beispiel über den Jahreswechsel im Modul zeigt genau diese Verschiebung für das 24. Lebensjahr. Gerade 2601/77 erging nach 95/08/0240 „zu § 5 Abs 1 FamLAG“. Hier hängt an der Lesart ein ganzes Jahr der Kürzung (bis zu 2 404,80 €), nicht nur ein Monat. Das Modul nimmt § 5 Abs 1 nur wegen § 10 Abs 2 aus. Das Jahr der Vollendung ist aber eine Altersfrage, die `FLAG.Kalender` rechnen kann.
* *Vorschlag:* Eine Funktion `jahrNachNeunzehntem (r : Vollendung) (geb : Datum) (jahr : Nat) : Bool := decide ((vollendungstag r geb 19).jahr < jahr)` mit einem Beispiel für den 1. Jänner 2007 (beide Lesarten). In der Spannung einen Satz dazu, unter „Nicht modelliert“ die Einschränkung genauer fassen („nur die Rechnung der Kürzung, nicht das Jahr der Vollendung“).

## Hinweis außerhalb der Zählung

* `site/module.md`, Zeile `FLAG/Familienbeihilfe.lean`: Die Quellenspalte nennt 2011/16/0086, aber nicht Ro 2021/16/0003, der im Kopf ebenso als Quelle steht. Wenn die Spalte vollständig sein soll, „Ro 2021/16/0003“ ergänzen.
* Der Hilfssatz `zuschlag_monoton` hat schon vor diesem Paket den Docstring „steigt … nie nicht“ (gemeint: „sinkt nie“). Das gehört nicht zu diesem Paket, kann aber bei der Gelegenheit mitkorrigiert werden.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund wurde zuerst gegen Code und RIS geprüft (§ 8 Abs 6a FLAG in `NOR40269646` nachgelesen; der Rechtssatz zu
95/08/0240 nennt tatsächlich „um 0,00 Uhr des nach § 902 Abs 2 ABGB errechneten letzten Tages“). Alle Funde treffen zu.

| Fund | Klasse | Erledigung |
|---|---|---|
| 1 | 3 | `AustrianLawLean/FLAG/Familienbeihilfe.lean`: § 8 Abs 6a wörtlich unter „Nicht modelliert“; Befund „Euro für Euro bis null“ und Docstring von `hoechstens_ein_euro_je_euro` auf „im Modell (§ 5 Abs 1)“ beschränkt, mit Hinweis auf den Sprung nach § 8 Abs 6a; Beispiel mit 389,60 € auf lit h beschränkt. Absatz in `site/befunde.md` entsprechend. |
| 2 | 3 | `AustrianLawLean/FLAG/Kalender.lean`: Abschnitt „Spannungen“ entfernt, weil die beiden Entscheidungen für den Monat nicht auseinandergehen (beide Zeitpunkte liegen im Monat des Geburtstags); neuer Abschnitt „Lesarten“: das Modell rechnet nach `Vollendung.amGeburtstag` (2601/77 und „0,00 Uhr“ in 95/08/0240), `Vollendung.mitAblaufVortag` ist als Lesart des Modells ausgewiesen, nicht als Aussage eines Gerichts; Docstrings der beiden Konstruktoren und Frage `frage_beihilfe_vierundzwanzig_am_ersten` ebenso. `spannung_erster_maerz` heißt jetzt `lesarten_erster_maerz`. Kein Issue: die Suche nach Verwaltungspraxis oder BFG ist im PR-Text als offener Punkt genannt. |
| 3 | 4 | Befund und Docstring des Beispiels: „ein Kind, das das 19. Lebensjahr spätestens 2025 vollendet hat“. |
| 4 | 4 | Die drei fehlenden Konjunktionen in `frage_beihilfe_dritter_geburtstag_ende_mai` und `frage_beihilfe_vierundzwanzig_am_ersten` ergänzt; Frage 2 nennt „keine Verlängerung nach § 2 Abs 1 lit g, i, j oder k“. |
| 5 | 4 | „kein Kind bringt mehr Zuschlag als das siebente“, mit dem Hinweis, dass mit dem eigenen Betrag ein früheres Kind mehr bringen kann. |
| 6 | 4 | Frage 3: „er ist unser einziges Kind“. |
| 7 | 4 | Absatz in `site/befunde.md` neu gefasst: „zum AlVG“, Lesart, „im Modell“, „jeder weitere Euro … der Beihilfe nach § 8 Abs 2 und 4, bis sie aufgebraucht ist“, § 8 Abs 6a. |
| 8 | 4 | `AustrianLawLean/FLAG/Kalender.lean`: `jahresverlegung`, `jahr_vortag`, `vollendungsjahr_formel` (für jedes gültige Geburtsdatum: die Lesarten trennen das Kalenderjahr der Vollendung genau bei Geburt am 1. Jänner), `nachJahrDerVollendung` (der Parameter `jahrNachNeunzehntem` aus dem Geburtsdatum) und `kuerzungsjahr_erster_jaenner` (geboren 1. Jänner 2007, 18 000 €: 2026 nach `amGeburtstag` keine Kürzung, nach `mitAblaufVortag` 788 €); § 5 Abs 1 Satz 2 im Kopf zitiert, „Nicht modelliert“ präzisiert. |
| Hinweis | – | `site/module.md`: Ro 2021/16/0003 in der Zeile von `FLAG/Familienbeihilfe.lean` ergänzt; Docstring von `zuschlag_monoton` zu „sinkt mit steigender Kinderzahl nie“ korrigiert. |
