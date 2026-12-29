# Review: Grundversorgung der Länder, zweite Gegenprüfung (29. Dezember 2026)

Zwei unabhängige Prüfungen durch je einen weiteren Agenten; „A“ Burgenland bis Oberösterreich, „B“ Salzburg, Steiermark, Tirol.
Kein Fund der Klasse 1.

## Teil A

Geprüft: `AustrianLawLean/{BgldLBetrG,KGrvG,NOeGrvG,OOeGrvG}/Gesetz.lean`, `AustrianLawLean/Fragen/GrundversorgungLand.lean`
(die acht Fragen dieser vier Länder). Erst Gesetzestext, Fragewortlaut und Signaturen, dann das Modell; die frühere Datei
`reviews/2026-12-28-grundversorgung-laender-fertig.md` erst danach. Nicht gebaut, nichts im Baum geändert.

Ergebnis: **kein Fund der Klasse 1.** Die Funde A1 bis A31 der früheren Prüfung sind, soweit nachgesehen, umgesetzt.

### Klasse 2 (irreführend)

#### A1. OÖ `integrationPflicht`: festes `ja` auf einen Verweis in ein außer Kraft getretenes Gesetz
- **Wortlaut:** § 3 Abs 2a Oö. GVG: „die Integrationserklärung gemäß § 11a Abs. 1 und 2 Oö. Mindestsicherungsgesetz nicht
  unterzeichnen oder nicht einhalten. Die Oö. Mindestsicherungsverordnung-Integration 2016 gilt sinngemäß.“
- **Befund:** Das Oö. Sozialhilfe-Ausführungsgesetz (Gesetzesnummer 20001049, Schlussbestimmungen) lässt das Oö. BMSG mit
  1. Jänner 2020 außer Kraft treten; altes Recht samt Verordnung gilt nur für alte Bescheide weiter
  (Schlussbestimmungen des SOHAG im RIS). Der Kopf sagt nur, die
  Verweise seien „nicht geprüft“. Ob es die Erklärung noch gibt (statischer Verweis oder leer), ist offen; das Modell antwortet
  für heute mit `ja` = Pflicht.
- **Fix:** Ab 1. Jänner 2020 im sonst bejahenden Fall `offen` (`und (ofBool …) offen` oder eine Wertung `erklaerungBesteht`);
  Beispiel `integrationPflicht heute true true true = offen`, `integration_nur_nach_ermahnung` bleibt. Kopf („Geltungsbeginn“,
  Befund) berichtigen, Eintrag unter `## Spannungen` als Wortlautfrage.

#### A2. OÖ `sozialhilfeAusgeschlossen` und `frage_ooe_sozialhilfe`: das heute geltende Recht fehlt
- **Befund:** Das Oö. Mindestsicherungsgesetz gilt nicht mehr (A1). Nach § 4 Abs 1 Oö. SOHAG (dieselbe Datei, Zeile 19) gibt es
  Sozialhilfe, vorbehaltlich zwingenden Völker- und Unionsrechts, nur für Österreicher, Asylberechtigte und dauerhaft
  niedergelassene Fremde nach fünf Jahren. Die Ausnahme des § 7 Abs 1 für Personen nach § 8 AsylG (`nein` = nicht
  ausgeschlossen) verschafft also heute keinen Anspruch.
- **Fix:** Im Doc-Kommentar, im Kopf und in der Antwort sagen: Das Mindestsicherungsgesetz ist seit 2020 außer Kraft; das
  Sozialhilfe-Ausführungsgesetz regelt den Zugang selbst (§ 4), das Modell prüft ihn nicht.

#### A3. NÖ: Kopf und Feld-Docstring widersprechen sich zur Lesart von § 3 Abs 1 Z 3
- **Befund:** `## Befunde`: „Das Modell liest das so, dass ein Grund den Anspruch ausschließt (Lesart).“ Feld
  `Fall.verweigerungsgrund`: gemeint sei ein Grund, der nach Ermessen und § 9 zur Verweigerung führt; „die Gegenlesart, dass
  schon jeder Grund des § 8 den Anspruch hindert, wird nicht verwendet“. Das ist das Gegenteil. Kein Beispiel zeigt den
  Unterschied (AGENTS 3.2, offene Lesarten).
- **Fix:** Den Befund an das Feld angleichen (oder umgekehrt) und am Beispiel „Auflage einmal nicht befolgt“ beide Lesarten
  zeigen: `befugnisAusloeser … = ja`, `anspruch` mit `verweigerungsgrund := nein` = `ja`, mit `:= ja` = `nein`. Sauberer:
  getrennte Eingaben „Grund liegt vor“ und „führt nach § 9 zur Maßnahme“, bei Grund ohne Entscheidung `offen`.

#### A4. NÖ `anspruch`: § 10 zweiter Satz fehlt
- **Wortlaut:** „Nach dem Ende der Anhaltung ist für die Fortführung der Grundversorgung ein persönliches Erscheinen der Hilfe
  suchenden Person bei der Landesregierung erforderlich.“
- **Befund:** Nur `inHaft`. Nach der Haft ohne Erscheinen: `ja`. Der Satz steht im Kopf als Zitat, aber weder als Eingabe noch
  unter „Nicht modelliert“; die Modultabelle nennt § 10.
- **Fix:** Feld `nachHaftNichtErschienen : Bool` (dann `nein`) mit Beispiel.

#### A5. `frage_ktn_asylwerber`: die häufigsten Ausschlüsse fehlen in der Antwort
- **Befund:** Antwort „Ja … Ob er im Einzelfall besteht, hängt von der Hilfsbedürftigkeit und der Unterstützungswürdigkeit ab“.
  Nach § 2 Abs 5 Z 2 erhält auch nichts, wer im Zulassungsverfahren ist (außer Aufnahme nach Abs 5a), ohne Zuweisung durch den
  Bund beantragt oder einem anderen Land zugewiesen ist; dazu Abs 5 Z 1, Abs 4, Abs 6 und Wohnsitz oder Aufenthalt. Die Frage
  setzt nur „alle Voraussetzungen“ voraus, die Antwort verkürzt sie auf zwei.
- **Fix:** Satz ergänzen: „Kein Anspruch besteht insbesondere im Zulassungsverfahren (außer das Land nimmt die Person nach § 2
  Abs 5a auf), ohne Zuweisung durch den Bund oder bei Versorgung durch Bund oder anderes Land (§ 2 Abs 5).“

### Klasse 3 und 4

- **A6 (3) NÖ `Fall.antrag`:** § 16 Abs 1 Satz 3 fehlt („Kommt die Hilfe suchende Person der Zuweisung … nach, gilt dies als
  Antrag.“), ebenso Abs 2 (neuer Antrag nach Unterbrechung). Wer nur zugewiesen wurde, würde mit `false` eingegeben und erhielte
  `nein`. **Fix:** beides in den Feld-Docstring. Im Prüfblatt steht § 16 als „K, Verfahren“, obwohl modelliert.
- **A7 (3) NÖ `Verhalten.krankheitUntersuchung`:** Docstring „meldepflichtige Krankheit“; der Text sagt „eine die öffentliche
  Gesundheit gefährdende Krankheit“. **Fix:** Wortlaut übernehmen.
- **A8 (3) NÖ `Fall.nurMindestsicherung`:** Das NÖ Mindestsicherungsgesetz ist heute im RIS nicht mehr in Geltung (Abruf § 4:
  nichts gefunden, zum 1. Juni 2019 vorhanden). Ob die Ausnahme auf Leistungen nach dem Nachfolgegesetz passt, ist offen.
  **Fix:** im Kopf nennen.
- **A9 (3) Bgld `einstellungPflicht`:** `abs5Gewahrt := nein` gibt `nein`, also „keine Pflicht“. § 5a Abs 5 begrenzt die Art der
  Einstellung (Notversorgung, würdiger Lebensstandard). Kärnten sagt dazu richtig „diese Maßnahme“. **Fix:** Docstring: `nein`
  betrifft die geplante Einstellung, eine wahrende bleibt nach Abs 6 Pflicht.
- **A10 (3) OÖ `verfahrenErfuellt` / `massnahme_medizin_zuerst`:** § 3 Abs 7 ist eine Pflicht bei der Maßnahme („ist … zu
  gewährleisten“). **Fix:** wie A9, „die Maßnahme so nicht zulässig“, Satzname und Befund entsprechend.
- **A11 (3) K `Verhalten.integrationVerweigert`:** Die Übergangsregel LGBl. Nr. 32/2026 (Art. II Abs 2: bis zum ersten Angebot
  keine fehlende Bereitschaft) steht nur im Kopf. Mit `ermahnt := true`, `integrationVerweigert := ja` kommt für Altbezieher
  `ja`. **Fix:** Satz in den Feld-Docstring, besser Eingabe `erklaerungAngeboten`.
- **A12 (4) K `anspruch`:** Docstring nennt „§ 9 Abs 2 erster Satz“, die Funktion wendet ihn nicht an (das tut
  `rechtsanspruch`). § 2 Abs 1 („haben … Anspruch“) gegen § 9 Abs 2 („nur … lit. a“) gehört als Wortlautfrage unter
  `## Spannungen`.
- **A13 (4) offen, nicht geprüft:** Ob die Einstellungs- und Kürzungstatbestände (Bgld § 5a, K § 5a, NÖ § 8, OÖ § 3 Abs 2) mit
  der Aufnahmerichtlinie und der EuGH-Rechtsprechung dazu vereinbar sind (aus dem Gedächtnis: C-233/18 Haqbin; RL (EU)
  2024/1346 als Nachfolgerin der RL 2013/33/EU). Nicht über CELLAR nachgelesen; so nicht übernehmen, ohne nachzulesen.

### Geprüft ohne Befund

- **Grenztage:** vier Monate (Bgld, K, NÖ: 3 ja, 4 nein); Abwesenheit Tag 3/4; 20 % mit Abrundung; NÖ Verjährung (31. 12. 2028
  Sonntag, `offen` bis zum nächsten Werktag); NÖ Anzeige Tag 14/15; Kürzung 3 + n.
- **Ausnahmen:** Bgld § 2 Abs 5 Z 3 (VertriebenenVO) und Z 4 (nur festgestellte Schuld); NÖ § 3 Abs 2 Z 4 (lit a oder b),
  § 4 Abs 3; K § 2 Abs 5a, Abs 6; OÖ § 1 Abs 1 zweiter Satz.
- **Sätze gegen Docstrings:** alle benannten Sätze der vier Module; sie sagen, was der Beweis zeigt (Einschränkung A10).
- **Zitate:** `tools/zitate.py` für die vier Module: „OK: Zitate“.
- **Entscheidungen:** LVwG-AV-1671/001-2026 (Volltext und Rechtssätze: beide Aussagen stimmen, Wortlaut wörtlich);
  VwGH 2008/10/0001 RS X01 (Zitat wörtlich); Ra 2017/10/0134 RS L05 (Aussage stimmt).
- **Wiederholte Abfragen:** NÖ LVwG: 87 Treffer, 10 gezeigt (wie im Kopf); NÖ VwGH: 5 Treffer; Bgld VwGH: 8. Nichts, was eine
  Lesart umstößt. VwGH Ra 2017/10/0134 RS L07 nennt VfGH E 3297/2016 zum NÖ GVG, den die Normabfrage beim VfGH nicht fand.
- **Als „ohne Wirkung“ markierte Bestimmungen nachgelesen:** NÖ § 16 (hat Wirkung, A6), OÖ § 6 (Satz 2 wirkt auf § 4; schon
  als nicht modelliert ausgewiesen), Bgld § 9 (Freibetrag nur mit Verordnungshöhe; kein Befund).
- **Fragen:** beide Bgld-, `frage_ktn_aufenthaltsrecht`, beide NÖ-Fragen und `frage_ooe_pflicht` stimmen mit dem Text.



## Teil B

Geprüft: `AustrianLawLean/{SbgGrvG,StmkGrvG,TirGrvG}/Gesetz.lean` und die Fragen zu den drei Ländern in
`AustrianLawLean/Fragen/GrundversorgungLand.lean`. Zuerst Gesetzestext, Fragewortlaut und Signaturen, dann Modell, zuletzt das
frühere Review. Nicht gebaut, im Baum nichts geändert. Eigene RIS-Abfragen  liegen teils in einem Arbeitsordner.
Zahl: Klasse 1: 0, Klasse 2: 4, Klasse 3: 3, Klasse 4: 7.

### Klasse 1

Keine.

### Klasse 2

#### 1. „Keine Treffer“ zur Rechtsprechung ist falsch (Tirol, Steiermark)
`TirGrvG/Gesetz.lean` und `StmkGrvG/Gesetz.lean`, Abschnitt `## Rechtsprechung`; ebenso `PRUEFBLATT.md` § 3. Es wurde mit
Normnamen gesucht, die das RIS nicht führt.

* **‚GrundversorgungsG Tir 2006‘** (eigene Abfragen): VwGH 6 Treffer (2007/10/0109, 2008/18/0480, 2008/18/0640,
  2008/18/0772, 2009/18/0006, 2012/01/0025), LVwG 9 (u. a. LVwG-2026/21/1419-14 vom 30. 10. 2026 und LVwG-2026/23/2184-12 vom
  24. 9. 2026), VfGH 0.
* **‚GrundversorgungsG Stmk 2016‘** (eigene Abfragen): VwGH 7 Rechtssätze (Ra 2021/17/0047, Ra 2022/17/0071), LVwG 13
  Treffer, VfGH 0.
* **Salzburg:** ‚GrundversorgungsG Slbg 2007‘ und ‚GrundversorgungsG Slbg‘ 0; Volltextsuche nach dem Gesetzestitel nur ein
  LVwG-Treffer zum Mindestsicherungsgesetz. Hier stimmt die Aussage, der Suchweg gehört ergänzt.
* **LVwG Steiermark 70.36-7278/2022** (jetzt gelesen): Behindertenhilfe (StBHG) für einen Vertriebenen, der Grundversorgung
  bezieht; zitiert das StGVG nur. „nicht gelesen“ ersetzen durch diese Einordnung oder die Zeile streichen.

**Kein modelliertes Ergebnis widerspricht** nach meiner Durchsicht (Rechtssätze vollständig, LVwG-Texte nur an den Stellen zu
§§ 2, 4, 6, 11, 12 und zur Vermutung). Bezug zum Modell: VwGH 2008/18/0772 (alte Fassung: Bescheid nur bei Rechtsanspruch);
VwGH 2009/18/0006 und 2012/01/0025 (Kostenersatz § 10 Abs 1: Einkommen je Monat, alte Fassung); LVwG-2026/21/1419-14 (§ 2
Abs 10 neu verlangt eine tatsächlich geeignete Unterkunft, passt zum Feld `unterkunftNichtGenutzt`); VwGH Ra 2021/17/0047
(vier Monate bestätigt).

**Fix:** beide Abschnitte mit den richtigen Abfragenamen neu schreiben, Rechtssätze mit Fassungshinweis nennen, „nicht alle
gelesen“ ehrlich sagen; PR-Text anpassen.

#### 2. Steiermark: Spannung zum Einkommensbegriff fehlt
VwGH 13. 11. 2024, Ra 2021/17/0047 (ebenso Ra 2022/17/0071): Familienbeihilfe für Asylberechtigte in den ersten vier Monaten
zählt unionsrechtskonform nicht zum Einkommen, § 11 Abs 1 Z 1 greift insoweit nicht. Der Wortlaut (damals § 6 Abs 5, heute
§ 6 Abs 7) sagt „alle Einkünfte, Geldleistungen und Vermögenswerte“. §§ 6 und 11 Abs 1 sind nicht modelliert, das Ergebnis ist
also nicht falsch, aber nach AGENTS 4.8 gehört das in `## Spannungen`.
**Fix:** Eintrag (Art: Unionsrecht) mit Rechtssatz im Wortlaut und dem Hinweis, dass er zur Fassung vor LGBl. 43/2026 erging.

#### 3. Steiermark `verjaehrt`: `offen`, wo das Ergebnis feststeht
Alles vor dem 12. Juni 2026 ist `offen`. `verjaehrt ⟨2020,5,1⟩ ⟨2026,12,28⟩ false = offen`, richtig `ja`: nach drei Jahren
(alt, LST40020357) und nach fünf Jahren (neu) abgelaufen. `verjaehrt ⟨2025,7,1⟩ ⟨2026,12,28⟩ false = offen`, richtig `nein`:
keine der beiden Fristen ist abgelaufen.
**Fix:** (a) `rechtzeitig…` mit 31. 12. (Jahr+3) gleich `ja` → `nein` (auch bei Unterbrechung); (b) sonst bei `unterbrochen` →
`offen`; (c) Leistung vor `stand43`: Ende mit Jahr+5 überschritten → `ja`, sonst `offen`; (d) sonst wie bisher. Satz
`verjaehrung_fuenf_jahre` (dritter Teil wird `ja`), Docstring und Befund nachziehen. Leistungen vor dem 10. September 2016
(früheres Gesetz) `offen` lassen.

#### 4. Tirol `bescheidNoetig` (und `bescheidVerlangenRechtzeitig`): Gruppe ist keine Eingabe
`bescheidNoetig heute true false = ja` gilt im Modell auch für Asylberechtigte oder nicht Abschiebbare. Für sie gibt es keinen
Rechtsanspruch und keinen Bescheid (§ 2 Abs 6 und 7; VwGH 2008/18/0772). § 21 Abs 2 setzt „im Verwaltungsweg“ voraus; das
steht nur im Docstring.
**Fix:** `gruppe : Gruppe` als Eingabe; bei `rechtsanspruchMoeglich gruppe = false` → `nein` (Docstring: Leistungsart nach § 2
Abs 6 bleibt Voraussetzung).

### Klasse 3

5. **Anhaltung uneinheitlich:** `SbgGrvG.anspruch` und `TirGrvG.grundversorgung` geben bei Anhaltung `nein`, `StmkGrvG.anspruch`
   kennt sie nicht (getrennt `ruhenAusloeser`). Sbg § 10 unterscheidet „ruht“ und „endet“, der Docstring von `anspruch` nennt
   die Anhaltung nicht. **Fix:** Docstring Salzburg: „`nein` auch bei Anhaltung (§ 10: ruht, endet nicht)“; Steiermark: Hinweis,
   dass § 8 nicht in `anspruch` eingeht.
6. **Steiermark `verjaehrt` mit Unterbrechung:** `verjaehrt ⟨2026,7,1⟩ ⟨2027,1,1⟩ true = offen`, obwohl Unterbrechung nur
   verlängert. Mit Fix 3 (a) erledigt.
7. **Steiermark `einstellungPflicht`:** Die zweimalige Verweigerung wird über Z 13 und Z 14 zusammen gezählt oder je Ziffer; der
   Text („nach zweimaliger Verweigerung in den Fällen des Abs. 1 Z 13 und 14“) lässt beides zu. Der Docstring nennt die Lesart
   nicht. `nein` heißt außerdem nur dann „einzuschränken“, wenn ein Grund nach Abs 1 vorliegt
   (`einstellungPflicht heute false false 0 = nein`). **Fix:** beides in den Docstring.

### Klasse 4

8. `TirGrvG.Fall.ausreichendeMittel` liest keine Funktion (`rechtsvertretungAnspruch` hat ein eigenes Argument). Feld streichen.
9. `zweimal_einstellung`: „die Wegweisung führt immer dazu“ und `anzeige_drei_werktage`: „nie“ sind nur an einem Wert bewiesen.
   Allquantoren ergänzen (`∀ n`, `∀ w u, 3 < w → … = nein`, ab `stand43`).
10. Tirol, Vermutung der Notlage: „für alle Gruppen“ ist eine gut begründete Lesart, aber eine Lesart. LVwG-2026/23/2184-12 und
    1419-14 sprechen die Vermutung für Asylwerber und subsidiär Schutzberechtigte aus (mehr hatten sie nicht zu entscheiden).
    Im Befund „Lesart“ sagen.
11. `frage_tir_minderjaehrig`: „verdiene jetzt gut“, die Argumente setzen `ausEigenerArbeit := false` und
    `nachtraeglichBekannt := true`. Ergebnis richtig; Argumente `true true true false` wählen.
12. `frage_sbg_beratung`: § 15a gilt nur für Antragsteller; „Ich habe einen Antrag auf internationalen Schutz gestellt“ ergänzen.
13. `PRUEFBLATT.md`: Tirol § 12 verweist nicht auf § 1497 ABGB (§ 2 dort falsch); Sbg § 10 und Stmk § 24 stehen als „K“, sind
    aber modelliert; „Befund“ bei Sbg §§ 6, 9 und Stmk § 6 Abs 8 gibt es im Modulkopf nicht; die Begründung zu Sbg § 7 („per
    Verordnung“) übergeht die Anrechnung beim Lebensgefährten in Abs 2 (steckt in der Wertung `hilfsbeduerftig`).
14. Sbg-Kopf: Zitat „in hinreichend begründeten Ausnahmefällen“ weicht nur in der Großschreibung ab. Kein Handlungsbedarf.

### Außerhalb meiner Hälfte, bitte nachholen

Derselbe Suchfehler trifft die anderen Module: ‚GrundversorgungsG Krnt‘ liefert VwGH 19 und LVwG 22 Treffer,
‚GrundversorgungsG OÖ 2006‘ VwGH 16 (LVwG 0). Kärnten und Oberösterreich sagen derzeit vermutlich „keine Treffer“. Nicht
gelesen. Burgenland nicht erneut abgefragt.

### Ohne Befund

Handantworten und Grenztage (25 Stunden bzw. 24 Stunden und 1 Minute; 24 Stunden Anhaltung; mehr als drei Tage; drei
Werktage; zwei Wochen; ein Jahr; drei und fünf Jahre) stimmen mit dem Modell, außer wie oben. Alle „…“-Zitate der drei Köpfe
stehen in den Texten (außer Nr. 14). Sbg § 5 Abs 1 bis 3, § 11 Abs 3, § 15a Abs 2; Stmk § 3 Abs 2, § 14 Abs 1; Tirol § 2 Abs 5
bis 10, § 10 Abs 1 und 3 (Abs 3 schon 2019 gleich), § 12 Abs 1, § 21a. Alle Fragen der drei Länder im Ergebnis richtig.
„K“-Stellen erneut gelesen: Sbg §§ 2 und 7, Stmk § 13, Tirol §§ 8 und 14: keine Wirkung auf ein modelliertes Ergebnis.
Die Funde B1 bis B17 des früheren Reviews sind, soweit ich sie gesehen habe, im Code erledigt.

## Erledigung

| Fund | Erledigung |
|---|---|
| A1 | behoben: ab 2020 `offen`, Spannung als Wortlautfrage |
| A2 | behoben: Docstring, Kopf, Frage |
| A3 | behoben: Befund angeglichen, Beispiel für beide Lesarten |
| A4 | behoben: Feld `nachHaftNichtErschienen` |
| A5 | behoben: Antwort ergänzt |
| A6 | Docstring ergänzt |
| A7 | Wortlaut übernommen |
| A8 | im Befund als offen genannt |
| A9 | Docstring ergänzt |
| A10 | Docstring ergänzt |
| A11 | Docstring ergänzt (keine eigene Eingabe) |
| A12 | Docstring berichtigt, Wortlautfrage unter „Spannungen“ |
| A13 | offen: Vereinbarkeit mit der Aufnahmerichtlinie nicht geprüft |
| B1 | behoben: neu abgefragt (Kärnten und Oberösterreich ebenso), Abschnitte neu geschrieben |
| B2 | behoben: Spannung „Familienbeihilfe“ |
| B3 | behoben: `verjaehrt` neu, Satz und Befund nachgezogen |
| B4 | behoben: `bescheidNoetig` mit Gruppe |
| B5 | Docstrings ergänzt |
| B6 | mit B3 behoben |
| B7 | Lesart im Docstring |
| B8 | Feld gestrichen |
| B9 | Sätze auf alle Werte erweitert |
| B10 | als Lesart bezeichnet |
| B11 | Argumente geändert |
| B12 | Frage ergänzt |
| B13 | Arbeitsunterlage berichtigt |
| B14 | keine Änderung nötig |
