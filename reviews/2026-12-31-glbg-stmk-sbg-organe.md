# Review 31. 12. 2026: StLGBG 2023, Ausschreibung, Organe, Berichte, Schutz außerhalb des Dienstes (`glbg-stmk-sbg-organe`)

Zweitlesung: erst Gesetzestext, Fragen und Signaturen, dann die Rümpfe. Pfade unter `AustrianLawLean/StmkLGlBG/`. Die eigenen Antworten
deckten sich bei den Fragen und Grenztagen, außer bei § 47 (14 Bedienstete, Fund 6) und der Gemeindewohnung (Fund 9).
`Fragen.GleichbehandlungSteiermark` baut; die Beispiele zu 2 bis 6 und 13 sind mit `#eval` nachgerechnet.

## Funde

1. **Klasse 1.** `AusserDienst.lean:313, 344` (`gerechtfertigt`, `anspruch`). § 4 Abs 2 (1. Teil, gilt auch für § 29): mittelbare Diskriminierung
   liegt nicht vor, wenn die Vorschriften „durch ein rechtmäßiges Ziel sachlich gerechtfertigt und die Mittel … angemessen und erforderlich“ sind.
   Das fehlt: `anspruch .mittelbar musterFall musterKeine = .ja` auch für ein so gerechtfertigtes neutrales Kriterium (richtig: nein), und es gibt
   keine Eingabe dafür. § 4 Abs 3 und 4 (Anweisung, Naheverhältnis) sind nicht erwähnt. Das Prüfblatt führt §§ 4 bis 6 zu Unrecht als „nur im Dienst“.
2. **Klasse 2.** `AusserDienst.lean:41, 313, 333` (Befund, `rechtfertigung_belaestigung`). „§ 30 spricht nur von ‚Ungleichbehandlung‘“ trifft auf
   Abs 2 nicht zu: Förderungsmaßnahmen „gelten nicht als Verletzung des Diskriminierungsverbotes“, und das Verbot (§ 29 Abs 1) umfasst Belästigung.
   `gerechtfertigt .belaestigung {… foerderung := .ja}` ist `.nein`. Als Lesart ausweisen oder `.offen`; Satz und Befund sagen zu viel.
3. **Klasse 1 (Grenztag).** `AusserDienst.lean:194` (`anfechtungsEnde`). Die Klagefrist endet hart am 14. Tag: Zugang 6. 3. 2027 ergibt Samstag
   20. 3. 2027; bei Gericht rückt das Ende auf Montag 22. 3. (§ 126 Abs 2 ZPO), das Modell kennt weder Verschiebung noch offen.
4. **Klasse 1 (Grenztag).** `AusserDienst.lean:371` (`geltendRechtzeitig`). Gerichtliche Verjährung (§ 1486 ABGB) wird mit dem Rahmen des § 33
   Abs 2 AVG gerechnet. Beginn 24. 12. 2027, Klage 27. 12. 2030: Ausgabe `.offen`; der 24. 12. ist nur nach dem AVG frei, nicht nach § 903 ABGB.
5. **Klasse 1.** `Berichte.lean:277` (`inDenBericht`). Abs 11 setzt voraus, dass es „diesen Vorschlägen“ gibt; nach Abs 9 „hat sie das Recht“, sie zu
   machen. Ohne Eingabe dafür ist `inDenBericht d none = true` auch bei einem Gutachten ohne Verletzung. Außerdem: Beginn der acht Wochen (Abs 10
   nennt keinen) still auf den Gutachtentag gesetzt; hartes Ende (Gutachten 3. 1. 2027, Umsetzung Montag 1. 3.: `true`, obwohl Tag 56 ein Sonntag
   ist); kein Fassungsstichtag (vor dem 22. 7. 2026 ein anderer Bericht).
6. **Klasse 1.** `Organe.lean:336, 372` (`kontaktpersonPflicht`, `bestellweg`). § 47 Abs 1 Z 7: „Kontaktpersonen sind zu bestellen für … Gemeinden und
   Gemeindeverbände“. `kontaktpersonPflicht 14 = false` liest aus Abs 4 („mindestens fünfzehn“) ein Nein, das Abs 1 nicht trägt (offen bzw. Spannung
   der Absätze). `bestellweg false = .gemeinderat` erfasst auch Gemeindeverbände, zu denen Abs 2 bis 4 schweigen.
7. **Klasse 2.** `AusserDienst.lean:185` (`gruendeSchriftlich`). Satz 3 des § 28 Abs 4 gilt nur für Kündigungen wegen „Art. 4, 5 oder 6“, Satz 2 auch
   für Art 9. Die Unterscheidung fehlt: Bei Art 9 (flexible Arbeitsregelung) ordnet der Text keine Schriftlichkeit an, die Funktion nennt einen Schuldner.
8. **Klasse 2.** `AusserDienst.lean:24` (Geltungsbeginn). „Abs 1 nennt dieselben Vertretungen wie früher“ ist falsch: Alt waren es berufliche
   Interessenvertretungen und „Vereinigungen“ mit Interesse am Diskriminierungsverbot; neu gilt § 3 Z 6: „juristische Personen“ mit Interesse am
   Gleichbehandlungsgebot. Eine nicht rechtsfähige Vereinigung ist weggefallen.
9. **Klasse 2.** `Fragen/GleichbehandlungSteiermark.lean` (`frage_wohnung_religion`), `AusserDienst.lean:15, 261`. § 29 Abs 2 gilt „für die Vollziehung
   folgender Angelegenheiten“, § 2 Abs 2 für Benachteiligte „in Vollziehung der Gesetze“. Beides fehlt im Modell. Ob die Vermietung einer
   Gemeindewohnung (Privatrecht) darunter und in die Landeskompetenz fällt, ist nicht ausgemacht; die Antwort sagt „Ja“ mit `bereich := .ja`.
10. **Klasse 3.** `AusserDienst.lean:192` (§ 28 Abs 6). Die Sechsmonatsfrist des § 27 Abs 4 Satz 2 und die Beweislastumkehr des § 27 Abs 7 sind weder
    gerechnet noch unter „Nicht modelliert“ genannt, obwohl `@key …/p28/abs6` die Stelle als erledigt führt.
11. **Klasse 3.** Prüfblatt, „no effect“ nachgelesen (§§ 4, 24, 38): § 4 siehe Fund 1. § 38 Z 2 enthält eine Pflicht („Begutachtungsentwürfe der
    Gleichbehandlungskommission zu übermitteln“), nicht nur ein Kann. § 24: nur die 14 Tage sind gerechnet, die Wiederholungspflicht und Abs 2 nicht;
    `Foerderung.lean:40` (Befund zu Einwänden) sollte auf § 24 Abs 1 zeigen, der die Folge regelt.
12. **Klasse 3.** Konstanten und Identität mit `@key` (`gemeindeProgrammNoetig`, dabei fällt „durch Verordnung“ weg; `schriftlichArbeitsbedingungen`,
    `gruendeSchriftlich`). `wortlaut_weicht_von_richtlinie_ab` vergleicht zwei eigene Konstanten, `kein_stimmengleichstand` rührt `beschluss` nicht an,
    `anpassung_in_der_mitte` beweist nur 4·2 = 8 (Docstring: „genau eine Zwischenanpassung“).
13. **Klasse 3.** Unmögliche Eingaben liefern Ergebnisse: `kundmachung true 3 (some 11) = .darfKundgemacht`; `endeDerBestellung` mit Bestellung 2035 in
    einer 2028 begonnenen Periode gibt Ende 1. 6. 2033.
14. **Klasse 3.** `Berichte.lean:235, 217`: `datenBekanntzugeben .arbeitsprogramm = .nein` folgt nur aus dem Schweigen des § 51 Abs 5;
    `landtagsBerichtRechtzeitig 2032` antwortet, obwohl 2032 kein Jahr eines Empfehlungsberichts ist.
15. **Klasse 4.** „offenbar ein Redaktionsfehler“ (§ 28 Abs 4) ohne Materialien und ohne Seite nach AGENTS 8a; Docstring `beweisDurchdringt` sagt
    `true`, der Typ ist `Wertung`; `Organe.lean:54` ist verstümmelt; die Monatszählung bei `ruhtWegenAbwesenheit` (Monatsende) steht nicht als Annahme da;
    im Prüfblatt sind die „2 zum Bund“ eine Entscheidung (Text und Rechtssatz).

## Rechtsprechung (Gegenprobe)

Die Abfrage „L-GBG“ an VwGH/VfGH aus den gespeicherten Seiten wiederholt: vier VwGH-Treffer, VfGH keiner; 2009/12/0147 ist richtig wiedergegeben.

## Nicht geprüft

Keine RIS-Abfrage. Text der Richtlinie (EU) 2019/1158 (kein Zwischenspeicher gefunden); `Entschaedigung.lean` und `Fristen.lean` nur, soweit die
neuen Module sie nutzen; Gate-Skripte, `zitate.py`, Stand-Einträge, Mutationstest; die alte Fassung nur an den oben berührten Stellen.

## Erledigung

Neun Funde der Klassen 1 und 2, sieben davon in `AusserDienst.lean`: Das Paket war zu breit. Die §§ 28 bis 33 sind herausgenommen
(Modul, Fragen, Befund, Stand-Einträge); sie bleiben unmodelliert.

| Fund | Erledigung |
| --- | --- |
| 1, 2, 3, 4, 7, 8, 9, 10 | entfällt mit `AusserDienst.lean` |
| 5 | `inDenBericht` entfernt; § 40 Abs 11 als nicht modelliert ausgewiesen |
| 6 | `kontaktpersonPflicht` unter fünfzehn `offen`; `bestellweg` für Gemeindeverbände `none`; Lesart im Kopf |
| 11 | Befund zu Einwänden verweist auf § 24 Abs 1; § 38 Z 2 und § 24 im Kopf bzw. Prüfblatt berichtigt |
| 12 | `gemeindeProgrammFehlt` (mit Verordnungsform) statt Identität; Satz zum Gleichstand durch `abgelehnt_genau_ab_zwei` ersetzt; Rechensatz 4·2 gestrichen |
| 13 | `kundmachung` meldet `unmoeglicheEingabe`; `endeDerBestellung` `none` nach Periodenende |
| 14 | `datenBekanntzugeben` `none` für das Arbeitsprogramm; `landtagsBerichtRechtzeitig` `none` außerhalb der Berichtsjahre |
| 15 | Monatszählung und Gliederung im Kopf berichtigt; die übrigen Punkte entfallen mit `AusserDienst.lean` |

Dazu aus der Datumsprüfung: Funktionen mit Tag (`feststehendeMaengelAm`, `vorrangAm`, `befugnisseAm`, `bestellfehlerAm`) geben vor dem
22. 7. 2026 `none`; `einberufungRechtzeitig` rechnet rückwärts und lässt den freien Tag offen. Diese Änderungen hat die Zweitlesung
nicht gesehen.
