# Review: Veranstaltungsgesetze Tirol und Vorarlberg (Pflichten, Zuständigkeit, Einstellung, Sicherheit)

Stand 26. Dezember 2026. Frisches Zweitreview nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

Geprüft: `TirVAG/Begriffe.lean`, `TirVAG/Pflichten.lean`, `TirVAG/Vollzug.lean`, `VbgVAG/Verfahren.lean`, die Fragen
`Fragen/VeranstaltungTirolVbgVollzug.lean` und die geänderten Listen „Nicht modelliert“ in den bestehenden Modulen. Die eigenen
Antworten wurden vorher aus dem Gesetzestext, den Fragetexten und den Signaturen gebildet. Es wurde nichts gebaut.

## Ergebnis

Klassen 1 und 2: kein Fund. Drei Funde der Klasse 3, dazu Unschärfen.

## Klasse 3

### 3.1 `frage_mehrere_bezirke`: „Nein“ gilt nur für die Behörde nach § 25 Abs 1

Gefragt ist, ob für eine Veranstaltung über mehrere Bezirke „die Bezirkshauptmannschaft zuständig“ ist; die Antwort sagt ohne
Einschränkung Nein. Nach § 25 Abs 2 lit b (nicht anmeldepflichtig, über eine Gemeinde hinaus) und lit c (Verbote nach § 19 Abs 1)
ist die Bezirkshauptmannschaft aber Überwachungsbehörde, auch über Bezirksgrenzen; sie stellt dann nach § 26 Abs 1 ein. Das Modell
selbst sagt das: `ueberwachung … ⟨false, true, true⟩ (.nichtAnmeldepflichtig false false) = some .bezirkshauptmannschaft`.

Behebung: Frage auf die Anmeldung einschränken („Muss ich eine anmeldepflichtige Veranstaltung über mehrere Bezirke bei der
Bezirkshauptmannschaft anmelden?“ Nein, bei der Landesregierung, § 4 Abs 1 mit § 25 Abs 1 lit c) und in der Antwort die
Überwachung nach Abs 2 lit b und c ausnehmen.

### 3.2 `VbgVAG.Verfahren.nachgekommen`: § 33 Abs 2 AVG fest verdrahtet

§ 4 Abs 3 nennt nur eine von der Behörde bestimmte Frist. Ob ein von der Behörde gesetzter Endtag für die Erfüllung einer
Auskunfts- oder Nachweispflicht (Übertretung nach § 14 Abs 1 lit d) nach § 33 Abs 2 AVG verschoben wird, sagt das Gesetz nicht.
Das Modell verschiebt still: Frist Samstag 24. Juli 2027, erfüllt am Montag 26. Juli, ergibt `ja`. Unter den „Annahmen und
Lesarten“ steht dazu nichts (AGENTS.md: Rahmen der Verschiebung nie fest verdrahtet).

Behebung: bis zum rechnerischen Tag `ja`, danach bis `Fristende.fristendeAvg33 f` `offen`, dann `nein`; oder die Lesart samt
Gegenlesart in den Annahmen nennen und den Unterschied an einem Satz zeigen.

### 3.3 `TirVAG.Vollzug.ueberwachung`: „Bezirkshauptmannschaft“ für die Stadt Innsbruck

Für `o.innsbruck`, `.nichtAnmeldepflichtig false true` (betriebstechnisch, über eine Gemeinde hinaus) ist das Ergebnis
`some .bezirkshauptmannschaft` (auch als Beispiel festgehalten). Innsbruck ist eine Statutarstadt ohne Bezirkshauptmannschaft;
§ 25 Abs 2 lit b nimmt die betriebstechnischen Angelegenheiten nur von der Landespolizeidirektion aus und sagt nicht, welche
Behörde dann in Innsbruck an die Stelle der Bezirkshauptmannschaft tritt.

Behebung: für diesen Fall `none` (bzw. eigener Ausgang „nicht geregelt“), Beispiel anpassen, Annahme 2 ergänzen.

## Klasse 4

1. `frage_aufsichtsperson`: Der Beweis setzt „nicht geeignet“, die Frage sagt das nicht. In die Frage aufnehmen („über die
   körperliche Eignung ist nichts gesagt“ verlangt `offen`; „sie ist körperlich nicht geeignet“ trägt `nein`).
2. Alle Schlüsselsätze entfalten nur eine Definition (`zentrale_entscheidung_keiner`, `fahrdienst_altfall`,
   `selbstbelastung_nur_unterlagen`, `verhuellung_ohne_zweck_nicht_verboten`, `einstellung_gruende`, `bezirk_schlaegt_gemeinde`,
   `verwendung_hoechstens_sicherheit`, `bewilligung_nie_ja`), sind aber nicht als ausgewiesen gekennzeichnet und stehen in der
   Modultabelle. Docstrings ergänzen. `einstellung_gruende` sagt „abschließend“: bewiesen ist nur, dass die fünf Felder der
   Struktur `Verstoss` das Ergebnis bestimmen.
3. `TirVAG.Begriffe`, Befunde: „Spielautomat oder Glücksspielautomat nur, wenn die Entscheidung im Gerät selbst fällt“. Bei
   Zufallsentscheidung mit Leistung kommt nie `spielautomat` heraus. Besser: „ist Glücksspielautomat nur, wenn …, sonst keines
   von beiden“.
4. „Nicht modelliert“ in `TirVAG.Anmeldung` und `TirVAG.Veranstalter`: „§ 16 Abs 2 bis 8 … stehen in Pflichten und Begriffe“.
   Abs 4 und 7 stehen dort nicht. `VbgVAG.Bewilligung`: „§ 5 Abs 3 bis 8, 6 und 15 stehen in Verfahren“; § 5 Abs 5, Abs 6 Satz 2,
   Abs 7, § 6 Abs 2 Satz 2 und § 15 Abs 2 bis 4 stehen dort nicht.
5. `VbgVAG.Verfahren.verwendungCent`: `wiederherstellung` sollte als der aus der Sicherheit zu deckende Aufwand beschrieben
   werden. Stellt der Veranstalter selbst wieder her, ist nichts „notwendig“ (§ 6 Abs 2); der Docstring liest sich wie die Kosten
   schlechthin.
6. `VbgVAG.Verfahren.oeffentlich` gibt ohne jedes Merkmal `false`; anders als in `TirVAG.Begriffe` (Annahme 1) steht der
   Gegenschluss nicht als Lesart in den Annahmen.
7. `nachgekommen`, Docstring: „`none`: unverzüglich, eine Wertung“ meint `fristTag = none`; `none` als Ergebnis heißt „Tag vor der
   Fassung“.
8. `ueberwachung` nimmt widersprüchliche Eingaben an (`o.mehrereBezirke` mit `nurEineGemeinde = true` ergibt Bürgermeister) und
   gibt in Innsbruck bei mehreren Bezirken die Landespolizeidirektion für die ganze Veranstaltung aus, obwohl der Text sie nur „in
   der Stadt Innsbruck“ nennt.
9. Prüfblatt: Tirol § 1 ist nicht „no effect“. Abs 2 und 3 entscheiden, ob das Gesetz gilt (Sechs-Wochen-Grenze bei
   Wahlwerbung, Rückausnahme für Konzerte und Bälle). Die neuen Module setzen die Geltung voraus (Annahme 0, ehrlich deklariert);
   das ist eine Lücke für später. Vorarlberg § 13 ist keine bloße Polizeimitwirkung, sondern erlaubt Zwangsgewalt in den Fällen
   des § 10 Abs 3 bis 6.

## Geprüft ohne Fund

* Grenzwerte: § 2 Abs 10 (10 km/h), § 33 Abs 8 (mehr als 180 Tage), Fassungstage der Funktionen.
* § 25 am 22. und 23. November 2021 im RIS nachgesehen (zwei Dokumente). § 26 in der Fassung zum 5. Mai 2023 nachgesehen: Der
  Einstellungsgrund Zutritt von Kindern und Jugendlichen stand dort als lit c, die Aussage im Befund stimmt.
* Übergang und Inkrafttreten gelesen: Tirol § 33 und § 34 sowie die im § 0 wiedergegebenen Übergangsartikel (LGBl 129/2012,
  109/2017, 161/2021); Vorarlberg § 15 und § 16.
* Strafen: Die neuen Module ändern keine Beträge. Reichweite der Ausnahme in § 10 Abs 4 (nur Z 1 bis 3) stimmt.
* Rechtsprechung: Abfragen »VeranstaltungsG Tir 2003« und »… §16« (VwGH) wiederholt. Die Zitate aus 2005/05/0192 (X01, X02),
  2005/05/0150 (X01) und 2005/05/0062 (X02) stimmen mit dem Rechtssatz überein.
* Alle Antworten der Fragen beginnen mit Ja, Nein oder Offen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Frage auf die Anmeldung eingeschränkt, Überwachung nach § 25 Abs 2 lit c in Antwort und Satz (`frage_mehrere_bezirke`). |
| 3.2 | `nachgekommen`: bis zum bestimmten Tag `ja`, bis `fristendeAvg33` `offen`, dann `nein`; Lesart 4 und drei Beispiele. |
| 3.3 | `ueberwachung`: Innsbruck, lit b, betriebstechnisch, über eine Gemeinde hinaus ergibt `none`; Annahme 2 und Beispiele angepasst. |
| 4.1 | Frage nennt die fehlende körperliche Eignung. |
| 4.2 | Die acht Sätze als ausgewiesen gekennzeichnet, „abschließend“ gestrichen. In der Modultabelle bleiben sie genannt: Die Module haben keinen weitergehenden Satz. |
| 4.3 | Befund in `TirVAG.Begriffe` umformuliert. |
| 4.4 | Listen „Nicht modelliert“ in `TirVAG.Anmeldung`, `TirVAG.Veranstalter` und `VbgVAG.Bewilligung` berichtigt. |
| 4.5 | Docstring von `verwendungCent` berichtigt. |
| 4.6 | Gegenschluss zu § 1 Abs 2 als Lesart 5 genannt. |
| 4.7 | Docstring von `nachgekommen` trennt `fristTag = none` und Ergebnis `none`. |
| 4.8 | Widersprüchliche Lagen und Innsbruck mit mehreren Bezirken ergeben `none`. |
| 4.9 | Kein Codefehler: Die Geltung nach § 1 ist in Annahme 0 vorausgesetzt, die Zwangsgewalt nach Vbg § 13 steht unter „Nicht modelliert“. Offen für ein späteres Paket. |
