# Zweites Review: Tir. GlBG, LGBl. Nr. 89/2026 (Entgelttransparenz, Organe, Fragen)

Vorgehen nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst die Antworten und Grenztage aus Gesetzestext, Fragen und
Signaturen bestimmt, dann mit den Modulen verglichen, zuletzt das erste Review gelesen und seine Erledigung geprüft. Keine RIS-
oder Webabfragen, nur gespeicherte Texte (20001057, Stand 29. 12. 2026). Kein Lean ausgeführt; die Gegenbeispiele folgen aus den
Definitionen. Nicht geprüft: Richtlinie (EU) 2023/970, Rechtsprechung, Materialien, der Text der Novelle selbst (nur die
konsolidierte Fassung), frühere Fassungen außer §§ 28, 47 und 56.

Kurzpfade: E = `TirGlBG/Entgelttransparenz.lean`, O = `TirGlBG/Organe.lean`, Q = `Fragen/EntgelttransparenzTirol.lean`.

## Funde

1. **Klasse 2. O `nachAblaufImAmtTir`, `funktionEndetTir`: Fortbestand über den 30. 6. 2027 hinaus.** § 88 Abs 6 Satz 2: Die am
   12. 11. 2026 amtierenden Vertrauenspersonen „bleiben bis zum Ablauf des 30. Juni 2027 im Amt“. § 53 Abs 2 lässt im Amt, bis
   neue bestellt sind. `nachAblaufImAmtTir ⟨2021, 6, 1⟩ ⟨2027, 8, 1⟩ false = some true` sagt für eine solche Person sicher „im
   Amt“, auch wenn bis dahin niemand nachbestellt ist; `funktionEndetTir .vertrauensperson false .bestellungsdauerAbgelaufen`
   ebenso „endet nicht“. Ob § 53 Abs 2 nach dem Stichtag weiterhilft, ist nach dem Wortlaut jedenfalls nicht sicher zu bejahen.
   Vorschlag: im Docstring beider Funktionen § 88 Abs 6 ausnehmen oder für Übergangspersonen ab 1. 7. 2027 `offen` bzw. „nein“
   führen (Lesart nennen).
2. **Klasse 2. O `ohneVorschlagTir`, Docstring „Für Nachbestellungen gilt das nicht“.** § 54 Abs 3 Satz 2 wendet die
   Bestellungsbestimmungen an „mit der Maßgabe …, dass die Bestellungsvorschläge unverzüglich nach dem Ersuchen der
   Landesregierung zu erstatten sind“. Damit ist nur die Zeit für den Vorschlag geändert; dass die Bestellung ohne Vorschlag
   (§ 47 Abs 1 Satz 3, § 56 lit q) bei Nachbestellungen entfiele, steht nicht da. Der Satz entscheidet eine offene Frage, und die
   Funktion kennt den Fall gar nicht (sie rechnet auch dann vier Wochen). Vorschlag: „Für Nachbestellungen verlangt § 54 Abs 3
   Satz 2 den Vorschlag unverzüglich; was das für die vier Wochen bedeutet, ist offen und nicht modelliert.“
3. **Klasse 3. Q `frage_tirol_vertrauensperson_uebergang`, O `uebergangImAmtTir`: Tirol Kliniken.** § 88 Abs 6 betrifft nur die
   „Vertrauenspersonen nach § 47 Abs. 1“; die der Tirol Kliniken (§ 47 Abs 2) gehören nicht dazu, sind aber auch im
   Landesdienst. Die Frage sagt nur „im Tiroler Landesdienst“, die Antwort „bleibt bis zum Ablauf des 30. Juni 2027“ gilt für eine
   Vertrauensperson der Kliniken nicht (für sie gelten §§ 53, 54). Vorschlag: in Frage und Docstring „außerhalb der Tirol
   Kliniken“.
4. **Klasse 3. Q `frage_tirol_ausschreibung`: Satz setzt mehr voraus als die Frage.** Die Frage schildert nur, dass kein
   Mindestgehalt genannt ist. Der Satz rechnet mit `⟨false, false, false, true⟩`, also fehlen auch Rechtsvorschriften und
   Erhöhungshinweis. Vorschlag: `⟨false, true, true, true⟩ = some [.mindestgehalt]`, oder die Frage nennt alle drei Lücken.
5. **Klasse 3. `@key` weiter als das Modell.** O `programmPflichtTir` trägt `p28/abs1/satz1`, modelliert aber nur, ob ein
   Programm zu erlassen ist: Der Sechsjahreszeitraum, die Ermittlung des Frauenanteils zum 1. Jänner jedes zweiten Jahres und die
   Anhörung der Gleichbehandlungsbeauftragten fehlen und sind nicht als nicht modelliert genannt. E `informationspflichtTir`
   trägt `p11a/t1/satz1`; die barrierefreie Bereitstellung im zweiten Halbsatz fehlt (Rest von F10 des ersten Reviews).
   Vorschlag: im Docstring bzw. unter „Nicht modelliert“ nennen.
6. **Klasse 3 (gering). E `ausschreibung_vollstaendig_gdw_tir`** entfaltet nur die Definition von `fehltInAusschreibungTir` und
   ist im Docstring nicht als solcher Satz ausgewiesen.

## Erledigung des ersten Reviews

F1 bis F4 und F6 bis F9 sind im Code umgesetzt. F5 ist umgesetzt, der neue Zusatz zu Nachbestellungen geht aber zu weit
(Fund 2). F10 ist bis auf den Halbsatz zu § 11a umgesetzt (Fund 5).

## Prüfblatt, „keine Wirkung“

Nachgelesen: § 21 (Bemessungsumstände, kein Betrag), § 29 Abs 5 (Diskriminierung wegen Naheverhältnisses; Tatbestand, den kein
Modul dieses Pakets rechnet), § 27 (Förderungsgebot nach Maßgabe des Programms; Gemeinden ohne Programm über § 56 lit e
berücksichtigt; die frühere Fassung wurde nicht verglichen). Kein Widerspruch zu den Modulen gefunden.

## Geprüft und richtig

- Schwelle „5 v.H. oder mehr“ einschließlich, Gegenrichtung `offen` als Lesart; Abhilfe ohne Schwelle; sechs Monate ab
  7. 6. 2027 bis 7. 12. 2027.
- Gemeinden: unter 50 keine Information zur Entgeltentwicklung, unter 100 weder Bericht noch Bewertung, 100 bis 149 erstmals für
  2030, 150 bis 249 erstmals für 2026, je alle drei Jahre; ab 250 jährlich.
- § 5 Abs 2 Satz 2, § 7 Abs 2, § 11b Abs 1 (Weg über Beauftragte oder Vertretung), § 88 Abs 5 (31. 3. 2028 ist ein Freitag).
- § 47 Abs 1 (22, Hälfte Frauen, ab 1. 7. 2027) und Abs 2 (eine Frau); vier Wochen Vorschlagsfrist.
- § 54 Abs 1 (Urlaub mehr als drei Monate) und Abs 2 (lit f nur für Vertrauenspersonen).
- § 56 lit e (mehr als 20 ganzjährig und Unterrepräsentation), lit q; der Befund „bleibt bei einer Person je Dienststelle“ stimmt
  mit der früheren lit h überein, die Befunde zu §§ 28 und 47 mit den früheren Fassungen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `nachAblaufImAmtTir` hat die Eingabe `uebergangsVertrauensperson`; nach dem 30. 6. 2027 bleibt sie nicht im Amt. |
| 2 | Docstring von `ohneVorschlagTir` berichtigt. |
| 3 | Frage auf Stellen außerhalb der Tirol Kliniken eingeschränkt. |
| 4 | Frage prüft nur das fehlende Mindestgehalt. |
| 5 | Docstrings nennen, was nicht abgebildet ist. |
| 6 | Satz als ausgewiesen gekennzeichnet. |
