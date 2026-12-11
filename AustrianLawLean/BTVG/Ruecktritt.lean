import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.ARG.Feiertage

/-!
# Bauträgervertrag: gesetzliche Rücktrittsrechte des Erwerbers (§ 5 BTVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer 10003474):
§ 5 (`NOR40097180`, ab 1. 7. 2008); zur Fristberechnung ABGB § 902 (`NOR12018626`) und § 903 (`NOR12018627`, ab 1. 1. 1917),
Feiertagsruhegesetz 1957 Art I § 1 (`NOR40213432`, ab 22. 3. 2019); Europäisches Übereinkommen über die Berechnung von Fristen,
BGBl. Nr. 254/1983 (Gesetzesnummer 10000765): Art 1 (`NOR12010622`) und Art 5 (`NOR12010626`), beide in Kraft seit 28. 4. 1983,
samt der Erklärung der Republik Österreich und der Liste der notifizierten Feiertage; historisch: Bundesgesetz über die Hemmung
des Fristenablaufes durch Samstage und den Karfreitag § 1 (`NOR12026753`, Fassung ab 11. 8. 1963, außer Kraft mit Ablauf des
31. 12. 2011) und BGBl. I Nr. 100/2011 Art 8 (ausgegeben am 21. 11. 2011); RIS-Webseite gelesen am 11. 12. 2026. Diese Fassung des § 5 gilt nach § 18 Abs 6
BTVG (in der Gesamten Rechtsvorschrift im RIS am 11. 12. 2026 gelesen) für Bauträgerverträge, die nach dem 30. Juni 2008
abgeschlossen werden; eine künftige Fassung ist nicht angekündigt.

Zitate:
* **§ 5 Abs 1 BTVG** (Einleitung): „Der Erwerber kann von seiner Vertragserklärung oder vom Vertrag zurücktreten, wenn ihm der
  Bauträger nicht spätestens eine Woche vor Abgabe der Vertragserklärung schriftlich Folgendes mitgeteilt hat: 1. den
  vorgesehenen Vertragsinhalt (§ 4); […]“ (Z 2 bis 5: der Wortlaut der jeweiligen Sicherung).
* **§ 5 Abs 2 BTVG:** „Der Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden. Die
  Rücktrittsfrist beginnt mit dem Tag, an dem der Erwerber die in Abs. 1 genannten Informationen sowie eine Belehrung über das
  Rücktrittsrecht schriftlich erhält, frühestens jedoch mit dem Zustandekommen des Vertrags. Das Rücktrittsrecht erlischt
  spätestens sechs Wochen nach dem Zustandekommen des Vertrags.“
* **§ 5 Abs 3 BTVG:** „Darüber hinaus kann der Erwerber von seiner Vertragserklärung zurücktreten, wenn eine von den Parteien dem
  Vertrag zugrunde gelegte Wohnbauförderung ganz oder in erheblichem Ausmaß aus nicht bei ihm gelegenen Gründen nicht gewährt
  wird. Der Rücktritt ist binnen 14 Tagen zu erklären. Die Rücktrittsfrist beginnt, sobald der Erwerber vom Unterbleiben der
  Wohnbauförderung informiert wird und gleichzeitig oder nachher eine schriftliche Belehrung über das Rücktrittsrecht erhält.
  Das Rücktrittsrecht erlischt jedoch spätestens sechs Wochen nach Erhalt der Information über das Unterbleiben der
  Wohnbauförderung.“
* **§ 5 Abs 4 Satz 1 und 2 BTVG:** „Der Erwerber kann den Rücktritt dem Bauträger oder dem Treuhänder gegenüber erklären. Für die
  Rücktrittserklärung gilt § 3 Abs. 4 KSchG sinngemäß.“
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen,
  daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der
  Fristenlauf beginnt.“
* **§ 903 Satz 3 ABGB:** „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag
  oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“
* **Art I § 1 Abs 1 Feiertagsruhegesetz 1957:** „Als Feiertage im Sinne dieses Bundesgesetzes gelten folgende Tage: 1. Jänner
  (Neujahr), 6. Jänner (Heilige Drei Könige), Ostermontag, 1. Mai (Staatsfeiertag), Christi Himmelfahrt, Pfingstmontag,
  Fronleichnam, 15. August (Mariä Himmelfahrt), 26. Oktober (Nationalfeiertag), 1. November (Allerheiligen), 8. Dezember (Mariä
  Empfängnis), 25. Dezember (Weihnachten) und 26. Dezember (Stephanstag).“ Das sind dieselben dreizehn Tage wie in
  `ARG.Feiertage.feiertage` (§ 7 Abs 2 ARG); die Anmerkung des RIS zu § 903 ABGB nennt als anerkannte Feiertage dieselbe Liste.
* **Art 1 Abs 1 des Übereinkommens:** „Dieses Übereinkommen ist auf die Berechnung von Fristen auf dem Gebiet des Zivil-,
  Handels- und Verwaltungsrechts einschließlich des diese Gebiete betreffenden Verfahrensrechts anzuwenden, soweit diese Fristen
  festgesetzt worden sind a) durch Gesetz, von einem Gericht oder einer Verwaltungsbehörde, […]“
* **Art 5 des Übereinkommens:** „Samstage, Sonntage und gesetzliche Feiertage werden bei der Berechnung einer Frist mitgezählt.
  Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag,
  gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß
  sie den nächstfolgenden Werktag einschließt.“ Die Erklärung der Republik Österreich nach Art 1 Abs 2 schließt Art 5 nur für
  Fristen in Angelegenheiten der Wahlen, Volksabstimmungen und Volksbegehren aus. Nach Art 11 hat Österreich 1982 als Feiertage
  notifiziert (Ratifikationstext im RIS, dort untereinander): 1. Jänner, 6. Jänner, Karfreitag, Ostermontag, 1. Mai, Christi
  Himmelfahrt, Pfingstmontag, Fronleichnam, 15. August, 26. Oktober, 1. November, 8. Dezember, 25. Dezember, 26. Dezember; also die
  dreizehn Feiertage und den Karfreitag.
* **Historisch, § 1 Abs 1 des Bundesgesetzes BGBl. Nr. 37/1961** (Fassung BGBl. Nr. 189/1963): „Soweit auf Grund
  bundesgesetzlicher Vorschriften der Ablauf einer Frist durch einen Sonntag oder einen gesetzlichen Feiertag gehemmt wird,
  tritt diese Hemmung auch dann ein, wenn das Ende der Frist auf einen Samstag oder den Karfreitag fällt.“ **BGBl. I
  Nr. 100/2011, Art 8 Abs 1:** „Soweit sie noch in Geltung stehen, werden folgende Bundesgesetze aufgehoben: […] 2. Bundesgesetz
  vom 1. Feber 1961 über die Hemmung des Fristenablaufes durch Samstage und den Karfreitag, BGBl. Nr. 37/1961, in der Fassung des
  Bundesgesetzes BGBl. Nr. 189/1963;“ **Abs 2 Z 2:** „die sonstigen in Abs. 1 genannten Bundesgesetze mit Ablauf des
  31. Dezember 2011.“ **Materialien** (Erläuterungen zur Regierungsvorlage 317 BlgNR 24. GP, zu Artikel 8, parlament.gv.at):
  „Das Bundesgesetz vom 1. Feber 1961 über die Hemmung des Fristenablaufes durch Samstage und den Karfreitag, BGBl. Nr. 37/1961,
  in der Fassung des Bundesgesetzes BGBl. Nr. 189/1963, ist durch das Europäische Übereinkommen über die Berechnung von Fristen
  samt Erklärung der Republik Österreich, BGBl. Nr. 254/1983, überholt.“

Tage sind ganze Zahlen relativ zum Tag, an dem der Vertrag zustande kommt (Tag 0); negative Tage liegen davor. Für Abs 3 zählen
die Tage ab dem Tag, an dem der Erwerber vom Unterbleiben der Förderung erfährt (Tag 0).

## Rechtsprechung

Abgefragt: `ris.py judikatur "BTVG §5"` beim OGH (`Justiz`), 11. 12. 2026, ein Treffer: **OGH RS0119293** (6 Ob 85/04z,
ECLI:AT:OGH0002:2004:RS0119293): „Das Vorliegen der Rücktrittsvoraussetzungen hat der Erwerber zu behaupten und zu beweisen.“
Das ist eine Beweislastregel; das Modell nimmt die Tatsachen (Tag der Information, Tag der Erklärung) als festgestellt und
bildet die Beweislast nicht ab. Der Volltext (26. 8. 2004) begründet sie mit dem Vergleich zu § 3 KSchG: „Anders als § 3 KSchG
normiert § 5 BTVG in seinem Abs 1 nur einen Grundtatbestand für das Rücktrittsrecht und sieht keine Ausnahme für den Ausschluss
des Rücktrittsrechtes vor.“ Zu den Fristen selbst fand die Abfrage keinen Rechtssatz; die Suche der RIS-Webseite (Justiz, Norm
`BTVG §5`, Rechtssätze und Entscheidungstexte, 11. 12. 2026) ergab ebenfalls nur RS0119293.

Zu § 903 Satz 3 ABGB (Fristende an einem freien Tag, siehe Lesarten): **OGH RS0017537** (4 Ob 546/92 u. a.,
ECLI:AT:OGH0002:1992:RS0017537): „§ 903 Satz 3 ABGB (in Verbindung mit Fristenablauf - HemmungsG BGBl 1961/37) bezieht sich
gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art).“ Beisatz T1 (9 ObA 44/08y): „Nach
einhelliger Rechtsprechung gilt § 903 dritter Satz ABGB, soferne gesetzlich nicht anderes bestimmt ist, für alle
materiellrechtlichen Fristen, somit auch für einseitige Rechtsgeschäfte und Erklärungen, wie Setzung einer Rücktrittsfrist.“
Der Volltext von **OGH 9 ObA 149/15z** (21. 12. 2015, ECLI:AT:OGH0002:2015:009OBA00149.15Z.1221.000, im RIS gelesen): „Diese
Regelung gilt, sofern gesetzlich nicht anderes bestimmt ist, für alle materiell-rechtlichen Fristen, somit auch für einseitige
Rechtsgeschäfte und Erklärungen, wie die Setzung einer Rücktrittsfrist (9 ObA 44/08y; RIS-Justiz RS0017537).“ Dass das auch für
die gesetzliche Frist des § 5 Abs 2 und 3 gilt, ist eine Anwendung; eine Entscheidung zum BTVG fand sich nicht (Suche der
RIS-Webseite, Justiz, Suchworte „Rücktrittsfrist 903“, 11. 12. 2026: vier Treffer, keiner zum BTVG). **OGH RS0017546**
(„§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und
Klagsausschlußfristen.“) ist die ältere Linie: Der Rechtssatz verzeichnet die späteren Entscheidungen als „Ausdrücklich
gegenteilig“ oder „Gegenteilig“, zuletzt 4 Ob 546/92 mit Beisatz T3: „§ 903 Satz 3 ABGB gilt für alle materiellrechtlichen
Fristen des Privatrechts, also auch für Verjährungsfristen.“ Ob das für eine Frist gilt, nach der ein Recht „erlischt“, sagt
keiner der Rechtssätze ausdrücklich. Der Rechtssatz RS0017537 nennt noch das Fristenablauf-Hemmungsgesetz; es ist seit Ablauf
des 31. Dezember 2011 aufgehoben (siehe Zitate und Spannungen).

Zu Art 5 des Übereinkommens (Suche der RIS-Webseite am 11. 12. 2026, Justiz, Suchworte „Übereinkommen Berechnung Fristen“: 32
Treffer; die Volltexte der neueren gelesenen Treffer wenden es nicht auf einen Samstag oder eine Frist des materiellen
Zivilrechts an):
* **OGH 6 Ob 138/18i** (31. 8. 2018, Volltext im RIS gelesen; eine Rekursfrist, die an Christi Himmelfahrt endete): „Nichts
  anderes ergibt eine Berechnung gemäß Art 5 des – unmittelbar anwendbaren (Aichberger-Beig in Fenyves/Kerschner/Vonkilch,
  Klang³ § 902 ABGB Rz 17; Bollenberger in KBB5 § 902 ABGB Rz 1), auch zivilverfahrensrechtliche Fristen erfassenden
  (Aichberger-Beig aaO Rz 19) – Europäischen Übereinkommens über die Berechnung von Fristen (BGBl 1983/254) iVm dessen Anlage 1,
  die Christi Himmelfahrt als einen von der Republik Österreich notifizierten Feiertag ausweist.“
* **VwGH 15. 2. 2011, 2008/05/0075** (Rechtssatz 4, ECLI:AT:VWGH:2011:2008050075.X04, zu § 33 AVG; Volltext gelesen): „Dieses
  Ergebnis steht mit Art. 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983, das auch im
  Bereich des Verwaltungsrechts zum Tragen kommt (vgl. Art. 1 Abs. 1 dieses Übereinkommens), im Einklang, wonach immer dann, wenn
  der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, u.a. auf einen Samstag fällt, die Frist dahin
  verlängert wird, dass sie den nächstfolgenden Werktag einschließt.“
Dass Art 5 auch die gesetzliche Rücktrittsfrist des § 5 Abs 2 BTVG (eine Frist des Zivilrechts, „festgesetzt … durch Gesetz“,
vor deren Ablauf der Rücktritt zu erklären ist) und das Erlöschen nach sechs Wochen erfasst, ist eine Anwendung des Wortlauts
von Art 1 und Art 5; eine Entscheidung dazu fand sich nicht.

## Spannungen

### Ein Fristende am Samstag verlängert sich nach Art 5 des Übereinkommens, nicht nach dem Wortlaut des § 903 ABGB
**Art:** Ergänzung

**Wortlaut:** § 903 Satz 3 ABGB (`NOR12018627`): „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte
letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der
nächstfolgende Werktag.“ Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen (`NOR12010626`): „Fällt jedoch
der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag
oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den
nächstfolgenden Werktag einschließt.“

**Materialien:** Erläuterungen zur Regierungsvorlage 317 BlgNR 24. GP, zu Artikel 8 (Aufhebung des Fristenablauf-
Hemmungsgesetzes mit Ablauf des 31. Dezember 2011): „ist durch das Europäische Übereinkommen über die Berechnung von Fristen samt
Erklärung der Republik Österreich, BGBl. Nr. 254/1983, überholt.“ Der Rechtssatz RS0017537 nennt § 903 Satz 3 ABGB noch „in
Verbindung mit Fristenablauf - HemmungsG BGBl 1961/37“; OGH 6 Ob 138/18i nennt das Übereinkommen „unmittelbar anwendbar[]“, VwGH
2008/05/0075 wendet Art 5 auf einen Samstag an (beide siehe Rechtsprechung).

**Modell:** Die Kalenderprüfung `pruefenAm` verlängert nach Art 5 über Samstag, Sonntag und die dreizehn Feiertage, über den
Karfreitag je nach der Wertung `Kalenderlage.karfreitag` (`samstag_band`: Ende am Samstag, 24. Juli 2027, verlängert bis Montag,
26. Juli; nach § 903 Satz 3 allein bliebe es beim Samstag). Ob die Verlängerung für die Frist und das Erlöschen gilt, sind die
Wertungen `Kalenderlage.verschiebungFrist` und `Kalenderlage.verschiebungErloeschen`.

## Lesarten

* **Fristberechnung:** Das BTVG sagt nicht, wie die 14 Tage und sechs Wochen zu zählen sind. Das Modell wendet § 902 ABGB an:
  der Tag des Ereignisses zählt nicht, die 14-Tage-Frist endet am Tag `Beginn + 14`, die Sechs-Wochen-Frist am Tag 42 (gleicher
  Wochentag sechs Wochen später, § 902 Abs 2 ABGB). Gegenlesart: „beginnt mit dem Tag, an dem“ könnte eine Festsetzung im Sinn von „vorbehaltlich anderer Festsetzung“ in
  § 902 Abs 1 ABGB sein, dann zählte der Tag des Erhalts mit und die Frist endete einen Tag früher (`Beginn + 13`). Das Modell
  folgt der für den Erwerber günstigeren Zählung nach § 902 ABGB; Rechtsprechung dazu fand die Abfrage nicht.
* **Fristende an einem freien Tag:** Fällt das Ende auf einen Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein
  gesetzlicher Feiertag behandelt wird, wird die Frist nach Art 5 des Übereinkommens bis zum nächstfolgenden Werktag verlängert
  (nach § 903 Satz 3 ABGB bei Sonntag und anerkanntem Feiertag). Das Fristenablauf-Hemmungsgesetz, das Samstag und Karfreitag
  gleichstellte, ist zwar seit Ablauf des 31. Dezember 2011 aufgehoben, nach den Materialien aber, weil das Übereinkommen es
  „überholt“ hat (siehe Zitate). Ob die Verlängerung für die 14 Tage und für das Erlöschen nach sechs Wochen gilt, entscheidet
  das Modell nicht: Für beide spricht der Wortlaut von Art 1 und 5 (Frist des Zivilrechts, durch Gesetz festgesetzt, vor deren
  Ablauf eine Handlung vorzunehmen ist), für die 14 Tage auch 9 ObA 149/15z zu § 903 („für alle materiell-rechtlichen Fristen“);
  eine Entscheidung zum BTVG oder zu einer Frist, nach der ein Recht „erlischt“, fand sich nicht. Art 5 wenden auch
  `PStG/Anzeige.lean`, `LDG/Ruhestand.lean` und `WaffG/Waffenverbot.lean` an (dort über `AVG.Fristen.verschiebe` mit einem
  Kalender als Parameter; hier mit den Feiertagen aus `ARG.Feiertage` für jedes Jahr). Ob der **Karfreitag** noch als
  Tag zählt, „der wie ein gesetzlicher Feiertag behandelt wird“, entscheidet das Modell ebenfalls nicht: Österreich hat ihn 1982
  notifiziert, seit 2019 ist er kein Feiertag nach § 7 Abs 2 ARG; eine spätere Notifikation zeigt das RIS nicht. In der
  **Kalenderprüfung** (`pruefenAm`) sind das drei Wertungen (`Kalenderlage.verschiebungFrist`,
  `Kalenderlage.verschiebungErloeschen`, `Kalenderlage.karfreitag`, Voreinstellung `offen`); offen ist dort nur, was an ihnen
  hängt (`pruefenAm_exakt`), und wenn das Ende auf keinen der genannten Tage fällt, gibt es kein Band
  (`kein_band_am_werktag`). Eine Vereinbarung, die die Verlängerung abbedingt, ist nicht modelliert. Die **Tageszählung**
  (`pruefen`) kennt keine Wochentage (die Tage zählen ab dem Vertragsschluss) und lässt deshalb die ersten vier Tage nach dem
  rechnerischen Ende offen (`verschiebungHoechstens`). Vier Tage sind die längste Folge von Samstagen, Sonntagen und Feiertagen,
  mit oder ohne Karfreitag (etwa Karfreitag bis Ostermontag; Samstag, 23., bis Dienstag, 26. Dezember, wenn der 25. ein Montag
  ist); das ist für die Jahre 2000 bis 2399 nachgerechnet, nicht in Lean bewiesen. Die Kalenderprüfung widerspricht der
  Tageszählung nicht (`pruefenAm_wie_pruefen`, für den verspäteten Ausgang unter der Annahme einer Verlängerung von höchstens vier
  Tagen). Beide Prüfungen zählen nach § 902 ABGB; nach der Gegenlesart (Beginn + 13, siehe oben) endete jede Frist einen Tag
  früher, und Sätze, die „für jede Wertung“ gelten, sagen dazu nichts.
* **„eine Woche vor Abgabe“ (Abs 1):** Eine Information, die genau sieben Tage vor der Vertragserklärung einlangt, gilt als
  rechtzeitig (`vorlauf_grenze`).
* **Erklärungstag:** Nach § 5 Abs 4 gilt § 3 Abs 4 KSchG sinngemäß (nicht zitiert, nicht modelliert); das Modell nimmt den Tag,
  an dem der Rücktritt im Sinn dieser Bestimmung erklärt ist, als Eingabe.

## Befunde

* **Spätestens nach sechs Wochen ist Schluss** (`nie_nach_sechs_wochen`): Für jede Lage der Information ist ein Rücktritt nach
  Abs 1 und 2 nach Tag 42 nie sicher rechtzeitig, auch wenn der Erwerber nie belehrt wurde (`ohne_info_sechs_wochen`); nach
  Tag 46 ist er verspätet, wenn das Recht überhaupt bestand (`nie_nach_tag_46`). Dazwischen hängt es davon ab, ob sich das Ende von einem freien Tag
  verschiebt (siehe Lesarten).
* **Die 14 Tage laufen frühestens ab Vertragsschluss** (`info_vor_vertrag_wie_bei_vertrag`): Ist die Information zwar vor dem
  Vertrag, aber zu spät (weniger als eine Woche vor der Erklärung) gekommen, endet die Frist rechnerisch an Tag 14, wie bei
  einer Information am Tag des Vertragsschlusses (`frist_grenze`).
* **Ab Tag 29 schneidet die Sechs-Wochen-Grenze die 14 Tage ab** (`kappe_ab_tag_28`, `kappe_grenze`): Ab einer Information an
  Tag 28 endet die Frist immer an Tag 42; an Tag 28 sind das noch genau 14 Tage, ab Tag 29 weniger (an Tag 35: sieben Tage,
  `spaete_info_sieben_tage`). Das Ende der Frist rückt durch eine spätere Information nie nach vorn
  (`spaetere_info_ende_nie_frueher`); die verbleibende Dauer kann aber schrumpfen (Information an Tag 20: 14 Tage, an Tag 35: 7).
* **Der Kalender entscheidet das Band** (`pruefenAm`, Issue #772): Mit dem Datum des Vertrags rechnet das Modell aus, ob das
  Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag fällt. Bis zum rechnerischen Ende ist der Rücktritt für jede Wertung
  rechtzeitig (`rechtzeitig_bis_rechnerisch`), nach der längsten Verlängerung für jede Wertung verspätet
  (`verspaetet_nach_verschiebung`; beides bei der Zählung nach § 902 ABGB); fällt das Ende auf keinen dieser Tage, gibt es kein
  offenes Band (`kein_band_am_werktag`). Ein Vertrag am 11. Dezember 2026: offen vom 26. bis 28. Dezember, die Tageszählung lässt
  auch den 29. offen (`weihnachten_band`); ein Ende am Samstag verlängert sich nach Art 5 bis Montag (`samstag_band`), ein Ende am
  Karfreitag je nach der Wertung bis Dienstag nach Ostern (`karfreitag_band`). Wird das Erlöschen nach sechs Wochen nicht
  verlängert, begrenzt es auch eine verlängerte 14-Tage-Frist (`erloeschen_ohne_verschiebung_begrenzt`, Beispiel
  `erloeschen_begrenzt`). Entscheidet man die Wertungen, ändert sich kein entschiedenes Ergebnis (`pruefenAm_monoton`).
* **Wohnbauförderung (Abs 3):** gleicher Aufbau, aber gezählt ab der Information über das Unterbleiben der Förderung
  (`foerderung_grenze`, `foerderung_nie_nach_sechs_wochen`). Eine Belehrung vor dieser Information zählt nach dem Wortlaut
  („gleichzeitig oder nachher“) nicht; das Modell zählt den Tag der Belehrung deshalb ab Tag 0 der Information (eine frühere
  Belehrung ist nicht einzugeben).

## Nicht modelliert

* Ob die Wohnbauförderung „von den Parteien dem Vertrag zugrunde gelegt“ war (§ 5 Abs 3): Tatsache, Eingabe
  `zugrundeGelegt`; wie sie festzustellen ist, ist nicht modelliert.
* Welche Angaben vollständig sein müssen (§ 5 Abs 1 Z 1 bis 5, § 4): Eingabe ist nur, wann die vollständige Information
  einlangte (`vorlaufTage`, gezählt vor der Vertragserklärung) und an welchem Tag Information und Belehrung beide schriftlich
  vorlagen (`infoTag`, gezählt ab dem Zustandekommen des Vertrags).
* Der Kalender für § 5 Abs 3 (Wohnbauförderung: nur Tageszählung, `pruefenFoerderung`); eine Vereinbarung, die die Verlängerung
  abbedingt (§ 903 Satz 3 ABGB: „vorbehaltlich gegenteiliger Vereinbarung“); § 3 Abs 4 KSchG, die Form der Erklärung und ihr Adressat (Abs 4).
* Folgen des Rücktritts, der Rücktritt vom Vertrag mit dem Dritten (Abs 5), andere Aufhebungsrechte (Abs 4 Satz 3).
* Das vertragliche Rücktrittsrecht des Bauträgers (§ 6).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BTVG.Ruecktritt

open Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung eines Rücktritts. -/
inductive Ergebnis where
  /-- Kein gesetzliches Rücktrittsrecht nach dieser Bestimmung. -/
  | keinRecht
  /-- Der Rücktritt ist rechtzeitig erklärt. -/
  | rechtzeitig
  /-- Das Rücktrittsrecht bestand, ist aber erloschen oder die Frist ist abgelaufen. -/
  | verspaetet
  /-- Das Modell entscheidet nicht: eine Wertung ist offen, oder der Tag liegt bis zu vier Tage nach dem rechnerischen Ende,
      das sich von einem freien Tag verschoben haben könnte (siehe Kopf, Lesarten). -/
  | offen
  deriving DecidableEq, Repr

/-! ## § 5 Abs 1 und 2: fehlende Information vor der Vertragserklärung -/

/-- § 5 Abs 1: Das Rücktrittsrecht entsteht, wenn die Information nicht „spätestens eine Woche vor Abgabe der
    Vertragserklärung“ schriftlich vorlag. `vorlaufTage`: so viele Tage vor der Vertragserklärung lag die vollständige
    Information schriftlich vor; `none`: gar nicht vor der Erklärung. -/
def rechtEntsteht : Option Nat → Bool
  | none => true
  | some v => decide (v < 7)

/-- § 5 Abs 1 (Lesart „eine Woche“ = sieben Tage): sieben Tage vorher reicht, sechs nicht. -/
theorem vorlauf_grenze : rechtEntsteht (some 7) = false ∧ rechtEntsteht (some 6) = true ∧ rechtEntsteht none = true := by
  decide

/-- § 5 Abs 2 Satz 2: Beginn der Frist am Tag, an dem Information und Belehrung schriftlich einlangen, „frühestens jedoch mit
    dem Zustandekommen des Vertrags“ (Tag 0). -/
def fristbeginn (infoTag : Int) : Int := max infoTag 0

/-- § 5 Abs 2 mit § 902 ABGB (Lesart): letzter Tag für den Rücktritt. 14 Tage ab dem Beginn, aber höchstens Tag 42 („erlischt
    spätestens sechs Wochen nach dem Zustandekommen“). Ohne Information und Belehrung (`none`) beginnt die 14-Tage-Frist nie,
    es bleibt die Grenze von Tag 42. -/
def letzterTag : Option Int → Int
  | none => 42
  | some i => min (fristbeginn i + 14) 42

/-- Lesart (siehe Kopf): Um höchstens so viele Tage kann sich ein Fristende verschieben, das auf einen Samstag, Sonntag,
    Feiertag oder Karfreitag fällt (längste Folge solcher Tage: vier, nachgerechnet; Art 5 des Übereinkommens). Die
    Kalenderprüfung `pruefenAm` entscheidet das Band für einen Vertrag. -/
def verschiebungHoechstens : Nat := 4

/-- § 5 Abs 1 und 2: Prüfung eines Rücktritts am Tag `tag` (negativ: vor dem Zustandekommen, dann „bis zum Zustandekommen“
    jedenfalls möglich). Bis zum rechnerischen Ende `rechtzeitig`, in den vier Tagen danach `offen` (Verschiebung von einem
    freien Tag, Lesart), danach `verspaetet`. -/
def pruefen (vorlaufTage : Option Nat) (infoTag : Option Int) (tag : Int) : Ergebnis :=
  if !rechtEntsteht vorlaufTage then .keinRecht
  else if tag ≤ letzterTag infoTag then .rechtzeitig
  else if tag ≤ letzterTag infoTag + verschiebungHoechstens then .offen
  else .verspaetet

/-- § 5 Abs 2: Information zwei Tage vor der Vertragserklärung (zu spät, das Recht entsteht), Information und Belehrung
    schriftlich am Tag des Vertragsschlusses: Tag 14 ist rechtzeitig; Tag 15 bis 18 hängt davon ab, ob Tag 14
    ein freier Tag ist (`offen`); Tag 19 ist verspätet. -/
theorem frist_grenze :
    pruefen (some 2) (some 0) 14 = .rechtzeitig ∧ pruefen (some 2) (some 0) 15 = .offen ∧
    pruefen (some 2) (some 0) 18 = .offen ∧ pruefen (some 2) (some 0) 19 = .verspaetet := by decide

/-- § 5 Abs 1: Lag die Information eine Woche vorher vor, gibt es kein Rücktrittsrecht nach § 5 Abs 1. -/
theorem kein_recht_bei_rechtzeitiger_information : pruefen (some 7) (some (-7)) 3 = .keinRecht := by decide

/-- § 5 Abs 2 Satz 1: Vor dem Zustandekommen ist der Rücktritt immer rechtzeitig, wenn das Recht besteht (für alle Tage). -/
theorem vor_zustandekommen_rechtzeitig (v : Option Nat) (i : Option Int) (t : Int) (hv : rechtEntsteht v = true)
    (ht : t ≤ 0) : pruefen v i t = .rechtzeitig := by
  have : t ≤ letzterTag i := by
    cases i with
    | none => simp [letzterTag]; omega
    | some i => simp [letzterTag, fristbeginn]; omega
  simp [pruefen, hv, this]

/-- Beispiel zu `vor_zustandekommen_rechtzeitig`: vier Tage Vorlauf, Information nie, Rücktritt am Tag des Vertragsschlusses. -/
example : pruefen (some 4) none 0 = .rechtzeitig := vor_zustandekommen_rechtzeitig (some 4) none 0 (by decide) (by decide)

/-- § 5 Abs 2 Satz 2 („frühestens jedoch“): Eine Information vor dem Vertrag wirkt wie eine bei Vertragsschluss, für alle
    Tage davor. -/
theorem info_vor_vertrag_wie_bei_vertrag (i : Int) (h : i ≤ 0) : letzterTag (some i) = letzterTag (some 0) := by
  simp [letzterTag, fristbeginn]; omega

/-- Beispiel zu `info_vor_vertrag_wie_bei_vertrag`: Information drei Tage vor dem Vertrag, Ende wie bei Information am Tag des
    Vertrags (Tag 14). -/
example : letzterTag (some (-3)) = letzterTag (some 0) := info_vor_vertrag_wie_bei_vertrag (-3) (by decide)

/-- **Befund:** § 5 Abs 2 Satz 3: Ein Rücktritt nach Abs 1 und 2 ist im Modell nur bis Tag 42 rechtzeitig, für alle Eingaben
    (danach offen, verspätet oder kein Recht). Ausgewiesen: folgt unmittelbar aus der Kappung in `letzterTag`. -/
theorem nie_nach_sechs_wochen (v : Option Nat) (i : Option Int) (t : Int) (h : pruefen v i t = .rechtzeitig) : t ≤ 42 := by
  have hl : letzterTag i ≤ 42 := by
    cases i with
    | none => simp [letzterTag]
    | some i => simp [letzterTag]; omega
  unfold pruefen at h
  split at h
  · cases h
  · split at h
    · omega
    · split at h <;> cases h

/-- Beispiel zu `nie_nach_sechs_wochen`: Information an Tag 30, ein Rücktritt an Tag 43 ist nicht rechtzeitig. -/
example : pruefen none (some 30) 43 ≠ .rechtzeitig := fun h => absurd (nie_nach_sechs_wochen none (some 30) 43 h) (by decide)

/-- **Befund:** Nach Tag 46 (sechs Wochen und die längste mögliche Verschiebung) ist ein Rücktritt nach Abs 1 und 2 nie
    rechtzeitig und nie offen, für alle Eingaben: Entweder gab es kein Recht, oder er ist verspätet. Ausgewiesen: folgt aus der
    Kappung in `letzterTag` und `verschiebungHoechstens`. -/
theorem nie_nach_tag_46 (v : Option Nat) (i : Option Int) (t : Int) (ht : 46 < t) :
    pruefen v i t = .keinRecht ∨ pruefen v i t = .verspaetet := by
  have hl : letzterTag i ≤ 42 := by
    cases i with
    | none => simp [letzterTag]
    | some i => simp [letzterTag]; omega
  unfold pruefen
  split
  · exact Or.inl rfl
  · have h1 : ¬ t ≤ letzterTag i := by omega
    have h2 : ¬ t ≤ letzterTag i + (verschiebungHoechstens : Int) := by simp [verschiebungHoechstens]; omega
    simp [h1, h2]

/-- Beispiel zu `nie_nach_tag_46`: ohne Information, Rücktritt an Tag 47. -/
example : pruefen none none 47 = .keinRecht ∨ pruefen none none 47 = .verspaetet := nie_nach_tag_46 none none 47 (by decide)

/-- § 5 Abs 2 Satz 3: Ohne Information und Belehrung bleibt das Recht bis Tag 42; Tag 43 bis 46 hängt vom Kalender ab, an
    Tag 47 ist es jedenfalls erloschen. -/
theorem ohne_info_sechs_wochen :
    pruefen none none 42 = .rechtzeitig ∧ pruefen none none 43 = .offen ∧ pruefen none none 46 = .offen ∧
    pruefen none none 47 = .verspaetet := by decide

/-- **Befund (ausgewiesen: folgt unmittelbar aus `letzterTag`):** Ab einer Information an Tag 28 endet die Frist immer an Tag 42 (für alle späteren Tage); an Tag 28 sind das
    noch genau 14 Tage, ab Tag 29 werden sie gekürzt. -/
theorem kappe_ab_tag_28 (i : Int) (h : 28 ≤ i) : letzterTag (some i) = 42 := by
  simp [letzterTag, fristbeginn]; omega

/-- Beispiel zu `kappe_ab_tag_28`: Information an Tag 40, das rechnerische Ende bleibt Tag 42. -/
example : letzterTag (some 40) = 42 := kappe_ab_tag_28 40 (by decide)

/-- Grenzen an Tag 27 und 28: An Tag 27 informiert, endet die Frist an Tag 41 (volle 14 Tage), an Tag 28 an Tag 42. -/
theorem kappe_grenze : letzterTag (some 27) = 41 ∧ letzterTag (some 28) = 42 ∧ letzterTag (some 29) = 42 := by decide

/-- An Tag 35 informiert: noch sieben Tage, Tag 42 rechtzeitig, Tag 43 offen (Kalender), Tag 47 verspätet. -/
theorem spaete_info_sieben_tage :
    pruefen none (some 35) 42 = .rechtzeitig ∧ pruefen none (some 35) 43 = .offen ∧
    pruefen none (some 35) 47 = .verspaetet := by decide

/-- **Befund (ausgewiesen: folgt unmittelbar aus `letzterTag`):** Das Ende der Frist rückt durch eine spätere Information nie
    nach vorn (für alle Tage). Die verbleibende Dauer ab
    der Information kann trotzdem kürzer werden (`spaete_info_sieben_tage`). -/
theorem spaetere_info_ende_nie_frueher (i i' : Int) (h : i ≤ i') : letzterTag (some i) ≤ letzterTag (some i') := by
  simp [letzterTag, fristbeginn]; omega

/-- Beispiel zu `spaetere_info_ende_nie_frueher`: Information an Tag 20 (Ende Tag 34) und an Tag 35 (Ende Tag 42). -/
example : letzterTag (some 20) ≤ letzterTag (some 35) := spaetere_info_ende_nie_frueher 20 35 (by decide)

/-! ## § 5 Abs 3: Wohnbauförderung bleibt aus -/

/-- § 5 Abs 3 mit § 902 ABGB (Lesart): letzter Tag, gezählt ab der Information über das Unterbleiben der Förderung (Tag 0).
    `belehrungTag`: Tag der schriftlichen Belehrung, „gleichzeitig oder nachher“ (also ab Tag 0); `none`: keine. -/
def letzterTagFoerderung : Option Nat → Nat
  | none => 42
  | some b => min (b + 14) 42

/-- § 5 Abs 3 Satz 1: Rücktritt, wenn eine „von den Parteien dem Vertrag zugrunde gelegte“ Förderung (`zugrundeGelegt`,
    Tatsache) „ganz oder in erheblichem Ausmaß aus nicht bei ihm gelegenen Gründen nicht gewährt wird“. Die beiden letzten Teile
    sind Wertungen: `erheblich` (bei völligem Ausbleiben `ja`) und `nichtBeimErwerber`. -/
def pruefenFoerderung (zugrundeGelegt : Bool) (erheblich nichtBeimErwerber : Wertung) (belehrungTag : Option Nat)
    (tag : Nat) : Ergebnis :=
  if !zugrundeGelegt then .keinRecht else
  match Grundlagen.Wertung.Wertung.und erheblich nichtBeimErwerber with
  | .nein => .keinRecht
  | .offen => .offen
  | .ja =>
    if tag ≤ letzterTagFoerderung belehrungTag then .rechtzeitig
    else if tag ≤ letzterTagFoerderung belehrungTag + verschiebungHoechstens then .offen
    else .verspaetet

/-- § 5 Abs 3: Belehrung mit der Information (Tag 0): Tag 14 rechtzeitig, Tag 15 offen (Kalender), Tag 19 verspätet;
    Belehrung an Tag 30: Tag 42 rechtzeitig, Tag 46 offen, Tag 47 verspätet; die übrigen Ausgänge. -/
theorem foerderung_grenze :
    pruefenFoerderung true .ja .ja (some 0) 14 = .rechtzeitig ∧ pruefenFoerderung true .ja .ja (some 0) 15 = .offen ∧
    pruefenFoerderung true .ja .ja (some 0) 19 = .verspaetet ∧
    pruefenFoerderung true .ja .ja (some 30) 42 = .rechtzeitig ∧ pruefenFoerderung true .ja .ja (some 30) 46 = .offen ∧
    pruefenFoerderung true .ja .ja (some 30) 47 = .verspaetet ∧
    pruefenFoerderung true .ja .nein (some 0) 3 = .keinRecht ∧ pruefenFoerderung true .offen .ja (some 0) 3 = .offen ∧
    pruefenFoerderung false .ja .ja (some 0) 3 = .keinRecht := by decide

/-- § 5 Abs 3 Satz 4: Auch nach Abs 3 ist ein Rücktritt nach Tag 42 nie rechtzeitig, für alle Eingaben. -/
theorem foerderung_nie_nach_sechs_wochen (z : Bool) (e n : Wertung) (b : Option Nat) (t : Nat)
    (h : pruefenFoerderung z e n b t = .rechtzeitig) : t ≤ 42 := by
  have hl : letzterTagFoerderung b ≤ 42 := by
    cases b with
    | none => simp [letzterTagFoerderung]
    | some b => simp [letzterTagFoerderung]; omega
  unfold pruefenFoerderung at h
  split at h
  · cases h
  split at h
  · cases h
  · cases h
  · split at h
    · omega
    · split at h <;> cases h

/-- Beispiel zu `foerderung_nie_nach_sechs_wochen`: Belehrung an Tag 30, ein Rücktritt an Tag 43 ist nicht rechtzeitig. -/
example : pruefenFoerderung true .ja .ja (some 30) 43 ≠ .rechtzeitig :=
  fun h => absurd (foerderung_nie_nach_sechs_wochen true .ja .ja (some 30) 43 h) (by decide)

/-! ## Kalender: das Band für einen bestimmten Vertrag (§ 5 Abs 1 und 2 BTVG mit Art 5 des Übereinkommens, Issue #772) -/

/-- Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen: Ist der Tag `t` (Tageszahl,
    `Grundlagen.Datum.toTag`) ein Samstag, Sonntag oder gesetzlicher Feiertag (die dreizehn Feiertage, `ARG.Feiertage.istFeiertag`;
    dieselbe Liste wie Art I § 1 Abs 1 Feiertagsruhegesetz 1957)? Bei `mitKarfreitag` zählt auch der Karfreitag (zwei Tage vor
    `ARG.Feiertage.osterTag`), den Österreich 1982 als Feiertag notifiziert hat (siehe Kopf). -/
def frei (mitKarfreitag : Bool) (t : Nat) : Bool :=
  decide (5 ≤ AVG.Fristen.wtNr t) || ARG.Feiertage.istFeiertag (Grundlagen.Datum.ofTag t) ||
    (mitKarfreitag && t + 2 == ARG.Feiertage.osterTag (Grundlagen.Datum.ofTag t).jahr)

/-- Der erste Tag ab `t`, der nicht `frei` ist (höchstens `n` Schritte). -/
def naechsterWerktag (mitKarfreitag : Bool) : Nat → Nat → Nat
  | 0, t => t
  | n + 1, t => if frei mitKarfreitag t then naechsterWerktag mitKarfreitag n (t + 1) else t

/-- Art 5 Satz 2 des Übereinkommens: Fällt das Ende `t` auf einen freien Tag, wird die Frist bis zum nächstfolgenden Werktag
    verlängert (sieben Schritte; die längste Folge freier Tage ist vier, siehe Kopf). -/
def verschoben (mitKarfreitag : Bool) (t : Nat) : Nat := naechsterWerktag mitKarfreitag 7 t

/-- Der früheste letzte Tag einer Frist mit dem rechnerischen Ende `e`: verlängert nur, wenn die Verlängerung für die Frist gilt
    (`w = ja`), und dann über den Karfreitag nur, wenn er als Feiertag zählt (`kf = ja`). -/
def fruehestes (kf : Wertung) (e : Nat) (w : Wertung) : Nat :=
  match w, kf with
  | .ja, .ja => verschoben true e
  | .ja, _ => verschoben false e
  | _, _ => e

/-- Der späteste letzte Tag einer Frist mit dem rechnerischen Ende `e`: unverlängert nur, wenn die Verlängerung für sie nicht gilt
    (`w = nein`); über den Karfreitag, außer er zählt nicht (`kf = nein`). -/
def spaetestes (kf : Wertung) (e : Nat) (w : Wertung) : Nat :=
  match w, kf with
  | .nein, _ => e
  | _, .nein => verschoben false e
  | _, _ => verschoben true e

/-- Eine Rücktrittslage nach § 5 Abs 1 und 2 in Kalenderdaten. Tatsachen ohne Voreinstellung; die drei Wertungen stehen auf
    `offen` (siehe Kopf, Lesarten). -/
structure Kalenderlage where
  /-- Tag, an dem der Vertrag zustande kommt (§ 5 Abs 2 Satz 2 und 3). -/
  vertrag : Grundlagen.Datum
  /-- § 5 Abs 1: So viele Tage vor der Vertragserklärung lag die Information vollständig schriftlich vor; `none`: gar nicht. -/
  vorlaufTage : Option Nat
  /-- § 5 Abs 2 Satz 2: Tag, an dem Information und Belehrung schriftlich vorlagen; `none`: nie. -/
  info : Option Grundlagen.Datum
  /-- Wertung: Wird das Ende der 14-Tage-Frist nach Art 5 des Übereinkommens (oder § 903 Satz 3 ABGB) verlängert? -/
  verschiebungFrist : Wertung := .offen
  /-- Wertung: Wird das Erlöschen „spätestens sechs Wochen nach dem Zustandekommen“ ebenso verlängert? -/
  verschiebungErloeschen : Wertung := .offen
  /-- Wertung: Zählt der Karfreitag als Tag, der „wie ein gesetzlicher Feiertag behandelt wird“ (Art 5; 1982 notifiziert, seit
      2019 kein Feiertag nach § 7 Abs 2 ARG)? -/
  karfreitag : Wertung := .offen
  deriving Repr

/-- § 5 Abs 2 Satz 1 und 2 mit § 902 Abs 1 ABGB: rechnerisches Ende der 14 Tage, gezählt ab dem Tag, an dem Information und
    Belehrung vorlagen, frühestens ab dem Zustandekommen; `none` ohne Information und Belehrung. -/
def Kalenderlage.ende14 (l : Kalenderlage) : Option Nat :=
  l.info.map fun i => max i.toTag l.vertrag.toTag + 14

/-- § 5 Abs 2 Satz 3 mit § 902 Abs 2 ABGB: Das Recht erlischt sechs Wochen nach dem Zustandekommen, am gleichen Wochentag
    (Tag 42). -/
def Kalenderlage.ende42 (l : Kalenderlage) : Nat := l.vertrag.toTag + 42

/-- Das rechnerische Ende ohne Verlängerung: das frühere der beiden Enden. -/
def Kalenderlage.rechnerischesEnde (l : Kalenderlage) : Nat :=
  match l.ende14 with
  | none => l.ende42
  | some e => min e l.ende42

/-- Der früheste letzte Tag, je nach den Wertungen. -/
def Kalenderlage.fruehestesEnde (l : Kalenderlage) : Nat :=
  match l.ende14 with
  | none => fruehestes l.karfreitag l.ende42 l.verschiebungErloeschen
  | some e => min (fruehestes l.karfreitag e l.verschiebungFrist)
      (fruehestes l.karfreitag l.ende42 l.verschiebungErloeschen)

/-- Der späteste letzte Tag, je nach den Wertungen. -/
def Kalenderlage.spaetestesEnde (l : Kalenderlage) : Nat :=
  match l.ende14 with
  | none => spaetestes l.karfreitag l.ende42 l.verschiebungErloeschen
  | some e => min (spaetestes l.karfreitag e l.verschiebungFrist)
      (spaetestes l.karfreitag l.ende42 l.verschiebungErloeschen)

/-- § 5 Abs 1 und 2 im Kalender: Prüfung eines Rücktritts, der am Tag `erklaerung` erklärt ist. Bis zum frühesten letzten Tag
    `rechtzeitig`, nach dem spätesten `verspaetet`, dazwischen `offen`: Dort hängt es an einer offenen Wertung. Anders als
    `pruefen` gibt es kein pauschales Band von vier Tagen: Fällt das Ende auf einen Werktag, entscheidet der Kalender
    (`kein_band_am_werktag`). -/
def pruefenAm (l : Kalenderlage) (erklaerung : Grundlagen.Datum) : Ergebnis :=
  if !rechtEntsteht l.vorlaufTage then .keinRecht
  else if erklaerung.toTag ≤ l.fruehestesEnde then .rechtzeitig
  else if erklaerung.toTag ≤ l.spaetestesEnde then .offen
  else .verspaetet

/-! ### Hilfssätze (ausgewiesen) -/

/-- Ausgewiesen: Die Verlängerung rückt das Ende nie vor. -/
theorem le_naechsterWerktag (k : Bool) : ∀ (n t : Nat), t ≤ naechsterWerktag k n t := by
  intro n
  induction n with
  | zero => intro t; exact Nat.le_refl t
  | succ n ih =>
    intro t
    simp only [naechsterWerktag]
    split
    · exact Nat.le_trans (Nat.le_succ t) (ih (t + 1))
    · exact Nat.le_refl t

/-- Ausgewiesen: Die Verlängerung rückt das Ende nie vor. -/
theorem le_verschoben (k : Bool) (t : Nat) : t ≤ verschoben k t := le_naechsterWerktag k 7 t

/-- Ausgewiesen: Ohne Karfreitag gibt es nie mehr freie Tage als mit. -/
theorem frei_ohne_dann_mit (t : Nat) (h : frei false t = true) : frei true t = true := by
  simp only [frei, Bool.false_and, Bool.or_false] at h
  simp [frei, h]

/-- Ausgewiesen: Ohne Karfreitag endet die Verlängerung nie später als mit. -/
theorem naechsterWerktag_ohne_le_mit : ∀ (n t : Nat), naechsterWerktag false n t ≤ naechsterWerktag true n t := by
  intro n
  induction n with
  | zero => intro t; exact Nat.le_refl t
  | succ n ih =>
    intro t
    simp only [naechsterWerktag]
    cases h1 : frei true t
    · have h0 : frei false t = false := by
        cases h2 : frei false t
        · rfl
        · exact absurd (frei_ohne_dann_mit t h2) (by simp [h1])
      simp [h0]
    · cases h0 : frei false t
      · simp only [Bool.false_eq_true, ↓reduceIte]
        exact Nat.le_trans (Nat.le_succ t) (le_naechsterWerktag true n (t + 1))
      · simp only [↓reduceIte]
        exact ih (t + 1)

/-- Ausgewiesen: Ohne Karfreitag endet die Verlängerung nie später als mit. -/
theorem verschoben_ohne_le_mit (t : Nat) : verschoben false t ≤ verschoben true t := naechsterWerktag_ohne_le_mit 7 t

/-- Ausgewiesen: An einem Tag, der auch mit Karfreitag kein freier Tag ist, verlängert sich nichts. -/
theorem verschoben_werktag (k : Bool) (t : Nat) (h : frei true t = false) : verschoben k t = t := by
  have h0 : frei k t = false := by
    cases k
    · cases h2 : frei false t
      · rfl
      · exact absurd (frei_ohne_dann_mit t h2) (by simp [h])
    · exact h
  simp [verschoben, naechsterWerktag, h0]

/-- Ausgewiesen: `e ≤ fruehestes ≤ spaetestes ≤ verschoben true e`. -/
theorem fruehestes_spaetestes (kf : Wertung) (e : Nat) (w : Wertung) :
    e ≤ fruehestes kf e w ∧ fruehestes kf e w ≤ spaetestes kf e w ∧ spaetestes kf e w ≤ verschoben true e := by
  have a := le_verschoben false e
  have b := verschoben_ohne_le_mit e
  cases w <;> cases kf <;> simp [fruehestes, spaetestes] <;> omega

/-- Ausgewiesen: Entscheidet man die Wertungen, rückt der früheste letzte Tag nie vor und der späteste nie zurück. -/
theorem fruehestes_spaetestes_mono (kf kf' : Wertung) (e : Nat) (w w' : Wertung)
    (hk : Grundlagen.Wertung.Wertung.Verfeinert kf kf') (h : Grundlagen.Wertung.Wertung.Verfeinert w w') :
    fruehestes kf e w ≤ fruehestes kf' e w' ∧ spaetestes kf' e w' ≤ spaetestes kf e w := by
  have a := le_verschoben false e
  have b := verschoben_ohne_le_mit e
  rcases hk with hk | hk <;> rcases h with h | h <;> subst hk <;> subst h <;>
    first
    | (cases kf' <;> cases w' <;> simp [fruehestes, spaetestes] <;> omega)
    | (cases kf' <;> cases w <;> simp [fruehestes, spaetestes] <;> omega)
    | (cases kf <;> cases w' <;> simp [fruehestes, spaetestes] <;> omega)
    | (cases kf <;> cases w <;> simp [fruehestes, spaetestes] <;> omega)

/-- Ausgewiesen: Das rechnerische Ende liegt nie nach dem frühesten, das späteste nie nach dem (mit Karfreitag) verlängerten
    rechnerischen Ende. -/
theorem enden_geordnet (l : Kalenderlage) :
    l.rechnerischesEnde ≤ l.fruehestesEnde ∧ l.fruehestesEnde ≤ l.spaetestesEnde ∧
      l.spaetestesEnde ≤ verschoben true l.rechnerischesEnde := by
  have h42 := fruehestes_spaetestes l.karfreitag l.ende42 l.verschiebungErloeschen
  unfold Kalenderlage.rechnerischesEnde Kalenderlage.fruehestesEnde Kalenderlage.spaetestesEnde
  cases l.ende14 with
  | none => exact ⟨h42.1, h42.2.1, h42.2.2⟩
  | some e =>
    have h14 := fruehestes_spaetestes l.karfreitag e l.verschiebungFrist
    simp only
    have m2 : min (fruehestes l.karfreitag e l.verschiebungFrist)
        (fruehestes l.karfreitag l.ende42 l.verschiebungErloeschen) ≤
        min (spaetestes l.karfreitag e l.verschiebungFrist)
          (spaetestes l.karfreitag l.ende42 l.verschiebungErloeschen) :=
      Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) h14.2.1, Nat.le_trans (Nat.min_le_right _ _) h42.2.1⟩
    rcases Nat.le_total e l.ende42 with h | h
    · rw [Nat.min_eq_left h]
      exact ⟨Nat.le_min.mpr ⟨h14.1, Nat.le_trans h h42.1⟩, m2, Nat.le_trans (Nat.min_le_left _ _) h14.2.2⟩
    · rw [Nat.min_eq_right h]
      exact ⟨Nat.le_min.mpr ⟨Nat.le_trans h h14.1, h42.1⟩, m2, Nat.le_trans (Nat.min_le_right _ _) h42.2.2⟩

/-- **Satz (Kalender und Tageszählung):** Das rechnerische Ende im Kalender ist das Ende von `letzterTag`, gezählt ab dem Tag
    des Zustandekommens, für jede Lage. Beide Modelle rechnen also dieselbe Frist. -/
theorem rechnerischesEnde_wie_letzterTag (l : Kalenderlage) :
    (l.rechnerischesEnde : Int) =
      l.vertrag.toTag + letzterTag (l.info.map fun i => (i.toTag : Int) - l.vertrag.toTag) := by
  simp only [Kalenderlage.rechnerischesEnde, Kalenderlage.ende14, Kalenderlage.ende42]
  cases l.info with
  | none => simp [letzterTag]
  | some i => simp [letzterTag, fristbeginn]; omega

/-! ### Sätze -/

/-- **Satz (kein Band an einem Werktag):** Fällt das rechnerische Ende auf einen Tag, der kein Samstag, Sonntag, Feiertag oder
    Karfreitag ist, gibt es für jede Lage und jede Wertung kein offenes Band: Bis zu diesem Tag ist der Rücktritt rechtzeitig,
    am Tag danach verspätet (wenn das Recht besteht). -/
theorem kein_band_am_werktag (l : Kalenderlage) (h : frei true l.rechnerischesEnde = false) (d : Grundlagen.Datum) :
    pruefenAm l d = if !rechtEntsteht l.vorlaufTage then .keinRecht
      else if d.toTag ≤ l.rechnerischesEnde then .rechtzeitig else .verspaetet := by
  obtain ⟨h1, h2, h3⟩ := enden_geordnet l
  rw [verschoben_werktag _ _ h] at h3
  have hf : l.fruehestesEnde = l.rechnerischesEnde := by omega
  have hs : l.spaetestesEnde = l.rechnerischesEnde := by omega
  unfold pruefenAm
  rw [hf, hs]
  split
  · rfl
  · split
    · rfl
    · simp

/-- **Satz (bis zum rechnerischen Ende immer rechtzeitig):** Besteht das Recht, ist ein Rücktritt bis zum rechnerischen Ende
    rechtzeitig, für jede Lage und jede Wertung (bei der Zählung nach § 902 ABGB, siehe Kopf). -/
theorem rechtzeitig_bis_rechnerisch (l : Kalenderlage) (d : Grundlagen.Datum) (hr : rechtEntsteht l.vorlaufTage = true)
    (hd : d.toTag ≤ l.rechnerischesEnde) : pruefenAm l d = .rechtzeitig := by
  have := (enden_geordnet l).1
  have hd' : d.toTag ≤ l.fruehestesEnde := by omega
  simp [pruefenAm, hr, hd']

/-- **Satz (nach der längsten Verlängerung immer verspätet):** Besteht das Recht, ist ein Rücktritt nach dem Tag, auf den Art 5
    des Übereinkommens das rechnerische Ende höchstens verlängert (Samstag, Sonntag, Feiertag und Karfreitag als freie Tage),
    verspätet, für jede Lage und jede Wertung (bei der Zählung nach § 902 ABGB). -/
theorem verspaetet_nach_verschiebung (l : Kalenderlage) (d : Grundlagen.Datum) (hr : rechtEntsteht l.vorlaufTage = true)
    (hd : verschoben true l.rechnerischesEnde < d.toTag) : pruefenAm l d = .verspaetet := by
  obtain ⟨_, h2, h3⟩ := enden_geordnet l
  have a : ¬ d.toTag ≤ l.fruehestesEnde := by omega
  have b : ¬ d.toTag ≤ l.spaetestesEnde := by omega
  simp [pruefenAm, hr, a, b]

/-- **Satz (der Kalender widerspricht der Tageszählung nicht):** Ist ein Rücktritt nach `pruefen` (Tage ab dem Zustandekommen,
    mit dem Band von vier Tagen) rechtzeitig, ist er es auch im Kalender; „kein Recht“ stimmt überein; ist er nach `pruefen`
    verspätet und verlängert sich das Ende höchstens um `verschiebungHoechstens` Tage, ist er es auch im Kalender. Für jede
    Lage und jede Wertung. -/
theorem pruefenAm_wie_pruefen (l : Kalenderlage) (d : Grundlagen.Datum) :
    let r := pruefen l.vorlaufTage (l.info.map fun i => (i.toTag : Int) - l.vertrag.toTag)
      ((d.toTag : Int) - l.vertrag.toTag)
    (r = .rechtzeitig → pruefenAm l d = .rechtzeitig) ∧
    (r = .keinRecht ↔ pruefenAm l d = .keinRecht) ∧
    (r = .verspaetet → verschoben true l.rechnerischesEnde ≤ l.rechnerischesEnde + verschiebungHoechstens →
      pruefenAm l d = .verspaetet) := by
  intro r
  have he := rechnerischesEnde_wie_letzterTag l
  refine ⟨fun h => ?_, ?_, fun h hv => ?_⟩
  · simp only [r, pruefen] at h
    split at h
    · cases h
    · rename_i hr
      split at h
      · exact rechtzeitig_bis_rechnerisch l d (by simpa using hr) (by omega)
      · split at h <;> cases h
  · simp only [r, pruefen, pruefenAm]
    cases rechtEntsteht l.vorlaufTage
    · simp
    · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      constructor
      · intro h; split at h <;> (try split at h) <;> cases h
      · intro h; split at h <;> (try split at h) <;> cases h
  · simp only [r, pruefen] at h
    split at h
    · cases h
    · rename_i hr
      split at h
      · cases h
      · split at h
        · cases h
        · rename_i _ h2
          simp only [verschiebungHoechstens] at h2 hv
          exact verspaetet_nach_verschiebung l d (by simpa using hr) (by omega)

/-- **Satz (das Erlöschen begrenzt auch eine verlängerte 14-Tage-Frist):** Gilt die Verlängerung für das Erlöschen nach sechs
    Wochen nicht (`verschiebungErloeschen = nein`), ist ein Rücktritt nach Tag 42 verspätet, wenn das Recht besteht, für jede
    Lage und jede andere Wertung. -/
theorem erloeschen_ohne_verschiebung_begrenzt (l : Kalenderlage) (d : Grundlagen.Datum)
    (hr : rechtEntsteht l.vorlaufTage = true) (hw : l.verschiebungErloeschen = .nein) (hd : l.ende42 < d.toTag) :
    pruefenAm l d = .verspaetet := by
  have hs : l.spaetestesEnde ≤ l.ende42 := by
    unfold Kalenderlage.spaetestesEnde
    cases l.ende14 with
    | none => simp [hw, spaetestes]
    | some e => simp only [hw, spaetestes]; exact Nat.min_le_right _ _
  have o := (enden_geordnet l).2.1
  have a : ¬ d.toTag ≤ l.fruehestesEnde := by omega
  have b : ¬ d.toTag ≤ l.spaetestesEnde := by omega
  simp [pruefenAm, hr, a, b]

/-! ### Offene Wertungen: Monotonie und Exaktheit (Schnittstelle aus `Grundlagen.WertungSchnittstelle`) -/

open Grundlagen.WertungSchnittstelle (Verfeinerbar) in
/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Verfeinerbar Ergebnis := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Die Lage `l` mit den drei Wertungen aus `p` (Frist, Erlöschen, Karfreitag). Ausgewiesen: Hilfsdefinition. -/
def Kalenderlage.mit (l : Kalenderlage) (p : Wertung × Wertung × Wertung) : Kalenderlage :=
  { l with verschiebungFrist := p.1, verschiebungErloeschen := p.2.1, karfreitag := p.2.2 }

/-- Ausgewiesen: Entscheidet man die Wertungen, rückt der früheste letzte Tag nie vor und der späteste nie zurück. -/
theorem enden_mono (l : Kalenderlage) (p p' : Wertung × Wertung × Wertung)
    (h : Grundlagen.Wertung.Wertung.Verfeinert p.1 p'.1 ∧ (Grundlagen.Wertung.Wertung.Verfeinert p.2.1 p'.2.1 ∧
      Grundlagen.Wertung.Wertung.Verfeinert p.2.2 p'.2.2)) :
    (l.mit p).fruehestesEnde ≤ (l.mit p').fruehestesEnde ∧ (l.mit p').spaetestesEnde ≤ (l.mit p).spaetestesEnde := by
  have a := fruehestes_spaetestes_mono p.2.2 p'.2.2 l.ende42 p.2.1 p'.2.1 h.2.2 h.2.1
  simp only [Kalenderlage.fruehestesEnde, Kalenderlage.spaetestesEnde, Kalenderlage.mit, Kalenderlage.ende14,
    Kalenderlage.ende42] at *
  cases l.info with
  | none => exact a
  | some i =>
    have b := fruehestes_spaetestes_mono p.2.2 p'.2.2 (max i.toTag l.vertrag.toTag + 14) p.1 p'.1 h.2.2 h.1
    simp only [Option.map_some]
    omega

open Grundlagen.WertungSchnittstelle (Monoton) in
/-- **Satz (Monotonie):** Für jede Lage und jeden Tag der Erklärung gilt: Entscheidet man die Wertungen (Verlängerung der Frist,
    des Erlöschens, Karfreitag), bleibt ein entschiedenes Ergebnis, wie es ist. -/
theorem pruefenAm_monoton (l : Kalenderlage) (d : Grundlagen.Datum) :
    Monoton (fun p : Wertung × Wertung × Wertung => pruefenAm (l.mit p) d) := by
  intro p p' h
  obtain ⟨hf, hs⟩ := enden_mono l p p' h
  have o' := (enden_geordnet (l.mit p')).2.1
  show pruefenAm (l.mit p) d = .offen ∨ pruefenAm (l.mit p) d = pruefenAm (l.mit p') d
  have hv : (l.mit p).vorlaufTage = l.vorlaufTage := rfl
  have hv' : (l.mit p').vorlaufTage = l.vorlaufTage := rfl
  unfold pruefenAm
  rw [hv, hv']
  generalize (l.mit p).fruehestesEnde = a at *
  generalize (l.mit p).spaetestesEnde = b at *
  generalize (l.mit p').fruehestesEnde = a' at *
  generalize (l.mit p').spaetestesEnde = b' at *
  cases rechtEntsteht l.vorlaufTage
  · exact Or.inr rfl
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    by_cases x : d.toTag ≤ a
    · have x' : d.toTag ≤ a' := by omega
      simp [x, x']
    · by_cases y : d.toTag ≤ b
      · simp [x, y]
      · have x' : ¬ d.toTag ≤ a' := by omega
        have y' : ¬ d.toTag ≤ b' := by omega
        simp [x, y, x', y']

/-- Ausgewiesen: Entscheidet man die offenen Wertungen mit `ja`, fallen frühester und spätester letzter Tag auf den bisher
    spätesten; mit `nein` auf den bisher frühesten. -/
theorem fruehestes_spaetestes_entschieden (kf : Wertung) (e : Nat) (w : Wertung) :
    let ja := Grundlagen.WertungSchnittstelle.entscheideWertung
    fruehestes (ja kf .ja) e (ja w .ja) = spaetestes kf e w ∧
    spaetestes (ja kf .ja) e (ja w .ja) = spaetestes kf e w ∧
    fruehestes (ja kf .nein) e (ja w .nein) = fruehestes kf e w ∧
    spaetestes (ja kf .nein) e (ja w .nein) = fruehestes kf e w := by
  cases w <;> cases kf <;> simp [Grundlagen.WertungSchnittstelle.entscheideWertung, fruehestes, spaetestes]

/-- Die Belegung, die jede offene Wertung mit `v` entscheidet. Ausgewiesen: Hilfsdefinition. -/
def entscheideAlle (p : Wertung × Wertung × Wertung) (v : Wertung) : Wertung × Wertung × Wertung :=
  (Grundlagen.WertungSchnittstelle.entscheideWertung p.1 v, Grundlagen.WertungSchnittstelle.entscheideWertung p.2.1 v,
    Grundlagen.WertungSchnittstelle.entscheideWertung p.2.2 v)

/-- Ausgewiesen: dasselbe für die Enden einer Lage. -/
theorem enden_entschieden (l : Kalenderlage) (p : Wertung × Wertung × Wertung) :
    (l.mit (entscheideAlle p .ja)).fruehestesEnde = (l.mit p).spaetestesEnde ∧
    (l.mit (entscheideAlle p .ja)).spaetestesEnde = (l.mit p).spaetestesEnde ∧
    (l.mit (entscheideAlle p .nein)).fruehestesEnde = (l.mit p).fruehestesEnde ∧
    (l.mit (entscheideAlle p .nein)).spaetestesEnde = (l.mit p).fruehestesEnde := by
  have a := fruehestes_spaetestes_entschieden p.2.2 l.ende42 p.2.1
  simp only [Kalenderlage.fruehestesEnde, Kalenderlage.spaetestesEnde, Kalenderlage.mit, Kalenderlage.ende14,
    Kalenderlage.ende42, entscheideAlle] at *
  cases l.info with
  | none => simp only [Option.map_none]; exact a
  | some i =>
    have b := fruehestes_spaetestes_entschieden p.2.2 (max i.toTag l.vertrag.toTag + 14) p.1
    simp only [Option.map_some]
    rw [b.1, b.2.1, b.2.2.1, b.2.2.2, a.1, a.2.1, a.2.2.1, a.2.2.2]
    exact ⟨rfl, rfl, rfl, rfl⟩

open Grundlagen.WertungSchnittstelle (Exakt) in
/-- **Satz (Exaktheit):** Für jede Lage und jeden Tag der Erklärung gilt: Ist das Ergebnis `offen`, dann hängt es wirklich an
    den offenen Wertungen: Entscheidet man alle offenen mit `ja`, ist der Rücktritt rechtzeitig, mit `nein` verspätet. -/
theorem pruefenAm_exakt (l : Kalenderlage) (d : Grundlagen.Datum) :
    Exakt (fun p : Wertung × Wertung × Wertung => pruefenAm (l.mit p) d) := by
  intro p ho
  have ho' : pruefenAm (l.mit p) d = .offen := Decidable.of_not_not ho
  obtain ⟨e1, _, e3, e4⟩ := enden_entschieden l p
  have hv : ∀ q : Wertung × Wertung × Wertung, (l.mit q).vorlaufTage = l.vorlaufTage := fun _ => rfl
  have hr : rechtEntsteht l.vorlaufTage = true := by
    cases h : rechtEntsteht l.vorlaufTage
    · simp [pruefenAm, hv, h] at ho'
    · rfl
  have hlo : ¬ d.toTag ≤ (l.mit p).fruehestesEnde := by
    intro x; simp [pruefenAm, hv, hr, x] at ho'
  have hhi : d.toTag ≤ (l.mit p).spaetestesEnde := by
    apply Decidable.of_not_not; intro y; simp [pruefenAm, hv, hr, hlo, y] at ho'
  have r1 : pruefenAm (l.mit (entscheideAlle p .ja)) d = .rechtzeitig := by
    have x : d.toTag ≤ (l.mit (entscheideAlle p .ja)).fruehestesEnde := by rw [e1]; exact hhi
    simp [pruefenAm, hv, hr, x]
  have r2 : pruefenAm (l.mit (entscheideAlle p .nein)) d = .verspaetet := by
    have x : ¬ d.toTag ≤ (l.mit (entscheideAlle p .nein)).fruehestesEnde := by rw [e3]; exact hlo
    have y : ¬ d.toTag ≤ (l.mit (entscheideAlle p .nein)).spaetestesEnde := by rw [e4]; exact hlo
    simp [pruefenAm, hv, hr, x, y]
  refine ⟨entscheideAlle p .ja, entscheideAlle p .nein,
    ⟨Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert p.1 .ja,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert p.2.1 .ja,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert p.2.2 .ja⟩,
    ⟨Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert p.1 .nein,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert p.2.1 .nein,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert p.2.2 .nein⟩, ?_, ?_, ?_⟩
  · show pruefenAm _ d ≠ .offen
    rw [r1]; decide
  · show pruefenAm _ d ≠ .offen
    rw [r2]; decide
  · show ¬ (pruefenAm _ d = .offen ∨ pruefenAm _ d = pruefenAm _ d)
    rw [r1, r2]; decide

/-! ### Beispiele mit Kalenderdaten -/

/-- Information und Belehrung am Tag des Vertrags, die Information erst zwei Tage vor der Vertragserklärung (das Recht
    entsteht). -/
def lageAm (j m t : Nat) : Kalenderlage :=
  { vertrag := ⟨j, m, t⟩, vorlaufTage := some 2, info := some ⟨j, m, t⟩ }

open AVG.Fristen (tagNr)

/-- **Weihnachten (Band von drei Tagen):** Vertrag, Information und Belehrung am Freitag, 11. Dezember 2026. Die 14 Tage enden
    rechnerisch am Freitag, 25. Dezember (Feiertag); verlängert endet die Frist am Montag, 28. Dezember (26. Feiertag,
    27. Sonntag). Rechtzeitig bis 25. Dezember, offen vom 26. bis 28., verspätet ab 29. Dezember. Die Tageszählung (`pruefen`)
    lässt auch den 29. Dezember (Tag 18) offen. -/
theorem weihnachten_band :
    verschoben true (tagNr 2026 12 25) = tagNr 2026 12 28 ∧ verschoben false (tagNr 2026 12 25) = tagNr 2026 12 28 ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 25⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 26⟩ = .offen ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 28⟩ = .offen ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 29⟩ = .verspaetet ∧
    pruefen (some 2) (some 0) 18 = .offen := by decide

/-- Weihnachten, Wertung entschieden: Wird die 14-Tage-Frist verlängert, ist der 28. Dezember rechtzeitig und der 29.
    verspätet; wird sie nicht verlängert, ist schon der 26. Dezember verspätet. -/
theorem weihnachten_entschieden :
    pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .ja } ⟨2026, 12, 28⟩ = .rechtzeitig ∧
    pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .ja } ⟨2026, 12, 29⟩ = .verspaetet ∧
    pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .nein } ⟨2026, 12, 25⟩ = .rechtzeitig ∧
    pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .nein } ⟨2026, 12, 26⟩ = .verspaetet := by decide

/-- **Samstag:** Vertrag am Samstag, 10. Juli 2027, Information und Belehrung am selben Tag. Die 14 Tage enden am Samstag,
    24. Juli. Nach Art 5 des Übereinkommens verlängert der Samstag (nach § 903 Satz 3 ABGB allein nicht): Mit verlängerter Frist
    ist Montag, 26. Juli der letzte Tag. Offen am 25. und 26., verspätet ab 27. Juli. -/
theorem samstag_band :
    AVG.Fristen.wtNr (tagNr 2027 7 24) = 5 ∧ verschoben false (tagNr 2027 7 24) = tagNr 2027 7 26 ∧
    pruefenAm (lageAm 2027 7 10) ⟨2027, 7, 24⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2027 7 10) ⟨2027, 7, 25⟩ = .offen ∧
    pruefenAm { lageAm 2027 7 10 with verschiebungFrist := .ja } ⟨2027, 7, 26⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2027 7 10) ⟨2027, 7, 27⟩ = .verspaetet := by decide

/-- **Karfreitag:** Vertrag, Information und Belehrung am Freitag, 12. März 2027. Die 14 Tage enden am Karfreitag, 26. März.
    Zählt der Karfreitag (`ja`), endet die verlängerte Frist am Dienstag, 30. März (nach Samstag, Sonntag und Ostermontag);
    zählt er nicht, bleibt es beim 26. März, auch wenn die Frist sonst verlängert würde. -/
theorem karfreitag_band :
    verschoben true (tagNr 2027 3 26) = tagNr 2027 3 30 ∧ verschoben false (tagNr 2027 3 26) = tagNr 2027 3 26 ∧
    pruefenAm (lageAm 2027 3 12) ⟨2027, 3, 27⟩ = .offen ∧
    pruefenAm { lageAm 2027 3 12 with verschiebungFrist := .ja, karfreitag := .ja } ⟨2027, 3, 30⟩ = .rechtzeitig ∧
    pruefenAm { lageAm 2027 3 12 with verschiebungFrist := .ja, karfreitag := .nein } ⟨2027, 3, 27⟩ = .verspaetet ∧
    pruefenAm (lageAm 2027 3 12) ⟨2027, 3, 31⟩ = .verspaetet := by decide

/-- Beispiel zu `kein_band_am_werktag`: Vertrag am Dienstag, 1. Juni 2027; die 14 Tage enden am Dienstag, 15. Juni, einem
    Werktag. Der Satz gibt für den 16. Juni `verspaetet`, gleich wie die Wertungen stehen. -/
example : pruefenAm (lageAm 2027 6 1) ⟨2027, 6, 16⟩ = .verspaetet := by
  rw [kein_band_am_werktag (lageAm 2027 6 1) (by decide)]
  decide

/-- Beispiel zu `rechtzeitig_bis_rechnerisch`: Vertrag am 11. Dezember 2026, Rücktritt am 24. Dezember (vor dem rechnerischen
    Ende am 25. Dezember), rechtzeitig, auch wenn die Frist nicht verlängert wird. -/
example : pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .nein } ⟨2026, 12, 24⟩ = .rechtzeitig :=
  rechtzeitig_bis_rechnerisch _ _ (by decide) (by decide)

/-- Beispiel zu `verspaetet_nach_verschiebung`: Vertrag am 11. Dezember 2026, Rücktritt am 29. Dezember, nach dem verlängerten
    Ende (28. Dezember), auch wenn die Frist verlängert wird. -/
example : pruefenAm { lageAm 2026 12 11 with verschiebungFrist := .ja } ⟨2026, 12, 29⟩ = .verspaetet :=
  verspaetet_nach_verschiebung _ _ (by decide) (by decide)

/-- Beispiel zu `pruefenAm_wie_pruefen`: Vertrag am 11. Dezember 2026; Tag 14 nach der Tageszählung (25. Dezember) ist
    rechtzeitig, also auch im Kalender; Tag 19 (30. Dezember) ist dort verspätet, die Verlängerung beträgt drei Tage, also auch
    im Kalender. -/
example : pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 25⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2026 12 11) ⟨2026, 12, 30⟩ = .verspaetet :=
  ⟨(pruefenAm_wie_pruefen (lageAm 2026 12 11) ⟨2026, 12, 25⟩).1 (by decide),
    (pruefenAm_wie_pruefen (lageAm 2026 12 11) ⟨2026, 12, 30⟩).2.2 (by decide) (by decide)⟩

/-- **Erlöschen am Ostermontag:** Vertrag am Montag, 15. Februar 2027, nie informiert und belehrt. Das Recht erlischt
    rechnerisch am Montag, 29. März 2027 (Tag 42, Ostermontag), verlängert am Dienstag, 30. März. Mit offener Wertung ist der
    30. März offen, mit `ja` rechtzeitig (31. März verspätet), mit `nein` verspätet. -/
theorem ostermontag_erloeschen :
    let l : Kalenderlage := { vertrag := ⟨2027, 2, 15⟩, vorlaufTage := none, info := none }
    pruefenAm l ⟨2027, 3, 29⟩ = .rechtzeitig ∧ pruefenAm l ⟨2027, 3, 30⟩ = .offen ∧
    pruefenAm { l with verschiebungErloeschen := .ja } ⟨2027, 3, 30⟩ = .rechtzeitig ∧
    pruefenAm { l with verschiebungErloeschen := .ja } ⟨2027, 3, 31⟩ = .verspaetet ∧
    pruefenAm { l with verschiebungErloeschen := .nein } ⟨2027, 3, 30⟩ = .verspaetet := by decide

/-- **Die sechs Wochen begrenzen auch eine verlängerte 14-Tage-Frist:** Vertrag am 15. Februar 2027, Information und Belehrung
    erst am Mittwoch, 17. März (Tag 30). Die 14 Tage endeten am 31. März, das Recht erlischt aber am 29. März (Ostermontag).
    Wird die 14-Tage-Frist verlängert (`ja`), das Erlöschen aber nicht (`nein`), ist der 30. März verspätet; bleibt das Erlöschen
    offen, ist er offen. -/
theorem erloeschen_begrenzt :
    let l : Kalenderlage := { vertrag := ⟨2027, 2, 15⟩, vorlaufTage := none, info := some ⟨2027, 3, 17⟩ }
    pruefenAm { l with verschiebungFrist := .ja, verschiebungErloeschen := .nein } ⟨2027, 3, 30⟩ = .verspaetet ∧
    pruefenAm { l with verschiebungFrist := .ja } ⟨2027, 3, 30⟩ = .offen ∧
    pruefenAm l ⟨2027, 3, 29⟩ = .rechtzeitig := by decide

/-- Beispiel zu `erloeschen_ohne_verschiebung_begrenzt`: dieselbe Lage, der 30. März ist verspätet, weil das Erlöschen nicht
    verlängert wird, auch wenn die 14-Tage-Frist verlängert wird. -/
example :
    let l : Kalenderlage := { vertrag := ⟨2027, 2, 15⟩, vorlaufTage := none, info := some ⟨2027, 3, 17⟩ }
    pruefenAm { l with verschiebungFrist := .ja, verschiebungErloeschen := .nein } ⟨2027, 3, 30⟩ = .verspaetet :=
  erloeschen_ohne_verschiebung_begrenzt _ _ rfl rfl (by decide)

/-- § 5 Abs 1 im Kalender: Lag die Information eine Woche vor der Vertragserklärung vor, gibt es kein Rücktrittsrecht nach
    § 5 Abs 1. -/
theorem kalender_kein_recht :
    pruefenAm { lageAm 2026 12 11 with vorlaufTage := some 7 } ⟨2026, 12, 20⟩ = .keinRecht := by decide

/-- Beispiel zu `pruefenAm_monoton` und `pruefenAm_exakt`: Weihnachten 2026, Rücktritt am 28. Dezember: mit offenen Wertungen
    offen, alle `ja`: rechtzeitig, alle `nein`: verspätet; entschiedene Ergebnisse (25. und 29. Dezember) ändern sich mit keiner
    Wertung. -/
example :
    pruefenAm ((lageAm 2026 12 11).mit (.offen, .offen, .offen)) ⟨2026, 12, 28⟩ = .offen ∧
    pruefenAm ((lageAm 2026 12 11).mit (.ja, .ja, .ja)) ⟨2026, 12, 28⟩ = .rechtzeitig ∧
    pruefenAm ((lageAm 2026 12 11).mit (.nein, .nein, .nein)) ⟨2026, 12, 28⟩ = .verspaetet ∧
    pruefenAm ((lageAm 2026 12 11).mit (.nein, .nein, .nein)) ⟨2026, 12, 25⟩ = .rechtzeitig ∧
    pruefenAm ((lageAm 2026 12 11).mit (.ja, .ja, .ja)) ⟨2026, 12, 29⟩ = .verspaetet := by decide

/-- **Über den Jahreswechsel:** Vertrag, Information und Belehrung am Mittwoch, 23. Dezember 2026. Die 14 Tage enden am
    Mittwoch, 6. Jänner 2027 (Heilige Drei Könige); verlängert am Donnerstag, 7. Jänner: am 6. rechtzeitig, am 7. offen, am 8.
    verspätet. -/
theorem jahreswechsel_band :
    verschoben true (tagNr 2027 1 6) = tagNr 2027 1 7 ∧
    pruefenAm (lageAm 2026 12 23) ⟨2027, 1, 6⟩ = .rechtzeitig ∧
    pruefenAm (lageAm 2026 12 23) ⟨2027, 1, 7⟩ = .offen ∧
    pruefenAm (lageAm 2026 12 23) ⟨2027, 1, 8⟩ = .verspaetet := by decide

end AustrianLawLean.BTVG.Ruecktritt
