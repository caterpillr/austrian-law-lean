# Semantisches Review vom 26. Dezember 2026: Prostitutionsgesetze Wien, Oberösterreich, Steiermark, Kärnten, Betrieb und Verbote (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/WrProstG/Betrieb.lean`, `AustrianLawLean/OoeProstG/Betrieb.lean`, `AustrianLawLean/StmkProstG/Betrieb.lean`,
`AustrianLawLean/KtnProstG/Betrieb.lean`, `AustrianLawLean/Fragen/ProstitutionBetrieb.lean` und die Änderungen an den Köpfen der
bestehenden Module.

## Prüfumfang

* Zuerst Normtexte, Fragen, Signaturen und Grenztage, dann Vergleich mit dem Modell.
* Als ohne Wirkung geführte Stellen nachgelesen: Wien §§ 10 bis 12 (§ 10 Abs 2 ist ein Verbot mit Strafe; im Kopf von
  `WrProstG.Querschnitt` als nicht modelliert genannt), Oö. §§ 14 bis 16 und K-PRG §§ 12 bis 15 (kein Ergebnis betroffen).
* Rechtsprechung: Abfrage zu § 7 Stmk ProstG (VwGH) wiederholt (Ergebnis widerspricht dem Dateikopf, 2.1); nachgeprüft § 6 Stmk,
  § 8 und § 16 WPG 2011; § 17 WPG 2011 in der Fassung vom 8. März 2023 (`LWI40013203`) abgerufen.
* Kein `lake build`, kein `#eval`; die Gegenbeispiele sind von Hand nachgerechnet.
* Grenztage (50 m, eine Woche, ein Monat, zwei Monate, drei und sechs Monate, ein, drei und fünf Jahre) stimmen mit der eigenen
  Rechnung oder sind als Lesart ausgewiesen; Ausnahme 4.3.

## Gesamturteil

Noch nicht fertig: Die Konkurrenzregel des Wiener Moduls nennt nach dem geltenden Text das falsche Delikt, der Kopf des
steirischen Moduls verneint Rechtssätze, die es gibt, und `darfBetreiben` kann nach einer angezeigten Stilllegung zu früh `ja` geben.

**Funde: Klasse 1: 1, Klasse 2: 6, Klasse 3: 6, Klasse 4: 5.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `WrProstG/Betrieb.lean`, `abs1LitBVerdraengt`, `hoechstNachKonkurrenz`, Abschnitt Rechtsprechung | Ra 2022/03/0274 erging zur früheren Gliederung: Dort war § 17 Abs 2 lit c der Betrieb unter Nichteinhaltung der Verordnung über die Sicherheitsvorkehrungen (`LWI40013203`). Geltend ist lit c der Betrieb nach einer Anzeige nach § 7 Abs 2 lit b, die Verordnung steht in lit d. Kopf, Docstring und Parameter `abs2LitCErfuellt` sagen ‚Abs 2 lit c (Verordnung)‘. Wer den Parameter nach dem geltenden Text belegt (Betrieb nach angezeigter Stilllegung), erhält eine Verdrängung, die der Rechtssatz nicht trägt. | Parameter auf die Verordnung beziehen (`abs2VerordnungsDelikt`, heute lit d), im Kopf sagen, dass der Rechtssatz die frühere lit c nennt und die Übertragung auf lit d eine Anwendung ist. Für Ro 2015/03/0036 ebenfalls die frühere Fassung nennen. |

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `StmkProstG/Betrieb.lean`, Kopf, `lageZulaessig` | ‚Zu § 7 Z 3 und § 13 kein Rechtssatz‘ ist für § 7 Z 3 falsch. Die Abfrage ‚ProstG Stmk 1998 §7‘ (VwGH) gibt 12 Treffer, darunter 2002/09/0141 (19. 10. 2005), 2003/09/0143 (4. 9. 2006) und 2008/09/0358 (22. 4. 2010) zu Z 3. Auch die Datumsangabe ‚16. 9. 2010 bis 9. 12. 2010‘ für die Rechtssätze zu §§ 6 und 7 passt nicht. 2003/09/0143 spricht vom Versagungsgrund, wenn ‚eine Belästigung der Nachbarschaft oder eine Verletzung des örtlichen Gemeinschaftslebens zu erwarten‘ ist: Jede der beiden Befürchtungen versagt. Das entscheidet die als offen geführte Frage zum „oder“ im Sinn von ‚beide müssen erfüllt sein‘ (der Rechtssatz steht im Zusammenhang mit dem Salzburger Polizeistrafgesetz). | Kopf berichtigen, Rechtssätze lesen und anführen. `lageZulaessig .ja .nein` entweder `.nein` (mit Rechtssatz und Spannung zum Wortlaut) oder `offen` mit Begründung, warum der Rechtssatz nicht reicht. |
| 2.2 | `WrProstG/Betrieb.lean`, `Betriebslage.stilllegungOhneNeueAnzeige`, `darfBetreiben` | § 7 Abs 3b Satz 1 verlangt die neuerliche Anzeige „und deren rechtskräftiger Kenntnisnahme“. Das Feld ist als ‚noch nicht neu angezeigt‘ beschrieben. Stilllegung angezeigt, neu angezeigt, noch nicht zur Kenntnis genommen: Feld `false`, alte Kenntnisnahme ‚rechtskräftig‘, Ergebnis `.ja`; richtig `.nein`. | Feld `stilllegungOhneNeueKenntnisnahme` mit entsprechendem Docstring (wie beim Wechsel). |
| 2.3 | `Fragen/ProstitutionBetrieb.lean`, `frage_stmk_plakat`; `StmkProstG/Betrieb.lean`, Befund ‚unabhängig vom Inhalt‘ | LVwG 30.9-3918/2024 hat festgestellt, dass das konkrete Plakat keine Stellenausschreibung war, sondern Werbung. Ob eine ernst gemeinte Personalsuche ‚Werbung für Bordelle‘ ist, ist damit nicht entschieden. Die Frage antwortet allgemein ‚Nein‘ zur Suche nach Mitarbeitenden. | Frage auf das entschiedene Plakat beschränken oder die allgemeine Personalsuche als offen ausweisen; im Befund ‚der Inhalt ist keine Eingabe: Das Modell setzt voraus, dass es Werbung für das Bordell ist‘. |
| 2.4 | `StmkProstG/Betrieb.lean`, `werbungVerboten` | Der Docstring sagt ‚`none` in der zweiten Komponente: nicht geregelt‘. Es gibt keine zweite Komponente, `.anderer` gibt `some .offen`. | Satz berichtigen. |
| 2.5 | `WrProstG/Betrieb.lean`, `ein_verstoss_nur_mit_erschwernis`, Befund zu § 8 Abs 3 | ‚Ein Verstoß allein schließt nur bei besonderen Erschwernisgründen aus‘ sagt mehr als der Beweis: Ohne Erschwernis gibt das Modell richtig `offen`, weil der Katalog mit „insbesondere“ eingeleitet ist und die Generalklausel daneben gilt. | ‚Ein Verstoß allein erfüllt den Katalog nur bei besonderen Erschwernisgründen; sonst bleibt die Generalklausel offen.‘ Satzname anpassen (etwa `ein_verstoss_ohne_erschwernis_offen`). |
| 2.6 | `Fragen/ProstitutionBetrieb.lean`, `frage_ooe_hausbesuch` | Gefragt wird nach einer Wohnung, ‚in der auch ein Kind lebt‘; § 13 stellt darauf ab, dass sich keine Minderjährigen „aufhalten“. Für ein abwesendes Kind trägt die Antwort ‚Nein‘ nicht. | Frage: ‚in der sich gerade ein Kind aufhält‘. |

## Klasse 3: Fehlende Prüfung, unvollständige Angaben

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `WrProstG/Betrieb.lean` und `WrProstG/Querschnitt.lean`, Nicht modelliert | § 8 Abs 2 (juristische Personen und Personengesellschaften) ist nicht modelliert und steht in keiner der beiden Listen mehr. | In `Betrieb` unter Nicht modelliert aufnehmen. |
| 3.2 | `StmkProstG/Querschnitt.lean`, Nicht modelliert | ‚§ 3 Abs 2 bis 5 … rechnet `StmkProstG.Betrieb`‘: § 3 Abs 4 Z 2 (Kennzeichnung und Beleuchtung) wird nirgends gerechnet, § 3 Abs 5 (Ausweis für Ausübung und Anbahnung, auch beim Hausbesuch) nur mittelbar über die Überlassung nach § 10 Abs 1. | Beide Stellen als nicht modelliert nennen (auch im Kopf von `Betrieb`). |
| 3.3 | `WrProstG/Betrieb.lean`, `natuerlicheGeeignet` | Kann nie `.ja` geben, weil `unzuverlaessig` nie `.nein` ist. Ein Ausgang ist unerreichbar, die Generalklausel des § 8 Abs 3 Satz 1 hat keine Eingabe. | Wertung `generalklausel` (Voreinstellung `.offen`) in `Vorbelastung`; Katalog geht vor. Beispiel mit `.ja`. |
| 3.4 | `OoeProstG/Betrieb.lean`, `ueberlassungVerboten`; `StmkProstG/Betrieb.lean`, `gelegenheitVerboten` | Beim zulässigen Hausbesuch stellt der Kunde seine Wohnung außerhalb eines Bordells zur Verfügung: `ueberlassungVerboten false true = some true` bzw. `gelegenheitVerboten false = some true`, obwohl § 13 Oö. SDLG und § 3 Abs 2 Z 2 Stmk ProstG die Ausübung dort erlauben. Die Spannung im Wortlaut ist nicht genannt. | Eingabe Hausbesuch, dort `offen` (oder `nein` als ausgewiesene Lesart) mit Wortlautfrage im Kopf. |
| 3.5 | `KtnProstG/Betrieb.lean`, `persoenlichGeeignet` (`juristisch`, `none`) | Eine fehlende Angabe zum Geschäftsführer ergibt `.nein` (Schweigen als nein). ‚Keiner bestellt‘ und ‚unbekannt‘ sind nicht getrennt; bei `juristischGeeignet` (OÖ) gibt die leere Liste richtig `offen`. | `none` als `.offen`, ‚keiner bestellt‘ als eigene Tatsache. |
| 3.6 | `WrProstG/Betrieb.lean`, `neueMeldungNoetig`, `Ort16` | Wer nach mehr als sechs Monaten wieder zur Kontrolle geht, aber nicht neu meldet, erhält `.nein`, weil nur die letzte Kontrolle zählt; § 5 Abs 7 verlangt die Meldung weiterhin. `Ort16` hat keinen Ort für geschlossene Räume, die kein Prostitutionslokal sind (§ 16 Satz 1, ‚Außerhalb der … Bereiche‘). | Docstring: letzte Kontrolle vor einer Unterbrechung von mehr als sechs Monaten bzw. eigene Eingabe; den fehlenden Ort als Konstruktor oder unter Nicht modelliert führen. |

## Klasse 4: Kleineres

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | Köpfe aller vier Module, Geltungsbeginn | ‚Jede Funktion … gibt `none`‘ bzw. ‚die Funktionen geben … `none`‘ stimmt nicht: Viele Funktionen haben keinen Stichtag (`lokalGeeignet`, `darfBetreiben`, `natuerlichGeeignet`, `juristischGeeignet`, `lageZulaessig`, `adressat` und weitere). | ‚Jede Funktion mit Stichtag‘. |
| 4.2 | `StmkProstG/Betrieb.lean`, `persoenlichGeeignet`, `anbahnungInVerordnungZulaessig` | Beide nutzen den Stichtag 21. 9. 2024; der Kopf nennt ihn nur für §§ 3 und 10 und gibt § 13 den 1. 1. 2014. | Kopf oder Stichtag angleichen. |
| 4.3 | `StmkProstG/Betrieb.lean`, `verordnungGilt` | `beginn` ist als erster Tag des Zeitraums beschrieben; dann liegt der dritte Jahrestag schon außerhalb, das Modell gibt dort `offen`. | `beginn` als Tag beschreiben, ab dem gezählt wird, oder am Jahrestag `.nein`. |
| 4.4 | `WrProstG/Betrieb.lean`, `abs2Adressat`, `abs1LitBVerdraengt` | Identitätsfunktionen (`AGENTS.md`: eine Identität ist kein Modell). | Eingaben trennen (Verantwortliche, Betreiberin) oder als Hinweis im Kopf führen. |
| 4.5 | `KtnProstG/Betrieb.lean`, Abschnitt Rechtsprechung und `frage_ktn_verlaengerung` | KLVwG-1854/5/2018 hat im Entscheidungstext § 7 lit b selbst auf den Verlängerungsantrag angewandt und die Beschwerde abgewiesen; ‚Anwendung‘ des Rechtssatzes ist vorsichtiger als nötig. ‚Derselbe Rechtsträger‘ meint das Gericht. | Entscheidungstext anführen; ‚Dasselbe Erkenntnis‘. |

## Erledigung

| Fund | Erledigt |
|---|---|
| 1.1 | Konkurrenzfunktion entfernt; der Rechtssatz steht im Dateikopf von `WrProstG.Betrieb` als nicht angewandt (frühere Fassung); `abs2Hoechststrafe` nur noch Rahmen und Adressat. |
| 2.1 | Am Wortlaut der Rechtssätze geprüft. `StmkProstG.Betrieb.lageZulaessig` folgt VwGH 2003/09/0143 (beide Erwartungen), Abschnitt „Spannungen“, Satz `lage_wortlaut_und_vwgh`; Kopf berichtigt. |
| 2.2 | Feld `stilllegungOhneNeueKenntnisnahme`. |
| 2.3 | Befund und Frage auf das entschiedene Plakat beschränkt. |
| 2.4 | Docstring berichtigt. |
| 2.5 | Satz umbenannt (`ein_verstoss_mit_erschwernis`), Befund enger. |
| 2.6 | Frage auf „aufhalten“ umgestellt. |
| 3.1, 3.2 | „Nicht modelliert“ ergänzt. |
| 3.3 | Feld `zuverlaessig` als Wertung nach § 8 Abs 3 Satz 1. |
| 3.4 | Hausbesuch als Eingabe, Ergebnis `offen`. |
| 3.5 | Bestellung und Voraussetzungen des Geschäftsführers getrennt. |
| 3.6 | Frühere Lücke als Eingabe; Ort „anderer Raum“ ergänzt. |
| 4.1 bis 4.3, 4.5 | Köpfe, Stichtag (§ 13: 2014) und `verordnungGilt` berichtigt, KLVwG-Zitat neu gefasst. |
| 4.4 | Identitäten entfernt. |
