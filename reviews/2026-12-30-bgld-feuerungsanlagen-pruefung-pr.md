# Review: Bgld. Heizungs- und Klimaanlagengesetz (Überprüfung, Mängelfristen, Strafen)

Gegenstand: `AustrianLawLean/BgldHKV/{Feuerungsanlagen,Maengel,Strafen,Ueberpruefung}.lean`, `AustrianLawLean/Fragen/BgldHeizung.lean`,
`site/beitraege/fristen/BgldHKG.md`, `AustrianLawLean/Alltagsfristen/BgldHKG.lean` (nach `.agents/skills/semantische-pruefung/SKILL.md`).
Gelesen: §§ 23, 25, 26, 27, 28, 30, 32, 33, 35, 35a, 36, 36a, 36b, 50, 51, 54, 56 (RIS), § 24 und frühere Fassungen auszugsweise.
Kein Lean-Lauf; die vorgeschlagenen Beispiele sind von Hand nachgerechnet. Keine Rechtsauskunft.

## Ergebnis

Keine falsche Rechtsfolge (Klasse 1) gefunden. Die Grenzen 26 und 50 kW, 1 und 20 MW, 400 kW (§ 28), 100 kW, 100 % und 20 %, 10 %,
70 und 290 kW, die Wochenfristen und 7 200 € stimmen mit dem gelesenen Text überein. Die Fragen halten sich an die Sätze
(`frage_sanierung`, `frage_heizsaison` belegen je ein Beispiel; die Antworten folgen aus dem Text).

## Klasse 2: zu sicher, Bedingung fehlt

**2.1 Fristenzeile „eine neue oder getauschte Heizung beim Rauchfangkehrer melden“** (`site/beitraege/fristen/BgldHKG.md`, erste Zeile).
§ 23 Abs 2 und § 51 Abs 1 Z 19 erfassen nur Feuerungsanlagen, Blockheizkraftwerke und wesentliche Teile davon. Wärmepumpe,
Elektroheizung oder Fernwärmeanschluss sind keine Feuerungsanlage (§ 3: Brennstoffe werden verbrannt, Abgase ins Freie geleitet). Die
Zeile sagt jemandem mit neuer Wärmepumpe, er müsse beim Rauchfangkehrer melden, sonst drohe Strafe.
Behebung: „eine neue oder getauschte Heizung mit Verbrennung (Öl, Gas, Holz; auch Blockheizkraftwerk oder wesentliche Teile davon) beim
Rauchfangkehrer melden“. Danach die Prüfsumme in `verify/beitraege/fristen/` neu bilden, falls sie den Text deckt.

## Klasse 3: Prüflücke

**3.1 `Strafen.z20`: die 400-kW-Grenze ist nicht abgesichert.** `z20_kleine_nichtstandard` prüft nur 80 kW (nicht standardisiert) und
500 kW (standardisiert). Ein Mutant `a.nennwaermeW < 400000` oder ohne `!a.bhkw` überlebt. Ergänzen:
`nennwaermeW := 400000, nichtStandardisiert := true` ergibt `.offen`; `400001` ergibt `.ja`; `bhkw := true, nichtStandardisiert := true`
ergibt `.ja` (jeweils erste Überprüfung, `versaeumt = .ja`).

## Klasse 4: Prosa

**4.1 `Ueberpruefung`: § 36b gilt dort weiter als „nicht gelesen“.** Befund „Verordnung und Gesetz …“, Abschnitt „Nicht modelliert“ und
Docstring von `inspektionGesetz`. Dasselbe Paket zitiert § 36b und modelliert ihn (`Feuerungsanlagen.inspektionAusgenommen`).
Behebung: an allen drei Stellen darauf verweisen.

**4.2 `Strafen`, Befund „Z 20 und Z 34 verweisen ins Leere“ ist unvollständig.** Z 20 nennt auch § 25 Abs 5 und § 27 Abs 4. § 25 Abs 5
ist heute die Empfehlung einer Energieberatung durch das Prüforgan; die Pflicht zu veranlassen steht in § 25 Abs 4. § 27 Abs 4 regelt,
wann Grenzwerte eingehalten sind, und enthält keine Veranlassungspflicht. Das gehört in den Befund (es erklärt auch, warum die erste
umfassende Überprüfung bis 400 kW `offen` ist: § 25 Abs 4 nennt Z 20 nicht).

**4.3 `Maengel.hoechstfrist`: Lesart nicht genannt.** Ein anderer Mangel (§ 32 Abs 2) mit nötiger Erneuerung unter 100 kW bekommt ein
Jahr, nicht drei nach lit a (`bgldhkv_erneuerung_grenzen`). Der Text („Emissionsgrenzwerte um nicht mehr als 100 % … überschritten“)
trägt das, unter „Lesarten“ steht es aber nicht. Ergänzen: lit a setzt eine Überschreitung voraus und gilt nur für Emissionsmängel.

**4.4 `Feuerungsanlagen.einfachAbstand`: Ausnahmen nicht erwähnt.** Die Funktion gibt auch für Warmwasserbereiter und Ausfallreserven
einen Abstand aus, obwohl § 25 Abs 2 sie ausnimmt (`ausgenommen`). Im Docstring wie bei `z20` sagen: „Ausnahmen des § 25 Abs 2 nicht
geprüft“.

**4.5 Zweite Fristenzeile „8 Wochen“** (`site/beitraege/fristen/BgldHKG.md`). § 32 Abs 1 sagt „längstens acht Wochen“; der Prüfbericht
kann eine kürzere Frist nennen (das Modell rechnet damit, `z27`). Besser „höchstens 8 Wochen“, soweit die Spalte das zulässt.

## Prüfblatt

Nachgelesen: §§ 24, 33 und 50 („ohne Wirkung“ bzw. nur über § 25 Abs 2 Z 4): für die modellierten Betreiberfristen bestätigt. Nebenbei:
§ 33 Abs 3 Z 3 sagt „weniger als 250 Stunden“, § 25 Abs 2 Z 1 „nicht mehr als 250 Stunden“; das betrifft die Kontrolle, nicht die
Ausnahme (auf Wunsch ein Satz im Kopf). § 54 enthält keine Regel zu den modellierten Pflichten.
Wiederholte Abfrage `--suchworte "Burgenland Feuerungsanlage" --gericht Lvwg --entscheidungstexte --text`: 3 Treffer wie angegeben; im
Text von E 178/10/2023.001/002 kommt weder „Heizungs“ noch „HKG“ vor. Die Aussage im Kopf von `Feuerungsanlagen` passt dazu (die Zeile
„nicht gelesen“ im Prüfblatt ist überholt).

## Erledigung

Jeder Fund wurde gegen den Text geprüft. Keine Rechtsauskunft.

| Fund | Erledigung |
| --- | --- |
| 2.1 Meldezeile | Behoben: Zeile auf Heizungen mit Verbrennung, Blockheizkraftwerke und wesentliche Teile beschränkt; Prüfsumme neu. |
| 3.1 400-kW-Grenze in `z20` | Behoben: drei Fälle in `z20_kleine_nichtstandard` ergänzt (400 000 W, 400 001 W, BHKW). |
| 4.1 § 36b „nicht gelesen“ | Behoben an allen drei Stellen, Verweis auf `Feuerungsanlagen.inspektionAusgenommen`. |
| 4.2 § 25 Abs 5 und § 27 Abs 4 | Behoben: im Befund von `Strafen` ergänzt. |
| 4.3 Lesart § 32 Abs 5a Z 2 lit a | Behoben: unter „Lesarten“ in `Maengel`. |
| 4.4 Ausnahmen bei `einfachAbstand` | Behoben: Doc-Kommentar von `einfachAbstand` und `umfassendAbstand`. |
| 4.5 „8 Wochen“ | Behoben im Anlass der Zeile (Höchstfrist, der Prüfbericht kann kürzer setzen); die Spalte „Dauer“ muss dem Satz „8 Wochen“ entsprechen. |
| Prüfblatt: § 33 Abs 3 Z 3 (250 Stunden) | Nicht ergänzt: betrifft die Kontrolle, nicht die Ausnahme. Die überholte Zeile „nicht gelesen“ im Prüfblatt ist berichtigt. |
