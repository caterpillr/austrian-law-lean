# Review PR #1304: FinStrG Paket 3 (§§ 33 bis 52), zweiter Leser

Review der ersten Fassung des Pakets. Was daraus wurde, steht am Ende unter „Erledigung“.

Geprüft: `git diff bb315e82...42d5bee1`. Der PR-Kopf ist inzwischen `c6609f1e` (Merge von main); in `FinStrG/`, `Fragen/FinanzstrafrechtDelikte.lean` und `Grundlagen/` ändert dieser Merge nur eine Zeile in `Strafarten.lean` (nicht Teil des Pakets, nicht geprüft). Nichts gebaut, nichts geändert.

**Ergebnis: K1: 4, K2: 8, K3: 4, K4: 7.** Vor dem Merge sollten die K1 und K2 behoben werden.

Alle Pfade ohne Präfix liegen unter `AustrianLawLean/`.

## K1: falsches Rechtsergebnis

### K1.1 Erfundene Vorsteuer vor dem 15. Dezember 2012
`FinStrG/Qualifikation.lean:91-96` (`abgabenbetrug`, `.vorsteuerOhneLeistung`).
§ 39 Abs 2 in der Fassung 2011 bis 14. 12. 2012 (`NOR40123224`): „… Vorsteuerbeträge geltend macht, denen keine Lieferungen oder sonstigen Leistungen zugrunde liegen, **um dadurch eine ungerechtfertigte Abgabengutschrift zu erlangen**.“ Seit 15. 12. 2012 (`NOR40143683`): „um dadurch eine Abgabenverkürzung zu bewirken“.
Das Modell liefert seit 1. 1. 2011 `true`, auch wenn die Vorsteuer nur die Zahllast drücken sollte. Damals war das nach dem Wortlaut kein Abgabenbetrug.
Vorschlag: vor dem 15. 12. 2012 das Absichtsmerkmal als Eingabe verlangen oder `.offen`/`false` je nach Ziel (Gutschrift), mit Grenztag im Theorem.

### K1.2 „Bis 500 000 Euro drohten früher drei, seit 2019 vier Jahre“ gilt nicht für Schmuggel und Hehlerei
`FinStrG/FruehereStrafen.lean:24` (Befund), auch `:81`.
§ 38 Abs 1 alter Fassung galt für Hinterziehung, Schmuggel, Hinterziehung von Eingangsabgaben und Abgabenhehlerei. Heute: § 35 Abs 4 und § 37 Abs 2: „bis zu zwei Jahren, übersteigt der strafbestimmende Wertbetrag 100 000 Euro, … bis zu vier Jahren“. Für gewerbsmäßigen Schmuggel und Hehlerei bis 100 000 Euro ist das **neue** Recht milder (zwei statt drei Jahre). Das Modul selbst liefert das (`schmuggelMonate`), der Befund sagt das Gegenteil.
Zusätzlich `:81`: „Befund (OGH RS0132910): … bis 500 000 Euro … milder …, **darüber das neue (vier statt fünf)**“. RS0132910 sagt nur etwas zu Werten bis 500 000 Euro. Der zweite Halbsatz ist eigene Folgerung und darf nicht dem OGH zugeschrieben werden.
Vorschlag: Befund auf die Hinterziehung nach § 33 beschränken, Schmuggel und Hehlerei gesondert nennen (mit Theorem), Zuschreibung trennen.

### K1.3 Antwort „keine Steuererklärung abgegeben“ verschweigt den Versuch
`Fragen/FinanzstrafrechtDelikte.lean:63-64`. Frage: „… auch wenn das Finanzamt die Steuer richtig geschätzt hat?“ Antwort: Ordnungswidrigkeit bis 5 000 Euro; Hinterziehung nur, wenn die Steuer zu niedrig ausgefallen ist.
OGH RS0052748, Beisätze: Wer durch Nichtabgabe der Besteuerung entgehen will, verantwortet **versuchte Hinterziehung**, auch wenn später richtig festgesetzt wird; der Versuch ist auch bei Schätzung nicht absolut untauglich (bloße Nichtabgabe muss aber noch kein Versuch sein). § 13 FinStrG: Strafdrohung wie für die Vollendung.
Der Laie erfährt also 5 000 Euro, möglich ist das Zweifache des Betrags. Auch `FinStrG/Ordnungswidrigkeiten.lean:29` („ebenso, solange keine Abgabe verkürzt ist“) lässt den Versuch weg.
Vorschlag: Antwort um „Wollten Sie so der Steuer entgehen, kann es versuchte Hinterziehung sein, auch bei richtiger Schätzung“ ergänzen, Zitat mit Beisatz vervollständigen.

### K1.4 Antwort „Umsatzsteuer zu spät bezahlt“ verschweigt die Hinterziehung nach § 33 Abs 2 lit a
`Fragen/FinanzstrafrechtDelikte.lean:46-48`: „Tun Sie das nicht und zahlen Sie wissentlich zu spät, droht eine Geldstrafe bis zur Hälfte des Betrags.“
§ 33 Abs 2 lit a: „unter Verletzung der Verpflichtung zur Abgabe von … Voranmeldungen eine Verkürzung von Umsatzsteuer … bewirkt und dies nicht nur für möglich, sondern für gewiß hält“; Strafe bis zum Zweifachen (Abs 5). Wer weder bezahlt noch die vorgeschriebene Voranmeldung abgibt und das weiß, fällt darunter, § 49 tritt zurück (VwGH 2002/13/0222, im Paket selbst zitiert).
Außerdem verlangt § 49 Abs 1 nur „vorsätzlich“, nicht „wissentlich“.
Vorschlag: „Geben Sie auch die vorgeschriebene Voranmeldung wissentlich nicht ab, kann es Hinterziehung sein, mit bis zum Doppelten.“ „wissentlich“ durch „absichtlich oder in Kauf nehmend“ ersetzen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 19. Lebensjahr beim Rückfall anders gezählt als im Rest des FinStrG
`FinStrG/Qualifikation.lean:254-256`: `vollendetAmAnfang` (§ 903 ABGB), Rückfall schon am 19. Geburtstag.
`FinStrG/Schuld.lean:40` zählt für das FinStrG nach OGH RS0103987 (Ablauf des Geburtstags), als benannte Lesart, „auch beim 18. Geburtstag“. Zwei Module desselben Gesetzes geben gegensätzliche Zählungen; hier wird die für den Täter strengere ohne Gegenlesart fest verdrahtet (§§ 41 und 47).
Vorschlag: wie `Schuld` zählen (`vollendetNachAblauf`), oder Ergebnis am Geburtstag `.offen`; die Auslegung im PR-Text anpassen.

### K2.2 § 40: die behauptete Gegenlesart besteht nicht
`FinStrG/Qualifikation.lean:42` und `:220`, ebenso `reviews/2026-12-23-finstrg-paket-3.md:58` und PR-Text.
Behauptet: Die Zehn-Millionen-Schwelle stehe „grammatikalisch am Ende von lit c“, der Satzbau lasse auch „nur zu lit c“ zu.
Im Gesetz ist „und der Einnahmenausfall … insgesamt mindestens zehn Millionen Euro beträgt.“ ein **eigener Schlussteil** von Abs 1 (RIS führt ihn als „§ 40 Abs 1 Schlussteil“; BGBl I 62/2019 setzt ihn auf der Ebene des Einleitungssatzes, nach lit c). Die Erläuterungen (AB 644 XXVI. GP) knüpfen den Tatbestand insgesamt an 10 Millionen Gesamtschaden und verweisen auf Art 2 Abs 2 der RL (EU) 2017/1371.
Das Ergebnis des Modells ist richtig, die Begründung nicht.
Vorschlag: Lesart streichen, Schlussteil und Materialien zitieren.

### K2.3 § 35 ab 2027: Vollendungsregel für die Einfuhrumsatzsteuer fehlt
`FinStrG/Eingangsabgaben.lean:96` und `:37`.
§ 35 Abs 2 ab 1. 1. 2027 (`NOR40279948`): „Die unrechtmäßige Inanspruchnahme des § 26 Abs. 3 Z 2 des Umsatzsteuergesetzes 1994 **gilt als bewirkt, wenn dem Zollschuldner der festgesetzte Eingangsabgabenbetrag mitgeteilt wird**.“
Der Satz ist weder zitiert noch modelliert; `zollvergehen` liefert `.hinterziehung` ohne Mitteilung, das Feld sagt nur „zu Unrecht in Anspruch genommen“. Der Befund „Ab 2027 genügt …, auch wenn keine Verkürzung bewirkt ist“ ist unvollständig. Die RV nennt die Ergänzung eine Klarstellung; das gehört auch zum `.keines` für 2026.
Vorschlag: Satz zitieren, Mitteilung als Eingabe (sonst Versuch), Befund ergänzen.

### K2.4 § 35 Abs 5 seit 20. Juli 2024: `none` ohne Materialien und Gegenlesart
`FinStrG/Eingangsabgaben.lean:184`, `:38`.
Text: „In den Fällen des Abs. 1 gelten die Eingangsabgaben für Zwecke der Berechnung des strafbestimmenden Wertbetrages jedenfalls als im Inland entstanden.“ Satz 1 regelt die **Höhe** (Bescheid des anderen Staates), Satz 2 das **Entstehen**. Die RV 2598 XXVII (BGBl I 107/2024) begründet Satz 2 damit, Zweifel am Entstehen der Einfuhrumsatz- und Verbrauchsteuer im Inland auszuräumen (EuGH C-230/08, BFG RV/1200008/2021); zum ausländischen Bescheid sagt sie nichts.
`none` ist vertretbar, aber „sagt das Gesetz nicht“ braucht die Materialien und beide Lesarten. Offen ist auch, ob §§ 36, 37 als „Fälle des Abs. 1“ gelten (der Parameter `abs1` lässt das dem Aufrufer, ohne es zu sagen).

### K2.5 § 43 ab 2027: Materialien nicht berücksichtigt
`FinStrG/Monopol.lean:28`, `:71`.
RV 523 XXVIII: „Zur Vermeidung von Strafbarkeitslücken soll der Tatbestand auf ‚tabakverwandte Produkte‘ ausgeweitet werden, sodass auch deren verbotene Herstellung in gleicher Weise erfasst ist.“ Das Modul nennt eine „Lücke“, wägt nur Wortlaut ab („Rechtsprechung kann es dazu noch nicht geben“) und erwähnt die ausdrückliche Absicht nicht. `.offen` kann wegen Abs 1 („Tabakwaren herstellt“) bleiben, die Gegenlesart mit diesem Zitat muss dazu.

### K2.6 § 38a Abs 2 lit b vor Gericht: `none` heißt laut Docstring „keine Freiheitsstrafe möglich“
`FinStrG/Strafrahmen.lean:408`, `freiheitsstrafeHoechstMonate (.bandeOderGewalt false) .gericht = none`.
§ 38a Abs 2 lit b: „Daneben ist nach Maßgabe des § 15 auf Freiheitsstrafe bis zu drei Monaten zu erkennen.“ Kommt die Tat wegen Zusammenhangs vor das Gericht (§ 53 Abs 3, 4), bleibt sie möglich (vgl. die im selben Docstring zitierte Regel RS0087393). Das Theorem `freiheitsstrafen_besonderer_teil` hält nur den Spruchsenat fest.
Vorschlag: `some 3` oder den Fall als „nicht über `.gericht` abzufragen“ ausweisen. Ebenso bei `Qualifikation.strafrahmen`: sagen, dass `gericht` bei § 38a „wegen der Höhe ausschließlich dem Gericht vorbehalten“ meint, nicht Zurechnung durch Zusammenhang.

### K2.7 §§ 51/51a bis Ende 2025: wörtliche Lesart fest verdrahtet, keine Gegenlesart
`FinStrG/Ordnungswidrigkeiten.lean:35`, `:193` (`nachrangig`), `:246`.
Der Wortlaut trägt den wechselseitigen Rücktritt (beide „ohne hiedurch den Tatbestand eines anderen Finanzvergehens zu erfüllen“, geprüft an `NOR40173953` und `NOR40173955`). Dass dann **niemand** strafbar ist, ist aber nur eine Lesart; näher liegt, dass eine Vorschrift nicht zugunsten einer zurücktreten kann, die selbst nicht greift. Das Modell liefert `.verdraengt` für beide.
Vorschlag: `.offen` für diese Kombination, oder beide Lesarten nennen. Überschrift „Lücke … geschlossen“ abschwächen.

### K2.8 Monopolhehlerei ohne Ausschluss des Beteiligten
`FinStrG/Monopol.lean:147`.
Das Modul zitiert RS0120331: Der erste Übernehmer ist nicht Hehler, sondern kommt als Beteiligter am Eingriff in Betracht. `monopolhehlerei` hat dafür keine Eingabe und liefert für ihn `.vorsaetzlich`; die Abgabenhehlerei hat `anVortatBeteiligt`. Auch unter „Nicht modelliert“ steht nichts.
Vorschlag: Eingabe `anEingriffBeteiligt` wie bei § 37.

## K3: fehlende Prüfung

1. `FinStrG/Qualifikation.lean:30`: „Ob das auch für die Worte ‚zur Tatbegehung verbunden‘ in § 38a gilt, ist nicht entschieden.“ Gesucht wurde nach Norm (0) und im Volltext nur „FinStrG UND Bande UND Schmuggel“. „FinStrG UND 38a UND Bande“ liefert bei der Justiz 10 Treffer, darunter **13 Os 70/15s** (27. 1. 2016), der den Zusammenschluss zur wiederkehrenden Begehung bei § 38a Abs 1 lit a zugrunde legt; weitere: 13 Os 49/18g, 13 Os 39/19p, 13 Os 100/19h. Ich habe darin keinen ausdrücklichen Rechtssatz gefunden, aber nicht alle gelesen. Treffer lesen, Satz anpassen.
2. § 40 Abs 3 („Umsatzsteuern sind der Berechnung des Einnahmenausfalls mit jenen Beträgen zugrunde zu legen, die bei Entstehung der Steuerschuld im Inland anzusetzen wären, es sei denn, …“) ist weder modelliert noch unter „Nicht modelliert“ genannt (`FinStrG/Qualifikation.lean:40`).
3. `FinStrG/Monopol.lean:77` `herstellung`: Das Merkmal „im Steuergebiet“ (§ 43 Abs 1) fehlt als Eingabe; Herstellung im Ausland ergibt `.vorsaetzlich`.
4. `FinStrG/Verfallsdrohung.lean:23`, `:85`: Der Befund sagt „ebenso wenig bei den Finanzordnungswidrigkeiten“, `kein_verfall_bei_fahrlaessigkeit` enthält keine einzige (§§ 49 bis 51b), auch nicht § 48a. Theorem ergänzen.

## K4: Text und Kleinigkeiten

1. `FinStrG/Verfallsdrohung.lean:23`: „Ohne Vorsatz kein Verfall“ ist zu weit: § 52 Abs 1 erfasst auch die fahrlässige Berauschung, Abs 2 ordnet Verfall an. Auf „bei fahrlässig begangenen Finanzvergehen“ einschränken und § 52 ausnehmen.
2. `FinStrG/Verfallsdrohung.lean:56-60`: Dass bei §§ 38a, 39 das Beförderungsmittel nur verfällt, wenn die Grundtat Verfall androht, ist eine Lesart („der Verfall umfasst auch …“); als solche benennen.
3. `FinStrG/Eingangsabgaben.lean:233`: `vortaeterStrafbar` wird nirgends verwendet; `vortaeter_straflos_egal` ist damit `rfl` ohne Gehalt. Feld streichen, § 37 Abs 5 im Docstring (so wie bei § 46 Abs 4).
4. `FinStrG/Ordnungswidrigkeiten.lean:67`: „mit geheimen Räumen oder Zugängen“ lässt „oder schwer zu entdeckenden“ (§ 48 Abs 1 lit d) weg.
5. `Fragen/FinanzstrafrechtDelikte.lean:38`: „dann hilft es, die Erklärung rechtzeitig richtigzustellen“ ist zu unbestimmt; Rücktritt und Selbstanzeige haben eigene Voraussetzungen (§§ 14, 29).
6. `FinStrG/Qualifikation.lean:283`: `rueckfall47` hat keinen `recht`-Parameter; vor dem 29. 12. 2015 lautete § 47 anders (Freiheitsstrafe oder Geldstrafe). Praktisch ohne Wirkung, solange §§ 44, 46 keine Freiheitsstrafe drohten; einen Satz dazu.
7. `reviews/2026-12-23-finstrg-paket-3.md:52`: nach K2.5 nachziehen.

## Fragen 1 bis 11

1. **§§ 33, 34:** Vorsatzformen je Absatz, Abs 3 lit a bis f und Abs 3a stimmen; Verlust-Wertbetrag nach § 102 Abs 3 EStG bzw. § 22 Abs 1 KStG entspricht Abs 5 Satz 2; § 34 erfasst Abs 1 (samt Verlusten), nicht Abs 2. `Tatbestand.Weg.verluste` hat kein Datum (dafür `verlusteStrafbar`); der Docstring sagt das. Inkrafttreten 1. 1. 2026 (§ 265 Abs 10, BGBl I 98/2025) stimmt.
2. **§§ 35 bis 37:** Tatbestände und Strafen stimmen; § 35 ab 2027 siehe K2.3, Abs 5 siehe K2.4.
3. **§§ 38a, 39, 40, 41, 47:** Alternativen, Schwellen und Rahmen stimmen bis auf K1.1, K2.1, K2.2, K3.2. Die Schwelle des § 40 gilt eindeutig für alle drei Wege.
4. **Verfall:** Der Schlusssatz steht im Schlussteil des ganzen Abs 2, gilt also für lit a und b (bestätigt). `frage_verliehenes_auto` rechnet unverändert. Lücken: K3.4, K4.1, K4.2.
5. **§§ 43 bis 46:** Strafen und Verfall stimmen; K2.5, K2.8, K3.3. Inkrafttreten 1. 1. 2027 (§ 265 Abs 11) stimmt.
6. **§§ 48 bis 52:** Tatbestände, Schuldformen und Höchststrafen stimmen mit dem Text. Wechselseitiger Rücktritt steht im Text (K2.7). § 49a als wertabhängig ist als Lesart gekennzeichnet und vertretbar (§ 23 Abs 4: „richtet sich nach einem Wertbetrag“).
7. **FruehereStrafen:** Zahlen und Stichtage zu § 33, § 35/37, § 38 (2015, 2019), § 39 Abs 3 (2011, 2019), § 48b passen; § 38a 2011 gleiche Strafen. Fehler: K1.2.
8. **Geänderte Dateien:** Keine veröffentlichten Ergebnisse geändert (Verband-Theoreme: die neue Voraussetzung ist für die alten Delikte gleichwertig; Verjährungsdaten identisch). Keine `CORRECTIONS.md`-Zeile nötig. § 28a Abs 1 („sofern in den Tatbeständen nicht anderes bestimmt wird“, 1,5-fach unter § 15 Abs 2) stimmt.
9. **Unterschiede zum StGB:** Gewerbsmäßigkeit (eigene Definition des § 38 aF, 400 Euro), Bande (mindestens drei, § 38a) und Rückfall (§ 41: „kann“, Behörde Geldstrafe) sind als FinStrG-eigen erkennbar. Beim Alter siehe K2.1.
10. **Sechs Fragen:** Zigaretten, Bargeld, Abgabenbetrug, erfundener Verlust in Ordnung (K4.5); Umsatzsteuer und keine Erklärung K1.3, K1.4. Keine Anleitung zum Umgehen der Verfolgung.
11. **Auslegungen/Befunde des PR:** § 40 falsch begründet (K2.2); § 49a vertretbar, gekennzeichnet; § 38a Schlusssatz bestätigt; 19. Geburtstag K2.1; § 38 bis 500 000 nur für Hinterziehung richtig (K1.2). Befunde: §§ 51/51a K2.7; § 43 K2.5; § 35 Abs 5 K2.4; Verfall des gewöhnlichen Fahrzeugs nur bei §§ 38a, 39 trägt der Wortlaut.

## A bis D

- **A (Übergang):** Vor den hinterlegten Stichtagen liefern die Funktionen `offen`, `none` oder `keines`; Ausnahmen K1.1 und K4.6.
- **B:** Keine gleichnamigen Sätze im Projekt. Totes Feld: K4.3. Fristen über `plusJahre` aus `Grundlagen`.
- **C (Judikatur):** Alle zitierten Rechtssätze und Entscheidungen abgerufen; sie tragen die Sätze mit den Ausnahmen K1.2 (RS0132910) und K1.3 (RS0052748 ohne Versuch). VwGH Ro 2015/16/0029 spricht von nachbestrafter Vortat, der OGH von Konsumtion; das „ebenso“ ist vertretbar. Stichproben der Fehlanzeigen (§§ 38a, 49a, 48b, 40, 43 nach Norm) bestätigt; zur Volltextsuche K3.1. BFG (Findok) nicht abgefragt, im Modul so angegeben.
- **D:** Keine lokalen Pfade oder Namen Privater in den geänderten Dateien. Laientexte: K1.3, K1.4, K4.5.

## Werkzeuge

- `stellen.py --streng`: 0 Fehler, 0 Warnungen.
- `hinweise.py`: 3 Fehler, keiner in Dateien dieses Pakets.
- `zitate.py --offline` (geänderte Dateien): 1 Meldung, `Schenkungsmeldung.lean:75` (Zitat eigener Worte, Zeile unverändert); 37 Dokumente ohne Text, insoweit ungeprüft.
- `zitate_gate.py`: offline 197 Dateien übersprungen, Gesamtbestand unter der Ratsche.
- `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße. Suche nach doppelten Sätzen: ohne Treffer.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `bewirktAm` | § 33 Abs 3 lit a–f, Abs 3a | stimmt |
| `verlusteStrafbar` | § 33 Abs 1, § 4 Abs 1 | stimmt |
| `verlustWertbetragCent` | § 33 Abs 5 Satz 2 | stimmt |
| `voranmeldungVerdraengt` | RS0086719, Ro 2015/16/0029 | stimmt |
| `schmuggelhandlung` | § 35 Abs 1 | stimmt |
| `erklaerungshandlung` | § 35 Abs 2 | bis 2026 stimmt; ab 2027 Vollendungsregel fehlt (K2.3) |
| `behandlungshandlung` | § 35 Abs 3 | stimmt |
| `zollvergehen` | §§ 35, 36 | stimmt |
| `zollFuerStrafe` | § 35 Abs 4 Satz 2 | stimmt |
| `steuernImWertbetrag` | § 35 Abs 5 | offene Frage, unvollständig begründet (K2.4) |
| `hehlerei` | § 37 Abs 1, 3, 5 | stimmt |
| `abgabenbetrug` | § 39 Abs 1, 2 | ab 15. 12. 2012 stimmt; davor Abweichung (K1.1) |
| `erschwert` | § 38a Abs 1, 3 | stimmt |
| `strafrahmen` | §§ 38a Abs 2, 39 Abs 3 | stimmt; `gericht` erklären (K2.6) |
| `betrugsbetragCent` | RS0130035 | stimmt |
| `umsatzsteuerbetrug` | § 40 Abs 1 | Ergebnis stimmt, Begründung falsch (K2.2); Abs 3 fehlt |
| `vorstrafeZaehlt` | §§ 41, 47 Abs 2 | stimmt |
| `rueckfall` | §§ 41, 47 Abs 1 | Alterszählung (K2.1) |
| `rueckfall41` / `rueckfall47` | §§ 41, 47 Abs 1 | stimmt (heute) |
| `drohung` | §§ 33 Abs 6, 35 Abs 4, 37 Abs 2, 38a, 39, 43, 44, 46 | stimmt; Lesart nicht benannt (K4.2) |
| `produktErfasst` | § 43 ab 2027 | `offen` vertretbar (K2.5) |
| `herstellung` | § 43 Abs 1, 4 | „im Steuergebiet“ fehlt (K3.3) |
| `vorbereitung` | § 43 Abs 2 | stimmt |
| `eingriff` | §§ 44 Abs 1, 45 Abs 1 | stimmt |
| `bemessungsgrundlageCent` | § 44 Abs 2 | stimmt |
| `monopolhehlerei` | § 46 | Beteiligter nicht ausgeschlossen (K2.8) |
| `delikt` (Ordnungswidrigkeiten) | §§ 48–51b | stimmt |
| `nachrangig` | §§ 49a Abs 3, 51, 51a | Wortlaut; Lesart (K2.7) |
| `selbstanzeigeregel`, `selbstanzeigeMoeglich` | §§ 49a Abs 2, 49b Abs 3, 49c Abs 4, 49e Abs 4 | stimmt |
| `rauschHoechstCent` | § 52 Abs 2 | stimmt |
| `geldstrafeHoechstCent` | §§ 33–51b | stimmt |
| `freiheitsstrafeHoechstMonate`, `…MindestMonate`, `…Zwingend` | §§ 35, 37, 38a, 39, 40 | stimmt bis auf K2.6 |
| `verbandsgeldbusseHoechst` | §§ 28a, 38a, 39, 40 | stimmt |
| `hinterziehungMonate`, `schmuggelMonate`, `gewerbsmaessig`, `istGewerbsmaessig`, `betrugsrahmen`, `bargeldCent` | frühere Fassungen | stimmt; Befundtext K1.2 |

## Nicht geprüft

- Kein Lean-Build, keine Mutation, kein Gate; ob alle Aufrufer übersetzen, ist nicht geprüft.
- BFG (Findok) und Literatur.
- Die Volltexte der unter K3.1 genannten weiteren Entscheidungen nicht vollständig.
- Fassungen vor 2011; die früheren Fassungen nur an den im Modell verwendeten Stellen.
- `stand/FinStrG-10003898.json`, `Geltung`-Daten nur stichprobenweise, soweit in den Fragen genannt.
- Der Merge von main im neuen PR-Kopf.

## Erledigung

Jeder Befund ist vor der Änderung am Gesetzestext, an den Materialien oder an der Entscheidung nachgeprüft. Alle 23 sind umgesetzt, keinem wird widersprochen.

| Befund | Erledigt |
| --- | --- |
| K1.1 | Umgesetzt: `Mittel.vorsteuerOhneLeistung` verlangt die Angabe, ob eine Gutschrift das Ziel war. Grenztage 14. und 15. 12. 2012 mit beiden Zielen in `abgabenbetrug_grenztage`; `NOR40123224` zitiert und in `stand/`. |
| K1.2 | Umgesetzt: Befund auf § 33 beschränkt, neuer Satz `gewerbsmaessiger_schmuggel_guenstiger` für §§ 35 und 37 (zwei statt drei Jahre bis 100 000 Euro, auf den Cent). Der Teil über 500 000 Euro ist als eigene Folgerung gekennzeichnet. |
| K1.3 | Umgesetzt: Die Antwort nennt den Versuch auch bei richtiger Schätzung und seine Strafe; der Satz prüft das mit `standBeiNichtabgabe` und `ergebnis`. RS0052748 ist mit den Beisätzen T2, T3, T4 und T6 wiedergegeben. |
| K1.4 | Umgesetzt: Die Antwort nennt § 33 Abs 2 mit dem Doppelten (geprüft mit `Tatbestand.ergebnis`); „wissentlich“ ist durch Absicht oder Inkaufnahme ersetzt. |
| K2.1 | Umgesetzt: `rueckfall` zählt mit `vollendetNachAblauf` wie `Schuld`; Grenztage 1. und 2. 6. 2021 bei Geburt am 1. 6. 2002. |
| K2.2 | Umgesetzt: Lesart gestrichen, Schlussteil und AB 644 BlgNR XXVI. GP zitiert. |
| K2.3 | Umgesetzt: Eingabe `eingangsabgabenMitgeteilt`; ohne Mitteilung keine vollendete Tat, Verweis auf den Versuch. Klarstellungsabsicht der Erläuterungen beim Befund, auch für 2026. |
| K2.4 | Umgesetzt: Erläuterungen und beide Lesarten mit Beispiel im Kopf; Hinweis zu §§ 36 und 37 bei `abs1`. |
| K2.5 | Umgesetzt: `offen` bleibt, beide Lesarten mit den Erläuterungen im Kopf. |
| K2.6 | Umgesetzt: drei Monate auch bei `.gericht`, im Satz festgehalten; `gericht` bei `Qualifikation.strafrahmen` erklärt. |
| K2.7 | Umgesetzt: `nachrangig` liefert für das Verhältnis der §§ 51 und 51a bis Ende 2025 `offen`, in beide Richtungen (neuer Fall `paragraph51a`); beide Lesarten im Kopf, Überschrift geändert. |
| K2.8 | Umgesetzt: Eingabe `anEingriffBeteiligt`; die Antwort zu den Zigaretten nennt die Einschränkung. |
| K3.1 | Umgesetzt: alle zehn Treffer gelesen (acht OGH, zwei OLG Wien). 13 Os 70/15s ist zitiert; ob ein Zusammenschluss für eine einzige Tat genügt, sagt keine der zehn. |
| K3.2 | Umgesetzt: Abs 3 zitiert und als `umsatzsteuerImAusfallCent` modelliert. |
| K3.3 | Umgesetzt: Eingabe `imSteuergebiet`. |
| K3.4 | Umgesetzt: `kein_verfall_bei_fahrlaessigkeit` umfasst jetzt §§ 48 bis 51b vollständig, bei beiden Schuldformen. |
| K4.1 | Umgesetzt, § 52 ausgenommen. |
| K4.2 | Umgesetzt: Lesart und Gegenlesart im Kopf. |
| K4.3 | Umgesetzt: Feld und Satz gestrichen, § 37 Abs 5 im Docstring von `hehlerei`. |
| K4.4 | Umgesetzt. |
| K4.5 | Umgesetzt: Verweis auf die Voraussetzungen der §§ 14 und 29. |
| K4.6 | Umgesetzt: frühere Fassung `NOR12054020` im Kopf und bei `rueckfall47`. |
| K4.7 | Umgesetzt. |

## Gate

Volles Gate am 23. Dezember 2026 auf `87bff2ea`: alle Spalten 0; die Negativkontrollen waren nicht nötig, weil sich am Prüfcode nichts geändert hat.
