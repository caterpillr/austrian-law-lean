import AustrianLawLean.VersG.Begriff

/-!
# Anzeige, Veranstalter, Strafe, Auflösung (§§ 2, 4, 5, 13, 14, 19 VersG)

Fassung: RIS, 6. Dezember 2026, CC BY 4.0. VersG (Gesetzesnummer 10000249): § 2 (`NOR40193087`, ab
23. 5. 2017), § 4 (`NOR12004655`), § 5 (`NOR12004656`), § 13 (`NOR40193089`, ab 23. 5. 2017), § 14
(`NOR12004662`), § 19 (`NOR40139171`, ab 1. 9. 2012).

Zitate:
* **§ 2 Abs 1 VersG:** „Wer eine Volksversammlung oder überhaupt eine allgemein zugängliche Versammlung ohne
  Beschränkung auf geladene Gäste veranstalten will, muß dies wenigstens 48 Stunden vor der beabsichtigten
  Abhaltung unter Angabe des Zweckes, des Ortes und der Zeit der Versammlung der Behörde (§ 16)
  schriftlich anzeigen. Die Anzeige muß spätestens 48 Stunden vor dem Zeitpunkt der beabsichtigten
  Versammlung bei der Behörde einlangen.“
* **§ 2 Abs 1a VersG:** „Gemäß Abs. 1 anzuzeigen ist auch die beabsichtigte Teilnahme von Vertretern
  ausländischer Staaten, internationaler Organisationen und anderer Völkerrechtssubjekte. In diesem Fall
  muss die Anzeige spätestens eine Woche vor dem Zeitpunkt der beabsichtigten Versammlung bei der Behörde
  (§ 16) einlangen.“
* **§ 2 Abs 2 VersG:** „Die Behörde hat auf Verlangen über die Anzeige sofort eine Bescheinigung zu
  erteilen. Die Anzeige unterliegt keiner Stempelgebühr.“
* **§ 4 VersG:** „Versammlungen der Wähler zu Wahlbesprechungen, dann zu Besprechungen mit den gewählten
  Abgeordneten sind von den Bestimmungen dieses Gesetzes ausgenommen, wenn sie zur Zeit der ausgeschriebenen
  Wahlen und nicht unter freiem Himmel abgehalten werden.“
* **§ 5 VersG:** „Ferner sind öffentliche Belustigungen, Hochzeitszüge, volksgebräuchliche Feste oder
  Aufzüge, Leichenbegängnisse, Prozessionen, Wallfahrten und sonstige Versammlungen oder Aufzüge zur
  Ausübung eines gesetzlich gestatteten Kultus, wenn sie in der hergebrachten Art stattfinden, von den
  Bestimmungen dieses Gesetzes ausgenommen.“
* **§ 13 VersG:** „(1) Wenn eine Versammlung gegen die Vorschriften dieses Gesetzes veranstaltet wird, so
  ist sie von der Behörde (§§ 16 Abs. 1 und 17) zu untersagen und nach Umständen aufzulösen. (2) Desgleichen
  ist die Auflösung einer, wenngleich gesetzmäßig veranstalteten Versammlung vom Abgeordneten der Behörde
  oder, falls kein solcher entsendet wurde, von der Behörde zu verfügen, wenn sich in der Versammlung
  gesetzwidrige Vorgänge ereignen oder wenn sie einen die öffentliche Ordnung bedrohenden Charakter
  annimmt.“
* **§ 14 Abs 1 VersG:** „Sobald eine Versammlung für aufgelöst erklärt ist, sind alle Anwesenden
  verpflichtet, den Versammlungsort sogleich zu verlassen und auseinanderzugehen.“
* **§ 19 VersG:** „Übertretungen dieses Gesetzes sind, insofern darauf das allgemeine Strafgesetz keine
  Anwendung findet, von der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die
  Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, aber von der
  Landespolizeidirektion, mit Arrest bis zu sechs Wochen oder mit Geldstrafe bis zu 720 Euro zu ahnden.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Frist: stundengenau, nicht tagesgenau.** „48 Stunden“ und „spätestens 48 Stunden vor dem Zeitpunkt der
beabsichtigten Versammlung […] einlangen“ sind nach dem Wortlaut Stunden vor dem beabsichtigten Zeitpunkt
und gerechnet bis zum Einlangen bei der Behörde (nicht bis zur Aufgabe zur Post). Das Modell rechnet in
Minuten (`rechtzeitig`). § 2 Abs 1a verlangt bei Teilnahme ausländischer Völkerrechtssubjekte „eine Woche“,
im Modell 168 Stunden. **Strafen:** § 19 nennt „Arrest bis zu sechs Wochen“ (im Modell 42 Tage) oder
„Geldstrafe bis zu 720 Euro“; die Fassung ab 1. 9. 2012 ist die geltende. Die Strafe trifft nur, „insofern
darauf das allgemeine Strafgesetz keine Anwendung findet“ (nicht modelliert).

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen.

* **Anzeige und Inhalt.** VfGH 12. 10. 1965, B30/65 (VfSlg 5087/1965, Rechtssatz `JFR_19651012_65B00030_01`):
  „Eine Anzeige, die die in § 2 des VersammlungsG vorgeschriebenen Angaben nicht enthält, leidet nicht bloß
  an einem behebbaren Formgebrechen; es liegt vielmehr eine Anzeige gemäß § 2 des VersammlungsG nicht vor.“
* **Einlangen.** VwGH 4. 11. 1992, 91/01/0206 (Rechtssatz `JWR_1991010206_19921104X01`): Die Bezirkshauptmannschaft
  hielt ihr Fernschreibgerät auch außerhalb der Amtsstunden betriebsbereit; „Die Frist nach § 2 Abs 1
  VersammlungsG wurde daher eingehalten, auch wenn das Fernschreiben außerhalb der Amtsstunden bei der Beh
  einlangte.“ Das stützt, dass es auf den Zeitpunkt des Einlangens ankommt, nicht auf die Amtsstunden;
  gesagt ist es für diesen Fall (Fernschreiben), nicht allgemein. Zum Fristende an einem Samstag, Sonntag oder
  Feiertag (§ 33 Abs 2 AVG) wurde keine Entscheidung gefunden. § 32 Abs 1 AVG regelt nur nach Tagen
  bestimmte Fristen, keine Stundenfristen.
  **Issue #105, teilweise: Berechnung der 48 Stunden.** Wortlaut § 33 AVG (`NOR40254631`): „(1) Beginn und Lauf
  einer Frist werden durch Samstage, Sonntage oder gesetzliche Feiertage nicht behindert. (2) Fällt das Ende
  einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste
  Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“ § 33 Abs 2 spricht vom
  „Ende einer Frist“; die Anzeigefrist des § 2 VersG ist rückwärts vom Beginn der Versammlung gerechnet, ein
  „letzter Tag der Frist“ im Sinn des Abs 2 ist dort nicht ohne Weiteres gegeben (eigene Lesart, keine
  Entscheidung). Eine Entscheidung des VwGH, VfGH oder eines Landesverwaltungsgerichts, die die 48 Stunden des
  § 2 Abs 1 VersG nach den §§ 32, 33 AVG berechnet oder eine Stundenfrist oder Rückwärtsfrist des AVG behandelt,
  wurde nicht gefunden (RIS-Abfragen am 9. 12. 2026: Judikatur VwGH und VfGH mit den Suchworten „Stundenfrist“,
  „Rückwärtsfrist“, „Fristenberechnung Stunden“; Normabfrage VwGH „AVG §33“ mit 523 Treffern, deren Rechtssätze
  zu Abs 2 nur Tagesfristen und Fristen nach Wochen oder Monaten betreffen, etwa VwGH 23. 10. 2020, Ra 2020/02/0206,
  `JWR_2020020206_20201023L01`: Einspruchsfrist, die an einem Feiertag geendet hätte, endet „gemäß § 33 Abs. 2 AVG am
  nächsten Tag“; LVwG-Entscheidungen zur Anzeige nach § 2 VersG, etwa LVwG Wien 8. 1. 2026, VGW-103/100/17101/2025,
  nennen die Frist nur im Gesetzeswortlaut). **Materialien** (binden Gerichte nicht): Initiativantrag 2063/A XXV. GP,
  S. 3, „Zu Z 1 (§ 2 Abs. 1)“ (von parlament.gv.at gelesen): „Die Verlängerung der Frist findet seinen Grund
  darin, dass die Behörde zum einen für die Prüfung der Anzeige und zum anderen für vorbereitende, organisatorische
  Maßnahmen im eigenen Bereich ausreichend Zeit benötigt.“ Zur Berechnung (Wochenende, Feiertag, Erreichbarkeit der
  Behörde) steht dort nichts; der Zweck (Vorbereitungszeit der Behörde) spräche eher für durchlaufende Stunden, das ist
  eine Schlussfolgerung aus den Materialien, keine Aussage von ihnen. Ebenso der Ausschussbericht 1610 BlgNR XXV. GP.
  Das Modell rechnet deshalb durchlaufend in Minuten (`issue105_samstag_11_uhr_zu_spaet`).
* **Veranstalter und Strafbarkeit.** VwGH 8. 4. 2024, Ro 2024/01/0001 (Rechtssätze 2, 3, 5 und 6;
  `JWR_2024010001_20240408J02`, `J03`, `J05`, `J06`; Stammrechtssätze aus VwGH 22. 3. 2018, Ra 2017/01/0359):
  „Veranstalter einer Versammlung im Sinne des VersG ist eine natürliche oder juristische Person, die die
  Versammlung einberuft, also zu ihr einlädt oder sie organisiert“; „Den Veranstalter trifft die - durch
  § 19 VersG verwaltungsstrafrechtlich sanktionierte - Pflicht, die Versammlung gemäß § 2 Abs. 1 VersG
  anzuzeigen“; „Die bloße Teilnahme an einer nicht ordnungsgemäß angezeigten Versammlung ist nicht nach
  § 19 VersG strafbar“; und die Annahme, bei fehlendem Veranstalter könnten sämtliche Teilnehmer „gleichsam
  als Veranstalter "im Kollektiv"“ belangt werden, „findet weder im Gesetz noch in der Rechtsprechung des
  VwGH eine Grundlage“. Ebenso VfGH 26. 6. 2024, E3792/2023 (Rechtssatz `JFR_20240626_23E03792_01`): Aus der
  Nichtfeststellbarkeit eines Veranstalters könne „keinesfalls zwingend und quasi automatisch die
  Schlussfolgerung gezogen werden, dass im Zweifel stets alle Versammlungsteilnehmer zu Veranstaltern
  werden“ (dort vier Teilnehmer).
* **Spontanversammlung.** VfGH 30. 11. 1995, B2229/94 (VfSlg 14366/1995, Rechtssatz
  `JFR_10048870_94B02229_01`): „Auch sogenannte Spontanversammlungen (etwa solche, deren fristgerechte
  Anzeige - §2 Abs1 VersammlungsG - bei der Behörde unmöglich ist, ohne den Versammlungszweck zu
  gefährden) sind als Versammlungen iS des VersammlungsG zu qualifizieren“. Ob die Anzeigepflicht bei
  einer Spontanversammlung entfällt oder die unterlassene Anzeige straflos bleibt, sagt dieser Rechtssatz
  nicht. Im Entscheidungstext (`JFT_10048870_94B02229_00`) heißt es nur: „Ob in Ansehung der
  Verwaltungsübertretung der Unterlassung der Versammlungsanzeige (§2 iVm §19 VersG) ein
  Schuldausschließungs- oder Rechtfertigungsgrund vorliegt, wird im jeweiligen Einzelfall zu beurteilen
  sein.“ Das Modell lässt es deshalb offen (`offenSpontanversammlung`). VwGH 15. 10. 2009, 2007/09/0307 (Rechtssatz `JWR_2007090307_20091015X04`) hebt eine Strafe auf,
  weil sich die Behörde mit dem Vorbringen einer Spontanversammlung nicht auseinandergesetzt und
  „keinerlei Abwägung zwischen der Schwere der Grundrechtsbeeinträchtigung einerseits und dem Gewicht der
  öffentlichen Ordnung vorgenommen“ hatte (dort ging es um Lärm durch Ausrufe, nicht um die Anzeige).
  **Materialien zur 48-Stunden-Frist** (Initiativantrag 2063/A XXV. GP, S. 3, „Zu Z 1 (§ 2 Abs. 1)“, zu
  BGBl. I Nr. 63/2017, von parlament.gv.at gelesen): „Davon unberührt bleibt, dass es sogenannte
  Spontanversammlungen, wie sie bereits in der Judikatur ihren Niederschlag gefunden haben, geben kann und
  diese nicht an die 48-Stunden-Frist gebunden sein sollen.“ Das sagt, dass die Frist für Spontanversammlungen
  nicht gelten soll; ob eine unterlassene Anzeige straflos ist und welche kürzere Anzeige verlangt wird, sagt
  der Text nicht. **VwGH 22. 3. 2018, Ra 2017/01/0359** (Entscheidungstext, Rn 14 und 15): Spontanversammlungen
  sind „solche Versammlungen […], die sich ohne vorherige Einladung oder sonstige Absprache bilden“; „Nach der
  Rechtsprechung des Verfassungsgerichtshofes liegt eine Spontanversammlung darüber hinaus auch dann vor, wenn
  die fristgerechte Anzeige nach § 2 Abs. 1 VersG bei der Behörde unmöglich ist, ohne den Versammlungszweck zu
  gefährden“ (der VwGH gibt hier die Rechtsprechung des VfGH, VfSlg 14.366/1995, wieder). Ob eine vorlag, ließ
  sich dort nicht beurteilen (Rn 16), die Strafbarkeit wurde nicht entschieden (die Bestrafung scheiterte an der
  Veranstaltereigenschaft; auf die Rechtfertigung nach § 6 VStG ging der VwGH ausdrücklich nicht ein, Rn 26). Der
  Fall betraf noch die Frist von 24 Stunden. **Landesverwaltungsgerichte** (bindet Höchstgerichte
  nicht): LVwG Tirol 5. 5. 2025, LVwG-2025/47/0557-3, und LVwG Niederösterreich 29. 8. 2025, LVwG-S-855/001-2025,
  prüfen bei einem Einwand „Spontanversammlung“ einen Schuldausschließungs- oder Rechtfertigungsgrund und verneinen
  ihn in beiden Fällen; beide Beschwerden wurden abgewiesen. Tirol hielt die Versammlung (keine Einladung,
  spontaner Entschluss) für eine Spontanversammlung und verneinte den Grund gleichwohl („Aus Sicht des erkennenden
  Gerichts lag keine Gefährdung des Versammlungszwecks vor“). Niederösterreich nennt § 6 VStG: das Unterlassen der
  Anzeige könne gerechtfertigt sein, „wenn es unbedingt notwendig ist, um die Versammlung in der beabsichtigten Weise
  durchzuführen“; dort hatte der Veranstalter schon am Vorabend zur Versammlung aufgerufen; das Gericht
  verneinte, dass das Unterlassen der Anzeige durch den Versammlungszweck gerechtfertigt war („im Sinne der zitierten
  Rechtsprechung zu Spontanversammlungen“), und stellte nicht fest, dass eine Spontanversammlung vorlag. Eine Entscheidung, die
  eine unterlassene Anzeige einer echten Spontanversammlung für straflos erklärt, wurde nicht gefunden.
  **VfGH 20. 9. 2012, B1436/2010** (Rechtssatz `JFR_20120920_10B01436_01`, Entscheidungstext `JFT_20120920_10B01436_00`, Abschnitt 1.3.1):
  Bei einer „nicht angemeldeten "Spontanversammlung"“ gegen einen Ball in der Hofburg unterfalle diese „dem Schutzbereich der
  Versammlungsfreiheit“; ihre Auflösung sah der VfGH als nicht zu beanstanden an, weil die Behörde „in nachvollziehbarer Weise“
  eine „Gefährdung der öffentlichen Sicherheit“ annahm. Die Entscheidung stützt die Auflösung also auf die Gefährdung, nicht auf die
  fehlende Anzeige, und sagt zur Strafbarkeit nach § 19 nichts. Eine Verletzung der Versammlungsfreiheit durch Bestrafung der
  unterlassenen Anzeige einer Spontanversammlung hat der VfGH in den gefundenen Entscheidungen (VfGH-Volltextsuche
  „Spontanversammlung“, VwGH ebenso, Stand 9. 12. 2026) nicht ausgesprochen. Issue #104, teilweise: Die Strafbarkeit bleibt offen.
* **Ausnahme für Kultus (§ 5).** LVwG Wien 7. 1. 2026, VGW-103/100/17094/2025 (Entscheidungstext; Landesverwaltungsgericht,
  bindet den VfGH und VwGH nicht): Eine angezeigte Gebetswache vor einem Ambulatorium ist eine Versammlung, aber
  keine „in der hergebrachten Art“ stattfindende Kultusversammlung; „Allerdings sind Versammlungen oder Aufzüge
  zur Ausübung eines gesetzlich gestatteten Kultus, wenn sie in der hergebrachten Art stattfinden, gemäß § 5
  VersG von den Bestimmungen des VersG ausgenommen.“ Zu § 4 wurde keine Rechtsprechung gefunden.
* **Auflösung und Anzeigepflicht.** VwGH 29. 3. 2004, 98/01/0213 (Rechtssatz `JWR_1998010213_20040329X04`): „Wie
  sich aus § 13 Abs. 1 VersammlungsG 1953 ergibt, kann die Auflösung einer bereits im Gang befindlichen, gegen
  die Vorschriften des VersammlungsG 1953 verstoßenden Versammlung nur "nach Umständen" verfügt werden.“ Und:
  „Liegen solche Umstände nicht vor, ist die Verletzung der Anzeigepflicht (nur) durch die im § 19
  VersammlungsG 1953 vorgesehene Strafe sanktioniert.“ Für die Untersagung siehe `## Spannungen`.
* **Verlassen des Versammlungsortes.** VfGH 20. 9. 2012, B1359/11 (Rechtssatz `JFR_09879080_11B01359_01`):
  „Somit gelten auch Personen, die nicht - im engen Sinn - Versammlungsteilnehmer sind, sondern bloß den
  Ablauf beobachten und/oder dokumentieren oder kommentieren als "Anwesende" und zählen daher zum
  Adressatenkreis des §14 VersammlungsG.“

## Spannungen

### Eine versäumte Anzeige allein trägt weder Untersagung noch Auflösung
**Art:** Einschränkung

**Wortlaut:** § 13 Abs 1 VersG „Wenn eine Versammlung gegen die Vorschriften dieses Gesetzes veranstaltet
wird, so ist sie von der Behörde (§§ 16 Abs. 1 und 17) zu untersagen und nach Umständen aufzulösen.“
(`NOR40193089`); die Anzeige nach § 2 Abs 1 ist eine solche Vorschrift. Die Untersagung ist nach dem Wortlaut
zwingend („ist ... zu untersagen“); nur für die Auflösung steht „nach Umständen“ im Gesetz.

**Rechtsprechung:** VfGH 30. 11. 1995, B2229/94 (VfSlg 14366/1995): „Die Mißachtung der Anzeigepflicht allein
rechtfertigt die Auflösung einer Versammlung noch nicht. Liegt nicht einer der im Art11 Abs2 EMRK
angeführten Umstände vor, so ist sie weder vor ihrem Beginn (bescheidmäßig) zu untersagen, noch ist nach
ihrem Beginn ihre Weiterführung (durch verfahrensfreien Verwaltungsakt) zu verbieten.“ Und: „Die Umstände,
die zur Verletzung der Anzeigepflicht hinzuzutreten haben, damit eine Versammlungsauflösung gesetzmäßig
ist, müssen so geartet sein, daß ohne diese Maßnahme eines der in der zitierten Konventionsnorm
aufgezählten Schutzgüter gefährdet wäre.“

**Modell:** Die Einschränkung ist eine verfassungskonforme Auslegung des § 13 Abs 1 im Licht des Art 11 Abs 2
EMRK. Das Modell kennt beide Lesarten (`massnahmeNachWortlaut`, `massnahmeNachRechtsprechung`) und
folgt für die Frage, ob die Behörde eingreifen darf, der Rechtsprechung. `massnahme...` fasst Untersagung
und Auflösung zusammen. `nur_anzeigemangel_spannung` zeigt den Unterschied am Fall, dass nur die Anzeige
fehlt: Der Wortlaut (Untersagung zwingend, Auflösung „nach Umständen“, hier als zulässig gelesen) sagt
`true`, die Rechtsprechung `false`; für die Auflösung allein lässt schon der Wortlaut Raum, den VfGH und
VwGH (98/01/0213) mit dem Maßstab des Art 11 Abs 2 EMRK füllen. Fall 7.2 (Variante C) behandelt dasselbe an
der Untersagung.

## Befunde

* **Auf die Minute (`frist_auf_die_minute`):** Langt die Anzeige genau 48 Stunden vor Beginn ein, ist sie
  rechtzeitig, eine Minute später nicht. Ein Kalendertag-Maßstab wäre großzügiger: Eine Anzeige am Montag
  20:00 für Mittwoch 18:00 liegt zwei Kalendertage davor, ist aber 46 Stunden vorher und damit zu spät
  (`kalendertage_reichen_nicht`). Umgekehrt ist jede rechtzeitige Anzeige mindestens zwei Kalendertage
  vorher (`rechtzeitig_impliziert_zwei_kalendertage`).
* **Eine Woche für Völkerrechtssubjekte (`eine_woche_strenger`):** Wer die Wochenfrist einhält, hat auch die
  48-Stunden-Frist eingehalten, nicht umgekehrt.
* **Ohne die Angaben keine Anzeige (`unvollstaendige_anzeige_nie_ordnungsgemaess`):** Fehlen Zweck, Ort oder
  Zeit, liegt nach B30/65 gar keine Anzeige vor, gleich wie früh sie einlangt.
* **Nur der Veranstalter ist wegen der unterlassenen Anzeige strafbar (`nur_veranstalter_strafbar`):**
  Teilnehmer und Beobachter nicht (VwGH Ro 2024/01/0001). Wer ordnungsgemäß angezeigt hat, ist nie strafbar
  (`angezeigt_nie_strafbar`).
* **Spontanversammlung offen (`spontan_bleibt_offen`):** Ist die fristgerechte Anzeige ohne Gefährdung des
  Zwecks unmöglich, liefert das Modell weder „strafbar“ noch „straflos“, sondern `offenSpontanversammlung`:
  Es wurde keine Entscheidung gefunden, die die Strafbarkeit der unterlassenen Anzeige einer
  Spontanversammlung entscheidet. VfGH B2229/94 sagt, dass sie Versammlungen sind, und überlässt es im
  Entscheidungstext dem Einzelfall, ob ein Schuldausschließungs- oder Rechtfertigungsgrund vorliegt.
  Die Materialien zu BGBl. I Nr. 63/2017 (IA 2063/A XXV. GP) wollen Spontanversammlungen nicht an die
  48-Stunden-Frist binden; die Landesverwaltungsgerichte behandeln die Frage als Rechtfertigung nach § 6 VStG im
  Einzelfall (siehe oben). Das Modell bleibt deshalb bei `offenSpontanversammlung`.
* **Strafrahmen (`paragraph19_strafrahmen`):** Geldstrafe bis 720 Euro, Arrest bis sechs Wochen.
* **Verlassenspflicht trifft alle Anwesenden (`verlassenspflicht_alle_anwesenden`):** auch Beobachter
  (VfGH B1359/11), sobald die Versammlung aufgelöst ist.

**Annahmen:** (1) Zeitpunkte sind Minuten seit einem beliebigen Bezugspunkt. Das Gesetz sagt „Stunden“; die Minute ist die
Genauigkeit des Modells. § 32 Abs 1 AVG (nach Tagen bestimmte Fristen) passt nicht auf eine Stundenfrist; ob § 33
Abs 2 AVG (Fristende an Samstag, Sonntag oder Feiertag) auf die rückwärts gerechnete Anzeigefrist angewendet
wird, ist offen (keine Entscheidung gefunden, Issue #105, teilweise), das Modell wendet es nicht an. (2) Ob eine Anzeige die Angaben
enthält und ob eine Spontanversammlung vorliegt, ist Eingabe. (3) § 4 wird so gelesen, dass die Bedingung
(„zur Zeit der ausgeschriebenen Wahlen und nicht unter freiem Himmel“) für beide Arten von Versammlungen
gilt; der Wortlaut lässt auch eine engere Lesart zu. Dazu wurde keine Rechtsprechung abgefragt.

## Nicht modelliert

* Die Zuständigkeit der Behörden (§ 16), Untersagung nach § 6 (Fall 7.2), § 6 Abs 2 (politische Tätigkeit
  von Drittstaatsangehörigen), Bannmeile und Schutzbereich (§ 7, § 7a), Waffenverbot (§ 9), Ordner (§ 11),
  Bestrafung wegen Nichtverlassens nach § 14 iVm § 19 (nur die Pflicht ist modelliert), § 19a (Gericht).
* Das Einlangen außerhalb der Amtsstunden im Allgemeinen (VwGH 91/01/0206 betrifft ein Fernschreiben), die
  Bescheinigung (§ 2 Abs 2), die Wiedergabe des Programms im Einzelnen, die Anzeige nach § 86 StVO
  (`StVO.Verkehrsfremd`).
* Die Verhältnismäßigkeit der Untersagung, Auflösung und Bestrafung (Art 11 EMRK; Fall 7.2 und Fall 7.13).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VersG.Anzeige

open Begriff

/-- Eine Anzeige nach § 2 Abs 1 VersG. -/
structure Anzeige where
  /-- Zeitpunkt (Minuten seit einem Bezugspunkt), zu dem die Anzeige bei der Behörde einlangt
      (§ 2 Abs 1 Satz 2). -/
  einlangen : Nat
  /-- Zeitpunkt der beabsichtigten Versammlung (Minuten seit demselben Bezugspunkt). -/
  beginn : Nat
  /-- schriftlich (§ 2 Abs 1 Satz 1). -/
  schriftlich : Bool
  /-- Der Zweck ist angegeben. -/
  zweckAngegeben : Bool
  /-- Der Ort ist angegeben. -/
  ortAngegeben : Bool
  /-- Die Zeit ist angegeben. -/
  zeitAngegeben : Bool
  deriving Repr

/-- Frist in Stunden: 48 (§ 2 Abs 1), bei beabsichtigter Teilnahme von Vertretern ausländischer Staaten,
    internationaler Organisationen und anderer Völkerrechtssubjekte eine Woche, also 168 Stunden
    (§ 2 Abs 1a). -/
def fristStunden (auslaendischeVertreter : Bool) : Nat :=
  if auslaendischeVertreter then 168 else 48

/-- § 2 Abs 1 Satz 2, Abs 1a Satz 2: Die Anzeige langt „spätestens“ die Frist vor dem Zeitpunkt der
    beabsichtigten Versammlung ein. Das Gesetz zählt Stunden, das Modell Minuten; keine Verschiebung des
    Fristendes auf einen Werktag (siehe Annahme 1). -/
def rechtzeitig (auslaendischeVertreter : Bool) (a : Anzeige) : Bool :=
  decide (a.einlangen + fristStunden auslaendischeVertreter * 60 ≤ a.beginn)

/-- § 2 Abs 1 Satz 1: schriftlich unter Angabe des Zweckes, des Ortes und der Zeit. Fehlt eine Angabe, liegt
    nach VfGH B30/65 keine Anzeige im Sinn des § 2 vor. -/
def inhaltVollstaendig (a : Anzeige) : Bool :=
  a.schriftlich && a.zweckAngegeben && a.ortAngegeben && a.zeitAngegeben

/-- Ordnungsgemäße Anzeige: vollständig und rechtzeitig. -/
def ordnungsgemaess (auslaendischeVertreter : Bool) (a : Anzeige) : Bool :=
  inhaltVollstaendig a && rechtzeitig auslaendischeVertreter a

/-- Zum Vergleich: wie viele Kalendertage (je 1440 Minuten) zwischen Einlangen und Beginn liegen. -/
def kalendertageVorher (a : Anzeige) : Nat := a.beginn / 1440 - a.einlangen / 1440

/-- Die gesetzlichen Ausnahmen von den Bestimmungen des VersG. -/
inductive Ausnahme where
  | wahlbesprechungParagraph4
  | festUmzugKultusParagraph5
  deriving DecidableEq, Repr

/-- Die Art der Veranstaltung für die Ausnahmen der §§ 4 und 5. Alle Merkmale sind Eingabe; der
    Standard `false` heißt „keine Ausnahme“. -/
structure Veranstaltungsart where
  /-- § 4: Versammlung der Wähler zu Wahlbesprechungen oder zu Besprechungen mit gewählten Abgeordneten. -/
  wahlbesprechung : Bool := false
  /-- § 4: zur Zeit der ausgeschriebenen Wahlen. -/
  zurZeitAusgeschriebenerWahlen : Bool := false
  /-- § 4: unter freiem Himmel (dann keine Ausnahme). -/
  unterFreiemHimmel : Bool := false
  /-- § 5: öffentliche Belustigung, Hochzeitszug, volksgebräuchliches Fest oder Aufzug, Leichenbegängnis,
      Prozession, Wallfahrt oder Kultus. -/
  festUmzugKultus : Bool := false
  /-- § 5: „in der hergebrachten Art“. -/
  hergebrachteArt : Bool := false
  deriving Repr

/-- Die Ausnahme nach § 4 (zur Wahlzeit und nicht unter freiem Himmel) oder § 5 (in der hergebrachten Art),
    falls eine vorliegt. -/
def ausnahme (v : Veranstaltungsart) : Option Ausnahme :=
  if v.wahlbesprechung && v.zurZeitAusgeschriebenerWahlen && !v.unterFreiemHimmel then
    some .wahlbesprechungParagraph4
  else if v.festUmzugKultus && v.hergebrachteArt then some .festUmzugKultusParagraph5
  else none

/-- Ob die Anzeigepflicht nach § 2 Abs 1 besteht. `keineVersammlung` und `ausgenommen` heißen nur: nicht
    nach § 2 anzeigepflichtig; andere Vorschriften (StVO, SPG) bleiben unberührt. -/
inductive Pflicht where
  | keineVersammlung
  | ausgenommen (grund : Ausnahme)
  | geladeneGaeste
  | anzeigepflichtig
  deriving DecidableEq, Repr

/-- Anzeigepflicht aus der Einordnung (`Begriff.einordnen`) und den Ausnahmen der §§ 4 und 5. -/
def pflicht (e : Einordnung) (v : Veranstaltungsart) : Pflicht :=
  match e with
  | .keineVersammlung => .keineVersammlung
  | .versammlungGeladeneGaeste =>
    (match ausnahme v with
     | some g => .ausgenommen g
     | none => .geladeneGaeste)
  | .allgemeinZugaenglicheVersammlung =>
    (match ausnahme v with
     | some g => .ausgenommen g
     | none => .anzeigepflichtig)

/-- Wie die Versammlung entstanden ist. -/
structure Entstehung where
  /-- Sie bildete sich „ohne vorherige Einladung oder sonstige Absprache“ (VwGH Ra 2017/01/0359). -/
  ohneEinladung : Bool := false
  /-- Die fristgerechte Anzeige war unmöglich, ohne den Versammlungszweck zu gefährden (VfGH B2229/94). -/
  fristgerechteAnzeigeUnmoeglich : Bool := false
  deriving Repr

/-- Spontanversammlung im Sinn der Rechtsprechung (eines der beiden Merkmale). -/
def Entstehung.spontan (e : Entstehung) : Bool := e.ohneEinladung || e.fristgerechteAnzeigeUnmoeglich

/-- Die Rolle einer Person bei der Versammlung. -/
inductive Rolle where
  | veranstalter
  | teilnehmer
  | beobachter
  deriving DecidableEq, Repr

/-- Was aus der (un)terlassenen Anzeige für eine Person folgt. `offenSpontanversammlung` heißt: Das Modell
    weiß es nicht (kein Rechtssatz gefunden); es ist weder „strafbar“ noch „straflos“. -/
inductive Folge where
  | keineAnzeigepflicht
  | ordnungsgemaessAngezeigt
  | strafbarNachParagraph19
  | nichtStrafbarWegenAnzeige
  | offenSpontanversammlung
  deriving DecidableEq, Repr

/-- Die Folge einer fehlenden oder mangelhaften Anzeige: nur den Veranstalter trifft die Pflicht (VwGH
    Ro 2024/01/0001), bei Spontanversammlungen offen. -/
def folgeBeiMangel (e : Entstehung) (r : Rolle) : Folge :=
  if r = .veranstalter then
    (if e.spontan then .offenSpontanversammlung else .strafbarNachParagraph19)
  else .nichtStrafbarWegenAnzeige

/-- Folge für die Person `r`: Besteht keine Anzeigepflicht, passiert nichts; sonst kommt es darauf an, ob
    ordnungsgemäß angezeigt wurde. -/
def anzeigeFolge (p : Pflicht) (anz : Option Anzeige) (auslaendischeVertreter : Bool) (e : Entstehung)
    (r : Rolle) : Folge :=
  match p with
  | .anzeigepflichtig =>
    (match anz with
     | some a => if ordnungsgemaess auslaendischeVertreter a then .ordnungsgemaessAngezeigt
                 else folgeBeiMangel e r
     | none => folgeBeiMangel e r)
  | .keineVersammlung => .keineAnzeigepflicht
  | .ausgenommen _ => .keineAnzeigepflicht
  | .geladeneGaeste => .keineAnzeigepflicht

/-- Der Strafrahmen einer Verwaltungsübertretung: Höchstgrenzen. -/
structure Strafrahmen where
  /-- Höchstens so viele Cent Geldstrafe. -/
  geldstrafeHoechstensCent : Nat
  /-- Höchstens so viele Tage Freiheitsentzug (Arrest). -/
  arrestHoechstensTage : Nat
  deriving DecidableEq, Repr

/-- § 19 VersG: „Arrest bis zu sechs Wochen oder mit Geldstrafe bis zu 720 Euro“. -/
def paragraph19 : Strafrahmen := ⟨72000, 42⟩

/-- Ob eine Geldstrafe in Cent im Rahmen liegt. -/
def Strafrahmen.erlaubt (s : Strafrahmen) (geldstrafeCent : Nat) : Bool :=
  decide (geldstrafeCent ≤ s.geldstrafeHoechstensCent)

/-- Die Lage für Untersagung oder Auflösung (§ 13). -/
structure Lage where
  /-- Die Versammlung wird gegen die Vorschriften des Gesetzes veranstaltet, im Modell nur wegen der
      versäumten oder mangelhaften Anzeige (§ 13 Abs 1). -/
  anzeigeMangel : Bool
  /-- Ohne die Maßnahme wäre eines der in Art 11 Abs 2 EMRK genannten Schutzgüter gefährdet (B2229/94);
      Prognose nach dem Bild an Ort und Stelle, Parameter. -/
  schutzgutGefaehrdet : Bool
  /-- § 13 Abs 2: gesetzwidrige Vorgänge in der Versammlung. -/
  gesetzwidrigeVorgaenge : Bool
  /-- § 13 Abs 2: die Versammlung nimmt einen die öffentliche Ordnung bedrohenden Charakter an. -/
  bedrohenderCharakter : Bool
  deriving Repr

/-- Lesart nach dem Wortlaut des § 13: Jede Versammlung gegen die Vorschriften des Gesetzes (Abs 1: „zu
    untersagen und nach Umständen aufzulösen“, hier als zulässig gelesen) und jede mit gesetzwidrigen
    Vorgängen oder bedrohendem Charakter (Abs 2) kann untersagt bzw. aufgelöst werden. -/
def massnahmeNachWortlaut (l : Lage) : Bool :=
  l.anzeigeMangel || l.gesetzwidrigeVorgaenge || l.bedrohenderCharakter

/-- Lesart nach VfGH B2229/94: Die versäumte Anzeige trägt die Maßnahme erst, wenn ein Schutzgut des
    Art 11 Abs 2 EMRK gefährdet wäre; § 13 Abs 2 bleibt unberührt. -/
def massnahmeNachRechtsprechung (l : Lage) : Bool :=
  (l.anzeigeMangel && l.schutzgutGefaehrdet) || l.gesetzwidrigeVorgaenge || l.bedrohenderCharakter

/-- § 14 Abs 1: Nach der Auflösung sind „alle Anwesenden“ verpflichtet, den Ort zu verlassen, auch
    Beobachter (VfGH B1359/11). -/
def verlassenspflicht (aufgeloest : Bool) (_ : Rolle) : Bool := aufgeloest

/-! ## Sätze -/

/-- Die Frist gilt auf die Minute genau: Langt die Anzeige genau 48 Stunden vor dem Beginn ein, ist sie
    rechtzeitig; eine Minute später nicht mehr. -/
theorem frist_auf_die_minute (a : Anzeige) (h : a.einlangen + 2880 = a.beginn) :
    rechtzeitig false a = true ∧ rechtzeitig false { a with einlangen := a.einlangen + 1 } = false := by
  constructor
  · simp [rechtzeitig, fristStunden]; omega
  · simp [rechtzeitig, fristStunden]; omega

/-- Wer die Wochenfrist des § 2 Abs 1a einhält, hält auch die 48-Stunden-Frist ein. -/
theorem eine_woche_strenger (a : Anzeige) (h : rechtzeitig true a = true) :
    rechtzeitig false a = true := by
  simp [rechtzeitig, fristStunden] at h ⊢
  omega

/-- Jede rechtzeitige Anzeige liegt mindestens zwei Kalendertage vor dem Beginn. -/
theorem rechtzeitig_impliziert_zwei_kalendertage (a : Anzeige) (h : rechtzeitig false a = true) :
    2 ≤ kalendertageVorher a := by
  simp [rechtzeitig, fristStunden] at h
  unfold kalendertageVorher
  omega

/-- Zwei Kalendertage reichen nicht: Montag 20:00 für Mittwoch 18:00. -/
theorem kalendertage_reichen_nicht :
    let a : Anzeige := { einlangen := 20 * 60, beginn := 2 * 1440 + 18 * 60, schriftlich := true,
                         zweckAngegeben := true, ortAngegeben := true, zeitAngegeben := true }
    kalendertageVorher a = 2 ∧ rechtzeitig false a = false := by
  decide

/-- Ohne Zweck, Ort, Zeit oder Schriftform liegt keine ordnungsgemäße Anzeige vor, wie früh sie auch
    einlangt (VfGH B30/65). -/
theorem unvollstaendige_anzeige_nie_ordnungsgemaess (auslV : Bool) (a : Anzeige)
    (h : inhaltVollstaendig a = false) : ordnungsgemaess auslV a = false := by
  simp [ordnungsgemaess, h]

/-- Hilfssatz: Bei Mangel ist nur der Veranstalter strafbar. -/
theorem folgeBeiMangel_strafbar (e : Entstehung) (r : Rolle)
    (h : folgeBeiMangel e r = .strafbarNachParagraph19) : r = .veranstalter := by
  unfold folgeBeiMangel at h
  by_cases hr : r = .veranstalter
  · exact hr
  · simp [hr] at h

/-- Nur der Veranstalter ist wegen der unterlassenen Anzeige strafbar (VwGH Ro 2024/01/0001: bloße
    Teilnahme ist nicht nach § 19 strafbar). -/
theorem nur_veranstalter_strafbar (p : Pflicht) (anz : Option Anzeige) (auslV : Bool) (e : Entstehung)
    (r : Rolle) (h : anzeigeFolge p anz auslV e r = .strafbarNachParagraph19) : r = .veranstalter := by
  cases p with
  | anzeigepflichtig =>
    cases anz with
    | none => exact folgeBeiMangel_strafbar e r h
    | some a =>
      simp only [anzeigeFolge] at h
      by_cases ho : ordnungsgemaess auslV a = true
      · simp [ho] at h
      · simp only [ho] at h
        exact folgeBeiMangel_strafbar e r h
  | keineVersammlung => simp [anzeigeFolge] at h
  | ausgenommen g => simp [anzeigeFolge] at h
  | geladeneGaeste => simp [anzeigeFolge] at h

/-- Wer ordnungsgemäß angezeigt hat, ist nie wegen der Anzeige strafbar, in welcher Rolle auch immer. -/
theorem angezeigt_nie_strafbar (a : Anzeige) (auslV : Bool) (e : Entstehung) (r : Rolle)
    (h : ordnungsgemaess auslV a = true) :
    anzeigeFolge .anzeigepflichtig (some a) auslV e r = .ordnungsgemaessAngezeigt := by
  simp [anzeigeFolge, h]

/-- Ohne Anzeigepflicht (keine Versammlung, Ausnahme, geladene Gäste) folgt nie eine Strafe wegen der
    Anzeige. -/
theorem ohne_pflicht_keine_folge (p : Pflicht) (hp : p ≠ .anzeigepflichtig) (anz : Option Anzeige)
    (auslV : Bool) (e : Entstehung) (r : Rolle) :
    anzeigeFolge p anz auslV e r = .keineAnzeigepflicht := by
  cases p <;> simp_all [anzeigeFolge]

/-- Keine Versammlung heißt: keine Anzeigepflicht nach § 2, für jede Art der Veranstaltung. -/
theorem keine_versammlung_keine_pflicht (v : Veranstaltungsart) :
    pflicht .keineVersammlung v = .keineVersammlung := rfl

/-- Die Spontanversammlung bleibt im Modell offen: Fehlt die Anzeige, weil die fristgerechte Anzeige ohne
    Gefährdung des Zwecks unmöglich war, ist der Veranstalter weder als strafbar noch als straflos
    ausgewiesen. -/
theorem spontan_bleibt_offen (r : Rolle) (hr : r = .veranstalter) :
    anzeigeFolge .anzeigepflichtig none false { fristgerechteAnzeigeUnmoeglich := true } r
      = .offenSpontanversammlung := by
  subst hr
  simp [anzeigeFolge, folgeBeiMangel, Entstehung.spontan]

/-- § 19: Geldstrafe bis 720 Euro (72 000 Cent), Arrest bis sechs Wochen (42 Tage). Eine Cent mehr ist
    nicht zulässig. -/
theorem paragraph19_strafrahmen :
    paragraph19.erlaubt 72000 = true ∧ paragraph19.erlaubt 72001 = false ∧
    paragraph19.arrestHoechstensTage = 6 * 7 := by
  decide

/-- Die Rechtsprechung greift enger ein als der Wortlaut: Was nach der Rechtsprechung zulässig ist, ist
    es auch nach dem Wortlaut. -/
theorem rechtsprechung_enger_als_wortlaut (l : Lage) (h : massnahmeNachRechtsprechung l = true) :
    massnahmeNachWortlaut l = true := by
  simp [massnahmeNachRechtsprechung, massnahmeNachWortlaut] at h ⊢
  rcases h with (⟨h1, _⟩ | h2) | h3
  · exact Or.inl (Or.inl h1)
  · exact Or.inl (Or.inr h2)
  · exact Or.inr h3

/-- Die Spannung am Beispiel: Fehlt nur die Anzeige und ist kein Schutzgut gefährdet, sagt der Wortlaut
    „Maßnahme zulässig“, die Rechtsprechung „nicht“. -/
theorem nur_anzeigemangel_spannung :
    let l : Lage := { anzeigeMangel := true, schutzgutGefaehrdet := false, gesetzwidrigeVorgaenge := false,
                      bedrohenderCharakter := false }
    massnahmeNachWortlaut l = true ∧ massnahmeNachRechtsprechung l = false := by
  decide

/-- Mit gefährdetem Schutzgut stimmen beide überein (Nicht-Leerheit: die Rechtsprechung lässt die Maßnahme
    zu). -/
theorem anzeigemangel_mit_schutzgut :
    let l : Lage := { anzeigeMangel := true, schutzgutGefaehrdet := true, gesetzwidrigeVorgaenge := false,
                      bedrohenderCharakter := false }
    massnahmeNachWortlaut l = true ∧ massnahmeNachRechtsprechung l = true := by
  decide

/-- Alle Anwesenden müssen nach der Auflösung gehen, Veranstalter, Teilnehmer und Beobachter gleich. -/
theorem verlassenspflicht_alle_anwesenden (aufgeloest : Bool) (r r' : Rolle) :
    verlassenspflicht aufgeloest r = verlassenspflicht aufgeloest r' := rfl

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine vollständige Anzeige, 50 Stunden vor Beginn. -/
def anzeige50Stunden : Anzeige :=
  { einlangen := 0, beginn := 50 * 60, schriftlich := true, zweckAngegeben := true,
    ortAngegeben := true, zeitAngegeben := true }

/-- Dieselbe Anzeige nur 47 Stunden 30 Minuten vor Beginn. -/
def anzeigeZuSpaet : Anzeige := { anzeige50Stunden with einlangen := 150 }

/-- Eine Anzeige ohne Zweck. -/
def anzeigeOhneZweck : Anzeige := { anzeige50Stunden with zweckAngegeben := false }

/-- Rechtzeitig, zu spät, unvollständig; die Wochenfrist des Abs 1a kippt die 50-Stunden-Anzeige. -/
theorem anzeige_beispiele :
    ordnungsgemaess false anzeige50Stunden = true ∧
    ordnungsgemaess false anzeigeZuSpaet = false ∧
    ordnungsgemaess false anzeigeOhneZweck = false ∧
    ordnungsgemaess true anzeige50Stunden = false := by
  decide

/-- Issue #105: Versammlung Montag 10:00 Uhr, Anzeige langt Samstag 11:00 Uhr ein (Samstag 0:00 Uhr als
    Bezugspunkt; 47 Stunden vorher). Das Modell rechnet durchlaufend in Minuten und erklärt sie für zu spät;
    langt sie Samstag 10:00 Uhr ein (genau 48 Stunden), ist sie rechtzeitig. Ob § 33 Abs 2 AVG die Frist
    verschiebt, ist offen (keine Entscheidung gefunden; das Modell wendet ihn nicht an). -/
theorem issue105_samstag_11_uhr_zu_spaet :
    let montag10Uhr := 2 * 1440 + 10 * 60
    let a : Anzeige := { anzeige50Stunden with einlangen := 11 * 60, beginn := montag10Uhr }
    let b : Anzeige := { a with einlangen := 10 * 60 }
    rechtzeitig false a = false ∧ ordnungsgemaess false a = false ∧
    rechtzeitig false b = true ∧ ordnungsgemaess false b = true := by
  decide

/-- Alle vier Ausgänge von `pflicht` werden erreicht. -/
theorem pflicht_alle_ausgaenge :
    pflicht .keineVersammlung {} = .keineVersammlung ∧
    pflicht .allgemeinZugaenglicheVersammlung
      { wahlbesprechung := true, zurZeitAusgeschriebenerWahlen := true } =
      .ausgenommen .wahlbesprechungParagraph4 ∧
    pflicht .allgemeinZugaenglicheVersammlung { festUmzugKultus := true, hergebrachteArt := true } =
      .ausgenommen .festUmzugKultusParagraph5 ∧
    pflicht .versammlungGeladeneGaeste {} = .geladeneGaeste ∧
    pflicht .allgemeinZugaenglicheVersammlung {} = .anzeigepflichtig := by
  decide

/-- Eine Wahlbesprechung unter freiem Himmel ist nicht ausgenommen; ein Fest nicht in der hergebrachten
    Art auch nicht. -/
theorem ausnahmen_enger_grenzen :
    pflicht .allgemeinZugaenglicheVersammlung
      { wahlbesprechung := true, zurZeitAusgeschriebenerWahlen := true, unterFreiemHimmel := true } =
      .anzeigepflichtig ∧
    pflicht .allgemeinZugaenglicheVersammlung { festUmzugKultus := true } = .anzeigepflichtig := by
  decide

/-- Alle fünf Ausgänge von `anzeigeFolge` werden erreicht. -/
theorem folge_alle_ausgaenge :
    anzeigeFolge .keineVersammlung none false {} .veranstalter = .keineAnzeigepflicht ∧
    anzeigeFolge .anzeigepflichtig (some anzeige50Stunden) false {} .veranstalter =
      .ordnungsgemaessAngezeigt ∧
    anzeigeFolge .anzeigepflichtig (some anzeigeZuSpaet) false {} .veranstalter =
      .strafbarNachParagraph19 ∧
    anzeigeFolge .anzeigepflichtig none false {} .teilnehmer = .nichtStrafbarWegenAnzeige ∧
    anzeigeFolge .anzeigepflichtig none false { ohneEinladung := true } .veranstalter =
      .offenSpontanversammlung := by
  decide

end AustrianLawLean.VersG.Anzeige
