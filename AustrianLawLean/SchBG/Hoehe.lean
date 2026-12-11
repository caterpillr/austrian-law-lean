import AustrianLawLean.ASVG.BemessungUnfall

/-!
# Schülerbeihilfe: Höhe der Schul- und Heimbeihilfe (§§ 4, 9, 11, 11a, 12, 18 SchBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`). Art. II § 9 (`NOR40247490`), § 11 (`NOR40247492`),
§ 11a (`NOR40247493`), § 12 (`NOR40247497`), § 18 (`NOR40136209`). Beträge: Schülerbeihilfen-
Valorisierungsverordnung 2026, BGBl. II Nr. 305/2026, Art. 1 (`NOR40281165`, Gesetzesnummer `20013316`) und
Schülerbeihilfen-Valorisierungsverordnung 2025, BGBl. II Nr. 181/2025, Art. 1 (`NOR40271518`, Gesetzesnummer
`20012951`). Anpassungsfaktor 2026: 1,027 (Verordnung BGBl. II Nr. 226/2025, übernommen aus
`ASVG.BemessungUnfall.anpassungsfaktor2026`).

Zitate:
* **§ 9 Abs 1a bis 3 SchBG:** „(1a) Bei der Berechnung der Höhe der Schulbeihilfe ist von einem jährlichen
  Grundbetrag von 1 520 (Anm. 1) Euro auszugehen. (2) Der Grundbetrag erhöht oder vermindert sich nach Maßgabe
  des § 12. (3) Schulbeihilfen sind jeweils auf volle Euro zu runden. Beträge von weniger als 50 Cent sind dabei
  zu vernachlässigen und Beträge von 50 Cent und mehr auf volle Euro aufzurunden.“
* **§ 11 Abs 2 SchBG:** „Bei der Berechnung der Höhe der Heimbeihilfe ist von einem jährlichen Grundbetrag von
  1 856 Euro (Anm. 1) auszugehen.“
* **§ 11a Abs 1 SchBG:** „Bezieher von Heimbeihilfen haben Anspruch auf eine Fahrtkostenbeihilfe von 142 Euro
  (Anm. 1) .“
* **§ 12 Abs 1 SchBG:** „Die Grundbeträge für die Schul- und Heimbeihilfe erhöhen oder vermindern sich nach
  Maßgabe der Abs. 2 bis 8; steht nur die Schulbeihilfe oder nur die Heimbeihilfe zu, erhöht bzw. vermindert sich
  der jeweilige Grundbetrag nur um die Hälfte der sich aus den Abs. 2 bis 8 ergebenden Beträge.“
* **§ 12 Abs 2 SchBG (Auszug):** „Die Grundbeträge für die Schul- und Heimbeihilfe erhöhen sich um insgesamt
  1 576 Euro (Anm. 1) , wenn 1. die leiblichen Eltern (Wahleltern) des Schülers verstorben sind oder 2. der
  Schüler eine unter § 9 Abs. 1 bzw. unter § 11 Abs. 1 fallende Schule besucht und sich vor der ersten
  Zuerkennung einer Schul- oder Heimbeihilfe durch eigene Einkünfte im Sinne dieses Bundesgesetzes vier Jahre zur
  Gänze selbst erhalten hat, oder 3. der Studierende eine in Semester gegliederte Sonderform besucht und sich
  durch eigene Einkünfte im Sinne dieses Bundesgesetzes zur Gänze selbst erhält oder einen Präsenz-, Ausbildungs-
  oder Zivildienst leistet oder 4. der Schüler verheiratet ist oder in eingetragener Partnerschaft lebt
  und weder mit einem leiblichen Elternteil (Wahlelternteil) noch mit einem leiblichen Elternteil
  (Wahlelternteil) seines Ehepartners oder eingetragenen Partners im gemeinsamen Haushalt lebt.“
* **§ 12 Abs 3 SchBG (Auszug):** „Die Grundbeträge für die Schul- und Heimbeihilfe erhöhen sich weiters um
  insgesamt 1 746 Euro (Anm. 2) , sofern es sich beim Schüler um ein erheblich behindertes Kind im Sinne des
  Familienlastenausgleichsgesetzes 1967“ […]
* **§ 12 Abs 4 Satz 1 SchBG (Auszug):** „An die Stelle der Beträge gemäß § 4 Abs. 4, § 9 Abs. 1a, § 10 Abs. 1a,
  § 11 Abs. 2, § 11a Abs. 1, § 12 Abs. 2, 3, 5, 6, 8, 9 und 10 sowie § 20a treten ab 1. September eines jeden
  Jahres, erstmals mit 1. September 2023, die mit dem für dieses Jahr geltenden Anpassungsfaktor des § 108f ASVG
  vervielfachten und auf Euro gerundeten Beträge.“
* **§ 12 Abs 4 Satz 2 und 3 SchBG:** „Die vervielfachten Beträge sind für jedes Schuljahr durch Verordnung
  festzustellen. Der Vervielfachung sind die für das jeweils vorangegangene Schuljahr festgestellten Beträge
  zugrunde zu legen.“
* **§ 12 Abs 5 SchBG (Auszug):** „Die Grundbeträge für die Schul- und Heimbeihilfe vermindern sich um 1. die
  gemäß Abs. 6 zu errechnende zumutbare Unterhaltsleistung der leiblichen Eltern (Wahleltern), sofern nicht
  Abs. 2 Z 2, 3 oder 4 anzuwenden ist; 2. die 2 810 Euro (Anm. 3) übersteigende Hälfte a) der
  Bemessungsgrundlage für ein eigenes Einkommen (einschließlich Waisenpension) des Schülers und/oder b) […]
  3. die gemäß Abs. 8 zu errechnende zumutbare Unterhaltsleistung des Ehegatten oder des eingetragenen Partners
  des Schülers.“
* **§ 12 Abs 6 SchBG (Auszug):** „Die zumutbare Unterhaltsleistung der leiblichen Eltern (Wahleltern) beträgt
  bis zu 8 426 Euro (Anm. 4) 0% für die nächsten 1 686 Euro (Anm. 5) (bis 10 112 Euro (Anm. 6) ) 10% für die
  nächsten 2 247 Euro (Anm. 7) (bis 12 359 Euro (Anm. 8) ) 15% für die nächsten 2 247 Euro (Anm. 7) (bis 14 606
  Euro (Anm. 9) ) 20% über 14 606 Euro (Anm. 9) 25% der Bemessungsgrundlage. Ein negatives Einkommen gemäß § 2
  Abs. 2 EStG 1988 des einen Elternteiles (Wahlelternteiles) vermindert das Einkommen des anderen Elternteiles
  (Wahlelternteiles) nicht. Leben die leiblichen Eltern (Wahleltern) jedoch nicht in Wohngemeinschaft, so beträgt
  die zumutbare Unterhaltsleistung die Summe der zunächst von jedem Eltern(Wahleltern)teil getrennt zu
  berechnenden Unterhaltsleistungen;“ […]
* **§ 12 Abs 8 SchBG:** „Als zumutbare Unterhaltsleistung des Ehegatten oder des eingetragenen Partners sind 30
  Prozent des 5 730 Euro (Anm. 10) übersteigenden Teiles der Bemessungsgrundlage anzusehen.“
* **§ 12 Abs 9 SchBG (Auszug):** „Als jeweilige Bemessungsgrundlage ist das Einkommen des Schülers, der
  leiblichen Eltern (Wahleltern) des Schülers, sowie des Ehegatten oder eingetragenen Partners des Schülers gemäß
  §§ 4 bis 6 abzüglich nachstehender Absetzbeträge für die folgenden Personen, für die entweder der Schüler,
  einer seiner leiblichen Elternteile (Wahlelternteile) oder sein Ehegatte oder eingetragener Partner kraft
  Gesetzes Unterhalt leistet, anzusehen: 1. für jede noch nicht schulpflichtige Person 3 282 Euro (Anm. 11) ; 2.
  für jede schulpflichtige Person bis einschließlich zur 8.Schulstufe 4 010 Euro (Anm. 12) ; 3. für jede Person
  nach Absolvierung der 8. Schulstufe mit Ausnahme der in Z 4 genannten 5 336 Euro (Anm. 13) ; 4. für jede Person,
  die nach Absolvierung der 8. Schulstufe eine der im § 9 Abs. 1 bzw. im § 11 Abs. 1 genannten Schulen besucht,
  wenn die Voraussetzungen des § 11 Abs. 1 zutreffen, sowie für jede Person, die eine der im § 3 des
  Studienförderungsgesetzes 1992 genannten Anstalten als ordentlicher Hörer (Studierender) besucht oder einem
  solchen gemäß §§ 4 und 5 des Studienförderungsgesetzes 1992 gleichgestellt ist, 6 676 Euro (Anm. 14) ; 5. für
  jedes
  erheblich behinderte Kind im Sinne des Familienlastenausgleichsgesetzes 1967 weitere 2 700 Euro (Anm. 15) . Die
  Absetzbeträge vermindern sich um das 1 944 Euro (Anm. 16) übersteigende Einkommen dieser Person. Für den
  Schüler selbst steht kein Absetzbetrag zu. Für den zweiten Elternteil ist jedenfalls ein Absetzbetrag in der
  Höhe gemäß Z 3 zu berücksichtigen.“ […]
* **§ 12 Abs 10 SchBG (Auszug):** „Als Freibeträge sind zu berücksichtigen: 1. bei den Eltern sowie dem
  Ehegatten oder eingetragenen Partner des Schülers, a) wenn Einkünfte aus nichtselbständiger Arbeit im Sinne des
  § 25 Abs. 1 EStG 1988 zur Berechnung herangezogen werden, jeweils 2 415 Euro (Anm. 17) ; b) wenn nur bei einem
  Elternteil Einkünfte im Sinne der lit. a herangezogen werden, bei diesem 3 427 Euro (Anm. 18) ; 2. beim Schüler,
  seinen Eltern und seinem Ehegatten oder eingetragenen Partner, sofern ausschließlich Einkünfte aus
  nichtselbständiger Arbeit im Sinne des § 25 Abs. 1 EStG 1988 und steuerfreie Bezüge gemäß § 5 Z 1 und 3 zur
  Berechnung herangezogen werden, jeweils weitere 2 192 Euro (Anm. 19) . Die Freibeträge dürfen jedoch die Summe
  der Einkünfte der jeweiligen Personen aus nichtselbständiger Arbeit im Sinne des § 25 Abs. 1 EStG 1988 nicht
  überschreiten.“
* **§ 18 Abs 2 Satz 3 und Abs 3 SchBG:** „In den angeführten Fällen gebührt für jeden Monat ein Zehntel der für
  das Schuljahr“ […] „(3) Die Beihilfen gemäß §§ 9, 11 und 11a gebühren im vollen Ausmaß bzw. gemäß Abs. 2 in dem
  dort genannten Ausmaß, sofern der Antrag bis zum Ende des auf den Beginn des Unterrichtsjahres folgenden
  Dezember bzw. an in Semester gegliederten Sonderformen bis zum Ende des auf den Beginn des Halbjahres folgenden
  Dezember oder Mai eingebracht wird. In den anderen Fällen entfällt der anteilsmäßige Anspruch für die vor der
  Einbringung des Antrages liegenden Monate.“
* **Schülerbeihilfen-Valorisierungsverordnung 2026, Art. 1 (Auszug):** „werden mit Wirksamkeit vom 1. September
  2026 aufgrund des für dieses Jahr geltenden Anpassungsfaktors der § 108f des Allgemeinen
  Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, wie folgt festgesetzt: 1. im § 4 Abs. 4 statt 6 821,00 Euro
  mit 7 005,00 Euro 2. im § 9 Abs. 1a statt 1 845,00 Euro mit 1 895,00 Euro“ […] „6. im § 11 Abs. 2 statt
  2 254,00 Euro mit 2 315,00 Euro 7. im § 11a Abs. 1 statt 173,00 Euro mit 178,00 Euro 8. im § 12 Abs. 2 statt
  1 913,00 Euro mit 1 965,00 Euro 9. im § 12 Abs. 3 statt 2 119,00 Euro mit 2 176,00 Euro 10. im § 12 Abs. 5 Z 2
  statt 3 411,00 Euro mit 3 503,00 Euro 11. im § 12 Abs. 6 statt 10 230,00 Euro mit 10 506,00 Euro 12. im § 12
  Abs. 6 statt 2 047,00 Euro mit 2 102,00 Euro 13. im § 12 Abs. 6 statt 12 277,00 Euro mit 12 608,00 Euro 14. im
  § 12 Abs. 6 jeweils statt 2 728,00 Euro mit 2 802,00 Euro 15. im § 12 Abs. 6 statt 15 005,00 Euro mit
  15 410,00 Euro 16. im § 12 Abs. 6 jeweils statt 17 733,00 Euro mit 18 212,00 Euro 17. im § 12 Abs. 8 statt
  6 956,00 Euro mit 7 144,00 Euro 18. im § 12 Abs. 9 Z 1 statt 3 984,00 Euro mit 4 092,00 Euro 19. im § 12 Abs. 9
  Z 2 statt 4 869,00 Euro mit 5 000,00 Euro 20. im § 12 Abs. 9 Z 3 statt 6 478,00 Euro mit 6 653,00 Euro 21. im
  § 12 Abs. 9 Z 4 statt 8 104,00 Euro mit 8 323,00 Euro 22. im § 12 Abs. 9 Z 5 statt 3 278,00 Euro mit 3 367,00
  Euro 23. im § 12 Abs. 9 statt 2 361,00 Euro mit 2 425,00 Euro 24. im § 12 Abs. 10 Z 1 lit. a statt 2 932,00
  Euro mit 3 011,00 Euro 25. im § 12 Abs. 10 Z 1 lit. b statt 4 161,00 Euro mit 4 273,00 Euro 26. im § 12 Abs. 10
  Z 2 statt 2 661,00 Euro mit 2 733,00 Euro“ […]
* **Schülerbeihilfen-Valorisierungsverordnung 2025, Art. 1 (Auszug):** „werden mit Wirksamkeit vom 1. September
  2025 aufgrund des für dieses Jahr geltenden Anpassungsfaktors“ […] „2. im § 9 Abs. 1a statt 1 764,00 Euro mit
  1 845,00 Euro“ (die übrigen Beträge sind die „statt“-Beträge der Verordnung 2026).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Grundbetrag und geltender Wert.** Der Gesetzestext nennt noch die Beträge vor der ersten Valorisierung (etwa
1 520 Euro Grundbetrag der Schulbeihilfe). Seit 1. September 2023 treten an ihre Stelle die durch Verordnung
festgestellten Beträge (§ 12 Abs 4). Das Modell führt beide: `betraegeGesetz` (Gesetzestext) und
`betraege2025`, `betraege2026` (Verordnungen). Die Verordnung 2026 steht im RIS mit „ab 2026-10-17“, wirkt aber
nach ihrem Art. 1 „mit Wirksamkeit vom 1. September 2026“; für das Schuljahr 2025/26 gelten die Beträge der
Verordnung 2025 (`betraegeFuerSchuljahr`).

## Rechtsprechung

* **VwGH 18. 4. 1994, 92/10/0434** (ECLI:AT:VWGH:1994:1992100434.X05): „Die nach § 12 Abs 5 Z 1 SchBeihG den
  Grundbetrag für die Heimbeihilfe vermindernde zumutbare Unterhaltsleistung der Eltern ist eine nach den in § 12
  Abs 6 SchBeihG iVm § 12 Abs 9 und § 12 Abs 10 SchBeihG sowie den dort jeweils bezogenen Vorschriften
  aufgestellten Richtlinien zu ermittelnde Größe.“ Dazu (X03): Die Bemessungsgrundlage ist „eine fiktive
  Berechnungsgröße, die bereits unter Berücksichtigung von Absetzbeträgen ausgehend vom tatsächlichen Einkommen
  zu ermitteln ist“. Das trägt den Aufbau des Modells: erst Bemessungsgrundlage (Abs 9, 10), dann Staffel
  (Abs 6), dann Verminderung (Abs 5). Die Entscheidung erging zur Fassung BGBl. Nr. 468/1990 (andere Beträge;
  § 12 Abs 1 lautete schon gleich). Im Volltext rechnet der VwGH für einen Schüler, für den nach dem Bescheid
  „nur die Heimbeihilfe in Betracht käme“, selbst nach: „Gemäß § 12 Abs. 5 in Verbindung mit § 12 Abs. 1
  zweiter Halbsatz SchBG vermindert er sich um die Hälfte der gemäß Abs. 6 zu errechnenden zumutbaren
  Unterhaltsleistung der Eltern“; da dieser Betrag den erhöhten Grundbetrag übersteigt, „gebührt daher keine
  Heimbeihilfe“. Das trägt die halbe Verminderung bei einer Beihilfe und Annahme (2) unten
  (`Ergebnis.keineBeihilfe`); den Fall beider Beihilfen behandelt die Entscheidung nicht.
* **BVwG 24. 3. 2026, W277 2316443-1** (ECLI:AT:BVWG:2026:W277.2316443.1.00, Verwaltungsgericht, kein
  Höchstgericht): rechnet für eine Schülerin, der nur Schulbeihilfe zusteht, in dieser Reihenfolge: Erhöhung nach
  § 12 Abs 2 Z 2 zur Hälfte, eigenes Einkommen abzüglich der Freibeträge nach § 12 Abs 10 Z 2, davon die die
  Freigrenze „übersteigende Hälfte“, dieser Betrag „zu halbieren, bevor er vom Grundbetrag in Abzug zu bringen
  ist“, und am Ende Rundung nach § 9 Abs 3. Das Modell rechnet ebenso (`verdoppelt`, `teilEuro`). Die
  Entscheidung zählt außerdem lehrplanmäßige Pflichtpraktika zum Unterricht im Sinne des § 9 Abs 5 (nicht
  modelliert).
* **BVwG 10. 11. 2020, W128 2235160-2** (ECLI:AT:BVWG:2020:W128.2235160.2.00, Verwaltungsgericht): Der
  Schülerin stehen Schul- und Heimbeihilfe zu (dass sie Selbsterhalterin ist, nennt das Gericht in den
  Feststellungen nicht; es wendet die Erhöhung nach § 12 Abs 2 an); das Gericht teilt die Erhöhung „insgesamt“
  je zur Hälfte auf die beiden Beihilfen auf und rechnet jede für sich: „Der Gesamtgrundbetrag der Schulbeihilfe
  beträgt 1.716,-- Euro (1.130 Euro Schulbeihilfe und 586,-- Erhöhungsbetrag)“ und „Der Gesamtgrundbetrag der
  Heimbeihilfe beträgt 1.966,-- Euro (1.380 Euro Heimbeihilfe und 586,-- Erhöhungsbetrag)“. Das Modell folgt dem
  (`verdoppelt`, `betragEuro`); für die Verminderungen rechnet es beide Lesarten (`LesartBeide`, siehe Annahmen).
  Zu § 18 Abs 3, für das Halbjahr einer Sonderform in Semestern: „Gegenständlich hat die Beschwerdeführerin ihren
  Antrag am 19.06.2020 gestellt, weshalb gemäß § 18 Abs. 3 SchBG 1983 der Anspruch für die Monate Februar bis Mai
  2020 entfällt.“ und in der Rechnung „4 Monate Kürzung wg. verspäteter Einreichung“ (die Wiedergabe des Bescheids
  in derselben Entscheidung nennt den 19.07.2020; maßgeblich ist die Feststellung des Gerichts). Der Antragsmonat
  zählt dort mit. Für das Unterrichtsjahr (`gebuehrendeZehntel`) ist das eine **Analogie**: derselbe Satz 2 des
  § 18 Abs 3 („die vor der Einbringung des Antrages liegenden Monate“) gilt für beide.
* Abfragen: `ris.py judikatur "SchBeihG 1983 §12" --gericht Vwgh` (4 Treffer, alle 92/10/0434),
  `"SchBeihG 1983 §9"` und `"SchBeihG 1983 §18"` beim VwGH (0 Treffer), Volltext „Schülerbeihilfe zweiten
  Elternteil Absetzbetrag“ beim BVwG (4 Treffer). Zum Absetzbetrag für den zweiten Elternteil (§ 12 Abs 9: „Für
  den zweiten Elternteil ist jedenfalls …“) wurde zur geltenden Fassung keine Entscheidung gefunden, die ihn
  ausrechnet. VwGH 92/10/0434 zieht nach der Fassung von 1990 „dem Ehegatten (Z. 3)“ einen Absetzbetrag ab,
  also dem anderen Elternteil (Lesart des Zusammenhangs: die Eltern leisten ihm Unterhalt), obwohl beide Eltern
  Einkommen bezogen (ob jene Fassung den Satz über den zweiten Elternteil schon hatte, zeigt
  die gekürzte Wiedergabe in der Entscheidung nicht).
* Weitere Entscheidungen des BVwG zu § 12 (W129 2240878-2 vom 9. 12. 2021, W129 2221246-2 vom 29. 8. 2019; Abfrage
  nach der Norm § 12 und Volltext „Schulbeihilfe Heimbeihilfe zumutbare Unterhaltsleistung“, gelesen auf der
  RIS-Webseite am 11. 12. 2026) rechnen nur mit einer Beihilfe oder ohne Verminderung; keine teilt eine
  Verminderung auf beide Beihilfen auf.
* **BVwG 10. 8. 2026, W129 2345433-1** (ECLI:AT:BVWG:2026:W129.2345433.1.00, Verwaltungsgericht) zu § 18 Abs 3:
  Die Frist ist eine „materiell-rechtliche Fallfrist“ (das BVwG beruft sich auf VwGH 25. 1. 1993, 92/10/0386,
  hier nicht selbst gelesen), für die Rechtzeitigkeit zählt
  das Einlangen bei der Behörde; verspätete Anträge können „nur für Zeiträume ab Antragseinbringung
  anspruchsbegründend sein“. Eine Ausnahme für Minderjährige oder fremduntergebrachte Kinder sieht das Gericht
  nicht, und „Bei einer materiell-rechtlichen Fallfrist kommt eine Wiedereinsetzung in den vorigen Stand
  grundsätzlich nicht in Betracht.“ (Verfahren, nicht modelliert) Ob der Monat des Antrags noch zählt, entscheidet es nicht (im Fall lag der ganze Zeitraum Jahre davor).

## Befunde

* **Der Antrag im Jänner statt im Dezember kostet vier Zehntel (`antrag_ende_dezember_voll`,
  `antrag_jaenner_sechs_zehntel`, `spaeter_nie_mehr`):** Ein Antrag bis Ende Dezember bringt die volle
  Jahresbeihilfe, ein Antrag im Jänner nur sechs Zehntel (Jänner bis Juni), § 18 Abs 3; das gilt für Schul-, Heim-
  und Fahrtkostenbeihilfe (§ 18 Abs 3 nennt §§ 9, 11 und 11a). Lesart: der Monat des Antrags zählt noch mit (er
  liegt nicht „vor der Einbringung“; für das Halbjahr so BVwG W128 2235160-2, für das Unterrichtsjahr Analogie;
  BVwG W129 2345433-1 lässt die Frage offen),
  das Unterrichtsjahr hat die zehn Monate September bis Juni.
* **Keine Sprungstelle bei den Eltern (`elternstaffel_grenzrate`, `elternstaffel_monoton`):** Für jede geordnete
  Tabelle und jede Bemessungsgrundlage gilt: Ein Euro mehr Bemessungsgrundlage der Eltern erhöht die zumutbare
  Unterhaltsleistung um höchstens 25 Cent und senkt sie nie. Mit den Beträgen 2026/27 und wenn nur Elterneinkommen
  zählt (`elternFall`) sinkt damit eine Beihilfe vor der Rundung um höchstens 12,5 Cent je Euro
  (`verdoppelt_grenzrate`), Schul- und Heimbeihilfe zusammen nach der Lesart `jeZurHaelfte` um höchstens 25 Cent
  (`verdoppelt_grenzrate_beide`; nach `jeVoll` jede um bis zu 25 Cent), und mehr Elterneinkommen gibt nie mehr
  Beihilfe (`betrag_monoton_eltern`).
* **Wo die Schulbeihilfe endet (`schulbeihilfe_letzter_euro`, `schulbeihilfe_null`):** Für eine Schülerin ohne
  eigenes Einkommen, ohne Erhöhung, deren Eltern zusammenleben, gibt es im Schuljahr 2026/27 bei einer
  Bemessungsgrundlage der Eltern von 28 604,40 Euro noch 1 Euro Schulbeihilfe (0,50 Euro, aufgerundet), ab
  28 604,41 Euro keine mehr (und mit `betrag_monoton_eltern` für jede höhere nicht). Die Heimbeihilfe allein endet
  erst nach 31 964,40 Euro, mit ihr die Fahrtkostenbeihilfe (`heimbeihilfe_letzter_euro`, `heimbeihilfe_null`).
* **Stehen beide Beihilfen zu, hängt die Höhe an einer offenen Lesart (`LesartBeide`, `jeVoll_beide_weniger`,
  `heimbeihilfe_grenze_jeVoll`):** Bei 20 000 Euro Bemessungsgrundlage der Eltern (2026/27) sind es nach
  `jeZurHaelfte` 1 076 + 1 496 Euro, nach `jeVoll` 257 + 677 Euro (`Faelle/Schulbeihilfe.lean`). Nach `jeVoll`
  bekäme, wem beide zustehen, bei 30 000 Euro nichts, mit der Heimbeihilfe allein 246 Euro; nach `jeZurHaelfte`
  nie weniger als mit einer allein (`beide_nie_weniger`, ausgewiesen).
* **Halbe Erhöhung, kaufmännisch gerundet (`halbe_erhoehung_gerundet`):** Steht nur die Schulbeihilfe zu,
  zählt die Erhöhung nach § 12 Abs 2 (1 965 Euro) zur Hälfte, 982,50 Euro; der Grundbetrag 1 895 Euro wird zu
  2 877,50 Euro, gerundet 2 878 Euro. Stehen beide zu, bekommt jede die Hälfte der Erhöhung „insgesamt“ (so BVwG
  W128 2235160-2): zusammen 6 176 Euro.
* **Selbsterhalter: das Einkommen der Eltern zählt nicht (`selbsterhalter_eltern_egal`):** In den Fällen des
  § 12 Abs 2 Z 2 bis 4 ändert keine Bemessungsgrundlage der Eltern das Ergebnis (der Satz entfaltet die
  Ausnahme „sofern nicht Abs. 2 Z 2, 3 oder 4 anzuwenden ist“ und ist insoweit *ausgewiesen*).
* **Die Staffel ist in sich stimmig (`staffel_stimmig`):** In Gesetz, Verordnung 2025 und Verordnung 2026 ergibt
  „bis“-Grenze plus „für die nächsten“-Betrag jeweils die nächste „bis“-Grenze, obwohl die Verordnung jeden Betrag
  für sich rundet. Geprüft an diesen drei Tabellen, nicht allgemein.
* **Die Verordnung 2026 ist aus der Verordnung 2025 richtig gerechnet (`verordnung2026_aus_2025`,
  `verordnung2026_rundet_kaufmaennisch`):** Alle 22 Beträge, die das Modell führt, sind die Beträge 2025 mal dem
  Anpassungsfaktor 2026 von 1,027, auf Euro gerundet, so wie es § 12 Abs 4 anordnet (Ausgangsbetrag: die Beträge des
  vorangegangenen Schuljahres, Satz 3). Gerundet ist auf den nächsten Euro, nicht ab und nicht auf: Abgeschnitten
  wäre der Grundbetrag der Schulbeihilfe 1 894 statt 1 895 Euro, aufgerundet die Erhöhung nach Abs 3 2 177 statt
  2 176 Euro. Dass genau 50 Cent aufgerundet werden (kaufmännisch), zeigen die Tabellen nicht, weil kein Produkt auf
  genau 50 Cent endet (Lesart). Geprüft an
  diesen beiden Tabellen; ebenso die drei Beträge der besonderen Schulbeihilfe (`Besondere.verordnung2026_aus_2025`).
* **Für ein erheblich behindertes Kind endet die Schulbeihilfe später (`behindert_nie_weniger`,
  `behindert_letzter_euro`):** Für jeden Fall gilt: Die Erhöhung nach § 12 Abs 3 (2 176 Euro „insgesamt“, bei einer
  Beihilfe die Hälfte) kommt vor der Rundung und vor dem Abschneiden bei 0 ungekürzt dazu, nie gibt es weniger
  (nach der Rundung kann der Zuwachs kleiner sein: bei 30 000 Euro Bemessungsgrundlage der Eltern 914 statt 0 Euro).
  Mit der Schulbeihilfe allein, Eltern zusammen und sonst nichts endet sie im Schuljahr 2026/27 erst nach
  37 308,40 statt nach 28 604,40 Euro Bemessungsgrundlage der Eltern, 8 704 Euro später (in der 25-%-Stufe; bei
  beiden Beihilfen nach `jeVoll` oder mit eigenem Einkommen ist der Abstand ein anderer). Ebenso gibt ein Erhöhungsgrund nach Abs 2 nie weniger
  (`erhoehungsgrund_nie_weniger`).
* **Absetzbetrag und Freibetrag an ihren Grenzen (`absetzbetrag_grenze`, `freibetrag_gedeckelt`):** Ein Kind
  mit 2 425 Euro eigenem Einkommen behält den vollen Absetzbetrag, jeder Cent darüber mindert ihn; der
  Freibetrag nach Abs 10 ist durch die Einkünfte aus nichtselbständiger Arbeit gedeckelt.

**Annahmen (Lesarten):** (1) Stehen Schul- und Heimbeihilfe zu, wird jede für sich gerechnet und gerundet, und
jede trägt die Hälfte der Erhöhungen „insgesamt“ (Abs 2, 3; so rechnet BVwG W128 2235160-2). Wie die
Verminderungen (Abs 5) die beiden Grundbeträge treffen, ist **offen**: Abs 5 sagt „Die Grundbeträge … vermindern
sich um“ einen Betrag, ohne „insgesamt“, und Abs 1 Halbsatz 2 halbiert nur, wenn eine Beihilfe allein zusteht.
Nach der Lesart `jeVoll` vermindert sich jeder Grundbetrag um den vollen Betrag, nach `jeZurHaelfte` trägt jeder die
Hälfte. Das Modell rechnet beide (`LesartBeide` im Konstruktor `Art.beide`); Hauptlesart ist `jeZurHaelfte`, weil
sonst, wem beide Beihilfen zustehen, weniger bekommen kann als mit der Heimbeihilfe allein
(`jeVoll_beide_weniger`). Eine Entscheidung oder Materialien dazu wurden nicht gefunden (gesucht:
`ris.py judikatur "SchBeihG 1983 §12"` beim VwGH, nur 92/10/0434; die vier BVwG-Entscheidungen, die die Abfragen
oben liefern, rechnen keinen Fall mit beiden Beihilfen und Elterneinkommen; Erläuterungen in RV 192 d.B. XVI. GP
und RV 1593 d.B. XVIII. GP ohne Aussage dazu). Rechnete man stattdessen einen
Gesamtbetrag (Summe der Grundbeträge minus Verminderung, einmal gerundet), bekäme ab etwa 28 608 Euro
Bemessungsgrundlage der Eltern, wem beide zustehen, weniger als mit der Heimbeihilfe allein. Ebenso Lesart: Eine
rechnerisch negative Beihilfe wird bei 0 abgeschnitten und mindert die andere nicht. (2) Ist der gerundete Betrag 0 Euro oder weniger, gibt es keine Beihilfe; das Modell liest das
als fehlende Bedürftigkeit nach § 2 Z 1 (`Ergebnis.keineBeihilfe`). Eine Mindestgrenze wie in § 32 Abs 2 StudFG
hat das SchBG nicht. (3) In § 12 Abs 5 Z 2 werden lit. a und b zusammengezählt, bevor die Hälfte genommen wird
(Parameter `eigeneBemessungsgrundlage`). (4) Die Bemessungsgrundlagen nach Abs 9 und 10 sind Eingaben in Cent;
`absetzbetrag` und `freibetrag` rechnen die Bausteine, nicht die ganze Bemessungsgrundlage.

## Nicht modelliert

* Das Einkommen selbst (§§ 4 bis 6: Einkommen nach § 2 Abs 2 EStG 1988, Hinzurechnungen, Pauschalierungsausgleich,
  Freibetrag für Ferialarbeit nach § 4 Abs 4), Schätzung (§ 3 Abs 4 und 5) und Nachweis (§ 3 Abs 3).
* Der Exekutionstitel und die tatsächliche Unterhaltsleistung (§ 12 Abs 5 Z 2 lit. b, Abs 7) und die Halbierung
  der Absetzbeträge bei getrennt lebenden Eltern (Abs 9 vorletzter Satz); der Absetzbetrag für den „zweiten
  Elternteil“ (Abs 9) ist ein Baustein, wie er in die gemeinsame Bemessungsgrundlage eingeht, bleibt offen.
* Kürzung bei weniger als zehn Unterrichtsmonaten (§ 9 Abs 5, § 11 Abs 6, für die Fahrtkostenbeihilfe § 11a Abs 2),
  Semester-Sonderformen, Erhöhung während des Jahres (§ 17), Wegfall (§ 18 Abs 2 Satz 1 und 2), Rückzahlung (§ 21),
  Auszahlung (§ 18 Abs 1 und 5). Ob der Zehntelbetrag nach § 18 Abs 2 und 3 nochmals auf volle Euro gerundet wird
  (§ 9 Abs 3 rundet die Beihilfe): im Modell nicht (Lesart).
* Was nicht als Einkunft gilt (§ 23a: sonstige Bezüge bis 620 Euro, Zulagen und Zuschläge nach § 68 EStG 1988).
* Besondere Schulbeihilfe siehe `SchBG/Besondere.lean`; Anspruch dem Grunde nach siehe `SchBG/Anspruch.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchBG.Hoehe

/-! ## Beträge -/

/-- Die Beträge, die § 12 Abs 4 jährlich anpasst, in ganzen Euro. -/
structure Betraege where
  /-- § 9 Abs 1a: Grundbetrag der Schulbeihilfe (jährlich). -/
  grundSchul : Nat
  /-- § 11 Abs 2: Grundbetrag der Heimbeihilfe (jährlich). -/
  grundHeim : Nat
  /-- § 11a Abs 1: Fahrtkostenbeihilfe. -/
  fahrtkosten : Nat
  /-- § 12 Abs 2: Erhöhung „insgesamt“ (Waise, Selbsterhalt, verheiratet). -/
  erhoehungAbs2 : Nat
  /-- § 12 Abs 3: Erhöhung für ein erheblich behindertes Kind. -/
  erhoehungAbs3 : Nat
  /-- § 12 Abs 5 Z 2: Freigrenze, die die Hälfte der eigenen Bemessungsgrundlage übersteigen muss. -/
  eigenFreigrenze : Nat
  /-- § 12 Abs 6: „bis zu … 0%“. -/
  bis0 : Nat
  /-- § 12 Abs 6: Breite der 10-%-Stufe („für die nächsten …“). -/
  breite10 : Nat
  /-- § 12 Abs 6: Ende der 10-%-Stufe („bis …“). -/
  bis10 : Nat
  /-- § 12 Abs 6: Breite der 15-%- und der 20-%-Stufe („jeweils“). -/
  breite15und20 : Nat
  /-- § 12 Abs 6: Ende der 15-%-Stufe. -/
  bis15 : Nat
  /-- § 12 Abs 6: Ende der 20-%-Stufe; darüber 25 %. -/
  bis20 : Nat
  /-- § 12 Abs 8: Freigrenze beim Ehegatten oder eingetragenen Partner. -/
  ehegattenFreigrenze : Nat
  /-- § 12 Abs 9 Z 1 bis 4: Absetzbeträge nach Kategorie. -/
  absetzVorschule : Nat
  absetzBis8 : Nat
  absetzNach8 : Nat
  absetzAuswaertsOderStudium : Nat
  /-- § 12 Abs 9 Z 5: zusätzlich für ein erheblich behindertes Kind. -/
  absetzBehindert : Nat
  /-- § 12 Abs 9: Einkommen der Person, ab dem der Absetzbetrag sinkt. -/
  absetzEinkommensgrenze : Nat
  /-- § 12 Abs 10 Z 1 lit. a, lit. b und Z 2. -/
  freiNichtselbst : Nat
  freiNichtselbstAllein : Nat
  freiNurNichtselbst : Nat
  deriving Repr

/-- Beträge im Text des Gesetzes (vor der ersten Valorisierung nach § 12 Abs 4, nicht mehr anzuwenden). -/
def betraegeGesetz : Betraege where
  grundSchul := 1520
  grundHeim := 1856
  fahrtkosten := 142
  erhoehungAbs2 := 1576
  erhoehungAbs3 := 1746
  eigenFreigrenze := 2810
  bis0 := 8426
  breite10 := 1686
  bis10 := 10112
  breite15und20 := 2247
  bis15 := 12359
  bis20 := 14606
  ehegattenFreigrenze := 5730
  absetzVorschule := 3282
  absetzBis8 := 4010
  absetzNach8 := 5336
  absetzAuswaertsOderStudium := 6676
  absetzBehindert := 2700
  absetzEinkommensgrenze := 1944
  freiNichtselbst := 2415
  freiNichtselbstAllein := 3427
  freiNurNichtselbst := 2192

/-- Beträge ab 1. September 2025 (Verordnung BGBl. II Nr. 181/2025; die Beträge stehen als „statt“-Beträge in
    Art. 1 der Verordnung 2026). -/
def betraege2025 : Betraege where
  grundSchul := 1845
  grundHeim := 2254
  fahrtkosten := 173
  erhoehungAbs2 := 1913
  erhoehungAbs3 := 2119
  eigenFreigrenze := 3411
  bis0 := 10230
  breite10 := 2047
  bis10 := 12277
  breite15und20 := 2728
  bis15 := 15005
  bis20 := 17733
  ehegattenFreigrenze := 6956
  absetzVorschule := 3984
  absetzBis8 := 4869
  absetzNach8 := 6478
  absetzAuswaertsOderStudium := 8104
  absetzBehindert := 3278
  absetzEinkommensgrenze := 2361
  freiNichtselbst := 2932
  freiNichtselbstAllein := 4161
  freiNurNichtselbst := 2661

/-- Beträge ab 1. September 2026 (Verordnung BGBl. II Nr. 305/2026, Art. 1 Z 2 und 6 bis 26). -/
def betraege2026 : Betraege where
  grundSchul := 1895
  grundHeim := 2315
  fahrtkosten := 178
  erhoehungAbs2 := 1965
  erhoehungAbs3 := 2176
  eigenFreigrenze := 3503
  bis0 := 10506
  breite10 := 2102
  bis10 := 12608
  breite15und20 := 2802
  bis15 := 15410
  bis20 := 18212
  ehegattenFreigrenze := 7144
  absetzVorschule := 4092
  absetzBis8 := 5000
  absetzNach8 := 6653
  absetzAuswaertsOderStudium := 8323
  absetzBehindert := 3367
  absetzEinkommensgrenze := 2425
  freiNichtselbst := 3011
  freiNichtselbstAllein := 4273
  freiNurNichtselbst := 2733

/-- § 12 Abs 4: Beträge für das Schuljahr, das am 1. September des angegebenen Jahres beginnt. Nur die Schuljahre
    2025/26 und 2026/27 sind modelliert (`none`: nicht modelliert, nicht „keine Beträge“). -/
def betraegeFuerSchuljahr : Nat → Option Betraege
  | 2025 => some betraege2025
  | 2026 => some betraege2026
  | _ => none

/-- Stichtag: Der Grundbetrag der Schulbeihilfe ist im Schuljahr 2025/26 ein anderer als 2026/27; die
    Verordnung 2026 wirkt nicht auf das Schuljahr 2025/26 zurück. -/
theorem stichtag_grundbetrag :
    (betraegeFuerSchuljahr 2025).map (·.grundSchul) = some 1845 ∧
    (betraegeFuerSchuljahr 2026).map (·.grundSchul) = some 1895 ∧
    betraegeFuerSchuljahr 2024 = none := by decide +kernel

/-- Die Staffel des § 12 Abs 6 ist stimmig: „bis“-Grenze plus „für die nächsten“-Betrag ergibt die nächste
    „bis“-Grenze. -/
def Betraege.staffelStimmig (b : Betraege) : Bool :=
  b.bis0 + b.breite10 == b.bis10 && b.bis10 + b.breite15und20 == b.bis15 &&
    b.bis15 + b.breite15und20 == b.bis20

/-- **Befund:** Die Staffel ist im Gesetzestext und in beiden Verordnungen stimmig, obwohl § 12 Abs 4 jeden
    Betrag für sich vervielfacht und rundet. Geprüft an diesen drei Tabellen. -/
theorem staffel_stimmig :
    betraegeGesetz.staffelStimmig = true ∧ betraege2025.staffelStimmig = true ∧
    betraege2026.staffelStimmig = true := by decide +kernel

/-! ## Zumutbare Unterhaltsleistung der Eltern (§ 12 Abs 6)

Einheit der Unterhaltsleistung: Hundertstel-Cent (Prozentsatz mal Cent), damit 10 % und 15 % von jedem Cent-Betrag
exakt bleiben. Die Bemessungsgrundlage ist in Cent. -/

/-- Anteil einer Bemessungsgrundlage `bg` (Cent) zwischen `von` und `bis` (Euro). -/
def schicht (bg von bis : Nat) : Nat := min bg (bis * 100) - von * 100

/-- § 12 Abs 6: zumutbare Unterhaltsleistung in Hundertstel-Cent; 0 % bis `bis0`, dann 10, 15, 20 und über
    `bis20` 25 % („für die nächsten“: Stufentarif, jeder Satz nur auf seine Schicht). -/
def elternstaffel (b : Betraege) (bg : Nat) : Nat :=
  10 * schicht bg b.bis0 b.bis10 + 15 * schicht bg b.bis10 b.bis15 + 20 * schicht bg b.bis15 b.bis20 +
    25 * (bg - b.bis20 * 100)

/-- Grenze der 0-%-Stufe, beidseitig: bei 10 506,00 Euro noch nichts, ab 10 506,01 Euro 10 % des Cents
    (10 Hundertstel-Cent). -/
theorem elternstaffel_grenze_null :
    elternstaffel betraege2026 1050600 = 0 ∧ elternstaffel betraege2026 1050601 = 10 := by decide +kernel

/-- Grenze der 25-%-Stufe, beidseitig: der Cent über 18 212 Euro kostet 25 Hundertstel-Cent, der Cent davor 20. -/
theorem elternstaffel_grenze_oben :
    elternstaffel betraege2026 1821200 - elternstaffel betraege2026 1821199 = 20 ∧
    elternstaffel betraege2026 1821201 - elternstaffel betraege2026 1821200 = 25 := by decide +kernel

/-- Bei 18 212 Euro beträgt die zumutbare Unterhaltsleistung 1 190,90 Euro (10 % von 2 102, 15 % und 20 % von je
    2 802 Euro). -/
theorem elternstaffel_bis20 : elternstaffel betraege2026 1821200 = 1190 * 10000 + 9000 := by decide +kernel

/-- Hilfssatz: Eine Schicht wächst mit der Bemessungsgrundlage. -/
theorem schicht_monoton (bg d von bis : Nat) : schicht bg von bis ≤ schicht (bg + d) von bis := by
  simp only [schicht, Nat.min_def]
  split <;> split <;> omega

/-- Hilfssatz: Bei geordneten Grenzen ergeben die Schichten zusammen den Teil über der untersten Grenze. -/
theorem schichten_teleskop (x a b c e : Nat) (h1 : a ≤ b) (h2 : b ≤ c) (h3 : c ≤ e) :
    schicht x a b + schicht x b c + schicht x c e + (x - e * 100) = x - a * 100 := by
  simp only [schicht, Nat.min_def]
  split <;> split <;> split <;> omega

/-- **Satz (Monotonie):** Für jede Bemessungsgrundlage gilt: mehr Bemessungsgrundlage, nie weniger zumutbare
    Unterhaltsleistung (für jede Tabelle `b`). -/
theorem elternstaffel_monoton (b : Betraege) (bg d : Nat) :
    elternstaffel b bg ≤ elternstaffel b (bg + d) := by
  have h1 := schicht_monoton bg d b.bis0 b.bis10
  have h2 := schicht_monoton bg d b.bis10 b.bis15
  have h3 := schicht_monoton bg d b.bis15 b.bis20
  unfold elternstaffel
  omega

/-- **Satz (Grenzrate):** Für jede stimmig geordnete Tabelle (`bis0 ≤ bis10 ≤ bis15 ≤ bis20`) und jede
    Bemessungsgrundlage gilt: `d` Cent mehr erhöhen die zumutbare Unterhaltsleistung um höchstens 25 % von `d`.
    Die Staffel hat keine Sprungstelle. -/
theorem elternstaffel_grenzrate (b : Betraege) (h1 : b.bis0 ≤ b.bis10) (h2 : b.bis10 ≤ b.bis15)
    (h3 : b.bis15 ≤ b.bis20) (bg d : Nat) :
    elternstaffel b (bg + d) ≤ elternstaffel b bg + 25 * d := by
  have t1 := schichten_teleskop bg b.bis0 b.bis10 b.bis15 b.bis20 h1 h2 h3
  have t2 := schichten_teleskop (bg + d) b.bis0 b.bis10 b.bis15 b.bis20 h1 h2 h3
  have m1 := schicht_monoton bg d b.bis0 b.bis10
  have m2 := schicht_monoton bg d b.bis10 b.bis15
  have m3 := schicht_monoton bg d b.bis15 b.bis20
  unfold elternstaffel
  omega

/-! ## Bausteine der Bemessungsgrundlage (§ 12 Abs 9 und 10) -/

/-- § 12 Abs 9 Z 1 bis 4: Kategorie einer Person, für die Unterhalt geleistet wird. -/
inductive Kategorie where
  /-- Z 1: noch nicht schulpflichtig. -/
  | vorschule
  /-- Z 2: schulpflichtig bis einschließlich 8. Schulstufe. -/
  | bis8
  /-- Z 3: nach der 8. Schulstufe, außer Z 4. -/
  | nach8
  /-- Z 4: auswärtiger Schulbesuch nach § 11 Abs 1 oder Studium nach § 3 StudFG. -/
  | auswaertsOderStudium
  deriving DecidableEq, Repr

/-- § 12 Abs 9: Absetzbetrag (Cent) für eine Person mit eigenem Einkommen eink (Cent), vermindert um das die
    Einkommensgrenze übersteigende Einkommen; Z 5 kommt für ein erheblich behindertes Kind dazu. -/
def absetzbetrag (b : Betraege) (k : Kategorie) (behindert : Bool) (eink : Nat) : Nat :=
  let basis := match k with
    | .vorschule => b.absetzVorschule
    | .bis8 => b.absetzBis8
    | .nach8 => b.absetzNach8
    | .auswaertsOderStudium => b.absetzAuswaertsOderStudium
  (basis + (if behindert then b.absetzBehindert else 0)) * 100 - (eink - b.absetzEinkommensgrenze * 100)

/-- Die vier Kategorien des § 12 Abs 9 Z 1 bis 4 ohne eigenes Einkommen (2026/27). -/
theorem absetzbetrag_kategorien :
    absetzbetrag betraege2026 .vorschule false 0 = 409200 ∧ absetzbetrag betraege2026 .bis8 false 0 = 500000 ∧
    absetzbetrag betraege2026 .nach8 false 0 = 665300 ∧
    absetzbetrag betraege2026 .auswaertsOderStudium false 0 = 832300 := by decide +kernel

/-- § 12 Abs 9: Grenze des eigenen Einkommens, beidseitig: Ein Kind nach der 8. Schulstufe mit 2 425,00 Euro
    eigenem Einkommen behält den vollen Absetzbetrag (6 653 Euro), mit 2 425,01 Euro fehlt ein Cent. -/
theorem absetzbetrag_grenze :
    absetzbetrag betraege2026 .nach8 false 242500 = 665300 ∧
    absetzbetrag betraege2026 .nach8 false 242501 = 665299 := by decide +kernel

/-- § 12 Abs 9 Z 5: Ein erheblich behindertes Kind, das noch nicht schulpflichtig ist (Kategorie Z 1), zählt
    4 092 + 3 367 = 7 459 Euro. -/
theorem absetzbetrag_behindert : absetzbetrag betraege2026 .vorschule true 0 = 745900 := by decide +kernel

/-- § 12 Abs 10: Freibetrag (Cent) einer Person. schueler: die Person ist der Schüler selbst (Z 1 gilt nur „bei
    den Eltern sowie dem Ehegatten oder eingetragenen Partner“, Z 2 auch beim Schüler); nichtselbst: Einkünfte aus
    nichtselbständiger Arbeit (Cent); nurEinElternteilNichtselbst: lit. b; ausschliesslich: Z 2 (nur
    nichtselbständige Einkünfte und steuerfreie Bezüge nach § 5 Z 1 und 3). Gedeckelt durch nichtselbst (letzter
    Satz). -/
def freibetrag (b : Betraege) (schueler : Bool) (nichtselbst : Nat)
    (nurEinElternteilNichtselbst ausschliesslich : Bool) : Nat :=
  let z1 := if schueler || nichtselbst = 0 then 0
    else if nurEinElternteilNichtselbst then b.freiNichtselbstAllein else b.freiNichtselbst
  let z2 := if ausschliesslich then b.freiNurNichtselbst else 0
  min ((z1 + z2) * 100) nichtselbst

/-- § 12 Abs 10 letzter Satz, beidseitig: Ein Elternteil mit 5 744 Euro Lohn (beide Freibeträge 3 011 + 2 733)
    bekommt den vollen Freibetrag, mit 5 743 Euro Lohn nur 5 743 Euro. -/
theorem freibetrag_gedeckelt :
    freibetrag betraege2026 false 574400 false true = 574400 ∧
    freibetrag betraege2026 false 574300 false true = 574300 ∧
    freibetrag betraege2026 false 4000000 false true = 574400 := by decide +kernel

/-- § 12 Abs 10 Z 2: Der Schüler selbst bekommt nur den Freibetrag der Z 2 (2 733 Euro), nicht den der Z 1. -/
theorem freibetrag_schueler :
    freibetrag betraege2026 true 300000 false true = 273300 ∧
    freibetrag betraege2026 true 300000 false false = 0 := by decide +kernel

/-- § 12 Abs 10 Z 1 lit. b: Hat nur ein Elternteil Lohn, bekommt er 4 273 statt 3 011 Euro. -/
theorem freibetrag_allein :
    freibetrag betraege2026 false 4000000 true false = 427300 ∧
    freibetrag betraege2026 false 4000000 false false = 301100 := by decide +kernel

/-! ## Schul- und Heimbeihilfe -/

/-- § 12 Abs 1, wenn Schul- und Heimbeihilfe zustehen: wie die Verminderungen nach Abs 5 die beiden Grundbeträge
    treffen. Das Gesetz sagt es nicht ausdrücklich, eine Entscheidung oder Materialien dazu wurden nicht gefunden
    (Kopf, Annahme 1). Das Modell rechnet beide Lesarten; wer einen Betrag für beide Beihilfen will, muss eine
    nennen. -/
inductive LesartBeide where
  /-- Die Verminderung ist ein Betrag für beide Grundbeträge, jeder trägt die Hälfte (so wie die Erhöhung
      „insgesamt“, die BVwG W128 2235160-2 je zur Hälfte aufteilt). Hauptlesart des Moduls. -/
  | jeZurHaelfte
  /-- Jeder Grundbetrag vermindert sich um den vollen Betrag; halbiert wird nach Halbsatz 2 nur, wenn eine Beihilfe
      allein zusteht. -/
  | jeVoll
  deriving DecidableEq, Repr

/-- Welche Beihilfe dem Grunde nach zusteht (§ 12 Abs 1). -/
inductive Art where
  /-- nur Schulbeihilfe (§ 9) -/
  | schul
  /-- nur Heimbeihilfe (§ 11) -/
  | heim
  /-- Schul- und Heimbeihilfe, mit der Lesart, wie sich die Verminderungen verteilen. -/
  | beide (l : LesartBeide)
  deriving DecidableEq, Repr

/-- Wie oft die halbe Verminderung einen Grundbetrag trifft: einmal, außer bei beiden Beihilfen nach der Lesart
    `jeVoll` (dann der volle Betrag, also zweimal die Hälfte). -/
def verminderungsFaktor : Art → Int
  | .beide .jeVoll => 2
  | _ => 1

/-- Eine der beiden Beihilfen, für die das Modell einen Betrag rechnet. -/
inductive Teil where
  /-- Schulbeihilfe (§ 9) -/
  | schul
  /-- Heimbeihilfe (§ 11) -/
  | heim
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Z 1 bis 4: Erhöhungsgrund (Tatsachen, keine Wertung). -/
inductive Erhoehungsgrund where
  /-- Z 1: leibliche Eltern (Wahleltern) verstorben. -/
  | elternVerstorben
  /-- Z 2: vor der ersten Zuerkennung vier Jahre zur Gänze selbst erhalten. -/
  | selbsterhalt
  /-- Z 3: Sonderform in Semestern, selbst erhalten oder Präsenz-, Ausbildungs-, Zivildienst. -/
  | semesterSelbsterhalt
  /-- Z 4: verheiratet oder eingetragene Partnerschaft, nicht im Haushalt der (Schwieger-)Eltern. -/
  | verheiratet
  deriving DecidableEq, Repr

/-- § 12 Abs 6: Bemessungsgrundlagen der Eltern (Cent). -/
inductive Eltern where
  /-- Kein Elterneinkommen heranzuziehen (etwa beide verstorben). -/
  | keine
  /-- Eltern in Wohngemeinschaft: eine gemeinsame Bemessungsgrundlage. -/
  | gemeinsam (bg : Nat)
  /-- Eltern nicht in Wohngemeinschaft: getrennt berechnet, Summe (Abs 6 letzter Satz). -/
  | getrennt (bg1 bg2 : Nat)
  deriving DecidableEq, Repr

/-- Der Fall eines Schülers für die Höhe. Alle Felder ohne Voreinstellung (ein nicht angegebenes Einkommen oder
    ein nicht angegebener Erhöhungsgrund soll nicht still als 0 oder „keiner“ zählen); Bemessungsgrundlagen in
    Cent. -/
structure Fall where
  art : Art
  /-- § 12 Abs 2: Erhöhungsgrund (`none`: es liegt keiner vor). -/
  erhoehung : Option Erhoehungsgrund
  /-- § 12 Abs 3: erheblich behindertes Kind im Sinne des FLAG (Tatsache aus dem FLAG-Verfahren). -/
  behindert : Bool
  eltern : Eltern
  /-- § 12 Abs 5 Z 2 lit. a und b zusammen (Lesart, siehe Kopf). -/
  eigeneBemessungsgrundlage : Nat
  /-- § 12 Abs 8: Bemessungsgrundlage des Ehegatten oder eingetragenen Partners (0: keiner). -/
  ehegattenBemessungsgrundlage : Nat
  deriving Repr

/-- § 12 Abs 5 Z 1: Elternteil der Verminderung (Hundertstel-Cent); entfällt in den Fällen des Abs 2 Z 2 bis 4. -/
def elternVerminderung (b : Betraege) (f : Fall) : Nat :=
  match f.erhoehung with
  | some .selbsterhalt | some .semesterSelbsterhalt | some .verheiratet => 0
  | _ => match f.eltern with
    | .keine => 0
    | .gemeinsam bg => elternstaffel b bg
    | .getrennt bg1 bg2 => elternstaffel b bg1 + elternstaffel b bg2

/-- § 12 Abs 5 Z 2: die die Freigrenze übersteigende Hälfte der eigenen Bemessungsgrundlage (Hundertstel-Cent;
    die Hälfte von bg Cent sind bg · 50 Hundertstel-Cent). -/
def eigeneVerminderung (b : Betraege) (bg : Nat) : Nat := bg * 50 - b.eigenFreigrenze * 10000

/-- § 12 Abs 8: 30 % des die Freigrenze übersteigenden Teils (Hundertstel-Cent). -/
def ehegattenVerminderung (b : Betraege) (bg : Nat) : Nat := 30 * (bg - b.ehegattenFreigrenze * 100)

/-- § 12 Abs 2 und 3: Erhöhungen „insgesamt“ in Euro. -/
def erhoehungEuro (b : Betraege) (f : Fall) : Nat :=
  (if f.erhoehung.isSome then b.erhoehungAbs2 else 0) + (if f.behindert then b.erhoehungAbs3 else 0)

/-- § 9 Abs 1a, § 11 Abs 2: Grundbetrag einer Beihilfe in Euro. -/
def grundEuro (b : Betraege) : Teil → Nat
  | .schul => b.grundSchul
  | .heim => b.grundHeim

/-- Das Doppelte einer Beihilfe vor der Rundung, in Hundertstel-Cent (also in Zwanzigtausendstel-Euro): Grundbetrag
    plus die **Hälfte** der Erhöhungen minus die Hälfte der Verminderungen. Bei nur einer Beihilfe ist das § 12 Abs 1
    Halbsatz 2. Bei beiden trägt jede die Hälfte der Erhöhung „insgesamt“ (BVwG W128 2235160-2) und, je nach
    `LesartBeide`, die Hälfte oder den vollen Betrag der Verminderungen (`verminderungsFaktor`). Das Verdoppeln
    hält die Hälfte exakt. -/
def verdoppelt (b : Betraege) (f : Fall) (t : Teil) : Int :=
  2 * ((grundEuro b t : Int) * 10000) +
    ((erhoehungEuro b f : Int) * 10000 - verminderungsFaktor f.art * ((elternVerminderung b f : Int) +
      (eigeneVerminderung b f.eigeneBemessungsgrundlage : Int) +
      (ehegattenVerminderung b f.ehegattenBemessungsgrundlage : Int)))

/-- § 9 Abs 3, § 11 Abs 4: eine Beihilfe auf volle Euro gerundet, ab 50 Cent aufgerundet; nicht positiv ergibt 0. -/
def teilEuro (b : Betraege) (f : Fall) (t : Teil) : Nat :=
  ((verdoppelt b f t + 10000) / 20000).toNat

/-- Jahresbetrag in Euro: die zustehende Beihilfe, bei beiden die Summe der beiden je für sich gerundeten
    Beihilfen. -/
def betragEuro (b : Betraege) (f : Fall) : Nat :=
  match f.art with
  | .schul => teilEuro b f .schul
  | .heim => teilEuro b f .heim
  | .beide _ => teilEuro b f .schul + teilEuro b f .heim

/-- Ergebnis: keine Beihilfe (Lesart: mangels Bedürftigkeit, § 2 Z 1) oder ein Jahresbetrag in Euro. -/
inductive Ergebnis where
  | keineBeihilfe
  | beihilfe (euro : Nat)
  deriving DecidableEq, Repr

/-- § 2 Z 1 (Lesart, Annahme 2): bedürftig, wenn die Rechnung eine Beihilfe ergibt. Verwendet in
    `Anspruch.beduerftigNachRechnung`. -/
def Ergebnis.beduerftig : Ergebnis → Bool
  | .keineBeihilfe => false
  | .beihilfe _ => true

/-- Jahresbeihilfe nach §§ 9, 11, 12 (ohne Fahrtkostenbeihilfe). -/
def ergebnis (b : Betraege) (f : Fall) : Ergebnis :=
  if betragEuro b f = 0 then .keineBeihilfe else .beihilfe (betragEuro b f)

/-- § 11a Abs 1: Fahrtkostenbeihilfe für „Bezieher von Heimbeihilfen“: der Betrag, wenn eine Heimbeihilfe
    herauskommt, sonst 0. -/
def fahrtkostenbeihilfe (b : Betraege) (f : Fall) : Nat :=
  match f.art with
  | .schul => 0
  | .heim | .beide _ => if teilEuro b f .heim = 0 then 0 else b.fahrtkosten

/-- **Satz (ausgewiesen, Lesart `jeZurHaelfte`):** Für jeden Fall gilt: Mit beiden Beihilfen bekommt man nie
    weniger als mit der Heimbeihilfe allein oder der Schulbeihilfe allein (folgt aus der getrennten Rechnung). Nach
    der Lesart `jeVoll` gilt das nicht: `jeVoll_beide_weniger`. -/
theorem beide_nie_weniger (b : Betraege) (f : Fall) :
    betragEuro b { f with art := .heim } ≤ betragEuro b { f with art := .beide .jeZurHaelfte } ∧
    betragEuro b { f with art := .schul } ≤ betragEuro b { f with art := .beide .jeZurHaelfte } := by
  have hs : teilEuro b { f with art := .schul } .schul = teilEuro b { f with art := .beide .jeZurHaelfte } .schul :=
    rfl
  have hh : teilEuro b { f with art := .heim } .heim = teilEuro b { f with art := .beide .jeZurHaelfte } .heim :=
    rfl
  simp only [betragEuro]
  constructor <;> omega

/-! ### Rundung und Halbierung -/

/-- Fall ohne Einkommen und ohne Eltern, mit einem Erhöhungsgrund. -/
def ohneEinkommen (a : Art) (e : Option Erhoehungsgrund) : Fall :=
  { art := a, erhoehung := e, behindert := false, eltern := .keine, eigeneBemessungsgrundlage := 0,
    ehegattenBemessungsgrundlage := 0 }

/-- **Halbierung und Rundung (ausgewiesen: Rechnung im Modell):** Steht nur die Schulbeihilfe zu und liegt ein
    Erhöhungsgrund nach § 12 Abs 2 vor (hier Waise, keine Einkommen), zählt die Erhöhung zur Hälfte: 1 895 + 982,50
    = 2 877,50 Euro, gerundet 2 878 Euro (§ 9 Abs 3: 50 Cent werden aufgerundet). Mit beiden Beihilfen bekommt jede
    die Hälfte der Erhöhung „insgesamt“ (so rechnet BVwG W128 2235160-2): 2 878 + 3 298 (2 315 + 982,50, gerundet)
    = 6 176 Euro; ohne Verminderung gleich nach beiden Lesarten. -/
theorem halbe_erhoehung_gerundet :
    betragEuro betraege2026 (ohneEinkommen .schul (some .elternVerstorben)) = 2878 ∧
    betragEuro betraege2026 (ohneEinkommen (.beide .jeZurHaelfte) (some .elternVerstorben)) = 6176 ∧
    betragEuro betraege2026 (ohneEinkommen (.beide .jeVoll) (some .elternVerstorben)) = 6176 := by
  decide +kernel

/-- Rundung beidseitig an 50 Cent (nur Schulbeihilfe, keine Eltern, eigene Bemessungsgrundlage): Mit 7 008,00 Euro
    ist die übersteigende Hälfte 1,00 Euro, davon die Hälfte 0,50 Euro: 1 894,50 Euro, aufgerundet 1 895. Mit
    7 008,01 Euro ist es 0,5025 Euro: 1 894,4975 Euro, abgerundet 1 894. -/
theorem rundung_grenze :
    betragEuro betraege2026 { ohneEinkommen .schul none with eigeneBemessungsgrundlage := 700800 } = 1895 ∧
    betragEuro betraege2026 { ohneEinkommen .schul none with eigeneBemessungsgrundlage := 700801 } = 1894 := by
  decide +kernel

/-- § 12 Abs 5 Z 2, beidseitig: Bis zur doppelten Freigrenze (7 006 Euro) mindert eigenes Einkommen nichts. -/
theorem eigene_freigrenze :
    eigeneVerminderung betraege2026 700600 = 0 ∧ eigeneVerminderung betraege2026 700601 = 50 := by decide +kernel

/-- § 12 Abs 8, beidseitig: Beim Ehegatten zählt erst, was 7 144 Euro übersteigt, davon 30 %. -/
theorem ehegatten_freigrenze :
    ehegattenVerminderung betraege2026 714400 = 0 ∧ ehegattenVerminderung betraege2026 714401 = 30 := by
  decide +kernel

/-! ### Wirkung des Elterneinkommens -/

/-- Fall mit Eltern in Wohngemeinschaft und sonst nichts. -/
def elternFall (a : Art) (bg : Nat) : Fall :=
  { art := a, erhoehung := none, behindert := false, eltern := .gemeinsam bg, eigeneBemessungsgrundlage := 0,
    ehegattenBemessungsgrundlage := 0 }

/-- Hilfssatz: Im `elternFall` hängt das Doppelte einer Beihilfe nur über die Staffel von den Eltern ab. -/
theorem verdoppelt_elternFall (a : Art) (t : Teil) (bg : Nat) :
    verdoppelt betraege2026 (elternFall a bg) t =
      2 * ((grundEuro betraege2026 t : Int) * 10000) -
        verminderungsFaktor a * (elternstaffel betraege2026 bg : Int) := by
  simp only [verdoppelt, elternFall, elternVerminderung, erhoehungEuro, eigeneVerminderung,
    ehegattenVerminderung]
  simp
  omega

/-- Hilfssatz: Der Faktor ist 1 oder 2. -/
theorem verminderungsFaktor_werte (a : Art) : verminderungsFaktor a = 1 ∨ verminderungsFaktor a = 2 := by
  rcases a with _ | _ | l
  · exact Or.inl rfl
  · exact Or.inl rfl
  · cases l
    · exact Or.inl rfl
    · exact Or.inr rfl

/-- **Satz (Grenzrate einer Beihilfe, Beträge 2026/27, nur Elterneinkommen):** Für jede Beihilfe und jede
    Bemessungsgrundlage der Eltern gilt: d Cent mehr senken das Doppelte der Beihilfe vor der Rundung um höchstens
    25 · d Hundertstel-Cent, also die Beihilfe um höchstens 12,5 % von d; nur nach der Lesart `jeVoll` bei beiden
    Beihilfen um höchstens das Doppelte (Faktor 2). -/
theorem verdoppelt_grenzrate (a : Art) (t : Teil) (bg d : Nat) :
    verdoppelt betraege2026 (elternFall a bg) t - verdoppelt betraege2026 (elternFall a (bg + d)) t ≤
      verminderungsFaktor a * (25 * d) := by
  have h := elternstaffel_grenzrate betraege2026 (by decide) (by decide) (by decide) bg d
  have hm := elternstaffel_monoton betraege2026 bg d
  rw [verdoppelt_elternFall, verdoppelt_elternFall]
  rcases verminderungsFaktor_werte a with hf | hf <;> rw [hf] <;> omega

/-- **Satz (Grenzrate beider Beihilfen zusammen, Lesart `jeZurHaelfte`, Beträge 2026/27, nur
    Elterneinkommen):** d Cent mehr Bemessungsgrundlage der Eltern senken Schul- und Heimbeihilfe zusammen vor der
    Rundung um höchstens 25 % von d (50 · d Hundertstel-Cent im Doppelten). -/
theorem verdoppelt_grenzrate_beide (bg d : Nat) :
    (verdoppelt betraege2026 (elternFall (.beide .jeZurHaelfte) bg) .schul -
        verdoppelt betraege2026 (elternFall (.beide .jeZurHaelfte) (bg + d)) .schul) +
      (verdoppelt betraege2026 (elternFall (.beide .jeZurHaelfte) bg) .heim -
        verdoppelt betraege2026 (elternFall (.beide .jeZurHaelfte) (bg + d)) .heim) ≤ 50 * d := by
  have h1 := verdoppelt_grenzrate (.beide .jeZurHaelfte) .schul bg d
  have h2 := verdoppelt_grenzrate (.beide .jeZurHaelfte) .heim bg d
  simp only [verminderungsFaktor] at h1 h2
  omega

/-- Hilfssatz: Mehr Bemessungsgrundlage der Eltern gibt bei keiner Beihilfe mehr (nach der Rundung). -/
theorem teil_monoton_eltern (a : Art) (t : Teil) (bg d : Nat) :
    teilEuro betraege2026 (elternFall a (bg + d)) t ≤ teilEuro betraege2026 (elternFall a bg) t := by
  have hm := elternstaffel_monoton betraege2026 bg d
  have hv : verdoppelt betraege2026 (elternFall a (bg + d)) t ≤ verdoppelt betraege2026 (elternFall a bg) t := by
    rw [verdoppelt_elternFall, verdoppelt_elternFall]
    rcases verminderungsFaktor_werte a with hf | hf <;> rw [hf] <;> omega
  unfold teilEuro
  have : (verdoppelt betraege2026 (elternFall a (bg + d)) t + 10000) / 20000 ≤
      (verdoppelt betraege2026 (elternFall a bg) t + 10000) / 20000 := Int.ediv_le_ediv (by decide) (by omega)
  omega

/-- **Satz (Monotonie, Beträge 2026/27, nur Elterneinkommen):** Für jede Art (bei beiden Beihilfen nach jeder
    Lesart) und jede Bemessungsgrundlage der Eltern gilt: Mehr Bemessungsgrundlage der Eltern gibt nie mehr Beihilfe
    (nach der Rundung). Bewiesen für `elternFall` (Eltern zusammen, kein eigenes Einkommen, kein Ehegatte, keine
    Erhöhung). -/
theorem betrag_monoton_eltern (a : Art) (bg d : Nat) :
    betragEuro betraege2026 (elternFall a (bg + d)) ≤ betragEuro betraege2026 (elternFall a bg) := by
  have hs := teil_monoton_eltern a .schul bg d
  have hh := teil_monoton_eltern a .heim bg d
  cases a <;> simp only [betragEuro, elternFall] at hs hh ⊢ <;> omega

/-- **Grenze (Rechnung im Modell, ausgewiesen):** Nur Schulbeihilfe, Eltern zusammen, sonst nichts (Schuljahr
    2026/27): Bei 28 604,40 Euro Bemessungsgrundlage der Eltern bleiben 0,50 Euro, aufgerundet 1 Euro; mit
    `schulbeihilfe_null` und `betrag_monoton_eltern` gibt es für jede höhere Bemessungsgrundlage nichts mehr. Die zumutbare Unterhaltsleistung ist dann
    1 190,90 + 25 % von 10 392,40 = 3 789 Euro, die Hälfte davon mindert den Grundbetrag von 1 895 Euro. -/
theorem schulbeihilfe_letzter_euro : ergebnis betraege2026 (elternFall .schul 2860440) = .beihilfe 1 := by decide +kernel

/-- Ein Cent mehr (28 604,41 Euro): weniger als 50 Cent, keine Schulbeihilfe (für jede höhere Bemessungsgrundlage
    ebenso, `betrag_monoton_eltern`). -/
theorem schulbeihilfe_null : ergebnis betraege2026 (elternFall .schul 2860441) = .keineBeihilfe := by decide +kernel

/-- **Grenze (Rechnung im Modell, ausgewiesen):** Heimbeihilfe allein, Eltern zusammen: bei 31 964,40 Euro noch
    1 Euro, ein Cent mehr nichts; damit entfällt auch die Fahrtkostenbeihilfe. Neben der Schulbeihilfe gilt dieselbe
    Grenze nur nach der Lesart `jeZurHaelfte`; nach `jeVoll` endet die Heimbeihilfe schon nach 22 706,40 Euro
    (`heimbeihilfe_grenze_jeVoll`). -/
theorem heimbeihilfe_letzter_euro :
    ergebnis betraege2026 (elternFall .heim 3196440) = .beihilfe 1 ∧
    fahrtkostenbeihilfe betraege2026 (elternFall .heim 3196440) = 178 := by decide +kernel

theorem heimbeihilfe_null :
    ergebnis betraege2026 (elternFall .heim 3196441) = .keineBeihilfe ∧
    fahrtkostenbeihilfe betraege2026 (elternFall .heim 3196441) = 0 := by decide +kernel

/-- Die Grenze der Heimbeihilfe neben der Schulbeihilfe nach den beiden Lesarten, beidseitig: `jeZurHaelfte` wie
    allein (31 964,40 Euro), `jeVoll` bei 22 706,40 Euro. -/
theorem heimbeihilfe_grenze_jeVoll :
    teilEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 3196440) .heim = 1 ∧
    teilEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 3196441) .heim = 0 ∧
    teilEuro betraege2026 (elternFall (.beide .jeVoll) 2270640) .heim = 1 ∧
    teilEuro betraege2026 (elternFall (.beide .jeVoll) 2270641) .heim = 0 := by decide +kernel

/-- **Gegenbeispiel zur Lesart `jeVoll`:** Bei 30 000 Euro Bemessungsgrundlage der Eltern (2026/27) bekäme, wem
    Schul- und Heimbeihilfe zustehen, nach `jeVoll` nichts, wem nur die Heimbeihilfe zusteht, 246 Euro. Nach
    `jeZurHaelfte` bekommt, wem beide zustehen, auch 246 Euro. Das ist das Argument des Moduls für
    `jeZurHaelfte` (Kopf, Annahme 1), keine Quelle. -/
theorem jeVoll_beide_weniger :
    betragEuro betraege2026 (elternFall (.beide .jeVoll) 3000000) = 0 ∧
    betragEuro betraege2026 (elternFall .heim 3000000) = 246 ∧
    betragEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 3000000) = 246 := by decide +kernel

/-- Bis zur 0-%-Stufe (10 506 Euro) gibt es den vollen Grundbetrag; ein Euro darüber (10 507 Euro) kostet bei der
    Schulbeihilfe 5 Cent (das Doppelte sinkt um 1 000 Hundertstel-Cent) und ändert den gerundeten Betrag noch
    nicht. -/
theorem voller_grundbetrag :
    ergebnis betraege2026 (elternFall .schul 1050600) = .beihilfe 1895 ∧
    ergebnis betraege2026 (elternFall (.beide .jeZurHaelfte) 1050600) = .beihilfe 4210 ∧
    verdoppelt betraege2026 (elternFall .schul 1050700) .schul = 2 * 18950000 - 1000 ∧
    ergebnis betraege2026 (elternFall .schul 1050700) = .beihilfe 1895 := by decide +kernel

/-- **Satz (Selbsterhalter, ausgewiesen):** In den Fällen des § 12 Abs 2 Z 2 bis 4 ändert keine Bemessungsgrundlage
    der Eltern das Ergebnis (Abs 5 Z 1 „sofern nicht Abs. 2 Z 2, 3 oder 4 anzuwenden ist“). Der Satz entfaltet die
    Definition. -/
theorem selbsterhalter_eltern_egal (b : Betraege) (f : Fall) (e : Eltern)
    (h : f.erhoehung = some .selbsterhalt ∨ f.erhoehung = some .semesterSelbsterhalt ∨
      f.erhoehung = some .verheiratet) :
    ergebnis b { f with eltern := e } = ergebnis b f := by
  have hv : elternVerminderung b { f with eltern := e } = elternVerminderung b f := by
    rcases h with h | h | h <;> simp [elternVerminderung, h]
  have ht : ∀ t, teilEuro b { f with eltern := e } t = teilEuro b f t := by
    intro t
    simp only [teilEuro, verdoppelt, hv]
    rfl
  have hb : betragEuro b { f with eltern := e } = betragEuro b f := by
    unfold betragEuro
    rw [ht, ht]
  simp only [ergebnis, hb]

/-- Nicht-Leerheit zu `selbsterhalter_eltern_egal`: Ein Selbsterhalter mit Eltern, die 60 000 Euro
    Bemessungsgrundlage haben, bekommt nur Schulbeihilfe von 1 895 + 982,50 Euro, gerundet 2 878 Euro. -/
theorem selbsterhalter_beispiel :
    ergebnis betraege2026 { elternFall .schul 6000000 with erhoehung := some .selbsterhalt } = .beihilfe 2878 := by
  decide +kernel

/-- Ebenso für die anderen Gründe des Abs 5 Z 1 (verheiratet, Semester-Sonderform). Bei verstorbenen Eltern
    (Abs 2 Z 1) entfällt die Unterhaltsleistung nicht durch Abs 5 Z 1, sondern weil es kein Elterneinkommen gibt
    (`halbe_erhoehung_gerundet`). -/
theorem andere_gruende_beispiel :
    ergebnis betraege2026 { elternFall .schul 6000000 with erhoehung := some .verheiratet } = .beihilfe 2878 ∧
    ergebnis betraege2026 { elternFall .schul 6000000 with erhoehung := some .semesterSelbsterhalt } =
      .beihilfe 2878 ∧
    ergebnis betraege2026 { elternFall .schul 6000000 with erhoehung := some .elternVerstorben } =
      .keineBeihilfe := by
  decide +kernel

/-- Getrennt lebende Eltern, Beispiele (gleiche Bemessungsgrundlagen, nicht allgemein bewiesen): Je 15 000 Euro
    getrennt (2 × 569 Euro zumutbare Unterhaltsleistung, Schulbeihilfe 1 895 − 569 = 1 326 Euro) gegen 30 000 Euro
    gemeinsam (4 137,90 Euro, keine Schulbeihilfe): getrennt günstiger, weil jeder Elternteil seine eigene
    0-%-Stufe hat. Bei je 5 000 gegen 10 000 Euro gemeinsam liegt beides in der 0-%-Stufe, kein Unterschied. -/
theorem getrennt_beispiele :
    ergebnis betraege2026 { elternFall .schul 0 with eltern := .getrennt 1500000 1500000 } = .beihilfe 1326 ∧
    ergebnis betraege2026 (elternFall .schul 3000000) = .keineBeihilfe ∧
    ergebnis betraege2026 { elternFall .schul 0 with eltern := .getrennt 500000 500000 } =
      ergebnis betraege2026 (elternFall .schul 1000000) := by decide +kernel

/-- Fahrtkostenbeihilfe: jeder Ausgang. -/
theorem fahrtkosten_ausgaenge :
    fahrtkostenbeihilfe betraege2026 (elternFall .heim 0) = 178 ∧
    fahrtkostenbeihilfe betraege2026 (elternFall .heim 5000000) = 0 ∧
    fahrtkostenbeihilfe betraege2026 (elternFall .schul 0) = 0 ∧
    fahrtkostenbeihilfe betraege2026 (elternFall (.beide .jeZurHaelfte) 0) = 178 := by decide +kernel

/-! ## Antrag nach dem Dezember (§ 18 Abs 3) -/

/-- Zeitpunkt des Antrags, bezogen auf ein Unterrichtsjahr mit zehn Monaten September (1) bis Juni (10). -/
inductive Antrag where
  /-- vor Beginn des Unterrichtsjahres -/
  | vorBeginn
  /-- im `k`-ten Monat des Unterrichtsjahres (1 = September, 4 = Dezember, 5 = Jänner, 10 = Juni); `k > 10`:
      nach dem Juni; `k = 0` kommt nicht vor (zählt wie ein Antrag bis Dezember) -/
  | imMonat (k : Nat)
  deriving DecidableEq, Repr

/-- § 18 Abs 3: Zahl der Zehntel, die gebühren. Bis Ende Dezember (Monat 4) alle zehn; sonst entfallen die Monate
    vor dem Antragsmonat (Lesart: der Antragsmonat zählt mit). -/
def gebuehrendeZehntel : Antrag → Nat
  | .vorBeginn => 10
  | .imMonat k => if k ≤ 4 then 10 else 11 - k

/-- Gebührender Betrag in Cent für einen Jahresbetrag in Euro (§ 18 Abs 2 Satz 3: je Monat ein Zehntel). -/
def gebuehrendCent (jahresEuro : Nat) (a : Antrag) : Nat := jahresEuro * 10 * gebuehrendeZehntel a

/-- **Grenze, beidseitig (ausgewiesen: Auswertung der Definition):** Ein Antrag im Dezember bringt die volle
    Beihilfe, ein Antrag im Jänner sechs Zehntel. -/
theorem antrag_ende_dezember_voll : gebuehrendeZehntel (.imMonat 4) = 10 := by decide +kernel

theorem antrag_jaenner_sechs_zehntel : gebuehrendeZehntel (.imMonat 5) = 6 := by decide +kernel

/-- Im Juni noch ein Zehntel, danach nichts; vor Beginn alles. -/
theorem antrag_juni_und_danach :
    gebuehrendeZehntel (.imMonat 10) = 1 ∧ gebuehrendeZehntel (.imMonat 11) = 0 ∧
    gebuehrendeZehntel .vorBeginn = 10 := by decide +kernel

/-- **Satz:** Für jeden Antragsmonat gilt: ein späterer Antrag bringt nie mehr. -/
theorem spaeter_nie_mehr (k l : Nat) (h : k ≤ l) :
    gebuehrendeZehntel (.imMonat l) ≤ gebuehrendeZehntel (.imMonat k) := by
  simp only [gebuehrendeZehntel]
  split <;> split <;> omega

/-- Beispiel: 1 895 Euro Schulbeihilfe, Antrag im Jänner: 1 137 Euro. -/
theorem jaenner_beispiel : gebuehrendCent 1895 (.imMonat 5) = 113700 := by decide +kernel

/-! ## Beträge, Erhöhungen und Rundung im Einzelnen (Issue #791)

Die folgenden Sätze binden jeden Betrag der beiden Verordnungen und die Erhöhungen nach § 12 Abs 2 und 3 an
Ergebnisse, die ein Leser nachrechnen kann; vorher waren mehrere davon nur in einzelnen Beispielen oder gar nicht
beobachtbar (Mutationstest im Review zu PR #771). -/

/-- § 12 Abs 4 SchBG: jeden Betrag einer Tabelle mit dem Anpassungsfaktor (in Promille) vervielfachen und auf Euro
    runden (Satz 1); Ausgangsbetrag sind „die für das jeweils vorangegangene Schuljahr festgestellten Beträge“
    (Satz 3). Dass kaufmännisch gerundet wird (`ASVG.BemessungUnfall.aufwerten`), ist eine **Lesart**: Satz 1 sagt
    nur „auf Euro gerundeten“; `verordnung2026_rundet_kaufmaennisch` zeigt, dass die Verordnung 2026 auf den nächsten
    Euro rundet, nicht ab und nicht auf (ein Produkt, das auf genau 50 Cent endet, kommt in den Tabellen nicht vor). -/
def Betraege.aufgewertet (promille : Nat) (b : Betraege) : Betraege where
  grundSchul := ASVG.BemessungUnfall.aufwerten promille b.grundSchul
  grundHeim := ASVG.BemessungUnfall.aufwerten promille b.grundHeim
  fahrtkosten := ASVG.BemessungUnfall.aufwerten promille b.fahrtkosten
  erhoehungAbs2 := ASVG.BemessungUnfall.aufwerten promille b.erhoehungAbs2
  erhoehungAbs3 := ASVG.BemessungUnfall.aufwerten promille b.erhoehungAbs3
  eigenFreigrenze := ASVG.BemessungUnfall.aufwerten promille b.eigenFreigrenze
  bis0 := ASVG.BemessungUnfall.aufwerten promille b.bis0
  breite10 := ASVG.BemessungUnfall.aufwerten promille b.breite10
  bis10 := ASVG.BemessungUnfall.aufwerten promille b.bis10
  breite15und20 := ASVG.BemessungUnfall.aufwerten promille b.breite15und20
  bis15 := ASVG.BemessungUnfall.aufwerten promille b.bis15
  bis20 := ASVG.BemessungUnfall.aufwerten promille b.bis20
  ehegattenFreigrenze := ASVG.BemessungUnfall.aufwerten promille b.ehegattenFreigrenze
  absetzVorschule := ASVG.BemessungUnfall.aufwerten promille b.absetzVorschule
  absetzBis8 := ASVG.BemessungUnfall.aufwerten promille b.absetzBis8
  absetzNach8 := ASVG.BemessungUnfall.aufwerten promille b.absetzNach8
  absetzAuswaertsOderStudium := ASVG.BemessungUnfall.aufwerten promille b.absetzAuswaertsOderStudium
  absetzBehindert := ASVG.BemessungUnfall.aufwerten promille b.absetzBehindert
  absetzEinkommensgrenze := ASVG.BemessungUnfall.aufwerten promille b.absetzEinkommensgrenze
  freiNichtselbst := ASVG.BemessungUnfall.aufwerten promille b.freiNichtselbst
  freiNichtselbstAllein := ASVG.BemessungUnfall.aufwerten promille b.freiNichtselbstAllein
  freiNurNichtselbst := ASVG.BemessungUnfall.aufwerten promille b.freiNurNichtselbst

/-- **Befund (Verordnung gegen Gesetz):** Alle 22 Beträge der Verordnung 2026, die das Modell führt, sind die
    Beträge 2025 mal dem Anpassungsfaktor 2026 von 1,027 (`ASVG.BemessungUnfall.anpassungsfaktor2026`, Verordnung
    BGBl. II Nr. 226/2025), kaufmännisch auf Euro gerundet. Die Verordnung 2026 hält also § 12 Abs 4 ein (mit
    kaufmännischer Rundung, `Betraege.aufgewertet`). Geprüft an diesen beiden Tabellen. Weil 1,027 größer als 1 ist, ändert jede
    Änderung eines einzelnen Betrags um einen Euro, in `betraege2025` oder in `betraege2026`, eine Seite dieser
    Gleichung. -/
theorem verordnung2026_aus_2025 :
    betraege2025.aufgewertet ASVG.BemessungUnfall.anpassungsfaktor2026 = betraege2026 := rfl

/-- Die Verordnung rundet auf den nächsten Euro, nicht ab und nicht auf: Abgeschnitten wäre der Grundbetrag der Schulbeihilfe
    1 894 statt 1 895 Euro (1 845 · 1,027 = 1 894,815), aufgerundet die Erhöhung nach § 12 Abs 3 2 177 statt
    2 176 Euro (2 119 · 1,027 = 2 176,213). -/
theorem verordnung2026_rundet_kaufmaennisch :
    1845 * 1027 / 1000 = 1894 ∧ ASVG.BemessungUnfall.aufwerten 1027 1845 = 1895 ∧
    (2119 * 1027 + 999) / 1000 = 2177 ∧ ASVG.BemessungUnfall.aufwerten 1027 2119 = 2176 := by decide

/-- Die Beträge der Verordnung 2025, an den Grenzen des Moduls (2025/26), beidseitig: Freigrenze des eigenen
    Einkommens 2 · 3 411 Euro (§ 12 Abs 5 Z 2), Freigrenze beim Ehegatten 6 956 Euro (Abs 8), Absetzbeträge
    3 984, 4 869, 6 478 und 8 104 Euro sowie 3 278 Euro für ein erheblich behindertes Kind (Abs 9 Z 1 bis 5),
    Einkommensgrenze des Absetzbetrags 2 361 Euro, Freibeträge 2 932, 4 161 und 2 661 Euro (Abs 10). -/
theorem betraege2025_grenzen :
    eigeneVerminderung betraege2025 682200 = 0 ∧ eigeneVerminderung betraege2025 682201 = 50 ∧
    ehegattenVerminderung betraege2025 695600 = 0 ∧ ehegattenVerminderung betraege2025 695601 = 30 ∧
    absetzbetrag betraege2025 .vorschule false 0 = 398400 ∧ absetzbetrag betraege2025 .bis8 false 0 = 486900 ∧
    absetzbetrag betraege2025 .nach8 false 236100 = 647800 ∧
    absetzbetrag betraege2025 .nach8 false 236101 = 647799 ∧
    absetzbetrag betraege2025 .auswaertsOderStudium true 0 = 810400 + 327800 ∧
    freibetrag betraege2025 false 4000000 false true = 293200 + 266100 ∧
    freibetrag betraege2025 false 4000000 true false = 416100 := by decide +kernel

/-- **Grenzen 2025/26 (Rechnung im Modell, ausgewiesen):** Eltern zusammen, sonst nichts: Die Schulbeihilfe allein
    endet im Schuljahr 2025/26 nach 27 851,00 Euro Bemessungsgrundlage der Eltern (noch 1 Euro, ein Cent mehr
    nichts), die Heimbeihilfe allein nach 31 123,00 Euro; im Schuljahr 2026/27 sind es 28 604,40 und 31 964,40 Euro
    (`schulbeihilfe_letzter_euro`, `heimbeihilfe_letzter_euro`). -/
theorem grenzen_2025 :
    ergebnis betraege2025 (elternFall .schul 2785100) = .beihilfe 1 ∧
    ergebnis betraege2025 (elternFall .schul 2785101) = .keineBeihilfe ∧
    ergebnis betraege2025 (elternFall .heim 3112300) = .beihilfe 1 ∧
    ergebnis betraege2025 (elternFall .heim 3112301) = .keineBeihilfe := by decide +kernel

/-- **Satz:** Für jede Tabelle, jeden Fall und jede Beihilfe gilt: Ein erheblich behindertes Kind (§ 12 Abs 3)
    bekommt nie weniger als sonst unter gleichen Umständen; vor der Rundung genau die Hälfte der Erhöhung mehr (im
    Doppelten der volle Betrag). -/
theorem behindert_nie_weniger (b : Betraege) (f : Fall) (t : Teil) :
    verdoppelt b { f with behindert := true } t =
      verdoppelt b { f with behindert := false } t + (b.erhoehungAbs3 : Int) * 10000 ∧
    teilEuro b { f with behindert := false } t ≤ teilEuro b { f with behindert := true } t := by
  have hv : verdoppelt b { f with behindert := true } t =
      verdoppelt b { f with behindert := false } t + (b.erhoehungAbs3 : Int) * 10000 := by
    simp only [verdoppelt, erhoehungEuro, elternVerminderung]
    simp
    omega
  refine ⟨hv, ?_⟩
  unfold teilEuro
  rw [hv]
  have : (verdoppelt b { f with behindert := false } t + 10000) / 20000 ≤
      (verdoppelt b { f with behindert := false } t + (b.erhoehungAbs3 : Int) * 10000 + 10000) / 20000 :=
    Int.ediv_le_ediv (by decide) (by omega)
  omega

/-- **Satz:** Für jede Tabelle, jeden Fall ohne Erhöhungsgrund, jeden Erhöhungsgrund des § 12 Abs 2 und jede
    Beihilfe gilt: Mit dem Erhöhungsgrund gibt es nie weniger. In den Fällen der Z 2 bis 4 entfällt zusätzlich die
    Unterhaltsleistung der Eltern (Abs 5 Z 1), bei Z 1 bleibt sie (im Modell) stehen. -/
theorem erhoehungsgrund_nie_weniger (b : Betraege) (f : Fall) (e : Erhoehungsgrund) (t : Teil)
    (h : f.erhoehung = none) :
    teilEuro b f t ≤ teilEuro b { f with erhoehung := some e } t := by
  have hm : 0 ≤ verminderungsFaktor f.art := by
    rcases verminderungsFaktor_werte f.art with hf | hf <;> rw [hf] <;> decide
  have he : elternVerminderung b { f with erhoehung := some e } ≤ elternVerminderung b f := by
    cases e <;> simp [elternVerminderung, h]
  have hv : verdoppelt b f t ≤ verdoppelt b { f with erhoehung := some e } t := by
    simp only [verdoppelt, erhoehungEuro, h]
    simp only [Option.isSome_none, Option.isSome_some, Bool.false_eq_true, ite_false, ite_true]
    have hm' : verminderungsFaktor f.art * ((elternVerminderung b { f with erhoehung := some e } : Int) +
          (eigeneVerminderung b f.eigeneBemessungsgrundlage : Int) +
          (ehegattenVerminderung b f.ehegattenBemessungsgrundlage : Int)) ≤
        verminderungsFaktor f.art * ((elternVerminderung b f : Int) +
          (eigeneVerminderung b f.eigeneBemessungsgrundlage : Int) +
          (ehegattenVerminderung b f.ehegattenBemessungsgrundlage : Int)) :=
      Int.mul_le_mul_of_nonneg_left (by omega) hm
    omega
  unfold teilEuro
  have : (verdoppelt b f t + 10000) / 20000 ≤ (verdoppelt b { f with erhoehung := some e } t + 10000) / 20000 :=
    Int.ediv_le_ediv (by decide) (by omega)
  omega

/-- Nicht-Leerheit zu `behindert_nie_weniger`, Beträge 2026/27, kein Einkommen: Ein erheblich behindertes Kind
    bekommt mit der Schulbeihilfe allein 1 895 + 2 176 / 2 = 2 983 Euro, mit der Heimbeihilfe allein
    2 315 + 1 088 = 3 403 Euro; ist es außerdem Waise (§ 12 Abs 2 Z 1), kommt die halbe Erhöhung von 1 965 Euro
    dazu: 1 895 + 2 070,50, gerundet 3 966 Euro, und mit beiden Beihilfen 3 966 + 4 386 = 8 352 Euro. -/
theorem behindert_beispiel :
    betragEuro betraege2026 { ohneEinkommen .schul none with behindert := true } = 2983 ∧
    betragEuro betraege2026 { ohneEinkommen .heim none with behindert := true } = 3403 ∧
    betragEuro betraege2026 { ohneEinkommen .schul (some .elternVerstorben) with behindert := true } = 3966 ∧
    betragEuro betraege2026
      { ohneEinkommen (.beide .jeZurHaelfte) (some .elternVerstorben) with behindert := true } = 8352 := by
  decide +kernel

/-- **Grenze (Rechnung im Modell, ausgewiesen), beidseitig:** Für ein erheblich behindertes Kind endet die
    Schulbeihilfe allein (Eltern zusammen, sonst nichts, 2026/27) erst nach 37 308,40 Euro Bemessungsgrundlage der
    Eltern statt nach 28 604,40 Euro (`schulbeihilfe_letzter_euro`): Die halbe Erhöhung von 1 088 Euro trägt eine
    halbe Unterhaltsleistung, die in der 25-%-Stufe 8 704 Euro mehr Bemessungsgrundlage braucht (4 · 2 176). Der Satz
    bindet die Erhöhung genau: mit 2 175 Euro gäbe es schon bei 37 308,40 Euro nichts, mit 2 177 Euro auch einen Cent
    darüber noch 1 Euro. -/
theorem behindert_letzter_euro :
    ergebnis betraege2026 { elternFall .schul 3730840 with behindert := true } = .beihilfe 1 ∧
    ergebnis betraege2026 { elternFall .schul 3730841 with behindert := true } = .keineBeihilfe := by decide +kernel

/-- **Grenze (Rechnung im Modell, ausgewiesen), beidseitig:** Ein verheirateter Schüler, der nicht im Haushalt
    der Eltern oder Schwiegereltern lebt (§ 12 Abs 2 Z 4), mit Schulbeihilfe allein: Die Eltern zählen nicht (Abs 5
    Z 1), die halbe Erhöhung (982,50 Euro) kommt dazu, und die Unterhaltsleistung des Ehegatten (30 % über
    7 144 Euro, Abs 8) zählt zur Hälfte. Die Schulbeihilfe endet nach 26 324,00 Euro Bemessungsgrundlage des
    Ehegatten (15 % von 19 180 Euro sind 2 877 Euro, es bleiben 0,50 Euro, aufgerundet 1 Euro). Der Satz bindet die
    Erhöhung nach Abs 2 genau (mit 1 964 oder 1 966 Euro fiele eine der beiden Seiten anders aus). -/
theorem verheiratet_letzter_euro :
    ergebnis betraege2026 { ohneEinkommen .schul (some .verheiratet) with
      ehegattenBemessungsgrundlage := 2632400 } = .beihilfe 1 ∧
    ergebnis betraege2026 { ohneEinkommen .schul (some .verheiratet) with
      ehegattenBemessungsgrundlage := 2632401 } = .keineBeihilfe := by decide +kernel

/-- Verheiratet, aber im Haushalt der Eltern (kein Erhöhungsgrund nach § 12 Abs 2 Z 4): Dann zählen Eltern und
    Ehegatte zugleich (Abs 5 Z 1 und 3). Eltern 15 000 Euro (569 Euro Unterhaltsleistung), Ehegatte 10 000 Euro
    (30 % von 2 856 Euro, 856,80 Euro): Schulbeihilfe 1 895 − (569 + 856,80) / 2 = 1 182,10 Euro, gerundet 1 182. -/
theorem eltern_und_ehegatte :
    ergebnis betraege2026 { elternFall .schul 1500000 with ehegattenBemessungsgrundlage := 1000000 } =
      .beihilfe 1182 := by decide +kernel

/-- **Satz (ausgewiesen, entfaltet `freibetrag`):** Für jede Tabelle, jede Stellung und jede Art der Einkünfte
    gilt: Wer keine Einkünfte aus
    nichtselbständiger Arbeit hat, bekommt keinen Freibetrag nach § 12 Abs 10 (Deckel des letzten Satzes).
    Folgerung (nicht Inhalt des Satzes): Die Bedingung `nichtselbst = 0` in `freibetrag` ändert neben dem Deckel
    nichts, weil `min _ 0 = 0`. -/
theorem freibetrag_ohne_lohn (b : Betraege) (schueler nurEin ausschl : Bool) :
    freibetrag b schueler 0 nurEin ausschl = 0 := by
  simp [freibetrag]

end AustrianLawLean.SchBG.Hoehe
