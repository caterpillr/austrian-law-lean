import AustrianLawLean.FMedG.Zulaessigkeit
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# IVF-Fonds: Anspruch auf Kostentragung (§§ 1, 1a, 2, 4, 5b IVF-Fonds-Gesetz)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (IVF-Fonds-Gesetz, BGBl. I Nr. 180/1999, zuletzt geändert durch
BGBl. I Nr. 129/2021; Gesetzesnummer 10005158). § 1 (`NOR12057329`), § 1a (`NOR40168411`), § 2 (`NOR40168412`), § 4
(`NOR40235176`), § 5b (`NOR40115351`). Zum Vergleich § 4 in den Fassungen vom 18. 11. 2003 (`NOR12057332`) und vom
1. 6. 2004 (`NOR40051549`, beide historisch).
Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 1:** „Der Bund trägt nach Maßgabe der folgenden Bestimmungen Kosten der In-vitro-Fertilisation (§ 1 Abs. 2 Z 2 bis 4
  des Fortpflanzungsmedizingesetzes, BGBl. Nr. 275/1992).“
* **§ 1a Abs 1 bis 3:** „(1) Als Paar im Sinne dieses Bundesgesetzes sind zwei in Ehe, in eingetragener Partnerschaft oder in
  eheähnlicher Lebensgemeinschaft lebende Personen zu verstehen. (2) Eine im Sinne dieses Bundesgesetzes erfolgreich
  herbeigeführte Schwangerschaft besteht, wenn eine bildlich dokumentierte, der jeweiligen Schwangerschaftsdauer entsprechende,
  intakte Schwangerschaft frühestens ab der 5. Woche nach Embryotransfer nachgewiesen wird. (3) Der Beginn eines durch den
  Fonds mitfinanzierten Versuches ist die erstmalige Verordnung oder Verabreichung von Arzneimitteln an die Frau im
  Zusammenhang mit der In-vitro-Fertilisation durch einen Vertragspartner des Fonds unter Beachtung des mit dem Fonds
  geschlossenen Vertrages.“
* **§ 1a Abs 4:** „(4) Das Ende eines durch den Fonds mitfinanzierten Versuches ist der Nachweis 1. einer erfolgreich
  herbeigeführten Schwangerschaft gemäß Abs. 2, 2. des Endes einer Schwangerschaft vor diesem Zeitpunkt, 3. einer
  dokumentierten Eileiterschwangerschaft oder 4. einer nicht eingetretenen Schwangerschaft.“
* **§ 2 Abs 2:** „Der Fonds hat bei Vorliegen der Voraussetzungen nach § 4 70% der Kosten der In-vitro-Fertilisation zu
  tragen, wenn diese in Vertragskrankenanstalten nach § 5 durchgeführt wird.“
* **§ 4 Abs 1:** „Ein Anspruch auf Kostentragung nach § 2 Abs. 2 besteht 1. bei Sterilität der Frau a) tubaren, b) durch
  Endometriose bedingten oder c) durch polyzystisches Ovar bedingten Ursprungs oder 2. bei Sterilität des Mannes.“
* **§ 4 Abs 2:** „Der Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a besteht für höchstens vier Versuche pro Paar. Sofern
  einer dieser Versuche erfolgreich beendet und eine Schwangerschaft im Sinne des § 1a Abs. 2 herbeigeführt wurde, besteht ab
  diesem Versuch ein Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a für vier weitere Versuche. Gleiches gilt, wenn eine
  Schwangerschaft durch einen nicht fondsfinanzierten Versuch herbeigeführt wurde, sofern das Paar eindeutig nachweist, dass
  die Schwangerschaft durch eine IVF-Methode zustande kam.“
* **§ 4 Abs 3:** „Der Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a besteht nicht, wenn die Sterilität die beabsichtigte
  Folge eines von der Frau bzw. vom Mann gewünschten Eingriffs ist.“
* **§ 4 Abs 4:** „Voraussetzung für den Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a ist weiters, dass zum Zeitpunkt des
  Beginns eines Versuchs einer In-vitro-Fertilisation 1. die Frau, die beabsichtigt das Kind auszutragen, das 40. Lebensjahr
  und der Mann bzw. die eingetragene Partnerin oder Lebensgefährtin der Frau, die beabsichtigt das Kind auszutragen, das 50.
  Lebensjahr noch nicht vollendet haben und 2. im Krankheitsfall sowohl für die Frau als auch den Mann die
  Leistungszuständigkeit a) der gesetzlichen Krankenversicherung, b) einer Krankenfürsorgeeinrichtung, c) […] oder d) eines
  sonstigen privaten Versicherungsunternehmens und dessen Einverständnis zur Übernahme der anteilsmäßigen Kosten gemäß § 3
  Abs. 2 vorliegt und 3. zumindest ein Partner des Paares den Hauptwohnsitz in Österreich hat.“
* **§ 4 Abs 4a** (Auszug): „Ein Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a besteht für 1. Österreichische
  Staatsbürger/innen, 2. Staatsbürger/innen eines EWR-Vertragsstaates, 3. Staatsbürger/innen der Schweizerischen
  Eidgenossenschaft, […] 7. Asylberechtigte gemäß § 3 Asylgesetz 2005, die über ein dauerndes Einreise- und Aufenthaltsrecht
  verfügen.“
* **§ 4 Abs 5:** „Die Kostentragung nach § 2 Abs. 2 und 2a setzt weiters voraus, dass der Träger der Krankenanstalt 1. eine
  Zulassung nach § 5 Abs. 2 Fortpflanzungsmedizingesetz besitzt, 2. über einen rechtsgültigen Vertrag mit dem Fonds (§ 5)
  verfügt und 3. einen Behandlungsvertrag mit den in Abs. 4 und Abs. 4a genannten Personen geschlossen hat, dem zumindest eine
  der in Abs. 1 genannten Anspruchsvoraussetzungen zu Grunde liegt.“
* **§ 4 Abs 6** (Auszug): „[…] sofern alle anderen Anspruchsvoraussetzungen gemäß Abs. 1 bis 4a für beide Partner des Paares
  vorliegen […]“.
* **§ 5b:** „(1) Die […] sind verpflichtet, der Vertragskrankenanstalt (§ 5), die den Fonds-Versuch durchgeführt
  hat, das Ergebnis eines Versuchs sowie eine allfällige Geburt jeweils binnen drei Monaten zu melden. (2) Unterbleibt die
  Meldung gemäß Abs. 1, hat der Fonds die anteilsmäßig bezahlten Kosten von den […] zurückzufordern.“ (ausgelassen: die Bezeichnung der Patientinnen und Patienten)
* **§ 4 Abs 1 Z 2 in der Fassung vom 18. 11. 2003** (historisch, `NOR12057332`): „2. die Leistungszuständigkeit der
  gesetzlichen Krankenversicherung oder einer Krankenfürsorgeeinrichtung im Krankheitsfall vorliegt“.

## Rechtsprechung

* **OGH RS0102743** (10ObS172/03x; 10ObS58/03g; 9Ob56/12v, `ECLI:AT:OGH0002:2003:RS0102743`, Normen: „IVF-Fonds-Gesetz §4 Abs1 Z2; IVF-Fonds-Gesetz §6“): »§ 4 Abs 1 Z 2 IVF-Fonds-Gesetz ist daher so zu verstehen, dass bei zumindest einem der
  beiden Partner die genannte Leistungszuständigkeit vorliegen muss.« Der Rechtssatz betrifft die Fassung von 2003 (Zitat
  oben, ohne Angabe, für wen die Leistungszuständigkeit vorliegen muss). Schon die Fassung vom 1. 6. 2004 (`NOR40051549`)
  verlangt in § 4 Abs 4 Z 2 die Leistungszuständigkeit „sowohl für die Frau als auch den Mann“; zwischen den Fassungen von
  2003 und 2004 liegt nach § 0 nur die IVF-Fonds-Gesetz-Novelle 2004 (BGBl. I Nr. 42/2004). Der Rechtssatz nennt als dritte Entscheidung 9Ob56/12v (29. 1. 2013), also rund neun Jahre nach dieser Änderung. Das Modell folgt dem geltenden Wortlaut; die Rechnung des Rechtssatzes steht als `leistungszustaendigFassung2003` daneben (`fassung2003_weicht_ab`). Der Volltext von 9Ob56/12v (Unterhalt, IVF-Kosten; RIS-Seite gelesen am 14. 12. 2026) nennt weder den Rechtssatz noch § 4 Abs 4: er erwähnt das IVF-Fonds-Gesetz nur allgemein (»vgl 10 ObS 172/03x mwN«, Voraussetzungen der Übernahme von
  70 % der Kosten) und stützt sich auf RS0111045. Eine Anwendung auf die Fassung seit 2004 liegt darin nicht; eine
  Spannung ist daher nicht belegt.
* **VwGH Ro 2025/13/0034** (29. 1. 2026, `ECLI:AT:VWGH:2026:RO2025130034.J03`, Normen: „EStG 1988 §34 Abs3; FMedG 1992“): »Als außergewöhnliche Belastungen sind daher Kosten für eine künstliche Befruchtung nur dann zu berücksichtigen, wenn die aufwandsbegründende Behandlung im Wesentlichen im Einklang mit dem FMedG steht.« (`belastung_ausgeschlossen_wenn_unzulaessig`). Im entschiedenen Fall ging es um die Kosten einer Leihmutterschaft in den Vereinigten Staaten; der VwGH verneint die Zwangsläufigkeit: »Denn eine nach nationalem Recht verbotene Behandlung kann keinen zwangsläufigen Aufwand im Sinn des § 34 Abs. 3 EStG 1988 begründen.« (Rn 15). Das Modell nimmt »im Wesentlichen im Einklang« als Wertung; das Beispiel mit den
  Eizellen einer dritten Person ist **Anwendung**.
* Abfrage (RIS, 12. 12. 2026): `ris.py judikatur "IVF-Fonds-Gesetz"` (Justiz: RS0102743; VwGH: kein Treffer; VfGH:
  E1617/2022, nennt § 4 Abs 4a Z 6 nur beiläufig), Suchworte ‚IVF-Fonds‘ (Justiz: RS0102743,
  RS0111045 zur Krankenbehandlung nach § 133 Abs 2 ASVG, nicht modelliert).
* Abfrage (RIS-Website, 23. 12. 2026; Justiz, VwGH, VfGH, BVwG ab 2014): Norm ‚IVF-Fonds-Gesetz §1a‘ ohne Treffer, Norm
  ‚§4‘ nur RS0102743 und E1617/2022; Suchworte ‚Eileiterschwangerschaft IVF‘ nur eine Arzthaftungssache, nicht zum
  Anspruch gegen den Fonds (siehe nächster Punkt), ‚IVF-Fonds Sterilität Partnerin‘ ohne Treffer. Zu keiner der beiden Lesarten (Sterilität bei zwei
  Frauen, Eileiterschwangerschaft) wurde eine Entscheidung gefunden.
* Die Arzthaftungssache ist OGH 2 Ob 123/23m.

## Materialien

Auslegungsbehelfe, keine Rechtsprechung; am 23. 12. 2026 auf parlament.gv.at gelesen.

* **ErläutRV 445 BlgNR 25. GP**, zu Art IV, zu § 1a Abs 1 (FMedRÄG 2015): ‚In diesem Sinne haben gleichgeschlechtliche Paare
  die Möglichkeit der Mitfinanzierung ihrer geplanten IVF-Behandlungen, sofern bei der Frau, die beabsichtigt das Kind
  auszutragen, eine der medizinischen Indikationen gemäß § 4 Abs. 1 Z 1 vorliegt.‘ Ebenso das Vorblatt derselben
  Regierungsvorlage. Der Ausschussbericht 450 BlgNR 25. GP wiederholt diese Aussage nicht.
* **ErläutRV 464 BlgNR 24. GP** (IVF-Fonds-Gesetz-Novelle, BGBl. I Nr. 3/2010), Besonderer Teil, zu Z 1 und 2 (§ 1a). Diese
  Novelle hat § 1a Abs 2 die Wörter ‚der jeweiligen Schwangerschaftsdauer entsprechende, intakte‘ gegeben: ‚Bei einer
  Eileiterschwangerschaft, die eine gelegentlich auftretende Komplikation auch von IVF-Behandlungen darstellt, ist ebenfalls
  von einer Schwangerschaft auszugehen, auch wenn diese – um nicht das Leben der Patientin zu gefährden – medikamentös oder
  operativ beendet werden muss. Bei bloßem klinischen Verdacht auf eine Eileiterschwangerschaft oder einer
  Eileiterschwangerschaft, die sich ohne weitere therapeutische Maßnahmen spontan rückbildet, ist nicht von einer
  Schwangerschaft im Sinne des IVF-Fonds-Gesetzes auszugehen.‘ Der Ausschussbericht 551 BlgNR 24. GP begründet nur eine
  Abänderung des § 7.
* **ErläutRV 369 BlgNR 22. GP** (Novelle 2004), zu Z 1 (§ 1a), noch zur Fassung ohne ‚intakte‘: Bei dokumentierter
  Eileiterschwangerschaft habe das Paar ‚wie bei Vorliegen einer erfolgreich herbeigeführten Schwangerschaft im Sinne des
  § 1a Abs. 2 – wiederum Anspruch auf Mitfinanzierung weiterer vier Versuche gemäß § 4 Abs. 2‘; der Allgemeine Teil nennt
  das die bisherige Auslegung.

Die Erläuterungen 2004 verlangen für die Dokumentation einer Eileiterschwangerschaft Ultraschall unter Einbeziehung von
Hormonparametern; das Modell nimmt ‚dokumentiert‘ als Tatsache.

## Spannungen

### Eine Eileiterschwangerschaft zählt nach den Erläuterungen wie eine Schwangerschaft, der Wortlaut verlangt eine intakte Schwangerschaft
**Art:** Materialien

**Wortlaut:** § 4 Abs 2 „eine Schwangerschaft im Sinne des § 1a Abs. 2“ (`NOR40235176`); § 1a Abs 2 verlangt eine „intakte
Schwangerschaft“, § 1a Abs 4 nennt als eigenes Ende eines Versuchs den Nachweis „einer
dokumentierten Eileiterschwangerschaft“ neben der erfolgreich herbeigeführten (`NOR40168411`).

**Materialien:** ErläutRV 464 BlgNR 24. GP, zu § 1a (zur Novelle, die ‚intakte‘ eingefügt hat): ‚ist ebenfalls von einer
Schwangerschaft auszugehen‘ (Zitat oben); ebenso ErläutRV 369 BlgNR 22. GP zur früheren Fassung.

**Modell:** Keine der Lesarten ist entschieden: `Antrag.eileiterZaehlt` ist eine Wertung mit Voreinstellung `offen`
(`fuenfter_nach_eileiter`). Eine gerichtliche Entscheidung dazu wurde nicht gefunden (Abfrage unter Rechtsprechung).

### Der Wortlaut sagt nicht, bei welcher von zwei Frauen die Sterilität vorliegen muss, die Erläuterungen verlangen sie bei der Frau, die das Kind austragen will
**Art:** Materialien

**Wortlaut:** § 4 Abs 1 Z 1 „bei Sterilität der Frau“; dagegen nennt § 4 Abs 4 Z 1 für das Alter ausdrücklich „die Frau, die
beabsichtigt das Kind auszutragen“ (`NOR40235176`).

**Materialien:** ErläutRV 445 BlgNR 25. GP, zu § 1a Abs 1: ‚sofern bei der Frau, die beabsichtigt das Kind auszutragen, eine
der medizinischen Indikationen gemäß § 4 Abs. 1 Z 1 vorliegt‘ (Zitat oben).

**Modell:** folgt den Erläuterungen (**Lesart**); `nur_partnerin_steril` zeigt den Unterschied zur Lesart, nach der jede der
beiden genügt. Eine gerichtliche Entscheidung dazu wurde nicht gefunden (Abfrage unter Rechtsprechung).

## Geltungsbeginn

Das Modell rechnet mit der geltenden Fassung. § 1a gilt in ihr seit 24. 2. 2015 (FMedRÄG 2015, BGBl. I Nr. 35/2015; seit
damals auch die Paare zweier Frauen), § 4 seit 7. 7. 2021. § 10 Abs 1 setzt das Gesetz mit 1. Jänner 2000 in Kraft. § 9a
Abs 2 wendet § 4 Abs 4, 4a Z 7 und 6 in der Fassung vor BGBl. I Nr. 37/2018 auf Versuche an, die bis 30. September 2018
begonnen wurden. Für Versuche vor dem 1. Oktober 2018 antworten `pruefen` und `anspruchW` deshalb mit `offen`
(`altfall_grenze`), und zwar als Ganzes: Auch die Voraussetzungen, die § 9a Abs 2 nicht nennt, werden für solche
Versuche nicht beurteilt. BGBl. I Nr. 129/2021 hat § 4 Abs 4a geändert; die Gruppen dieses Absatzes nimmt das Modell als Tatsache
je Partner, maßgeblich ist die am Versuchsbeginn geltende Liste.

Frühere Fassungen der modellierten Bestimmungen: § 1a (2004: ‚eine bildlich dokumentierte Schwangerschaft‘ ohne ‚intakte‘,
ohne eingetragene Partnerschaft; BGBl. I Nr. 3/2010 und 35/2015 haben ihn geändert), § 4 (bis 2015 eine Altersgrenze
ohne die Partnerin; davor `NOR40051549`, `NOR12057332`), § 5b (seit 2010). `meldungRechtzeitig` und
`rueckforderung` rechnen nur das geltende Recht; für Versuche vor 2010 gab es keine Meldepflicht in dieser Form.

## Befunde

* **Zulässig heißt nicht gefördert** (`zwei_frauen_ohne_sterilitaet`, im Fall `Faelle/Kinderwunsch.lean` mit dem FMedG
  verbunden): Der Fonds zahlt nur bei den in § 4 Abs 1 genannten Formen der Sterilität. Zwei Frauen in eingetragener
  Partnerschaft, bei denen keine davon vorliegt, haben keinen Anspruch, obwohl § 2 Abs 2 Z 3 FMedG die Behandlung ohne
  weitere Indikation zulässt. Bei zwei Frauen zählt nur die Sterilität der Frau, die das Kind austragen will
  (`nur_partnerin_steril`, nach ErläutRV 445 BlgNR 25. GP). Ebenso zahlt der Fonds nie für eine Insemination (§ 1: nur § 1 Abs 2 Z 2 bis 4 FMedG,
  `insemination_nie_gefoerdert`).
* **Vier Versuche, dann vier weitere nach einer Schwangerschaft** (`hoechstens_vier_ohne_schwangerschaft`,
  `nach_schwangerschaft_vier_weitere`): Für jede regelgerechte Folge von Versuchen ohne Schwangerschaft im Sinn des § 1a
  Abs 2 zahlt der Fonds nach dem Wortlaut höchstens vier Versuche (zur Eileiterschwangerschaft siehe unten); der fünfte ist dann nicht gedeckt (allgemein bewiesen in `hoechstens_vier_ohne_schwangerschaft`, Beispiel `fuenfter_versuch_grenze`). Nach einem
  erfolgreichen Versuch beginnt die Zählung neu (**Lesart** von „ab diesem Versuch […] für vier weitere Versuche“: der
  erfolgreiche Versuch zählt zu den ersten vier, die vier weiteren folgen ihm). Eine Schwangerschaft aus einem selbst
  bezahlten Versuch setzt die Zählung nur zurück, wenn das Paar die IVF-Methode nachweist. Auch ein Erfolg in der zweiten
  Reihe setzt sie im Modell wieder zurück (**Lesart**: „einer dieser Versuche“ meint dann auch die vier weiteren). Die
  Erläuterungen zur Novelle 2004 (369 BlgNR 22. GP) bestätigen, ‚dass die Zählung weiterer vier Versuche ab jenem Versuch
  beginnt, der in der vorangegangenen Reihe erfolgreich war‘.
* **Eileiterschwangerschaft, offen** (`fuenfter_nach_eileiter`, `eileiter_materialien_grenze`): Ob sie vier weitere Versuche
  eröffnet, hängt an der Lesart (siehe Spannungen); die spontan zurückgebildete zählt auch nach den Erläuterungen nicht
  (`eileiter_spontan`). Ist schon aus einem anderen Grund kein Anspruch gegeben, bleibt die
  Antwort Nein (außer bei Altfällen; `anspruchW_nein_feststehend`, Beispiel `eileiter_und_zu_alt`); ohne frühere Eileiterschwangerschaft kommt es darauf nicht an
  (`ohne_eileiterschwangerschaft_wortlaut`).
* **Altersgrenzen beidseitig** (`alter_frau_grenze`, `alter_partner_grenze`): Beginnt der Versuch am Tag vor dem 40.
  Geburtstag der Frau, ist er gedeckt, am Geburtstag nicht mehr; ebenso der 50. Geburtstag des Mannes oder der Partnerin
  (Konvention `Grundlagen.Datum.vollendetAmAnfang`, **Lesart** für den Geburtstag selbst). Maßgeblich ist der Beginn des
  Versuchs (§ 1a Abs 3: erste Verordnung oder Verabreichung von Arzneimitteln), nicht der Embryotransfer.
* **70 Prozent** (`anteile_summe`, `anteil_genau`): Fonds- und Eigenanteil ergeben zusammen die Kosten; bei Kosten, die durch
  zehn Cent teilbar sind, ist der Fondsanteil genau 70 %. Wie auf ganze Cent gerundet wird, sagt § 2 Abs 2 nicht; das Modell
  rundet den Fondsanteil ab (**Lesart**).
* **Meldung binnen drei Monaten** (`meldung_grenze`): Ergebnis am 15. 1. 2027 bekannt, Meldung am 15. 4. 2027 rechtzeitig, am
  16. 4. 2027 nicht. Ab welchem Tag die drei Monate laufen, sagt § 5b nicht; das Modell nimmt den Tag des Ergebnisses
  (**Lesart**). § 5b Abs 2 knüpft die Rückforderung an „Unterbleibt die Meldung“; dass eine verspätete Meldung als
  unterblieben gilt, ist ebenfalls **Lesart**.

## Nicht modelliert

* § 2 Abs 2a (Pauschalzuschüsse nach Verordnung), § 3 (Mittel des Fonds), § 4 Abs 6 (Übernahme des Anteils eines privaten
  Versicherers durch das Paar), § 5 (Verträge, Qualitätssicherung), § 6 (Bescheid, Sozialrechtssache), § 7 (Register).
* § 4 Abs 4a im Einzelnen: Das Modell nimmt je Partner als Tatsache, ob er zu einer der Gruppen der Z 1 bis 7 gehört, und
  verlangt das für beide Partner (**Lesart** nach § 4 Abs 6: „für beide Partner des Paares“).
* § 4 Abs 4 Z 2 für zwei Frauen: Der Wortlaut nennt „die Frau“ und „den Mann“; das Modell verlangt die
  Leistungszuständigkeit für beide Partnerinnen (**Analogie**, kein Beleg gefunden). Ebenso § 4 Abs 4 Z 1: Er nennt „der Mann
  bzw. die eingetragene Partnerin oder Lebensgefährtin“, nicht die Ehefrau; das Modell wendet die 50 Jahre auch auf sie an
  (**Analogie**).
* Bei zwei Frauen nimmt das Modell die Ursachen getrennt entgegen (`Antrag.sterilitaet` bei der Frau, die das Kind austragen
  will; `Antrag.sterilitaetPartnerin` bei der anderen) und folgt den Erläuterungen (**Lesart** nach Materialien: der Wortlaut
  „der Frau“ sagt nicht, welche). Auch die Broschüre des Sozialministeriums zum IVF-Fonds („Wir möchten ein Baby“, Stand
  25. Juli 2025) sieht es so. Die Sterilität „des Mannes“ (Z 2) gilt bei zwei Frauen nicht (`Sterilitaet.genanntFuer`).
  Gehören Frau und Mann zum Paar, muss das Feld der Partnerin leer sein; sonst antwortet `pruefen` mit `offen`
  (`partnerin_bei_frau_und_mann_offen`), denn die Ursache könnte den Mann meinen.
* Mehrere Ursachen der Sterilität, von denen nur eine gewünscht war (§ 4 Abs 3): `Antrag.gewuenschteFolge` gilt für den ganzen
  Antrag. Nach derselben Broschüre besteht der Anspruch, „wenn bei der anderen Person eine anspruchsbegründende Indikation
  vorliegt“; dann ist `false` einzusetzen und nur die andere Ursache anzugeben, soweit sie bei der Frau, die das Kind austragen
  will, oder beim Mann vorliegt (bei zwei Frauen zählt eine Ursache bei der Partnerin nicht).
* § 1a Abs 1 (Paar: Ehe, eingetragene Partnerschaft oder eheähnliche Lebensgemeinschaft): `Antrag` hat kein Feld für die
  Beziehungsform; das Modell nimmt das Paar als Tatsache.
* Die Arten der Leistungszuständigkeit (lit a bis d) einzeln: im Modell eine Tatsache je Partner.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 4, 5b IVF-Fonds-Gesetz, OGH RS0102743, VwGH Ro 2025/13/0034 | `hoechstens_vier_ohne_schwangerschaft`, `nach_schwangerschaft_vier_weitere`, `alter_frau_grenze`, `zwei_frauen_ohne_sterilitaet`, `nur_partnerin_steril`, `fuenfter_nach_eileiter`, `fassung2003_weicht_ab`, `belastung_ausgeschlossen_wenn_unzulaessig`

namespace AustrianLawLean.IVFFondsG.Anspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.FMedG.Zulaessigkeit (Methode Paarung)

/-! ## Gegenstand und Kostenanteil (§§ 1, 2 Abs 2) -/

/-- § 1: Der Fonds trägt Kosten der In-vitro-Fertilisation nach § 1 Abs 2 Z 2 bis 4 FMedG, nicht der Insemination (Z 1). -/
def istIvf : Methode → Bool
  | .samenEinbringen => false
  | _ => true

/-- **Satz:** Eine Insemination (§ 1 Abs 2 Z 1 FMedG) fördert der Fonds nie; jede andere genannte Methode fällt unter § 1. -/
theorem insemination_nie_gefoerdert (m : Methode) : istIvf m = false ↔ m = .samenEinbringen := by
  cases m <;> decide

/-- § 2 Abs 2: Anteil des Fonds, 70 % der Kosten (Cent; **Lesart**: abgerundet). -/
def fondsanteil (kosten : Nat) : Nat := kosten * 70 / 100

/-- Der Rest, den das Paar trägt. -/
def eigenanteil (kosten : Nat) : Nat := kosten - fondsanteil kosten

/-- **Satz (alle Beträge):** Fonds- und Eigenanteil ergeben die Kosten, der Fondsanteil übersteigt sie nie. -/
theorem anteile_summe (k : Nat) : fondsanteil k + eigenanteil k = k ∧ fondsanteil k ≤ k := by
  simp only [eigenanteil, fondsanteil]
  constructor <;> omega

/-- **Satz (alle durch zehn Cent teilbaren Beträge):** Dann ist der Fondsanteil genau 70 % (keine Rundung). -/
theorem anteil_genau (k : Nat) (h : k % 10 = 0) : fondsanteil k * 10 = 7 * k := by
  simp only [fondsanteil]
  omega

/-- Beispiel: Kosten 3 000 € ergeben 2 100 € Fonds- und 900 € Eigenanteil. -/
theorem anteil_beispiel : fondsanteil 300000 = 210000 ∧ eigenanteil 300000 = 90000 := by decide

/-- **Satz (Rundung, Lesart):** Bei Kosten von 3 456,78 € sind 70 % rechnerisch 2 419,746 €; der Fondsanteil ist im Modell
    2 419,74 €, den Rest von 1 037,04 € trägt das Paar. -/
theorem anteil_rundung : fondsanteil 345678 = 241974 ∧ eigenanteil 345678 = 103704 := by decide

/-! ## Erfolgreiche Schwangerschaft und Versuche (§ 1a Abs 2, § 4 Abs 2) -/

/-- § 1a Abs 2: Eine erfolgreich herbeigeführte Schwangerschaft ist bildlich dokumentiert und intakt und „frühestens ab der
    5. Woche nach Embryotransfer“ nachgewiesen (**Lesart**: die 5. Woche beginnt nach 28 Tagen, also Nachweis frühestens am
    28. Tag nach dem Transfer). -/
def schwangerschaftErfolgreich (intaktDokumentiert : Bool) (tageNachTransfer : Nat) : Bool :=
  intaktDokumentiert && decide (28 ≤ tageNachTransfer)

/-- **Satz (Grenze, beidseitig):** Nachweis am 28. Tag zählt, am 27. Tag nicht. -/
theorem schwangerschaft_grenze :
    schwangerschaftErfolgreich true 28 = true ∧ schwangerschaftErfolgreich true 27 = false := by decide

/-- Ein früherer Versuch des Paares. -/
structure Versuch where
  /-- Vom Fonds mitfinanziert. -/
  fondsfinanziert : Bool
  /-- Er hat eine Schwangerschaft im Sinn des § 1a Abs 2 herbeigeführt. -/
  schwangerschaft : Bool
  /-- Bei einem nicht fondsfinanzierten Versuch: Das Paar weist eindeutig nach, dass die Schwangerschaft durch eine
      IVF-Methode zustande kam (§ 4 Abs 2 Satz 3). -/
  ivfNachgewiesen : Bool
  /-- § 1a Abs 4 Z 3: Der Versuch endete mit dem Nachweis einer dokumentierten Eileiterschwangerschaft. -/
  eileiterschwangerschaft : Bool
  /-- Die Eileiterschwangerschaft hat sich ohne weitere therapeutische Maßnahmen spontan zurückgebildet (ErläutRV 464 BlgNR
      24. GP: dann keine Schwangerschaft; ein bloßer klinischer Verdacht ist keine dokumentierte). Sonst `false`. -/
  eileiterSpontanRueckgebildet : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 2 Satz 2 und 3: Der Versuch eröffnet vier weitere Versuche (fondsfinanziert mit Schwangerschaft, oder selbst
    bezahlt mit Schwangerschaft und Nachweis der IVF-Methode). -/
def eroeffnetNeu (v : Versuch) : Bool :=
  v.schwangerschaft && (v.fondsfinanziert || v.ivfNachgewiesen)

/-- § 4 Abs 2: die seit der letzten Schwangerschaft verbrauchten Fondsversuche. Die Liste ist **neueste zuerst**; ein
    Versuch, der neu eröffnet, setzt die Zählung zurück (**Lesart**, siehe Kopf). -/
def verbraucht : List Versuch → Nat
  | [] => 0
  | v :: rest => if eroeffnetNeu v then 0 else if v.fondsfinanziert then verbraucht rest + 1 else verbraucht rest

/-- § 4 Abs 2 nach dem Wortlaut (§ 1a Abs 2: „intakte Schwangerschaft“; eine Eileiterschwangerschaft zählt nicht): Der
    nächste Versuch ist gedeckt, wenn weniger als vier verbraucht sind. -/
def versuchGedeckt (bisher : List Versuch) : Bool := decide (verbraucht bisher < 4)

/-- Lesart der Erläuterungen (464 BlgNR 24. GP, siehe Kopf „Spannungen“): Eine dokumentierte Eileiterschwangerschaft, die
    sich nicht ohne Behandlung spontan zurückgebildet hat, zählt für § 4 Abs 2 wie eine erfolgreich herbeigeführte
    Schwangerschaft. Beim selbst bezahlten Versuch verlangt das Modell auch
    dann den Nachweis der IVF-Methode (**Anwendung** des § 4 Abs 2 Satz 3). -/
def Versuch.nachMaterialien (v : Versuch) : Versuch :=
  { v with schwangerschaft :=
      v.schwangerschaft || (v.eileiterschwangerschaft && !v.eileiterSpontanRueckgebildet) }

/-- **Satz (alle Folgen):** Nach der Lesart der Erläuterungen sind nie mehr Versuche verbraucht als nach dem Wortlaut. -/
theorem verbraucht_nachMaterialien_le : ∀ (h : List Versuch),
    verbraucht (h.map Versuch.nachMaterialien) ≤ verbraucht h
  | [] => Nat.le_refl _
  | v :: rest => by
    have ih := verbraucht_nachMaterialien_le rest
    have hf : (Versuch.nachMaterialien v).fondsfinanziert = v.fondsfinanziert := rfl
    have hn : eroeffnetNeu v = true → eroeffnetNeu (Versuch.nachMaterialien v) = true := by
      intro h
      simp only [eroeffnetNeu, Versuch.nachMaterialien, Bool.and_eq_true] at h ⊢
      exact ⟨by simp [h.1], h.2⟩
    simp only [List.map_cons, verbraucht, hf]
    cases h1 : eroeffnetNeu (Versuch.nachMaterialien v)
    · have h2 : eroeffnetNeu v = false := by
        cases h3 : eroeffnetNeu v
        · rfl
        · simp [hn h3] at h1
      simp only [h2, Bool.false_eq_true, ite_false]
      split <;> omega
    · simp

/-- **Satz (alle Folgen):** Was nach dem Wortlaut gedeckt ist, ist es auch nach der Lesart der Erläuterungen. -/
theorem versuchGedeckt_nachMaterialien (h : List Versuch) (hg : versuchGedeckt h = true) :
    versuchGedeckt (h.map Versuch.nachMaterialien) = true := by
  have := verbraucht_nachMaterialien_le h
  simp only [versuchGedeckt, decide_eq_true_eq] at hg ⊢
  omega

/-- Eine Folge von Versuchen (neueste zuerst), in der jeder fondsfinanzierte Versuch bei seinem Beginn gedeckt war. -/
def Regelgerecht : List Versuch → Prop
  | [] => True
  | v :: rest => Regelgerecht rest ∧ (v.fondsfinanziert = true → versuchGedeckt rest = true)

/-- Zahl der fondsfinanzierten Versuche einer Folge. -/
def anzahlFonds : List Versuch → Nat
  | [] => 0
  | v :: rest => (if v.fondsfinanziert then 1 else 0) + anzahlFonds rest

/-- Hilfssatz: In einer regelgerechten Folge sind nie mehr als vier Versuche verbraucht. -/
theorem verbraucht_hoechstens_vier : ∀ (h : List Versuch), Regelgerecht h → verbraucht h ≤ 4
  | [], _ => by simp [verbraucht]
  | v :: rest, ⟨hr, hv⟩ => by
    have ih := verbraucht_hoechstens_vier rest hr
    unfold verbraucht
    split
    · omega
    · split
      · rename_i _ hf
        have := hv hf
        simp [versuchGedeckt] at this
        omega
      · exact ih

/-- Hilfssatz: Ohne Versuch, der neu eröffnet, ist „verbraucht“ die Zahl der Fondsversuche. -/
theorem verbraucht_ohne_neu : ∀ (h : List Versuch), (∀ v ∈ h, eroeffnetNeu v = false) → verbraucht h = anzahlFonds h
  | [], _ => rfl
  | v :: rest, hn => by
    have hv : eroeffnetNeu v = false := hn v (by simp)
    have ih := verbraucht_ohne_neu rest (fun w hw => hn w (by simp [hw]))
    simp only [verbraucht, anzahlFonds, hv, ih]
    cases v.fondsfinanziert <;> simp <;> omega

/-- **Satz (höchstens vier, alle Folgen):** In jeder regelgerechten Folge von Versuchen ohne Schwangerschaft, die vier weitere
    eröffnet, zahlt der Fonds höchstens vier Versuche. -/
theorem hoechstens_vier_ohne_schwangerschaft (h : List Versuch) (hr : Regelgerecht h)
    (hn : ∀ v ∈ h, eroeffnetNeu v = false) : anzahlFonds h ≤ 4 := by
  rw [← verbraucht_ohne_neu h hn]
  exact verbraucht_hoechstens_vier h hr

/-- Ein Fondsversuch ohne Schwangerschaft. -/
def erfolglos : Versuch :=
  { fondsfinanziert := true, schwangerschaft := false, ivfNachgewiesen := false, eileiterschwangerschaft := false,
    eileiterSpontanRueckgebildet := false }

/-- Ein Fondsversuch, der mit einer dokumentierten, behandelten Eileiterschwangerschaft endete. -/
def eileiter : Versuch := { erfolglos with eileiterschwangerschaft := true }

/-- **Satz (Grenze, beidseitig):** Nach drei erfolglosen Fondsversuchen ist der vierte gedeckt, nach vier der fünfte nicht. -/
theorem fuenfter_versuch_grenze :
    versuchGedeckt [erfolglos, erfolglos, erfolglos] = true ∧
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolglos] = false := by decide

/-- **Satz (vier weitere):** War der dritte Fondsversuch erfolgreich, sind danach wieder vier gedeckt: nach drei weiteren
    erfolglosen noch einer, nach vier nicht mehr. Eine Schwangerschaft aus einem selbst bezahlten Versuch ohne Nachweis der
    IVF-Methode eröffnet nichts. -/
theorem nach_schwangerschaft_vier_weitere :
    let erfolg : Versuch := { erfolglos with schwangerschaft := true }
    let privatOhneNachweis : Versuch := { erfolg with fondsfinanziert := false }
    let privatMitNachweis : Versuch := { privatOhneNachweis with ivfNachgewiesen := true }
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolg, erfolglos, erfolglos] = true ∧
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolglos, erfolg, erfolglos, erfolglos] = false ∧
    versuchGedeckt [privatOhneNachweis, erfolglos, erfolglos, erfolglos, erfolglos] = false ∧
    versuchGedeckt [privatMitNachweis, erfolglos, erfolglos, erfolglos, erfolglos] = true := by decide

/-! ## Anspruchsvoraussetzungen (§ 4) -/

/-- § 4 Abs 1: Ursache der Sterilität. -/
inductive Sterilitaet where
  /-- Abs 1 Z 1 lit a: der Frau, tubaren Ursprungs. -/
  | tubar
  /-- Abs 1 Z 1 lit b: der Frau, durch Endometriose bedingt. -/
  | endometriose
  /-- Abs 1 Z 1 lit c: der Frau, durch polyzystisches Ovar bedingt. -/
  | polyzystischesOvar
  /-- Abs 1 Z 2: des Mannes. -/
  | mann
  /-- Eine andere Ursache, die Abs 1 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 4 Abs 1: in der Liste genannt und zur Paarung passend (Sterilität „des Mannes“ nur, wenn ein Mann zum Paar gehört). -/
def Sterilitaet.genanntFuer (p : Paarung) : Sterilitaet → Bool
  | .andere => false
  | .mann => p == .frauUndMann
  | _ => true

/-- Die Tatsachen eines Antrags auf Kostentragung für den nächsten Versuch. -/
structure Antrag where
  paarung : Paarung
  /-- Festgestellte Ursachen der Sterilität bei der Frau, die beabsichtigt, das Kind auszutragen, oder beim Mann (**Lesart**
      nach ErläutRV 445 BlgNR 25. GP; der Wortlaut „der Frau“ sagt nicht, welche; siehe Kopf). -/
  sterilitaet : List Sterilitaet
  /-- Zwei Frauen: festgestellte Ursachen bei der Partnerin, die das Kind nicht austragen will. Sie begründen nach den
      Erläuterungen keinen Anspruch (`sterilitaet_der_partnerin_unerheblich`). Bei Frau und Mann leer (Ursachen des Mannes
      gehören in `sterilitaet`); sonst ist die Eingabe widersprüchlich und das Ergebnis `offen` (`eingabeUnklar`). -/
  sterilitaetPartnerin : List Sterilitaet
  /-- § 4 Abs 3: Die Sterilität ist die beabsichtigte Folge eines gewünschten Eingriffs (`true` nur, wenn das für jede in
      `sterilitaet` angegebene Ursache gilt, siehe Kopf). -/
  gewuenschteFolge : Bool
  /-- Geburtstag der Frau, die das Kind austragen will. -/
  geburtFrau : Datum
  /-- Geburtstag des Mannes oder der Partnerin. -/
  geburtPartner : Datum
  /-- § 1a Abs 3: Beginn des Versuchs. -/
  beginn : Datum
  /-- § 4 Abs 4 Z 2: Leistungszuständigkeit für die Frau. -/
  leistungFrau : Bool
  /-- § 4 Abs 4 Z 2: Leistungszuständigkeit für den Mann oder die Partnerin. -/
  leistungPartner : Bool
  /-- § 4 Abs 4 Z 3: zumindest ein Partner hat den Hauptwohnsitz in Österreich. -/
  hauptwohnsitzInOesterreich : Bool
  /-- § 4 Abs 4a: Die Frau gehört zu einer der Gruppen der Z 1 bis 7. -/
  statusFrau : Bool
  /-- § 4 Abs 4a: Der Mann oder die Partnerin gehört zu einer dieser Gruppen. -/
  statusPartner : Bool
  /-- § 4 Abs 5: Zulassung nach § 5 Abs 2 FMedG, Vertrag mit dem Fonds und Behandlungsvertrag. -/
  krankenanstaltPasst : Bool
  /-- Frühere Versuche, neueste zuerst. -/
  bisher : List Versuch
  /-- Offene Lesart zu § 4 Abs 2: Zählt eine dokumentierte Eileiterschwangerschaft wie eine erfolgreich herbeigeführte
      Schwangerschaft? `nein`: Wortlaut (§ 1a Abs 2), `ja`: Erläuterungen 464 BlgNR 24. GP (siehe Kopf „Spannungen“). -/
  eileiterZaehlt : Wertung := .offen
  deriving DecidableEq, Repr

/-- Warum kein Anspruch besteht (der erste fehlende Punkt in der Reihenfolge des § 4). -/
inductive Grund where
  | keineGenannteSterilitaet
  | gewuenschteSterilitaet
  | versucheVerbraucht
  | frauZuAlt
  | partnerZuAlt
  | keineLeistungszustaendigkeit
  | keinHauptwohnsitz
  | statusFehlt
  | krankenanstalt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | anspruch
  | keinAnspruch (g : Grund)
  /-- Die beiden Lesarten zur Eileiterschwangerschaft gehen verschieden aus, der Versuch ist ein Altfall (`altfall`)
      oder die Eingabe widerspricht sich (`eingabeUnklar`).
      Offen kann auch nur der Grund sein; die Antwort dazu gibt `anspruchW`. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ergebnis := Verfeinerbar.flach .offen

/-- § 4 Abs 4 Z 1: Die Frau hat bei Beginn das 40. Lebensjahr noch nicht vollendet. -/
def frauJungGenug (a : Antrag) : Bool := !Datum.vollendetAmAnfang a.geburtFrau a.beginn 40

/-- § 4 Abs 4 Z 1: Der Mann oder die Partnerin hat bei Beginn das 50. Lebensjahr noch nicht vollendet (für die Ehefrau der
    Frau **Analogie**: der Wortlaut nennt „die eingetragene Partnerin oder Lebensgefährtin“). -/
def partnerJungGenug (a : Antrag) : Bool := !Datum.vollendetAmAnfang a.geburtPartner a.beginn 50

/-- § 4 Abs 4 Z 2 (geltender Wortlaut): „sowohl für die Frau als auch den Mann“. -/
def leistungszustaendig (a : Antrag) : Bool := a.leistungFrau && a.leistungPartner

/-- Zum Vergleich: § 4 Abs 1 Z 2 in der Fassung 2003 nach OGH RS0102743: „bei zumindest einem der beiden Partner“
    (historisch). -/
def leistungszustaendigFassung2003 (a : Antrag) : Bool := a.leistungFrau || a.leistungPartner

/-- § 4 IVF-Fonds-Gesetz: die Voraussetzungen der Abs 1 bis 5 in ihrer Reihenfolge, für eine der beiden Lesarten zur
    Eileiterschwangerschaft (`materialien`: wie eine erfolgreiche Schwangerschaft, `Versuch.nachMaterialien`). **Lesart**
    (ErläutRV 445 BlgNR 25. GP): Bei zwei Frauen zählt nur die Sterilität der Frau, die das Kind austragen will. -/
def pruefenLesart (materialien : Bool) (a : Antrag) : Ergebnis :=
  if !a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) then .keinAnspruch .keineGenannteSterilitaet
  else if a.gewuenschteFolge then .keinAnspruch .gewuenschteSterilitaet
  else if !versuchGedeckt (if materialien then a.bisher.map Versuch.nachMaterialien else a.bisher) then .keinAnspruch .versucheVerbraucht
  else if !frauJungGenug a then .keinAnspruch .frauZuAlt
  else if !partnerJungGenug a then .keinAnspruch .partnerZuAlt
  else if !leistungszustaendig a then .keinAnspruch .keineLeistungszustaendigkeit
  else if !a.hauptwohnsitzInOesterreich then .keinAnspruch .keinHauptwohnsitz
  else if !(a.statusFrau && a.statusPartner) then .keinAnspruch .statusFehlt
  else if !a.krankenanstaltPasst then .keinAnspruch .krankenanstalt
  else .anspruch

/-- § 9a Abs 2 und § 10 Abs 3: Für Versuche, die bis 30. September 2018 begonnen wurden, gilt § 4 Abs 4, 4a Z 7 und 6 in
    der früheren Fassung. -/
def modellStichtag : Datum := ⟨2018, 10, 1⟩

/-- Der Versuch begann vor dem 1. Oktober 2018; die damalige Rechtslage ist nicht modelliert. -/
def altfall (a : Antrag) : Bool := Datum.lt a.beginn modellStichtag

/-- Widersprüchliche Eingabe: Ursachen bei einer Partnerin, obwohl Frau und Mann das Paar sind. -/
def eingabeUnklar (a : Antrag) : Bool := a.paarung == .frauUndMann && !a.sterilitaetPartnerin.isEmpty

/-- Das Modell beurteilt den Antrag nicht: Altfall oder widersprüchliche Eingabe. -/
def ohneAntwort (a : Antrag) : Bool := altfall a || eingabeUnklar a

/-- § 4 IVF-Fonds-Gesetz mit der offenen Lesart zu § 4 Abs 2 als Eingabe (`Antrag.eileiterZaehlt`). Vor dem 1. Oktober 2018
    begonnene Versuche und widersprüchliche Eingaben: `offen` (`ohneAntwort`). -/
def pruefen (a : Antrag) : Ergebnis :=
  if ohneAntwort a then .offen else
  match a.eileiterZaehlt with
  | .nein => pruefenLesart false a
  | .ja => pruefenLesart true a
  | .offen => if pruefenLesart false a = pruefenLesart true a then pruefenLesart false a else .offen

/-- Die praktische Antwort auf „Zahlt der Fonds?“: Ein feststehender Mangel geht der offenen Lesart vor. -/
def anspruchW (a : Antrag) : Wertung :=
  if ohneAntwort a then .offen else
  match pruefen a with
  | .anspruch => .ja
  | .keinAnspruch _ => .nein
  | .offen => if pruefenLesart true a = .anspruch then .offen else .nein

/-- **Satz (alle Anträge):** Ein Anspruch nach dem Wortlaut besteht auch nach der Lesart der Erläuterungen. -/
theorem lesart_materialien_weiter (a : Antrag) (h : pruefenLesart false a = .anspruch) :
    pruefenLesart true a = .anspruch := by
  revert h
  simp only [pruefenLesart, ite_true, Bool.false_eq_true, ite_false]
  cases hg : versuchGedeckt a.bisher
  · intro h
    split at h <;> (try split at h) <;> simp at h
  · rw [versuchGedeckt_nachMaterialien a.bisher hg]
    exact id

/-- **Satz (feststehend schlägt offen, alle beurteilten Anträge):** Besteht bei offener Lesart auch nach den
    Erläuterungen kein Anspruch, ist die Antwort Nein. -/
theorem anspruchW_nein_feststehend (a : Antrag) (hz : ohneAntwort a = false) (h : pruefenLesart true a ≠ .anspruch) :
    anspruchW { a with eileiterZaehlt := .offen } = .nein := by
  have e : ∀ m, pruefenLesart m { a with eileiterZaehlt := .offen } = pruefenLesart m a := fun _ => rfl
  have ez : ohneAntwort { a with eileiterZaehlt := .offen } = false := hz
  have hf : pruefenLesart false a ≠ .anspruch := fun x => h (lesart_materialien_weiter a x)
  by_cases hg : pruefenLesart false a = pruefenLesart true a
  · have hp : pruefen { a with eileiterZaehlt := .offen } = pruefenLesart false a := by simp [pruefen, ez, e, hg]
    unfold anspruchW
    rw [ez, hp]
    simp only [Bool.false_eq_true, ite_false]
    split
    · rename_i x; exact absurd x hf
    · rfl
    · simp [e, h]
  · have hp : pruefen { a with eileiterZaehlt := .offen } = .offen := by simp [pruefen, ez, e, hg]
    simp [anspruchW, ez, hp, e, h]

/-- **Satz (alle beurteilten Anträge, `ohneAntwort`):** Ohne frühere Eileiterschwangerschaft kommt es auf die offene Lesart nicht
    an. -/
theorem ohne_eileiterschwangerschaft_wortlaut (a : Antrag) (hz : ohneAntwort a = false) (h : ∀ v ∈ a.bisher, v.eileiterschwangerschaft = false) :
    pruefen a = pruefenLesart false a := by
  have hm : a.bisher.map Versuch.nachMaterialien = a.bisher := by
    have : ∀ v ∈ a.bisher, Versuch.nachMaterialien v = v := fun v hv => by
      have hf := h v hv
      cases v
      simp_all [Versuch.nachMaterialien]
    exact (List.map_congr_left this).trans (List.map_id' _)
  have hl : pruefenLesart true a = pruefenLesart false a := by
    simp [pruefenLesart, hm]
  simp only [pruefen, hz, hl, Bool.false_eq_true, ite_false]
  cases a.eileiterZaehlt <;> simp

/-- **Satz (Monotonie):** Wird die offene Lesart entschieden, bleibt ein entschiedenes Ergebnis, wie es ist. -/
theorem pruefen_eileiter_monoton (a : Antrag) : Monoton (fun w : Wertung => pruefen { a with eileiterZaehlt := w }) := by
  intro v w h
  show pruefen { a with eileiterZaehlt := v } = .offen ∨
    pruefen { a with eileiterZaehlt := v } = pruefen { a with eileiterZaehlt := w }
  have h' : Wertung.Verfeinert v w := h
  have ez : ∀ x, ohneAntwort { a with eileiterZaehlt := x } = ohneAntwort a := fun _ => rfl
  cases hz : ohneAntwort a
  case true => exact Or.inl (by simp [pruefen, ez, hz])
  rcases h' with h' | h'
  · subst h'
    have e : ∀ x m, pruefenLesart m { a with eileiterZaehlt := x } = pruefenLesart m a := fun _ _ => rfl
    by_cases hg : pruefenLesart false a = pruefenLesart true a
    · refine Or.inr ?_
      cases w <;> simp [pruefen, ez, hz, e, hg]
    · exact Or.inl (by simp [pruefen, ez, hz, e, hg])
  · exact Or.inr (by rw [h'])

/-- Musterantrag: Ehe aus Frau (geboren 15. 6. 1988) und Mann (geboren 2. 2. 1985), tubare Sterilität, erster Versuch am
    1. 3. 2027, alles andere erfüllt. -/
def muster : Antrag where
  paarung := .frauUndMann
  sterilitaet := [.tubar]
  sterilitaetPartnerin := []
  gewuenschteFolge := false
  geburtFrau := ⟨1988, 6, 15⟩
  geburtPartner := ⟨1985, 2, 2⟩
  beginn := ⟨2027, 3, 1⟩
  leistungFrau := true
  leistungPartner := true
  hauptwohnsitzInOesterreich := true
  statusFrau := true
  statusPartner := true
  krankenanstaltPasst := true
  bisher := []

/-- Nicht-Leerheit: jeder Ausgang von `pruefen`. -/
theorem pruefen_beispiele :
    pruefen muster = .anspruch ∧
    pruefen { muster with sterilitaet := [.andere] } = .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with gewuenschteFolge := true } = .keinAnspruch .gewuenschteSterilitaet ∧
    pruefen { muster with bisher := [erfolglos, erfolglos, erfolglos, erfolglos] } = .keinAnspruch .versucheVerbraucht ∧
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩ } = .keinAnspruch .frauZuAlt ∧
    pruefen { muster with geburtPartner := ⟨1977, 3, 1⟩ } = .keinAnspruch .partnerZuAlt ∧
    pruefen { muster with leistungPartner := false } = .keinAnspruch .keineLeistungszustaendigkeit ∧
    pruefen { muster with hauptwohnsitzInOesterreich := false } = .keinAnspruch .keinHauptwohnsitz ∧
    pruefen { muster with statusPartner := false } = .keinAnspruch .statusFehlt ∧
    pruefen { muster with krankenanstaltPasst := false } = .keinAnspruch .krankenanstalt := by
  decide

/-- **Satz (Alter der Frau, beidseitig):** Geboren am 1. 3. 1987: Beginn am 28. 2. 2027 gedeckt, am 1. 3. 2027 (40.
    Geburtstag) nicht mehr. -/
theorem alter_frau_grenze :
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩, beginn := ⟨2027, 2, 28⟩ } = .anspruch ∧
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩, beginn := ⟨2027, 3, 1⟩ } = .keinAnspruch .frauZuAlt := by
  decide

/-- **Satz (Alter des Partners, beidseitig):** Geboren am 1. 3. 1977: Beginn am 28. 2. 2027 gedeckt, am 1. 3. 2027 (50.
    Geburtstag) nicht mehr. -/
theorem alter_partner_grenze :
    pruefen { muster with geburtPartner := ⟨1977, 3, 1⟩, beginn := ⟨2027, 2, 28⟩ } = .anspruch ∧
    pruefen { muster with geburtPartner := ⟨1977, 3, 1⟩, beginn := ⟨2027, 3, 1⟩ } = .keinAnspruch .partnerZuAlt := by
  decide

/-- **Satz (Indikation, alle beurteilten Anträge):** Ohne eine in § 4 Abs 1 genannte Sterilität gibt es keinen
    Anspruch, wie immer die übrigen Tatsachen liegen. Ausgewiesen. -/
theorem ohne_genannte_sterilitaet_nie (a : Antrag) (hz : ohneAntwort a = false) (h : a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) = false) :
    pruefen a = .keinAnspruch .keineGenannteSterilitaet := by
  have hl : ∀ m, pruefenLesart m a = .keinAnspruch .keineGenannteSterilitaet := fun m => by simp [pruefenLesart, h]
  simp only [pruefen, hz, hl, Bool.false_eq_true, ite_false]
  cases a.eileiterZaehlt <;> simp

/-- **Satz (zwei Frauen):** Zwei Frauen ohne festgestellte Sterilität (oder nur mit einer nicht genannten oder nicht
    passenden Ursache) haben keinen Anspruch, auch wenn sonst alles erfüllt ist. -/
theorem zwei_frauen_ohne_sterilitaet :
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [] } = .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.andere] } =
      .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.mann] } = .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.endometriose] } = .anspruch := by
  decide

/-- **Satz (alle Anträge):** Besteht ein Anspruch, liegen Leistungszuständigkeit für beide Partner und eine genannte
    Sterilität vor, und die Frau hat das 40. Lebensjahr bei Beginn nicht vollendet. -/
theorem anspruch_voraussetzungen (a : Antrag) (h : pruefen a = .anspruch) :
    a.leistungFrau = true ∧ a.leistungPartner = true ∧ a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) = true ∧
    Datum.vollendetAmAnfang a.geburtFrau a.beginn 40 = false := by
  have hm : ∃ m, pruefenLesart m a = .anspruch := by
    unfold pruefen at h
    split at h
    · simp at h
    split at h
    · exact ⟨false, h⟩
    · exact ⟨true, h⟩
    · split at h
      · exact ⟨false, h⟩
      · simp at h
  obtain ⟨m, h⟩ := hm
  unfold pruefenLesart at h
  cases h1 : a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) <;> cases h2 : a.gewuenschteFolge <;>
    cases h3 : versuchGedeckt (if m then a.bisher.map Versuch.nachMaterialien else a.bisher) <;>
    cases h4 : frauJungGenug a <;> cases h5 : partnerJungGenug a <;>
    cases h6 : leistungszustaendig a <;> simp_all [leistungszustaendig, frauJungGenug] <;>
    (split at h <;> simp_all) <;> (split at h <;> simp_all) <;> (split at h <;> simp_all)

/-! ## Sterilität bei zwei Frauen -/

/-- Zum Vergleich die frühere Lesart des Modells: bei zwei Frauen genügt eine genannte Sterilität bei jeder der beiden. -/
def pruefenJedeGenuegt (a : Antrag) : Ergebnis :=
  pruefen { a with sterilitaet :=
    if a.paarung = .zweiFrauen then a.sterilitaet ++ a.sterilitaetPartnerin else a.sterilitaet }

/-- **Satz (alle Anträge zweier Frauen):** Ursachen bei der Partnerin, die das Kind nicht austragen will, ändern am Ergebnis nichts
    (ErläutRV 445 BlgNR 25. GP). Ausgewiesen: folgt daraus, dass die Prüfung das Feld bei zwei Frauen nicht liest. -/
theorem sterilitaet_der_partnerin_unerheblich (a : Antrag) (x : List Sterilitaet) (h : a.paarung = .zweiFrauen) :
    pruefen { a with sterilitaetPartnerin := x } = pruefen a := by
  have e : ∀ m, pruefenLesart m { a with sterilitaetPartnerin := x } = pruefenLesart m a := fun _ => rfl
  have eo : ohneAntwort { a with sterilitaetPartnerin := x } = ohneAntwort a := by
    have hb : (Paarung.zweiFrauen == Paarung.frauUndMann) = false := by decide
    simp [ohneAntwort, eingabeUnklar, altfall, h, hb]
  simp only [pruefen, e, eo]

/-- **Satz (Grenze):** Frau und Mann, die Ursache des Mannes steht versehentlich im Feld der Partnerin: `offen`, nicht Nein.
    Im richtigen Feld besteht der Anspruch (§ 4 Abs 1 Z 2). -/
theorem partnerin_bei_frau_und_mann_offen :
    pruefen { muster with sterilitaet := [], sterilitaetPartnerin := [.mann] } = .offen ∧
    anspruchW { muster with sterilitaet := [], sterilitaetPartnerin := [.mann] } = .offen ∧
    pruefen { muster with sterilitaet := [.mann], sterilitaetPartnerin := [] } = .anspruch := by
  decide

/-- **Satz (Unterschied der Lesarten):** Ist von zwei Frauen nur die steril, die das Kind nicht austragen will, gibt es nach
    den Erläuterungen keinen Anspruch, nach der Lesart „jede der beiden genügt“ schon. -/
theorem nur_partnerin_steril :
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [], sterilitaetPartnerin := [.endometriose] } =
      .keinAnspruch .keineGenannteSterilitaet ∧
    pruefenJedeGenuegt
      { muster with paarung := .zweiFrauen, sterilitaet := [], sterilitaetPartnerin := [.endometriose] } = .anspruch := by
  decide

/-! ## Altfälle -/

/-- **Satz (Grenze):** Beginn am 30. September 2018: offen, auch bei sonst erfülltem Musterantrag; am 1. Oktober 2018
    Anspruch. -/
theorem altfall_grenze :
    pruefen { muster with beginn := ⟨2018, 9, 30⟩ } = .offen ∧ anspruchW { muster with beginn := ⟨2018, 9, 30⟩ } = .offen ∧
    pruefen { muster with beginn := ⟨2018, 10, 1⟩ } = .anspruch := by
  decide

/-! ## Eileiterschwangerschaft -/

/-- **Satz (Grenze der Lesart):** Nach den Erläuterungen eröffnet die behandelte Eileiterschwangerschaft vier weitere
    Versuche, die spontan zurückgebildete nicht. -/
theorem eileiter_spontan :
    versuchGedeckt ([erfolglos, erfolglos, eileiter, erfolglos].map Versuch.nachMaterialien) = true ∧
    versuchGedeckt
      ([erfolglos, erfolglos, { eileiter with eileiterSpontanRueckgebildet := true }, erfolglos].map
        Versuch.nachMaterialien) = false := by
  decide

/-- **Satz (Unterschied der Lesarten, Grenze):** Vier Fondsversuche, der zweite mit dokumentierter Eileiterschwangerschaft:
    nach dem Wortlaut ist der fünfte nicht gedeckt, nach den Erläuterungen schon; ohne Entscheidung zwischen den Lesarten ist
    das Ergebnis `offen`. Ohne die Eileiterschwangerschaft steht das Nein fest. -/
theorem fuenfter_nach_eileiter :
    pruefen { muster with bisher := [erfolglos, erfolglos, eileiter, erfolglos], eileiterZaehlt := .nein } =
      .keinAnspruch .versucheVerbraucht ∧
    pruefen { muster with bisher := [erfolglos, erfolglos, eileiter, erfolglos], eileiterZaehlt := .ja } = .anspruch ∧
    pruefen { muster with bisher := [erfolglos, erfolglos, eileiter, erfolglos] } = .offen ∧
    anspruchW { muster with bisher := [erfolglos, erfolglos, eileiter, erfolglos] } = .offen ∧
    anspruchW { muster with bisher := [erfolglos, erfolglos, erfolglos, erfolglos] } = .nein ∧
    anspruchW muster = .ja := by
  decide

/-- **Satz (feststehend schlägt offen):** Ist die Frau bei Beginn 40, ist der Grund offen (verbraucht oder Alter), die
    Antwort aber Nein. -/
theorem eileiter_und_zu_alt :
    let a : Antrag := { muster with geburtFrau := ⟨1987, 3, 1⟩, bisher := [erfolglos, erfolglos, eileiter, erfolglos] }
    pruefen a = .offen ∧ anspruchW a = .nein := by
  decide

/-- **Satz (nach der Lesart der Erläuterungen vier weitere):** War der zweite Versuch eine Eileiterschwangerschaft, sind nach
    drei weiteren erfolglosen noch einer, nach vier keiner gedeckt. -/
theorem eileiter_materialien_grenze :
    versuchGedeckt ([erfolglos, erfolglos, erfolglos, eileiter, erfolglos].map Versuch.nachMaterialien) = true ∧
    versuchGedeckt ([erfolglos, erfolglos, erfolglos, erfolglos, eileiter, erfolglos].map Versuch.nachMaterialien) =
      false := by
  decide

/-- **Satz (selbst bezahlter Versuch, Anwendung):** Eine Eileiterschwangerschaft aus einem selbst bezahlten Versuch eröffnet
    auch nach der Lesart der Erläuterungen nur mit Nachweis der IVF-Methode vier weitere. -/
theorem eileiter_privat :
    let privat : Versuch := { eileiter with fondsfinanziert := false }
    versuchGedeckt ([privat, erfolglos, erfolglos, erfolglos, erfolglos].map Versuch.nachMaterialien) = false ∧
    versuchGedeckt
      ([{ privat with ivfNachgewiesen := true }, erfolglos, erfolglos, erfolglos, erfolglos].map Versuch.nachMaterialien) =
      true := by
  decide

/-- **Satz (Fassung 2003 nach RS0102743 gegen geltenden Wortlaut):** Ist nur die Frau leistungszuständig, genügte das nach dem
    Rechtssatz zur Fassung 2003, nach dem geltenden Wortlaut nicht. -/
theorem fassung2003_weicht_ab :
    leistungszustaendigFassung2003 { muster with leistungPartner := false } = true ∧
    leistungszustaendig { muster with leistungPartner := false } = false := by
  decide

/-- **Satz (alle Anträge):** Der geltende Wortlaut ist strenger als die Fassung 2003 nach RS0102743. -/
theorem geltend_strenger (a : Antrag) (h : leistungszustaendig a = true) : leistungszustaendigFassung2003 a = true := by
  simp only [leistungszustaendig, leistungszustaendigFassung2003, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  exact Or.inl h.1

/-! ## Meldung (§ 5b) und Steuer (VwGH Ro 2025/13/0034) -/

/-- § 5b Abs 1: Meldung „binnen drei Monaten“ (Ende nach § 902 Abs 2 ABGB mit Klemmregel; **Lesart**: Beginn mit dem Tag des
    Ergebnisses). -/
def meldungRechtzeitig (ergebnis meldung : Datum) : Bool := Datum.le meldung (Datum.plusMonate ergebnis 3)

/-- § 5b Abs 2: Rückforderung, wenn die Meldung unterbleibt (im Modell: nicht rechtzeitig erstattet). -/
def rueckforderung (ergebnis meldung : Datum) : Bool := !meldungRechtzeitig ergebnis meldung

/-- **Satz (Grenze, beidseitig):** Ergebnis am 15. 1. 2027: Meldung am 15. 4. 2027 rechtzeitig, am 16. 4. 2027 nicht; dann
    Rückforderung. Ergebnis am 30. 11. 2026: Ende am 28. 2. 2027 (Klemmregel). -/
theorem meldung_grenze :
    meldungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = true ∧ rueckforderung ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = true ∧
    meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧ meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-- VwGH Ro 2025/13/0034: Kosten einer künstlichen Befruchtung sind nur dann außergewöhnliche Belastung (§ 34 Abs 3 EStG
    1988), wenn die Behandlung „im Wesentlichen im Einklang mit dem FMedG steht“. Die Funktion sagt nur, wann das
    **feststeht**: Ist der Einklang verneint, ist die Berücksichtigung ausgeschlossen; `false` heißt nicht „abzugsfähig“
    (die übrigen Voraussetzungen des § 34 EStG sind nicht modelliert). -/
def belastungAusgeschlossenFestgestellt (imEinklangMitFMedG : Wertung) : Bool :=
  match imEinklangMitFMedG with
  | .nein => true
  | _ => false

/-- **Rechtsprechungssatz (VwGH Ro 2025/13/0034), Anwendung:** Eizellen einer dritten Person für eine Frau, die bei
    Behandlungsbeginn das 45. Lebensjahr vollendet hat, sind nach § 3 Abs 3 FMedG unzulässig; wer daraus den fehlenden Einklang
    mit dem FMedG ableitet (Wertung `nein`, Annahme des Beispiels), kann die Kosten nicht als außergewöhnliche Belastung
    berücksichtigen. Bei offener Wertung steht nichts fest. Ausgewiesen: zwei getrennte Auswertungen; dass aus der
    Unzulässigkeit der fehlende Einklang folgt, ist die Annahme des Beispiels, nicht bewiesen. -/
theorem belastung_ausgeschlossen_wenn_unzulaessig :
    FMedG.Zulaessigkeit.eizellenDritterZulaessig false ⟨1980, 5, 1⟩ ⟨2026, 6, 1⟩ = false ∧
    belastungAusgeschlossenFestgestellt .nein = true ∧
    belastungAusgeschlossenFestgestellt .offen = false ∧ belastungAusgeschlossenFestgestellt .ja = false := by
  decide

/-! ## Anwendungen der allgemeinen Sätze auf Beispieldaten -/

/-- `verbraucht_nachMaterialien_le` und `versuchGedeckt_nachMaterialien`: zwei Versuche, einer mit Eileiterschwangerschaft. -/
example : verbraucht ([erfolglos, eileiter].map Versuch.nachMaterialien) ≤ verbraucht [erfolglos, eileiter] ∧
    versuchGedeckt ([erfolglos, eileiter].map Versuch.nachMaterialien) = true :=
  ⟨verbraucht_nachMaterialien_le _, versuchGedeckt_nachMaterialien _ (by decide)⟩

/-- `lesart_materialien_weiter`, `ohne_eileiterschwangerschaft_wortlaut` und `sterilitaet_der_partnerin_unerheblich` am
    Musterantrag. -/
example : pruefenLesart true muster = .anspruch ∧ pruefen muster = pruefenLesart false muster ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaetPartnerin := [.tubar] } =
      pruefen { muster with paarung := .zweiFrauen } :=
  ⟨lesart_materialien_weiter muster (by decide), ohne_eileiterschwangerschaft_wortlaut muster (by decide) (by simp [muster]),
    sterilitaet_der_partnerin_unerheblich { muster with paarung := .zweiFrauen } _ rfl⟩

/-- `anspruchW_nein_feststehend`: eine Frau, die bei Beginn 40 ist. -/
example : anspruchW { muster with geburtFrau := ⟨1987, 3, 1⟩, bisher := [eileiter], eileiterZaehlt := .offen } = .nein :=
  anspruchW_nein_feststehend { muster with geburtFrau := ⟨1987, 3, 1⟩, bisher := [eileiter] } (by decide) (by decide)

/-- `pruefen_eileiter_monoton`: von der offenen Lesart zum Wortlaut. -/
example : Verfeinerbar.Verfeinert
    (pruefen { muster with bisher := [eileiter], eileiterZaehlt := .offen })
    (pruefen { muster with bisher := [eileiter], eileiterZaehlt := .nein }) :=
  pruefen_eileiter_monoton { muster with bisher := [eileiter] } .offen .nein (Or.inl rfl)

/-- `hoechstens_vier_ohne_schwangerschaft`: drei erfolglose Fondsversuche, regelgerecht. -/
example : anzahlFonds [erfolglos, erfolglos, erfolglos] ≤ 4 :=
  hoechstens_vier_ohne_schwangerschaft _
    (by simp [Regelgerecht, versuchGedeckt, verbraucht, erfolglos, eroeffnetNeu]) (by decide)

/-- `anteile_summe` und `anteil_genau`: Kosten 3 456,70 € (durch zehn Cent teilbar). -/
example : fondsanteil 345670 + eigenanteil 345670 = 345670 ∧ fondsanteil 345670 * 10 = 7 * 345670 :=
  ⟨(anteile_summe 345670).1, anteil_genau 345670 (by decide)⟩

/-- `ohne_genannte_sterilitaet_nie`: der Musterantrag mit einer nicht genannten Ursache. -/
example : pruefen { muster with sterilitaet := [.andere, .andere] } = .keinAnspruch .keineGenannteSterilitaet :=
  ohne_genannte_sterilitaet_nie _ (by decide) rfl

/-- `anspruch_voraussetzungen` und `geltend_strenger` am Musterantrag. -/
example : muster.leistungFrau = true ∧ leistungszustaendigFassung2003 muster = true :=
  ⟨(anspruch_voraussetzungen muster (by decide)).1, geltend_strenger muster rfl⟩

end AustrianLawLean.IVFFondsG.Anspruch
