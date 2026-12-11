# Review: Wiener Kleingartengesetz 1996 (Bebauung, Verfahren), Fragen und Fall

**Prüfer:** ein zweites KI-Modell (Claude), unabhängig vom Autor, nach `.agents/skills/semantische-pruefung/SKILL.md`,
`AGENTS.md` Abschnitt 3 und `PAKET.md` („Häufige Fehler“).

**Geprüfte Dateien (neu, noch nicht committet):** `AustrianLawLean/WKlG/Bebauung.lean`, `AustrianLawLean/WKlG/Verfahren.lean`,
`AustrianLawLean/Fragen/Kleingarten.lean`, `AustrianLawLean/Faelle/Kleingarten.lean`.

**Grundlage:** RIS-Text des WKlG 1996 (Gesetzesnummer 20000061, Fassung vom 11. 12. 2026) für §§ 1 bis 25; VwGH-Rechtssätze
mit Text zu den Normen „KlGG Wr 1996 §8“ (48), „§12“ (14), „§13“ (4), „§16“ (22), „§14“ (0); alle Dateien vollständig gelesen;
jede Zahl in Docstrings, Befunden, Fragen und Fall von Hand nachgerechnet; Gegenbeispiele mit `#eval` in einer (wieder
gelöschten) Testdatei gegen die Module bestätigt. Keine zusätzliche RIS-Abfrage.

**Zählung:** Klasse 1: 0, Klasse 2: 3, Klasse 3: 2, Klasse 4: 9.

## Ohne Fund geprüft

* **Wortlaut und Fundstellen:** Alle Zitate im Kopf beider Module stehen so im RIS-Text (§ 1 Abs 1, § 2 Abs 7 bis 9, § 3 Z 2,
  § 4 Abs 3, § 5 Abs 3 und 4, § 7 Abs 1 und 3, § 8 Abs 1, 2 Z 1a, 4, 6, 8, 10, 11, 13, § 11 Abs 1, §§ 12, 13, 14 Abs 3,
  § 15 Abs 1, § 16 Abs 1 bis 4). Dokumentnummern und Fassungsdaten stimmen mit der Liste der Bestimmungen überein
  (§ 2, § 8, § 12, § 16 ab 14. 12. 2023; § 4, § 15 ab 22. 12. 2018; die übrigen ab 1. 1. 2014). Die Trefferzahlen im Abschnitt
  `## Rechtsprechung` (14, 4, 0, 22, 48; LVwG zu § 14: 0) stimmen.
* **Rechtssätze wörtlich:** VwGH 2003/05/0032 (X03), 2009/05/0036 (X02), 2008/05/0024 (X01, X03), 2013/05/0043 (X04, X05),
  2009/05/0012 (X06), 2005/05/0316 (X01), 2009/05/0006 (X01, GRS wie 2005/05/0328 X02), 2006/05/0265 (X01), 2008/05/0133 (X03):
  die zitierten Stellen stehen so im Rechtssatz (zu Ra 2024/05/0110 siehe Fund 10).
* **Grenzen und Operatoren:** § 2 Abs 9 (`≤ 5 m²`, `≤ 3 m`), § 12 Abs 1 und 2 (`≤ 35/50/16 m²`, „25 vH nicht überschreiten“ als
  `100·b ≤ 25·F`), § 12 Abs 4 (`≤ 5 m²`, `≤ 2,20 m`), § 12 Abs 5 (70 cm, 1,20 m), § 13 Abs 1 bis 3 (160/265/50 m³ in dm³,
  5/5,50/4,20 m), § 14 Abs 3 („weniger als 10 m“ als `breite < 1000`, 2 m bzw. 1 m, „nur an eine Nachbargrenze“, Zustimmung bei
  „überschreitet 3 m“ als `300 < h`), § 16 Abs 1 (`2G ≤ 3g`, `G ≤ 3u`), § 16 Abs 2 (`3T ≤ 2H`, `4Ü ≤ H`, `≤ 25 m²`), § 16 Abs 3
  und 4 (1 m bis 2 m bzw. 2,10 m; 1,50 m). Jede Grenze ist beidseitig mit einem Satz belegt.
* **Einheiten und `Nat`-Arithmetik:** `quadratmeter n = 10000·n` (cm²), `kubikmeter n = 1000·n` (dm³), Längen in cm.
  `flaeche_zulaessig_gdw` (abgerundetes Viertel gleich Prozentrechnung) ist richtig; `Bauteil.zugerechnet` klemmt bis zur
  Grenze korrekt auf 0; in `haus_terrasse_drittel` kann die Subtraktion unter den Hypothesen nicht klemmen.
* **Richtung der Sätze:** `volle_flaeche_ab`, `viertel_bindet_gdw`, `ab_sollgroesse_absolut`, `zulaessigeFlaeche_monoton`
  („mehr Garten nie weniger Fläche“), `balkon_freibetrag`, `abstand_sprung_10m`, `haus_terrasse_drittel`,
  `passt_ohne_aufschuettung`, `einwendungsfrist_nicht_frueher`, `baubeginn_vor_fristende` sagen in Worten, was Docstring und
  Befund sagen.
* **Zahlen:** 120 m² → 30 m²; 1,30 m Balkon × 4 m → 0,4 m²; 3 m × 3,60 m = 10,80 m²; 10,87 m² = 108 700 cm²; Fall: 180/4 = 45 m²,
  44 + 0,20·5 = 45 m², zwei Drittel von 44 = 29,3333 m², 180 − 120 − 44 = 16 m²; `drittel_grenze_scharf` (48 / 32 / 240 m²,
  1 cm² weniger scheitert); `gestaltung_grenzen` (23,3333 m², 8,75 m²); Fristen (15. 3. → 15. 6. 2027, 1. 4. → 1. 7. 2027,
  30. 11. 2027 → 29. 2. 2028, 15. 3. 2027 + 2 Jahre, 1. 7. 2026 + 10 Jahre).
* **Wertungen und Kernlogik:** Keine Voreinstellungen in `Gebaeude`, `Kleingarten`, `Huette`, `Vorhaben`, `Einreichung`;
  `zulaessigkeit` wertet den feststehenden Mangel vor der offenen Wertung aus (`mangel_entscheidet`), Monotonie und Exaktheit
  sind über die Schnittstelle gezeigt; `grenzenFestgestellt` trägt den vorgeschriebenen Namen.
* **Ausgänge:** `art`, `verfahren`, `maengel`, `ausgang` erreichen jeden Ausgang (`art_ausgaenge`, `verfahren_ausgaenge`,
  `maengel_ausgaenge`, `ausgang_ausgaenge`); die Annahmen von `baubeginn_vor_fristende` sind erfüllbar (Beispiel danach).
* **Lesarten markiert:** Reihenfolge in `art`, Viertel nur im Kleingarten, „Ausmaß der Überschreitung“, Fristende ohne
  § 33 Abs 2 AVG, „binnen zwei Jahren“, Beginn der Fiktion, zehn Jahre, „vor Erstattung“, Fall-Lesart zu § 16 Abs 1.

## Klasse 2

### 1. `WKlG/Bebauung.lean`, `hoeheEingehalten` und `aufschuettung_hilft_nur_wenn_zulaessig` (Zeilen 661–681, Befund Z. 140–142)

**Behauptung:** „Rechtsprechungssatz (VwGH 27. 8. 2014, 2013/05/0043; VwGH 15. 3. 2011, 2008/05/0024): Ein Kleingartenwohnhaus
mit oberstem Abschluss 6 m über dem ursprünglichen Gelände ist zu hoch (5,50 m). Eine Aufschüttung um 60 cm macht es nur
zulässig, wenn die Geländeveränderung selbst zulässig ist […] ist das offen, bleibt das Ergebnis offen.“ Bewiesen:
`hoeheEingehalten 550 600 0 60 .ja = .ja` und `… .offen = .offen`.

**Quelle:** Genau diesen Fall – ein Bau, der nach seinen Maßen unzulässig ist und erst durch die Geländeveränderung zulässig
würde – entscheiden die zitierten Rechtssätze selbst, und zwar gegen die Aufschüttung:
* VwGH 2008/05/0024 (`ECLI:AT:VWGH:2011:2008050024.X03`, im Kopf zitiert): „Die Regelung bedeutet aber nicht, dass ein
  insbesondere auf Grund seiner eigenen Dimension oder Situierung unzulässiger Bau durch solche flankierenden Maßnahmen
  zulässig gemacht werden könnte.“
* VwGH 2013/05/0043 (X04): „Es widerspricht aber den Bestimmungen des Wr KlGG 1996, wenn eine Anpassung an eine Höhenlage nur
  und erst dadurch geschieht, dass Geländeveränderungen vorgenommen werden, weil solche Geländeveränderungen […] diese
  Baulichkeit erst möglich machen.“
* VwGH 28. 2. 2012, 2009/05/0318 (`ECLI:AT:VWGH:2012:2009050318.X03`, zu § 13 Abs 2, im Modul nicht genannt): Geländeveränderungen
  sind „dann nicht zulässig […] bzw. der Beurteilung der Zulässigkeit eines Kleingartenwohnhauses nicht zugrunde zu legen
  […], wenn diese Geländeveränderungen erst die Zulässigkeit eines auf Grund seiner Dimension oder Situierung ansonsten
  unzulässigen Baues herbeiführen würden.“

**Widerspruch:** Im Beispiel steht aus den Eingaben fest, dass das Haus über dem ursprünglichen Gelände zu hoch ist
(600 − 0 > 550) und erst die Aufschüttung es unter die Grenze bringt (600 − 60 ≤ 550). Nach den Rechtssätzen ist die Antwort
dann „zu hoch“; das Modell gibt `ja` (bei `.ja`) und `offen` (bei `.offen`). Der Satz zeigt also das Gegenteil dessen, was
die zitierten Entscheidungen sagen, und verletzt die Regel „Feststehend schlägt offen“ (AGENTS.md 3.2): Die Wertung
`gelaendeZulaessig` ist hier keine freie Rechtsfrage, sondern durch die Tatsachen (Haus ohne Aufschüttung zu hoch) entschieden.
Die einzige Öffnung im Rechtssatz X03 („Abgesehen von dem Fall, dass eine bloße Liegenschaftsnutzung ohne Bezug auf eine
Baulichkeit erfolgt“) betrifft Geländeveränderungen ohne Bezug auf den Bau; sie ist im Modell kein Eingang.

**Vorschlag:** Ist `mitVorher = false` und `mitNachher = true`, Ergebnis `nein` (Grundlage: die drei Rechtssätze); die Wertung
nur dort wirken lassen, wo sie das Ergebnis tragen kann (etwa Abgrabung, `nachher < vorher`), oder einen eigenen Tatsachen-Eingang
„Geländeveränderung ohne Bezug auf den Bau“ einführen. Satz und Befund entsprechend umschreiben (etwa: „Eine Aufschüttung, die
ein zu hohes Haus erst zulässig machen würde, hilft nie“), VwGH 2009/05/0318 X03 in den Kopf.

### 2. `WKlG/Bebauung.lean`, `maengel` / `Mangel.huetteNichtNachAbs4` (Zeilen 391–393, 487–501)

**Behauptung (Docstring `bebauteFlaeche`):** „Die Gerätehütte nach Abs 4 wird nicht eingerechnet; erfüllt sie Abs 4 nicht, ist
das ein eigener Mangel“. Folge: `zulaessigkeit … = .nein` bei jeder Wertung.

**Rechtstext:** Eine Hütte, die § 12 Abs 4 verfehlt (etwa wegen eines Fensters oder 2,21 m bis 3 m Höhe), ist weiterhin ein
Nebengebäude nach § 2 Abs 9 („Gebäude ohne Aufenthaltsräume von höchstens 5 m2 bebauter Grundfläche und mit einem obersten
Abschluss von höchstens 3 m“), dessen Errichtung § 7 Abs 1 erlaubt und das nach § 12 Abs 3 in die bebaute Fläche
„einzurechnen“ ist. Sie verliert also nur die Freistellung von der Flächenrechnung, nicht die Zulässigkeit.

**Gegenbeispiel (mit `#eval` bestätigt):** `mustergarten` (300 m², Kleingartengebiet), Haus 25 m², Hütte 4 m², 2 m hoch, mit
Fenster. Modell: `maengel = [.huetteNichtNachAbs4]`, `zulaessigkeit … .ja = .nein`. Dasselbe Bauwerk als Eintrag in
`nebengebaeude` (`istNebengebaeude ⟨false, false, 4 m², 200, …⟩ = true`): 25 + 4 = 29 m² ≤ 35 m², `zulaessigkeit … .ja = .ja`.
Ein feststehendes `nein` für ein zulässiges Vorhaben.

**Vorschlag:** Erfüllt die bezeichnete Hütte Abs 4 nicht, sie wie ein Gebäude behandeln (Art nach `art`, Fläche in
`bebauteFlaeche` einrechnen); `huetteNichtNachAbs4` höchstens als Hinweis, nicht als Mangel. `maengel_ausgaenge` (vierter Teil)
und der Docstring ändern sich mit.

### 3. `Faelle/Kleingarten.lean`, „Der Balkon zählt zum Teil“ und `variante_passt` (Zeilen 26–30, 79–87)

**Behauptung:** „Die bebaute Fläche ist dann genau 45 m², alle modellierten Grenzen sind eingehalten.“

**Widerspruch im selben Fall:** Zum Sachverhalt gehört eine Terrasse von 30 m². Der Satz `terrasse` desselben Falls zeigt, dass
sie neben dem 44-m²-Haus § 16 Abs 2 (`nebenflaechenEingehalten (quadratmeter 44) (quadratmeter 30) 0 0 = false`) und § 16 Abs 1
verletzt – beides modellierte Grenzen. Eingehalten sind nur die Grenzen der §§ 7, 12, 13, die `maengel` prüft. Der Satz beweist
zudem `zulaessigkeit garten (vorhaben (quadratmeter 44)) .ja = .ja`, obwohl das Vorhaben des Sachverhalts (mit 30 m² Terrasse)
nach dem Modell selbst unzulässig ist.

**Vorschlag:** „die Grenzen der §§ 7, 12 und 13 sind eingehalten“; im Bullet erwähnen, dass die Terrasse aus dem Sachverhalt
gesondert scheitert (Verweis auf `terrasse`).

## Klasse 3

### 4. `WKlG/Bebauung.lean`, `zulaessigkeit` und Befund „Grenzen eingehalten heißt nicht zulässig“ (Zeilen 137–139, 506–512, 543–551)

**Behauptung:** „Das Gesamtergebnis `zulaessigkeit` ist `nein`, sobald eine Grenze verletzt ist […], sonst die Wertung nach
§ 15 Abs 1 und § 16 Abs 2“; `grenzen_reichen_nicht`: „Beim Mustervorhaben sind alle modellierten Grenzen genau ausgeschöpft“.

**Tatsächlich:** `zulaessigkeit` sieht nur `maengel` (§§ 7, 12, 13) und die Wertung `gestaltung` (§ 15 Abs 1, § 16 Abs 2 erster
Satz). Die im selben Modul modellierten Grenzen des § 14 Abs 3 (`abstandZulaessig`, `abstaendeZulaessig`), des § 16 Abs 1
(`drittelEingehalten`), des § 16 Abs 2 Satz 2 und 3 (`nebenflaechenEingehalten`), des § 16 Abs 3 und 4
(`einfriedungEingehalten`) und die Höhe bei Geländeveränderung (`hoeheEingehalten`) gehen nicht ein; `Vorhaben` hat dafür keine
Felder. Ein Vorhaben mit 1,50 m Abstand im 12 m breiten Garten oder mit zu großer Terrasse kommt bei `gestaltung = .ja` als
`ja` heraus (Beispiel: Fund 3). „Sobald eine Grenze verletzt ist“ und „alle modellierten Grenzen“ gelten nur für die Grenzen
der §§ 7, 12, 13. Nach AGENTS.md („Ehrliche Ergebnistypen“) darf Nicht-Geprüftes nicht als „zulässig“ erscheinen.

**Vorschlag:** Entweder die übrigen Prüfungen in `Vorhaben`/`maengel` aufnehmen, oder `zulaessigkeit` umbenennen bzw. im Docstring
und im Befund ausdrücklich auf §§ 7, 12, 13 und die Wertung beschränken („`ja` heißt: diese Grenzen eingehalten und Gestaltung
bejaht; § 14 und § 16 Abs 1, 2 Satz 2 und 3, Abs 3 und 4 nicht geprüft“).

### 5. `WKlG/Verfahren.lean`, `zehnJahreInKraft` (Zeilen 348–351)

**Behauptung (Docstring):** in Kraft, wenn der Stichtag nicht nach dem Tag zehn Jahre nach der Erteilung liegt „und, beim
Stellplatz, nicht schon widerrufen ist (Satz 4)“.

**Tatsächlich:** `zehnJahreInKraft (beginn stichtag : Datum) : Bool := le stichtag (plusJahre beginn 10)` hat keinen Eingang für
den Widerruf; eine nach § 7 Abs 3 Satz 4 widerrufene Stellplatzbewilligung ergibt `true` („in Kraft“). Der Widerruf steht auch
nicht unter `## Nicht modelliert`.

**Vorschlag:** Parameter `widerrufen : Option Datum` (Ergebnis `false` ab dem Widerruf) oder den Satzteil streichen und § 7 Abs 3
Satz 4 unter `## Nicht modelliert` nennen.

## Klasse 4

### 6. `WKlG/Bebauung.lean`, `viertel_grenze_kleingartengebiet` und erster Befund (Zeilen 119, 304–310)

„139,9999 m² Garten erlauben 34,9999 m²“; im Satz steht `quadratmeter 140 - 4` = 1 399 996 cm² = **139,9996 m²**. Die Aussage
gilt auch für 139,9999 m² (mit `#eval` bestätigt), bewiesen ist sie aber für den anderen Wert. Vorschlag: Zahl im Text auf
139,9996 m² oder den Satz auf `quadratmeter 140 - 1` ändern.

### 7. `WKlG/Bebauung.lean`, Befund „Haus und Terrasse gegen das Drittel“ (Zeilen 132–136) und `wohnhaus_sollgarten`

„ein Kleingartenhaus mit 35 m² samt größter Terrasse **braucht** 175 m²“; `wohnhaus_sollgarten` zeigt nur, dass 175 m² (bzw.
250 m² beim Wohnhaus) reichen. Mit der abgerundeten Terrasse von 23,3333 m² reichen auch 174,9999 m²
(`drittelEingehalten (quadratmeter 175 - 1) …` ist `true`, erst 174,9998 m² scheitern), beim Wohnhaus ebenso 249,9999 m².
Vorschlag: „reicht“ statt „braucht“, oder die Notwendigkeit (wie in `drittel_grenze_scharf`) mit exakter Terrasse zeigen.

### 8. `WKlG/Bebauung.lean`, `plan_erhoeht_nie` (Zeilen 281–286)

Der Satz folgt unmittelbar aus dem `min` in `zulaessigeFlaeche`; die Rechtsaussage steckt in der Definition, nicht im Beweis.
Nach `PAKET.md` („Sätze, die nur eine Definition entfalten“) als *ausgewiesen* kennzeichnen. Der Rechtssatz 2003/05/0032 X03
spricht von einer „Umwidmung, nach der eine Vergrößerung der zulässigerweise bebaubaren Fläche einträte“ und verweist für den
Bebauungsplan auf § 3; die Wiedergabe als „Der Bebauungsplan kann … nicht vergrößern“ ist vertretbar.

### 9. `WKlG/Verfahren.lean`, `zustimmung_am_fristende` und Kopf (Zeilen 56–61, 244–248, 309–315)

VwGH 2006/05/0265 (X01) betrifft § 8 Abs 2 Z 1 in einer älteren Fassung: „Gemäß § 8 Abs. 2 Z. 1 Wr KlGG sind die der Behörde
vorzulegenden Baupläne vom Grundeigentümer zu unterfertigen.“ Die geltende Z 1 verlangt das nicht mehr; die Zustimmung steht
jetzt in Z 1a („Zustimmung des Eigentümers (aller Miteigentümer), wenn der Bauwerber nicht selbst Eigentümer …“). Die
Übertragung des Rechtssatzes auf Z 1a ist naheliegend, aber eine Übertragung auf eine geänderte Fassung und als solche
(Analogie/Lesart) zu kennzeichnen.

### 10. `WKlG/Bebauung.lean`, Kopf, „Bestätigt in VwGH 2. 2. 2026, Ra 2024/05/0110“ (Zeilen 98–102)

Bestätigt werden soll der zitierte Satz aus 2013/05/0043 X04 („Mit anderen Worten, es ist nicht zulässig, die Höhenlage zu
verändern …“). Der Rechtssatz Ra 2024/05/0110 L02 ist „GRS wie Ra 2020/05/0026 E 7. Oktober 2020 RS 1 (hier: ohne den letzten
Satz)“ und lautet nur: Geländeveränderungen sind „als flankierende Maßnahmen für eine zulässige Baulichkeit, also eine, die
jedenfalls auch § 15 Abs. 1 letzter Satz Wr KlGG 1996 entspricht, erlaubt“. Den zitierten Satz enthält er nicht. Vorschlag:
„in der Sache bestätigt (flankierende Maßnahmen nur für eine zulässige Baulichkeit)“ mit dem eigenen Wortlaut.

### 11. `WKlG/Verfahren.lean`, `verfahren` und `bewilligungsfrei_aber_unzulaessig`; `Fragen/Kleingarten.lean`, `frage_schuppen`

`verfahren` ordnet jedes Gebäude der Art `keineZulaessigeArt` dem § 8 Abs 1 Satz 2 zu („weder Bewilligung noch Bauanzeige“),
auch ein Haus mit Aufenthaltsraum zum ständigen Wohnen im Kleingartengebiet (`verfahren .kleingartengebiet (.gebaeude ⟨true,
true, 35 m², …⟩) = .wederBewilligungNochAnzeige`, mit `#eval` bestätigt). Das ist eine wörtliche Lesart von „Alle anderen
Bauführungen“, im Docstring aber nicht als Lesart markiert. Der als Rechtsprechungssatz zitierte VwGH 2005/05/0316 sagt nur,
dass „Nebengebäude und Nebengebäude zur Unterbringung von Fahrrädern auf Grund Nichtaufzählung in § 8 Wr KlGG nicht
bewilligungspflichtig sind“, und das „auch wenn“; dass das 10,87-m²-Gebäude (kein Nebengebäude) bewilligungsfrei sei, steht
nicht im Rechtssatz. Die Antwort von `frage_schuppen` („Bewilligungsfrei ist er“) übernimmt die Lesart als Tatsache.
Vorschlag: im Docstring von `verfahren`, im Satz und in der Frage als Lesart kennzeichnen; dem Rechtssatz nur „bewilligungsfrei
heißt nicht zulässig“ zuschreiben.

### 12. `Faelle/Kleingarten.lean`, Bullet „Die Terrasse scheitert am Drittel, nicht an den zwei Dritteln“ (Zeilen 31–35)

Die Überschrift sagt, die Terrasse scheitere nicht an den zwei Dritteln (§ 16 Abs 2), der Text gleich danach: „30 m² sind schon
dort zu viel“ (und `terrasse` beweist `false` für § 16 Abs 2). Sie scheitert an beiden; Abs 1 ist nur strenger. Vorschlag:
„Die Terrasse scheitert an § 16 Abs 2 und noch deutlicher am Drittel“.

### 13. `Faelle/Kleingarten.lean`, Bezugsgröße der Terrasse (Zeilen 31–35, `terrasse`)

Der Fall rechnet die zwei Drittel des § 16 Abs 2 aus 44 m² (Haus ohne Balkon). Mit dem nach § 12 Abs 5 zugerechneten 1 m²
Balkon (45 m²) wären 30 m² genau zulässig (`3·30 = 2·45`; `nebenflaechenEingehalten (quadratmeter 45) (quadratmeter 30) 0 0 =
true`). Dass die Zurechnung „der bebauten Fläche des Kleingartens“ (§ 12 Abs 5) nicht zur „bebauten Fläche des
Kleingartenwohnhauses“ (§ 16 Abs 2) zählt, ist textlich gut begründbar, entscheidet hier aber das Ergebnis und ist nicht als
Lesart genannt.

### 14. `Faelle/Kleingarten.lean`, Sachverhalt (Zeile 17)

„legt am 15. März 2027 die vollständigen Unterlagen vor Martina zeigt den Baubeginn an“: Satzzeichen fehlt („vor. Martina
zeigt …“).

## Nicht als Fund gewertet

* `einwendungRechtzeitig` liest „ab Einreichung“ in § 8 Abs 8 auch für die Einwendungen und setzt die Einreichung der
  vollständigen Vorlage gleich; sprachlich vertretbar, für die geprüften Beispiele ohne Einfluss.
* `zustimmungNoetig` folgert die Zustimmungspflicht im Umkehrschluss aus § 14 Abs 3 Satz 3; das ist die übliche Lesung.
* `ausgang` lässt eine schon eingetretene Bewilligungsfiktion nach § 8 Abs 13 wieder entfallen (`ausgang_ausgaenge`, letzter
  Teil). Der Wortlaut („Die Einreichung von Unterlagen wird unwirksam“) trägt das; eine Fundstelle dazu habe ich nicht gesucht.

## Erledigung

Jeder Fund wurde gegen Code, RIS-Text und Rechtssätze geprüft; alle 14 treffen zu.

| Fund | Erledigung |
|---|---|
| 1 | `hoeheEingehalten` neu: Passt ein Gebäude nur über dem veränderten Gelände, ist das Ergebnis feststehend `nein`; die Wertung wirkt nur noch bei Abgrabung (`abgrabung_wertung`, als Lesart gekennzeichnet). Satz `aufschuettung_hilft_nur_wenn_zulaessig` ersetzt durch `aufschuettung_hilft_nie` (für jede Grenze, Oberkante, jedes Gelände und jede Wertung) mit Beispiel; VwGH 2009/05/0318 X03 in den Kopf; Befund umgeschrieben. |
| 2 | `Mangel.huetteNichtNachAbs4` entfällt. Eine bezeichnete Hütte, die § 12 Abs 4 verfehlt, wird über `Huette.alsGebaeude` zum gewöhnlichen Gebäude (Art nach `art`, Fläche in `bebauteFlaeche`, § 12 Abs 3); `Huette` hat dafür das Feld `kubatur`. Neuer Satz `huette_mit_fenster_ist_nebengebaeude` (das Gegenbeispiel des Reviews: 25 m² + 4 m², kein Mangel); `maengel_ausgaenge` zeigt die Hütte mit Fenster jetzt als Flächenüberschreitung. |
| 3 | Fall neu gerechnet: Das Vorhaben trägt die Terrasse des Sachverhalts. `wunsch_zu_gross` und `variante_passt` zeigen die Mängel mit 30 m² Terrasse (§ 16 Abs 1 und 2) und erst mit 16 m² Terrasse keinen modellierten Mangel; Prosa entsprechend. |
| 4 | `Vorhaben` um Abstände, Höhe im Grenzstreifen, Zustimmung des Nachbarn, Terrasse, Überdachung, Wasserbecken, gärtnerische und unversiegelte Fläche und Einfriedungen erweitert; `maengel` prüft jetzt auch § 14 Abs 3 und § 16 Abs 1 bis 4 (neue Mängel `abstand`, `gaertnerischeFlaeche`, `nebenflaechen`, `einfriedung`, alle in `maengel_ausgaenge` erreicht). Die Wertung heißt `uebrige` und deckt ausdrücklich alles, was das Modell nicht als Zahl prüft (Docstring, „Nicht modelliert“, Befund). `hoeheEingehalten` ist ausdrücklich nicht Teil von `maengel`. |
| 5 | Satzteil zum Widerruf gestrichen; § 4 Abs 3 Satz 2 und § 7 Abs 3 Satz 4 unter „Nicht modelliert“; Docstring sagt, was `true` heißt. |
| 6 | Satz auf `quadratmeter 140 - 1` (139,9999 m²) geändert; Text passt. |
| 7 | „reichen“ statt „braucht“; Verweis auf `drittel_grenze_scharf` für die Schärfe. |
| 8 | `plan_erhoeht_nie` als ausgewiesen gekennzeichnet (Docstring und Befund). |
| 9 | Kopf, `Einreichung` und `zustimmung_am_fristende`: Rechtssatz zur alten Z 1 (Unterfertigung) mit Zitat, Übertragung auf Z 1a als Analogie gekennzeichnet. |
| 10 | Ra 2024/05/0110 nur noch „in der Sache bestätigt (nicht mit diesem Satz)“, mit dem eigenen Wortlaut des Rechtssatzes. |
| 11 | `verfahren`: Lesart „Alle anderen Bauführungen“ für Gebäude keiner zulässigen Art gekennzeichnet. `bewilligungsfrei_aber_unzulaessig` stützt sich auf VwGH 2008/05/0024 (wörtlich) und zeigt es an einem Nebengebäude, das die Fläche überschreitet; der Schuppen ist als Anwendung mit dieser Lesart markiert. `frage_schuppen` nennt die Bewilligungsfreiheit als Lesart. |
| 12 | Überschrift: „Die Terrasse scheitert an beiden Grenzen des § 16, am Drittel deutlicher“. |
| 13 | Lesart in `nebenflaechenEingehalten` (Bezug ist das Haus ohne § 12 Abs 5) und im Fall genannt; `terrasse` zeigt beide Bezugsgrößen (44 m²: nein, 45 m²: ja). Am Ergebnis des Falls ändert sie nichts, weil § 16 Abs 1 ohnehin verletzt ist. |
| 14 | Satzzeichen ergänzt. |

Zu „Nicht als Fund gewertet“, dritter Punkt: Die Reihenfolge in `ausgang` (Unwirksamkeit nach Abs 13 lässt eine schon eingetretene Fiktion entfallen) ist jetzt im Docstring als Lesart genannt.

Keine Rechtsauskunft. Siehe README.
