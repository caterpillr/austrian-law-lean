import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kanalanschlussbeiträge und Kanalgebühren der Gemeinden (Landesrecht, Rahmen der Gemeindeabgabe)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027
(Abruf mit `--datum 2027-01-01`, Textvergleich je Gesetz) ist bei allen gelesenen Kanalgesetzen gleich: keine kundgemachte Änderung.
**Zeit:** Die Rechnungen gelten für die gelesenen Fassungen; die Höhe nach dem FAG (`fagHoehe`) für das FAG 2024 ab 1. Jänner 2024 (Näheres in Annahme 9).
Rechtsgrundlage der Ermächtigung der Gemeinden sind § 16 Abs 1 Z 15 FAG 2024 (Interessentenbeiträge von Grundstückseigentümern und Anrainern als ausschließliche Gemeindeabgaben, **ohne Höhenbegrenzung im FAG**; die Grenzen setzt das Landesgesetz)
und § 17 Abs 3 Z 4 FAG 2024 (Gebühren für die Benützung von Gemeindeeinrichtungen „bis zu einem Ausmaß, bei dem der mutmaßliche Jahresertrag der Gebühren das doppelte Jahreserfordernis“ nicht übersteigt, „vorbehaltlich weitergehender Ermächtigung durch die Landesgesetzgebung“;
Wortlaut siehe `GemeindeAbg.Hundeabgabe` für die Ermächtigungsnorm § 17 Abs 3 FAG 2024). Das Landesgesetz setzt den Rahmen, die **Gemeinde setzt Beitragssatz oder Einheitssatz
und Gebührensatz durch Verordnung (Kanalabgabenordnung)** fest; diese Sätze sind im Modell Eingaben. Wien ist Land und Gemeinde: Die Wiener Regeln stehen hier unter `wien`; die Wiener Landesermächtigungen sind aber nachrangig zur bundesgesetzlichen (Kanaleinmündungsgebühr § 8 Abs 10, Abwassergebühr § 10 Abs 2).

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Kanalabgabegesetz, §§ 2 bis 5, 11 | `LBG40027116`, `LBG40015018`, `LBG40027117`, `LBG40016962`, `LBG40015022` |
| Kärnten | Gemeindekanalisationsgesetz (K-GKG), §§ 13, 14, 21, 24, 25, Anlage II | `LKT40019833`, `LKT40019834`, `LKT40019836`, `LKT40000131`, `LKT40019838`, `LKT40019826` |
| Niederösterreich | Kanalgesetz 1977, §§ 3, 5, 5a | `LNO40010235`, `LNO40010238`, `LNO40010239` |
| Oberösterreich | Interessentenbeiträge-Gesetz 1958, § 1 | `LOO12000393` |
| Salzburg | Interessentenbeiträgegesetz 2015 § 3; Benützungsgebührengesetz §§ 1, 2, 9 | `LSB40017578`; `LSB12013049`, `LSB12013050`, `LSB12013051` |
| Steiermark | Kanalabgabengesetz 1955, §§ 4, 6 | `LST40013436`, `LST40009936` |
| Vorarlberg | Kanalisationsgesetz, §§ 12, 13, 14, 22 | `LVB40006964`, `LVB40045536`, `LVB40044076`, `LVB40028090` |
| Wien | Kanalanlagen- und Einmündungsgebührengesetz § 8 (auch Abs 10); Kanalräumungs- und Kanalgebührengesetz §§ 10, 11 | `LWI40018005`; `LWI40002746`, `LWI40011283` |
| Tirol | **nicht gefunden** (siehe Befunde) | – |

Zitate (Wortlaut RIS):
* **Burgenland, § 2 Abs 1 und § 3 Abs 1 (`LBG40027116`, `LBG40015018`):** „An Kanalisationsbeiträgen darf jedoch jeweils insgesamt nicht mehr erhoben werden, als den von der Gemeinde geleisteten oder voranschlagsmäßig zu leistenden Aufwendungen für die Kanalisationsanlage entspricht.“
  „Er darf jenen Betrag nicht überschreiten, der sich aus der Teilung der abgerechneten Errichtungskosten der Kanalisationsanlage (§ 2 Abs. 1 und 2) durch die um 10 v.H. erhöhte Summe aller Berechnungsflächen gemäß § 5 Abs. 2 in der Gemeinde ergibt.“
  § 5 Abs 2 (`LBG40016962`): Die Berechnungsfläche ist die Summe der mit dem Bewertungsfaktor vervielfachten Flächen; bebaute Fläche mit 0,5, Nutzfläche einer Wohnung mit 1. § 11 Abs 1 (`LBG40015022`): „Das Ausmaß des mutmaßlichen Jahresertrages der Kanalbenützungsgebühren darf das doppelte Jahreserfordernis für die Erhaltung und den Betrieb der Kanalisationsanlage […] nicht übersteigen.“
* **Kärnten, §§ 13, 14, 21 und 25 (`LKT40019833`, `LKT40019834`, `LKT40019836`, `LKT40019838`):** „Die Höhe des Kanalanschlußbeitrages ergibt sich aus der Vervielfachung der Summe der Bewertungseinheiten für das anzuschließende Bauwerk oder die anzuschließende befestigte Fläche mit dem Beitragssatz (§ 14).“
  „Der Beitragssatz darf 3.500, -- Euro pro Bewertungseinheit nicht übersteigen.“ Anlage II (`LKT40019826`): „Für die Herstellung eines Kanalanschlusses beträgt die Bewertungseinheit jedenfalls 1 (Grundeinheit)“, Wohnraum je Quadratmeter Nutzfläche 0,01.
  § 21 Abs 1: Aufschließungsbeitrag „einheitliche Sätze in der Höhe von mindestens 0,70 Euro, höchstens jedoch von 1,40 Euro je Quadratmeter des Grundstücks“ (Aufschließungsbeitrag, siehe `GemeindeAbg.Aufschliessung`).
  § 25 Abs 2: „Werden die Kanalgebühren nach Bereitstellungsgebühr und Benützungsgebühr geteilt ausgeschrieben, hat das Gebührenaufkommen aus der Benützungsgebühr zumindest 50 v.H. des Aufkommens an Kanalgebühren für die gesamte Kanalisationsanlage zu betragen.“ § 24 Abs 1 (`LKT40000131`): „Die Ermächtigung zur Ausschreibung von Kanalgebühren ergibt sich auf Grund der gemäß § 7 Abs. 5 des Finanz-Verfassungsgesetzes 1948 erteilten bundesgesetzlichen Ermächtigung.“
* **Niederösterreich, §§ 3, 5, 5a (`LNO40010235`, `LNO40010238`, `LNO40010239`):** „Die Berechnungsfläche wird in der Weise ermittelt, daß die Hälfte der bebauten Fläche mit der um 1 erhöhten Zahl der an die Kanalanlage angeschlossenen Geschoße multipliziert und das Produkt um 15 v.H. der unbebauten Fläche vermehrt wird.“
  „[Der Einheitssatz] darf 5 v.H. jenes Betrages nicht übersteigen, der unter Zugrundelegung der im Zeitpunkt des Gemeinderatsbeschlusses für die gesamte Kanalanlage einschließlich der Nebenanlagen erforderlichen Baukosten auf den laufenden Meter der Kanalanlage durchschnittlich entfällt.“ Unbebaute Fläche nach § 1a „höchstens jedoch bis zu einem Gesamtausmaß von 500 m 2“.
  § 5 Abs 2 und § 5a Abs 2: „Die Kanalbenützungsgebühr errechnet sich aus dem Produkt der Berechnungsfläche und dem Einheitssatz zuzüglich eines schmutzfrachtbezogenen Gebührenanteiles.“ „Der Einheitssatz darf den auf einen Quadratmeter der Berechnungsfläche aller angeschlossenen Geschoßflächen entfallenden doppelten Jahresaufwand von dem der voraussichtliche Ertrag des schmutzfrachtbezogenen Gebührenanteiles abzuziehen ist, nicht übersteigen.“
* **Oberösterreich, § 1 Abs 2 und 3 (`LOO12000393`):** „Die Interessentenbeiträge sind auf die einzelnen leistungspflichtigen Grundstückseigentümer oder Anrainer jeweils nach einem einheitlichen objektiven Teilungsschlüssel aufzuteilen.“ „An Interessentenbeiträgen darf jeweils nicht mehr erhoben werden, als den von der Gemeinde geleisteten oder voranschlagsmäßig zu leistenden Aufwendungen entspricht. Die Höhe der Interessentenbeiträge darf ferner nicht in einem wirtschaftlich ungerechtfertigten Mißverhältnis zum Wert der die Beitragspflicht begründenden Liegenschaft und überdies zu dem für die Liegenschaft aus der Anlage oder Einrichtung entstehenden Nutzen stehen.“
* **Salzburg, IBG 2015 § 3 und BenützungsgebührenG § 2 (`LSB40017578`, `LSB12013050`):** „An Interessentenbeiträgen darf nicht mehr eingehoben werden, als die Aufwendungen der Gemeinde für die Errichtung der gesamten Anlage betragen.“ Teilungsschlüssel „nach einem einheitlichen objektiven Teilungsschlüssel“, genannt werden „die Inanspruchnahme der Anlage, die nutzbare Fläche oder die Grundstücksfläche“.
  „Das höchstzulässige Ausmaß der Gebühren ergibt sich aus der bundesgesetzlichen Ermächtigung, wonach einerseits die Kosten für die Erhaltung und den Betrieb der jeweiligen Anlage und andererseits die Kosten für die Verzinsung und Tilgung der Errichtungskosten unter Berücksichtigung einer nach der Art der Anlage entsprechenden Lebensdauer die Grundlage bilden.“ (Der Faktor 2 steht nicht im Landesgesetz, sondern im FAG.)
* **Steiermark, § 4 Abs 1 und 2, § 6 Abs 2 (`LST40013436`, `LST40009936`):** „Die Höhe des Kanalisationsbeitrages bestimmt sich aus dem Produkt von Einheitssatz und der Bruttogeschoßflächen (in Quadratmetern) eines Gebäudes.“ Hofflächen höchstens die Hälfte, unbebaute Flächen mit künstlicher Entwässerung höchstens ein Zehntel des Einheitssatzes.
  „Der Einheitssatz ist vom Gemeinderat in der Kanalabgabenordnung (§ 7) nach den durchschnittlichen ortsüblichen Baukosten je Meter der Kanalanlage, höchstens bis zu 7,5 v. H. dieser Baukosten für den Meter festzusetzen.“ § 6 Abs 2: Der mutmaßliche Jahresertrag der Kanalbenützungsgebühren „darf das doppelte Jahreserfordernis“ nicht übersteigen.
* **Vorarlberg, §§ 12, 13, 14, 22 (`LVB40006964`, `LVB40045536`, `LVB40044076`, `LVB40028090`):** Beitragssatz „darf 8 v.H. und, wenn eine gemeinsame Abwasserreinigungsanlage besteht, in die ungeklärte häusliche Schmutzwässer eingeleitet werden können, 12 v.H. jenes Betrages nicht überschreiten, der den Durchschnittskosten für die Herstellung eines Laufmeters Rohrkanal für die Abwasserbeseitigungsanlage im Durchmesser von 400 mm in einer Tiefe von 3 m entspricht“.
  § 14 Abs 2 und 3: Bewertungseinheit aus „29 v.H. der Geschoßfläche von Gebäuden […], 20 v.H. der bebauten Fläche, 10 v.H. der angeschlossenen befestigten Fläche“; „Die Bewertungseinheit beträgt 10 v.H. der so ermittelten Fläche.“ § 13 Abs 2: Erschließungsbeitrag, die Bewertungseinheit „darf 5 v.H. der in den Einzugsbereich fallenden Grundstücksfläche (m²) nicht übersteigen“.
  § 22 Abs 1: „Der Gebührensatz ist so festzusetzen, dass das im Rechnungsjahr zu erwartende Aufkommen an Gebühren das doppelte Jahreserfordernis“ nicht übersteigt (für die dort genannten Aufwendungen).
* **Wien, Kanaleinmündungsgebühr § 8 (`LWI40018005`):** „Die Kanaleinmündungsgebühr setzt sich aus der Frontgebühr und der Flächengebühr zusammen und schließt die Umsatzsteuer […] ein.“ „Die Frontgebühr ist das halbe Produkt aus der Frontlänge und dem Einheitssatz.“ „Die Flächengebühr ist das halbe Produkt aus den bebauten Flächen, dem Bebauungsfaktor und dem Einheitssatz“.
  „Der Einheitssatz beträgt ein Drittel der durchschnittlichen Herstellungskosten für den laufenden Meter eines Mischwasserkanals, vervielfacht mit 1,10; er wird vom Stadtsenat durch Verordnung festgesetzt.“ Der Bebauungsfaktor steht in § 8 Abs 6 nach Bauklasse und Bauweise (0,05 bis 0,25 und mehr). Abwassergebühr § 10 Abs 1 (`LWI40002746`): „Der mutmaßliche Jahresertrag dieser Gebühren darf jeweils das doppelte Jahreserfordernis […] nicht übersteigen.“ § 11 Abs 2 (`LWI40011283`): Die Abwassergebühr „ist nach der Menge des abgegebenen Abwassers zu bemessen und mit einem Betrag je Kubikmeter festzusetzen“.

## Rechtsprechung

* VwGH 24. 1. 2022, Ra 2021/13/0022 (NÖ Kanalgesetz 1977 § 3 Abs 2), Rechtssatz: »es - bei Vorliegen eines einheitlichen Gebäudes - für die Berechnung der Kanaleinmündungsabgabe nach § 3 NÖ KanalG 1977 ohne Bedeutung ist, ob die Fläche des jeweiligen Geschoßes nur einen Teil der verbauten Fläche des Gebäudes ausmacht«; zur Geschoßzahl heißt es in demselben Erkenntnis, den Bestimmungen komme »ein vereinfachender, einer Pauschalierung mit all ihren Vorteilen, aber auch Nachteilen für den Abgabepflichtigen entsprechender Charakter« zu. Das stimmt mit dem Modell überein: Die Berechnungsfläche der **Einmündungsabgabe** (§ 3 Abs 2) hängt nur von der bebauten Fläche, der Geschoßzahl und der unbebauten Fläche ab (`noe_pauschal`). Die **Benützungsgebühr** rechnet dagegen mit der Summe der angeschlossenen Geschoßflächen (§ 5 Abs 3, Feld `geschossflaeche`, `noeGebuehr`).
* VwGH 15. 4. 2025, Ra 2021/13/0021 (NÖ Kanalgesetz 1977 §§ 1a, 3, 5), Rechtssatz: Das Gesetz sieht für die Kanalbenützungsgebühr und die Kanaleinmündungsabgabe »zwei unterschiedliche Berechnungsmethoden« vor; der Begriff der „bebauten Fläche“ stimmt nicht mit dem der „Geschoßfläche“ überein (das Modell trennt beide: `noeBerechnungsflaeche` für die Einmündungsabgabe, `Objekt.geschossflaeche` für die Gebühr). VwGH 28. 3. 2025, Ra 2024/13/0013: »einheitliches Gebäude«, wenn die Teile durch gemeinsame Wände mit Öffnungen verbunden sind (Stammrechtssatz 2011/17/0284).
* VwGH 30. 9. 2025, Ra 2024/13/0098 (Stmk Kanalabgabengesetz 1955 §§ 2, 4): Rechtssatz: Der Verweis des § 4 Abs 6 auf das Steiermärkische Baugesetz betrifft nach dem Wortlaut die baurechtlichen Bestimmungen dieses Paragrafen, diese sind aber in gleicher Weise zur Auslegung des § 2 heranzuziehen; nicht weiter gelesen.
* Die Rechtssätze nennen keine Zahlen zu Beitrags- oder Gebührensätzen; die Entscheidungstexte zweier Beschlüsse nennen aber Zahlen zur Kanaleinmündungsabgabe: VwGH 28. 3. 2025, Ra 2024/13/0013 (Regenwasserkanal, 8.141,20 Euro zuzüglich Umsatzsteuer bei Berechnungsfläche 785,83 m² und Einheitssatz 10,36 Euro; Revision zurückgewiesen) und VwGH 15. 4. 2025, Ra 2021/13/0021 (Wiederaufnahme; Berechnungsfläche 7.723,33 m², 196.079,91 Euro; Revision zurückgewiesen). **Praxisfall-Kandidat, nicht angelegt** (Paketdatei, `offen`): Der Streit geht um das „einheitliche Gebäude“ und die Geschoßzahl, die Berechnung im Einzelnen (Regenwasserkanal, Teile der Fläche) ist nicht Teil des Modells.

**Höhe der Benützungsgebühren über dem einfachen Jahreserfordernis** (Entscheidungstexte am 23. Dezember 2026 auf der RIS-Webseite gelesen; G229/02 ua siehe Spannungen):
* VfGH 10. 10. 2001, B260/01, zu Kanalbenützungsgebühren nach dem NÖ Kanalgesetz und § 15 Abs 3 Z 5 FAG 1997 (dieselbe Grenze wie heute), ECLI:AT:VFGH:2001:B260.2001: »Die Ermächtigung muß so verstanden werden, daß ihre Ausschöpfung nur aus Gründen in Betracht kommt, die mit der betreffenden Einrichtung in einem inneren Zusammenhang stehen.« Im Fall lag der Ertrag nach dem unwidersprochenen Vorbringen der Marktgemeinde 17,5 % über dem Jahreserfordernis, der Zuschlag überwiegend für Folgekosten des Kanalbaus gewidmet; die Beschwerde wurde abgewiesen.
* VfGH 7. 12. 2023, V76/2023 ua, zu Kanal- und Wassergebührenordnungen einer oberösterreichischen Gemeinde, ECLI:AT:VFGH:2023:V76.2023: »Ob ein solcher Zusammenhang besteht, ist im Einzelfall nach dem Gesamtbild der Verhältnisse und unter Berücksichtigung eines längeren Zeitraumes zu beurteilen«. Gemeinde und Landesregierung brachten vor, die Gebühren seien mehr als kostendeckend, blieben aber unter dem Doppelten; der VfGH fand den Kostendeckungsgrad zunächst nicht gänzlich nachvollziehbar und hielt für entscheidend, dass die Verordnungsakten nicht erkennen ließen, wofür die Überschüsse verwendet werden. Ein erst im Verfahren genanntes Lenkungsziel half nicht. Die angefochtenen Bestimmungen erwiesen sich »auch deshalb als gesetzwidrig.« (daneben wegen der Unsachlichkeit der Mindestgebühr und der unterschiedlichen Gebührenhöhe für Eigentums- und Mietwohnungen).
* VfGH 2. 3. 2005, G76/02 ua, V22/02 ua, ECLI:AT:VFGH:2005:G76.2002, hob § 11 Abs 1 des Burgenländischen Kanalabgabegesetzes in der damaligen Fassung auf (LGBl. Nr. 41/1984 idF LGBl. Nr. 37/1990): Ein Landesgesetz darf die Ermächtigung des FAG nicht auf das einfache Jahreserfordernis (zuzüglich einer Erneuerungsrücklage) einschränken. Zugleich wiederholt er B260/01: Über dem einfachen Jahreserfordernis ermächtigt das FAG nur dann, »wenn dafür Gründe maßgeblich sind, die mit der betreffenden Einrichtung oder Anlage in einem inneren Zusammenhang stehen«.

## Spannungen

### Unter dem doppelten Jahreserfordernis ist eine Gebühr nicht schon deshalb gedeckt
**Art:** Einschränkung

**Wortlaut:** § 17 Abs 3 Z 4 FAG 2024 (NOR40258545): „bis zu einem Ausmaß, bei dem der mutmaßliche Jahresertrag der Gebühren das doppelte Jahreserfordernis für die Erhaltung und den Betrieb der Einrichtung oder Anlage sowie für die Verzinsung und Tilgung der Errichtungskosten unter Berücksichtigung einer der Art der Einrichtung oder Anlage entsprechenden Lebensdauer nicht übersteigt.“

**Rechtsprechung:** VfGH 10. 10. 2001, B260/01, ECLI:AT:VFGH:2001:B260.2001: »nur aus Gründen in Betracht kommt, die mit der betreffenden Einrichtung in einem inneren Zusammenhang stehen.«

**Modell:** `gebuehrPruefen` rechnet nur die Zahlengrenze (Ergebnis ‚bis zum Doppelten‘, nicht ‚zulässig‘), `fagHoehe` folgt der Rechtsprechung; `bis_zum_doppelten_reicht_nicht` zeigt den Unterschied.

### Landesschranken, die enger sein können als die bundesgesetzliche Ermächtigung
**Art:** Höchstgericht

**Wortlaut:** § 11 Abs 2 Burgenländisches Kanalabgabegesetz (LBG40015022): Zu den Errichtungskosten zählen nicht „der Gemeinde für die Errichtung oder Änderung der Kanalisationsanlage gewährten Zuschüsse, die nicht zurückzuzahlen sind“ und der durch Kanalisationsbeiträge gedeckte Teil. § 22 Abs 2 Vorarlberger Kanalisationsgesetz (LVB40028090) nimmt ebenso Zuschüsse und den durch Kanalisationsbeiträge gedeckten Teil aus.

**Rechtsprechung:** VfGH 10. 10. 2002, G229/02 ua, V55/02 ua, ECLI:AT:VFGH:2002:G229.2002, zum FAG 1997: »Zwar ist nach der Rechtsprechung des Verfassungsgerichtshofes eine landesgesetzliche Ermächtigung zur Einhebung von Benützungsgebühren zusätzlich zur bundesgesetzlichen Ermächtigung zulässig, jedoch darf sie die bundesgesetzliche Ermächtigung nur konkretisieren und nicht einschränken« (Wortlaut des Prüfungsbeschlusses, den das Erkenntnis bestätigt). Aufgehoben wurden steirische Schranken auf das einfache Jahreserfordernis; davon unterscheidet der VfGH den Fall, »in dem das Landesgesetz selbst nur einen Teil dieses Freiraums näher determiniert, ihn aber im übrigen unberührt läßt«.

**Modell:** Ob das Jahreserfordernis des FAG solche Zuschüsse und Beitragsteile mitrechnet, ist nicht gelesen; wenn ja, wären die Schranken in Burgenland und Vorarlberg insoweit enger. Ob sie dann halten, ist offen; zu ihnen wurde keine Entscheidung gelesen. `gebuehrPruefen` rechnet in beiden Ländern mit dem Eingabewert `erfordernis`, ohne selbst abzuziehen.

## Befunde

* **Tirol: kein Landesgesetz über Kanalanschlussbeiträge oder Kanalgebühren gefunden.** Das Tiroler Kanalisationsgesetz 2000 (Gesetzesnummer 20000068, 20 Bestimmungen, gelesen am 7. 12. 2026) enthält nach Volltextsuche nach „Abgabe“, „Gebühr“ und „Beitrag“ keine Abgabenregelung. Das heißt: **nicht gefunden, nicht „gibt es nicht“**; die Gemeinden können sich auf die Ermächtigung im FAG 2024 stützen, ihre Verordnungen sind nicht gelesen (`Beitrag.keinLandesgesetzGefunden`).
* **Oberösterreich und Salzburg: kein fester Rechenweg für den einzelnen Beitrag.** Beide Gesetze verlangen einen „einheitlichen objektiven Teilungsschlüssel“ und decken nur die Gesamtsumme mit den Kosten (`Beitrag.schluesselOffen`, `summe_deckel_bgld_ooe_sbg`). Für Oberösterreich ist im gelesenen Landesrecht kein Gesetz über die laufende Kanalbenützungsgebühr gefunden (das Oö. Abwasserentsorgungsgesetz 2001 regelt keine Gebühr), die Gebühr beruht dort unmittelbar auf dem FAG.
* **Faktor 2 stammt aus dem FAG, nicht aus jedem Landesgesetz.** Ausdrücklich nennen das doppelte Jahreserfordernis Burgenland, Niederösterreich (je Quadratmeter), Steiermark und Vorarlberg; Wien nennt es ebenfalls, die Landesermächtigung ist aber nur anwendbar, wenn die bundesgesetzliche entfällt oder eingeschränkt wird (§ 10 Abs 2 Kanalräumungs- und Kanalgebührengesetz; Quelle `ausdruecklichNachrangig`, der Faktor 2 gilt dort über § 17 Abs 3 Z 4 FAG 2024). Salzburg und Kärnten verweisen auf die bundesgesetzliche Ermächtigung, ohne den Faktor zu nennen (`gebuehrRegel`, Quelle `verweisFag`; die Zahl 2 ist dort Lesart nach § 17 Abs 3 Z 4 FAG 2024).
* **Kärnten, Burgenland, Vorarlberg: Beitragssatz mit Höchstgrenze nach Kosten; Kärnten mit festem Eurobetrag** (3.500 Euro je Bewertungseinheit, `ktn_deckel`). Kärnten verlangt bei geteilter Gebühr mindestens 50 vH Benützungsgebühr (`ktn_benuetzungsanteil`).
* **Wien: Die Kanaleinmündungsgebühr schließt die Umsatzsteuer ein; der Einheitssatz nach § 8 Abs 4 (11/30 der Meterkosten, `wienEinheitssatzAbs4`) gilt nach § 8 Abs 10 nicht, solange eine bundesgesetzliche Ermächtigung besteht.** Dann setzt der Gemeinderat den Einheitssatz durch Verordnung fest und kann eine Wertsicherung (Baupreisindex) vorsehen; eine Grenze nennt der Wortlaut nicht (`satzgrenze .wien = keine`, `wien_einheitssatz`). Die Verordnung mit dem Einheitssatz wurde im RIS nicht gefunden (nicht modelliert). Die Wiener Abwassergebühr je Kubikmeter steht in keiner gefundenen Verordnung; gelesen ist nur der Rahmen (doppeltes Jahreserfordernis).

**Annahmen:** (1) Beträge in Cent, Flächen in ganzen m², Rundung abgerundet (der Wortlaut regelt keine Rundung). (2) `Objekt` ist ein Eingabesatz: jedes Land liest nur die Felder, die sein Wortlaut verwendet (`bebaut`, `geschosse`, `unbebaut`, `wohnNutz`, `brutto`, `befestigt`, `front`, `bebauungsfaktor` in Hundertsteln, `geschossflaeche`). Es werden nur die Hauptfälle (Wohnnutzfläche, Geschoßfläche) abgebildet. (3) Kärnten: Die Bewertungseinheiten sind mindestens 1 (Grundeinheit, Lesart: „anzurechnen“ als Untergrenze); bei Wohnraum 0,01 je m² (10 Tausendstel). (4) Burgenland: Die Berechnungsfläche eines Wohnhauses ist die Hälfte der bebauten Fläche und die Wohnnutzfläche mit Faktor 1; weitere Bewertungsfaktoren (Betriebe, Heime) sind nicht modelliert. (5) Vorarlberg: `brutto` ist die Geschoßfläche nach § 14 Abs 2 lit a. (6) Die Höchstgrenzen rechnen mit den Kosten der gesamten Anlage, ohne die Zuschüsse abzuziehen (Burgenland § 2 Abs 2 und Steiermark § 4 Abs 2 verlangen den Abzug; der Abzug ist Sache des Eingabewertes `errichtung`). (7) `gebuehrPruefen` prüft nur die Zahlengrenze (`.bisZumDoppelten`), kein Urteil, ob die Gebühr zulässig ist. Über dem einfachen Jahreserfordernis braucht es zusätzlich Gründe mit innerem Zusammenhang (VfGH B260/01, V76/2023 ua); das entscheidet `fagHoehe` mit einer Wertung. Dass dies auch dort gilt, wo ein Landesgesetz selbst das Doppelte nennt, ist außer für Niederösterreich (B260/01) eine Anwendung; zu den geltenden Regeln der übrigen Länder wurde keine Entscheidung gelesen (G76/02 ua betraf die frühere, engere Fassung im Burgenland). (8) Engere Landesschranken als § 17 Abs 3 Z 4 FAG 2024 (siehe Spannungen): Burgenland und Vorarlberg nehmen Zuschüsse und Beitragsteile aus den Errichtungskosten aus; Niederösterreich (je Quadratmeter, B260/01: entspricht dem FAG), Steiermark und Wien nennen im gelesenen Wortlaut keine solche Ausnahme und keine niedrigere Zahl; Salzburg und Kärnten verweisen auf das FAG (Kärnten dazu mindestens 50 vH Benützungsgebühr, eine Vorgabe zur Zusammensetzung). (9) Zeit: `fagHoehe` gilt für das FAG 2024 (seit 1. Jänner 2024) und wortgleiche Vorgänger, soweit gelesen (FAG 1993 und 1997 nach B260/01, FAG 2017 nach V76/2023 ua), nicht für die Zeit bis zum FAG 1989. Die Aufteilung der Gebühr auf die Benützer (Gleichheitssatz) wird nicht geprüft.

## Nicht modelliert

* Erschließungs- und Aufschließungsbeiträge für unbebaute Grundstücke (Burgenland § 4, Kärnten §§ 19 bis 22, Vorarlberg § 13: siehe `GemeindeAbg.Aufschliessung`), Ergänzungs-, Nachtrags- und Sonderbeiträge, vorläufige Beiträge, Vorauszahlungen (Oberösterreich bis 80 vH).
* Niederösterreich, Benützungsgebühr: die Geschoßfläche ist Eingabe (Kellergeschoße, nicht angeschlossene Gebäudeteile und der schmutzfrachtbezogene Anteil nach § 5 Abs 3 und 4 sind nicht gerechnet). Wien: Wertsicherung des Einheitssatzes (§ 8 Abs 10), Bauklassen- und Bauweisenregeln für den Bebauungsfaktor (§ 8 Abs 7 bis 9).
* Vorarlberg, § 14 Abs 4 bis 6: Mindestfläche (höchstens das Doppelte, nicht mehr als 130 m²), Entfall der Teileinheiten bei reiner Niederschlags- oder reiner Schmutzwassereinleitung, Minderung bei geringem Schmutzwasseranfall; das Modell rechnet immer alle drei Teileinheiten.
* Die Verordnungen der Gemeinden, Abgabenschuldner, Fälligkeit, Härtefälle (Niederösterreich § 5b: Minderung bis 80 vH), Wasserverbrauchsmessung, Mindestgebühren (Vorarlberg § 20 Abs 7), Fäkalienabfuhr (Niederösterreich § 8).
* Zusammenhang mit den Bauordnungen: Die Anschlusspflicht regeln `WrBO`, `NOeBO`, `OoeBauO`, `TBO`, `SbgBauPolG`, `StmkBauG`, `VbgBauG` und `BgldBauG` nur im Baurecht, nicht hier; hier steht allein die Abgabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kanalanschlussbeiträge und Kanalgebühren der Gemeinden nach den Landesgesetzen von Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg, Steiermark, Vorarlberg und Wien (Höchstsatz je Bemessungseinheit oder Einheitssatz, Deckel der Summe, doppeltes Jahreserfordernis der Gebühr nach § 17 Abs 3 Z 4 FAG 2024, Gemeinde-Sätze als Eingaben; NÖ Benützungsgebühr aus der Geschoßfläche, Wiener Einheitssatz nur nachrangig zur bundesgesetzlichen Ermächtigung ohne Grenze im Modell); Tirol: kein Landesgesetz mit Abgabenregelung gefunden; VwGH Ra 2021/13/0022, Ra 2021/13/0021, Ra 2024/13/0013, Ra 2024/13/0098 | `bgld_grenze`, `ktn_deckel`, `noe_grenze`, `noe_unbebaut_deckel`, `stmk_grenze`, `vbg_grenze`, `vbg_gemeinsame_ara_hoeher`, `wien_einheitssatz`, `schluessel_offen_und_nicht_gefunden`, `summe_deckel_bgld_ooe_sbg`, `noe_pauschal`, `noe_beitrag_monoton`, `gebuehr_doppeltes_erfordernis`, `gebuehr_keine_regel_oo_tirol`, `ktn_benuetzungsanteil`, `noe_gebuehr_grenze`, `noe_einheitssatz_monoton`, `sechs_laender_zulaessig`, `bis_zum_doppelten_reicht_nicht`, `fagHoehe_offen_gdw`, `gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe`

namespace AustrianLawLean.GemeindeAbg.Kanal

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Angaben zu einer anzuschließenden Liegenschaft (Flächen in m², Frontlänge in m). Jedes Land liest nur die Felder, die sein Wortlaut verwendet. -/
structure Objekt where
  /-- Bebaute Fläche in m². -/
  bebaut : Nat
  /-- Zahl der an die Kanalanlage angeschlossenen Geschoße (Niederösterreich, Einmündungsabgabe § 3 Abs 2). -/
  geschosse : Nat
  /-- Unbebaute Fläche in m² (Niederösterreich: nur bis 500 m² gezählt). -/
  unbebaut : Nat
  /-- Wohnnutzfläche in m² (Burgenland Faktor 1, Kärnten 0,01 Bewertungseinheiten je m²). -/
  wohnNutz : Nat
  /-- Bruttogeschoßfläche (Steiermark) beziehungsweise Geschoßfläche (Vorarlberg) in m². -/
  brutto : Nat
  /-- Angeschlossene befestigte Fläche in m² (Vorarlberg). -/
  befestigt : Nat
  /-- Frontlänge in m (Wien, Summe der Baulinien). -/
  front : Nat
  /-- Bebauungsfaktor in Hundertsteln (Wien, § 8 Abs 6: 5 bis 25 und mehr). -/
  bebauungsfaktor : Nat
  /-- Summe aller an die Kanalanlage angeschlossenen Geschoßflächen in m² (Niederösterreich, Benützungsgebühr § 5 Abs 3; angeschlossene Kellergeschoße zählen nur bei gewerblicher Nutzung, nicht angeschlossene Gebäudeteile nie). -/
  geschossflaeche : Nat
  deriving DecidableEq, Repr

/-- Kosten- und Mengenangaben der Gemeinde für die Grenze des Satzes. -/
structure Kosten where
  /-- Abgerechnete oder erforderliche Errichtungskosten der gesamten Anlage in Cent (nach Abzug nicht rückzahlbarer Zuschüsse, wo das Gesetz es verlangt). -/
  errichtung : Nat
  /-- Gesamtlänge des Kanalnetzes in m (Niederösterreich, Steiermark). -/
  laenge : Nat
  /-- Summe aller Berechnungsflächen der Gemeinde in m² (Burgenland). -/
  summeFlaeche : Nat
  /-- Durchschnittskosten je Laufmeter in Cent (Vorarlberg: Rohrkanal DN 400 in 3 m Tiefe; Wien: Mischwasserkanal). -/
  lfmKosten : Nat
  deriving DecidableEq, Repr

/-- Der Beitrag nach dem Landesgesetz. -/
inductive Beitrag where
  /-- Beitrag in Cent. -/
  | betrag (cent : Nat)
  /-- Der Satz der Gemeinde liegt über der Grenze des Landesgesetzes. -/
  | satzUnzulaessig
  /-- Das Landesgesetz verlangt nur einen „einheitlichen objektiven Teilungsschlüssel“ und gibt keinen Rechenweg vor (Oberösterreich, Salzburg). -/
  | schluesselOffen
  /-- Kein Landesgesetz gefunden (Tirol): **nicht gefunden, nicht „gibt es nicht“**. -/
  | keinLandesgesetzGefunden
  deriving DecidableEq, Repr

/-- Die Grenze für den Satz je Einheit (Cent): höchstens oder keine im Wortlaut. -/
inductive Satzgrenze where
  /-- Der Satz darf den Wert nicht überschreiten. -/
  | hoechstens (cent : Nat)
  /-- Das Landesgesetz nennt keine Grenze für den Satz je Einheit (nur für die Summe). -/
  | keine
  deriving DecidableEq, Repr

/-- Wien, § 8 Abs 4 Kanalanlagen- und Einmündungsgebührengesetz: Der Einheitssatz beträgt ein Drittel der durchschnittlichen Herstellungskosten je Laufmeter Mischwasserkanal, vervielfacht mit 1,10 (in Cent, abgerundet). **Nach § 8 Abs 10 nicht anzuwenden, solange eine bundesgesetzliche Ermächtigung besteht** (FAG 2024); dann setzt der Gemeinderat den Einheitssatz durch Verordnung fest, `satzgrenze .wien` ist deshalb `keine`. -/
def wienEinheitssatzAbs4 (k : Kosten) : Nat := k.lfmKosten * 11 / 30

/-- Die Grenze des Satzes je Einheit aus den Kosten; `gemeinsameARA`: Vorarlberg, gemeinsame Abwasserreinigungsanlage mit Einleitung ungeklärter Schmutzwässer (12 statt 8 vH). Nenner null: Der Wortlaut lässt die Rechnung offen, das Modell gibt `keine`. Wien: `keine` (siehe `wienEinheitssatzAbs4`). -/
def satzgrenze (l : Land) (k : Kosten) (gemeinsameARA : Bool) : Satzgrenze :=
  match l with
  | .burgenland => if k.summeFlaeche = 0 then .keine else .hoechstens (k.errichtung * 10 / (11 * k.summeFlaeche))
  | .kaernten => .hoechstens 350000
  | .niederoesterreich => if k.laenge = 0 then .keine else .hoechstens (k.errichtung * 5 / (100 * k.laenge))
  | .steiermark => if k.laenge = 0 then .keine else .hoechstens (k.errichtung * 75 / (1000 * k.laenge))
  | .vorarlberg => .hoechstens (k.lfmKosten * (if gemeinsameARA then 12 else 8) / 100)
  | .wien => .keine
  | _ => .keine

/-- Passt der Satz zur Grenze? -/
def satzPasst (g : Satzgrenze) (satz : Nat) : Bool :=
  match g with
  | .hoechstens m => decide (satz ≤ m)
  | .keine => true

/-- Der Anschlussbeitrag eines Wohnhauses oder Gebäudes für den Satz `satz` je Einheit (Cent). Die Einheiten: Burgenland m² Berechnungsfläche, Kärnten Bewertungseinheit, Niederösterreich m² Berechnungsfläche,
Steiermark m² Bruttogeschoßfläche, Vorarlberg Bewertungseinheit (m²), Wien Einheitssatz je m. Wien: einschließlich Umsatzsteuer (§ 8 Abs 1). Rundung: abgerundet, im Wortlaut nicht geregelt. -/
def beitrag (l : Land) (o : Objekt) (satz : Nat) : Beitrag :=
  match l with
  | .burgenland => .betrag ((o.bebaut + 2 * o.wohnNutz) * satz / 2)
  | .kaernten => .betrag (max 1000 (10 * o.wohnNutz) * satz / 1000)
  | .niederoesterreich => .betrag ((o.bebaut * (o.geschosse + 1) * 100 + 30 * min o.unbebaut 500) * satz / 200)
  | .oberoesterreich => .schluesselOffen
  | .salzburg => .schluesselOffen
  | .steiermark => .betrag (o.brutto * satz)
  | .tirol => .keinLandesgesetzGefunden
  | .vorarlberg => .betrag ((29 * o.brutto + 20 * o.bebaut + 10 * o.befestigt) * satz / 1000)
  | .wien => .betrag ((o.front * satz + o.bebaut * o.bebauungsfaktor * satz / 100) / 2)

/-- Der Beitrag mit Prüfung des Satzes gegen die Grenze des Landesgesetzes. -/
def beitragGeprueft (l : Land) (k : Kosten) (gemeinsameARA : Bool) (o : Objekt) (satz : Nat) : Beitrag :=
  if satzPasst (satzgrenze l k gemeinsameARA) satz then beitrag l o satz else .satzUnzulaessig

/-- Das Ergebnis einer Prüfung gegen eine Regel. -/
inductive Pruefung where
  /-- Die Regel ist eingehalten. -/
  | zulaessig
  /-- Die Regel ist verletzt. -/
  | unzulaessig
  /-- Nur für Höchstgrenzen der Gebühr beim doppelten Jahreserfordernis: Die Zahlengrenze ist eingehalten. **Kein „zulässig“:** Über dem einfachen Jahreserfordernis braucht es zusätzlich Gründe mit innerem Zusammenhang (`fagHoehe`). -/
  | bisZumDoppelten
  /-- Im gelesenen Wortlaut steht keine solche Regel (für das Land oder die Art). -/
  | keineRegelGelesen
  deriving DecidableEq, Repr

/-- Länder, deren Gesetz die Summe der Beiträge ausdrücklich mit den Kosten der Anlage deckelt: Burgenland (§ 2 Abs 1), Oberösterreich (§ 1 Abs 3), Salzburg (§ 3 Abs 1). -/
def summeGedeckelt (l : Land) : Bool :=
  match l with
  | .burgenland | .oberoesterreich | .salzburg => true
  | _ => false

/-- Prüfung der Summe aller erhobenen Beiträge gegen die Kosten der Anlage (Cent). -/
def summePruefen (l : Land) (kosten summe : Nat) : Pruefung :=
  if summeGedeckelt l then (if summe ≤ kosten then .zulaessig else .unzulaessig) else .keineRegelGelesen

/-- Woher stammt die Grenze der Gebühr? -/
inductive Quelle where
  /-- Das Landesgesetz nennt das doppelte Jahreserfordernis ausdrücklich. -/
  | ausdruecklich
  /-- Das Landesgesetz verweist auf die bundesgesetzliche Ermächtigung (Faktor 2 nach § 17 Abs 3 Z 4 FAG 2024, Lesart). -/
  | verweisFag
  /-- Das Landesgesetz nennt den Faktor 2 ausdrücklich, die Landesermächtigung ist aber nur anwendbar, wenn die bundesgesetzliche entfällt oder eingeschränkt wird (Wien); solange sie besteht, gilt der Faktor 2 nach § 17 Abs 3 Z 4 FAG 2024. -/
  | ausdruecklichNachrangig
  deriving DecidableEq, Repr

/-- Regel der Gebühr: Vielfaches des Jahreserfordernisses, Quelle und Mindestanteil der Benützungsgebühr in vH. -/
structure GebuehrRegel where
  /-- Höchstens so viel Mal das Jahreserfordernis. -/
  faktor : Nat
  /-- Woher die Regel stammt. -/
  quelle : Quelle
  /-- Mindestanteil der Benützungsgebühr am Gebührenaufkommen bei geteilter Gebühr in vH (0: keine Regel). -/
  benuetzungMindest : Nat
  deriving DecidableEq, Repr

/-- Die Regel der Gebühr je Land; `none`: kein Landesgesetz gefunden (Oberösterreich, Tirol). Niederösterreich: das Doppelte je Quadratmeter Berechnungsfläche (`noeEinheitssatzGrenze`). -/
def gebuehrRegel (l : Land) : Option GebuehrRegel :=
  match l with
  | .burgenland => some ⟨2, .ausdruecklich, 0⟩
  | .kaernten => some ⟨2, .verweisFag, 50⟩
  | .niederoesterreich => some ⟨2, .ausdruecklich, 0⟩
  | .salzburg => some ⟨2, .verweisFag, 0⟩
  | .steiermark => some ⟨2, .ausdruecklich, 0⟩
  | .vorarlberg => some ⟨2, .ausdruecklich, 0⟩
  | .wien => some ⟨2, .ausdruecklichNachrangig, 0⟩
  | _ => none

/-- Prüfung des Gebührenaufkommens gegen das Jahreserfordernis (Cent). Nur die Zahlengrenze: `.bisZumDoppelten` heißt „nicht über dem Doppelten“, den inneren Zusammenhang prüft `fagHoehe`. -/
def gebuehrPruefen (l : Land) (erfordernis aufkommen : Nat) : Pruefung :=
  match gebuehrRegel l with
  | none => .keineRegelGelesen
  | some r => if aufkommen ≤ r.faktor * erfordernis then .bisZumDoppelten else .unzulaessig

/-- Höhe des Jahresertrags der Benützungsgebühren nach § 17 Abs 3 Z 4 FAG 2024 in der Auslegung des VfGH (B260/01, V76/2023 ua), Beträge in Cent: bis zum einfachen Jahreserfordernis gedeckt (`.ja`), über dem Doppelten nicht (`.nein`), dazwischen entscheidet die Wertung `zusammenhang`, ob die Gründe für den Überschuss mit der Einrichtung in einem inneren Zusammenhang stehen (Folgekosten, Lenkungsziele, Rücklagen und anderes; Gesamtbild über einen längeren Zeitraum). Als **Folgerung** aus V76/2023 ua liest das Modell `zusammenhang = .ja` nur so, dass der Verwendungszweck aus den Verordnungsakten erkennbar ist (dort war das von entscheidender Bedeutung; in B260/01 genügte das unwidersprochen gebliebene Vorbringen der Gemeinde im Verfahren). `.nein` über dem Doppelten gilt für die bundesgesetzliche Ermächtigung; eine weitergehende landesgesetzliche ist nicht berücksichtigt. Geprüft wird nur die Höhe des Gesamtertrags, nicht die Aufteilung auf die Benützer. **Zeit:** für § 17 Abs 3 Z 4 FAG 2024 (in Kraft seit 1. Jänner 2024, § 32 Abs 1); wortgleich ist nach B260/01 die Ermächtigung in FAG 1993 und FAG 1997, angewandt auf § 17 Abs 3 Z 4 FAG 2017 in V76/2023 ua. Die übrigen Finanzausgleichsgesetze sind nicht gelesen. Für die Zeit bis einschließlich FAG 1989 (ohne ausdrückliche Grenze; nach B260/01 nur bis zum einfachen Jahreserfordernis) antwortet die Funktion nicht. -/
def fagHoehe (erfordernis aufkommen : Nat) (zusammenhang : Grundlagen.Wertung.Wertung := .offen) : Grundlagen.Wertung.Wertung :=
  if aufkommen ≤ erfordernis then .ja
  else if aufkommen ≤ 2 * erfordernis then zusammenhang
  else .nein

/-- Gedeckt ist die Höhe genau dann, wenn der Ertrag das Erfordernis nicht übersteigt oder höchstens das Doppelte erreicht und der innere Zusammenhang feststeht. -/
theorem fagHoehe_ja_gdw (e a : Nat) (z : Grundlagen.Wertung.Wertung) :
    fagHoehe e a z = .ja ↔ a ≤ e ∨ (a ≤ 2 * e ∧ z = .ja) := by
  unfold fagHoehe
  split
  · simp [*]
  · split <;> simp [*]

example : fagHoehe 1000000 1175000 .ja = .ja := (fagHoehe_ja_gdw _ _ _).2 (Or.inr (by decide))

/-- Grenzwerte: genau das Erfordernis ist gedeckt (auch ohne Zusammenhang), ein Cent mehr hängt an der Wertung; beim Erfordernis null ist jeder Ertrag nicht gedeckt. -/
example : fagHoehe 100 100 .nein = .ja ∧ fagHoehe 100 101 = .offen ∧ fagHoehe 100 101 .nein = .nein ∧ fagHoehe 100 200 = .offen ∧
    fagHoehe 100 201 .ja = .nein ∧ fagHoehe 0 0 .nein = .ja ∧ fagHoehe 0 1 .ja = .nein := by decide

/-- Nach der bundesgesetzlichen Ermächtigung nicht gedeckt ist sie genau dann, wenn der Ertrag das Doppelte übersteigt oder über dem einfachen Erfordernis liegt und der innere Zusammenhang fehlt. -/
theorem fagHoehe_nein_gdw (e a : Nat) (z : Grundlagen.Wertung.Wertung) :
    fagHoehe e a z = .nein ↔ 2 * e < a ∨ (e < a ∧ z = .nein) := by
  unfold fagHoehe
  split
  · rename_i h
    constructor
    · simp
    · rintro (h' | ⟨h', _⟩) <;> omega
  · split
    · constructor
      · intro hz; exact Or.inr ⟨by omega, hz⟩
      · rintro (h' | ⟨_, hz⟩)
        · omega
        · exact hz
    · exact ⟨fun _ => Or.inl (by omega), fun _ => rfl⟩

example : fagHoehe 1000000 2000001 .ja = .nein := (fagHoehe_nein_gdw _ _ _).2 (Or.inl (by decide))

/-- Offen bleibt genau der Bereich über dem einfachen bis zum doppelten Jahreserfordernis, solange der innere Zusammenhang offen ist. -/
theorem fagHoehe_offen_gdw (e a : Nat) (z : Grundlagen.Wertung.Wertung) :
    fagHoehe e a z = .offen ↔ e < a ∧ a ≤ 2 * e ∧ z = .offen := by
  unfold fagHoehe
  split
  · rename_i h
    constructor
    · simp
    · rintro ⟨h', _⟩; omega
  · split
    · exact ⟨fun hz => ⟨by omega, by assumption, hz⟩, fun h => h.2.2⟩
    · rename_i h
      constructor
      · simp
      · rintro ⟨_, h', _⟩; exact absurd h' h

example : fagHoehe 1000000 2000000 = .offen := (fagHoehe_offen_gdw _ _ _).2 (by decide)

/-- Monotonie in der Wertung: Eine nähere Bestimmung des Zusammenhangs kehrt ein feststehendes Ergebnis nicht um. -/
theorem fagHoehe_monoton (e a : Nat) {z z' : Grundlagen.Wertung.Wertung} (h : Grundlagen.Wertung.Wertung.Verfeinert z z') :
    Grundlagen.Wertung.Wertung.Verfeinert (fagHoehe e a z) (fagHoehe e a z') := by
  unfold fagHoehe
  split
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · split
    · exact h
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

example : Grundlagen.Wertung.Wertung.Verfeinert (fagHoehe 100 150 .offen) (fagHoehe 100 150 .nein) :=
  fagHoehe_monoton 100 150 (Grundlagen.Wertung.Wertung.offen_verfeinert _)

/-- Wo ein Landesgesetz über die Kanalgebühr gelesen ist, sagt `gebuehrPruefen` genau dann `.bisZumDoppelten`, wenn die Höhe bei **unterstelltem** innerem Zusammenhang gedeckt ist: Die Zahlengrenze setzt den Zusammenhang voraus, sie prüft ihn nicht. -/
theorem gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe (l : Land) (e a : Nat) (hl : gebuehrRegel l ≠ none) :
    gebuehrPruefen l e a = .bisZumDoppelten ↔ fagHoehe e a .ja = .ja := by
  have h2 : ∀ r, gebuehrRegel l = some r → r.faktor = 2 := by
    intro r; cases l <;> simp [gebuehrRegel] <;> intro h <;> subst h <;> rfl
  rw [fagHoehe_ja_gdw]
  unfold gebuehrPruefen
  split
  · rename_i h; exact absurd h hl
  · rename_i r h
    rw [h2 r h]
    split <;> simp <;> omega

example : gebuehrPruefen .wien 1000000 2000000 = .bisZumDoppelten ↔ fagHoehe 1000000 2000000 .ja = .ja :=
  gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe .wien _ _ (by decide)

/-- Rechtsprechung (B260/01, V76/2023 ua) gegen die bloße Zahlengrenze, die Zahlen sind ein Beispiel: Ein Ertrag von 150 % des Erfordernisses liegt unter dem Doppelten (`gebuehrPruefen` sagt `.bisZumDoppelten`), ist ohne inneren Zusammenhang aber nicht gedeckt. -/
theorem bis_zum_doppelten_reicht_nicht :
    gebuehrPruefen .niederoesterreich 1000000 1500000 = .bisZumDoppelten ∧ fagHoehe 1000000 1500000 .nein = .nein := by
  decide

/-- Kärnten: Bei geteilter Gebühr muss die Benützungsgebühr mindestens 50 vH des Aufkommens ausmachen. -/
def benuetzungsanteil (l : Land) (benuetzung gesamt : Nat) : Pruefung :=
  match gebuehrRegel l with
  | none => .keineRegelGelesen
  | some r => if r.benuetzungMindest = 0 then .keineRegelGelesen else
      if r.benuetzungMindest * gesamt ≤ 100 * benuetzung then .zulaessig else .unzulaessig

/-- Niederösterreich, § 5a Abs 2: Der größte Einheitssatz der Kanalbenützungsgebühr in Cent je m² ist der doppelte Jahresaufwand abzüglich des voraussichtlichen Ertrags des schmutzfrachtbezogenen Anteils, geteilt durch die Summe aller angeschlossenen Geschoßflächen (Berechnungsfläche nach § 5 Abs 3). Der Nenner `flaeche` ist die Geschoßfläche der ganzen Gemeinde in m². -/
def noeEinheitssatzGrenze (jahresaufwand schmutzErtrag flaeche : Nat) : Nat :=
  if flaeche = 0 then 0 else (2 * jahresaufwand - schmutzErtrag) / flaeche

/-- Niederösterreich, Berechnungsfläche der **Kanaleinmündungsabgabe** (§ 3 Abs 2) in m² (abgerundet): die Hälfte der bebauten Fläche mal die um 1 erhöhte Zahl der Geschoße, vermehrt um 15 vH der unbebauten Fläche (höchstens 500 m²). -/
def noeBerechnungsflaeche (o : Objekt) : Nat :=
  (o.bebaut * (o.geschosse + 1) * 100 + 30 * min o.unbebaut 500) / 200

/-- Die jährliche Kanalbenützungsgebühr in Niederösterreich (§ 5 Abs 2 und 3): **Summe aller angeschlossenen Geschoßflächen** mal Einheitssatz (nicht die Berechnungsfläche der Einmündungsabgabe nach § 3 Abs 2, vgl. VwGH Ra 2021/13/0021), ohne schmutzfrachtbezogenen Anteil (nicht modelliert); bei Einleitung von Schmutz- und Niederschlagswasser mit einem um 10 vH erhöhten Einheitssatz (§ 5 Abs 2, abgerundet). -/
def noeGebuehr (o : Objekt) (einheitssatz : Nat) (auchNiederschlag : Bool) : Nat :=
  o.geschossflaeche * (if auchNiederschlag then einheitssatz * 110 / 100 else einheitssatz)

/-! ## Der Rahmen der Länder: Beispiele und Grenzfälle -/

/-- Ein Beispielobjekt: 100 m² bebaut, zwei Geschoße, 400 m² unbebaut, 120 m² Wohnnutzfläche, 200 m² Bruttogeschoßfläche, 150 m² befestigt, 30 m Front, Bebauungsfaktor 0,08, 200 m² angeschlossene Geschoßfläche. -/
def haus : Objekt := ⟨100, 2, 400, 120, 200, 150, 30, 8, 200⟩

/-- Beispielkosten: 3 Millionen Euro Errichtung, 10 000 m Netz, 20 000 m² Berechnungsfläche, 500 Euro je Laufmeter. -/
def kosten : Kosten := ⟨300000000, 10000, 20000, 50000⟩

/-- Burgenland: Der Beitragssatz ist höchstens die Errichtungskosten durch die um 10 vH erhöhte Summe der Berechnungsflächen: 3 000 000 Euro durch 22 000 m² sind 136,36 Euro je m². Die Grenze selbst ist zulässig, ein Cent mehr nicht. -/
theorem bgld_grenze :
    satzgrenze .burgenland kosten false = .hoechstens 13636 ∧
    beitragGeprueft .burgenland kosten false haus 13636 = .betrag ((100 + 240) * 13636 / 2) ∧
    beitragGeprueft .burgenland kosten false haus 13637 = .satzUnzulaessig := by decide

/-- Kärnten: höchstens 3.500 Euro je Bewertungseinheit; ein Haus mit 120 m² Wohnfläche hat 1,2 Bewertungseinheiten, ein kleines Haus mit 50 m² nur die Grundeinheit 1. -/
theorem ktn_deckel :
    beitragGeprueft .kaernten kosten false haus 350000 = .betrag 420000 ∧
    beitragGeprueft .kaernten kosten false haus 350001 = .satzUnzulaessig ∧
    beitrag .kaernten { haus with wohnNutz := 50 } 350000 = .betrag 350000 := by decide

/-- Niederösterreich: Der Einheitssatz ist höchstens 5 vH der Baukosten je Meter Kanal (hier 300 Euro je Meter, also 15 Euro). Das Haus hat die Berechnungsfläche 150 m² (Hälfte der bebauten Fläche mal drei Geschoßzahl) plus 60 m² (15 vH von 400 m²). -/
theorem noe_grenze :
    satzgrenze .niederoesterreich kosten false = .hoechstens 1500 ∧
    noeBerechnungsflaeche haus = 210 ∧
    beitragGeprueft .niederoesterreich kosten false haus 1500 = .betrag (210 * 1500) ∧
    beitragGeprueft .niederoesterreich kosten false haus 1501 = .satzUnzulaessig := by decide

/-- Niederösterreich: Die unbebaute Fläche zählt nur bis 500 m² (Obergrenze). -/
theorem noe_unbebaut_deckel (o : Objekt) (h : 500 ≤ o.unbebaut) : noeBerechnungsflaeche o = noeBerechnungsflaeche { o with unbebaut := 500 } := by
  simp only [noeBerechnungsflaeche]
  have h1 : min o.unbebaut 500 = 500 := Nat.min_eq_right h
  simp [h1]

/-- Steiermark: Einheitssatz höchstens 7,5 vH der Baukosten je Meter (300 Euro, also 22,50 Euro je m² Bruttogeschoßfläche). -/
theorem stmk_grenze :
    satzgrenze .steiermark kosten false = .hoechstens 2250 ∧
    beitragGeprueft .steiermark kosten false haus 2250 = .betrag (200 * 2250) ∧
    beitragGeprueft .steiermark kosten false haus 2251 = .satzUnzulaessig := by decide

/-- Vorarlberg: 8 vH der Durchschnittskosten je Laufmeter, bei gemeinsamer Abwasserreinigungsanlage mit ungeklärter Einleitung 12 vH (hier 500 Euro je Meter, also 40 oder 60 Euro). -/
theorem vbg_grenze :
    satzgrenze .vorarlberg kosten false = .hoechstens 4000 ∧ satzgrenze .vorarlberg kosten true = .hoechstens 6000 ∧
    beitragGeprueft .vorarlberg kosten false haus 4001 = .satzUnzulaessig ∧
    beitrag .vorarlberg haus 4000 = .betrag ((29 * 200 + 20 * 100 + 10 * 150) * 4000 / 1000) := by decide

/-- Vorarlberg: Mit gemeinsamer Abwasserreinigungsanlage ist die Grenze höher (Monotonie in der Anlagenart, für alle Kosten). -/
theorem vbg_gemeinsame_ara_hoeher (k : Kosten) :
    ∃ a b, satzgrenze .vorarlberg k false = .hoechstens a ∧ satzgrenze .vorarlberg k true = .hoechstens b ∧ a ≤ b := by
  refine ⟨k.lfmKosten * 8 / 100, k.lfmKosten * 12 / 100, rfl, rfl, ?_⟩
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Wien: Der Wortlaut des § 8 Abs 4 (ein Drittel mal 1,10 der Meterkosten, hier bei 500 Euro 183,33 Euro) gilt nur ohne bundesgesetzliche Ermächtigung (§ 8 Abs 10); das Modell nennt deshalb keine Grenze für den Satz, jeder Satz der Gemeinde rechnet. Die Gebühr aus Front (30 m) und bebauter Fläche (100 m² bei Faktor 0,08) ist die Hälfte der Summe. -/
theorem wien_einheitssatz :
    wienEinheitssatzAbs4 kosten = 18333 ∧ satzgrenze .wien kosten false = .keine ∧
    beitragGeprueft .wien kosten false haus 18333 = .betrag ((30 * 18333 + 100 * 8 * 18333 / 100) / 2) ∧
    beitragGeprueft .wien kosten false haus 18332 = .betrag ((30 * 18332 + 100 * 8 * 18332 / 100) / 2) := by decide

/-- Oberösterreich und Salzburg: kein Rechenweg für den einzelnen Beitrag; Tirol: kein Landesgesetz gefunden. -/
theorem schluessel_offen_und_nicht_gefunden (k : Kosten) (a : Bool) (o : Objekt) (s : Nat) :
    beitragGeprueft .oberoesterreich k a o s = .schluesselOffen ∧ beitragGeprueft .salzburg k a o s = .schluesselOffen ∧
    beitragGeprueft .tirol k a o s = .keinLandesgesetzGefunden := by
  simp [beitragGeprueft, satzgrenze, satzPasst, beitrag]

/-- Burgenland, Oberösterreich und Salzburg deckeln die Summe aller Beiträge mit den Kosten; bei anderen Ländern ist im gelesenen Wortlaut keine solche Regel gelesen (Kärnten, Steiermark, Vorarlberg und Niederösterreich begrenzen nur den Satz je Einheit). -/
theorem summe_deckel_bgld_ooe_sbg :
    summePruefen .burgenland 100 100 = .zulaessig ∧ summePruefen .burgenland 100 101 = .unzulaessig ∧
    summePruefen .oberoesterreich 100 101 = .unzulaessig ∧ summePruefen .salzburg 100 99 = .zulaessig ∧
    summePruefen .kaernten 100 101 = .keineRegelGelesen ∧ summePruefen .steiermark 100 101 = .keineRegelGelesen := by decide

/-- Niederösterreich, VwGH Ra 2021/13/0022: Die Berechnungsfläche der Einmündungsabgabe ist pauschal; sie hängt nur von der bebauten Fläche, der Geschoßzahl und der unbebauten Fläche ab, nicht von der Fläche der einzelnen Geschoße (Definitionssatz, ausgewiesen). -/
theorem noe_pauschal (o p : Objekt) (h1 : o.bebaut = p.bebaut) (h2 : o.geschosse = p.geschosse) (h3 : o.unbebaut = p.unbebaut) :
    noeBerechnungsflaeche o = noeBerechnungsflaeche p := by
  simp only [noeBerechnungsflaeche, h1, h2, h3]

/-- Der Beitrag wächst mit der bebauten Fläche (Niederösterreich, Monotonie bei festem Satz). -/
theorem noe_beitrag_monoton (o : Objekt) (m satz : Nat) :
    (o.bebaut * (o.geschosse + 1) * 100 + 30 * min o.unbebaut 500) * satz / 200 ≤
    ((o.bebaut + m) * (o.geschosse + 1) * 100 + 30 * min o.unbebaut 500) * satz / 200 := by
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  have : o.bebaut * (o.geschosse + 1) * 100 ≤ (o.bebaut + m) * (o.geschosse + 1) * 100 :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega))
  omega

/-! ## Gebühren -/

/-- Das doppelte Jahreserfordernis als Obergrenze: Aufkommen bis genau zum Doppelten liegt innerhalb der Zahlengrenze, ein Cent mehr nicht; ob über dem einfachen Erfordernis die Gründe genügen, prüft `fagHoehe` (Burgenland, Steiermark, Vorarlberg, Niederösterreich ausdrücklich; Wien ausdrücklich, aber nachrangig zur bundesgesetzlichen Ermächtigung; Kärnten und Salzburg Verweis auf das FAG). -/
theorem gebuehr_doppeltes_erfordernis :
    gebuehrPruefen .burgenland 1000000 2000000 = .bisZumDoppelten ∧ gebuehrPruefen .burgenland 1000000 2000001 = .unzulaessig ∧
    gebuehrPruefen .steiermark 1000000 2000001 = .unzulaessig ∧ gebuehrPruefen .vorarlberg 1000000 2000000 = .bisZumDoppelten ∧
    gebuehrPruefen .wien 1000000 2000001 = .unzulaessig ∧ gebuehrPruefen .kaernten 1000000 2000000 = .bisZumDoppelten ∧
    gebuehrPruefen .salzburg 1000000 2000001 = .unzulaessig ∧ gebuehrPruefen .niederoesterreich 1000000 2000001 = .unzulaessig := by decide

/-- Oberösterreich und Tirol: kein Landesgesetz über die Kanalgebühr gefunden (nicht gefunden, nicht „gibt es nicht“). -/
theorem gebuehr_keine_regel_oo_tirol (e a : Nat) :
    gebuehrPruefen .oberoesterreich e a = .keineRegelGelesen ∧ gebuehrPruefen .tirol e a = .keineRegelGelesen := ⟨rfl, rfl⟩

/-- Kärnten: Bei geteilter Gebühr mindestens 50 vH Benützungsgebühr. -/
theorem ktn_benuetzungsanteil :
    benuetzungsanteil .kaernten 50 100 = .zulaessig ∧ benuetzungsanteil .kaernten 49 100 = .unzulaessig ∧
    benuetzungsanteil .steiermark 1 100 = .keineRegelGelesen := by decide

/-- Niederösterreich: Bei 300 000 Euro Jahresaufwand, 10 000 Euro schmutzfrachtbezogenem Ertrag und 100 000 m² Geschoßfläche ist der Einheitssatz höchstens 5,90 Euro je m². Das Haus hat 200 m² angeschlossene Geschoßfläche; die Berechnungsfläche der Einmündungsabgabe (210 m²) ist eine andere Größe. -/
theorem noe_gebuehr_grenze :
    noeEinheitssatzGrenze 30000000 1000000 100000 = 590 ∧ noeGebuehr haus 590 false = 200 * 590 ∧
    noeGebuehr haus 590 true = 200 * 649 ∧ noeBerechnungsflaeche haus ≠ haus.geschossflaeche := by decide

/-- Niederösterreich: Je höher der Jahresaufwand, desto höher die Grenze des Einheitssatzes (Monotonie). -/
theorem noe_einheitssatz_monoton {a b : Nat} (h : a ≤ b) (s f : Nat) :
    noeEinheitssatzGrenze a s f ≤ noeEinheitssatzGrenze b s f := by
  unfold noeEinheitssatzGrenze
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (by omega)

/-! ## Nicht leer, ausgewiesen -/

/-- Ist das Ergebnis ein Betrag? -/
def istBetrag : Beitrag → Bool
  | .betrag _ => true
  | _ => false

/-- Nicht leer: In sechs Ländern gibt es für das Beispielhaus einen zulässigen Satz mit Betrag (Zahlenbeispiele der Tabelle). Oberösterreich und Salzburg: Schlüssel offen; Tirol: nicht gefunden (Definitionssatz, ausgewiesen). -/
theorem sechs_laender_zulaessig :
    istBetrag (beitragGeprueft .burgenland kosten false haus 10000) = true ∧ istBetrag (beitragGeprueft .kaernten kosten false haus 100000) = true ∧
    istBetrag (beitragGeprueft .niederoesterreich kosten false haus 1000) = true ∧ istBetrag (beitragGeprueft .steiermark kosten false haus 1000) = true ∧
    istBetrag (beitragGeprueft .vorarlberg kosten false haus 1000) = true ∧ istBetrag (beitragGeprueft .wien kosten false haus 18333) = true := by decide

end AustrianLawLean.GemeindeAbg.Kanal
