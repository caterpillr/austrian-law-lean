import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bauen am Wasser: Brücken, Uferbauten, Hochwassergebiet, Abfluss, Entwässerung und Schutzbauten (§§ 38 bis 41 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 38 (`NOR40127550`), § 39 (`NOR12141174`), § 40 (`NOR40067040`), § 41 (`NOR12141176`). § 38 gilt in dieser Fassung seit 31. März 2011, § 40 seit 11. August 2005, die §§ 39 und 41 laut RIS seit 1. Oktober 1997.

Zitate:
* **§ 38 WRG:**
  * § 38 Abs 1 Satz 1: „Zur Errichtung und Abänderung von Brücken, Stegen und von Bauten an Ufern, dann von anderen Anlagen innerhalb der Grenzen des Hochwasserabflusses fließender Gewässer oder in Gebieten, für die ein gemäß § 42a Abs. 2 Z 2 zum Zweck der Verringerung hochwasserbedingter nachteiliger Folgen erlassenes wasserwirtschaftliches Regionalprogramm (§ 55g Abs. 1 Z 1) eine wasserrechtliche Bewilligungspflicht vorsieht, sowie von Unterführungen unter Wasserläufen, schließlich von Einbauten in stehende öffentliche Gewässer, die nicht unter die Bestimmungen des § 127 fallen, ist nebst der sonst etwa erforderlichen Genehmigung auch die wasserrechtliche Bewilligung einzuholen, wenn eine solche nicht schon nach den Bestimmungen des § 9 oder § 41 dieses Bundesgesetzes erforderlich ist.“
  * § 38 Abs 1 Satz 2: „Die Bewilligung kann auch zeitlich befristet erteilt werden.“
  * § 38 Abs 2 Satz 1: „Bei den nicht zur Schiff- oder Floßfahrt benutzten Gewässerstrecken bedürfen einer Bewilligung nach Abs. 1 nicht:“
  * § 38 Abs 2 lit a: „Drahtüberspannungen in mehr als 3 m lichter Höhe über dem höchsten Hochwasserspiegel, wenn die Stützen den Hochwasserablauf nicht fühlbar beeinflussen;“
  * § 38 Abs 2 lit b: „kleine Wirtschaftsbrücken und -stege; erweist sich jedoch eine solche Überbrückung als schädlich oder gefährlich, so hat die Wasserrechtsbehörde über die zur Beseitigung der Übelstände notwendigen Maßnahmen zu erkennen.“
  * § 38 Abs 3 Satz 1: „Als Hochwasserabflußgebiet (Abs. 1) gilt das bei 30jährlichen Hochwässern überflutete Gebiet.“
  * § 38 Abs 3 Satz 2: „Die Grenzen der Hochwasserabflußgebiete sind im Wasserbuch in geeigneter Weise ersichtlich zu machen.“
* **§ 39 WRG:**
  * § 39 Abs 1: „Der Eigentümer eines Grundstückes darf den natürlichen Abfluß der darauf sich ansammelnden oder darüber fließenden Gewässer zum Nachteile des unteren Grundstückes nicht willkürlich ändern.“
  * § 39 Abs 2: „Dagegen ist auch der Eigentümer des unteren Grundstückes nicht befugt, den natürlichen Ablauf solcher Gewässer zum Nachteile des oberen Grundstückes zu hindern.“
  * § 39 Abs 3: „Die Abs. 1 und 2 gelten nicht für eine Änderung der Ablaufverhältnisse, die durch die ordnungsmäßige Bearbeitung eines landwirtschaftlichen Grundstückes notwendigerweise bewirkt wird.“
* **§ 40 WRG:**
  * § 40 Abs 1: „Entwässerungsanlagen bedürfen der wasserrechtlichen Bewilligung, sofern es sich um eine zusammenhängende Fläche von mehr als 3 ha handelt oder eine nachteilige Beeinflussung der Grundwasserverhältnisse des Vorfluters oder fremder Rechte zu befürchten ist.“
  * § 40 Abs 2: „Die zeitweilige oder ständige Entwässerung von Flächen bei Tunnelanlagen oder Stollenbauten in einem Karst- oder Kluftgrundwasserkörper bedarf einer wasserrechtlichen Bewilligung, wenn die maximale hydraulische Leistungsfähigkeit der zu installierenden Einrichtungen für die Förderung oder Ableitung des Wassers größer ist als 20 l/s oder wenn die über diese Einrichtungen jährlich maximal ableitbare Wassermenge größer ist als 10% der mittleren Grundwasserneubildung des von der Maßnahme betroffenen Teiles des Karst- oder Kluftgrundwasserkörpers.“
  * § 40 Abs 3: „Bei der Bewilligung finden die Vorschriften des § 12 Abs. 3 und 4, bei der Auflassung jene des § 29 sinngemäß Anwendung.“
  * § 40 Abs 4 Satz 1: „Abs. 2 findet auf Vorhaben, für die vor dem in § 145a Abs. 1 bezeichneten Zeitpunkt ein nach den Verwaltungsvorschriften erforderliches Genehmigungsverfahren eingeleitet wurde, keine Anwendung.“
  * § 40 Abs 4 Satz 2: „Dies gilt auch für zum in § 145a Abs. 1 bezeichneten Zeitpunkt bereits bestehende Anlagen.“
* **§ 41 WRG:**
  * § 41 Abs 1: „Zu allen Schutz- und Regulierungswasserbauten in öffentlichen Gewässern einschließlich der Vorkehrungen zur unschädlichen Ableitung von Gebirgswässern nach dem Gesetze vom 30. Juni 1884, RGBl. Nr. 117, muß, sofern sie nicht unter die Bestimmungen des § 127 fallen, vor ihrer Ausführung die Bewilligung der Wasserrechtsbehörde eingeholt werden.“
  * § 41 Abs 2: „Bei Privatgewässern ist die Bewilligung zu derartigen Bauten, sofern sie nicht unter die Bestimmungen des § 127 fallen, dann erforderlich, wenn hiedurch auf fremde Rechte oder auf die Beschaffenheit, den Lauf oder die Höhe des Wassers in öffentlichen oder fremden privaten Gewässern eine Einwirkung entstehen kann.“
  * § 41 Abs 3 Satz 1: „Der Eigentümer des Ufers an den nicht zur Schiff- oder Floßfahrt benutzten Strecken der fließenden Gewässer ist jedoch befugt, Stein-, Holz- oder andere Verkleidungen zum Schutz und zur Sicherung seines Ufers sowie die Räumung des Bettes und Ufers auch ohne Bewilligung auszuführen.“
  * § 41 Abs 3 Satz 2: „Er muß aber über Auftrag und nach Weisung der Wasserrechtsbehörde auf seine Kosten binnen einer bestimmten Frist solche Vorkehrungen, falls sie öffentlichen Interessen oder Rechten Dritter nachteilig sind, umgestalten oder den früheren Zustand wiederherstellen.“
  * § 41 Abs 4 Satz 1: „Schutz- und Regulierungswasserbauten einschließlich größerer Räumungsarbeiten sind so auszuführen, daß öffentliche Interessen nicht verletzt werden und eine Beeinträchtigung fremder Rechte vermieden wird.“
  * § 41 Abs 4 Satz 2: „Die Bestimmungen des § 12 Abs. 3 und 4 finden sinngemäß Anwendung.“
  * § 41 Abs 5 Satz 1: „Bei der Ausführung von Schutz- und Regulierungswasserbauten haben die §§ 14 und 15 Abs. 1, ferner, wenn mit solchen Bauten Stauanlagen in Verbindung sind, auch die §§ 23 und 24 bei Auflassung von derlei Bauten § 29 sinngemäße Anwendung zu finden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH Norm „WRG 1959 §38“ mit Suchwort „Hochwasserabflussgebiet“ (31, erste zehn) und „Steg Wirtschaftsbrücke“ (0 Treffer), „§39“ (107, erste zehn), „§40“ (36, erste zehn), „§41“ (168, erste zehn), nur Rechtssätze; die §-38-Abfrage ohne Suchwort (410 Treffer, erste zehn) wurde am 9. Dezember 2026 gelesen (früher in `WRG.Anlagen`). OGH/Justiz Norm „WRG §38“, „§39“, „§41“ (gesehen), „§40“ (0 Treffer) und Suchworte § 39 WRG, § 364, Unterlassung, Nachbar, Abfluss gemeinsam (0 Treffer); VfGH Norm „WRG 1959 §38“ (2 Treffer, nur Kopfdaten); LVwG Norm „WRG 1959 §38“ mit Suchwort „Steg“ (16, nur Kopfdaten). Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH Ra 2026/06/0033 (1. 3. 2026), Rechtssatz L01 (ECLI:AT:VWGH:2026:RA2026060033.L01):** »Für die Qualifikation als „Bau an Ufern“ im Sinn des § 38 Abs. 1 WRG 1959 reicht es nicht aus, wenn sich die gegenständliche Zaunanlage im Nahbereich des Ufers befindet; auf das allfällige Bestehen eines „funktionalen Uferbezuges“ kommt es für die Qualifikation als „Bau an Ufern“ im Sinn des § 38 Abs. 1 WRG 1959 hingegen nicht an.« Im Modell: `bauAnUfer` mit `amRandDesBettes`.
* **VwGH Ra 2025/07/0006 (16. 12. 2025), § 38 (AT:VWGH:2025:RA2025070006.L01):** »Die Erteilung der zutreffend unstrittig als erforderlich beurteilten wasserrechtlichen Bewilligung für das im Hochwasserabflußgebiet eines Baches gelegene Projekt der mitbeteiligten Partei für die Errichtung einer Kleingartenanlage setzt rechtlich voraus, daß das Grundeigentum (§ 12 Abs 2 WRG 1959) des Bf durch das Vorhaben der mitbeteiligten Partei nicht verletzt wurde.« Zur Bewilligungsfähigkeit (Eingriff in fremde Rechte); nicht modelliert. Der Rechtssatz wiederholt den älteren Rechtssatz zu 92/07/0076.
* **VwGH Ra 2024/07/0151 (22. 8. 2025), § 38 Abs 1 und 3 (AT:VWGH:2025:RA2024070151.L04):** »Für das Auslösen einer Bewilligungspflicht nach § 38 Abs 1 WRG ist der jeweilige Istzustand eines Gewässers maßgeblich.« Der Istzustand zählt; die Eingabe `imHochwasserabfluss` meint den tatsächlichen Zustand.
* **VwGH 2007/07/0028 (16. 7. 2010), § 38 Abs 1 und 3 (AT:VWGH:2010:2007070028.X01):** »Nach § 38 Abs. 1 und 3 WRG 1959 sind (ua) Anlagen im Hochwasserabflussgebiet, dh innerhalb der Grenzlinie des HW30 wasserrechtlich bewilligungspflichtig.« Deckt die Befunde zum Hochwasserabflussgebiet.
* **VwGH 2013/07/0090 (23. 4. 2014), § 38 Abs 3 (AT:VWGH:2014:2013070090.X04):** »Der geländebedingte Abfluss rein atmosphärischer Niederschläge ist kein Hochwasserabfluss fließender Gewässer iSd § 38 Abs. 1 WRG 1959. Das durch einen solchen Abfluss in Mitleidenschaft gezogene Gebiet ist auch nicht als Hochwasserabflussgebiet iSd § 38 Abs. 3 WRG 1959 anzusehen.« Niederschlagsabfluss ohne Fließgewässer zählt nicht; Sache der Eingabe.
* **VwGH 90/07/0107 (11. 6. 1991), § 38 (AT:VWGH:1991:1990070107.X01):** »§ 38 WRG spricht von anderen "Anlagen innerhalb der Grenzen des Hochwasserabflusses", worunter alles verstanden werden muß, was durch die Hand des Menschen angelegt, also errichtet wird« Weiter Anlagenbegriff; die Eingabe `andereAnlage` setzt voraus, dass es eine Anlage ist.
* **VwGH Ro 2017/07/0030 (14. 12. 2017), § 38 und § 41 (AT:VWGH:2017:RO2017070030.J01):** »Eine wasserrechtliche Bewilligung nach § 41 WRG 1959 geht einer Bewilligung nach der subsidiär normierten Bewilligungsvorschrift des § 38 Abs. 1 WRG 1959 vor (vgl. VwGH 11.6.1991, 90/07/0107).« Deckt `schonNach9oder41` beim Schutzbau.
* **VwGH 88/07/0010 (12. 12. 1989), § 38 und § 41 (AT:VWGH:1989:1988070010.X01):** »Wenn ein fließendes Gewässer zur Gänze, also einschließlich des allfälligen Hochwassers, verrohrt wird, handelt es sich um einen Schutz- und Regulierungswasserbau und nicht um eine Anlage innerhalb der Grenzen des Hochwasserabflusses (Hinweis E 26.6.1984, 84/07/0068).« Vollverrohrung ist ein Schutzbau nach § 41; Sache der Eingabe zur Art des Vorhabens.
* **VwGH Ra 2024/07/0219 (20. 12. 2024), § 39 Abs 1 (AT:VWGH:2024:RA2024070219.L01):** »Bereits nach ihrem Wortlaut verbietet § 39 Abs. 1 WRG 1959 nicht jede Änderung der Abflussverhältnisse, sondern nur eine Änderung der "natürlichen" Abflussverhältnisse (somit nicht die Veränderung eines von Menschenhand geschaffenen [künstlichen] Wasserablaufes), die "willkürlich" erfolgt und dem unteren Grundstück "zum Nachteil" gereicht.« Deckt die Voraussetzungen in `oberliegerVerboten` (natürliche Verhältnisse als Sache der Eingabe `aendert`).
* **VwGH Ra 2017/07/0136 (25. 10. 2018), § 39 (AT:VWGH:2018:RA2017070136.L02):** »Im Verfahren betreffend Erlassung eines wasserpolizeilichen Auftrages bewirken Auswirkungen, die nicht messbar und daher nicht "merkbar" sind, keine zu einer Rechtsverletzung führende Beeinträchtigung (idS VwGH 29.1.2015, Ro 2014/07/0018).« Nicht merkbare Auswirkungen sind kein Nachteil; Sache der Eingabe `nachteilUnten`.
* **VwGH Ra 2017/07/0136 (25. 10. 2018), § 39 (AT:VWGH:2018:RA2017070136.L05):** »"Sickerwasser" ist Grundwasser und zählt nicht zu den Tagwässern, womit der Verbotstatbestand des § 39 WRG 1959 nicht zur Anwendung gelangt« Sickerwasser fällt nicht darunter; Sache der Eingabe.
* **VwGH Ra 2021/07/0005 (1. 6. 2023), § 39 (AT:VWGH:2023:RA2021070005.L02):** »Der OGH hat im Beschluss vom 24. April 1992, 1 Ob 13/92, betreffend eine nach § 39 WRG 1959 unzulässige Maßnahme ausgesprochen, dass im Anwendungsbereich dieser Bestimmung eine konkurrierende Zuständigkeit zwischen den ordentlichen Gerichten und der Wasserrechtsbehörde besteht.« Gerichte und Wasserrechtsbehörde sind nebeneinander zuständig; das Modell regelt die Zuständigkeit nicht.
* **OGH, RS0121625 (ECLI:AT:OGH0002:2006:RS0121625, zuletzt 9. 9. 2025):** »Nach der eine unmittelbare Zuleitung bewirkenden willkürlichen Änderung der natürlichen Abflussverhältnisse von Oberflächenwasser kann eine auf § 364 Abs 2 zweiter Satz ABGB gestützte Eigentumsfreiheitsklage des durch eine solche Maßnahme - wenn auch nur im Fall selten wiederkehrender katastrophaler Niederschläge - beeinträchtigten Nachbarn als Eigentümer eines unverbauten, landwirtschaftlichen Zwecken dienenden Grundstücks nur dann scheitern, wenn dessen Unterlassungsbegehren nach den jeweiligen Umständen des Einzelfalls als Rechtsmissbrauch (Schikane) zu beurteilen ist. Gegenteiliges gilt nur dann, wenn sich eine willkürliche Änderung der natürlichen Abflussverhältnisse auf das Grundstück eines Nachbarn nur geringfügig auswirkt und diese Folge kein Vernünftiger als nennenswerten Nachteil ansähe.« Nachbarrecht (§ 364 Abs 2 ABGB) steht daneben; das Modell berechnet nur das Verbot nach § 39.
* **OGH, RS0045800 (ECLI:AT:OGH0002:1953:RS0045800, zuletzt 27. 5. 2025):** »Der wasserrechtliche Schutz wird verbauten Grundstücken nicht gewährt. Wenn der Schutz von Baulichkeiten bezweckt wird, ist daher der Rechtsweg zulässig.« Bei verbauten Grundstücken rechnet das Modell § 39 Abs 1 nicht (Eingabe `untenUnverbautLandwirtschaftlich`); die Zuständigkeit regelt es nicht.
* **VwGH 2002/07/0058 (18. 9. 2002), § 39 (AT:VWGH:2002:2002070058.X01):** »Obwohl dem Wortlaut des § 39 WRG 1959 selbst keine diesbezügliche Beschränkung zu entnehmen ist, bezieht sich § 39 Abs 1 WRG grundsätzlich auf unverbaute, landwirtschaftlichen Zwecken dienende Grundstücke.« Dieselbe Regel in 2001/07/0023, 2010/07/0008 und 2011/07/0204; dort auch: Trifft das Baurecht keine Regelung, gilt § 39 auch für bebaute Grundstücke.
* **VwGH 2011/07/0264 (28. 2. 2013), § 39 (AT:VWGH:2013:2011070264.X02):** »Auch die zwangsläufige Veränderung des natürlichen Ablaufs des Niederschlagswassers durch baubehördlich bewilligte Gebäude bzw durch Straßen ist nicht willkürlich; Gleiches gilt für durch bauliche Vorkehrungen angelegte (Abstell-)Plätze, sofern der Anlage eine baubehördliche Bewilligung zugrunde liegt (OGH 23.11.1994 1 Ob 615/94).« Ebenso nicht willkürlich nach demselben Rechtssatz: ein gegen alle Betroffenen wirksamer privatrechtlicher Titel und eine wasserrechtliche Bewilligung; diese Fälle sind Sache der Eingabe `willkuerlich`.
* **OGH, RS0082599 (ECLI:AT:OGH0002:1994:RS0082599, zuletzt 28. 10. 2002):** »Die zwangsläufige Veränderung des natürlichen Ablaufs des Niederschlagswassers durch baubehördlich bewilligte Gebäude bzw durch Straßen ist nicht willkürlich; gleiches muß dann aber auch für durch bauliche Vorkehrungen angelegte (Abstellplätze) Plätze gelten, sofern der Anlage eine baubehördliche Bewilligung zugrundeliegt.« Deckt `zwangslaeufigesNiederschlagswasser`; nur die zwangsläufige Änderung des Niederschlagswassers ist ausgenommen, nicht jede Änderung auf einem bewilligten Grundstück.
* **VwGH Ro 2016/07/0004 (16. 11. 2017), § 40 Abs 1 (AT:VWGH:2017:RO2016070004.J01):** »Entwässerungsanlagen nach § 40 Abs. 1 WRG 1959 sind solche Herstellungen, die der Veränderung des bisherigen Wasserhaushaltes eines Gebietes zugunsten der Herabsetzung seines Wassergehaltes zu dienen bestimmt sind.« Begriff der Entwässerungsanlage; die Eingabe setzt eine solche voraus.
* **VwGH Ra 2018/07/0457 (25. 6. 2020), § 40 Abs 1 (AT:VWGH:2020:RA2018070457.L03):** »Eine Bewilligungspflicht ist nur dann nicht gegeben, wenn eine solche Beeinflussung fremder Rechte auszuschließen ist.« Deckt `nachteilZuBefuerchten`: Nur wenn die Beeinflussung auszuschließen ist, entfällt die Pflicht.
* **OGH, RS0082169 (ECLI:AT:OGH0002:1977:RS0082169, zuletzt 31. 10. 2023):** »Unter Schutzwasserbauten und Regulierungswasserbauten sind wasserbauliche Maßnahmen zu verstehen, deren ausschließliche oder hauptsächliche Aufgabe es ist, das Gerinne eines Gewässers in dem durch § 42 Abs 1 WRG 1959 bestimmten Sinne (Abwehr der schädlichen Einwirkungen des Wassers) zu beeinflussen. Davon sind die Wasserbenutzungsanlagen zu unterscheiden, die die Nutzung der Wasserwelle oder des Wasserbettes zum Gegenstand haben. Der übergeordnete Begriff ist der Wasserbau, der neben den Wasserbenutzungsanlagen auch noch Anlagen zum Schutze, zur Abwehr und zur Pflege der Gewässer (zB Schutzbauten und Regulierungsbauten, Wasserversorgungsanlagen und dergleichen) umfaßt.« Deckt `schutzbau` in `bewilligung41` (ausschließlich oder hauptsächlich zum Schutz).
* **OGH, RS0082591 (ECLI:AT:OGH0002:1977:RS0082591, zuletzt 4. 10. 1977):** »Drahtüberspannungen und kleine Wirtschaftsbrücken und Wirtschaftsstege sind an sich auch Anlagen, die einer wasserrechtlichen Bewilligung bedürfen. Eine solche Bewilligung ist jedoch dann nicht erforderlich, wenn die Gewässerstrecke zur Schiffahrt und Floßfahrt nicht benützt wird, wobei maßgeblich die Tatsache der Nichtbenützung, nicht die der Nichtbenutzbarkeit ist. Bei kleinen Wirtschaftsbrücken und Wirtschaftsstegen ist eine wasserrechtliche Bewilligung auch dann nicht erforderlich, wenn sich eine solche Überbrückung als schädlich (etwa für die Fischzucht) oder gefährlich (etwa für den Hochwasserabfluß) erweist.« Deckt die Befreiung nach § 38 Abs 2 und `massnahmenBeiSchaden`.

## Annahmen

* Ob ein Ort im Hochwasserabflussgebiet liegt, ob ein Regionalprogramm eine Bewilligungspflicht vorsieht, ob Stützen den Abfluss fühlbar beeinflussen und ob eine Wirtschaftsbrücke klein ist, sind Wertungen. Das Regionalprogramm selbst ist nicht gelesen.
* § 38 wird erst für Vorhaben ab dem 31. März 2011 gerechnet (Fassung mit dem Regionalprogramm). § 40 Abs 2 gilt nicht für Vorhaben, für die vor dem 22. Dezember 2003 (§ 145a Abs 1) ein Genehmigungsverfahren eingeleitet wurde, und für damals bestehende Anlagen.
* Ob die Ausnahme für § 127 in § 38 Abs 1 nur die Einbauten in stehende öffentliche Gewässer oder alle Vorhaben erfasst, ist offen; bei Einbauten gilt sie jedenfalls.

## Befunde

* **Befund in Alltagssprache (`wrg_hochwasser_dreissig`):** Hochwasserabflussgebiet ist nur, was ein dreißigjähriges Hochwasser überflutet, nicht schon jede selten überflutete Fläche.
* **Befund in Alltagssprache (`wrg_abfluss39_verbaut`):** Auf unverbautem Ackerland darf der Nachbar oben den Wasserlauf nicht willkürlich zu Ihrem Schaden ändern; ob das auch für verbaute Grundstücke gilt, hängt vom Baurecht ab.
* **Befund in Alltagssprache (`wrg_schutzbau_mit38`):** Braucht eine Ufersicherung keine Bewilligung als Schutzbau, kann sie trotzdem eine als Anlage am Wasser brauchen.
* **Befund in Alltagssprache (`wrg_zaun_am_ufer`):** Ein Zaun nahe am Ufer ist noch kein Bau an Ufern; im Hochwasserabflussgebiet kann er trotzdem als andere Anlage bewilligungspflichtig sein.
* **Befund in Alltagssprache (`wrg_landwirtschaft_ausnahme`):** Ändert das Pflügen den Abfluss, ist das nur dann erlaubt, wenn es ordnungsgemäß ist und die Änderung dabei zwangsläufig entsteht.

## Spannungen

### § 39 Abs 1 gilt laut VwGH grundsätzlich nur für unverbaute landwirtschaftliche Grundstücke
**Art:** Höchstgericht

**Stellen:** § 39 Abs 1 WRG, VwGH 2002/07/0058

**Wortlaut:** § 39 Abs 1 „Der Eigentümer eines Grundstückes darf den natürlichen Abfluß der darauf sich ansammelnden oder darüber fließenden Gewässer zum Nachteile des unteren Grundstückes nicht willkürlich ändern.“ (`NOR12141174`)

**Rechtsprechung:** VwGH 2002/07/0058, 18. 9. 2002: »Obwohl dem Wortlaut des § 39 WRG 1959 selbst keine diesbezügliche Beschränkung zu entnehmen ist, bezieht sich § 39 Abs 1 WRG grundsätzlich auf unverbaute, landwirtschaftlichen Zwecken dienende Grundstücke.«

**Modell:** `WRG.BautenAmWasser38.oberliegerVerboten` folgt der Rechtsprechung: Bei einem verbauten oder nicht landwirtschaftlich genutzten unteren Grundstück gibt es `offen` aus, weil es darauf ankommt, ob das Baurecht die Frage regelt (`WRG.BautenAmWasser38.wrg_abfluss39_verbaut`).

### Drahtüberspannungen außerhalb des Hochwasserabflussgebiets
**Art:** Höchstgericht

**Stellen:** § 38 Abs 1 und Abs 2 lit a WRG, OGH RS0082591

**Wortlaut:** § 38 Abs 1 Satz 1 verlangt die Bewilligung für Brücken, Stege, Bauten an Ufern, „dann von anderen Anlagen innerhalb der Grenzen des Hochwasserabflusses fließender Gewässer“ (`NOR40127550`); Drahtüberspannungen nennt nur Abs 2 lit a als Ausnahme.

**Rechtsprechung:** OGH RS0082591: »Drahtüberspannungen und kleine Wirtschaftsbrücken und Wirtschaftsstege sind an sich auch Anlagen, die einer wasserrechtlichen Bewilligung bedürfen.«

**Modell:** Außerhalb des Gebiets gibt `WRG.BautenAmWasser38.bewilligung38` bei einer nicht befreiten Drahtüberspannung `offen` aus: Als andere Anlage wäre sie nicht erfasst, nach dem Rechtssatz bräuchte sie eine Bewilligung, und sonst hätte Abs 2 lit a dort keinen Anwendungsbereich (`WRG.BautenAmWasser38.wrg_befreiung38_grenzen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 38 Abs 1 nennt ‚die nicht unter die Bestimmungen des § 127 fallen‘ erst hinter den Einbauten in stehende Gewässer; ob der Zusatz auch für Brücken und andere Anlagen gilt, sagt der Text nicht.
* § 41 Abs 3 Satz 1 erlaubt Ufersicherung und Räumung ‚auch ohne Bewilligung‘; ob damit auch eine Bewilligung nach § 38 entfällt, sagt der Text nicht. Das Modell gibt `offen` aus, wenn § 38 das Vorhaben erfasste.

## Nicht modelliert

* @nicht-modelliert p38/abs1/satz2: Befugnis, die Bewilligung zeitlich zu befristen
* @nicht-modelliert p38/abs3/satz2: Ersichtlichmachung der Grenzen im Wasserbuch; die Ausweisung bindet nach OGH nicht
* @nicht-modelliert p40/abs3: sinngemäße Anwendung des § 12 Abs 3 und 4 und bei der Auflassung des § 29
* @nicht-modelliert p41/abs4/satz2: sinngemäße Anwendung des § 12 Abs 3 und 4
* @nicht-modelliert p41/abs5/satz2: Vermerk über den aufgehobenen Abs 6
* § 9, § 32 und § 127 sowie das Baurecht der Länder sind nicht Teil dieses Moduls; ob eine Bewilligung nach § 9 oder § 41 schon nötig ist, ist Eingabe bzw. wird mit `WRG.BautenAmWasser38.bewilligung41` geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 41 WRG: Bauten am Wasser und im Hochwassergebiet, Änderung des Abflusses, Entwässerung, Schutzbauten; OGH RS0082591, VwGH 2002/07/0058, Ra 2026/06/0033 | `wrg_zaun_am_ufer`, `wrg_abfluss39_faelle`, `wrg_entwaesserung40_grenzen`

namespace AustrianLawLean.WRG.BautenAmWasser38

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 38: besondere bauliche Herstellungen -/

/-- § 38 Abs 3 Satz 1: Hochwasserabflussgebiet ist das bei 30jährlichen Hochwässern überflutete Gebiet. `jaehrlichkeit` ist die kleinste Jährlichkeit eines Hochwassers, das den Ort überflutet.
    @key p38/abs3/satz1 -/
def imHochwasserabflussgebiet (jaehrlichkeit : Nat) : Bool := decide (jaehrlichkeit ≤ 30)

/-- Die Art des Vorhabens. -/
inductive Vorhaben where
  | bruecke
  | steg
  /-- Eine kleine Wirtschaftsbrücke oder ein kleiner Wirtschaftssteg (Abs 2 lit b). `klein` ist eine Wertung. -/
  | wirtschaftsbrueckeOderSteg (klein : Wertung)
  /-- Bau an Ufern; `amRandDesBettes`: am Rand des Gewässerbettes (VwGH Ra 2026/06/0033). Sonst zählt er wie eine andere Anlage. -/
  | bauAnUfer (amRandDesBettes : Wertung)
  | andereAnlage
  /-- Drahtüberspannung mit der lichten Höhe über dem höchsten Hochwasserspiegel in Zentimetern. -/
  | drahtueberspannung (lichteHoeheCm : Nat) (stuetzenNichtFuehlbar : Wertung)
  | unterfuehrung
  | einbauInStehendesOeffentlichesGewaesser
  deriving DecidableEq, Repr

/-- Die Lage des Vorhabens. -/
structure Lage where
  /-- Innerhalb der Grenzen des Hochwasserabflusses eines fließenden Gewässers. -/
  imHochwasserabfluss : Wertung
  /-- Ein Regionalprogramm nach § 42a Abs 2 Z 2 sieht dort eine Bewilligungspflicht vor. -/
  regionalprogramm : Wertung
  /-- Die Gewässerstrecke wird zur Schiff- oder Floßfahrt benutzt. -/
  schiffOderFloss : Wertung
  /-- Fällt unter § 127 (Eisenbahnbau und dergleichen). -/
  unter127 : Wertung
  /-- Eine Bewilligung nach § 9 oder § 41 ist schon erforderlich. -/
  schonNach9oder41 : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis zur Bewilligung nach § 38. -/
inductive Ergebnis38 where
  /-- Wasserrechtliche Bewilligung nach § 38 Abs 1 nötig (neben anderen Genehmigungen, etwa der Baubewilligung). -/
  | bewilligungNach38
  /-- Nach Abs 2 befreit. -/
  | befreitNachAbs2
  /-- Die Bewilligung ist schon nach § 9 oder § 41 nötig, § 38 kommt nicht hinzu. -/
  | schonNach9oder41
  /-- § 38 erfasst das Vorhaben nicht; andere Bewilligungen bleiben unberührt. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- Befreiung nach Abs 2 an nicht zur Schiff- oder Floßfahrt benutzten Strecken: Drahtüberspannungen über 3 m (300 cm) mit Stützen ohne fühlbaren Einfluss (lit a), kleine Wirtschaftsbrücken und -stege (lit b).
    @key p38/abs2/satz1
    @key p38/abs2/lita
    @key p38/abs2/litb -/
def befreitNachAbs2 (v : Vorhaben) (schiffOderFloss : Wertung) : Wertung :=
  schiffOderFloss.nicht.und (match v with
    | .drahtueberspannung h s => (Wertung.ofBool (decide (300 < h))).und s
    | .wirtschaftsbrueckeOderSteg klein => klein
    | _ => .nein)

/-- Ob das Vorhaben unter die Aufzählung des Abs 1 fällt: Brücken, Stege, Bauten an Ufern, andere Anlagen im Hochwasserabflussgebiet oder unter einem Regionalprogramm, Unterführungen, Einbauten in stehende öffentliche Gewässer.
    Eine Drahtüberspannung ist im Gebiet wie eine andere Anlage erfasst; außerhalb ist es offen (RS0082591, Abs 2 lit a), nie ‚nicht erfasst‘.
    @key p38/abs1/satz1 -/
def erfasst38 (v : Vorhaben) (l : Lage) : Wertung :=
  let inGebiet := l.imHochwasserabfluss.oder l.regionalprogramm
  match v with
  | .bruecke => .ja
  | .steg => .ja
  | .wirtschaftsbrueckeOderSteg _ => .ja
  | .bauAnUfer amRand => amRand.oder inGebiet
  | .andereAnlage => inGebiet
  | .drahtueberspannung _ _ => inGebiet.oder .offen
  | .unterfuehrung => .ja
  | .einbauInStehendesOeffentlichesGewaesser => l.unter127.nicht

/-- § 38 Abs 1 und 2: Ist eine Bewilligung nach § 38 nötig? Vor dem 31. März 2011 rechnet das Modell nicht. -/
def bewilligung38 (tag : Datum) (v : Vorhaben) (l : Lage) : Ergebnis38 :=
  if Datum.lt tag ⟨2011, 3, 31⟩ then .offen
  else if erfasst38 v l = .nein then .nichtErfasst
  else if befreitNachAbs2 v l.schiffOderFloss = .ja then .befreitNachAbs2
  else if l.schonNach9oder41 = .ja then .schonNach9oder41
  else
    -- § 127: bei Einbauten oben entschieden, sonst offene Lesart, ob der Zusatz greift.
    let sonst127 : Bool := v != .einbauInStehendesOeffentlichesGewaesser && l.unter127 != .nein
    if sonst127 || erfasst38 v l != .ja || befreitNachAbs2 v l.schiffOderFloss != .nein || l.schonNach9oder41 != .nein then .offen
    else .bewilligungNach38

/-- § 38 Abs 2 lit b Halbsatz 2: Erweist sich eine befreite kleine Überbrückung als schädlich oder gefährlich, hat die Behörde über Maßnahmen zu erkennen (eine Bewilligung wird dadurch nicht nötig, RS0082591).
    @key p38/abs2/litb -/
def massnahmenBeiSchaden (befreiteUeberbrueckung schaedlichOderGefaehrlich : Wertung) : Wertung := befreiteUeberbrueckung.und schaedlichOderGefaehrlich

/-! ## § 39: natürlicher Abfluss -/

/-- § 39 Abs 3: Die Verbote gelten nicht, wenn die Änderung durch die ordnungsmäßige Bearbeitung eines landwirtschaftlichen Grundstücks notwendigerweise bewirkt wird.
    @key p39/abs3 -/
def landwirtschaftsAusnahme (ordnungsmaessigeBearbeitung notwendigerweise : Wertung) : Wertung := ordnungsmaessigeBearbeitung.und notwendigerweise

/-- § 39 Abs 1: Ist dem oberen Grundstück die Änderung des natürlichen Abflusses verboten? Änderung, Nachteil für das untere Grundstück und Willkür, keine Ausnahme nach Abs 3.
    `zwangslaeufigesNiederschlagswasser`: Die Änderung betrifft zwangsläufig nur das Niederschlagswasser und entsteht durch ein baubehördlich bewilligtes Gebäude, einen bewilligten (Abstell-)Platz oder eine Straße; sie ist nicht willkürlich (RS0082599).
    `untenUnverbautLandwirtschaftlich`: Das untere Grundstück ist unverbaut und landwirtschaftlich genutzt (VwGH 2002/07/0058). Sonst ist das Verbot offen (Baurecht), außer es fehlt schon eine Voraussetzung.
    @key p39/abs1 -/
def oberliegerVerboten (aendert nachteilUnten willkuerlich ausnahme : Wertung) (zwangslaeufigesNiederschlagswasser : Bool) (untenUnverbautLandwirtschaftlich : Wertung) : Wertung :=
  let verbot := aendert.und (nachteilUnten.und ((if zwangslaeufigesNiederschlagswasser then .nein else willkuerlich).und ausnahme.nicht))
  match verbot, untenUnverbautLandwirtschaftlich with
  | .nein, _ => .nein
  | w, .ja => w
  | _, _ => .offen

/-- § 39 Abs 2: Ist dem unteren Grundstück die Hinderung des natürlichen Ablaufs verboten? Hinderung zum Nachteil des oberen, keine Ausnahme nach Abs 3; Willkür verlangt der Text hier nicht.
    @key p39/abs2 -/
def unterliegerVerboten (hindert nachteilOben ausnahme : Wertung) : Wertung := hindert.und (nachteilOben.und ausnahme.nicht)

/-! ## § 40: Entwässerung -/

/-- Antwort zur Bewilligung bei Entwässerung und Schutzbauten. -/
inductive Antwort where
  | bewilligungNoetig
  /-- Nach dieser Bestimmung keine Bewilligung; andere bleiben unberührt. -/
  | keineNachDieserBestimmung
  /-- Ohne Bewilligung befugt (§ 41 Abs 3). -/
  | ohneBewilligungBefugt
  | offen
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Entwässerungsanlage bewilligungspflichtig bei mehr als 3 ha (30 000 m²) zusammenhängender Fläche oder befürchteter nachteiliger Beeinflussung der Grundwasserverhältnisse des Vorfluters oder fremder Rechte.
    @key p40/abs1 -/
def entwaesserung40 (flaecheM2 : Nat) (nachteilZuBefuerchten : Wertung) : Antwort :=
  match (Wertung.ofBool (decide (30000 < flaecheM2))).oder nachteilZuBefuerchten with
  | .ja => .bewilligungNoetig
  | .nein => .keineNachDieserBestimmung
  | .offen => .offen

/-- § 40 Abs 2 und 4: Entwässerung bei Tunneln und Stollen in einem Karst- oder Kluftgrundwasserkörper: mehr als 20 l/s Leistung oder mehr als 10 % der mittleren jährlichen Grundwasserneubildung, außer Verfahren vor dem 22. Dezember 2003 oder damals schon bestehende Anlagen.
    @key p40/abs2
    @key p40/abs4/satz1
    @key p40/abs4/satz2 -/
def tunnelentwaesserung40 (karstOderKluft : Wertung) (leistungLProSekunde jaehrlichM3 neubildungM3 : Nat) (altVorhaben : Bool) : Antwort :=
  if altVorhaben then .keineNachDieserBestimmung
  else match karstOderKluft.und (Wertung.ofBool (decide (20 < leistungLProSekunde) || decide (neubildungM3 < jaehrlichM3 * 10))) with
    | .ja => .bewilligungNoetig
    | .nein => .keineNachDieserBestimmung
    | .offen => .offen

/-! ## § 41: Schutz- und Regulierungswasserbauten -/

/-- Die Eigentumsart des Gewässers. -/
inductive Gewaessertyp where
  | oeffentlich
  | privat
  | unbekannt
  deriving DecidableEq, Repr

/-- § 41 Abs 3 Satz 1: Der Ufereigentümer darf an nicht zur Schiff- oder Floßfahrt benutzten Strecken fließender Gewässer Stein-, Holz- oder andere Verkleidungen und die Räumung von Bett und Ufer ohne Bewilligung ausführen.
    @key p41/abs3/satz1 -/
def uferschutzOhneBewilligung (ufereigentuemer fliessend verkleidungOderRaeumung : Bool) (schiffOderFloss : Wertung) : Wertung :=
  (Wertung.ofBool (ufereigentuemer && fliessend && verkleidungOderRaeumung)).und schiffOderFloss.nicht

/-- § 41 Abs 1 und 2: Schutz- oder Regulierungsbau (ausschließlich oder hauptsächlich zum Schutz, RS0082169): in öffentlichen Gewässern stets, in Privatgewässern bei möglicher Einwirkung auf fremde Rechte oder Beschaffenheit, Lauf oder Höhe fremder oder öffentlicher Gewässer bewilligungspflichtig, außer der Fall fällt unter § 127; der Uferschutz nach Abs 3 ist frei.
    @key p41/abs1
    @key p41/abs2 -/
def bewilligung41 (schutzbau : Wertung) (typ : Gewaessertyp) (einwirkungMoeglich unter127 uferschutzFrei : Wertung) : Antwort :=
  if schutzbau = .nein then .keineNachDieserBestimmung
  else if uferschutzFrei = .ja then .ohneBewilligungBefugt
  else if unter127 = .ja then .keineNachDieserBestimmung
  else
    let noetig : Wertung := match typ with
      | .oeffentlich => .ja
      | .privat => einwirkungMoeglich
      | .unbekannt => if einwirkungMoeglich = .ja then .ja else .offen
    match noetig with
    | .nein => .keineNachDieserBestimmung
    | .ja => if schutzbau = .ja && uferschutzFrei = .nein && unter127 = .nein then .bewilligungNoetig else .offen
    | .offen => .offen

/-- § 41 Abs 3 Satz 2: Nachteilige Vorkehrungen muss der Ufereigentümer über Auftrag auf eigene Kosten umgestalten oder den früheren Zustand herstellen.
    @key p41/abs3/satz2 -/
def umgestaltungGeschuldet (auftragErteilt : Bool) (nachteiligFuerOeffentlicheOderDritte : Wertung) : Wertung :=
  (Wertung.ofBool auftragErteilt).und nachteiligFuerOeffentlicheOderDritte

/-- § 41 Abs 4 Satz 1: So auszuführen, dass öffentliche Interessen nicht verletzt und fremde Rechte nicht beeinträchtigt werden.
    @key p41/abs4/satz1 -/
def ausfuehrungOrdnungsgemaess (oeffentlicheInteressenVerletzt fremdeRechteBeeintraechtigt : Wertung) : Wertung :=
  oeffentlicheInteressenVerletzt.nicht.und fremdeRechteBeeintraechtigt.nicht

/-- § 41 Abs 5 Satz 1: Sinngemäß anzuwendende Paragraphen: 14 und 15, bei verbundenen Stauanlagen auch 23 und 24, bei der Auflassung § 29.
    @key p41/abs5/satz1 -/
def anzuwendendeParagraphen (mitStauanlage auflassung : Bool) : List Nat :=
  [14, 15] ++ (if mitStauanlage then [23, 24] else []) ++ (if auflassung then [29] else [])

/-! ## § 41 neben § 38 -/

/-- Ergebnis für einen Schutz- oder Regulierungsbau, wenn auch § 38 mitgeprüft ist. -/
inductive Schutzergebnis where
  | bewilligungNach41
  | bewilligungNach38
  | befreitNachAbs2
  | schonNach9oder41
  /-- Ohne Bewilligung befugt (§ 41 Abs 3), und § 38 erfasst das Vorhaben nicht oder befreit es. -/
  | ohneBewilligungBefugt
  /-- Weder nach § 41 noch nach § 38. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 1 und § 41: Verlangt § 41 keine Bewilligung, bleibt § 38 zu prüfen (die Bewilligung nach § 38 entfällt nur, wenn eine nach § 9 oder § 41 erforderlich ist; VwGH Ro 2017/07/0030: § 38 ist subsidiär).
    Beim Weg über § 41 Abs 3 ist offen, ob ‚ohne Bewilligung‘ auch § 38 verdrängt. `l.unter127` gilt für beide Paragraphen. -/
def schutzbauMit38 (tag : Datum) (schutzbau : Wertung) (typ : Gewaessertyp) (einwirkungMoeglich uferschutzFrei : Wertung) (v : Vorhaben) (l : Lage) : Schutzergebnis :=
  match bewilligung41 schutzbau typ einwirkungMoeglich l.unter127 uferschutzFrei with
  | .bewilligungNoetig => .bewilligungNach41
  | .offen => .offen
  | .ohneBewilligungBefugt =>
      match bewilligung38 tag v l with
      | .befreitNachAbs2 => .ohneBewilligungBefugt
      | .nichtErfasst => .ohneBewilligungBefugt
      | .schonNach9oder41 => .schonNach9oder41
      | .bewilligungNach38 => .offen
      | .offen => .offen
  | .keineNachDieserBestimmung =>
      match bewilligung38 tag v l with
      | .bewilligungNach38 => .bewilligungNach38
      | .befreitNachAbs2 => .befreitNachAbs2
      | .schonNach9oder41 => .schonNach9oder41
      | .nichtErfasst => .keine
      | .offen => .offen

/-! ## Sätze -/

/-- 30jährlich liegt im Hochwasserabflussgebiet, 31jährlich nicht. -/
theorem wrg_hochwasser_dreissig : imHochwasserabflussgebiet 30 = true ∧ imHochwasserabflussgebiet 31 = false := by decide

/-- Was schon bei einem häufigeren Hochwasser überflutet wird, liegt im Hochwasserabflussgebiet, wenn der Ort es bei einem selteneren tut (`≤` ist transitiv; ausgewiesen). -/
theorem hochwasserabfluss_monoton (a b : Nat) (h : a ≤ b) (hb : imHochwasserabflussgebiet b = true) : imHochwasserabflussgebiet a = true := by
  unfold imHochwasserabflussgebiet at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Ist eine nachteilige Beeinflussung zu befürchten, ist jede Entwässerungsanlage bewilligungspflichtig, auch eine kleine (§ 40 Abs 1). -/
theorem nachteil_macht_pflichtig (flaecheM2 : Nat) : entwaesserung40 flaecheM2 .ja = .bewilligungNoetig := by
  unfold entwaesserung40
  cases h : decide (30000 < flaecheM2) <;> simp [Wertung.ofBool, Wertung.oder]

/-- Lage ohne Sondergründe. -/
def musterLage : Lage := { imHochwasserabfluss := .nein, regionalprogramm := .nein, schiffOderFloss := .nein, unter127 := .nein, schonNach9oder41 := .nein }

/-- Zaun im Nahbereich: nicht am Rand des Bettes, nicht im Gebiet: nicht erfasst; im Hochwasserabflussgebiet bewilligungspflichtig. -/
theorem wrg_zaun_am_ufer :
    bewilligung38 ⟨2026, 1, 1⟩ (.bauAnUfer .nein) musterLage = .nichtErfasst ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.bauAnUfer .nein) { musterLage with imHochwasserabfluss := .ja } = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.bauAnUfer .ja) musterLage = .bewilligungNach38 := by decide +kernel

/-- Brücken und Stege sind stets erfasst; kleine Wirtschaftsbrücken an nicht befahrenen Strecken befreit; Draht nur über 300 cm mit unschädlichen Stützen. -/
theorem wrg_befreiung38_grenzen :
    bewilligung38 ⟨2026, 1, 1⟩ .bruecke musterLage = .bewilligungNach38 ∧ bewilligung38 ⟨2026, 1, 1⟩ .steg musterLage = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.wirtschaftsbrueckeOderSteg .ja) musterLage = .befreitNachAbs2 ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.wirtschaftsbrueckeOderSteg .nein) musterLage = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.wirtschaftsbrueckeOderSteg .offen) musterLage = .offen ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.wirtschaftsbrueckeOderSteg .ja) { musterLage with schiffOderFloss := .ja } = .bewilligungNach38 ∧
    befreitNachAbs2 (.drahtueberspannung 300 .ja) .nein = .nein ∧ befreitNachAbs2 (.drahtueberspannung 301 .ja) .nein = .ja ∧
    befreitNachAbs2 (.drahtueberspannung 301 .nein) .nein = .nein ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.drahtueberspannung 300 .ja) { musterLage with imHochwasserabfluss := .ja } = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.drahtueberspannung 300 .ja) musterLage = .offen ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.drahtueberspannung 301 .ja) musterLage = .befreitNachAbs2 ∧
    bewilligung38 ⟨2026, 1, 1⟩ (.drahtueberspannung 301 .ja) { musterLage with schiffOderFloss := .ja } = .offen := by decide +kernel

/-- Weitere Ausgänge: schon nach § 9 oder § 41, Unterführung, Einbau unter § 127, offene Lagen, frühere Fassung. -/
theorem wrg_bewilligung38_faelle :
    bewilligung38 ⟨2026, 1, 1⟩ .bruecke { musterLage with schonNach9oder41 := .ja } = .schonNach9oder41 ∧
    bewilligung38 ⟨2026, 1, 1⟩ .bruecke { musterLage with schonNach9oder41 := .offen } = .offen ∧
    bewilligung38 ⟨2026, 1, 1⟩ .unterfuehrung musterLage = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ .einbauInStehendesOeffentlichesGewaesser musterLage = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ .einbauInStehendesOeffentlichesGewaesser { musterLage with unter127 := .ja } = .nichtErfasst ∧
    bewilligung38 ⟨2026, 1, 1⟩ .bruecke { musterLage with unter127 := .ja } = .offen ∧
    bewilligung38 ⟨2026, 1, 1⟩ .andereAnlage musterLage = .nichtErfasst ∧
    bewilligung38 ⟨2026, 1, 1⟩ .andereAnlage { musterLage with regionalprogramm := .ja } = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 1, 1⟩ .andereAnlage { musterLage with imHochwasserabfluss := .offen } = .offen ∧
    bewilligung38 ⟨2011, 3, 30⟩ .bruecke musterLage = .offen ∧ bewilligung38 ⟨2011, 3, 31⟩ .bruecke musterLage = .bewilligungNach38 ∧
    massnahmenBeiSchaden .ja .ja = .ja ∧ massnahmenBeiSchaden .nein .ja = .nein := by decide +kernel

/-- § 39: Verbot oben nur bei allen Voraussetzungen; unten ohne Willkür; die Landwirtschaft ist nur ausgenommen, wenn ordnungsmäßig und notwendig.
    Ein gezielter Graben auf einem bewilligten Grundstück bleibt verboten (nicht zwangsläufig), das zwangsläufig vom bewilligten Dach ablaufende Regenwasser nicht. -/
theorem wrg_abfluss39_faelle :
    oberliegerVerboten .ja .ja .ja .nein false .ja = .ja ∧ oberliegerVerboten .ja .ja .nein .nein false .ja = .nein ∧
    oberliegerVerboten .ja .nein .ja .nein false .ja = .nein ∧ oberliegerVerboten .ja .ja .ja .ja false .ja = .nein ∧
    oberliegerVerboten .ja .ja .ja .nein true .ja = .nein ∧ oberliegerVerboten .ja .ja .offen .nein false .ja = .offen ∧
    unterliegerVerboten .ja .ja .nein = .ja ∧ unterliegerVerboten .ja .nein .nein = .nein ∧ unterliegerVerboten .ja .ja .ja = .nein := by decide

/-- § 39 Abs 1 nach VwGH 2002/07/0058: Beim verbauten unteren Grundstück ist das Verbot offen; fehlt schon eine Voraussetzung, bleibt es bei nein. -/
theorem wrg_abfluss39_verbaut :
    oberliegerVerboten .ja .ja .ja .nein false .nein = .offen ∧ oberliegerVerboten .ja .ja .ja .nein false .offen = .offen ∧
    oberliegerVerboten .ja .nein .ja .nein false .nein = .nein ∧ oberliegerVerboten .ja .ja .ja .nein true .nein = .nein := by decide

/-- Die Landwirtschaftsausnahme braucht beides. -/
theorem wrg_landwirtschaft_ausnahme :
    landwirtschaftsAusnahme .ja .ja = .ja ∧ landwirtschaftsAusnahme .ja .nein = .nein ∧ landwirtschaftsAusnahme .nein .ja = .nein := by decide

/-- § 40: 3 ha frei, ein Quadratmeter mehr nicht; 20 l/s und 10 % Neubildung frei, darüber nicht; Altvorhaben ausgenommen. -/
theorem wrg_entwaesserung40_grenzen :
    entwaesserung40 30000 .nein = .keineNachDieserBestimmung ∧ entwaesserung40 30001 .nein = .bewilligungNoetig ∧
    entwaesserung40 100 .ja = .bewilligungNoetig ∧ entwaesserung40 100 .offen = .offen ∧
    tunnelentwaesserung40 .ja 20 0 1000000 false = .keineNachDieserBestimmung ∧ tunnelentwaesserung40 .ja 21 0 1000000 false = .bewilligungNoetig ∧
    tunnelentwaesserung40 .ja 10 100000 1000000 false = .keineNachDieserBestimmung ∧ tunnelentwaesserung40 .ja 10 100001 1000000 false = .bewilligungNoetig ∧
    tunnelentwaesserung40 .ja 50 0 1000000 true = .keineNachDieserBestimmung ∧ tunnelentwaesserung40 .nein 50 0 1000000 false = .keineNachDieserBestimmung ∧
    tunnelentwaesserung40 .offen 50 0 1000000 false = .offen := by decide

/-- § 41: öffentlich stets, privat nur mit möglicher Einwirkung, Uferschutz frei, § 127 nicht. -/
theorem wrg_schutzbau41_faelle :
    bewilligung41 .ja .oeffentlich .nein .nein .nein = .bewilligungNoetig ∧ bewilligung41 .ja .privat .ja .nein .nein = .bewilligungNoetig ∧
    bewilligung41 .ja .privat .nein .nein .nein = .keineNachDieserBestimmung ∧ bewilligung41 .ja .privat .offen .nein .nein = .offen ∧
    bewilligung41 .ja .oeffentlich .nein .ja .nein = .keineNachDieserBestimmung ∧ bewilligung41 .ja .oeffentlich .nein .nein .ja = .ohneBewilligungBefugt ∧
    bewilligung41 .nein .oeffentlich .ja .nein .nein = .keineNachDieserBestimmung ∧ bewilligung41 .offen .oeffentlich .ja .nein .nein = .offen ∧
    bewilligung41 .ja .unbekannt .ja .nein .nein = .bewilligungNoetig ∧ bewilligung41 .ja .unbekannt .nein .nein .nein = .offen ∧
    bewilligung41 .ja .oeffentlich .nein .offen .nein = .offen ∧
    uferschutzOhneBewilligung true true true .nein = .ja ∧ uferschutzOhneBewilligung true true true .ja = .nein ∧
    uferschutzOhneBewilligung false true true .nein = .nein ∧ uferschutzOhneBewilligung true false true .nein = .nein ∧
    uferschutzOhneBewilligung true true false .nein = .nein := by decide

/-- Umgestaltung, Ausführung und Verweise. -/
theorem wrg_schutzbau41_folgen :
    umgestaltungGeschuldet true .ja = .ja ∧ umgestaltungGeschuldet false .ja = .nein ∧ umgestaltungGeschuldet true .nein = .nein ∧
    ausfuehrungOrdnungsgemaess .nein .nein = .ja ∧ ausfuehrungOrdnungsgemaess .ja .nein = .nein ∧ ausfuehrungOrdnungsgemaess .nein .ja = .nein ∧
    anzuwendendeParagraphen false false = [14, 15] ∧ anzuwendendeParagraphen true false = [14, 15, 23, 24] ∧ anzuwendendeParagraphen true true = [14, 15, 23, 24, 29] ∧
    anzuwendendeParagraphen false true = [14, 15, 29] := by decide

/-- Ein Schutzbau ohne Bewilligungspflicht nach § 41 läuft in § 38 weiter: am privaten Gewässer ohne mögliche Einwirkung, aber am Ufer, ist die Bewilligung nach § 38 nötig; die freie Ufersicherung am Ufer ist offen. -/
theorem wrg_schutzbau_mit38 :
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .privat .nein .nein (.bauAnUfer .ja) musterLage = .bewilligungNach38 ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .privat .nein .nein (.bauAnUfer .nein) musterLage = .keine ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .nein (.bauAnUfer .ja) musterLage = .bewilligungNach41 ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .privat .nein .nein (.wirtschaftsbrueckeOderSteg .ja) musterLage = .befreitNachAbs2 ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .privat .nein .nein .andereAnlage { musterLage with imHochwasserabfluss := .ja, schonNach9oder41 := .ja } = .schonNach9oder41 ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .ja (.bauAnUfer .ja) musterLage = .offen ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .ja .andereAnlage musterLage = .ohneBewilligungBefugt ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .ja (.wirtschaftsbrueckeOderSteg .ja) musterLage = .ohneBewilligungBefugt ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .ja .andereAnlage { musterLage with imHochwasserabfluss := .ja, schonNach9oder41 := .ja } = .schonNach9oder41 ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .nein (.bauAnUfer .ja) { musterLage with unter127 := .ja } = .offen ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .oeffentlich .nein .nein .andereAnlage { musterLage with unter127 := .ja } = .keine ∧
    schutzbauMit38 ⟨2026, 1, 1⟩ .ja .privat .offen .nein .andereAnlage musterLage = .offen := by decide +kernel

end AustrianLawLean.WRG.BautenAmWasser38
