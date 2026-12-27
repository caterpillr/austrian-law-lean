# Semantisches Review vom 26. Dezember 2026: WWFSG Begriffe, Neubauförderung und Sanierung (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.
Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WWFSG/Grundbegriffe.lean`, `AustrianLawLean/WWFSG/Neubau.lean`, `AustrianLawLean/WWFSG/Sanierung.lean`,
`AustrianLawLean/Fragen/WWFSGSanierung.lean` (Gesetzesnummer 20000049).

## Prüfumfang

* Zuerst Normtext, Fragen (ohne Antworten) und Signaturen, dann Vergleich mit dem Modell.
* Als ohne Wirkung geführte Stellen nachgelesen: §§ 8, 30, 37, 40, 43, 45, 55, 58 (Folge: 3.5, 4.6, 4.7).
* Übergangsbestimmungen erstmals gelesen (LGBl. für Wien im Volltext, RIS, 26. Dezember 2026):
  * Nr. 69/2018 Art. VI und VII: Art. V (WWFSG) gilt ab drei Monate nach Kundmachung (21. März 2019). Altes Recht für **anhängige
    Verfahren** und bereits zugesicherte Förderungen (§§ 29, 56).
  * Nr. 7/2024 Art. IV und § 19 WrWbG (Art. I): ab 1. März 2024; Übergangsregeln nur zur Wohnbeihilfe. § 53 Abs 2 ist nicht geändert. Kein
    modelliertes Ergebnis betroffen.
  * Nr. 9/2024 Art. II: ab 1. März 2024. Abs 2: altes Recht für bereits zugesicherte Förderungen im Sinne des § 56 (abweichend § 69 Abs 2).
    Abs 3: auch für Ergänzungsförderungen zu Hauptzusicherungen vom 25. Juni 2013 bis 29. Februar 2024. **Ändert Ergebnisse** (2.2).
  * Nr. 42/2024 Art. II: ab 1. Jänner 2025; altes Recht für bereits zugesicherte Förderungen. Der Wortlaut im Modul stimmt.
  * Nr. 44/2025 Art. II: ab 1. Jänner 2026. Abs 3: neues Recht für anhängige, noch nicht genehmigte Ansuchen; Abs 4: altes Recht für
    Zugesichertes. Das passt zum Tag `zusicherung`, kein modelliertes Ergebnis ändert sich. Geändert sind § 2 Z 15a lit b, § 5 Z 1
    **zweiter Satz** (nicht der Satz zum laufenden Bauzins), § 35a (neu), § 57 Z 7, § 79a.
* Rechtsprechung: Abfrage zu § 2 (VwGH) wiederholt, 32 Treffer wie angegeben (die ersten 10 angesehen).
* Gegenbeispiele zu 1.1, 2.1 bis 2.3 und 4.8 mit `#eval` nachgerechnet. Kein Gate, kein Gesamtbau.

## Gesamturteil

Die Förderungswerber, die Schwellen und die meisten Ausnahmen stimmen mit dem Text. Vor dem PR zu beheben: eine um einen Tag
falsche Grenze bei den Rechnungen, die 40/20/15 Jahre am Jahrestag, der Ausschluss des Eigentümers eines Kleingartenwohnhauses und die
Übergangsbestimmung der Novelle LGBl. 9/2024.

## Klasse 1: Ungleichungen und Rundung

### 1.1 `Sanierung.rechnungJungGenug`: ein Tag zu viel bleibt `offen`

Der dritte Zweig prüft `Datum.le antrag (plusMonate (rechnung + 1 Tag) 6)`. Rechnung 28. Februar 2026, Antrag 1. September 2026:
Vorwärts endet die Frist am 28. August, rückwärts reicht sie am 1. September nur bis 1. März. Nach beiden Rechnungen ist die Rechnung zu
alt, das Modell gibt `offen`. Ebenso Rechnung 31. Jänner 2026, Antrag 1. August 2026.

**Behebung:** im dritten Zweig `Datum.lt` statt `Datum.le`; Beispiel „31. August offen, 1. September nein“ ergänzen.

## Klasse 2: Widerspruch zum Text

### 2.1 `Grundbegriffe.laeuft`, `widmungsanteilGefoerdert`, `Sanierung.sanierungGefoerdert`: Frist schon am Jahrestag um

Lesart (3) in `Grundbegriffe` sagt „wie Fristen nach § 902 Abs 2 ABGB“ und „am Jahrestag selbst ist die Frist abgelaufen“. Nach § 902
Abs 2 endet eine Jahresfrist an dem Tag, der durch seine Zahl dem Ereignistag entspricht; dieser Tag gehört noch zur Frist. So rechnet
auch das Paket selbst bei § 26 Abs 3 (`baubewilligungFrisch`) und § 59.
Gegenbeispiele: `widmungsanteilGefoerdert ⟨2060,1,1⟩ ⟨2020,1,1⟩ = some false` (richtig: noch gefördert); `laeuft ⟨2064,3,2⟩
(.beitrag false ⟨2024,3,2⟩ true) = .nein` (richtig: die 40 Jahre laufen noch, also wie am Vortag `offen`). Die Sätze
`gefoerdert_beitrag_grenze` und die Beispiele zu lit e und Z 9 legen den falschen Tag fest.

**Behebung:** `abgelaufen := Datum.lt (plusJahre g n) tag`, lit e `Datum.le tag (plusJahre gewaehrt 40)`; Grenzbeispiele um einen Tag
verschieben, Lesart (3) berichtigen.

### 2.2 `Sanierung`: LGBl. 9/2024 Art. II Abs 2 und 3 fehlt

`sanierungGefoerdert`, `laufzeitZulaessig`, `eigenmittelNachweisRechtzeitig`, `rechnungJungGenug`, `altGenug`, `foerderbareKosten`,
`geringeVerbesserungFoerderbar`, `istWohnhaus` und `wohnungFlaeche` schalten nach dem Tag des Ereignisses (Antrag, Nachweis,
Beurteilung), nicht nach dem Tag der Zusicherung. Für vor dem 1. März 2024 Zugesichertes gilt aber das bisherige Recht, ebenso für
spätere Ergänzungsförderungen zu Hauptzusicherungen ab 25. Juni 2013. Gegenbeispiel: `sanierungGefoerdert ⟨2030,1,1⟩ ⟨2020,1,1⟩ false
= some .ja` wendet die 15 Jahre neuer Fassung auf einen 2020 gewährten Zuschuss an; das Modell darf dort nichts sagen.

**Behebung:** allen diesen Funktionen den Tag `zusicherung` (ohne Zusicherung: Tag der Beurteilung; bei Ergänzungsförderung: Tag der
Hauptzusicherung) als Schalter geben und davor `none`; § 34 Z 9 am Tag der Gewährung bzw. Zusicherung schalten. Kopf („nicht gelesen“)
berichtigen.

### 2.3 `Sanierung.werberZulaessig`: Eigentümer eines Kleingartenwohnhauses ist „nein“

`.kleingarten .liegenschaftseigentuemer` gibt `some false`, ebenso Bauberechtigter, Verwalter, Eigentümergemeinschaft. § 35 Z 1 nennt
sie für Maßnahmen „an und in Gebäuden“, und § 33 Abs 1 zählt Kleingartenwohnhäuser zu den Gebäuden. Z 5 gibt dem Nutzungsberechtigten
ein eigenes Recht, schließt Z 1 aber nicht aus.

**Behebung:** `.kleingarten` für die Personen der Z 1 wie `.gebaeude` behandeln (oder `none`, mit Lesart im Doc-Kommentar).

## Klasse 3: überzogene oder unvollständige Ergebnisse

### 3.1 `werberZulaessig`: Eigentümer in der selbst benützten Wohnung

`.wohnung .liegenschaftseigentuemer false` gibt `some false`, obwohl § 35 Z 4 dem „Eigentümer (Miteigentümer)“ innerhalb der selbst
benützten Wohnung die Förderung eröffnet. Das hängt allein daran, welchen Konstruktor der Aufrufer wählt.
**Behebung:** `.liegenschaftseigentuemer (selbstBenuetzt : Bool)` oder eine Eingabe, die Z 4 mitprüft.

### 3.2 `ausgeschlossen`: `nein` ohne § 33 Abs 3 Z 2

`Sanierung.ausgeschlossen` sagt `.nein`, ohne Z 2 (diplomatische Nutzung) zu prüfen.
**Behebung:** Z 2 als Feld der `Ausschlusslage` aufnehmen.

### 3.3 `geringeVerbesserungFoerderbar`: „nur“ wird zu „ja“

§ 38 Satz 2 („dürfen nur im Zusammenhang mit … gefördert werden“) nennt eine notwendige Bedingung; das Modell gibt `some true`, sobald
sie erfüllt ist. **Behebung:** `Wertung` mit `.nein` ohne Zusammenhang und `.offen` sonst, oder Name und Doc-Kommentar auf „nicht durch
§ 38 gesperrt“.

### 3.4 `Grundbegriffe.heimNutzflaeche`: Höchstbetrag als fester Wert

§ 2 Z 9a sagt „Zuschlag … maximal 75 vH“; wie hoch der Zuschlag ist, sagt Z 9a nicht. Das Modell setzt ihn gleich der Fläche der anderen
Räume (gedeckelt). **Behebung:** als Höchstfläche benennen (`heimNutzflaecheHoechstens`) oder die Annahme im Doc-Kommentar ausweisen.

### 3.5 `Grundbegriffe` und `Neubau`: LGBl. 69/2018 Art. VII erfasst auch anhängige Verfahren

Beide Köpfe nennen nur die zugesicherten Förderungen. Für am 21. März 2019 anhängige, später zugesicherte Ansuchen liefern
`grundkostenAngemessen`, `bauzinsAngemessen` und `widmungsanteilGefoerdert` neues Recht (etwa `.nein` bei den 188 Euro, die für sie nicht
gelten). **Behebung:** Satz im Kopf ergänzen und `zusicherung` als „Zusicherung, bei am 21. März 2019 anhängigen Verfahren ein Tag davor“
beschreiben, oder eine Eingabe `anhaengig2019`. Außerdem die Sätze „nicht gelesen/nicht geprüft“ in allen drei Köpfen nachziehen
(1. März 2024: LGBl. 7/2024 und 9/2024; 1. Jänner 2026: LGBl. 44/2025).

## Klasse 4: kleinere Unschärfen

* 4.1 `Neubau.pauschaleRahmen`: Die Untergrenze wird abgerundet und lässt Beträge unter 25 vH zu (ausgewiesen). Besser aufrunden;
  `pauschale_bandbreite` sagt über die 25 vH nichts.
* 4.2 `Neubau`, ‚Geltungsbeginn‘: `zusammenstellungZulaessig`, `veraeusserungsverbot`, `zustimmungNoetig`, `pfandrecht` haben keinen Tag;
  die Aussage, die Funktionen gäben vor 2015 `none`, trifft auf § 7 Abs 2 nicht zu.
* 4.3 § 15 Abs 2 gilt „bei Wohnungen“, nicht bei Heimen; `beitragsgefoerdert` schaltet §§ 5 und 31 auch für Heime ab. § 15 Abs 2 Z 3
  Satz 2 (Bedingung nach § 29 Abs 4) steht nicht unter ‚Nicht modelliert‘.
* 4.4 `Antragsteller`: Der Benützer einer Dienstwohnung (§ 35 Z 3) hat keinen Konstruktor; im Doc-Kommentar von `.mieter` nennen.
* 4.5 `istWohnhaus 0 0 0 0 = some true`: leeres Gebäude abfangen.
* 4.6 § 35a (ab 2026, Einkommensgrenze als Bedingung möglich) und § 59 Abs 2 (nur befugte Unternehmer) fehlen unter ‚Nicht
  modelliert‘.
* 4.7 Frage zum Dach (`sanierung_nach_zwanzig_jahren`): „Können Sie beantragen? Ja“ lässt offen, wer fragt (§ 35), und nennt die
  Empfehlung des Wohnfonds nach § 55 Abs 1 nicht.
* 4.8 `rueckstandGedeckt ⟨2025,2,28⟩ ⟨2028,2,29⟩ = some false`; rückwärts gerechnet läge der 28. Februar 2025 noch in den drei Jahren.
  Beim Schalttag `offen` oder die Lesart nennen.
* 4.9 Befund ‚Bauvorschriften‘: Ra 2023/11/0033 sagt auch positiv, worauf es ankommt (Bauvorschriften im Zeitpunkt der Errichtung).

## Ohne Fund

Die Antworten zu den sieben Fragen beginnen mit Ja, Nein oder Offen und stimmen im Ergebnis. §§ 1, 2 Z 1, 3, 4, 11, 12, 13, 16, § 7
Abs 2, § 9 Abs 5, § 26 Abs 3, § 29 Abs 4, § 39, § 56 Abs 3 und § 59 Abs 1 stimmen in den geprüften Grenzfällen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `rechnungJungGenug`: dritter Zweig mit `Datum.lt`; Beispiel 1. September `nein`. |
| 2.1 | `laeuft`, `widmungsanteilGefoerdert`, `sanierungGefoerdert`: am Jahrestag läuft die Frist noch; Beispiele und Lesart (3) berichtigt. |
| 2.2 | Die Funktionen zu §§ 34, 36, 38, 39, 44 und 53 schalten nach dem Tag `zusicherung` und geben davor `none`; Köpfe nennen LGBl. 9/2024 Art. II. |
| 2.3 | `werberZulaessig`: Kleingartenwohnhäuser zählen für die Personen der Z 1 als Gebäude, als Lesart (5) genannt. |
| 3.1 | `.liegenschaftseigentuemer` mit Eingabe `selbstBenuetzt` (§ 35 Z 4). |
| 3.2 | Feld `diplomatisch` (§ 33 Abs 3 Z 2). |
| 3.3 | `geringeVerbesserungFoerderbar` gibt eine `Wertung`: ohne Zusammenhang `nein`, sonst `offen`. |
| 3.4 | Umbenannt in `heimNutzflaecheHoechstens`, Annahme im Doc-Kommentar. |
| 3.5 | Köpfe von `Grundbegriffe` und `Neubau`: anhängige Verfahren, gelesene Übergangsbestimmungen. |
| 4.1 | Untergrenze wird aufgerundet; `pauschale_bandbreite` zeigt auch die 25 vH (ab 2 Cent). |
| 4.2 | Funktionen ohne Tag sind im Kopf genannt. |
| 4.3 | Doc-Kommentare: § 15 Abs 2 nur bei Wohnungen; Z 3 Satz 2 unter ‚Nicht modelliert‘. |
| 4.4 | Doc-Kommentar zu `.mieter` nennt den Benützer einer Dienstwohnung. |
| 4.5 | `istWohnhaus` gibt ohne Nutzfläche `none`. |
| 4.6 | §§ 35a und 59 Abs 2 unter ‚Nicht modelliert‘. |
| 4.7 | Frage zum Dach nennt § 35 und die Bewertung durch den Wohnfonds (§ 58). |
| 4.8 | Vorwärtsrechnung als Lesart genannt. |
| 4.9 | Befund ergänzt: Bauvorschriften im Zeitpunkt der Errichtung. |
