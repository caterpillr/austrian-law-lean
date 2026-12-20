# Review PR #1215 (Landes-Prostitutionsgesetze, Tanzschulgesetze), Branch pr-1215

Gelesen: alle 11 neuen Lean-Dateien (WrProstG, StmkProstG, KtnProstG, NOeProstG je Querschnitt; LandesProstitution; WrTanzG, OoeTanzG, StmkTanzG je Bewilligung; Fragen/LandesProstitution, Fragen/Tanzschulen), site/befunde.md, site/module.md, site/build.py, stand/*.json und die Berichte unter reviews/ (nur zur Abgrenzung).
Werkzeuge: `hinweise.py` und `zitate.py` über alle 11 Dateien: 0 Fehler, 0 Hinweise. `stellen.py --streng`: kein Modul hat Stellen-Tags (Opt-in), nichts zu prüfen. Keine Mutation, kein Build.

Wichtige Einschränkung: Die Normtexte der sieben Landesgesetze (LWI…, LST…, LKT…, LNO…, LOO…) liegen im `.ris-cache` dieses Worktrees nicht vor (`saetze.py` meldet „FEHLT“; nur stand/*.json mit Hashes, ohne Text). Strafrahmen, Beträge, Fristen und Zahlen habe ich deshalb nur gegen die wörtlichen Zitate in den Dateiköpfen und das Review `reviews/2026-12-20-landes-gewerbe-neu-pr.md` abgeglichen (dort steht: alle Zahlen und Grenzwerte stimmen mit dem Wortlaut). Eine eigene Prüfung gegen den Gesetzestext ist das nicht.
Die Wochentage aller Beispiele (2027) und die Fristenden habe ich nachgerechnet: stimmen.

## Klasse 1 (falsches Recht)

Keine gefunden (im Rahmen der Einschränkung oben).

## Klasse 2 (fehlende Stelle)

**2.1 WrProstG/Querschnitt.lean:6-36 und 198-234: vier Strafrahmen ohne Wortlaut im Kopf.**
Der Kopf zitiert nur § 17 Abs 4 und Abs 6b. Modelliert und mit Beträgen belegt sind aber auch § 17 Abs 2 lit a (Betrieb ohne Kenntnisnahme, 7.000/10.000), Abs 3 (Freier, 500), Abs 5 lit a (außerhalb erlaubter Bereiche, 500) und Abs 6 lit a (Anzeige nach § 7 Abs 2 lit a bis f, 3.500/7.000). Im Kopf stehen davon keine Zitate, und `-- Modultabelle` nennt § 17 nur pauschal. Der Leser kann die Beträge und die „Wiederholungsstufe fehlt“-Aussagen (Docstring Zeile 220-222) nicht prüfen; die Aussage `betrieb_nicht_verdoppelt` hängt an Abs 2.
Fix: Abs 2, 3, 5 lit a, 6 lit a im Kopf wörtlich zitieren (Auszug mit den Beträgen) oder die Tatbestände streichen und unter `## Nicht modelliert` nennen.

## Klasse 3 (schwacher Satz, offene Lesart, Hausregel)

**3.1 Lesarten fest verdrahtet statt als Eingabe.**
Hausregel: Lesarten und Bezugstage sind Eingabe; hier liefert das Modell an der Grenze ein festes `ja`/`nein`.
* KtnProstG/Querschnitt.lean:110-113 (`abstandAusreichend`: `300 < m`) und NOeProstG/Querschnitt.lean:106-109 (`250 < m`): ob die Grenze (genau 300 m / 250 m) noch im „Umkreis“ liegt, ist im PR-Text selbst als offene Frage geführt, das Modell entscheidet sie aber (`abstand_grenze`, `umkreis_grenze` beweisen `some 300 = .nein`). Folge: `Fragen/LandesProstitution.lean:54-57` (`frage_ktn_300_meter`) und 68-71 antworten fest „Nein“ bzw. „Ja“ mit „nach der Lesart“. Fix: genau an der Grenze `.offen` liefern (oder die Lesart `grenzeEingeschlossen : Wertung` als Eingabe), die Sätze entsprechend umstellen (300 `offen`, 301 `ja`, 299 `nein`).
* KtnProstG:100-105 `eigenberechtigt` = 18 Jahre: Lesart „Volljährigkeit“ fest, obwohl sie als offene Frage (Erwachsenenvertretung) ausgewiesen ist. Fix: Ergebnis `Wertung` mit Eingabe „Erwachsenenvertretung/Beschränkung“ oder zumindest für 18+ nur `ja`, wenn die Eingabe das sagt.
* StmkTanzG:165-167 `fortbetriebAlterErfuellt` und WrTanzG:144-145 `kindFortfuehrungAlter`: „bis zur Vollendung des 24. Lebensjahres“ als `alter < 24` (vollendete Jahre). Der Stmk-Kopf (Zeile 71-73) sagt selbst, der Bezug der Altersgrenze auf Enkel sei Lesart und „nicht als Eingabe geführt“. Fix: Lesart als Eingabe (Enkel mit/ohne Grenze) oder Funktion nur für Kinder und Wahlkinder, Enkel `offen`.
* Alle Altersfunktionen (`minderjaehrig`, `unter18`, `verboten`, `eigenberechtigt`, `kindFortfuehrungAlter`, `fortbetriebAlterErfuellt`) nehmen „vollendete Lebensjahre“ als Nat und lassen den Tag der Vollendung weg („nicht modelliert“, WrProstG:52-54). `Grundlagen/Lebensalter.lean` (`vollendetAmAnfang`, `vollendetNachAblauf`, `lebensalter`) existiert und wird nicht benutzt. Fix: mindestens an einer Stelle (Prostitution: 17./18. Geburtstag) mit Geburts- und Stichtag über `Lebensalter` rechnen.

**3.2 Altbestand: Ausnahme ausgewiesen, aber das Modell antwortet falsch.**
* NOeProstG/Querschnitt.lean:59-62 (Annahme, § 10 Abs 3): für Lokale, die am 14. 4. 2021 angezeigt waren, gelten Umkreis (Z 2 letzter Spiegelstrich) und Z 3 nicht. `Ort.verbotZ2` und `Ort.keinVerbotModelliert` geben dort `nein`, das Gesetz trifft diese Aussage nicht. Fix: Feld `altlokal : Bool` (Tatsache) in `Ort`, bei `true` Z 2-Umkreis und Z 3 aus dem `oder` nehmen. Die Frage `frage_noe_251_meter` erwähnt es schon in der Antwort.
* KtnProstG/Querschnitt.lean:83-86 (Art II Abs 2 Novelle LGBl. 105/2012): bei Altbewilligungen gilt `Standort.modelliertErfuellt` nicht. Gleicher Fix (Feld `altbewilligung`).

**3.3 Fristen der Tanzschulgesetze als Eingabe statt gerechnet.**
WrTanzG:138-142 (`befugnisNachAbs1`, „binnen einem Monat ab Einlangen“) und StmkTanzG:136-157 (`Untersagung.binnenFrist/nachFrist`, „binnen vier Monaten nach Erhalt“) lassen den Leser selbst entscheiden, ob „binnen“ erfüllt ist. Die Prostitutionsmodule rechnen dieselbe Art Frist über `Grundlagen.Fristende` (und der PR-Text sagt „nie von Hand“). Das Wortlautmerkmal des § 2 Abs 1 Wr bzw. § 7 Abs 2 Stmk ist gerade die Frist. Fix: Eingaben `einlangen`, `untersagtAm : Option Datum`, `heute`; `Datum.plusMonate` und `Fristende.rechtzeitigMitOderOhneVerschiebung` (Verschiebung offen) wie in StmkProstG. Der Befund ist im Review vom 20. 12. als „3.4 nicht geändert“ geführt.

**3.4 „wenn nicht untersagt“ als notwendige Bedingung gelesen (Umkehrschluss).**
WrTanzG:138-142: § 2 Abs 1 sagt „ist … befugt, wenn die Behörde … nicht binnen einem Monat … untersagt“. Das ist hinreichend. Das Modell leitet aus der Untersagung `.nein` ab (`untersagung_binnen_monat`), auch bei erfüllten Voraussetzungen; der Kopf (Zeile 60-61) weist das als Lesart „nur nicht nach § 2 Abs 1“ aus, trotzdem ist `nein` in der Wertung eine Aussage über die Befugnis. Gleiches StmkTanzG:153-155 (`.binnenFrist => .nein`) und OoeTanzG:95-96 (`untersagt => .nein`). Hausregel: ohne „nur wenn“ kein Umkehrschluss. Fix: bei Untersagung `offen` (Untersagung beendet die Befugnis nach § 2 Abs 1 nicht ausdrücklich) oder die Rechtsfolge der Untersagung als eigene Eingabe/Wertung führen; mindestens den Docstring auf „Abs 1 gibt keine Befugnis“ mit Typ `Wertung` ohne `nein` formulieren.

**3.5 Doppelter Code statt gemeinsamer Querschnitt.**
* `inductive Strafe`, `strafeUebersteigt` fast wortgleich in WrTanzG:98-123 und StmkTanzG:108-127.
* `erloschen` in StmkProstG:143-151 und KtnProstG:205-213 wortgleich; der Kopf der K-PRG-Datei sagt „wie § 8 Abs 1 Stmk ProstG gerechnet“.
* `unter18`/`minderjaehrig`/`verboten` viermal; Pflegschaftsbedenken-Verbot ebenso.
* `berechtigtW` in OoeTanzG:121 und StmkTanzG:162 gleiche Form.
Fix: gemeinsame Datei in `Grundlagen` (z. B. `Verurteilungsschwelle`, `Erloeschen`) oder die eine Datei importiert die andere.

**3.6 Strafe: unmögliche Eingaben.**
WrTanzG:98-103, StmkTanzG:108-113: `Strafe.freiheit monate tage` erlaubt `tage ≥ 28/30` (Kopf: „`freiheit 2 40` wäre nicht normalisiert und gälte als nicht über drei Monate“). Hausregel: unmögliche Eingaben → `none`/eigener Typ, nie still falsch. Fix: Typ `tage : Fin 28` oder Smart-Konstruktor `Strafe.freiheit? : Nat → Nat → Option Strafe`, oder die Strafe in Tagen führen und „drei Monate“ als 90 Tage plus Lesart fassen.

**3.7 Unmögliche Zeitpunkte nicht abgefangen.**
* WrProstG:175-185 `aenderungDarfBegonnen`: `untersagtAm` vor `einlangen` oder nach `heute` ergibt trotzdem ein Ergebnis.
* StmkProstG:143-151, KtnProstG:205-213 `erloschen`: `unterbrochenSeit`/`aufnahme` vor `rechtskraft` oder `aufnahme > heute`.
* StmkProstG:171-176, KtnProstG:179-181 `fiktion*`: `bescheidAm` nach `heute`.
Fix: `Option`-Ergebnis oder `Wertung` mit `.offen` bei widersprüchlicher Zeitfolge.

**3.8 Brückensätze und Sätze ohne Aussagekraft.**
* LandesProstitution.lean:82-86 `fiktionen`: stellt die steirische Fiktion (nur Verfahren nach § 9, Vertreter) neben die Kärntner (Bordellbewilligung) und rechnet beide am selben Tag; der Docstring sagt selbst, die Fristen seien „nicht vergleichbar“. Der Satz klebt zwei unabhängige Fakten. Fix: streichen oder die beiden Gegenstände trennen.
* LandesProstitution.lean:66-73 `meldefristen_grenzen`, 52-55 `umkreis_grenzen`: wiederholen Sätze der Einzelmodule (`frist_eine_woche_grenze`, `meldung_drei_tage_grenze`, `meldung_ein_tag_grenze`, `abstand_grenze`, `umkreis_grenze`) und ergeben keinen Vergleich. Fix: streichen oder echten Vergleich beweisen.
* LandesProstitution.lean:40-48 `kaernten_abstand_genuegt_auch_noe`: Folge von `300 < m → 250 < m`, also zweier fester Konstanten; kein Rechtsgehalt über das Zahlenverhältnis hinaus.
* Entfaltungssätze, die aus `decide` über die Definition bestehen und im Docstring selbst „entfaltet die Definition“ sagen: WrProstG `betrieb_nicht_verdoppelt` (246), `anzeige_zwei_tatbestaende` (255); StmkProstG `mindest_hoechst_ziffer_4` (208), `strafe_ziffer_grenze` (226); KtnProstG `abstand_unbekannt` (119, `rfl`), `mindeststrafe_nur_ohne_bewilligung` (259), `wiederholung_hoeher` (270), `ohne_bewilligung_hoeher_als_sonstige` (265); NOeProstG `strafe_verdoppelt` (181); LandesProstitution `stmk_hoeher_als_ktn` (94), `wiederholung_uneinheitlich` (102); WrTanzG `untersagung_binnen_monat` (198), `ohne_untersagung_befugt` (201), `ohne_voraussetzungen_offen` (204), `untersagung_offen` (207), `voraussetzungen_entscheiden` (222, wiederholt `ohne_untersagung_befugt` und `ohne_voraussetzungen_offen` wörtlich), `abs1_hoeher_als_abs2` (215), `strafe_betraege` (218); StmkTanzG `untersagung_binnen_vier_monaten` (205), `ohne_untersagung_berechtigt` (208), `spaete_untersagung_offen` (212). Sie sind als solche ausgewiesen und nicht in den Modultabellen, wiederholen aber die Tabelle ohne Rechtssatz. Fix: auf je einen Satz kürzen oder durch eine echte Aussage ersetzen (z. B. Monotonie in der Zeit, Unabhängigkeit der Wertung).
* OoeTanzG:136-138 `untersagt_nie_berechtigt`: `cases v <;> rfl`, der Parameter `vollstaendig` ist bei `untersagt = true` wirkungslos; Hausregel „keine rfl über wirkungslose Parameter“. Fix: als Einzelbeispiel führen oder mit einer Aussage über den Parameter paaren.
* WrTanzG:147-148 `strafeMax (abs1 : Bool)`: Funktion über ein Bool für zwei Konstanten, in Cent, während alle anderen Strafrahmen in Euro stehen. Fix: Euro, zwei Konstanten oder `Nat`-Tabelle.

**3.9 WrProstG: Ort und „genau dann“ aus „sofern“.**
WrProstG:280-282 (`Ort.strassenZulaessigNachAbs1`): „zulässig, sofern Abs. 2 nichts anderes bestimmt“, im Docstring „also genau dann, wenn kein Verbot des Abs 2 greift“. „Sofern“ ohne „nur“ ist nicht abschließend (Hausregel); außerdem gibt die Funktion `Bool` und damit „zulässig“, obwohl Abs 4 und § 4 nicht geprüft sind (der Docstring sagt es, das Ergebnis tut es nicht). Fix: Rückgabe `Wertung` (`ja` nur wenn kein Verbot und Abs 4/§ 4 als Eingabe erfüllt, sonst `offen`) oder umbenennen in `keinVerbotNachAbs2` und den Satz „genau dann“ streichen.

**3.10 Negative Aussagen ohne Textgrundlage in der Prosa.**
* LandesProstitution.lean:33-34: „Kärnten kennt diesen Grund nicht“ (Pflegschaftsbedenken); im Kopf von KtnProstG ist § 3 Abs 1 nur bis lit a zitiert („[…]“), die übrigen Litera sind nicht gelesen im Kopf ausgewiesen. Fix: „im zitierten § 3 Abs 1 lit a nicht genannt“ oder Litera vollständig zitieren.
* LandesProstitution.lean:91: „Niederösterreich kennt kein Bewilligungserfordernis für Bordelle“: Schluss aus § 4 (Anzeige). Fix: „nach § 4 genügt die Anzeige“.

**3.11 Fragen mit festem Ergebnis trotz offener Lesart.**
Fragen/Tanzschulen.lean:158-166 `frage_stmk_vier_monate` antwortet „Nein“ („nach dem Wortlaut“), obwohl dieselbe Antwort Vorsatz/Rechtskraft als „offene Auslegungsfrage“ nennt. Fix: Antwort „Nach dem Wortlaut ja ausgeschlossen; ob auch … gemeint ist, ist offen“ als `Wertung` beweisen, oder die Frage auf „Schließt Z 1 nach dem Wortlaut aus?“ umstellen.
Fragen/LandesProstitution.lean:54-57 und 68-71: siehe 3.1.

## Klasse 4 (Prosa und Form)

**4.1 „Fassung:“ und „abgefragt am“ widersprechen dem Stand.**
Köpfe nennen 15. 12. 2026 (WrProstG:7, StmkProstG:8, KtnProstG:8, NOeProstG:7) bzw. 14. 12. 2026 (WrTanzG:6, OoeTanzG:6, StmkTanzG:6), stand/*.json und der PR-Text haben 20. 12. 2026 (`hash_stand`), die Köpfe sagen weiter unten selbst „Gesamtfassung vom 20. Dezember 2026“ (WrTanzG:82, OoeTanzG:78, StmkTanzG:8, 95). LandesProstitution:10 „Fassung vom 15. Dezember 2026“. Fix: einheitlich 20. 12. 2026.

**4.2 Code-Schrift um Parameternamen in Köpfen und Docstrings.**
Verstoß gegen die Hausregel (nur Definitions- und Satznamen in Code-Schrift):
* StmkProstG:109-110 (`naehe`, `blickkontakt`), 138-139 (`aufnahme`, `unterbrochenSeit`, `heute`), 166-168 (`verlaengerungMonate`, `zustellungGesichert`).
* KtnProstG:178 (`kdlgVoraussetzungen`), 108 und 161 (`none`: im Sinn von `Option`, noch tragbar).
* WrTanzG:87 (Kopf, `voraussetzungen`), 132-134 (`voraussetzungen`, `binnenMonatUntersagt`), 58 (`freiheit 2 40`), 63 (`Strafe.freiheit monate tage`).
* OoeTanzG:80 (Kopf, `vollstaendig`), 91-92 (`untersagt`).
* NOeProstG:156-157 (`hausbesuch := true`), 54 (`hausbesuch`).
* StmkTanzG:64, 74 (`Strafe.freiheit monate tage`, `freiheit 2 40`).
Fix: umformulieren („die Eingabe zum Hausbesuch“) oder Backticks entfernen.

**4.3 Modultabellen: Namen nicht eindeutig oder keine Sätze.**
Hausregel: eindeutige Satznamen (grep über AustrianLawLean). Doppelt vorhanden: `ausuebungVerboten_grenze` (WrProstG:117, StmkProstG:102), `erloeschen_grenze` (StmkProstG:156, KtnProstG:217), `fiktion_grenze` (StmkProstG:181, KtnProstG:185), `wiederholung_nie_niedriger` (WrProstG:237, StmkProstG:231). Die Modultabellen der Tanzgesetze führen Definitionen statt Sätze auf (`ausschlussNachZ1` in WrTanzG und StmkTanzG, `berechtigtNachAbs1` in OoeTanzG und StmkTanzG, `befugnisNachAbs1`, `ausschlussNachSatz1`) und sind dadurch doppelt. Fix: Sätze umbenennen (z. B. `wr_ausuebungVerboten_grenze`) oder je Modul eindeutige Namen wählen; in den Tanz-Tabellen Sätze (`drei_monate_ein_tag_ausschluss`, `unter_grenze_nie_ausschluss`, `getilgt_nie_ausschluss`, `nicht_in_auskunft_nie_ausschluss`) statt Definitionen. Dieselben Zeilen stehen in site/module.md (dort mitändern). Fragen/LandesProstitution hat keine Modultabelle-Zeile (Fragen/Tanzschulen schon).

**4.4 WrProstG:42-45: Satz zur Rechtsprechung ist sprachlich falsch.**
„Die Schließung setzt »der bloße Verdacht …« voraus“: gemeint ist „genügt“. Außerdem steht VwGH Ra 2024/03/0002 in der Modultabelle, wird aber „nicht abgebildet“ (Zeile 45-46); entweder aus der Tabelle nehmen oder das Gegenstück modellieren.

**4.5 WrTanzG:79-85: § 31 doppelt.**
„Nicht modelliert“ nennt §§ 30, 31 (Zeile 81), „Gelesen … ohne Einfluss“ führt § 31 (frühere Bewilligungen) zusätzlich (Zeile 84). Entscheiden: gelesen, dann aus der ersten Liste streichen.

**4.6 Prosa „ausdrücklich 18“.**
Fragen/LandesProstitution.lean:83 und site/befunde.md (neuer Eintrag „Das Mindestalter 18 steht in drei Ländern ausdrücklich“): ausdrücklich steht „18. Lebensjahr“ nur in Stmk (§ 3 Abs 1) und NÖ (§ 3 Abs 1); Wien sagt „minderjährigen“ (§ 4 Abs 1 lit a, 18 über § 21 Abs 2 ABGB), Kärnten „eigenberechtigt“. Fix: „in zwei Ländern ausdrücklich, in Wien als Minderjährigkeit, in Kärnten als Eigenberechtigung (Lesart)“; LandesProstitution.lean:23 „In allen vier Ländern gilt die Grenze 18“ entsprechend nennen.

**4.7 Fassungszeile und Fremd-NOR.**
In StmkProstG:7-9 steht die Dokumentnummer „§ 7 LST40004763“ in der Reihenfolge nach § 15; nur Ordnung (alle Nummern gehören zu eigenen Paragraphen, kein Fremd-NOR gefunden).

## Geprüft und in Ordnung

* Keine Namen von Privatpersonen, Dateinamen ohne Umlaute, `AustrianLawLean.lean`-Importe und site/build.py-Zuordnung (WrTanzG/OoeTanzG/StmkTanzG im Thema 5; Fragen-Gruppen 7 und 5) stimmig.
* Alle Beispiel-Wochentage und Fristenden 2027 nachgerechnet (1. 3., 3. 3., 6. 3., 8. 3., 4. 1., 4. 7., 8. 6., 13. 6., 29. 3. Ostermontag, 5. 4., 8. 9.): stimmen. Die Fristenrichtung (vorwärts mit Verschiebung offen, Kärnten rückwärts über `Fristfunktion.rueckwaerts`) passt zu den Hausregeln und zu `Grundlagen/Fristende.lean`.
* Hausregeln ohne Befund: „nur wenn“-Fälle (kein „nur wenn“ im Text modelliert, Ausschlüsse als hinreichend: `ausschlussNachZ1`, `ausuebungVerboten`, `verlaesslichkeitAusgeschlossen` mit „`false` heißt nicht verlässlich“); Wertungen (`naehe`, `blickkontakt`, `gewinnsucht`, `sittlichkeit`, `aufdringlich`, `haltestelleNah`, `kdlgVoraussetzungen`) als Eingabe und Feststehendes schlägt offen (`standortFrei`, `keinVerbotModelliert`, `berechtigtW`); Kärntner Fiktion nie `ja` ohne Satz-2-Voraussetzung (`fiktion_kdlg_nie_ja` ist ein echter Allsatz); Steiermark Fiktion nur § 9, Hausbesuch-Ausnahme nur Z 4 (`ausnahme_nur_z4` echter Allsatz mit `simp`); `ausnahme_nur_fuer_genanntes_verbot`; `mindest_unter_hoechst` als Allsatz.
* Rechtsprechung: Gericht und Aktenzahl genau angegeben (VwGH Ra 2024/03/0002, LVwG Steiermark 30.33-547/2024), als Auslegung gekennzeichnet; Zitate bestehen `zitate.py`.
* Fragen: Antworten stimmen mit Code und den zitierten Normen überein (Wien 17 Jahre, achter Tag, Wohngebiet; Stmk drei Tage, Vertreterfiktion; Ktn 300/301 m, sechs Monate; NÖ 251 m, Hausbesuch; Wien drei Monate; Stmk vier Monate und fünf Monate; Oö. Betrug; Kinder 23/24; 180 Tagessätze). Vorbehalte siehe 3.1, 3.11.

## Nicht geprüft

* Die Normtexte der sieben Gesetze selbst (Zwischenspeicher fehlt im Worktree). Nicht unabhängig geprüft: alle Beträge (WPG § 17: 800/1.600/7.000/10.000/3.500/500; Stmk § 15: 500 bis 10.000, 1.000 bis 20.000, 3.000/6.000; K-PRG § 16: 1.800 bis 5.400, 3.600 bis 7.200, 1.800/3.600; NÖ § 6: 3.600/7.200, drei und sechs Wochen; Wr TanzG § 29: 3.500/2.100; Stmk TanzG § 24: 2.200), alle Fristen und Abstände, die Ziffernzuordnung `§ 15 Abs 1 Z 4` (Bordell ohne Bewilligung) in der Steiermark, `§ 17 Abs 4 lit b` Wien, Inhalt der Abs 2 bis 4 des § 11a Stmk, § 5 Abs 4 Satz 2 K-PRG (K-DLG), Z 3 NÖ „sonstigen Haltestellen“.
* Die Wortlaute der beiden Rechtssätze/Entscheidungen (im RIS nicht abgefragt, Hinweis `hinweise.py`: „nicht prüfbar“).
* Mutationen und Build (Gate) nicht gelaufen.

## Zusammenfassung

Klasse 1: 0. Klasse 2: 1. Klasse 3: 11 (3.1 bis 3.11). Klasse 4: 7 (4.1 bis 4.7).
Urteil: kleiner Fix. Keine rechtlichen Fehler gefunden (soweit ohne Normtext prüfbar); zu beheben sind vor dem Merge vor allem 2.1 (Zitate zu WPG § 17), die Grenzen der Lesarten (3.1) und der Altbestand (3.2, als Feld), die Eindeutigkeit der Modultabellen (4.3) und die Datumsangaben (4.1). 3.3 bis 3.8 sind Folgearbeit und können als Issue folgen, wenn Harald den PR so mergen will.
