# Review caloon-Gruppe C: #1190, #1191, #1193, #1205

Nur gelesen (Diffs `main...pr-<N>`, PR-Texte, `tools/saetze.py` im Worktree und im Hauptrepo). Nichts gebaut, kein Gate, keine RIS-Abfrage.
Allgemein: Der RIS-Zwischenspeicher fehlt im Worktree. Im Hauptrepo fehlen die Texte von KStG §§ 22/24/26c Z 102 (nur die Fassung bis 2027 liegt im Stand), MinBestG § 58 und 79a und die ganze Kfz-VO (NOR40030727 bis 31). Das steht je PR unter „Nicht geprüft“.

## #1190 UGB Geschäftsjahr und Größenklassen

Klasse 1 (falsches Recht): keine gefunden. Geprüft gegen UGB § 193 Abs 3, § 221 Abs 1 bis 4a und 6 und Schwellenwerte-VO §§ 1, 3:
- Die Rundung stimmt. `(Cent+99)/100` ist die Euro-Aufrundung und `(Summe+11)/12` der aufgerundete Durchschnitt; beide ergeben für „überschreitet strikt“ das richtige Ergebnis.
- Die Beispiele `test` (450 000,01 Euro, 11 und 10 Arbeitnehmer) liegen genau auf der Grenze und sind richtig.
- Die Grenze „Geschäftsjahre ab 1. 1. 2024“ und die Rückwirkung auf Beobachtungsjahre vor 2024 (VO § 3 Satz 2 und 3) sind getroffen. `ziel.jahr < 2024` ergibt `none`.

Klasse 2 (fehlende Stelle, unehrlicher Typ):
- GeschaeftsjahrUndGroesse.lean:93-113 (`vergleich`, `folgejahr`). Sie setzen UGB § 221 Abs 1 bis 4 und VO §§ 1, 3 um. Es gibt aber kein `@key` und kein `@nicht-modelliert` für `10001702/p221/*` oder `20012736/p1`/`p3`; Tags stehen nur für § 193. Der Kopf nennt § 221 nur unter „Weitere Rechtsgrundlagen“. Die Zuordnung der Hauptrechenlogik fehlt, `stellen.py --streng` prüft sie nicht.
- :107 (`folgejahr`). Der Ergebnistyp `Option Klasse` vermischt „Statuswechsel“, „Mutter-AG“, „öffentliches Interesse“, „ziel vor 2024“ und „Investment und kleinst“ alle zu `none`. Das ist ehrlich, aber nicht unterscheidbar; für den Aufrufer wäre ein eigener Ausgang je Grund besser (Befund steht als Modellgrenze im Text).

Klasse 3 (schwach, stille Wahl):
- :41 `-- Modultabelle` nennt `vergleich`. Dieser Name steht schon in `Grundlagen/Lesarten.lean:45` (Modultabelle, anderer Zweck). Satznamen müssen projektweit einmal vorkommen; umbenennen (z. B. `groessenklasse_je_jahr`).
- :66 `umgekehrt` ist ein Entfaltungssatz (`simp [zeitraum, h]`) und steht trotzdem als Schlüsselsatz in der Modultabelle. Es gibt keinen Satz zu `folgejahr` (Monotonie, Zwei-Jahres-Regel, Investmentstatus). Alles hängt an `example … by decide`.
- :115 `groessenMonatsgrenze` ist unbenutzt und steht nicht in der Tabelle. Er beweist nichts über `vergleich` selbst.
- :60-64 und Jahresabschluss.lean:113 (`ueberschreitetZwoelfMonate`, schon in main, § 193 Abs 3): zwei Modelle derselben Regel. Das neue ist `Dauer` (mit `grenzfall`), das alte `Bool`. Es fehlt ein Satz, dass beide außerhalb des 29.-Februar-Falls gleich ausgehen, und ein Verweis auf das alte Modul. Die Lesart zum 29. Februar (28. 2. 2029 offen) ist gut als offen geführt.
- :62-63 Der `grenzfall` gilt nur für Beginn 29. 2. und Ende 28. 2. des Folgejahrs. Der Kommentar sagt „Analogie zu § 902 Abs. 2 ABGB wird nicht vorausgesetzt“; das ist in Ordnung, steht aber nur in der Rechtsprechungsnotiz.
- Fragen.lean (`steuerfrage_zeitraum2`): Das Beispiel „zehn Jahre“ beweist nur `zuLang` für ein Datum im Jahr 1990 und ist als „Frage“ schwach (Zahlenbeispiel, kein Allsatz).

Klasse 4: Prosa. Im Kopf steht „Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)“; die Zeile „Spannungen“ ist damit ein Leerabschnitt. `site/module.md`-Zeile ist nur der Titel ohne Normnennung (anders als die Nachbarzeilen).

Gemeinsame Dateien: Fragen, befunde.md und PLAN.md haben je einen Eintrag (zeitraum1). zeitraum2 und die Befunde `folgejahr` stehen nicht in `site/befunde.md` (nur PLAN). Stand-JSON ist vollständig (§ 193, § 221, VO §§ 1, 3).
Überschneidung: siehe oben (`ueberschreitetZwoelfMonate`), Wiederverwendung von `klasse` und `wirksam` aus `Rechnungslegung` ist vorbildlich.

Urteil: **mergen nach kleinem Fix** (Name `vergleich`, Tags für § 221, Querverweis zum alten § 193-Modell, ein Satz zu `folgejahr`).

## #1191 UmgrStG/NeuFöG Betriebsübertragung und Einbringung

Klasse 1:
- keine sicher belegte. Ein Verdacht (nicht prüfbar, siehe „Nicht geprüft“): UebertragungUndGruendung.lean:65 `jahr < 2002 → ausserhalb`, sonst für alle Jahre ab 2002 dieselbe Rechtsfolge. NeuFöG § 6 Abs 2 und 4 enthalten aber Übergangsfassungen von § 5a Abs 2 (BGBl I 132/2002 und 180/2004; Grundbuchgebühr bis 1. 11. 2004). Das Modell wendet die heutige Fassung auf 2002 bis 2004 an.

Klasse 2:
- :63-70 (`uebergabe`): `uebergabe` hat kein `@key` für NeuFöG § 5a, § 4 und § 6, und kein `@nicht-modelliert` für `10005172/p5a/abs1/z1`, `abs2/z1`, `abs2/z3/satz2` (Mitteilungspflicht), § 6 Abs 2 und 4. Die Tags betreffen ausschließlich UmgrStG § 13. Der Kopf (Titel „Betriebsübertragung“, Fassungszeile und Kernzitat § 13 Abs 2) behauptet damit die falsche Kernnorm; die Hälfte des Moduls (NeuFöG) ist nicht zugeordnet.
- :63 Parameter `anfangsQualifiziert : Bool` ist nirgends erklärt. Er überlappt mit `inhaberZweiJahre` (§ 5a Abs 1 Z 2 „bisher nicht in vergleichbarer Art beherrschend betätigt“, mit Rückwirkung Abs 2 Z 3 Satz 1). Der Leser kann nicht erkennen, was Tatsache ist. Auch `wechsel` (Abs 1 Z 1) und `form` (§ 4 Abs 1 bis 4, sinngemäß nach Abs 2 Z 1) sind Sammel-Bools.
- :64-70 Der Ergebnistyp `Stand` kennt nur den GrESt-Wert (Abs 2 Z 2, 75 000 Euro). Die weiteren Wirkungen (§ 1 Z 1, 3, 5 via Abs 2 Z 1 und Z 3) sind nicht vertreten, der Name `beguenstigt` sagt aber mehr. Im Kopf nur als „Befund“, nicht als `@nicht-modelliert`.
- :100 `Fristende.fristendeAvg33` wird für eine Frist nach § 13 UmgrStG iVm **§ 108 BAO** verwendet. Der Kommentar nennt BAO § 108, der Code AVG § 33. Im selben Bereich rechnet `UmgrStG/Einbringung.lean:169-181` (`fristEnde`, `stichtagsregel`) mit `BAO.Fristen.fristEnde`. Die Fristregel ist ein Parameter (Rahmen), nie fest verdrahtet; hier ist der falsche Rahmen eingebaut (Ergebnis zurzeit gleich, da `bao_wie_avg` gilt, aber nur zufällig und ohne Kalender-Parameter).
- :92-102 (`zurechnung`): Die Meldung `none` bedeutet laut Kommentar „endgültig ausgeblieben“. Es gibt keinen Ausgang „noch nicht gemeldet, Frist läuft“. Eine noch laufende Frist wird als `.versaeumt` ausgegeben. Das ist unehrlich, solange der Aufrufer die Rolle von `none` nicht kennt (Hinweis steht nur im Blockkommentar, nicht im Docstring).
- :92 `ersatzZurechnung : Option Bool` ist eine zusätzliche Voraussetzung, die der Text so nicht nennt (§ 13 Abs 2 Satz 3 verlangt nur Meldung und § 12 Abs 1 am Ersatzstichtag). Sie ist als Annahme gekennzeichnet; vertretbar, aber dann gehört `voraussetzungen` (= § 12 Abs 1) in dieselbe Prüfung getrennt ausgewiesen, nicht als Bool.
- :94 `vertrag.jahr < 2000 → none` ist ohne Textgrundlage Die Zahl 2000 ist durch keinen Text belegt.

Klasse 3:
- :72 `deckel` ist `rfl` über die Definition (Entfaltungssatz), :104 `erbfall` ist `simp [zurechnung]` (Entfaltung). Beide stehen in der Modultabelle als Schlüsselsätze. Die Ordnung „zugerechnet vor erbBuchwert“ (`erbBuchwert → none` gilt auch bei `zugerechnet = true`) ist eine stille Wahl: Satz 4 sagt, die Sätze 1 bis 3 „kommen nicht zur Anwendung“; das ist „Zurechnungsprüfung entfällt“, nicht „unbekannt“.
- :53 `uebergabe` statt `.offen` bei unbekanntem `wechsel`: Alle drei Tatsachen-Bools werden bei `false` zu `nichtBeguenstigt` (feststehend), das ist in Ordnung. Aber `form` ist eine Voraussetzung (§ 4 „nur dann“); `true` ist nicht „erfüllt“, sondern nur „notwendig erfüllt“. Der Name `.beguenstigt` verschweigt, dass die Abs-2-Z-1-Wirkungen nicht geprüft werden.
- Test: `probe` prüft das Fristende 1. 5. 2028 (Staatsfeiertag, daher 2. 5.) – gut. Es fehlt ein Test für `erbBuchwert = true` bei `zugerechnet = true` und für Meldung vor Vertrag.
- Namensraum `AustrianLawLean.Zurechnung` und `AustrianLawLean.Betriebswechsel` (Top-Level, ohne Fachbezug), `inductive Stand`/`Verlauf` ohne Docstring.

Klasse 4: Modultabelle-Zeile ist nur der Titel; `site/module.md` nennt weder UmgrStG noch NeuFöG. Der Kopf („Betriebsübertragung und Einbringung“) vereint zwei unabhängige Regeln ohne Verbindung.

Überschneidung: `Einbringung.Stichtag` wird wiederverwendet (gut), aber die Ersatzstichtagsfrist ist zum zweiten Mal gerechnet (siehe oben). WKG/Neugruendung.lean bleibt bei NeuFöG §§ 1 bis 4 unberührt; kein Doppelbegriff zu `uebergabe`.

Gemeinsame Dateien: Fragen (2 Einträge), befunde.md (nur zurechnung1), PLAN (1 Eintrag, nur `uebergabe`-Befund, `zurechnung`-Annahme fehlt). Stand: NeuFöG § 5a und § 6 neu, UmgrStG § 12 und § 13 und BAO § 108 ergänzt; § 4 bestand schon.

Urteil: **mergen nach kleinem Fix** (Tags für NeuFöG, BAO statt AVG über `Einbringung.fristEnde`, Erklärung `anfangsQualifiziert`, `none`-Semantik der Meldung). Wer § 6 Abs 2/4 prüft, kann auf „größerer Fix“ kommen.

## #1193 KStG/MinBestG Körperschaftsteuer und Mindestbesteuerung

Klasse 1: keine belegte. Geprüft: KStG § 24 Abs 4 Z 1 und 2 (5 % eines Viertels, 1 363 Euro, Rechtsform am Quartalsbeginn: `viertel .gmbh` = 125 Euro, `.ag` = 875 Euro aus 70 000 Euro; `mindestKredit` 136 300 Cent stimmt), AktG § 7, GmbHG § 6, MinBestG § 3 (zwei von vier Jahren, 750 Mio. Euro, proportionale Anpassung), § 84 Abs 2 (Beginn ab 31. 12. 2023 stimmt).

Klasse 2:
- KoerperschaftenUndGruppen.lean:126-133 und :139. Der Kopf (Fassung und Zitat) nennt nur AktG § 7; `@key` steht nur dort (`10002070/p7/t1`). KStG § 22, § 24 Abs 4 und MinBestG §§ 3, 58 und 84 sind weder `@key` noch `@nicht-modelliert`. Die Zuordnung der eigentlichen Rechenregeln fehlt.
- :98-105 (`fusion`). `abFusion.isEmpty → none` und `vor.isEmpty → none`. Ein Zusammenschluss im laufenden Jahr hat vier Vorjahre ganz vor der Fusion (`vor.length = 4`, `abFusion = []`); das Modell gibt dann `none` (Test :112 stellt das sogar fest). Ob § 58 das so meint, ist nicht prüfbar (Text fehlt). Als `none` ohne Begründung ist das kein ehrlicher Ausgang, nur ein Ausschluss. `gemeinsameKontrolle` (Bool) ist nirgends dem Wortlaut zugeordnet.
- :53-56 (`tarifWJ`). Maßgeblich ist laut Stand (Notiz KStG § 22) „ab Wirtschaftsjahren nach 31. 12. 2027“; § 22 Abs 1 Satz 1 spricht aber vom Kalenderjahr und die Veranlagung knüpft an das Kalenderjahr. Die Umsetzung „Beginn des Wirtschaftsjahres entscheidet“ stützt sich auf § 26c Z 102 (Text nicht lesbar offline). Als Annahme ausgewiesen, aber der Parameter ist eine feste Wahl (kein `Wertung`-Eingang für die Lesart).
- Das Modell ist doppelt vorhanden: `Fall` und `minimumJahr` (GmbH oder Kredit, :64-75) gegenüber `Quartal`, `viertel` und `minimum2026` (:121-142, zusätzlich AG und FlexKapG, aber nur 2026). `minimumJahr` kann AG und FlexKapG nicht. Die Modultabelle nennt nur `tarifWJ`, `tarif_nach_beginn`, `minimumJahr`, nicht `fusion`, `viertel`, `minimum2026`, auf die Befunde und Fragen zeigen.

Klasse 3:
- :58 `tarif_nach_beginn` ist `simp [tarifWJ]` (Entfaltung) und trotzdem Schlüsselsatz.
- :139-140 `minimum2026` beschränkt auf `jahr = 2026` ohne Grund (Text und Werte gelten seit 2024); `.nichtVoll => 0` und `some 0` (:83) setzen für „nicht volles Quartal“ ausdrücklich 0 (Umkehrschluss „kein Text, also null“; der Text sagt nur „für jedes volle Kalendervierteljahr“; Ausgang ist der Sache nach richtig, aber nicht als „nicht geregelt“ markiert).
- FlexKapG als `.flexKapG => mindeststeuerViertel` stützt sich auf FlexKapGG § 1 Abs 2 (Verweis auf GmbH-Recht). § 24 Abs 4 Z 1 nennt AktG, GmbHG und SE-VO, nicht die FlexKapG. Das ist eine Lesart („Verweisnorm übernehmen“), nicht als solche gekennzeichnet; belegt ist nur, dass FlexKapGG § 3 die Mindest-Stammeinlage auf 1 Euro senkt, das Stammkapital von 10 000 Euro aber bleibt.
- Fragen: „gewöhnliche AG“ ist ein undefinierter Begriff; `steuerfrage_viertel2` („Null Euro“) ist ein Zählsatz ohne Rechtswert; `by decide +kernel` über zwei Konstanten.
- Beispiel :80-83 deckt 2026 ab; kein Test mit Wechsel der Rechtsform im Kalenderjahr bei `minimum2026` (dafür gibt es :142, ok).

Klasse 4: Der Kopf nennt keine KStG-Fassung. „Tarif nur für unbeschränkt steuerpflichtige inländische GmbH ohne Gruppe“ steht im Blockkommentar, nicht im Docstring. `Fusionsgrenze` ist ein Namensraum ohne Fachbezug im Namen.

Überschneidung: erweitert `KStG.Koerperschaftsteuer` (`steuerJahr`, `mindeststeuerViertel`, `mindestKredit`) statt es zu ersetzen: gut. `Fall` und `minimumJahr` in demselben Namensraum wie die bestehende `mindeststeuer` (`Koerperschaftsteuer.lean:193`) sind zwei Modelle derselben Regel. MinBestG-Bezug (`unterliegt`, `Geschaeftsjahr`) wird richtig wiederverwendet.

Gemeinsame Dateien: Fragen (viertel1 und 2), befunde.md nur viertel1, PLAN 1 Eintrag. Stand ergänzt (AktG § 7, FlexKapGG § 1, GmbHG § 6, KStG §§ 22, 24, 26c, MinBestG §§ 3, 58, 79a, 84); §§ 58 und 79a sind neue Einträge.

Urteil: **mergen nach kleinem Fix** (Tags für KStG § 24 Abs 4 und MinBestG § 58; `minimumJahr` und `minimum2026` zusammenführen; `abFusion`-Ausschluss begründen oder öffnen; FlexKapG-Lesart kennzeichnen).

## #1205 EStG § 8 / UStG § 12: Kleinbus, Kleinlastwagen, Leasing

Klasse 1: nicht prüfbar (Kfz-VO-Texte fehlen). Verdacht:
- Fahrzeugabgrenzung.lean:41 (`bus`): Schwelle `6 < kapazitaet` (mehr als sechs Personen samt Lenker) wird im Fragen-Eintrag als Rechtsregel behauptet („Die Bauart muss mehr als sechs Personen zulassen“). Meine Erinnerung an § 5 Kfz-VO geht auf eine höhere Zahl (Kleinbus ab neun Personen samt Lenker); das ist **nicht** aus dem Text belegt. Bitte vor dem Merge gegen NOR40030731 prüfen. Stimmt die Zahl nicht, ist `bus` (und `site/befunde.md`, `praxis_Fahrzeugabgrenzung`) falsch.
- `leasing` und `fortschreibung` stimmen mit § 8 Abs 6 Z 2 überein (geprüft): 80 %-Grenze (`bp ≥ 8000` ausgenommen), Aktivposten `alt + k − afa` und Aufwand `min (alt + k) afa`, `Nat`-Subtraktion nur dort, wo `min` den Fall abdeckt (alt + k ≥ afa wird nicht „still gekürzt“, der Rest geht in den Aufwand).

Klasse 2:
- :61-67 (`lastwagen`) und :53 (`Aufbau`). `@key 20001969/p2, p3/abs2`, aber `@nicht-modelliert 20001969/p3/abs1`, während `zifferErfuellt : Fin 9 → Bool` genau die Ziffern des § 3 Abs 1 abbildet. Der Kopf behauptet beides. Entweder `@key` für `p3/abs1` oder das Fehlen der Ziffern als Eingabe ehrlich nennen. Die Zahl `Fin 9` ist nicht prüfbar.
- :35 `@key 10004570/p8/abs6/z2` steht auf `private def fortschreibung`. Die öffentliche Umsetzung ist `leasing`/`pruefeLeasing`; das Gate prüft vermutlich nur die Zuordnung, nicht die Sichtbarkeit.
- UStG § 12 Abs 2 Z 2 lit b steht im Kopf („Bezugspunkte“), aber nicht als `@key`, `@nicht-modelliert` oder in der Stellenliste; die Verbindung zur UStG-Prüfung ist nur über `Fahrzeug` (`.keines`). Wer `bus`/`lastwagen` aufruft, bekommt `some .keines`, aber nichts verknüpft diesen Ausgang mit `leasing` (dort `pkwOderKombi : Bool` von Hand). Die Brücke fehlt.
- :40-41 `bus` gibt für jede nicht erfüllte Bedingung `none`. Das ist ehrlich, aber `none` heißt „weiß das Modell nicht“ und im Praxisfall (Fragen) wird es als „Nein“ beantwortet.

Klasse 3:
- :46-50, :62 `erscheinung`, `ausstattung` und `umbauWirtschaftlichSinnlos` sind technische Wertungen, als `Bool` geführt (AGENTS.md 3.2: Wertung nie als Bool; Eingabe `Wertung` mit `.offen`). Ebenso `zifferErfuellt : Fin 9 → Bool` und `werkseitig`. `befund` kennt `unbekannt` nur für `.ungeprueft`, nicht für eine noch offene Wertung.
- :98 `pruefeLeasing` und :89 `leasing` führen die Prüfung doppelt (`bp ≥ 8000` und `guard` mit `< 8000`); zwei Quellen für dieselbe Grenze.
- :115 `aktivposten_bestand` ist der einzige Satz; er beweist die Summenerhaltung (alt + k) und ist inhaltlich in Ordnung, aber er prüft nicht die Regel (Aufwand = Vergleichs-AfA). Es fehlt ein Satz „Aufwand ≤ afa“ und „bestand > 0 nur wenn Aufwand = afa“, der die zweite Satzhälfte von Z 2 Satz 2 abdeckt.
- Fragen: `bus false 7 = none` mit Antwort „Nein“ ist kein Rechtssatz, nur eine Modelleigenschaft.

Klasse 4: `stand/EStG-1988-10004570.json` Notiz „Abs 1 und 1a Abs 6 Z 2 zum Leasing-Aktivposten …“ ist verstümmelt (fehlendes Trennzeichen). Der Kopf hat Zeilen vor „Fassung:“; `Modultabelle` nennt nur `aktivposten_bestand`; Namen `bp` (Basispunkte) ohne Erklärung. „Nicht modelliert“-Zeilen stehen ohne Überschriftsabsatz.

Überschneidung: `UStG.Vorsteuer.Fahrzeug` wird wiederverwendet (gut). Kein vorhandenes Modul zu Kfz-VO. `befund` ist ein generischer Name (zweimal im Projekt in anderen Namensräumen, keine Modultabelle-Kollision).

Gemeinsame Dateien: Fragen (2), befunde.md (2), PLAN (1), Stand (Kfz-VO neu, EStG § 8, UStG § 12). PR-Text nennt „8 `@key`, 55 ausgeklammerte Stellen, 63 Normverweise“; im Quelltext sind nur drei `@key` und zwei `@nicht-modelliert` ausgewiesen (der Rest wohl durch `stellen.py` erzeugt); ich konnte die Zahlen nicht gegen das Werkzeug prüfen (nicht ausgeführt).

Urteil: **größerer Fix nötig**, bis die Kapazitätsschwelle und die Ziffernzahl gegen den Verordnungstext bestätigt sind; danach kleiner Fix (Wertungen als `Wertung`, Tags, Brücke zu `leasing`).

## Querbezüge der Gruppe

- Keine PR-übergreifenden Überschneidungen zwischen #1190, #1191, #1193 und #1205. #1190 und #1193 ergänzen bestehende Module (`Rechnungslegung`, `Koerperschaftsteuer`) und ergänzen sie widerspruchsfrei. #1191 dupliziert dagegen Rechnerei aus `UmgrStG/Einbringung.lean`.
- Alle vier PRs führen am Ende des Fragen-Blocks `steuerfrage_…`/`praxis_…`-Sätze mit `decide +kernel` über Einzelwerte; sie sind schwache Belege (Zahlenbeispiele, keine Allaussagen).

## Nicht geprüft

- Kfz-VO (BGBl II 193/2002) §§ 1 bis 5: Text fehlt offline. Kapazitätsschwelle (6), Ziffernzahl (`Fin 9`), Bedingungen der Kleinlastwagen und Sonderbauten, der Bezug zu EStG § 8 Abs 6 und UStG § 12 Abs 2 Z 2 lit b.
- KStG § 22 Abs 1 Satz 2 und § 26c Z 102 (Zeitpunkt: Wirtschaftsjahre, die nach dem 31. 12. 2027 beginnen), KStG § 24 Abs 4 Z 2 und 3 (Euro-Beträge laut Stand ok; Anm. Z 3 aufgehoben): § 22 Abs 1 Satz 2 nicht im Zwischenspeicher.
- MinBestG § 58 (Zusammenschlüsse) und § 79a: Text fehlt; damit sind `fusion` (Summenbildung, `abFusion` leer, `gemeinsameKontrolle`) und alle Annahmen dazu offen.
- NeuFöG § 5a Fassungen vor BGBl I 180/2004 (Gerichtsgebühren, Grunderwerbsteuer) und § 6 Abs 2 bis 4: nur die geltende Fassung ist lesbar.
- Hashes und `hash_stand` der neuen Stand-Einträge (nicht gegen RIS nachgerechnet).
- Der Bau, das Gate und `stellen.py` wurden nicht ausgeführt; ob die `@key`- und `@nicht-modelliert`-Zahlen im PR-Text stimmen, ist offen.
- Unzureichend geprüft: ob `tools/zitate.py` die „…“-Zitate in den Köpfen gegen den Normtext akzeptiert (AktG § 7, UmgrStG § 13 Abs 2 Satz 1, UGB § 193 Abs 3 und EStG § 8 Abs 6 Z 2 Satz 1 stimmen wörtlich mit `saetze.py` überein; das habe ich von Hand verglichen).
