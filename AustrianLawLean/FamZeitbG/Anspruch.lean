import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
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
  (`rahmen_lesarten_unterscheiden_sich_nur_an_einem_tag`). Die Materialien zur Stammfassung stützen die Zählung der Tage 0 bis 90 (ErläutRV
  1110 BlgNR 25. GP: ‚der Tag der Geburt wird bei der Frist mitgerechnet‘).

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamZeitbG §2"` und `"FamZeitbG §3"` bei der Justiz (21 und 1 Treffer, alle
Rechtssätze gelesen). Verwendet:

* **RS0132835** (OGH 10 ObS 125/19h, ECLI:AT:OGH0002:2019:RS0132835): »Bei der Frist des § 3 Abs 3 Satz 2
  FamZeitbG handelt es sich um eine materiell-rechtliche Frist, sodass es zu ihrer Wahrung auf das Einlangen
  des Antrags beim Krankenversicherungsträger ankommt.« → `Antrag`, `postlauf_zaehlt_nicht`.
* **RS0132552** (OGH 10 ObS 10/19x, ECLI:AT:OGH0002:2019:RS0132552): »Der Anspruch eines unselbständig
  erwerbstätigen Vaters auf Familienzeitbonus geht nicht dadurch verloren, dass der mit dem Dienstgeber
  vereinbarte Zeitraum der Unterbrechung der Erwerbstätigkeit wenige Tage über den Bezugszeitraum des
  Familienzeitbonus hinausgeht.« → `Familienzeit.ueberhangGering`, `geringer_ueberhang_schadet_nicht`.

**Zum Überhang und zur Zeit nach der Familienzeit** (Issue #826; im RIS gelesen am 24. 12. 2026: die
Entscheidungstexte der Kette zu RS0132552 und die Volltextsuchen ‚Familienzeitbonus wenige Tage hinausgeht‘ und
‚Familienzeit länger als Bezugszeitraum Familienzeitbonus‘ bei der Justiz mit 4 und 5 Treffern):

* OGH 10 ObS 10/19x (19. 2. 2019, ECLI:AT:OGH0002:2019:0100OBS00010.19.0219.000; 32 Tage vereinbart, 28 Tage
  bezogen) begründet den Rechtssatz weiter, als er reicht: § 2 Abs 4 nehme auf die Dauer der Freistellung keinen
  Bezug (Punkt 5.3), und zum Zweck (Punkt 8): »Kommen Dienstgeber und Dienstnehmer überein, die Erwerbstätigkeit
  eine gewisse Zeit länger als den Bezugszeitraum zu unterbrechen, wird der Wert der unterstützenden Tätigkeit des
  Vaters nicht geschmälert.« Der Rechtssatz (Punkt 9) nennt nur ‚wenige Tage‘. Eine Entscheidung, die den Anspruch
  wegen eines längeren vereinbarten Überhangs verneint oder bei mehr als wenigen Tagen bejaht, ist unter den
  Treffern nicht gefunden.
* OLG Linz 11 Rs 82/26x (28. 10. 2026, ECLI:AT:OLG0459:2026:0110RS00082.26X.1028.000, Berufungsgericht;
  ordentliche Revision nicht zugelassen) ordnet elf Tage mit dem Wort ‚wohl‘ noch als wenige Tage ein.
* **Nach dem vereinbarten Ende:** OGH 10 ObS 68/26m (20. 10. 2026,
  ECLI:AT:OGH0002:2026:010OBS00068.26M.1020.000): Das Dienstverhältnis eines Saisonbetriebs endete nach der
  Familienzeit, der Vater bezog Arbeitslosengeld und arbeitete nach zugesagter Wiedereinstellung rund einen Monat
  später wieder dort; kein Verlust (Rz 16). Ob die Erwerbstätigkeit überhaupt fortgeführt werden muss, lässt der OGH
  offen (Rz 17). OGH 10 ObS 88/26b (20. 10. 2026, ECLI:AT:OGH0002:2026:010OBS00088.26B.1020.000, Zurückweisung der
  Revision): Die spätere Wiederaufnahme schadet auch nicht, wenn der Vater bis dahin beim selben Dienstgeber
  geringfügig beschäftigt war und daneben nacheinander Bildungs- und Väterkarenz nahm (Rz 13; Wiederaufnahme mehr
  als ein Jahr nach der Familienzeit). → `Anschluss`, `spaetere_wiederaufnahme_10ObS88_26b`,
  `wiedereinstellung_10ObS68_26m`, `bisTag_ist_das_vereinbarte_ende`.
* **Materialien:** ErläutRV 1110 BlgNR 25. GP, Zu Art. 1, S. 2: ‚Die Erwerbstätigkeit muss im Anschluss an die
  Familienzeit weitergeführt werden.‘ Zu einem Überhang der vereinbarten Unterbrechung sagen die gelesenen
  Erläuterungen zu Art. 1 nichts.

**Weitere Rechtssätze:**

* **RS0133930** (OGH 10 ObS 157/21t, ECLI:AT:OGH0002:2022:RS0133930): Der Anspruch geht nicht verloren, wenn der Vater »im unmittelbaren Anschluss an den Zeitraum des Bezugs des Familienzeitbonus […] eine Karenz nach dem
  VKG in Anspruch nimmt«; **RS0134454** (OGH 10 ObS 88/23y, ECLI:AT:OGH0002:2023:RS0134454): »Eine Fortsetzung
  der unselbständigen Erwerbstätigkeit mit einem neuen Dienstgeber im Anschluss an die beabsichtigte
  Anspruchsdauer steht dem Anspruch auf Familienzeitbonus nicht entgegen.« → `Anschluss`,
  `anschluss_unerheblich` (ausgewiesen: das Modell nimmt den Anschluss gar nicht als Eingabe).
* **RS0129363** (OGH 10 ObS 5/14d, ECLI:AT:OGH0002:2014:RS0129363; im RIS auch unter FamZeitbG § 2 Abs 1 Z 5 verschlagwortet, der Text spricht vom KBGG): »Das Nichtbestehen einer sozialversicherungspflichtigen
  Erwerbstätigkeit zu Beginn des sechsmonatigen Zeitraums stellt daher keine ‚Unterbrechung‘ im Sinne des
  Gesetzes dar«. **Anwendung** auf die 182 Tage des § 2 Abs 1 Z 5 → `Vorbeschaeftigung.beginntOhneErwerb`,
  `luecke_am_anfang_schadet`.
* **RS0133594** (OGH 10 ObS 16/21g, ECLI:AT:OGH0002:2021:RS0133594): »Der Bezug von Bildungsteilzeitgeld gemäß
  § 26a AlVG ist keine (anspruchsschädliche) Leistung aus der Arbeitslosenversicherung im Sinn des § 2 Abs 1
  Z 5 FamZeitbG.« → `AlvLeistung.bildungsteilzeitgeld`.
* **RS0132533** (OGH 10 ObS 121/18v, ECLI:AT:OGH0002:2019:RS0132533): »Den Eltern steht daher ab dem der
  Unterkunftnahme folgenden Tag insgesamt eine Frist von 13 Tagen für die noch ausständige Anmeldung des Kindes
  am gemeinsamen Hauptwohnsitz zur Verfügung.« → `meldungUnschaedlich`, `meldung_drei_plus_zehn`.
* **RS0132377** (OGH 10 ObS 109/18d, ECLI:AT:OGH0002:2018:RS0132377): »Während des Krankenhausaufenthalts von
  Mutter und Kind nach der Geburt hat der Vater wegen Fehlens eines gemeinsamen Haushalts mit dem Kind keinen
  Anspruch auf Familienzeitbonus.« Der Rechtssatz stammt von vor Abs 3b (in Kraft für Geburten nach dem
  31. 10. 2023); das Modell wendet ihn nur an, wo die medizinische Indikation des Aufenthalts verneint ist, Abs 3b
  also nicht greifen kann (`Tageslage.mutterUndKindImKrankenhaus`; **Lesart**). Dass dann an diesen Tagen der
  Haushalt fehlt, legt auch 10 ObS 60/25h (Rz 17) zugrunde; dass deshalb der ganze Bonus entfällt, ist überholt
  (10 ObS 44/26g Rz 8: „anders noch RS0133088, RS0132377“).
* **RS0133896** (OGH 10 ObS 82/21p, ECLI:AT:OGH0002:2022:RS0133896): »§ 2 Abs 3a FamZeitbG ist nur auf medizinisch
  indizierte Krankenhausaufenthalte des Kindes anzuwenden. Wurde das gesunde Kind gemeinsam mit dem erkrankten
  Elternteil aufgenommen, ist das Vorliegen eines gemeinsamen Haushalts nach der generellen Regel des § 2 Abs 3
  FamZeitbG zu prüfen.« → Abs 3a nur bei `Tageslage.kindImKrankenhaus`.
* **RS0133015** (OGH 10 ObS 147/19v, 10 ObS 82/21p, ECLI:AT:OGH0002:2020:RS0133015): »Im Fall eines
  unvorhersehbaren, medizinisch erforderlichen stationären Krankenhausaufenthalts des ‚anderen Elternteils‘
  während der Familienzeit des Vaters liegt weiterhin ein gemeinsamer Haushalt iSd § 2 Abs 1 Z 3, Abs 3
  FamZeitbG vor.« Zur Rechtslage vor Abs 3b; ob er neben Abs 3b fortgilt, entscheidet das Modell nicht: Greift
  Abs 3b nicht und ist die Indikation nicht verneint, liefert `Tageslage.haushalt` `offen`.
* **RS0133955** (OGH 10 ObS 161/21f, ECLI:AT:OGH0002:2022:RS0133955): »Unterbricht der Vater für den gesamten
  beantragten Anspruchszeitraum, der zwischen 28 und 31 Tagen umfassen muss, seine Erwerbstätigkeit, um sich
  aus Anlass der Geburt eines Kindes seiner Familie zu widmen (Familienzeit), und fehlt es während des
  Antragszeitraums nur an einzelnen Tagen an der Erfüllung einer der sonstigen Anspruchsvoraussetzungen des § 2
  FamZeitbG, so besteht (nur) für die Tage, an denen alle Anspruchsvoraussetzungen erfüllt sind, ein
  anteiliger Anspruch auf Familienzeitbonus.« Beisatz T3 (10 ObS 118/25p, wie T3 auch 10 ObS 44/26g): „Die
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
* **RS0133088** (OGH 10 ObS 113/19v, ECLI:AT:OGH0002:2020:RS0133088): »Wenn während des
  Krankenhausaufenthalts von Mutter und Kind kein Anspruch auf Familienzeitbonus besteht und die verbleibenden
  Tage, in der Familienzeit beansprucht wird, die vom Kläger gewählte Mindestbezugsdauer nicht erreichen,
  besteht kein Anspruch auf Familienzeitbonus.« Überholt: Im RIS ist 10 ObS 161/21f bei diesem Rechtssatz als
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
* **RWE0000083** (LG Wels 18 Cgs 259/23h, ECLI:AT:LG00519:2024:RWE0000083, Rechtssatz eines Landesgerichts, nicht höchstgerichtlich): Die »unverschuldete Nichteinhaltung der in § 2 Abs 3a FamZeitbG genannten Mindestbetreuungszeit« führt »zu keinem gänzlichen Entfall des Familienzeitbonus sondern zu dessen
  Aliquotierung«. Das Modell übernimmt das nicht eigens: Ein Tag mit verfehltem Schnitt ist ein Tag ohne Haushalt,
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

### Die Erwerbstätigkeit „im Anschluss“ weiterführen
**Art:** Materialien

**Materialien:** ErläutRV 1110 BlgNR 25. GP, Zu Art. 1, S. 2: ‚Die Erwerbstätigkeit muss im Anschluss an die
Familienzeit weitergeführt werden.‘

**Rechtsprechung:** OGH 10 ObS 10/19x (ECLI:AT:OGH0002:2019:0100OBS00010.19.0219.000, Punkt 5.4) liest den Satz
im Zusammenhang damit, »dass eine Beendigung der zuvor ausgeübten Erwerbstätigkeit oder der Beginn einer anderen
Erwerbstätigkeit als der zuvor ausgeübten zum Anspruchsverlust führen soll«; einen neuen Dienstgeber im Anschluss
halten spätere Entscheidungen für unschädlich (RS0134454).

Dass auch eine Wiederaufnahme, die erst mehr als ein Jahr später erfolgt, nicht schadet, liegt nach 10 ObS 88/26b
(Zurückweisung der Revision) im Rahmen der Rechtsprechung. Ob die
Fortführung überhaupt erforderlich ist, lässt 10 ObS 68/26m (Rz 17) offen.

**Modell:** folgt der Rechtsprechung für die abgebildeten Verläufe: Dort ändert der Anschluss nichts (`anschluss_unerheblich`,
`spaetere_wiederaufnahme_10ObS88_26b`). Eine Beendigung ohne Wiederaufnahme ist nicht abgebildet
(`## Nicht modelliert`).

## Befunde

* **Ein Überhang nach dem Bezug führt im Modell nie zum Nein** (`ueberhang_schliesst_nie_aus`): Deckt die vereinbarte Unterbrechung den Bezug und fließen keine schädlichen
  Einkünfte, verneint `Familienzeit.pruefen` die Familienzeit bei keiner Länge des Überhangs; nur die Wertung
  ‚wenige Tage‘ (`ja`) entscheidet, `nein` wirkt wie `offen`, weil weder RS0132552 noch eine gefundene
  Entscheidung sagt, dass ein längerer Überhang schadet.
* **Fehlen einzelne Haushaltstage, hängt alles daran, ob das geplant war**
  (`anteilig_nur_bei_ungeplantem_ereignis` für jeden Fall, `anteilig_ungeplant_beispiele`, `anteilig_hoechstens_dauer`): Fehlt bei sonst erfüllten
  Voraussetzungen an einem Tag der gemeinsame Haushalt, gebühren die übrigen Tage, wenn ein nachträgliches,
  ungeplantes Ereignis den Tag gekostet hat (RS0133955 mit Beisatz T3, 10 ObS 60/25h); stand das schon bei der
  Antragstellung fest, gebührt nichts (Anwendung von 10 ObS 118/25p und 10 ObS 44/26g). Die Zahl der anteiligen
  Tage ist immer kleiner als die gewählte Dauer, für jeden Fall; ein voller Anspruch umfasst immer genau die gewählte
  Dauer, etwa wenn an allen 31 Tagen alle Voraussetzungen erfüllt sind (`beispiel_voll`).
* **Offene Tage schlagen einen feststehenden Ausfall nicht** (`pruefen_nein_schlaegt_offen`,
  `pruefen_offene_tage_beispiele`): Steht an einem Tag fest, dass kein Haushalt besteht, an einem anderen, dass einer besteht,
  und ist das Fehlen nicht ungeplant, gebührt nichts, auch wenn an anderen Tagen die Wertung (etwa die Indikation eines
  Krankenhausaufenthalts) offen ist; bis 12. 12. 2026 lieferte `pruefen` dann `offen` (Issue 824, `CORRECTIONS.md`). Fehlt der sichere Tag
  mit oder ohne Haushalt, entscheidet der offene Tag zwischen verschiedenen Ausgängen, und das Ergebnis bleibt offen.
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

* Einkünfte oder andere Erwerbstätigkeit, die erst im Überhang nach dem Bezug anfallen (`schaedlicheEinkuenfte` meint die Zeit des
  Bezugs; die Folge ist offen).
* Wer als Vater gilt (Adoptiv- und Dauerpflegevater, Elternteil nach § 144 ABGB, § 2 Abs 5 und 6), der früheste
  Beginn bei Adoptiv- und Pflegekindern (§ 3 Abs 3 Satz 1) und die gleichgestellte Karenz (§ 2 Abs 7) stehen in
  `FamZeitbG/Personenkreis.lean`; `pruefen` hier verwendet sie nicht und behandelt nur den leiblichen Vater mit
  Erwerbstätigkeit in den 182 Tagen.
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
* **Der Offen-Ausgang von `pruefen` ist noch nicht für alle Wertungen als monoton und exakt bewiesen** (Issue 825):
  `Ergebnis` hat die Instanz `Verfeinerbar` (`ergebnis_maximal`) und `pruefen` ist in der Wertung `ungeplant` monoton
  (`pruefen_ungeplant_verfeinert`); der Satz `Monoton pruefen` über alle Wertungen des `Fall` gilt **nicht**:
  In `mittelpunkt` und in der offenen Leistung `Vorbeschaeftigung.alv = andere` ist `pruefen` nicht monoton, weil `hindernis` bei
  einer offenen Wertung nicht anhält und der Grund eines späteren Hindernisses dann vom früheren abweicht (`pruefen_nicht_monoton`).
  `Exakt` fehlt ebenfalls. **Wo der Grund schwankt, bleibt `pruefen` offen** (`pruefen_grund_schwankt`): Ist `mittelpunkt` offen und fehlt an allen Tagen der Haushalt,
  ergibt `nein` den Grund `keinMittelpunkt`, `ja` den Grund `keinTagMitHaushalt`; in beiden Entscheidungen besteht kein Anspruch,
  aber der Ergebnistyp trägt den Grund. Ebenso bei `AlvLeistung.andere` und bei einer offenen Familienzeit. Die Sicht ohne den
  Grund ist `anspruchW` (Paket F2, unten). Die Tage vor die offenen Hindernisse zu ziehen, löst das nicht: Bei offenem `mittelpunkt`
  und fehlendem Haushalt an allen Tagen käme `keinTagMitHaushalt`, nach der Entscheidung mit `nein` aber `keinMittelpunkt` (die
  Monotonie in `mittelpunkt` ist allerdings schon im jetzigen `pruefen` verletzt, `pruefen_nicht_monoton`); eine feste Rangfolge der
  Gründe mit den Tagen zuerst bricht sie zusätzlich in `ungeplant` und in den Tagen und ändert entschiedene Ergebnisse (Nachrechnung
  im Review zu Paket E1). Der saubere Weg ist die Sicht `…W` ohne den Grund: `anspruchW` (Paket F2, `anspruchW_wie_pruefen`,
  `anspruchK_monoton`, `anspruchK_exakt`, `anspruchW_beispiele`). Sie fragt nur, ob ein Anspruch besteht (voll oder anteilig, `ja`),
  nicht, aus welchem Grund nicht (`nein`), und ist die Kleene-Verknüpfung von festen Voraussetzungen, Mittelpunkt, Vorbeschäftigung,
  Familienzeit und dem Haushalt (`haushaltW`, mit der Wertung `ungeplant`); jede dieser Wertungen geht genau einmal ein. Sie ist
  monoton und exakt in diesen Wertungen (`anspruchK_monoton`, `anspruchK_exakt`, auf der Eingabe `Komp`; auch im Mittelpunkt, wo
  `pruefen` nicht monoton ist: `anspruchW_mittelpunkt_verfeinert`) und stimmt mit `pruefen` überein, wo dieses entscheidet; wo `pruefen`
  offen ist, ist sie `ja`, `nein` oder `offen` (`anspruchW_offen_dann`). Im Gitter des Pakets (2 916 Fälle: Mittelpunkt dreiwertig, Leistung `keine` oder
  `andere`, Familienzeit mit Überhang und Wertung `ja` oder `offen`, `ungeplant` dreiwertig, 31 Tage mit vier frei gewählten Tagen
  (Haushalt, kein Haushalt, offen) und 27 Tagen mit Haushalt; jede Verfeinerung der Wertungen, der Leistung, der Familienzeit und der
  offenen Tage nachgerechnet, Review F2) ist `pruefen` in 1 861 Fällen offen oder `anteiligOderKeiner`; davon ist die Sicht in 65 Fällen
  `ja`, in 455 `nein` und in 1 341 `offen`; sie weicht in keinem Fall von dem ab, was in allen Verfeinerungen gilt. Die Exaktheit gilt auf den Wertungen, nicht auf dem `Fall`: Eine offene Tageslage oder ein offener Überhang der
  Familienzeit, den keine Wertung des `Fall` entscheidet, bleibt offen (Review zu Paket E1). Eine Geburt vor dem 1. November 2023 ist
  `offen` (nicht modelliert). Regel dazu: AGENTS.md 3.2.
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
  modelliert). Zu den Gründen in 10 ObS 10/19x, die über den Rechtssatz hinausgehen, siehe `## Rechtsprechung`.
* Eine Beendigung der Erwerbstätigkeit ohne Wiederaufnahme nach der Familienzeit: `Anschluss` hat dafür keinen
  Fall, und `pruefen` liest den Anschluss nicht. Ein Ja des Modells sagt darüber nichts. 10 ObS 10/19x (Punkt 5.4)
  liest die Materialien dahin, dass die Beendigung zum Anspruchsverlust führen soll; 10 ObS 68/26m (Rz 17) lässt
  offen, ob die Fortführung überhaupt erforderlich ist.
* 10 ObS 157/21t (Rz 39) stützt das Ergebnis bei anschließender Karenz nach dem VKG auch darauf, dass das
  Dienstverhältnis nicht beendet wurde und die Wiederaufnahme zu erwarten war; `Anschluss.karenzVKG` setzt das
  stillschweigend voraus.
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

-- Modultabelle: §§ 1, 2, 3, 12 FamZeitbG, § 902 ABGB, OGH RS0132835, RS0132552, RS0133930, RS0134454, RS0129363, RS0133594, RS0132533, RS0132377, RS0133896, RS0133015, RS0133955, RS0133088, 10 ObS 60/25h, 10 ObS 118/25p, 10 ObS 44/26g, 10 ObS 125/19h, 10 ObS 10/19x, 10 ObS 68/26m, 10 ObS 88/26b | `ueberhang_schliesst_nie_aus`, `ueberhang_10ObS10_19x`, `anteilig_nur_bei_ungeplantem_ereignis`, `anteilig_hoechstens_dauer`, `antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121`, `postlauf_zaehlt_nicht`, `durchschnitt_gleicht_aus`, `meldeg_rechtzeitig_unschaedlich`, `wortlaut_und_rs0133955_verschieden`, `pruefen_nein_schlaegt_offen`, `pruefen_ungeplant_verfeinert`, `pruefen_nicht_monoton`, `anspruchW` (Sicht ohne Grund), `anspruchW_wie_pruefen`, `anspruchK_exakt`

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
  /-- Das Dienstverhältnis endet, er bezieht Arbeitslosengeld und wird nach zugesagter Wiedereinstellung rund
      einen Monat später wieder beschäftigt (10 ObS 68/26m). Nicht erfasst ist eine Beendigung ohne
      Wiederaufnahme. -/
  | wiedereinstellungNachKurzem
  /-- Er ist beim selben Dienstgeber geringfügig beschäftigt, nimmt nacheinander Bildungs- und Väterkarenz und
      kehrt danach zurück (10 ObS 88/26b). -/
  | geringfuegigUndKarenzen
  deriving DecidableEq, Repr

/-- Die Unterbrechung der Erwerbstätigkeit und die übrigen Merkmale der Familienzeit (§ 2 Abs 4 FamZeitbG). Tage
    nach der Geburt. -/
structure Familienzeit where
  /-- Erster Tag der Unterbrechung der Erwerbstätigkeit. -/
  vonTag : Nat
  /-- Letzter Tag der mit dem Dienstgeber vereinbarten Unterbrechung (RS0132552). Nicht der Tag vor der
      Wiederaufnahme der Arbeit: Was nach dem vereinbarten Ende geschieht, steht in `anschluss`
      (`bisTag_ist_das_vereinbarte_ende`). -/
  bisTag : Nat
  /-- Während des Bezugs eine andere Erwerbstätigkeit, Leistungen aus der Arbeitslosenversicherung, Entgeltfortzahlung aufgrund von oder
      Leistungen bei Krankheit (§ 2 Abs 4). Ob solche Einkünfte, die erst im Überhang nach dem Bezug zufließen, schaden, ist in keiner
      gelesenen Entscheidung gesagt; dafür hat das Modell keine eigene Eingabe. -/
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

/-- § 2 Abs 4 mit RS0132552: Deckt die Unterbrechung den Bezug und fließen keine schädlichen Einkünfte, verneint
    das Modell die Familienzeit bei keinem Überhang, wie lang er auch ist und wie die Wertung ausgeht. -/
theorem ueberhang_schliesst_nie_aus (f : Familienzeit) (beginn dauer : Nat)
    (hs : f.schaedlicheEinkuenfte = false) (hv : f.vonTag ≤ beginn) (hb : beginn + dauer ≤ f.bisTag + 1) :
    f.pruefen beginn dauer ≠ .nein := by
  unfold Familienzeit.pruefen
  have h : (f.schaedlicheEinkuenfte || decide (beginn < f.vonTag) || decide (f.bisTag + 1 < beginn + dauer))
      = false := by simp [hs]; omega
  simp only [h, Bool.false_eq_true, ↓reduceIte]
  repeat' split
  all_goals decide

/-- Beispiel: auch ein Überhang von rund einem Jahr, als ‚nicht wenige Tage‘ gewertet, ergibt kein Nein. -/
example : Familienzeit.pruefen ⟨0, 400, false, .nein, .rueckkehr⟩ 0 31 ≠ .nein :=
  ueberhang_schliesst_nie_aus _ 0 31 rfl (by decide) (by decide)

/-- Ausgewiesen (entfaltet nur die Definition). Die Wertung `nein` (‚mehr als wenige Tage‘) wirkt wie `offen`: RS0132552 sagt nur, wann der Überhang nicht
    schadet, nicht, wann er schadet. -/
theorem ueberhang_nein_wie_offen (f : Familienzeit) (beginn dauer : Nat) :
    ({ f with ueberhangGering := .nein } : Familienzeit).pruefen beginn dauer
      = ({ f with ueberhangGering := .offen } : Familienzeit).pruefen beginn dauer := by
  simp [Familienzeit.pruefen, Familienzeit.ueberhang]

/-- Beispiel: 42 Tage Unterbrechung bei 31 Tagen Bezug. -/
example : ({ vonTag := 0, bisTag := 41, schaedlicheEinkuenfte := false, ueberhangGering := .nein } :
    Familienzeit).pruefen 0 31 = .offen :=
  (ueberhang_nein_wie_offen ⟨0, 41, false, .offen, .rueckkehr⟩ 0 31).trans (by decide)

/-- OGH 10 ObS 10/19x (ECLI:AT:OGH0002:2019:0100OBS00010.19.0219.000): 32 Tage vereinbart (12. 5. bis 12. 6.
    2017), 28 Tage bezogen, ab welchem Tag nach der Geburt auch immer. Die vier Tage sind nach dem OGH wenige Tage
    (Eingabe `ja`); ohne diese Wertung bliebe die Sache offen. -/
theorem ueberhang_10ObS10_19x (beginn : Nat) :
    Familienzeit.pruefen ⟨beginn, beginn + 31, false, .ja, .rueckkehr⟩ beginn 28 = .ja ∧
    Familienzeit.pruefen ⟨beginn, beginn + 31, false, .offen, .rueckkehr⟩ beginn 28 = .offen := by
  have h : Familienzeit.ueberhang ⟨beginn, beginn + 31, false, .ja, .rueckkehr⟩ beginn 28 = 4 := by
    simp [Familienzeit.ueberhang]
  have h' : Familienzeit.ueberhang ⟨beginn, beginn + 31, false, .offen, .rueckkehr⟩ beginn 28 = 4 := h
  have hlt : ¬ beginn + 31 + 1 < beginn + 28 := by omega
  constructor <;> simp [Familienzeit.pruefen, h, h', hlt]

/-- Beispiel: dieselben Längen ab dem Tag 10 nach der Geburt gerechnet. -/
example : Familienzeit.pruefen ⟨10, 41, false, .ja, .rueckkehr⟩ 10 28 = .ja := (ueberhang_10ObS10_19x 10).1

/-- OGH 10 ObS 88/26b (ECLI:AT:OGH0002:2026:010OBS00088.26B.1020.000): Geburt am 22. 7. 2024, Familienzeit und
    Bezug 1. bis 31. 8. 2024 (Tage 10 bis 40), Wiederaufnahme erst am 21. 9. 2025. Die Unterbrechung endet für das
    Modell am vereinbarten Ende; die Wertung wird nicht gebraucht. Ausgewiesen: Fall ohne Überhang, das Ergebnis
    hängt nach `anschluss_unerheblich` nicht vom Verlauf ab; dass dieser nicht schadet, sagt die Entscheidung. -/
theorem spaetere_wiederaufnahme_10ObS88_26b :
    Familienzeit.pruefen ⟨10, 40, false, .offen, .geringfuegigUndKarenzen⟩ 10 31 = .ja := by decide

/-- OGH 10 ObS 68/26m (ECLI:AT:OGH0002:2026:010OBS00068.26M.1020.000): Geburt am 15. 11. 2024, Familienzeit und
    Bezug 19. 11. bis 18. 12. 2024 (Tage 4 bis 33). Ausgewiesen wie `spaetere_wiederaufnahme_10ObS88_26b`. -/
theorem wiedereinstellung_10ObS68_26m :
    Familienzeit.pruefen ⟨4, 33, false, .offen, .wiedereinstellungNachKurzem⟩ 4 30 = .ja := by decide

/-- Zum Fall 10 ObS 88/26b: Wer als letzten Tag der Unterbrechung den Tag vor der Wiederaufnahme eingibt (Tag 425,
    der 20. 9. 2025), bekommt bei offener Wertung `offen` (ein Beispiel, kein Allsatz), obwohl der Fall entschieden ist. `bisTag` ist das vereinbarte Ende der
    Familienzeit. -/
theorem bisTag_ist_das_vereinbarte_ende :
    Familienzeit.pruefen ⟨10, 425, false, .offen, .geringfuegigUndKarenzen⟩ 10 31 = .offen ∧
    Familienzeit.pruefen ⟨10, 40, false, .offen, .geringfuegigUndKarenzen⟩ 10 31 = .ja := by decide

/-- § 2 Abs 4: Schädliche Einkünfte während des Bezugs (andere Erwerbstätigkeit, Leistungen aus der
    Arbeitslosenversicherung, Entgeltfortzahlung wegen Krankheit) schließen die Familienzeit aus, auch wenn die
    Unterbrechung den ganzen Bezug deckt. -/
theorem schaedliche_einkuenfte_schliessen_aus :
    Familienzeit.pruefen ⟨0, 30, true, .ja, .rueckkehr⟩ 0 31 = .nein ∧
    Familienzeit.pruefen ⟨0, 30, false, .ja, .rueckkehr⟩ 0 31 = .ja := by decide

/-- RS0133930, RS0134454, 10 ObS 68/26m, 10 ObS 88/26b (ausgewiesen: das Ergebnis hängt nach der Definition nicht vom Anschluss ab): Karenz
    nach dem VKG, ein neuer Dienstgeber oder die beiden Verläufe von 2026 ändern nichts. -/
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
    (`## Spannungen`). Ist der Haushalt an einem Tag offen (`tageMitHaushalt` ist `none`), bleibt das Ergebnis offen,
    **außer** es steht schon fest, dass jede Entscheidung der offenen Tage denselben Ausgang gibt: Fehlt an einem Tag
    der Haushalt sicher, besteht er an einem anderen sicher, und ist das Fehlen nicht ungeplant (`ungeplant` ist `nein`), gebührt
    in jeder Entscheidung nichts (`haushaltGeplantLueckenhaft`; feststehend schlägt offen,
    `pruefen_nein_schlaegt_offen`). -/
def pruefen (f : Fall) : Ergebnis :=
  match hindernis f with
  | some .nichtModelliert => .nichtModelliert
  | some (.grund g) => .keinAnspruch g
  | some .offen => .offen
  | none =>
    match tageMitHaushalt f.tage with
    | none =>
      if f.ungeplant == .nein && f.tage.any (·.haushalt == .ja) && f.tage.any (·.haushalt == .nein) then
        .keinAnspruch .haushaltGeplantLueckenhaft
      else .offen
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

/-- Hilfssatz: Steht an einem Tag der Haushalt sicher fest (`ja`) und sind alle Tage entschieden, ist die Zahl der Tage mit
    Haushalt mindestens eins. -/
theorem tageMitHaushalt_pos (ts : List Tageslage) (k : Nat) (h : tageMitHaushalt ts = some k)
    (hj : ∃ t ∈ ts, t.haushalt = .ja) : 0 < k := by
  induction ts generalizing k with
  | nil => obtain ⟨t, ht, _⟩ := hj; simp at ht
  | cons t ts ih =>
    simp only [tageMitHaushalt] at h
    cases ht : t.haushalt <;> cases hr : tageMitHaushalt ts <;> simp [ht, hr] at h
    · omega
    · obtain ⟨u, hu, hu'⟩ := hj
      rcases List.mem_cons.mp hu with rfl | hu
      · simp [ht] at hu'
      · have := ih _ hr ⟨u, hu, hu'⟩; omega

/-- Hilfssatz: Steht an einem Tag fest, dass kein Haushalt besteht (`nein`), und sind alle Tage entschieden, sind es weniger
    Tage mit Haushalt als Tage der Liste. -/
theorem tageMitHaushalt_lt (ts : List Tageslage) (k : Nat) (h : tageMitHaushalt ts = some k)
    (hn : ∃ t ∈ ts, t.haushalt = .nein) : k < ts.length := by
  induction ts generalizing k with
  | nil => obtain ⟨t, ht, _⟩ := hn; simp at ht
  | cons t ts ih =>
    simp only [tageMitHaushalt] at h
    cases ht : t.haushalt <;> cases hr : tageMitHaushalt ts <;> simp [ht, hr] at h
    · obtain ⟨u, hu, hu'⟩ := hn
      rcases List.mem_cons.mp hu with rfl | hu
      · simp [ht] at hu'
      · have := ih _ hr ⟨u, hu, hu'⟩; simp; omega
    · have := tageMitHaushalt_le _ _ hr
      simp; omega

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
    | none => simp; split <;> simp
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
    | none => simp; split <;> simp
    | some k =>
      cases k with
      | zero => simp
      | succ k =>
        by_cases he : k + 1 = f.dauer
        · simp [he]
        · cases f.ungeplant <;> simp [he]

/-- **Satz (feststehend schlägt offen, Haushalt):** Sind alle festen Voraussetzungen und die Wertungen von
    Mittelpunkt, Vorbeschäftigung und Familienzeit entschieden (`hindernis f = none`), steht an einem Tag fest, dass kein
    Haushalt besteht, an einem anderen, dass einer besteht, und ist das Fehlen nicht ungeplant (`ungeplant` ist `nein`),
    gebührt nichts, gleich wie die übrigen Tage ausgehen, auch wenn an manchen die Wertung der Krankenhausaufenthalte
    offen ist: Bei jeder Entscheidung der offenen Tage fehlt der Haushalt an mindestens einem Tag und besteht an mindestens
    einem, also ist der Bezug lückenhaft (`haushaltGeplantLueckenhaft`). -/
theorem pruefen_nein_schlaegt_offen (f : Fall) (h : hindernis f = none)
    (hj : ∃ t ∈ f.tage, t.haushalt = .ja) (hn : ∃ t ∈ f.tage, t.haushalt = .nein)
    (hu : f.ungeplant = .nein) : pruefen f = .keinAnspruch .haushaltGeplantLueckenhaft := by
  have hl := hindernis_none_laenge f h
  unfold pruefen
  rw [h]
  cases ht : tageMitHaushalt f.tage with
  | none =>
    obtain ⟨t, ht1, ht2⟩ := hj
    obtain ⟨u, hu1, hu2⟩ := hn
    have e1 : f.tage.any (·.haushalt == .ja) = true :=
      List.any_eq_true.mpr ⟨t, ht1, by simp [ht2]⟩
    have e2 : f.tage.any (·.haushalt == .nein) = true :=
      List.any_eq_true.mpr ⟨u, hu1, by simp [hu2]⟩
    simp [hu, e1, e2]
  | some k =>
    have h1 := tageMitHaushalt_pos _ _ ht hj
    have h2 := tageMitHaushalt_lt _ _ ht hn
    cases k with
    | zero => omega
    | succ k =>
      have : ¬ (k + 1 = f.dauer) := by omega
      simp [this, hu]

/-- Beispiele zu `pruefen_nein_schlaegt_offen` (jede Fallunterscheidung von `pruefen` bei offenem Tag): `o` ist ein Tag mit offener
    Krankenhauswertung. Ein Tag ohne Haushalt, ein Tag mit Haushalt, ein offener Tag: Ist `ungeplant` `nein`, gebührt nichts
    (`haushaltGeplantLueckenhaft`), und das ist auch das Ergebnis, wenn man den offenen Tag mit `ja` oder mit `nein` entscheidet. Ist
    `ungeplant` `offen` oder `ja`, bleibt das Ergebnis offen: Je nach Entscheidung des offenen Tages gebühren 30 oder 29 Tage
    (anteilig oder `anteiligOderKeiner`) bzw. keine. Ohne einen sicheren Tag mit Haushalt (30 Tage ohne, ein offener) bleibt es
    offen, denn der offene Tag entscheidet zwischen `keinTagMitHaushalt` und `haushaltGeplantLueckenhaft`; ohne einen sicheren Tag
    ohne Haushalt (30 Tage mit, ein offener) ebenso, denn er entscheidet zwischen vollem Anspruch und Lücke. -/
theorem pruefen_offene_tage_beispiele :
    let o := Tageslage.mutterUndKindImKrankenhaus ⟨1, .offen, 240, 0⟩
    let ja := Tageslage.gemeinsamerHaushalt
    let nein := Tageslage.keinHaushalt
    let tage (x : Tageslage) := nein :: ja :: x :: List.replicate 28 ja
    o.haushalt = .offen ∧
    pruefen { beispiel (tage o) with ungeplant := .nein } = .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen { beispiel (tage ja) with ungeplant := .nein } = .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen { beispiel (tage nein) with ungeplant := .nein } = .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen { beispiel (tage o) with ungeplant := .offen } = .offen ∧
    pruefen { beispiel (tage o) with ungeplant := .ja } = .offen ∧
    pruefen { beispiel (tage ja) with ungeplant := .ja } = .anteilig 30 ∧
    pruefen { beispiel (tage nein) with ungeplant := .ja } = .anteilig 29 ∧
    pruefen { beispiel (List.replicate 30 nein ++ [o]) with ungeplant := .nein } = .offen ∧
    pruefen { beispiel (List.replicate 30 nein ++ [ja]) with ungeplant := .nein } =
      .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen { beispiel (List.replicate 30 nein ++ [nein]) with ungeplant := .nein } =
      .keinAnspruch .keinTagMitHaushalt ∧
    pruefen { beispiel (List.replicate 30 ja ++ [o]) with ungeplant := .nein } = .offen ∧
    pruefen { beispiel (List.replicate 30 ja ++ [ja]) with ungeplant := .nein } = .anspruch 31 ∧
    pruefen { beispiel (List.replicate 30 ja ++ [nein]) with ungeplant := .nein } =
      .keinAnspruch .haushaltGeplantLueckenhaft := by
  decide

/-- Wo der Grund schwankt, bleibt `pruefen` offen (**Lesart**, kein Verstoß gegen „feststehend schlägt offen“ im Sinn der Antwort,
    nur im Sinn des Grundes): Ist `mittelpunkt` offen und fehlt an allen Tagen der Haushalt, gibt `mittelpunkt = nein` den Grund
    `keinMittelpunkt`, `ja` den Grund `keinTagMitHaushalt`; das Ergebnis bleibt `offen`, weil der Ergebnistyp den Grund trägt und
    verschiedene Gründe verschiedene Ergebnisse sind. Ebenso bei einer offenen Einordnung der Leistung (`andere`) oder einer offenen
    Familienzeit. Dass in jeder Entscheidung kein Anspruch besteht, wäre eine Sicht ohne den Grund (Issue 824, Sicht `…W`,
    `## Befunde`). -/
theorem pruefen_grund_schwankt :
    let v := beispiel (List.replicate 31 .keinHaushalt)
    pruefen { v with mittelpunkt := .offen } = .offen ∧
    pruefen { v with mittelpunkt := .nein } = .keinAnspruch .keinMittelpunkt ∧
    pruefen { v with mittelpunkt := .ja } = .keinAnspruch .keinTagMitHaushalt ∧
    pruefen { v with vorbeschaeftigung := ⟨0, false, .andere⟩ } = .offen ∧
    pruefen { v with vorbeschaeftigung := ⟨0, false, .arbeitslosengeld⟩ } = .keinAnspruch .keineVorbeschaeftigung ∧
    pruefen { v with vorbeschaeftigung := ⟨0, false, .bildungsteilzeitgeld⟩ } = .keinAnspruch .keinTagMitHaushalt ∧
    pruefen { v with familienzeit := ⟨5, 37, false, .offen, .rueckkehr⟩ } = .offen ∧
    pruefen { v with familienzeit := ⟨5, 30, false, .offen, .rueckkehr⟩ } = .keinAnspruch .keineFamilienzeit := by
  decide

/-- Die Ergebnisse als Ordnung der Information (Schnittstelle `Grundlagen.WertungSchnittstelle`): `offen` wird durch jedes
    Ergebnis verfeinert; `anteiligOderKeiner n` durch `anteilig n` und durch `keinAnspruch .haushaltGeplantLueckenhaft`
    (genau die beiden Ausgänge, die es offen lässt, `## Spannungen`); jedes andere Ergebnis nur durch sich. Entschieden heißt:
    weder `offen` noch `anteiligOderKeiner`. Der Typ ist deshalb nicht flach (`Verfeinerbar.flach` reichte nicht, Issue 825). -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  ⟨fun a b => a = .offen ∨ a = b ∨
      ∃ n, a = .anteiligOderKeiner n ∧ (b = .anteilig n ∨ b = .keinAnspruch .haushaltGeplantLueckenhaft),
   fun a => a ≠ .offen ∧ ∀ n, a ≠ .anteiligOderKeiner n⟩

/-- **Satz (Ordnung der Ergebnisse):** Die Ordnung ist reflexiv, und entschiedene Ergebnisse sind maximal (Voraussetzung für
    `Grundlagen.WertungSchnittstelle.Monoton.bestimmt_bleibt` und `offen_gdw`). -/
theorem ergebnis_maximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal Ergebnis := by
  refine ⟨fun x => Or.inr (Or.inl rfl), fun x y hx hxy => ?_⟩
  rcases hxy with h | h | ⟨n, hn, _⟩
  · exact absurd h hx.1
  · exact h.symm
  · exact absurd hn (hx.2 n)

/-- Beispiele zur Ordnung: `offen` wird durch jedes Ergebnis verfeinert, `anteiligOderKeiner 30` durch `anteilig 30` und durch
    `keinAnspruch .haushaltGeplantLueckenhaft`, aber nicht durch `anteilig 29` und nicht durch `anspruch 30`; entschiedene
    Ergebnisse verfeinern nur sich selbst. -/
theorem ergebnis_ordnung_beispiele :
    open Grundlagen.WertungSchnittstelle in
    Verfeinerbar.Verfeinert Ergebnis.offen (Ergebnis.anspruch 31) ∧
    Verfeinerbar.Verfeinert (Ergebnis.anteiligOderKeiner 30) (Ergebnis.anteilig 30) ∧
    Verfeinerbar.Verfeinert (Ergebnis.anteiligOderKeiner 30) (Ergebnis.keinAnspruch .haushaltGeplantLueckenhaft) ∧
    ¬ Verfeinerbar.Verfeinert (Ergebnis.anteiligOderKeiner 30) (Ergebnis.anteilig 29) ∧
    ¬ Verfeinerbar.Verfeinert (Ergebnis.anteiligOderKeiner 30) (Ergebnis.anspruch 30) ∧
    ¬ Verfeinerbar.Verfeinert (Ergebnis.keinAnspruch .keinTagMitHaushalt) (Ergebnis.keinAnspruch .keineFamilienzeit) ∧
    ¬ Verfeinerbar.Entschieden Ergebnis.offen ∧ ¬ Verfeinerbar.Entschieden (Ergebnis.anteiligOderKeiner 3) ∧
    Verfeinerbar.Entschieden (Ergebnis.anteilig 3) := by
  open Grundlagen.WertungSchnittstelle in
  refine ⟨Or.inl rfl, Or.inr (Or.inr ⟨30, rfl, Or.inl rfl⟩), Or.inr (Or.inr ⟨30, rfl, Or.inr rfl⟩), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro (h | h | ⟨n, hn, h⟩) <;> simp_all <;> omega
  · rintro (h | h | ⟨n, hn, h⟩) <;> simp_all
  · rintro (h | h | ⟨n, hn, h⟩) <;> simp_all
  · exact fun h => h.1 rfl
  · exact fun h => h.2 3 rfl
  · exact ⟨by simp, by simp⟩

/-- **Satz (Monotonie in einer Richtung, Schnittstelle):** Entscheidet man die Wertung `ungeplant`, verfeinert sich das Ergebnis:
    `anteiligOderKeiner n` wird zu `anteilig n` oder zu `keinAnspruch .haushaltGeplantLueckenhaft`, `offen` bleibt oder
    entscheidet sich, Entschiedenes bleibt. (Die Monotonie in allen Wertungen des `Fall` ist nicht bewiesen, Issue 825.) -/
theorem pruefen_ungeplant_verfeinert (f : Fall) (u : Wertung) (h : Wertung.Verfeinert f.ungeplant u) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert (pruefen f) (pruefen { f with ungeplant := u }) := by
  have hh : hindernis { f with ungeplant := u } = hindernis f := rfl
  have ht : ({ f with ungeplant := u } : Fall).tage = f.tage := rfl
  have hd : ({ f with ungeplant := u } : Fall).dauer = f.dauer := rfl
  rcases h with h | h
  · -- `ungeplant` ist offen: nur `offen` und `anteiligOderKeiner n` hängen davon ab
    unfold pruefen
    rw [hh, ht, hd]
    cases hindernis f with
    | some x => cases x <;> exact Or.inr (Or.inl rfl)
    | none =>
      cases tageMitHaushalt f.tage with
      | none => simp [h]; exact Or.inl rfl
      | some k =>
        cases k with
        | zero => exact Or.inr (Or.inl rfl)
        | succ k =>
          by_cases he : k + 1 = f.dauer
          · simp [he]; exact Or.inr (Or.inl rfl)
          · simp only [he, ite_false, h]
            cases u with
            | ja => exact Or.inr (Or.inr ⟨k + 1, rfl, Or.inl rfl⟩)
            | nein => exact Or.inr (Or.inr ⟨k + 1, rfl, Or.inr rfl⟩)
            | offen => exact Or.inr (Or.inl rfl)
  · rw [← h]
    exact Or.inr (Or.inl rfl)

/-- **Gegenbeispiel (im Review zu Paket E1 ergänzt): `pruefen` ist in `mittelpunkt` und in der offenen Leistung `andere` nicht
    monoton.** `hindernis` prüft die Gründe der Reihe nach (Mittelpunkt, Vorbeschäftigung, Familienzeit) und hält bei einer
    offenen Wertung nicht an: Ist der Mittelpunkt offen und fehlt wegen Arbeitslosengelds die Vorbeschäftigung, lautet der Grund
    `keineVorbeschaeftigung`; entscheidet man den Mittelpunkt mit `nein`, lautet er `keinMittelpunkt`, das entschiedene Ergebnis
    ändert sich also. Ebenso bei einer offenen Leistung `andere` und verneinter Familienzeit: `keineFamilienzeit`, nach der
    Einordnung als Arbeitslosengeld `keineVorbeschaeftigung`. Der Satz `Monoton pruefen` (Issue 825) gilt daher nicht (anders als
    `pruefen_ungeplant_verfeinert` für `ungeplant`); die Gründe müssten aus dem Ergebnistyp (Sicht `…W`, Issue 824) oder das
    Ergebnis müsste bei einem offenen früheren Grund offen bleiben (das ändert entschiedene Ergebnisse, `## Spannungen`). -/
theorem pruefen_nicht_monoton :
    let v := beispiel (List.replicate 31 .gemeinsamerHaushalt)
    let a := { v with mittelpunkt := .offen, vorbeschaeftigung := ⟨0, false, .arbeitslosengeld⟩ }
    let b := { v with vorbeschaeftigung := ⟨0, false, .andere⟩, familienzeit := ⟨5, 35, true, .offen, .rueckkehr⟩ }
    pruefen a = .keinAnspruch .keineVorbeschaeftigung ∧
    pruefen { a with mittelpunkt := .nein } = .keinAnspruch .keinMittelpunkt ∧
    pruefen b = .keinAnspruch .keineFamilienzeit ∧
    pruefen { b with vorbeschaeftigung := ⟨0, false, .arbeitslosengeld⟩ } = .keinAnspruch .keineVorbeschaeftigung ∧
    ¬ Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert (pruefen a) (pruefen { a with mittelpunkt := .nein }) ∧
    ¬ Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert (pruefen b)
        (pruefen { b with vorbeschaeftigung := ⟨0, false, .arbeitslosengeld⟩ }) := by
  intro v a b
  have h1 : pruefen a = .keinAnspruch .keineVorbeschaeftigung := by decide
  have h2 : pruefen { a with mittelpunkt := .nein } = .keinAnspruch .keinMittelpunkt := by decide
  have h3 : pruefen b = .keinAnspruch .keineFamilienzeit := by decide
  have h4 : pruefen { b with vorbeschaeftigung := ⟨0, false, .arbeitslosengeld⟩ } =
      .keinAnspruch .keineVorbeschaeftigung := by decide
  refine ⟨h1, h2, h3, h4, ?_, ?_⟩
  · rw [h1, h2]; rintro (h | h | ⟨n, hn, _⟩) <;> simp_all
  · rw [h3, h4]; rintro (h | h | ⟨n, hn, _⟩) <;> simp_all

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

/-! ## Sicht ohne Grund `anspruchW` (Paket F2, Issues 824 und 825) -/

/-- Der Haushalt über alle Tage als Wertung, aus drei Abstraktionen der Tageswertungen: `pa` (mindestens ein Tag `ja`), `pb`
    (mindestens ein Tag `nein`), `pc` (mindestens ein Tag `offen`) und der Wertung `u` (`Fall.ungeplant`). Ohne offenen Tag (`pc` falsch)
    entscheidet `pruefen`: kein Tag `ja` heißt kein Anspruch, kein Tag `nein` voller Anspruch, beides anteilig oder nicht je nach `u`. Mit
    offenen Tagen steht nur fest, was in jeder Entscheidung dieser Tage gilt: Ein Tag `ja` und ein Tag `nein` heißt in jeder Entscheidung
    ein Teil der Tage (also `u`); nur Tage `ja` und offene heißt voller Anspruch oder `u`, also `ja` nur bei `u = ja`; nur Tage `nein`
    und offene heißt kein Tag mit Haushalt oder `u`, also `nein` nur bei `u = nein`; nur offene Tage lassen alles offen. -/
def haushaltAb (pa pb pc : Bool) (u : Wertung) : Wertung :=
  if pc then
    (if pa then (if pb then u else (if u = .ja then .ja else .offen))
     else (if pb then (if u = .nein then .nein else .offen) else .offen))
  else
    (if pa then (if pb then u else .ja) else .nein)

/-- **Die Tage als Wertung (Paket F2):** Besteht für die Tage `ws` (der Haushalt je Tag, `Tageslage.haushalt`) mit der Wertung `u`
    (`Fall.ungeplant`) ein Anspruch, voll oder anteilig, als `Wertung`? Gleich dem Ausgang von `pruefen`, wo alle Tage entschieden sind;
    mit offenen Tagen genau das, was in jeder Entscheidung dieser Tage gilt (`haushaltAb`). -/
def haushaltW (ws : List Wertung) (u : Wertung) : Wertung :=
  haushaltAb (decide (Wertung.ja ∈ ws)) (decide (Wertung.nein ∈ ws)) (decide (Wertung.offen ∈ ws)) u

/-- Hilfssatz: Die Abstraktionen verfeinern sich: Was `ja` oder `nein` ist, bleibt es, ein offener Tag wird entschieden (`pc` wird
    falsch, `pa` oder `pb` wahr), sonst ändert sich nichts. Dann verfeinert sich `haushaltAb`. -/
theorem haushaltAb_mono (pa pb pc pa' pb' pc' : Bool) (u u' : Wertung)
    (ha : pa = true → pa' = true) (hb : pb = true → pb' = true) (hc : pc' = true → pc = true)
    (ha' : pa' = true → pa = true ∨ pc = true) (hb' : pb' = true → pb = true ∨ pc = true)
    (hu : Wertung.Verfeinert u u') :
    Wertung.Verfeinert (haushaltAb pa pb pc u) (haushaltAb pa' pb' pc' u') := by
  unfold Wertung.Verfeinert at hu ⊢
  cases pa <;> cases pb <;> cases pc <;> cases pa' <;> cases pb' <;> cases pc' <;> cases u <;> cases u' <;>
    simp_all [haushaltAb]

/-- Hilfssatz: Ist `haushaltAb` offen, gibt es zwei Entscheidungen der offenen Tage und der Wertung `u` (jeweils die offenen Tage alle
    mit `x`, `u` mit `y`), die `ja` und `nein` ergeben. -/
private theorem ab_exakt : ∀ (pa pb pc : Bool) (u : Wertung), haushaltAb pa pb pc u = .offen →
    ∃ x1 y1 x2 y2 : Wertung,
      (x1 ≠ .offen ∧ y1 ≠ .offen ∧ x2 ≠ .offen ∧ y2 ≠ .offen) ∧ (u = .offen ∨ u = y1) ∧ (u = .offen ∨ u = y2) ∧
      haushaltAb (pa || (pc && decide (x1 = .ja))) (pb || (pc && decide (x1 = .nein))) false y1 = .ja ∧
      haushaltAb (pa || (pc && decide (x2 = .ja))) (pb || (pc && decide (x2 = .nein))) false y2 = .nein := by
  intro pa pb pc u h
  cases pa <;> cases pb <;> cases pc <;> cases u <;>
  first
    | exact absurd h (by decide)
    | exact ⟨.ja, .ja, .ja, .ja, by decide⟩
    | exact ⟨.ja, .ja, .ja, .nein, by decide⟩
    | exact ⟨.ja, .ja, .nein, .ja, by decide⟩
    | exact ⟨.ja, .ja, .nein, .nein, by decide⟩
    | exact ⟨.ja, .nein, .ja, .ja, by decide⟩
    | exact ⟨.ja, .nein, .ja, .nein, by decide⟩
    | exact ⟨.ja, .nein, .nein, .ja, by decide⟩
    | exact ⟨.ja, .nein, .nein, .nein, by decide⟩
    | exact ⟨.nein, .ja, .ja, .ja, by decide⟩
    | exact ⟨.nein, .ja, .ja, .nein, by decide⟩
    | exact ⟨.nein, .ja, .nein, .ja, by decide⟩
    | exact ⟨.nein, .ja, .nein, .nein, by decide⟩
    | exact ⟨.nein, .nein, .ja, .ja, by decide⟩
    | exact ⟨.nein, .nein, .ja, .nein, by decide⟩
    | exact ⟨.nein, .nein, .nein, .ja, by decide⟩
    | exact ⟨.nein, .nein, .nein, .nein, by decide⟩

/-- Die Tage (Wertungen je Tag) als Eingabe der Sicht: punktweise verfeinert. -/
inductive TageVerfeinert : List Wertung → List Wertung → Prop
  | nil : TageVerfeinert [] []
  | cons {w w' : Wertung} {ws ws' : List Wertung} :
      Wertung.Verfeinert w w' → TageVerfeinert ws ws' → TageVerfeinert (w :: ws) (w' :: ws')

/-- Die Verfeinerung der Tage ist reflexiv. -/
theorem TageVerfeinert.refl : ∀ ws : List Wertung, TageVerfeinert ws ws
  | [] => .nil
  | w :: ws => .cons (Wertung.verfeinert_refl w) (TageVerfeinert.refl ws)

/-- Die Tage als Eingabe der Sicht: punktweise verfeinert, entschieden heißt keine Wertung offen. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar (List Wertung) :=
  ⟨TageVerfeinert, fun l => ∀ w ∈ l, w ≠ .offen⟩

/-- Die offenen Tage mit `x` entscheiden. -/
def fuelle (x : Wertung) (ws : List Wertung) : List Wertung :=
  ws.map (fun w => if w = .offen then x else w)

/-- Das Entscheiden der offenen Tage ist eine Verfeinerung. -/
theorem fuelle_verfeinert (x : Wertung) (ws : List Wertung) : TageVerfeinert ws (fuelle x ws) := by
  induction ws with
  | nil => exact .nil
  | cons w ws ih =>
    refine .cons ?_ ih
    by_cases hw : w = .offen
    · simp [hw, Wertung.Verfeinert]
    · simp [hw, Wertung.Verfeinert]

/-- Hilfssatz: Nach dem Entscheiden mit `x` steht `y` (nicht offen) in der Liste, wenn es schon darin stand oder `x` gleich `y` ist und es
    offene Tage gab. -/
theorem mem_fuelle (x y : Wertung) (hy : y ≠ .offen) (ws : List Wertung) :
    y ∈ fuelle x ws ↔ y ∈ ws ∨ (x = y ∧ Wertung.offen ∈ ws) := by
  induction ws with
  | nil => simp [fuelle]
  | cons w ws ih =>
    have ih' : y ∈ ws.map (fun w => if w = .offen then x else w) ↔ y ∈ ws ∨ (x = y ∧ Wertung.offen ∈ ws) := ih
    simp only [fuelle, List.map_cons, List.mem_cons, ih']
    by_cases hw : w = .offen
    · subst hw; simp only [ite_true]; grind
    · simp only [hw, ite_false]; grind

/-- Hilfssatz: Nach dem Entscheiden ist kein Tag mehr offen. -/
theorem offen_nicht_mem_fuelle (x : Wertung) (hx : x ≠ .offen) (ws : List Wertung) :
    Wertung.offen ∉ fuelle x ws := by
  induction ws with
  | nil => simp [fuelle]
  | cons w ws ih =>
    have ih' : Wertung.offen ∉ ws.map (fun w => if w = .offen then x else w) := ih
    simp only [fuelle, List.map_cons, List.mem_cons, not_or]
    refine ⟨?_, ih'⟩
    by_cases hw : w = .offen
    · simp [hw, Ne.symm hx]
    · simp [hw, Ne.symm hw]

/-- Hilfssatz: Jeder Tag der verfeinerten Liste verfeinert einen Tag der ursprünglichen. -/
theorem TageVerfeinert.mem_vor {ws ws' : List Wertung} (h : TageVerfeinert ws ws') (w' : Wertung) (hw' : w' ∈ ws') :
    ∃ w ∈ ws, Wertung.Verfeinert w w' := by
  induction h with
  | nil => simp at hw'
  | cons hv _ ih =>
    rcases List.mem_cons.mp hw' with rfl | hm
    · exact ⟨_, List.mem_cons_self, hv⟩
    · obtain ⟨w, hw, hv'⟩ := ih hm
      exact ⟨w, List.mem_cons_of_mem _ hw, hv'⟩

/-- Hilfssatz: Jeder Tag der ursprünglichen Liste wird zu einem Tag der verfeinerten. -/
theorem TageVerfeinert.mem_nach {ws ws' : List Wertung} (h : TageVerfeinert ws ws') (w : Wertung) (hw : w ∈ ws) :
    ∃ w' ∈ ws', Wertung.Verfeinert w w' := by
  induction h with
  | nil => simp at hw
  | cons hv _ ih =>
    rcases List.mem_cons.mp hw with rfl | hm
    · exact ⟨_, List.mem_cons_self, hv⟩
    · obtain ⟨w', hw', hv'⟩ := ih hm
      exact ⟨w', List.mem_cons_of_mem _ hw', hv'⟩

/-- **Satz (Monotonie, Tage):** Entscheidet man offene Tage und `u`, verfeinert sich `haushaltW`. -/
theorem haushaltW_mono {ws ws' : List Wertung} {u u' : Wertung} (h : TageVerfeinert ws ws')
    (hu : Wertung.Verfeinert u u') : Wertung.Verfeinert (haushaltW ws u) (haushaltW ws' u') := by
  unfold haushaltW
  apply haushaltAb_mono _ _ _ _ _ _ u u'
  · intro ha
    have := of_decide_eq_true ha
    obtain ⟨w', hw', hv⟩ := h.mem_nach _ this
    have : w' = .ja := by rcases hv with hv | hv <;> simp_all
    simpa [this] using hw'
  · intro ha
    have := of_decide_eq_true ha
    obtain ⟨w', hw', hv⟩ := h.mem_nach _ this
    have : w' = .nein := by rcases hv with hv | hv <;> simp_all
    simpa [this] using hw'
  · intro ha
    have := of_decide_eq_true ha
    obtain ⟨w, hw, hv⟩ := h.mem_vor _ this
    have : w = .offen := by rcases hv with hv | hv <;> simp_all
    simpa [this] using hw
  · intro ha
    have := of_decide_eq_true ha
    obtain ⟨w, hw, hv⟩ := h.mem_vor _ this
    rcases hv with hv | hv
    · subst hv; right; simpa using hw
    · subst hv; left; simpa using hw
  · intro ha
    have := of_decide_eq_true ha
    obtain ⟨w, hw, hv⟩ := h.mem_vor _ this
    rcases hv with hv | hv
    · subst hv; right; simpa using hw
    · subst hv; left; simpa using hw
  · exact hu

/-- Hilfssatz: `haushaltW` nach dem Entscheiden der offenen Tage mit `x`, in den Abstraktionen. -/
theorem haushaltW_fuelle (x : Wertung) (hx : x ≠ .offen) (ws : List Wertung) (y : Wertung) :
    haushaltW (fuelle x ws) y =
      haushaltAb (decide (Wertung.ja ∈ ws) || (decide (Wertung.offen ∈ ws) && decide (x = .ja)))
        (decide (Wertung.nein ∈ ws) || (decide (Wertung.offen ∈ ws) && decide (x = .nein))) false y := by
  unfold haushaltW
  have h1 := mem_fuelle x .ja (by decide) ws
  have h2 := mem_fuelle x .nein (by decide) ws
  have h3 := offen_nicht_mem_fuelle x hx ws
  simp [h1, h2, h3, Bool.and_comm]

/-- **Satz (Exaktheit, Tage):** Ist `haushaltW` offen, gibt es zwei Entscheidungen der Tage und von `u` mit `ja` und mit `nein`. -/
theorem haushaltW_exakt : Grundlagen.WertungSchnittstelle.Exakt (fun q : List Wertung × Wertung => haushaltW q.1 q.2) := by
  rintro ⟨ws, u⟩ ho
  have h : haushaltW ws u = .offen := Decidable.of_not_not ho
  obtain ⟨x1, y1, x2, y2, ⟨hx1, hy1, hx2, hy2⟩, hu1, hu2, e1, e2⟩ :=
    ab_exakt _ _ _ _ h
  refine ⟨(fuelle x1 ws, y1), (fuelle x2 ws, y2), ⟨fuelle_verfeinert x1 ws, hu1⟩, ⟨fuelle_verfeinert x2 ws, hu2⟩, ?_, ?_, ?_⟩
  · show haushaltW (fuelle x1 ws) y1 ≠ .offen
    rw [haushaltW_fuelle x1 hx1, e1]; decide
  · show haushaltW (fuelle x2 ws) y2 ≠ .offen
    rw [haushaltW_fuelle x2 hx2, e2]; decide
  · show ¬ Wertung.Verfeinert (haushaltW (fuelle x1 ws) y1) (haushaltW (fuelle x2 ws) y2)
    rw [haushaltW_fuelle x1 hx1, e1, haushaltW_fuelle x2 hx2, e2]; decide

/-- Die Eingabe der Sicht als Wertungen: Mittelpunkt (Z 2), Vorbeschäftigung (Z 5), Familienzeit (Z 3), Haushalt je Tag und `ungeplant`;
    jede geht genau einmal ein. -/
abbrev Komp : Type := Wertung × Wertung × Wertung × (List Wertung × Wertung)

/-- **Die Sicht auf den Wertungen (Paket F2):** Anspruch, wenn die festen Voraussetzungen (`fest`) erfüllt sind und Mittelpunkt,
    Vorbeschäftigung, Familienzeit und der Haushalt ja sind (Kleene-`und`; jede der Wertungen geht einmal ein). -/
def anspruchK (fest : Bool) (p : Komp) : Wertung :=
  Wertung.und (Wertung.ofBool fest)
    (Wertung.und p.1 (Wertung.und p.2.1 (Wertung.und p.2.2.1 (haushaltW p.2.2.2.1 p.2.2.2.2))))

/-- **Satz (Monotonie):** Entscheidet man eine der Wertungen (oder offene Tage), verfeinert sich die Sicht. -/
theorem anspruchK_monoton (fest : Bool) : Grundlagen.WertungSchnittstelle.Monoton (anspruchK fest) := by
  rintro ⟨m, v, z, ws, u⟩ ⟨m', v', z', ws', u'⟩ ⟨hm, hv, hz, hw, hu⟩
  exact Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono hm (Wertung.und_mono hv (Wertung.und_mono hz (haushaltW_mono hw hu))))

/-- **Satz (Exaktheit):** Ist die Sicht offen, gibt es zwei Entscheidungen der Wertungen mit `ja` und mit `nein`. Aus
    `Exakt.prod_und`, `Exakt.ofBool_und` und `haushaltW_exakt`. -/
theorem anspruchK_exakt (fest : Bool) : Grundlagen.WertungSchnittstelle.Exakt (anspruchK fest) := by
  have hW : ∀ w : Wertung, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert w w := Wertung.verfeinert_refl
  have hL : ∀ q : List Wertung × Wertung, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert q q :=
    fun q => ⟨TageVerfeinert.refl _, Wertung.verfeinert_refl _⟩
  have hP : ∀ p : Wertung × (List Wertung × Wertung),
      Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert p p := fun p => ⟨hW _, hL _⟩
  have hQ : ∀ p : Wertung × Wertung × (List Wertung × Wertung),
      Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert p p := fun p => ⟨hW _, hP _⟩
  have h3 : Grundlagen.WertungSchnittstelle.Exakt
      (fun p : Wertung × (List Wertung × Wertung) => Wertung.und p.1 (haushaltW p.2.1 p.2.2)) :=
    Grundlagen.WertungSchnittstelle.Exakt.prod_und hW hL Grundlagen.WertungSchnittstelle.exakt_wertung haushaltW_exakt
  have h2 : Grundlagen.WertungSchnittstelle.Exakt
      (fun p : Wertung × Wertung × (List Wertung × Wertung) =>
        Wertung.und p.1 (Wertung.und p.2.1 (haushaltW p.2.2.1 p.2.2.2))) :=
    Grundlagen.WertungSchnittstelle.Exakt.prod_und hW hP Grundlagen.WertungSchnittstelle.exakt_wertung h3
  have h1 : Grundlagen.WertungSchnittstelle.Exakt
      (fun p : Wertung × Wertung × Wertung × (List Wertung × Wertung) =>
        Wertung.und p.1 (Wertung.und p.2.1 (Wertung.und p.2.2.1 (haushaltW p.2.2.2.1 p.2.2.2.2)))) :=
    Grundlagen.WertungSchnittstelle.Exakt.prod_und hW hQ
      Grundlagen.WertungSchnittstelle.exakt_wertung h2
  exact Grundlagen.WertungSchnittstelle.Exakt.ofBool_und fest h1

/-- **Satz (Vollständigkeit, Tage):** Sind alle Tage und `u` entschieden (`Entschieden` der Instanz `Verfeinerbar (List Wertung)` und
    des Paares), ist `haushaltW` entschieden. Das hält auch das `Entschieden` der Instanz fest. (Review Paket F2.) -/
theorem haushaltW_vollstaendig :
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun q : List Wertung × Wertung => haushaltW q.1 q.2) := by
  rintro ⟨ws, u⟩ ⟨hw, hu⟩
  have hc : decide (Wertung.offen ∈ ws) = false := by
    simp only [decide_eq_false_iff_not]
    exact fun h => hw _ h rfl
  show haushaltW ws u ≠ .offen
  have hu' : u ≠ .offen := hu
  unfold haushaltW
  rw [hc]
  cases decide (Wertung.ja ∈ ws) <;> cases decide (Wertung.nein ∈ ws) <;> cases u <;> simp_all [haushaltAb]

/-- **Satz (Vollständigkeit):** Sind alle Wertungen und alle Tage entschieden, ist die Sicht auf den Wertungen entschieden. -/
theorem anspruchK_vollstaendig (fest : Bool) : Grundlagen.WertungSchnittstelle.Vollstaendig (anspruchK fest) := by
  rintro ⟨m, v, z, ws, u⟩ ⟨hm, hv, hz, hws, hu⟩
  have hh : haushaltW ws u ≠ .offen := haushaltW_vollstaendig (ws, u) ⟨hws, hu⟩
  show anspruchK fest (m, v, z, ws, u) ≠ .offen
  have hm' : m ≠ .offen := hm
  have hv' : v ≠ .offen := hv
  have hz' : z ≠ .offen := hz
  unfold anspruchK
  cases fest <;> cases m <;> cases v <;> cases z <;> cases hx : haushaltW ws u <;> simp_all [Wertung.und, Wertung.ofBool]

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `List Wertung` (`haushaltW_vollstaendig`, `anspruchK_vollstaendig`). -/
example :
    let ws : List Wertung := [.ja]
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden ws ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (haushaltW ws .nein) ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (anspruchK true (.ja, .ja, .ja, ws, .nein)) := by
  have hws : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden ([Wertung.ja] : List Wertung) := by
    intro w hw; simp at hw; subst hw; decide
  have hq : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (([Wertung.ja] : List Wertung), Wertung.nein) :=
    ⟨hws, (fun h => by cases h)⟩
  have hk : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ((Wertung.ja, Wertung.ja, Wertung.ja, ([Wertung.ja] : List Wertung), Wertung.nein)) :=
    ⟨(fun h => by cases h), (fun h => by cases h), (fun h => by cases h), hws, (fun h => by cases h)⟩
  exact ⟨hws, haushaltW_vollstaendig _ hq, anspruchK_vollstaendig true _ hk⟩

/-- Die festen Voraussetzungen, die `hindernis` nach Länge der Tagesliste und Geburt prüft (Dauer, Rahmen, Antrag, Abs 2, Z 1, Z 6):
    Tatsachen, nie offen. -/
def festerRest (f : Fall) : Bool :=
  dauerZulaessig f.dauer && imRahmen f.beginn f.dauer && antragRechtzeitig f.einlangen && !f.schonBezogen &&
    !f.kinderbetreuungsgeld && f.familienbeihilfe && f.aufenthalt

/-- Die Wertungen eines Falls als Eingabe der Sicht. -/
def komponenten (f : Fall) : Komp :=
  (f.mittelpunkt, f.vorbeschaeftigung.erfuellt, f.familienzeit.pruefen f.beginn f.dauer,
    (f.tage.map Tageslage.haushalt, f.ungeplant))

/-- **Sicht ohne Grund `anspruchW` (Paket F2, Issue 824 und 825):** Besteht ein Anspruch auf den Familienzeitbonus, voll oder anteilig,
    als `Wertung`, ohne den Grund. `ja` bei `anspruch` und `anteilig`, `nein` bei `keinAnspruch`, auch wo `pruefen` wegen eines
    offenen Mittelpunkts, einer offenen Vorbeschäftigung oder offener Tage `offen` sagt, aber in jeder Entscheidung kein Anspruch
    besteht; `offen` bei `anteiligOderKeiner` und, wenn die Entscheidung der Wertungen verschieden ausgehen kann. Bei einer Geburt
    vor dem 1. November 2023 ist die Sicht `offen` (nicht modelliert); eine falsche Länge der Tagesliste ist `nein` (Eingabefehler,
    wie in `hindernis`). Ändert kein bestehendes Ergebnis. Anders als `pruefen` ist sie monoton in allen Wertungen, auch im
    Mittelpunkt und in der Leistung `andere` (`anspruchK_monoton`, `anspruchW_mittelpunkt_verfeinert`), weil der Grund nicht im
    Ergebnis steht. -/
def anspruchW (f : Fall) : Wertung :=
  if f.tage.length ≠ f.dauer then .nein
  else if !f.geburtNachOktober2023 then .offen
  else anspruchK (festerRest f) (komponenten f)

/-- Hilfssatz: `tageMitHaushalt` und die Abstraktionen der Tageswertungen: `none` genau bei einem offenen Tag; sonst gibt es genau dann einen Tag
    mit Haushalt, wenn die Zahl positiv ist, und einen Tag ohne, wenn sie unter der Länge liegt. -/
theorem tage_link (ts : List Tageslage) :
    (tageMitHaushalt ts = none ↔ Wertung.offen ∈ ts.map Tageslage.haushalt) ∧
    ∀ k, tageMitHaushalt ts = some k →
      (Wertung.ja ∈ ts.map Tageslage.haushalt ↔ 0 < k) ∧ (Wertung.nein ∈ ts.map Tageslage.haushalt ↔ k < ts.length) := by
  induction ts with
  | nil => simp [tageMitHaushalt]
  | cons t ts ih =>
    obtain ⟨ih1, ih2⟩ := ih
    constructor
    · cases ht : t.haushalt <;> cases hr : tageMitHaushalt ts <;> simp [tageMitHaushalt, ht, hr] at ih1 ⊢ <;> grind
    · intro k hk
      cases ht : t.haushalt <;> cases hr : tageMitHaushalt ts <;> simp [tageMitHaushalt, ht, hr] at hk
      all_goals
        obtain ⟨a, b⟩ := ih2 _ hr
        subst hk
        simp only [List.map_cons, List.mem_cons, List.length_cons, ht, reduceCtorEq, false_or, true_or]
        first
          | exact ⟨by simp, by rw [b]; constructor <;> intro h <;> omega⟩
          | exact ⟨a, by have := tageMitHaushalt_le ts _ hr; simp; omega⟩

/-- Hilfssatz: Kein Hindernis genau dann, wenn alle festen Voraussetzungen erfüllt sind und Mittelpunkt, Vorbeschäftigung und Familienzeit `ja` sind. -/
theorem hindernis_none_iff (f : Fall) : hindernis f = none ↔
    (f.tage.length = f.dauer ∧ f.geburtNachOktober2023 = true ∧ festerRest f = true ∧ f.mittelpunkt = .ja ∧
      f.vorbeschaeftigung.erfuellt = .ja ∧ f.familienzeit.pruefen f.beginn f.dauer = .ja) := by
  unfold hindernis festerRest
  cases hm : f.mittelpunkt <;> cases hv : f.vorbeschaeftigung.erfuellt <;>
    cases hz : f.familienzeit.pruefen f.beginn f.dauer <;> grind

/-- Hilfssatz: Ohne Hindernis ist die Sicht der Haushalt (alle anderen Voraussetzungen sind entschieden `ja`). -/
theorem anspruchW_none (f : Fall) (h : hindernis f = none) :
    anspruchW f = haushaltW (f.tage.map Tageslage.haushalt) f.ungeplant := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := (hindernis_none_iff f).1 h
  unfold anspruchW anspruchK komponenten
  simp only [h1, h2, h3, h4, h5, h6, ne_eq, not_true_eq_false, Bool.not_true, ite_false, Wertung.ofBool]
  generalize haushaltW (List.map Tageslage.haushalt f.tage) f.ungeplant = x
  cases x <;> rfl

/-- Hilfssatz: Bei einem festen Grund (auch einem entschiedenen `nein` der Wertungen) ist die Sicht `nein`. -/
theorem anspruchW_grund (f : Fall) (g : Grund) (h : hindernis f = some (.grund g)) : anspruchW f = .nein := by
  unfold hindernis at h
  unfold anspruchW anspruchK komponenten festerRest
  cases hm : f.mittelpunkt <;> cases hv : f.vorbeschaeftigung.erfuellt <;>
    cases hz : f.familienzeit.pruefen f.beginn f.dauer <;> grind [Wertung.und, Wertung.ofBool]

/-- Hilfssatz: Bei einer Geburt vor dem 1. November 2023 ist die Sicht offen. -/
theorem anspruchW_nichtModelliert (f : Fall) (h : hindernis f = some .nichtModelliert) : anspruchW f = .offen := by
  unfold hindernis at h
  unfold anspruchW
  grind

/-- **Satz (Sicht und Ergebnis):** Wo `pruefen` entscheidet, sagt die Sicht dasselbe: `ja` bei `anspruch` und `anteilig`, `nein` bei `keinAnspruch`.
    Bei `anteiligOderKeiner` und `nichtModelliert` ist sie `offen`. Wo `pruefen` `offen` sagt, kann die Sicht `ja`, `nein` oder `offen`
    sein. Die Sicht ist also nie gröber als das Ergebnis. -/
theorem anspruchW_wie_pruefen (f : Fall) :
    (∀ n, pruefen f = .anspruch n → anspruchW f = .ja) ∧
    (∀ n, pruefen f = .anteilig n → anspruchW f = .ja) ∧
    (∀ g, pruefen f = .keinAnspruch g → anspruchW f = .nein) ∧
    (∀ n, pruefen f = .anteiligOderKeiner n → anspruchW f = .offen) ∧
    (pruefen f = .nichtModelliert → anspruchW f = .offen) := by
  unfold pruefen
  cases hh : hindernis f with
  | some x =>
    cases x with
    | nichtModelliert => simp [anspruchW_nichtModelliert f hh]
    | grund g => simp [anspruchW_grund f g hh]
    | offen => simp
  | none =>
    have hw := anspruchW_none f hh
    have hl := hindernis_none_laenge f hh
    obtain ⟨hn, hk⟩ := tage_link f.tage
    simp only [hw, haushaltW]
    cases ht : tageMitHaushalt f.tage with
    | none =>
      have hoff : Wertung.offen ∈ f.tage.map Tageslage.haushalt := hn.1 ht
      by_cases hc : f.ungeplant == .nein && f.tage.any (·.haushalt == .ja) && f.tage.any (·.haushalt == .nein)
      · have hc' : (f.ungeplant == .nein && f.tage.any (·.haushalt == .ja) && f.tage.any (·.haushalt == .nein)) = true := hc
        obtain ⟨hu, hja, hnein⟩ : f.ungeplant = .nein ∧ Wertung.ja ∈ f.tage.map Tageslage.haushalt ∧
            Wertung.nein ∈ f.tage.map Tageslage.haushalt := by
          simp only [Bool.and_eq_true, beq_iff_eq, List.any_eq_true] at hc'
          obtain ⟨⟨hu, ⟨t1, ht1, h1⟩⟩, ⟨t2, ht2, h2⟩⟩ := hc'
          refine ⟨hu, List.mem_map.2 ⟨t1, ht1, ?_⟩, List.mem_map.2 ⟨t2, ht2, ?_⟩⟩
          · simpa using h1
          · simpa using h2
        simp only [hc, ↓reduceIte]
        refine ⟨fun n h => by simp at h, fun n h => by simp at h, fun g _ => ?_, fun n h => by simp at h,
          fun h => by simp at h⟩
        simp [hu, hja, hnein, hoff, haushaltAb]
      · simp [hc]
    | some k =>
      obtain ⟨hja, hnein⟩ := hk k ht
      have hoff : Wertung.offen ∉ f.tage.map Tageslage.haushalt := fun h => by
        have := hn.2 h; rw [ht] at this; cases this
      have hle := tageMitHaushalt_le f.tage k ht
      simp only [decide_eq_false hoff]
      cases k with
      | zero =>
        have h1 : ¬ Wertung.ja ∈ f.tage.map Tageslage.haushalt := by rw [hja]; omega
        simp [h1, haushaltAb]
      | succ k =>
        have h1 : Wertung.ja ∈ f.tage.map Tageslage.haushalt := by rw [hja]; omega
        by_cases he : k + 1 = f.dauer
        · have h2 : ¬ Wertung.nein ∈ f.tage.map Tageslage.haushalt := by rw [hnein]; omega
          simp [h1, h2, he, haushaltAb]
        · have h2 : Wertung.nein ∈ f.tage.map Tageslage.haushalt := by rw [hnein]; omega
          cases hu : f.ungeplant <;> simp [h1, h2, he, haushaltAb]

/-- **Satz (die Sicht ist nie gröber als das Ergebnis):** Ist `anspruchW` offen, ist `pruefen` `offen`, `nichtModelliert` oder
    `anteiligOderKeiner`. Wo `pruefen` entschieden ist (Anspruch, anteilig, kein Anspruch), ist auch die Sicht entschieden. -/
theorem anspruchW_offen_dann (f : Fall) (h : anspruchW f = .offen) :
    pruefen f = .offen ∨ pruefen f = .nichtModelliert ∨ ∃ n, pruefen f = .anteiligOderKeiner n := by
  obtain ⟨h1, h2, h3, _, _⟩ := anspruchW_wie_pruefen f
  cases hp : pruefen f with
  | anspruch n => have := h1 n hp; rw [h] at this; cases this
  | anteilig n => have := h2 n hp; rw [h] at this; cases this
  | anteiligOderKeiner n => exact Or.inr (Or.inr ⟨n, rfl⟩)
  | keinAnspruch g => have := h3 g hp; rw [h] at this; cases this
  | offen => exact Or.inl rfl
  | nichtModelliert => exact Or.inr (Or.inl rfl)

/-- **Satz (Monotonie in `ungeplant`, Fall):** Entscheidet man die Wertung `ungeplant`, verfeinert sich die Sicht (wie
    `pruefen_ungeplant_verfeinert` für `pruefen`). -/
theorem anspruchW_ungeplant_verfeinert (f : Fall) (u : Wertung) (h : Wertung.Verfeinert f.ungeplant u) :
    Wertung.Verfeinert (anspruchW f) (anspruchW { f with ungeplant := u }) := by
  unfold anspruchW
  dsimp only
  split
  · exact Wertung.verfeinert_refl _
  · split
    · exact Wertung.verfeinert_refl _
    · exact anspruchK_monoton _ _ _
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, TageVerfeinert.refl _, h⟩

/-- **Satz (Monotonie im Mittelpunkt, Fall):** Entscheidet man die Wertung `mittelpunkt`, verfeinert sich die Sicht. Das ist der Satz,
    den `pruefen` verfehlt (`pruefen_nicht_monoton`), weil dessen Ergebnis den Grund trägt. -/
theorem anspruchW_mittelpunkt_verfeinert (f : Fall) (m : Wertung) (h : Wertung.Verfeinert f.mittelpunkt m) :
    Wertung.Verfeinert (anspruchW f) (anspruchW { f with mittelpunkt := m }) := by
  unfold anspruchW
  dsimp only
  split
  · exact Wertung.verfeinert_refl _
  · split
    · exact Wertung.verfeinert_refl _
    · exact anspruchK_monoton _ _ _
        ⟨h, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, TageVerfeinert.refl _, Wertung.verfeinert_refl _⟩

/-- **Beispiel (Sicht `anspruchW`, jeder Ausgang):** Alle 31 Tage mit Haushalt: `ja` (`anspruch 31`). Alle ohne Haushalt: `nein`. Ein Tag
    ohne Haushalt und offen, ob das ungeplant war: `offen` (`anteiligOderKeiner 30`). Ergebnis offen, Sicht `nein`: Der Mittelpunkt ist
    offen, aber an allen Tagen fehlt der Haushalt (in jeder Entscheidung besteht kein Anspruch; `pruefen` sagt wegen des offenen Mittelpunkts
    `offen`). Ergebnis offen, Sicht `ja`: Ein Tag ohne Haushalt, ein offener Tag (Krankenhaus, offene Indikation), 29 Tage mit Haushalt,
    und das Fehlen war ungeplant: in jeder Entscheidung des offenen Tages gebühren 30 oder 31 Tage. Ergebnis offen, Sicht offen: 30 Tage
    mit Haushalt und ein offener Tag, Fehlen nicht ungeplant (voller Anspruch oder nichts). Eine Geburt vor dem 1. November 2023 ist nicht
    modelliert (`offen`). Im Gegensatz zu `pruefen` (`pruefen_nicht_monoton`) bleibt die Sicht `nein`, wenn man den Mittelpunkt
    entscheidet. -/
theorem anspruchW_beispiele :
    let o := Tageslage.mutterUndKindImKrankenhaus ⟨1, .offen, 240, 0⟩
    let ja := Tageslage.gemeinsamerHaushalt
    let nein := Tageslage.keinHaushalt
    let v := beispiel (List.replicate 31 ja)
    let a := { v with mittelpunkt := .offen, vorbeschaeftigung := ⟨0, false, .arbeitslosengeld⟩ }
    anspruchW (beispiel (List.replicate 31 ja)) = .ja ∧ pruefen (beispiel (List.replicate 31 ja)) = .anspruch 31 ∧
    anspruchW (beispiel (List.replicate 31 nein)) = .nein ∧
    pruefen (beispiel (List.replicate 31 nein)) = .keinAnspruch .keinTagMitHaushalt ∧
    anspruchW { beispiel (nein :: List.replicate 30 ja) with ungeplant := .offen } = .offen ∧
    pruefen { beispiel (nein :: List.replicate 30 ja) with ungeplant := .offen } = .anteiligOderKeiner 30 ∧
    pruefen { beispiel (List.replicate 31 nein) with mittelpunkt := .offen } = .offen ∧
    anspruchW { beispiel (List.replicate 31 nein) with mittelpunkt := .offen } = .nein ∧
    pruefen { beispiel (nein :: o :: List.replicate 29 ja) with ungeplant := .ja } = .offen ∧
    anspruchW { beispiel (nein :: o :: List.replicate 29 ja) with ungeplant := .ja } = .ja ∧
    pruefen { beispiel (o :: List.replicate 30 ja) with ungeplant := .nein } = .offen ∧
    anspruchW { beispiel (o :: List.replicate 30 ja) with ungeplant := .nein } = .offen ∧
    anspruchW { beispiel (List.replicate 31 ja) with geburtNachOktober2023 := false } = .offen ∧
    anspruchW a = .nein ∧ anspruchW { a with mittelpunkt := .nein } = .nein := by
  decide

end AustrianLawLean.FamZeitbG.Anspruch
