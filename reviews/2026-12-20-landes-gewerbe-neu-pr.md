# Review: Branch `pr/landes-gewerbe-neu` (Landes-Prostitutionsgesetze, Tanzschulgesetze, Wr. Veranstaltungsgesetz 2020), 20. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md 3.2: alle 17 neuen Lean-Dateien des Beitrags
gegen die Normtexte in `.ris-cache/` (LWI…, LST…, LKT…, LNO…, LOO…). Nur gelesen, kein Netz, kein Build, keine Lean-Datei geändert.
Die Rechtssatz-Texte (Ra 2026/02/0041, Ra 2023/02/0015, Ra 2021/02/0172, Ra 2025/02/0144, Ra 2024/03/0002, LVwG 30.33-547/2024) liegen nicht im
Zwischenspeicher dieses Worktrees; ihre Wortlaute habe ich **nicht** geprüft (offen für `tools/hinweise.py`/`verify/zitate_gate.py`). NÖ ProstG § 10 Abs 3
(LNO40055603) liegt ebenfalls nicht im Zwischenspeicher.

Vorbemerkung: Die Reviews vom 13.–18. 12. 2026 (`reviews/2026-12-13-wrvg-veranstaltungen.md`, `…-landes-prostitutionsgesetze*.md`,
`…-tanzschulgesetze*.md`) sind teils eingearbeitet. Funde, die dort schon standen und im Code noch offen sind, trage ich mit „bekannt, offen“ ein.

Ergebnis in Kürze: **Klasse 1: 0, Klasse 2: 6, Klasse 3: 15, Klasse 4: 9.**
Alle Zahlen und Grenzwerte (Altersgrenzen, 1/2/4 Wochen, 3 Tage, 3/6/12 Monate, 250/300 m, 3 Monate und 180 Tagessätze, 300/200/120/50 Personen,
5 000/2 000 Personen, alle Strafrahmen, Sperrzeiten) stimmen mit dem Wortlaut; Ungleichungsrichtungen und Wochentage der Beispiele (2027) habe ich nachgerechnet
und für richtig befunden. Die Funde betreffen Fristenbausteine, hart verdrahtete Lesarten, „erst nach“ und „wenn“ als Bedingung, Namen und Fragen.

## Klasse 2 (wahrscheinlich falsch oder irreführend)

### 2.1 Fristen von Hand und als `Bool`/Einzeltag: `WrVG/Verfahren.lean`, `WrVG/Spielapparate.lean`, Fall und Fragen
* `WrVG/Verfahren.lean:116-123` (`entscheidungsEnde`), `:133-136` (`rechtzeitigVorher`), `:148-150` (`naechstePruefungSpaetestens`),
  `WrVG/Spielapparate.lean:122-124` (`untersagungsEnde`), `:192-197`, `Faelle/Veranstaltung.lean:66-69, 94-99`, `Fragen/Veranstaltungen.lean:54-61`.
* **Regel (AGENTS 3.2, „Fristen nie von Hand rechnen“, „Rahmen, Beginn, Richtung“):** Das Fristende entsteht über `Grundlagen/Fristende.lean`, nie als `plusTage`/`plusMonate`
  mit eigenem Vergleich; Rückwärtsfristen werden nicht still unverschoben gelassen, die Verschiebung ist dort eine offene Lesart.
* **Modell:** `entscheidungsEnde` liefert **einen** `Datum`-Wert. Der Kopf sagt selbst: „Das Fristende an einem Samstag, Sonntag oder Feiertag (§ 33 Abs 2 AVG) ist nicht
  modelliert“. Das eigene Beispiel `beispiel_entscheidungsfristen` (`Verfahren.lean:233-237`) und `beispiel_untersagung` (`Spielapparate.lean:194-197`) endet am
  **28. 2. 2027 und am 14. 2. 2027, beides Sonntage** (1. 3. 2027 ist ein Montag); das Grenzfall-Beispiel „Ende auf freiem Tag“ ist der Normalfall der Beispiele geworden und zeigt
  das Gegenteil dessen, was die Regel verlangt. `rechtzeitigVorher` ist ein `Bool` (`toTag anzeige + tage ≤ toTag beginn`), obwohl „spätestens vier Wochen vorher“ /
  „mindestens eine Woche vorher“ zurückgerechnete Fristen sind, für die es den Baustein `Fristfunktion.rueckwaerts` gibt (so in `KtnProstG.meldungRechtzeitig`).
* **Auswirkung auf die Fragen:** `Fragen/Veranstaltungen.lean:54-61`: „Beginn 20. Juni 2027 … Anzeige am 13. Juni 2027 wahrt die Frist“. Der 20. 6. 2027 ist ein **Sonntag**
  (der Fall nennt den 19. 6. als Samstag); das rechnerische Ende 13. 6. ist ebenfalls ein Sonntag. Genau hier liefert der Baustein `offen` (der vorangehende Werktag ist der Samstag
  12. 6.); das Modell antwortet fest `ja`/`nein`. Die Antwort nennt nur „Lesart des Modells (Tag der Anzeige plus 7 Tage)“, nicht den Sonntagsfall.
* **Vorschlag:** Vorwärtsfristen der Behörde (`entscheidungsEnde`, `untersagungsEnde`) als `Ende` bzw. über `rechtzeitigMitOderOhneVerschiebung` mit dem Rahmen als Parameter
  (§ 33 Abs 2 AVG ist hier nicht angeordnet); Vorlauffristen mit `Fristfunktion.rueckwaerts`; Beispiele und Fragen so wählen, dass ein Fall mit Fristende auf Sonntag `offen` zeigt.

### 2.2 Hart verdrahtete Lesart „Tag des Beginns“ für die Sperrzeit: `WrVG/Betrieb.lean:113-124, 162-180`
* **Gesetz (§ 24 Abs 2 Z 3):** „Betrieb von Unterhaltungsspielapparaten an den Wochentagen Montag bis Freitag um 3 Uhr und Samstag, Sonntag und Feiertag um 4 Uhr“.
* **Modell:** `Tagesart` ist der Tag, an dem die Veranstaltung **beginnt**; ein Betrieb ab Freitagabend bis 3 Uhr früh gilt als Freitag (3 Uhr), ab Samstagabend als Samstag (4 Uhr).
  Der Docstring nennt es „Lesart … das Gesetz sagt es nicht“; es gibt keinen Satz, der den Unterschied zeigt, und keinen Offen-Ausgang.
* **Warum Klasse 2:** Die Uhrzeiten 3 und 4 Uhr liegen immer nach Mitternacht. Der Wortlaut „um 3 Uhr an Montag bis Freitag“ liest sich ebenso gut als der Wochentag des **Kalendertags der
  Sperrstunde**: dann endet der Freitagabend-Betrieb erst um 4 Uhr (Samstag) und der Samstagabend-Betrieb um 4 Uhr (Sonntag), der Sonntagabend-Betrieb um 3 Uhr (Montag). Das Modell entscheidet
  die verbreitetste Nacht (Freitag auf Samstag) auf die Lesart, die um eine Stunde früher beendet. AGENTS 3.2 „Offene Lesarten nicht im Code entscheiden“: zwei Lesarten, Ergebnis `Ende.aus`
  (offen zwischen 3 und 4 Uhr) oder Eingabe der Lesart mit Voreinstellung `.offen`; mindestens ein Satz, der `3 Uhr` gegen `4 Uhr` zeigt.
* Gleiche Lesart für `heurigenmusik` (23 Uhr / 23:30 Uhr): dort fällt Beginn und Ende auf denselben Kalendertag, die Lesart wirkt nicht.

### 2.3 „Erst nach“ als hinreichende Bedingung: `WrVG/Verfahren.lean:125-131` (`darfDurchgefuehrtWerden`)
* **Gesetz (§ 16 Abs 1 Satz 3, § 17 Abs 3 Satz 3):** „Die Veranstaltung darf **erst nach** rechtskräftiger Eignungsfeststellung durchgeführt werden.“ / „… erst nach Kenntnisnahme der Anmeldung …“.
* **Modell:** `.voll => eignungRechtskraeftig`, `.vereinfacht => kenntnisnahme`: Der `Bool` heißt `darfDurchgefuehrtWerden` und ist `true`, sobald die eine Bedingung erfüllt ist.
  „Erst nach“ ist eine notwendige Bedingung (AGENTS 3.2 „Bedingungswörter“): Fehlt sie, ist das Ergebnis nein; ist sie erfüllt, ist es nicht schon ja (Anmeldung, Zuverlässigkeit,
  Sperrzeit, Auflagen sind unberührt). Der Docstring sagt „Verlangt wird, was das Gesetz sagt“, das Ergebnis `true` liest sich trotzdem als „darf“ (Satz `beispiel_durchfuehrung` zeigt `= true` als „darf“).
* **Vorschlag:** Name `…VoraussetzungErfuellt` oder Ergebnis `Wertung` (`nein`, sonst `offen`); der Satz sagt dann „ohne Eignungsfeststellung nie“.

### 2.4 `unzuverlaessigW = .nein` wird als „zuverlässig“ gelesen: `WrVG/Zuverlaessigkeit.lean:165-171, 273-282`, `Faelle/Veranstaltung.lean:75-80`
* **Gesetz (§ 6 Abs 3):** „Eine Veranstalterin bzw. ein Veranstalter muss zuverlässig sein. Die Zuverlässigkeit einer natürlichen Person ist nicht gegeben, wenn 1. … oder 2. … oder 3. …“.
  Z 1 bis 3 nennen **hinreichende** Gründe für das Fehlen; aus ihrem Fehlen folgt nicht die Zuverlässigkeit (AGENTS 3.2 „Schweigen … Umkehrschluss“, „Nennt ein Rechtssatz einen hinreichenden Grund,
  folgt aus dessen Fehlen nicht das Gegenteil“).
* **Modell:** `unzuverlaessigW … = .nein`. Der Docstring von `beispiel_unzuverlaessig_und_nachsicht` sagt „ohne Verurteilung, Bestrafung und Insolvenz: **zuverlässig** (`nein`)“; der Fall
  sagt „Person B ist geeignet“ (`unzuverlaessigGeschaeftsfuehrerW … [] [] = .nein`), ohne `persoenlichGeeignet` (§ 6 Abs 2) im Satz zu prüfen. Die Wiener Tanzschulgesetz-Module machen es richtig
  (`false` heißt nur ‚nicht nach Z 1 ausgeschlossen‘).
* **Vorschlag:** Ergebnis als `.nein` = „kein modellierter Ausschlussgrund“ benennen (`keinAusschlussgrundModelliert`), Docstring/Fall: „kein Ausschlussgrund nach Z 1 bis 3 festgestellt“, nicht „zuverlässig“/„geeignet“;
  Fall: `persoenlichGeeignet` mit in den Satz nehmen.

### 2.5 Stmk Tanzschulgesetz: Schweigen als „nicht verlangt“ in einer Vergleichsaussage: `Fragen/Tanzschulen.lean:103-122` (und Kopf `StmkTanzG/Bewilligung.lean:38-47`)
* **Gesetz (§ 5 Abs 1 Z 1 Stmk TanzSchG):** „… wegen einer gerichtlich strafbaren Handlung … verurteilt wurde und die Verurteilung nicht getilgt ist.“ Vorsatz und Rechtskraft stehen nicht im Text.
* **Modell/Frage:** `frage_gleiche_180_grenze`: „Wien verlangt zusätzlich Vorsatz und Rechtskraft …, **die Steiermark nicht**“; Kopf-Befund „Ausschluss ohne Vorsatzerfordernis“ und Docstring
  `zwoelf_monate_ausschluss`: „Der Wortlaut verlangt keinen Vorsatz“. Zugleich nennt derselbe Kopf (Zeile 63-66) es eine **offene Auslegungsfrage**, `Verurteilung` hat kein Vorsatz- und kein Rechtskraftfeld,
  und `frage_stmk_vier_monate` sagt „offene Auslegungsfrage, die hier nicht entschieden ist“. Die Vergleichsaussage entscheidet sie doch („die Steiermark nicht“), und `ausschlussNachZ1 … = true` gilt auch
  für eine nicht rechtskräftige Verurteilung (Tilgung gibt es nur für rechtskräftige). Der Satz `zwoelf_monate_ausschluss` kommt ohne jede Fahrlässigkeit aus und beweist nichts über sie (der Kopf räumt das ein, Befundtitel und Satzdocstring nicht).
* **Vorschlag (bekannt, offen: `reviews/2026-12-18-tanzschulgesetze-pr.md` Kl. 3.3, `…-saetze-pr.md` 3.1):** `vorsaetzlich` und `rechtskraeftig` als `Wertung := .offen`-Felder mit `.offen`-Ausgang (Feststehendes schlägt offen); Vergleichsfrage: „Wien nennt Vorsatz und Rechtskraft, die Steiermark nennt sie nicht (ob sie gemeint sind, ist offen)“.

### 2.6 Oö Tanzschulgesetz: Name und Antwort halten nicht, was bewiesen ist: `OoeTanzG/Bewilligung.lean:117-118`, `Fragen/Tanzschulen.lean:37-47`
* `untersagung_wirkt_spaet : berechtigtNachAbs1 true true = .nein` beweist einen Funktionswert; „wirkt spät“ (eine Untersagung nach langer Zeit wirkt) enthält eine Zeitachse, die das Modell nicht hat (der Befund im Kopf sagt es: „zeigt nur den Einzelfall“,
  Satzname und Frage nicht). `frage_ooe_untersagung_spaet` fragt „Ist das zulässig?“ (die Untersagung nach einem Jahr) und antwortet „Im Modell ja“; bewiesen ist nur „mit Bescheid keine Berechtigung, ohne Bescheid Berechtigung“,
  keine Zulässigkeit der Untersagung (`untersagt` ist nur „Bescheid liegt vor“, nicht „rechtmäßig“). AGENTS 3.2 „Namen … halten, was bewiesen ist“; „zulässig nur, wenn alle Voraussetzungen geprüft sind“.
* **Vorschlag (bekannt, teilweise abgeschwächt: `…-tanzschulgesetze-pr.md` Kl. 3.5, `…-saetze-pr.md` 3.2):** Satz in `untersagung_hebt_berechtigung_auf` umbenennen, Frage umformulieren („Entfällt die Berechtigung mit dem Bescheid?“) und „zulässig“ streichen.

## Klasse 3 (Verbesserung, überzogene oder fehlende Absicherung)

### 3.1 Hart verdrahtete Lesarten ohne Beispielsatz oder Eingabe (AGENTS 3.2 „Offene Lesarten nicht im Code entscheiden“)
* `WrVG/Anmeldung.lean:197-202` (`oeffentlich`): Die Aufzählung des § 1 Abs 2 wird als abschließend gelesen (ohne Fall des Abs 2 nicht öffentlich). Der Kopf nennt es Lesart; kein Satz zeigt den Unterschied
  (z. B. persönlich eingeladene Freunde im Festsaal: Modell `nicht öffentlich`, andere Lesart `offen`). Die Frage `frage_geburtstag_350_gaeste` baut ihr drittes Teilergebnis darauf.
* `WrVG/Anmeldung.lean:242-253` (`anzeigepflichtW`): „nicht anmeldepflichtig“ steht nur in § 5 Z 1; das Modell liest es für Z 2 bis 4 mit; das hat Folgen (eine bewilligte mobile Anlage ab 300 Personen ist nach dem Modell nie anzeigepflichtig);
  kein Beispiel zeigt den Unterschied. Ebenso die Überschneidung Z 2 (Zirkusbetriebe) / § 4 Abs 2 Z 7.
* `WrVG/Verfahren.lean:99-100, 113-114`: „Personenzahl“ (§ 16 Abs 5, § 17 Abs 3) als `gleichzeitig`, „teilnehmenden“ (Z 8) als `insgesamt`. `grenze_grossveranstaltung` prüft nur `⟨5000, 5000⟩`/`⟨5001, 5001⟩`, also gleiche Werte; der Unterschied
  der beiden Lesarten (`gleichzeitig` 4 000, `insgesamt` 6 000) kommt nicht vor (bei Z 8 zeigt ihn `grenze_unterlagen`).
* `WrVG/Spielapparate.lean:96-100`: „bis zu fünf Freispielen“ wird mit der Einsatzgrenze 1 Euro (nicht 2 Euro) gerechnet. Ob eine „bloße automatische Spielverlängerung“ eine „vermögenswerte Gegenleistung“ im Sinn von Satz 4 („keine vermögenswerte Gegenleistung in Aussicht stellen … maximal 2 Euro“) ist,
  sagt der Text nicht; hart verdrahtet, nicht als Lesart ausgewiesen (der Kopf nennt nur „vier Gewinnarten schließen einander aus“).
* `KtnProstG/Querschnitt.lean:99-108`, `NOeProstG/Querschnitt.lean:86-95`: Umkreis „einschließlich 300 m / 250 m“ fest (`300 < m`), als Lesart genannt, kein Satz zeigt die Gegenlesart; Messweise (Luftlinie nur in NÖ genannt) offen (bekannt: Review Prostitution F15).
* `StmkProstG/Querschnitt.lean:139-147`, `KtnProstG/Querschnitt.lean:189-197`: „für mehr als sechs Monate unterbrochen“ als `heute > plusMonate u 6`, ohne Ausgang `offen` für die Zählweise (Beginn am ersten Tag/Tag danach) und mit `rechtzeitigMitOderOhneVerschiebung`, obwohl die Unterbrechung
  eine reine Zeitablauf-Rechtsfolge ist (`Fristfunktion.zeitablauf`); bekannt, offen (Review Prostitution F4).
* `WrVG/Zuverlaessigkeit.lean:129-132`: Das Dreijahresfenster ist inklusive (15. 3. 2024 zählt am 15. 3. 2027 noch). Satz `grenze_dreijahresfenster` legt es fest; „in den letzten drei Jahren“ lässt beide Grenzen zu.
* `KtnProstG/Querschnitt.lean:168-173`: Fristbeginn der Fiktion (§ 5 Abs 4) = Tag des Antrags, weil „der Gesetzestext keinen anderen nennt“; das ist eine Wahl (Stmk § 11a Abs 4: mängelfreier Antrag), kein Eingang (bekannt: Review Prostitution F3).

### 3.2 Sammelwertungen und `Bool` für unbestimmte Begriffe (AGENTS 3.2 „Wertung je Merkmal“)
* `WrVG/Anmeldung.lean:166-167`: `besonderesGefahrenpotenzial` fasst zwei Merkmale der Z 10 zusammen („besonderes Gefahrenpotenzial“ **oder** „Aufbauten … für die besondere Sachkenntnisse erforderlich sind“); `ausnahmeAbs1Abs2` ist ein ganzer Katalog (ausgewiesen).
* `WrVG/Anmeldung.lean:125-129`: `betriebsanlageMitGenehmigung` („der Veranstaltungsart **entsprechende** Genehmigung“) und `buschenschankMusik` („in **traditioneller** Art“) sind unbestimmte Begriffe als `Bool`; ein Zweifel lässt sich nur als `false` ausdrücken, was die
  Befreiung (`befreit`) verneint und die Pflicht entscheidet. Als `Wertung := .offen` führen.

### 3.3 `WrVG/Zuverlaessigkeit.lean`: Voraussetzungen und Zählung
* `:120-140` (§ 6 Abs 3 Z 2): „wegen mindestens drei schwerwiegenden **Übertretungen** veranstaltungs-, jugendschutz- oder tierschutzrechtlicher Normen rechtskräftig bestraft“. Das Modell zählt **Bestrafungen** (eine Bestrafung kann mehrere Übertretungen betreffen) und führt die drei Normbereiche nicht als Eingabe; ausgewiesen ist beides nicht.
* `:183-184` (`nachsichtZuErteilen`): § 9 Abs 1 verlangt einen **Antrag** („auf Antrag“); fehlt als Eingabe. „hat … zu erteilen, wenn … nicht zu befürchten ist“ ist ein hinreichender Grund; `keineBefuerchtung = .nein` ergibt `nein` (Umkehrschluss; „nicht zu erteilen“ steht im Text nur für Abs 3 und Satz 2). Als `nein` nur für Abs 1 Satz 2 und Abs 3 lesen, bei `nein` der Prognose `offen`.
* `:87-97`, `WrTanzG/Bewilligung.lean:94-119`, `StmkTanzG/Bewilligung.lean:100-119`: Freiheitsstrafe als (Monate, Tage) mit der Normalform-Annahme „Tage unter einem Monat“ (der Typ erzwingt sie nicht; `freiheit 2 40` gilt als „nicht über drei Monate“, obwohl es mehr ist). AGENTS 3.2 „Eingaben in der kleinsten Einheit“: Tage nehmen und die Monatsgrenze berechnen, oder Normalform als Satzvoraussetzung/Smart-Konstruktor.

### 3.4 `WrTanzG/Bewilligung.lean:128-138`, `Fragen/Tanzschulen.lean:19-26`: Frist des § 2 Abs 1 gar nicht gerechnet
* „binnen einem Monat ab Einlangen“ ist Eingabe (`binnenMonatUntersagt : Wertung`); ob die Frist **abgelaufen** ist oder noch läuft, unterscheidet `.nein`/`.offen` nicht (`.nein` = „nicht untersagt“ gibt `ja`, auch wenn der Monat noch läuft; nach dem Wortlaut „befugt, wenn die Behörde … nicht binnen einem Monat … untersagt“ entsteht die Befugnis erst nach Ablauf). Die Frage „Darf ich nach einem Monat unterrichten?“ antwortet `ja` ohne Fristrechnung.
  Die Wiener Prostitutionsmodule rechnen dieselbe Fristform mit `Fristende` (Vorbild `WrProstG.aenderungDarfBegonnen`). Eingaben `einlangen`, `untersagtAm : Option Datum`, `heute`; Vorbild übernehmen.
* `voraussetzungen : Bool` (`:134`) fasst die persönlichen Voraussetzungen (§ 3) und die Eignung der Stätte (§ 14) in einer Tatsache zusammen; zwei Merkmale, zwei Eingaben (Wertungen, wo unbestimmt).

### 3.5 Berechtigung ignoriert feststehenden Ausschluss (`feststehend schlägt offen`), bekannt, offen
* `StmkTanzG/Bewilligung.lean:145-149`, `OoeTanzG/Bewilligung.lean:89-90`: `berechtigtNachAbs1 … = .ja`, auch wenn `ausschlussNachZ1`/`ausschlussNachSatz1` feststeht (Stmk § 5 Abs 1 Z 1: „darf nicht erteilt werden“; Oö § 4 Abs 1 Satz 1 „jedenfalls ausgeschlossen“). Der Name `…NachAbs1` und der Docstring (Stmk) begrenzen auf § 7 Abs 1; die praktische Antwort („darf ich unterrichten?“) ist dann `nein`
  (Review `…-tanzschulgesetze-pr.md` Kl. 3.2). Eine `…W`-Sicht, die beides verknüpft, fehlt.

### 3.6 Oö Tanzschulgesetz: „Das Gesetz setzt keine Frist“ ohne den Text gelesen zu haben: `OoeTanzG/Bewilligung.lean:41-44` und `:69-74`
* Der Befund behauptet, **das Gesetz** setze für die Untersagung keine Frist (anders als Wien). Gelesen ist nur § 7 (`LOO40013397`) und § 4 Abs 1; §§ 1, 2, 5, 6, 7 Abs 3, 8, 9 sind laut „Nicht modelliert“ nicht gelesen. Der Satz muss „§ 7 Abs 2 nennt keine Frist“ lauten (bekannt: Review Tanzschulgesetze Kl. 3/4).

### 3.7 `WrVG/Spielapparate.lean`: Name und Praxisfall
* `:96-100` (`einsatzZulaessig`) und Fragen `frage_spielautomat_tickets` (`Fragen/Veranstaltungen.lean:85-93`): „zulässig“ beantwortet nur die Grenzen des § 15 Abs 2 Satz 2 bis 4; Abs 1 (keine Vermögensleistung bzw. Glücksspielapparat), Abs 2 Satz 1 (Kennzeichnung), Abs 3 (Anzeige, Gutachten), Abs 4/5 (Stückzahl) sind nicht geprüft; die Antwort „Ein Gerät mit Ware bis 5 Euro … wäre zulässig“ geht darüber hinaus. Name `einsatzUndGewinnInGrenzen`, Antwort „innerhalb der Grenzen des Abs 2“.
* `:184-189` (`ticket_gewinn_unzulaessig`): Der Satz wertet drei Konstanten aus; was der Rechtssatz sagt (Tickets sind Wertgutscheine, Umgehung der Wertgrenze), kommt als Eingabe `.geldOderWertgutschein`, nicht als Beweisschritt vor. Der Docstring sagt „Anwendung“, der Befund „Praxisfall“; für einen Praxisfall fehlt der Sachverhaltsbezug (Gerät, Tickets, 24 Euro), ein Test, der ohne den Rechtssatz bräche, existiert nicht.

### 3.8 NÖ ProstG: § 10 Abs 3 (Altlokale) fehlt, bekannt, offen (nicht im Zwischenspeicher, deshalb nur nach dem Review vom 18. 12. 2026)
* Laut `reviews/2026-12-18-landes-prostitutionsgesetze-pr.md` F2 nimmt § 10 Abs 3 NÖ ProstG angezeigte Altlokale vom Umkreis (Z 2 letzter Spiegelstrich) und von Z 3 aus; `Ort.verbotZ2`, `keinVerbotModelliert`, `umkreis_grenze` und `frage_noe_251_meter` gelten nur ohne diese Ausnahme. Datei und `## Nicht modelliert` (`NOeProstG/Querschnitt.lean:52-61`) nennen § 10 nicht.

### 3.9 `WrVG/Verfahren.lean:148-150`: `naechstePruefungSpaetestens` als Einzeltag
* § 21 Abs 1 „mindestens alle fünf Jahre wiederkehrend“: Fristende als `plusJahre letzte 5`, Klemmregel, Verschiebung nicht erwähnt (siehe 2.1); ein „spätestens“-Tag ist hier eine Lesart (Fristbeginn am Tag der Prüfung, kein Gesetzesbegriff).

### 3.10 `WrTanzG/Bewilligung.lean:140-141` und `StmkTanzG/Bewilligung.lean:151-153`: Fortführung nur nach Alter
* `kindFortfuehrungAlter 23 = true` zeigt `alter < 24`; die Befunde sprechen von „Fortführung gilt“ bzw. „Fortbetrieb gilt“ (Kopf WrTanzG Z 52-55, StmkTanzG Z 54-56). Die Docstrings schränken ein („nur das Alter“), die Befundformulierung nicht (Review Tanzschulgesetze Kl. 3.4, bekannt, offen).

### 3.11 `WrVG/Anmeldung.lean:197-253`: Eingabe lässt widersprüchliche Zahlen zu
* `gleichzeitigGesamt`, `gleichzeitigInRaeumenOderZelten` und `gleichzeitigUnterErdgeschoss` sind voneinander unabhängige `Nat`; `frage_keller_125` (`Fragen/Veranstaltungen.lean:43-50`) setzt 125 im Keller bei `gleichzeitigGesamt = 0` und `…InRaeumenOderZelten = 0`; der Kopf nennt die Unabhängigkeit eine Lesart (`## Nicht modelliert`), die Frage („Ein Kellerlokal fasst 125 Personen“) erfüllt aber die Schwelle der Z 2 und der Gesamtzahl nicht, obwohl das Lokal ein Raum ist.
  Ein Satz, der `unterErdgeschoss ≤ inRaeumenOderZelten ≤ gesamt` verlangt, oder abgeleitete Zahlen.

### 3.12 `WrVG/Betrieb.lean:247-266`: Sätze über Datentabellen
* `ersatzfreiheitsstrafe_proportional` und `mindeststrafe_unter_hoechststrafe` sind Eigenschaften der eingetragenen Zahlen (Ein Zweitausendstel; `m ≤ Höchststrafe`); AGENTS 3.2 („Der Wert der Sätze liegt in der Konsistenz … ‚die Liste hat n Einträge‘ zählt nicht“): als Konsistenzsatz ausweisen. Der Name `…_unter_…` beweist `≤`.

### 3.13 `StmkProstG/Querschnitt.lean:104-119` (`standortFrei`)
* Name „frei“ für den Standort bezieht sich nur auf § 7 Z 1 (Z 2 bis 6 sind nicht geprüft); als `keineEinrichtungMitBlickkontakt` o. Ä. Der Docstring nennt das Merkmal; Satz `standort_frei` und Befund sprechen von „Standort frei“.

### 3.14 `KtnProstG/Querschnitt.lean:117-118` (`verlaesslichkeitAusgeschlossen`)
* `Bool` mit `false` = „nicht ausgeschlossen nach lit a/c“; Docstring richtig („false heißt nicht, dass die Person verlässlich ist“). AGENTS 3.2 für Bool-Funktionen, deren `false` wie „nein“ wirken könnte: Name `…Festgestellt`/`…Feststehend` (z. B. `ausschlussNachLitAundCFeststehend`).

### 3.15 Lesart „Beginn der Fristen“ in `WrProstG/Querschnitt.lean:118-124`
* „Der Tag des Ereignisses zählt nicht mit (§ 32 Abs 1 AVG; Lesart)“, aber § 32 AVG ist für die Landesverwaltung gar nicht als anwendbar belegt (das Wiener Gesetz regelt es nicht, die Verschiebung ist ausdrücklich offen). Die Zählweise ist gleichermaßen offen und nicht als solche modelliert (Ende `ja` am siebten Tag nach dem Ereignis); wie Kopf Z 118-124 sagt „Rahmen … keine feste Annahme“, aber nur für die Verschiebung.

## Klasse 4 (Prosa, Kleinigkeiten)

* 4.1 `WrProstG/Querschnitt.lean:55-56` (Befund „Eine Woche … zwei Wochen für Betreiber“): Nach § 7 Abs 2 lit c und d haben auch Betreiber **eine** Woche, nur lit e und f zwei Wochen; der Docstring von `betreiberAnzeigeWoche` (`:131-132`) nennt lit c und d richtig,
  beschreibt lit d aber als „Ausscheiden einer … Geschäftsführerin“ (anzuzeigen ist „binnen einer Woche nach dem Ausscheiden … die erfolgte **Neubestellung**“). Bekannt, offen (Review Prostitution F10).
* 4.2 `NOeProstG/Querschnitt.lean:60`: „§ 6 Abs 2 (weitere Bestimmungen der Strafbarkeit, nicht gelesen)“: § 6 Abs 2 steht im RIS-Text (`LNO40055598`): „Keine Verwaltungsübertretung liegt vor, wenn die jeweilige Tathandlung (Unterlassung) zugleich den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ Der Strafrahmen gilt nur dann;
  Wien nennt die entsprechende Regel (§ 17 Abs 7) richtig. Bekannt, offen (Review Prostitution F9).
* 4.3 `WrVG/Verfahren.lean:46-48` (Befund „Die Zahlen des Gesetzes kennen drei Stufen“): `entscheidungsEnde` hat vier Fälle (vereinfacht klein: 14 Tage; vereinfacht groß: 1 Monat; voll klein: 1 Monat; voll groß: 3 Monate).
* 4.4 `Fragen/Tanzschulen.lean:61-69` (`frage_stmk_vier_monate`): Die Frage lautet „Darf ich eine Tanzschule **anzeigen**?“, die Antwort „nein“ beantwortet, ob Tanzunterricht **erteilt** werden darf, und sagt das selbst („nicht die Frage der Anzeige“). Frage oder Antwort angleichen.
* 4.5 `Fragen/LandesProstitution.lean:82-87` (`frage_vier_laender_alter`): „Die Altersgrenze 18 steht in den vier Gesetzen“: in Kärnten steht „eigenberechtigt“ (Lesart Volljährigkeit); im selben Satz wird es erwähnt, die erste Hälfte ist trotzdem zu stark („in drei Gesetzen ausdrücklich, in Kärnten über die Eigenberechtigung“).
* 4.6 `Faelle/Veranstaltung.lean:75-80` (`faell_geschaeftsfuehrer`): „Person B ist geeignet“ prüft § 6 Abs 2 (`persoenlichGeeignet`) nicht; Satz und Docstring angleichen (siehe 2.4). Teil 3 spricht von „Nachsicht nach § 9 … nur auf Antrag und nach Wertung“, `nachsichtZuErteilen` bildet „auf Antrag“ nicht ab (3.3).
* 4.7 `WrVG/Betrieb.lean:115-124` (`Tagesart`): Der Typ lässt widersprüchliche Belegungen zu (`freitag` und `samstag` zugleich `true`); Hinweis im Docstring genügt (der Satz `sperrzeit` liefert dann die Samstag-Regel für Spielapparate bzw. 23:30), oder `inductive` mit Feiertagszusatz.
* 4.8 `WrVG/Zuverlaessigkeit.lean:188-193` (`geschaeftsfuehrer_noetig_gdw`): Der Satz entfaltet nur die Definition (Äquivalenz mit ihrem Rumpf); als „Definition entfaltet“ im Docstring ausweisen (AGENTS 3.2).
* 4.9 `Fragen/Veranstaltungen.lean:30-41` (`frage_hoffest_musik_im_freien`): „Musik im Freien ist **nur** bei geplanter Überschreitung der Grenzwerte anmeldepflichtig“: „nur“ gilt im Modell nur unter den Annahmen der Antwort (§ 4 Abs 2 Z 10 usw.; kein besonderes Gefahrenpotenzial genannt); „nur“ streichen oder die Annahme an die Stelle setzen.

## Positiv (keine Funde)

* Alle Strafrahmen, Altersgrenzen und Schwellen stimmen mit den Normtexten überein (WPG 2011 § 17 Abs 2, 3, 4, 5, 6, 6b; Stmk ProstG § 15; K-PRG § 16; NÖ ProstG § 6; Wr. VG § 4, § 15 Abs 2, 4, 5, § 24, § 43).
* Wertungen: Kleene-Verknüpfungen (`und`/`oder`/`nicht`) und „feststehend schlägt offen“ sind in `Anmeldung`, `StmkProstG.standortFrei`, `NOeProstG.keinVerbotModelliert`, `OoeTanzG.ausschlussNachSatz1`, `WrVG.strafenGrund` richtig; die Sätze `anmeldepflicht_feststehend_schlaegt_offen`, `ausnahme_offen_laesst_anmeldung_offen`, `strafenGrund_nein_und_offen` brechen bei einer Mutation.
* Keine Bool-Voreinstellungen in `structure`-Feldern, kein `Option … := none`, nur `Wertung := .offen`; kein `sorry`/`axiom`/`native_decide`.
* Fristen der Wiener Prostitutionsmodule (`aenderungAnzeigeRechtzeitig`, `betreiberAnzeige…`, `aenderungDarfBegonnen`) laufen über `Grundlagen.Fristende`; Wochentage der Beispiele (Ostermontag 29. 3. 2027, Samstag 6. 3. 2027) stimmen.

Keine Rechtsauskunft. Siehe README.

## Erledigung (20. 12. 2026)

Alle Funde zum Wiener Veranstaltungsgesetz (2.1 bis 2.4, 3.1 bis 3.3 soweit WrVG, 3.7, 3.9, 3.11, 3.12, 4.3, 4.6 bis 4.9) sind gegenstandslos, weil das Gesetz aus diesem PR genommen wurde.
Gebaut mit `--wfail` (alle Prostitutions- und Tanzschulmodule samt Fragen), `tools/zitate.py` ohne Befund.

* **2.5 (Stmk TanzSchG, Schweigen als „nicht verlangt“):** Befund und Docstring von `zwoelf_monate_ausschluss` sagen nur noch „Wortlaut nennt keinen Vorsatz / keine Rechtskraft; das Modell hat kein Feld; Zahlenbeispiel“, nichts mehr über Fahrlässigkeit.
  `frage_gleiche_180_grenze`: „Wien nennt Vorsatz und Rechtskraft, die Steiermark nennt sie im Wortlaut nicht (ob sie gemeint sind, ist offen)“. Die Felder `vorsaetzlich`/`rechtskraeftig` als `.offen`-Wertung in `StmkTanzG.Verurteilung` wurden nicht eingeführt (größerer Umbau; bleibt bekannt, offen).
* **2.6 (Oö TanzSchG):** `untersagung_wirkt_spaet` umbenannt in `untersagt_nicht_berechtigt_beispiel` (Docstring: Einzelfall, nichts über Zulässigkeit); `frage_ooe_untersagung_spaet` fragt „Entfällt meine Berechtigung mit dem Bescheid?“ und sagt, dass die Rechtmäßigkeit nicht beantwortet wird. Keine weiteren Verweise im Repo.
* **3.5 (Berechtigung ignoriert feststehenden Ausschluss):** Neu `StmkTanzG.berechtigtW` und `OoeTanzG.berechtigtW` (Kleene-Verknüpfung von „nicht ausgeschlossen“ mit `berechtigtNachAbs1`), Sätze `ausschluss_schlaegt_berechtigung` (feststehend: `nein`, offen: `offen`, `berechtigtNachAbs1` allein bleibt `ja`); Köpfe verweisen darauf.
* **3.6 (Oö, „Das Gesetz setzt keine Frist“):** Befund lautet jetzt „§ 7 Abs 2 nennt keine Frist“ (gelesener Text).
* **4.1 (Wr WPG):** Befund „Eine Woche … für Betreiber nach lit c und d, zwei Wochen nach lit e und f“; Docstring `betreiberAnzeigeWoche` nennt lit d als Neubestellung nach dem Ausscheiden.
* **4.2 (NÖ § 6 Abs 2):** Text aus `.ris-cache/LNO40055598.txt` gelesen und im Kopf wörtlich zitiert; `## Nicht modelliert` benennt Abs 2 richtig (Strafrahmen gilt nur ohne gerichtlich strafbare Handlung, nicht geprüft).
* **4.4 (`frage_stmk_vier_monate`):** Frage lautet „Darf ich Tanzunterricht erteilen?“, Antwort nennt nur den Ausschluss nach Z 1.
* **4.5 (`frage_vier_laender_alter`):** „in drei Gesetzen ausdrücklich, in Kärnten ‚eigenberechtigt‘ (Lesart)“.
* **Ktn/NÖ Befunde auf Platzhalter oder Einzelbeispiel (aus dem Satzreview 2.5, 2.6):** siehe dort.
* **Nicht geändert (Klasse 3):** 3.1 (Lesarten Umkreis, Unterbrechung, Fristbeginn), 3.3 (Tage-Normalform), 3.4 (Wr TanzSchG Frist des § 2 Abs 1), 3.8 (NÖ § 10 Abs 3, Text nicht im Zwischenspeicher), 3.10, 3.13 bis 3.15, 4 sonst.

## Erledigung bei der Schlussprüfung (20. 12. 2026)

* **3.8 (NÖ § 10 Abs 3):** Text der Gesamtfassung vom 20. 12. 2026 gelesen. Der Umkreis (Z 2 letzter Spiegelstrich) und Z 3 gelten nicht für
  Lokale, die beim Inkrafttreten der Fassung LGBl. Nr. 27/2021 ordnungsgemäß angezeigt waren. Im Kopf von `NOeProstG/Querschnitt.lean` als
  ausgewiesene Annahme (`## Befunde`) und unter `## Nicht modelliert`, an `Ort.verbotZ2`, in `frage_noe_251_meter` und in `site/befunde.md`.
* **Abdeckung je Gesetz:** Die Köpfe nennen jetzt jeden Paragraphen (Begriffe, Geltungsbereich, Behörden, Inkrafttreten, Übergang). Neu
  gelesen und vermerkt: K-PRG Art II Abs 2 und 3 der Novelle LGBl. Nr. 105/2012 (Altbewilligungen bleiben von § 7 lit b und h unberührt),
  WPG 2011 §§ 1 bis 3, 16, 18 bis 20, Stmk ProstG §§ 1, 2, 4 Abs 1 bis 3, 10 Abs 1, 12, 14 bis 18, NÖ ProstG §§ 1, 2, 5, 10. Bei den
  Tanzschulgesetzen sind die Begriffs-, Übergangs- und Inkrafttretensbestimmungen gelesen und als ohne Einfluss auf die modellierten Stellen
  vermerkt; Oö.: das ganze Gesetz nennt für die Untersagung keine Frist. Kärnten: die Zeile der Modultabelle und `## Nicht modelliert`
  widersprachen sich bei § 7 (lit a und c sind modelliert, lit d bis g nicht); berichtigt.
* **Sätze, die nur eine Tabelle oder Definition entfalten** (`betrieb_nicht_verdoppelt`, `anzeige_zwei_tatbestaende`, `wiederholung_hoeher`,
  `mindeststrafe_nur_ohne_bewilligung`, `abstand_unbekannt`, `strafe_verdoppelt`, `stmk_hoeher_als_ktn`, `wiederholung_uneinheitlich` und die
  Beispiele zu `befugnisNachAbs1`/`berechtigtNachAbs1`): im Docstring als solche ausgewiesen, aus den Modultabellen genommen. Neu
  `StmkProstG.mindest_unter_hoechst` als Allsatz (der frühere Einzelfall heißt `mindest_hoechst_ziffer_4`).
* **Fassung Stmk TanzSchG:** Die zitierten Paragraphen gelten unverändert in der Stammfassung; der Satz „spätere Änderungen sind nicht
  geprüft“ ist durch den Abgleich mit der Gesamtfassung ersetzt. Alle zitierten Bestimmungen der sieben Gesetze stimmen mit der jeweiligen
  Gesamtfassung vom 20. 12. 2026 überein.
* **Rechtsprechung:** VwGH Ra 2024/03/0002 (ECLI:AT:VWGH:2025:RA2024030002.L08) und LVwG Steiermark 30.33-547/2024 (Rechtssatz und
  Entscheidungstext) im RIS gelesen; die Zitate in »…« stehen wörtlich dort.
* **Befunde in `site/befunde.md`:** Kärnten „Eigenberechtigung (Lesart Volljährigkeit)“ statt „Mindestalter 18 in allen vier Ländern“;
  Steiermark „nennt weder Vorsatz noch Rechtskraft (offen)“ statt „verlangt keinen Vorsatz“.

## Review und Fix (PR #1215, 20. 12. 2026)

Review: `reviews/2026-12-20-landesrecht-prostitution-tanzschulen-review.md` (0× Klasse 1, 1× Klasse 2, 11× Klasse 3, 7× Klasse 4). Alle Befunde sind am Code behoben; die Normtexte der sieben Gesetze
(Wr WPG, Stmk ProstG, K-PRG, NÖ ProstG, Wr TanzG, Oö TanzG, Stmk TanzG) wurden dafür aus dem RIS geholt (`tools/zitate.py`) und gegen Zitate, Beträge, Fristen und Abstände gelesen: keine inhaltlichen Fehler, nur die unten genannten Ergänzungen.

**Klasse 2**
* 2.1 WPG § 17: Abs 2 lit a, Abs 3, Abs 5 lit a und Abs 6 lit a mit den Beträgen im Kopf wörtlich zitiert (Abs 6 lit a umfasst auch die Anzeige nach lit g); § 9 Abs 4 zitiert.

**Klasse 3**
* 3.1 Lesarten als Eingabe: Kärnten 300 m und NÖ 250 m über `Gemeinsam.abstandAusreichend` (Grenze genau bei 300/250 m folgt der Lesart, Voreinstellung `offen`); Kärnten „eigenberechtigt“ mit Lesart ‚Volljährigkeit‘ und beschränkter Handlungsfähigkeit als Eingaben; „bis zur Vollendung des 24. Lebensjahres“ rechnet aus Geburtstag und Stichtag über `Grundlagen.Lebensalter`, am 24. Geburtstag `offen`, die Reichweite der Grenze auf Enkel und Kinder als Eingabe; alle Altersgrenzen der Prostitutionsgesetze rechnen über `Grundlagen.Lebensalter` (`Gemeinsam.unter18`).
* 3.2 Altbestand als Feld: NÖ § 10 Abs 3 (`Ort.altlokal`, Umkreis und Z 3 entfallen, `altlokal_grenze`; § 10 neu zitiert, `stand/NOe-ProstG-20000520.json` ergänzt), Kärnten Art II Abs 2 Novelle 105/2012 (`Standort.altbewilligung`, `hoechstzahlAnhebung`, `ktn_altbewilligung_grenze`; § 17 K-PRG zitiert, `stand/K-PRG-10000126.json` ergänzt).
* 3.3 Tanzschul-Fristen über `Grundlagen.Fristende` (Wien ein Monat, Steiermark vier Monate: `Tanzschulen.Gemeinsam.untersagtBinnenMonaten`, `fristAbgelaufen`).
* 3.4 „wenn nicht untersagt“ nur hinreichend: Wien (`befugnisNachAbs1`), Steiermark und Oö.: Untersagung ergibt `offen`, nie `nein` (`untersagung_in_frist_nie_ja`, `jede_untersagung_offen`, `untersagung_nie_nein`).
* 3.5 Doppelter Code in gemeinsame Module: `LandesProstitution/Gemeinsam` (Zeitfolge, Alter, Abstand, Erlöschen), `Tanzschulen/Gemeinsam` (Strafe, Untersagungsfrist, Fortführung, `berechtigtW`).
* 3.6 `Strafe.freiheit monate tage` mit 28 oder mehr Tagen: `strafeUebersteigt` gibt `none`.
* 3.7 Unmögliche Zeitfolgen geben `none` (`zeitfolge`, `zeitfolgeMitErledigung`) in allen Fristfunktionen und in `erloschen`.
* 3.8 Brückensätze in `LandesProstitution` gestrichen, `altersgrenze_gleich` jetzt Allsatz über Geburtstag und Stichtag; Entfaltungssätze und `rfl` über wirkungslose Parameter gestrichen (`untersagt_nie_berechtigt`, `abs1_hoeher_als_abs2`, `strafe_betraege`, `voraussetzungen_entscheiden` u. a.); Strafbeträge nur dort, wo ein ausgewiesener Tabellensatz bleibt (`wr_hoechststrafe_tabelle`, `ktn_strafe_tabelle`, `strafe_verdoppelt`); Wien TanzG § 29 nur zitiert, die Cent-Konstante entfällt.
* 3.9 Wien `Ort.strassenZulaessig`: ein Verbot nach Abs 2 ergibt `nein`, sonst folgt `ja` nur, wenn Aggressivität (Abs 4) und Beschränkung nach § 4 ausgeschlossen sind; „sofern“ ist nicht „genau dann“.
* 3.10 Negative Prosa ohne Textgrundlage entfernt („Kärnten kennt diesen Grund nicht“ jetzt „§ 3 Abs 1 lit a und b nennen ihn nicht“, nach dem Text geprüft; „NÖ kennt kein Bewilligungserfordernis“ jetzt „nach § 4 genügt die Anzeige“).
* 3.11 `frage_stmk_vier_monate`: Antwort „Offen“ für fahrlässig oder nicht rechtskräftig, „Ja“ bei Vorsatz und Rechtskraft (Lesarten `verlangtVorsatz`, `verlangtRechtskraft`); weitere Fragen mit Daten statt vollendeter Jahre.

**Klasse 4**
* 4.1 Fassung in allen Köpfen einheitlich 20. 12. 2026.
* 4.2 Keine Code-Schrift um Parameternamen in Köpfen und Docstrings.
* 4.3 Satznamen in den Modultabellen projektweit eindeutig (Präfixe `wr_`, `stmk_`, `ktn_`, `ooe_`, `tanz_`; vorher grep), Tanz-Tabellen führen Sätze statt Definitionen; `site/module.md` und `AustrianLawLean.lean` neu erzeugt (`tools/module_erzeugen.py`, `--pruefen` OK).
* 4.4 Rechtssatz zu VwGH Ra 2024/03/0002 sprachlich berichtigt, Wortlaut im RIS (Rechtssatz L08) gelesen.
* 4.5 Wien TanzG § 31 nur in einer Liste („gelesen“).
* 4.6 „Altersgrenze 18 ausdrücklich in drei Ländern“ berichtigt: ausdrücklich nur Steiermark und NÖ; Wien „minderjährig“, Kärnten „eigenberechtigt“ (`site/befunde.md`, `LandesProstitution.lean`, `Fragen/LandesProstitution.lean`).
* 4.7 Stmk ProstG Kopf: Dokumentnummern in der Reihenfolge der Paragraphen.

**Prüfläufe (alle ohne Gate und ohne Vollbau, einzeln gebaut):** `lake build` der zwölf Module, `tools/zitate.py` OK, `tools/hinweise.py` 0 Fehler/0 Hinweise (2 Rechtssatz-Zitate nicht prüfbar, kein Text im Zwischenspeicher), `tools/stellen.py --streng` (keine Stellen-Tags), `verify/check_sources.sh` OK, `verify/kernlogik.py` (Bestand unverändert, 0 harte Verstöße), `tools/module_erzeugen.py --pruefen` OK.

**Mutation** (`tools/mutiere.py`, `-j 2`, Endstände): `Tanzschulen/Gemeinsam` 39/41 gültige getötet, `WrProstG` 56/57, `StmkProstG` 47/49, `KtnProstG` 47/48, `NOeProstG` 28/29, `WrTanzG` 24/24, `StmkTanzG` 17/18, `OoeTanzG` 12/13, `LandesProstitution/Gemeinsam` (mit den Sätzen der vier Länder) 25/26 beim zweiten Lauf der Definitionen `zeitfolge`, `erloschen`. Alle überlebenden Mutanten vertauschen die Argumente der kommutativen Kleene-Verknüpfungen `und`/`oder` (äquivalent), oder ändern `argKalender .offen` (ohne Wirkung auf die rückwärts gerechnete Frist), oder `8 ≤ ziffer` hinter der schon geprüften Ziffer 8 (äquivalent). Gekillt wurden mit neuen Sätzen: die Grenzen der Beschränkung (`ausnahme_nur_fuer_genanntes_verbot`), die Untersagung im Verschiebungsfenster (`aenderung_grenze`), die Ziffer 0 (`strafe_ziffer_grenze`), die Einzelverbote in NÖ (`noe_verbote_einzeln`), die Beträge Kärntens (`ktn_strafe_tabelle`), die Unterbrechung vor der Aufnahme (`stmk_erloeschen_grenze`). Allsätze ohne brechenden Mutanten (`wr_wiederholung_nie_niedriger`, `stmk_erloeschen_grenze` im eigenen Modul, `ohne_bewilligung_hoeher_als_sonstige`) sind Aussagen über alle Eingaben und kein Zahlenbeispiel.

## Gate (20. Dezember 2026, PR #1215)

Gate auf dem Stand nach dem Fix (c3847e35, mit main): build=0 src=0 ax=0 ris=0 richtlinien=0 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=0 golden=0 karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0.
