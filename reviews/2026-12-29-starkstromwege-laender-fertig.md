# Review: Starkstromwegegesetze des Bundes und der Länder (29. 12. 2026)

Zwei unabhängige Prüfungen durch je einen frischen Agenten (Sonnet) nach `.agents/skills/semantische-pruefung/SKILL.md`,
ohne eigenen RIS-Zugriff. A: Gesetze, Geltung, Vorarbeiten, Erlöschen. B: Leitungsrechte, Enteignung, Strafen, Fragen, Fall.
Dazu eine Blindrechnung der Fristen aus dem Gesetzestext; ihre einzige Abweichung (rückwärts laufender Vorlauf, der am
Wochenende endet) ist A-F5.

## Erledigung

Jeder Fund wurde gegen Code und Gesetzestext geprüft und behoben oder unter „Nicht modelliert“ genannt.

* A: F1 Kalender für alle Jahre; F2, F3, F7, F8 Hemmung, offenes Fenster, Steiermark und verspätetes Ansuchen ergeben
  `offen`; F4 neues Fristende statt Wertung; F5 Vorlauf rückwärts mit `offen`; F6 Eingabe für den Antrag; F9 Befunde
  berichtigt; F10 Altanlagen unter „Nicht modelliert“ genannt; F11, F12 Stichtag bindet die Ereignisdaten; F13, F14 modelliert
  oder genannt.
* B: 1.1 bis 1.6, 1.8 und 1.9 im Code behoben; 1.7 Frage umgestellt; 2.1 und 2.2 berichtigt; Klassen 3 und 4 in
  Docstrings, Fragen und „Nicht modelliert“ nachgezogen.

Ein dritter frischer Agent hat danach die Korrekturen und drei Zeilen des Prüfblatts stichprobenartig geprüft (nicht die
Diffs von `Gesetze`, `Geltung`, `Vorarbeiten` und `Fragen`, keine Rechtsprechung). Funde und Erledigung:

| Fund | Erledigung |
|---|---|
| Burgenland: sicher rechtzeitiges offenes Ansuchen ergab `offen` | behoben, Beispiel |
| Steiermark: nach dem Höchstjahr `offen` statt `erloschen` | behoben, Beispiel |
| Verspätetes Ansuchen mit Bescheid blieb auch nach dem bewilligten Ende `offen` | behoben, Beispiel |
| Vorarlberg: verspätet anhängige Streitfrage hob die Frist auf | Eingabe verlangt jetzt Rechtzeitigkeit |
| Vorarlberg: offenes Verlängerungsansuchen bei Unterbrechung nicht darstellbar | Eingabe `ansuchenOffen`, Beispiel |
| Vorarlberg: über sechs Monate bewilligte Frist blieb ewig `offen` | nach sechs Monaten `nein` |
| Bund § 22 und Vbg § 7 Abs 6 als „ohne Wirkung“ geführt | unter „Nicht modelliert“ genannt |

Diese letzten Korrekturen sind nicht mehr fremd geprüft; sie bauen und bestehen das Gate.

## Review A

Stand: 29. Dezember 2026, uncommitteten Stand. Geprüft gegen
`die Gesetzestexte` und die gespeicherten RIS-Seiten. Kein RIS-/Web-Zugriff, keine Projektdatei geändert.
Die vier Module bauen. Die Ausgaben unten stammen aus `#eval` (einer Testdatei).
Pfade relativ zu `AustrianLawLean/StWG/`.

### Klasse 1: falsches Ergebnis

#### F1. `fristOffen` kennt nur die Feiertage 2026 und 2027
`Gesetze.lean:119-123` (Behauptung in `Gesetze.lean:11-16`).
`fristOffen` ruft `MaterielleFrist.inFrist` mit `Fristende.kalender2026` auf. Dieser Kalender deckt nach seinem
eigenen Docstring nur 2026 und 2027 ab.
Norm: § 10 Abs 1 lit a Bund („nicht innerhalb von drei Jahren“), Verschiebung nach der eigenen Lesart des Moduls
(§ 903 ABGB, Art 5 EuFrÜb).
Eingaben:
* `fristOffen ⟨2028,1,6⟩ ⟨2028,1,7⟩ = .nein`. Der 6. 1. 2028 ist ein Feiertag (Donnerstag), richtig wäre `offen`.
* `fristStand .bund .baubeginn ⟨2025,1,6⟩ ⟨2028,1,7⟩ (some ⟨2028,1,7⟩) none = some .erloschen`. Der Baubeginn am
  ersten Werktag führt also sicher zum Erlöschen.
* `verlaengerungVoraussetzungen .bund … .ja ⟨2028,1,7⟩ ⟨2028,1,6⟩ = some .nein`.
Ebenso betroffen: alle Jahre ab 2028 und vor 2026, `unterbrechungErloschen`, `vbgBeginnZulaessig`.
Fix: `Fristende.argKalender .offen` (deckt alle Jahre) statt `kalender2026`. Dazu ein Beispiel mit einem Feiertag
außerhalb 2026/27.

#### F2. Burgenland: Die Hemmung wird beim Verlängerungsansuchen nicht berücksichtigt
`Erloeschen.lean:112-126` und `:162-169`.
Norm: § 10 Abs 3 Bgld („darum vor Fristablauf angesucht wird“) und der befristete Abs 6 (Hemmung).
Eingabe: `fristStand .bgld .baubeginn ⟨2019,3,1⟩ ⟨2023,1,1⟩ none (some ⟨⟨2022,4,1⟩, .ja, none⟩) = some .erloschen`,
mit `bewilligtBis = some ⟨2025,1,1⟩` ebenfalls `erloschen`.
Das rechnerische Ende ist der 1. 3. 2022, mit 196 Tagen Hemmung liegt es erst im September 2022. Das Ansuchen kann
also rechtzeitig sein. Das widerspricht `Erloeschen.lean:52` (‚nie `erloschen`, solange die Hemmung den Ausgang
ändern könnte‘). Dieselbe Eingabe mit `ereignis` statt Ansuchen gibt richtig `offen`.
Fix: Ist `fristOffen ende a.gestellt = .nein` und `vielleichtGehemmt g anker ende a.gestellt`, dann `offen`
(in `massgeblichesEnde` und `anhaengig`).

#### F3. Ein Ansuchen im offenen Fenster gilt als rechtzeitig
`Erloeschen.lean:112-113`, `:122-126`.
Norm: § 10 Abs 3 Bund („und darum vor Fristablauf angesucht wird“).
Ende So 10. 1. 2027, angesucht Mo 11. 1. (`fristOffen` = `.offen`):
* ohne Bescheid: `fristStand .bund .baubeginn ⟨2024,1,10⟩ ⟨2027,3,1⟩ none (some ⟨⟨2027,1,11⟩,.ja,none⟩)` =
  `verlaengerungAnhaengig` (Docstring: ‚Rechtzeitig angesucht‘);
* mit `bewilligtBis 2029-01-10`: sicher `laeuft`.
Beides müsste `offen` sein, denn die Rechtzeitigkeit steht nicht fest.
Fix: Bei `fristOffen ende a.gestellt = .offen` und Stichtag nach dem Ende `offen` liefern.

#### F4. Vorarlberg: Eine einmal erteilte Verlängerung der Unterbrechungsfrist wirkt für immer
`Erloeschen.lean:174-183`.
Norm: § 10 Abs 2 Vbg: „Die Frist nach Abs. 1 lit. e kann verlängert werden, wenn die Leitungsanlage betriebsbereit
ist …“. Verlängert wird die Frist, sie entfällt nicht.
Eingabe: `unterbrechungErloschen .vbg ⟨2020,1,1⟩ ⟨2035,1,1⟩ none .nein .ja = some .nein` (15 Jahre Stillstand).
Fix: Statt `verlaengert : Wertung` das neue Fristende (`Option Datum`) als Eingabe und damit rechnen, wie bei
`Ansuchen.bewilligtBis`. Die Frage `frage_vbg_unterbrechung` (‚sofern keine Verlängerung erteilt wurde‘) mitziehen.

#### F5. Die Rückwärtsfrist wird still nicht verschoben
`Vorarbeiten.lean:45-51`, `:82-90`; das Beispiel `:192` schreibt das sichere `nein` fest.
Norm: § 5 Abs 3 Bund „spätestens eine Woche vor Aufnahme der Vorarbeiten“; § 8 ebenso.
Eingabe: Beginn So 14. 3. 2027, Meldung Mo 8. 3.:
`kundmachungRechtzeitig` und `baubeginnRechtzeitig .bund` geben `some .nein`.
AGENTS.md 3.2 (‚Fristen: Rahmen, Beginn, Richtung‘) verlangt bei Rückwärtsfristen mit einer Handlung: beide Enden
rechnen, dazwischen `offen`. Die Gegenlesart nur zu nennen (‚nicht gerechnet‘) genügt danach nicht.
Betroffen sind auch `vbgVerstaendigungGewahrt` und Stmk (vier Wochen).
Fix: Zwischen dem rechnerischen Tag und dem verschobenen Tag `.offen`.

#### F6. Wien: sicheres „nein“ ohne den Antrag auf Entscheidung
`Vorarbeiten.lean:117-120`, Beispiel `:204`.
Norm: § 5 Abs 3 Wien: „Werden … Einwendungen erhoben, so entscheidet auf Antrag eines der Beteiligten … die
Behörde. … Vor der Entscheidung der Behörde darf mit den Vorarbeiten nicht begonnen werden.“
Eingabe: `wienBeginnZulaessig ⟨2026,3,4⟩ true false = some .nein`, auch wenn niemand einen Antrag gestellt hat. Ob
die Sperre schon mit den Einwendungen eintritt oder erst mit dem Antrag, sagt der Text nicht.
Fix: Eingabe `entscheidungBeantragt`; beantragt und nicht entschieden ergibt `nein`, Einwendungen ohne Antrag
ergeben `offen`.

#### F7. Steiermark: harter Schnitt nach einem Jahr auch am Wochenende
`Erloeschen.lean:129-130`.
Eingabe: `fristStand .stmk .baubeginn ⟨2023,1,10⟩ ⟨2027,1,11⟩ none (some ⟨⟨2025,12,1⟩,.ja,none⟩) = some .erloschen`.
Das Ende (10. 1. 2026) ist ein Samstag, das um ein Jahr verlängerte (10. 1. 2027) ein Sonntag. Nach der Lesart des
Moduls könnte die verlängerte Frist noch den 11. 1. (oder, ab dem verschobenen Ende gerechnet, den 12. 1.) erfassen.
Fix: `rettet` über `fristOffen (ende.plusJahre 1) stichtag != .nein`.

### Klasse 2: falsche oder überdehnte Aussage

#### F8. Verspätetes Ansuchen trotz erteiltem Bescheid
`Erloeschen.lean:122-126`, Befund `:37` (‚Ein Ansuchen nach Fristablauf verlängert nichts‘).
Eingabe: `fristStand .bund .baubeginn ⟨2023,1,10⟩ ⟨2027,3,1⟩ none (some ⟨⟨2026,2,1⟩,.ja,some ⟨2028,1,10⟩⟩)` =
`erloschen`.
Die Behörde hat hier verlängert. Ob dieser Bescheid trotz verspäteten Ansuchens wirkt (Rechtskraft), sagt der Text
nicht. Das Modell ist auch uneinheitlich: Ein Stmk-Bescheid über mehr als ein Jahr ergibt `offen`, ein Bescheid
ohne Gründe (`gruende = .nein`) gilt. Fix: `offen`, oder die Lesart im Abschnitt `## Lesarten` benennen.

#### F9. Befunde in Vorarbeiten
`Vorarbeiten.lean:39-43`:
* Die Vorarlberger Zwei-Wochen-Fristen fehlen in der Aufzählung des Vorlaufs.
* `:42` zitiert `stmk_frist_hoechstens_drei_jahre` auch für ‚einmal um höchstens ein Jahr‘. Der Satz beweist nur
  die drei Jahre (für die Verlängerung gibt es nur Beispiele zu `stmkVerlaengerungsendeZulaessig`), und ‚einmal‘ ist
  nirgends modelliert.
* `:43` zitiert die Definition `vorlaufBaubeginn`, keinen Satz.

### Klasse 3: Lücken (Übergangsrecht, fehlende Voraussetzungen)

#### F10. Altanlagen bei den Novellen zu § 3 Abs 2 (Stmk, Oö)
`Geltung.lean:49-54` und `:148-150`.
* Stmk § 24a Abs 1: „§ 3 Abs. 2 in der Fassung der Novelle LGBl. Nr. 32/2000 findet auf Anlagen, die vor
  Inkrafttreten dieser Novelle bereits bestanden haben, keine Anwendung.“ (in Kraft 19. 2. 1999, § 25a Abs 1).
* Oö Art IV Abs 3 (Nov. LGBl 20/1999): „Auf die … (§ 3 Abs. 2 …) genannten Leitungsanlagen, die vor Inkrafttreten
  dieses Landesgesetzes bereits bestanden haben, findet dieses Landesgesetz keine Anwendung.“
Weder modelliert noch unter ‚Nicht modelliert‘ (dort nur Vbg § 25 Abs 4 und 5).
`vonBewilligungAusgenommen` hat keine Eingabe dafür und antwortet sicher. Fix: mindestens beide nennen, besser eine
Eingabe ‚bestand am 19. 2. 1999‘ mit `offen`.

#### F11. Vorarlberg § 27 Abs 3 fehlt
`Vorarbeiten.lean:99-105`.
„Kundmachungen nach § 5 Abs. 6 in der Fassung vor LGBl.Nr. 4/2022, die vor dem 1. Juli 2022 begonnen wurden, sind
nach den Bestimmungen in der Fassung vor LGBl.Nr. 4/2022 zu beenden.“
`vbgBeginnZulaessig ⟨2022,7,5⟩ ⟨2022,6,27⟩ ⟨2022,7,5⟩ = some .nein` wendet trotzdem das neue Recht an.
Fix: `veroeffentlicht < 2022-07-01` ergibt `offen` oder `none`.

#### F12. Der Stichtag bindet die Ereignisdaten nicht (Oö § 8)
`Vorarbeiten.lean:152-156`.
§ 8 Oö gilt in der modellierten Fassung (zwei Wochen) erst ab 1. 1. 2023; davor galt `LOO12001048`, deren Text
nicht gespeichert ist. `baubeginnRechtzeitig .ooe ⟨2026,3,2⟩ ⟨2022,5,2⟩ ⟨2022,5,11⟩ = some .nein` beurteilt einen
Vorgang von 2022 nach neuem Recht. Allgemein prüfen die Funktionen nur `stichtag`, nicht `beginn`/`gemeldet`.
Fix: `giltAm` auch auf das maßgebliche Ereignisdatum anwenden (mindestens Oö § 8, Vbg § 5) oder die Annahme
‚Stichtag = Zeit des Vorgangs‘ im Kopf nennen.

#### F13. Pflichten fehlen und stehen nicht unter „Nicht modelliert“
`Vorarbeiten.lean:57-59`.
* Stmk § 5 Abs 3 Satz 2: „Der Bewilligungswerber hat spätestens vier Wochen vor Aufnahme der Vorarbeiten die
  Grundeigentümer nachweislich schriftlich von der Erteilung der Bewilligung in Kenntnis zu setzen.“
  `kundmachungRechtzeitig .stmk = .ja` sagt darüber nichts. Das Gegenstück in Vorarlberg (§ 5 Abs 7) ist modelliert.
* Wien § 8 Satz 2: Anzeige des Betriebsbeginns eine Woche vorher, bei Überprüfung erst danach.
Fix: modellieren oder nennen.

#### F14. Kleinere Lücken
* `Vorarbeiten.lean:159-164`: Keine Eingabe, wer die Entschädigung verlangt. Hypothekargläubiger sind ausgenommen
  (Vbg § 5 Abs 8: „mit Ausnahme der Hypothekargläubiger“).
* `Erloeschen.lean:103-109`: Nur ein Ansuchen bzw. eine Verlängerung je Frist darstellbar. Eine zweite
  Verlängerung (außer Stmk möglich) lässt sich nicht eingeben.
* `Erloeschen.lean:152`: Ein `ereignis` nach dem `stichtag` gilt als `eingehalten`
  (`fristStand .bund .baubeginn ⟨2026,1,10⟩ ⟨2026,3,1⟩ (some ⟨2027,1,1⟩) none`). Unmögliche Eingaben abfangen.

### Geprüft, ohne Fund

* Wörtliche Zitate in den Köpfen der vier Module (Bund §§ 1, 2, 3, 5, 8, 10; Wien §§ 3, 5; Stmk §§ 5, 9; Vbg
  §§ 3, 5, 10): stichprobenweise bzw. nach Augenschein gleich. Kein maschineller Zitatlauf von mir.
* VwGH-Rechtssatz Ra 2018/04/0180 (L01): Zitat und Aussage stimmen. VfGH V 129/03: Zusammenfassung und ECLI stimmen.
* Erlöschen: Die gespeicherten Suchen (OGH 1 Treffer, VwGH 4) ergeben ‚fünf Treffer‘; die Entscheidungen selbst
  habe ich nicht inhaltlich nachgelesen.
* Fristdauern 3/5/1/3 Jahre in allen sechs Gesetzen gleich.
* Starkstromschwellen (über 42 V, mehr als 100 W), Z 1 bis Z 3 samt Grenzen 1 000 / 45 000 V, Zwangsrechte,
  Zweiländerfall, Ausnahmen des § 1 Abs 2.
* Kundmachungsvorläufe (7/28 Tage), Baubeginnsvorläufe (7/14), Vbg „nach Ablauf“ (Tag 15), Stmk-Höchstdauer
  (beide Seiten der Grenze).
* Abtragung nach dem Erlöschen (Bund/Oö/Bgld, Stmk, Wien, Vbg) gegen die jeweiligen Absätze.
* `fassungBis` Vbg: Von den verglichenen Vbg-Paragraphen weicht in der Fassung 2027 nur § 3 Abs 3 ab (eigener
  Textvergleich der gespeicherten Seiten).
* `Fragen/Starkstromwege.lean`, soweit sie diese vier Module betrifft: Antworten stimmen mit dem Text, mit dem
  Vorbehalt F4 (`frage_vbg_unterbrechung`).
* Nicht geprüft: Leitungsrecht, Enteignung, Strafen (nicht Teil dieses Auftrags).

## Review B

Stand der Prüfung: 29. 12. 2026. Geprüft gegen die Gesetzestexte unter den Gesetzestexten, die gespeicherten RIS-Seiten und
VStG § 8 aus `.ris-cache/GF_10005770_2026-12-28.html`. Kein RIS- oder Webzugriff, keine Änderung im Repo.
Pfade relativ zu `AustrianLawLean/`.

Die beiden Faelle-/Fragen-Module bauen. Alle unter „Eingabe“ genannten Ergebnisse aus Leitungsrecht, Enteignung und Strafen sind
mit `#eval` bestätigt (14 von 14 `true`); die Befunde zu Fragen und Prosa sind gelesen, nicht ausgeführt.

### Klasse 1: falsches Ergebnis

#### 1.1 Wesentliche Behinderung: außerhalb Vorarlbergs sicheres „ja“
`StWG/Leitungsrecht.lean:93–99`, Beispiel Zeile 220.
Recht (Bund § 14 Abs 2 Satz 1; wortgleich Oö § 14 Abs 2, Stmk § 13 Abs 2, Bgld § 14 Abs 2): „Durch die Leitungsrechte darf der
widmungsgemäße Gebrauch der zu benutzenden Grundstücke nur unwesentlich behindert werden.“
Eingabe: `einraeumung .bund ⟨2026,3,2⟩ { beispielAntrag with wesentlichBehindert := .ja }` → `.ergebnis .ja` (ebenso Oö, Stmk, Bgld).
Ein Leitungsrecht, das den Gebrauch wesentlich behindert, darf es nach keinem der Gesetze geben. Vorarlberg nennt es als
Versagungsgrund, die anderen als Schranke des Rechts.
Vorschlag: `wesentlichBehindert` in allen Ländern auswerten (mindestens nie `.ja`); Beispiel Zeile 220 und Kopf anpassen.

#### 1.2 Vbg § 14 Abs 2: die behördliche Frist kann die gesetzliche verkürzen oder die Antwort verdecken
`StWG/Leitungsrecht.lean:155–163`.
Recht: „innerhalb von zwei Monaten die erforderlichen Vorkehrungen zu treffen. Diese Frist kann … auf höchstens sechs Monate
**verlängert** werden“.
Eingabe a: Anzeige 2. 3. 2026, getroffen 20. 4. 2026, `bewilligtBis := some ⟨2026,4,2⟩` → `.nein`; ohne `bewilligtBis` → `.ja`.
Eine „Verlängerung“ darf nicht verkürzen (AGENTS.md, „Fristen: Rahmen, Beginn, Richtung“).
Eingabe b: `bewilligtBis` sieben Monate nach der Anzeige, getroffen nach einer Woche → `.offen`, obwohl die Zweimonatsfrist gewahrt ist.
Vorschlag: Ende = Maximum aus Zweimonatsende und gedeckeltem `bewilligtBis`; bis zum Zweimonatsende immer `.ja`.

#### 1.3 Vbg § 14 Abs 2 letzter Satz fehlt: anhängige Streitfrage schaltet die Frist aus
`StWG/Leitungsrecht.lean:155–163`.
Recht: „In diesem Fall finden die Bestimmungen über die Frist zur Durchführung der vom Belasteten geforderten Vorkehrungen keine
Anwendung.“
Eingabe: Streitfrage rechtzeitig anhängig (`vbgStreitfrageRechtzeitig = .ja`), getroffen nach fünf Monaten →
`vbgVorkehrungenRechtzeitig` sagt `.nein`; die Funktion hat dafür keine Eingabe.
Vorschlag: Eingabe `streitfrageAnhaengig`; dann eigener Ausgang „Frist gilt nicht“. Auch die Voraussetzung des Satzes 2
(Nutzung nur nach Beseitigung, Änderung oder Absicherung möglich) ist keine Eingabe.

#### 1.4 Wien, erschwerende Umstände: Arrest nicht nur ersatzweise
`StWG/Strafen.lean:96–131` (Zeile 117 ff.), Docstring Zeile 95 („`erschwerend` wirkt nur in Vorarlberg auf den Geldrahmen“).
Recht (Wien § 15 Abs 1 Satz 2): „Bei erschwerenden Umständen ist die gleichzeitige Verhängung einer Geld- und Arreststrafe
zulässig.“
Eingabe: `strafrahmen .wien ⟨2026,3,2⟩ .ohneBewilligung true` → `⟨210000, some 6, true⟩`, also Arrest nur bei Uneinbringlichkeit.
Vorschlag: eigenes Feld (etwa `arrestNebenGeld`), bei Wien und `erschwerend` wahr; Beispiel dazu.

#### 1.5 Vbg: Strafe für unterlassene Abtragung ohne Auftrag
`StWG/Strafen.lean:131` (`| .vbg, _`).
Recht: Vbg hat keine gesetzliche Abtragungspflicht. § 10 Abs 3: Die Behörde hat unter Bedingungen „die Beseitigung der
Leitungsanlage binnen angemessener Frist aufzutragen“ (nicht bei Erdkabeln). Strafbar ist nach § 23 Abs 1 lit i nur das
Zuwiderhandeln gegen Gebote in Verordnungen und Entscheidungen; lit a bis h nennen die Abtragung nicht.
Eingabe: `strafrahmen .vbg ⟨2026,3,2⟩ .abtragungUnterlassen false` → Rahmen 2 000 Euro, auch ohne Bescheid.
Vorschlag: `.offen`/`.nichtGenannt`, oder Eingabe „Beseitigung mit Bescheid aufgetragen“.

#### 1.6 Versuch: „offen“, obwohl VStG § 8 Abs 1 „nein“ sagt
`StWG/Strafen.lean:149–152`, Beispiel Zeile 190.
Recht (VStG § 8 Abs 1): „Sofern eine Verwaltungsvorschrift den Versuch einer Verwaltungsübertretung ausdrücklich für strafbar
erklärt, unterliegt der Strafe, wer …“. Bund, Oö, Stmk und Bgld erklären ihn nicht für strafbar (in den Texten steht „Versuch“
nur bei Wien und Vbg).
Eingabe: `versuchStrafbar .bund ⟨2026,3,2⟩` → `.offen`. Richtig: `.nein` (feststehend schlägt offen). Das Modul stützt sich beim
Verschulden ohnehin auf das VStG.
Vorschlag: `.nein`, Docstring mit VStG § 8 Abs 1, Fundstelle in den Kopf.

#### 1.7 Frage Steiermark: Verlängerung um zwei Jahre ist „Nein“, nicht „Offen“
`Fragen/Starkstromwege.lean:66–72`.
Recht (Stmk § 9 Abs 3): „Die Fristen nach Abs. 1 und Abs. 2 lit. a können von der Behörde **höchstens um ein Jahr** verlängert
werden“.
Die Frage lautet „Kann … um zwei Jahre verlängert werden?“. Das kann die Behörde nicht. Offen ist im Modell nur die Wirkung eines
trotzdem erlassenen (rechtskräftigen) Bescheides, und das ist eine andere Frage.
Vorschlag: Antwort „Nein: höchstens um ein Jahr“, dazu ein Satz, der das zeigt; oder die Frage auf den schon erlassenen
Bescheid umstellen („Offen …“).

#### 1.8 „nur … wenn“ wird zum sicheren „ja“ (Eigentumsabtretung)
`StWG/Enteignung.lean:104–108`, Beispiel Zeile 244.
Recht (§ 19 Abs 2 u. a.): „Von [der Abtretung des Eigentums] darf nur Gebrauch gemacht werden, wenn die übrigen in Abs. 1
angeführten Maßnahmen nicht ausreichen.“ Das ist eine notwendige Bedingung neben den Voraussetzungen des § 18.
Eingabe: `eigentumsabtretungZulaessig .ooe ⟨2026,3,2⟩ .ja` → `.ja`, ohne dass die Enteignung überhaupt zulässig sein muss.
Vorschlag: mit `enteignungVoraussetzungen` verknüpfen (`und`) oder bei `.ja` nur `.offen`.
Schwächer derselbe Punkt bei `enteignungVollstreckbar` (Zeile 180, „erst … sobald“): Zahlung ist notwendig; „ja“ setzt jedenfalls
einen erlassenen Bescheid voraus, der im Docstring als Annahme genannt werden sollte.

#### 1.9 Burgenland, Einlösung: sicheres „nein“ aus dem Schweigen
`StWG/Enteignung.lean:110–114`; Kopf Zeilen 39–47 (Befund „Burgenland kennt die Einlösung … nicht“); Satz
`einloesung_bgld_ohne_dienstbarkeit` (Zeile 229).
Recht: Bgld § 19 Abs 3 enthält nur den Satz zur Teilenteignung. Es verbietet die Einlösung bei Dienstbarkeiten nicht, und § 20
ordnet das EisbEG „sinngemäß“ an. Ob sich daraus ein Verlangen ergibt, ist nicht geprüft (EisbEG nicht gelesen).
Eingabe: `einloesungBeiBelastung .bgld ⟨2026,3,2⟩ .ja .ja` → `.nein`.
Vorschlag: `.offen`; Befund „Das Bgld. Gesetz enthält diesen Satz nicht (EisbEG nicht geprüft)“.

### Klasse 2: falsche oder überdehnte Aussage

#### 2.1 RS0108421 verallgemeinert
`StWG/Enteignung.lean:33–35`. Der Kopf sagt: „Besteht schon eine vertragliche Servitut, ist nur die zusätzliche Wertminderung zu
entschädigen.“ Der Rechtssatz beginnt aber mit: »Wenn im Zuge eines **Umbaus** einer Starkstromleitung, für die eine vertragliche
Servitut bereits verbüchert ist, …« und stellt auf die »durch die **Erweiterung** der Anlage« verursachte Wertminderung ab.
Vorschlag: „Wird beim Umbau … eine Dienstbarkeit zwangsweise eingeräumt, …“.

#### 2.2 `leitungsrechtWirksam`: „nicht erloschen“ heißt „wirksam ja“
`StWG/Leitungsrecht.lean:101–105`. § 15 Abs 3 sagt nur, wann das Recht erlischt. `.nein` als Eingabe ergibt `.ja`, auch wenn nie
ein Leitungsrecht eingeräumt oder es nach § 14 Abs 2 entzogen wurde. Für Wien kommt `some .nein`, während `einraeumung` dort
„nicht geregelt“ sagt.
Vorschlag: `…NichtDurchBewilligungErloschen` nennen oder die Einräumung als Eingabe führen; Wien einheitlich behandeln.

### Klasse 3: Lücken

* `StWG/Leitungsrecht.lean:112–125`: § 13 Abs 1 (Ausästung nur „in dem … unumgänglich notwendigen Umfang“) ist weder Eingabe noch
  ausgewiesene Annahme; `darfSelbstAusaesten` sagt `.ja` ohne sie. Auch ein bestehendes Leitungsrecht wird nur vorausgesetzt.
* `StWG/Strafen.lean`, `Delikt`: Wien § 8 Satz 2 ordnet die Betriebsbeginnsanzeige ausdrücklich an (also nach § 15 Abs 1 strafbar);
  dafür gibt es keinen Fall. Vbg § 23 Abs 1 lit f (Betrieb vor der Fertigstellungsanzeige) und lit g (Betriebsunterbrechung,
  Wiederinbetriebnahme) sind nur zum Teil bzw. gar nicht abgebildet; `fertigstellungNichtAngezeigt .vbg` sagt `.nichtGenannt`,
  ohne dass lit f irgendwo erwähnt ist.

### Klasse 4: Prosa

* `Fragen/Starkstromwege.lean:94–96`: Die Antwort beginnt mit „Erst wenn“, nicht mit Ja, Nein oder Offen. Etwa Frage „Darf … vor
  Zahlung oder Hinterlegung vollstreckt werden?“, Antwort „Nein …“.
* `Fragen/Starkstromwege.lean:102–104`: „Darf man … Strafe … bekommen?“ ist verdreht. Etwa „Droht in Oberösterreich für eine ohne
  Bewilligung errichtete Leitung eine Geldstrafe bis 2 200 Euro?“.
* Paragraphen in Docstrings stimmen für einzelne Länder nicht:
  * `Leitungsrecht.lean:112, 127, 134`: In der Steiermark ist die Ausästung **§ 12** Abs 2 und 3 und der Entzug **§ 13** Abs 2,
    nicht § 13 bzw. § 14. Zeile 92: Stmk § 10, in der Sammelangabe nicht genannt. Im Kopf (Zeilen 10–11) fehlen Stmk § 12, § 15
    und Oö § 13, § 15.
  * `Enteignung.lean:96`: Oö § 17 fehlt. Zeile 104: Oö § 18 Abs 2 und Vbg § 18 Abs 2 fehlen. Zeilen 131 und 155: Oö § 19 Abs 1
    lit c fehlt. Zeile 179: Stmk/Oö/Vbg § 19 lit d fehlen. Zeile 185: Oö § 19 lit g, Stmk/Vbg § 19 lit h fehlen. Zeile 190:
    Wien § 11 Abs 1 lit e, Oö § 19 lit f, Stmk/Vbg § 19 lit g fehlen.
* `Strafen.lean:43–47`: „Dokumentationspflichten außer in Vorarlberg“ und „übrige Tatbestände (lit c bis e, h, i)“ stimmt nicht:
  Auch Vbg lit a (Dokumentation) und lit f sind nicht modelliert; lit i wird für Bescheid und Abtragung verwendet.

### Hinweis zum Gate

`tools/zitate.py` meldete laut `RIS-WEB.md` fünf Zitate in `Strafen.lean` als nicht gefunden. Alle Gesetzeszitate dort stehen
wörtlich in den Texten; der VStG-Satz (Zeile 18) liegt außerhalb der sechs Texte. `verify/zitate_gate.py` (offline) nennt
keine StWG-Datei; es endet hier mit Ausgang 1 wegen Dateien in anderen Verzeichnissen (ob das an meinem lokalen
Zwischenspeicher liegt, habe ich nicht geprüft).

### Ohne Befund geprüft

* Leitungsrecht: Versagungsgründe § 11 Abs 2 (Wien ohne Leitungsrechte); Vbg § 11 Abs 3; Monatsfrist der Ausästung samt beiden
  Seiten und Wochenende; Vbg nur Verständigung; Kosten § 13 Abs 3; Entzug § 14 Abs 2 (Antrag und Nachweis); 18 Monate
  (Stmk ohne diese Regel); Vbg 14 Tage und zwei Jahre; Entschädigung mit „zum Zeitpunkt der Bewilligung ausgeübt“ (Vbg ohne);
  Schadenersatz § 21 nur Bund; Ersitzung/Verjährung nur Bund.
* Enteignung: Voraussetzungen Wien/Vbg/übrige; Teilenteignung; Gerichte je Land; Art. 32 § 15 an der Grenze 31. 12. 2004;
  OGH 1 Ob 62/21f (Zitat und Randzahl 22, vorzeitige Anrufung `offen`); Fristenden 2. 6. und 1. 10. 2026; Rückziehung; Oö
  Beträge des Bescheides; Rückübereignung ein Jahr; Aufhebung der Dienstbarkeiten; VwGH 1623/75 als „hier nicht modelliert“.
* Strafen: Beträge und Arrestdauern aller sechs Gesetze; Ersatzarrest Bgld; Zuordnung der Delikte bei Bund, Oö, Stmk, Bgld;
  Verschulden (Bund/Stmk grob, sonst VStG § 5); Verjährung nach Beseitigung.
* Fragen: Grenze Wien–NÖ; Stmk 1 001 V; Oö Kundmachung; Vbg Vorarbeiten; Bgld Erlöschen; Vbg Unterbrechung; Wien
  Leitungsrecht; Vbg Ausästung; Tirol; Stmk Verschulden; Anrufung.
* Fall: alle vier Sätze gegen Oö-Text (§§ 3, 5, 10, 11, 15); der Vorbehalt privatrechtlicher Vereinbarungen ist als `false`
  eingegeben.
* Nicht geprüft: `Gesetze.lean`, `Geltung.lean`, `Erloeschen.lean` (nicht meine Dateien; nur soweit gelesen, wie benutzt).
