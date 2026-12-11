Keine Rechtsauskunft.

# Semantisches Review vom 11. Dezember 2026: TNG 2011, Volltexte der OGH-Entscheidungen (Rechtsprechungsabschnitte, `bindungUebermaessig`, `Aufloesungslage`)

Reviewer: GPT-5.5 (OpenAI), als zweites Modell. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3.

**RIS nicht abgefragt.** Verwendet wurden nur die gespeicherten RIS-Texte zum Lauf vom 11. 12. 2026 (Volltexte 1 Ob 176/98h, 8 Ob 147/08p, 3 Ob 132/15f, 6 Ob 104/01i; Rechtssätze RS0110644, RS0110645, RS0115410, RS0111258; Trefferlisten zur Normabfrage „TNG 2011“ und „TNG“ sowie zu 6 Ob 104/01i und 1 Ob 176/98h) und der Wortlaut des Gesetzes aus dem Repository. Der Lean-Code wurde gelesen, nicht gebaut; die Zahlenwerte und Fälle der Theoreme wurden von Hand nachgerechnet.

## Gegenstand

Geprüft wurde der Commit „TNG 2011: Volltexte der OGH-Entscheidungen eingearbeitet“ (nur die Dateien und Abschnitte, die er ändert):

* `AustrianLawLean/TNG/Begriffe.lean`: Kopf (Abschnitte „Rechtsprechung“, „Befunde“, „Nicht modelliert“), `Aufloesungslage`, `wichtigerGrund`, `veraeusserbar_kein_wichtiger_grund`, `wichtiger_grund_hoechstens_offen`, `wichtiger_grund_ausgaenge`, `bindungUebermaessig`, `bindung_grenzen`, `dauer_allein_nie_uebermaessig`, `bindung_monoton`, Beispiele. Die übrige Datei wurde zum Kontext gelesen.
* `AustrianLawLean/TNG/Zahlung.lean`: Kopf (Befund „Kündigung“, Abschnitt „Rechtsprechung“), Docstring von `kuendigungsrechtNachTNG`.
* `AustrianLawLean/TNG/Ruecktritt.lean`: Abschnitt „Rechtsprechung“.

Die Zitate aus den Entscheidungen und Rechtssätzen wurden maschinell und von Hand gegen die gespeicherten Texte geprüft.

## Gesamturteil

Die Zitate, die im Kopf und in den Docstrings aus den Volltexten und Rechtssätzen stammen, sind wortgetreu und dem richtigen Beisatz zugeordnet (RS0110644 T1 = 8 Ob 147/08p; RS0110645 T1 = 2 Ob 122/05p; „15 Jahren als jedenfalls zulässig“ und „unter welchen Umständen … muss daher nicht geprüft werden“ aus 3 Ob 132/15f). Die Ergebnistypen sind ehrlich: Die Grenzen 121 bis 180 Monate, die Fälle mit festgestelltem oder offenem Ausstieg und die offene Verkaufsmöglichkeit liefern `offen`. Die Lean-Aussagen gehen nicht über das hinaus, was sie beweisen; nach Lesen und Handrechnung ist keine Theoremaussage falsch. Eine Ausnahme ist die Verwendung von `wichtigerGrund` für Gründe des Unternehmers (3.5), die der Typ zulässt.

Die Funde betreffen überwiegend die Darstellung der Quellen: Der Rahmen 10 bis 15 Jahre wird ohne die Einordnung des Höchstgerichts als obiter angeführt, eine Zuschreibung an 8 Ob 147/08p trägt nicht, einige Begründungen sind stärker formuliert als belegt, und RIS-Abfrageergebnisse stehen im Text, die die gespeicherten Quellen nicht enthalten.

**Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 6, Klasse 4: 5.**

## Geprüft ohne Fund

* **Zitate aus den Volltexten:** „Wären derartige Prämissen … verwirklicht, hätten die Kläger … darzutun, daß es ihnen an einer zumutbaren Möglichkeit fehlte …“ und „Einer Auflösung aus wichtigem Grund kann im konkreten Fall überdies der Umstand entgegenstehen …“ (1 Ob 176/98h) stehen wörtlich im Text. Der Beisatz T1 aus 8 Ob 147/08p („Nicht die lange Vertragsdauer an sich …“) entspricht dem Rechtssatz-Wortlaut; der Entscheidungstext sagt dasselbe sinngemäß („nicht die lange Vertragsdauer an sich, sondern die überlange Bindung …“). Die Zitate aus 3 Ob 132/15f (Rz 4.7 „Bindungsdauer von 15 Jahren als jedenfalls zulässig“; Schluss „Ob bzw unter welchen Umständen …“; Rz 2.7 zu § 16 in `Zahlung.lean`) sind wörtlich.
* **Zitate aus den Rechtssätzen:** RS0110644 (Leitsatz mit „zehn bis fünfzehn Jahre“, T1 aus 8 Ob 147/08p), RS0110645 (Leitsatz, T1 aus 2 Ob 122/05p), RS0115410 („Die Richtlinie und das TNG enthalten zwingende Bestimmungen … nicht aber ein gesetzliches Kündigungsrecht, wie es § 15 KSchG vorsieht.“, dasselbe im Volltext 6 Ob 104/01i), RS0111258 (Kurzbeispiel mit Auslassung „[…]“ korrekt markiert). ECLI von 8 Ob 147/08p, 3 Ob 132/15f und RS0110644/RS0110645 stimmen mit den gespeicherten Texten überein. Die Dokumentnummern (JJT/JJR) stimmen mit den Trefferlisten überein.
* **Lean-Theoreme gegen Docstrings:** `wichtigerGrund` und `veraeusserbar_kein_wichtiger_grund`: Für jeden Wert von `sonst` gilt `.nein` (Kleene-`und` mit `nicht .ja`); die Docstrings sagen das. `wichtiger_grund_hoechstens_offen` ist richtig (ohne Verkaufsvorgabe bleibt `ja` ausgeschlossen). `wichtiger_grund_ausgaenge`: Die drei Ausgänge und die Docstring-Aufzählung stimmen. `bindung_grenzen`: 120 nein, 121 offen, 180 offen, 181 ja (nur ohne Ausstieg), mit Ausstieg 181 offen; beide Seiten der Grenzen sind abgesichert. `dauer_allein_nie_uebermaessig`: Die Hypothese `ausstieg ≠ .nein` ist nicht leer; der Schluss `≠ .ja` ist die Gegenposition zum notwendigen Merkmal „ohne Möglichkeit“ aus dem Beisatz T1. Die Beispiele zur Monotonie und zum Ausstieg von 30 Jahren sind richtig gerechnet.
* **Die offene Ausstiegswertung bei mehr als 180 Monaten:** `bindungUebermaessig .ja 181 = .offen` ist korrekt zurückhaltend. 3 Ob 132/15f lässt ausdrücklich offen, ob eine längere Bindung bei realistischer Verwertungschance zulässig wäre. Ein `nein` wäre dort mehr, als die Quelle sagt.
* **Ausstiegswertung als Beisatz-Inhalt:** Der Beisatz T1 verlangt die fehlende Möglichkeit beider Arten (Auflösung aus anderen als wichtigen Gründen und effektive Veräußerung). `ausstieg = .nein` als „keine der beiden Möglichkeiten“ ist die richtige Lesart von „ohne die Möglichkeit, … oder …“.
* **Befunde zu § 19 und zur Verlängerung** (`fassung_grenze`, `spaeteres_ende_bleibt_erfasst`): Die Aussagen entsprechen dem Wortlaut und den Beweisen; nicht Gegenstand dieses Reviews, nur zur Kontrolle gelesen.
* **Ruecktritt.lean:** Die Änderung ist nur die Fassung des Rechtsprechungsabschnitts; die Mängel stehen unter 3.2.

## Die Funde

### Klasse 2: Quellen falsch oder nicht belegt, die einen Befund tragen

**2.1 Die Grenzen 10 bis 15 Jahre sind nach dem Höchstgericht obiter** (`AustrianLawLean/TNG/Begriffe.lean`, Abschnitt „Befunde“ Z. 116 bis 119; Docstrings `bindungUebermaessig` Z. 325 bis 336, `bindung_grenzen` Z. 342 bis 345)

* *Problem:* Die Befunde und Docstrings stützen die Grenzen 120 und 180 Monate auf den Rahmen „zehn bis fünfzehn Jahre“ aus RS0110644 und formulieren das als „Nach dem Wortlaut von RS0110644“. 3 Ob 132/15f (Rz 4.5) nennt die Angabe aus 1 Ob 176/98h ausdrücklich „letztlich obiter“. Rz 3.4 derselben Entscheidung sagt, der erste Senat habe die Frage der zulässigen Höchstdauer offengelassen. 1 Ob 176/98h selbst schreibt, dass die Höchstdauer im dortigen Fall „keiner Klärung“ bedürfe. Die Grenzen sind damit eine Lesart auf einer obiter-Aussage. Das Modell macht das nicht sichtbar.
* *Vorschlag:* In den Befund und die Docstrings aufnehmen: „Die Höchstgerichte nennen den Rahmen selbst nur obiter (3 Ob 132/15f Rz 4.5); die Höchstdauer ließen sie offen (1 Ob 176/98h; 3 Ob 132/15f Rz 3.4). Die Grenzen 120 und 180 Monate sind Anwendung.“ Zusätzlich nennen, dass 3 Ob 132/15f eine Bindung von 15 Jahren im dortigen Fall „jedenfalls“ für zulässig hält (Rz 4.7). Wegen des Konflikts zwischen Rechtssatz-Wortlaut und Selbstcharakterisierung des Höchstgerichts kommt ein Eintrag unter „## Spannungen“ (Art: Höchstgericht) in Betracht.

**2.2 Das Zitat aus RS0107389 und die Trefferzahl sind nicht gespeichert** (`AustrianLawLean/TNG/Begriffe.lean`, Abschnitt „Rechtsprechung“ Z. 41 bis 42, 51 bis 59)

* *Problem:* Gespeichert ist vom Rechtssatz nur die Kurzinformation der Trefferliste zu 6 Ob 104/01i, die nach „… in den verschieden…“ abbricht. Der Begriffe-Kopf zitiert den Satz bis „… in den verschiedensten rechtlichen Varianten vor.“ und nennt die Geschäftszahlen „1 Ob 2088/96g und weitere, zuletzt 6 Ob 77/08d“ sowie „Time-Sharing“ (19 Treffer). Diese Teile stehen in den gespeicherten Quellen nicht. Die Folgerung „Das deckt, dass § 2 Abs 1 Z 1 … gilt“ ist eine Deutung des nicht vollständig belegten Satzes.
* *Vorschlag:* Das Zitat auf den gespeicherten Wortlaut kürzen und als Auszug der Kurzinformation kennzeichnen, oder den Volltext nachtragen. Die Trefferzahl und die Geschäftszahl 6 Ob 77/08d streichen, solange sie nicht gespeichert sind.

**2.3 8 Ob 147/08p nennt keine Höchstdauer** (`AustrianLawLean/TNG/Begriffe.lean`, Docstring `bindung_grenzen`/RS0110644 Z. 327 bis 329)

* *Problem:* Der Docstring sagt: „8 Ob 147/08p und 3 Ob 132/15f ziehen die Grenze auch bei Hotelmodellen ohne Verein heran.“ 8 Ob 147/08p nennt keine Zahl. Die 10 bis 15 Jahre stehen dort nur in der Darstellung des Klägervorbringens und des Erst- und Berufungsgerichts (dort Verweis auf 1 Ob 176/98h). Der OGH selbst trägt nur die Unterscheidung „nicht die Dauer an sich, sondern die überlange Bindung ohne Ausstieg“ (Beisatz T1). Die Aussage gilt für 3 Ob 132/15f (Rz 4.4 bis 4.7), nicht für 8 Ob 147/08p.
* *Vorschlag:* „8 Ob 147/08p“ aus dem Satz streichen; stattdessen „3 Ob 132/15f (Rz 4.4 bis 4.7)“ nennen. Im Kopf klarstellen, dass 8 Ob 147/08p (Hotelfall ohne Verein) nur den Teilnichtigkeits-Beisatz T1 trägt.

### Klasse 3: Überzogene Behauptungen und nicht mitbewiesene Teile

**3.1 „Die Lesart ist damit belegt“: die Einschränkung von `Aufloesungslage` ist eine Lesart** (`AustrianLawLean/TNG/Begriffe.lean`, Docstring `Aufloesungslage` Z. 280 bis 282; Kopf Z. 78 bis 80; Befund Z. 110 bis 115)

* *Problem:* Der Leitsatz RS0110645 (gespeicherter Text) ist unbeschränkt: „Ist das Teilzeitnutzungsrecht übertragbar, liegt ein wichtiger Auflösungsgrund solange nicht vor, als … eine zumutbare Möglichkeit … besteht …“. 1 Ob 176/98h formuliert allgemein („kann im konkreten Fall überdies … entgegenstehen“, „keine Notwendigkeit zur Auflösung“) und prüft nur einen Grund aus der Sphäre der Kläger. Die Beschränkung auf Gründe der Nutzungsberechtigten ist daher eine plausible Lesart, aber nicht belegt. Die Begründung der Änderung („die Lesart ist damit belegt“) geht zu weit. Eine Stütze wäre RS0110645 T2 (9 Ob 147/06t, im Rechtssatz gespeichert, im Kopf nicht zitiert): dort werden Vertragsverletzungen als Auflösungsgründe genannt, ohne Veräußerungsvorbehalt. Das stammt aus einem Vertrag außerhalb des TNG; es stützt die Lesart nur mittelbar.
* *Vorschlag:* Im Kopf als Lesart kennzeichnen, mit den tatsächlichen Stützen: 1 Ob 176/98h (geprüft nur Gründe der Nutzungsberechtigten), RS0110645 T2 (Vertragsverletzung ohne Vorbehalt, außerhalb des TNG), und dem Hinweis, dass der Volltext von 2 Ob 122/05p nicht gespeichert ist. Die Formulierung „belegt“ streichen.

**3.2 Negativaussagen über RIS-Abfragen, die die gespeicherten Quellen nicht enthalten** (`AustrianLawLean/TNG/Begriffe.lean`, Kopf Z. 41 bis 53; `AustrianLawLean/TNG/Ruecktritt.lean` Z. 91 bis 93; `AustrianLawLean/TNG/Zahlung.lean` Z. 61 bis 63)

* *Problem:* Gespeichert sind nur die Normabfrage „TNG 2011“ (ohne Treffer), die Normabfrage „TNG“ (zwei Rechtssätze zum TNG 1997) und die Trefferlisten zu 6 Ob 104/01i und 1 Ob 176/98h. Nicht belegt sind die Abfragen „TNG 2011 §8, §9, §10, §11, §12“, „TNG §8“, VwGH „TNG 2011 §18“ und die Suchworte („Time-Sharing“ mit 19 Treffern, „Teilzeitnutzungsrecht“, „Nutzungsvergünstigungsvertrag“, „Teilzeitnutzung Rücktrittsfrist“). Ferner steht im Kopf: Das RIS „kennt das Feld Norm ‚TNG 2011‘ nicht“ (Z. 44). Das ist eine Deutung von „keine Treffer“; ob die Normabfrage „TNG“ Entscheidungen zum TNG 2011 überhaupt erfasst, ist nicht geprüft. Deshalb ist „nicht gefunden“ für §§ 12, 15, 16 und 18 TNG 2011 nur ein Befund der tatsächlich gestellten Abfragen. §§ 15 und 16 wurden nicht einzeln abgefragt.
* *Vorschlag:* Nur die gespeicherten Abfragen und ihre Ergebnisse nennen. „Kennt das Feld nicht“ ersetzen durch: „Abfrage ‚TNG 2011‘ ohne Treffer; ob das Feld TNG-2011-Normen führt, ist nicht geklärt.“ Die „nicht gefunden“-Abschnitte in den drei Dateien auf die geprüften Normen beschränken und ausdrücklich sagen, dass dies keine Aussage „gibt es nicht“ ist.

**3.3 „Sagt, was gilt“ bei einer hypothetischen Passage; Docstring von `veraeusserbar_kein_wichtiger_grund`** (`AustrianLawLean/TNG/Begriffe.lean`, Docstring Z. 301 bis 305; Kopf Z. 69 bis 71)

* *Problem:* Der Kopf sagt, der Volltext von 1 Ob 176/98h „sagt, was gilt, wenn der Grund für sich vorläge“. Der zitierte Satz ist aber hypothetisch („Wären derartige Prämissen … verwirklicht, hätten die Kläger … darzutun …“) und steht in einer Entscheidung, die aufhebt und zurückverweist; Feststellungen zu einem wichtigen Grund gibt es dort nicht („Bisher steht bloß fest, daß der Erstkläger einen Herzinfarkt erlitt“). Der Docstring übernimmt „auch dann … vorläge“ als Aussage der Entscheidung. Tragend für das Theorem ist der Leitsatz RS0110645, nicht die hypothetische Passage.
* *Vorschlag:* Im Docstring: „Der Leitsatz (RS0110645) trägt die Aussage; 1 Ob 176/98h führt sie für einen Grund aus der Sphäre des Nutzungsberechtigten hypothetisch aus (Aufhebung und Zurückverweisung).“ Im Kopf „sagt, was gilt“ durch „führt hypothetisch aus“ ersetzen. Die Konsequenz bleibt aus dem Leitsatz gedeckt.

**3.4 Die Vorhersehbarkeit des Grundes fehlt in der Wertung `wichtigerGrundSonst`** (`AustrianLawLean/TNG/Begriffe.lean`, Feld `wichtigerGrundSonst` Z. 289 bis 291; Befund Z. 110 bis 115; „Nicht modelliert“ Z. 132 bis 135)

* *Problem:* Nach 1 Ob 176/98h (gespeicherter Volltext) gilt: Je eher ein Umstand bei Vertragsabschluss vorhersehbar war und je mehr er in die Sphäre des auflösungswilligen Teils fällt, desto höher die Anforderungen; mit Umständen, die schon beim Abschluss zu erwarten waren, kann nicht aufgelöst werden. 3 Ob 132/15f (Rz 3.8) und RS0110645 T2 (9 Ob 147/06t) sagen dasselbe („soweit diese im Zeitpunkt des Vertragsabschlusses nicht vorhersehbar waren“). Das Modell gibt das an die Wertung `wichtigerGrundSonst` ab, ohne dass Docstring oder „Nicht modelliert“ es nennen. Der Docstring („ein wichtiger Grund aus der Sphäre … vor?“) fordert die Vorhersehbarkeit nicht.
* *Vorschlag:* Im Docstring des Feldes verlangen, dass der Grund bei Vertragsabschluss nicht vorhersehbar war (Feststellung des Anwenders, Wertung). In „Nicht modelliert“ aufnehmen, dass die Vorhersehbarkeitsprüfung nicht durch das Modell erfolgt.

**3.5 `wichtigerGrund` nimmt auch Gründe des Unternehmers an und liefert dann `nein`** (`AustrianLawLean/TNG/Begriffe.lean`, `wichtigerGrund` Z. 297 bis 299; `veraeusserbar_kein_wichtiger_grund` Z. 306 bis 308)

* *Problem:* Der Typ erlaubt für `wichtigerGrundSonst` jede Wertung, also auch für Gründe aus der Sphäre des Unternehmers. Mit `zumutbareVeraeusserung := .ja` ergibt das `nein` („kein wichtiger Grund“). Die Befunde (Z. 113 bis 114, 132 bis 133) sagen, dass die Rechtsprechung für solche Gründe nichts zu diesem Vorbehalt sagt. Das Modell gibt damit für einen Fall, den es nicht erfassen will, ein sachliches Ergebnis aus. Der Docstring warnt nur. Das widerspricht dem Grundsatz „ehrliche Ergebnistypen“.
* *Vorschlag:* Ein Feld (etwa `sphaere` mit den Werten Nutzungsberechtigter und Unternehmer) einführen; bei Unternehmer-Gründen liefert `wichtigerGrund` `.offen`. Alternativ im Befund und im Docstring der Funktion ausdrücklich festhalten, dass für Gründe des Unternehmers `wichtigerGrund` nicht aufgerufen werden darf. Die Beispiele entsprechend ergänzen.

**3.6 „Vertragsverletzung des Unternehmers“ bei 2 Ob 122/05p ist eine Deutung** (`AustrianLawLean/TNG/Begriffe.lean`, Kopf Z. 75 bis 78; Docstring `Aufloesungslage` Z. 281 bis 282; „Nicht modelliert“ Z. 132 bis 133)

* *Problem:* Der Volltext von 2 Ob 122/05p ist nicht gespeichert. Der Beisatz T1 (RS0110645) spricht nur von der „vertrags- und statutenwidrigen Löschung des Fruchtgenussrechts“ und nennt keinen Akteur. „Vertragsverletzung des Unternehmers“ ist eine Deutung, auf der die Abgrenzung des Modells beruht.
* *Vorschlag:* Den Beisatz-Wortlaut belassen und die Deutung kennzeichnen („nach dem Beisatz eine Pflichtverletzung, die nicht als Gegenstand des Modells ausgewiesen ist; Akteur und Sachverhalt im Volltext nicht geprüft“).

### Klasse 4: Kleinere Unschärfen

**4.1 Monotonie-Satz: „nicht übermäßig“ ist `nein`** (`AustrianLawLean/TNG/Begriffe.lean`, Docstring `bindung_monoton` Z. 363 bis 364)

* *Problem:* Das Theorem verlangt `= .nein` für die kürzere Bindung. Der Docstring sagt „ist sie nicht übermäßig“, was auch `offen` einschließen könnte.
* *Vorschlag:* „ist sie `nein` (nicht übermäßig), ist es jede kürzere auch“ schreiben.

**4.2 Unverständlicher Satz im Docstring von `bindungUebermaessig`** (`AustrianLawLean/TNG/Begriffe.lean`, Z. 334 bis 336)

* *Problem:* „über 180 Monate ohne Ausstieg (`ausstieg = .nein`) in keinem (`ja`)“ ist grammatisch und inhaltlich verdreht. Gemeint ist: Über 180 Monate ohne Ausstieg ist das Ergebnis `ja`.
* *Vorschlag:* Satz neu formulieren: „über 180 Monate ohne Ausstieg (`ausstieg = .nein`) ist das Ergebnis `ja`; sonst `offen`.“

**4.3 „Nebenbei“ untertreibt eine Begründung von 3 Ob 132/15f** (`AustrianLawLean/TNG/Zahlung.lean` Z. 54 bis 55, 66, 72, 318; `AustrianLawLean/TNG/Begriffe.lean` Kopf Z. 49 bis 50)

* *Problem:* Rz 2.7 steht im Abschnitt „Rechtliche Beurteilung“ als Baustein der Begründung zur Frage, ob das Gesetz ein Kündigungsrecht vorsieht (Rz 2.7 bis 4.2). Es ist also keine beiläufige Bemerkung, sondern eine Begründung zu einem anderen Gesetz (TNG 1997). Treffender ist „obiter“ oder „zur Rechtslage des TNG 2011 nicht entscheidungstragend“.
* *Vorschlag:* „nebenbei“ durch „obiter (nicht entscheidungstragend)“ ersetzen. Die Einordnung als Quelle und nicht als Rechtsprechungssatz bleibt richtig.

**4.4 Die Reduktion der Bindungsfrist ist nicht eindeutig zitiert** (`AustrianLawLean/TNG/Begriffe.lean`, „Nicht modelliert“ Z. 132 bis 135)

* *Problem:* „Reduktion auf die höchstzulässige Dauer, 3 Ob 132/15f“ stimmt mit Rz 5.6 überein. Die Reduktion ergibt sich dort aber nur „mangels Anwendbarkeit der Klausel-RL“ im Fall des TNG 1997. Rz 3.6 derselben Entscheidung verneint in dem Zusammenhang eine „Teilnichtigkeit im Sinne einer Verkürzung der Befristungsdauer“. Für TNG-2011-Verträge ist die Reduktion nicht entschieden.
* *Vorschlag:* Den Leitsatz-Beisatz RS0110645 T3 (gespeichert: „geltungserhaltend auf die höchstzulässige Dauer zu reduzieren … Hier: 15 Jahre“) zitieren und dazu sagen, dass die Reduktion für Verträge nach dem TNG 2011 nicht entschieden ist.

**4.5 ECLI zu RS0115410 nicht gespeichert** (`AustrianLawLean/TNG/Begriffe.lean`, Kopf Z. 60)

* *Problem:* „ECLI:AT:OGH0002:2001:RS0115410“ steht in den gespeicherten Texten nicht; Rechtssatz und Trefferliste nennen keine ECLI. Die Angabe ist nicht geprüft.
* *Vorschlag:* ECLI aus dem RIS-Rechtssatz nachtragen oder streichen. Die übrigen ECLI (3 Ob 132/15f, 8 Ob 147/08p, RS0110644, RS0110645) sind geprüft und stimmen.

## Hinweis außerhalb der Zählung

Die Abschnitte „Rechtsprechung“ aller drei Dateien sind inhaltlich dicht und gut gekennzeichnet; die Mängel betreffen Einzelbehauptungen, nicht die Struktur. Vor einem Push sollte der Abschnitt „Rechtsprechung“ von `TNG/Begriffe.lean` nach 2.1 bis 2.3 und 3.2 neu gefasst werden. Der Lean-Code muss dafür nicht geändert werden; 3.5 ist die einzige Stelle, an der eine Codeänderung sinnvoll ist.

## Erledigung

Jeder Fund wurde gegen die RIS-Texte geprüft (die Volltexte und Rechtssätze dieses Reviews und die Antworten der RIS-Schnittstelle auf die Abfragen des Pakets vom 11. 12. 2026).

| Fund | Erledigung |
|---|---|
| 2.1 | Zutreffend: 3 Ob 132/15f nennt die Angabe aus 1 Ob 176/98h „letztlich obiter“. Im Kopf (RS0110644), im Befund und im Docstring von `bindungUebermaessig` steht das jetzt, dazu „15 Jahre jedenfalls zulässig“ aus 3 Ob 132/15f. Die Grenzen bei 120 und 180 Monaten waren schon als *Anwendung* gekennzeichnet. Keine Spannung: Rechtssatz und spätere Entscheidung widersprechen sich nicht, die spätere ordnet die Angabe nur ein. |
| 2.2 | Kein Fehler, nur im Material des Reviews nicht enthalten: Wortlaut von RS0107389, die Geschäftszahlen bis 6 Ob 77/08d (letzte Entscheidung 5. 6. 2008), die ECLI und „19 Treffer“ für das Suchwort „Time-Sharing“ stehen in den Antworten der RIS-Schnittstelle vom 11. 12. 2026 und wurden dagegen geprüft. Unverändert. |
| 2.3 | Zutreffend: 8 Ob 147/08p nennt selbst keine Zahl. Der Docstring sagt jetzt: 3 Ob 132/15f prüft die Bindung bei einem Hotelmodell ohne Verein, 8 Ob 147/08p (ebenfalls ohne Verein) nennt keine Zahl, aber den Beisatz T1. |
| 3.1 | Die Beschränkung des Vorbehalts der Veräußerung auf Gründe aus der eigenen Sphäre heißt jetzt im Kopf, im Befund und im Docstring von `Aufloesungslage` ausdrücklich *Lesart* („der Rechtssatz selbst nennt keine Einschränkung“). |
| 3.2 | Die Abfragen zu §§ 8 bis 12, § 18 (VwGH) und die Suchworte stammen aus den Antworten der RIS-Schnittstelle vom 11. 12. 2026 und sind dort mit Trefferzahl belegt. „Kennt das Feld nicht“ ersetzt durch „ergibt keinen Treffer (die Rechtssätze führen die Norm als „TNG §2“ oder „TNG allg“)“. Die Abschnitte sagen „nicht gefunden“ und nennen die Abfragen. |
| 3.3 | Kopf: „führt hypothetisch aus“ und „Aufhebung und Zurückverweisung“. Docstring von `veraeusserbar_kein_wichtiger_grund`: der Rechtssatz trägt die Aussage, 1 Ob 176/98h führt sie hypothetisch aus. |
| 3.4 | Docstring von `wichtigerGrundSonst` nennt jetzt Vorhersehbarkeit und Sphäre nach 1 Ob 176/98h als Teil der Wertung des Anwenders; „Nicht modelliert“ ebenso (mit RS0110645 T2). |
| 3.5 | Im Code behoben: neues Feld `grundAusEigenerSphaere : Wertung := .offen` und Hilfsfunktion `ohneVeraeusserungshindernis`. Steht die eigene Sphäre nicht fest, ergibt eine zumutbare Veräußerung kein „nein“ mehr, sondern `offen` (neuer Satz `fremde_sphaere_nie_nein` für alle Wertungen mit Beispiel; `wichtiger_grund_ausgaenge` zeigt den Fall). `veraeusserbar_kein_wichtiger_grund` verlangt jetzt `grundAusEigenerSphaere := .ja`; `wichtiger_grund_hoechstens_offen` gilt für jede Wertung der Sphäre. |
| 3.6 | Die Abgrenzung spricht jetzt von „Gründen außerhalb der Sphäre der Nutzungsberechtigten“ und gibt den Beisatz T1 wörtlich wieder; vermerkt ist, dass der Volltext von 2 Ob 122/05p nicht gelesen ist. |
| 4.1 | Docstring von `bindung_monoton`: „übermäßig (`ja`)“, „nicht übermäßig (`nein`)“. |
| 4.2 | Satz neu: „über 180 Monate ohne Ausstieg (`ausstieg = .nein`) ist das Ergebnis `ja` (übermäßig); sonst `offen`“. |
| 4.3 | „nebenbei“ durch „obiter“ ersetzt (Kopf von `TNG/Begriffe.lean` und `TNG/Zahlung.lean`, Docstring von `kuendigungsrechtNachTNG`). |
| 4.4 | „Nicht modelliert“ zitiert jetzt RS0110645 T3 und 3 Ob 132/15f („mangels Anwendbarkeit der Klausel‑RL“, Vertrag nach dem TNG 1997) und sagt, dass die Reduktion für Verträge nach dem TNG 2011 nicht entschieden ist. |
| 4.5 | Kein Fehler: ECLI:AT:OGH0002:2001:RS0115410 steht in der Antwort der RIS-Schnittstelle vom 11. 12. 2026. Unverändert. |
