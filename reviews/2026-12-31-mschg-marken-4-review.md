# Review MarkSchG Paket 4 (§§ 62 bis 83), Merge-Commit d4f8e6230

**Befunde: K1: 4 · K2: 10 · K3: 5 · K4: 7.**
Vor dem PR beheben: K1-1 bis K1-4, K2-1 bis K2-8, K4-1, K4-2. Nichts gebaut. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

**K1-1 § 66 Abs 2 Satz 2 an der falschen Stelle.** `MarkSchG/Kollektivmarken.lean`, `satzungsLoeschungNach33` und `kollektivLoeschung`.
„Im Übrigen gilt § 33 auch für jede im Register angemerkte Satzung sinngemäß. Jedoch wird die Verbandsmarke nicht gelöscht, wenn der Löschungsantrag auf die Satzung gestützt ist und der Verband die Satzung so ändert, dass der Löschungsgrund nicht mehr besteht.“
a) `satzungsLoeschungNach33 .ja = .besteht` kennt die Heilung nicht, also genau den Fall, für den Satz 2 steht.
b) `kollektivLoeschung` wendet die Heilung auf alle drei Gründe des Abs 1 an: `.keineMassnahmen .ja`, `true`, `.ja` ergibt `ausgeschlossen`, ebenso `.inhaberUngeeignet` (ein Verband, den es nicht mehr gibt, „ändert“ nichts). RL (EU) 2015/2436 gewährt die Heilung beim satzungswidrig eingetragenen Zeichen (Art 36) und bei der unzulässigen Satzungsänderung (Art 35 lit c), nicht bei fehlenden Maßnahmen oder irreführender Benutzung (Art 35 lit a, b). Falsche Entwarnung. Gleiches für § 66a.
Vorschlag: Heilung in `satzungsLoeschungNach33`; bei Abs 1 streichen oder höchstens `offen`.

**K1-2 § 77f Abs 2 wird nicht gerechnet, Ergebnis widerspricht `Loeschung`.** `MarkSchG/Uebergang.lean`, `loeschungsFassung1999`, `loeschungsFassung2019`.
§ 77f Abs 2: gegen eine vorher registrierte Marke „nur auf § 33 in Verbindung mit §§ 1 oder 4“. `loeschungsFassung1999 ⟨2026,…⟩ ⟨1990,…⟩ .paragraf7 = .neu` (stützbar), ebenso `.paragraf66`; für Marken von 1999 bis 2018 auch `.paragraf3`, `.paragraf60` = `.neu`. `loeschungsFassung2019` nimmt weder Registrierungstag noch Stütze, trägt aber `@key p77f/abs2`. Der Kopf von `MarkSchG/Loeschung.lean` sagt das Gegenteil (nur §§ 1 und 4).
Vorschlag: eine Funktion mit Antragstag, Registrierungstag, Stütze; §§ 75, 77e Abs 3, 77f Abs 2 zusammen; § 7 dann nicht stützbar, § 66 (Verhältnis zu § 77e Abs 3) höchstens `offen`.

**K1-3 Geld bei Privathandlung.** `Herkunftsschutz.lean`, `herkunftGeld`. § 68f Abs 2 knüpft an „eine der im Abs. 1 genannten Handlungen“, Abs 1: „Wer im geschäftlichen Verkehr Handlungen vornimmt …“. Die Funktion hat keine Eingabe dafür; `.ja .ja .leicht` ergibt `besteht` auch für rein private Handlungen, während `herkunftUnterlassung` dort `nichtAusDieser` sagt. Vorschlag: `imGeschaeftlichenVerkehr` ergänzen (und in `marke_herkunft_geld_nur_mit_verschulden`).

**K1-4 Winkelschreiberei: Ausnahme auf alle Ziffern ausgedehnt.** `Vertreter.lean`, `winkelschreiberei`. § 71 Abs 2: „Die **Vertretung** einer juristischen Person durch Angestellte einer anderen, mit ihr wirtschaftlich verbundenen juristischen Person gilt nicht als Winkelschreiberei.“ Das Modell nimmt auch Auskünfte, Verfassen von Schriftstücken und Anbieten aus (`.anbieten .ja = .nein`, mit Beispiel). Falsche Entwarnung bei Strafbarkeit. Vorschlag: `.ja`-Ausnahme nur für `vertretenImInland`, sonst `offen`.

## K2

**K2-1 Wein und Spirituosen: Zivil- und Strafrecht antworten verschieden.** `herkunftStrafbar` gibt für `.anderes` `offen`, weil die alte Verordnung sie nicht erfasste; `herkunftUnterlassung`, `herkunftGeld` und Inhaberhaftung kennen keine Erzeugnisart und sagen `besteht`, obwohl § 68f ausdrücklich auf Art 12 Abs 1 und Art 13 der VO 1151/2012 verweist. Vorschlag: gleiche Eingabe im Zivilrecht.

**K2-2 Verlängerte Frist ohne Wochenende.** `Umwandlung.lean`, `umwandlungUnionsmarke`: mit `verlaengertBis` nur `erledigt ≤ ende`. Ende Samstag, erledigt Montag ergibt „zurückzuweisen“; die unverlängerte Frist verschiebt dagegen. Vorschlag: auch hier `monatsfristEnde ende`.

**K2-3 Rekursfrist anders als in `Verfahren`.** `rekurs` verlangt Einlangen (§ 68a Abs 1 Satz 3 gilt nur für den Einspruch) und lässt den Karfreitag offen; `Verfahren.rechtsmittelRechtzeitig` stellt auf das Einbringen ab und verschiebt am Karfreitag (§ 126 Abs 2 ZPO). Eine rechtzeitig abgesandte Eingabe kann so `nein` erhalten. Vorschlag: dieselbe Rechnung wie in `Verfahren` oder bei Postlauf `offen`.

**K2-4 `ja`/`nein` aus notwendiger Bedingung bei § 70a.** `teilungsgesuchZurueckzuweisen … = .nein`, wenn Bezeichnung, Liste und Fristablauf stimmen. Abs 1 Satz 2 verlangt „Im Übrigen … § 23a sinngemäß“ (nicht gerechnet). Vorschlag: `offen` oder weitere Eingabe.

**K2-5 Fristenzeile § 68b verschweigt den Kreis.** `site/beitraege/fristen/MarkSchG.md`. Art 17 Abs 2 der VO (EU) 2024/1143 gibt den Weg über den Mitgliedstaat nur Personen, die in einem **anderen** Mitgliedstaat als dem antragstellenden niedergelassen sind. Gegen österreichische Anträge gibt es aus Österreich keinen zweiten Einspruch. Die Zeile liest sich wie eine zweite Chance. Vorschlag: „nur gegen Anträge aus anderen Staaten“.

**K2-6 Frage zur Satzung unvollständig.** `frage_vereinsmarke_satzung` fragt nach „Name, Sitz, Zweck und dem Kreis“; die Antwort „es fehlen die Bedingungen … und die Rechte und Pflichten“ übergeht die **Vertretung** (§ 63 Abs 1 Z 2 „Zweck und Vertretung“). Außerdem „Kreis der zur Benutzung Berechtigten“, nicht „Mitglieder“.

**K2-7 Einspruchsgebühr fehlt.** § 26 Abs 4 PAG: „Für den Einspruch gemäß § 68a Markenschutzgesetz 1970 ist eine Gebühr von 150 Euro zu zahlen.“ Weder Fristenzeile, Frage noch Modulkopf nennen sie (die Widerspruchszeile nennt die Gebühr). Folge der Nichtzahlung nicht geprüft.

**K2-8 Geltungsangabe zum Unionsrecht falsch verkürzt.** Kopf `Herkunftsverfahren`: „Vor dem 13. Mai 2024 … die alten Vorschriften (Art 90 Abs 1)“. Art 90 Abs 2: bei Veröffentlichung im Amtsblatt nach dem 13. Mai 2024 gelten Art 17, 19, 20, 21 trotzdem. Art 97: Art 10 Abs 4 und 5 (auf die die Spannung „Einspruchsberechtigte“ baut) gelten erst ab 1. Jänner 2025 (bis dahin Art 91 lit c).

**K2-9 `@key` an bloßem Datumshelfer.** `monatsbeginnNach` trägt zwölf Schlüssel (§ 81 Abs 6 Sätze 1 bis 4, § 81b Abs 1, 3 bis 5, § 81c Abs 3). Die Funktion rechnet weder, welche Bestimmungen in Kraft oder außer Kraft treten, noch eine Kundmachung. Vorschlag: nicht modelliert mit Grund, oder Funktion je Bestimmung.

**K2-10 `fuenfjahresfristBeginnAlt` vermengt §§ 74 und 77 Abs 2.** § 74 (§ 32 Abs 2) spricht nur von registrierten Marken, § 77 Abs 2 auch vom Benutzer eines Kennzeichens. Mit dem Benutzungstag liefert die Funktion auch für § 32 Abs 2 den 23. Juli 1999. Vorschlag: Eingabe, welche Frist.

## K3

**K3-1** Rekurs nach § 68a Abs 7 fehlt auf „Fristen“ (zwei Monate ab elektronischer Veröffentlichung); er ist für Nachbarbetriebe so wichtig wie der Einspruch.
**K3-2** Gebühren nicht gerechnet oder genannt: Antrag 580 Euro, weitere 200 (§ 26 Abs 1, 2 PAG), mündliche Verhandlung 210 (§ 28 Abs 1 Z 1; `verhandlungAnzuberaumen` sagt `ja` ohne sie), Umschreibung einer Verbandsmarke 355 (§ 28 Abs 1 Z 5; gehört zu § 65).
**K3-3** Verordnung nach § 68 Abs 2: Titelsuche im RIS („Patentamtsverordnung“, „Publikationsverordnung“) ergab keinen eindeutigen Treffer; weiter ungeklärt, im Kopf so lassen. Zu § 68a Abs 5 Satz 2: eine Abweisung wird nicht elektronisch veröffentlicht, der Fristbeginn des Rekurses dafür ist im Modell nicht behandelt.
**K3-4** `aenderungsantragMoeglich`: Besteht eine andere anerkannte Vereinigung, sagt Art 24 Abs 1 „nur diese“; `offen` ist zu vorsichtig (oder Grund nennen).
**K3-5** RL Art 34 Abs 1 mit Art 25 Abs 3 und 4: Verhältnis zu § 67 (Beitritt zur Klage des Verbands auf eigenen Schadenersatz) nicht erwähnt.

## K4

**K4-1** Kopf `Kollektivmarken`, OGH 4 Ob 237/17g: Das Gericht sagt, die Individualmarke erfülle allenfalls die Voraussetzungen einer Verbandsmarke, „wobei allerdings eine Umschreibung nicht in Betracht kommt“, also keine Umwandlung der Individual- in eine Verbandsmarke. Das Modul macht daraus die Umschreibung „einer Verbandsmarke mit geografischer Herkunft“ und bindet § 62 Abs 4 und § 65 daran.
**K4-2** `frage_herkunft_einspruch`: „Kann ich …? Ja“ ohne Voraussetzung des berechtigten Interesses (Art 10 Abs 4) und ohne die 150 Euro.
**K4-3** Befunde-Punkt: „schuldet weder Schadenersatz noch ein angemessenes Entgelt“ auf „nach dem Markenschutzgesetz“ beziehen; andere Grundlagen (etwa § 1041 ABGB) sind nicht geprüft.
**K4-4** `frage_nach_art_von`: Strafverfolgung nur auf Verlangen eines Berechtigten (§ 68i Abs 1) fehlt; dass eine spezifikationsgemäße Ware den Namen führen darf, steht nur als „Ausnahme“.
**K4-5** Kopf `Kollektivmarken`: „§§ 63 bis 67 gelten in dieser Fassung“, § 64 liegt aber als NOR40209588 (seit 14. Jänner 2019) vor.
**K4-6** `satzungBeigefuegt`: § 65 verlangt eine Satzung „gemäß § 63“; im Docstring sagen, dass eine unvollständige nicht genügt.
**K4-7** Autorenbericht: „CORRECTIONS.md: nichts … keine Abweichung“ prüft nur Daten; zum Widerspruch K1-2 siehe oben.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| verbandsanmeldungMoeglich | § 62 Abs 1, 2 | stimmt |
| herkunftsangabeHindert, herkunftsmarkeUntersagen | § 62 Abs 4 | stimmt |
| Verbandssatzung / Gewaehrsatzung.vollstaendig | § 63 Abs 1, 2; § 63a Abs 3 | stimmt |
| gewaehrleistungAnmeldungMoeglich | § 63a Abs 1, 2 | stimmt |
| satzungsaenderungWirksam, satzungsAbweisung, benutzungDurchBerechtigte | §§ 63, 63a, 66 Abs 3 | stimmt |
| umschreibungSperre | § 65 | stimmt (K4-6) |
| kollektivLoeschung, satzungsLoeschungNach33 | §§ 66, 66a | K1-1 |
| verfahrenEinstellen | § 117 PatG | stimmt |
| mitgliedsKlageSperre, verbandVerlangtEntschaedigung | § 67 | stimmt |
| antragZurueckgewiesen, antragGiltZurueckgezogen, entscheidung, akteneinsichtZuGewaehren | §§ 68 bis 68e | stimmt |
| nationalerEinspruch, unionsEinspruch | §§ 68a Abs 1, 68b | Frist stimmt; K2-5, K2-7 |
| rekurs | § 68a Abs 7 | K2-3 |
| traegervereinigung, aenderungsantragMoeglich | § 15 EU-QuaDG, § 68c Abs 2 | stimmt (K3-4) |
| herkunftUnterlassung, -Beseitigung, -Inhaber… | § 68f Abs 1, 3, 4 | stimmt (K2-1) |
| herkunftGeld | § 68f Abs 2 | K1-3 |
| herkunftGefahrenvoraussetzung | § 68g Abs 1 | stimmt |
| herkunftStrafbar, -Hoechststrafe, -Leiter, -Verfolgung, -Gericht | §§ 68h bis 68j, 77c Abs 3 | stimmt |
| zeitrangNichtigkeit, pruefung…, unionsmarkenGericht, umwandlungZurueckzuweisen | §§ 69a, 69c, 69d, 70 | stimmt |
| umwandlungUnionsmarke | § 69b | K2-2 |
| teilungsgesuchZurueckzuweisen | § 70a | K2-4 |
| z9Anzuwenden, benutzungAltesRecht, altesRecht2004, widerspruchNach77b, beschwerdeAltesRecht, alteEinspruchsfrist68a, antrag23AltesRecht, recherche21AltesRecht, abschnitt3Fassung | §§ 73, 76, 77 bis 77e, 77g | stimmt |
| loeschungsFassung1999/2019, fuenfjahresfristBeginnAlt | §§ 75, 77f, 74 | K1-2, K2-10 |
| winkelschreiberei | § 71 | K1-4 |

## In Ordnung

Verweise auf die VO (EU) 2024/1143 (Art 94, 95, Anhang IV; 26, 36, 17, 24) passen. `offen` für Wein und Spirituosen im Strafrecht ist vertretbar. Fristbeginn und Wochenende bei den Einsprüchen folgen `Widerspruch`. `stand/`: nur Ergänzungen. Die RIS-Geltungstage (1. 9. 2017, 14. 1. und 1. 2. 2019, 20. 5. 2023, 1. 7. 2005, 1. 1. 2002) passen zu den Modulen. Fragen zu Klage, Gebühr und „für andere verfassen“ sind gedeckt. Die Zweifel des Autors zu § 66 ohne Antrag, § 69d und § 77e Abs 2 sind vertretbar.

Fehlende Fragen (Vorschlag): Rekurs gegen die Herkunftsentscheidung; darf ich ein Gütezeichen als Gewährleistungsmarke anmelden, wenn ich selbst solche Waren liefere (nein).

Werkzeuge: `stellen.py --streng` (7 Dateien) 0 Fehler; `hinweise.py` 0; `zitate.py --offline` OK; `vorpruefung.py` 2 Hinweise (uebersicht, begründet); `kernlogik.py` 0 harte Verstöße.

## Nicht geprüft

Bau, Mutation, Gate. VO (EU) 2017/1001 (Art 39, 40, 139 bis 141) und Madrider Protokoll. BGBl-Kundmachungstage der Novellen einzeln (nur RIS-Geltungstage). §§ 53, 55a, 56 MSchG und PatG §§ 119, 149, 151, 154 nicht neu gelesen. Volltexte 4 Ob 168/20i, 181/17x, 42/06i, 321/77 und 17 Ob 22/07w; eigene Judikatursuche nur eine Abfrage (§ 68a: 0). RL Art 27 bis 33.
