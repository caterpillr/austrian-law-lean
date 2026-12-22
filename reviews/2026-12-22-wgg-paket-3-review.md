# Review WGG Paket 3 (§§ 15g–15i, 16, 17b–19d), Stand 439f32af

## Befunde

Die mit „Probe“ markierten Antworten sind im Worktree ausgewertet (`~/scratch/mut/wgg3-review/Probe.lean`).

1. **Klasse 1, §§ 15g, 15h (`p15g/abs2/satz1`, `p15h/t1/satz2`), `VorkaufsrechtDifferenzbetrag.lean:232`, `MietzinsNachEigentumsuebertragung.lean:84/117`.** Falsch: § 39 Abs 34 und Abs 36 Satz 4 und 5 fehlen; die geltende Fassung der §§ 15g und 15h wird auf jede Übertragung angewendet, gleich wann Antrag (§ 15e) oder Angebot lag. Richtig: Tag des Antrags oder Angebots als Eingabe, vor dem Inkrafttreten der Novelle BGBl I 85/2019 `offen` (Vorgängerfassung nicht gelesen), oder die Grenze mindestens im Kopf und in der Docstring nennen; wie Abs 36 Satz 5 auf den Sofort-Weg (§§ 15, 15a) wirkt, ist als Wortlautfrage zu führen.
2. **Klasse 1, § 15i (`p15i/abs2/satz1`), `VorkaufsrechtDifferenzbetrag.lean:232`.** Falsch: § 39 Abs 38 (§ 15i idF BGBl I 88/2022 nur bei Kaufvertrag nach deren Inkrafttreten) fehlt, obwohl `abschluss` Parameter ist; Probe: Kaufvertrag 10. 3. 2015 nach § 15/15a ergibt `.leisten 3000000`. Richtig: bei früherem Abschluss `offen`/`nichtGeregelt`.
3. **Klasse 1, § 16 Abs 1 und 7 (`p16/abs1`), `Nutzflaechenschluessel.lean:112/120`.** Falsch: § 39 Abs 25 (Hausbesorger-Dienstwohnung bleibt bei der Nutzfläche außer Betracht und zählt zu den allgemeinen Teilen) und § 39 Abs 8 Z 1 (bei Verträgen über vor dem Inkrafttreten des WGG bezogene Baulichkeiten gilt die Verhältnismäßigkeit nach Nutzflächen nicht) fehlen; `anteil` antwortet für diese Fälle mit einer Zahl. Richtig: beides als Eingabe oder als genannte Grenze.
4. **Klasse 2, §§ 18, 19, 19a–19d, `EndabrechnungEinwendungen.lean`, `Jahresabrechnung.lean:204`, `AbrechnungWohnungseigentum.lean:175`.** Falsch: Übergangsregeln nirgends genannt: § 39 Abs 31 lit a und b (§§ 19a, 19c, 19d ab 1. 1. 2007; Schlussabrechnung § 19b bis 30. 6. 2007, Einwendungsfrist um sechs Monate länger, also gibt `anerkannt` dafür zu früh `ja`), Abs 8 Z 2 und 3 (Altbauten: Saldo 1978; § 22 nicht für Einwendungen gegen die Endabrechnung), Abs 26 (§ 18 Abs 5 auch für Vereinbarungen vor dem 1. 7. 2000). Richtig: in Docstrings und „Nicht modelliert“ nennen, für die Schlussabrechnung rechnen oder `offen`.
5. **Klasse 1, § 17b Abs 1 und 2 (`p17b/abs2`), `Umfinanzierung.lean:74`.** Falsch: `umfinanzierungZulaessig .fremdSonst 50000 60000 = .nein` (Probe) ohne Rücksicht darauf, ob die Um- oder Anschlussfinanzierung nach Abs 2 notwendig ist; dann ändert sich das Entgelt „entsprechend“, auch nach oben, und `entgeltAendertSich .ja` sagt das Gegenteil. Richtig: Notwendigkeit nach Abs 2 als Eingabe; das Erhöhungsverbot nur für den freiwilligen Ersatz nach Abs 1.
6. **Klasse 1, § 19a Abs 2 lit a und c (`p19a/abs2/lita`), `AbrechnungWohnungseigentum.lean:126`.** Falsch: `gliederung (.betriebskosten 7) = none` mit der Aussage, lit a sage nicht, wohin die Z 7 gehört (Test `gliederung_19a` hält das fest). § 21 Abs 1 Z 7 MRG sind „die im § 22 bestimmten Auslagen für die Verwaltung“. Richtig: `some .c`; die Spannung im Kopf streichen.
7. **Klasse 1, § 18 Abs 5 mit Abs 3 (`p18/abs5`), `EndabrechnungEinwendungen.lean:295`.** Falsch: `rueckforderung` setzt die Prüffähigkeit fest auf `.ja`; ohne prüffähige Abrechnung verneint es nach drei Jahren die Rückforderung (Probe), während `verfristet` auf denselben Tatsachen (RS0112051) keine Verfristung annimmt. Richtig: `pruefFaehig` durchreichen.
8. **Klasse 2, § 18 Abs 5, ebenda.** Falsch: ohne unwirksame Vereinbarung liefert die Funktion `.nein` (Probe), die Docstring sagt „außerhalb sagt Abs 5 nichts“. Richtig: `offen`.
9. **Klasse 2, § 18 Abs 3 Satz 1 und 2 (`p18/abs3/satz2`), `EndabrechnungEinwendungen.lean:162`.** Falsch: gefördert ohne bekanntgegebene Förderabrechnung ergibt immer `offen`, auch für eine ein Jahr nach Bezug gelegte Endabrechnung (Probe); die Frist kann sich nur verlängern, der Test `endabrechnung_frist` hält `offen` sogar innerhalb der Grundfrist fest. Richtig: `ja` bis zum Ende der fünf Jahre, erst danach `offen`.
10. **Klasse 2, § 16 Abs 5 (RS0132142), `Nutzflaechenschluessel.lean:337`.** Falsch: `liftkostenbefreiung` ist bei jeder wirksamen Vereinbarung `true`, auch wenn sie nur etwas anderes regelt (etwa den Wasserschlüssel). Richtig: Eingabe, ob die Vereinbarung die Befreiung vorsieht.
11. **Klasse 2, § 15g/15i Abs 1 Satz 2 und 3 (`p15g/abs1/satz2`), `VorkaufsrechtDifferenzbetrag.lean:126`.** Falsch: `loeschungZulaessig` sagt binnen fünfzehn Jahren ohne Zustimmung `nein`, auch nach geleistetem Differenzbetrag, wo `erloschen` das Recht als erloschen führt. Richtig: `differenzbetragGeleistet` als Eingabe, dann nicht `nein`.
12. **Klasse 2, § 19a Abs 4 Satz 2 (`p19a/abs4/satz2`), `AbrechnungWohnungseigentum.lean:158`.** Falsch: ohne Mehrheit der Bauvereinigung liefert `abs37Abs4Anwendbar` `false`; der Satz ordnet nur für die Zeit der Mehrheit an und schließt § 37 Abs 4 WEG sonst nicht aus. Richtig: `Wertung` mit `offen`.
13. **Klasse 4, § 16, `Nutzflaechenschluessel.lean:73`.** Falsch: „Abweichung nur durch Vereinbarung aller oder durch Gericht für den Nutzwertschlüssel“; Abs 7 erlaubt die Verbrauchsaufteilung mit zwei Dritteln, Abs 6 Satz 2 ordnet Nutzungsmöglichkeiten von Gesetzes wegen an, und `Weg` bildet diese Fälle nicht ab (`.sonstiger` = unwirksam). Richtig: den Befund und die Docstring von `abweichungWirksam` auf Abs 5 beschränken.
14. **Klasse 4, § 18 Abs 3, `EndabrechnungEinwendungen.lean:316`.** Falsch: „enden am 1. 4. 2029 (Sonntag, also 2. 4.)“; der 2. 4. 2029 ist Ostermontag, der Satz selbst rechnet bis 3. 4. Richtig: „also 3. 4.“.
15. **Klasse 4, Kopf und Paketbericht veraltet, `EndabrechnungEinwendungen.lean:70`, `reviews/2026-12-22-wgg-paket-3.md:63`.** Falsch: Kopf nennt 105/85/78/7 und ein überlebendes „Eklatanz-Merkmal“ (Nachrechnung: 103/83/77/6); der Bericht sagt, `WohnungseigentumPreis.offenkundigUnangemessen` antworte ohne Lesart `offen` und anders als Paket 3, was nach dem Einmengen von wgg-2 nicht mehr stimmt. Richtig: Zahlen und Abschnitt nachziehen.
16. **Klasse 4, bestehende Module veraltet: `Finanzierungsbeitrag.lean:97`, `Eigentum.lean:142`, `WohnungseigentumPreis.lean:40`.** Falsch: §§ 17b/17c, das Vorkaufsrecht nach §§ 15g ff und § 18 gelten dort als nicht modelliert. Richtig: auf die neuen Module verweisen.

## Zusatzfragen

1. **Übergangsrecht:** Einschlägig sind § 39 Abs 8 Z 1–3 (§§ 16, 19, Einwendungen zur Endabrechnung), Abs 25 (§ 16), Abs 26 (§ 18 Abs 5), Abs 31 (§§ 19a–19d), Abs 34 und 36 Satz 4 (§ 15g), Abs 36 Satz 5 (§ 15h), Abs 38 (§ 15i). Abs 37 betrifft §§ 15c, 15e, 15f, nicht dieses Paket. § 40 (Aufhebung alter Vorschriften) schränkt nichts ein. Kein Modul des Pakets nennt eine dieser Regeln (Befunde 1–4).
2. **§§ 15g, 15i, 15h:** Fünfzehn Jahre, Ausnahmen, Bezugszeitpunkte, Vorrang des Gerichtswerts und Befristungsabschlag stimmen mit dem Wortlaut; Befunde 1, 2, 11. Den Schuldner („Eigentümer“) führt nur die Docstring.
3. **§ 16:** 5 vH: der Wortlaut sagt nicht relativ oder absolut; relativ ist als Lesart gekennzeichnet. Zwei Drittel und 20 vH stimmen; die Brücken zu MRG § 17 tragen, § 16 Abs 2 Satz 4/5 ist zu Recht eigens gerechnet. Befunde 3, 10, 13.
4. **§§ 17b, 17c:** Befund 5. § 17a Abs 3 (Verwendung der Beträge nach § 14 Abs 7 Z 1) ist eine Ermächtigung; die Begründung für das Nichtrechnen ist vertretbar. `Finanzierungsbeitrag.umfinanzierungFaellig` (§ 17a Abs 2) widerspricht nicht; Befund 16.
5. **§ 18:** Der Investitionsabzug vom ortsüblichen Preis passt zu RS0131042, die Verpflichtungen auf der Fixpreisseite zu Abs 3b; der Abzug wirkt auch beim § 15a-Fall, wo er praktisch nicht vorkommen wird. Abs 4 passt zu § 16 Abs 8 Satz 2 und 3 MRG. Befunde 7–9, 14.
6. **§§ 19–19d:** Termine, Belegeinsicht und sechs Monate sind mit `Regel.zivilrecht` bzw. `endeZpoOderZivil` gerechnet. Befunde 4, 6, 12.
7. **Häufige Fehler:** `nein` statt offen (8, 12), offen statt bestimmt (9), ohne eigene Voraussetzung (10, 11), zwei Funktionen verschieden (5, 7, 11), veraltete Module (16).

## Werkzeuge

* **stellen** (`--streng`): 39/39 Absätze, 98/98 Sätze, 0 Fehler, 0 Warnungen. Beide `@nicht-modelliert` (ÖNORM-Ermächtigungen) tragen.
* **hinweise:** 0 Fehler, 0 Hinweise; 24 Rechtssatz-Zitate geprüft.
* **mutiere** (nur `EndabrechnungEinwendungen`, `-j 2`): 103 Mutanten, 83 gültig, 77 getötet, 6 überlebt, 20 ungültig. Überlebt: `maxVerlaengerungen` ±1, zwei in `verfristet`, zwei in `fruehererFristbeginn`; im Kopf als gleichwertig behandelt. `abschriften_auf_kosten` ohne brechenden Mutanten (Brückensatz, im Bericht genannt). Übrige Module: Bericht und Köpfe gelesen, keine unbehandelte Zeile genannt.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 15g | Befunde 1, 11 |
| 15h | Befund 1 |
| 15i | Befunde 2, 11 |
| 16 | Befunde 3, 10, 13 |
| 17b | Befund 5 |
| 17c | in Ordnung |
| 18 | Befunde 4, 7, 8, 9, 14 |
| 19 | Befund 4, sonst in Ordnung |
| 19a | Befunde 4, 6, 12 |
| 19b, 19c, 19d | Befund 4, sonst in Ordnung |

## Eigene Mutanten

Keine. Statt dessen acht Auswertungen der verdächtigen Fälle (Probe), Ergebnisse in den Befunden.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Mutationsläufe der übrigen sechs Module; die JSON-Berichte des Paket-Agenten; `zitate`, Hashes, Gate, Webseite; Volltexte der Entscheidungen (nur Rechtssätze aus dem Zwischenspeicher); VwGH/VfGH; die Vorgängerfassungen der §§ 15g–15i.

## Behebung

Alle 16 Befunde tragen am Normtext; je Befund eine Zeile.

1. §§ 15g, 15h: Tag des Antrags oder Angebots ist Eingabe. § 15g: ab 1. 1. 2016 zehn Jahre (Vorfassung `NOR40177556` gelesen, sonst wortgleich), ab 1. 8. 2019 fünfzehn; davor nichts. § 15h: nachträglich ab 1. 8. 2019, sofort übertragen erst ab 1. 7. 2022 festgestellt (Wortlautfrage im Kopf).
2. § 15i: nur bei Kaufvertrag ab 1. 7. 2022 (§ 39 Abs 38); davor gab es keinen § 15i.
3. § 16: `anteil` mit `altbau` (Abs 8 Z 1), `Gegenstand.hausbesorgerwohnung` und `hausbesorgerwohnungAllgemein` (Abs 25 Satz 1 und 2).
4. §§ 18–19d: Abs 31 lit b (zwölf statt sechs Monate, `Ereignisse.schlussabrechnungNach39Abs31`) und lit a (Frist 30. 6. 2007, `schlussabrechnungAbs31Ende`) gerechnet; Abs 8 Z 2 und 3, Abs 26 und die Anwendung der §§ 19a, 19c, 19d erst ab 2007 zitiert und als nicht gerechnet genannt.
5. § 17b: `umfinanzierungZulaessig` nimmt die Notwendigkeit nach Abs 2; das Erhöhungsverbot gilt nur beim freiwilligen Ersatz (`teurer_nur_bei_notwendigkeit`).
6. § 19a: Z 7 des § 21 Abs 1 MRG (Verwaltungsauslagen) gehört zu lit c.
7. § 18 Abs 5: `rueckforderung` reicht die Prüffähigkeit durch (`verfristet_schliesst_rueckforderung_aus`).
8. § 18 Abs 5: ohne unwirksame Vereinbarung `offen`.
9. § 18 Abs 3: ohne Förderabrechnung bis zum Ende der fünf Jahre `ja`, danach `offen`.
10. § 16: `liftkostenbefreiung` mit Eingabe, ob die Vereinbarung die Befreiung vorsieht.
11. §§ 15g, 15i: `loeschungZulaessig` nimmt den geleisteten Differenzbetrag (`loeschung_nein_nicht_erloschen`).
12. § 19a Abs 4: `abs37Abs4Anwendbar` ist `Wertung`, sonst `offen`.
13. § 16: Befund und Docstring auf Abs 5 beschränkt.
14. Docstring: 3. April.
15. Modulköpfe und Paketbericht nachgezogen.
16. Verweise in `Finanzierungsbeitrag`, `Eigentum`, `WohnungseigentumPreis`.

Zusätzlich: `Eigentum.evbAnrechnung` antwortete für jeden Antrag; § 39 Abs 34 beschränkt die 60 vH auf Anträge ab 1. 1. 2016 (CORRECTIONS.md). Abs 36 Satz 3 (anhängige Verfahren) ändert das nicht.
