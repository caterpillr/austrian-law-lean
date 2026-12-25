# Semantisches Review vom 25. Dezember 2026: GKTG Zahlung und Sonderfälle (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/GKTG/Zahlung.lean`, `AustrianLawLean/GKTG/Sonderfaelle.lean`, die Änderungen an `AustrianLawLean/GKTG/Amtshandlungen.lean`
und `AustrianLawLean/Fragen/Notargebuehren.lean`.

## Prüfumfang

* Zuerst Gesetzestext (GKTG §§ 1, 2, 5, 6, 8 bis 10, 12, 19, 20, 22, 24, 25; § 11 GKG), Fragentexte und Signaturen gelesen und eigene
  Antworten mit den Grenztagen notiert, dann mit dem Modell verglichen. §§ 7, 11, 13, die früheren Fassungen der §§ 8, 9, 19, 20 und
  Art XVI, XVII § 17, Art XII § 1 und Art IV wurden danach im RIS nachgelesen.
* Die Antworten zu den Grenztagen (31. 3. und 1. 4. 1971, 31. 8. und 1. 9. 1970, 31. 12. 2007 und 1. 1. 2008, genau ein Drittel) und zur
  Ermäßigung bis null (§ 11 GKG) stimmen mit dem Modell überein.
* Prüfblatt, als „no effect“ markiert: § 26 (Vollziehung), Art XVI (Umsetzung von Gemeinschaftsrecht, keine Regel für das GKTG) und
  Art XII § 1 (Inkrafttreten 1. 1. 2009 für Aufträge; § 22 Abs 1 Z 1 bleibt inhaltlich unberührt) nachgelesen: Einstufung bestätigt.
* Judikaturabfrage ‚GKTG §8‘ (Justiz) wiederholt: ein Treffer, RES0000064, wie im Prüfblatt. Der Satz aus dem Entscheidungstext zu
  13 R 305/05h in `Zahlung.lean` steht dort.
* Kein voller Bau und kein Gate. Zahlen der Gegenbeispiele mit `#eval` nachgerechnet; `tools/module_erzeugen.py --pruefen` aufgerufen.

**Funde: Klasse 1: 1, Klasse 2: 3, Klasse 3: 4, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

**1.1 § 19 Satz 2 wird ohne den Vorbehalt des § 5 gedeckelt**
`Sonderfaelle.lean`, `mehrereKommissaere`.
§ 19 Satz 1 gilt „vorbehaltlich des § 5“, und Satz 2 sagt „Dies gilt sinngemäß“, der Vorbehalt also auch. Die Funktion hat dafür keine
Eingabe und gibt immer `min gebuehren.sum deckel`. Gegenbeispiel: Gebühr des Verfahrens 3 974,20 Euro, ein Kommissär hat nach § 5 Abs 1
eine erhöhte Gebühr von 5 000 Euro, ein zweiter 1 000 Euro. Nach dem Gesetz darf die Summe den Deckel wegen der Erhöhung übersteigen, das
Modell kürzt auf 3 974,20 Euro. Weder Docstring noch „Nicht modelliert“ nennen das.
Vorschlag: Eingabe „Erhöhung nach § 5 festgesetzt“ (dann kein Deckel durch diese Funktion, `none` mit eigenem Grund) oder die Erhöhungen
getrennt als Summand neben dem Deckel führen.

## Klasse 2: Sachliche Widersprüche

**2.1 § 1 Abs 1: eine Formvorschrift ohne Rechtsfolge wird zum Ausschlussgrund**
`Sonderfaelle.lean`, `antragBestimmbar`, `antrag_einzeln`.
`antragBestimmbar true false = false`: Ein Antrag ohne Einzelverzeichnis heißt „nicht bestimmbar“. Der Text sagt nur „im Antrag sind die
Gebühren einzeln zu verzeichnen“ und nennt keine Folge (etwa ein Verbesserungsverfahren bleibt offen). AGENTS.md: Eine Ordnungsvorschrift
ohne genannte Rechtsfolge ist kein Ausschlussgrund.
Vorschlag: nur das Antragserfordernis als Voraussetzung der Bestimmung; das Einzelverzeichnis als eigenes Gebot
(`antragOrdnungsgemaess`), ohne Aussage über die Bestimmbarkeit.

**2.2 § 10 Abs 1: aus dem Schweigen wird „nein“**
`Sonderfaelle.lean`, `ersatzfaehig`, `ersatz_ermittlung`.
Für Ermittlungen ohne Ersuchen des Notars kommt `.nein`. § 10 Abs 1 zählt auf, was „stets zu ersetzen“ ist, darunter auch „sonstige
Barauslagen“; dass andere Ermittlungskosten nie zu ersetzen sind, steht nicht da (etwa vom Notar ausgelegte Kosten einer Ermittlung, um die
er nicht ersucht hat).
Vorschlag: eigener Ausgang „nach diesem Posten nicht erfasst“ (`.offen` oder `none`) und Docstring wie in § 2 („ob sie sonst zu ersetzen
sind, sagt die Stelle nicht“).

**2.3 „Nicht modelliert“ in `Amtshandlungen.lean` widerspricht dem neuen Stand**
`Amtshandlungen.lean`, Dateikopf, `## Nicht modelliert`.
Weiter unten steht unverändert: „§ 19 Satz 2 (mehrere Gerichtskommissäre). § 22 Abs 1 Z 1 außerhalb der Verlassenschaft … nur als Inventar
nach § 17 modelliert“ und „§ 8 Abs 2 … Die Nachtragsabhandlung im Modell nimmt an, dass den Notar kein Verschulden trifft“. Alle drei sind
jetzt in `Sonderfaelle.lean` (`mehrereKommissaere`, `andereSache22`, `paragraph8`, `deckelNachtrag`), und derselbe Abschnitt sagt das oben
selbst.
Vorschlag: die beiden Absätze auf den Verweis kürzen.

## Klasse 3: Unvollständig oder überzogen

**3.1 `rechtshilfe_drittel` gilt nicht „für alle Massen“**
`Sonderfaelle.lean`, `rechtshilfe_drittel`.
Der Satz hat die Masse `3 * m`, also nur durch drei teilbare Beträge; der Docstring sagt „für alle Gebühren und Massen“. Außerdem bleibt bei
sehr kleinem `ersuchte` der Betrag wegen der Aufrundung trotz Kürzung gleich.
Vorschlag: allgemein mit `3 * s ≤ masse` bzw. `masse < 3 * s`, oder „für durch drei teilbare Massen“.

**3.2 § 12 Abs 3: „Zusammenrechnen verbilligt“ ist falsch, und der Hoftarif fehlt**
`Sonderfaelle.lean`, `anerben_nicht_getrennt`, `anerben_beispiel`.
Der Satz zeigt nur, dass die Gebühr auf die Summe nie unter der Gebühr auf einen Teil liegt. Die Überschrift im Docstring behauptet mehr:
5 090 Euro und 1 Cent zusammen kosten 787,60 Euro, getrennt 585,50 + 17,10 = 602,60 Euro. Zudem betreffen anerbenrechtliche Fälle
land- und forstwirtschaftliche Höfe, wo § 13 Abs 2 naheliegt (`gebuehr13Lw`: bei 250 000 Euro 3 814,50 statt 3 974,20 Euro); Satz und
Beispiel rechnen nur mit Abs 1, ohne das als Lesart oder unter „Nicht modelliert“ zu nennen.
Vorschlag: Überschrift auf das Bewiesene kürzen; sagen, dass `anerbenGrundlage` in beide Tarife eingesetzt werden kann, oder ein
Beispiel mit § 13 Abs 2 ergänzen.

**3.3 „Außer im Fall des § 20“: stille Lesart**
`Sonderfaelle.lean`, `mehrereKommissaere`, `## Befunde`.
Die Befunde setzen den „Fall des § 20“ mit Schätzungen über mehr als ein Drittel gleich. Ebenso lesbar ist „jede Schätzung im
Rechtshilfeweg“ (dann gilt Satz 2 auch darunter nicht). `rechtshilfeFall` sagt nicht, welche Lesart der Aufrufer einsetzen soll.
Vorschlag: als **Lesart** kennzeichnen und im Docstring des Parameters nennen.

**3.4 Antwort zur vergessenen Liegenschaft ist weiter als der Rechtssatz**
`Fragen/Notargebuehren.lean`, `frage_vergessene_liegenschaft`.
Die Frage spricht von „Kosten“, die Antwort sagt „Dem Erben dürfen daraus keine Mehrkosten entstehen“. RES0000064 beschränkt das auf
Mehrkosten „betreffend den Gebührenanspruch des Gerichtskommissärs“; Barauslagen und Umsatzsteuer nach § 10 sind damit nicht beantwortet.
Vorschlag: „keine Mehrkosten bei der Gebühr“.

## Klasse 4: Kleinere Unschärfen

**4.1 Zwei Lesarten in `recht25` nicht markiert**
`Sonderfaelle.lean`, `recht25`. Dass „zwischen dem 1. September 1970 und dem Inkrafttreten“ den 1. 9. einschließt und dass „noch nicht
rechtskräftig bestimmt“ auf den Zeitpunkt des Inkrafttretens bezogen wird, sind Lesarten; markiert ist nur die zum 1. 4. 1971.

**4.2 Deckel der verschuldeten Nachtragsabhandlung ist allein kein Gebührenbetrag**
`Sonderfaelle.lean`, `deckelNachtrag`, `verschuldeter_nachtrag_deckelt`; `frage_vergessene_liegenschaft`. Der Deckel kann über der Gebühr
nach § 12 Abs 1 liegen (`deckelNachtrag .vo2023 509000 1 = 20210`, Gebühr auf das Neue allein 17,10 Euro). Es gilt der niedrigere Betrag;
die Funktion nimmt das Minimum nicht, und der Satz ist die Umkehrung der eigenen Definition. Vorschlag: im Docstring sagen und ein
Beispiel mit `min` ergänzen.

**4.3 Neue Module nicht eingebunden**
`tools/module_erzeugen.py --pruefen` meldet Fehler: In `AustrianLawLean.lean` und `site/module.md` fehlen `GKTG/Zahlung` und
`GKTG/Sonderfaelle`. So scheitert das Gate, und der Bau der Bibliothek erfasst die neuen Sätze nur über die Fragen. In `stand/` nennt
ebenfalls kein Eintrag die beiden Dateien.

**4.4 Prüfblatt und Code bei § 9 vor 2008**
Das Prüfblatt sagt „Verbücherung none“; `paragraph9` gibt `some none` (nur `none` vor dem 1. 4. 1971). Der Code entspricht seinem
Docstring; die Notiz ist ungenau.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `mehrereKommissaere` hat den Eingang *erhoeht5*; bei einer Erhöhung nach § 5 `none`. |
| 2.1 | `antragBestimmbar` liefert eine `Wertung`; fehlende Einzelverzeichnung `.offen`. |
| 2.2 | `ersatzfaehig`: Ermittlung ohne Ersuchen `.offen`. |
| 2.3 | Überholte Absätze in `GKTG/Amtshandlungen.lean` gestrichen. |
| 3.1 | `rechtshilfe_drittel` gilt jetzt für alle Massen und Schätzwerte. |
| 3.2 | ‚Verbilligt‘ gestrichen; `anerben_beide_richtungen` zeigt beide Richtungen; Hof als Grenze genannt. |
| 3.3 | ‚Fall des § 20‘ als **Lesart** markiert. |
| 3.4 | Frage auf den Gebührenanspruch beschränkt, § 10 offen. |
| 4.1 | Lesarten in `recht25` markiert. |
| 4.2 | `nachtragVerschuldet` als Minimum aus § 12 Abs 1 und Deckel, mit Beispielen beider Grenzen. |
| 4.3 | Integration erzeugt Modulliste und Modultabelle (eigener Commit). |
| 4.4 | Prüfblatt berichtigt. |
