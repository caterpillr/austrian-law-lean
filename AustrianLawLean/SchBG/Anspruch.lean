import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.SchBG.Hoehe

/-!
# Schülerbeihilfe: Anspruch dem Grunde nach (§§ 1, 1a, 2, 3, 9, 11, 11a, 14 SchBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`). Art. II § 1 (`NOR12128485`), § 1a (`NOR40202727`), § 2 (`NOR40153546`), § 3
(`NOR40173383`), § 9 (`NOR40247490`), § 11 (`NOR40247492`), § 11a (`NOR40247493`), § 14 (`NOR40153551`).
Historisch zum Vergleich: § 3 in der Fassung BGBl. Nr. 640/1994 (`NOR12125568`, Fassung vom 1. Juni 1998) und davor
(`NOR12121086`, Fassung vom 1. Oktober 1993). § 3 Abs 6 in der Fassung BGBl. I Nr. 154/2013 gilt seit 1. September 2013
(§ 26 Abs 17); § 5 (Hinzurechnungen, `NOR12128491`).

Zitate:
* **§ 1 Abs 1 SchBG:** „Schülerbeihilfen im Sinne dieses Bundesgesetzes sind: 1. die Schulbeihilfe (§ 9), 2. die
  besondere Schulbeihilfe (§ 10), 3. die Heimbeihilfe (§ 11), 4. die Fahrtkostenbeihilfe (§ 11a) und 5. die
  außerordentliche Unterstützung (§ 20a).“
* **§ 1a SchBG:** „Zur Gewährung von Schülerbeihilfen sind nach Maßgabe dieses Bundesgesetzes anspruchsberechtigt:
  1. österreichische Staatsbürger, 2. Staatsbürger von Vertragsparteien des Übereinkommens zur Schaffung des
  Europäischen Wirtschaftsraumes (EWR) und von Vertragsparteien des Vertrages zur Gründung der Europäischen
  Gemeinschaft sowie Drittstaatsangehörige, soweit es sich aus diesen Übereinkommen ergibt, 3. nicht vom
  Anwendungsbereich der Z 1 und 2 erfasste Schüler, wenn zumindest ein Elternteil in Österreich durch wenigstens
  fünf Jahre einkommensteuerpflichtig war und in Österreich den Mittelpunkt seiner Lebensbeziehungen hatte, und 4.
  Flüchtlinge im Sinne des Artikels 1 des Abkommens über die Rechtsstellung der Flüchtlinge“ […]
* **§ 2 SchBG:** „Voraussetzung für die Gewährung von Schulbeihilfen und Heimbeihilfen (einschließlich
  Fahrtkostenbeihilfen) ist außer den in §§ 1a, 9, 11 und 11a genannten Bedingungen, dass der Schüler 1. bedürftig
  ist und 2. den Schulbesuch, für den Schülerbeihilfe beantragt wird, vor Vollendung des 35. Lebensjahres begonnen
  hat; diese Altersgrenze erhöht sich für Selbsterhalter im Sinne des § 12 Abs. 2 Z 2 und 3 a) um ein weiteres Jahr
  für jedes volle Jahr, in dem sie sich länger als vier Jahre zur Gänze selbst erhalten haben, sowie b) um die
  Hälfte der Zeit, die sie Kinder auf Grund einer gesetzlichen Verpflichtung bis zum vollendeten zweiten Lebensjahr
  gepflegt und erzogen haben, höchstens jedoch um insgesamt fünf Jahre.“
* **§ 3 Abs 1 SchBG:** „Maßgebend für die Bedürftigkeit im Sinne dieses Bundesgesetzes sind 1. Einkommen 2.
  Familienstand und 3. Familiengröße des Schülers, seiner Eltern und seines Ehegatten oder eingetragenen Partners.“
* **§ 3 Abs 6 Satz 1 SchBG:** „Einkünfte aus Erwerbstätigkeit eines Schülers sowie seines Ehegatten oder
  eingetragenen Partners sind zur Beurteilung der Bedürftigkeit nicht heranzuziehen, wenn vor der ersten
  Zuerkennung von Schul- oder Heimbeihilfe (einschließlich Fahrtkostenbeihilfe) die Berufstätigkeit zur Aufnahme
  oder Intensivierung des Schulbesuches für mindestens ein Jahr aufgegeben wurde.“
* **§ 3 Abs 6 Satz 1 SchBG, Fassung BGBl. Nr. 640/1994 (historisch):** „Einkünfte aus Erwerbstätigkeit eines
  Schülers sowie seines Ehegatten sind zur Beurteilung der Bedürftigkeit nicht heranzuziehen, wenn vor der ersten
  Zuerkennung von Schulbeihilfe die Berufstätigkeit zur Aufnahme oder Intensivierung des Schulbesuches für
  mindestens ein Jahr aufgegeben wurde.“
* **§ 3 Abs 6 Satz 2 SchBG:** „Steuerfreie Einkünfte gemäß § 5 Z 1 und 3 sind zur Beurteilung der Bedürftigkeit
  nicht heranzuziehen, wenn ab der Zuerkennung von Schul- oder Heimbeihilfe (einschließlich Fahrtkostenbeihilfe)
  mindestens ein Jahr kein Einkommen mehr bezogen wird.“
* **§ 9 Abs 1 SchBG:** „Schulbeihilfe gebührt nach Maßgabe dieses Bundesgesetzes für den Besuch einer mittleren
  oder höheren Schule ab der 10. Schulstufe oder von in Semester gegliederten Sonderformen als ordentlicher Schüler
  oder einer Schule für medizinische Assistenzberufe im Rahmen einer Ausbildung in der medizinischen
  Fachassistenz.“
* **§ 11 Abs 1 SchBG (Auszug):** „Heimbeihilfe gebührt nach Maßgabe dieses Bundesgesetzes für den Besuch einer
  Polytechnischen Schule, einer Sonderschule oder einer mittleren oder höheren Schule ab der 9. Schulstufe als
  ordentlicher Schüler sowie für den Besuch einer in § 9 Abs. 1 genannten Schule als ordentlicher Schüler, wenn der
  Schulbesuch außerhalb des Wohnortes der Eltern erfolgt, weil 1. dieser Wohnort vom Schulort soweit entfernt ist,
  daß der tägliche Hin- und Rückweg nicht zumutbar ist und die Aufnahme in eine gleichartige öffentliche Schule,
  bei der der Hin- und Rückweg zumutbar wäre, nicht möglich war, oder“ […]
* **§ 11a Abs 1 SchBG:** „Bezieher von Heimbeihilfen haben Anspruch auf eine Fahrtkostenbeihilfe von 142 Euro
  (Anm. 1) .“ (ab 1. September 2026: 178 Euro, siehe `SchBG/Hoehe.lean`)
* **§ 14 Abs 1 und 4 SchBG:** „Anträge auf Gewährung von Beihilfen können jederzeit eingebracht werden. Die
  Fahrtkostenbeihilfe gemäß § 11a bedarf keines besonderen Antrages.“ […] „(4) Unvollständige Anträge sind zur
  Ergänzung zurückzustellen; bis zum Ablauf des Unterrichtsjahres nicht ergänzte Anträge gelten als
  zurückgezogen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

* **2411 d.B. XXIV. GP** (Regierungsvorlage zu BGBl. I Nr. 154/2013, die § 2 neu fasste), Erläuterungen „Zu Z 3
  (§ 2)“: „Hinaufsetzen der Altersgrenze von 30 bzw. max. 35 auf 35 bzw. max. 40 Jahre.“ Im Gesetzestext der
  Vorlage steht „höchstens jedoch um insgesamt fünf Jahre“ nach lit. b auf der Ebene der Z 2, nicht in lit. b. Beides
  trägt die Lesart, dass die fünf Jahre für lit. a und b zusammen gelten (`erhoehungHalbmonate`,
  `altersgrenze_hoechstens_vierzig`). Quelle: parlament.gv.at.

## Rechtsprechung

* **VwGH 18. 1. 1999, 98/10/0380** (ECLI:AT:VWGH:1999:1998100380.X01), zur Fassung BGBl. Nr. 640/1994: »Das Erfordernis der Aufgabe der Berufstätigkeit als Voraussetzung für die Nichtheranziehung von Einkünften eines Schülers sowie seines Ehegatten gemäß § 3 Abs 6 Schülerbeihilfengesetz idF der Nov BGBl 1994/640 ist nicht auf eine Aufgabe der Berufstätigkeit des Schülers allein beschränkt. Vielmehr sind die Einkünfte aus der Erwerbstätigkeit des Ehegatten nur dann nicht zur Beurteilung der Bedürftigkeit heranzuziehen, wenn (auch) der Ehegatte die Berufstätigkeit aufgegeben hat«. Dazu X02: Ein Schüler, (`ECLI:AT:VWGH:1999:1998100380.X00`) »der selbst nie über eigenes Einkommen verfügt hat, dessen Ehegatte aber Einkünfte bezieht«, muss sich (`ECLI:AT:VWGH:1999:1998100380.X00`) »diese Einkünfte des Ehegatten bei der Berechnung
  des Anspruches auf Schülerbeihilfe anrechnen lassen«. Das geht über den Wortlaut hinaus, der offen lässt, wessen
  Berufstätigkeit aufgegeben sein muss: **Rechtsprechungssatz** `vwgh_ehegatte_muss_selbst_aufgeben`. Der erste Satz
  von § 3 Abs 6 ist seither nur um den eingetragenen Partner und die Heimbeihilfe ergänzt; dass der Rechtssatz für
  die geltende Fassung weiter gilt, ist eine **Anwendung**.
* **VwGH 18. 4. 1994, 92/10/0434** (ECLI:AT:VWGH:1994:1992100434.X02): »Es entspricht dem Konzept des SchBeihG -
  insbesondere § 12 Abs 5 Z 1 SchBeihG -, als eines der Kriterien der Bedürftigkeit des Schülers - im Wege der
  Berücksichtigung des zumutbaren Unterhaltes - das Einkommen der Eltern heranzuziehen.« Quelle für die Lesart,
  dass die Bedürftigkeit nach § 2 Z 1 an der Rechnung des § 12 hängt (siehe `SchBG/Hoehe.lean`).
* **BVwG 29. 6. 2026, W128 2344811-2** (ECLI:AT:BVWG:2026:W128.2344811.2.00, Verwaltungsgericht, keine Revision zugelassen) zu
  § 3 Abs 6 Satz 1: Wer seit Oktober 2024 durchgehend einer geringfügigen Tätigkeit nachgeht, hat die Berufstätigkeit nicht
  aufgegeben: „Eine Einschränkung auf bloß geringfügige Einkommen ist damit ausgeschlossen.“ und „Damit wurde die
  Berufstätigkeit nicht im Sinne des § 3 Abs. 6 SchBeihG aufgegeben.“ Das Gericht verweist auf ErläutRV 1593 BlgNR 18. GP 6
  (Wortlaut unten, Materialien). Zu „für mindestens ein Jahr“ als Prognose oder Tatsache sagt die
  Entscheidung nichts. Im Modell ist `aufgegeben` eine Tatsache (`ausserBetracht_ausgaenge`: `aufgegeben = false` heißt
  `nein`, gleich was Zweck und Dauer sind).
* **BVwG 24. 3. 2026, W277 2316443-1** (ECLI:AT:BVWG:2026:W277.2316443.1.00, Verwaltungsgericht): „Entscheidendes
  Element hierbei ist, dass die Erwerbstätigkeit zur Aufnahme (oder Intensivierung) des Schulbesuchs aufgegeben
  werden muss.“ Wer aus gesundheitlichen Gründen schon über ein Jahr vor dem Schulbesuch aufgehört hat, fällt nicht
  unter § 3 Abs 6. Im Modell ist der Zweck der Aufgabe deshalb ein eigenes Merkmal (`zurAufnahmeDesSchulbesuchs`).
* **BVwG 14. 10. 2025, W203 2309164-1** (ECLI:AT:BVWG:2025:W203.2309164.1.00, Verwaltungsgericht) zu § 11 Abs 1:
  Seit BGBl. I 54/1999 gebührt Heimbeihilfe, „wenn der Schulbesuch außerhalb des Wohnortes der Eltern erfolgt“;
  früher musste die Schülerin außerhalb des Wohnortes der Eltern wohnen. „Damit wurde der Normtext nach Ansicht
  des Bundesverwaltungsgerichts inhaltlich (und nicht nur sprachlich) verändert.“ Das Gericht ließ die Revision
  zu, weil Rechtsprechung des VwGH zur geltenden Fassung fehlt. Im fortgesetzten Verfahren (**BVwG 21. 5. 2026,
  W203 2309164-2**, ECLI:AT:BVWG:2026:W203.2309164.2.00) war der Weg zumutbar; abgestellt wurde auf die
  öffentlichen Verkehrsmittel; nach den Durchführungsrichtlinien des Ministeriums von 2014 (S. 15, so zitiert in
  der Entscheidung; ein Erlass, der Gerichte nicht bindet) gilt eine Dauer von „durchschnittlich mehr als zwei
  Stunden“ als nicht zumutbar, und „für die Zumutbarkeitsprüfung“ sei „ausschließlich die reine Fahrtzeit
  maßgeblich“. Dafür zieht das Gericht, weil höchstgerichtliche Entscheidungen fehlen, „als Auslegungshilfe die
  Judikatur zur Frage der Auswärtigkeit von Studierenden nach dem Studienförderungsgesetz“ heran (eine Analogie
  des Gerichts). Das Modell fragt ebenfalls nicht danach, wo die Schülerin wohnt: Der auswärtige Schulbesuch ist
  eine `Wertung` (Feld `auswaerts`), für Z 1 gebildet mit `auswaertsNachZ1` aus der Wertung, ob der Weg
  unzumutbar ist, und der Tatsache, ob eine nähere Schule möglich war; Zwei-Stunden-Grenze und reine Fahrtzeit sind nicht
  modelliert. Zur Frage, ob „ab der 9. Schulstufe“ auch für die Sonderschule gilt (Annahme 3), sagt keine der
  sechs Entscheidungen des BVwG, die die Abfrage nach der Norm § 11 liefert, etwas (die vier hier nicht
  zitierten gelesen auf der RIS-Webseite am 11. 12. 2026; W277 2316443-1 oben, W128 2235160-2 in
  `SchBG/Hoehe.lean`).
* Abfragen: `ris.py judikatur "SchBeihG 1983 §2" --gericht Vwgh` (11 Treffer zu älteren Fassungen, zehn zur
  Bedürftigkeit nach § 2 Abs 1 Z 1, einer, 96/10/0108, zu § 2 Abs 1 Z 3 alter Fassung), `"SchBeihG 1983 §9"` und `"SchBeihG 1983 §11"` beim VwGH (0 Treffer), Volltext
  „Schülerbeihilfengesetz“ beim VwGH (2 Treffer, 98/10/0380). **Zu § 1a** (13. 12. 2026): `"SchBeihG 1983 §1a"` beim VwGH
  0 Treffer, beim BVwG einer (W203 2309164-2, oben): Er gibt § 1a nur im Wortlaut wieder und entscheidet nichts zu Z 3. Zu
  „den Mittelpunkt seiner Lebensbeziehungen hatte“ liefert die Abfrage keine Rechtsprechung. Zu § 3 (13. 12. 2026): `"SchBeihG 1983 §3"` beim BVwG
  sechs Entscheidungen; fünf davon im Volltext auf „mindestens ein Jahr“ und „Intensivierung“ durchsucht (W128 2344811-2 und
  W277 2316443-1 behandeln § 3 Abs 6, die übrigen drei nicht). Zur Bedeutung von »Mittelpunkt der Lebensbeziehungen« in
  anderen Gesetzen: § 1 Abs 7 und 8 MeldeG (Hauptwohnsitz: »bei einer Gesamtbetrachtung der beruflichen, wirtschaftlichen und
  gesellschaftlichen Lebensbeziehungen«, Kriterien Aufenthaltsdauer, Arbeitsplatz, Wohnsitz der Familie) mit dem
  Rechtssatz VwGH Ro 2016/01/0011 (ECLI:AT:VWGH:2017:RO2016010011.J05), der Aufenthalt und Absicht verlangt; § 2 Abs 8 FLAG
  sagt „Mittelpunkt der Lebensinteressen“ („zu dem sie die engeren persönlichen und wirtschaftlichen Beziehungen hat“). Beides
  steht nicht in § 1a SchBG und bindet dort nicht (Analogie); es stützt nur, dass der Mittelpunkt eine Gesamtbeurteilung ist,
  also eine `Wertung`.
* **1593 d.B. XVIII. GP** (Regierungsvorlage zu BGBl. Nr. 640/1994, die § 3 Abs 6 schuf), Erläuterungen
  ‚(§ 3 Abs. 4 bis 6)‘, S. 6: ‚Durch die Formulierung des Abs. 6 soll klarer zum Ausdruck gebracht werden, daß sämtliche
  Einkommen, die jemand als berufstätiger Schüler bezogen hat, für die Beurteilung der sozialen Bedürftigkeit keine Rolle
  spielen, sofern er die Berufstätigkeit aus schulischen Gründen aufgegeben hat. Neben Einkommen aus Berufstätigkeit kann
  dies zB auch sein: Karenzgeld, Arbeitslosengeld, Notstandshilfe, Sonderunterstützungen.‘ Und: ‚Ferner ist auch
  sicherzustellen, daß eine derartige Berücksichtigung nur dann stattfindet, wenn kein Einkommen während des Bezugs der
  Schülerbeihilfe bezogen wird.‘ Der Ausschussbericht (1774 d.B.) sagt zu Abs 6 nichts. Quelle: parlament.gv.at, gelesen
  am 24. 12. 2026.
* **Stand der Suche (Issue #947, teilweise): „für mindestens ein Jahr“ als Prognose oder Tatsache.** Die frühere Fassung
  (§ 3 Abs 4, `NOR12121086`) kannte keine Jahresfrist; die Erläuterungen ‚(§ 3 Abs. 4 bis 6)‘ erklären sie nicht. Eine
  gleich gebaute Bestimmung stand in § 12 Abs 3 StudFG 1992 (Fassung vom 1. Oktober 1994, `NOR12125510`: „aus
  Studiengründen für mindestens ein Jahr aufgegeben wurde“). Abfragen beim VwGH (24. 12. 2026): `"SchBeihG §3"`
  (19 Treffer, außer 98/10/0380 zu Fassungen vor 1994; am 31. 12. 2026 alle 19 Rechtssätze auf § 3 Abs 6 durchgesehen:
  nur die zwei zu 98/10/0380 nennen Abs 6 oder einen Ehegatten), `"StudFG §12"` (10 Treffer in den Rechtssätzen, keiner zur
  Jahresfrist des Abs 3), Entscheidungstexte ‚Studiengründen UND aufgegeben UND Berufstätigkeit‘ (1 Treffer) und
  ‚Studienbeihilfe UND Berufstätigkeit UND aufgegeben‘ (3 Treffer, keiner zu § 12 Abs 3). Die Frage bleibt offen, die
  Dauer bleibt eine `Wertung`.

## Befunde

* **Schulbeihilfe erst ab der 10. Schulstufe, Heimbeihilfe schon ab der 9. (`schulstufe_grenzen`):** Wer in der
  9. Schulstufe (etwa im ersten Jahr einer HAK) auswärts wohnt, kann Heimbeihilfe, aber keine Schulbeihilfe
  bekommen; in der Polytechnischen Schule gibt es nie Schulbeihilfe (`poly_nur_heim`).
* **Altersgrenze 35, höchstens 40 (`altersgrenze_beidseitig`, `altersgrenze_hoechstens_vierzig`):** Für jeden
  Selbsterhalter liegt die Grenze bei höchstens 40 Jahren, gleich wie lange er sich selbst erhalten und Kinder
  betreut hat. Ohne Selbsterhalt bleibt sie bei 35 Jahren, auch mit Kindern (`kinder_ohne_selbsterhalt`).
* **Der Ehegatte muss selbst aufgeben (`vwgh_ehegatte_muss_selbst_aufgeben`):** Gibt nur die Schülerin ihren Beruf
  auf, zählen die Einkünfte ihres Ehemanns weiter (VwGH 98/10/0380 zur Fassung 1994, Rechtsprechungssatz; für die
  geltende Fassung Anwendung). Der Lean-Satz entfaltet nur die Umsetzung in `einkuenfteZaehlen` (ausgewiesen).
* **Fahrtkostenbeihilfe nur mit Heimbeihilfe (`fahrtkosten_nur_mit_heim`, ausgewiesen):** ohne Heimbeihilfe
  keine Fahrtkostenbeihilfe; sie braucht keinen eigenen Antrag (§ 14 Abs 1 Satz 2).
* **Eigene Karenz- und Arbeitslosengelder ohne Berufsaufgabe (`wortlaut_und_modell_verschieden`):** § 3 Abs 6 Satz 2
  nimmt die steuerfreien Bezüge des Schülers nach § 5 Z 1 und 3 aus, wenn ab der Zuerkennung mindestens ein Jahr kein
  Einkommen mehr bezogen wird, ohne eine Berufsaufgabe zu nennen. Die Materialien nennen diese Bezüge im Zusammenhang mit
  der Aufgabe, und BVwG W128 2344811-2 versteht Abs 6 danach (zu Erwerbseinkommen). Ohne Aufgabe bleibt das Ergebnis offen.
* **§ 1a Z 3 fängt auf (`z3_faengt_auf`):** Wer nach Z 2 nicht berechtigt ist, kann es über einen Elternteil sein,
  der fünf Jahre in Österreich einkommensteuerpflichtig war und dort den Mittelpunkt seiner Lebensbeziehungen hatte. Die
  fünf Jahre sind eine Tatsache (`fuenfJahreSteuerpflichtig`), der Mittelpunkt eine Wertung
  (`mittelpunktLebensbeziehungen`): Steht fest, dass die fünf Jahre fehlen, ist Z 3 `nein`, auch wenn der Mittelpunkt offen
  ist; sonst entscheidet der Mittelpunkt (`anspruchsberechtigt_ausgaenge`).
* **Offen heißt wirklich offen (`grund_monoton_exakt`, `ausserBetracht_monoton_exakt`):** Entscheidet man eine offene Wertung
  des Antrags (Z 2, Mittelpunkt, auswärtiger Schulbesuch, Bedürftigkeit), verfeinert sich jede der drei Beihilfen, und eine
  Beihilfe ist nur dann offen, wenn die Wertungen sie in die eine oder andere Richtung entscheiden können. Ebenso für die
  Frage, ob die Erwerbseinkünfte einer Person außer Betracht bleiben.

**Annahmen (Lesarten):** (1) Alter und Zeiten in ganzen Monaten; die Altersgrenze gilt als eingehalten, wenn das
Alter bei Beginn des Schulbesuchs in vollendeten Monaten unter der Grenze liegt. Die Hälfte der Pflegezeit nach
§ 2 Z 2 lit. b wird in halben Monaten exakt gerechnet (Vergleich verdoppelt). Die fünf Jahre gelten für lit. a und
b zusammen (Materialien oben). (2) „Bedürftig“ (§ 2 Z 1) ist eine `Wertung`; aus der Rechnung in
`SchBG/Hoehe.lean` folgt sie mit `beduerftigNachRechnung`. Die Zumutbarkeit des Schulwegs (§ 11 Abs 1 Z 1) und der
Zweck der Berufsaufgabe (§ 3 Abs 6) sind `Wertung`en, ebenso, ob die Berufstätigkeit „für mindestens ein Jahr“ aufgegeben
wurde (Lesart: Der Wortlaut sagt nicht, ob das rückblickend oder vorausblickend gemeint ist, und auch die Erläuterungen
1593 d.B. sagen es nicht; bei Antragstellung zu Beginn des
Schulbesuchs kann das Jahr noch nicht vergangen sein, dann ist es eine Prognose, sonst eine Tatsache; zu dieser Frage keine
Rechtsprechung gefunden, Stand der Suche unter Materialien). (3) § 11 Abs 1: „ab der 9. Schulstufe“ gilt für alle drei
Schularten des ersten Satzteils (auch die Sonderschule), und die Bedingung „wenn der Schulbesuch außerhalb des
Wohnortes der Eltern erfolgt“ gilt für beide Satzteile. Der Satzbau lässt auch zu, sie nur auf die Schulen nach § 9
Abs 1 zu beziehen; das Modell folgt (eigene Lesart; Materialien zur Novelle BGBl. I 54/1999 gibt es nach BVwG
W203 2309164-1 nicht) dem Zweck der Heimbeihilfe und § 12 Abs 9 Z 4 („wenn die Voraussetzungen des
§ 11 Abs. 1 zutreffen“ meint dort den auswärtigen Schulbesuch). (4) § 1a Z 2: Der Vorbehalt „soweit es sich aus
diesen Übereinkommen ergibt“ gilt im Modell auch für EWR- und EU-Staatsbürger (eine `Wertung`); der Satzbau lässt
auch zu, ihn nur auf Drittstaatsangehörige zu beziehen. § 24a nennt als durch § 1a Z 2 umgesetzt auch die
Richtlinie 2004/38/EG über das Recht der Unionsbürger, sich im Hoheitsgebiet der Mitgliedstaaten frei zu bewegen und
aufzuhalten; was daraus für die Frage folgt, ist nicht geprüft (Wertung `offen`, wo nicht entschieden). (5) § 1a Z 3:
Beide Merkmale („durch wenigstens fünf Jahre einkommensteuerpflichtig war“ und „den Mittelpunkt seiner Lebensbeziehungen
hatte“) müssen bei **demselben** Elternteil vorliegen („zumindest ein Elternteil … war und … hatte“). Das Modell hat dafür
eine Eingabe je Merkmal; sind die Eltern verschieden gelagert, gibt man die Angaben des Elternteils ein, bei dem beides am
ehesten zutrifft (Lesart; mit zwei getrennten Eingaben ließe sich sonst die Steuerpflicht des einen mit dem Mittelpunkt des
anderen verbinden). Auf welchen Zeitpunkt sich „war“ und „hatte“ beziehen und ob die fünf Jahre zusammenhängen müssen, sagt der Text nicht;
das Modell nimmt die Angaben als gegeben.

## Nicht modelliert

* § 1b (Schulbegriff, außerordentliche Schüler, Semester-Sonderformen) steht in `SchBG/Schulbegriff.lean`,
  § 11 Abs 1 Z 3, 4 und letzter Satz in `SchBG/Heimgruende.lean`. `grund` ruft beide nicht auf: Seine Eingaben
  `schulart`, `ordentlicherSchueler` und `auswaerts` werden dort bestimmt.
  **Für in Semester gegliederte Sonderformen gilt das Ergebnis von `grund` zur Schulstufe nicht:** `grund` hat dafür keine Eingabe
  und prüft die Schulstufe; maßgeblich ist `SchBG.Schulbegriff.schuleFuerSchulbeihilfeMitSemester` bzw.
  `schuleFuerHeimbeihilfeMitSemester`.
* Was „zur Gänze selbst erhalten“ heißt (§ 12 Abs 2 Z 2 und 3) und die Anrechnung von Präsenz-, Ausbildungs- und
  Zivildienst: Eingaben.
* § 1a Z 2 („soweit es sich aus diesen Übereinkommen ergibt“): Eingabe als `Wertung`; Z 3: die fünf Jahre als Tatsache
  (ob die Einkommensteuerpflicht nach § 1 EStG 1988 bestand, prüft das Modell nicht), der Mittelpunkt der Lebensbeziehungen als
  `Wertung`.
* Verfahren (§§ 13 bis 16) stehen in `SchBG/Verfahren.lean`, Erhöhung, Wegfall, Meldung und Minderung (§§ 17 bis 20) in
  `SchBG/Aenderung.lean`, Unterstützung, Rückzahlung und Strafe (§§ 20a, 21, 23) in `SchBG/Rueckzahlung.lean`.
  Nicht modelliert: Gebührenfreiheit (§ 22), Schulversuche zur neuen Oberstufe (§ 23b), Schlussbestimmungen (§§ 24
  bis 26) außer als Stichtage.
* § 1 Abs 2 (die Beihilfe berührt den Unterhaltsanspruch nicht), § 3 Abs 2 (maßgeblich ist der Zeitpunkt der
  Antragstellung: die Eingaben gelten für diesen Zeitpunkt), § 12 Abs 2 letzter Satz (Präsenz-, Ausbildungs- und Zivildienst zählen zum Selbsterhalt: Eingabe).

* § 3 Abs 6 Satz 2: welche Bezüge unter § 5 Z 1 und 3 fallen (Eingabe: es geht um einen solchen Bezug); die Fassungen
  vor dem 1. September 2013 (`none`), von denen jene ab 1994 noch Kapitalerträge bis zu einem Höchstbetrag ausnahmen;
  ein Einkommen, das während des Bezugs der Beihilfe wieder begonnen wird, bei Satz 1 (BVwG W128 2344811-2 wendet den
  zweiten Satz der oben zitierten Erläuterungen auch auf ihn an; das ist nicht modelliert).

## Spannungen

### Einkünfte des Ehegatten zählen, solange nur die Schülerin den Beruf aufgibt
**Art:** Höchstgericht

**Wortlaut:** § 3 Abs 6 Satz 1 SchBG „Einkünfte aus Erwerbstätigkeit eines Schülers sowie seines Ehegatten oder
eingetragenen Partners sind zur Beurteilung der Bedürftigkeit nicht heranzuziehen, wenn vor der ersten Zuerkennung
von Schul- oder Heimbeihilfe (einschließlich Fahrtkostenbeihilfe) die Berufstätigkeit zur Aufnahme oder
Intensivierung des Schulbesuches für mindestens ein Jahr aufgegeben wurde.“ (`NOR40173383`); der Satz sagt nicht,
wessen Berufstätigkeit aufgegeben sein muss.

**Rechtsprechung:** VwGH 18. 1. 1999, 98/10/0380 (zur Fassung BGBl. Nr. 640/1994, die in der Frage, wessen
Berufstätigkeit aufgegeben sein muss, gleich lautet; seither kamen der eingetragene Partner und die Heimbeihilfe
dazu): „Vielmehr sind
die Einkünfte aus der Erwerbstätigkeit des Ehegatten nur dann nicht zur Beurteilung der Bedürftigkeit
heranzuziehen, wenn (auch) der Ehegatte die Berufstätigkeit aufgegeben hat“.

**Modell:** folgt dem VwGH (`einkuenfteZaehlen`). Die Lesart, nach der die Aufgabe durch die Schülerin beide
Einkünfte ausnimmt (`einkuenfteNachSchuelerAufgabe`), gibt im Beispiel ein anderes Ergebnis:
`andere_lesart_und_vwgh_verschieden`.

### Steuerfreie eigene Bezüge: Der Satz verlangt keine Berufsaufgabe, das BVwG liest § 3 Abs 6 im Ganzen so
**Art:** Einschränkung

**Wortlaut:** § 3 Abs 6 Satz 2 SchBG (`NOR40173383`) nimmt steuerfreie Einkünfte gemäß § 5 Z 1 und 3 aus, „wenn ab der Zuerkennung von Schul- oder Heimbeihilfe (einschließlich Fahrtkostenbeihilfe)
mindestens ein Jahr kein Einkommen mehr bezogen wird“; eine Berufsaufgabe nennt er nicht.

**Rechtsprechung:** BVwG 29. 6. 2026, W128 2344811-2 (ECLI:AT:BVWG:2026:W128.2344811.2.00, Punkt 3.1.3): »Nach den
Gesetzesmaterialien wird durch § 3 Abs. 6 SchBeihG klar zum Ausdruck gebracht, dass sämtliche Einkommen, die jemand als
berufstätiger Schüler bezogen hat, ausschließlich nur dann bei der Beurteilung der sozialen Bedürftigkeit keine Rolle
spielen, wenn er die Berufstätigkeit aus schulischen Gründen aufgegeben hat.« Der Fall betraf ein geringfügiges
Erwerbseinkommen, nicht steuerfreie Bezüge; für diese ist die Übertragung eine **Analogie**.

**Modell:** ohne feststehende Berufsaufgabe offen (`steuerfreieZaehlen`); nach dem Wortlaut allein fielen die Bezüge weg:
`wortlaut_und_modell_verschieden`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 3, 9, 11, 11a, 14 SchBG; VwGH 98/10/0380 (Spannung zu § 3 Abs 6); Materialien 2411 d.B. XXIV. GP (Altersgrenze höchstens 40) | `schulstufe_grenzen`, `altersgrenze_hoechstens_vierzig`, `vwgh_ehegatte_muss_selbst_aufgeben`, `z3_faengt_auf`, `anspruchsberechtigt_ausgaenge`, `grund_einzelwerte`, `grund_monoton_exakt`, `ausserBetracht_monoton_exakt`, `beduerftigNachRechnung`, `ohne_jahr_zaehlt`, `fremde_nie_sicher_ausgenommen`

namespace AustrianLawLean.SchBG.Anspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Anspruchsberechtigte (§ 1a) -/

/-- § 1a Z 1 bis 4: Staatsbürgerschaft und Stellung des Schülers. Lesart (Kopf, Annahme 4): der Vorbehalt der Z 2
    gilt auch für EWR- und EU-Staatsbürger. -/
inductive Stellung where
  /-- Z 1 -/
  | oesterreicher
  /-- Z 2: EWR- oder EU-Staatsbürger; ob „es sich aus diesen Übereinkommen ergibt“, ist eine Wertung. -/
  | ewrOderEu (ergibtSichAusUebereinkommen : Wertung)
  /-- Z 2: Drittstaatsangehöriger, soweit es sich aus den Übereinkommen ergibt (Wertung). -/
  | drittstaatUebereinkommen (ergibtSich : Wertung)
  /-- weder Z 1 noch Z 2 noch Z 4 (für Z 3 siehe `anspruchsberechtigt`) -/
  | sonst
  /-- Z 4: Flüchtling im Sinne der Genfer Flüchtlingskonvention. -/
  | fluechtling
  deriving DecidableEq, Repr

/-- Wahr wird `ja`, falsch `nein`. -/
def ausBool (b : Bool) : Wertung := if b then .ja else .nein

/-- `ausBool` ist `Wertung.ofBool` (Brücke zur Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem ausBool_eq_ofBool (b : Bool) : ausBool b = Wertung.ofBool b := by cases b <;> rfl

/-- § 1a Z 3: Der Elternteil „durch wenigstens fünf Jahre einkommensteuerpflichtig war“ (Tatsache) „und in Österreich den
    Mittelpunkt seiner Lebensbeziehungen hatte“ (Wertung). Beide Merkmale gelten für denselben Elternteil (Kopf,
    Annahme 5). Steht fest, dass die fünf Jahre fehlen, ist das Ergebnis `nein`, auch wenn der Mittelpunkt offen ist
    (Kleene-`und`: feststehend schlägt offen). -/
def z3Elternteil (fuenfJahreSteuerpflichtig : Bool) (mittelpunktLebensbeziehungen : Wertung) : Wertung :=
  Wertung.und (ausBool fuenfJahreSteuerpflichtig) mittelpunktLebensbeziehungen

/-- § 1a: anspruchsberechtigt (`ja`, `nein` oder `offen`, wo die Übereinkommen oder der Mittelpunkt der Lebensbeziehungen
    entscheiden). Z 3 gilt für jeden, den Z 1 und 2 nicht erfassen: Ergibt sich nach Z 2 nichts, entscheidet `z3Elternteil`
    (ein Elternteil mindestens fünf Jahre in Österreich einkommensteuerpflichtig, `fuenfJahreSteuerpflichtig`: Tatsache, mit
    Mittelpunkt der Lebensbeziehungen hier, `mittelpunktLebensbeziehungen`: Wertung). Lesart: Flüchtlinge (Z 4) brauchen
    Z 3 nicht. -/
def anspruchsberechtigt (s : Stellung) (fuenfJahreSteuerpflichtig : Bool)
    (mittelpunktLebensbeziehungen : Wertung) : Wertung :=
  match s with
  | .oesterreicher => .ja
  | .ewrOderEu w => Wertung.oder w (z3Elternteil fuenfJahreSteuerpflichtig mittelpunktLebensbeziehungen)
  | .drittstaatUebereinkommen w => Wertung.oder w (z3Elternteil fuenfJahreSteuerpflichtig mittelpunktLebensbeziehungen)
  | .sonst => z3Elternteil fuenfJahreSteuerpflichtig mittelpunktLebensbeziehungen
  | .fluechtling => .ja

/-- Jeder Ausgang von `anspruchsberechtigt`, und beide Seiten von Z 3: Ohne die fünf Jahre ist Z 3 `nein`, auch bei offenem
    Mittelpunkt (feststehend schlägt offen); mit den fünf Jahren entscheidet der Mittelpunkt (`ja`, `nein`, `offen`). Z 1 und
    Z 4 brauchen Z 3 nicht. -/
theorem anspruchsberechtigt_ausgaenge :
    anspruchsberechtigt .oesterreicher false .nein = .ja ∧ anspruchsberechtigt .fluechtling false .nein = .ja ∧
    anspruchsberechtigt .sonst false .ja = .nein ∧ anspruchsberechtigt .sonst false .offen = .nein ∧
    anspruchsberechtigt .sonst true .ja = .ja ∧ anspruchsberechtigt .sonst true .nein = .nein ∧
    anspruchsberechtigt .sonst true .offen = .offen ∧
    anspruchsberechtigt (.ewrOderEu .offen) false .offen = .offen := by
  decide

/-- § 1a Z 3 fängt auf, was Z 2 nicht trägt: Ein Drittstaatsangehöriger, für den sich aus den Übereinkommen nichts
    ergibt, ist anspruchsberechtigt, wenn ein Elternteil fünf Jahre hier einkommensteuerpflichtig war und hier den
    Mittelpunkt seiner Lebensbeziehungen hatte; fehlt eines von beiden, nicht; ist der Mittelpunkt offen, bleibt es offen.
    Bleibt Z 2 offen, entscheidet Z 3 mit `ja` schon allein; sonst bleibt es bei Z 2 (`offen`). Ist Z 2 `ja`, genügt Z 2
    (`ja`, auch ohne Z 3). -/
theorem z3_faengt_auf :
    anspruchsberechtigt (.drittstaatUebereinkommen .nein) true .ja = .ja ∧
    anspruchsberechtigt (.drittstaatUebereinkommen .nein) false .ja = .nein ∧
    anspruchsberechtigt (.drittstaatUebereinkommen .nein) true .nein = .nein ∧
    anspruchsberechtigt (.drittstaatUebereinkommen .nein) true .offen = .offen ∧
    anspruchsberechtigt (.ewrOderEu .offen) true .ja = .ja ∧
    anspruchsberechtigt (.ewrOderEu .offen) true .nein = .offen ∧
    anspruchsberechtigt (.ewrOderEu .offen) false .ja = .offen ∧
    anspruchsberechtigt (.ewrOderEu .ja) false .nein = .ja := by decide

/-! ## Schulart und Schulstufe (§ 9 Abs 1, § 11 Abs 1) -/

/-- Schulart nach §§ 9 und 11 (vereinfacht). -/
inductive Schulart where
  /-- Polytechnische Schule (9. Schulstufe) -/
  | polytechnisch
  /-- Sonderschule -/
  | sonderschule
  /-- mittlere oder höhere Schule (etwa AHS-Oberstufe, BHS, BMS) -/
  | mittlereOderHoehere
  /-- Schule für medizinische Assistenzberufe, Ausbildung in der medizinischen Fachassistenz (§ 9 Abs 1) -/
  | medizinischeFachassistenz
  /-- andere Schule (etwa Volksschule, Mittelschule) -/
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Die Schule berechtigt dem Grunde nach zur Schulbeihilfe (ordentlicher Schüler vorausgesetzt;
    Semester-Sonderformen: `SchBG.Schulbegriff.schuleFuerSchulbeihilfeMitSemester`). -/
def schuleFuerSchulbeihilfe (s : Schulart) (schulstufe : Nat) : Bool :=
  match s with
  | .mittlereOderHoehere => 10 ≤ schulstufe
  | .medizinischeFachassistenz => true
  | _ => false

/-- § 11 Abs 1 Satz 1, erster Teil: Die Schule berechtigt dem Grunde nach zur Heimbeihilfe. Lesart (Kopf,
    Annahme 3): „ab der 9. Schulstufe“ gilt auch für Polytechnische Schule und Sonderschule. -/
def schuleFuerHeimbeihilfe (s : Schulart) (schulstufe : Nat) : Bool :=
  match s with
  | .polytechnisch | .sonderschule | .mittlereOderHoehere => 9 ≤ schulstufe
  | .medizinischeFachassistenz => true
  | .andere => false

/-- **Grenzen, beidseitig (ausgewiesen: Auswertung der Definitionen):** In der 9. Schulstufe einer mittleren oder
    höheren Schule gibt es dem Grunde nach Heimbeihilfe, aber keine Schulbeihilfe; ab der 10. Schulstufe beides; in
    der 8. keines. -/
theorem schulstufe_grenzen :
    schuleFuerSchulbeihilfe .mittlereOderHoehere 8 = false ∧
    schuleFuerSchulbeihilfe .mittlereOderHoehere 9 = false ∧
    schuleFuerSchulbeihilfe .mittlereOderHoehere 10 = true ∧
    schuleFuerHeimbeihilfe .mittlereOderHoehere 8 = false ∧
    schuleFuerHeimbeihilfe .mittlereOderHoehere 9 = true ∧
    schuleFuerHeimbeihilfe .mittlereOderHoehere 10 = true := by decide

/-- **Satz:** In der Polytechnischen Schule gibt es für jede Schulstufe keine Schulbeihilfe; Heimbeihilfe ist
    möglich (9. Schulstufe). -/
theorem poly_nur_heim (n : Nat) :
    schuleFuerSchulbeihilfe .polytechnisch n = false ∧ schuleFuerHeimbeihilfe .polytechnisch 9 = true := by
  simp [schuleFuerSchulbeihilfe, schuleFuerHeimbeihilfe]

/-- **Satz:** Wer dem Grunde nach Schulbeihilfe bekommen kann, kann es auch bei der Heimbeihilfe (die Schule und
    Schulstufe hindern nicht; auswärtiger Schulbesuch kommt hinzu). -/
theorem schul_dann_heim (s : Schulart) (n : Nat) (h : schuleFuerSchulbeihilfe s n = true) :
    schuleFuerHeimbeihilfe s n = true := by
  cases s <;> simp_all [schuleFuerSchulbeihilfe, schuleFuerHeimbeihilfe] <;> omega

/-- § 11 Abs 1 Z 1: auswärtiger Schulbesuch, weil der tägliche Weg nicht zumutbar ist (Wertung) und die Aufnahme
    in eine gleichartige öffentliche Schule mit zumutbarem Weg nicht möglich war (Tatsache). -/
def auswaertsNachZ1 (wegNichtZumutbar : Wertung) (naehereSchuleMoeglich : Bool) : Wertung :=
  Wertung.und wegNichtZumutbar (if naehereSchuleMoeglich then .nein else .ja)

/-- Jeder Ausgang von `auswaertsNachZ1`. -/
theorem auswaerts_ausgaenge :
    auswaertsNachZ1 .ja false = .ja ∧ auswaertsNachZ1 .ja true = .nein ∧
    auswaertsNachZ1 .offen false = .offen ∧ auswaertsNachZ1 .offen true = .nein := by decide

/-! ## Altersgrenze (§ 2 Z 2) -/

/-- Angaben für die Altersgrenze, in vollendeten Monaten. -/
structure Alter where
  /-- Alter bei Beginn des Schulbesuchs, für den Beihilfe beantragt wird. -/
  alterBeginnMonate : Nat
  /-- Selbsterhalter im Sinne des § 12 Abs 2 Z 2 oder 3 (Tatsache). -/
  selbsterhalter : Bool
  /-- Volle Jahre, in denen sich der Schüler zur Gänze selbst erhalten hat. -/
  jahreSelbsterhalt : Nat
  /-- Monate, in denen er Kinder bis zum vollendeten zweiten Lebensjahr gepflegt und erzogen hat. -/
  pflegeMonate : Nat
  deriving Repr

/-- § 2 Z 2: Erhöhung der Altersgrenze in **halben** Monaten: lit. a 12 Monate je volles Jahr über vier Jahre,
    lit. b die Hälfte der Pflegezeit, zusammen höchstens fünf Jahre (120 halbe Monate); nur für Selbsterhalter. -/
def erhoehungHalbmonate (a : Alter) : Nat :=
  if a.selbsterhalter then min 120 (24 * (a.jahreSelbsterhalt - 4) + a.pflegeMonate) else 0

/-- § 2 Z 2: Schulbesuch vor Vollendung des 35. Lebensjahres (plus Erhöhung) begonnen. -/
def altersgrenzeEingehalten (a : Alter) : Bool :=
  2 * a.alterBeginnMonate < 2 * (35 * 12) + erhoehungHalbmonate a

/-- **Grenze, beidseitig:** Ohne Erhöhung: Beginn mit 34 Jahren und 11 Monaten noch, mit 35 Jahren nicht mehr. -/
theorem altersgrenze_beidseitig :
    altersgrenzeEingehalten ⟨35 * 12 - 1, false, 0, 0⟩ = true ∧
    altersgrenzeEingehalten ⟨35 * 12, false, 0, 0⟩ = false := by decide

/-- § 2 Z 2 lit. a, beidseitig: Sechs volle Jahre Selbsterhalt heben die Grenze um zwei Jahre (auf 37): Beginn mit
    36 Jahren und 11 Monaten noch, mit 37 nicht mehr. Vier Jahre Selbsterhalt heben nichts. -/
theorem altersgrenze_selbsterhalt :
    altersgrenzeEingehalten ⟨37 * 12 - 1, true, 6, 0⟩ = true ∧
    altersgrenzeEingehalten ⟨37 * 12, true, 6, 0⟩ = false ∧
    altersgrenzeEingehalten ⟨35 * 12, true, 4, 0⟩ = false := by decide

/-- § 2 Z 2 lit. b: 24 Monate Pflege eines Kleinkinds zählen zur Hälfte, ein Jahr mehr. -/
theorem altersgrenze_pflege :
    altersgrenzeEingehalten ⟨36 * 12 - 1, true, 4, 24⟩ = true ∧
    altersgrenzeEingehalten ⟨36 * 12, true, 4, 24⟩ = false := by decide

/-- **Satz:** Für jeden Schüler gilt: Wer mit 40 Jahren oder später beginnt, hält die Altersgrenze nie ein, gleich
    wie lange er sich selbst erhalten und Kinder gepflegt hat (Höchstgrenze „insgesamt fünf Jahre“). -/
theorem altersgrenze_hoechstens_vierzig (a : Alter) (h : 40 * 12 ≤ a.alterBeginnMonate) :
    altersgrenzeEingehalten a = false := by
  simp only [altersgrenzeEingehalten, erhoehungHalbmonate]
  split <;> simp <;> omega

/-- Nicht-Leerheit und Grenze zur Höchstgrenze: Mit zehn Jahren Selbsterhalt geht es bis 39 Jahre und 11 Monate. -/
theorem altersgrenze_vierzig_knapp : altersgrenzeEingehalten ⟨40 * 12 - 1, true, 10, 0⟩ = true := by decide

/-- **Satz:** Für jeden, der kein Selbsterhalter ist, bleibt die Grenze bei 35 Jahren, auch mit Kindern. -/
theorem kinder_ohne_selbsterhalt (a : Alter) (h : a.selbsterhalter = false) :
    altersgrenzeEingehalten a = decide (a.alterBeginnMonate < 35 * 12) := by
  simp only [altersgrenzeEingehalten, erhoehungHalbmonate, h]
  by_cases hl : a.alterBeginnMonate < 35 * 12 <;> simp [hl] <;> omega

/-! ## Welche Einkünfte zählen (§ 3 Abs 6) -/

/-- Berufsaufgabe einer Person (Schüler oder Ehegatte) im Sinne des § 3 Abs 6 Satz 1. -/
structure Aufgabe where
  /-- Die Berufstätigkeit wurde vor der ersten Zuerkennung aufgegeben. -/
  aufgegeben : Bool
  /-- … zur Aufnahme oder Intensivierung des Schulbesuchs (BVwG W277 2316443-1: Zweck entscheidet; Wertung). -/
  zurAufnahmeDesSchulbesuchs : Wertung
  /-- … für mindestens ein Jahr (bei Antragstellung zu Beginn des Schulbesuchs eine Prognose, später eine Tatsache;
      Wertung, kein Bool). -/
  mindestensEinJahr : Wertung
  deriving DecidableEq, Repr

/-- § 3 Abs 6 Satz 1 für eine Person: Ihre Erwerbseinkünfte bleiben außer Betracht (`offen`, solange der Zweck oder die
    Dauer von mindestens einem Jahr nicht gewertet ist; steht fest, dass die Berufstätigkeit nicht aufgegeben wurde, ist es
    `nein`, auch wenn beides offen ist). -/
def ausserBetracht (a : Aufgabe) : Wertung :=
  Wertung.und (ausBool a.aufgegeben) (Wertung.und a.zurAufnahmeDesSchulbesuchs a.mindestensEinJahr)

/-- § 3 Abs 6 Satz 1: Ergebnis (Einkünfte des Schülers zählen, Einkünfte des Ehegatten zählen). Für den Ehegatten
    folgt das Modell VwGH 98/10/0380: seine Einkünfte bleiben „nur dann“ außer Betracht, wenn „(auch) der Ehegatte“
    aufgegeben hat. Dass dafür seine eigene Aufgabe auch genügt und dass beim Schüler nur seine eigene Aufgabe
    zählt (je für sich), ist eine **Lesart**; der Rechtssatz nennt nur die notwendige Bedingung. -/
def einkuenfteZaehlen (schueler ehegatte : Aufgabe) : Wertung × Wertung :=
  (Wertung.nicht (ausserBetracht schueler), Wertung.nicht (ausserBetracht ehegatte))

/-- **Rechtsprechungssatz (VwGH 18. 1. 1999, 98/10/0380, ECLI:AT:VWGH:1999:1998100380.X01):** Für jede Aufgabe
    durch die Schülerin gilt: Hat der Ehegatte seine Berufstätigkeit nicht aufgegeben, zählen seine Einkünfte. Der
    Beweis entfaltet nur `einkuenfteZaehlen` (*ausgewiesen*); die Aussage selbst stammt aus dem Rechtssatz. -/
theorem vwgh_ehegatte_muss_selbst_aufgeben (schueler ehegatte : Aufgabe) (h : ehegatte.aufgegeben = false) :
    (einkuenfteZaehlen schueler ehegatte).2 = .ja := by
  simp [einkuenfteZaehlen, ausserBetracht, ausBool, h, Wertung.und, Wertung.nicht]

/-- Nicht-Leerheit: Die Schülerin gibt ihren Beruf für die Schule auf, ihre Einkünfte zählen nicht, die ihres
    Ehemanns zählen. Geben beide auf, zählt keines. Ist der Zweck nicht gewertet, bleibt es offen. -/
theorem ehegatte_beispiel :
    einkuenfteZaehlen ⟨true, .ja, .ja⟩ ⟨false, .nein, .nein⟩ = (.nein, .ja) ∧
    einkuenfteZaehlen ⟨true, .ja, .ja⟩ ⟨true, .ja, .ja⟩ = (.nein, .nein) ∧
    einkuenfteZaehlen ⟨true, .offen, .ja⟩ ⟨false, .nein, .nein⟩ = (.offen, .ja) := by decide

/-- BVwG W277 2316443-1 (Anwendung): Aufgabe aus gesundheitlichen Gründen, nicht zur Aufnahme des Schulbesuchs
    (Wertung `nein`): Die eigenen Einkünfte zählen. -/
theorem aufgabe_ohne_schulzweck :
    einkuenfteZaehlen ⟨true, .nein, .ja⟩ ⟨false, .nein, .nein⟩ = (.ja, .ja) := by
  decide

/-- Die vom VwGH verworfene Lesart des § 3 Abs 6 Satz 1 (der Wortlaut sagt nicht, wessen Berufstätigkeit aufgegeben
    sein muss): Die Aufgabe durch den Schüler nimmt die Erwerbseinkünfte beider aus. -/
def einkuenfteNachSchuelerAufgabe (schueler : Aufgabe) : Wertung × Wertung :=
  (Wertung.nicht (ausserBetracht schueler), Wertung.nicht (ausserBetracht schueler))

/-- Spannung: Gibt nur die Schülerin auf, zählt der Ehemann nach dem VwGH, nach der anderen Lesart nicht. -/
theorem andere_lesart_und_vwgh_verschieden :
    einkuenfteZaehlen ⟨true, .ja, .ja⟩ ⟨false, .nein, .nein⟩ ≠
      einkuenfteNachSchuelerAufgabe ⟨true, .ja, .ja⟩ := by decide

/-- § 3 Abs 6 Satz 1, jeder Ausgang von `ausserBetracht` und jedes Glied (BVwG W277 2316443-1: Zweck; „für mindestens ein
    Jahr“: Dauer): Nur wer aufgegeben hat, und zwar zum Schulzweck und für mindestens ein Jahr, nimmt die eigenen Einkünfte
    aus (`ja`). Fehlt eines davon sicher, zählen sie (`nein`), auch wenn ein anderes Glied offen ist; sonst bleibt es offen. -/
theorem ausserBetracht_ausgaenge :
    ausserBetracht ⟨true, .ja, .ja⟩ = .ja ∧ ausserBetracht ⟨true, .ja, .nein⟩ = .nein ∧
    ausserBetracht ⟨true, .nein, .ja⟩ = .nein ∧ ausserBetracht ⟨false, .ja, .ja⟩ = .nein ∧
    ausserBetracht ⟨true, .ja, .offen⟩ = .offen ∧ ausserBetracht ⟨true, .offen, .ja⟩ = .offen ∧
    ausserBetracht ⟨true, .offen, .offen⟩ = .offen ∧ ausserBetracht ⟨true, .offen, .nein⟩ = .nein ∧
    ausserBetracht ⟨true, .nein, .offen⟩ = .nein ∧ ausserBetracht ⟨false, .offen, .offen⟩ = .nein := by decide

/-- Beispiel zu § 3 Abs 6 Satz 1: Wer die Berufstätigkeit nur für weniger als ein Jahr aufgegeben hat (Wertung `nein`),
    nimmt die Einkünfte nicht aus; ist die Dauer offen, bleibt es offen (die Einkünfte des Ehegatten zählen nach dem VwGH
    ohnehin, solange er nicht aufgegeben hat). -/
theorem aufgabe_kuerzer_als_ein_jahr :
    einkuenfteZaehlen ⟨true, .ja, .nein⟩ ⟨false, .nein, .nein⟩ = (.ja, .ja) ∧
    einkuenfteZaehlen ⟨true, .ja, .offen⟩ ⟨false, .nein, .nein⟩ = (.offen, .ja) := by decide

/-- Die Aufgabe als Eingabe der Schnittstelle: `b` verfeinert `a`, wenn `b` höchstens offene Wertungen von `a` entscheidet
    (die Tatsache `aufgegeben` bleibt); entschieden heißt: weder Zweck noch Dauer sind offen. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Aufgabe :=
  ⟨fun a b => a.aufgegeben = b.aufgegeben ∧ Wertung.Verfeinert a.zurAufnahmeDesSchulbesuchs b.zurAufnahmeDesSchulbesuchs ∧
      Wertung.Verfeinert a.mindestensEinJahr b.mindestensEinJahr,
   fun a => a.zurAufnahmeDesSchulbesuchs ≠ .offen ∧ a.mindestensEinJahr ≠ .offen⟩

/-- **Satz (Monotonie, `ausserBetracht`, Schnittstelle):** Entscheidet man den Zweck oder die Dauer der Berufsaufgabe,
    verfeinert sich das Ergebnis. -/
theorem ausserBetracht_monoton : Grundlagen.WertungSchnittstelle.Monoton ausserBetracht := by
  rintro a b ⟨h1, h2, h3⟩
  show Wertung.Verfeinert (ausserBetracht a) (ausserBetracht b)
  simp only [ausserBetracht, h1]
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h2 h3)

/-- **Satz (Exaktheit, `ausserBetracht`, Schnittstelle):** Ist `ausserBetracht` offen, gibt es zwei Verfeinerungen, die es zu
    `ja` und zu `nein` entscheiden: Zweck und Dauer werden einmal beide auf `ja`, einmal beide auf `nein` gesetzt
    (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). Jede der beiden Wertungen kommt genau einmal vor (read-once). -/
theorem ausserBetracht_exakt : Grundlagen.WertungSchnittstelle.Exakt ausserBetracht := by
  open Grundlagen.WertungSchnittstelle in
  refine Exakt.entscheide
    (fun pos a => { a with
      zurAufnahmeDesSchulbesuchs := entscheideWertung a.zurAufnahmeDesSchulbesuchs (Wertung.ofBool pos)
      mindestensEinJahr := entscheideWertung a.mindestensEinJahr (Wertung.ofBool pos) }) ?_ ?_
  · intro pos a
    exact ⟨rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  · intro pos a
    simp only [ausserBetracht, ausBool_eq_ofBool, Grundlagen.WertungSchnittstelle.entscheideWertung_und,
      Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool]

/-- **Satz (Monotonie und Exaktheit, `ausserBetracht`):** `ausserBetracht_monoton` und `ausserBetracht_exakt`; damit ist
    `ausserBetracht` offen genau dann, wenn zwei Verfeinerungen verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem ausserBetracht_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ausserBetracht ∧ Grundlagen.WertungSchnittstelle.Exakt ausserBetracht :=
  ⟨ausserBetracht_monoton, ausserBetracht_exakt⟩

/-- **Satz (Vollständigkeit, `ausserBetracht`, Schnittstelle):** Sind Zweck und Dauer der Berufsaufgabe entschieden, ist auch
    `ausserBetracht` entschieden (`Grundlagen.WertungSchnittstelle.Exakt.vollstaendig`); das bindet zugleich `Entschieden`
    der Instanz für `Aufgabe`. -/
theorem ausserBetracht_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig ausserBetracht :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by
      rintro ⟨a1, z1, e1⟩ ⟨a2, z2, e2⟩ ⟨hz, he⟩ ⟨h1, h2, h3⟩
      have hz' := Wertung.gleich_wenn_bestimmt h2 hz
      have he' := Wertung.gleich_wenn_bestimmt h3 he
      subst h1 hz' he'
      rfl)
    ausserBetracht_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Aufgabe` (`ausserBetracht_vollstaendig`). -/
example :
    let a : Aufgabe := { aufgegeben := true, zurAufnahmeDesSchulbesuchs := .ja, mindestensEinJahr := .ja }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden a ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (ausserBetracht a) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ aufgegeben := true, zurAufnahmeDesSchulbesuchs := .ja, mindestensEinJahr := .ja } : Aufgabe) :=
    ⟨by decide, by decide⟩
  exact ⟨h, ausserBetracht_vollstaendig _ h⟩

/-- **Satz (Exaktheit der Einkünfte des Schülers):** Ob die Einkünfte des Schülers zählen (`einkuenfteZaehlen`, erste
    Komponente), ist offen genau dann, wenn es `ausserBetracht` ist (`Exakt.nicht`). -/
theorem einkuenfte_schueler_exakt (ehegatte : Aufgabe) :
    Grundlagen.WertungSchnittstelle.Exakt (fun s : Aufgabe => (einkuenfteZaehlen s ehegatte).1) :=
  Grundlagen.WertungSchnittstelle.Exakt.nicht ausserBetracht_exakt

/-- **Satz (Exaktheit der Einkünfte des Ehegatten):** Ebenso für die zweite Komponente. -/
theorem einkuenfte_ehegatte_exakt (schueler : Aufgabe) :
    Grundlagen.WertungSchnittstelle.Exakt (fun e : Aufgabe => (einkuenfteZaehlen schueler e).2) :=
  Grundlagen.WertungSchnittstelle.Exakt.nicht ausserBetracht_exakt

/-! ## Gesamtprüfung dem Grunde nach -/

/-- Angaben für den Anspruch dem Grunde nach. Alle Felder sind Pflichtfelder: eine nicht angegebene Tatsache zählt nicht
    still als `false`, eine nicht angegebene Wertung nicht als `ja` oder `nein` (sie ist ausdrücklich `.offen`
    einzugeben). -/
structure Antrag where
  stellung : Stellung
  /-- § 1a Z 3: ein Elternteil war „durch wenigstens fünf Jahre einkommensteuerpflichtig“ (Tatsache; derselbe Elternteil wie
      bei `mittelpunktLebensbeziehungen`, Kopf Annahme 5). -/
  fuenfJahreSteuerpflichtig : Bool
  /-- § 1a Z 3: derselbe Elternteil „in Österreich den Mittelpunkt seiner Lebensbeziehungen hatte“ (Wertung, keine
      Voreinstellung). -/
  mittelpunktLebensbeziehungen : Wertung
  schulart : Schulart
  schulstufe : Nat
  ordentlicherSchueler : Bool
  /-- § 11 Abs 1: auswärtiger Schulbesuch aus einem der Gründe der Z 1, 3 oder 4 (Wertung, siehe
      `auswaertsNachZ1`). -/
  auswaerts : Wertung
  alter : Alter
  /-- § 2 Z 1: bedürftig (Wertung; aus der Rechnung in `SchBG/Hoehe.lean` mit `beduerftigNachRechnung`). -/
  beduerftig : Wertung
  deriving Repr

/-- Ergebnis dem Grunde nach (Wertungen können offen bleiben). -/
structure Grund where
  schulbeihilfe : Wertung
  heimbeihilfe : Wertung
  /-- § 11a: folgt der Heimbeihilfe. -/
  fahrtkostenbeihilfe : Wertung
  deriving DecidableEq, Repr

/-- § 2 Z 1 (Lesart, `SchBG/Hoehe.lean` Annahme 2): bedürftig, wenn die Rechnung des § 12 eine Beihilfe ergibt. -/
def beduerftigNachRechnung (e : Hoehe.Ergebnis) : Wertung := ausBool e.beduerftig

/-- Beide Ausgänge von `beduerftigNachRechnung` (Schulbeihilfe allein, Eltern zusammen, 2026/27). -/
theorem beduerftig_ausgaenge :
    beduerftigNachRechnung (Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .schul 2000000)) = .ja ∧
    beduerftigNachRechnung (Hoehe.ergebnis Hoehe.betraege2026 (Hoehe.elternFall .schul 3000000)) = .nein := by
  decide +kernel

/-- §§ 1a, 2, 9 Abs 1, 11 Abs 1, 11a Abs 1: Anspruch dem Grunde nach. Ohne in Semester gegliederte Sonderformen (siehe
    `## Nicht modelliert`). -/
def grund (a : Antrag) : Grund :=
  let gemeinsam := Wertung.und
    (anspruchsberechtigt a.stellung a.fuenfJahreSteuerpflichtig a.mittelpunktLebensbeziehungen)
    (Wertung.und (ausBool (a.ordentlicherSchueler && altersgrenzeEingehalten a.alter)) a.beduerftig)
  let heim := Wertung.und gemeinsam (Wertung.und (ausBool (schuleFuerHeimbeihilfe a.schulart a.schulstufe)) a.auswaerts)
  { schulbeihilfe := Wertung.und gemeinsam (ausBool (schuleFuerSchulbeihilfe a.schulart a.schulstufe))
    heimbeihilfe := heim
    fahrtkostenbeihilfe := heim }

/-- **Satz (ausgewiesen, entfaltet `grund`):** Für jeden Antrag gilt: Die Fahrtkostenbeihilfe steht dem Grunde
    nach genau dann zu, wenn die Heimbeihilfe zusteht (§ 11a Abs 1 „Bezieher von Heimbeihilfen“). -/
theorem fahrtkosten_nur_mit_heim (a : Antrag) : (grund a).fahrtkostenbeihilfe = (grund a).heimbeihilfe := rfl

/-- Beispiel: Schülerin, 15 Jahre, 9. Schulstufe einer HAK, auswärts, bedürftig: Heimbeihilfe ja, Schulbeihilfe
    nein. In der 10. Schulstufe beides. Österreichische Staatsbürgerin (Z 1): Z 3 wird nicht gebraucht, die Angaben dazu
    sind ausdrücklich »keine fünf Jahre, Mittelpunkt nicht entschieden« und ändern das Ergebnis nicht. -/
def hakSchuelerin (stufe : Nat) : Antrag :=
  { stellung := .oesterreicher, fuenfJahreSteuerpflichtig := false, mittelpunktLebensbeziehungen := .offen,
    schulart := .mittlereOderHoehere, schulstufe := stufe, ordentlicherSchueler := true, auswaerts := .ja,
    alter := ⟨15 * 12, false, 0, 0⟩, beduerftig := .ja }

theorem hak_neunte_und_zehnte :
    grund (hakSchuelerin 9) = ⟨.nein, .ja, .ja⟩ ∧ grund (hakSchuelerin 10) = ⟨.ja, .ja, .ja⟩ := by decide

/-- Offene Wertung bleibt offen: Ist die Zumutbarkeit des Schulwegs nicht entschieden, ist die Heimbeihilfe
    offen, die Schulbeihilfe nicht. -/
theorem weg_offen :
    grund { hakSchuelerin 10 with auswaerts := .offen } = ⟨.ja, .offen, .offen⟩ := by decide

/-- Nicht bedürftig: nichts. -/
theorem nicht_beduerftig :
    grund { hakSchuelerin 10 with beduerftig := .nein } = ⟨.nein, .nein, .nein⟩ := by decide

/-- Offene Anspruchsberechtigung (§ 1a Z 2 nicht gewertet, kein Elternteil nach Z 3, weil die fünf Jahre fehlen): alles
    offen, auch die Schulbeihilfe. -/
theorem stellung_offen :
    grund { hakSchuelerin 10 with stellung := .ewrOderEu .offen } = ⟨.offen, .offen, .offen⟩ := by decide

/-- **Beispiele (§§ 1a, 2, 9 Abs 1, 11 Abs 1: jede Bedingung allein, Einzelwerte weichen ab):** Von der Schülerin der
    10. Schulstufe einer HAK (alles `ja`) fällt jeweils genau eine Bedingung weg. Kein ordentlicher Schüler: nichts
    (obwohl das Alter passt); zu alt (35 Jahre, die Grenze des § 2 Z 2): nichts, mit 34 Jahren und 11 Monaten alles
    (obwohl er ordentlicher Schüler ist). Heimbeihilfe braucht eine Schule nach § 11 Abs 1 (andere Schule: nichts;
    Polytechnische Schule und Sonderschule erst ab der 9. Schulstufe: nur Heimbeihilfe), Schulbeihilfe eine Schule nach
    § 9 Abs 1 (die medizinische Fachassistenz ab der ersten Schulstufe: beide). Heimbeihilfe und Fahrtkostenbeihilfe
    brauchen den auswärtigen Schulbesuch, die Schulbeihilfe nicht. Ein feststehendes Fehlen (kein ordentlicher Schüler)
    schlägt eine offene Wertung (Z 2). -/
theorem grund_einzelwerte :
    grund (hakSchuelerin 10) = ⟨.ja, .ja, .ja⟩ ∧
    grund { hakSchuelerin 10 with ordentlicherSchueler := false } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 10 with alter := ⟨35 * 12, false, 0, 0⟩ } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 10 with alter := ⟨35 * 12 - 1, false, 0, 0⟩ } = ⟨.ja, .ja, .ja⟩ ∧
    grund { hakSchuelerin 10 with schulart := .andere } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 9 with schulart := .polytechnisch } = ⟨.nein, .ja, .ja⟩ ∧
    grund { hakSchuelerin 8 with schulart := .sonderschule } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSchuelerin 9 with schulart := .sonderschule } = ⟨.nein, .ja, .ja⟩ ∧
    grund { hakSchuelerin 1 with schulart := .medizinischeFachassistenz } = ⟨.ja, .ja, .ja⟩ ∧
    grund { hakSchuelerin 10 with auswaerts := .nein } = ⟨.ja, .nein, .nein⟩ ∧
    grund { hakSchuelerin 10 with ordentlicherSchueler := false, stellung := .ewrOderEu .offen } =
      ⟨.nein, .nein, .nein⟩ := by
  decide

/-- Beispiel: dieselbe Schülerin, aber weder Z 1 noch Z 2 (`sonst`); ein Elternteil hat die fünf Jahre und den Mittelpunkt
    der Lebensbeziehungen in Österreich (Z 3). -/
def hakSonst : Antrag :=
  { hakSchuelerin 10 with stellung := .sonst, fuenfJahreSteuerpflichtig := true, mittelpunktLebensbeziehungen := .ja }

/-- **Beispiele (§ 1a Z 3 im Antrag):** Eine Schülerin, die weder nach Z 1 noch nach Z 2 berechtigt ist (`sonst`),
    bekommt alles, wenn ein Elternteil die fünf Jahre hat und den Mittelpunkt der Lebensbeziehungen hier hatte; fehlen die
    fünf Jahre oder ist der Mittelpunkt `nein`, nichts; ist der Mittelpunkt offen, ist alles offen, es sei denn, die fünf
    Jahre fehlen (dann `nein`, feststehend schlägt offen). Ein Drittstaatsangehöriger ohne Berechtigung nach Z 2 steht
    ebenso. -/
theorem z3_im_antrag :
    grund hakSonst = ⟨.ja, .ja, .ja⟩ ∧
    grund { hakSonst with fuenfJahreSteuerpflichtig := false } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSonst with mittelpunktLebensbeziehungen := .nein } = ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSonst with mittelpunktLebensbeziehungen := .offen } = ⟨.offen, .offen, .offen⟩ ∧
    grund { hakSonst with fuenfJahreSteuerpflichtig := false, mittelpunktLebensbeziehungen := .offen } =
      ⟨.nein, .nein, .nein⟩ ∧
    grund { hakSonst with stellung := .drittstaatUebereinkommen .nein } = ⟨.ja, .ja, .ja⟩ ∧
    grund { hakSonst with stellung := .drittstaatUebereinkommen .nein, mittelpunktLebensbeziehungen := .nein } =
      ⟨.nein, .nein, .nein⟩ := by
  decide

/-- **Beispiele (Schulart und Schulstufe, § 9 Abs 1, § 11 Abs 1):** Die medizinische Fachassistenz gibt Schul- und
    Heimbeihilfe ab der ersten Schulstufe; die Sonderschule nur Heimbeihilfe, ab der 9. Schulstufe; eine andere Schule
    nichts. -/
theorem schulart_tabelle :
    schuleFuerSchulbeihilfe .medizinischeFachassistenz 1 = true ∧ schuleFuerHeimbeihilfe .medizinischeFachassistenz 1 = true ∧
    schuleFuerSchulbeihilfe .sonderschule 10 = false ∧ schuleFuerHeimbeihilfe .sonderschule 8 = false ∧
    schuleFuerHeimbeihilfe .sonderschule 9 = true ∧ schuleFuerSchulbeihilfe .andere 10 = false ∧
    schuleFuerHeimbeihilfe .andere 10 = false := by decide

/-- **Beispiele (§ 2 Z 2 lit a und b, Erhöhung der Altersgrenze in halben Monaten):** Vier Jahre Selbsterhalt heben
    nichts, fünf Jahre ein Jahr (24 halbe Monate), sechs zwei Jahre; ab neun Jahren greift die Höchstgrenze von fünf Jahren
    (120 halbe Monate), auch zusammen mit der Pflegezeit (je zwei Monate Pflege ein Monat, im Beispiel 24 Monate: zwölf);
    ohne Selbsterhalt gar nichts. -/
theorem erhoehung_halbmonate_werte :
    erhoehungHalbmonate ⟨0, true, 3, 0⟩ = 0 ∧ erhoehungHalbmonate ⟨0, true, 4, 0⟩ = 0 ∧
    erhoehungHalbmonate ⟨0, true, 5, 0⟩ = 24 ∧ erhoehungHalbmonate ⟨0, true, 6, 0⟩ = 48 ∧
    erhoehungHalbmonate ⟨0, true, 9, 0⟩ = 120 ∧ erhoehungHalbmonate ⟨0, true, 10, 0⟩ = 120 ∧
    erhoehungHalbmonate ⟨0, true, 12, 0⟩ = 120 ∧ erhoehungHalbmonate ⟨0, true, 4, 24⟩ = 24 ∧
    erhoehungHalbmonate ⟨0, true, 9, 24⟩ = 120 ∧ erhoehungHalbmonate ⟨0, false, 10, 24⟩ = 0 := by decide

/-! ### Offene Wertungen entscheiden: Schnittstelle (Monotonie, Exaktheit) -/

/-- Verfeinerung der Stellung: dieselbe Stellung, die Wertung der Z 2 darf entschieden werden. -/
def Stellung.Verfeinert : Stellung → Stellung → Prop
  | .oesterreicher, .oesterreicher => True
  | .ewrOderEu w, .ewrOderEu w' => Wertung.Verfeinert w w'
  | .drittstaatUebereinkommen w, .drittstaatUebereinkommen w' => Wertung.Verfeinert w w'
  | .sonst, .sonst => True
  | .fluechtling, .fluechtling => True
  | _, _ => False

/-- Die Stellung ist entschieden, wenn die Wertung der Z 2 (falls es eine gibt) nicht offen ist. -/
def Stellung.Entschieden : Stellung → Prop
  | .ewrOderEu w => w ≠ .offen
  | .drittstaatUebereinkommen w => w ≠ .offen
  | _ => True

/-- Entscheidet die offene Wertung der Z 2 in Richtung `pos`, die Entschiedene bleibt (`entscheideWertung`). -/
def Stellung.entscheide (pos : Bool) : Stellung → Stellung
  | .ewrOderEu w => .ewrOderEu (Grundlagen.WertungSchnittstelle.entscheideWertung w (Wertung.ofBool pos))
  | .drittstaatUebereinkommen w =>
      .drittstaatUebereinkommen (Grundlagen.WertungSchnittstelle.entscheideWertung w (Wertung.ofBool pos))
  | s => s

/-- Der Antrag als Eingabe der Schnittstelle: `b` verfeinert `a`, wenn `b` höchstens die offenen Wertungen von `a` entscheidet
    (Stellung Z 2, Mittelpunkt der Lebensbeziehungen, auswärtiger Schulbesuch, Bedürftigkeit); alle Tatsachen bleiben gleich.
    Entschieden heißt: keine dieser vier Wertungen ist offen. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Antrag :=
  ⟨fun a b => Stellung.Verfeinert a.stellung b.stellung ∧ a.fuenfJahreSteuerpflichtig = b.fuenfJahreSteuerpflichtig ∧
      Wertung.Verfeinert a.mittelpunktLebensbeziehungen b.mittelpunktLebensbeziehungen ∧ a.schulart = b.schulart ∧
      a.schulstufe = b.schulstufe ∧ a.ordentlicherSchueler = b.ordentlicherSchueler ∧
      Wertung.Verfeinert a.auswaerts b.auswaerts ∧ a.alter = b.alter ∧ Wertung.Verfeinert a.beduerftig b.beduerftig,
   fun a => Stellung.Entschieden a.stellung ∧ a.mittelpunktLebensbeziehungen ≠ .offen ∧ a.auswaerts ≠ .offen ∧
      a.beduerftig ≠ .offen⟩

/-- Das Ergebnis dem Grunde nach als Ausgang der Schnittstelle: komponentenweise verfeinert; entschieden heißt: keine der
    drei Beihilfen ist offen. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Grund :=
  ⟨fun g h => Wertung.Verfeinert g.schulbeihilfe h.schulbeihilfe ∧ Wertung.Verfeinert g.heimbeihilfe h.heimbeihilfe ∧
      Wertung.Verfeinert g.fahrtkostenbeihilfe h.fahrtkostenbeihilfe,
   fun g => g.schulbeihilfe ≠ .offen ∧ g.heimbeihilfe ≠ .offen ∧ g.fahrtkostenbeihilfe ≠ .offen⟩

/-- Die Verfeinerung des Antrags, die alle offenen Wertungen in Richtung `pos` entscheidet. -/
def Antrag.entscheide (pos : Bool) (a : Antrag) : Antrag :=
  { a with
    stellung := a.stellung.entscheide pos
    mittelpunktLebensbeziehungen :=
      Grundlagen.WertungSchnittstelle.entscheideWertung a.mittelpunktLebensbeziehungen (Wertung.ofBool pos)
    auswaerts := Grundlagen.WertungSchnittstelle.entscheideWertung a.auswaerts (Wertung.ofBool pos)
    beduerftig := Grundlagen.WertungSchnittstelle.entscheideWertung a.beduerftig (Wertung.ofBool pos) }

/-- `Antrag.entscheide` verfeinert den Antrag. -/
theorem Antrag.entscheide_verfeinert (pos : Bool) (a : Antrag) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert a (a.entscheide pos) := by
  refine ⟨?_, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _, rfl, rfl, rfl,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _, rfl,
    Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  cases h : a.stellung <;>
    simp [Antrag.entscheide, Stellung.entscheide, Stellung.Verfeinert, h,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert]

/-- Hilfssatz: `anspruchsberechtigt` ist monoton in der Stellung und im Mittelpunkt. -/
theorem anspruchsberechtigt_mono {s s' : Stellung} {f f' : Bool} {m m' : Wertung} (hs : Stellung.Verfeinert s s')
    (hf : f = f') (hm : Wertung.Verfeinert m m') :
    Wertung.Verfeinert (anspruchsberechtigt s f m) (anspruchsberechtigt s' f' m') := by
  subst hf
  cases s <;> cases s' <;> simp only [Stellung.Verfeinert] at hs <;> simp only [anspruchsberechtigt, z3Elternteil] <;>
    first
    | exact Wertung.verfeinert_refl _
    | exact Wertung.oder_mono hs (Wertung.und_mono (Wertung.verfeinert_refl _) hm)
    | exact Wertung.und_mono (Wertung.verfeinert_refl _) hm

/-- **Satz (Monotonie, `grund`, Schnittstelle):** Entscheidet man offene Wertungen des Antrags (Z 2, Mittelpunkt der
    Lebensbeziehungen, auswärtiger Schulbesuch, Bedürftigkeit), verfeinert sich das Ergebnis aller drei Beihilfen. -/
theorem grund_monoton : Grundlagen.WertungSchnittstelle.Monoton grund := by
  rintro a a' ⟨hs, hf, hm, hsa, hst, ho, hw, hal, hb⟩
  have hg : Wertung.Verfeinert
      (Wertung.und (anspruchsberechtigt a.stellung a.fuenfJahreSteuerpflichtig a.mittelpunktLebensbeziehungen)
        (Wertung.und (ausBool (a.ordentlicherSchueler && altersgrenzeEingehalten a.alter)) a.beduerftig))
      (Wertung.und (anspruchsberechtigt a'.stellung a'.fuenfJahreSteuerpflichtig a'.mittelpunktLebensbeziehungen)
        (Wertung.und (ausBool (a'.ordentlicherSchueler && altersgrenzeEingehalten a'.alter)) a'.beduerftig)) := by
    rw [← ho, ← hal]
    exact Wertung.und_mono (anspruchsberechtigt_mono hs hf hm)
      (Wertung.und_mono (Wertung.verfeinert_refl _) hb)
  have hh : Wertung.Verfeinert
      (Wertung.und (ausBool (schuleFuerHeimbeihilfe a.schulart a.schulstufe)) a.auswaerts)
      (Wertung.und (ausBool (schuleFuerHeimbeihilfe a'.schulart a'.schulstufe)) a'.auswaerts) := by
    rw [← hsa, ← hst]
    exact Wertung.und_mono (Wertung.verfeinert_refl _) hw
  refine ⟨?_, ?_, ?_⟩
  · simp only [grund]
    rw [← hsa, ← hst]
    exact Wertung.und_mono hg (Wertung.verfeinert_refl _)
  · exact Wertung.und_mono hg hh
  · exact Wertung.und_mono hg hh

/-- Hilfssatz: Entscheidet man in `anspruchsberechtigt` alle offenen Wertungen in Richtung `pos`, ist das Ergebnis die in
    Richtung `pos` entschiedene Anspruchsberechtigung (read-once: Z 2 und Mittelpunkt kommen je einmal vor). -/
theorem anspruchsberechtigt_entscheide (pos : Bool) (s : Stellung) (f : Bool) (m : Wertung) :
    anspruchsberechtigt (s.entscheide pos) f
        (Grundlagen.WertungSchnittstelle.entscheideWertung m (Wertung.ofBool pos)) =
      Grundlagen.WertungSchnittstelle.entscheideWertung (anspruchsberechtigt s f m) (Wertung.ofBool pos) := by
  cases s <;>
    simp only [Stellung.entscheide, anspruchsberechtigt, z3Elternteil, ausBool_eq_ofBool,
      Grundlagen.WertungSchnittstelle.entscheideWertung_und, Grundlagen.WertungSchnittstelle.entscheideWertung_oder,
      Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool] <;>
    first | rfl | (cases pos <;> rfl)

/-- Hilfssatz: Die in Richtung `pos` entschiedene Verfeinerung des Antrags rechnet jede der drei Beihilfen so wie die in
    Richtung `pos` entschiedene Beihilfe des Antrags. -/
theorem grund_entscheide (pos : Bool) (a : Antrag) :
    (grund (a.entscheide pos)).schulbeihilfe =
      Grundlagen.WertungSchnittstelle.entscheideWertung (grund a).schulbeihilfe (Wertung.ofBool pos) ∧
    (grund (a.entscheide pos)).heimbeihilfe =
      Grundlagen.WertungSchnittstelle.entscheideWertung (grund a).heimbeihilfe (Wertung.ofBool pos) ∧
    (grund (a.entscheide pos)).fahrtkostenbeihilfe =
      Grundlagen.WertungSchnittstelle.entscheideWertung (grund a).fahrtkostenbeihilfe (Wertung.ofBool pos) := by
  have h1 := anspruchsberechtigt_entscheide pos a.stellung a.fuenfJahreSteuerpflichtig a.mittelpunktLebensbeziehungen
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [grund, Antrag.entscheide, h1, ausBool_eq_ofBool,
      Grundlagen.WertungSchnittstelle.entscheideWertung_und, Grundlagen.WertungSchnittstelle.entscheideWertung_ofBool]

/-- **Satz (Exaktheit der Schulbeihilfe, Schnittstelle):** Ist die Schulbeihilfe dem Grunde nach offen, gibt es zwei
    Verfeinerungen des Antrags, die sie zu `ja` und zu `nein` entscheiden: alle offenen Wertungen einmal auf `ja`, einmal auf
    `nein` (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). Jede Wertung kommt in der Schulbeihilfe genau einmal vor. -/
theorem schulbeihilfe_exakt :
    Grundlagen.WertungSchnittstelle.Exakt (fun a : Antrag => (grund a).schulbeihilfe) :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide (fun pos a => a.entscheide pos) Antrag.entscheide_verfeinert
    (fun pos a => (grund_entscheide pos a).1)

/-- **Satz (Exaktheit der Heimbeihilfe, Schnittstelle):** ebenso für die Heimbeihilfe. -/
theorem heimbeihilfe_exakt :
    Grundlagen.WertungSchnittstelle.Exakt (fun a : Antrag => (grund a).heimbeihilfe) :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide (fun pos a => a.entscheide pos) Antrag.entscheide_verfeinert
    (fun pos a => (grund_entscheide pos a).2.1)

/-- **Satz (Exaktheit der Fahrtkostenbeihilfe, Schnittstelle):** ebenso für die Fahrtkostenbeihilfe (sie folgt der
    Heimbeihilfe, `fahrtkosten_nur_mit_heim`). -/
theorem fahrtkostenbeihilfe_exakt :
    Grundlagen.WertungSchnittstelle.Exakt (fun a : Antrag => (grund a).fahrtkostenbeihilfe) :=
  Grundlagen.WertungSchnittstelle.Exakt.entscheide (fun pos a => a.entscheide pos) Antrag.entscheide_verfeinert
    (fun pos a => (grund_entscheide pos a).2.2)

/-- **Satz (Exaktheit, `grund`, Schnittstelle):** Ist irgendeine der drei Beihilfen offen, gibt es zwei Verfeinerungen des
    Antrags mit entschiedenem Ergebnis, von denen die erste die zweite nicht verfeinert (eine Beihilfe geht einmal mit `ja`,
    einmal mit `nein` aus). -/
theorem grund_exakt : Grundlagen.WertungSchnittstelle.Exakt grund := by
  intro a ho
  obtain ⟨e1, e2, e3⟩ := grund_entscheide true a
  obtain ⟨f1, f2, f3⟩ := grund_entscheide false a
  have dec : ∀ (w : Wertung) (pos : Bool),
      Grundlagen.WertungSchnittstelle.entscheideWertung w (Wertung.ofBool pos) ≠ .offen := by
    intro w pos
    exact Grundlagen.WertungSchnittstelle.entscheideWertung_ne_offen _ _ (by cases pos <;> decide)
  refine ⟨a.entscheide true, a.entscheide false, Antrag.entscheide_verfeinert true a,
    Antrag.entscheide_verfeinert false a, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ?_⟩
  · show (grund (a.entscheide true)).schulbeihilfe ≠ .offen
    rw [e1]; exact dec _ _
  · show (grund (a.entscheide true)).heimbeihilfe ≠ .offen
    rw [e2]; exact dec _ _
  · show (grund (a.entscheide true)).fahrtkostenbeihilfe ≠ .offen
    rw [e3]; exact dec _ _
  · show (grund (a.entscheide false)).schulbeihilfe ≠ .offen
    rw [f1]; exact dec _ _
  · show (grund (a.entscheide false)).heimbeihilfe ≠ .offen
    rw [f2]; exact dec _ _
  · show (grund (a.entscheide false)).fahrtkostenbeihilfe ≠ .offen
    rw [f3]; exact dec _ _
  · intro ⟨v1, v2, v3⟩
    apply ho
    show (grund a).schulbeihilfe ≠ .offen ∧ (grund a).heimbeihilfe ≠ .offen ∧ (grund a).fahrtkostenbeihilfe ≠ .offen
    rw [e1, f1] at v1
    rw [e2, f2] at v2
    rw [e3, f3] at v3
    refine ⟨?_, ?_, ?_⟩ <;> intro h <;>
      simp_all [Grundlagen.WertungSchnittstelle.entscheideWertung, Wertung.ofBool, Wertung.Verfeinert]

/-- Hilfssatz: Eine entschiedene Stellung wird von keiner Verfeinerung geändert. -/
theorem Stellung.verfeinert_gleich {s s' : Stellung} (he : Stellung.Entschieden s) (h : Stellung.Verfeinert s s') :
    s' = s := by
  cases s <;> cases s' <;> simp only [Stellung.Entschieden, Stellung.Verfeinert] at he h <;>
    first
    | rfl
    | exact absurd h id
    | (rw [Wertung.gleich_wenn_bestimmt h he])

/-- **Satz (Vollständigkeit, `grund`, Schnittstelle):** Sind Z 2, der Mittelpunkt der Lebensbeziehungen, der auswärtige
    Schulbesuch und die Bedürftigkeit entschieden, ist keine der drei Beihilfen dem Grunde nach offen
    (`Grundlagen.WertungSchnittstelle.Exakt.vollstaendig`); das bindet zugleich `Entschieden` der Instanz für `Antrag`. -/
theorem grund_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig grund :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by
      rintro ⟨s, f, m, sa, st, o, aw, al, be⟩ ⟨s', f', m', sa', st', o', aw', al', be'⟩ ⟨hs, hm, haw, hbe⟩
        ⟨hs', hf, hm', hsa, hst, ho, haw', hal, hbe'⟩
      have e1 : s' = s := Stellung.verfeinert_gleich hs hs'
      have e2 := Wertung.gleich_wenn_bestimmt hm' hm
      have e3 := Wertung.gleich_wenn_bestimmt haw' haw
      have e4 := Wertung.gleich_wenn_bestimmt hbe' hbe
      subst e1 e2 e3 e4 hf hsa hst ho hal
      rfl)
    grund_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Antrag` (`grund_vollstaendig`). -/
example :
    let a : Antrag := { stellung := .oesterreicher, fuenfJahreSteuerpflichtig := false,
                        mittelpunktLebensbeziehungen := .ja, schulart := .mittlereOderHoehere,
                        schulstufe := 10, ordentlicherSchueler := true, auswaerts := .nein,
                        alter := { alterBeginnMonate := 192, selbsterhalter := false,
                                   jahreSelbsterhalt := 0, pflegeMonate := 0 },
                        beduerftig := .ja }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden a ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (grund a) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ stellung := .oesterreicher, fuenfJahreSteuerpflichtig := false,
         mittelpunktLebensbeziehungen := .ja, schulart := .mittlereOderHoehere,
         schulstufe := 10, ordentlicherSchueler := true, auswaerts := .nein,
         alter := { alterBeginnMonate := 192, selbsterhalter := false,
                    jahreSelbsterhalt := 0, pflegeMonate := 0 },
         beduerftig := .ja } : Antrag) := ⟨trivial, by decide, by decide, by decide⟩
  exact ⟨h, grund_vollstaendig _ h⟩

/-- **Satz (Monotonie und Exaktheit, `grund`):** `grund_monoton` und `grund_exakt`; damit ist eine Beihilfe dem Grunde nach
    offen genau dann, wenn zwei Verfeinerungen des Antrags verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem grund_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton grund ∧ Grundlagen.WertungSchnittstelle.Exakt grund :=
  ⟨grund_monoton, grund_exakt⟩

/-! ## Steuerfreie Bezüge (§ 3 Abs 6 Satz 2) -/

/-- Wessen Bezüge geprüft werden; § 3 Abs 6 Satz 2 selbst nennt keine Person. -/
inductive Bezieher where
  /-- die Schülerin oder der Schüler -/
  | schueler
  /-- Ehegatte oder eingetragener Partner -/
  | ehegatte
  /-- ein Elternteil -/
  | elternteil
  deriving DecidableEq, Repr

/-- Erfasst Satz 2 die Bezüge dieser Person? Für den Schüler `ja`. Für Ehegatten und Eltern sagt der Satz nichts; Satz 1
    und die Erläuterungen (1593 d.B., S. 6) sprechen nur von Schüler und Ehegatten bzw. vom Schüler. Daher `offen`. -/
def satz2Erfasst : Bezieher → Wertung
  | .schueler => .ja
  | .ehegatte => .offen
  | .elternteil => .offen

/-- Beginn der modellierten Fassung des § 3 Abs 6 (BGBl. I Nr. 154/2013, § 26 Abs 17). -/
def satz2Beginn : Datum := ⟨2013, 9, 1⟩

/-- § 3 Abs 6 Satz 2: Zählt ein steuerfreier Bezug nach § 5 Z 1 oder 3 bei der Bedürftigkeit? `stichtag` ist der Tag der
    Antragstellung; vor dem 1. September 2013 `none` (andere Fassung, nicht modelliert). Lesart: § 3 Abs 2 bestimmt nur den
    Zeitpunkt für Einkommen, Familienstand und Familiengröße, § 26 Abs 17 nur das Inkrafttreten; dass der Antragstag auch
    die Fassung bestimmt, steht nicht im Text.
    `einJahrOhneEinkommen`: „ab der Zuerkennung“ wird „mindestens ein Jahr kein Einkommen mehr bezogen“; bei der
    Antragstellung ist das noch nicht vergangen (Wertung). `aufgegeben`: die Berufstätigkeit wurde aus schulischen Gründen
    aufgegeben (Wertung). Der Satz verlangt das nicht; BVwG W128 2344811-2 liest es aus den Erläuterungen in Abs 6 hinein
    (siehe Spannungen). Ohne feststehende Aufgabe ist eine Ausnahme deshalb nie sicher. `some .ja` heißt nur: Satz 2 nimmt
    den Bezug nicht aus; die Schätzung nach § 3 Abs 4 und 5 ist hier nicht geprüft. -/
def steuerfreieZaehlen (stichtag : Datum) (wer : Bezieher) (einJahrOhneEinkommen aufgegeben : Wertung) : Option Wertung :=
  if Datum.lt stichtag satz2Beginn then none
  else some (Wertung.nicht (Wertung.und (satz2Erfasst wer)
    (Wertung.und einJahrOhneEinkommen (Wertung.oder aufgegeben .offen))))

/-- Lesart allein nach dem Wortlaut des § 3 Abs 6 Satz 2: ohne das Merkmal der Berufsaufgabe. Zum Vergleich mit
    `steuerfreieZaehlen`. -/
def steuerfreieNachWortlaut (wer : Bezieher) (einJahrOhneEinkommen : Wertung) : Wertung :=
  Wertung.nicht (Wertung.und (satz2Erfasst wer) einJahrOhneEinkommen)

/-- **Satz:** Ohne Berufsaufgabe nimmt der Wortlaut den eigenen Bezug aus, das Modell lässt es offen. -/
theorem wortlaut_und_modell_verschieden :
    steuerfreieNachWortlaut .schueler .ja = .nein ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .ja .nein = some .offen := by decide

/-- Grenze der Fassung (31. August und 1. September 2013) und jeder Ausgang: Beim Schüler zählt der Bezug sicher nicht nur,
    wenn das Jahr ohne Einkommen und die Berufsaufgabe feststehen; fehlt das Jahr, zählt er; sonst ist es offen. -/
theorem steuerfreie_ausgaenge :
    steuerfreieZaehlen ⟨2013, 8, 31⟩ .schueler .ja .ja = none ∧
    steuerfreieZaehlen ⟨2013, 9, 1⟩ .schueler .ja .ja = some .nein ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .nein .ja = some .ja ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .offen .ja = some .offen ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .schueler .ja .offen = some .offen ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .ehegatte .ja .ja = some .offen ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .ehegatte .nein .ja = some .ja ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .ja .ja = some .offen ∧
    steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .nein .ja = some .ja := by decide

/-- **Satz:** Wird nicht mindestens ein Jahr ohne Einkommen erreicht, nimmt Satz 2 den Bezug nicht aus, gleich wessen
    er ist, an jedem Stichtag ab dem 1. September 2013 (die Schätzung nach § 3 Abs 4 und 5 ist hier nicht geprüft). -/
theorem ohne_jahr_zaehlt (stichtag : Datum) (h : Datum.lt stichtag satz2Beginn = false) (wer : Bezieher)
    (aufgegeben : Wertung) : steuerfreieZaehlen stichtag wer .nein aufgegeben = some .ja := by
  cases wer <;> cases aufgegeben <;>
    simp [steuerfreieZaehlen, h, satz2Erfasst, Wertung.und, Wertung.nicht]

example : steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .nein .ja = some .ja :=
  ohne_jahr_zaehlt _ (by decide) _ _

/-- **Satz:** Bezüge von Ehegatten und Eltern nimmt Satz 2 im Modell an keinem Stichtag und bei keiner Wertung sicher aus
    (`some .nein` kommt nicht vor). -/
theorem fremde_nie_sicher_ausgenommen (stichtag : Datum) (wer : Bezieher) (h : wer ≠ .schueler)
    (jahr aufgegeben : Wertung) : steuerfreieZaehlen stichtag wer jahr aufgegeben ≠ some .nein := by
  unfold steuerfreieZaehlen
  split
  · simp
  · cases wer <;> cases jahr <;> cases aufgegeben <;> first | exact absurd rfl h | decide

example : steuerfreieZaehlen ⟨2026, 9, 7⟩ .elternteil .ja .ja ≠ some .nein :=
  fremde_nie_sicher_ausgenommen _ _ (by decide) _ _

end AustrianLawLean.SchBG.Anspruch
