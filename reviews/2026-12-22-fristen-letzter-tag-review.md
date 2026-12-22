# Review PR #1267: acht Fristen, die einen Tag zu früh abliefen

Zweiter Leser, 22. 12. 2026. Nur gelesen: nichts gebaut, keine Mutation, kein Gate, nichts geändert. Zeilen beziehen sich auf den Branch `pr-1267`.

**Ergebnis:** Die Richtung der Umstellung stimmt an allen acht Stellen: am letzten Tag nicht abgelaufen, am Tag danach abgelaufen, keine doppelte Verschiebung. K1: 0, K2: 7, K3: 1, K4: 5.

## 1. Die acht Stellen

Grenztage von Hand, Wochentage mit dem Kalender nachgerechnet. „Kalender“ heißt `MaterielleFrist.inFrist` mit Art 5 EuFrÜb (Samstag, Sonntag, Feiertag; Karfreitag `offen`).

| Norm (Wortlaut) | Funktion | Beginn, Länge | letzter Tag → Tag danach | Handlung | freier Endtag | Beleg | Urteil |
|---|---|---|---|---|---|---|---|
| § 1363 „Die Verbindlichkeit des Bürgen hört verhältnißmäßig mit der Verbindlichkeit des Schuldners auf.“ (die 30 Jahre stehen nicht darin) | `buergschaftErloschenDurchZeit` | Fälligkeit (Eingabe), 30 J | 10.6.1997: Do 10.6.2027 `nein` → 11.6. `ja` | Klage | rückt | RS0032209, RS0017550 | richtig; Beginn siehe K4-1 |
| § 1367 „… erlischt er binnen drey Jahren nach dem Tode des Bürgen, wenn der Gläubiger in der Zwischenzeit unterlassen hat, von dem Erben die verfallene Schuld gerichtlich oder außergerichtlich einzumahnen.“ | `erloschenNachTod` | Tod, 3 J | 10.6.2024: Einmahnung 10.6.2027 rechtzeitig, 11.6. zu spät | Einmahnung | rückt (Folgerung) | RS0032352, 3 Ob 549/80 | Grenze richtig; K2-2, K2-3 |
| § 1403 Abs 2 „… verjährt in drei Jahren.“ | `anspruchVerjaehrt` | Eingabe, 3 J | 10.6.2024: 10.6.2027 `nein` → 11.6. `ja` | Klage | rückt | RS0017550 | richtig |
| § 1480 „Forderungen von rückständigen jährlichen Leistungen … erlöschen in drei Jahren“ | `angefalleneBetraegeVerjaehrt` | Fälligkeit je Rate, 3 J | wie oben | Klage | rückt | RS0017550, RS0122297 | richtig |
| § 1484 „… daß während der Verjährungszeit von dreyßig Jahren von drey Gelegenheiten … kein Gebrauch gemacht worden sey“ | `selteneVerjaehrung` | Eingabe, Eingabe | 10.6.1997/30: 10.6.2027 `nein` → 11.6. `ja` | Klage | rückt | RS0017550, RS0034139 | Grenze richtig; K2-4, K2-5 |
| § 1488 „… und der Berechtigte durch drey auf einander folgende Jahre sein Recht nicht geltend gemacht hat.“ | `dienstbarkeitVerjaehrt` | Widersetzlichkeit (RS0034271), 3 J | 10.6.2024: 10.6.2027 `nein` → 11.6. `ja` | richterliche Hilfe (RS0034241) | rückt | RS0017550 | richtig |
| § 14 Abs 3 EKEG „… verjährt in fünf Jahren ab Zahlung oder sonstiger Befriedigung …“ | `kurzVerjaehrt` | Zahlung, 5 J | 10.6.2022: 10.6.2027 `nein` → 11.6. `ja` | Klage | rückt | RS0017550 | richtig |
| § 22 Abs 4 UVG „Die Ersatzpflicht erlischt drei Jahre nach Auszahlung der Vorschüsse.“ | `ersatzErloschen` | Auszahlung, 3 J | 10.6.2024: 10.6.2027 `nein` → 11.6. `ja` | Zugang des Ersatzantrags | bis zum Werktag `offen` | 3 Ob 584/85 | richtig |

- **29. Februar (nur von Hand):** Beginn 29.2.2024, 3 J: Ende So 28.2.2027 (§ 902 Abs 2), rückt auf Mo 1.3.; am 2.3. abgelaufen. Mit 5 J: Mi 28.2.2029. 29.2.2000 mit 30 J: Do 28.2.2030. Das entspricht `plusJahre`.
- **Monatsende:** Jahresfristen behalten den 31.; nur der 29. Februar wird geklemmt.
- **Freie Endtage:** 14.7.2029 ist ein Samstag, 26.3.2027 der Karfreitag.

## 2. Richtung bei den Aufrufern

Alle Aufrufer von `inFrist…` verneinen genau einmal; in § 22 UVG wirkt `neinWirdOffen` vor dem `.nicht`. Außerhalb der sieben Module ruft niemand die acht Definitionen auf. `UGB/Ablieferungshindernisse` und `UGB/RuecknahmeGutes` haben eigene `anspruchVerjaehrt`. `Fragen/` und `Faelle/` importieren nur andere Teile der EKEG- und UVG-Module. Keine doppelte Verschiebung, nichts ist nun einen Tag zu lang.

## 3. § 22 Abs 4 UVG und § 14 EKEG

- `offen` am freien Endtag ist vertretbar begründet: Die Norm nennt keine Handlung. 3 Ob 584/85 folgert das Zukommen erst aus dem Zweck und sagt zu Art 5 nichts. Suchen nach einer Entscheidung zum Samstag bei Präklusivfristen nach dem UVG brachten nichts.
- Die vier Materialienzitate zu § 14 EKEG stimmen wörtlich (ErläutRV 124 BlgNR XXII. GP, gedruckte S. 19 f und 26; 771 BlgNR XXIV. GP, S. 6; an den PDFs nachgelesen).

## Befunde

### K2

**K2-1. „§ 903 Satz 3 ABGB“ wird für den Samstag zitiert, der dort nicht steht.**
`ABGB/Anweisung.lean:46`, `ABGB/BuergschaftErloeschen.lean:36` und `:65`, `ABGB/Leibrente.lean:48`, `ABGB/VerjaehrungAusnahmen.lean:56`, `ABGB/VerjaehrungPfandDienstbarkeit.lean:47`, `EKEG/Eigenkapitalersatz.lean:130`; ebenso die Quellenspalte in `CORRECTIONS.md`.
Normtext: „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen **Sonntag oder anerkannten Feiertag**, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“
RS0017550 erstreckt nur diesen Satz auf Verjährungsfristen. Der Samstag kommt im Modell aus Art 5 EuFrÜb (`Grundlagen/Fristende.lean`, auch RS0060996).
Vorschlag: „§ 903 Satz 3 ABGB (Sonntag, Feiertag) mit Art 5 EuFrÜb (`NOR12010626`, auch Samstag)“.

**K2-2. § 1367: nicht mögliche oder nicht passende Einmahnung ergibt sicher `nein`.**
`ABGB/BuergschaftErloeschen.lean:241-260`.
- `eingemahntAm` vor dem Todestag (`tod := 10.6.2024`, `eingemahntAm := some 2.1.2020`) ergibt `nein`. Vor dem Tod gibt es keine Einmahnung „von dem Erben“, und der Text verlangt sie „in der Zwischenzeit“.
- `schuldVerfallen = false` mit Einmahnung in der Frist ergibt `nein`, obwohl der Text die Einmahnung der „verfallene[n] Schuld“ verlangt und das Feld sagt, sie sei in den drei Jahren nicht fällig geworden.

Vorschlag: nur `tod ≤ m` zählen; die zweite Kombination `offen`; je ein Beispiel.
Dasselbe Muster ohne Prüfung: Klage vor der Widersetzlichkeit, Zugang vor der Auszahlung, ungültige Daten.

**K2-3. § 1367: die zitierte Entscheidung schließt auch „Bürge und Zahler“ aus, das Modell nicht.**
`ABGB/BuergschaftErloeschen.lean:33` (Kopf) und `:225` (`Todesfall`).
3 Ob 549/80: § 1367 gelte weder für besicherte Bürgschaften „noch zufolge der ausdrücklichen Anordnung des Hofdekretes vom 19. September 1837, JGS 1839/229, auch für die Erben jener Bürgen, die sich als ‚Bürge und Zahler‘ oder als ‚Bürge zur ungeteilten Hand‘ verpflichtet haben.“
`Todesfall` kennt nur Wechselbürgschaft und Befestigung; für einen Bürgen und Zahler (§ 1357) meldet das Modell nach drei Jahren `ja`. Ob das Hofdekret noch gilt, ist offen: Meine Suche im konsolidierten Bundesrecht fand es nicht, das 1. BRBG habe ich nicht geprüft. Gilt es, ist das K1. Der Mangel bestand schon vor dem PR.
Vorschlag: Geltung klären; bis dahin Feld `buergeUndZahler` mit `offen`, mindestens unter „Nicht modelliert“ nennen.

**K2-4. § 1484: die Verjährungszeit ist eine beliebige Zahl.**
`ABGB/VerjaehrungAusnahmen.lean:146`.
`selteneVerjaehrung k 5 … 3 false` meldet nach fünf Jahren `ja`, `frist := 0` sofort. Der Text kennt 30 Jahre, § 1485 Abs 1 40.
Vorschlag: Eingabe `begünstigt : Bool` (oder der Träger wie in `jahre`) statt `Nat`.

**K2-5. § 1484: Gelegenheiten nach Ablauf der Verjährungszeit zählen mit.**
`ABGB/VerjaehrungAusnahmen.lean:144-146` („drei bis dahin versäumte Gelegenheiten“).
Text: „**während** der Verjährungszeit von dreyßig Jahren von drey Gelegenheiten“. Zwei Gelegenheiten innerhalb der Zeit und eine im Jahr 35 ergeben nach der Beschreibung `ja`. Der Kopf nennt das nicht als Lesart; der PR streicht zudem die Worte „und zwar nach Dreißig Jahren“, ohne die Frage zu regeln.
Vorschlag: Parameter als „während der Verjährungszeit versäumt“ beschreiben, oder die Verlängerung bis zur dritten Gelegenheit als belegte bzw. offene Lesart führen.

**K2-6. Beispiel zu 2 Ob 577/92 schreibt der Entscheidung Daten zu, die sie nicht hat.**
`UVG/Hoehe.lean:320-323` („Aus OGH 2 Ob 577/92: Antrag zugestellt am 1. 10. 1991, Auszahlung am 1. 10. 1988 nicht erloschen, am 1. 9. 1988 erloschen“); `reviews/2026-12-22-fristen-letzter-tag.md:24` („das belegt den letzten Tag“).
Volltext: Der Antrag sei „zwischen 17. September und 1. Oktober 1991 zugestellt worden“. Die Grenze wird nach Monatsvorschüssen gezogen („ab 1. Oktober 1988“). Weder der Zustelltag noch der Auszahlungstag steht fest, über den letzten Tag ist nicht entschieden.
Vorschlag: „Daten dem Fall nachgebildet“; den Satz „belegt den letzten Tag“ streichen.

**K2-7. § 1488, § 1484 und die Klagefristen: „Klage in der Frist“ ergibt `nein` ohne die Bedingung des § 1497.**
`ABGB/VerjaehrungPfandDienstbarkeit.lean:47`, `:154` und die übrigen Klage-Stellen.
§ 1497: Unterbrochen wird, wenn er belangt wird „und die Klage gehörig fortgesetzt wird“; wird sie für unstatthaft erklärt, „ist die Verjährung für ununterbrochen zu halten“.
Eine abgewiesene oder nicht fortgesetzte Klage wahrt nichts; das Modell meldet trotzdem sicher „nicht verjährt“, und keine Annahme nennt das.
Vorschlag: Annahme „die Klage wird gehörig fortgesetzt und hat Erfolg“.

### K3

**K3-1. Grenztests fehlen.** Keines der sieben Module prüft einen Beginn am 29. Februar (Ende 28.2.). `beispiele_ersatz_erloschen` hat keinen Karfreitagsfall. § 1367 hat keinen Test für eine Einmahnung vor dem Tod und keinen für eine nicht fällige Schuld mit Einmahnung.
Vorschlag: etwa `anspruchVerjaehrt … ⟨2024,2,29⟩ ⟨2027,3,1⟩ = .nein`, `⟨2027,3,2⟩ = .ja`.

### K4

**K4-1.** „dreißig Jahre ab Fälligkeit (RS0032209)“ (Berichtstabelle Zeile 10; `BuergschaftErloeschen.lean:65`): Der Rechtssatz nennt keinen Beginn. Die Fälligkeit als Beginn als Folgerung kennzeichnen.

**K4-2.** `UVG/Hoehe.lean:51`: Die Übergangsregel fehlt. § 37 Abs 11: „§ 22 in der Fassung des Bundesgesetzes BGBl. I Nr. 75/2009 ist auf Handlungen und Unterlassungen anzuwenden, die nach dem 31. Dezember 2009 vorgenommen worden sind.“ Am Fristsatz ändert das nichts (alt Abs 3, gleicher Wortlaut).

**K4-3.** Gleiche Satznamen, entgegen CONTRIBUTING: `hemmung_nie_sicher_verjaehrt` neu dreimal (Anweisung, Leibrente, EKEG); `verjaehrung_beispiele` neu in Anweisung und Leibrente, der Name kommt im Projekt schon mehrfach vor. Die Köpfe nennen `verjaehrung_beispiele` in Code-Schrift.

**K4-4.** `BuergschaftErloeschen.lean`, Befund zu § 1367: Die Aufzählung der Voraussetzungen lässt „Schuld verfallen“ und „keine Wechselbürgschaft“ aus.

**K4-5.** PR-Bericht, Tabelle: „rückt (RS0017550)“ gilt für Sonntag und Feiertag; für den Samstag siehe K2-1.

## 5. Weitere Stellen (nur gemeldet, nicht vollständig gesucht)

- `ORFBeitrG/Verfahren.lean:151` `verjaehrt (seit) := 3 ≤ seit` („volle Jahre seit dem Beginn“): dasselbe Muster.
- `ABGB/Erwachsenenschutz.lean:466` `abgelaufen` (`f ≤ monate`): bloßer Zeitablauf; ob volle Monate am letzten Tag schon „abgelaufen“ heißen dürfen, ist zu prüfen.
- Gegenrichtung (zu lang): `GSpG/Spielbank.lean:183` `monateSeitVerlust ≤ 36` und `MRG/Mietzins.lean:366` lassen mit vollen Monaten bis fast einen Monat nach Fristende zu.
- `EPG/Pflichten.lean:178` rechnet in Kalendertagen, verschiebt aber einen freien letzten Tag nicht. Nach weiteren solchen Stellen habe ich nicht gesucht.

## A. Übergangsrecht

- **EKEG:** § 18 Abs 1 (ab 1.1.2004) ist umgesetzt. Ein vor 2004 gewährter, später zurückgezahlter Kredit wird gerechnet; der Kopf nennt das als nicht modelliert (RS0131724).
- **UVG:** Der Satz steht seit der Stammfassung 1985 gleich (bis 2009 in Abs 3); siehe K4-2.
- **ABGB:** Vor 2000 sind die vier Tage nach dem Ende `offen`. Zu den Teilnovellen und dem Hofdekret siehe „Nicht geprüft“.

## B. Typen und Voreinstellungen

Keine neuen Voreinstellungen (`Todesfall` hat keine). Hemmung und Karfreitag ergeben `offen`. Umkehrschlüsse habe ich nicht gefunden; die unpassenden Eingaben stehen in K2-2 und K2-4.

## C. Entscheidungen im Volltext

- **3 Ob 584/85:** Präklusivfrist und Zukommen sind entschieden; Zitate stimmen.
- **2 Ob 577/92:** siehe K2-6.
- **2 Ob 602/90:** Beschränkung auf zu Unrecht gewährte Vorschüsse entschieden.
- **3 Ob 549/80:** Entschieden ist die Wechselbürgschaft samt Einordnung als Befristung; die Fortdauer nach Mahnung und das Hofdekret sind Begründung. Zitate stimmen.
- **9 ObA 298/99k:** nennt § 1367 nur als Vergleich (zu § 34 AngG).
- **4 Ob 26/26s:** Einrede der Verjährung nötig (Rz 48), stimmt.
- **RS0017550, RS0032209, RS0032352, RS0032354, RS0034139, RS0034172, RS0034241, RS0034271, RS0122093, RS0122297, RS0131724, RS0060996:** als Rechtssatz gelesen.
- „Nichts gefunden“: Stichproben (§ 1367 mit „Sonntag“; §§ 1484, 1488 mit „Samstag“; UVG mit „Präklusivfrist“ und „Samstag“) ergaben ebenfalls nichts.

## D. Antworten, Webseite, Korrekturliste

Keine Datei in `Fragen/` oder `site/` ist geändert, und keine Antwort benutzt die acht Definitionen. ABGB, EKEG und UVG haben Gesetzesseiten; die in `site/module.md` genannten Sätze der geänderten Module bestehen. `CORRECTIONS.md` erfasst alle acht Ergebnisse. Keine lokalen Pfade oder Namen von Privatpersonen im Diff gesehen.

## E. Werkzeuge

| Werkzeug | Ergebnis |
|---|---|
| `stellen.py --streng` | 0 Fehler, 0 Warnungen |
| `hinweise.py` | 0 Fehler; zu den sieben Modulen nur zwei Datumshinweise in `Leibrente.lean:170` (Beispieldaten, harmlos) |
| `zitate.py --offline` (geänderte Dateien) | 4 nicht gefunden, alle Materialien zu EKEG, am PDF bestätigt; Dateien ohne gespeicherten Text werden übersprungen |
| `zitate_gate.py` | 1575 Fehlzitate bei Bestand 1581 |
| `check_sources.sh --ohne-tests` | in Ordnung |
| `kernlogik.py` | 0 harte Verstöße, 2 Warnungen in anderen Modulen |

## Nicht geprüft

- Bau, Mutation, Gate, Link-Check der Webseite (Auftrag); die Angaben des PR dazu sind nicht bestätigt.
- Ob das Hofdekret JGS 1839/229 noch gilt (1. BRBG).
- Übergangsbestimmungen der Novellen zum ABGB (Teilnovellen).
- Die älteren Rechtsprechungsabschnitte der sieben Module, soweit der PR sie nicht berührt; 6 Ob 575/94, 8 Ob 129/08s, 1 Ob 565/81.
- Literatur zu § 1484 (Gelegenheiten nach Ablauf der dreißig Jahre).
- `stand/*.json`: nicht einzeln gegen das RIS gehalten.
