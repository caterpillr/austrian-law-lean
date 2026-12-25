import AustrianLawLean.Grundlagen.Bauen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Kleingartengesetz 1996: Was im Kleingarten gebaut werden darf (§§ 2, 3, 5, 7, 12 bis 14, 16)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Wiener Kleingartengesetz 1996 (WKlG 1996), LGBl. für Wien
Nr. 57/1996, Gesetzesnummer `20000061`: § 1 (`LWI40001398`, Fassung ab 1. 1. 2014), § 2 (`LWI40016492`, ab
14. 12. 2023), § 3 (`LWI40001400`, ab 1. 1. 2014), § 5 (`LWI40001402`, ab 1. 1. 2014), § 7 (`LWI40001404`, ab
1. 1. 2014), § 12 (`LWI40016494`, ab 14. 12. 2023), § 13 (`LWI40001410`, ab 1. 1. 2014), § 14 (`LWI40001411`, ab
1. 1. 2014), § 15 (`LWI40013152`, ab 22. 12. 2018), § 16 (`LWI40016495`, ab 14. 12. 2023).

Zitate:
* **§ 1 Abs 1:** „Dieses Gesetz ist auf Flächen mit der Widmung „Grünland - Erholungsgebiet - Kleingartengebiet“ und
  „Grünland - Erholungsgebiet - Kleingartengebiet für ganzjähriges Wohnen“ sowie auf vorübergehend kleingärtnerisch
  genutzte Flächen anzuwenden.“
* **§ 2 Abs 7:** „Kleingartenhäuser sind Gebäude in Kleingärten oder auf vorübergehend kleingärtnerisch genutzten
  Flächen, die nicht der Befriedigung eines ständigen Wohnbedürfnisses dienen und in Kleingärten zumindest einen
  Aufenthaltsraum haben.“
* **§ 2 Abs 8:** „Kleingartenwohnhäuser sind Gebäude in Kleingärten mit der Widmung „Grünland - Erholungsgebiet -
  Kleingartengebiet für ganzjähriges Wohnen“, die zumindest einen Aufenthaltsraum haben und zur Befriedigung eines
  ständigen Wohnbedürfnisses dienen sollen.“
* **§ 2 Abs 9:** „Nebengebäude sind Gebäude ohne Aufenthaltsräume von höchstens 5 m2 bebauter Grundfläche und mit einem
  obersten Abschluss von höchstens 3 m.“
* **§ 3 Z 2:** „Über die Festsetzungen nach § 5 Abs. 1 und 2 der Bauordnung für Wien hinaus können die Bebauungspläne nur
  enthalten: […] 2. Bestimmungen über die Beschränkung der baulichen Ausnützbarkeit;“
* **§ 5 Abs 3 und 4:** „(3) Die Größe eines Kleingartens soll mindestens 250 m2 betragen, sofern der Bebauungsplan nicht
  anderes bestimmt. […] Der Fläche des Kleingartens sind die vorgelagerten Weggrundstücke der Aufschließungswege nicht
  zuzurechnen. (4) Die Breite von Kleingärten soll mindestens 10 m betragen.“
* **§ 7 Abs 1 Satz 1:** „In Kleingärten und auf vorübergehend kleingärtnerisch genutzten Flächen ist die Errichtung von
  Kleingartenhäusern und Nebengebäuden, in Kleingärten im „Grünland – Erholungsgebiet – Kleingartengebiet für ganzjähriges
  Wohnen“ darüber hinaus auch die Errichtung von Kleingartenwohnhäusern zulässig.“
* **§ 12 Abs 1 bis 5:** „(1) Das Ausmaß der bebauten Fläche gemäß § 80 Abs. 1 der Bauordnung für Wien darf im
  „Grünland - Erholungsgebiet - Kleingartengebiet“ nicht mehr als 35 m2, im „Grünland - Erholungsgebiet -
  Kleingartengebiet für ganzjähriges Wohnen“ nicht mehr als 50 m2 betragen. Die bebaute Fläche darf 25 vH der Fläche des
  Kleingartens nicht überschreiten. (2) Auf vorübergehend kleingärtnerisch genutzten Flächen darf die bebaute Fläche nicht
  mehr als 16 m2 betragen. (3) Nebengebäude sind in die bebaute Fläche einzurechnen. (4) Zur Unterbringung von Fahrrädern,
  Gartengeräten u. dgl. ist zusätzlich ein freistehendes, fensterloses, nicht unterkellertes Nebengebäude zulässig, dessen
  Bodenfläche 5 m2 und dessen oberster Abschluß 2,20 m nicht übersteigen darf; dieses Nebengebäude ist in die bebaute
  Fläche nicht einzurechnen. (5) Vordächer und Dachvorsprünge bis zu einer Ausladung von höchstens 70 cm, […] Balkone bis
  zu einer Ausladung von höchstens 1,20 m […] werden der bebauten Fläche des Kleingartens nicht zugerechnet; […] Werden
  diese Maße überschritten, sind diese Bauteile im Ausmaß der Überschreitung der bebauten Fläche des Kleingartens
  zuzurechnen. Erker sind der bebauten Fläche zuzurechnen.“
* **§ 13 Abs 1 bis 3:** „(1) Kleingartenhäuser dürfen eine Gesamtkubatur von höchstens 160 m³ über dem anschließenden
  Gelände haben, wobei der oberste Abschluss des Kleingartenhauses nicht mehr als 5 m über dem verglichenen Gelände liegen
  darf. (2) Kleingartenwohnhäuser dürfen eine Gesamtkubatur von höchstens 265 m³ über dem anschließenden Gelände haben,
  wobei der oberste Abschluss des Kleingartenwohnhauses nicht mehr als 5,50 m über dem verglichenen Gelände liegen darf.
  (3) Kleingartenhäuser auf vorübergehend kleingärtnerisch genutzten Flächen dürfen eine Gesamtkubatur von höchstens
  50 m³ über dem anschließenden Gelände haben, wobei der oberste Abschluss des Kleingartenhauses nicht mehr als 4,20 m
  über dem verglichenen Gelände liegen darf.“
* **§ 14 Abs 3:** „Gebäude dürfen nur an eine Nachbargrenze angebaut werden. Wird das Gebäude nicht unmittelbar an eine
  Nachbargrenze angebaut, muss es von dieser einen Abstand von mindestens 2 m einhalten. Für das Anbauen eines Gebäudes an
  eine Nachbargrenze bedarf es nicht der Zustimmung des Nachbarn, wenn das Gebäude bis zu einem Abstand von 2 m von der
  Nachbargrenze eine Höhe von 3 m nicht überschreitet. Für den Nachbarn ergibt sich daraus keine Verpflichtung zum Anbauen.
  Beträgt die Breite eines Kleingartens oder einer vorübergehend kleingärtnerisch genutzten Fläche weniger als 10 m, darf
  das Gebäude unbeschadet des § 13 Abs. 1 bis 3 auch ohne Zustimmung des Nachbarn in der vollen Gebäudehöhe entweder
  unmittelbar an eine Nachbargrenze angebaut werden oder muss einen Abstand von mindestens 1 m einhalten. Nebengebäude
  dürfen auf dem Kleingarten frei angeordnet werden.“
* **§ 15 Abs 1 (Satz 1 und 4):** „Das Äußere von Baulichkeiten in Kleingärten und auf Gemeinschaftsflächen muss nach
  Bauform, Baustoff und Farbe so beschaffen sein, dass dadurch der Charakter des kleingärtnerisch genutzten Gebietes nicht
  beeinträchtigt wird. […] Darüber hinaus sind Baulichkeiten der bestehenden Höhenlage möglichst anzupassen.“
* **§ 16 Abs 1 bis 4:** „(1) Mindestens zwei Drittel des Kleingartens müssen gärtnerisch ausgestaltet sein. Ein Drittel des
  Kleingartens darf nicht versiegelt werden und muss als bepflanzte, wasseraufnahmefähige Grünfläche mit direktem
  Bodenanschluss ausgestaltet sein und erhalten werden. (2) Stützmauern, Lichtschächte, Geländeveränderungen,
  Stufenanlagen, Rampen, Wege, Traufenpflaster und andere befestigte Flächen sind nur im unbedingt erforderlichen Ausmaß
  zulässig. Terrassen dürfen bis zu einer Größe von zwei Dritteln des Ausmaßes der bebauten Fläche des Kleingartenhauses
  oder Kleingartenwohnhauses und Wasserbecken bis zu einer Gesamtfläche von 25 m² je Kleingarten errichtet werden.
  Überdachungen von Terrassen dürfen das Gesamtausmaß von einem Viertel des Ausmaßes der bebauten Fläche des
  Kleingartenhauses oder Kleingartenwohnhauses nicht überschreiten. Diese Flächen werden den bebauten Flächen des
  Kleingartens nicht zugerechnet. (3) […] die Höhe einer baulichen Haupteinfriedung muß mindestens 1 m und darf höchstens
  2 m, bei Anbringen von Spanndrähten jedoch höchstens 2,10 m, betragen. (4) Bauliche Nebeneinfriedungen dürfen höchstens
  1,50 m hoch sein.“

**Maßeinheiten** (alles `Nat`): Flächen in Quadratzentimetern (`quadratmeter 35` sind 35 m²; so ist das „Ausmaß der
Überschreitung“ eines Balkons nach § 12 Abs 5 exakt), Längen und Höhen in Zentimetern, Rauminhalte in Kubikdezimetern
(`Grundlagen.Bauen.kubikmeter`).

## Rechtsprechung

Abfrage beim VwGH (`ris.py judikatur` mit den Normen „KlGG Wr 1996 §12“, „§13“, „§14“, „§16“, „§8“, Rechtssätze mit Text,
11. 12. 2026): 14 Treffer zu § 12, 4 zu § 13, keiner zu § 14, 22 zu § 16, 48 zu § 8; beim LVwG zu § 14 keiner. Übernommen
sind nur Rechtssätze, die über den Wortlaut hinausgehen (die Sätze stehen bei den Definitionen unten):

* **VwGH 27. 4. 2004, 2003/05/0032** (`ECLI:AT:VWGH:2004:2003050032.X03`): »Gemäß § 12 Wr. KlGG darf das Ausmaß der
  bebauten Fläche im Kleingartengebiet für ganzjähriges Wohnen nicht mehr als 50 m2 betragen. Im vorliegenden Fall wäre
  daher die Möglichkeit einer Umwidmung notwendig, nach der eine Vergrößerung der zulässigerweise bebaubaren Fläche
  einträte. Eine solche Möglichkeit ist dem Wr. KlGG jedoch fremd (vgl. zu den zulässigen Inhalten des Bebauungsplanes § 3
  Wr. KlGG).« Satz: `plan_erhoeht_nie`.
* **VwGH 11. 5. 2010, 2009/05/0036** (`ECLI:AT:VWGH:2010:2009050036.X02`): »Gemäß § 13 Abs. 2 Wr KlGG 1996 ist die
  höchstzulässige Gesamtkubatur eines Kleingartenwohnhauses vom anschließenden Gelände, wie es nach dem Bauvorhaben zum
  Zeitpunkt der Bauführung vorhanden sein wird […], zu bemessen. Der oberste Abschluss dieses Gebäudes ist vom
  verglichenen Gelände aus zu berechnen. Da somit sowohl die Bemessung der Gesamtkubatur als auch die Berechnung des
  obersten Abschlusses des Kleingartenwohnhauses von der - allenfalls erst zu schaffenden - Geländehöhe abhängen, kann eine
  Verletzung des Nachbarrechtes […] auch dann vorliegen, wenn unzulässige Geländeveränderungen vorgenommen worden bzw.
  geplant sind.«
* **VwGH 15. 3. 2011, 2008/05/0024** (`ECLI:AT:VWGH:2011:2008050024.X03`): Die Regelung des § 16 Abs 2 erster Satz
  »bedeutet aber nicht, dass ein insbesondere auf Grund seiner eigenen Dimension oder Situierung unzulässiger Bau durch
  solche flankierenden Maßnahmen zulässig gemacht werden könnte.« **VwGH 27. 8. 2014, 2013/05/0043**
  (`ECLI:AT:VWGH:2014:2013050043.X04`): »Mit anderen Worten, es ist nicht zulässig, die Höhenlage zu verändern, um dann eine
  Baulichkeit herzustellen, die an diese veränderte Höhenlage angepasst ist.« **VwGH 28. 2. 2012, 2009/05/0318**
  (`ECLI:AT:VWGH:2012:2009050318.X03`), unter Hinweis auf 2008/05/0024: »dass Geländeveränderungen dann nicht zulässig
  sind bzw. der Beurteilung der Zulässigkeit eines Kleingartenwohnhauses nicht zugrunde zu legen sind, wenn diese
  Geländeveränderungen erst die Zulässigkeit eines auf Grund seiner Dimension oder Situierung ansonsten unzulässigen Baues
  herbeiführen würden.« In der Sache bestätigt (nicht mit diesem Satz) in VwGH 2. 2. 2026, Ra 2024/05/0110 (`ECLI:AT:VWGH:2026:RA2024050110.L02`, wie Ra 2020/05/0026):
  »Geländeveränderungen im Sinne des § 16 Abs. 2 erster Satz leg. cit. sind als flankierende Maßnahmen für eine zulässige
  Baulichkeit, also eine, die jedenfalls auch § 15 Abs. 1 letzter Satz Wr KlGG 1996 entspricht, erlaubt«. Satz:
  `aufschuettung_hilft_nie`.
* **VwGH 3. 5. 2011, 2009/05/0012** (`ECLI:AT:VWGH:2011:2009050012.X06`): »Die Auffassung, dass dann, wenn die
  Vorschriften über die höchstzulässige bebaubare Fläche, das Volumen und die Bauhöhe eingehalten sind, ein Bau jedenfalls
  errichtet werden dürfte, ist verfehlt. Auch dann, wenn alle diese Bestimmungen eingehalten sind, der Bau aber § 15 Wr
  KlGG 1996 widerspricht, ist er unzulässig und von der Behörde gemäß § 8 Abs. 6 Wr KlGG 1996 zu untersagen«. Satz:
  `grenzen_reichen_nicht`; deshalb ist das Gesamtergebnis `zulaessigkeit` eine `Wertung` und nie bloß „Grenzen
  eingehalten“.
* **VwGH 4. 3. 2008, 2005/05/0316** (`ECLI:AT:VWGH:2008:2005050316.X01`) zu einem Holzanbau von 10,87 m² an der
  Nordseite eines Kleingartenhauses (nach dem Vorbringen der Beschwerdeführerin teils offene Fahrradunterstellung, teils
  etwa 5 m² große Holzhütte ohne Strom und Heizung; das Gericht prüfte den Anbau am Maßstab der Nebengebäude und hielt
  fest, dass er nicht zwei selbstständige Nebengebäude sei und die Zwischenwand daher ohne Belang): »Entscheidend ist allein, dass die 5 m2-Grenze jedenfalls überschritten wird, sodass, auch wenn
  Nebengebäude und Nebengebäude zur Unterbringung von Fahrrädern auf Grund Nichtaufzählung in § 8 Wr KlGG nicht
  bewilligungspflichtig sind, eine Unzulässigkeit […] gegeben ist«. Satz: `schuppen_1087`; *bewilligungsfrei heißt nicht
  zulässig* steht in `WKlG.Verfahren`.

**Stand der Suche zum „Ausmaß der Überschreitung“ (§ 12 Abs 5, Issue #1058, teilweise; RIS, 24. 12. 2026):** VwGH mit den
Suchworten ‚Ausmaß der Überschreitung Kleingarten‘ 23 Treffer; von den noch nicht zitierten wurden die zehn neuesten
abgerufen und nach Stichwörtern durchsucht. Mit der Norm ‚KlGG Wr 1996 §12‘ und ‚Balkon Dachvorsprung‘ ein Treffer
(2008/05/0133, siehe unten). LVwG 34 Treffer (alle Länder), zehn abgerufen. In den abgerufenen
Texten fand sich zur Zurechnung VGW-112/067/2255/2025 (siehe „Spannungen“). Danach im Volltext gelesen:
* LVwG Wien 16. 12. 2019, VGW-211/026/7935/2019/VOR (`ECLI:AT:LVWGWI:2019:VGW.211.026.7935.2019.VOR`): Die Behörde bringt in
  ihrer Vorstellung zu einem 1,60 m ausladenden Balkon vor, es ‚wäre die überschrittene Fläche der bebauten Fläche
  anzurechnen‘. Das ist Parteivorbringen; das Gericht entscheidet darüber nicht (es ging um einen Zubau).
* VwGH 13. 4. 2010, 2008/05/0133, zum Umfang eines Bauauftrags, nicht zur Flächenrechnung: Zu einem 1,50 m tiefen
  Dachvorsprung (`ECLI:AT:VWGH:2010:2008050133.X00`) »stellt eine bauliche Einheit dar, sodass auch keine Bedenken dagegen bestehen, dass der gesamte Dachvorsprung und nicht etwa nur der über 0,70 m hinausragende Teil den Gegenstand des Bauauftrages bildete«.
  Ein Beseitigungsauftrag kann also den ganzen Bauteil erfassen, auch wenn nur der Teil über der Grenze zur bebauten
  Fläche zählt.

Die übrigen Treffer sind nicht gelesen. Der Satz
steht in allen drei Fassungen des § 12 seit 1. 1. 2014 (`LWI40001409`, `LWI40013151`, `LWI40016494`), ebenso die Grenzen
70 cm und 1,20 m. Materialien nicht gelesen.

## Befunde

* **Ein Viertel bindet bis 140 m² und 200 m² (`viertel_bindet_gdw`, `volle_flaeche_ab`):** Die absolute Grenze des § 12
  Abs 1 (35 m², für ganzjähriges Wohnen 50 m²) ist erst ab 140 m² bzw. 200 m² Gartenfläche erreichbar; darunter gilt ein
  Viertel der Fläche. Genau an der Grenze: 139,9999 m² Garten erlauben 34,9999 m² (nicht 35 m²), 140 m² erlauben 35 m²
  (`viertel_grenze_kleingartengebiet`). Ab der Sollgröße von 250 m² (§ 5 Abs 3) bindet immer nur die absolute Grenze
  (`ab_sollgroesse_absolut`). Gleichwertig zur Prozentrechnung des Gesetzes (`flaeche_zulaessig_gdw`).
* **Der Bebauungsplan kann nur senken (`plan_erhoeht_nie`, ausgewiesen, VwGH 2003/05/0032):** Was immer der Plan nach § 3 Z 2
  festsetzt, die zulässige bebaute Fläche bleibt höchstens 35, 50 bzw. 16 m²; das steckt schon im Minimum der Definition.
* **Balkon mit Freibetrag, Gerätehütte mit Freigrenze (`balkon_freibetrag`, `huette_freigrenze`):** Ein Balkon, der 1 cm
  weiter ausladet als 1,20 m, bringt nur diesen Zentimeter mal seine Länge in die bebaute Fläche (§ 12 Abs 5: „im Ausmaß der
  Überschreitung“). Grund: Zählte der ganze Bauteil, wären diese Worte ohne Wirkung, und für die volle Zurechnung hat das
  Gesetz im nächsten Satz eine eigene Formulierung („Erker sind der bebauten Fläche zuzurechnen.“). Die Gerätehütte nach § 12 Abs 4 dagegen ist mit 5 m² Bodenfläche ganz frei; mit 1 cm² mehr fällt sie
  ganz aus Abs 4 und ist auch kein Nebengebäude nach § 2 Abs 9 mehr: Ohne Aufenthaltsraum ist sie in einem Kleingarten dann
  keine der zulässigen Gebäudearten (`schuppen_1087`). Verfehlt eine Hütte bis 5 m² und 3 m Abs 4 nur wegen Fenster, Keller oder
  Höhe über 2,20 m, bleibt sie ein zulässiges Nebengebäude und zählt in die bebaute Fläche
  (am Beispiel mit Fenster: `huette_mit_fenster_ist_nebengebaeude`; Keller und Höhe über 2,20 m sind nicht gesondert bewiesen).
* **Was eine Zurechnung des ganzen Bauteils änderte (`ausmass_unterschied`, `ausmass_gleich_gdw`, `flaeche_lesart_offen_gdw`,
  Issue #1058; Vergleich, nicht das Ergebnis des Modells):** Bis zur Grenze rechnen beide Wege dasselbe zu (nichts),
  darüber unterscheiden sie sich genau um den Freibetrag (1,20 m bzw. 70 cm mal Länge). Auf die Flächenprüfung wirkt das nur,
  wenn die höchstzulässige Fläche zwischen den beiden Summen liegt. Zählte der ganze Bauteil, spränge die Zurechnung bei 1 cm
  Überschreitung auf die ganze Ausladung (`ausmass_sprung`); nach der Rechnung des Modells gibt es keinen Sprung
  (`balkon_freibetrag`).
* **Sprung bei 10 m Gartenbreite (`abstand_sprung_10m`):** Ein freistehendes Kleingartenhaus braucht in einem 9,99 m breiten
  Garten 1 m Abstand zur Nachbargrenze, in einem 10 m breiten 2 m. Dazwischen (1 m bis unter 2 m) ist es im breiteren Garten
  unzulässig.
* **Haus und Terrasse gegen das Drittel (`haus_terrasse_drittel`, `drittel_grenze_scharf`; Lesart: Gebäude und Terrasse
  sind nicht „gärtnerisch ausgestaltet“):** Ein Haus der Fläche `h` mit der größten Terrasse (zwei Drittel von `h`, § 16
  Abs 2) lässt zwei Drittel des Gartens gärtnerisch frei, wenn der Garten mindestens fünfmal `h` misst. Ein Kleingartenwohnhaus
  mit 50 m² und 33,33 m² Terrasse passt damit gerade in den Sollgarten von 250 m² (`wohnhaus_sollgarten`), einem Kleingartenhaus
  mit 35 m² samt größter Terrasse reichen 175 m². Das Fünffache ist scharf (`drittel_grenze_scharf`, bei exakt darstellbarer
  Terrasse).
* **Grenzen eingehalten heißt nicht zulässig (`grenzen_reichen_nicht`, VwGH 2009/05/0012):** Das Gesamtergebnis
  `zulaessigkeit` ist `nein`, sobald eine der modellierten Grenzen (§§ 7, 12, 13, 14 Abs 3, 16 Abs 1 bis 4, `maengel`) verletzt
  ist (auch bei offener Wertung, `mangel_entscheidet`), sonst die Wertung der übrigen Anforderungen (vor allem § 15 Abs 1 und
  § 16 Abs 2 erster Satz); es ist monoton und exakt (`zulaessigkeit_monoton`, `zulaessigkeit_exakt`). Die Höhe bei
  Geländeveränderungen (`hoeheEingehalten`) geht nicht in `maengel` ein.
* **Aufschüttung hilft nie (`aufschuettung_hilft_nie`, VwGH 2008/05/0024, 2013/05/0043, 2009/05/0318):** Ein Haus, das über
  dem ursprünglichen Gelände zu hoch ist, bleibt zu hoch, gleich wie das Gelände verändert und die Geländeveränderung gewertet
  wird. Nur bei einer Abgrabung, nach der ein sonst passendes Haus zu hoch wäre, hängt das Ergebnis an der Wertung
  (`abgrabung_wertung`, Lesart).

## Spannungen

### „Im Ausmaß der Überschreitung“: ein Dachvorsprung wurde im Ergebnis ganz zugerechnet
**Art:** Einschränkung

**Wortlaut:** § 12 Abs 5 Satz 2 WKlG: „Werden diese Maße überschritten, sind diese Bauteile im Ausmaß der Überschreitung der
bebauten Fläche des Kleingartens zuzurechnen.“ (`LWI40016494`)

**Rechtsprechung:** LVwG Wien 27. 3. 2025, VGW-112/067/2255/2025, zu einem Poolhaus mit 5,36 m² und einem Dachvorsprung mit
etwa 3 m Ausladung, `ECLI:AT:LVWGWI:2025:VGW.112.067.2255.2025`: »der, weil mehr als 70 cm lang, bei der Ermittlung der bebauten Fläche entsprechend § 12 Abs. 5 BO für Wien ebenso zu berücksichtigen ist«. (Die Entscheidung nennt dabei die BO für Wien; die Regel steht in § 12 Abs 5 WKlG.) Das
Gericht kommt so auf etwa 13 m². Nur der Überschuss über 70 cm ergäbe bei 2,40 m Breite etwa 10,9 m² (Rechnung dieses
Moduls, nicht des Gerichts). Eine Begründung für die volle Ausladung gibt die Entscheidung nicht. Die Zahl von etwa 13 m²
steht schon im Ortsaugenschein der Behörde; deren wiedergegebene Begründung führt die Regel selbst mit ‚im Ausmaß der
Überschreitung‘ an. Für das Ergebnis kam es
darauf nicht an: Wohnhaus (49,96 m²) und Poolhaus (5,36 m²) überschreiten die 50 m² schon ohne den Vorsprung.

**Modell:** `Bebauung.bebauteFlaeche`, `maengel` und `zulaessigkeit` rechnen nur den Streifen über der Grenze zu. Dafür
spricht: Zählte der ganze Bauteil, wären die Worte „im Ausmaß der Überschreitung“ ohne Wirkung; und für die volle
Zurechnung hat das Gesetz im nächsten Satz eine eigene Formulierung („Erker sind der bebauten Fläche zuzurechnen.“). Die
Aussage des Gerichts weicht davon ab, ist nicht begründet und trug das Ergebnis nicht. `Bebauung.flaecheBeideLesarten`
stellt die Rechnung mit dem ganzen Bauteil zum Vergleich daneben und ist nicht das Ergebnis des Modells (Beispiel in
`Faelle.Kleingarten.variante_haengt_an_lesart`).

## Nicht modelliert

* Lichtschächte, Kellerabgänge und Erker (§ 12 Abs 5) sowie der Keller unter der Terrasse (§ 15 Abs 6) stehen je Bauteil in
  `AustrianLawLean.WKlG.Anlagen`, ihre Zurechnung fließt nicht in `bebauteFlaeche` ein; Altbestand und Wärmedämmung
  (§ 23) in `AustrianLawLean.WKlG.Altbestand`.
* Die Berechnung der bebauten Fläche nach § 80 Abs 1 BO für Wien, der Gesamtkubatur und des verglichenen Geländes: Sie sind
  Eingaben (`Gebaeude.flaeche`, `Gebaeude.kubatur`, `Gebaeude.hoehe`).
* Abstände zu Verkehrsflächen und Wegen (§ 14 Abs 1 und 2) und Teile des § 15 stehen in `AustrianLawLean.WKlG.Anlagen`,
  Wege, Kanal, Stellplätze, Gebäude auf Gemeinschaftsflächen und Öffnungszeiten (§§ 6, 7, 13 Abs 4, 17) in
  `AustrianLawLean.WKlG.Gemeinschaft`; keines davon geht in `zulaessigkeit` ein (dort nur in der Wertung `uebrige`).
  § 16 Abs 2 erster Satz und Abs 3 erster Halbsatz (Stadtbild), § 5 und die Abteilung von Kleingärten sind nicht
  modelliert; § 5 Abs 3 und 4 sind Sollvorschriften und gehen nur in Befunde ein.
* Welches von mehreren Nebengebäuden nach § 12 Abs 4 nicht eingerechnet wird: Das Modell nimmt das ausdrücklich bezeichnete
  (`Vorhaben.huette`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 5, 7, 12 bis 16 Wiener Kleingartengesetz 1996, VwGH 2003/05/0032, 2009/05/0012, 2013/05/0043, 2005/05/0316 | `flaeche_zulaessig_gdw`, `volle_flaeche_ab`, `plan_erhoeht_nie`, `balkon_freibetrag`, `abstand_sprung_10m`, `haus_terrasse_drittel`, `grenzen_reichen_nicht`

namespace AustrianLawLean.WKlG.Bebauung

open AustrianLawLean.Grundlagen.Bauen (kubikmeter)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton Exakt exakt_wertung)

/-- Quadratmeter als Quadratzentimeter, die Flächeneinheit dieses Moduls. -/
def quadratmeter (n : Nat) : Nat := 10000 * n

/-- Die drei Flächenarten des § 1 Abs 1: Kleingartengebiet, Kleingartengebiet für ganzjähriges Wohnen, vorübergehend
    kleingärtnerisch genutzte Fläche (§ 4). -/
inductive Gebiet
  | kleingartengebiet
  | ganzjaehrigesWohnen
  | voruebergehend
  deriving DecidableEq, Repr

/-- Kleingarten im Sinn des Gesetzes: die beiden Widmungen des § 1 Abs 1; die vorübergehend genutzten Flächen nennt das
    Gesetz daneben eigens („in Kleingärten oder auf vorübergehend kleingärtnerisch genutzten Flächen“, § 2 Abs 7, § 7 Abs 1).
    *Ausgewiesen:* entfaltet nur die Aufzählung. -/
def Gebiet.istKleingarten : Gebiet → Bool
  | .voruebergehend => false
  | _ => true

/-! ## Gebäudearten (§ 2 Abs 7 bis 9, § 7 Abs 1) -/

/-- Ein Gebäude mit den Angaben, die das Gesetz an ihm misst. Alle Felder sind Pflichtfelder.
    `aufenthaltsraum`: hat zumindest einen Aufenthaltsraum; `staendigesWohnen`: soll der Befriedigung eines ständigen
    Wohnbedürfnisses dienen (§ 2 Abs 7, 8); `flaeche`: bebaute Fläche in cm²; `hoehe`: oberster Abschluss über dem
    verglichenen Gelände in cm; `kubatur`: Gesamtkubatur über dem anschließenden Gelände in dm³. -/
structure Gebaeude where
  aufenthaltsraum : Bool
  staendigesWohnen : Bool
  flaeche : Nat
  hoehe : Nat
  kubatur : Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 9: Nebengebäude ohne Aufenthaltsraum, höchstens 5 m² bebaute Fläche, oberster Abschluss höchstens 3 m. -/
def istNebengebaeude (x : Gebaeude) : Bool :=
  !x.aufenthaltsraum && decide (x.flaeche ≤ quadratmeter 5) && decide (x.hoehe ≤ 300)

/-- Die Art eines Gebäudes nach § 2 Abs 7 bis 9, gemessen an dem, was § 7 Abs 1 zulässt. -/
inductive Art
  | nebengebaeude
  | kleingartenhaus
  | kleingartenwohnhaus
  /-- Keine der Arten, deren Errichtung § 7 Abs 1 erlaubt (etwa ein Schuppen über 5 m² ohne Aufenthaltsraum im
      Kleingarten oder ein Wohnhaus außerhalb der Widmung für ganzjähriges Wohnen). -/
  | keineZulaessigeArt
  deriving DecidableEq, Repr

/-- Die Art nach § 2 Abs 7 bis 9 und § 7 Abs 1. Reihenfolge: Erfüllt ein Gebäude § 2 Abs 9, ist es Nebengebäude (**Lesart**
    für den Fall, dass ein kleines Gebäude ohne Aufenthaltsraum auf einer vorübergehend genutzten Fläche auch unter Abs 7
    fiele). Ein Kleingartenwohnhaus gibt es nur in der Widmung für ganzjähriges Wohnen und mit Aufenthaltsraum (§ 2 Abs 8).
    Ein Kleingartenhaus braucht „in Kleingärten“ einen Aufenthaltsraum, auf vorübergehend genutzten Flächen nach dem
    Wortlaut des § 2 Abs 7 nicht. -/
def art (g : Gebiet) (x : Gebaeude) : Art :=
  if istNebengebaeude x then .nebengebaeude
  else if x.staendigesWohnen then
    (if g = .ganzjaehrigesWohnen ∧ x.aufenthaltsraum = true then .kleingartenwohnhaus else .keineZulaessigeArt)
  else if x.aufenthaltsraum || !g.istKleingarten then .kleingartenhaus
  else .keineZulaessigeArt

/-! ## Gebäudegröße (§ 13 Abs 1 bis 3) -/

/-- § 13 Abs 1 bis 3: Gesamtkubatur (dm³) und oberster Abschluss (cm) eines Kleingartenhauses oder Kleingartenwohnhauses.
    Nebengebäude messen sich an § 2 Abs 9 (schon in `art`), darum hier `true`; `keineZulaessigeArt` ist nie eingehalten. -/
def groesseEingehalten (g : Gebiet) (x : Gebaeude) : Bool :=
  match art g x with
  | .kleingartenhaus =>
    if g.istKleingarten then decide (x.kubatur ≤ kubikmeter 160) && decide (x.hoehe ≤ 500)
    else decide (x.kubatur ≤ kubikmeter 50) && decide (x.hoehe ≤ 420)
  | .kleingartenwohnhaus => decide (x.kubatur ≤ kubikmeter 265) && decide (x.hoehe ≤ 550)
  | .nebengebaeude => true
  | .keineZulaessigeArt => false

/-! ## Bebaute Fläche (§ 12, § 3 Z 2) -/

/-- § 12 Abs 1 und 2: die absolute Grenze der bebauten Fläche in cm². -/
def hoechstflaeche : Gebiet → Nat
  | .kleingartengebiet => quadratmeter 35
  | .ganzjaehrigesWohnen => quadratmeter 50
  | .voruebergehend => quadratmeter 16

/-- Ein Kleingarten (oder eine vorübergehend genutzte Fläche). `flaeche`: Fläche ohne die vorgelagerten Weggrundstücke (§ 5
    Abs 3 Satz 3), cm²; `breite`: cm (§ 14 Abs 3); `plangrenze`: Beschränkung der bebauten Fläche im Bebauungsplan (§ 3
    Z 2), `none`, wenn der Plan keine festsetzt. -/
structure Kleingarten where
  gebiet : Gebiet
  flaeche : Nat
  breite : Nat
  plangrenze : Option Nat
  deriving DecidableEq, Repr

/-- Die höchstzulässige bebaute Fläche: das Kleinere aus der Grenze des § 12 Abs 1 bzw. 2 (gegebenenfalls nach § 3 Z 2 durch
    den Bebauungsplan beschränkt) und, in Kleingärten, einem Viertel der Gartenfläche (§ 12 Abs 1 Satz 2, abgerundet auf den
    cm²). **Lesart:** Das Viertel gilt nur in Kleingärten (Abs 1); für die vorübergehend genutzten Flächen nennt Abs 2 nur
    die 16 m². Gleichwertig zum Wortlaut: `flaeche_zulaessig_gdw`. -/
def zulaessigeFlaeche (k : Kleingarten) : Nat :=
  let grenze := match k.plangrenze with
    | none => hoechstflaeche k.gebiet
    | some p => min p (hoechstflaeche k.gebiet)
  if k.gebiet.istKleingarten then min grenze (k.flaeche / 4) else grenze

/-- § 12 Abs 1 und 2 im Wortlaut: nicht mehr als die absolute Grenze (und die des Plans) und, im Kleingarten, nicht mehr
    als 25 vH der Gartenfläche (`100 · b ≤ 25 · F`). -/
def flaecheEingehalten (k : Kleingarten) (bebaut : Nat) : Bool :=
  decide (bebaut ≤ hoechstflaeche k.gebiet)
  && (match k.plangrenze with | none => true | some p => decide (bebaut ≤ p))
  && (if k.gebiet.istKleingarten then decide (100 * bebaut ≤ 25 * k.flaeche) else true)

/-- **Äquivalenz:** Die Prozentrechnung des Gesetzes und die Formel mit Minimum und abgerundetem Viertel sagen dasselbe. -/
theorem flaeche_zulaessig_gdw (k : Kleingarten) (b : Nat) :
    flaecheEingehalten k b = true ↔ b ≤ zulaessigeFlaeche k := by
  obtain ⟨g, f, br, p⟩ := k
  simp only [flaecheEingehalten, Bool.and_eq_true, decide_eq_true_eq]
  cases g <;> cases p <;>
    simp only [zulaessigeFlaeche, Gebiet.istKleingarten, hoechstflaeche, quadratmeter, decide_eq_true_eq, ↓reduceIte,
      Nat.le_min, Bool.false_eq_true, and_true] <;> omega

/-- **Rechtsprechungssatz (VwGH 27. 4. 2004, 2003/05/0032), ausgewiesen:** Der Bebauungsplan kann die bebaubare Fläche über
    § 12 Abs 1 und 2 hinaus nicht vergrößern (»Eine solche Möglichkeit ist dem Wr. KlGG jedoch fremd«); im Modell: Für jede
    Festsetzung im Plan bleibt die zulässige Fläche höchstens die gesetzliche Grenze. Der Satz entfaltet nur das Minimum in
    `zulaessigeFlaeche`; die Rechtsaussage steckt in der Definition. -/
theorem plan_erhoeht_nie (k : Kleingarten) : zulaessigeFlaeche k ≤ hoechstflaeche k.gebiet := by
  obtain ⟨g, f, br, p⟩ := k
  cases g <;> cases p <;> simp [zulaessigeFlaeche, Gebiet.istKleingarten] <;> omega

/-- **Satz (wann das Viertel bindet):** Im Kleingartengebiet ohne Planbeschränkung sind die vollen 35 m² genau ab 140 m²
    Gartenfläche zulässig, im Gebiet für ganzjähriges Wohnen die vollen 50 m² genau ab 200 m²; darunter bindet das Viertel.
    Für jede Gartenfläche `f`. -/
theorem volle_flaeche_ab (f br : Nat) :
    (zulaessigeFlaeche ⟨.kleingartengebiet, f, br, none⟩ = quadratmeter 35 ↔ quadratmeter 140 ≤ f) ∧
    (zulaessigeFlaeche ⟨.ganzjaehrigesWohnen, f, br, none⟩ = quadratmeter 50 ↔ quadratmeter 200 ≤ f) := by
  simp [zulaessigeFlaeche, Gebiet.istKleingarten, hoechstflaeche, quadratmeter]
  omega

/-- Unter 140 m² (bzw. 200 m²) ist die zulässige Fläche genau ein Viertel (abgerundet auf den cm²). -/
theorem viertel_bindet_gdw (f br : Nat) :
    (f < quadratmeter 140 → zulaessigeFlaeche ⟨.kleingartengebiet, f, br, none⟩ = f / 4) ∧
    (f < quadratmeter 200 → zulaessigeFlaeche ⟨.ganzjaehrigesWohnen, f, br, none⟩ = f / 4) := by
  simp [zulaessigeFlaeche, Gebiet.istKleingarten, hoechstflaeche, quadratmeter]
  omega

/-- Grenze beidseitig: 139,9999 m² Garten erlauben 34,9999 m² (nicht 35 m²), 140 m² erlauben 35 m². -/
theorem viertel_grenze_kleingartengebiet :
    flaecheEingehalten ⟨.kleingartengebiet, quadratmeter 140 - 1, 1200, none⟩ (quadratmeter 35 - 1) = true ∧
    flaecheEingehalten ⟨.kleingartengebiet, quadratmeter 140 - 1, 1200, none⟩ (quadratmeter 35) = false ∧
    flaecheEingehalten ⟨.kleingartengebiet, quadratmeter 140, 1200, none⟩ (quadratmeter 35) = true ∧
    flaecheEingehalten ⟨.kleingartengebiet, quadratmeter 400, 1200, none⟩ (quadratmeter 35 + 1) = false := by
  decide

/-- Grenzen beidseitig für das ganzjährige Wohnen (50 m², ab 200 m² Garten) und die vorübergehend genutzten Flächen (16 m²,
    ohne Viertel: auch auf 40 m² sind 16 m² zulässig). -/
theorem grenzen_wohnen_voruebergehend :
    flaecheEingehalten ⟨.ganzjaehrigesWohnen, quadratmeter 200, 1200, none⟩ (quadratmeter 50) = true ∧
    flaecheEingehalten ⟨.ganzjaehrigesWohnen, quadratmeter 200 - 4, 1200, none⟩ (quadratmeter 50) = false ∧
    flaecheEingehalten ⟨.ganzjaehrigesWohnen, quadratmeter 400, 1200, none⟩ (quadratmeter 50 + 1) = false ∧
    flaecheEingehalten ⟨.voruebergehend, quadratmeter 40, 800, none⟩ (quadratmeter 16) = true ∧
    flaecheEingehalten ⟨.voruebergehend, quadratmeter 400, 800, none⟩ (quadratmeter 16 + 1) = false := by
  decide

/-- Plan beschränkt: Setzt der Bebauungsplan 30 m² fest, ist im Kleingartengebiet auf 300 m² bei 30 m² Schluss. -/
example : zulaessigeFlaeche ⟨.kleingartengebiet, quadratmeter 300, 1200, some (quadratmeter 30)⟩ = quadratmeter 30 ∧
    zulaessigeFlaeche ⟨.ganzjaehrigesWohnen, quadratmeter 300, 1200, some (quadratmeter 80)⟩ = quadratmeter 50 := by
  decide

/-- **Satz (Sollgröße):** Ab der Sollgröße von 250 m² (§ 5 Abs 3) bindet in beiden Kleingartenwidmungen nur noch die
    absolute Grenze (oder die des Plans), nie das Viertel. Für jede Gartenfläche ab 250 m² und jede Planfestsetzung. -/
theorem ab_sollgroesse_absolut (k : Kleingarten) (hk : k.gebiet.istKleingarten = true)
    (hf : quadratmeter 250 ≤ k.flaeche) :
    zulaessigeFlaeche k = (match k.plangrenze with
      | none => hoechstflaeche k.gebiet
      | some p => min p (hoechstflaeche k.gebiet)) := by
  obtain ⟨g, f, br, p⟩ := k
  simp only at hf
  cases g <;> cases p <;> simp_all [zulaessigeFlaeche, Gebiet.istKleingarten, hoechstflaeche, quadratmeter] <;> omega

/-- Mehr Garten erlaubt nie weniger bebaute Fläche (schwach monoton in der Gartenfläche). -/
theorem zulaessigeFlaeche_monoton (g : Gebiet) (f f' br : Nat) (p : Option Nat) (h : f ≤ f') :
    zulaessigeFlaeche ⟨g, f, br, p⟩ ≤ zulaessigeFlaeche ⟨g, f', br, p⟩ := by
  have h4 : f / 4 ≤ f' / 4 := Nat.div_le_div_right h
  cases g <;> cases p <;> simp [zulaessigeFlaeche, Gebiet.istKleingarten] <;> omega

/-- Ein Bauteil nach § 12 Abs 5, das bis zu einer Ausladung nicht zugerechnet wird: Vordach oder Dachvorsprung (70 cm),
    Balkon (1,20 m). -/
inductive Auskragung
  | vordach
  | balkon
  deriving DecidableEq, Repr

/-- § 12 Abs 5: die Ausladung (cm), bis zu der der Bauteil nicht zugerechnet wird. -/
def Auskragung.grenze : Auskragung → Nat
  | .vordach => 70
  | .balkon => 120

/-- Ein auskragender Bauteil: Art, Ausladung (cm), Länge entlang der Fassade (cm). -/
structure Bauteil where
  art : Auskragung
  ausladung : Nat
  laenge : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 5 Satz 2: zugerechnet wird der Bauteil „im Ausmaß der Überschreitung“, im Modell die Ausladung über der Grenze
    mal der Länge, in cm² (**Lesart** für „Ausmaß“; bis zur Grenze `0`, über die Abschneide-Subtraktion). -/
def Bauteil.zugerechnet (b : Bauteil) : Nat := (b.ausladung - b.art.grenze) * b.laenge

/-- Das zusätzliche Nebengebäude nach § 12 Abs 4 (Fahrräder, Gartengeräte), wie der Bauwerber es bezeichnet. `flaeche`:
    Bodenfläche in cm² (**Lesart**: zugleich die bebaute Fläche, wenn die Hütte Abs 4 nicht erfüllt); `hoehe`: oberster
    Abschluss in cm; `kubatur`: Gesamtkubatur in dm³ (nur von Belang, wenn die Hütte Abs 4 nicht erfüllt und nach `art` ein
    Kleingartenhaus ist). Alle Felder Pflicht. -/
structure Huette where
  flaeche : Nat
  hoehe : Nat
  kubatur : Nat
  freistehend : Bool
  fensterlos : Bool
  unterkellert : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 4: freistehend, fensterlos, nicht unterkellert, Bodenfläche höchstens 5 m², oberster Abschluss höchstens
    2,20 m. -/
def huetteNachAbs4 (h : Huette) : Bool :=
  h.freistehend && h.fensterlos && !h.unterkellert && decide (h.flaeche ≤ quadratmeter 5) && decide (h.hoehe ≤ 220)

/-- Eine Hütte, die § 12 Abs 4 nicht erfüllt, ist ein gewöhnliches Gebäude ohne Aufenthaltsraum: nach § 2 Abs 9 ein
    Nebengebäude (in die bebaute Fläche einzurechnen, § 12 Abs 3), wenn sie höchstens 5 m² und 3 m misst, sonst nach `art`
    zu beurteilen. -/
def Huette.alsGebaeude (h : Huette) : Gebaeude := ⟨false, false, h.flaeche, h.hoehe, h.kubatur⟩

/-! ## Abstand zur Nachbargrenze (§ 14 Abs 3) -/

/-- § 14 Abs 3 Satz 1, 2 und 5: Der Abstand eines Kleingartenhauses oder Kleingartenwohnhauses zu einer Nachbargrenze (cm)
    ist `0` (angebaut), mindestens 2 m oder, wenn der Garten weniger als 10 m breit ist, mindestens 1 m. Nebengebäude sind
    frei (Satz 6) und werden hier nicht geprüft. -/
def abstandZulaessig (breite abstand : Nat) : Bool :=
  abstand == 0 || decide (200 ≤ abstand) || (decide (breite < 1000) && decide (100 ≤ abstand))

/-- § 14 Abs 3 Satz 1: an höchstens eine Nachbargrenze angebaut, und jeder Abstand nach `abstandZulaessig`. -/
def abstaendeZulaessig (breite : Nat) (abstaende : List Nat) : Bool :=
  decide ((abstaende.filter (· == 0)).length ≤ 1) && abstaende.all (abstandZulaessig breite)

/-- § 14 Abs 3 Satz 3 und 5: Ein angebautes Haus braucht die Zustimmung des Nachbarn, wenn es im Streifen von 2 m an der
    Grenze höher ist als 3 m (`hoeheStreifen` in cm), außer der Garten ist weniger als 10 m breit (**Lesart**: Umkehrschluss
    aus Satz 3, „bedarf es nicht der Zustimmung“). -/
def zustimmungNoetig (breite abstand hoeheStreifen : Nat) : Bool :=
  abstand == 0 && decide (1000 ≤ breite) && decide (300 < hoeheStreifen)

/-! ## Gestaltung des Gartens (§ 16 Abs 1 bis 4) -/

/-- § 16 Abs 1: mindestens zwei Drittel gärtnerisch ausgestaltet, ein Drittel unversiegelt (Flächen in cm²). -/
def drittelEingehalten (garten gaertnerisch unversiegelt : Nat) : Bool :=
  decide (2 * garten ≤ 3 * gaertnerisch) && decide (garten ≤ 3 * unversiegelt)

/-- § 16 Abs 2 Satz 2 und 3: Terrasse bis zwei Drittel, Terrassenüberdachung bis ein Viertel der bebauten Fläche des Hauses,
    Wasserbecken insgesamt bis 25 m² (alle Flächen in cm²). **Lesart:** `haus` ist die bebaute Fläche des Kleingartenhauses
    oder Kleingartenwohnhauses selbst, ohne das, was § 12 Abs 5 von Balkonen und Vordächern „der bebauten Fläche des
    Kleingartens“ zurechnet; ohne Haus ist keine Terrasse zulässig. -/
def nebenflaechenEingehalten (haus terrasse ueberdachung wasserbecken : Nat) : Bool :=
  decide (3 * terrasse ≤ 2 * haus) && decide (4 * ueberdachung ≤ haus) && decide (wasserbecken ≤ quadratmeter 25)

/-- Eine bauliche Einfriedung: Haupteinfriedung (§ 2 Abs 10) oder Nebeneinfriedung, mit Spanndrähten oder ohne, Höhe in cm. -/
structure Einfriedung where
  haupt : Bool
  spanndraht : Bool
  hoehe : Nat
  deriving DecidableEq, Repr

/-- § 16 Abs 3 und 4: bauliche Haupteinfriedung mindestens 1 m und höchstens 2 m (mit Spanndrähten 2,10 m),
    Nebeneinfriedung höchstens 1,50 m (cm). -/
def einfriedungEingehalten (e : Einfriedung) : Bool :=
  if e.haupt then decide (100 ≤ e.hoehe) && decide (e.hoehe ≤ (if e.spanndraht then 210 else 200))
  else decide (e.hoehe ≤ 150)

/-! ## Das Vorhaben und seine bebaute Fläche -/

/-- Was im Kleingarten gebaut und gestaltet werden soll. Pflichtfelder: höchstens ein Haus, beliebig viele Nebengebäude,
    höchstens eine als Gerätehütte nach § 12 Abs 4 bezeichnete Baulichkeit, auskragende Bauteile des Hauses; die Abstände des
    Hauses zu den Nachbargrenzen (cm, `0` = angebaut), die Höhe des Hauses im Streifen von 2 m an einer angebauten Grenze (cm)
    und ob der Nachbar zugestimmt hat (§ 14 Abs 3); Terrasse, Terrassenüberdachung, Wasserbecken (cm²); die gärtnerisch
    ausgestaltete und die unversiegelte Fläche (cm², § 16 Abs 1); die baulichen Einfriedungen. -/
structure Vorhaben where
  haus : Option Gebaeude
  nebengebaeude : List Gebaeude
  huette : Option Huette
  bauteile : List Bauteil
  abstaende : List Nat
  hoeheStreifen : Nat
  zustimmungNachbar : Bool
  terrasse : Nat
  ueberdachung : Nat
  wasserbecken : Nat
  gaertnerisch : Nat
  unversiegelt : Nat
  einfriedungen : List Einfriedung
  deriving Repr

/-- Die Gebäude, an denen §§ 7 und 13 gemessen werden: das Haus, die Nebengebäude und eine bezeichnete Hütte, die § 12 Abs 4
    nicht erfüllt. -/
def Vorhaben.gebaeude (v : Vorhaben) : List Gebaeude :=
  (match v.haus with | none => [] | some x => [x]) ++ v.nebengebaeude
  ++ (match v.huette with
      | none => []
      | some h => if huetteNachAbs4 h then [] else [h.alsGebaeude])

/-- Die bebaute Fläche im Sinn des § 12: alle Gebäude aus `Vorhaben.gebaeude` (Haus nach § 80 Abs 1 BO für Wien als Eingabe,
    Nebengebäude nach Abs 3, eine Hütte, die Abs 4 nicht erfüllt) und die Überschreitungen der Bauteile (Abs 5). Die Hütte nach
    Abs 4 wird nicht eingerechnet. -/
def bebauteFlaeche (v : Vorhaben) : Nat :=
  (v.gebaeude.map Gebaeude.flaeche).foldr (· + ·) 0
  + (v.bauteile.map Bauteil.zugerechnet).foldr (· + ·) 0

/-- Die bebaute Fläche des Hauses selbst (Bezug für § 16 Abs 2: „Kleingartenhauses oder Kleingartenwohnhauses“), `0` ohne
    Haus und `0`, wenn das als Haus Angegebene nach `art` weder Kleingartenhaus noch Kleingartenwohnhaus ist (ein
    Nebengebäude ist kein Bezug für Terrassen). -/
def Vorhaben.hausflaeche (g : Gebiet) (v : Vorhaben) : Nat :=
  match v.haus with
  | none => 0
  | some x => if art g x == .kleingartenhaus || art g x == .kleingartenwohnhaus then x.flaeche else 0

/-- **Satz (Balkon mit Freibetrag):** Jeder Zentimeter Ausladung mehr bringt höchstens die Länge des Bauteils in die bebaute
    Fläche, an der Grenze nichts: Nach der Lesart `streifen` gibt es keinen Sprung (anders `ausmass_sprung`). Für jeden
    Bauteil. -/
theorem balkon_freibetrag (b : Bauteil) :
    Bauteil.zugerechnet { b with ausladung := b.ausladung + 1 } ≤ b.zugerechnet + b.laenge ∧
    Bauteil.zugerechnet { b with ausladung := b.art.grenze } = 0 := by
  simp only [Bauteil.zugerechnet]
  constructor
  · have : b.ausladung + 1 - b.art.grenze ≤ (b.ausladung - b.art.grenze) + 1 := by omega
    calc (b.ausladung + 1 - b.art.grenze) * b.laenge ≤ ((b.ausladung - b.art.grenze) + 1) * b.laenge :=
          Nat.mul_le_mul_right _ this
      _ = (b.ausladung - b.art.grenze) * b.laenge + b.laenge := by rw [Nat.add_mul, Nat.one_mul]
  · simp

/-- Grenzen des § 12 Abs 5 beidseitig: Ein 3 m langer Balkon mit 1,20 m Ausladung wird nicht zugerechnet, mit 1,21 m
    werden 1 cm mal 300 cm zugerechnet; ein Vordach mit 70 cm nicht, mit 71 cm ebenso nur der Streifen. -/
theorem auskragung_grenzen :
    Bauteil.zugerechnet ⟨.balkon, 120, 300⟩ = 0 ∧ Bauteil.zugerechnet ⟨.balkon, 121, 300⟩ = 300 ∧
    Bauteil.zugerechnet ⟨.vordach, 70, 500⟩ = 0 ∧ Bauteil.zugerechnet ⟨.vordach, 71, 500⟩ = 500 := by
  decide

/-- **Grenzbeispiele (Gerätehütte mit Freigrenze):** Bei 5 m² Bodenfläche fällt die Hütte unter § 12 Abs 4, mit 1 cm² mehr
    nicht mehr; ebenso bei 2,20 m und 2,21 m Höhe; am Beispiel einer kleinen Hütte mit Fenster: nicht. -/
theorem huette_freigrenze :
    huetteNachAbs4 ⟨quadratmeter 5, 220, 11000, true, true, false⟩ = true ∧
    huetteNachAbs4 ⟨quadratmeter 5 + 1, 220, 11000, true, true, false⟩ = false ∧
    huetteNachAbs4 ⟨quadratmeter 5, 221, 11000, true, true, false⟩ = false ∧
    huetteNachAbs4 ⟨quadratmeter 4, 200, 8000, true, false, false⟩ = false := by
  decide

/-- **Beispiele (Gerätehütte, die übrigen Merkmale des § 12 Abs 4 einzeln):** Eine Hütte, die in allem anderen Abs 4
    erfüllt (4 m², 2 m, fensterlos), fällt nicht darunter, wenn sie nicht freistehend ist (Satz „freistehendes … Nebengebäude“)
    oder wenn sie unterkellert ist („nicht unterkellertes“). Zusammen mit `huette_freigrenze` ändert jedes der fünf Merkmale
    für sich das Ergebnis (die Kubatur gehört nicht dazu). -/
theorem huette_freistehend_unterkellert :
    huetteNachAbs4 ⟨quadratmeter 4, 200, 8000, true, true, false⟩ = true ∧
    huetteNachAbs4 ⟨quadratmeter 4, 200, 8000, false, true, false⟩ = false ∧
    huetteNachAbs4 ⟨quadratmeter 4, 200, 8000, true, true, true⟩ = false := by
  decide

/-- **Beispiel (Kleingartenwohnhaus braucht einen Aufenthaltsraum, § 2 Abs 8):** Im Gebiet für ganzjähriges Wohnen ist ein
    Gebäude für ständiges Wohnen mit Aufenthaltsraum ein Kleingartenwohnhaus, dasselbe ohne Aufenthaltsraum keine zulässige
    Art (Wohnen ohne Aufenthaltsraum; **Lesart**: § 2 Abs 8 verlangt „zumindest einen Aufenthaltsraum“). -/
theorem wohnhaus_ohne_aufenthaltsraum :
    art .ganzjaehrigesWohnen ⟨true, true, quadratmeter 50, 550, kubikmeter 265⟩ = .kleingartenwohnhaus ∧
    art .ganzjaehrigesWohnen ⟨false, true, quadratmeter 50, 550, kubikmeter 265⟩ = .keineZulaessigeArt := by
  decide

/-- Grenzen des § 2 Abs 9 beidseitig: 5 m² und 3 m sind ein Nebengebäude, 5 m² und 1 cm² oder 3,01 m nicht, am Beispiel
    mit Aufenthaltsraum ebenfalls nicht. -/
theorem nebengebaeude_grenzen :
    istNebengebaeude ⟨false, false, quadratmeter 5, 300, 15000⟩ = true ∧
    istNebengebaeude ⟨false, false, quadratmeter 5 + 1, 300, 15000⟩ = false ∧
    istNebengebaeude ⟨false, false, quadratmeter 5, 301, 15000⟩ = false ∧
    istNebengebaeude ⟨true, false, quadratmeter 4, 250, 10000⟩ = false := by
  decide

/-- **Anwendung (angelehnt an VwGH 4. 3. 2008, 2005/05/0316; der Fall betraf einen Holzanbau, der Satz überträgt den
    Maßstab auf ein Gebäude ohne Aufenthaltsraum, **Lesart**):** Ein 10,87 m² großes Gebäude ohne Aufenthaltsraum überschreitet
    die 5-m²-Grenze; es ist kein Nebengebäude und im Kleingarten auch kein Kleingartenhaus (kein Aufenthaltsraum), also
    keine der Arten des § 7 Abs 1, gleich in welcher Kleingartenwidmung. Auf einer vorübergehend genutzten Fläche wäre es
    nach dem Wortlaut des § 2 Abs 7 ein Kleingartenhaus (Anwendung). -/
theorem schuppen_1087 :
    let schuppen : Gebaeude := ⟨false, false, 108700, 250, 27000⟩
    art .kleingartengebiet schuppen = .keineZulaessigeArt ∧
    art .ganzjaehrigesWohnen schuppen = .keineZulaessigeArt ∧
    art .voruebergehend schuppen = .kleingartenhaus := by
  decide

/-- Jeder Ausgang von `art`: Nebengebäude, Kleingartenhaus, Kleingartenwohnhaus und Wohnhaus im falschen Gebiet. -/
theorem art_ausgaenge :
    art .kleingartengebiet ⟨false, false, quadratmeter 4, 250, 9000⟩ = .nebengebaeude ∧
    art .kleingartengebiet ⟨true, false, quadratmeter 35, 500, kubikmeter 160⟩ = .kleingartenhaus ∧
    art .ganzjaehrigesWohnen ⟨true, true, quadratmeter 50, 550, kubikmeter 265⟩ = .kleingartenwohnhaus ∧
    art .kleingartengebiet ⟨true, true, quadratmeter 50, 550, kubikmeter 265⟩ = .keineZulaessigeArt := by
  decide

/-- Grenzen des § 13 beidseitig: Kleingartenhaus 160 m³ und 5 m, Kleingartenwohnhaus 265 m³ und 5,50 m, Kleingartenhaus
    auf vorübergehend genutzter Fläche 50 m³ und 4,20 m; jeweils ein dm³ oder ein cm mehr ist zu viel. -/
theorem groesse_grenzen :
    groesseEingehalten .kleingartengebiet ⟨true, false, quadratmeter 35, 500, kubikmeter 160⟩ = true ∧
    groesseEingehalten .kleingartengebiet ⟨true, false, quadratmeter 35, 500, kubikmeter 160 + 1⟩ = false ∧
    groesseEingehalten .kleingartengebiet ⟨true, false, quadratmeter 35, 501, kubikmeter 160⟩ = false ∧
    groesseEingehalten .ganzjaehrigesWohnen ⟨true, true, quadratmeter 50, 550, kubikmeter 265⟩ = true ∧
    groesseEingehalten .ganzjaehrigesWohnen ⟨true, true, quadratmeter 50, 550, kubikmeter 265 + 1⟩ = false ∧
    groesseEingehalten .ganzjaehrigesWohnen ⟨true, true, quadratmeter 50, 551, kubikmeter 265⟩ = false ∧
    groesseEingehalten .voruebergehend ⟨true, false, quadratmeter 16, 420, kubikmeter 50⟩ = true ∧
    groesseEingehalten .voruebergehend ⟨true, false, quadratmeter 16, 420, kubikmeter 50 + 1⟩ = false ∧
    groesseEingehalten .voruebergehend ⟨true, false, quadratmeter 16, 421, kubikmeter 50⟩ = false := by
  decide

/-- Ein Kleingartenhaus (ohne ständiges Wohnen) in der Widmung für ganzjähriges Wohnen misst sich an § 13 Abs 1 (160 m³),
    nicht an Abs 2: 200 m³ sind dort für ein Kleingartenhaus zu viel, für ein Kleingartenwohnhaus nicht. -/
example :
    groesseEingehalten .ganzjaehrigesWohnen ⟨true, false, quadratmeter 50, 500, kubikmeter 200⟩ = false ∧
    groesseEingehalten .ganzjaehrigesWohnen ⟨true, true, quadratmeter 50, 500, kubikmeter 200⟩ = true := by
  decide

/-! ## Gesamtprüfung der Grenzen und Ergebnis als Wertung -/

/-- Ein festgestellter Mangel, mit der Bestimmung, die er verletzt. -/
inductive Mangel
  /-- § 7 Abs 1 iVm § 2 Abs 7 bis 9: ein Gebäude ist keine der zulässigen Arten. -/
  | artUnzulaessig
  /-- § 13 Abs 1 bis 3: Gesamtkubatur oder oberster Abschluss zu groß. -/
  | gebaeudegroesse
  /-- § 12 Abs 1 bis 5 (mit § 3 Z 2): bebaute Fläche zu groß. -/
  | bebauteFlaeche
  /-- § 14 Abs 3: Abstand zur Nachbargrenze, an mehr als eine Grenze angebaut oder Zustimmung des Nachbarn fehlt. -/
  | abstand
  /-- § 16 Abs 1: weniger als zwei Drittel gärtnerisch oder weniger als ein Drittel unversiegelt. -/
  | gaertnerischeFlaeche
  /-- § 16 Abs 2 Satz 2 und 3: Terrasse, Terrassenüberdachung oder Wasserbecken zu groß. -/
  | nebenflaechen
  /-- § 16 Abs 3 und 4: Höhe einer baulichen Einfriedung. -/
  | einfriedung
  deriving DecidableEq, Repr

/-- Die Mängel eines Vorhabens nach den modellierten Grenzen der §§ 7, 12, 13, 14 Abs 3 und 16. Leere Liste heißt nur: Diese
    Grenzen sind eingehalten (siehe `zulaessigkeit`). Die Abstände gelten nur für das Haus (§ 14 Abs 3 Satz 6). Die bebaute
    Fläche rechnet nach § 12 Abs 5 nur den Streifen über der Grenze zu. -/
def maengel (k : Kleingarten) (v : Vorhaben) : List Mangel :=
  (if v.gebaeude.all (fun x => art k.gebiet x != .keineZulaessigeArt) then [] else [.artUnzulaessig])
  ++ (if v.gebaeude.all (fun x => art k.gebiet x == .keineZulaessigeArt || groesseEingehalten k.gebiet x) then []
      else [.gebaeudegroesse])
  ++ (if flaecheEingehalten k (bebauteFlaeche v) then [] else [.bebauteFlaeche])
  ++ (if abstaendeZulaessig k.breite v.abstaende
        && (v.zustimmungNachbar || !(v.abstaende.any (fun a => zustimmungNoetig k.breite a v.hoeheStreifen)))
      then [] else [.abstand])
  ++ (if drittelEingehalten k.flaeche v.gaertnerisch v.unversiegelt then [] else [.gaertnerischeFlaeche])
  ++ (if nebenflaechenEingehalten (v.hausflaeche k.gebiet) v.terrasse v.ueberdachung v.wasserbecken then [] else [.nebenflaechen])
  ++ (if v.einfriedungen.all einfriedungEingehalten then [] else [.einfriedung])

/-- Steht fest, dass keine der modellierten Grenzen verletzt ist? *Ausgewiesen:* entfaltet `maengel`. -/
def grenzenFestgestellt (k : Kleingarten) (v : Vorhaben) : Bool := (maengel k v).isEmpty

/-- **Zulässigkeit als Wertung.** Ist eine modellierte Grenze verletzt, `nein` (feststehend schlägt offen); sonst entscheidet
    die Wertung `uebrige`: ob alle übrigen Anforderungen erfüllt sind, die das Modell nicht als Zahl prüft, vor allem ob das
    Äußere den Charakter des Gebiets wahrt und der Höhenlage möglichst angepasst ist (§ 15 Abs 1), ob Geländeveränderungen
    und befestigte Flächen nur im unbedingt erforderlichen Ausmaß vorliegen (§ 16 Abs 2 erster Satz) und was unter „Nicht
    modelliert“ steht (etwa § 14 Abs 1 und 2, § 15 Abs 2 bis 9). Die ersten beiden sind Rechtsfragen (VwGH 27. 8. 2014,
    2013/05/0043, `ECLI:AT:VWGH:2014:2013050043.X05`: »stellen Rechtsfragen dar, die nicht mit Sachverständigenbeweis zu
    klären sind«). `ja` heißt also nur: im Modell zulässig, wenn der Aufrufer die übrigen Anforderungen bejaht. -/
def zulaessigkeit (k : Kleingarten) (v : Vorhaben) (uebrige : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (grenzenFestgestellt k v)) uebrige

/-- Ein Mangel entscheidet: Bei jeder Wertung der übrigen Anforderungen, auch bei `offen`, ist das Ergebnis `nein`. -/
theorem mangel_entscheidet (k : Kleingarten) (v : Vorhaben) (w : Wertung) (h : grenzenFestgestellt k v = false) :
    zulaessigkeit k v w = .nein := by
  simp only [zulaessigkeit, h]; cases w <;> rfl

/-- Die Zulässigkeit ist monoton in der Wertung: Wird die offene Frage nach den übrigen Anforderungen entschieden, ändert sich
    ein entschiedenes Ergebnis nicht. -/
theorem zulaessigkeit_monoton (k : Kleingarten) (v : Vorhaben) : Monoton (zulaessigkeit k v) := by
  intro a b h
  rcases h with h | h
  · subst h
    show Wertung.Verfeinert _ _
    simp only [zulaessigkeit]
    cases grenzenFestgestellt k v <;> cases b <;> decide
  · subst h; exact Or.inr rfl

/-- Der Offen-Ausgang ist exakt: Ist das Ergebnis offen, entscheidet die Wertung der übrigen Anforderungen es in beide
    Richtungen. -/
theorem zulaessigkeit_exakt (k : Kleingarten) (v : Vorhaben) : Exakt (zulaessigkeit k v) :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Exakt.ofBool_und (grenzenFestgestellt k v) exakt_wertung

/-! ## Vergleich zum „Ausmaß der Überschreitung“ (§ 12 Abs 5, Issue #1058) -/

/-- Zwei Rechenwege zum Vergleich: Wird eine Grenze überschritten, sind die Bauteile „im Ausmaß der Überschreitung“
    zuzurechnen. `streifen`: nur was über die Grenze hinausragt; das ist die Rechnung des Modells (`Bauteil.zugerechnet`,
    `maengel`, `zulaessigkeit`; Gründe im Kopf). `ganzerBauteil`: der überschreitende Bauteil mit seiner ganzen Ausladung;
    nur zum Vergleich (siehe „Spannungen“). -/
inductive Ausmasslesart
  | streifen
  | ganzerBauteil
  deriving DecidableEq, Repr

/-- Die zugerechnete Fläche (cm²) eines Bauteils nach dem Rechenweg `l`. Bis zur Grenze rechnet keine von beiden etwas zu. -/
def Bauteil.zugerechnetNach (l : Ausmasslesart) (b : Bauteil) : Nat :=
  match l with
  | .streifen => b.zugerechnet
  | .ganzerBauteil => if b.art.grenze < b.ausladung then b.ausladung * b.laenge else 0

/-- Die bebaute Fläche des Vorhabens nach dem Rechenweg `l`, sonst wie `bebauteFlaeche`. -/
def bebauteFlaecheNach (l : Ausmasslesart) (v : Vorhaben) : Nat :=
  (v.gebaeude.map Gebaeude.flaeche).foldr (· + ·) 0
  + (v.bauteile.map (Bauteil.zugerechnetNach l)).foldr (· + ·) 0

/-- Der Rechenweg `streifen` ist die Rechnung von `bebauteFlaeche`. *Ausgewiesen:* entfaltet nur die Definitionen. -/
theorem bebauteFlaecheNach_streifen (v : Vorhaben) : bebauteFlaecheNach .streifen v = bebauteFlaeche v := rfl

/-- **Satz (Größe des Unterschieds):** Für jeden Bauteil über der Grenze rechnet der Vergleichsweg `ganzerBauteil` genau den Freibetrag
    (Grenze mal Länge) zusätzlich zu, für jeden anderen nichts zusätzlich. -/
theorem ausmass_unterschied (b : Bauteil) :
    b.zugerechnetNach .ganzerBauteil
      = b.zugerechnetNach .streifen + (if b.art.grenze < b.ausladung then b.art.grenze * b.laenge else 0) := by
  simp only [Bauteil.zugerechnetNach, Bauteil.zugerechnet]
  split
  · next h => rw [← Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt h)]
  · next h => rw [Nat.sub_eq_zero_of_le (Nat.le_of_not_lt h), Nat.zero_mul]

/-- **Satz (wann die Rechenwege dasselbe geben):** Beide rechnen für einen Bauteil genau dann dasselbe zu, wenn er die
    Grenze nicht überschreitet (oder keine Länge hat). -/
theorem ausmass_gleich_gdw (b : Bauteil) :
    b.zugerechnetNach .streifen = b.zugerechnetNach .ganzerBauteil ↔ b.ausladung ≤ b.art.grenze ∨ b.laenge = 0 := by
  rw [ausmass_unterschied]
  have hg : b.art.grenze ≠ 0 := by cases b.art <;> decide
  split
  · next h =>
    have h' : ¬ b.ausladung ≤ b.art.grenze := by omega
    constructor
    · intro e
      have : b.art.grenze * b.laenge = 0 := by omega
      exact Or.inr ((Nat.mul_eq_zero.mp this).resolve_left hg)
    · rintro (hle | hl)
      · exact absurd hle h'
      · simp [hl]
  · next h => exact ⟨fun _ => Or.inl (Nat.le_of_not_lt h), fun _ => rfl⟩

/-- **Satz (Sprung im Vergleichsweg):** 1 cm über der Grenze rechnet `streifen` 1 cm mal Länge zu,
    `ganzerBauteil` die ganze Ausladung mal Länge. Dass es keinen Sprung gibt (`balkon_freibetrag`), gilt nur für `streifen`. -/
theorem ausmass_sprung (a : Auskragung) (laenge : Nat) :
    Bauteil.zugerechnetNach .streifen ⟨a, a.grenze + 1, laenge⟩ = laenge ∧
    Bauteil.zugerechnetNach .ganzerBauteil ⟨a, a.grenze + 1, laenge⟩ = (a.grenze + 1) * laenge := by
  simp [Bauteil.zugerechnetNach, Bauteil.zugerechnet, Nat.add_sub_cancel_left]

/-- Nach `streifen` ist die bebaute Fläche jedes Vorhabens höchstens so groß wie im Vergleichsweg. -/
theorem bebauteFlaecheNach_le (v : Vorhaben) :
    bebauteFlaecheNach .streifen v ≤ bebauteFlaecheNach .ganzerBauteil v := by
  have h : ∀ bs : List Bauteil, (bs.map (Bauteil.zugerechnetNach .streifen)).foldr (· + ·) 0
      ≤ (bs.map (Bauteil.zugerechnetNach .ganzerBauteil)).foldr (· + ·) 0 := by
    intro bs
    induction bs with
    | nil => exact Nat.le_refl 0
    | cons b bs ih =>
      have hb : b.zugerechnetNach .streifen ≤ b.zugerechnetNach .ganzerBauteil := by
        rw [ausmass_unterschied]; exact Nat.le_add_right _ _
      simpa only [List.map_cons, List.foldr_cons] using Nat.add_le_add hb ih
  exact Nat.add_le_add_left (h v.bauteile) _

/-- **Vergleich der beiden Rechenwege** (nur die bebaute Fläche, nicht die übrigen Grenzen), nicht das Ergebnis des
    Modells (das ist `flaecheEingehalten` mit `bebauteFlaeche`): `ja`, wenn die Fläche auch mit dem ganzen Bauteil eingehalten
    ist, `nein`, wenn sie schon mit dem Streifen verletzt ist, `offen`, wenn die Rechenwege verschieden ausgehen. -/
def flaecheBeideLesarten (k : Kleingarten) (v : Vorhaben) : Wertung :=
  if flaecheEingehalten k (bebauteFlaecheNach .ganzerBauteil v) then .ja
  else if flaecheEingehalten k (bebauteFlaecheNach .streifen v) then .offen
  else .nein

/-- **Satz (wann die Rechenwege verschieden ausgehen):** Der Vergleich ist genau dann `offen`, wenn die höchstzulässige Fläche
    mit `streifen` eingehalten und mit `ganzerBauteil` überschritten wird. Für jeden Kleingarten und jedes Vorhaben. -/
theorem flaeche_lesart_offen_gdw (k : Kleingarten) (v : Vorhaben) :
    flaecheBeideLesarten k v = .offen ↔
      bebauteFlaecheNach .streifen v ≤ zulaessigeFlaeche k ∧ zulaessigeFlaeche k < bebauteFlaecheNach .ganzerBauteil v := by
  rw [← flaeche_zulaessig_gdw, ← Nat.not_le, ← flaeche_zulaessig_gdw]
  unfold flaecheBeideLesarten
  cases flaecheEingehalten k (bebauteFlaecheNach .ganzerBauteil v) <;>
    cases flaecheEingehalten k (bebauteFlaecheNach .streifen v) <;> simp

/-- **Satz (einig):** `ja` heißt, dass die Fläche nach jedem der beiden Rechenwege eingehalten ist, `nein`, dass sie nach
    keinem eingehalten ist. -/
theorem flaeche_lesart_entschieden (k : Kleingarten) (v : Vorhaben) :
    (flaecheBeideLesarten k v = .ja ↔ ∀ l, flaecheEingehalten k (bebauteFlaecheNach l v) = true) ∧
    (flaecheBeideLesarten k v = .nein ↔ ∀ l, flaecheEingehalten k (bebauteFlaecheNach l v) = false) := by
  have mono : flaecheEingehalten k (bebauteFlaecheNach .ganzerBauteil v) = true →
      flaecheEingehalten k (bebauteFlaecheNach .streifen v) = true := by
    simp only [flaeche_zulaessig_gdw]
    exact Nat.le_trans (bebauteFlaecheNach_le v)
  have alle : ∀ P : Ausmasslesart → Prop, (∀ l, P l) ↔ P .streifen ∧ P .ganzerBauteil :=
    fun P => ⟨fun h => ⟨h _, h _⟩, fun h l => by cases l <;> first | exact h.1 | exact h.2⟩
  unfold flaecheBeideLesarten
  rw [alle, alle]
  revert mono
  cases flaecheEingehalten k (bebauteFlaecheNach .ganzerBauteil v) <;>
    cases flaecheEingehalten k (bebauteFlaecheNach .streifen v) <;> simp

/-- Ein Kleingarten im Kleingartengebiet: 300 m², 12 m breit, ohne Planbeschränkung. -/
def mustergarten : Kleingarten := ⟨.kleingartengebiet, quadratmeter 300, 1200, none⟩

/-- Ein Vorhaben, das alle Grenzen genau ausschöpft: Haus 33 m², 160 m³, 5 m hoch, an eine Grenze angebaut (im Streifen 3 m
    hoch, ohne Zustimmung) und 2 m von der anderen; ein Nebengebäude 2 m²; eine Gerätehütte nach Abs 4; ein Balkon mit
    1,20 m Ausladung (nicht zugerechnet), bebaute Fläche genau 35 m²; Terrasse 22 m² (zwei Drittel des Hauses),
    Überdachung 8,25 m² (ein Viertel), Wasserbecken 25 m²; 200 m² gärtnerisch, 100 m² unversiegelt (genau zwei Drittel und
    ein Drittel); Haupteinfriedung 2 m, Nebeneinfriedung 1,50 m. -/
def mustervorhaben : Vorhaben :=
  ⟨some ⟨true, false, quadratmeter 33, 500, kubikmeter 160⟩, [⟨false, false, quadratmeter 2, 250, 5000⟩],
   some ⟨quadratmeter 5, 220, 11000, true, true, false⟩, [⟨.balkon, 120, 400⟩], [0, 200], 300, false,
   quadratmeter 22, 82500, quadratmeter 25, quadratmeter 200, quadratmeter 100, [⟨true, false, 200⟩, ⟨false, false, 150⟩]⟩

/-- **Rechtsprechungssatz (VwGH 3. 5. 2011, 2009/05/0012):** Sind bebaute Fläche, Volumen und Höhe eingehalten, darf der Bau
    deshalb noch nicht „jedenfalls“ errichtet werden: Beim Mustervorhaben sind alle modellierten Grenzen genau ausgeschöpft,
    und doch ist es unzulässig, wenn es § 15 widerspricht; offen, solange das nicht beurteilt ist. *Ausgewiesen:* Die
    Rechtsaussage steckt in der Definition von `zulaessigkeit` (Wertung neben den Grenzen); der Satz zeigt sie am Beispiel. -/
theorem grenzen_reichen_nicht :
    bebauteFlaeche mustervorhaben = quadratmeter 35 ∧ grenzenFestgestellt mustergarten mustervorhaben = true ∧
    zulaessigkeit mustergarten mustervorhaben .nein = .nein ∧
    zulaessigkeit mustergarten mustervorhaben .offen = .offen ∧
    zulaessigkeit mustergarten mustervorhaben .ja = .ja := by
  decide

/-- Jeder Mangel wird erreicht, jeweils durch einen Schritt über die Grenze: zu großes Haus (160 m³ und ein dm³); ein Schuppen ohne
    Aufenthaltsraum mit 10,87 m²; ein Balkon 1 cm über der Grenze; eine Hütte mit Fenster (sie wird zum Nebengebäude und
    zählt mit 5 m² in die schon ausgeschöpfte Fläche); 1,99 m Abstand; im Grenzstreifen 3,01 m ohne Zustimmung; 1 cm²
    weniger gärtnerisch; 1 cm² mehr Terrasse; Haupteinfriedung 2,01 m. -/
theorem maengel_ausgaenge :
    maengel mustergarten { mustervorhaben with haus := some ⟨true, false, quadratmeter 33, 500, kubikmeter 160 + 1⟩ }
      = [.gebaeudegroesse] ∧
    maengel mustergarten { mustervorhaben with nebengebaeude := [⟨false, false, 108700, 250, 27000⟩] }
      = [.artUnzulaessig, .bebauteFlaeche] ∧
    maengel mustergarten { mustervorhaben with bauteile := [⟨.balkon, 121, 400⟩] } = [.bebauteFlaeche] ∧
    maengel mustergarten { mustervorhaben with huette := some ⟨quadratmeter 5, 220, 11000, true, false, false⟩ }
      = [.bebauteFlaeche] ∧
    maengel mustergarten { mustervorhaben with abstaende := [0, 199] } = [.abstand] ∧
    maengel mustergarten { mustervorhaben with hoeheStreifen := 301 } = [.abstand] ∧
    maengel mustergarten { mustervorhaben with hoeheStreifen := 301, zustimmungNachbar := true } = [] ∧
    maengel mustergarten { mustervorhaben with gaertnerisch := quadratmeter 200 - 1 } = [.gaertnerischeFlaeche] ∧
    maengel mustergarten { mustervorhaben with terrasse := quadratmeter 22 + 1 } = [.nebenflaechen] ∧
    maengel mustergarten { mustervorhaben with einfriedungen := [⟨true, false, 201⟩] } = [.einfriedung] := by
  decide

/-- Ein Haus von 25 m² mit einer 4 m² großen, 2 m hohen Hütte mit Fenster, Terrasse 16 m², sonst wie `mustervorhaben`. -/
def hausMitHuette : Vorhaben :=
  ⟨some ⟨true, false, quadratmeter 25, 500, kubikmeter 120⟩, [], some ⟨quadratmeter 4, 200, 8000, true, false, false⟩, [],
   [0, 200], 300, false, quadratmeter 16, 0, 0, quadratmeter 200, quadratmeter 100, []⟩

/-- Eine Hütte mit Fenster verliert nur die Freistellung von der Flächenrechnung: Als Nebengebäude (4 m², 2 m hoch) neben
    einem Haus von 25 m² ist sie zulässig, und die bebaute Fläche ist 29 m². -/
theorem huette_mit_fenster_ist_nebengebaeude :
    bebauteFlaeche hausMitHuette = quadratmeter 29 ∧ maengel mustergarten hausMitHuette = [] := by
  decide

/-! ## Sätze zu Abstand und Gestaltung -/

/-- **Satz (Sprung bei 10 m Breite):** Für jeden Abstand `a` zwischen 1 m und unter 2 m: Im 9,99 m breiten Garten zulässig, im
    10 m breiten nicht. -/
theorem abstand_sprung_10m (a : Nat) (h1 : 100 ≤ a) (h2 : a < 200) :
    abstandZulaessig 999 a = true ∧ abstandZulaessig 1000 a = false := by
  simp only [abstandZulaessig]
  have ha : a ≠ 0 := by omega
  simp [ha, h1, Nat.not_le.mpr h2]

/-- Grenzen des § 14 Abs 3 beidseitig: 2 m und 1,99 m im breiten Garten, 1 m und 0,99 m im schmalen; am Beispiel des
    schmalen Gartens sind zwei angebaute Seiten unzulässig. -/
theorem abstand_grenzen :
    abstandZulaessig 1200 200 = true ∧ abstandZulaessig 1200 199 = false ∧
    abstandZulaessig 999 100 = true ∧ abstandZulaessig 999 99 = false ∧ abstandZulaessig 1200 0 = true ∧
    abstaendeZulaessig 1200 [0, 250] = true ∧ abstaendeZulaessig 999 [0, 0] = false := by
  decide

/-- Grenzen der Zustimmung: angebaut mit 3 m im Grenzstreifen frei, mit 3,01 m Zustimmung nötig; im schmalen Garten (am
    Beispiel 5 m Höhe) nicht. -/
theorem zustimmung_grenzen :
    zustimmungNoetig 1200 0 300 = false ∧ zustimmungNoetig 1200 0 301 = true ∧
    zustimmungNoetig 999 0 500 = false ∧ zustimmungNoetig 1200 250 500 = false := by
  decide

/-- Grenzen des § 16 beidseitig: Terrasse beim 35-m²-Haus 23,3333 m² ja, 1 cm² mehr nein; Überdachung 8,75 m² ja, mehr
    nein; Wasserbecken 25 m² ja, mehr nein; Zaun 1 m bis 2 m (2,10 m mit Spanndraht), Nebeneinfriedung 1,50 m. -/
theorem gestaltung_grenzen :
    nebenflaechenEingehalten (quadratmeter 35) 233333 87500 (quadratmeter 25) = true ∧
    nebenflaechenEingehalten (quadratmeter 35) 233334 0 0 = false ∧
    nebenflaechenEingehalten (quadratmeter 35) 0 87501 0 = false ∧
    nebenflaechenEingehalten (quadratmeter 35) 0 0 (quadratmeter 25 + 1) = false ∧
    einfriedungEingehalten ⟨true, false, 200⟩ = true ∧ einfriedungEingehalten ⟨true, false, 201⟩ = false ∧
    einfriedungEingehalten ⟨true, true, 210⟩ = true ∧ einfriedungEingehalten ⟨true, true, 211⟩ = false ∧
    einfriedungEingehalten ⟨true, false, 100⟩ = true ∧ einfriedungEingehalten ⟨true, false, 99⟩ = false ∧
    einfriedungEingehalten ⟨false, false, 150⟩ = true ∧ einfriedungEingehalten ⟨false, false, 151⟩ = false ∧
    drittelEingehalten 300 200 100 = true ∧ drittelEingehalten 300 199 100 = false ∧
    drittelEingehalten 300 200 99 = false := by
  decide

/-- **Satz (Haus und Terrasse gegen das Drittel; Lesart: Haus und Terrasse sind nicht gärtnerisch ausgestaltet, sonst ist
    nichts befestigt):** Ist die Terrasse höchstens zwei Drittel des Hauses (§ 16 Abs 2) und misst der Garten mindestens das
    Fünffache des Hauses, bleiben mindestens zwei Drittel gärtnerisch (§ 16 Abs 1). Für alle Flächen. -/
theorem haus_terrasse_drittel (garten haus terrasse : Nat) (ht : 3 * terrasse ≤ 2 * haus) (hg : 5 * haus ≤ garten) :
    2 * garten ≤ 3 * (garten - haus - terrasse) := by
  omega

/-- Das Fünffache ist scharf: Ein Haus von 48 m² mit der größten Terrasse (genau 32 m²) passt in 240 m² Garten, in 1 cm²
    weniger nicht. -/
theorem drittel_grenze_scharf :
    2 * quadratmeter 240 ≤ 3 * (quadratmeter 240 - quadratmeter 48 - quadratmeter 32) ∧
    ¬ (2 * (quadratmeter 240 - 1) ≤ 3 * (quadratmeter 240 - 1 - quadratmeter 48 - quadratmeter 32)) := by
  decide

/-- Ein Kleingartenwohnhaus mit der vollen Fläche von 50 m² und der größten Terrasse (33,3333 m², auf den cm² abgerundet)
    lässt im Garten der Sollgröße von 250 m² zwei Drittel gärtnerisch; ein Kleingartenhaus mit 35 m² und 23,3333 m²
    Terrasse in 175 m². Beides reicht; dass es (bis auf die Rundung) nötig ist, zeigt `drittel_grenze_scharf`. -/
theorem wohnhaus_sollgarten :
    nebenflaechenEingehalten (quadratmeter 50) 333333 0 0 = true ∧
    drittelEingehalten (quadratmeter 250) (quadratmeter 250 - quadratmeter 50 - 333333) (quadratmeter 250 - quadratmeter 50 - 333333) = true ∧
    drittelEingehalten (quadratmeter 175) (quadratmeter 175 - quadratmeter 35 - 233333) (quadratmeter 175 - quadratmeter 35 - 233333) = true := by
  decide

/-! ## Geländeveränderung und Höhe (§ 13, § 15 Abs 1, § 16 Abs 2; VwGH 2008/05/0024, 2013/05/0043, 2009/05/0318) -/

/-- Ob der oberste Abschluss die Grenze `grenze` einhält, wenn das Gelände verändert wird (alle Angaben in cm über einem festen
    Bezugspunkt; `vorher`: Gelände vor dem Bau, `nachher`: nach der Geländeveränderung). Nicht Teil von `maengel`.
    * Passt das Gebäude über beiden Geländen oder über keinem, steht das Ergebnis fest.
    * Passt es nur über dem veränderten Gelände (eine Aufschüttung würde es erst zulässig machen), `nein`: Solche
      Geländeveränderungen sind »der Beurteilung der Zulässigkeit eines Kleingartenwohnhauses nicht zugrunde zu legen«
      (VwGH 2009/05/0318) und können einen unzulässigen Bau nicht „zulässig gemacht werden“ lassen (VwGH 2008/05/0024).
    * Passt es nur über dem ursprünglichen Gelände (Abgrabung), entscheidet die Wertung `gelaendeZulaessig`: Ist die
      Geländeveränderung zulässig, zählt das Gelände, »wie es nach dem Bauvorhaben zum Zeitpunkt der Bauführung vorhanden sein
      wird« (VwGH 2009/05/0036), sonst das ursprüngliche (**Lesart** für diesen Zweig); offen bleibt offen. -/
def hoeheEingehalten (grenze oberkante vorher nachher : Nat) (gelaendeZulaessig : Wertung) : Wertung :=
  let mitNachher := decide (oberkante - nachher ≤ grenze)
  let mitVorher := decide (oberkante - vorher ≤ grenze)
  if mitVorher = mitNachher then Wertung.ofBool mitVorher
  else if mitNachher then .nein
  else match gelaendeZulaessig with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- **Rechtsprechungssatz (VwGH 15. 3. 2011, 2008/05/0024; VwGH 27. 8. 2014, 2013/05/0043; VwGH 28. 2. 2012, 2009/05/0318):**
    Eine Aufschüttung, die ein zu hohes Haus erst unter die Grenze bringen würde, hilft nie: Ist der oberste Abschluss über dem
    ursprünglichen Gelände höher als die Grenze, ist das Ergebnis `nein`, für jede Grenze, jede Oberkante, jedes veränderte
    Gelände und jede Wertung der Geländeveränderung. *Ausgewiesen:* Die Rechtsaussage steckt im zweiten Zweig von
    `hoeheEingehalten`; der Satz zeigt, dass sie für alle Eingaben gilt. -/
theorem aufschuettung_hilft_nie (grenze oberkante vorher nachher : Nat) (w : Wertung)
    (h : grenze < oberkante - vorher) : hoeheEingehalten grenze oberkante vorher nachher w = .nein := by
  have hv : decide (oberkante - vorher ≤ grenze) = false := by simp; omega
  by_cases h2 : oberkante - nachher ≤ grenze
  · have hn2 : decide (oberkante - nachher ≤ grenze) = true := by simp [h2]
    unfold hoeheEingehalten; simp only [hv, hn2]; rfl
  · have hn2 : decide (oberkante - nachher ≤ grenze) = false := by simp [h2]
    unfold hoeheEingehalten; simp only [hv, hn2]; rfl

/-- Beispiel: Ein Kleingartenwohnhaus mit oberstem Abschluss 6 m über dem ursprünglichen Gelände ist zu hoch (5,50 m); eine
    Aufschüttung um 60 cm ändert daran nichts, auch wenn sie für sich als zulässig gewertet würde. Passt es schon mit 5,50 m,
    ist es zulässig. -/
example : hoeheEingehalten 550 600 0 60 .ja = .nein ∧ hoeheEingehalten 550 600 0 60 .offen = .nein ∧
    hoeheEingehalten 550 550 0 60 .offen = .ja :=
  ⟨aufschuettung_hilft_nie 550 600 0 60 .ja (by decide),
   aufschuettung_hilft_nie 550 600 0 60 .offen (by decide), by decide⟩

/-- Bei einer Abgrabung entscheidet die Wertung: 5,50 m über dem ursprünglichen Gelände, nach Abgrabung um 30 cm 5,80 m. Ist
    die Abgrabung zulässig, ist das Haus zu hoch; sonst zählt das ursprüngliche Gelände; offen bleibt offen. -/
theorem abgrabung_wertung :
    hoeheEingehalten 550 580 30 0 .ja = .nein ∧ hoeheEingehalten 550 580 30 0 .nein = .ja ∧
    hoeheEingehalten 550 580 30 0 .offen = .offen := by
  decide

/-- Passt das Haus schon über dem ursprünglichen Gelände, schadet eine Aufschüttung nie: Für jede Grenze, jede Oberkante
    und jedes höhere Gelände ist das Ergebnis `ja`, gleich wie die Geländeveränderung zu werten ist. -/
theorem passt_ohne_aufschuettung (grenze oberkante vorher nachher : Nat) (w : Wertung) (hn : vorher ≤ nachher)
    (h : oberkante - vorher ≤ grenze) : hoeheEingehalten grenze oberkante vorher nachher w = .ja := by
  have h2 : oberkante - nachher ≤ grenze := by omega
  simp [hoeheEingehalten, h, h2, Wertung.ofBool]

/-- Ein Nebengebäude ist kein Bezug für Terrassen (§ 16 Abs 2 Satz 2: „Kleingartenhauses oder Kleingartenwohnhauses“): als
    `haus` angegeben, ergibt es die Fläche `0`, ein Kleingartenhaus mit Aufenthaltsraum seine Fläche. -/
example :
    ({ mustervorhaben with haus := some ⟨false, false, quadratmeter 5, 250, 12500⟩ } : Vorhaben).hausflaeche .kleingartengebiet = 0 ∧
    ({ mustervorhaben with haus := some ⟨true, false, quadratmeter 30, 400, 100000⟩ } : Vorhaben).hausflaeche .kleingartengebiet
      = quadratmeter 30 := by
  decide

end AustrianLawLean.WKlG.Bebauung
