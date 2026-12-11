import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MeldeG.Meldepflicht

/-!
# Familienzeitbonus: Anspruch, Familienzeit, Rahmenzeitraum und Antragsfrist (§§ 1 bis 3 FamZeitbG)

Familienzeitbonusgesetz (FamZeitbG), Gesetzesnummer 20009586. Fassung: RIS, geltende Fassung am
11. Dezember 2026, CC BY 4.0. § 1 (`NOR40184770`, ab 1. 3. 2017), § 2 (`NOR40255878`, ab 1. 11. 2023),
§ 3 (`NOR40269660`, ab 1. 7. 2025), § 12 (`NOR40279694`, ab 30. 7. 2026).

Zitate:
* **§ 1 FamZeitbG:** „Als Leistung wird nach Maßgabe dieses Bundesgesetzes ein Bonus für Väter während der
  Familienzeit gewährt.“
* **§ 2 Abs 1 FamZeitbG:** „Anspruch auf den Familienzeitbonus hat ein Vater (Adoptivvater, Dauerpflegevater)
  für sein Kind (Adoptivkind, Dauerpflegekind), sofern 1. für dieses Kind Anspruch auf Familienbeihilfe nach
  dem Familienlastenausgleichsgesetz 1967 (FLAG 1967), BGBl. Nr. 376, besteht und Familienbeihilfe für dieses
  Kind tatsächlich bezogen wird, 2. er, das Kind und der andere Elternteil den Mittelpunkt der
  Lebensinteressen im Bundesgebiet haben, 3. er sich im gesamten Anspruchszeitraum in Familienzeit (Abs. 4)
  befindet, 4. er, das Kind und der andere Elternteil im gemeinsamen Haushalt leben (Abs. 3), 5. er in den
  letzten 182 Tagen unmittelbar vor Bezugsbeginn durchgehend eine in Österreich kranken- und
  pensionsversicherungspflichtige Erwerbstätigkeit tatsächlich ausgeübt sowie in diesem Zeitraum keine
  Leistungen aus der Arbeitslosenversicherung erhalten hat, wobei sich Unterbrechungen von insgesamt nicht
  mehr als 14 Tagen nicht anspruchsschädigend auswirken, 6. er, das Kind und der andere Elternteil sich nach
  §§ 8 und 9 des Niederlassungs- und Aufenthaltsgesetzes (NAG), […] rechtmäßig in Österreich aufhalten, es sei
  denn, es handelt sich um österreichische Staatsbürger oder Personen, denen Asyl nach dem AsylG 2005 gewährt
  wurde, […]“
* **§ 2 Abs 2 FamZeitbG:** „Der Familienzeitbonus kann pro Geburt nur einmal bezogen werden. Ein gleichzeitiger
  Bezug von Familienzeitbonus und Kinderbetreuungsgeld durch dieselbe Person ist ausgeschlossen.“
* **§ 2 Abs 3 FamZeitbG:** „Ein gemeinsamer Haushalt im Sinne dieses Gesetzes liegt nur dann vor, wenn der
  Vater, das Kind und der andere Elternteil in einer dauerhaften Wohn- und Wirtschaftsgemeinschaft an
  derselben Wohnadresse leben und alle drei an dieser Adresse auch hauptwohnsitzlich gemeldet sind. Eine
  höchstens bis zu zehn Tagen verspätet erfolgte Hauptwohnsitzmeldung des Kindes an dieser Wohnadresse schadet
  nicht.“
* **§ 2 Abs 3a FamZeitbG:** „Bei einem medizinisch indizierten Krankenhausaufenthalt des Kindes wird bei
  persönlicher Pflege und Betreuung des Kindes durch den Vater und den anderen Elternteil im Mindestausmaß von
  jeweils durchschnittlich zwei Stunden täglich ausnahmsweise der gemeinsame Haushalt im Sinne des Abs. 3
  angenommen. Ein solcher Krankenhausaufenthalt des Kindes steht dem Vorliegen einer Familienzeit nach Abs. 4
  nicht entgegen.“
* **§ 2 Abs 3b FamZeitbG:** „Bei einem medizinisch indizierten Krankenhausaufenthalt des anderen Elternteils
  wird bei persönlicher Pflege und Betreuung des anderen Elternteils durch den Vater im Beisein des Kindes im
  Mindestausmaß von durchschnittlich zwei Stunden täglich ausnahmsweise der gemeinsame Haushalt im Sinne des
  Abs. 3 angenommen. […]“
* **§ 2 Abs 4 FamZeitbG:** „Als Familienzeit im Sinne dieses Gesetzes versteht man den Zeitraum zwischen 28 und
  31 Tagen (§ 3 Abs. 2), in dem sich ein Vater aufgrund der kürzlich erfolgten Geburt seines Kindes
  ausschließlich seiner Familie widmet und dazu die Erwerbstätigkeit (Abs. 1 Z 5) unterbricht, keine andere
  Erwerbstätigkeit ausübt, keine Leistungen aus der Arbeitslosenversicherung sowie keine Entgeltfortzahlung
  aufgrund von oder Leistungen bei Krankheit erhält.“
* **§ 3 Abs 2 FamZeitbG:** „Der Familienzeitbonus gebührt ausschließlich für eine ununterbrochene Dauer von 28,
  29, 30 oder 31 aufeinanderfolgenden Kalendertagen innerhalb eines Zeitraumes von 91 Tagen ab dem Tag der
  Geburt des Kindes.“
* **§ 3 Abs 3 FamZeitbG:** „Der Familienzeitbonus gebührt auf Antrag, frühestens ab dem Tag der Geburt des
  Kindes, […] Der Antrag muss, bei sonstigem Anspruchsverlust, spätestens binnen 121 Tagen ab dem Tag der
  Geburt des Kindes gestellt werden. Bei der Antragstellung ist die Anspruchsdauer festzulegen, diese kann
  ausschließlich 28, 29, 30 oder 31 Kalendertage betragen und kann binnen 182 Tagen ab der Geburt einmalig
  geändert werden.“
* **§ 12 Abs 7 FamZeitbG:** „§ 2 Abs. 3a und 3b, § 3 Abs. 3 sowie § 12 Abs. 5 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 115/2023 treten mit 1. November 2023 in Kraft und sind auf Geburten nach dem 31. Oktober 2023
  anzuwenden.“

## Zählung der Tage

Das Modell gibt jeden Tag als Abstand zum Tag der Geburt an: Tag 0 ist der Tag der Geburt, Tag 1 der Tag danach.

* **Die Antragsfrist** („spätestens binnen 121 Tagen ab dem Tag der Geburt“) ist nach dem OGH eine
  materiell-rechtliche Frist (RS0132835), also eine durch Gesetz bestimmte Frist im Sinn des § 902 Abs 1 ABGB
  (`NOR12018626`): „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu
  berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis
  fällt, von dem der Fristenlauf beginnt.“ Der Tag der Geburt zählt danach nicht mit, der letzte Tag ist Tag 121
  (`antragRechtzeitig`). Ebenso die Materialien zur ursprünglichen Frist von 91 Tagen, wie sie OGH 10 ObS 125/19h
  (13. 9. 2019, ECLI:AT:OGH0002:2019:0100OBS00125.19.0913.000) wiedergibt: Der Antrag muss „am 91. Tag nach der
  Geburt beim Krankenversicherungsträger einlangen“ (ErläutRV 1110 BlgNR 25. GP 3). Das Berufungsgericht hatte
  dort (Geburt am 10. 10. 2018) gerechnet, die Frist wäre selbst „unter Außerachtlassung des Tages der Geburt der
  Tochter“ am 9. 1. 2019 abgelaufen, das ist Tag 91; eine Aussage der Vorinstanz, die der OGH nicht zu prüfen hatte.
  Die Zählung ist deshalb eine **Anwendung** des § 902 Abs 1 ABGB auf die geltende Frist von 121 Tagen, keine
  entschiedene Frage. Eine Entscheidung, die über
  den letzten Tag entscheidet, ist nicht bekannt: Die Suche nach Rechtssätzen („Familienzeitbonus Tag der
  Geburt“, „Familienzeitbonus 91 Tagen“, „Familienzeitbonus 121 Tagen“, „91-Tage-Frist“) ergab nichts, und in den
  gelesenen Entscheidungstexten (die hier zitierten und die zehn OGH-Entscheidungen seit 8. 10. 2024 unter den
  66 Treffern der Volltextsuche „Familienzeitbonus“) kommt es auf den letzten Tag nicht an; in 10 ObS 125/19h war der Antrag nach jeder
  Zählung verspätet. Zum Vergleich rechnet `antragRechtzeitigMitGeburtstag` mit dem Tag der Geburt als erstem
  Tag; `antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121` zeigt, dass sich die beiden nur am Tag 121
  unterscheiden.
* **Die Frist für die Änderung der Dauer** („binnen 182 Tagen ab der Geburt“) zählt das Modell ebenso nach § 902
  Abs 1 ABGB (letzter Tag: Tag 182; **Anwendung**, keine Entscheidung dazu gelesen).
* **Der Rahmen von 91 Tagen** („innerhalb eines Zeitraumes von 91 Tagen ab dem Tag der Geburt“) ist der Zeitraum,
  in dem der Bonus gebührt, und der Bonus gebührt „frühestens ab dem Tag der Geburt“ (§ 3 Abs 3 Satz 1); dieser Tag
  liegt also im Zeitraum. Das Modell liest den Zeitraum als die Tage 0 bis 90 (der Tag der Geburt ist der erste von
  91 Tagen; **Lesart**). Das ist die strengere der beiden Zählungen, während das Modell bei der Antragsfrist die
  günstigere nimmt; der OGH nennt den Rahmen selbst „91-Tage-Frist“ (10 ObS 118/25p Rz 1), und wer § 902 Abs 1 ABGB
  auch hier anwendet, kommt auf Tag 91 als letzten Tag. So rechnete auch der Kläger in OGH
  10 ObS 118/25p (9. 12. 2025, ECLI:AT:OGH0002:2025:010OBS00118.25P.1209.000, Rz 1 und 3): Geburt am 2. 4. 2024,
  begehrt war der Bonus bis 1. 7. 2024, „somit insoweit, als der bei Antragstellung gewählte Zeitraum innerhalb
  des Rahmenzeitraums von 91 Tagen ab der Geburt des Kindes liegt“; der 1. 7. 2024 ist Tag 90. Der OGH hat diese
  Zählung nicht geprüft. Die andere Zählung (Tage 0 bis 91, `imRahmenOhneGeburtstag`) weicht nur an einem Tag ab
  (`rahmen_lesarten_unterscheiden_sich_nur_an_einem_tag`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamZeitbG §2"` und `"FamZeitbG §3"` bei der Justiz (21 und 1 Treffer, alle
Rechtssätze gelesen). Verwendet:

* **RS0132835** (OGH 10 ObS 125/19h, ECLI:AT:OGH0002:2019:RS0132835): „Bei der Frist des § 3 Abs 3 Satz 2
  FamZeitbG handelt es sich um eine materiell-rechtliche Frist, sodass es zu ihrer Wahrung auf das Einlangen
  des Antrags beim Krankenversicherungsträger ankommt.“ → `Antrag`, `postlauf_zaehlt_nicht`.
* **RS0132552** (OGH 10 ObS 10/19x, ECLI:AT:OGH0002:2019:RS0132552): „Der Anspruch eines unselbständig
  erwerbstätigen Vaters auf Familienzeitbonus geht nicht dadurch verloren, dass der mit dem Dienstgeber
  vereinbarte Zeitraum der Unterbrechung der Erwerbstätigkeit wenige Tage über den Bezugszeitraum des
  Familienzeitbonus hinausgeht.“ → `Familienzeit.ueberhangGering`, `geringer_ueberhang_schadet_nicht`.
* **RS0133930** (OGH 10 ObS 157/21t, ECLI:AT:OGH0002:2022:RS0133930): Der Anspruch geht nicht verloren, wenn der
  Vater „im unmittelbaren Anschluss an den Zeitraum des Bezugs des Familienzeitbonus […] eine Karenz nach dem
  VKG in Anspruch nimmt“; **RS0134454** (OGH 10 ObS 88/23y, ECLI:AT:OGH0002:2023:RS0134454): „Eine Fortsetzung
  der unselbständigen Erwerbstätigkeit mit einem neuen Dienstgeber im Anschluss an die beabsichtigte
  Anspruchsdauer steht dem Anspruch auf Familienzeitbonus nicht entgegen.“ → `Anschluss`,
  `anschluss_unerheblich` (ausgewiesen: das Modell nimmt den Anschluss gar nicht als Eingabe).
* **RS0129363** (OGH 10 ObS 5/14d, ECLI:AT:OGH0002:2014:RS0129363; im RIS auch unter FamZeitbG § 2 Abs 1 Z 5
  verschlagwortet, der Text spricht vom KBGG): „Das Nichtbestehen einer sozialversicherungspflichtigen
  Erwerbstätigkeit zu Beginn des sechsmonatigen Zeitraums stellt daher keine ‚Unterbrechung‘ im Sinne des
  Gesetzes dar“. **Anwendung** auf die 182 Tage des § 2 Abs 1 Z 5 → `Vorbeschaeftigung.beginntOhneErwerb`,
  `luecke_am_anfang_schadet`.
* **RS0133594** (OGH 10 ObS 16/21g, ECLI:AT:OGH0002:2021:RS0133594): „Der Bezug von Bildungsteilzeitgeld gemäß
  § 26a AlVG ist keine (anspruchsschädliche) Leistung aus der Arbeitslosenversicherung im Sinn des § 2 Abs 1
  Z 5 FamZeitbG.“ → `AlvLeistung.bildungsteilzeitgeld`.
* **RS0132533** (OGH 10 ObS 121/18v, ECLI:AT:OGH0002:2019:RS0132533): „Den Eltern steht daher ab dem der
  Unterkunftnahme folgenden Tag insgesamt eine Frist von 13 Tagen für die noch ausständige Anmeldung des Kindes
  am gemeinsamen Hauptwohnsitz zur Verfügung.“ → `meldungUnschaedlich`, `meldung_drei_plus_zehn`.
* **RS0132377** (OGH 10 ObS 109/18d, ECLI:AT:OGH0002:2018:RS0132377): „Während des Krankenhausaufenthalts von
  Mutter und Kind nach der Geburt hat der Vater wegen Fehlens eines gemeinsamen Haushalts mit dem Kind keinen
  Anspruch auf Familienzeitbonus.“ Der Rechtssatz stammt von vor Abs 3b (in Kraft für Geburten nach dem
  31. 10. 2023); das Modell wendet ihn nur an, wo die medizinische Indikation des Aufenthalts verneint ist, Abs 3b
  also nicht greifen kann (`Tageslage.mutterUndKindImKrankenhaus`; **Lesart**). Dass dann an diesen Tagen der
  Haushalt fehlt, legt auch 10 ObS 60/25h (Rz 17) zugrunde; dass deshalb der ganze Bonus entfällt, ist überholt
  (10 ObS 44/26g Rz 8: „anders noch RS0133088, RS0132377“).
* **RS0133896** (OGH 10 ObS 82/21p, ECLI:AT:OGH0002:2022:RS0133896): „§ 2 Abs 3a FamZeitbG ist nur auf medizinisch
  indizierte Krankenhausaufenthalte des Kindes anzuwenden. Wurde das gesunde Kind gemeinsam mit dem erkrankten
  Elternteil aufgenommen, ist das Vorliegen eines gemeinsamen Haushalts nach der generellen Regel des § 2 Abs 3
  FamZeitbG zu prüfen.“ → Abs 3a nur bei `Tageslage.kindImKrankenhaus`.
* **RS0133015** (OGH 10 ObS 147/19v, 10 ObS 82/21p, ECLI:AT:OGH0002:2020:RS0133015): „Im Fall eines
  unvorhersehbaren, medizinisch erforderlichen stationären Krankenhausaufenthalts des ‚anderen Elternteils‘
  während der Familienzeit des Vaters liegt weiterhin ein gemeinsamer Haushalt iSd § 2 Abs 1 Z 3, Abs 3
  FamZeitbG vor.“ Zur Rechtslage vor Abs 3b; ob er neben Abs 3b fortgilt, entscheidet das Modell nicht: Greift
  Abs 3b nicht und ist die Indikation nicht verneint, liefert `Tageslage.haushalt` `offen`.
* **RS0133955** (OGH 10 ObS 161/21f, ECLI:AT:OGH0002:2022:RS0133955): „Unterbricht der Vater für den gesamten
  beantragten Anspruchszeitraum, der zwischen 28 und 31 Tagen umfassen muss, seine Erwerbstätigkeit, um sich
  aus Anlass der Geburt eines Kindes seiner Familie zu widmen (Familienzeit), und fehlt es während des
  Antragszeitraums nur an einzelnen Tagen an der Erfüllung einer der sonstigen Anspruchsvoraussetzungen des § 2
  FamZeitbG, so besteht (nur) für die Tage, an denen alle Anspruchsvoraussetzungen erfüllt sind, ein
  anteiliger Anspruch auf Familienzeitbonus.“ Beisatz T3 (10 ObS 118/25p, wie T3 auch 10 ObS 44/26g): „Die
  Aliquotierung setzt voraus, dass sich die Familienzeit aufgrund eines nachträglichen Ereignisses ungeplant
  verkürzte.“ OGH 10 ObS 60/25h (18. 11. 2025, ECLI:AT:OGH0002:2025:010OBS00060.25H.1118.000, Rz 13) nennt den
  anteiligen Anspruch „nach mittlerweile gefestigter Rechtsprechung“ und fügt hinzu (Rz 15): „Wesentlich ist
  jedoch, dass zum Zeitpunkt der Antragstellung eine Familienzeit und damit ein Bezugszeitraum von zumindest 28
  Tagen geplant war und nur aufgrund eines ungeplanten Ereignisses sich sodann dieser Zeitraum verkürzt.“ Dort
  kamen Mutter und Kind nach unstrittigem Vorbringen (Rz 4, 16) wegen eines Kaiserschnitts einen Tag später als
  geplant aus dem Krankenhaus; für die
  übrigen 27 von 28 Tagen gebührte der Bonus (Rz 17). OGH 10 ObS 118/25p (Rz 11) zählt als solche Ereignisse auf:
  „zB verspätete Hauptwohnsitzmeldung [10 ObS 161/21f; 10 ObS 65/25v] oder stationärer Aufenthalt des Kindes
  unmittelbar nach der Geburt [10 ObS 60/22d; 10 ObS 109/22k; 10 ObS 60/25h] bzw ein späterer
  Krankenhausaufenthalt des Kindes, der die Familienzeit unterbricht [10 ObS 130/24a]“. → `Fall.ungeplant`,
  `Ergebnis.anteilig`, `anteilig_nur_bei_ungeplantem_ereignis`, `anteilig_hoechstens_dauer`.
* **RS0133088** (OGH 10 ObS 113/19v, ECLI:AT:OGH0002:2020:RS0133088): „Wenn während des
  Krankenhausaufenthalts von Mutter und Kind kein Anspruch auf Familienzeitbonus besteht und die verbleibenden
  Tage, in der Familienzeit beansprucht wird, die vom Kläger gewählte Mindestbezugsdauer nicht erreichen,
  besteht kein Anspruch auf Familienzeitbonus.“ Überholt: Im RIS ist 10 ObS 161/21f bei diesem Rechtssatz als
  „Gegenteilig“ eingetragen (Beisatz T4, mit dem Wortlaut von RS0133955), und OGH 10 ObS 44/26g (30. 6. 2026,
  ECLI:AT:OGH0002:2026:010OBS00044.26G.0630.000, Rz 8) sagt: „Richtig ist, dass nach der nunmehrigen
  Rechtsprechung auch ein anteiliger Anspruch auf Familienzeitbonus bestehen kann (RS0133955; anders noch
  RS0133088, RS0132377). Dies setzt aber voraus, dass sich die Familienzeit aufgrund eines nachträglichen
  Ereignisses ungeplant verkürzte (RS0133955 [T3]).“ Das Modell wendet RS0133088 nicht an.
* **Kein anteiliger Bonus bei geplant kürzerem Zeitraum:** OGH 10 ObS 118/25p (Rz 12): Der Kläger wählte „schon
  im Zeitpunkt der Antragstellung einen Bezugszeitraum […], der den Vorgaben des § 3 Abs 2 FamZeitbG widerspricht“;
  die Ablehnung eines anteiligen Bonus für die Tage innerhalb der 91 Tage warf „wegen der klaren und eindeutigen
  Regelung des Gesetzes keine Rechtsfrage von erheblicher Bedeutung auf“ (Rz 13). In 10 ObS 44/26g fehlte die
  Familienzeit an Tagen eines schon vor der Geburt beantragten Sonderurlaubs mit Bezügen; auch dort kein
  anteiliger Bonus (Rz 8). Dass ein von vornherein geplantes Fehlen des Haushalts an einzelnen Tagen ebenso den
  ganzen Bonus kostet, ist eine **Anwendung** dieser Entscheidungen (`Grund.haushaltGeplantLueckenhaft`).
* **RWE0000083** (LG Wels 18 Cgs 259/23h, ECLI:AT:LG00519:2024:RWE0000083, Rechtssatz eines Landesgerichts, nicht
  höchstgerichtlich): Die „unverschuldete Nichteinhaltung der in § 2 Abs 3a FamZeitbG genannten
  Mindestbetreuungszeit“ führt „zu keinem gänzlichen Entfall des Familienzeitbonus sondern zu dessen
  Aliquotierung“. Das Modell übernimmt das nicht eigens: Ein Tag mit verfehltem Schnitt ist ein Tag ohne Haushalt,
  und `pruefen` behandelt ihn wie jeden anderen (anteilig, wenn das Fehlen auf einem ungeplanten Ereignis
  beruht).

## Spannungen

### Anteiliger Bonus trotz „ausschließlich“ 28 bis 31 Tagen
**Art:** Höchstgericht

**Wortlaut:** § 3 Abs 2 FamZeitbG „Der Familienzeitbonus gebührt ausschließlich für eine ununterbrochene Dauer
von 28, 29, 30 oder 31 aufeinanderfolgenden Kalendertagen innerhalb eines Zeitraumes von 91 Tagen ab dem Tag der
Geburt des Kindes.“ (`NOR40269660`)

**Rechtsprechung:** OGH 10 ObS 161/21f, RS0133955 (ECLI:AT:OGH0002:2022:RS0133955): „so besteht (nur) für die
Tage, an denen alle Anspruchsvoraussetzungen erfüllt sind, ein anteiliger Anspruch auf Familienzeitbonus.“ OGH
10 ObS 60/25h (ECLI:AT:OGH0002:2025:010OBS00060.25H.1118.000, Rz 15): „Wesentlich ist jedoch, dass zum Zeitpunkt
der Antragstellung eine Familienzeit und damit ein Bezugszeitraum von zumindest 28 Tagen geplant war und nur
aufgrund eines ungeplanten Ereignisses sich sodann dieser Zeitraum verkürzt.“ Die ältere Linie (RS0133088, kein
Anspruch) ist nach OGH 10 ObS 44/26g (ECLI:AT:OGH0002:2026:010OBS00044.26G.0630.000, Rz 8) überholt: „anders noch
RS0133088, RS0132377“.

**Modell:** Nach dem Wortlaut gebührt der Bonus nur für die gewählte Dauer als ununterbrochene Reihe
aufeinanderfolgender Tage, also nur, wenn an jedem Tag der gewählten Dauer alle Voraussetzungen bestehen
(`nachWortlaut`, **Lesart**; die einmalige Änderung der Dauer nach § 3 Abs 3 ist dabei nicht berücksichtigt), nach
RS0133955 für die Tage mit allen Voraussetzungen (`nachRS0133955`). `wortlaut_und_rs0133955_verschieden` zeigt es an
27 von 31 Tagen (0 gegen 27 Tage) und an 30 von 31 Tagen mit einer Lücke in der Mitte (0 gegen 30 Tage).
`pruefen` folgt der Rechtsprechung mit ihrer Schranke: Fehlt der Haushalt an einem Teil der Tage, gebührt der
Bonus anteilig, wenn das auf einem nachträglichen, ungeplanten Ereignis beruht (`Fall.ungeplant` ist `ja`), sonst
nicht (`nein`; **Anwendung** von 10 ObS 118/25p und 10 ObS 44/26g auf den Haushalt); ob das Ereignis ungeplant war,
ist eine Wertung, und bleibt sie offen, liefert `pruefen` `anteiligOderKeiner`
(`anteilig_nur_bei_ungeplantem_ereignis`, `anteilig_ungeplant_beispiele`). Die beiden Entscheidungen, aus denen das
Modell das `nein` ableitet, betrafen keinen geplant lückenhaften Haushalt (10 ObS 118/25p: ein Zeitraum über die
91 Tage hinaus; 10 ObS 44/26g: bezahlter Sonderurlaub, also die Familienzeit). 10 ObS 60/25h (Rz 15) verlangt, dass
bei der Antragstellung „ein Bezugszeitraum von zumindest 28 Tagen geplant war“; ob das genügt, wenn von 31
gewählten Tagen drei geplant ohne Haushalt sind und 28 bleiben, entscheidet keine gelesene Entscheidung.

### Haushalt im Krankenhaus: Abs 3b neben den älteren Rechtssätzen
**Art:** Novelle

**Wortlaut:** § 2 Abs 3b FamZeitbG „Bei einem medizinisch indizierten Krankenhausaufenthalt des anderen
Elternteils wird bei persönlicher Pflege und Betreuung des anderen Elternteils durch den Vater im Beisein des Kindes
im Mindestausmaß von durchschnittlich zwei Stunden täglich ausnahmsweise der gemeinsame Haushalt im Sinne des
Abs. 3 angenommen.“ (`NOR40255878`; nach § 12 Abs 7 für Geburten nach dem 31. Oktober 2023)

**Rechtsprechung:** OGH 10 ObS 109/18d, RS0132377 (ECLI:AT:OGH0002:2018:RS0132377): „Während des
Krankenhausaufenthalts von Mutter und Kind nach der Geburt hat der Vater wegen Fehlens eines gemeinsamen Haushalts
mit dem Kind keinen Anspruch auf Familienzeitbonus.“ OGH 10 ObS 82/21p, RS0133896
(ECLI:AT:OGH0002:2022:RS0133896): „Wurde das gesunde Kind gemeinsam mit dem erkrankten Elternteil aufgenommen, ist
das Vorliegen eines gemeinsamen Haushalts nach der generellen Regel des § 2 Abs 3 FamZeitbG zu prüfen.“ Beide
ergingen vor Abs 3b.

**Modell:** Für Geburten nach dem 31. 10. 2023 wendet das Modell Abs 3b auch an, wenn das gesunde Kind mit der
Mutter aufgenommen ist (**Lesart** des Wortlauts „im Beisein des Kindes“; keine Entscheidung dazu bekannt: Von den
OGH-Entscheidungen der Volltextsuche „Familienzeitbonus“ seit Juni 2024 sind alle außer 10 ObS 82/23s und
10 ObS 13/24w gelesen, keine wendet Abs 3b an; in 10 ObS 60/25h, Geburt am 19. 4. 2024 per Kaiserschnitt, war
der Bonus nur für die Tage nach dem Krankenhaus begehrt), und
RS0132377 nur, wo die Indikation des Aufenthalts verneint ist (`Tageslage.haushalt`, Fall
`mutterUndKindImKrankenhaus`; `frage_krankenhaus_nach_geburt` zeigt die drei Ausgänge `ja`, `nein`, `offen`).

## Befunde

* **Fehlen einzelne Haushaltstage, hängt alles daran, ob das geplant war**
  (`anteilig_nur_bei_ungeplantem_ereignis` für jeden Fall, `anteilig_ungeplant_beispiele`, `anteilig_hoechstens_dauer`): Fehlt bei sonst erfüllten
  Voraussetzungen an einem Tag der gemeinsame Haushalt, gebühren die übrigen Tage, wenn ein nachträgliches,
  ungeplantes Ereignis den Tag gekostet hat (RS0133955 mit Beisatz T3, 10 ObS 60/25h); stand das schon bei der
  Antragstellung fest, gebührt nichts (Anwendung von 10 ObS 118/25p und 10 ObS 44/26g). Die Zahl der anteiligen
  Tage ist immer kleiner als die gewählte Dauer, für jeden Fall; ein voller Anspruch umfasst immer genau die gewählte
  Dauer, etwa wenn an allen 31 Tagen alle Voraussetzungen erfüllt sind (`beispiel_voll`).
* **„durchschnittlich zwei Stunden täglich“ heißt im Schnitt** (`durchschnitt_gleicht_aus`): Ein Besuch von
  einer Stunde an einem Tag und drei Stunden am nächsten reicht nach Abs 3a, obwohl der erste Tag allein die zwei
  Stunden nicht erreicht. Dass der Schnitt über den ganzen Aufenthalt gebildet wird, ist eine **Lesart** (das
  Gesetz nennt den Zeitraum des Durchschnitts nicht). Die Grenze liegt bei 120 Minuten je Tag im Schnitt
  (`krankenhaus_grenze`).
* **Die Kindesmeldung hat 13 Tage Luft, drei aus dem Meldegesetz und zehn aus dem FamZeitbG**
  (`meldung_drei_plus_zehn`, ausgewiesen; `meldung_grenze`): Jede nach § 3 Abs 1 MeldeG rechtzeitige Anmeldung ist
  auch hier unschädlich (`meldeg_rechtzeitig_unschaedlich`), aber nicht umgekehrt
  (`meldeg_verspaetet_aber_unschaedlich`).
* **Der späteste Beginn hängt an der Dauer** (`spaetester_beginn`, ausgewiesen): Wer 28 Tage nimmt, muss
  spätestens am Tag 63 nach der Geburt beginnen, wer 31 Tage nimmt, am Tag 60 (Lesart der Zählung oben).
* **Die Post zählt nicht** (`postlauf_zaehlt_nicht`): Ein am letzten Tag aufgegebener Antrag, der zwei Tage
  später einlangt, ist verspätet (RS0132835), anders als bei verfahrensrechtlichen Fristen nach § 33 Abs 3 AVG.
  Letzter Tag ist im Modell Tag 121 nach der Geburt (`antragsfrist_grenze`; Anwendung des § 902 Abs 1 ABGB und
  der Materialien zur früheren Frist von 91 Tagen, keine Entscheidung zu diesem Tag).
* **Höchstens 14 Tage Lücke vor dem Bezug** (`vorbeschaeftigung_grenze`): 14 Tage ohne Erwerbstätigkeit in den
  182 Tagen schaden nicht, 15 schon; eine Lücke am Anfang schadet immer (`luecke_am_anfang_schadet`, ausgewiesen;
  **Anwendung** von RS0129363, der vom KBGG spricht).

## Nicht modelliert

* Adoptiv- und Dauerpflegekinder (Dauerpflege nach § 2 Abs 6, frühester Beginn ab der Übernahme in Pflege nach
  § 3 Abs 3 Satz 1), § 2 Abs 5 (Frau als Elternteil nach
  § 144 ABGB gilt als Vater; Vorrecht bei Zweifeln) und § 2 Abs 7 (Karenz nach dem VKG als gleichgestellte Zeit):
  Das Modell behandelt nur den leiblichen Vater mit Erwerbstätigkeit in den 182 Tagen.
* Geburten vor dem 1. November 2023 (Abs 3a und 3b in der älteren Fassung, RS0132950 zu Geburten vor 2019):
  `pruefen` liefert für sie `nichtModelliert`.
* Das tageweise Fehlen anderer Voraussetzungen als des Haushalts (etwa Familienbeihilfe erst ab dem zweiten Tag):
  RS0133955 spricht von „einer der sonstigen Anspruchsvoraussetzungen“, das Modell prüft Z 1, Z 2, Z 5, Z 6 und
  § 2 Abs 2 nur für den ganzen Bezug (`hindernis`). Für Leistungen aus der Arbeitslosenversicherung (Z 5) ist das
  entschieden: RS0133955 Beisatz T4 (OGH 10 ObS 51/26m, 25. 8. 2026, ECLI:AT:OGH0002:2026:010OBS00051.26M.0825.000,
  Rz 9): „Die negative Anspruchsvoraussetzung des Bezugs einer Leistung aus der Arbeitslosenversicherung schließt
  eine Aliquotierung aus.“ Für Z 1, Z 2, Z 6 und § 2 Abs 2 ist es eine **Lesart**.
  Auch die Familienzeit (Z 3) prüft das Modell nur für den ganzen Bezug: `Familienzeit` beschreibt die mit dem
  Dienstgeber vereinbarte, also geplante Unterbrechung, und ist sie kürzer als der Bezug, liefert `pruefen`
  `keinAnspruch .keineFamilienzeit` (wie 10 ObS 44/26g für Tage eines im Voraus beantragten Sonderurlaubs mit
  Bezügen). Der OGH gab aber einen anteiligen Bonus, als ein akuter Krankenhausaufenthalt des Vaters die
  Familienzeit für sechs Tage unterbrach (OGH 10 ObS 130/24a, 14. 1. 2025,
  ECLI:AT:OGH0002:2025:010OBS00130.24A.0114.000, Rz 2 und 3). Für einen solchen ungeplanten Verlauf hat
  `Familienzeit` keine Eingabe.
* `Fall.ungeplant` ist eine einzige Wertung für alle Tage ohne Haushalt; fehlen einige Tage geplant und andere
  ungeplant (etwa ein vorhersehbarer Krankenhausaufenthalt, der sich um einen Tag verlängert, wie in
  10 ObS 60/25h), kann das Modell das nicht ausdrücken.
* **Der Offen-Ausgang von `pruefen` ist nicht exakt, und `Ergebnis` hat keine Schnittstelle** (Befund der
  Prüfung des PR, Issue-Kandidat): `hindernis` wertet die offenen Wertungen (`mittelpunkt`, `Vorbeschaeftigung.erfuellt`,
  `Familienzeit.pruefen`) aus, bevor `pruefen` die Tage mit Haushalt zählt. Steht an allen Tagen fest, dass kein Haushalt
  besteht (`Tageslage.keinHaushalt`), und ist zugleich `mittelpunkt` offen, liefert `pruefen` `offen`, obwohl bei jeder
  Entscheidung der Wertung kein Anspruch besteht (`keinTagMitHaushalt` oder `keinMittelpunkt`); ebenso bei
  `AlvLeistung.andere` und bei einer offenen Familienzeit. Dasselbe gilt für einen festen Tag ohne Haushalt, `ungeplant`
  gleich `nein` und einen weiteren Tag mit offener Wertung (jede Entscheidung gibt `keinAnspruch`). `Ergebnis` hat keine
  Instanz `Verfeinerbar` und keinen Satz `Monoton` aus `Grundlagen.WertungSchnittstelle` (AGENTS.md 3.2).
* Die Tatbestände „Mittelpunkt der Lebensinteressen“ (Z 2) und „rechtmäßiger Aufenthalt“ (Z 6) im Einzelnen; Z 2
  ist eine Wertung (`Wertung`), Z 6 eine festgestellte Tatsache; § 2 Abs 1 letzter Satz (Verweis auf § 2 Abs 1
  letzter Absatz KBGG).
* Die „dauerhaften Wohn- und Wirtschaftsgemeinschaft“ (RS0133073: tatsächlich aufgenommen und auf Dauer gewollt) und
  die Hauptwohnsitzmeldung von Vater und anderem Elternteil: Das Modell nimmt den Haushalt je Tag als Eingabe
  (`Tageslage`) und prüft selbst nur die Krankenhausfälle. Die Frist für die Meldung des Kindes rechnet
  `meldungUnschaedlich` gesondert; `pruefen` verwendet sie nicht (wer den Haushalt an einem Tag eingibt, hat die
  Meldung schon gewertet).
* Ob die Tage mit Haushalt aufeinanderfolgen: `pruefen` zählt nur die Tage (`tageMitHaushalt`); eine Lücke in der
  Mitte wirkt wie eine am Anfang (zum Wortlaut siehe `nachWortlaut`). Was ein nachträgliches, ungeplantes
  Ereignis ist, entscheidet das Modell nicht (`Fall.ungeplant`).
* Ob ein Überhang der Unterbrechung schadet, der nicht mehr „wenige Tage“ ist oder vor dem Bezug liegt: RS0132552
  entscheidet nur wenige Tage über das Ende des Bezugs hinaus; das Modell liefert sonst `offen` (ein Überhang vor
  dem Bezug fällt zudem in die 182 Tage des § 2 Abs 1 Z 5, die Verbindung zu `Vorbeschaeftigung` ist nicht
  modelliert).
* Leistungen aus der Arbeitslosenversicherung außer Arbeitslosengeld und Bildungsteilzeitgeld, etwa das
  Weiterbildungszeitgeld (`AlvLeistung.andere` liefert `offen`).
* Die Änderung der Anspruchsdauer (§ 3 Abs 3 letzter Satz) nur als Frist (`aenderungRechtzeitig`); ihr Verhältnis
  zu schon ausgezahlten Beträgen nicht.
* § 4 (Zuständigkeit, Teilversicherung in der Krankenversicherung), § 5 (Antragsformular, Bestätigung des
  Einlangens, Mitteilung, Bescheid), § 8 (sinngemäß anzuwendende Bestimmungen des KBGG), § 9 (Datenverarbeitung),
  § 10 (Verweise in der jeweils geltenden Fassung), § 11 (Vollziehung), § 12 Abs 2 bis 6 (Inkrafttreten
  einzelner Bestimmungen vor dem 1. 11. 2023); §§ 3, 6, 7 und 12 Abs 8 bis 11 zur Höhe in
  `FamZeitbG/Hoehe.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FamZeitbG.Anspruch

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 3 Abs 2 und 3: Dauer, Rahmenzeitraum, Antragsfrist -/

/-- § 3 Abs 2 und Abs 3 Satz 3 FamZeitbG: Die Anspruchsdauer beträgt „ausschließlich 28, 29, 30 oder 31
    Kalendertage“. -/
def dauerZulaessig (dauer : Nat) : Bool := 28 ≤ dauer && dauer ≤ 31

/-- § 3 Abs 2 FamZeitbG, Lesart der Zählung (Dateikopf): Ein Bezug ab Tag `beginn` (Tage nach der Geburt,
    Tag 0 = Tag der Geburt) über `dauer` Tage endet am Tag `beginn + dauer - 1` und liegt im Zeitraum der 91 Tage
    (Tage 0 bis 90), wenn `beginn + dauer ≤ 91`. -/
def imRahmen (beginn dauer : Nat) : Bool := beginn + dauer ≤ 91

/-- § 3 Abs 3 Satz 2 FamZeitbG mit § 902 Abs 1 ABGB (Dateikopf, „Zählung der Tage“): Der Antrag, der am Tag
    `einlangen` (Tage nach der Geburt) beim Krankenversicherungsträger einlangt, ist rechtzeitig, wenn er
    spätestens am Tag 121 einlangt; der Tag der Geburt zählt nicht mit (ebenso die Materialien: „am 91. Tag nach
    der Geburt“ für die ursprüngliche Frist von 91 Tagen). -/
def antragRechtzeitig (einlangen : Nat) : Bool := einlangen ≤ 121

/-- Die andere denkbare Zählung (der Tag der Geburt als erster der 121 Tage, letzter Tag Tag 120), nur zum
    Vergleich. -/
def antragRechtzeitigMitGeburtstag (einlangen : Nat) : Bool := einlangen ≤ 120

/-- § 3 Abs 3 Satz 3 FamZeitbG: Die Anspruchsdauer „kann binnen 182 Tagen ab der Geburt einmalig geändert
    werden“; Tag der Änderung `tag` (Tage nach der Geburt; gezählt nach § 902 Abs 1 ABGB, der Tag der Geburt
    zählt nicht mit, letzter Tag Tag 182, **Anwendung**), `schonGeaendert` sagt, ob die Dauer schon einmal
    geändert wurde, `neueDauer` ist die neue Dauer. -/
def aenderungRechtzeitig (tag : Nat) (schonGeaendert : Bool) (neueDauer : Nat) : Bool :=
  tag ≤ 182 && !schonGeaendert && dauerZulaessig neueDauer

/-- Ein Antrag nach RS0132835: Für die Frist zählt das Einlangen beim Krankenversicherungsträger, nicht die
    Aufgabe zur Post. Beide Tage nach der Geburt gezählt. -/
structure Antrag where
  /-- Tag der Aufgabe zur Post (oder des Absendens). -/
  aufgabe : Nat
  /-- Tag des Einlangens beim Krankenversicherungsträger. -/
  einlangen : Nat
  deriving DecidableEq, Repr

/-- § 3 Abs 3 Satz 2 FamZeitbG mit RS0132835: rechtzeitig nach dem Tag des Einlangens. -/
def Antrag.rechtzeitig (a : Antrag) : Bool := antragRechtzeitig a.einlangen

/-- § 3 Abs 2: Die Dauer 28 bis 31 Tage ist beidseitig begrenzt: 27 und 32 sind nicht zulässig. -/
theorem dauer_grenzen :
    dauerZulaessig 27 = false ∧ dauerZulaessig 28 = true ∧
    dauerZulaessig 31 = true ∧ dauerZulaessig 32 = false := by decide

/-- Befund (Lesart der Zählung; ausgewiesen: Umformung der Definition `imRahmen`): Der späteste Beginn ist Tag
    `91 - dauer`; für 28 Tage Tag 63, für 31 Tage Tag 60. Für jede Dauer bis 91 und jeden Beginn gilt: im Rahmen
    genau dann, wenn der Beginn höchstens `91 - dauer` ist. -/
theorem spaetester_beginn (beginn dauer : Nat) (h : dauer ≤ 91) :
    imRahmen beginn dauer = true ↔ beginn ≤ 91 - dauer := by
  unfold imRahmen
  simp only [decide_eq_true_eq]
  omega

/-- Grenzen des Rahmens: 28 Tage ab Tag 63 passen, ab Tag 64 nicht; 31 Tage ab Tag 60 passen, ab Tag 61 nicht. -/
theorem rahmen_grenzen :
    imRahmen 63 28 = true ∧ imRahmen 64 28 = false ∧
    imRahmen 60 31 = true ∧ imRahmen 61 31 = false := by decide

/-- Der Rahmen nach der anderen Zählung (der Tag der Geburt zählt nicht mit, Tage 1 bis 91), nur zum
    Vergleich. -/
def imRahmenOhneGeburtstag (beginn dauer : Nat) : Bool := beginn + dauer ≤ 92

/-- Die beiden Zählungen des Rahmens unterscheiden sich nur, wenn der letzte Bezugstag genau Tag 91 ist (für
    jeden Beginn und jede Dauer); für 31 Tage ab Tag 61 etwa. -/
theorem rahmen_lesarten_unterscheiden_sich_nur_an_einem_tag (beginn dauer : Nat) :
    imRahmen beginn dauer ≠ imRahmenOhneGeburtstag beginn dauer ↔ beginn + dauer = 92 := by
  unfold imRahmen imRahmenOhneGeburtstag
  by_cases h1 : beginn + dauer ≤ 91 <;> by_cases h2 : beginn + dauer ≤ 92 <;> simp [h1, h2] <;> omega

/-- Antragsfrist (§ 902 Abs 1 ABGB): am Tag 121 nach der Geburt rechtzeitig, am Tag 122 nicht mehr. -/
theorem antragsfrist_grenze : antragRechtzeitig 121 = true ∧ antragRechtzeitig 122 = false := by decide

/-- Die beiden Zählungen der Antragsfrist unterscheiden sich an genau einem Tag, dem Tag 121. -/
theorem antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121 (t : Nat) :
    antragRechtzeitig t ≠ antragRechtzeitigMitGeburtstag t ↔ t = 121 := by
  unfold antragRechtzeitig antragRechtzeitigMitGeburtstag
  by_cases h1 : t ≤ 120 <;> by_cases h2 : t ≤ 121 <;> simp [h1, h2] <;> omega

/-- Befund (RS0132835): Die Aufgabe zur Post spielt keine Rolle. Ein am Tag 121 aufgegebener Antrag, der am
    Tag 123 einlangt, ist verspätet; ein am Tag 115 aufgegebener, am Tag 121 eingelangter ist rechtzeitig.
    Für jeden Antrag hängt die Rechtzeitigkeit nur am Einlangen (ausgewiesen: folgt aus der Definition). -/
theorem postlauf_zaehlt_nicht :
    (∀ a b : Antrag, a.einlangen = b.einlangen → a.rechtzeitig = b.rechtzeitig) ∧
    Antrag.rechtzeitig ⟨121, 123⟩ = false ∧ Antrag.rechtzeitig ⟨115, 121⟩ = true := by
  refine ⟨?_, by decide, by decide⟩
  intro a b h
  simp [Antrag.rechtzeitig, h]

/-- § 3 Abs 3 Satz 3 (mit § 902 Abs 1 ABGB, **Anwendung**): Die Änderung der Dauer ist am Tag 182 nach der Geburt noch möglich,
    am Tag 183 nicht mehr, und nur einmal. -/
theorem aenderung_grenzen :
    aenderungRechtzeitig 182 false 28 = true ∧ aenderungRechtzeitig 183 false 28 = false ∧
    aenderungRechtzeitig 100 true 28 = false ∧ aenderungRechtzeitig 100 false 32 = false := by decide

/-! ## § 2 Abs 1 Z 5: Erwerbstätigkeit in den 182 Tagen vor Bezugsbeginn -/

/-- Leistungen aus der Arbeitslosenversicherung in den 182 Tagen (§ 2 Abs 1 Z 5 FamZeitbG). -/
inductive AlvLeistung where
  /-- Keine Leistung. -/
  | keine
  /-- Bildungsteilzeitgeld nach § 26a AlVG: nicht anspruchsschädlich (RS0133594). -/
  | bildungsteilzeitgeld
  /-- Arbeitslosengeld (oder Notstandshilfe): Leistung aus der Arbeitslosenversicherung. -/
  | arbeitslosengeld
  /-- Eine andere Leistung nach dem AlVG (etwa Weiterbildungszeitgeld), deren Einordnung keine gelesene
      Quelle entscheidet. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Erwerbstätigkeit in den letzten 182 Tagen unmittelbar vor Bezugsbeginn (§ 2 Abs 1 Z 5 FamZeitbG). -/
structure Vorbeschaeftigung where
  /-- Zahl der Tage in den 182 Tagen ohne kranken- und pensionsversicherungspflichtige Erwerbstätigkeit
      (Unterbrechungen insgesamt). -/
  luecken : Nat
  /-- Der Zeitraum beginnt mit einem Tag ohne Erwerbstätigkeit; nach RS0129363 (Anwendung) ist das keine
      „Unterbrechung“. -/
  beginntOhneErwerb : Bool
  /-- Leistung aus der Arbeitslosenversicherung im Zeitraum. -/
  alv : AlvLeistung
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 5 FamZeitbG: durchgehend erwerbstätig, Unterbrechungen „von insgesamt nicht mehr als 14 Tagen“
    unschädlich, keine Leistungen aus der Arbeitslosenversicherung. Ergebnis als `Wertung`: `offen` nur bei
    einer Leistung `andere`, die sonst nichts entscheidet. -/
def Vorbeschaeftigung.erfuellt (v : Vorbeschaeftigung) : Wertung :=
  if v.beginntOhneErwerb || decide (14 < v.luecken) || v.alv == .arbeitslosengeld then .nein
  else if v.alv == .andere then .offen
  else .ja

/-- § 2 Abs 1 Z 5: 14 Tage Lücke schaden nicht, 15 schon. -/
theorem vorbeschaeftigung_grenze :
    Vorbeschaeftigung.erfuellt ⟨14, false, .keine⟩ = .ja ∧
    Vorbeschaeftigung.erfuellt ⟨15, false, .keine⟩ = .nein := by decide

/-- RS0129363 (Anwendung; ausgewiesen: erster Zweig von `Vorbeschaeftigung.erfuellt`): Eine Lücke am Anfang des
    Zeitraums schadet immer, auch wenn sie kurz ist. -/
theorem luecke_am_anfang_schadet (l : Nat) (a : AlvLeistung) :
    Vorbeschaeftigung.erfuellt ⟨l, true, a⟩ = .nein := by
  simp [Vorbeschaeftigung.erfuellt]

/-- RS0133594: Bildungsteilzeitgeld schadet nicht, Arbeitslosengeld schon; eine andere Leistung lässt das Modell
    offen. -/
theorem alv_leistungen :
    Vorbeschaeftigung.erfuellt ⟨0, false, .bildungsteilzeitgeld⟩ = .ja ∧
    Vorbeschaeftigung.erfuellt ⟨0, false, .arbeitslosengeld⟩ = .nein ∧
    Vorbeschaeftigung.erfuellt ⟨0, false, .andere⟩ = .offen := by decide

/-! ## § 2 Abs 4: Familienzeit -/

/-- Was der Vater im unmittelbaren Anschluss an den Bezug tut. -/
inductive Anschluss where
  /-- Er kehrt zum bisherigen Dienstgeber zurück. -/
  | rueckkehr
  /-- Er geht in Karenz nach dem VKG (RS0133930). -/
  | karenzVKG
  /-- Er arbeitet bei einem neuen Dienstgeber weiter (RS0134454). -/
  | neuerDienstgeber
  deriving DecidableEq, Repr

/-- Die Unterbrechung der Erwerbstätigkeit und die übrigen Merkmale der Familienzeit (§ 2 Abs 4 FamZeitbG). Tage
    nach der Geburt. -/
structure Familienzeit where
  /-- Erster Tag der Unterbrechung der Erwerbstätigkeit. -/
  vonTag : Nat
  /-- Letzter Tag der Unterbrechung der Erwerbstätigkeit. -/
  bisTag : Nat
  /-- In der Unterbrechung eine andere Erwerbstätigkeit, Leistungen aus der Arbeitslosenversicherung,
      Entgeltfortzahlung aufgrund von oder Leistungen bei Krankheit (§ 2 Abs 4). -/
  schaedlicheEinkuenfte : Bool
  /-- Wertung nach RS0132552: Geht die Unterbrechung nur „wenige Tage“ über den Bezug hinaus? Nur bei einem
      Überhang von Bedeutung. Voreinstellung `offen` (sichtbar, entscheidet nichts). -/
  ueberhangGering : Wertung := .offen
  /-- Anschluss an den Bezug; das Modell wertet ihn nicht (RS0133930, RS0134454). -/
  anschluss : Anschluss := .rueckkehr
  deriving DecidableEq, Repr

/-- Tage der Unterbrechung außerhalb des Bezugs `beginn … beginn + dauer - 1` (vorher und nachher). Nur
    aussagekräftig, wenn die Unterbrechung den Bezug deckt (sonst schneidet die Subtraktion bei 0 ab; `pruefen`
    prüft das vorher). -/
def Familienzeit.ueberhang (f : Familienzeit) (beginn dauer : Nat) : Nat :=
  (beginn - f.vonTag) + ((f.bisTag + 1) - (beginn + dauer))

/-- § 2 Abs 1 Z 3 und Abs 4 FamZeitbG: Der Vater ist „im gesamten Anspruchszeitraum“ in Familienzeit, wenn die
    Unterbrechung den ganzen Bezug deckt und keine schädlichen Einkünfte fließen. Ein Überhang der Unterbrechung
    über das Ende des Bezugs schadet nach RS0132552 nicht, wenn er gering ist; ein größerer Überhang oder einer vor
    dem Bezug ist nicht entschieden (`offen`). -/
def Familienzeit.pruefen (f : Familienzeit) (beginn dauer : Nat) : Wertung :=
  if f.schaedlicheEinkuenfte || decide (beginn < f.vonTag) || decide (f.bisTag + 1 < beginn + dauer) then .nein
  else if f.ueberhang beginn dauer = 0 then .ja
  else if f.vonTag = beginn && f.ueberhangGering = .ja then .ja
  else .offen

/-- RS0132552: Ein geringer Überhang nach dem Bezug (hier drei Tage, 31 bis 33) schadet nicht; ohne Wertung
    bleibt er offen; ein Überhang vor dem Bezug bleibt auch mit der Wertung offen. -/
theorem geringer_ueberhang_schadet_nicht :
    Familienzeit.pruefen ⟨0, 33, false, .ja, .rueckkehr⟩ 0 31 = .ja ∧
    Familienzeit.pruefen ⟨0, 33, false, .offen, .rueckkehr⟩ 0 31 = .offen ∧
    Familienzeit.pruefen ⟨0, 30, false, .offen, .rueckkehr⟩ 0 31 = .ja ∧
    Familienzeit.pruefen ⟨0, 30, false, .ja, .rueckkehr⟩ 3 28 = .offen := by decide

/-- § 2 Abs 4: Schädliche Einkünfte in der Unterbrechung (andere Erwerbstätigkeit, Leistungen aus der
    Arbeitslosenversicherung, Entgeltfortzahlung wegen Krankheit) schließen die Familienzeit aus, auch wenn die
    Unterbrechung den ganzen Bezug deckt. -/
theorem schaedliche_einkuenfte_schliessen_aus :
    Familienzeit.pruefen ⟨0, 30, true, .ja, .rueckkehr⟩ 0 31 = .nein ∧
    Familienzeit.pruefen ⟨0, 30, false, .ja, .rueckkehr⟩ 0 31 = .ja := by decide

/-- RS0133930, RS0134454 (ausgewiesen: das Ergebnis hängt nach der Definition nicht vom Anschluss ab): Karenz
    nach dem VKG oder ein neuer Dienstgeber im Anschluss ändern nichts. -/
theorem anschluss_unerheblich (f : Familienzeit) (a : Anschluss) (beginn dauer : Nat) :
    ({ f with anschluss := a } : Familienzeit).pruefen beginn dauer = f.pruefen beginn dauer := rfl

/-- § 2 Abs 1 Z 3 (ausgewiesen: erster Zweig von `Familienzeit.pruefen`): Endet die Unterbrechung vor dem Ende
    des gewählten Bezugs, liegt keine Familienzeit vor. -/
theorem familienzeit_kuerzer_als_dauer (f : Familienzeit) (beginn dauer : Nat)
    (h : f.bisTag + 1 < beginn + dauer) : f.pruefen beginn dauer = .nein := by
  simp [Familienzeit.pruefen, h]

/-! ## § 2 Abs 3, 3a, 3b: gemeinsamer Haushalt -/

/-- § 2 Abs 3 Satz 2 FamZeitbG mit RS0132533: Die Hauptwohnsitzmeldung des Kindes (Tag `meldung`) nach der
    Unterkunftnahme an der gemeinsamen Adresse (Tag `nahme`) schadet nicht, wenn sie höchstens 13 Tage danach
    erfolgt (drei Tage nach § 3 Abs 1 MeldeG und zehn Tage Verspätung). -/
def meldungUnschaedlich (nahme meldung : Nat) : Bool := meldung ≤ nahme + 13

/-- Grenze: Meldung am 13. Tag nach der Unterkunftnahme unschädlich, am 14. nicht. -/
theorem meldung_grenze : meldungUnschaedlich 0 13 = true ∧ meldungUnschaedlich 0 14 = false := by decide

/-- Befund (RS0132533; ausgewiesen: schreibt die 13 der Definition als 3 + 10): Die 13 Tage sind die drei Tage des
    § 3 Abs 1 MeldeG plus die zehn Tage des § 2 Abs 3 Satz 2 FamZeitbG. Für jeden Tag der Unterkunftnahme und der
    Meldung. -/
theorem meldung_drei_plus_zehn (n m : Nat) : meldungUnschaedlich n m = decide (m ≤ (n + 3) + 10) := by
  simp [meldungUnschaedlich, Nat.add_assoc]

/-- Jede nach § 3 Abs 1 MeldeG rechtzeitige Anmeldung ist für den Familienzeitbonus unschädlich. -/
theorem meldeg_rechtzeitig_unschaedlich (n m : Nat)
    (h : MeldeG.Meldepflicht.anmeldung n m = .rechtzeitig) : meldungUnschaedlich n m = true := by
  have := MeldeG.Meldepflicht.anmeldung_hoechstens_drei_tage_nach_einzug n m h
  simp [meldungUnschaedlich]
  omega

/-- Umgekehrt nicht: Eine Meldung am zehnten Tag ist nach dem MeldeG verspätet, schadet aber nicht. -/
theorem meldeg_verspaetet_aber_unschaedlich :
    MeldeG.Meldepflicht.anmeldung 0 10 = .verspaetet ∧ meldungUnschaedlich 0 10 = true := by decide

/-- Ein Krankenhausaufenthalt über `tage` Tage mit der Summe der Minuten persönlicher Pflege und Betreuung. -/
structure Aufenthalt where
  /-- Zahl der Tage des Aufenthalts. -/
  tage : Nat
  /-- Medizinisch indiziert? Wertung, ohne Voreinstellung. -/
  indiziert : Wertung
  /-- Minuten persönlicher Pflege und Betreuung durch den Vater, insgesamt über den Aufenthalt. -/
  minutenVater : Nat
  /-- Minuten persönlicher Pflege und Betreuung durch den anderen Elternteil, insgesamt (nur Abs 3a). -/
  minutenAndererElternteil : Nat
  deriving DecidableEq, Repr

/-- „Durchschnittlich zwei Stunden täglich“: Summe mindestens 120 Minuten mal Zahl der Tage, bei einem Aufenthalt
    von mindestens einem Tag (ohne Tage gibt es keinen Schnitt). -/
def schnittZweiStunden (minuten tage : Nat) : Bool := 0 < tage && 120 * tage ≤ minuten

/-- Lage an einem Tag des Bezugs, für den gemeinsamen Haushalt. -/
inductive Tageslage where
  /-- Vater, Kind und anderer Elternteil leben im gemeinsamen Haushalt nach Abs 3 (Eingabe). -/
  | gemeinsamerHaushalt
  /-- Kein gemeinsamer Haushalt nach Abs 3 (Eingabe), ohne Krankenhausaufenthalt. -/
  | keinHaushalt
  /-- Das Kind ist im Krankenhaus (Abs 3a). -/
  | kindImKrankenhaus (a : Aufenthalt)
  /-- Der andere Elternteil ist im Krankenhaus, das Kind nicht (Abs 3b; „im Beisein des Kindes“ ist hier
      `minutenVater`). -/
  | andererElternteilImKrankenhaus (a : Aufenthalt)
  /-- Der andere Elternteil ist im Krankenhaus und das gesunde Kind mit ihm (etwa nach der Geburt): Abs 3b für
      den anderen Elternteil, RS0132377 und RS0133896 sonst. -/
  | mutterUndKindImKrankenhaus (a : Aufenthalt)
  deriving DecidableEq, Repr

/-- Gemeinsamer Haushalt an einem Tag (§ 2 Abs 3, 3a, 3b FamZeitbG, Geburten nach dem 31. 10. 2023):
    * Abs 3a: Kind medizinisch indiziert im Krankenhaus, beide Eltern im Schnitt zwei Stunden täglich → ja;
      Schnitt verfehlt → nein; Indikation verneint → nein (dann ist das Kind schlicht nicht zu Hause, Lesart);
      Indikation offen → offen.
    * Abs 3b: anderer Elternteil medizinisch indiziert im Krankenhaus, Vater im Schnitt zwei Stunden täglich → ja;
      sonst offen (RS0133015 hatte vor Abs 3b bei einem unvorhersehbaren Aufenthalt den Haushalt bejaht; ob die
      allgemeine Regel nach Abs 3b noch so trägt, entscheidet das Modell nicht).
    * Mutter und gesundes Kind im Krankenhaus: Indikation verneint → nein (RS0132377, Lesart: Abs 3b kann nicht
      greifen); Abs 3b erfüllt → ja (Lesart: Abs 3b gilt auch, wenn das Kind mit aufgenommen ist, `## Spannungen`);
      sonst offen (RS0133896 verweist auf die allgemeine Regel des Abs 3,
      RS0133015 hat sie vor Abs 3b beim unvorhersehbaren Aufenthalt bejaht).
    Der Schnitt wird über den ganzen Aufenthalt gebildet (Lesart, `Aufenthalt`). -/
def Tageslage.haushalt : Tageslage → Wertung
  | .gemeinsamerHaushalt => .ja
  | .keinHaushalt => .nein
  | .kindImKrankenhaus a =>
      if schnittZweiStunden a.minutenVater a.tage && schnittZweiStunden a.minutenAndererElternteil a.tage then
        a.indiziert
      else .nein
  | .andererElternteilImKrankenhaus a =>
      if schnittZweiStunden a.minutenVater a.tage && a.indiziert == .ja then .ja else .offen
  | .mutterUndKindImKrankenhaus a =>
      if a.indiziert = .nein then .nein
      else if schnittZweiStunden a.minutenVater a.tage then a.indiziert else .offen

/-- Befund: Der Schnitt gleicht aus. Zwei Tage im Krankenhaus mit 60 und 180 Minuten Betreuung durch jeden
    Elternteil (zusammen 240 Minuten) erfüllen Abs 3a; eine Prüfung Tag für Tag hätte den ersten Tag verneint
    (60 < 120). -/
theorem durchschnitt_gleicht_aus :
    Tageslage.haushalt (.kindImKrankenhaus ⟨2, .ja, 60 + 180, 60 + 180⟩) = .ja ∧
    schnittZweiStunden 60 1 = false := by decide

/-- Grenze des Schnitts: 120 Minuten je Tag reichen, 119 nicht (hier über drei Tage: 360 und 359 Minuten), nach
    Abs 3a für jeden der beiden Elternteile („jeweils“), nach Abs 3b für den Vater; bei Mutter und Kind und nach
    Abs 3b ist das Ergebnis unter der Grenze offen, nicht nein. Ein Aufenthalt ohne Tage erfüllt den Schnitt nie. -/
theorem krankenhaus_grenze :
    Tageslage.haushalt (.kindImKrankenhaus ⟨3, .ja, 360, 360⟩) = .ja ∧
    Tageslage.haushalt (.kindImKrankenhaus ⟨3, .ja, 359, 360⟩) = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .ja, 360, 0⟩) = .ja ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .ja, 359, 0⟩) = .offen ∧
    Tageslage.haushalt (.kindImKrankenhaus ⟨3, .ja, 360, 359⟩) = .nein ∧
    Tageslage.haushalt (.andererElternteilImKrankenhaus ⟨3, .ja, 360, 0⟩) = .ja ∧
    Tageslage.haushalt (.andererElternteilImKrankenhaus ⟨3, .ja, 359, 0⟩) = .offen ∧
    Tageslage.haushalt (.kindImKrankenhaus ⟨0, .ja, 0, 0⟩) = .nein := by decide

/-- Alle Ausgänge der Haushaltsprüfung werden erreicht. -/
theorem haushalt_ausgaenge :
    Tageslage.haushalt .gemeinsamerHaushalt = .ja ∧ Tageslage.haushalt .keinHaushalt = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨4, .nein, 600, 0⟩) = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨4, .offen, 600, 0⟩) = .offen ∧
    Tageslage.haushalt (.kindImKrankenhaus ⟨4, .offen, 600, 600⟩) = .offen ∧
    Tageslage.haushalt (.andererElternteilImKrankenhaus ⟨2, .ja, 240, 0⟩) = .ja ∧
    Tageslage.haushalt (.andererElternteilImKrankenhaus ⟨2, .nein, 240, 0⟩) = .offen := by decide

/-! ## Gesamtprüfung -/

/-- Ein Antrag auf Familienzeitbonus mit dem Sachverhalt (Tage nach der Geburt). -/
structure Fall where
  /-- Geburt nach dem 31. Oktober 2023 (§ 12 Abs 7); ältere Geburten modelliert das Modell nicht. -/
  geburtNachOktober2023 : Bool
  /-- Erster Tag des Bezugs. -/
  beginn : Nat
  /-- Gewählte Anspruchsdauer. -/
  dauer : Nat
  /-- Tag des Einlangens des Antrags. -/
  einlangen : Nat
  /-- § 2 Abs 1 Z 1: Familienbeihilfe besteht und wird tatsächlich bezogen (Tatsache, keine Wertung; `false`
      heißt: steht fest, dass nicht). -/
  familienbeihilfe : Bool
  /-- § 2 Abs 1 Z 2: Mittelpunkt der Lebensinteressen aller drei im Bundesgebiet (Wertung). -/
  mittelpunkt : Wertung
  /-- § 2 Abs 1 Z 6: rechtmäßiger Aufenthalt oder eine der Ausnahmen (festgestellt; `false` heißt: steht fest,
      dass nicht). -/
  aufenthalt : Bool
  /-- § 2 Abs 1 Z 5. -/
  vorbeschaeftigung : Vorbeschaeftigung
  /-- § 2 Abs 1 Z 3, Abs 4. -/
  familienzeit : Familienzeit
  /-- § 2 Abs 1 Z 4, Abs 3 bis 3b: Lage an jedem Tag des Bezugs, der Reihe nach (Länge `dauer`). -/
  tage : List Tageslage
  /-- § 2 Abs 2 Satz 1: Für diese Geburt schon bezogen. -/
  schonBezogen : Bool
  /-- § 2 Abs 2 Satz 2: Kinderbetreuungsgeld derselben Person im selben Zeitraum. -/
  kinderbetreuungsgeld : Bool
  /-- Fehlt der Haushalt an einem Teil der Tage: Beruht das auf einem nachträglichen Ereignis, das bei der
      Antragstellung nicht geplant war (RS0133955 Beisatz T3; OGH 10 ObS 60/25h Rz 15)? Wertung; nur von Belang,
      wenn an einem Teil der Tage der Haushalt fehlt. -/
  ungeplant : Wertung
  deriving Repr

/-- Gründe, aus denen kein Anspruch besteht. -/
inductive Grund where
  | dauerUnzulaessig | ausserhalbRahmen | antragVerspaetet | keineFamilienbeihilfe | keinMittelpunkt
  | keinAufenthalt | keineVorbeschaeftigung | keineFamilienzeit | schonBezogen | kinderbetreuungsgeld
  /-- Die Tagesliste passt nicht zur Dauer (Eingabefehler). -/
  | tageNichtPassend
  /-- An keinem Tag des Bezugs besteht ein gemeinsamer Haushalt. -/
  | keinTagMitHaushalt
  /-- An einem Teil der Tage fehlt der Haushalt, und das stand schon bei der Antragstellung fest (kein
      nachträgliches, ungeplantes Ereignis): kein anteiliger Anspruch (**Anwendung** von OGH 10 ObS 118/25p und
      10 ObS 44/26g). -/
  | haushaltGeplantLueckenhaft
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Anspruch für alle `tage` Tage der gewählten Dauer. -/
  | anspruch (tage : Nat)
  /-- An einem Teil der Tage fehlt der Haushalt, wegen eines nachträglichen, ungeplanten Ereignisses: anteiliger
      Anspruch für die `tage` Tage mit Haushalt (RS0133955 mit Beisatz T3). -/
  | anteilig (tage : Nat)
  /-- An einem Teil der Tage fehlt der Haushalt, und offen ist, ob das auf einem ungeplanten Ereignis beruht:
      anteilig für `tage` Tage, wenn ja, sonst kein Anspruch (`## Spannungen`). -/
  | anteiligOderKeiner (tage : Nat)
  /-- Kein Anspruch. -/
  | keinAnspruch (grund : Grund)
  /-- Eine Wertung ist offen; das Modell entscheidet nicht. -/
  | offen
  /-- Geburt vor dem 1. November 2023: nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Zahl der Tage mit gemeinsamem Haushalt, `none`, wenn an einem Tag die Wertung offen ist. -/
def tageMitHaushalt : List Tageslage → Option Nat
  | [] => some 0
  | t :: ts =>
    match t.haushalt, tageMitHaushalt ts with
    | .offen, _ => none
    | _, none => none
    | .ja, some n => some (n + 1)
    | .nein, some n => some n

/-- Was die Prüfung vor dem Haushalt aufhält. -/
inductive Hindernis where
  /-- Geburt vor dem 1. November 2023. -/
  | nichtModelliert
  /-- Eine feste Voraussetzung fehlt. -/
  | grund (g : Grund)
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die festen Voraussetzungen nach §§ 2 und 3 FamZeitbG, die das Modell für den ganzen Bezug prüft: Dauer,
    Rahmen, Antrag, Abs 2, Z 1, Z 2, Z 3 (Familienzeit), Z 5, Z 6. `none` heißt: alle erfüllt. Dass Z 1, Z 2, Z 5,
    Z 6 und Abs 2 nicht tageweise geprüft werden (RS0133955 spricht von „einer der sonstigen
    Anspruchsvoraussetzungen“), ist eine **Lesart**; Z 3 verlangt der Wortlaut „im gesamten Anspruchszeitraum“. -/
def hindernis (f : Fall) : Option Hindernis :=
  if f.tage.length ≠ f.dauer then some (.grund .tageNichtPassend)
  else if !f.geburtNachOktober2023 then some .nichtModelliert
  else if !dauerZulaessig f.dauer then some (.grund .dauerUnzulaessig)
  else if !imRahmen f.beginn f.dauer then some (.grund .ausserhalbRahmen)
  else if !antragRechtzeitig f.einlangen then some (.grund .antragVerspaetet)
  else if f.schonBezogen then some (.grund .schonBezogen)
  else if f.kinderbetreuungsgeld then some (.grund .kinderbetreuungsgeld)
  else if !f.familienbeihilfe then some (.grund .keineFamilienbeihilfe)
  else if !f.aufenthalt then some (.grund .keinAufenthalt)
  else if f.mittelpunkt = .nein then some (.grund .keinMittelpunkt)
  else if f.vorbeschaeftigung.erfuellt = .nein then some (.grund .keineVorbeschaeftigung)
  else if f.familienzeit.pruefen f.beginn f.dauer = .nein then some (.grund .keineFamilienzeit)
  else if f.mittelpunkt = .offen || f.vorbeschaeftigung.erfuellt = .offen
      || f.familienzeit.pruefen f.beginn f.dauer = .offen then some .offen
  else none

/-- Gesamtprüfung nach §§ 2 und 3 FamZeitbG für Geburten nach dem 31. 10. 2023. Die festen Voraussetzungen
    (`hindernis`) müssen ganz erfüllt sein; der Haushalt (Z 4) wird je Tag geprüft. An allen Tagen erfüllt:
    Anspruch; an einem Teil: anteilig, wenn ein nachträgliches, ungeplantes Ereignis die Tage gekostet hat
    (RS0133955 mit Beisatz T3), kein Anspruch, wenn nicht, `anteiligOderKeiner`, wenn die Wertung offen ist
    (`## Spannungen`). -/
def pruefen (f : Fall) : Ergebnis :=
  match hindernis f with
  | some .nichtModelliert => .nichtModelliert
  | some (.grund g) => .keinAnspruch g
  | some .offen => .offen
  | none =>
    match tageMitHaushalt f.tage with
    | none => .offen
    | some 0 => .keinAnspruch .keinTagMitHaushalt
    | some (n + 1) =>
      if n + 1 = f.dauer then .anspruch (n + 1)
      else match f.ungeplant with
        | .ja => .anteilig (n + 1)
        | .nein => .keinAnspruch .haushaltGeplantLueckenhaft
        | .offen => .anteiligOderKeiner (n + 1)

/-- Die Tage mit Haushalt sind nie mehr als die Tage der Liste. -/
theorem tageMitHaushalt_le (ts : List Tageslage) (n : Nat) (h : tageMitHaushalt ts = some n) :
    n ≤ ts.length := by
  induction ts generalizing n with
  | nil => simp [tageMitHaushalt] at h; omega
  | cons t ts ih =>
    simp only [tageMitHaushalt] at h
    cases ht : t.haushalt <;> cases hr : tageMitHaushalt ts <;> simp [ht, hr] at h
    · have := ih _ hr; simp; omega
    · have := ih _ hr; simp; omega

/-- Ohne Hindernis passt die Tagesliste zur Dauer. -/
theorem hindernis_none_laenge (f : Fall) (h : hindernis f = none) : f.tage.length = f.dauer := by
  by_cases hl : f.tage.length = f.dauer
  · exact hl
  · rw [hindernis, ite_eq_left hl] at h
    cases h

/-- Befund (RS0133955; ausgewiesen: folgt aus den Zweigen von `pruefen` und der Länge der Tagesliste): Ein
    anteiliger Anspruch umfasst weniger Tage als die gewählte Dauer, ein voller Anspruch genau die gewählte Dauer,
    für jeden Fall. -/
theorem anteilig_hoechstens_dauer (f : Fall) (n : Nat) :
    (pruefen f = .anteilig n → n < f.dauer) ∧ (pruefen f = .anteiligOderKeiner n → n < f.dauer) ∧
    (pruefen f = .anspruch n → n = f.dauer) := by
  unfold pruefen
  cases hh : hindernis f with
  | some x => cases x <;> simp
  | none =>
    have hl := hindernis_none_laenge f hh
    cases ht : tageMitHaushalt f.tage with
    | none => simp
    | some k =>
      have := tageMitHaushalt_le _ _ ht
      cases k with
      | zero => simp
      | succ k =>
        by_cases he : k + 1 = f.dauer
        · simp [he]; omega
        · cases f.ungeplant <;> simp [he] <;> omega

/-- Nach dem Wortlaut des § 3 Abs 2 (Vergleich für `## Spannungen`, **Lesart**): Der Bonus gebührt
    „ausschließlich für eine ununterbrochene Dauer von 28, 29, 30 oder 31 aufeinanderfolgenden Kalendertagen“, also
    für die gewählte Dauer (`tage` sagt für jeden ihrer Tage, ob alle Voraussetzungen bestehen) nur, wenn sie an
    jedem Tag bestehen, und sonst gar nicht. -/
def nachWortlaut (tage : List Bool) : Nat :=
  if tage.all id && dauerZulaessig tage.length then tage.length else 0

/-- Auch wenn an jedem Tag alle Voraussetzungen bestehen, gibt der Wortlaut nichts für eine Dauer außerhalb von 28
    bis 31 Tagen (27 und 32 Tage), wohl für 28. -/
theorem nachWortlaut_dauer_grenzen :
    nachWortlaut (List.replicate 27 true) = 0 ∧ nachWortlaut (List.replicate 28 true) = 28 ∧
    nachWortlaut (List.replicate 32 true) = 0 := by decide

/-- Nach RS0133955: für die Tage, an denen alle Voraussetzungen erfüllt sind. -/
def nachRS0133955 (tage : List Bool) : Nat := tage.count true

/-- Spannung: Fehlen von 31 Tagen die ersten vier, gibt der Wortlaut nichts, RS0133955 27 Tage; fehlt ein Tag in der
    Mitte, nichts gegen 30 Tage. Sind alle 31 Tage erfüllt, stimmen beide überein. -/
theorem wortlaut_und_rs0133955_verschieden :
    nachWortlaut (List.replicate 4 false ++ List.replicate 27 true) = 0 ∧
    nachRS0133955 (List.replicate 4 false ++ List.replicate 27 true) = 27 ∧
    nachWortlaut (List.replicate 15 true ++ false :: List.replicate 15 true) = 0 ∧
    nachRS0133955 (List.replicate 15 true ++ false :: List.replicate 15 true) = 30 ∧
    nachWortlaut (List.replicate 31 true) = 31 ∧ nachRS0133955 (List.replicate 31 true) = 31 := by decide

/-- Beispiel: ein Vater, Geburt im Dezember 2026, 31 Tage ab Tag 5, Antrag am Tag 20, alles erfüllt; `tage`
    gibt an jedem Tag den gemeinsamen Haushalt an, außer wo angegeben. -/
def beispiel (tage : List Tageslage) : Fall where
  geburtNachOktober2023 := true
  beginn := 5
  dauer := 31
  einlangen := 20
  familienbeihilfe := true
  mittelpunkt := .ja
  aufenthalt := true
  vorbeschaeftigung := ⟨0, false, .keine⟩
  familienzeit := ⟨5, 35, false, .offen, .karenzVKG⟩
  tage := tage
  schonBezogen := false
  kinderbetreuungsgeld := false
  ungeplant := .offen

/-- Alle Tage mit Haushalt: Anspruch auf 31 Tage. -/
theorem beispiel_voll : pruefen (beispiel (List.replicate 31 .gemeinsamerHaushalt)) = .anspruch 31 := by decide

/-- Fehlt am ersten Tag der Haushalt und ist offen, ob das geplant war, bleibt offen, ob die übrigen 30 Tage
    gebühren oder keiner. -/
theorem ein_tag_ohne_haushalt :
    pruefen (beispiel (.keinHaushalt :: List.replicate 30 .gemeinsamerHaushalt)) = .anteiligOderKeiner 30 := by
  decide

/-- Beispiele (RS0133955 mit Beisatz T3, OGH 10 ObS 60/25h; für `nein` Anwendung von 10 ObS 118/25p und 10 ObS 44/26g):
    Fehlt bei sonst erfüllten Voraussetzungen an einem Tag der Haushalt, gebühren die übrigen 30 Tage, wenn ein
    nachträgliches, ungeplantes Ereignis den Tag gekostet hat, und gar nichts, wenn das Fehlen schon bei der
    Antragstellung feststand. Ebenso bei einer Lücke in der Mitte; ein voller Anspruch hängt nicht an der
    Wertung. -/
theorem anteilig_ungeplant_beispiele :
    let tage := Tageslage.keinHaushalt :: List.replicate 30 .gemeinsamerHaushalt
    let mitte := List.replicate 15 Tageslage.gemeinsamerHaushalt ++ .keinHaushalt ::
      List.replicate 15 .gemeinsamerHaushalt
    pruefen { beispiel tage with ungeplant := .ja } = .anteilig 30 ∧
    pruefen { beispiel tage with ungeplant := .nein } = .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen { beispiel mitte with ungeplant := .ja } = .anteilig 30 ∧
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with ungeplant := .nein } = .anspruch 31 := by
  decide

/-- Befund (RS0133955 mit Beisatz T3), für jeden Fall: Einen anteiligen Anspruch gibt das Modell nur, wenn die Wertung
    `ungeplant` bejaht ist, und `anteiligOderKeiner` nur, wenn sie offen ist. -/
theorem anteilig_nur_bei_ungeplantem_ereignis (f : Fall) (n : Nat) :
    (pruefen f = .anteilig n → f.ungeplant = .ja) ∧
    (pruefen f = .anteiligOderKeiner n → f.ungeplant = .offen) := by
  unfold pruefen
  cases hindernis f with
  | some x => cases x <;> simp
  | none =>
    cases tageMitHaushalt f.tage with
    | none => simp
    | some k =>
      cases k with
      | zero => simp
      | succ k =>
        by_cases he : k + 1 = f.dauer
        · simp [he]
        · cases f.ungeplant <;> simp [he]

/-- Ausgänge der Gesamtprüfung: verspäteter Antrag, Unterbrechung zu kurz, offene Indikation, kein Tag mit
    Haushalt, alte Geburt; dazu jeder weitere Grund und ein offenes Hindernis (`pruefen_gruende`). -/
theorem pruefen_ausgaenge :
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with einlangen := 122 } =
      .keinAnspruch .antragVerspaetet ∧
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with
      familienzeit := ⟨5, 30, false, .offen, .rueckkehr⟩ } = .keinAnspruch .keineFamilienzeit ∧
    pruefen (beispiel (.mutterUndKindImKrankenhaus ⟨1, .offen, 240, 0⟩ ::
      List.replicate 30 .gemeinsamerHaushalt)) = .offen ∧
    pruefen (beispiel (List.replicate 31 .keinHaushalt)) = .keinAnspruch .keinTagMitHaushalt ∧
    pruefen { beispiel (List.replicate 31 .gemeinsamerHaushalt) with geburtNachOktober2023 := false } =
      .nichtModelliert := by decide

/-- Jeder weitere Grund und der Offen-Ausgang über eine offene Wertung (Mittelpunkt, Überhang). -/
theorem pruefen_gruende :
    let v := beispiel (List.replicate 31 .gemeinsamerHaushalt)
    pruefen { v with dauer := 32 } = .keinAnspruch .tageNichtPassend ∧
    pruefen { v with dauer := 32, tage := List.replicate 32 .gemeinsamerHaushalt } =
      .keinAnspruch .dauerUnzulaessig ∧
    pruefen { v with beginn := 61 } = .keinAnspruch .ausserhalbRahmen ∧
    pruefen { v with schonBezogen := true } = .keinAnspruch .schonBezogen ∧
    pruefen { v with kinderbetreuungsgeld := true } = .keinAnspruch .kinderbetreuungsgeld ∧
    pruefen { v with familienbeihilfe := false } = .keinAnspruch .keineFamilienbeihilfe ∧
    pruefen { v with aufenthalt := false } = .keinAnspruch .keinAufenthalt ∧
    pruefen { v with mittelpunkt := .nein } = .keinAnspruch .keinMittelpunkt ∧
    pruefen { v with vorbeschaeftigung := ⟨15, false, .keine⟩ } = .keinAnspruch .keineVorbeschaeftigung ∧
    pruefen { v with mittelpunkt := .offen } = .offen ∧
    pruefen { v with familienzeit := ⟨5, 37, false, .offen, .rueckkehr⟩ } = .offen := by decide

/-- Eine offene Einordnung der Leistung aus der Arbeitslosenversicherung (`andere`) macht das Ergebnis offen; steht
    schon fest, dass die Lücke über 14 Tage liegt, ist es nein, nicht offen (feststehend schlägt offen). -/
theorem pruefen_offen_vorbeschaeftigung :
    let v := beispiel (List.replicate 31 .gemeinsamerHaushalt)
    pruefen { v with vorbeschaeftigung := ⟨0, false, .andere⟩ } = .offen ∧
    pruefen { v with vorbeschaeftigung := ⟨15, false, .andere⟩ } = .keinAnspruch .keineVorbeschaeftigung := by
  decide

end AustrianLawLean.FamZeitbG.Anspruch
