# Zweitprüfung Zweig bao-7 (BAO §§ 254–295a)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft wurde nur `git diff main...bao-7`. Nichts geändert, nichts gebaut. Pfade sind relativ zum Repository; `B/` = `AustrianLawLean/BAO/`.

**Zahl je Klasse:** K1: 8 · K2: 9 · K3: 4 · K4: 6

## K1 – falsches Rechtsergebnis

### K1.1 Verfahrenshilfe bei einfacher Rechtsfrage („Nein“)
`B/Saeumnisbeschwerde283.lean:434-443` (`verfahrenshilfe`), `Fragen/BeschwerdeGegenSteuerbescheid.lean:84-87`.
§ 292 Abs 1 BAO: „Auf Antrag einer Partei (§ 78) ist, wenn zu entscheidende Rechtsfragen besondere Schwierigkeiten rechtlicher Art aufweisen, ihr für das Beschwerdeverfahren Verfahrenshilfe vom Verwaltungsgericht insoweit zu bewilligen, …“
VfGH 26. 6. 2020, G 302/2019 (ECLI:AT:VFGH:2020:G302.2019) und E 2851/2018 (ECLI:AT:VFGH:2020:E2851.2018), verlangen eine verfassungskonforme Lesart: Dass die Rechtsfrage objektiv nicht schwierig ist, schließt die Verfahrenshilfe nicht aus; Schwierigkeiten bei der Feststellung des Sachverhalts und die Fähigkeiten der Person zählen mit. Eine Abweisung allein wegen der Einfachheit verletzte den Gleichheitssatz. Der Autor hat nur beim VwGH gesucht.
Folge: Laien wird zu Unrecht abgeraten.
**Vorschlag:** `schwierig = .nein` nicht mehr als `.nein` werten (mindestens `.offen`, oder eigene Eingaben für Tatsachenschwierigkeit und persönliche Fähigkeit); Frage neu („Nicht unbedingt“); beide Entscheidungen im Kopf zitieren.

### K1.2 „Aufschieben kann nur § 212a“
`B/Beschwerdewirkung254.lean:182` (`einhebungAufgehalten`), `Fragen/BeschwerdeGegenSteuerbescheid.lean:20-23`, `site/befunde.md:846`.
§ 254: „Durch Einbringung einer Bescheidbeschwerde wird die Wirksamkeit des angefochtenen Bescheides nicht gehemmt, insbesondere die Einhebung und zwangsweise Einbringung einer Abgabe nicht aufgehalten.“
Der Satz sagt nur, dass die Beschwerde selbst nicht aufschiebt. Daneben halten auch ein offener Aussetzungsantrag (§ 230 Abs 6 für Einbringungsmaßnahmen; VwGH Ra 2020/16/0158, 2003/15/0126) und eine Zahlungserleichterung (§§ 212, 230) auf. Die Funktion liefert ohne bewilligte Aussetzung `false`.
**Vorschlag:** Ergebnis `.offen` bzw. Funktion nur „Beschwerde allein hält nicht auf“; „nur“ in Frage und Befund streichen, Aussetzungsantrag und Zahlungserleichterung nennen. Der Parameter `_beschwerdeEingebracht` wirkt nicht.

### K1.3 Nachantrag auf Verhandlung: falsche Berechtigte
`B/Verhandlung274.lean:144-156` (`nachantragWirksam`) samt Befund „Gegenpartei“.
§ 274 Abs 1: „… hat die Partei im Sinn des § 265 Abs. 5 das Recht, binnen zwei Wochen ab Kenntnis der Zurücknahme einen Antrag … zu stellen …“. § 265 Abs 5: „Partei im Beschwerdeverfahren vor dem Verwaltungsgericht ist auch die Abgabenbehörde, deren Bescheid mit Bescheidbeschwerde angefochten ist.“
Gemeint ist nur die Abgabenbehörde. Der Feldkommentar sagt „Beschwerdeführer oder Abgabenbehörde“; der Beschwerdeführer, der zurücknimmt, bekäme `.ja`. Dasselbe Modul liest § 275 Abs 3 richtig.
**Vorschlag:** Feld `istAbgabenbehoerde`, Befund „gibt der Abgabenbehörde zwei Wochen“.

### K1.4 Berichterstatter allein auch für die Aufhebung nach § 278
`B/Gerichtsverfahren268.lean:331`.
§ 272 Abs 4 Satz 2 zählt abschließend auf: „… Mängelbehebungsaufträgen (§ 85 Abs. 2) und von Aufträgen gemäß § 86a Abs. 1 sowie Zurückweisungen (§ 260), Zurücknahmeerklärungen (…), Gegenstandsloserklärungen (§ 256 Abs. 3, § 261), Verfügungen der Aussetzung der Entscheidung (§ 271 Abs. 1) und Beschlüsse gemäß § 300 Abs. 1 lit. b.“
`senatsverfahren && !sachentscheidung` ist auch für die Aufhebung und Zurückverweisung (§ 278) und alles andere Nicht-Meritorische `true`.
**Vorschlag:** Aufzählungstyp der genannten Erledigungen.

### K1.5 § 260 gilt bei Maßnahmenbeschwerden angeblich ohne lit a
`B/Saeumnisbeschwerde283.lean:197-198` (`giltBeiMassnahmen .p260a = false`, per Satz behauptet).
§ 283 Abs 7 lit c: „§ 260 Abs. 1 (Unzulässigkeit, nicht fristgerechte Einbringung)“ – der ganze Absatz, also auch lit a.
**Vorschlag:** `.p260a` auf `true`, Satz anpassen.

### K1.6 „Ein Rechtsirrtum kann nicht berichtigt werden“
`B/Berichtigung293.lean:94-96` (Befund), `site/befunde.md:849`.
Für § 293 stimmt das, für § 293b nicht: Er berichtigt gerade eine aus der Abgabenerklärung übernommene offensichtliche Unrichtigkeit; VwGH Ro 2014/15/0015 (vom Modul selbst zitiert): »Die Unrichtigkeit kann sowohl in einer unzutreffenden Rechtsauffassung als auch in einer … Sachverhaltsdarstellung zum Ausdruck kommen« (gekürzt).
**Vorschlag:** „… ein Rechtsirrtum nicht nach § 293; aus der Erklärung übernommene Irrtümer aber nach § 293b“.

### K1.7 Falsches Fristende im Frühjahr/Herbst 2020
`B/Beschwerdewirkung254.lean:133-141` (`kalender2020`, `monatsfrist323c`), `B/Vorlage262.lean:275-276` (`vorlageantragEnde323c`).
Der eigene Kalender kennt nur freie Tage April bis Juni. Bekanntgabe 26. 9. 2020 ergibt 26. 10. 2020 (Nationalfeiertag, Montag) statt 27. 10.; 8. 11. 2020 ergibt den 8. 12. (Feiertag) statt 9. 12.
**Vorschlag:** den vollständigen `FinStrG.CovidFristen.kalender2020` verwenden oder die Eingabe auf Ereignisse beschränken, deren Fristende bis Juni liegt.

### K1.8 Jahresfrist und Verjährung beim abgeleiteten Bescheid: Antwort „Ja“ ohne Vorbehalt
`Fragen/BeschwerdeGegenSteuerbescheid.lean:73-78`, `site/befunde.md:849`, `B/Berichtigung293.lean:209-215`.
§ 302 Abs 1: „Abänderungen, Zurücknahmen und Aufhebungen von Bescheiden sind, soweit nicht anderes bestimmt ist, bis zum Ablauf der Verjährungsfrist, Aufhebungen gemäß § 299 jedoch bis zum Ablauf eines Jahres nach Bekanntgabe (§ 97) des Bescheides zulässig.“
Frage und Befund sagen ohne Einschränkung „Ja … von Amts wegen“. Nach Eintritt der Verjährung ist das nur in Ausnahmefällen (§ 209a Abs 2) möglich.
**Vorschlag:** „Ja, grundsätzlich bis zur Verjährung …“. `folge295` bei `verjaehrt` nicht als „vom Modell offengelassen“ bezeichnen, sondern Regel und Ausnahme abbilden.

## K2 – unehrlicher Typ, Umkehrschluss, Widerspruch

1. `B/Berichtigung293.lean:94-109, 288-289`: §§ 293, 293a, 293b, 295a liefern Ergebnisse ohne die Zeitgrenze des § 302 (Abs 2 lit a: ein Jahr für § 293). `ja` aus nur notwendigen Bedingungen. **Vorschlag:** `Aufhebung299.frist302` aus Paket 8 verwenden oder Ergebnis „dem Grunde nach“.
2. `B/Berichtigung293.lean:138-145`: `aenderungZulaessig294` ist schon beim bloßen Vorbehalt `true`; `rueckwirkendOhneZustimmung` folgert `ja` aus „nur … wenn“ und prüft Abs 1 nicht. **Vorschlag:** Abs 1 als Eingabe, sonst `.offen`.
3. `B/Saeumnisbeschwerde283.lean:420-422`: `aussichtslosOderMutwillig` ist außerhalb der zwei „insbesondere“-Beispiele `false` (§ 292 Abs 5: „Offenbar aussichtslos ist eine Beschwerde insbesondere bei Unschlüssigkeit des Begehrens oder bei unbehebbarem Beweisnotstand.“). **Vorschlag:** `Wertung`, sonst `.offen`.
4. `B/Saeumnisbeschwerde283.lean:472`: `antragNichtVerfrueht` ist am Tag des Ereignisses selbst `true`; § 292 Abs 7 Z 3 lautet „nach Ablauf der für Säumnisbeschwerden nach § 284 Abs. 1 maßgebenden Frist“ (ebenso wäre der letzte Fristtag noch „nicht verfrüht“). **Vorschlag:** `<` bzw. Fall trennen.
5. `B/Saeumnisbeschwerde283.lean:251-252`: `nachfristZulaessig` ist `false` für eine wirksam verlängerte Nachfrist. **Vorschlag:** Verlängerung als Eingabe oder Name „ersteNachfrist…“.
6. `B/Gerichtsverfahren268.lean:94-95, 214-215`: `ablehnung` ergibt `.nein`, wenn nicht beim Gericht eingebracht (§ 268 Abs 3 Satz 1 ist dafür nur Ordnungsvorschrift, die Folge ist nicht geregelt); `fortsetzung` ergibt `false` bei Beschluss des Gerichts mit Parteiantrag, obwohl der Text dazu schweigt. **Vorschlag:** `Wertung` mit `.offen`.
7. `B/Entscheidung278.lean:96-103`: Dem Parameter `andersHaetteLauten` fehlt die Alternative „oder eine Bescheiderteilung hätte unterbleiben können“ (§ 278 Abs 1). **Vorschlag:** Parameter umbenennen und dokumentieren.
8. `B/Beschwerdewirkung254.lean:344-355, 378-379, 466-467`: `beitrittserklaerung` kennt nur „in Betracht kommt“, sodass die nach § 259 Beitretenden als „nicht befugt“ gelten; `zuVerstaendigen` verlangt keinen Zerlegungs-/Zuteilungsbescheid; `erkenntnisDarfErgehen` folgert `true` aus „darf erst“; `gegenstandslos261 .sonst` ist `.nein` (Schweigen). `antrag295_4` (`B/Berichtigung293.lean:254-260`) verlangt nicht, dass das Schriftstück die Form eines Feststellungsbescheids hatte, und gibt für einen Antrag vor Rechtskraft `.ja`.
9. Widerspruch/Doppelung mit den Nachbarpaketen: § 323c ist in Paket 8 (`BAO/Coronarecht323c.lean`, noch nicht eingecheckt) nochmals modelliert, dort mit „anhängig“, vollständigem Kalender und `.offen` im Streitbereich, hier abweichend (`B/Beschwerdewirkung254.lean:117-141`). Zudem ist `theorem zerlegung_beispiele` sowohl hier (`B/Beschwerdewirkung254.lean:396`) als auch in Paket 8 (`BAO/Aufhebung299.lean`) definiert – Zusammenführen bricht. § 323c Abs 1 beginnt: „In anhängigen behördlichen Verfahren der Abgabenbehörden …“; die Voraussetzung „anhängig“ (laufende Verfahren) fehlt hier als Eingabe.

## K3 – fehlende Prüfung

1. **§ 289 BAO fehlt ganz.** `tools/stellen.py --bericht --paragraphen BAO 254-295`: 365 Stellen, 8 ohne Nennung, alle § 289; sie gelten nur als erfasst, weil `FinStrG/Beschwerdeverfahren.lean` § 289 erwähnt. Für die BAO fehlen: Aufhebung nur bei Anfechtung mit Revision oder VfGH-Beschwerde; vier Gründe (lit a rechtswidriger Inhalt, b Unzuständigkeit/falsche Zusammensetzung, c Sachverhalt unrichtig oder aktenwidrig, d Verfahrensvorschriften); nur einmal je Verfahren und nur bis fünf Jahre ab Bekanntgabe (Abs 2); Zurückversetzung (Abs 3). Die FinStrG-Behandlung ist für das FinStrG richtig abweichend (§ 170 Abs 2 nur lit a–d, Abs 3 „aus den Gründen des § 289 BAO“, eigene Jahresfrist ab Rechtskraft), für die BAO aber nicht verwendbar.
2. **Unmögliche Eingaben:** `B/Gerichtsverfahren268.lean:372` `berechnungSpaeter 0 0 = true`; `:432` `beschlossen 0 0 true = true`; `:439-444` `mehrheitsbetrag` prüft die Reihenfolge nicht – `[(500,2),(800,1),(1000,1)]` liefert einen falschen Betrag. **Vorschlag:** prüfen bzw. sortieren, sonst `none`.
3. **Versteckte Rechtsfolge in `@nicht-modelliert`:** `B/Vorlage262.lean:75` (p264/abs4/litb). § 249 Abs 1, sinngemäß anzuwenden: „Wird eine Bescheidbeschwerde innerhalb der Frist gemäß § 245 beim Verwaltungsgericht eingebracht, so gilt dies als rechtzeitige Einbringung“. Ein beim Gericht eingebrachter Vorlageantrag ist also rechtzeitig; das gehört ins Modell. Schwach begründet außerdem: p292/abs4 (Begriff mit zwei prüfbaren Merkmalen „nicht ganz unerheblich“ und „zumutbar“) und p295/abs4/satz4 (§ 209a Abs 2 sinngemäß ist eine Rechtsfolge, siehe K1.8).
4. **Zitatprüfung lückenhaft:** `tools/zitate.py --offline` meldet OK, hat aber mangels Zwischenspeicher Dokumente nicht geprüft (Berichtigung293 9, Saeumnisbeschwerde283 7, Entscheidung278 5, Beschwerdewirkung254 4, Verhandlung274 4, Vorlage262 3). Vor dem Merge online laufen lassen.

## K4 – Text

1. **Schwer: erfundenes Zitat.** `B/Verhandlung274.lean:34-35`: »Die Unterlassung der Ladung des steuerlichen Vertreters ist ein Verfahrensmangel« gibt es nicht. Der Rechtssatz (VwGH 2003/15/0126, X01, zu § 284 Abs 4 alt) lautet: »Die Unterlassung der Vorladung eines Bevollmächtigten einer Partei zur Berufungsverhandlung wäre etwa gleich dem Unterbleiben einer gesetzmäßig beantragten Berufungsverhandlung als Verfahrensmangel zu qualifizieren.« Alle anderen »…«-Zitate wurden wörtlich gefunden.
2. **13 falsche ECLI (Jahr)** in den Modulköpfen (im Modul → laut RIS): 2003/15/0126.X01 2007→2006; Ra 2016/13/0046.L01 2018→2017; Ra 2014/16/0033.L02 2015→2014; Ra 2019/13/0107.L01 2020→2021; Ra 2019/16/0136.L01 2020→2021; Ra 2021/13/0037.L02/L03 2022→2023; Ra 2024/13/0052.L01 2025→2026; Ra 2025/13/0047.L05 2025→2026; Ra 2025/13/0107.L02 2025→2026; Ra 2021/13/0155.L09 2023→2022; Ro 2023/13/0017.J05 2024→2023; Ro 2014/15/0015.J01 2015→2016. Außerdem gibt es „2013/13/0090 … X01, 2015“ nicht; die Entscheidung ist das Erkenntnis vom 21. 9. 2016, ECLI:AT:VWGH:2016:2013130090.X00 (Inhalt richtig, Rn 18).
3. **„Nichts gefunden“ trifft nicht zu:** `B/Beschwerdewirkung254.lean:55-58` (§§ 254, 255, 257–259 ohne Absatz angeblich ohne Treffer – VwGH § 254: 48, § 257: 71 Treffer); `B/Vorlage262.lean:49-50` (§§ 263, 265–267 – § 263: 37, § 265: 23); Kopf von `B/Gerichtsverfahren268.lean` (kein Gericht genannt; zu § 272 Abs 4 gibt es Ra 2025/13/0107, § 270: 71 Treffer). **Vorschlag:** Abfrage wiederholen, Gericht und Abfrageform nennen.
4. `B/Beschwerdewirkung254.lean` Kopf: § 323c in Anführungszeichen wiedergegeben, die nicht dem Wortlaut entsprechen. Wortlaut: „… deren fristauslösendes Ereignis in die Zeit nach dem 16. März 2020 fällt, sowie Fristen, die bis zum 16. März noch nicht abgelaufen sind, bis zum Ablauf des 30. April 2020 unterbrochen.“
5. `B/Berichtigung293.lean`: Ro 2022/13/0017.J00 trägt die Aussage zu Begünstigungsbescheiden nicht (J00 betrifft nur § 299; J01 trägt). Ro 2023/13/0017.J05 und Ra 2024/13/0065 sind Stammrechtssatz-Verweise; als solche kennzeichnen.
6. Befund/Frage Verböserung (`Fragen/BeschwerdeGegenSteuerbescheid.lean:27-30`, `site/befunde.md:846`): Die Änderungsbefugnis endet an der „Sache“ (keine andere Abgabe, kein anderer Zeitraum, kein höherer Haftungsbetrag): VwGH Ra 2020/13/0012, Ra 2020/13/0073, Ra 2024/13/0058, Ra 2024/15/0034. Das Modul meldet dazu nichts Gefundenes. **Vorschlag:** „im Rahmen derselben Sache“ ergänzen.

## Wortvergleich je Funktion

„stimmt“ = entspricht dem Normtext.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| unterbrochen323c, letzterTag323c | § 323c Abs 1 | Rechnung stimmt; „anhängig“ fehlt (K2.9) |
| kalender2020, monatsfrist323c, vorlageantragEnde323c | §§ 108, 323c | K1.7 |
| einhebungAufgehalten | § 254 | K1.2 |
| verzichtWirksam, verzichtHindert | § 255 | stimmt |
| zuruecknehmen, alsGegenstandslos256 | § 256 | stimmt |
| beitrittsbefugt | § 257 | stimmt |
| beitrittserklaerung, erkenntnisDarfErgehen | § 258 | K2.8 |
| beitrittZerlegung, zuVerstaendigen | § 259 | K2.8 (zuVerstaendigen) |
| beitrittsfristEnde, ohneTeilnahme | § 259 | stimmt |
| zurueckweisung260 | § 260 | stimmt |
| gegenstandslos261, folgeBeschwerdeGegenstandslos | § 261 | K2.8 (Fall „sonst“), sonst stimmt |
| vorentscheidung | § 262 | stimmt |
| erledigung263, wirktWie, abs281Zwei_in_bve | § 263 | stimmt |
| vorlageantragBefugt, beschwerdeUnerledigt, bveWirksam, vorlageantragZurueckweisen, vorlageantragVerhandlungEntbehrlich, antragBesteht | § 264 | stimmt; Einbringung fehlt (K3.3) |
| vorzulegen, vorlageVollstaendig, vorlageberichtVollstaendig, parteiVorGericht, mitteilungspflicht | § 265 | stimmt |
| aktenvorlageInOrdnung, aufBehauptungenErkennbar | § 266 | stimmt |
| zuVerbinden, senatFuerAlle | § 267 | stimmt |
| ablehnung | § 268 | K2.6 |
| gerichtHat, niederschriftPflicht, neuesBeachtlich | §§ 269, 270 | stimmt |
| aussetzung271, aussetzungsForm | § 271 | stimmt |
| fortsetzung | § 271 Abs 2 | K2.6 |
| aussetzung271a, fortsetzung271a | § 271a | stimmt |
| verlangenZulaessig, organ, berichtigt, senatsBesetzungInOrdnung | § 272 | stimmt |
| zunaechstBerichterstatter | § 272 Abs 4 | K1.4 |
| beratungInOrdnung, umlaufZulaessig, rang, darfVerweigern, verhandlungGeschlossen | §§ 275, 277 | stimmt |
| berechnungSpaeter, beschlossen, mehrheitsbetrag | § 277 | Regel stimmt; K3.2 |
| antragZaehlt, pflicht, ergaenzungBis, darfAbsehen3, absehen1a | § 274 | stimmt |
| nachantragWirksam | § 274 Abs 1 | K1.3 |
| ladungInOrdnung, oeffentlichkeitAusschliessen, anwesenheitErlaubt, aufnahmeZulaessig, fragenDuerfen | §§ 275, 276 | stimmt |
| aufhebungZulaessig278 | § 278 Abs 1 | K2.7 |
| lageNach, gebunden | §§ 278, 279 | stimmt |
| erkenntnisMoeglich | § 279 | stimmt (Grenze der „Sache“ s. K4.6) |
| vollstaendig, zusatzInOrdnung | § 280 | stimmt (Urschrift verlangt im Modell auch die Belehrungen – geringfügig) |
| wirkung281, verstaendigen281a, herstellungspflicht | §§ 281, 281a, 282 | stimmt |
| sinngemaess287, anwendbar, gilt300, darfVorgenommenWerden, zurueckzuziehen | §§ 287, 288, 290 | stimmt |
| — | § 289 | fehlt (K3.1) |
| massnahmenBefugt, massnahmenFristEnde, massnahmenRechtzeitig, massnahmenVollstaendig, massnahmenErgebnis, behoerdeMussHerstellen | § 283 | stimmt |
| giltBeiMassnahmen | § 283 Abs 7 | K1.5 |
| saeumnisZulaessig, verlaengerungZulaessig, saeumnisstand, saeumnisAbweisen, auftragsfristZulaessig, gerichtEntscheidetNachAuftrag | § 284 | stimmt |
| nachfristZulaessig | § 284 Abs 2 | K2.5 |
| giltBeiSaeumnis, saeumnisVollstaendig, hemmungstage, aussetzung286Zulaessig, nachfristGehemmt, fortsetzen286 | §§ 284–286 | stimmt |
| entscheidungsfristStart, entscheidungsfristEnde, gehemmt291 | § 291 | stimmt |
| verfahrenshilfe | § 292 Abs 1 | K1.1 |
| aussichtslosOderMutwillig | § 292 Abs 5 | K2.3 |
| antragNichtVerfrueht | § 292 Abs 7 | K2.4 |
| einzubringenBei, falscheStelleRechtzeitig, antragVollstaendig, fristNeubeginn, widerruf | § 292 | stimmt |
| berichtigung293Moeglich, einkunftsartBerichtigen, berichtigung293b | §§ 293–293b | Tatbestand stimmt; K1.6, K2.1 |
| aenderungZulaessig294, rueckwirkendOhneZustimmung | § 294 | K2.2 |
| zustaendigeBehoerde | § 293/§ 295 Zuständigkeit | stimmt |
| folge295, wartenErlaubt | § 295 Abs 1–3 | stimmt bis auf Verjährung (K1.8) |
| antrag295_4, verjaehrungHindertNicht | § 295 Abs 4 | K2.8 (antrag295_4), sonst stimmt |
| aenderung295aMoeglich | § 295a | Tatbestand stimmt; K2.1 |

Die Wortvergleichstabelle des Autors trifft im Übrigen zu.

## Antworten zu den Fragen 0–12

0. Nichts verloren: Bestandsdatei nur ergänzt (+574/−0), alle NOR-Nummern der Modulköpfe stimmen mit ihr überein. In `B/Beschwerde.lean` nur Kommentare und Schlüssel. In `site/build.py` kommt eine Gruppe dazu, keine entfällt. Die `@key`-Stellen wurden stichprobenweise gegen die Funktionen gelesen; außer § 289 keine Lücke gefunden.
1. Fristen, Zahlen, Bedingungen: siehe Tabelle; Fehler K1.7, K2.4, K2.5.
2.–5. §§ 254–282, 290: K1.2–K1.4, K2.6–K2.8, K3.2.
6. § 289: K3.1.
7. §§ 283–286, 291: K1.5, K2.5; die Fristenden und das Zählen der Hemmung stimmen. § 108 ist als Rechenweg richtig angewandt. § 323c: K1.7, K2.9.
8. § 292: K1.1, K2.3, K2.4. Juristische Personen: `.offen` außerhalb von „schwierig und Mittel fehlen“ ist vertretbar; eine Entscheidung, die das klärt, wurde nicht gefunden (VwGH „BAO § 292 Abs 3“: 0 Treffer). G 7/2015 konnte nicht als Entscheidung zu § 292 bestätigt werden.
9. §§ 293–295a: K1.6, K1.8, K2.1, K2.2, K2.8.
10. `@nicht-modelliert`: K3.3; die übrigen (Verfahrensleitung, Form, Inhalt von Niederschriften, Kammerbestellung, Vergütung) sind tragfähig begründet. Abs 1 Satz 2 von § 264 (Inhalt, Folge § 85) ist vertretbar.
11. Doppelungen: K2.9. §§ 212a und 302 sollten die Module der Pakete 6 und 8 nutzen. Umkehrschlüsse: K1.2, K2.2, K2.3, K2.6, K2.8. Die vier neuen Punkte in `site/befunde.md`: erster K1.2/K4.6, zweiter und dritter in Ordnung, vierter K1.6/K1.8. Keine lokalen Pfade. CORRECTIONS.md: kein veröffentlichtes Ergebnis geändert.
12. Rechtsprechung: K1.1, K1.6, K4.1–K4.6.

**Laienfragen:** acht Fragen, Form (Frage/Antwort, Alltagssprache, klarer Beginn) in Ordnung. Inhaltlich zu ändern: Zahlen trotz Beschwerde (K1.2), Verfahrenshilfe (K1.1), abgeleiteter Bescheid (K1.8), Verböserung (K4.6, Ergänzung). Zurücknahme, Verhandlung später, Vorlageantragsfrist und Säumnis sind in Ordnung.

**Werkzeuge:** `stellen.py --streng` 0 Fehler (16 Warnungen), `hinweise.py --nur-fehler` 0, `zitate.py --offline` OK (mit Lücke K3.4), `verify/zitate_gate.py` ohne Zuwachs, `verify/check_sources.sh --ohne-tests` OK, `verify/kernlogik.py` 0 harte Verstöße, keine doppelten Satznamen innerhalb des Zweigs (zwischen den Paketen: K2.9).

## Nicht geprüft

- Kein Build, keine Mutation, kein Gate; alle Beispielrechnungen nur von Hand bzw. am Code gelesen.
- Zitate in nicht zwischengespeicherten Dokumenten nicht maschinell geprüft (K3.4).
- BFG-Rechtsprechung nicht durchsucht.
- Frühere Fassungen der Normen und Fassungen ab 2027 nicht gesondert gelesen.
- Entscheidungen überwiegend als Rechtssätze gelesen, nicht im Volltext.
- Suche beim VfGH zu § 212a nicht abgeschlossen.
- Die vom Autor genannten überlebenden Mutanten mit Monat 0 nicht nachgestellt.

## Erledigung

Stand 26. Dezember 2026. Jeder Befund ist am Normtext geprüft.

| Befund | Erledigung |
| --- | --- |
| K1.1 | `verfahrenshilfe` mit rechtlichen und tatsächlichen Schwierigkeiten und der Fähigkeit zur Selbstvertretung; eine einfache Rechtsfrage allein ergibt nie `nein`. Spannung (Höchstgericht) mit VfGH G 302/2019 und E 2851/2018, Frage und Befund angepasst. |
| K1.2 | `einbringungsmassnahmenGesperrt` ersetzt `einhebungAufgehalten`; die Beschwerde ist keine Eingabe. Aussetzungsantrag (§ 230 Abs 6), bewilligte Aussetzung, Zahlungserleichterung und Vollstreckungsbescheid sind Eingaben. |
| K1.3 | `nachantragWirksam`: `ja` nur für die Abgabenbehörde, für andere Parteien innerhalb der Frist `offen`. |
| K1.4 | `zunaechstBerichterstatter` nach den aufgezählten Erledigungen; Aufhebung nach § 278 und Erkenntnis `nein`. |
| K1.5 | `giltBeiMassnahmen .p260a` ist `true`. |
| K1.6 | Befund und Befundseite: Rechtsirrtum nicht nach § 293, übernommene offensichtliche Irrtümer aber nach § 293b. |
| K1.7 | Eigener Kalender entfernt, `FinStrG.CovidFristen.kalender2020` verwendet. |
| K1.8 | Zeitgrenze des § 302 mit § 209a Abs 2 (`zeitgrenze302`); `folge295` kennt `.verfristet`; Frage „Ja, grundsätzlich bis zur Verjährung“. |
| K2.1 | §§ 293, 293a, 293b, 294, 295, 295a erhalten die Zeitgrenze als Eingabe; § 293 zusätzlich ein Jahr ab Rechtskraft (`zeit293`). |
| K2.2 | Bloßer Vorbehalt `offen`; `rueckwirkendOhneZustimmung` verlangt Abs 1. |
| K2.3 | `aussichtslosOderMutwillig` ist `Wertung`, außerhalb der Beispiele `offen`. |
| K2.4 | `antragNichtVerfrueht` mit Anlass; bei Säumnis erst nach dem letzten Fristtag. |
| K2.5 | Umbenannt in `ersteNachfristZulaessig`. |
| K2.6 | Ablehnung an falscher Stelle und Fortsetzungsantrag gegen einen Gerichtsbeschluss `offen`. |
| K2.7 | Parameter `andersOderUnterblieben`. |
| K2.8 | `befugt` (§§ 257 oder 259), `zuVerstaendigen` verlangt Zerlegung oder Zuteilung, `erkenntnisGesperrt258`, `gegenstandslos261 .sonst` `offen`; `antrag295_4` verlangt die Form eines Feststellungsbescheids, Antrag vor Rechtskraft `offen`. |
| K2.9 | Eingabe `anhaengig`; hängt das Ende vom Neubeginn ab (30. April oder 1. Mai), `none`. Sätze mit Präfix `bao254_` usw. |
| K3.1 | Neues Modul `BAO/Klaglosstellung289`; Fünfjahresfrist als Höchstfrist (freier Tag `offen`). |
| K3.2 | Unmögliche Eingaben ergeben `none`; `mehrheitsbetrag` verlangt absteigende Beträge. |
| K3.3 | `vorlageantragEinbringung` (§ 249 Abs 1), `wirtschaftlichBeteiligt` und `mittelFehlenJuristisch` (§ 292 Abs 3 und 4), § 295 Abs 4 Satz 4 in `verjaehrungHindertNicht` (Lesart, im Modulkopf genannt). |
| K3.4 | Alle geänderten Module und die Fragen mit `tools/zitate.py` online geprüft. |
| K4.1 | Wortlaut des Rechtssatzes eingesetzt. |
| K4.2 | ECLI und Datum nach den RIS-Datensätzen. Abweichend vom Review: VwGH 2013/13/0090 hat auch einen Rechtssatz `X01` (21. September 2016); er ist jetzt zitiert. |
| K4.3 | Abfragen ohne Absatzangabe wiederholt, Gericht, Suchform und Trefferzahl genannt. |
| K4.4 | § 323c Abs 1 wörtlich. |
| K4.5 | `J00` gestrichen; Stammrechtssatz-Verweise gekennzeichnet. |
| K4.6 | „Im Rahmen derselben Sache“ in Frage, Befund und Modul, mit VwGH Ra 2020/13/0012 und Ra 2024/15/0034. |

**Zitate** (`tools/zitate.py`, online; Zahl der »…«-Zitate je Datei, nicht gefunden: keines): `Beschwerdewirkung254` 6, `Vorlage262` 5, `Gerichtsverfahren268` 0, `Verhandlung274` 1, `Entscheidung278` 3, `Saeumnisbeschwerde283` 1, `Berichtigung293` 1, `Klaglosstellung289` 2, Fragen 0.

**Offen:** VwGH Ra 2025/13/0107.L04 ist nur nach den Normangaben zitiert, der Text nicht gelesen (Abrufgrenze). § 302 wird auch im Paket zu §§ 299 und 302 gerechnet, § 323c auch im Paket zu §§ 323c und 323e; beides beim Zusammenführen vereinheitlichen. Kein `lake build AustrianLawLean`, kein Gate.

**Mutation** (nur geänderte und neue Definitionen, `-j 1`, Stand nach den ergänzten Beispielen):

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| Beschwerdewirkung254 | 79 | 78 | 1 |
| Vorlage262 | 5 | 5 | 0 |
| Gerichtsverfahren268 | 68 | 68 | 0 |
| Verhandlung274 | 15 | 14 | 1 |
| Saeumnisbeschwerde283 | 47 | 47 | 0 |
| Berichtigung293 | 75 | 75 | 0 |
| Klaglosstellung289 | 17 | 17 | 0 |

Beide Überlebenden sind gleichwertig: In `letzterTag323c` steht `tagNr 2020 5 0` (der 30. April) in einem Zweig, der nur erreicht wird, wenn beide Tage dasselbe Ende ergeben; in `nachantragWirksam` ergibt `tagNr 2026 0 1` denselben Stichtag wie der 1. Jänner 2026.
