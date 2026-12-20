# Review caloon-Gruppe E (#1188, #1189, #1192, #1196, #1197, #1206)

Hinweis: Ich habe anfangs `git checkout pr-<N>` benutzt; der Worktree steht jetzt wieder auf `caloon-int`, nichts committet oder geändert. Dateizeilen beziehen sich auf den jeweiligen PR-Stand (`git show pr-<N>:<Datei>`).

## #1188 ElAbgG Bahnstrom / Jahresabrechnung
Klasse 1: keine. Die Korrektur 18/64/132 -> 180/640/1320 Millicent ist richtig: 0,0018 EUR = 180 Millicent bei 1 EUR = 100 000 Millicent, wie 0,015 EUR = 1500 und 0,0082 EUR = 820 in `ElAbgG/Abgabe.lean:245`. Die Werte stimmen mit § 4 Abs 3, § 7 Abs 11/12/16/17 überein. Die alten Werte waren um den Faktor 10 zu klein. Andere Verwender von `bahnstromSatz` und `bahnstromVerguetung` gibt es nicht.
Klasse 2:
- Jahresabrechnung.lean:21-32 und :104: Die `@nicht-modelliert`-Zuordnungen stimmen nicht. `abs3/satz2`, `abs3/s1/satz1` (Vergütung 1320/640), `abs3/satz5`, `abs3/z1` und `abs3/z2` (820/100) und `abs1` fließen in `millicent` und `bahn` ein. § 5 Abs 2 Satz 3, Abs 6, Abs 7 und Abs 8 (`abrechnung`, `bahnAntragsende`) stehen gar nicht in `@key`/`@nicht-modelliert`; die Begründung ist überall derselbe Textbaustein. Nur `abs3/satz1` hat `@key`.
- Jahresabrechnung.lean:~70 `abrechnung`: Der Abzug nach § 5 Abs 2 Satz 3 wird vor der 50-Euro-Grenze (Abs 7) abgezogen. Das ist eine stille Lesart und steht nicht im Kopf. `abzugCent > brutto` und `jahr ≠ 2026` liefern nur `none` (wirken wie "nicht geregelt").
Klasse 3:
- Jahresabrechnung.lean:~60: `millicent` verdrahtet 820/100/180 neu, statt `ElAbgG.Abgabe.satz` und `bahnstromSatz` zu verwenden. Die Sätze stehen damit doppelt.
- Jahresabrechnung.lean:12 `fristAT` rechnet nach `fristendeAvg33` (AVG) und nennt BAO §§ 108/210. Der Rahmen ist fest verdrahtet (AGENTS: Rahmen ist Parameter) und `none` bei Jahr < 2000. Für den 31.12. praktisch ohne Wirkung.
- `bahnAntragsende`: Die Variable `satzM` ist die Vergütung (irreführender Name). `bahnstromEinheit` (180+640=820) ist ein Konstantensatz ohne Aussage. `bahn`/`steuerfrage_bahn1/2` spiegeln nur die Definition (Fragen.lean).
Klasse 4: Der Modultabelle-Eintrag nennt `millicent`/`cent`, die Hauptsätze (`bahnTerminBrauchtVerguetung`) fehlen. `Faelle/Stromgrenze.lean` rechnet richtig (12 x 4,17 EUR = 50,04 EUR gegen 49,99 EUR).
Überschneidung: keine Wertekonflikte mit `Abgabe.lean`, abgesehen von den doppelten Sätzen.
Urteil: **mergen nach kleinem Fix** (Stellen-Zuordnung korrigieren, `satz` wiederverwenden, Abzug-Lesart nennen).

## #1189 BAO/KommStG/FLAG Termine und Lohnabgaben
Klasse 1:
- Abgabentermine.lean:129-140 `steuerSelbstberechnung2026`: Die Rundung (§ 204 Abs 2 BAO) ist plausibel. Die Funktion heißt "2026", hat aber keinen Jahresparameter. Die bestehende Abrundung `KommStG.Kommunalsteuer.steuer` bleibt daneben bestehen, es gibt also zwei widersprüchliche Modelle. Das ist als Modellabweichung ausgewiesen, aber nicht behoben.
Klasse 2:
- Nur `@key` auf KommStG § 9. Für § 10 Abs 2, § 11 Abs 1 Satz 2, Abs 2 und FLAG §§ 41 Abs 4/5, 43, 55 Abs 59/72 fehlen `@key`/`@nicht-modelliert`, obwohl `nominell`, `beitragMonat` und `nachDauer` sie rechnen.
- :75-78 `nominell`: Der Termin hängt am Bool `laufend`. Laut § 11 Abs 2 Satz 2 KommStG gilt das nur für "laufende Bezüge", laut § 43 FLAG für alle Arbeitslöhne. Das ist richtig umgesetzt. `gueltig` verlangt aber ohne Textgrundlage `2025 ≤ datum.jahr` und prüft nicht, ob der Bezugsmonat vor der Zahlung liegt.
Klasse 3:
- :221 `nachDauer`: Der Freibetrag wird erst auf das Unternehmen angewandt und dann zerlegt. Der Text von § 9/§ 10 sagt dazu nichts. Das steht zwar als Annahme da, ist aber eine fest gewählte Seite. Der Rest und die Rundung je Gemeinde fehlen.
- :225 `erhaltung` ist `Nat.mul_add`, ein leerer Satz. `keineFristBeiFehler` und `laufendGleich` sind schwach.
- :89 `effektiv` nutzt `fristendeAvg33` statt `BAO.Fristen` (der Import ist unbenutzt). Die Tage sind bei § 210 Abs 3 BAO dieselben (Sa, So, Feiertag, Karfreitag, 24.12.). Der Rahmen ist dennoch fest verdrahtet.
- Namespaces fremder Module (KommStG.Kommunalsteuer, FLAG.Dienstgeberbeitrag) werden in einer BAO-Datei erweitert.
FLAG: Satz 3,7 % bis 2027 und 2,7 % ab 2028 sowie der Wegfall von lit f ab 2028 stimmen mit § 41 Abs 5 und § 55 Abs 72 überein. Die Beispielwerte 8880, 389 und 8640 habe ich nachgerechnet.
Urteil: **mergen nach kleinem Fix** (Stellen, `steuer` vs. `steuerSelbstberechnung2026`, Jahresparameter).

## #1192 BAO/RKSV/BarUV Aufbewahrung und Kassen
Klasse 1:
- AufzeichnungenUndKasse.lean:259-262 `eintragung`: Die Frist "ein Monat und 15 Tage nach Ablauf des Kalendermonats" (§ 131 Abs 1 Z 2 lit a Satz 2) wird als "15. des Monats + 2 Monate" gerechnet. Das stimmt nur bei 31-Tage-Monaten. Beispiele: April-Ende 30.4. + 1 Monat = 30.5. + 15 Tage = 14.6. (Modell: 15.6.). Februar: 28.2. + 1 Monat = 28.3. + 15 Tage = 12.4. (Modell: 15.4.). Quartale 1 und 3 weichen ebenso ab. Der Oktober-Test passt nur zufällig. Das ist falsches Recht, wenn der Wortlaut so gelesen wird; sonst wäre es eine Lesart und gehört in den Kopf. Zusätzlich steht `jahr < 2026 → none` ohne Textgrundlage.
Klasse 2:
- Es gibt nur ein `@key` (BarUV § 6). Alle anderen zitierten Normen (BAO §§ 131, 131b, 132, 132a, 323; UGB §§ 190, 212; UStG § 18/28; BarUV §§ 1-5, 9; RKSV § 7; FinStrG §§ 49d/51a) haben weder `@key` noch `@nicht-modelliert`. Die Abdeckung wird nicht ehrlich ausgewiesen.
- :180 `plattform` (Strafrahmen): `some 0` steht für "keine Pflichtverletzung" und für "einfache Fahrlässigkeit". Ein Strafrahmen 0 ist kein Ergebnis "nicht erfüllt". `Option Nat` mischt Obergrenze und "nichts". Die Obergrenzen 50 000 und 25 000 EUR stimmen mit § 49d. `verfälschung` hat dagegen einen eigenen Typ.
- :126 `erstmalig`: Das Jahr 2026 ist fest verdrahtet. `endeMonat` wird nicht auf Quartalsenden geprüft. Die Schwellen 15 000 und 7 500 EUR und der Beginn "viertfolgender Monat" stimmen mit § 131b Abs 1 Z 2 und Abs 3 überein (Testwerte nachgerechnet). `aufschub`/`teilbefreiung` und die Schwelle 45 000 EUR in `erstmalig` konnte ich ohne BarUV-Text nicht prüfen.
- :274 `erleichterung`: § 131 Abs 4 Z 1 ist die Grenze für die Verordnungsermächtigung und keine Rechtsfolge. Die Funktion gibt aber `Bool` als "Erleichterung gilt"; `false` wirkt wie "nein" statt "nicht geregelt". Der Parameter `einzeln` ist nicht erklärt. `onlineKassenausnahme` (:287) hat dasselbe Problem: Nur ein hinreichender Grund wird als Bool geführt, `false` heißt nicht "nicht ausgenommen".
Klasse 3:
- :93 `aenderung`: § 131 Abs 1 Z 6 lit b ist eine Sollvorschrift, sie wird als harte Bedingung geführt.
- :81 `status`: Ein einziger `Option Bool` für "Verfahren" mischt die engere BAO-Voraussetzung (§ 132 Abs 1: Abgabenverfahren mit Parteistellung) und die weitere UGB-Voraussetzung (§ 212 Abs 1: jedes Verfahren).
- :72 Grundstück/WGG: Der Fristbeginn (Bezugsjahr + 22 bzw. + 12) wird fest übernommen. `UStG/Aufzeichnung.lean:66` sagt ausdrücklich, dass § 18 Abs 10 keinen Fristbeginn nennt. Das ist eine stille Lesart.
- :221 `plattform` doppelt `UStG.Aufzeichnung.uebermittlungBis`, `aufbewahrungBisPlattform` und `vorlageOhneAufforderung` (ähnlich, aber mit Tupel statt `Datum`). `systemeingriffSubsidiaritaet` und `ohneExport` sind Entfaltungen.
Klasse 4: Eine Datei mit vier fremden Namespaces (Kassenpflicht, Strafrahmen, ...); `verfälschung` mit Umlaut. Die Fragen zur Online-Ausnahme beantworten "Ja ... begünstigt" aus einem Zwei-Bool-Wert.
Urteil: **größerer Fix nötig** (`eintragung`, Stellenzuordnung, Ergebnistypen).

## #1196 BAO/AbgEO Erhebung und Nachweise
Klasse 1: keine gefunden.
Klasse 2:
- ErhebungUndNachweise.lean:128 `bescheide`: Nat-Subtraktion `gebuehren - nettoErloes` kürzt still. Das entspricht inhaltlich max(0,...), steht aber nicht als Regel da. `none` heißt "kein Verkauf", § 51 Abs 2 gilt aber für jeden anderen Erlös (Bargeld, Forderung). Der Verzicht nach § 26 Abs 6 ist nicht modelliert.
- :74 `anmeldungEntbehrlich`: GebG § 33 TP 5 Abs 5 Z 3 Satz 4 sagt "kann unterbleiben, wenn ...". Das ist ein hinreichender Grund, `false` darf kein "nicht entbehrlich" bedeuten (Umkehrschluss).
- Es gibt keine `@key`/`@nicht-modelliert` für GebG §§ 33/37, AbgEO §§ 26/51 und DBA-VO §§ 2-4. Die Stellenzuordnung deckt nur § 238.
Klasse 3:
- :158 `dokumentation`: §§ 2 und 3 DBA-VO sind "kann"-Vorschriften (Glaubhaftmachung), das Ergebnis `false` bedeutet nicht "nicht nachgewiesen". Die Zusammenfassung von Z 2 und Z 3 in einem Bool ist grob. Die Werte stimmen: 10 000 EUR = 1 000 000 Cent, "überschreitet" in § 4 Satz 2, Frist drei Jahre in § 3 Abs 2.
- :188 `transparent`: Der Name suggeriert das Steuerrecht, gemeint sind Nachweise. `!ps.isEmpty` ist eine stille Zusatzvoraussetzung. In `anteilsnachweise` gilt: "amtlich oder (≤ 10 000 und Evidenz)", das passt zu § 4.
- :94 `einhebungUntergrenze` dupliziert `einhebung_nie_vor_festsetzung` aus `BAO/Verjaehrung.lean`. `konsens` ist als Lesartenvergleich (Option) gut gelöst; die Beispiele 2031 gegen 2035 habe ich nachgerechnet.
- :105 Das Zitat von VwGH 96/16/0165 trägt der Satz nicht, er ist rein strukturell.
- `stand/` enthält keine Judikatureinträge für die beiden VwGH-Fälle.
Gesetzestexte: Die GebG-Fassung im Cache (24.12.2025 bis 31.12.2027) enthält die Z 3 mit Vermerk. Das passt zum Kopf "2026-2027".
Urteil: **mergen nach kleinem Fix** (Umkehrschluss in `anmeldungEntbehrlich`, Stellen, `bescheide`).

## #1197 Bier-, Versicherungs-, Werbe- und Digitalsteuer
Klasse 1: keine sicher; siehe Klasse 3 zur Sondervorauszahlung.
Klasse 2:
- SelbstberechneteAbgaben.lean:76 `differenz`: `none` steht für "kein Anspruch" (Ausland ohne Bestätigung, Nachweis fehlt), für "Frist versäumt" und für "unmögliche Eingabe" (Lizenzliter größer als Angabe). Die Testfälle `test .inland ⟨100,129,true,true⟩ = none` zeigen das: Lizenzbier führt zu `none` wegen der Eingabe, nicht wegen des Rechts. Es braucht einen eigenen Typ.
- Es gibt nur `@key 20000689/p4/abs1`. Für BierStG § 3 Abs 7-8, VersStG § 8 Abs 1a und DiStG § 5 Abs 1 (alle gerechnet) fehlen die Zuordnungen. Die Befund-Quelle für `externe` nennt DiStG § 2; die Vorleistung steht in § 3 Abs 1 Satz 2.
Klasse 3:
- :113 `voraus`: Die Rundung auf 101 statt 100 Cent wird als "Modellabweichung" festgelegt. Das bestehende `VersStG.Steuerschuld.sondervorauszahlung` führt aber ausdrücklich "abgeschnitten, Lesart 3". Es steht keine Eingabe für die Lesart zur Verfügung und es gibt keinen `none`-Ausgang bei Abweichung. Für beide Lesarten gibt es nur einen Vergleichssatz. Das ist die stille Wahl einer Seite. § 204 Abs 2 BAO (Selbstberechnung) spricht für Runden.
- :86 `antragsende` und :122 `faellig` sind Konstanten ohne Anbindung an `differenz`/`voraus` (`frist : Bool` ist freie Eingabe). `exakt` (:123) ist `omega` über Division.
- :143 `zahlung` verdrahtet die Freigrenzen-Lesart des WerbeAbgG (Termin hängt aber auch bei Freibetrag-Lesart am Erreichen von 10 000 EUR) und fest `jahr = 2026`.
- Werte: 15. des zweitfolgenden Monats (WerbeAbgG § 4 Abs 1, DiStG § 5 Abs 1) und BAO § 210 Abs 3 stimmen. Nov. 2026 gibt 15.1.2027, Jan. 2026 digital gibt 16.3.2026 (15.3. ist ein Sonntag). Sondervorauszahlung: Zwölftel, Entfall nach § 8 Abs 1a Satz 3 und Anrechnung stimmen.
- Biererstattung: Die Beispielrechnung 96 000 Hundertstelcent (60 % von 12 Grad) stimmt. Antragsende "Ablauf des folgenden Kalenderjahres" stimmt mit § 3 Abs 7 Satz 2 überein.
Klasse 4: Datei umfasst vier Gebiete. Die Namen `Sonder.entfällt` (Umlaut) und `externe` sind uneinheitlich.
Überschneidung: `rundungsvergleichVersicherung` zeigt den Widerspruch zu `sondervorauszahlung` offen. Er ist nicht aufgelöst.
Urteil: **mergen nach kleinem Fix** (Lesart Sondervorauszahlung als Eingabe oder `none`, Ergebnistyp `differenz`, Stellen).

## #1206 BAO Entrichtung, Verspätungszuschlag, Anspruchszinsen
Klasse 1: keine. Gerechnet und bestätigt: § 211 Abs 2 (drei zählende Tage ohne Sa, So, Feiertag, Karfreitag, 24.12.; 23.12.2026 mit 30.12. = Respiro, 31.12. = verspätet), § 135 (10 %, 50-Euro-Grenze, § 135a für Land/Gemeinde, Grenzfälle 499,95 und 5-9 Cent offen), § 205 (1. Oktober des Folgejahres, 2 % über Basiszinssatz, 365 Tage, vier Kommastellen, 48 Monate, 50-Euro-Grenze, Anzahlungen nur soweit entrichtet).
Klasse 2:
- Zahlungsfolgen.lean:103 `zinsen`: Es fehlt die Voraussetzung ESt oder KSt (§ 205 Abs 1) und die Abgabenart. Die Funktion gilt für jede Abgabe.
- :27 `@nicht-modelliert 10003940/p205/abs1`: Abs 1 Satz 1 (Beginn 1. Oktober, Ende Bekanntgabe) wird in `zinsen` gerechnet. Die Zuordnung stimmt nicht. Abs 1 Satz 2 und die Fälle lit a-c fehlen im Modell und sind nur pauschal ausgewiesen.
- :107 Liegt der Bescheid vor dem 1. Oktober, liefert die Nat-Subtraktion still 0 Tage und `some 0` (Test :139). Das ist kein "kein Zinszeitraum".
Klasse 3:
- :65 `zuschlag … (landOderGemeinde : Bool := false)`: Die Voreinstellung "Bund" ist eine stille Tatsachen-Wahl.
- :91 `gutschriftBasis`: `entrichtet - festgesetzt` kürzt still. `entrichtet ≤ vorgeschrieben` schließt eine freiwillige Überzahlung als `none` aus.
- :112 `anzahlung_nur_bezahlt` beweist nur den Fall "nichts bezahlt", der Name behauptet mehr. `keine_verspaetung`, `keine_nullfestsetzung` und `eingang_bleibt` sind Definitionsentfaltungen und nicht ausgewiesen.
- Eingabe `frist` muss bereits verschoben sein; sonst `none` (ehrlich). Das Modul bezieht sich auf § 205 Abs 3 Satz 3 (Rückwirkung verminderter Anzahlungen) nur durch den Hinweis auf eine Zeitreihe.
Klasse 4: Der Kopf beginnt mit `/-!` ohne Titelzeile in üblicher Form, die Prosa der Modultabelle nennt "Entrichtung, Verspätungszuschlag und Anspruchszinsen" und `eingang_bleibt` ist ausgewiesen schwach.
Urteil: **mergen nach kleinem Fix** (`zinsen` Voraussetzung/Abgabenart, Stellenzuordnung, Default).

## Gemeinsame Dateien
Fragen.lean, befunde.md, PLAN.md und module.md: Die Einträge der sechs PRs stehen vollständig. Prüfung des Gesamtstands durch den Hauptagenten. In `site/befunde.md` fehlt bei mehreren PRs eine Rubrik, ich habe sie nicht einzeln nachgezählt. Die Fragen der PRs (steuerfrage_bahn1/2, steuerfrage_steuerSelbstberechnung2026 1/2, steuerfrage_onlineKassenausnahme 1/2) sind alles `decide`-Auswertungen einer Definition. #1196, #1197 und #1206 haben Einträge in Fragen.lean mit dem Muster `steuerfrage_<name>`; die Eindeutigkeit der Satznamen habe ich für die `Modultabelle`-Namen per grep geprüft (`laufendGleich`, `keineFristBeiFehler`, `hoechstensEinCent`, `nullgrenze2026`, `ab2028`, `erhaltung`, `verfahren_geht_vor`, `verfahrenVorrang`, `ohneExport`, `systemeingriffSubsidiaritaet` kommen genau einmal vor).
Überschneidungen zwischen den PRs: #1189, #1197 und #1188 definieren je ein privates `fristAT`/`fristendeAvg33`-Muster, #1192 und #1197 duplizieren Bestand in `UStG.Aufzeichnung` und `VersStG.Steuerschuld`. Zusammenführung der BAO-Fristen auf `BAO.Fristen` wäre sinnvoll.

## Nicht geprüft
- BarUV-Text (§§ 1-6, 9) und RKSV § 7 sind nicht im Zwischenspeicher: `erstmalig` (`aufschub`, `nurKasseBefreit`, `erleichtert`, Schwelle 45 000 EUR), `protokoll`, `erleichterung`, `onlineKassenausnahme` gegen Wortlaut offen.
- VwGH 96/16/0165, 82/16/0140 (#1196) und Ra 2025/15/0042 (#1206): Judikaturtext nicht offline vorhanden.
- UGB § 190 Abs 4 und `Veraenderung` nur oberflächlich.
- `tools/stellen.py --streng`, Bereichsschreibweise `z2-5`/`abs3-8` in den `@nicht-modelliert`-Zeilen von #1206 und Hash-/Gate-Prüfungen nicht ausgeführt.
- Nichts gebaut, kein Gate; Lean-Beweise nicht nachvollzogen.
