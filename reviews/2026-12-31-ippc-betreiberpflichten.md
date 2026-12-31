# Review: IPPC-Anlagen und Seveso-Betriebe, Burgenland und Kärnten (unabhängige Prüfung)

31. Dezember 2026. Keine Rechtsauskunft.

**Vorgehen:** Zuerst ohne Modell: Gesetzestexte (Fassung 29. Dezember 2026), Fragen und Signaturen gelesen, eigene Antworten und Grenztage
festgehalten. Danach die Module unter `BgldIPPC` und `KrntIPPC` (ohne die schon vorhandenen `Strafen`), die Fragendatei, die Befundzeilen und das
Prüfblatt verglichen.

**Bestätigt:** Die Antworten auf die neun öffentlichen Fragen stimmen mit den eigenen überein. Die Grenztage des Prüfblatts kommen bei einer
Nachrechnung in Lean so heraus. Die wörtlichen Zitate der Modulköpfe stehen im Normtext. Die Abfrage `judikatur "IPPC-AnlagenG Krnt 2002"`
(LVwG) liefert wie angegeben einen Treffer (KLVwG-2022-2023/5/2017, zu § 1). Drei als „ohne Wirkung“ geführte Stellen neu gelesen
(§ 4b und § 6a Ktn. IPPC-AnlG, § 28 Bgld. IAG): keine berechenbare Frist, die Einstufung hält.

## Befunde (nach Schwere)

### 1. Klasse 3: Burgenland, Betreiberpflichten des § 7 fehlen; der Ausschlussgrund trifft nicht zu

- **Text:** § 7 Abs 2 Z 4 Bgld. IAG (wiederkehrende Überwachung mindestens alle fünf Jahre für das Grundwasser und alle zehn Jahre für den
  Boden, außer bei systematischer Risikobeurteilung), Abs 2a (der Behörde „mindestens jährlich“ vorzulegen), Abs 5 (Fertigstellung vor der
  Inbetriebnahme anzeigen).
- **Modell:** `BgldIPPC/Aenderung.lean` führt Abs 2, 2a und 5 als „Wertungen und Verfahren“ unter `@nicht-modelliert`.
  `BgldIPPC/Betreiberpflichten.lean` hat weder Boden- und Grundwasserüberwachung noch jährliche Meldung. Die Kärntner Entsprechungen sind
  modelliert (`bodenueberwachungRechtzeitig`, `meldungRechtzeitig`). Das Prüfblatt sagt zu § 7 nur „Rest nicht modelliert“.
- **Vorschlag:** Beide Fristfunktionen für Burgenland ergänzen (Grundwasser fünf, Boden zehn Jahre), die Anzeige vor Inbetriebnahme ergänzen oder
  mit zutreffendem Grund ausschließen.

### 2. Klasse 1: Rückwärtsfristen an freien Tagen werden als „nein“ entschieden

- **Text:** § 4 Abs 3, § 13 Abs 2, § 14 Abs 2 und 7 Bgld. IAG, § 3 Abs 4 Ktn. IPPC-AnlG; keine Regel zum freien Tag.
- **Modell:** `anzeigeRechtzeitig` (beide Länder) und `dreiMonateVor`/`vorInbetriebnahme` antworten am folgenden Werktag `nein`. Beispiele:
  Ausführung 7. März 2027, Anzeige Montag 8. Februar; Inbetriebnahme 28. Mai 2027, Abgabe Montag 1. März (letzter Tag Sonntag, 28. Februar).
- **Regel:** AGENTS.md, Rückwärtsfristen: Wo weder Text noch Rechtssatz die Verschiebung anordnen oder ausschließen, ist sie eine offene Lesart
  (beide Enden, dazwischen `offen`). Im Kopf steht die Lesart, entschieden wird sie trotzdem.
- **Vorschlag:** Zwischen dem rechnerischen Tag und dem folgenden Werktag `offen`.

### 3. Klasse 1: `anpassungBis` (Burgenland) übergeht einen kürzeren festgelegten Zeitraum

- **Text:** § 9 Abs 7b Bgld. IAG: der Betreiber hat die Maßnahmen innerhalb von vier Jahren „oder falls durch die Behörde ein anderer Zeitraum
  festgelegt wurde, innerhalb dieses Zeitraums“ zu treffen. Abs 7a nennt nur den längeren.
- **Modell:** Jedes festgelegte Datum bis zum Vierjahresende ergibt das Vierjahresende. Veröffentlichung 1. Juni 2027, Bescheid 1. Juni 2029:
  Antwort 1. Juni 2031. Abs 7b steht unter `@nicht-modelliert` als „Instandhaltung, Meldungen, Prüfung und Anordnungen“.
- **Vorschlag:** Kürzeren Zeitraum als eigenen Ausgang oder offen führen, Abs 7b zuordnen. Das Verhältnis zu Abs 7a als offene Lesart nennen.

### 4. Klasse 1: Ganze MW und Tonnen können die Schwellen nicht abbilden

- **Text:** § 2 Abs 1 Bgld. IAG, § 1 Abs 1 und § 9c Abs 1 Ktn. IPPC-AnlG („mehr als 50 MW“, „mehr als 10 Tonnen“, „mehr als 20 MW“).
- **Modell:** `feuerungMW`, die Tonnenfelder und `thermischMW` sind `Nat`. 50,4 MW lässt sich nur als 50 oder 51 eingeben; mit 50 lautet die
  Antwort „nicht erfasst“. Ebenso nimmt `ueberpruefungRechtzeitig` die Frist des Bescheids nur in ganzen Jahren.
- **Vorschlag:** kW, kg und Monate als Einheit.

### 5. Klasse 1: Vorwärtsfristen als festes Datum, auch wenn es ein freier Tag ist

- **Modell:** `berichtsfristen` (beide Länder), `Seveso.berichtBis`, `zusatzbesichtigungBis`, beide `anpassungBis` und `pruefungBis` geben den
  rechnerischen Tag ohne offenen Ausgang. Beispiele: Besichtigung 31. Dezember 2027, Veröffentlichung bis Sonntag, 30. April 2028;
  `berichtBis` zum 1. Jänner 2027 gibt Samstag, 1. Mai.
- **Prüfblatt:** Die Angabe „freies Fristende: `offen`“ trifft für diese Funktionen nicht zu. Die Module widersprechen sich außerdem: Dieselbe
  Sechsmonats- oder Viermonatsfrist wäre in einer Rechtzeitigkeitsfunktion `offen`.
- **Vorschlag:** `Ende` mit zwei Tagen zurückgeben oder Prüffunktionen mit `rechtzeitigMitOderOhneVerschiebung`; Prüfblatt berichtigen.

### 6. Klasse 1: `zusatzbesichtigungBis` macht aus „offen“ dasselbe wie „nein“

- **Text:** § 9a Abs 4 Satz 3 Bgld. IAG, § 9 Abs 4 Satz 3 Ktn. IPPC-AnlG.
- **Modell:** `.offen` und `.nein` geben beide `none` (im Kärntner Beispiel festgeschrieben); der Docstring liest `none` als „nicht nötig“ oder
  „vor der Fassung“.
- **Vorschlag:** Eigener Ergebnistyp mit „nicht nötig“, „offen“, „bis Tag“.

### 7. Klasse 1: IG-L nimmt im Burgenland die ganze Anlage aus

- **Text:** § 2a Abs 4 Bgld. IAG: „hinsichtlich jener Umweltauswirkungen“; ebenso § 1 Abs 2 letzter Satz Ktn. IPPC-AnlG.
- **Modell:** `anlageErfasst` gibt bei `iglGenehmigung = .ja` `nein`. Der Kärntner Kopf sagt, die Eingabe meine eine bestimmte Auswirkung; der
  burgenländische sagt das nicht, und der Funktionsname spricht von der Anlage.
- **Vorschlag:** Aus `anlageErfasst` herausnehmen und als eigene Frage je Auswirkung führen.

### 8. Klasse 1: III. Abschnitt für Gewerbeanlagen unter den Schwellen als feststehend

- **Text:** § 1 Abs 3 Ktn. IPPC-AnlG nennt „die in Abs. 2 lit c genannten Anlagen“; Abs 2 spricht dort von IPPC-Anlagen.
- **Modell:** `energieAbschnittGilt` gibt für jede Gewerbeanlage `ja`, auch ohne eine Schwelle des Abs 1, und auch dann, wenn zugleich AWG oder
  WRG feststeht. Die Gegenlesart (nur IPPC-Anlagen im Sinne des Abs 1) wird nicht genannt, obwohl auch die andere Seite (§ 9c spricht von
  Anlagen der Energieeffizienz-Richtlinie) Gewicht hat.
- **Vorschlag:** Unter den Schwellen und beim Zusammentreffen `offen`, mit beiden Lesarten im Kopf.

### 9. Klasse 3: Seveso, zusätzliche Besichtigung fehlt, die Stelle ist aber als modelliert markiert

- **Text:** § 14a Abs 3 Satz 3 Bgld. IAG (nach schwerwiegendem Verstoß binnen sechs Monaten).
- **Modell:** `Seveso.abstandZulaessig` trägt `@key …/p14a…/abs3` für den ganzen Absatz; Satz 3 ist nirgends abgebildet.
- **Vorschlag:** Ergänzen und den Schlüssel auf Sätze einschränken.
- Daneben klein: § 14 Abs 5 Satz 1 (vorläufiger Sicherheitsbericht mit dem Genehmigungsantrag) ist unter „Inhalt und Wertungen“ ausgeschlossen,
  obwohl er einen Zeitpunkt nennt.

### 10. Klasse 2: Namen und Befund sagen mehr als bewiesen

- `abstand_hoechste_strenger`: „nie länger zulässig“, bewiesen ist ein Datum (zwei Jahre).
- Befund in `BgldIPPC/Betreiberpflichten.lean`: Der Bescheid ändere die Frist „in beide Richtungen“; `bescheid_kann_verlaengern` zeigt nur die
  Verlängerung.
- **Vorschlag:** Allsatz beweisen oder Wortlaut kürzen; ein Beispiel zur Verkürzung ergänzen.

### 11. Klasse 2: Befundzeile „Schweigen genehmigt“ ohne den Ausschluss

- `site/beitraege/befunde/APneu.md`: „Wer in Burgenland die Änderung einer großen Anlage vollständig anzeigt …“. Gerade große Anlagen fallen oft
  unter Bundesrecht (§ 2a Abs 3) und damit nicht unter § 7 Abs 4.
- **Vorschlag:** „einer vom Bgld. IAG erfassten Anlage (nicht Gewerbeordnung, AWG, EG-K, MinroG)“.

### 12. Klasse 2: `nachEintritt` antwortet `ja`, obwohl „unverzüglich“ nicht geprüft ist

- § 14 Abs 5 Satz 5 und Abs 7 letzter Satz verlangen „unverzüglich, spätestens jedoch“ binnen drei Monaten. Der Docstring sagt, nur die
  Höchstgrenze werde geprüft; das Ergebnis liest sich dennoch als rechtzeitig. Für § 13 Abs 2 gilt das nicht.
- **Vorschlag:** Wertung „unverzüglich“ als Eingabe oder bis zur Höchstgrenze `offen` für diese beiden Unterlagen.

### 13. Klasse 1, Randfälle

- `zukunftstechnikMoeglich` prüft nur einen Zeitraum; der Text nennt einen „Gesamtzeitraum“ (zweimal fünf Monate ergibt zweimal `ja`). Ein Ende
  vor dem Beginn wird nicht abgefangen.
- `anzeigestand` nimmt einen Bescheid an, der vor dem Einlangen oder nach dem Tag `heute` liegt.
- **Vorschlag:** Bisher genehmigte Monate als Eingabe; unmögliche Reihenfolgen abfangen.

## Hinweis außerhalb der Befunde

§ 12 Abs 2 Z 2 Bgld. IAG verweist für die Aktualisierung der Genehmigung auf „§ 10“; § 10 handelt vom Umgebungslärm. Möglicher Verweisfehler im
Gesetzestext; Fassungsgeschichte und Übergangsrecht nicht geprüft, keine Stelle des Pakets hängt daran.

## Nicht geprüft

Frühere Fassungen, Anlagen, die Abschnitte über Umweltinformationen und Umgebungslärm, die COVID-19-Gesetze. Kein Gate und kein Webseitenbau
(nicht Gegenstand dieser Prüfung).

## Erledigung

Alle Befunde wurden übernommen. Dateien unter `AustrianLawLean/`.

| Nr. | Was getan wurde |
| --- | --- |
| 1 | `BgldIPPC/Betreiberpflichten.lean`: `ueberwachungRechtzeitig` (Grundwasser fünf, Boden zehn Jahre), `meldungRechtzeitig` (jährlich), `fertigstellungRechtzeitig` (vor Inbetriebnahme). |
| 2 | `anzeigeRechtzeitig` (beide Länder) und `Seveso.dreiMonateVor`: zwischen dem rechnerischen Tag und dem folgenden Werktag `offen`; Lesart im Kopf. |
| 3 | `anpassungRechtzeitig` (Burgenland): ein kürzerer festgelegter Zeitraum gilt (§ 9 Abs 7b), Abs 7b zugeordnet, Verhältnis zu Abs 7a als Lesart im Kopf. |
| 4 | Leistung in kW, Mengen in kg, Frist des Bescheids in Monaten. |
| 5 | Feste Fristende-Daten durch Rechtzeitigkeitsfunktionen ersetzt (`anpassungRechtzeitig`, `pruefungRechtzeitig`, `zusatzbesichtigung`, `berichtRechtzeitig`); ein freies Ende ist `offen`. |
| 6 | Eigener Ergebnistyp `Zusatzbesichtigung` (keine Pflicht, Pflicht offen, rechtzeitig ja/nein/offen). |
| 7 | IG-L aus `anlageErfasst` herausgenommen; eigene Funktion `auswirkungErfasst` in beiden `Geltung`-Modulen. |
| 8 | `energieAbschnittGilt`: unter den Schwellen und bei zusätzlichem Bundesrecht `offen`, beide Lesarten im Kopf. |
| 9 | `Seveso.zusatzbesichtigung`; Schlüssel des § 14a Abs 3 auf Sätze eingeschränkt; Grund zu § 14 Abs 5 Satz 1 berichtigt. |
| 10 | Satz umbenannt (`zwei_jahre_je_risikostufe`, als Beispiel bezeichnet); `bescheid_aendert_die_frist` zeigt Verlängerung und Verkürzung. |
| 11 | Befundzeile nennt den Ausschluss der Bundesanlagen. |
| 12 | `Seveso.nachEintrittUnverzueglich` mit Wertung „unverzüglich“ für Sicherheitsbericht und Notfallplan. |
| 13 | `zukunftstechnikMoeglich`: Eingabe für frühere Abweichungen, Ende vor Beginn `none`; `anzeigestand`: unmögliche Reihenfolge `none`. |

Der Hinweis zu § 12 Abs 2 Z 2 Bgld. IAG (Verweis auf „§ 10“) ist nicht weiter verfolgt.
