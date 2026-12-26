import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichten nach einem Verkehrsunfall (§ 4 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. Die Abfrage zum 1. Juli 2027 liefert denselben Text; eine
künftige Fassung ist nicht bekannt. StVO 1960 (Gesetzesnummer 10011336) § 4: `NOR40214078`.

Zitate (§ 4 StVO, Absatzstruktur wie im Gesetz):
* **Abs 1:** „Alle Personen, deren Verhalten am Unfallsort mit einem Verkehrsunfall in ursächlichem Zusammenhange steht,
  haben a) wenn sie ein Fahrzeug lenken, sofort anzuhalten, b) wenn als Folge des Verkehrsunfalles Schäden für Personen oder
  Sachen zu befürchten sind, die zur Vermeidung solcher Schäden notwendigen Maßnahmen zu treffen, c) an der Feststellung
  des Sachverhaltes mitzuwirken.“
* **Abs 2:** „Sind bei einem Verkehrsunfall Personen verletzt worden, so haben die im Abs. 1 genannten Personen Hilfe zu
  leisten; sind sie dazu nicht fähig, so haben sie unverzüglich für fremde Hilfe zu sorgen. Ferner haben sie die nächste
  Polizeidienststelle sofort zu verständigen. Wenn bei einem Verkehrsunfall, an dem ein Schienenfahrzeug oder ein Omnibus
  des Kraftfahrlinienverkehrs beteiligt ist, sich erst nach dem Wegfahren des Schienenfahrzeuges bzw. des Omnibusses nach
  dem Unfall eine verletzte Person meldet, kann auch das Unternehmen, dem das Schienenfahrzeug bzw. der Omnibus gehört,
  die Polizeidienststelle verständigen.“
* **Abs 3:** „Auch der Zeuge eines Verkehrsunfalles hat, sofern die nach Abs. 2 verpflichteten Personen nicht für
  erforderliche Hilfe sorgen, den verletzten Personen die ihm zumutbare Hilfe zu leisten. Die Hilfeleistung ist
  insbesondere dann nicht zumutbar, wenn sie nur unter erheblicher eigener Gefährdung oder Verletzung anderer wichtiger
  Interessen möglich wäre. Ist der Zeuge zur Hilfeleistung nicht fähig, so hat er unverzüglich für fremde Hilfe zu sorgen.
  Die gleichen Verpflichtungen wie der Zeuge eines Verkehrsunfalles haben auch Personen, die am Ort eines Verkehrsunfalles
  dessen Folgen wahrnehmen, es sei denn, daß nach den Umständen am Unfallsort die eigene Hilfeleistung oder die Besorgung
  fremder Hilfe offensichtlich nicht mehr erforderlich ist.“
* **Abs 4:** „Jedermann ist unter den im Abs. 3 bezeichneten Voraussetzungen verpflichtet, die Herbeiholung einer Hilfe bei
  einem Verkehrsunfall zu ermöglichen.“
* **Abs 5:** „Wenn bei einem Verkehrsunfall nur Sachschaden entstanden ist, haben die im Abs. 1 genannten Personen die
  nächste Polizeidienststelle vom Verkehrsunfall ohne unnötigen Aufschub zu verständigen. Eine solche Verständigung darf
  jedoch unterbleiben, wenn die im Abs. 1 genannten Personen oder jene, in deren Vermögen der Schaden eingetreten ist,
  einander ihren Namen und ihre Anschrift nachgewiesen haben.“
* **Abs 5a:** „Wenn nach einem Verkehrsunfall, bei dem nur Sachschaden entstanden ist, eine der im Abs. 1 genannten
  Personen die nächste Polizeidienststelle von dem Unfall verständigt, obwohl dies im Sinne des Abs. 5 nicht nötig wäre,
  haben die Organe dieser Dienststelle auf Verlangen der betreffenden Person Meldungen über diesen Verkehrsunfall,
  insbesondere über Unfallsort, Unfallszeit, Lichtverhältnisse, Straßenzustand, Unfallsbeteiligte, nähere Unfallsumstände
  und verursachte Schäden, entgegenzunehmen.“
* **Abs 5b (Satz 1 und 2):** „Für Verständigungen nach Abs. 5 und Meldungen gemäß Abs. 5a ist eine Gebühr von 36 Euro
  einzuheben, es sei denn, die Verständigung nach Abs. 5 ist deshalb erfolgt, weil die im Abs. 1 genannten Personen oder
  jene, in deren Vermögen der Schaden eingetreten ist, einander Namen und Anschrift nicht nachweisen konnten. Von der
  Verpflichtung zur Entrichtung dieser Gebühr sind die Gebietskörperschaften, Lenker von Fahrzeugen und Reiter von
  Dienstpferden derselben sowie die Lenker von Rettungs- und Feuerwehrfahrzeugen ausgenommen.“
* **Abs 6:** „Aus einer Verletzung der Hilfeleistungspflicht können keine Ersatzansprüche nach dem bürgerlichen Recht
  abgeleitet werden.“

## Rechtsprechung

Abgefragt mit `ris.py judikatur`: VwGH „StVO 1960 §4“ (1 491 Treffer, die 20 neuesten Rechtssätze im Volltext gelesen), „StVO 1960
§4 Abs5“ mit den Suchworten ‚unnötigen Aufschub‘ (85 Treffer, 10 gelesen) und ‚Sachschaden‘ (179 Treffer, 10 gelesen), ‚StVO
1960 §4 Abs2‘ (247 Treffer, 10 gelesen); OGH (Justiz) „StVO §4“ (40 Treffer, 10 gelesen); VfGH „StVO 1960 §4“ (9 Treffer, alle gelesen; unten B47/71 und B286/65). Die Wortlaute stehen im RIS; hier nur,
was in dem Rechtssatz steht (RS-Nummer, ECLI und Dokumentnummer wie im RIS angegeben).

* **Mitwirkung: nach dem Wortlaut nicht auf Personenschaden beschränkt, aber verfassungskonform auszulegen (VfGH B47/71, 28. 9. 1971, `ECLI:AT:VFGH:1971:B47.1971`;
  B286/65, 15. 3. 1966, `ECLI:AT:VFGH:1966:B286.1966`):** »Weiters ist dem Wortlaut der Gesetzesstelle insbesondere nicht zu entnehmen, daß eine Mitwirkungspflicht an
  der Feststellung des Sachverhaltes nur dann bestünde, wenn ein Personenschaden eingetreten ist.« Und: „Die Mitwirkung kann passiv oder aktiv gestaltet werden.“
  (Beide älter als VwGH Ra 2026/02/0124 und nur Prüfung auf Denkmöglichkeit beziehungsweise verfassungskonforme Auslegung; das Modell folgt der VwGH-Linie unten, der Wortlaut
  bleibt als `mitwirkenWortlaut` neben ihr. Ein Geständniszwang ist nach B286/65 ausgeschlossen, im Modell nicht abgebildet.)
* **Anhalten bei jedem Unfall mit Sachschaden, auch am eigenen Fahrzeug (VwGH Ra 2026/01/0011, 17. 2. 2026,
  `ECLI:AT:VWGH:2026:RA2026010011.L03`, Stammrechtssatz 91/03/0286):** »Die Verpflichtung des Lenkers zum sofortigen Anhalten
  des Fahrzeuges gem § 4 Abs 1 lit a StVO besteht bei jedem Verkehrsunfall mit Personen - oder Sachschaden, und zwar auch, wenn
  bei dem Verkehrsunfall nur sein Fahrzeug beschädigt wurde.« Der Wortlaut des Abs 1 lit a verlangt keinen Schaden; der
  Rechtssatz knüpft die Pflicht an mindestens einen Sachschaden (`pflichten`, Feld `anhalten`).
* **Sachschaden als Tatbildmerkmal, Wissen oder Wissenmüssen (VwGH Ra 2025/02/0149, 18. 9. 2025,
  `ECLI:AT:VWGH:2025:RA2025020149.L01`, Stammrechtssatz 2001/03/0417):** »Voraussetzung für die Anhalte- und Meldepflicht des
  § 4 Abs. 1 lit. a StVO 1960 und des § 4 Abs. 5 leg. cit. ist als objektives Tatbildmerkmal der Eintritt wenigstens eines
  Sachschadens und in subjektiver Hinsicht das Wissen von dem Eintritt eines derartigen Schadens, wobei der Tatbestand schon dann
  gegeben ist, wenn dem Täter objektive Umstände zu Bewusstsein gekommen sind oder bei gehöriger Aufmerksamkeit zu Bewusstsein
  hätten kommen müssen, aus denen er die Möglichkeit eines Verkehrsunfalles mit einer Sachbeschädigung zu erkennen vermochte«.
  Der Rechtssatz nennt keinen Mindestbetrag: Schwellen für „Sachschaden“ gibt es im Modell nicht. Zum selben Maßstab
  Ra 2026/02/0091 (20. 7. 2026, `ECLI:AT:VWGH:2026:RA2026020091.L01`): Es genüge, wenn die Personen »bei gehöriger Aufmerksamkeit den Verkehrsunfall und den ursächlichen Zusammenhang hätten erkennen können«; der »Maßstab der an das Verhalten des Täters zu
  legenden Sorgfaltspflicht ist hierbei umso höher, je riskanter das Fahrmanöver war« (`uebertretungsTatbestand`).
* **Fahrlässigkeit liegt im Nichtbemerken (VwGH Ra 2025/02/0149 `.L02`, Stammrechtssatz Ra 2022/02/0195):** „Für die Annahme der
  fahrlässigen Begehung eines Deliktes gemäß § 4 Abs. 1 lit. a und Abs. 5 StVO 1960 ist nicht die fahrlässige Herbeiführung des
  Verkehrsunfalles, sondern ein fahrlässiges Verhalten, das verhindert, dass dem Täter der Eintritt des Verkehrsunfalles zum
  Bewusstsein gekommen ist, entscheidend.“ Ausparken im Rückwärtsgang: Ra 2026/02/0127 (9. 9. 2026,
  `ECLI:AT:VWGH:2026:RA2026020127.L03`): Der Lenker hat »den Geschehnissen um sein Fahrzeug seine besondere Aufmerksamkeit, und zwar
  sogar durch einen Blick in den Rückspiegel oder nach hinten über die Schulter, zuzuwenden«.
* **Mitwirkung nur bei amtlicher Aufnahme (VwGH Ra 2026/02/0124, 20. 7. 2026, `ECLI:AT:VWGH:2026:RA2026020124.L04`
  [Dokumentnummer `JWR_2026020124_20260720L03`], Stammrechtssatz 99/02/0176):** »Die in § 4 Abs 1 lit c StVO normierte Verpflichtung
  kann sinnvoll nur dann bestehen, wenn es überhaupt zu einer amtlichen Aufnahme des Tatbestandes kommt oder zu kommen hat. Dies
  trifft immer dann zu, wenn es sich um einen Unfall handelt, bezüglich dessen eine Verständigungspflicht im Sinne des § 4 Abs. 2
  StVO besteht; darüber hinaus aber auch, wenn ein am Unfall Beteiligter das Einschreiten eines Organs des öffentlichen Sicherheitsdienstes verlangt oder wenn ein am Unfallsort etwa zufällig anwesendes Sicherheitsorgan aus eigenem Antrieb eine Tatbestandsaufnahme vornimmt oder deren Vornahme veranlasst. Liegt aber unbestritten ein Verkehrsunfall vor, bei dem niemand verletzt wurde und Sachschaden nur am Kraftfahrzeug des Besch selbst eingetreten ist, besteht keine Mitwirkungspflicht im Sinne des § 4 Abs. 1 lit. c legcit«. Dazu `.L05` (Dokumentnummer `…L04`, Stammrechtssatz Ra 2024/02/0212): »Die nach einem Verkehrsunfall mit Sachschaden, bei dem kein Identitätsnachweis erfolgte, bestehende Verständigungspflicht nach § 4 Abs. 5 StVO zieht die Mitwirkungspflicht nach § 4 Abs. 1 lit. c StVO nach sich« (`mitwirken`). Zur Dauer: Ra 2015/02/0177
  (23. 9. 2015): Die Pflicht beinhalte auch die Verpflichtung, „das Eintreffen der Organe des öffentlichen Sicherheitsdienstes
  abzuwarten“, dürfe aber nicht „im Sinne eines ununterbrochenen ‚Verharrens‘ an dieser Stelle“ genommen werden.
* **Namens- und Anschriftsnachweis (VwGH Ra 2026/02/0124 `.L01`, Dokumentnummer `JWR_2026020124_20260720L01`):** »Das Erfordernis
  eines Identitätsnachweises besteht dann nicht, wenn den im § 4 Abs. 1 StVO 1960 genannten Personen oder jenen, in deren Vermögen
  der Schaden eingetreten ist, Vor- und Zuname sowie Anschrift des jeweiligen anderen ohnehin schon bekannt sind. Das setzt aber
  voraus, dass die betreffenden Personen am Unfallort anwesend sind (VwGH 25.3.1994, 93/02/0252). Voraussetzung für die Erbringung
  des Identitätsnachweises ist zudem die persönliche Kontaktaufnahme der beteiligten Personen (VwGH 21.9.1984, 83/02/0411). Der im § 4 Abs. 5 StVO 1960 vorgesehene gegenseitige Nachweis des Namens und der Anschrift zwischen dem Schädiger und dem Geschädigten wird dadurch, dass dem Geschädigten diese Daten durch andere Personen mitgeteilt werden, nicht ersetzt (VwGH 25.2.1987, 85/03/0025).« Das trägt `Nachweis`. Ob ein am Fahrzeug hinterlassener Zettel genügt, sagt kein gelesener Rechtssatz ausdrücklich; die »persönliche Kontaktaufnahme« spricht dagegen, das Modell wertet ihn deshalb als `keiner` (**Anwendung**, nicht Rechtssatz).
* **Ohne unnötigen Aufschub, streng ausgelegt (VwGH 93/02/0269, 24. 11. 1993, `ECLI:AT:VWGH:1993:1993020269.X01`, Stammrechtssatz 92/02/0292):** »Die Auslegung der Gesetzesstelle ‚ohne unnötigen Aufschub‘ hat nach strengen Gesichtspunkten zu erfolgen. Die
  Meldung hat nach Durchführung der am Unfallsort notwendigen, durch das Gebot der Verkehrssicherheit erforderlich erscheinenden
  Maßnahmen oder nach vergeblichem Versuch der Beteiligten, einander ihren Namen und ihre Anschrift nachzuweisen, zu erfolgen«.
  Eine Frist in Minuten nennt kein Rechtssatz; `zeitgerecht` ist deshalb eine Wertung (`verstaendigungErfuellt`).
* **Meldung durch Dritte (VwGH 2003/02/0279, 26. 3. 2004, `ECLI:AT:VWGH:2004:2003020279.X02`, Stammrechtssatz 92/02/0343):** »Die
  Meldepflicht nach § 4 Abs 5 StVO kann unter anderem auch durch einen Dritten erfüllt werden […]; das bedeutet aber nicht, daß die
  Verpflichtung an sich übertragbar wäre […], weshalb der Verpflichtete strafbar bleibt, wenn er sich nicht davon überzeugt, ob der
  Bote auch den Auftrag iSd Gesetzes befolgt hat« (nicht modelliert).
* **Abs 5 gilt nur bei ausschließlichem Sachschaden (VwGH 2004/02/0003, 11. 5. 2004, `ECLI:AT:VWGH:2004:2004020003.X01`):** »Liegt
  aber ein Verkehrsunfall vor, bei dem auch eine Person verletzt wurde, so kommt § 4 Abs. 5 StVO 1960 nicht zur Anwendung.« Das
  bestätigt den Wortlaut („nur Sachschaden“) und steht nur als Quelle hier (`personenschaden_polizei_sofort`).
* **Verständigung nach Abs 2 unabhängig von Schwere und Wunsch (OGH RS0074169 `ECLI:AT:OGH0002:1975:RS0074169`, RS0074194
  `ECLI:AT:OGH0002:1975:RS0074194`):** (`ECLI:AT:OGH0002:1975:RS0074169`) »Die Verständigungspflicht nach § 4 Abs 2 StVO ist unabhängig davon, daß der Verletzte die Verständigung der Polizei wünscht.« und (`ECLI:AT:OGH0002:1975:RS0074194`) »Die Verständigungspflicht besteht auch bei Vorliegen ‚nicht nennenswerter‘
  Verletzungen.« Das ist eine **Präzisierung** des Wortlauts („verletzt“): Es gibt keine Verletzungsschwelle.
* **Keine Rücksicht auf die Geringfügigkeit des Sachschadens (OGH RS0074495 `ECLI:AT:OGH0002:1992:RS0074495`):** Der Rechtssatz betrifft die Obliegenheit des Versicherungsnehmers (Art 6 Abs 2 Z 2 AKIB in Verbindung mit § 4 Abs 5 StVO): »[…] in jedem Fall einer
  wahrgenommenen Verletzung einer Person oder der Beschädigung von fremden Sachgütern ohne jede Rücksicht auf die anscheinende
  Geringfügigkeit dieses Schadens eine Gendarmerieanzeige oder Polizeianzeige zu erstatten.« Für die StVO selbst ist das nur eine
  **Analogie**; es stimmt mit dem VwGH (kein Mindestbetrag) überein. Dazu OGH RS0043520 (`ECLI:AT:OGH0002:1978:RS0043520`): »Die
  Übertretung des § 4 Abs 5 StVO ist für sich allein nicht schon einer Verletzung der Aufklärungspflicht gleichzuhalten«; der
  Versicherer muss einen konkreten Verdacht und die Unbenützbarkeit eines Beweismittels beweisen (Versicherungsrecht, nicht
  modelliert).
* **Hilfeleistung des Zeugen (OGH RS0074172 `ECLI:AT:OGH0002:1976:RS0074172`; Strafrecht):** »Es unterläßt derjenige vorsätzlich die
  erforderliche Hilfe zu leisten, der, obgleich er zumindest mit der objektiv gegebenen Hilfebedürftigkeit des Verletzten ernstlich
  rechnet, annimmt, daß dritte Personen, mögen diese auch nach dem § 95 StGB oder nach dem § 4 Abs 2 StVO gleichfalls zu einer
  Hilfeleistung bzw zur Herbeiholung von Hilfe verpflichtet sein, sich um den Verletzten kümmern werden und dies daher selbst nicht
  tut.« Das betrifft § 94 und § 95 StGB (siehe `StGB.Imstichlassen`); für Abs 3 ist es eine **Analogie**: Der Wortlaut „sofern die nach
  Abs. 2 verpflichteten Personen nicht für erforderliche Hilfe sorgen“ nennt als Voraussetzung, dass andere tatsächlich sorgen, nicht
  dass der Zeuge es nur annimmt (`zeuge`, Parameter `andereSorgen`).
* **Unkenntnis des Gebots entschuldigt nicht (OGH RS0074186 `ECLI:AT:OGH0002:1980:RS0074186`):** »Für die Unkenntnis der Bestimmung des
  § 4 Abs 2 StVO hat grundsätzlich jedermann, sobald er die Lenkung eines Fahrzeuges übernimmt, einzustehen« (im Fall ein noch nicht sechzehnjähriger Lenker eines Motorfahrrades).
* **Verfolgungsschäden (OGH RS0104188 `ECLI:AT:OGH0002:1996:RS0104188`):** »Die Vermeidung von bei der Verfolgung eines
  fahrerflüchtigen unbekannten Lenkers eintretenden Schäden („Verfolgungsschäden“) ist vom Schutzzweck des § 4 StVO noch umfasst.«
  Das ist Schadenersatzrecht (ABGB) und nicht modelliert; zu Abs 6 siehe `ersatzAusHilfeverletzung`.
* **Unfallbericht und Gebühr (VwGH Ra 2024/02/0082, 23. 4. 2026, `ECLI:AT:VWGH:2026:RA2024020082.L01` und `.L06`):** Die Verständigungen nach Abs 5 und Meldungen nach Abs 5a »sind an die nächste Polizeidienststelle zu richten«; aus Abs 5b dritter Satz folge (`ECLI:AT:VWGH:2026:RA2024020082.L00`) »lediglich ein Anspruch der in § 4 Abs. 5b dritter Satz StVO genannten Unfallbeteiligten auf Ausfolgung einer Ausfertigung des Unfallberichts«, kein Anspruch auf Berichtigung (nicht modelliert).

## Spannungen

### Mitwirkung am Unfallort nur dort, wo es zu einer amtlichen Aufnahme kommt
**Art:** Einschränkung

**Wortlaut:** § 4 Abs 1 lit c StVO: „Alle Personen, deren Verhalten am Unfallsort mit einem Verkehrsunfall in ursächlichem
Zusammenhange steht, haben […] c) an der Feststellung des Sachverhaltes mitzuwirken.“ (`NOR40214078`) Der Wortlaut nennt keine
Voraussetzung, die Mitwirkung gilt für „alle Personen“ bei jedem Verkehrsunfall.

**Rechtsprechung:** VwGH Ra 2026/02/0124, 20. 7. 2026 (Stammrechtssatz 99/02/0176): Die Pflicht „kann sinnvoll nur dann bestehen, wenn
es überhaupt zu einer amtlichen Aufnahme des Tatbestandes kommt oder zu kommen hat“; bei Sachschaden nur am eigenen Kraftfahrzeug und
ohne Verletzte „besteht keine Mitwirkungspflicht“.

**Modell:** `mitwirken` folgt der Rechtsprechung, `mitwirkenWortlaut` dem Wortlaut allein; `mitwirken_wortlaut_gegen_vwgh` zeigt den
Unterschied an einem Fremdschaden, bei dem Name und Anschrift ausgetauscht sind und niemand die Polizei ruft.

### Wissen oder Wissenmüssen als Voraussetzung der Pflichten
**Art:** Ergänzung

**Wortlaut:** § 4 Abs 1 StVO „Alle Personen, deren Verhalten am Unfallsort mit einem Verkehrsunfall in ursächlichem Zusammenhange
steht, haben a) wenn sie ein Fahrzeug lenken, sofort anzuhalten“ (`NOR40214078`); der Wortlaut sagt nichts über das Wissen vom
Unfall.

**Rechtsprechung:** VwGH Ra 2025/02/0149, 18. 9. 2025 (Stammrechtssatz 2001/03/0417): Voraussetzung sei „in subjektiver Hinsicht das
Wissen von dem Eintritt eines derartigen Schadens, wobei der Tatbestand schon dann gegeben ist, wenn dem Täter objektive Umstände zu
Bewusstsein gekommen sind oder bei gehöriger Aufmerksamkeit zu Bewusstsein hätten kommen müssen“.

**Modell:** `uebertretungsTatbestand` verlangt neben der Pflicht und ihrer Nichterfüllung die Wertung `kenntnis` (Wissen oder
Wissenmüssen bei gehöriger Aufmerksamkeit); sie bleibt ohne Entscheidung `offen`. `kenntnis_noetig` zeigt, dass ohne sie keine
Übertretung feststeht. Die Rechtssätze sprechen von der „Begründung der … Pflichten“ (Ra 2026/02/0091, mit Verweis auf § 5 VStG:
Anwendungsbereich nicht auf Vorsatz beschränkt) und vom „Tatbestand“ (Ra 2025/02/0149). Das Modell legt `kenntnis` als Voraussetzung
der **Übertretung** (`uebertretungsTatbestand`) und nicht der Pflicht in `pflichten`; das ist eine **Lesart** (der Wortlaut der
Rechtssätze bindet das Wissen auch an die Pflicht), die für die Frage „strafbar ja oder nein“ keinen Unterschied macht.

## Befunde

* **Personenschaden: Hilfe und sofortige Verständigung, nie Abs 5 (`personenschaden_polizei_sofort`):** Ist eine Person verletzt
  (gleich wie schwer, gleich ob sie die Polizei will), so besteht für die Beteiligten die Pflicht zur Hilfe und zur sofortigen
  Verständigung der Polizei (Abs 2, OGH RS0074169, RS0074194); die Verständigung nach Abs 5 ist dann nicht anzuwenden
  (VwGH 2004/02/0003). Das gilt, sobald Verkehrsunfall und ursächlicher Zusammenhang feststehen.
* **Fremder Sachschaden: Verständigung, sofern kein persönlicher Nachweis von Name und Anschrift (`fremdschaden_ohne_nachweis`,
  `fremdschaden_mit_nachweis`):** Wer fremde Sachen beschädigt und niemanden antrifft, muss die Polizei ohne unnötigen Aufschub
  verständigen; haben die Beteiligten einander persönlich Namen und Anschrift nachgewiesen, entfällt das (Abs 5). Datenübermittlung
  durch Dritte genügt nicht (`nachweis_nur_persoenlich`).
* **Eigenschaden: Anhalten ja, Mitwirkung nein (`eigenschaden_anhalten_ohne_mitwirkung`):** Nur am eigenen Fahrzeug entstandener
  Schaden löst nach VwGH die Anhaltepflicht aus, aber keine Mitwirkungspflicht; ob eine Meldepflicht nach Abs 5 besteht, entscheidet
  das Modell nicht (kein gelesener Rechtssatz sagt es; Ergebnis `offen`).
* **Wer nicht ursächlich beteiligt ist oder bei einem Vorfall ohne Verkehrsunfall hat keine Pflichten des Abs 1, 2 und 5
  (`unbeteiligt_keine_pflichten`):** Ob Verkehrsunfall und Ursächlichkeit vorliegen, sind Wertungen; steht eine davon als `nein`
  fest, gibt es keine Pflicht; sind beide offen, bleibt jede Pflicht offen (`ohne_wertung_nichts_festgestellt`).
* **Der Zeuge hilft nur nachrangig und zumutbar (`zeuge_beispiele`):** Sorgen die Beteiligten für Hilfe, hat der Zeuge keine
  Pflicht; sonst muss er zumutbare Hilfe leisten oder, wenn er nicht fähig ist, fremde Hilfe holen. Ist die Hilfe unzumutbar
  (erhebliche eigene Gefährdung, verletzte wichtige Interessen oder ein sonstiger Grund, denn die Aufzählung ist nur „insbesondere“),
  sagt Abs 3 über das Holen fremder Hilfe nichts (`hilfeNichtZumutbar`).
* **Die Gebühr beträgt 36 Euro und entfällt bei nicht möglichem Nachweis (`gebuehr_beispiele`):** Wer die Polizei bei einem
  Parkschaden ruft, weil niemand Name und Anschrift nachweisen konnte, zahlt nichts; wer freiwillig meldet, obwohl der Nachweis
  gelang, zahlt 3 600 Cent; die genannten Stellen sind befreit.

**Annahmen:** (1) Die Rechtsfolge ist hier die Pflicht, nicht die Strafe; die Strafen des § 99 StVO folgen im zweiten Lauf (nicht
modelliert). (2) „Verkehrsunfall“ und „ursächlicher Zusammenhang“ sind Wertungen des Aufrufers, `kenntnis` ist die Wertung nach der
Rechtsprechung zum Wissen und Wissenmüssen. (3) Ein Sachschaden hat keine Mindesthöhe (VwGH Ra 2025/02/0149). (4) Satz 3 des Abs 3
(Zeuge nicht fähig, fremde Hilfe zu holen) gilt im Rahmen von Satz 1, also nur, wenn nicht schon andere für Hilfe sorgen (Lesart des
Zusammenhangs, kein Rechtssatz). (5) Ein Zettel mit Name und Anschrift am fremden Fahrzeug gilt nicht als Nachweis
(`Nachweis.zettelAmFahrzeug`): **Lesart** des Wortlauts „einander … nachgewiesen“ in Verbindung mit der Rechtsprechung zur persönlichen
Kontaktaufnahme; kein gelesener Rechtssatz sagt es ausdrücklich. (6) Die Ausnahme „offensichtlich nicht mehr erforderlich“ in Abs 3
Satz 4 nennt der Wortlaut nur für Personen, die die Folgen wahrnehmen; für den Zeugen liefert das Modell `offen`. (7) Die Abs-5-Frage
beim Schaden nur am eigenen Fahrzeug bleibt `offen`: Die Mitwirkung entfällt dort nach dem Rechtssatz, die Verständigung nach Abs 5
„zieht“ die Mitwirkung aber „nach sich“ (Ra 2024/02/0212); beides zusammen spricht eher dafür, dass Abs 5 beim reinen Eigenschaden
nicht gilt, entschieden ist es nicht.

## Nicht modelliert

* @nicht-modelliert 10011336/p4/abs5b/satz3: Bericht auf Wunsch gegen die Gebühr; keine eigene Berechnung.
* @nicht-modelliert 10011336/p4/abs5b/satz4: Vorschreibung der Gebühr durch Bescheid.
* @nicht-modelliert 10011336/p4/abs5b/satz5: Wem die Gebühr zufließt.
* Strafrahmen und Strafbarkeit (§ 99 StVO, zweiter Lauf von AP 178), Anschluss an das Strafrecht außer dem Hinweis auf
  `StGB.Imstichlassen`, Zeugenpflichten nach § 95 StGB, Verschulden im Einzelnen (§ 5 VStG, Entschuldigungsgründe wie Schock,
  VwGH 2002/03/0112), Beweisfragen (Gutachten über Wahrnehmbarkeit, Ra 2020/02/0249).
* Der Begriff „Verkehrsunfall“ (im Gesetz nicht umschrieben), die Frage, wer „Unfallsort“, „Polizeidienststelle“ (nächste) und
  „Hilfe leisten“ im Einzelnen ist, die Meldung durch Dritte (VwGH 2003/02/0279), die Unfallmeldung an Versicherer (OGH, Versicherungsrecht)
  und die Pflicht zur Hilfeleistung bei Gefahr für den Helfer über die Wertung hinaus.
* Der Unfallbericht und der Anspruch darauf (Abs 5b Satz 3 bis 6), die Vorschreibung der Gebühr durch die Behörde, die Folgen der
  Fahrerflucht für die Lenkberechtigung (§ 7 FSG, zweiter Lauf und AP 179), die Lenkerauskunft nach § 103 Abs 2 KFG (siehe
  `KFG.Lenkerauskunft` und `Faelle.Unfallflucht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 StVO (Abs 1–6), VwGH Ra 2026/01/0011, Ra 2025/02/0149, Ra 2026/02/0124, 93/02/0269, 2004/02/0003, OGH RS0074169, RS0074194, RS0074495 | `personenschaden_polizei_sofort`, `fremdschaden_ohne_nachweis`, `mitwirken_wortlaut_gegen_vwgh`, `unbeteiligt_keine_pflichten`, `zeuge_beispiele`, `gebuehr_beispiele`

namespace AustrianLawLean.StVO.Unfall

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Sachverhalt: Schaden und Nachweis -/

/-- Welcher Schaden beim Verkehrsunfall entstanden ist (aus Sicht einer beteiligten Person). Es gibt keine Mindesthöhe
    (VwGH Ra 2025/02/0149: „wenigstens eines Sachschadens“). `person`: eine Person ist verletzt, gleich wie schwer, mit oder
    ohne Sachschaden (OGH RS0074194); `fremderSach`: nur Sachschaden, auch an Sachen anderer; `nurEigener`: Sachschaden nur
    am eigenen Fahrzeug oder in eigenem Vermögen. -/
inductive Schaden where
  | keiner
  | nurEigener
  | fremderSach
  | person
  deriving DecidableEq, Repr

/-- Abs 5 Satz 2: ob die Beteiligten „einander ihren Namen und ihre Anschrift nachgewiesen“ haben (VwGH Ra 2026/02/0124 `.L01`). -/
inductive Nachweis where
  /-- Kein Nachweis (etwa der Geschädigte ist nicht anwesend und niemand sonst da). -/
  | keiner
  /-- Ein Zettel mit Name und Anschrift am Fahrzeug des Geschädigten. **Lesart** (kein Rechtssatz): Er ist kein „einander … nachgewiesen“, weil die Rechtsprechung die persönliche Kontaktaufnahme verlangt (VwGH Ra 2026/02/0124 `.L01`, 83/02/0411). -/
  | zettelAmFahrzeug
  /-- Einander persönlich nachgewiesen. -/
  | gegenseitig
  /-- Name und Anschrift waren ohnehin bekannt und die Personen sind am Unfallort anwesend. -/
  | bekanntUndAnwesend
  /-- Dem Geschädigten nur durch andere Personen mitgeteilt (ersetzt den Nachweis nicht). -/
  | nurDurchDritte
  deriving DecidableEq, Repr

/-- Abs 5 Satz 2 mit VwGH Ra 2026/02/0124 `.L01`: Der Nachweis genügt nur, wenn er persönlich erfolgt oder die Daten bei
    Anwesenheit ohnehin bekannt sind. -/
def nachweisGenuegt : Nachweis → Bool
  | .keiner => false
  | .zettelAmFahrzeug => false
  | .gegenseitig => true
  | .bekanntUndAnwesend => true
  | .nurDurchDritte => false

/-- Der Sachverhalt aus Sicht einer Person, deren Pflichten gefragt sind. Wertungen haben die Voreinstellung `offen`
    (nicht entschieden); die übrigen Angaben sind Tatsachen ohne Voreinstellung. -/
structure Sachverhalt where
  /-- Abs 1: Der Vorfall ist ein Verkehrsunfall (der Begriff steht nicht im Gesetz; Wertung). -/
  verkehrsunfall : Wertung := .offen
  /-- Abs 1: Das Verhalten der Person am Unfallsort steht mit dem Verkehrsunfall in ursächlichem Zusammenhang (Wertung). -/
  ursaechlich : Wertung := .offen
  /-- Abs 1 lit b: Als Folge des Unfalls sind Schäden für Personen oder Sachen zu befürchten (Prognose; Wertung). -/
  weitereSchaeden : Wertung := .offen
  /-- Abs 1 lit a: Die Person lenkt ein Fahrzeug (auch ein Fahrrad). -/
  lenker : Bool
  /-- Welcher Schaden entstanden ist. -/
  schaden : Schaden
  /-- Abs 5 Satz 2: Was die Beteiligten einander an Namen und Anschrift nachgewiesen haben. -/
  nachweis : Nachweis
  /-- VwGH Ra 2026/02/0124 `.L04`: Ein Beteiligter verlangt das Einschreiten eines Organs des öffentlichen Sicherheitsdienstes oder
      ein zufällig anwesendes Organ nimmt den Unfall von sich aus auf. -/
  amtlicheAufnahme : Bool
  deriving Repr

/-- Abs 1: Die Person gehört zu den „Alle[n] Personen, deren Verhalten am Unfallsort mit einem Verkehrsunfall in ursächlichem
    Zusammenhange steht“: Kleene-„und“ der beiden Wertungen. -/
def Sachverhalt.beteiligt (s : Sachverhalt) : Wertung := und s.verkehrsunfall s.ursaechlich

/-! ## Die Pflichten der Beteiligten (Abs 1, 2 und 5) -/

/-- Welche Pflichten die Person trifft. Jedes Feld ist eine `Wertung`: `ja` heißt, die Pflicht trifft sie; `nein`, sie trifft
    sie nicht; `offen`, das Modell entscheidet nicht, weil eine Wertung offen ist (nie „keine Pflicht“). -/
structure Pflichten where
  /-- Abs 1 lit a: sofort anhalten. -/
  anhalten : Wertung
  /-- Abs 1 lit b: die zur Vermeidung weiterer Schäden notwendigen Maßnahmen treffen. -/
  massnahmen : Wertung
  /-- Abs 1 lit c: an der Feststellung des Sachverhalts mitwirken (nach VwGH nur bei amtlicher Aufnahme). -/
  mitwirken : Wertung
  /-- Abs 2 Satz 1: Hilfe leisten, sonst unverzüglich für fremde Hilfe sorgen. -/
  hilfe : Wertung
  /-- Abs 2 Satz 2: die nächste Polizeidienststelle sofort verständigen. -/
  polizeiSofort : Wertung
  /-- Abs 5 Satz 1: die nächste Polizeidienststelle ohne unnötigen Aufschub verständigen. -/
  polizeiOhneAufschub : Wertung
  deriving DecidableEq, Repr

/-- Abs 1 lit c nur nach dem Wortlaut: Mitwirkung ist Pflicht jeder beteiligten Person, ohne weitere Voraussetzung. -/
def mitwirkenWortlaut (s : Sachverhalt) : Wertung := s.beteiligt

/-- Abs 1 lit c mit VwGH Ra 2026/02/0124 (`.L04`, `.L05`): Die Mitwirkung besteht nur, wenn es zu einer amtlichen Aufnahme kommt oder
    zu kommen hat, das heißt bei Personenschaden (Verständigungspflicht nach Abs 2), bei Fremdschaden ohne genügenden Nachweis
    (Verständigungspflicht nach Abs 5) oder wenn ein Beteiligter das Einschreiten eines Organs verlangt oder ein Organ von sich aus
    aufnimmt (`amtlicheAufnahme`). Bei Sachschaden nur am eigenen Fahrzeug besteht sie nicht.
    * @key 10011336/p4/abs1/litc -/
def mitwirken (s : Sachverhalt) : Wertung :=
  und s.beteiligt
    (match s.schaden with
     | .keiner => nein
     | .nurEigener => nein
     | .fremderSach => ofBool (!nachweisGenuegt s.nachweis || s.amtlicheAufnahme)
     | .person => ja)

/-- Die Pflichten der Beteiligten nach Abs 1, 2 und 5 (Rechtsprechung: Anhalten bei jedem Unfall mit Sachschaden, VwGH
    Ra 2026/01/0011; Abs 5 nur bei ausschließlichem Sachschaden, VwGH 2004/02/0003). Bei Sachschaden nur am eigenen Fahrzeug
    liefert die Verständigung nach Abs 5 `offen` (kein gelesener Rechtssatz entscheidet sie). Wer kein Fahrzeug lenkt, hat die
    Anhaltepflicht nicht.
    * @key 10011336/p4/abs1/satz1
    * @key 10011336/p4/abs1/lita
    * @key 10011336/p4/abs1/litb
    * @key 10011336/p4/abs2/satz1
    * @key 10011336/p4/abs2/satz2
    * @key 10011336/p4/abs5/satz1
    * @key 10011336/p4/abs5/satz2 -/
def pflichten (s : Sachverhalt) : Pflichten where
  anhalten := und s.beteiligt (ofBool (s.lenker && s.schaden != .keiner))
  massnahmen := und s.beteiligt s.weitereSchaeden
  mitwirken := mitwirken s
  hilfe := und s.beteiligt (ofBool (s.schaden == .person))
  polizeiSofort := und s.beteiligt (ofBool (s.schaden == .person))
  polizeiOhneAufschub :=
    und s.beteiligt
      (match s.schaden with
       | .fremderSach => ofBool (!nachweisGenuegt s.nachweis)
       | .nurEigener => offen
       | _ => nein)

/-- Abs 1 und 2: Wer nicht ursächlich beteiligt ist oder wessen Fall kein Verkehrsunfall ist (eines von beiden steht fest), hat keine
    der Pflichten des Abs 1, 2 und 5, gleich wie die übrigen Umstände sind. Zeugen und Personen, die Folgen wahrnehmen, haben
    eigene Pflichten (`zeuge`). -/
theorem unbeteiligt_keine_pflichten (s : Sachverhalt) (h : s.verkehrsunfall = .nein ∨ s.ursaechlich = .nein) :
    (pflichten s).anhalten = nein ∧ (pflichten s).massnahmen = nein ∧ (pflichten s).mitwirken = nein ∧
    (pflichten s).hilfe = nein ∧ (pflichten s).polizeiSofort = nein ∧ (pflichten s).polizeiOhneAufschub = nein := by
  have u : ∀ x : Wertung, und nein x = nein := fun x => by cases x <;> rfl
  have u' : ∀ x : Wertung, und x nein = nein := fun x => by cases x <;> rfl
  have hb : s.beteiligt = nein := by
    rcases h with h | h
    · simp only [Sachverhalt.beteiligt, h, u]
    · simp only [Sachverhalt.beteiligt, h, u']
  simp [pflichten, mitwirken, hb, u]

/-- Beispiel für `unbeteiligt_keine_pflichten` (die Annahme ist erfüllbar, in beiden Fällen): Ein Unfall mit Personenschaden, an dem
    die Person nicht ursächlich beteiligt war; und ein Vorfall, der kein Verkehrsunfall ist. -/
example :
    (pflichten { verkehrsunfall := .ja, ursaechlich := .nein, lenker := true, schaden := .person, nachweis := .keiner,
                 amtlicheAufnahme := false }).polizeiSofort = nein ∧
    (pflichten { verkehrsunfall := .nein, ursaechlich := .ja, lenker := true, schaden := .person, nachweis := .keiner,
                 amtlicheAufnahme := false }).polizeiSofort = nein := by
  decide

/-- Befund (Abs 2, OGH RS0074169 und RS0074194, VwGH 2004/02/0003): Ist eine Person verletzt und steht fest, dass ein Verkehrsunfall
    vorliegt und die Person ursächlich beteiligt ist, so trifft sie die Pflicht zur Hilfe und zur sofortigen Verständigung der
    Polizei. Die Verständigung nach Abs 5 ist nicht anzuwenden; der Nachweis von Name und Anschrift ändert nichts. -/
theorem personenschaden_polizei_sofort (s : Sachverhalt) (h1 : s.verkehrsunfall = .ja) (h2 : s.ursaechlich = .ja)
    (h3 : s.schaden = .person) :
    (pflichten s).hilfe = ja ∧ (pflichten s).polizeiSofort = ja ∧ (pflichten s).polizeiOhneAufschub = nein := by
  simp [pflichten, Sachverhalt.beteiligt, h1, h2, h3, und, ofBool]

/-- Nicht-Leerheit von `personenschaden_polizei_sofort`: Ein Fußgänger wird leicht verletzt, der Lenker hat Name und Anschrift
    angegeben, die Polizei will niemand; die Pflichten bestehen trotzdem. -/
example :
    pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .person, nachweis := .gegenseitig,
                amtlicheAufnahme := false } =
      { anhalten := ja, massnahmen := offen, mitwirken := ja, hilfe := ja, polizeiSofort := ja, polizeiOhneAufschub := nein } := by
  decide

/-- Befund (Abs 5): Bei fremdem Sachschaden ohne Nachweis von Name und Anschrift (niemand angetroffen) besteht die Pflicht, die
    Polizei ohne unnötigen Aufschub zu verständigen, ebenso bei bloßer Mitteilung durch Dritte; die Mitwirkung folgt (Ra 2024/02/0212). -/
theorem fremdschaden_ohne_nachweis :
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .keiner,
                 amtlicheAufnahme := false }).polizeiOhneAufschub = ja ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .nurDurchDritte,
                 amtlicheAufnahme := false }).polizeiOhneAufschub = ja ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .keiner,
                 amtlicheAufnahme := false }).mitwirken = ja ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .keiner,
                 amtlicheAufnahme := false }).hilfe = nein := by
  decide

/-- Befund (Abs 5 Satz 2): Haben die Beteiligten einander persönlich Namen und Anschrift nachgewiesen (oder waren sie ohnehin
    bekannt und die Personen anwesend), entfällt die Verständigung; angehalten werden musste trotzdem. -/
theorem fremdschaden_mit_nachweis :
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .gegenseitig,
                 amtlicheAufnahme := false }).polizeiOhneAufschub = nein ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach,
                 nachweis := .bekanntUndAnwesend, amtlicheAufnahme := false }).polizeiOhneAufschub = nein ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach, nachweis := .gegenseitig,
                 amtlicheAufnahme := false }).anhalten = ja := by
  decide

/-- Befund (VwGH Ra 2026/02/0124 `.L01`): Nur der persönliche Nachweis und die bekannte Anwesenheit befreien; kein Nachweis und
    Mitteilung durch Dritte nicht. Der Zettel am Fahrzeug genügt in der **Lesart** des Modells nicht (kein Rechtssatz; siehe Annahme 5). -/
theorem nachweis_nur_persoenlich :
    nachweisGenuegt .gegenseitig = true ∧ nachweisGenuegt .bekanntUndAnwesend = true ∧
    nachweisGenuegt .keiner = false ∧ nachweisGenuegt .nurDurchDritte = false ∧
    nachweisGenuegt .zettelAmFahrzeug = false := by
  decide

/-- Befund (VwGH Ra 2026/01/0011, Ra 2026/02/0124 `.L04`): Bei Sachschaden nur am eigenen Fahrzeug muss der Lenker anhalten, hat
    aber keine Mitwirkungspflicht; die Verständigung nach Abs 5 ist offen. Ohne jeden Schaden gibt es auch die Anhaltepflicht
    nicht (VwGH Ra 2025/02/0149: Sachschaden als Tatbildmerkmal). -/
theorem eigenschaden_anhalten_ohne_mitwirkung :
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .nurEigener, nachweis := .keiner,
                 amtlicheAufnahme := false }).anhalten = ja ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .nurEigener, nachweis := .keiner,
                 amtlicheAufnahme := false }).mitwirken = nein ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .nurEigener, nachweis := .keiner,
                 amtlicheAufnahme := false }).polizeiOhneAufschub = offen ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .keiner, nachweis := .keiner,
                 amtlicheAufnahme := false }).anhalten = nein := by
  decide

/-- Wer kein Fahrzeug lenkt (etwa ein beteiligter Fußgänger), hat die Anhaltepflicht nach Abs 1 lit a nicht, wohl aber die
    Pflichten zu Hilfe und Verständigung. -/
theorem fussgaenger_nicht_anhalten :
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := false, schaden := .person, nachweis := .keiner,
                 amtlicheAufnahme := false }).anhalten = nein ∧
    (pflichten { verkehrsunfall := .ja, ursaechlich := .ja, lenker := false, schaden := .person, nachweis := .keiner,
                 amtlicheAufnahme := false }).polizeiSofort = ja := by
  decide

/-- Befund (Spannung, VwGH Ra 2026/02/0124): Der Wortlaut des Abs 1 lit c verpflichtet alle Beteiligten zur Mitwirkung, die
    Rechtsprechung nur bei amtlicher Aufnahme. Bei einem Fremdschaden, bei dem die Beteiligten Name und Anschrift ausgetauscht
    haben und niemand die Polizei ruft, besteht nach dem Wortlaut die Mitwirkungspflicht, nach der Rechtsprechung nicht; ruft
    ein Beteiligter die Polizei, besteht sie nach beiden. Nach der Rechtsprechung ist die Pflicht nie weiter als nach dem Wortlaut. -/
theorem mitwirken_wortlaut_gegen_vwgh :
    let s : Sachverhalt := { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach,
                              nachweis := .gegenseitig, amtlicheAufnahme := false }
    mitwirkenWortlaut s = ja ∧ mitwirken s = nein ∧ mitwirken { s with amtlicheAufnahme := true } = ja := by
  decide

/-- Die Rechtsprechung zur Mitwirkung ist nie weiter als der Wortlaut: Besteht die Pflicht nach `mitwirken`, so auch nach
    `mitwirkenWortlaut`. -/
theorem mitwirken_enger_als_wortlaut (s : Sachverhalt) (h : mitwirken s = ja) : mitwirkenWortlaut s = ja := by
  unfold mitwirken at h
  unfold mitwirkenWortlaut
  generalize s.beteiligt = b at *
  generalize (match s.schaden with
     | .keiner => nein
     | .nurEigener => nein
     | .fremderSach => ofBool (!nachweisGenuegt s.nachweis || s.amtlicheAufnahme)
     | .person => ja) = x at *
  cases b <;> cases x <;> simp_all [und]

/-- Nicht-Leerheit von `mitwirken_enger_als_wortlaut`: Die Annahme `mitwirken s = ja` ist erfüllbar (Personenschaden). -/
example : mitwirken { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .person, nachweis := .keiner,
                      amtlicheAufnahme := false } = ja := by
  decide

/-- Befund (Wertungen): Ohne Entscheidung, ob ein Verkehrsunfall vorliegt und die Person ursächlich beteiligt ist, steht keine
    Pflicht fest, die vom Unfall abhängt: bei Personenschaden bleiben Hilfe und Verständigung `offen` (nicht „keine Pflicht“). -/
theorem ohne_wertung_nichts_festgestellt :
    (pflichten { lenker := true, schaden := .person, nachweis := .keiner, amtlicheAufnahme := false }).hilfe = offen ∧
    (pflichten { lenker := true, schaden := .person, nachweis := .keiner, amtlicheAufnahme := false }).polizeiSofort = offen ∧
    (pflichten { lenker := true, schaden := .fremderSach, nachweis := .keiner, amtlicheAufnahme := false }).polizeiOhneAufschub
      = offen := by
  decide

/-- **Satz (bestimmt bleibt bestimmt):** Steht schon bei offenem Verkehrsunfall fest, dass die Person nicht ursächlich beteiligt
    ist, hat jede Entscheidung des Begriffs „Verkehrsunfall“ dieselben Pflichten zur Folge. -/
theorem unbeteiligt_unabhaengig_vom_unfallbegriff (s : Sachverhalt) (w : Wertung) (h : s.ursaechlich = .nein) :
    pflichten { s with verkehrsunfall := w } = pflichten s := by
  have h1 := unbeteiligt_keine_pflichten s (Or.inr h)
  have h2 := unbeteiligt_keine_pflichten { s with verkehrsunfall := w } (Or.inr h)
  obtain ⟨a1, a2, a3, a4, a5, a6⟩ := h1
  obtain ⟨b1, b2, b3, b4, b5, b6⟩ := h2
  cases hp : pflichten { s with verkehrsunfall := w }
  cases hq : pflichten s
  simp_all

/-! ## Zeugen und Personen, die die Folgen wahrnehmen (Abs 3 und 4) -/

/-- Wer nach Abs 3 verpflichtet sein kann. -/
inductive ZeugenArt where
  /-- Abs 3 Satz 1: der Zeuge eines Verkehrsunfalls. -/
  | zeuge
  /-- Abs 3 Satz 4: eine Person, die am Ort des Unfalls dessen Folgen wahrnimmt. -/
  | folgenWahrnehmend
  deriving DecidableEq, Repr

/-- Was Abs 3 vom Zeugen verlangt. -/
inductive ZeugenPflicht where
  /-- Es ist niemand verletzt: Abs 3 verlangt Hilfe „den verletzten Personen“. -/
  | keineVerletzten
  /-- Abs 3 Satz 4 Halbsatz 2: Hilfe oder fremde Hilfe ist offensichtlich nicht mehr erforderlich. -/
  | offensichtlichNichtErforderlich
  /-- Abs 3 Satz 1: Die nach Abs 2 Verpflichteten sorgen für erforderliche Hilfe. -/
  | andereSorgenFuerHilfe
  /-- Abs 3 Satz 3: Der Zeuge ist zur Hilfe nicht fähig und muss unverzüglich für fremde Hilfe sorgen. -/
  | fremdeHilfeHolen
  /-- Abs 3 Satz 1: Er muss die ihm zumutbare Hilfe leisten. -/
  | zumutbareHilfeLeisten
  /-- Abs 3 Satz 2: Die Hilfe ist nicht zumutbar; Satz 3 knüpft die Pflicht, fremde Hilfe zu holen, nur an die Unfähigkeit. -/
  | hilfeNichtZumutbar
  /-- Das Modell entscheidet nicht: die Zumutbarkeit ist offen, oder der Zeuge (nicht die Person, die nur die Folgen wahrnimmt)
      beruft sich darauf, dass Hilfe „offensichtlich nicht mehr erforderlich“ ist (Abs 3 Satz 4 Halbsatz 2 nennt die Ausnahme nur
      für Personen, die Folgen wahrnehmen; ob sie auch für den Zeugen gilt, ist offen, siehe Annahme 6). -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2: Die Hilfeleistung ist „insbesondere dann nicht zumutbar, wenn sie nur unter erheblicher eigener Gefährdung oder
    Verletzung anderer wichtiger Interessen möglich wäre“. Die beiden genannten Gründe sind **nicht abschließend** („insbesondere“):
    `erheblicheGefaehrdung`: eigene Gefährdung; `wichtigeInteressen`: Wertung, ob andere wichtige Interessen verletzt würden;
    `sonstigeGruende`: Wertung, ob ein weiterer, im Gesetz nicht genannter Grund die Hilfe unzumutbar macht (der Aufrufer
    entscheidet; `nein` heißt hier: kein weiterer Grund festgestellt (das allein heißt nicht, dass die Hilfe zumutbar ist)).
    * @key 10011336/p4/abs3/satz2 -/
def zumutbar (erheblicheGefaehrdung : Wertung) (wichtigeInteressen : Wertung) (sonstigeGruende : Wertung) : Wertung :=
  nicht (oder erheblicheGefaehrdung (oder wichtigeInteressen sonstigeGruende))

/-- Abs 3 Satz 1 bis 4: Die Pflicht des Zeugen, in dieser Reihenfolge: keine Verletzten, offensichtlich nicht mehr erforderlich
    (nur bei Personen, die die Folgen wahrnehmen), andere sorgen für Hilfe, nicht fähig (fremde Hilfe holen), sonst nach der
    Wertung `zumutbar`. Ob Satz 3 auch gilt, wenn andere schon sorgen, ist eine Lesart des Zusammenhangs (siehe Annahmen im Kopf).
    Beim Zeugen mit „offensichtlich nicht mehr erforderlich“ liefert das Modell `offen` (der Wortlaut nennt die Ausnahme nur für
    Personen, die die Folgen wahrnehmen).
    * @key 10011336/p4/abs3/satz1
    * @key 10011336/p4/abs3/satz3
    * @key 10011336/p4/abs3/satz4 -/
def zeuge (art : ZeugenArt) (verletzte : Bool) (offensichtlichNichtErforderlich : Bool) (andereSorgen : Bool)
    (faehig : Bool) (zumutbarW : Wertung) : ZeugenPflicht :=
  if !verletzte then .keineVerletzten
  else if art == .folgenWahrnehmend && offensichtlichNichtErforderlich then .offensichtlichNichtErforderlich
  else if art == .zeuge && offensichtlichNichtErforderlich then .offen
  else if andereSorgen then .andereSorgenFuerHilfe
  else if !faehig then .fremdeHilfeHolen
  else match zumutbarW with
    | ja => .zumutbareHilfeLeisten
    | nein => .hilfeNichtZumutbar
    | offen => .offen

/-- Abs 4: „Jedermann ist unter den im Abs. 3 bezeichneten Voraussetzungen verpflichtet, die Herbeiholung einer Hilfe […] zu
    ermöglichen.“ Er gilt, wo Abs 3 eine Hilfe oder fremde Hilfe verlangt; ist die Hilfe nicht zumutbar oder die Zumutbarkeit
    offen, ist Abs 4 `offen` (die Voraussetzung „zumutbar“ bezieht sich im Wortlaut auf die Hilfe, nicht auf das Ermöglichen).
    * @key 10011336/p4/abs4 -/
def ermoeglichen : ZeugenPflicht → Wertung
  | .zumutbareHilfeLeisten => ja
  | .fremdeHilfeHolen => ja
  | .hilfeNichtZumutbar => offen
  | .offen => offen
  | _ => nein

/-- Befund (Abs 3): Alle Ausgänge von `zeuge`: keine Verletzten; offensichtlich nichts mehr zu tun (nur bei Personen, die die
    Folgen wahrnehmen; beim Zeugen bleibt es `offen`); die Beteiligten sorgen; nicht fähig; zumutbar; nicht zumutbar; offen. -/
theorem zeuge_beispiele :
    zeuge .zeuge false false false true ja = .keineVerletzten ∧
    zeuge .folgenWahrnehmend true true false true ja = .offensichtlichNichtErforderlich ∧
    zeuge .zeuge true true false true ja = .offen ∧
    zeuge .zeuge true false true true ja = .andereSorgenFuerHilfe ∧
    zeuge .zeuge true false false false ja = .fremdeHilfeHolen ∧
    zeuge .zeuge true false false true ja = .zumutbareHilfeLeisten ∧
    zeuge .zeuge true false false true nein = .hilfeNichtZumutbar ∧
    zeuge .zeuge true false false true offen = .offen := by
  decide

/-- Befund (Abs 3 Satz 2): Erhebliche eigene Gefährdung, verletzte wichtige Interessen oder ein sonstiger Grund macht die Hilfe
    unzumutbar, gleich wie die anderen Gründe stehen; sind alle drei Gründe verneint, ist sie zumutbar; ist einer offen und
    keiner bejaht, bleibt die Zumutbarkeit offen. -/
theorem zumutbar_beispiele :
    zumutbar ja nein nein = nein ∧ zumutbar ja offen offen = nein ∧ zumutbar nein ja nein = nein ∧
    zumutbar nein nein ja = nein ∧ zumutbar nein nein nein = ja ∧ zumutbar nein offen nein = offen ∧
    zumutbar nein nein offen = offen ∧ zumutbar offen nein nein = offen := by
  decide

/-- Befund (Abs 4 mit Abs 3): Wo Abs 3 Hilfe oder fremde Hilfe verlangt, besteht die Pflicht, die Herbeiholung zu ermöglichen;
    wo andere schon sorgen oder niemand verletzt ist, nicht. -/
theorem ermoeglichen_beispiele :
    ermoeglichen (zeuge .zeuge true false false true ja) = ja ∧
    ermoeglichen (zeuge .zeuge true false false false ja) = ja ∧
    ermoeglichen (zeuge .zeuge true false true true ja) = nein ∧
    ermoeglichen (zeuge .zeuge false false false true ja) = nein ∧
    ermoeglichen (zeuge .zeuge true false false true nein) = offen := by
  decide

/-! ## Erfüllung der Verständigung, Wissen und Übertretung -/

/-- Abs 2 Satz 2 und Abs 5 Satz 1: Wurde die Polizei verständigt, und zwar „sofort“ (Abs 2) beziehungsweise „ohne unnötigen
    Aufschub“ (Abs 5)? Der Zeitpunkt ist eine Wertung (VwGH 93/02/0269: strenge Auslegung, nach den notwendigen Maßnahmen am
    Unfallsort oder vergeblichem Nachweisversuch); eine Frist in Minuten nennt kein Rechtssatz. Ohne Verständigung `nein`. -/
def verstaendigungErfuellt (verstaendigt : Bool) (zeitgerecht : Wertung) : Wertung :=
  if verstaendigt then zeitgerecht else nein

/-- Tatbestand einer Übertretung der Pflicht: Die Pflicht besteht, sie ist nicht erfüllt, und die Person wusste vom Unfall oder
    hätte es bei gehöriger Aufmerksamkeit wissen müssen (`kenntnis`, VwGH Ra 2025/02/0149 und Ra 2026/02/0091). Kleene-„und“:
    Ein `nein` bei einem der drei Teile entscheidet, sonst bleibt es offen. Ob die Tat strafbar ist, sagt das nicht (zweiter Lauf). -/
def uebertretungsTatbestand (pflicht erfuellt kenntnis : Wertung) : Wertung :=
  und pflicht (und (nicht erfuellt) kenntnis)

/-- Befund (Spannung, VwGH Ra 2025/02/0149): Ohne Wissen oder Wissenmüssen (`kenntnis = nein`) liegt kein Tatbestand vor, auch wenn
    die Pflicht bestand und nicht erfüllt wurde; mit `ja` liegt er vor; ist `kenntnis` offen, steht er nicht fest. -/
theorem kenntnis_noetig :
    uebertretungsTatbestand ja nein nein = nein ∧ uebertretungsTatbestand ja nein ja = ja ∧
    uebertretungsTatbestand ja nein offen = offen ∧ uebertretungsTatbestand ja ja ja = nein ∧
    uebertretungsTatbestand nein nein ja = nein := by
  decide

/-- Befund (Abs 5, Parkschaden ohne Zeugen): Pflicht ohne Nachweis (`ja`), keine Verständigung, Wissen vom Unfall bejaht: Tatbestand;
    die Verständigung binnen Aufschub (`ja`) erfüllt die Pflicht. -/
theorem abs5_tatbestand_beispiele :
    let s : Sachverhalt := { verkehrsunfall := .ja, ursaechlich := .ja, lenker := true, schaden := .fremderSach,
                              nachweis := .keiner, amtlicheAufnahme := false }
    uebertretungsTatbestand (pflichten s).polizeiOhneAufschub (verstaendigungErfuellt false offen) ja = ja ∧
    uebertretungsTatbestand (pflichten s).polizeiOhneAufschub (verstaendigungErfuellt true ja) ja = nein ∧
    uebertretungsTatbestand (pflichten s).polizeiOhneAufschub (verstaendigungErfuellt true nein) ja = ja ∧
    uebertretungsTatbestand (pflichten s).polizeiOhneAufschub (verstaendigungErfuellt true offen) ja = offen := by
  decide

/-! ## Weitere Absätze: Unternehmen, Entgegennahme, Gebühr, Ersatzansprüche -/

/-- Abs 2 Satz 3: Das Unternehmen darf die Polizeidienststelle auch verständigen, wenn ein Schienenfahrzeug oder ein Omnibus des
    Kraftfahrlinienverkehrs beteiligt ist und sich eine verletzte Person erst nach dem Wegfahren meldet. `true`: Abs 2 Satz 3 gibt
    dem Unternehmen diese Möglichkeit; `false`: Abs 2 Satz 3 greift nicht (das ist **nicht** das Verbot für das Unternehmen; es kann die
    Polizei dann nach allgemeinem Recht verständigen; Abs 2 Satz 3 sagt dazu nichts).
    * @key 10011336/p4/abs2/satz3 -/
def unternehmenDarfVerstaendigen (schienenfahrzeugOderLinienomnibus : Bool) (meldetSichErstNachWegfahrt : Bool) : Bool :=
  schienenfahrzeugOderLinienomnibus && meldetSichErstNachWegfahrt

/-- Abs 5a: Verständigt eine beteiligte Person die Polizei nach einem Unfall mit nur Sachschaden, obwohl Abs 5 es nicht verlangt, so
    haben die Organe auf Verlangen die Meldung entgegenzunehmen. `verstaendigungNachAbs5Noetig` ist eine Wertung (etwa
    `(pflichten s).polizeiOhneAufschub`): Ist sie `offen`, bleibt auch die Entgegennahme `offen`. Ein `nein` heißt nur: Abs 5a
    verpflichtet die Organe nicht; es heißt nicht, dass die Organe die Meldung ablehnen dürfen.
    * @key 10011336/p4/abs5a -/
def meldungEntgegenzunehmen (nurSachschaden : Bool) (verstaendigungNachAbs5Noetig : Wertung) (verlangt : Bool) : Wertung :=
  und (ofBool (nurSachschaden && verlangt)) (nicht verstaendigungNachAbs5Noetig)

/-- Anlass der Gebühr nach Abs 5b. -/
inductive Anlass where
  /-- Verständigung nach Abs 5; `weilNachweisNichtMoeglich`: Sie ist erfolgt, weil die Beteiligten „einander Namen und Anschrift
      nicht nachweisen konnten“ (Wertung). -/
  | verstaendigungAbs5 (weilNachweisNichtMoeglich : Wertung)
  /-- Meldung nach Abs 5a (freiwillige Verständigung). -/
  | meldungAbs5a
  deriving DecidableEq, Repr

/-- Die Gebühr nach Abs 5b Satz 1 in Cent: 36 Euro.
    * @key 10011336/p4/abs5b/satz1 -/
def gebuehrCent : Nat := 3600

/-- Ergebnis zur Gebühr. -/
inductive Gebuehr where
  | keine
  | cent (n : Nat)
  /-- Ob die Gebühr entfällt, hängt an der Wertung „nicht nachweisen konnten“ (offen). -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 5b Satz 1 und 2: 36 Euro für Verständigungen nach Abs 5 und Meldungen nach Abs 5a, außer die Verständigung erfolgte, weil der
    Nachweis nicht möglich war; befreit sind Gebietskörperschaften, Lenker ihrer Fahrzeuge und Reiter ihrer Dienstpferde und Lenker von
    Rettungs- und Feuerwehrfahrzeugen (`befreit`).
    * @key 10011336/p4/abs5b/satz2 -/
def gebuehr (a : Anlass) (befreit : Bool) : Gebuehr :=
  if befreit then .keine
  else match a with
    | .verstaendigungAbs5 .ja => .keine
    | .verstaendigungAbs5 .nein => .cent gebuehrCent
    | .verstaendigungAbs5 .offen => .offen
    | .meldungAbs5a => .cent gebuehrCent

/-- Befund (Abs 5b): Alle Ausgänge: keine Gebühr, wenn die Verständigung wegen nicht möglichen Nachweises erfolgte oder die Person
    befreit ist; sonst genau 36 Euro (3 600 Cent), auch bei freiwilliger Meldung; offen, solange „nicht nachweisen konnten“ offen
    ist. Die Gebühr ist keine Staffel: Sie hängt nicht von der Höhe des Schadens ab. -/
theorem gebuehr_beispiele :
    gebuehr (.verstaendigungAbs5 .ja) false = .keine ∧ gebuehr (.verstaendigungAbs5 .nein) false = .cent 3600 ∧
    gebuehr .meldungAbs5a false = .cent 3600 ∧ gebuehr .meldungAbs5a true = .keine ∧
    gebuehr (.verstaendigungAbs5 .offen) false = .offen ∧ gebuehr (.verstaendigungAbs5 .nein) true = .keine ∧
    gebuehrCent = 3600 := by
  decide

/-- Abs 6: Aus der Verletzung der Hilfeleistungspflicht lassen sich keine Ersatzansprüche nach dem bürgerlichen Recht ableiten.
    **Ausgewiesen** (Definition, kein Befund): Der Wert ist die Aussage des Gesetzes.
    * @key 10011336/p4/abs6 -/
def ersatzAusHilfeverletzung : Bool := false

/-- Befund (Abs 2, Abs 5a): Das Unternehmen darf verständigen, wenn Schienenfahrzeug oder Linienomnibus beteiligt sind und die
    Verletzte sich erst nach dem Wegfahren meldet, sonst nicht; die Meldung nach Abs 5a ist nur bei ausschließlichem Sachschaden und
    nur dort entgegenzunehmen, wo Abs 5 keine Verständigung verlangt, und nur auf Verlangen; ist offen, ob Abs 5 sie verlangt, bleibt
    es offen. -/
theorem weitere_absaetze_beispiele :
    unternehmenDarfVerstaendigen true true = true ∧ unternehmenDarfVerstaendigen true false = false ∧
    unternehmenDarfVerstaendigen false true = false ∧
    meldungEntgegenzunehmen true nein true = ja ∧ meldungEntgegenzunehmen true ja true = nein ∧
    meldungEntgegenzunehmen true offen true = offen ∧
    meldungEntgegenzunehmen false nein true = nein ∧ meldungEntgegenzunehmen true nein false = nein ∧
    ersatzAusHilfeverletzung = false := by
  decide

end AustrianLawLean.StVO.Unfall
