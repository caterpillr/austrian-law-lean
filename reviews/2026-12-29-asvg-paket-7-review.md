# Review ASVG Paket 7 (§§ 204, 208 bis 220), Commit f1d3bb26

Stand 29. 12. 2026. Inoffiziell, keine Rechtsauskunft. Nichts gebaut.

**K1: 1 · K2: 5 · K3: 3 · K4: 5**

## K1 (falsches Rechtsergebnis)

**K1.1 `ASVG/Gesamtrente210.lean:162`, `zwischenEntschaedigung`: rückwirkende Entschädigung ohne Gesamtrente.**
§ 210 Abs 4 Satz 2: „… ist dieser Versicherungsfall rückwirkend unter Bedachtnahme auf § 204 zu entschädigen, wenn er **zum Zeitpunkt der Feststellung der Gesamtrente** zu einer Erhöhung der Gesamtminderung der Erwerbsfähigkeit um mindestens 5% geführt hat.“
Der Code prüft nur `ohne + 5 ≤ mit_`. `zwischenEntschaedigung s d 2 false 19 10 15 false` ergibt `.rueckwirkend` (Satz in Zeile 210, ebenso Zeile 213), obwohl bei 15 v. H. nach Abs 1 keine Gesamtrente festzustellen ist (`gesamtrente … 2 15 false = .nein`). Falsches Ja.
Vorschlag: `.rueckwirkend` nur bei `mindestgrad streng ≤ mit_`, sonst `.keineAusAbs4`; Sätze anpassen. Beim Fall des Satzes 3 (ein Versicherungsfall plus Schädigung) ebenfalls die Gesamtschwelle verlangen oder `.offen`.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

**K2.1 `Fragen/UnfallHinterbliebene.lean:83`, Antwort zur Waisenrente: „längstens bis 27“ ist falsch.**
§ 252 Abs 2 Z 3 (über § 218 Abs 1): wer „infolge Krankheit oder Gebrechens erwerbsunfähig ist“, ohne Altersgrenze (so auch `Kindeseigenschaft`: „bei der Waisenpension nur die Erwerbsunfähigkeit“ ab 27). Eltern eines behinderten Kindes lesen ein falsches Ende.
Vorschlag: „Während einer Ausbildung längstens bis 27. Ist Ihr Kind wegen Krankheit oder Behinderung seit der Zeit davor erwerbsunfähig, gibt es keine Altersgrenze.“ (Bedingung am Wortlaut von Z 3 formulieren.)

**K2.2 `ASVG/HinterbliebeneUnfall214.lean:250`, `geschiedenenRente` mit `abs4`: fester Betrag trotz offenem Text.**
§ 215 Abs 4 nimmt nur Abs 3 vorletzten und letzten Satz weg (Deckel „20 vH“). Gebührt dann „die Rente nach Abs. 1“, ist offen, ob Abs 2 (40 v. H. mit 60/65 bzw. halber Erwerbsfähigkeit) greift; der Modulkopf sagt das selbst („Spannungen“). Die Funktion liefert trotzdem sicher 20 v. H.
Vorschlag: `.offen`, außer Alter und Minderung scheiden aus (dafür `Hinterblieben` als Eingabe).

**K2.3 `ASVG/HinterbliebeneUnfall214.lean:365`, `empfaenger`: `.nichtGeregelt`, obwohl Abs 3 Satz 1 regelt.**
§ 214 Abs 4 gilt nur, „wenn sie mit dem Verstorbenen zur Zeit seines Todes in häuslicher Gemeinschaft gelebt haben“. Fehlt das, bleibt die Grundregel: „Der Betrag nach Abs. 2 wird an den gezahlt, der die Kosten der Bestattung getragen hat.“
Vorschlag: `.zahler`; wenn die Lesart für zweifelhaft gehalten wird, `.offen` mit Begründung.

**K2.4 `ASVG/KinderElternUnfall218.lean:110`, `laeuft .geschwister`: Ja ohne „unversorgt“.**
§ 219 Abs 3: „den **unversorgten** Geschwistern bis zum vollendeten 18. Lebensjahr“. Der Zweig wertet `beduerftig` nicht aus; der eigene Satz belegt `laeuft .geschwister .nein … = .ja`.
Vorschlag: `Wertung.und unversorgt (kindeseigenschaft …)`.

**K2.5 `ASVG/Rentenanfall204.lean:180`, `vorlaeufigPflicht`: Pflicht allein aus „nicht absehbar“.**
§ 209 Abs 1 setzt eine gebührende Versehrtenrente voraus (§ 203: über drei Monate, mindestens 20 bzw. 50 v. H.). Ohne diese Eingabe ergibt die Funktion `.ja`.
Vorschlag: Anspruch nach § 203 als Eingabe (`Wertung.und`).

## K3 (fehlende Prüfung)

**K3.1 `ASVG/KinderElternUnfall218.lean:125`, `renten`/`gekuerzt`: Eltern- und Geschwisterrenten würden verhältnismäßig mitgekürzt.** § 219 Abs 2: Sie gebühren „nur insoweit, als die Witwen(Witwer)rente und die Waisenrenten den Höchstbetrag … nicht erschöpfen“. `Anteil` unterscheidet sie nicht; bei 40 + 30 + 20 werden auch Witwe und Waise gekürzt. Vorschlag: Art im `Anteil` führen und nachrangig rechnen, oder im Docstring und Typ auf Witwen- und Waisenrenten beschränken.

**K3.2 `ASVG/Integritaetsabgeltung213a.lean:77`, `Verursacher.andere`: Sphäre des Dienstgebers fehlt.** OGH RS0106719 stellt darauf ab, ob die Vorschriften „im Rahmen des von Dienstgeber zu vertretenden und ihm zuzuordnenden Bereiches verletzt wurden“; RS0135532 (Baustellenkoordinator) passt dazu. Es gibt keinen Wert für sonstige Dritte außerhalb dieser Sphäre; der Docstring nennt „Arbeitgeber, Gleichgestellte, Kollegen“, der Satz `asvg_213a_verursacher` und die Zeile in befunde.md sagen aber „eine andere Person“. Vorschlag: Wert `ausserhalbDienstgeberbereich` (`.offen` oder `.nein` mit Beleg) und RS0106719 im Kopf.

**K3.3 Zeitraum.** `einmaligAnspruch` (`Uebergangsrente211.lean:188`, Bool ohne Stichtag), `taeglich` (Zeile 147) und `betragZulaessig` (213a) antworten für beliebige Zeiten, obwohl die Module einen Beginn nennen. `renteNachVerguetung` (`Rentenanfall204.lean:208`) rechnet eine Zweijahresfrist, die in den Zeitraum 22. 3. bis 30. 4. 2020 fällt, ohne Hemmung oder `offen` (vgl. `Schutzfrist122`; ob § 2 1. COVID-19-JuBG oder das COVID-19-VwBG hier greift, habe ich nicht geprüft).

## K4 (Text)

1. `Integritaetsabgeltung213a.lean:112`: `@key …/p213a/abs2/satz1` steht bei `anspruch`, gehört zu `betragZulaessig`.
2. `Integritaetsabgeltung213a.lean:32`: RS0084412 sagt, die Normen sehen „typischerweise“ die Verwaltungsstrafe vor; der Kopf macht daraus eine Bedingung.
3. `Fragen/UnfallHinterbliebene.lean:59`: „Sie bekommen 20 Prozent“ ohne den Ausschluss des § 217 (Heirat nach dem Unfall, Tod im ersten Ehejahr, kein Kind).
4. `frage_begraebnis` gibt es schon in `Fragen/TirMindestsicherungVerfahren.lean` (Meldung von `doppelte-saetze.py`; verschiedene Namensräume, umbenennen).
5. site/befunde.md, Integritätsabgeltung: „grobe Fahrlässigkeit anderer“ nennt die Arbeitnehmerschutzvorschriften nicht; siehe auch K3.2.

## Geprüft und in Ordnung (Schwerpunkte)

- § 204: Tag nach Wegfall, 27. Woche (182./183. Tag offen), Abs 2 früherer Tag, Abs 3 bis 5: stimmt. RS0084262 sagt das Behauptete.
- § 209 gegen `Rentenaenderung183`: verträglich (`neuBemessung` unverändert, nach zwei Jahren keine vorläufige Rente). Die vier entfernten `@nicht-modelliert`-Zeilen sind ersetzt.
- Fristen-Zeile § 209 Abs 2: für Versicherte eine echte Frist (späterer Antrag kostet die Rückwirkung). Text stimmt. RS0116511 (Antrag nur nach rechtskräftiger Vergütung) passt.
- § 210 Abs 1: 20/50 nur für die Gesamtminderung, je Unfall keine Schwelle. RS0084362, RS0123199, RS0130357, RS0123628, RS0084384 passen.
- § 213a: RS0106718 (grob fahrlässig bezogen auf die Schutzverletzung), RS0111032, RS0083675, RS0122894, RS0135532 passen; Höchstbetrag samt Faktor stimmt.
- §§ 215 bis 217: 20/40, 60/65, mehr als drei Monate, Abfertigung, Wiederaufleben, § 216 stimmen. In der geltenden Fassung des ASVG (Volltextsuche nach Verweisen auf § 215) fand ich keine Regel, die 60/65 für die Witwen- und Witwerrente schrittweise ändert; die Anhebung im BVG Altersgrenzen betrifft nach meiner Kenntnis die Alterspensionen (Text nicht abgerufen). Die zwei Altersgrenzen-Zeilen sind damit für alle Jahrgänge richtig. RS0119505 passt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| anfall, fruehererAnfallZulaessig | § 204 | stimmt |
| ruht | § 208 | stimmt |
| vorlaeufigPflicht | § 209 Abs 1 | K2.5 |
| gesamtverguetung, renteNachVerguetung | § 209 Abs 2 | stimmt (K3.3) |
| gesamtrente, gekuerzteGesamtrente, bemessungsgrundlage, gestuetzt | § 210 Abs 1 bis 3 | stimmt |
| zwischenEntschaedigung | § 210 Abs 4 | K1.1 |
| befugnis, renteZulaessig, betragZulaessig, gesamtbezug, rehabilitation | § 211 | stimmt |
| statt, waehrendArbeitsunfaehigkeit, taeglich, versehrtengeldRuht, einmalig*, anrechnung | § 212 | stimmt; Beträge 2017, 2024 bis 2026 verglichen (K3.3). `waehrend…` sagt `ausgeschlossen` nur für Satz 2 |
| anspruch, betragZulaessig | § 213a | stimmt (K3.2) |
| beihilfe | § 213 | stimmt |
| teilersatz, ueberschuss, ueberfuehrung | § 214 | stimmt |
| empfaenger | § 214 Abs 3, 4 | K2.3 |
| hundertsatz, rente, abs4Gilt | § 215 Abs 1, 2, 4 | stimmt |
| geschiedenenRente | § 215 Abs 3 | K2.2, sonst stimmt |
| abfertigung, wiederaufleben, beginn, anrechnung* | § 215a | stimmt |
| gemeinsameMonate, ausgeschlossen217 | §§ 216, 217 | stimmt |
| waisenrente, waisenSatz, elternGeschwisterAnspruch, elternSatz, vorrang | §§ 218, 219 | stimmt |
| laeuft | § 219 Abs 3 | K2.4 |
| renten, gekuerzt, festeGrundlage | § 220 | K3.1, sonst stimmt |

## Werkzeuge

`stellen.py --streng` (6 Module): 48/48 Absätze, 116/116 Sätze, 0 Fehler (Paketbericht nennt 55/55 und 129/129, vermutlich mit anderem Dateisatz). `stellen.py`: 0 Fehler, 95 Warnungen (Bestand, gezeigte aus MusThG). `hinweise.py`: 0/0. `zitate.py --offline`: OK. `kernlogik.py`: 0 harte Verstöße, 13 Warnungen. `doppelte-saetze.py`: siehe K4.4.

## Übersichtsseiten

Ein Kandidat: § 215a Abs 3, Antrag auf Wiederaufleben der Witwen-/Witwerrente (wirkt erst ab dem folgenden Monatsersten, frühestens nach 30 Monaten). Waisenpension 18/27 steht schon bei den Altersgrenzen.

## Nicht geprüft

- Übergangsrecht: § 545 Abs 3a, § 526 und die Stichtage der Module.
- Tod des Versicherten vor der Entscheidung über die Integritätsabgeltung (Rechtsnachfolge): weder modelliert noch erwähnt; eine Suche „Integritätsabgeltung Tod“ ergab 0 Rechtssätze.
- Entscheidungstexte, VwGH, VfGH; Rechtssätze zu §§ 204, 208, 209, 213, 214 nur teilweise.
- § 181 Abs 2 (feste Beträge), § 252 nur über `Kindeseigenschaft`; Sätze nicht kompiliert.
