# Review StWG (Recht): Bund, Wien, Oö, Stmk, Bgld, Vbg

Stand 29. 12. 2026. Gelesen: stwg.diff, Gesamtfassungen (R1, W7–W9), OGH 1 Ob 62/21f, PRÜFBLATT; der alte Bericht erst danach. Nichts gebaut, keine Netzabfrage; Gegenbeispiele von Hand gerechnet. Pfade unter `AustrianLawLean/StWG/`.

## Klasse 1: falsches Ergebnis

### F1. Gesonderter (späterer) Entschädigungsbescheid: Frist läuft vor dem Bescheid ab
`Enteignung.lean`, `anrufungNachBeendigung` / `anrufungRechtzeitig` (`spaet` liest `bescheidErlassen` nicht).
Wortlaut Bund § 20 lit b: „im Enteignungsbescheid oder in einem gesonderten Bescheid“; lit c: „binnen drei Monaten ab Erlassung des die Entschädigung bestimmenden Bescheides“. OGH 1 Ob 62/21f Rz 20: der Bescheid gilt erst als „erlassen“, wenn die Enteignung endgültig feststeht. Es braucht also beides; maßgeblich ist der spätere Tag.
Beispiel: Enteignung beendet 2. 3. 2026, Entschädigungsbescheid 1. 9. 2026, Anrufung 1. 10. 2026. Modell Bund: `nein` (Ende 2. 6.); richtig `ja`. Länder: `offen`, obwohl beide Lesarten `ja` ergeben. Umgekehrt: Anrufung nach `beendet`, aber vor dem Bescheid, ergibt beim Bund `ja`.
Vorschlag: Fristbeginn `max bescheidErlassen beendet`; Anrufung davor `offen`. Beispiel mit späterem Bescheid ergänzen.

### F2. Burgenland: Hemmungsende am Wochenende wird nicht verschoben, sicheres `erloschen`
`Erloeschen.lean`, `vielleichtGehemmt` (`Datum.le tag (ende.plusTage …)`), wirkt in `fristStand` (alle Zweige) und `unterbrechungErloschen`.
§ 10 Abs 6 (befristet): Fristen „gehemmt“; Modul-Lesart: Ende am freien Tag ist `offen` (`fristOffen`).
Beispiel: Rechtskraft 5. 3. 2019, Baubeginn: Ende 5. 3. 2022 (Sa), mit 196 Tagen 17. 9. 2022 (Sa). Baubeginn oder Stichtag Mo 19. 9. 2022: `erloschen`; richtig `offen`.
Vorschlag: `fristOffen (ende.plusTage h) tag != .nein`; Grenzbeispiel.

## Klasse 2
Keine weiteren Funde.

## Klasse 3: Lücken, überdehnte Namen

* F3. `Erloeschen.lean`, `Ansuchen`: Ein abgelehntes Verlängerungsansuchen ist nicht darstellbar (`bewilligtBis = none` heißt anhängig; `anhaengig` sagt „noch nicht abgelehnt“). Nach Ablehnung liefert das Modell `verlaengerungAnhaengig` statt `erloschen`, außer man missbraucht `gruende := .nein`. Vorschlag: Feld `abgelehnt` oder Hinweis am Feld.
* F4. `Geltung.lean` „Nicht modelliert“ und PRÜFBLATT: Wien § 7 „ohne Wirkung: Unterlagen und Ermessen“ stimmt nicht. § 7 Abs 3: „Ohne Bewilligung errichtete Leitungsanlagen oder Abweichungen vom genehmigten Konsensplan sind unverzüglich zu beseitigen, sofern nicht die nachträgliche Bewilligung erwirkt worden ist.“ Eigene Rechtsfolge, nach § 15 auch strafbar. Nennen oder modellieren.
* F5. PRÜFBLATT „Wien 11a–14b ohne Wirkung“: § 14b Abs 2 verpflichtet den Betreiber, Betreten, Auskunft und Unterlagen zu ermöglichen (ausdrückliches Gebot, § 15 Abs 1: strafbar). Als „nicht modelliert“ führen.
* F6. `Vorarbeiten.lean`, `vbgBeginnZulaessig`: `ja` aus „darf erst nach Ablauf“ (notwendige Bedingung; § 5 Abs 7 und die Bewilligung bleiben ungeprüft). Ebenso `enteignungVollstreckbar` („erst vollstreckbar, sobald“; Bescheid nur im Docstring angenommen). Umbenennen (`…SperreAbgelaufen`, `…ZahlungErfuellt`) oder Voraussetzungen als Eingaben.

## Klasse 4

* F7. `Enteignung.lean`, `anrufungRechtzeitig`: `beendet` ist nur für den Fall eines VwG-Erkenntnisses beschrieben; wird der Bescheid gar nicht bekämpft, sagt der Docstring nicht, was einzusetzen ist.
* F8. `Erloeschen.lean`, `unterbrechungErloschen`: `wiederaufnahme` nach dem `stichtag` wird nicht abgewiesen (anders als `ereignis` in `fristStand`).
* F9. `Fragen`, `frage_stmk_verlaengerung`: Satz verunglückt („hat die Frist … rechtzeitig angesucht um zwei Jahre verlängert“). Vorschlag: „Auf ein rechtzeitiges Ansuchen hat die Behörde die Frist … um zwei Jahre verlängert.“
* F10. `Strafen.lean`, `erschwerend`: Vorarlberg verlangt „besonders erschwerende Umstände“, Wien „erschwerende“; am Parameter nennen.
* F11. `Vorarbeiten.lean`, `vorlaufKundmachung`: „durch Anschlag“ gilt für Oö nicht mehr (§ 5 Abs 3: nur „kundzumachen“).
* F12. PRÜFBLATT: Bund §§ 6, 7 „Ermessen“: § 7 Abs 1 ist gebunden („hat … zu erteilen, wenn“). Vbg § 20 räumt Rechtsansprüche ein; „ohne Wirkung“ nur für die modellierten Funktionen richtig.

## Ohne Befund

Fristdauern 3/5/1/3, Verlängerung und Abtragung je Land; § 3 Ausnahmen (Z 1–3, Grenzen, Zwangsrechte, Wien Abs 4); Vorläufe § 5 und § 8; Leitungsrechte samt Vbg § 14; Gerichte, Rückübereignung, Aufhebung; Strafrahmen, Verschulden, Versuch, Verjährungsbeginn; Vbg 2027 (nur § 3 Abs 3 und Übergangsbestimmung anders); Zitat OGH 1 Ob 62/21f Rz 22 wörtlich; Hemmungsdaten Bgld 2020/21 (45 und 151 Tage); Fall. Die letzten Korrekturen in `fristStand` (spätes oder offenes Ansuchen, Steiermark-Höchstjahr) sind bis auf F2 und F3 schlüssig.
Die drei nachgelesenen „ohne Wirkung“-Stellen: Wien § 7 (F4), Vbg § 20 (F12), Bund § 16 (zutreffend).

# Review StWG: nur Lean-Aussagen (nichts gebaut, keine Netzabfragen)

Kein Fund der Klasse 1. Keine leeren/widersprüchlichen Annahmen, keine stillen Bool-Defaults gesehen; alle 14 Fragen
beginnen mit Ja/Nein/Offen. StWG-Zeile in site/befunde.md („Drei Monate“) deckt sich mit `ogh_gegen_wortlaut`.

## Klasse 2

1. `Faelle/Starkstromleitung.lean`, `folge_untaetigkeit` + Kopf: Es wurde drei Jahre nicht gebaut, trotzdem sagt der Fall
   „die Anlage ist … abzutragen“ (`abtragungGeschuldet … true … = some .ja`). Nicht Gebautes kann nicht abgetragen werden.
   Dazu die Zeitfolge: Vorarbeiten (für den Bauentwurf) im März 2026, Baubewilligung schon rechtskräftig 10. 1. 2024.
   Vorschlag: Abtragungs-Teil samt Satz im Docstring streichen; Rechtskraft nach den Vorarbeiten (z. B. 2026, Stichtag 2029).

## Klasse 3

2. `Fragen/…`, `frage_wien_leitungsrecht`: „Muss ich in Wien … dulden? Nein“ gilt nur für Leitungen allein in Wien; führt
   die Leitung nach NÖ, gilt Bundesrecht mit Leitungsrechten. Vorschlag: „eine Leitung, die nur in Wien liegt“.
3. `Leitungsrecht.lean`, Befund zu `selbst_ausaesten_nach_monat`: „erst nach Ablauf eines Monats“ (notwendig); der Satz
   beweist nur die Gegenrichtung (nach dem Monat `ja`). Vorschlag: Satz „bis Fristende, Gefahr `.nein` → `some .nein`“.
4. `Enteignung.lean`, Befund zu `gericht_nur_burgenland_lvwg`: „im Burgenland LVwG, sonst ein Landesgericht“. Bewiesen ist
   nur LVwG → `.bgld`; beim Bund mit Antrag bis 2004 kommt `.bisherigesRecht`. Vorschlag: Äquivalenz; Vorbehalt Altanträge.
5. `Enteignung.lean`, Befund „Vorarlberg verlangt zusätzlich ein öffentliches Interesse“: Das Modell (und § 17 Vbg) verlangt
   es statt „Leitungsrechte reichen nicht“; „zusätzlich“ liest sich, als gelte beides. Vorschlag: beides sagen
   („verlangt keinen Vorrang der Leitungsrechte, dafür öffentliches Interesse“).
6. `Vorarbeiten.lean`, `vbgBeginnZulaessig`: `.ja` heißt nur „Veröffentlichungsfrist abgelaufen“; Abs 7 (Verständigung,
   eigene Funktion) kann noch entgegenstehen. Vorschlag: Name `vbgFristAbgelaufen` oder Verständigung mit einbeziehen.

## Klasse 4

7. `wien_ohne_leitungsrechtsvorbehalt` und `vorlaufKundmachung_stmk_viermal` sind `rfl`, `bgld_baubeginn_nicht_genannt`
   entfaltet nur die Tabelle: stehen als Befund/Modultabelle ohne Ausweis im Docstring (AGENTS 3). Ausweisen.
8. `Vorarbeiten.lean`, Befunde: „ohne Satz“ (Arbeitsnotiz) streichen; „Baubeginn-Vorlauf in OÖ doppelt so lang wie beim
   Bund“ hat keinen Satz (nur Definition/Beispiele).
9. `Fragen/…`, `frage_stmk_verlaengerung`: Satz verunglückt („hat die Frist … rechtzeitig angesucht um zwei Jahre
   verlängert“). Vorschlag: „Die Behörde hat die Frist … auf rechtzeitiges Ansuchen um zwei Jahre verlängert.“
10. Unmögliche Eingaben (Ereignis nach dem Stichtag) fängt nur `fristStand` ab; `unterbrechungErloschen`
    (`wiederaufnahme`), `verguetungNachEntzug` (`benuetzungAm`), `vbgSchadenersatzDesBelasteten` (`nutzungAm`) nicht.
11. `enteignungVollstreckbar`: `.ja` prüft nur die Zahlungsbedingung (im Docstring gesagt), der Name sagt mehr.

## Erledigung

| Fund | Was geschah |
|---|---|
| Recht F1 | `anrufungNachBeendigung` rechnet ab dem späteren von Bescheid und Verfahrensende (`spaeter_bescheid`). |
| Recht F2 | `vielleichtGehemmt` verschiebt auch das gehemmte Ende; Beispiel Burgenland. |
| Recht F3 | Docstring von `Ansuchen`: ein abgelehntes Ansuchen wird nicht übergeben. |
| Recht F4, F5 | Wien § 7 Abs 3 und § 14b Abs 2 unter „Nicht modelliert“. |
| Recht F6, Lean 6, 11 | Umbenannt in `vbgSperreAbgelaufen` und `enteignungZahlungErfuellt`. |
| Recht F7, F10, F11 | Docstrings ergänzt. |
| Recht F8, Lean 10 | Ereignisse nach dem Stichtag ergeben `none` (`unterbrechungErloschen`, `verguetungNachEntzug`, `vbgSchadenersatzDesBelasteten`). |
| Recht F9, Lean 2, 9 | Fragen berichtigt. |
| Recht F12 | Kein Fund am Modell; die Einstufung gilt für die modellierten Funktionen. |
| Lean, Klasse 2 (Fall) | `folge_untaetigkeit`: Rechtskraft nach den Vorarbeiten, Abtragung gestrichen. |
| Lean 3 | Satz `selbst_ausaesten_vor_monat`. |
| Lean 4, 5 | Befunde in `StWG/Enteignung.lean` berichtigt. |
| Lean 7, 8 | Sätze als ausgewiesen gekennzeichnet, Befunde in `StWG/Vorarbeiten.lean` bereinigt. |

## Nachkontrolle der Korrekturen

Unanfechtbarkeit des unbekämpften Enteignungsbescheids als Fristbeginn: in `StWG/Enteignung` als Lesart in Analogie gekennzeichnet.

Schlussprüfung vor dem PR: `Strafen.strafrahmen` gab für die unterlassene Fertigstellungsanzeige in Vorarlberg `nichtGenannt`; § 23 Abs 1 lit f bestraft
aber den Betrieb vor dieser Anzeige. Jetzt `offen`, mit Beispiel.
