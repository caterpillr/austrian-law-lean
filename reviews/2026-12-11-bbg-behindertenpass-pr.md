# Review: BBG Behindertenpass (PR), semantische Prüfung

Gegenstand: neue Module `AustrianLawLean/BBG/Behindertenpass.lean`, `BBG/Einschaetzung.lean`, `BBG/Verfahren.lean`,
`BBG/Zusatzeintragungen.lean`, `Fragen/Behindertenpass.lean`, `Faelle/Behindertenpass.lean`. Vorgehen nach
`.agents/skills/semantische-pruefung/SKILL.md`, AGENTS.md Abschnitte 3 und 4, PAKET.md „Häufige Fehler“. Der frühere Review
des Beitragenden wurde nicht herangezogen. Es wurde nichts gebaut (kein lake/lean); Aussagen über Beweise beruhen auf dem Lesen
der Sätze.

Quellen (alle aus dem RIS, Fassung 11. 12. 2026, zusätzlich BBG § 41 in der Fassung vom 1. 3. 2026): BBG §§ 1, 40 bis 48
(NOR40035675, NOR40278486, NOR40263948, NOR40263949, NOR12104729, NOR40263950, NOR40170149, NOR12108190), Einschätzungsverordnung
§§ 1 bis 4 (NOR40121289 bis NOR40121292), Verordnung BGBl. II Nr. 495/2013 §§ 1, 2, 3, 5 (NOR40186879, NOR40186880, NOR40160413,
NOR40186881), VwGVG § 14 (NOR40235308); Rechtssätze VwGH 2007/11/0228 (ECLI:AT:VWGH:2010:2007110228.X01), 2008/11/0083
(ECLI:AT:VWGH:2008:2008110083.X01), Ra 2023/11/0140 (ECLI:AT:VWGH:2025:RA2023110140.L02), Ra 2022/11/0204, Ro 2021/11/0008
(J01, J02), Ra 2020/11/0190, 93/09/0377, Ra 2017/11/0008 (ECLI:AT:VWGH:2017:RA2017110008.L01), Ra 2016/11/0018 (L02, L03),
Ra 2016/11/0158, Ra 2014/11/0109 (ECLI:AT:VWGH:2015:RA2014110109.L03), Ra 2017/11/0055 und 0256.

## Gesamteindruck

Die Normzitate in den Dateiköpfen stimmen wörtlich mit dem RIS-Text überein (geprüft: § 40 Abs 1 und 2, § 42 Abs 1 und 2,
§ 43, § 44, § 45 Abs 2, § 41 Abs 2, § 43 Abs 2, § 45 Abs 1 und 6, § 46, § 48, ESV §§ 1 bis 3, VO § 1 Abs 4 Z 1 lit c, g, h, i,
Z 2 lit a, b, Z 3, VO § 3 Abs 1). Die Rechtssatzzitate stimmen wörtlich; Gericht, Geschäftszahl, Datum und ECLI stimmen. Alle
Schwellen sind richtig als `≤`/`<` übersetzt (50 vH inklusive, 70 vH inklusive, 20 vH inklusive, mehr als 50 km, mehr als
sechs Monate), die Ungleichungsrichtungen der Sätze stimmen mit den Docstrings überein, die Kalenderbeispiele (Wochentage,
Neujahr, 84 Tage, 4. 2./26. 2. 2027, 6. 4. 2027) rechnen nach. Die Funde unten sind überwiegend Überzeichnungen und
Abgrenzungsfragen, kein Fund der Klasse 1.

## Klasse 1 (falsches Recht oder falsche Aussage)

Keine.

## Klasse 2 (irreführend oder Behauptung nicht bewiesen)

### 1. `Zusatzeintragungen`: „jedenfalls einzutragen“ ist eine Mindestregel, das Modell liest sie als abschließend
Datei `BBG/Zusatzeintragungen.lean`, Deklarationen `hoereintragung` (Ausgang `.keine`), `diaet` (`none`), `begleitperson`
(`.nein`), `fahrpreisEintragung` (`false`), `fahrpreis_luecke_genau`, `fahrpreis_luecke_umkehr`, Befund „Die Verordnung deckt § 48
BBG bis auf eine Gruppe“.
Der Einleitungssatz von § 1 Abs 4 der Verordnung lautet „Auf Antrag des Menschen mit Behinderung ist **jedenfalls** einzutragen:“
(im Dateikopf nur als Einleitung des Zitats, nicht ausgewertet). Die aufgezählten Fälle sind damit ein Mindestkatalog; ob
darunter liegende Fälle eingetragen werden dürfen, sagt die Verordnung nicht. Zudem erlaubt § 42 Abs 1 Satz 2 BBG ausdrücklich
„Zusätzliche Eintragungen, die dem Nachweis von Rechten und Vergünstigungen dienen“ auf Antrag; die Fahrpreisermäßigung ist
eine solche Vergünstigung nach § 48 BBG. `fahrpreis_luecke_umkehr` („bekommt die Eintragung nicht“) und der Befund („bekommt die
Eintragung ... außer genau dann“) behaupten mehr, als der Wortlaut hergibt. Ebenso lesen sich `.keine`, `none`, `.nein` als „nicht
einzutragen“, obwohl nur „nicht jedenfalls einzutragen“ feststeht (Verstoß gegen „ehrliche Ergebnistypen“, AGENTS 3.2).
Vorschlag: Im Dateikopf unter `## Spannungen` oder `## Befunde` das „jedenfalls“ benennen; Ergebniskonstruktoren umbenennen
(`keinePflichteintragung`, `nichtJedenfalls`) oder den Docstrings und dem Befund den Zusatz „keine Pflicht nach der Verordnung;
ob § 42 Abs 1 Satz 2 BBG eine Eintragung trotzdem trägt, ist offen“ geben; die Lücke bei § 48 Z 1 als „Pflichteintragung fehlt“
formulieren, nicht als „bekommt nicht“.

### 2. `nicht_dauerhaft_nie` ist als Rechtsprechungssatz bezeichnet, der Rechtssatz sagt es nicht
Datei `BBG/Zusatzeintragungen.lean`, `nicht_dauerhaft_nie` (Docstring „Rechtsprechungssatz (VwGH Ra 2017/11/0008)“, Kopf und
Fall nennen ihn ebenso).
Der Rechtssatz (Ra 2017/11/0008, L01) sagt nur: Aus Rollator und hinkendem Gangbild sei „nicht zwingend abzuleiten“, dass die
Eintragung zu erteilen gewesen wäre, „weil es, wie sich schon aus der Bezeichnung ergibt, auf die Dauerhaftigkeit der
Mobilitätseinschränkung ankommt“. Er bestätigt den Wortlaut der Eintragung („dauerhafter Mobilitätseinschränkung“) und sagt
nichts darüber, dass bei feststehender Nichtdauerhaftigkeit die Eintragung „auch bei einem Fall der Aufzählung“ ausgeschlossen
sei. Nach AGENTS 3.2 („Rechtsprechung vs. Gesetzessatz“, „Wortlauttreue“) gehört eine bloße Wortlautbestätigung in den
Dateikopf, nicht als Rechtsprechungssatz in einen Satz; der Zusatz „auch bei einem Fall der Aufzählung“ ist Folgerung aus dem
Aufbau von Z 3 (Wertung `dauerhaft` als Konjunktionsglied).
Vorschlag: Docstring in „ausgewiesen: setzt die Bezeichnung der Eintragung um (bestätigt durch VwGH Ra 2017/11/0008)“ ändern,
Kopf und Fall entsprechend; das Wort „Rechtsprechungssatz“ streichen. Gleiches gilt eingeschränkt für `aufzaehlung_demonstrativ`
(Ra 2016/11/0018 L02 bestätigt das Wort „insbesondere“; echte Zusatzaussage des Rechtssatzes ist der Gutachtenbedarf, „sofern
nicht die Unzumutbarkeit ... auf der Hand liegt“, den das Modell nicht abbildet): als Anwendung kennzeichnen.

## Klasse 3 (fehlende Grenze, fehlendes Beispiel, fehlende Quelle, nicht mitbewiesener Teil)

### 3. `Einschaetzung`: Rundung nach § 2 Abs 3 wird auf den Gesamtgrad nicht angewandt, Befund und Satz passen nicht zusammen
Datei `BBG/Einschaetzung.lean`, `gesamtgrad`, `mindestensFuenfzig`, `zahl_verfeinert`, Befund „Ab 45 vH sind es 50 vH“.
§ 2 Abs 3 ESV verlangt Zehnersätze für „der Grad der Behinderung“, § 3 Abs 4 des Gutachtens und § 4 Abs 2 verlangen auch den
Gesamtgrad (der Gesamtgrad ist ein Grad der Behinderung). Der Befund liest § 2 Abs 3 als Rundung (45 wird 50). `gesamtgrad`
rechnet aber `min 100 (hoechster + erhoehung)` ohne `festgestellterGrad`: höchster Wert 40, Erhöhung 5 ergibt Gesamtgrad 45,
`50 ≤ 45` ist falsch, nach der eigenen Lesart wäre das Ergebnis 50 vH. `zahl_verfeinert` (Docstring: „entscheidet der Gesamtgrad
... das offene Ergebnis“) gilt für solche Eingaben nur, weil die Ausgabe von `gesamtgrad` ungerundet verglichen wird. Dass die
Einzelwerte `werte` und die `erhoehung` schon Zehnersätze sind, steht nirgends als Annahme (`Annahmen` fehlt).
Vorschlag: entweder `gesamtgrad := festgestellterGrad (min 100 (hoechster werte + erhoehung))` (mit angepasstem Beispiel und
einem Satz 44/45 für den Gesamtgrad) oder im Docstring und unter `## Nicht modelliert` ausdrücklich festhalten, dass Eingaben
in Zehnersätzen vorausgesetzt sind und der Gesamtgrad nicht gerundet wird; im zweiten Fall dem Satz `zahl_verfeinert` die
Voraussetzung `e % 10 = 0` (und Zehnerwerte) geben.

### 4. `diaet`: Überschneidung von lit g (Satz 2) und lit i (Abschnitt 09) nicht abgebildet, genau eine Eintragung je Erkrankung
Datei `BBG/Zusatzeintragungen.lean`, `Diaeterkrankung`, `diaet`, `diaet_grenze`.
Lit g Satz 2 stellt „die Phenylketonurie (PKU) und ähnliche schwere Stoffwechselerkrankungen im Sinne des Abschnittes 09.03.“
der Zöliakie gleich; lit i erfasst „Funktionsbeeinträchtigungen im Sinne der Abschnitte 07 und 09“. Abschnitt 09.03 liegt in
Abschnitt 09, daher kann eine Stoffwechselerkrankung zugleich lit g und lit i erfüllen. Das Modell liefert für
`stoffwechselGleichgehalten` nur `litG`, die Aufzählung ist als einander ausschließend modelliert, und `Option` erlaubt nur eine
Eintragung (eine Person mit Diabetes und Lebererkrankung hat zwei). Der Befund „ab 20 vH“ ist davon nicht berührt, der Typ
verspricht aber eine Eindeutigkeit, die die Verordnung nicht gibt.
Vorschlag: Rückgabe als Menge/Liste der Pflichteintragungen oder Docstring „die Zuordnung zu einer Erkrankung ist Eingabe;
Überschneidung lit g/lit i bei 09.03 nicht modelliert“ unter `## Nicht modelliert`.

### 5. `Pass.eingezogen` und `gueltigAm`: zeitloses Feld, und die Rechtsprechung betrifft etwas anderes
Datei `BBG/Behindertenpass.lean`, `Pass`, `gueltigAm`, Rechtsprechungsabschnitt (Ra 2020/11/0190), Befund „Ein abgelaufener
Pass gilt nicht mehr“.
(a) `eingezogen : Bool` und `mangelAbs44 : Bool` machen `gueltigAm p d` für alle Tage `d ≥ ausgestellt` falsch, auch für Tage
vor der Einziehung. Der Satz `abgelaufen_ungueltig` zeigt die Grenze nur für die Befristung.
(b) Ra 2020/11/0190 sagt, nach Ablauf der Befristung entfalte der Pass „in Bezug auf den darin festgestellten Grad der
Behinderung ... keine Rechtskraftwirkung mehr“. Das ist eine Aussage über die Bindungswirkung des Bescheids (der Pass hat
Bescheidcharakter, § 45 Abs 2), nicht über die Gültigkeit des Ausweises und nicht über den letzten Tag der Befristung. `gueltigAm`
als Umsetzung dieses Rechtssatzes zu bezeichnen, überzeichnet; „bis einschließlich“ ist ausdrücklich Lesart (richtig markiert).
Vorschlag: `eingezogen`/`mangel` als `Option Datum` (ab wann) oder im Docstring „Stand der Prüfung, nicht rückwirkend“; im Kopf den
Rechtssatz ausdrücklich als Rechtskraftwirkung des Grades bezeichnen und `gueltigAm` nur als Lesart des Ablauftags führen.

### 6. Fall und `Behindertenpass`-Befund: „Der Pass hängt an Abs 2“ ist nicht zwingend, die Annahme ist zu glatt
Dateien `Faelle/Behindertenpass.lean` („Der Pass hängt an Abs 2“, `auer_pass`), `BBG/Behindertenpass.lean` Befund „Wer nicht zum
Kreis des Abs 1 gehört, hängt allein an der Ermächtigung des Abs 2“.
Frau Auer hat nach dem Sachverhalt keine Grundlage Z 1 bis 5. Z 1 verlangt aber nur, dass der Grad „nach bundesgesetzlichen
Vorschriften durch Bescheid oder Urteil festgestellt ist“. § 41 Abs 1 Z 3 und § 45 Abs 1 kennen den Antrag auf Einschätzung des
Grades der Behinderung (im Modell `Antragsart.einschaetzung`); ein darauf ergehender Bescheid des Bundesamts ist ein Bescheid
nach § 41, ob er Z 1 erfüllt, ist nicht entschieden. Die Rechtssätze VwGH 2012/11/0088 und 2010/11/0040 (zu § 41 Abs 1) zeigen
Pässe, die „wegen eines entsprechenden Grades der Behinderung“ erteilt werden. Der Fall stellt zwar die Annahme „Abs 2 deckt den
Fall“ klar heraus (gut), aber die Prämisse, dass ohne Abs 2 gar nichts zu holen ist, ist eine ungeprüfte Lesart.
Vorschlag: Als Lesart kennzeichnen (Kopf `## Spannungen` oder `## Nicht modelliert`: „ob ein Einschätzungsbescheid des Bundesamts
selbst Z 1 erfüllt, ist offen“) und die Fall-Aussage entsprechend abschwächen. Ein Issue „Z 1 und Einschätzungsbescheid des
Bundesamts“ wäre angemessen, Fundstellen: RS zu 2012/11/0088, 2010/11/0040, 2007/11/0228 (Bundesamt schätzt nach § 41 Abs 1 Z 1
selbst ein).

### 7. `parkausweis`: „genau dann“ ist im Wortlaut nur als hinreichende Bedingung angelegt
Datei `BBG/Zusatzeintragungen.lean`, `parkausweis`, `parkausweis_oder_abliefern`, Befund „Parkausweis und Ablieferung schließen
aneinander an“.
§ 3 Abs 1 der Verordnung sagt „ist ihm/ihr ein Parkausweis auszustellen“ für den Passinhaber mit der Eintragung; das ist die
Ausstellungspflicht, nicht „genau dann“. `parkausweis = false` darf nicht als „kein Anspruch“ gelesen werden (Berechtigungen
nach § 29b StVO, Antrag; nicht modelliert). `abzuliefern` ist dagegen von § 43 Abs 1a BBG als „wenn die Eintragung oder ein
gültiger Pass nicht mehr vorliegt“ gedeckt und korrekt.
Vorschlag: Im Befund „genau dann“ streichen oder als Modellfestlegung (Lesart) bezeichnen; im Docstring `parkausweis` als
„Pflicht zur Ausstellung nach § 3 Abs 1; weitere Voraussetzungen nach § 29b StVO nicht modelliert“.

## Klasse 4 (Prosa, Stil, kleinere Unschärfen)

### 8. `reisekostenersatz`, `frage_reisekosten`, `auer_reisekosten`: „Ersatz gebührt“ überzeichnet
Dateien `BBG/Verfahren.lean`, `Fragen/Behindertenpass.lean`, `Faelle/Behindertenpass.lean`.
§ 45 Abs 6 Satz 2 schließt den Ersatz bis 50 km aus; Satz 1 verlangt zusätzlich eine Ladung des Sozialministeriumservice im
Zusammenhang mit einem Verfahren auf Ausstellung eines Behindertenpasses und ersetzt „in dem im § 49 KOVG 1957 angeführten
Umfang“. Die Frage antwortet „bei 51 km würde er gebühren“ und der Fall „die Reisekosten sind zu ersetzen“; `reisekostenersatz
51 = true` ist nur „Ausschlussgrund entfällt“. Außerdem sind Straßenkilometer ganzzahlig modelliert (50,4 km?).
Vorschlag: Funktionsname `reisekostenNichtAusgeschlossen` oder Docstring „notwendige, nicht hinreichende Bedingung“; Fragen und
Fall: „der Ausschlussgrund greift nicht; Ladung und Umfang nach § 49 KOVG nicht modelliert“.

### 9. Rechtssatz-Zuschreibungen in `Einschaetzung`
Datei `BBG/Einschaetzung.lean`, Kopf und Docstring `gesamtgrad`.
„Die Erhöhung ist eine Eingabe aus dem Gutachten (VwGH Ra 2017/11/0055)“: Der Rechtssatz handelt von der Erforderlichkeit der
mündlichen Verhandlung und nennt nur, dass von der wechselseitigen Beeinflussung der Gesamtgrad „maßgebend abhängt“; zur
Einordnung der Erhöhung als „Eingabe aus dem Gutachten“ sagt er nichts. Ebenso „Im Modell sind die Einzelwerte deshalb
Eingaben“ zu Ra 2014/11/0109: Der Rechtssatz verlangt die Beurteilung der Parameter innerhalb des Rahmens durch einen
Sachverständigen (§ 4 Abs 1 ESV); dass das Modell sie als Eingabe führt, ist eine Modellentscheidung, keine Aussage des
Rechtssatzes. Vorschlag: „stützt“/„deshalb“ durch „vereinbar mit“ ersetzen und die Fundstelle nicht im Docstring der Definition
als Beleg setzen.

### 10. `kein_altersausschluss` ohne Gehalt, Rechtssatz betrifft das BEinstG
Datei `BBG/Behindertenpass.lean`, `kein_altersausschluss`.
Der Satz enthält kein Alter (der Antragsteller hat kein Altersfeld); er zeigt nur, dass `pruefe` bei 80 vH und Pflegegeld
`.ausstellenAbs1` liefert. Der Stammrechtssatz (VwGH 93/09/0377, 92/08/0035) betrifft den Nachweis nach § 41 Abs 1 bei
Nichtzugehörigkeit zum Kreis der Begünstigten nach BEinstG wegen Alterspension. Der Docstring („ausgewiesen“) ist ehrlich,
der Name aber irreführend. Vorschlag: Satz streichen oder als Beispiel zu `pass_ohne_beguenstigung` zusammenlegen; im Kopf die
Reichweite des Rechtssatzes („Nachweis nach § 41 Abs 1 bleibt bedeutsam“) angeben.

### 11. `inkontinenz_ausserhalb_der_liste`: Rechtssatz vor der Novelle, Einordnung „keine Spiegelstrich“ unbelegt
Datei `BBG/Zusatzeintragungen.lean`, `inkontinenz_ausserhalb_der_liste`, Rechtsprechungsabschnitt.
Ra 2016/11/0018 (L02, L03) ist zur Fassung vor der Novelle BGBl. II Nr. 263/2016 ergangen (im Kopf angemerkt). Das Beispiel
behauptet „fällt unter keinen Spiegelstrich“; nach der heutigen Liste ließe sich eine schwere Durchfallerkrankung auch unter
„erhebliche Einschränkungen der körperlichen Belastbarkeit“ einordnen. Der Rechtssatz L03 entscheidet außerdem, dass die
Unzumutbarkeit bei dem geschilderten Krankheitsbild „geradezu offenkundig“ ist, nicht, dass die Behörde den Fall als „anderen
Grund“ bewerten kann. Vorschlag: Docstring „Eingabe: die Zuordnung zu `erheblicheEinschraenkung` oder `andererGrund` trifft
der Aufrufer; Rechtssatz zur alten Fassung“.

### 12. Hörbehinderung: Befund nennt Grenzen ohne die Lesart
Datei `BBG/Zusatzeintragungen.lean`, Befund erster Punkt.
„Grenzen beidseitig (`hoeren_altersgrenzen`, `kinderschwelle_grenzen`): 9 und 10 Jahre, 13 und 14 Jahre; 89 und 90 vH, 79 und
80 vH“ gilt nur für die Lesart `.beide` (so im Docstring der Sätze); der Befund sollte das sagen, damit niemand die Zahlen für
den Wortlaut hält. Die drei Lesarten sind im Befund selbst richtig dargestellt.

### 13. `sechs_monate_grenze`: AVG § 32 Abs 2 als Maßstab für eine Prognosedauer
Datei `BBG/Einschaetzung.lean`, `nichtNurVoruebergehend`.
§ 32 AVG regelt Fristen für Verfahrenshandlungen; die „mehr als voraussichtlich sechs Monate“ in § 1 Abs 2 BBG sind keine Frist.
Als Lesart ist es richtig gekennzeichnet, die Definition von `ende` (erster Tag ohne Beeinträchtigung) und das Beispiel
(15. 7. ist „genau sechs Monate“) sind in sich stimmig. Vorschlag: im Docstring sagen, dass die Tagesrechnung nicht aus § 32 AVG
folgt, sondern eine Wahl ist, und eine alternative Rechnung (Tage statt Kalendermonate) als Gegenprobe nennen.

## Geprüft und ohne Fund

* § 40 Abs 1: `50 ≤ grad`, Inland, mindestens eine Grundlage; `grenze_fuenfzig`, `fuenfzig_ohne_grundlage`,
  `abs1_braucht_fuenfzig`, `abs1_monoton_im_grad`, `abs1_vorrang` stimmen mit Wortlaut und VwGH 2007/11/0228 überein; „Feststehend
  vor offen“ ist umgesetzt (`kreisAbs1` vor `ermaechtigtAbs2`).
* § 40 Abs 2: Ergebnis `.offen` statt „kein Pass“ ehrlich; `pruefe_beispiele` erreicht alle vier Ausgänge.
* § 42 Abs 2 mit Ro 2021/11/0008: `befristung` richtig (unbefristet bei nicht zu erwartender Änderung, sonst Ermächtigung);
  der Satzname `befristung_nur_wenn_aenderung_moeglich` ist die Kontraposition von § 42 Abs 2 und daher vertretbar.
* § 41 Abs 2: Zusammenspiel von Sperrfrist und offenkundiger Änderung entspricht VwGH 2008/11/0083; Kleene-Logik in
  `offenkundigeAenderung` richtig; die Lesart „Jahr ab dem Rechtskrafttag, Rechnung nach § 32 Abs 2 AVG“ ist im Kopf offen als
  Lesart benannt, der Fall (`auer_sperrfrist`) führt beide Rechnungen vor. § 41 galt in der Fassung vom 1. 3. 2026 in Abs 2
  gleich; kein Stichtagsproblem für Frage und Fall.
* § 46: sechs Wochen, zwölf Wochen und Neuerungsverbot samt Ra 2023/11/0140 richtig; `bbg_frist_nie_kuerzer` und
  `bve_laenger_als_zwei_monate` sind richtig gerichtet und belegt (Zahlenbeispiele gegengerechnet).
* § 48 Z 1 bis 5 und `kreis48`: Wortlaut richtig abgebildet; die Gruppe in `fahrpreis_luecke_genau` ist als Pflichteintragungs-
  Lücke richtig bestimmt (die Überzeichnung betrifft nur Fund 1).
* Fall: Wochentage, Fristen (15. 1. 2027, 4. 1. 2027, 6. 4. 2027) und die VersStG-Verknüpfung (§ 4 Abs 3 Z 9 lit b: Eintragung der
  Unzumutbarkeit im Behindertenpass) stimmen; erfundener Name ist als fiktiv gekennzeichnet.

## Zusammenfassung

Klasse 1: 0. Klasse 2: 2. Klasse 3: 5. Klasse 4: 6.

1. (Kl 2) Zusatzeintragungen: „jedenfalls“ in § 1 Abs 4 VO und § 42 Abs 1 Satz 2 BBG ignoriert; `.keine`/`none`/`false` und „bekommt die Eintragung nicht“ überzeichnen.
2. (Kl 2) `nicht_dauerhaft_nie` als Rechtsprechungssatz bezeichnet; Ra 2017/11/0008 bestätigt nur den Wortlaut („nicht zwingend abzuleiten“).
3. (Kl 3) `gesamtgrad`/`mindestensFuenfzig`/`zahl_verfeinert` wenden die eigene Rundung (45 wird 50) auf den Gesamtgrad nicht an; Zehnersatz-Annahme fehlt.
4. (Kl 3) `diaet`: lit g (09.03) und lit i (Abschnitt 09) überschneiden sich, nur eine Eintragung modelliert.
5. (Kl 3) `Pass`/`gueltigAm`: zeitlose Felder `eingezogen`/`mangelAbs44`; Ra 2020/11/0190 betrifft Rechtskraftwirkung des Grades, nicht Gültigkeit.
6. (Kl 3) Fall und Befund „Pass hängt allein an Abs 2“: Einschätzungsbescheid als Z 1 ungeprüft; als Lesart kennzeichnen.
7. (Kl 3) `parkausweis`: „genau dann“ ist im Wortlaut nur hinreichende Bedingung.
8. (Kl 4) `reisekostenersatz`, Frage und Fall: „gebührt/zu ersetzen“ überzeichnet (Ladung, Umfang § 49 KOVG, ganzzahlige km).
9. (Kl 4) Ra 2017/11/0055 und Ra 2014/11/0109 stützen die Eingabe-Modellierung nicht wörtlich.
10. (Kl 4) `kein_altersausschluss` ohne Altersfeld, Rechtssatz betrifft den Nachweis im BEinstG-Zusammenhang.
11. (Kl 4) `inkontinenz_ausserhalb_der_liste`: Rechtssatz zur Fassung vor 2016, Zuordnung „kein Spiegelstrich“ unbelegt.
12. (Kl 4) Hörbehinderung: Befund nennt Grenzzahlen, die nur für die Lesart `.beide` gelten.
13. (Kl 4) `nichtNurVoruebergehend`: § 32 AVG als Maßstab einer Prognosedauer, Lesart deutlicher kennzeichnen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Zusatzeintragungen.lean`: Neuer Befund „Mindestliste“ (§ 1 Abs 4 der Verordnung „jedenfalls einzutragen“, § 42 Abs 1 Satz 2 BBG); `Hoereintragung.keine`, `diaet` (`none`), `begleitperson` (`.nein`), `fahrpreisEintragung` (`false`) heißen im Docstring „kein Anspruch nach § 1 Abs 4“, nicht „wird nicht eingetragen“; `fahrpreis_luecke_genau`, `fahrpreis_luecke_umkehr`, `fahrpreis_beispiele`, Befund zur Lücke, Hör-Sätze und `Fragen/Behindertenpass.lean` (`frage_hoeren_kind`) entsprechend. Zusätzliche Eintragungen stehen unter `## Nicht modelliert`. Keine Umbenennung von Konstruktoren. |
| 2 | `nicht_dauerhaft_nie` und `aufzaehlung_demonstrativ` ohne „Rechtsprechungssatz“; ausgewiesen aus `unzumutbarW`, Wortlaut „dauerhafter“ und „insbesondere“, bestätigt durch VwGH Ra 2017/11/0008 und Ra 2016/11/0018; Gutachtenbedarf als nicht modelliert genannt (Kopf, Docstrings). |
| 3 | `Einschaetzung.lean`: Zehnersatz-Annahme in `gesamtgrad`, `mindestensFuenfzig`, `zahl_verfeinert` und im Befund; der Befund zu 45 vH betrifft nur `festgestellterGrad`; neues Beispiel der Kette Rundung, Schwelle. Definitionen unverändert, Hypothesen von `zahl_verfeinert` im Befund genannt. |
| 4 | `diaet`: Docstring und `## Nicht modelliert` nennen die Überschneidung von lit g (Abschnitt 09.03) und lit i (Abschnitt 09) und dass eine Eintragung je Gruppe geliefert wird. |
| 5 | `Behindertenpass.lean`: `gueltigAm` als Stichtagsbetrachtung (Lesart); Beispiele für jeden Zweig (`gueltigAm_zweige`); Ra 2020/11/0190 wörtlich als Aussage über die Rechtskraftwirkung des Grades, das Modell wendet sie auf die Gültigkeit an (Anwendung), „einschließlich“ bleibt Lesart. |
| 6 | Kopf-Befund (`Behindertenpass.lean`) und Fall (`Faelle/Behindertenpass.lean`): „Pass hängt an Abs 2“ als Lesart gekennzeichnet, gestützt auf § 41 Abs 1 Z 3 BBG („wenn […] 3. ein Fall des § 40 Abs. 2 vorliegt“); ein früherer Bescheid über den Grad zählt nach Z 1. |
| 7 | „genau dann“ im Befund ersetzt (§ 3 Abs 1 der Verordnung ordnet die Ausstellung an; „keiner ohne“ ist Lesart auf Grundlage von § 43 Abs 1a BBG; § 29b StVO nicht modelliert); Docstring von `parkausweis` und `abzuliefern` (`eintragungZ3` ist die Tatsache der Eintragung, nicht die Wertung); `auer_parkausweis` und Fallprosa angepasst. |
| 8 | `reisekostenersatz`: Docstring nennt Satz 2 (Ausschluss) wörtlich, Satz 1 (Ladung, Umfang nach § 49 KOVG 1957) als nicht modelliert, Kilometer als ganze Zahl (Modellentscheidung); Befund, `frage_reisekosten`, `auer_reisekosten` und Fallprosa angepasst. Funktionsname unverändert. |
| 9 | `Einschaetzung.lean`: Ra 2014/11/0109 und Ra 2017/11/0055 werden nur noch mit ihrem Inhalt wiedergegeben; die Modellierung von Erhöhung und Einzelwerten als Eingaben ist ausdrücklich Modellentscheidung (Kopf, `gesamtgrad`). |
| 10 | `kein_altersausschluss` umbenannt in `alterspensionistin_beispiel`; Rechtssatz VwGH 93/09/0377 betrifft den Nachweis nach § 41 Abs 1 BBG (§ 2 und § 14 Abs 2 BEinstG), Übertragung auf § 40 als Analogie gekennzeichnet. |
| 11 | `inkontinenz_ausserhalb_der_liste`: Rechtssatz zur Fassung vor BGBl. II Nr. 263/2016 (alter § 1 Abs 2 Z 3 der Verordnung), Anwendung; die Behauptung „fällt unter keinen Spiegelstrich“ entfernt, die Zuordnung ist Eingabe des Aufrufers (Kopf, Docstring). |
| 12 | Befund zu den Hörgrenzen: Zahlen gelten für die Lesart `.beide` (Erwachsene und Richtsatzverordnung unabhängig von ihr). |
| 13 | `nichtNurVoruebergehend` und Befund: Maßstab § 32 Abs 2 AVG als Lesart und Wahl des Modells gekennzeichnet (regelt Fristen für Verfahrenshandlungen, nicht die Dauer einer Prognose). |

Weitere Änderungen aus der Prüfung vor dem PR: Kopf von `Faelle/Behindertenpass.lean` ohne eigene Fallnummer; `## Nicht modelliert` in `Behindertenpass.lean` nennt § 55 Abs 5 Satz 2 BBG (`einzuziehen` nimmt das neue Ergebnis als gegeben); Kopf von `Verfahren.lean` nennt den Stand von § 41 (seit 1. 9. 2026, Abs 2 unverändert gegenüber `NOR40163653`); `## Rechtsprechung` in `Verfahren.lean` enthält VfGH G225/2021.
