# Review: Berechtigung und Ausbildung nach MMHmG, MABG und MusThG, 29. 12. 2026

Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden die Gesetzestexte (Fassung 29. 12. 2026)
und die Fragen und Signaturen ohne Antworten gelesen und eigene Antworten und Grenztage notiert, erst danach das Modell.

## Umfang

`AustrianLawLean/MMHmG/Berechtigung.lean`, `AustrianLawLean/MMHmG/Ausbildung.lean`, `AustrianLawLean/MABG/Berechtigung.lean`,
`AustrianLawLean/MABG/Ausbildung.lean`, `AustrianLawLean/MusThG/Berechtigung.lean`, `AustrianLawLean/Fragen/Sanitaetsberufe.lean`,
dazu das Prüfblatt des Pakets. Gegenbeispiele sind mit `#eval` gegen die gebauten Module gerechnet.

Klassen: 1 falsches Ergebnis, 2 irreführend, 3 Lücke, 4 Prosa.

## Funde

### 1. Klasse 1: Ordinationsassistenz in Ausbildung darf arbeiten, das Modell sagt „nein“

`MABG.Berechtigung.berechtigtW` (mit `voraussetzungenW`).

§ 25 Abs 4 MABG: „Tätigkeiten der Ordinationsassistenz dürfen im Rahmen der Ausbildung gemäß Abs. 1 berufsmäßig unter Anleitung und
Aufsicht bereits vor Abschluss der Ausbildung ausgeübt werden (Ordinationsassistenz in Ausbildung), sofern die Ordinationsassistenz
in Ausbildung über die entsprechenden Kenntnisse und Fertigkeiten verfügt.“ Dazu eine Dreijahresfrist für den Abschluss ab Aufnahme
der Tätigkeit, mit Hemmungsgründen; danach erlischt die Berechtigung.

`berechtigtW ⟨2026,12,29⟩ .qualifikation { musterErfuellt with qualifikationsnachweis := false }` ergibt `nein`. Der Kopf des Moduls
nennt den Weg nicht; „Ausbildung im Dienstverhältnis“ steht nur im Nachbarmodul unter ‚Nicht modelliert‘. Das Prüfblatt führt
§§ 22 bis 26 als ‚ohne Wirkung (Überschrift/Suche)‘, das trifft für § 25 Abs 4 nicht zu.

**Vorschlag:** eigener Weg `ordinationInAusbildung` mit den Bedingungen des § 25 Abs 1 und 4 (mindestens `offen`), Satz in ‚Lesarten‘,
dass `.qualifikation` = `nein` nur den Weg des § 14 betrifft; Prüfblatt berichtigen. (Für die Operationstechnische Assistenz gibt es
in § 26g eine entsprechende Regel; dieser Beruf ist nicht modelliert.)

### 2. Klasse 1: Lehrpersonen nach § 15a MusThG ohne Eintragung ergeben „nein“

`MusThG.Berechtigung.ausuebungW`.

§ 15a Abs 1 MusThG: Personen mit musiktherapeutischer Qualifikation aus EU, EWR oder Schweiz, ohne Berufssitz oder Dienstort in
Österreich, „dürfen den musiktherapeutischen Beruf in Österreich, ungeachtet der §§ 14, 14a oder 15, vorübergehend zu Zwecken der
Lehre, Forschung oder fachlichen Aus-, Fort und Weiterbildung im Rahmen von anerkannten Ausbildungseinrichtungen ausüben.“

`ausuebungW ⟨2026,12,29⟩ false false { musterErfuellt with eingetragen := false }` ergibt `nein`, auch für eine solche Lehrperson;
der Schalter `dienstleister` steht laut Kopf nur für § 15. § 15a fehlt im Kopf, unter ‚Nicht modelliert‘ und im Prüfblatt. Die Frage
`frage_musiktherapie_eintragung` ist durch ‚nicht bloß vorübergehend aus dem Ausland‘ nicht betroffen.

**Vorschlag:** `dienstleister` auf § 15 und § 15a beziehen (Docstring, Ergebnis `offen`) oder eigener Eingang; § 15a im Kopf und im
Prüfblatt nennen.

### 3. Klasse 2: Ausnahme im Gewerbe-Merkmal der verkürzten Ausbildung fehlt an der Eingabe

`MMHmG.Ausbildung.verkuerztZulassungW`, Parameter `massage`.

§ 26 Abs 1 Z 1: „zur Ausübung des Gewerbes der Massage gemäß § 94 Z 48 GewO 1994, ausgenommen ganzheitlich in sich geschlossener
Systeme im Sinne der Massage-Verordnung BGBl. II Nr. 68/2003, berechtigt sind oder die Befähigungsprüfung nach dem 1. Oktober 1986
erfolgreich abgeschlossen haben“. Der Docstring sagt nur ‚Berechtigung zum Massagegewerbe oder Befähigungsprüfung‘. Wer nur ein
ganzheitlich in sich geschlossenes System ausüben darf, setzt danach `massage := true` und erhält `ja`. Das Kopfzitat ist richtig.

**Vorschlag:** Ausnahme in den Docstring, besser zwei Eingaben (Gewerbeberechtigung ohne die geschlossenen Systeme; Prüfung nach
dem 1. 10. 1986).

### 4. Klasse 3: § 37 MABG (Fachdienst zu Labor- und Röntgenassistenz) bleibt `offen`, obwohl der Text keinen Vorbehalt macht

`MABG.Berechtigung.Weg.uebergang`.

§ 37 Abs 1: Personen mit Berufsberechtigung im medizinisch-technischen Fachdienst beim Inkrafttreten „sind zur Ausübung der
Laborassistenz und der Röntgenassistenz nach den Bestimmungen dieses Bundesgesetzes berechtigt“; Abs 3 erstreckt das auf die bis
31. 12. 2012 begonnene Ausbildung. Anders als § 35 („sofern und soweit“), § 35a, § 35b und § 36 (Antrag) steht hier weder Vorbehalt
noch Antrag. Das Schwestermodul bildet den parallelen § 39 mit `fachdienstNach39` ab. `offen` ist nicht falsch, aber der Satz im Kopf
(‚teils … mit eigenen Bedingungen‘) sagt nicht, dass gerade § 37 keine hat.

**Vorschlag:** Weg `fachdienstNach37` (`ja`, nur Labor und Röntgen) oder unter ‚Nicht modelliert‘ ausdrücklich so nennen.

### 5. Klasse 3: § 36 Abs 5 MusThG fehlt

`MusThG.Berechtigung.voraussetzungenW`, Feld `eingetragenNach36`.

Nach § 36 Abs 1 Z 7 Eingetragene haben 180 Einheiten Fortbildung in drei Jahren nachzuweisen: „Die ungerechtfertigte Nichterfüllung
gilt als Wegfall einer für die Berufsausübung der Musiktherapie erforderlichen Voraussetzung.“ Das Modell sagt für sie `ja`; weder
Kopf noch ‚Nicht modelliert‘ nennen den Wegfall.

**Vorschlag:** `@nicht-modelliert 20005868/p36/abs5` mit diesem Grund oder eine Eingabe.

### 6. Klasse 3: `abschlussRechtzeitigW` ohne Geltungsbeginn und ohne Abfangen unmöglicher Eingaben

`MMHmG.Ausbildung.abschlussRechtzeitigW`.

Alle anderen Stichtagsfunktionen geben vor ihrer Fassung `offen`; hier ergibt ein Beginn am 10. 1. 2000 (vor dem Inkrafttreten
1. 3. bzw. 1. 4. 2003) `ja`. Ein Abschluss vor dem Beginn (Beginn 12. 1. 2027, Abschluss 1. 1. 2026) ergibt ebenfalls `ja`.

**Vorschlag:** `offen` bei Beginn vor dem 1. 4. 2003 und bei Abschluss vor Beginn.

### 7. Klasse 3: Verweis ins Leere in § 19 Abs 1 Z 2 MMHmG nur im Modulkopf

`AustrianLawLean/MMHmG/Berechtigung.lean`, ‚Nicht modelliert‘.

§ 19 Abs 1 Z 2 verweist auf „§ 8 Abs. 3“, der seit 2006 aufgehoben ist (nachgeprüft). AGENTS.md, Abschnitt 4 Punkt 8a, verlangt
dafür ein Issue und eine Datei unter `site/fehler/`, nach Prüfung von Fassungsgeschichte und Übergangsbestimmungen.

**Vorschlag:** Seite und Issue anlegen (das Issue braucht die Freigabe, weil es nach außen geht).

### 8. Klasse 4: ‚Ein fehlendes Merkmal entscheidet allein‘ ist nur für die Sprachkenntnisse bewiesen

`MMHmG.Berechtigung.fehlend_schlaegt_offen`, `MABG.Berechtigung.fehlend_schlaegt_offen`, je `## Befunde`.

**Vorschlag:** Hypothese als Disjunktion über alle vier Bool-Merkmale, oder ‚Fehlende Sprachkenntnisse entscheiden allein‘.

### 9. Klasse 4: ‚nie erfüllt‘, wo das Modell `offen` gibt

`MABG.Ausbildung.fachassistenz_2500`, Befund „Fachassistenz“ und Docstring.

Bewiesen ist `≠ ja`. Für Personen nach §§ 35 bis 35b mit unter 2 500 Stunden ist das Ergebnis `offen`, nicht „nicht erfüllt“.

**Vorschlag:** ‚nie `ja`‘.

### 10. Klasse 4: Lesart ‚Fachassistenz und Pflegehilfe‘ ist in sich unklar

Kopf von `MABG/Ausbildung.lean`, ‚Lesarten‘.

Nach § 21 Abs 2 Z 2 genügen Pflegehilfe oder Masseur „sowie mindestens eine“ Assistenzausbildung. Die Frage, ob die Pflegehilfe
‚zusätzlich zu den drei Ausbildungen zählt‘ (‚nicht gezählt‘), ändert kein Ergebnis und widerspricht scheinbar dem Satz davor
(‚zählt als eine der Ausbildungen‘). `ausbildungenNach21` selbst ist richtig.

**Vorschlag:** die beiden Sätze streichen.

### 11. Klasse 4: Docstring behauptet die hinreichende Richtung

`MABG.Ausbildung.umfang_drei_bedingungen`.

Docstring: ‚Ein Umfang, der alle drei Bedingungen erfüllt, besteht‘. Der Satz beweist nur `umfangOK = true → drei Bedingungen`
(notwendig); das deckt den zweiten Halbsatz, nicht den ersten.

**Vorschlag:** `↔` beweisen oder den ersten Halbsatz streichen.

### 12. Klasse 4: Antwort sagt mehr als der Satz

`Fragen.Sanitaetsberufe.frage_masseur_dreijahre`.

‚Bis zum 12. ist die Frist gewahrt, ab dem 15. nicht mehr‘; der Satz beweist nur den 14. (`offen`). Die beiden anderen Tage stehen
als `example` im Modul.

**Vorschlag:** Konjunktion der drei Tage.

### 13. Klasse 4: zwei Sätze im Kopf von `MusThG/Berechtigung.lean`

* ‚nur die Gliederung und der Wortlaut der gesundheitlichen Eignung weichen ab‘: Auch die Vertrauenswürdigkeit war anders gefasst
  („die zur Erfüllung der Berufspflichten erforderliche Vertrauenswürdigkeit“, `NOR40205095`; heute „zur verlässlichen Einhaltung“).
* ‚Ruhen schlägt alles (`ruhen_schliesst_aus`)‘ gilt nur für Stichtage ab 1. 1. 2025; das gehört in den Befund.

## Geprüft und richtig befunden

* **Eigene Antworten** zu allen acht Fragen stimmen mit dem Modell überein (16 Jahre: nein; Samstag: offen; Verurteilung ohne
  Befürchtung: nicht allein deshalb; 433 Stunden: nein; Pflegehilfe mit einer Assistenzausbildung: ja bei 2 500 Stunden; Verurteilung
  mit Befürchtung: nein; ohne Eintragung: nein, außer §§ 15, 15a; Ruhen: nein).
* **Zitate:** `tools/zitate.py` über die fünf Module ist grün; § 8 MMHmG, § 14 MABG, §§ 18, 26 MMHmG, §§ 20, 21, 35 Abs 6 MABG und
  § 12 MusThG auch beim Lesen ohne Abweichung. Die Angaben zu den älteren Fassungen (`NOR40078489`, `NOR40037428`, `NOR40142487`,
  `NOR40205095`) stimmen bis auf Fund 13.
* **§ 8 Abs 5 MMHmG und § 14 Abs 2 MABG:** Z 1 und Z 2 kumulativ; „jedenfalls“ nur im MABG; Persönlichkeit nur im MMHmG. Die Wertung
  für andere Gründe ist als Lesart ausgewiesen.
* **§ 20 MABG:** Stundenzahlen aller sieben Berufe, „mindestens“ als `≤`, Drittel bei 1 300 Stunden (434/433), Hälfte (650/649).
* **§ 21 Abs 1 MABG, 2 500 Stunden:** Im RIS-HTML von `NOR40142494` ist „im Gesamtausmaß von mindestens 2500 Stunden.“ ein
  Schlussteil nach Z 1 und Z 2 (`SchlussteilE0`). Die Lesart ‚ganze Ausbildung‘ ist richtig; die Textdatei allein zeigt das nicht.
* **§ 35 Abs 6 MABG:** zwei weitere Ausbildungen und Arbeit; `offen` bei unter 2 500 Stunden und beim Weg über Pflegehilfe ist
  als Lesart genannt. §§ 35a Abs 3, 35b Abs 3 verweisen darauf.
* **Grenztage:** `alterW` (17. Geburtstag, 29. 2.), `abschlussRechtzeitigW` (Do/Fr; Sa 12. 1. 2030, So, Mo offen, Di nein; Beginn
  29. 2. 2028 endet 28. 2. 2031), `verkuerztStunden` (28. 2./1. 3. 2015), `verkuerztZulassungW` (31. 8./1. 9. 2015), Aufnahme
  (23./24. 6. 2006), `berechtigtW` (30. 6./1. 7. 2018), `umfangAm` (31. 12. 2012/1. 1. 2013), `ausuebungW` (2018, 2025).
* **§ 18 Abs 2 MMHmG** („kann“) als `offen`; **§ 39 MABG** („sofern und soweit“) als Eingabe; **§§ 80, 85 MMHmG** ohne Vorbehalt.
* **Spannungen:** Keines der Module führt einen Abschnitt; beim Lesen ist kein belegtes Auseinandergehen aufgefallen.
* **Prüfblatt, als wirkungslos markierte Abschnitte neu gelesen:** MMHmG §§ 1 bis 7 (bestätigt), MusThG §§ 18 bis 34e (Suche nach
  Ausnahmen und „erst nach Eintragung“, bestätigt), MABG §§ 22 bis 26 (**nicht** bestätigt, Fund 1).
* **Rechtsprechung nachgefragt:** `judikatur "MABG §14"` und `"MusThG §12"` bei Vwgh (Rechtssätze) je 0 Treffer. Die Lvwg-Suche
  ‚Vertrauenswürdigkeit UND Krankenpflege UND Verurteilung‘ gibt 3 Treffer; LVwG-2024/37/1302-37 hält § 27 Abs 2 Z 1 GuKG für nicht
  erfüllt und prüft die Vertrauenswürdigkeit dennoch, wie im Kopf des MABG-Moduls gesagt. Die ordentliche Revision wurde dort
  zugelassen; ob sie erhoben wurde, ist nicht geprüft.

## Nicht geprüft

* Ob die „Pflegehilfe“ des § 21 Abs 2 Z 2 MABG heute auch die Pflegeassistenz nach dem GuKG erfasst (Übergangsrecht des GuKG nicht
  gelesen). Falls ja, gehört ein Satz dazu in den Kopf.
* `tools/stellen.py` prüft die Stellen dieser Module noch nicht, weil die Einträge in `stand/` fehlen. Nach dem Integrieren ist der
  Lauf zu wiederholen (beansprucht sind auch §§ 80, 85, 19 MMHmG, § 39 und § 35 MABG, teils ohne Tag).
* Der volle Gate wurde nicht ausgeführt.

## Erledigung

Jeder Fund wurde gegen den Gesetzestext geprüft.

| Fund | Erledigung |
| --- | --- |
| 1 | Bestätigt. Neue Funktion `ordinationInAusbildungW` (§ 25 Abs 4, ab 3. 8. 2017); Kopf und Lesart ergänzt, Prüfblatt berichtigt. |
| 2 | Bestätigt. Eingabe heißt `voruebergehend` und steht für §§ 15 und 15a (`offen`). |
| 3 | Zwei Eingaben `gewerbe` (ohne ganzheitlich geschlossene Systeme) und `pruefung`. |
| 4 | Neuer Weg `fachdienstNach37`: Labor und Röntgen `ja`, sonst `offen`. |
| 5 | Eingabe `fortbildungVersaeumt` (§ 36 Abs 5), wirksam nur mit `eingetragenNach36`. |
| 6 | `offen` bei Beginn vor dem 1. 4. 2003 und bei Abschluss vor Beginn. |
| 7 | Keine Änderung am Code. Eine Fehlerseite braucht ein Issue bei upstream; dieser Beitrag legt nichts außerhalb an. Als offener Punkt an die Einreichung weitergegeben. |
| 8 | `fehlend_schlaegt_offen` gilt jetzt für jedes der vier Tatsachenmerkmale (MMHmG und MABG). |
| 9 | „nie `ja`“. |
| 10 | Die beiden Sätze sind gestrichen. |
| 11 | Docstring nennt nur die notwendige Richtung. |
| 12 | Die Frage beweist alle drei Tage. |
| 13 | Kopf nennt auch die Vertrauenswürdigkeit; der Befund zum Ruhen nennt den 1. 1. 2025. |
