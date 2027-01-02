## Eigene Antworten
Vor dem Lesen der Lean-Module, nur aus den Texten:
- (a) Präventionszeit 30 × 0,8 h = 1 440 min; Sicherheitsfachkräfte mindestens 75 % = 1 080 min. Für das Land gilt § 40 nicht (Abs 1 „nur“); § 39 Abs 1 verlangt von jedem Dienstgeber „die … notwendige Zeit“, ohne Zahl.
- (b) 75 %: von der „gemäß Abs. 3 und 4 ermittelten“ Zeit; 15 %: von der „für sie festgelegten“. Offen, ob dasselbe oder die tatsächlich zugeteilte Zeit; Z 6 gilt nur „bei eigenen Sicherheitsfachkräften“.
- (c) 3 volle Stunden mit letzter Dienststunde: rechnerisch 20 min, nur wenn kein Tätigkeitswechsel möglich ist. 180 min sind nicht „mehr als drei Stunden“: keine Pflicht.
- (d) Beginn der drei Jahre und Regel für den Februar-Letzten: der Text schweigt.
- (e) 40 Jahre ab Ausscheiden aus dem Dienstverhältnis (mindestens).
- (f) § 40 Abs 2 bis 9 gelten nur für Gemeinden und Gemeindeverbände; Besonderheiten: Teilzeit anteilig (Abs 3, 7), Weiterbildung nur bei eigenen Sicherheitsfachkräften (Abs 5 Z 6).

## Befunde
### Klasse 1 (falsches Ergebnis oder falsche Lesart)
- OoeBSG/Praeventionszeit.lean: Kopf „Beschränkung auf die Gemeinden“, ebenso Fragen:frage_land_offen: „Die Zeit des Landes steht in einer Verordnung nach § 56 Abs 4“ ist falsch. § 56 Abs 4 betrifft den 4. Abschnitt (Eignungs- und Folgeuntersuchungen, §§ 28–30); die Präventivdienste sind der 6. Abschnitt. Auch „sagt dieses Gesetz über die Präventionszeit nichts“ übergeht § 39 Abs 1 (notwendige Zeit, jeder Dienstgeber).
- Fragen:frage_land_offen: Gefragt ist, ob „die Zeitregel“ (§ 40) auch für das Land gilt. § 40 Abs 1 sagt „nur für … Gemeinden und Gemeindeverbände“: Antwort Nein, nicht Offen. Offen ist nur, welche Zeit das Land sonst schuldet. `Geltung.nichtGeregelt` sollte die Nichtanwendung des § 40 davon trennen.
- SbgBSV/Bildschirm.lean und Fragen:frage_bildschirm_pause: „Ja, nach jeder vollen Stunde … Pause oder Wechsel“. Laut Z 2 folgt ein Wechsel, die Pause nur, „wenn aus dienstlichen Gründen keine Möglichkeit für einen solchen besteht“. Auf „Muss ich eine Pause machen“ ist die Antwort nicht Ja.
- Fragen:frage_bildschirm_pause: Die Schwelle der Z 1 fehlt. Das Beispiel „drei volle Stunden … zwanzig Minuten“ ist genau der Fall, den `nichtUnwesentlich 180 _` mit `nein` beantwortet (höchstens 180 min: kein Anspruch, jedenfalls bei genau drei Stunden Tagesarbeit am Bildschirm).
- SbgBSV/Bildschirm.lean:pausenMinuten (auch pausenMinutenAm): keine Eingabe für Bildschirmarbeit (Z 1) und Wechselmöglichkeit (Z 2); liefert auch dann Pausenminuten, wenn keine gebühren. „Das Gesetz lässt ihn zu“ verkehrt Vorrang und Ersatz.
- OoeBSG/Praeventionszeit.lean:sfkAnrechenbar, weiterbildungHoechstFestgestellt: „bei eigenen Sicherheitsfachkräften“ (Abs 5 Z 6) fehlt. Für externe Kräfte ergibt `.weiterbildung` fälschlich `true`.
- OoeBSG/Aufbewahrung.lean:unfallAufzeichnungspflichtFestgestellt: nur Ausfalltage als Eingabe. Ein tödlicher Unfall (0 Ausfalltage) ergibt `false`, obwohl § 14 „den Tod oder die Verletzung …“ nennt; „mehr als drei Kalendertage“ gehört zur Verletzung. Umgekehrt fehlt die Voraussetzung Tod oder Verletzung.

### Klasse 2 (fehlende Bedingung oder Grenze)
- Aufbewahrung.lean:unfallAufbewahrungMindestensBis(Am): § 14 nennt keinen Fristbeginn, trotzdem ein festes Datum ab Unfalltag (früheste Lesart: Unterlagen könnten zu früh vernichtet werden). Der Kopf sagt „dann ist das Ende offen“, ein Offen-Ausgang fehlt. § 14 „Präventivfachkräften … zugänglich machen“ fehlt auch unter „Nicht modelliert“.
- Bildschirm.lean:untersuchungFaelligAm: Beginn des Abstands im Text offen, Ergebnis trotzdem `true`/`false`. Keine Eingabe „Bildschirmarbeit“; gilt nur für Untersuchungen nach § 41 Abs 3 Z 2 BSG (im Docstring nicht gesagt); kein Fassungsbeginn (rechnet auch für `heute` vor Mai 2021).
- Praeventionszeit.lean:weiterbildungHoechstFestgestellt: „für sie festgelegten“ gegen „ermittelten“ (Abs 2) ist nicht als offene Lesart ausgewiesen; `soll` heißt in beiden Funktionen gleich.
- Praeventionszeit.lean:sfkZeit: `Nat`-Kopfzahl kann anteilige Teilzeit (z. B. 30,5) nicht aufnehmen, obwohl Abs 3 sie verlangt.
- Praeventionszeit.lean: Abs 9 Z 1–5, 7, 8 (Katalog Arbeitsmedizin) fehlen unter „Nicht modelliert“; Abs 5 Z 1 verliert in `beratungDienstgeber` die Beschränkung auf § 41 Abs 4 und Abs 5 Z 1.
- Aufbewahrung.lean:personalUnterlagenMindestensBis, Fragen:frage_untersuchungsunterlagen_40_jahre: Beispiel mit Ausscheiden 2000 (auch 29. 2. 2000) liegt vor dem Gesetz (1. März 2017), obwohl der Kopf sagt, Unterlagen aus der Zeit davor seien „nicht gerechnet“. Rechnung 2040 stimmt.

### Klasse 3 (Text sagt mehr als der Beweis)
- Nicht existierende Sätze zitiert: `praevention_beispiel_mindestzeit`, `geltung_land` (Praeventionszeit.lean), `personal_beispiel_2040`, `unfall_drei_tage_nicht` (Aufbewahrung.lean); es gibt nur anonyme `example`.
- Praeventionszeit.lean „Keine Funktion … prüft ein Datum vor dem 1. März 2017“ (`sfkZeitAm` tut es); Bildschirm.lean „Keine Funktion … prüft ein Datum“ (`pausenMinutenAm`, `untersuchungFaelligAm`).
- Aufbewahrung.lean, Befund „40 Jahre … länger als die Unfallaufzeichnungen“: nicht bewiesen und nicht vergleichbar (beides „mindestens“, Beginn in § 14 offen). „Personalunterlagen“ sind nur die Untersuchungsaufzeichnungen.
- Bildschirm.lean, Befund „keinen Anspruch aus § 12“: bewiesen ist nur `nichtUnwesentlich … = .nein` (auch bei genau, nicht nur „knapp“ drei Stunden).
- Fragen:frage_gemeinde_mindestens_18_stunden: Der Satz zeigt nur, dass 1 080 genügt, nicht „mindestens“ (1 079 fehlt im Theorem).

### Klasse 4 (Wortlaut)
- Fragen:frage_land_offen: „in dieser Verordnung“ (es ist ein Gesetz); Bestimmung in Klammern fehlt.
- Bildschirm.lean: „Regelmäßig“ und „Letzte Dienststunde des Tages“ stehen in „…“, weichen in der Großschreibung vom Text ab; eigenes „nein“ in „…“ (auch Praeventionszeit.lean). Alle übrigen geprüften Gesetzeszitate stimmen zeichengenau.
- Bildschirm.lean: „§ 12 Abs 1 Z 1“ ist richtig „§ 12 Z 2 (ersetzter § 11 Abs 1 Z 1)“; „Nicht modelliert“ ordnet Abs 1 Z 2 den Sehhilfen zu (es sind Untersuchungen), „Abs 1 bis 3 der Information“ ist unverständlich, „(Z10)“ unerklärt.

Nachgerechnet und richtig: 1 080/1 079 von 1 440; 72/73 und 96/97 von 480; 180/181; 10 min je Stunde; 29. 2. 2024 + 3 J = 28. 2. 2027; 2000 → 2040. „§ 41 wird von keiner Funktion benutzt“ trifft zu.
Nicht prüfbar (lokal): LGBl. Nr. 105/2026 und die RIS-Judikaturabfragen. Kein Build ausgeführt.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Klasse 1: § 56 Abs 4 als Quelle der Land-Zeit | Behoben: `OoeBSG/Praeventionszeit.lean` Kopf und Befund; Land nur noch `nichtGeregelt`, § 39 Abs 1 genannt |
| Klasse 1: `frage_land_offen` als „Offen“ | Behoben: `Fragen/Bedienstetenschutz.lean` antwortet „Nein“ (§ 40 Abs 1), Satz `frage_land_nein` |
| Klasse 1: Pause auch bei möglichem Wechsel | Behoben: `SbgBSV/Bildschirm.lean` Parameter `wechselMoeglich`; Pause nur ohne Wechsel; Frage ebenso |
| Klasse 1: Schwelle der Z 1 fehlt im Beispiel | Behoben: Schwelle steuert den Abschnitt (Kopf, Befund, `nichtUnwesentlich_unter_schwelle`) |
| Klasse 1: Weiterbildung bei externen Kräften | Behoben: `sfkAnrechenbar (eigene : Bool)`, Weiterbildung nur bei eigenen Kräften; Beispiele |
| Klasse 1: Todesfall ohne Ausfalltage | Behoben als Lesart: Eingabe `todesfall`, Todesfall pflichtig; Beispiel `unfallAufzeichnungspflichtFestgestellt true 0` |
| Klasse 2: Beginn der Frist nach § 14 fest verdrahtet | Behoben: `beginn` ist Eingabe; Lesart nur im Beispiel; `unfallAufbewahrungAm` für den Stichtag |
| Klasse 2: Untersuchungsabstand ohne Geltungsgrenze | Teilweise: Lesart im Kopf; Gefährdung nach Z 2 Abs 1 Z 1 im Docstring; Stichtag nur für `pausenMinutenAm` |
| Klasse 2: Bezugsgröße 75 % gegen Höchstwerte | Als Lesart benannt (Kopf); ein Modell, `soll` für beides |
| Klasse 2: Nat-Kopfzahl bei Teilzeit | Als Eingabe benannt; Umrechnung nicht modelliert (Kopf, Nicht modelliert) |
| Klasse 2: Abs 9 und Abs 5 Z 1 ohne Nennung | Ergänzt unter „Nicht modelliert“ |
| Klasse 2: 2000-Beispiele vor dem Gesetz | Beispiele auf 2020 verlegt (Kalender und Fragen) |
| Klasse 3: nicht existierende Satznamen im Kopf | Entfernt; nur noch Beispiele, die es gibt |
| Klasse 3: „keine Funktion prüft ein Datum“ | Richtiggestellt (`sfkZeitAm`, `unfallAufbewahrungAm`, `pausenMinutenAm`) |
| Klasse 3: Befund „länger als die Unfallaufzeichnungen“ | Entfernt (nicht bewiesen) |
| Klasse 3: „Anspruch aus § 12“ | Befund neu gefasst: bewiesen ist nur `nein` bei höchstens 180 Minuten |
| Klasse 3: „mindestens 18 Stunden“ nur mit 1 080 | Frage und Satz um 1 079 ergänzt (`frage_gemeinde_mindestens_18_stunden`) |
| Klasse 4: „in dieser Verordnung“ | Geändert in „diesem Gesetz“ (Frage gestrichen/neu gefasst) |
| Klasse 4: Zitatzeichen bei Begriffen | Geprüft: „…“ nur bei Normwortlaut; Begriffe ohne Anführungen |
| Klasse 4: § 12 Abs 1 Z 1 statt Z 2 Abs 1 Z 1 | Geändert: „§ 12 Z 2 Abs 1 Z 1“ |

Die Prüfung der Grenzrechnungen und Zitate im Bericht war richtig; ihre Befunde sind oben vollständig erledigt.
Ausgelassen: die Frage, ob der Todesfall nach § 14 Lesart oder Rechtssatz ist (Lesart, offen im Kopf).
