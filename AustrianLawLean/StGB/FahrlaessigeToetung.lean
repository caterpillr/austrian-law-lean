import AustrianLawLean.StGB.Koerperverletzung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Strafgesetzbuch: Fahrlässige und grob fahrlässige Tötung (§§ 80, 81 StGB)

Fassung: RIS, geltende Fassung vom 6. Dezember 2026, CC BY 4.0. Zitiert werden:
* § 80 (`NOR40173612`), § 81 (`NOR40173613`), § 6 (`NOR40173602`), § 88 (`NOR40177257`)
* zum Vergleich ältere Fassungen (bis 31. Dezember 2015): § 80 (`NOR12029623`), § 81 (`NOR40023105`)

**§ 80.** „(1) Wer fahrlässig den Tod eines anderen herbeiführt, ist mit Freiheitsstrafe bis zu einem Jahr
oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. (2) Hat die Tat den Tod mehrerer Menschen zur
Folge, so ist der Täter mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“

**§ 81.** „(1) Wer grob fahrlässig (§ 6 Abs. 3) den Tod eines anderen herbeiführt, ist mit Freiheitsstrafe
bis zu drei Jahren zu bestrafen. (2) Ebenso ist zu bestrafen, wer den Tod eines Menschen fahrlässig
herbeiführt, nachdem er sich vor der Tat, wenn auch nur fahrlässig, durch Genuss von Alkohol oder den
Gebrauch eines anderen berauschenden Mittels in einen die Zurechnungsfähigkeit nicht ausschließenden
Rauschzustand versetzt hat, obwohl er vorhergesehen hat oder hätte vorhersehen können, dass ihm eine
Tätigkeit bevorstehe, deren Vornahme in diesem Zustand eine Gefahr für das Leben, die Gesundheit oder die
körperliche Sicherheit eines anderen herbeizuführen oder zu vergrößern geeignet sei. (3) Mit Freiheitsstrafe
von sechs Monaten bis zu fünf Jahren ist zu bestrafen, wer grob fahrlässig (§ 6 Abs. 3) oder in dem in
Abs. 2 bezeichneten Fall den Tod einer größeren Zahl von Menschen herbeiführt.“

**§ 6 (Auszug).** „(1) Fahrlässig handelt, wer die Sorgfalt außer acht läßt, zu der er nach den Umständen
verpflichtet und nach seinen geistigen und körperlichen Verhältnissen befähigt ist und die ihm zuzumuten
ist, und deshalb nicht erkennt, daß er einen Sachverhalt verwirklichen könne, der einem gesetzlichen
Tatbild entspricht. […] (3) Grob fahrlässig handelt, wer ungewöhnlich und auffallend sorgfaltswidrig
handelt, sodass der Eintritt eines dem gesetzlichen Tatbild entsprechenden Sachverhaltes als geradezu
wahrscheinlich vorhersehbar war.“

**§ 88 (Auszug, Abs 3).** „Wer grob fahrlässig (§ 6 Abs. 3) oder in dem in § 81 Abs. 2 bezeichneten Fall
einen anderen am Körper verletzt oder an der Gesundheit schädigt, ist mit Freiheitsstrafe bis zu sechs
Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

**Fassungen und Übergangsrecht.** Bis 31. Dezember 2015 lautete § 80 ohne Absatzbezeichnung: „Wer
fahrlässig den Tod eines anderen herbeiführt, ist mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“ (ohne
Geldstrafe, ohne Mehrfachtötung), und § 81 hieß „Fahrlässige Tötung unter besonders gefährlichen
Verhältnissen“: „(1) Wer fahrlässig den Tod eines anderen herbeiführt 1. unter besonders gefährlichen
Verhältnissen, 2. nachdem er sich vor der Tat, wenn auch nur fahrlässig, durch Genuss von Alkohol oder den
Gebrauch eines anderen berauschenden Mittels in einen die Zurechnungsfähigkeit nicht ausschließenden
Rauschzustand versetzt hat, obwohl er vorhergesehen hat oder hätte vorhersehen können, dass ihm eine
Tätigkeit bevorstehe, deren Vornahme in diesem Zustand eine Gefahr für das Leben, die Gesundheit oder die
körperliche Sicherheit eines anderen herbeizuführen oder zu vergrößern geeignet sei, oder 3. dadurch, dass
er, wenn auch nur fahrlässig, ein gefährliches Tier entgegen einer Rechtsvorschrift oder einem behördlichen
Auftrag hält, verwahrt oder führt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ Das
Strafrechtsänderungsgesetz 2015, BGBl. I Nr. 112/2015, hat § 80 und § 81 neu gefasst und § 6 Abs 3
angefügt (Art 1 Z 1, 20 bis 23; im Bundesgesetzblatt selbst gelesen:
https://ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2015_I_112/BGBLA_2015_I_112.html); Art 12 § 1: „Art. 1 in der
Fassung des Bundesgesetzes BGBl. I Nr. 112/2015 tritt mit 1. Jänner 2016 in Kraft.“ Die Neufassung gilt
seitdem unverändert (RIS-Abfrage zum 1. 7. 2027: gleicher Text; eine künftige Fassung ist nicht bekannt).
Für Taten bis 31. Dezember 2015 gilt nach § 61 Satz 2 StGB (Wortlaut siehe `StGB.Koerperverletzung`) das
alte Recht, wenn es in der Gesamtauswirkung günstiger war (`Fassung`, `fassungNach61`); die Gesamtwertung
bleibt Parameter. Die Erläuterungen zum Strafrechtsänderungsgesetz 2015 (Regierungsvorlage, 689 der
Beilagen XXV. GP, im Parlament selbst gelesen: https://www.parlament.gv.at/dokument/XXV/I/689/fnameorig_423854.html)
begründen die Neufassung: „Die Ersetzung der „Fahrlässigen Tötung unter besonders gefährlichen
Verhältnissen“ durch die „Grob fahrlässigen Tötung“ ermöglicht nunmehr die Erfassung aller Fälle, in denen
jemand ungewöhnlich und auffallend sorgfaltswidrig handelt und soll zugleich eine wesentliche Vereinfachung
der Rechtslage mit sich bringen.“ Zu § 81 Abs 2: „In der vorgeschlagenen Bestimmung wurde die bisherige Z 2
des § 81 Abs. 1 StGB (Tatbegehung unter Alkohol- oder Drogeneinfluss) in Abs. 2 unverändert übernommen.“
Zu § 80 Abs 2: „Eine qualifizierte Begehung liegt somit dann vor, wenn durch die Handlung mehrere – somit
zumindest zwei Personen – zu Tode kommen.“

## Rechtsprechung

Abgefragt mit `ris.py judikatur` beim OGH (Justiz): „StGB §80“ (78 Treffer), „StGB §81“ (130), „StGB §6 Abs3“
(3), „StGB §81 Abs3“ (1; nur ein Rechtssatz des LG Klagenfurt von 2006 zu § 88 und dem alten § 81 Abs 1 Z 2),
„StGB §80 Abs2“ (0); Volltextsuche nach „größere Zahl von Menschen“ (Issue #101). Rechtssätze und, wo genannt, Entscheidungstexte im RIS selbst gelesen.

* **Objektive Sorgfaltswidrigkeit und erlaubtes Risiko (OGH RS0114575, `ECLI:AT:OGH0002:2000:RS0114575`;
  11 Os 57/00, 1. 8. 2000, und 12 Os 99/07m, 27. 9. 2007):** „Nach herrschender Lehre und Rechtsprechung ist das
  Grunderfordernis der Verwirklichung einer fahrlässigen Körperverletzung des § 88 StGB - vorliegend nach
  dessen Abs 1 und Abs 4 erster Fall - ein im Sinne dieses Deliktstypus objektiv sorgfaltswidriges
  Verhalten.“ „Demnach schließt ein Verhalten, welches sich im Rahmen des erlaubten Risikos bewegt, schon
  die Zurechnung zum objektiven Tatbestand aus.“ Der Rechtssatz spricht von § 88; die Übertragung auf § 80 ist
  eine **Analogie** (derselbe Deliktstyp, § 6 Abs 1); das Modell verwendet die objektive Sorgfaltswidrigkeit
  deshalb für beide als Parameter `sorgfaltswidrig`.
* **Grobe Fahrlässigkeit hat zwei Elemente (OGH RS0135382, `ECLI:AT:OGH0002:2025:RS0135382`; 12 Os 19/25y,
  2. 4. 2025):** „Grob fahrlässiges Verhalten im Sinn des § 6 Abs 3 StGB setzt zum einen ein gesteigertes
  Maß an Abweichen von der gebotenen Sorgfalt, zum anderen eine erhöhte Wahrscheinlichkeit des
  Erfolgseintritts voraus. Letztere muss sich aus dem auffallend und ungewöhnlich sorgfaltswidrigen Verhalten
  ergeben.“ Im Entscheidungstext (Randnummer 13): „Die bloße Überschreitung der im Straßenverkehr zulässigen
  Höchstgeschwindigkeit begründet (für sich) zwar in der Regel noch keine grobe Fahrlässigkeit“; dort bejaht
  der OGH grobe Fahrlässigkeit bei 155 km/h statt der konkret einzuhaltenden 70 km/h (Randnummer 13 und 14).
  Das Modell trägt beide Elemente als Parameter: `auffallendSorgfaltswidrig` ist eine Wertung (`ja`, `nein`, `offen`,
  Voreinstellung `offen`; „ungewöhnlich und auffallend“ ist ein unbestimmter Rechtsbegriff), `geradezuWahrscheinlich` ist seit
  AP 209c Gruppe 7 ebenfalls eine Wertung („geradezu wahrscheinlich“ ist ein unbestimmter Rechtsbegriff, Voreinstellung `offen`).
  Grob fahrlässig ist nur, wer beide erfüllt (`grobe_fahrlaessigkeit_braucht_beide_elemente`);
  ist das erste Element offen und das zweite erfüllt, hängt der Strafrahmen daran (`Ergebnis.grobeFahrlaessigkeitOffen`,
  `grobW_monoton_exakt`). 
  Das Oberlandesgericht Linz (8 Bs 173/24h, 17. 9. 2024) hatte die Schuldspruchänderung auf § 81 Abs 1
  abgelehnt, weil „trotz der massiven Geschwindigkeitsüberschreitung“ nicht von einem „derart massiv gesteigerten
  Handlungsunwert auszugehen“ sei, „der grobe Fahrlässigkeit im Sinne des § 6 Abs 3 StGB begründe“; der OGH hob
  das im Instanzenzug auf („sodass grobe Fahrlässigkeit (rechtlich) zu bejahen gewesen wäre“, Randnummer 14;
  Namen im Original anonymisiert). Das Oberlandesgericht hatte also schon das erste Element verneint
  (`ogh_gegen_olg_linz`). Der Fall: 155 km/h bei Dunkelheit auf einer Strecke, auf der konkret 70 km/h
  einzuhalten waren, ein Toter.
* **Eigenverantwortliche Selbstgefährdung (OGH RS0129960, `ECLI:AT:OGH0002:2015:RS0129960`; 12 Os 147/14f,
  5. 3. 2015):** „Das Überlassen von Suchtgift und einer Wohnung zum ungestörten Konsum können als Fall der
  straflosen Mitwirkung an eigenverantwortlicher Selbstgefährdung nicht dem Vergehen der fahrlässigen Tötung
  nach § 80 StGB subsumiert werden.“ Der Beisatz (15 Os 20/19d) nennt die Grenze (erkennbarer „gravierender
  Beurteilungsmangel“, überlegenes Wissen). Das Modell fasst das im Parameter `zurechenbar` zusammen
  („herbeigeführt“ im Sinn der §§ 80, 81: Kausalität, Risikozusammenhang, keine eigenverantwortliche
  Selbstgefährdung); eine Prüfung findet nicht statt.
* **§ 81 Abs 2 verlangt keinen Kausalzusammenhang zwischen Rausch und Erfolg (OGH RS0092367,
  `ECLI:AT:OGH0002:1979:RS0092367`; 5 Os 449/57 bis 10 Os 189/78, Rechtssatz vom 14. 3. 1979; zu § 337 lit b StG,
  „nunmehr § 81 Z 2 StGB“):** „Es genügt vielmehr die Feststellung, daß das Grunddelikt (nach dem § 335 StG)
  im Rahmen einer Tätigkeit begangen wurde, deren Vornahme im alkoholisierten Zustand erhöht gefährlich war,
  und daß der Täter, als er sich vorsätzlich oder fahrlässig berauschte, vorhersah oder vorhersehen konnte,
  daß ihm noch eine derartige Tätigkeit bevorstehe.“ Der Rechtssatz betrifft die alte Z 2; weil die Materialien
  Z 2 „unverändert“ in Abs 2 übernommen haben (siehe oben), ist die Übertragung auf Abs 2 eine **Anwendung**;
  der Wortlaut „nachdem er sich […] versetzt hat“ nennt ebenfalls keinen Kausalzusammenhang (keine Spannung).
  Im Modell hat das Feld `rauschUrsaechlich` keinen Einfluss (`rausch_ursaechlichkeit_unerheblich`).
* **Verhältnis zur fahrlässigen Gemeingefährdung (OGH RS0106575, `ECLI:AT:OGH0002:1997:RS0106575`;
  12 Os 17/97, 13. 2. 1997, und Beisatz 14 Os 9/24s, 14. 5. 2024):** „Die Tatbestände der fahrlässigen
  Gemeingefährdung und der fahrlässigen Körperverletzung unter besonders gefährlichen Verhältnissen (§ 81 Z 1
  StGB) können nicht echt konkurrieren; diese Tatbestände schließen einander aus.“ Der Beisatz zu 14 Os 9/24s
  (14. 5. 2024) lautet: „gegenteilig; Beisatz: Zur Rechtslage nach Inkrafttreten des BGBl I 2015/112: Echte
  Konkurrenz.“ (Dort: fahrlässige Körperverletzung bei einer Geisterfahrt „nach fahrlässigem Versetzen in
  einen Minderrausch (§ 81 Abs 2 StGB)“.) Das ist die Folge der Novelle 2016 (bis 2015 „unter besonders
  gefährlichen Verhältnissen“ in § 81 Abs 1 Z 1, `NOR40023105`; heute § 88 Abs 3 „grob fahrlässig (§ 6 Abs. 3)
  oder in dem in § 81 Abs. 2 bezeichneten Fall“, `NOR40177257`), keine Abweichung vom Wortlaut. Das Modul
  bildet § 177 StGB nicht ab; es hält nur fest, dass der Rechtssatz für die alte Fassung (`Fassung.bis2015`) ein
  anderes Konkurrenzverhältnis beschrieb als die Entscheidung von 2024 für die neue (`Fassung.ab2016`).

* **„Größere Zahl von Menschen“ im StGB, Richtwert etwa zehn (OGH RS0066542,
  `ECLI:AT:OGH0002:1978:RS0066542`; Rechtssatz zu 10 Os 99/78, 19. 7. 1978; Normen dort § 169 StGB, § 280 StGB,
  LMG; Issue #101, teilweise):** „Eine stringente ziffernmäßige Abgrenzung des Begriffs der „größeren Zahl“ (zum
  Beispiel zehn) ist bedenklich, weil der Gesetzgeber selbst eine bestimmte Zahl hätte angeben können.“ Die
  Beisätze nennen für andere Tatbestände: § 177 Abs 2 StGB, „größere Zahl bejaht bei neun“ (12 Os 42/80,
  28. 4. 1980, T1); § 280 Abs 1 StGB, „Rechtsbelehrung wonach eine Anzahl von etwa zehn Menschen jedenfalls als
  „größere Zahl“ anzusehen sei gebilligt“ (9 Os 201/82, 8. 3. 1983, T2; ebenso 12 Os 99/83: „Nicht erst ab
  zwanzig Personen“, T3); „Die Zahl zehn kann insoweit nur als Richtwert verstanden werden.“ (14 Os 95/89, T5;
  ebenso 14 Os 23/97, 13 Os 96/97 zu § 12 Abs 3 Z 2 SGG mit „unter Umständen genügen 8 bis 9 Personen“, T7); § 278a StGB: „ab einem
  Richtwert von etwa zehn Personen“ (15 Os 116/08k, T9). Im Entscheidungstext 11 Os 89/21d (14. 9. 2021, Rn 6,
  `JJT_20210914_OGH0002_0110OS00089_21D0000_000`; Gemeingefährdung nach § 176 StGB, Massenkarambolage auf der
  Autobahn) heißt es: „[…] dass zwar in der Regel eine „größere Zahl von Menschen“ bei etwa zehn Personen
  angenommen wird, aber mit Blick auf die Intensität der Gefahr (den Wahrscheinlichkeitsgrad sowie die Schwere der
  drohenden Verletzung) – wie hier – eine niedrigere Zahl für die Annahme einer Gemeingefahr ausreichen kann“.
  Zu § 155 StGB (Sachwucher, gleiche Wendung „größere Zahl von Menschen“ und gleicher Strafrahmen sechs Monate bis
  fünf Jahre): „[…] wenn eine größere Zahl von Menschen, somit zumindest zehn Personen, eine schwere Schädigung
  erleidet“ (OGH RS0129650, `ECLI:AT:OGH0002:2014:RS0129650`; 12 Os 87/14g, 25. 9. 2014). **Keine dieser
  Entscheidungen betrifft § 80 Abs 2 oder § 81 Abs 3 StGB;** der OGH sagt nicht, dass die Auslegung auf diese
  Bestimmungen zu übertragen ist. Die Übertragung des Richtwerts „etwa zehn“ auf § 81 Abs 3 ist daher eine
  **Analogie** (gleiche Wendung im selben Gesetz); eine Entscheidung zur fahrlässigen Tötung wurde nicht gefunden.
  Das Modell nimmt keinen Richtwert auf (`groessereZahl` bleibt Parameter): nach den Entscheidungen ist die Zahl
  weder starr noch eindeutig bestimmt (8 bis 9 können genügen, die Intensität der Gefahr zählt mit), und eine
  feste Schwelle würde mehr behaupten, als der OGH zu § 81 Abs 3 gesagt hat.

## Spannungen

Keine. Die Entscheidungen oben konkretisieren die unbestimmten Begriffe „grob fahrlässig“ und „herbeiführen“
und bleiben im Wortlaut. Dass Landesgericht und Oberlandesgericht Linz im Fall 12 Os 19/25y die Elemente des
§ 6 Abs 3 anders gewichtet haben als der OGH, ist keine Spannung, sondern ein im Instanzenzug aufgehobenes
Urteil (AGENTS.md 4.8).

## Befunde

* **Zwei Elemente für grobe Fahrlässigkeit (`grobe_fahrlaessigkeit_braucht_beide_elemente`):** Nach dem
  Modell führt nur dann § 81 Abs 1 zum Strafrahmen, wenn das Verhalten auffallend sorgfaltswidrig ist und
  der Tod geradezu wahrscheinlich vorhersehbar war (OGH RS0135382); ohne Rausch genügt eines der beiden nicht.
* **Ob „auffallend sorgfaltswidrig“, ist eine Wertung (`grobe_fahrlaessigkeit_offen_beispiele`, `grobW_monoton_exakt`):** Das
  Modell entscheidet sie nicht. Bleibt sie offen und liegt die Wahrscheinlichkeit des Erfolgseintritts vor, ist der Ausgang
  `grobeFahrlaessigkeitOffen` (kein Strafrahmen, keine Straflosigkeit), außer beide Wege führen zum selben Ergebnis.
* **Alkohol macht leichte Fahrlässigkeit wie grobe strafbar (`rausch_wie_grob`, `rausch_hebt_strafrahmen`):**
  Wer fahrlässig tötet, nachdem er sich fahrlässig in einen Rausch versetzt und die gefährliche Tätigkeit
  vorhersehen konnte, hat dieselbe Strafdrohung wie der grob Fahrlässige (bis 3 Jahre statt bis 1 Jahr);
  die Materialien nennen als Grund, dass es „nicht notwendigerweise um grobe Fahrlässigkeit handeln muss“.
* **Mehrere Tote (`mehrere_tote_hoeher`):** Seit 2016 steigt die Drohung bei leichter Fahrlässigkeit von
  einem auf zwei Jahre (§ 80 Abs 2) und bei grober Fahrlässigkeit oder Rausch bei einer größeren Zahl von
  Menschen auf sechs Monate bis fünf Jahre (§ 81 Abs 3); bis 2015 gab es das nicht
  (`fassungsvergleich_mehrfachtoetung`).
* **Rauschzustand ohne Zurechnungsfähigkeit ist nicht § 81 Abs 2 (`vollrausch_ist_offen`):** Das Modell
  gibt dafür weder eine Strafe noch Straflosigkeit an, sondern „offen“ (§ 287 StGB und die Frage der
  Vorverlagerung sind nicht modelliert).
* **Tod nach fahrlässiger Körperverletzung (`kv_tod_in_80_oder_81`):** Das Modul schließt die Lücke
  von `StGB.Koerperverletzung` (`Ergebnis.fahrlaessigeToetung80`): leichte Fahrlässigkeit führt zu § 80 Abs 1,
  grobe zu § 81 Abs 1.
* **Rausch in § 88 Abs 3 (`rausch_88_abs3`):** Auch ohne grobe Fahrlässigkeit gilt § 88 Abs 3 (bis 6 Monate)
  statt § 88 Abs 1 (bis 3 Monate), wenn der Täter im Sinn des § 81 Abs 2 berauscht war.

## Nicht modelliert

* Geldstrafen (nur das Höchstmaß der Freiheitsstrafe), Strafzumessung, bedingte Nachsicht, Versuch (bei
  Fahrlässigkeitsdelikten nicht strafbar, siehe `StGB.AllgemeinerTeil.kein_versuch_bei_fahrlaessigkeit`).
* **Wertungen der Fahrlässigkeit, Zurechnung und Rauschqualifikation (AP 177):** Die objektive Sorgfaltswidrigkeit (`sorgfaltswidrig`),
  die objektive Vorhersehbarkeit (`vorhersehbar`), die objektive Zurechnung (`zurechenbar`), Befähigung und Zumutbarkeit
  (`befaehigtUndZumutbar`) sowie die Vorhersehbarkeit der bevorstehenden gefährlichen Tätigkeit im Rausch
  (`taetigkeitVorhersehbar`, § 81 Abs 2 bzw. alt § 81 Abs 1 Z 2) sind Wertungen vom Typ `Grundlagen.Wertung.Wertung` (`ja`, `nein`,
  `offen`), früher `Bool := true`. Die Voreinstellung ist jeweils `offen`. `Sachverhalt.fahrlaessigW` verknüpft die vier
  Fahrlässigkeitselemente nach Kleene („und“): Ein einzelnes `nein` entscheidet `fahrlaessigkeitFehlt` auch bei offenem Rest; sind
  alle vier `ja`, steht die Fahrlässigkeit fest; sonst liefert `beurteile` (bei mindestens einem Toten) den Ausgang
  `Ergebnis.fahrlaessigkeitOffen` (kein Strafrahmen, keine Straflosigkeit). Ebenso verknüpft `Sachverhalt.rauschFall81Abs2` den
  Rauschzustand (`rausch = berauscht`) mit `taetigkeitVorhersehbar` nach Kleene: Steht die Grundfahrlässigkeit fest (ohne grobe
  Fahrlässigkeit beziehungsweise ohne `besondersGefaehrlich`), liegt `.berauscht` vor und ist `taetigkeitVorhersehbar = offen`,
  liefert `beurteile` `Ergebnis.rauschQualifikationOffen` mit der feststehenden Grundnorm (`n80Abs1`, `n80Abs2` oder `alt81Z3`) und
  `strafdrohung = none`. Steht bei offenen Wertungen schon ein bestimmtes Ergebnis fest (weder `fahrlaessigkeitOffen` noch
  `rauschQualifikationOffen`), bleibt es bei jeder Verfeinerung gleich (`beurteile_bestimmt_bleibt`, `beurteile_offen_bleibt`,
  `Sachverhalt.fahrlaessigW_bestimmt_bleibt`, `Sachverhalt.rauschFall81Abs2_bestimmt_bleibt`). Seit AP 209c ist auch
  `auffallendSorgfaltswidrig` (§ 6 Abs 3, „ungewöhnlich und auffallend sorgfaltswidrig“) eine Wertung mit Voreinstellung `offen`
  (früher `Bool := false`): `Sachverhalt.grobW` verknüpft sie nach Kleene mit `geradezuWahrscheinlich` (`nein` bei
  `geradezuWahrscheinlich = nein`, auch wenn die Sorgfaltswidrigkeit offen ist, und umgekehrt). Bei `grobW = offen` berechnet `beurteile` beide
  Ausgänge (grob und nicht grob): Sind sie gleich (etwa § 81 Abs 3), steht das Ergebnis fest; sonst `grobeFahrlaessigkeitOffen`
  (`strafdrohung = none`). **AP 209c Gruppe 7:** Auch `geradezuWahrscheinlich` (§ 6 Abs 3, „als geradezu wahrscheinlich vorhersehbar“;
  früher `Bool := false`, d. h. ohne Angabe still „nicht grob fahrlässig“) ist eine Wertung mit Voreinstellung `offen`. `grobW` ist ein
  read-once-Kleene-„und“ zweier Wertungen und damit exakt (`grobW_monoton_exakt`, `grobW_vollstaendig`); bei entschiedenen
  Wertungen rechnet es wie die frühere Bool-Fassung (`grobW_wie_bisher`). Die übrigen Felder `groessereZahl` und `besondersGefaehrlich`
  (beide mit Voreinstellung `false`) bleiben vorerst `Bool` und sind Kandidaten für eine spätere Umstellung (`groessereZahl` ist
  ausdrücklich eine Wertung, siehe dort; sie gehört zu einer Folgegruppe, weil sie in drei Normzweigen und in der Fassung bis 2015
  unterschiedlich eingeht).
* Kausalität, objektive Zurechnung und Risikozusammenhang (Parameter `zurechenbar`), die Beurteilung der
  Sorgfaltswidrigkeit, der Vorhersehbarkeit und der Befähigung (Parameter), die Zahl der Menschen, die eine
  „größere Zahl“ ausmacht (kein Rechtssatz zu § 81 Abs 3; Richtwert etwa zehn nur aus Entscheidungen zu anderen
  Tatbeständen, siehe Rechtsprechung oben; Wertung, Parameter `groessereZahl`). Die Erläuterungen
  der Regierungsvorlage (689 BlgNR XXV. GP, zu Artikel 1 (Änderung des Strafgesetzbuches), S. 6 von 53) sagen nur: „[…] jedoch erscheint
  eine derart hohe Strafdrohung nur im Falle der Tötung/Verletzung einer größeren Zahl von Menschen
  gerechtfertigt.“ Eine Zahl nennen sie für § 81 Abs 3 nicht; einen Richtwert „etwa 10“ nennen sie nur bei anderen
  Tatbeständen (§ 107c; bei § 283 „ab etwa zehn Personen“ für die einfache Öffentlichkeit) und für die
  Scheinanmeldungen in § 153d StGB („Für die ‚größere Zahl‘ ist wie im Fall des § 153e Abs. 1 Z 2 StGB von einem
  Richtwert von zehn Personen auszugehen“), nicht für die fahrlässige Tötung (Issue 101, teilweise: Rechtsprechung zu anderen Tatbeständen nennt „etwa
  zehn“ als Richtwert, siehe Rechtsprechung oben; für § 81 Abs 3 selbst offen).
* Der alte § 81 Abs 1 Z 3 (gefährliche Tiere) und Abs 2 (Unkenntnis der Rechtsvorschrift) nur als Parameter
  `gefaehrlichesTier`; Gemeingefährdung (§ 177), Vollrausch (§ 287), Imstichlassen eines Verletzten (§ 94),
  Beitragstäterschaft, Fahrlässigkeit mehrerer Beteiligter, Mitverschulden des Opfers (strafrechtlich
  ohne Einfluss auf die Tatbestandsmäßigkeit, nur auf die Strafzumessung; nicht belegt, daher nicht aufgenommen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.FahrlaessigeToetung

open AllgemeinerTeil

/-! ## Fassungen und Sachverhalt -/

/-- Fassung der §§ 80, 81: bis 31. Dezember 2015 oder seit 1. Jänner 2016 (BGBl. I Nr. 112/2015,
    Art 1 Z 1, 20 bis 23, Art 12 § 1). -/
inductive Fassung where
  | bis2015
  | ab2016
  deriving DecidableEq, Repr

/-- Rauschzustand im Sinn des § 81 Abs 2 (Alkohol oder anderes berauschendes Mittel). `berauscht` heißt:
    Rauschzustand, der die Zurechnungsfähigkeit nicht ausschließt; `vollrausch`: die Zurechnungsfähigkeit
    ist ausgeschlossen (dann nicht § 81 Abs 2). -/
inductive Rausch where
  | keiner
  | berauscht
  | vollrausch
  deriving DecidableEq, Repr

/-- Sachverhalt einer Tötung aus Sicht der §§ 80, 81 StGB. Sorgfaltswidrigkeit, Vorhersehbarkeit,
    Zurechnung, Befähigung samt Zumutbarkeit sowie die Vorhersehbarkeit der gefährlichen Tätigkeit im
    Rausch (`taetigkeitVorhersehbar`, § 81 Abs 2) sind Wertungen vom Typ `Grundlagen.Wertung.Wertung` mit
    Voreinstellung `offen` (früher `Bool := true`); ebenso `auffallendSorgfaltswidrig` (§ 6 Abs 3, grobe
    Fahrlässigkeit; seit AP 209c, früher `Bool := false`). Die übrigen Merkmale sind Parameter. -/
structure Sachverhalt where
  /-- Zahl der getöteten Menschen (§ 80 Abs 1: einer; Abs 2: mehrere, zumindest zwei). -/
  tote : Nat := 1
  /-- § 6 Abs 1: objektiv sorgfaltswidriges Verhalten, nicht im Rahmen des erlaubten Risikos
      (OGH RS0114575, Analogie von § 88; Wertung als Parameter, Voreinstellung `offen`). -/
  sorgfaltswidrig : Grundlagen.Wertung.Wertung := .offen
  /-- § 6 Abs 1: Der Erfolg war objektiv vorhersehbar („deshalb nicht erkennt“; Wertung als Parameter,
      Voreinstellung `offen`). -/
  vorhersehbar : Grundlagen.Wertung.Wertung := .offen
  /-- „herbeiführt“: Kausalität, Risikozusammenhang, keine eigenverantwortliche Selbstgefährdung
      (OGH RS0129960; Wertung als Parameter, Voreinstellung `offen`). -/
  zurechenbar : Grundlagen.Wertung.Wertung := .offen
  /-- § 6 Abs 1: Der Täter war nach seinen geistigen und körperlichen Verhältnissen befähigt und die
      Sorgfalt war ihm zuzumuten (Schuld; Wertung als Parameter, Voreinstellung `offen`, seit AP 177 `Wertung`, früher `Bool := true`). -/
  befaehigtUndZumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- § 6 Abs 3, erstes Element: „ungewöhnlich und auffallend sorgfaltswidrig“ (OGH RS0135382; unbestimmter
      Rechtsbegriff: Wertung ja, nein oder offen, Voreinstellung `offen`, seit AP 209c, früher `Bool := false`). -/
  auffallendSorgfaltswidrig : Grundlagen.Wertung.Wertung := .offen
  /-- § 6 Abs 3, zweites Element: Erfolgseintritt „als geradezu wahrscheinlich vorhersehbar“ (OGH RS0135382; unbestimmter
      Rechtsbegriff: Wertung ja, nein oder offen, Voreinstellung `offen`, seit AP 209c Gruppe 7, früher `Bool := false`). -/
  geradezuWahrscheinlich : Grundlagen.Wertung.Wertung := .offen
  /-- § 81 Abs 2: Rauschzustand. -/
  rausch : Rausch := .keiner
  /-- § 81 Abs 2: Der Täter hat vorhergesehen oder hätte vorhersehen können, dass ihm eine gefährliche
      Tätigkeit (etwa Autofahren) bevorsteht (Wertung als Parameter, Voreinstellung `offen`, seit AP 177
      `Wertung`, früher `Bool := true`). -/
  taetigkeitVorhersehbar : Grundlagen.Wertung.Wertung := .offen
  /-- Der Rausch war für den Unfall ursächlich. Das Modell wertet das Feld nicht aus (OGH RS0092367). -/
  rauschUrsaechlich : Bool := false
  /-- § 81 Abs 3: „größere Zahl von Menschen“ (Wertung, Parameter; setzt zumindest zwei Tote voraus).
      Die Rechtsprechung zu derselben Wendung in anderen Tatbeständen nennt als Richtwert etwa zehn Personen,
      der nicht starr ist (OGH RS0066542, RS0129650; für § 81 Abs 3 nur Analogie, Issue #101, teilweise). -/
  groessereZahl : Bool := false
  /-- Nur Fassung bis 2015, § 81 Abs 1 Z 1: „unter besonders gefährlichen Verhältnissen“. -/
  besondersGefaehrlich : Bool := false
  /-- Nur Fassung bis 2015, § 81 Abs 1 Z 3: gefährliches Tier entgegen Rechtsvorschrift oder Auftrag. -/
  gefaehrlichesTier : Bool := false
  deriving DecidableEq, Repr

/-- Verfeinerung eines `Sachverhalt`: alle übrigen Felder stimmen überein, und die sieben Wertungen
    (`sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`, `befaehigtUndZumutbar`, `taetigkeitVorhersehbar`,
    `auffallendSorgfaltswidrig`, `geradezuWahrscheinlich`)
    werden im Sinn von `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert. -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  s.tote = s'.tote ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.auffallendSorgfaltswidrig s'.auffallendSorgfaltswidrig ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.geradezuWahrscheinlich s'.geradezuWahrscheinlich ∧
  s.rausch = s'.rausch ∧
  s.rauschUrsaechlich = s'.rauschUrsaechlich ∧
  s.groessereZahl = s'.groessereZahl ∧
  s.besondersGefaehrlich = s'.besondersGefaehrlich ∧
  s.gefaehrlichesTier = s'.gefaehrlichesTier ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.sorgfaltswidrig s'.sorgfaltswidrig ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.vorhersehbar s'.vorhersehbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.zurechenbar s'.zurechenbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.befaehigtUndZumutbar s'.befaehigtUndZumutbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.taetigkeitVorhersehbar s'.taetigkeitVorhersehbar

/-- § 6 Abs 3 StGB als `Wertung`: grob fahrlässig ist, wer ungewöhnlich und auffallend sorgfaltswidrig handelt, sodass
    der Erfolg als geradezu wahrscheinlich vorhersehbar war; beide Elemente sind nötig (OGH RS0135382). Kleene-„und“ von
    `auffallendSorgfaltswidrig` und `geradezuWahrscheinlich` (beides Wertungen): Ist eines der beiden `nein`, ist es `nein`, auch
    wenn das andere offen ist; `ja` nur, wenn beide `ja` sind; sonst `offen`. -/
def Sachverhalt.grobW (s : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und s.auffallendSorgfaltswidrig s.geradezuWahrscheinlich

/-- **Satz (Monotonie von `grobW`):** Entscheidet man die Sorgfaltswidrigkeit oder die Wahrscheinlichkeit des § 6 Abs 3, verfeinert
    sich `grobW`. -/
theorem Sachverhalt.grobW_mono {s s' : Sachverhalt} (hv : s.Verfeinert s') :
    Grundlagen.Wertung.Wertung.Verfeinert s.grobW s'.grobW := by
  rcases hv with ⟨_, hauf, hger, _, _, _, _, _, _, _, _, _, _⟩
  unfold Sachverhalt.grobW
  exact Grundlagen.Wertung.Wertung.und_mono hauf hger

/-- Die Fahrlässigkeit als `Wertung`: Kleene-„und“ der vier Wertungen `sorgfaltswidrig`, `vorhersehbar`,
    `zurechenbar` und `befaehigtUndZumutbar`. Ein einzelnes `nein` ergibt `nein`, auch wenn die übrigen
    `offen` sind; `ja` nur, wenn alle vier `ja` sind; sonst `offen`. -/
def Sachverhalt.fahrlaessigW (s : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und s.sorgfaltswidrig
    (Grundlagen.Wertung.Wertung.und s.vorhersehbar
      (Grundlagen.Wertung.Wertung.und s.zurechenbar s.befaehigtUndZumutbar))

/-- Fahrlässigkeit im Sinn des § 6 Abs 1 und „herbeiführt“: objektive Sorgfaltswidrigkeit, Vorhersehbarkeit,
    Zurechnung und Befähigung samt Zumutbarkeit. `true` heißt „steht fest“ (`fahrlaessigW = ja`). `false`
    heißt **nicht** „fehlt“: Bei mindestens einer offenen Wertung ist es auch `false`; ob die Fahrlässigkeit
    fehlt oder nur nicht feststeht, sagt `Sachverhalt.fahrlaessigFehltFeststehend` beziehungsweise
    `Sachverhalt.fahrlaessigW`. -/
def Sachverhalt.fahrlaessigFeststehend (s : Sachverhalt) : Bool :=
  decide (s.fahrlaessigW = .ja)

/-- Es steht fest, dass die Fahrlässigkeit fehlt (`fahrlaessigW = nein`): mindestens eines der vier Elemente
    ist verneint (`nein`). -/
def Sachverhalt.fahrlaessigFehltFeststehend (s : Sachverhalt) : Bool :=
  decide (s.fahrlaessigW = .nein)

/-- **Satz:** `fahrlaessigFeststehend` (`ja`) und `fahrlaessigFehltFeststehend` (`nein`) sind die beiden entschiedenen Fälle von
    `fahrlaessigW`. -/
theorem Sachverhalt.fahrlaessigW_eq (s : Sachverhalt) :
    (s.fahrlaessigFeststehend = true ↔ s.fahrlaessigW = .ja) ∧
      (s.fahrlaessigFehltFeststehend = true ↔ s.fahrlaessigW = .nein) := by
  simp [Sachverhalt.fahrlaessigFeststehend, Sachverhalt.fahrlaessigFehltFeststehend]

/-- **Satz (Monotonie von `fahrlaessigW`):** Verfeinert `s'` die offenen Wertungen von `s`, so verfeinert
    `s'.fahrlaessigW` das Ergebnis `s.fahrlaessigW`. -/
theorem Sachverhalt.fahrlaessigW_mono {s s' : Sachverhalt} (hv : s.Verfeinert s') :
    Grundlagen.Wertung.Wertung.Verfeinert s.fahrlaessigW s'.fahrlaessigW := by
  rcases hv with ⟨_, _, _, _, _, _, _, _, hs, hvo, hz, hb, _⟩
  unfold Sachverhalt.fahrlaessigW
  exact Grundlagen.Wertung.Wertung.und_mono hs
    (Grundlagen.Wertung.Wertung.und_mono hvo (Grundlagen.Wertung.Wertung.und_mono hz hb))

/-- **Satz (bestimmt bleibt bestimmt, `fahrlaessigW`):** Steht `s.fahrlaessigW` schon bei offenen Wertungen
    fest (`ja` oder `nein`), so bleibt es bei jeder Verfeinerung `s'` gleich. -/
theorem Sachverhalt.fahrlaessigW_bestimmt_bleibt {s s' : Sachverhalt} (hv : s.Verfeinert s')
    (hb : s.fahrlaessigW ≠ .offen) : s'.fahrlaessigW = s.fahrlaessigW :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (Sachverhalt.fahrlaessigW_mono hv) hb).symm

/-- § 81 Abs 2 als `Wertung`: Rauschzustand ohne Ausschluss der Zurechnungsfähigkeit (`rausch = berauscht`)
    und vorhersehbar bevorstehende gefährliche Tätigkeit (`taetigkeitVorhersehbar`), nach Kleene verknüpft
    (`Wertung.und`). Ohne `.berauscht` ergibt die Prüfung `nein`, auch wenn `taetigkeitVorhersehbar` `offen`
    ist. Der Kausalzusammenhang zwischen Rausch und Erfolg wird nicht verlangt (OGH RS0092367, Anwendung auf
    Abs 2). -/
def Sachverhalt.rauschFall81Abs2 (s : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool (decide (s.rausch = .berauscht)))
    s.taetigkeitVorhersehbar

/-- **Satz (Monotonie von `rauschFall81Abs2`):** Verfeinert `s'` die offenen Wertungen von `s`, so verfeinert
    `s'.rauschFall81Abs2` das Ergebnis `s.rauschFall81Abs2`. -/
theorem Sachverhalt.rauschFall81Abs2_mono {s s' : Sachverhalt} (hv : s.Verfeinert s') :
    Grundlagen.Wertung.Wertung.Verfeinert s.rauschFall81Abs2 s'.rauschFall81Abs2 := by
  rcases hv with ⟨_, _, _, hrausch, _, _, _, _, _, _, _, _, htaet⟩
  unfold Sachverhalt.rauschFall81Abs2
  rw [hrausch]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) htaet

/-- **Satz (bestimmt bleibt bestimmt, `rauschFall81Abs2`):** Steht `s.rauschFall81Abs2` schon bei offenen
    Wertungen fest (`ja` oder `nein`, etwa bei `rausch = keiner`), so bleibt es bei jeder Verfeinerung `s'`
    gleich. -/
theorem Sachverhalt.rauschFall81Abs2_bestimmt_bleibt {s s' : Sachverhalt} (hv : s.Verfeinert s')
    (hb : s.rauschFall81Abs2 ≠ .offen) : s'.rauschFall81Abs2 = s.rauschFall81Abs2 :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (Sachverhalt.rauschFall81Abs2_mono hv) hb).symm

/-! ## Normen und Strafrahmen -/

/-- Die Bestimmung, die den Strafrahmen einer Tötung bestimmt. Die Fälle `alt81Z1` bis `alt81Z3` gibt es
    nur in der Fassung bis 2015. -/
inductive Norm where
  | n80Abs1 | n80Abs2
  | n81Abs1 | n81Abs2 | n81Abs3
  | alt81Z1 | alt81Z2 | alt81Z3
  deriving DecidableEq, Repr

/-- Strafdrohung (Höchst- und Mindestmaß der Freiheitsstrafe in Monaten; die alternative Geldstrafe in
    § 80 Abs 1 seit 2016 ist nicht abgebildet): § 80 Abs 1 bis 1 Jahr, § 80 Abs 2 bis 2 Jahre, § 81 Abs 1
    und 2 bis 3 Jahre („Ebenso“), § 81 Abs 3 sechs Monate bis 5 Jahre; alt § 81 Abs 1 Z 1 bis 3 bis 3 Jahre. -/
def rahmen : Norm → Strafdrohung
  | .n80Abs1 => .freiheitsstrafeMonate 0 12
  | .n80Abs2 => .freiheitsstrafeMonate 0 24
  | .n81Abs1 | .n81Abs2 => .freiheitsstrafeMonate 0 36
  | .n81Abs3 => .freiheitsstrafeMonate 6 60
  | .alt81Z1 | .alt81Z2 | .alt81Z3 => .freiheitsstrafeMonate 0 36

/-- Ausgang der Prüfung. „Tatbestand nicht erfüllt“ und „offen“ sind nie „straflos im Sinn einer
    Entscheidung“: Sie sagen nur, dass die §§ 80, 81 hier keinen Strafrahmen liefern. -/
inductive Ergebnis where
  /-- Die Norm bestimmt den Strafrahmen. -/
  | norm (n : Norm)
  /-- Niemand ist gestorben: §§ 80, 81 nicht anwendbar (für Verletzungen siehe `StGB.Koerperverletzung`). -/
  | keinTod
  /-- Es fehlt die Fahrlässigkeit im Sinn des § 6 Abs 1 oder die Zurechnung („herbeiführt“); die
      §§ 80, 81 sind nicht erfüllt. Ob eine andere Strafbestimmung greift, sagt das Modell nicht. -/
  | fahrlaessigkeitFehlt
  /-- Die Fahrlässigkeit oder Zurechnung hängt an mindestens einer nicht entschiedenen Wertung
      (`sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`, `befaehigtUndZumutbar`, AP 177): keines der vier
      Elemente ist verneint, aber mindestens eines ist `offen`. Kein Strafrahmen, keine Straflosigkeit. -/
  | fahrlaessigkeitOffen
  /-- Die Grundstrafbarkeit nach `basis` (`n80Abs1`, `n80Abs2` oder in der Fassung bis 2015 `alt81Z3`)
      steht fest und `rausch = berauscht`, aber ob die gefährliche Tätigkeit vorhersehbar war
      (`taetigkeitVorhersehbar`, § 81 Abs 2 bzw. alt § 81 Abs 1 Z 2), ist `offen` (AP 177): weder
      Rauschqualifikation noch bloßer Grundtatbestand steht fest; `strafdrohung` ist daher `none`. -/
  | rauschQualifikationOffen (basis : Norm)
  /-- Rauschzustand, der die Zurechnungsfähigkeit ausschließt, ohne sonstige Fahrlässigkeit: § 81 Abs 2
      passt nicht; § 287 StGB und die Vorverlagerung der Fahrlässigkeit sind nicht modelliert. -/
  | vollrauschOffen
  /-- Seit 2016: Die Fahrlässigkeit steht fest und die Wahrscheinlichkeit des Erfolgseintritts liegt vor, aber ob das
      Verhalten „ungewöhnlich und auffallend sorgfaltswidrig“ ist (§ 6 Abs 3, `auffallendSorgfaltswidrig`), ist `offen`
      (AP 209c), und die Ausgänge „grob fahrlässig“ und „nicht grob fahrlässig“ unterscheiden sich: kein Strafrahmen,
      keine Straflosigkeit (`strafdrohung = none`). -/
  | grobeFahrlaessigkeitOffen
  deriving DecidableEq, Repr

/-- Strafdrohung eines Ergebnisses (`none`: die §§ 80, 81 liefern keine entschiedene Strafdrohung). -/
def Ergebnis.strafdrohung : Ergebnis → Option Strafdrohung
  | .norm n => some (rahmen n)
  | .keinTod => none
  | .fahrlaessigkeitFehlt => none
  | .fahrlaessigkeitOffen => none
  | .rauschQualifikationOffen _ => none
  | .vollrauschOffen => none
  | .grobeFahrlaessigkeitOffen => none

/-- Seit 2016, grob fahrlässig (`grobW = ja`): § 81 Abs 1, bei einer größeren Zahl von Menschen (zumindest zwei Tote) § 81
    Abs 3. -/
def Sachverhalt.ergebnisGrob2016 (s : Sachverhalt) : Ergebnis :=
  let mehrere := decide (2 ≤ s.tote)
  let gross := s.groessereZahl && mehrere
  if gross then .norm .n81Abs3 else .norm .n81Abs1

/-- Seit 2016, nicht grob fahrlässig (`grobW = nein`): § 81 Abs 2 bei dem Rausch-Fall (bei einer größeren Zahl Abs 3), bei
    offener Rauschqualifikation die feststehende Grundnorm mit `rauschQualifikationOffen`, sonst § 80 Abs 2 oder Abs 1 und
    bei Vollrausch `vollrauschOffen`. -/
def Sachverhalt.ergebnisOhneGrob2016 (s : Sachverhalt) : Ergebnis :=
  let mehrere := decide (2 ≤ s.tote)
  let gross := s.groessereZahl && mehrere
  match s.rauschFall81Abs2 with
  | .ja =>
    if gross then .norm .n81Abs3 else .norm .n81Abs2
  | .offen =>
    if mehrere then .rauschQualifikationOffen .n80Abs2
    else .rauschQualifikationOffen .n80Abs1
  | .nein =>
    if s.rausch = .vollrausch then .vollrauschOffen
    else if mehrere then .norm .n80Abs2
    else .norm .n80Abs1

/-- Prüfung einer Tötung nach §§ 80, 81 StGB in der Fassung `f`.

    Seit 2016: Ist die Tat fahrlässig herbeigeführt (`fahrlaessigW = ja`), gilt § 81 Abs 1 bei grober Fahrlässigkeit
    (§ 6 Abs 3) und § 81 Abs 2 bei dem Rausch-Fall (`rauschFall81Abs2 = ja`); sind das mehrere Tote im Sinn der „größeren Zahl“
    (`groessereZahl` und zumindest zwei Tote), gilt § 81 Abs 3. Ist bei `rausch = berauscht` ohne grobe
    Fahrlässigkeit `taetigkeitVorhersehbar = offen`, liefert die Prüfung `rauschQualifikationOffen` mit der
    feststehenden Grundnorm (`n80Abs2` bei mehreren Toten, sonst `n80Abs1`). Sonst § 80 Abs 2 bei mehreren,
    sonst Abs 1. Bei Rausch ohne Zurechnungsfähigkeit und ohne grobe Fahrlässigkeit: `vollrauschOffen`.
    Ist mindestens eine der vier Fahrlässigkeitswertungen (`sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`,
    `befaehigtUndZumutbar`) `nein`, ist das Ergebnis `fahrlaessigkeitFehlt`; ist keine `nein`, aber
    mindestens eine `offen`, ist das Ergebnis `fahrlaessigkeitOffen` (AP 177). Ist `grobW` offen (AP 209c), berechnet die
    Prüfung beide Ausgänge (`Sachverhalt.ergebnisGrob2016` und `Sachverhalt.ergebnisOhneGrob2016`): Sind sie gleich, steht das
    Ergebnis fest; sonst `grobeFahrlaessigkeitOffen`.

    Bis 2015: § 81 Abs 1 Z 1 (besonders gefährliche Verhältnisse), Z 2 (Rausch; bei offenem
    `taetigkeitVorhersehbar` `rauschQualifikationOffen` mit Grundnorm `alt81Z3` oder `n80Abs1`), Z 3
    (gefährliches Tier), sonst § 80; Mehrfachtötung und größere Zahl kannte die alte Fassung nicht. -/
def beurteile (f : Fassung) (s : Sachverhalt) : Ergebnis :=
  if s.tote = 0 then .keinTod
  else match s.fahrlaessigW with
    | .nein => .fahrlaessigkeitFehlt
    | .offen => .fahrlaessigkeitOffen
    | .ja =>
      match f with
      | .bis2015 =>
        if s.besondersGefaehrlich then .norm .alt81Z1
        else match s.rauschFall81Abs2 with
          | .ja => .norm .alt81Z2
          | .offen =>
            if s.gefaehrlichesTier then .rauschQualifikationOffen .alt81Z3
            else .rauschQualifikationOffen .n80Abs1
          | .nein =>
            if s.gefaehrlichesTier then .norm .alt81Z3
            else .norm .n80Abs1
      | .ab2016 =>
        match s.grobW with
        | .ja => s.ergebnisGrob2016
        | .nein => s.ergebnisOhneGrob2016
        | .offen =>
          if s.ergebnisGrob2016 = s.ergebnisOhneGrob2016 then s.ergebnisGrob2016
          else .grobeFahrlaessigkeitOffen

/-- Höchstmaß der Freiheitsstrafe in Monaten (0 ohne Freiheitsstrafe). -/
def hoechstmonate : Strafdrohung → Nat
  | .freiheitsstrafeMonate _ h => h
  | _ => 0

/-- Höchstmaß eines Ergebnisses; 0, wenn die §§ 80, 81 keinen Strafrahmen liefern. -/
def Ergebnis.hoechst (e : Ergebnis) : Nat :=
  match e.strafdrohung with
  | some d => hoechstmonate d
  | none => 0

/-- § 61 Satz 2 StGB: Für Taten vor dem 1. Jänner 2016 gilt das alte Recht, wenn es in der Gesamtauswirkung
    günstiger war (Parameter `altGuenstiger`); sonst die neue Fassung. Taten ab 2016: stets neu. -/
def fassungNach61 (tatVor2016 altGuenstiger : Bool) : Fassung :=
  if tatVor2016 && altGuenstiger then .bis2015 else .ab2016

/-! ## Sätze -/

/-- Hilfssatz: Der Ausgang ohne grobe Fahrlässigkeit ist nie § 81 Abs 1. -/
theorem Sachverhalt.ergebnisOhneGrob2016_ne_81Abs1 (s : Sachverhalt) :
    s.ergebnisOhneGrob2016 ≠ .norm .n81Abs1 := by
  unfold Sachverhalt.ergebnisOhneGrob2016
  cases s.rauschFall81Abs2 <;> dsimp only <;> split <;> intro h <;> first | cases h | (split at h <;> cases h)

/-- Hilfssatz: `grobW` ist `ja` genau dann, wenn beide Elemente vorliegen. -/
theorem Sachverhalt.grobW_ja_iff (s : Sachverhalt) :
    s.grobW = .ja ↔ s.auffallendSorgfaltswidrig = .ja ∧ s.geradezuWahrscheinlich = .ja := by
  unfold Sachverhalt.grobW
  cases s.auffallendSorgfaltswidrig <;> cases s.geradezuWahrscheinlich <;>
    simp [Grundlagen.Wertung.Wertung.und]

/-- **Satz (Verhalten wie bisher, `grobW`, AP 209c Gruppe 7):** Ist die Wahrscheinlichkeit entschieden (`ja` oder `nein`), rechnet
    `grobW` wie die frühere Fassung mit `geradezuWahrscheinlich : Bool` (`ja` als `true`): Kleene-„und“ der Sorgfaltswidrigkeit
    mit der Tatsache. -/
theorem Sachverhalt.grobW_wie_bisher (s : Sachverhalt) (h : s.geradezuWahrscheinlich ≠ .offen) :
    s.grobW = Grundlagen.Wertung.Wertung.und s.auffallendSorgfaltswidrig
      (Grundlagen.Wertung.Wertung.ofBool (decide (s.geradezuWahrscheinlich = .ja))) := by
  unfold Sachverhalt.grobW
  cases hg : s.geradezuWahrscheinlich <;> simp_all [Grundlagen.Wertung.Wertung.ofBool]

/-- Befund: Nur wer ungewöhnlich und auffallend sorgfaltswidrig handelt und dessen Erfolg geradezu
    wahrscheinlich vorhersehbar war, ist grob fahrlässig (OGH RS0135382): führt die Prüfung zu § 81 Abs 1,
    liegen beide Elemente vor (die Sorgfaltswidrigkeit entschieden als `ja`). -/
theorem grobe_fahrlaessigkeit_braucht_beide_elemente (s : Sachverhalt)
    (h : beurteile .ab2016 s = .norm .n81Abs1) :
    s.auffallendSorgfaltswidrig = .ja ∧ s.geradezuWahrscheinlich = .ja := by
  refine (Sachverhalt.grobW_ja_iff s).1 ?_
  unfold beurteile at h
  by_cases h0 : s.tote = 0
  · simp [h0] at h
  · cases hfw : s.fahrlaessigW with
    | nein => simp [h0, hfw] at h
    | offen => simp [h0, hfw] at h
    | ja =>
      cases hgw : s.grobW with
      | ja => rfl
      | nein =>
        simp [h0, hfw, hgw] at h
        exact absurd h (Sachverhalt.ergebnisOhneGrob2016_ne_81Abs1 s)
      | offen =>
        simp only [h0, hfw, hgw] at h
        by_cases heq : s.ergebnisGrob2016 = s.ergebnisOhneGrob2016
        · simp only [heq, ↓reduceIte] at h
          exact absurd h (Sachverhalt.ergebnisOhneGrob2016_ne_81Abs1 s)
        · simp [heq] at h

/-- Hilfssatz: Ohne grobe Fahrlässigkeit, ohne Rausch-Fall, ohne Vollrausch und mit höchstens einem Toten
    ist es seit 2016 § 80 Abs 1. -/
theorem ab2016_einfach (t : Sachverhalt) (h0 : t.tote ≠ 0) (hf : t.fahrlaessigFeststehend = true)
    (hg : t.grobW = .nein) (hr : t.rauschFall81Abs2 = .nein) (hv : t.rausch ≠ .vollrausch)
    (hm : ¬ 2 ≤ t.tote) : beurteile .ab2016 t = .norm .n80Abs1 := by
  have hfw : t.fahrlaessigW = .ja := (t.fahrlaessigW_eq.1).mp hf
  simp [beurteile, Sachverhalt.ergebnisOhneGrob2016, h0, hfw, hg, hr, hv, hm]

/-- Befund: Der Rausch-Fall hat dieselbe Strafdrohung wie die grobe Fahrlässigkeit („Ebenso“, § 81 Abs 2). -/
theorem rausch_wie_grob : rahmen .n81Abs2 = rahmen .n81Abs1 := rfl

/-- Befund: Wer fahrlässig tötet und sich zuvor berauscht hat, ohne grob fahrlässig zu handeln, hat
    mindestens das Dreifache der Höchststrafe des § 80 Abs 1 zu erwarten (36 statt 12 Monate), wenn die
    gefährliche Tätigkeit vorhersehbar war (`taetigkeitVorhersehbar = ja`). -/
theorem rausch_hebt_strafrahmen (s : Sachverhalt) (h1 : s.tote = 1) (hf : s.fahrlaessigFeststehend = true)
    (hr : s.rausch = .berauscht) (ht : s.taetigkeitVorhersehbar = .ja) (hg : s.grobW = .nein) :
    (beurteile .ab2016 s).hoechst = 3 * (beurteile .ab2016 { s with rausch := .keiner }).hoechst := by
  have hfw : s.fahrlaessigW = .ja := (s.fahrlaessigW_eq.1).mp hf
  have hrf : s.rauschFall81Abs2 = .ja := by
    simp [Sachverhalt.rauschFall81Abs2, hr, ht, Grundlagen.Wertung.Wertung.ofBool,
      Grundlagen.Wertung.Wertung.und]
  have hrf0 : ({ s with rausch := .keiner } : Sachverhalt).rauschFall81Abs2 = .nein := by
    simp [Sachverhalt.rauschFall81Abs2, Grundlagen.Wertung.Wertung.ofBool,
      Grundlagen.Wertung.Wertung.und]
  have hm : ¬ 2 ≤ s.tote := by omega
  have h0 : s.tote ≠ 0 := by omega
  have e1 : beurteile .ab2016 s = .norm .n81Abs2 := by
    simp [beurteile, Sachverhalt.ergebnisOhneGrob2016, h0, hfw, hg, hrf, hm]
  have e2 := ab2016_einfach ({ s with rausch := .keiner } : Sachverhalt) h0 hf hg hrf0 (by simp) hm
  rw [e1, e2]
  decide

/-- Befund: Der Kausalzusammenhang zwischen Rausch und Erfolg ändert das Ergebnis nicht
    (OGH RS0092367, Anwendung auf § 81 Abs 2). -/
theorem rausch_ursaechlichkeit_unerheblich (f : Fassung) (s : Sachverhalt) (b : Bool) :
    beurteile f { s with rauschUrsaechlich := b } = beurteile f s := by
  simp [beurteile, Sachverhalt.fahrlaessigW, Sachverhalt.grobW, Sachverhalt.ergebnisGrob2016,
    Sachverhalt.ergebnisOhneGrob2016, Sachverhalt.rauschFall81Abs2]

/-- Befund: Die Zahl der Strafrahmen steigt mit der Schwere: § 81 Abs 1 ist nie milder als § 80 Abs 1
    und § 81 Abs 3 ist nie milder als § 81 Abs 1 (Höchstmaß und Mindestmaß). -/
theorem staffelung :
    hoechstmonate (rahmen .n80Abs1) ≤ hoechstmonate (rahmen .n80Abs2) ∧
    hoechstmonate (rahmen .n80Abs2) ≤ hoechstmonate (rahmen .n81Abs1) ∧
    hoechstmonate (rahmen .n81Abs1) ≤ hoechstmonate (rahmen .n81Abs3) := by
  decide

/-! ## Verbindung zu `StGB.Koerperverletzung` (Tod nach fahrlässiger Körperverletzung, § 88 Abs 3) -/

/-- Sachverhalt der Tötung zu einer Körperverletzungs-`Tat` mit Todesfolge und fahrlässiger Schuldform:
    leichte Fahrlässigkeit ist „fahrlässig“ ohne die zwei Elemente des § 6 Abs 3, grobe hat beide. Die
    fahrlässige Schuldform setzt `sorgfaltswidrig`, `vorhersehbar` und `befaehigtUndZumutbar` als `ja`
    voraus; `zurechenbar := ja` übernimmt die Voraussetzung der Todesfolge (`Tat.tod`, Tod herbeigeführt
    und zurechenbar). Da kein Rausch vorliegt (`rausch := keiner`), bleibt `taetigkeitVorhersehbar := offen`
    unerheblich. Andere Schuldformen (Vorsatz, Absicht) führen zu §§ 86, 87 (`beurteile` dort), nicht
    hierher. -/
def zuToetung (t : Koerperverletzung.Tat) : Option Sachverhalt :=
  match t.schuld with
  | .leichteFahrlaessigkeit =>
    some { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja, befaehigtUndZumutbar := .ja,
           auffallendSorgfaltswidrig := .nein }
  | .grobeFahrlaessigkeit =>
    some { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja, befaehigtUndZumutbar := .ja,
           auffallendSorgfaltswidrig := .ja, geradezuWahrscheinlich := .ja }
  | _ => none

/-- Befund: Stirbt das Opfer einer fahrlässigen Körperverletzung, gilt nicht § 88, sondern bei leichter
    Fahrlässigkeit § 80 Abs 1 (bis 1 Jahr) und bei grober § 81 Abs 1 (bis 3 Jahre). Das schließt die Lücke
    `Ergebnis.fahrlaessigeToetung80` aus `StGB.Koerperverletzung`. -/
theorem kv_tod_in_80_oder_81 :
    let leicht : Koerperverletzung.Tat :=
      { schuld := .leichteFahrlaessigkeit, gesundheitsschaedigungTage := 0, tod := true }
    let grob : Koerperverletzung.Tat := { leicht with schuld := .grobeFahrlaessigkeit }
    Koerperverletzung.beurteile .ab2020 leicht = .fahrlaessigeToetung80 ∧
    Koerperverletzung.beurteile .ab2020 grob = .fahrlaessigeToetung80 ∧
    ((zuToetung leicht).map (beurteile .ab2016)) = some (.norm .n80Abs1) ∧
    ((zuToetung grob).map (beurteile .ab2016)) = some (.norm .n81Abs1) := by
  decide

/-- § 88 Abs 3 zweiter Fall: Wer in dem in § 81 Abs 2 bezeichneten Fall (Rausch) einen anderen verletzt,
    wird wie ein grob Fahrlässiger bestraft. Die Funktion hebt leichte Fahrlässigkeit bei Rausch auf grobe
    an und lässt alles andere unverändert. Der Parameter `rauschFall` ist `Bool` ohne Offen-Zustand; die
    dreiwertige Rausch-Wertung steht in `rauschFall81Abs2` und im Ausgang `rauschQualifikationOffen`. -/
def mitRausch (t : Koerperverletzung.Tat) (rauschFall : Bool) : Koerperverletzung.Tat :=
  if rauschFall && t.schuld == .leichteFahrlaessigkeit then { t with schuld := .grobeFahrlaessigkeit } else t

/-- Befund: Eine leicht fahrlässige leichte Körperverletzung (10 Tage) ist an sich nach § 88 Abs 2 Z 2
    nicht zu bestrafen; im Rausch-Fall gilt § 88 Abs 3, bis 6 Monate. -/
theorem rausch_88_abs3 :
    let t : Koerperverletzung.Tat := { schuld := .leichteFahrlaessigkeit, gesundheitsschaedigungTage := 10 }
    Koerperverletzung.beurteile .ab2020 t = .norm .n88Abs2Straflos ∧
    Koerperverletzung.beurteile .ab2020 (mitRausch t true) = .norm .n88Abs3 ∧
    (Koerperverletzung.beurteile .ab2020 (mitRausch t true)).strafdrohung = some (.freiheitsstrafeMonate 0 6) := by
  decide

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang von `beurteile` und jede Norm kommt vor) -/

/-- Fahrlässige Tötung eines Menschen ohne weitere Merkmale. Die vier Wertungen `sorgfaltswidrig`,
    `vorhersehbar`, `zurechenbar` und `befaehigtUndZumutbar` sind hier mit `ja` entschieden (Annahme des
    Beispiels; ohne Angabe `{}` wären alle vier `offen`, siehe `einfach_offen`); die Sorgfaltswidrigkeit des § 6 Abs 3 ist
    ausdrücklich verneint (`auffallendSorgfaltswidrig := nein`, früher `false`; `geradezuWahrscheinlich` bleibt `offen`, das
    Ergebnis ist `nein`); mangels Rausch
    (`rausch := keiner`) bleibt `taetigkeitVorhersehbar := offen` unerheblich. -/
def einfach : Sachverhalt :=
  { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja, befaehigtUndZumutbar := .ja,
    auffallendSorgfaltswidrig := .nein }

/-- Grob fahrlässige Tötung eines Menschen: beide Elemente des § 6 Abs 3 liegen vor (die Sorgfaltswidrigkeit ist
    ausdrücklich als `ja` angenommen). -/
def grobSv : Sachverhalt := { einfach with auffallendSorgfaltswidrig := .ja, geradezuWahrscheinlich := .ja }

/-- **Beispiel (offene Wertungen, AP 177):** Ohne Entscheidung der vier Fahrlässigkeitswertungen (`{}`) oder
    sobald mindestens eine dieser vier Wertungen `offen` und keine `nein` ist, liefert `beurteile` den
    Ausgang `fahrlaessigkeitOffen` (kein Strafrahmen und keine Straflosigkeit). Mit viermal `ja` gilt
    § 80 Abs 1, mit einem `nein` fehlt die Fahrlässigkeit. Bei `rausch := berauscht` und offenem
    `taetigkeitVorhersehbar` steht die Grundstrafbarkeit (§ 80 Abs 1 bzw. Abs 2) fest, aber die
    Rauschqualifikation bleibt offen (`rauschQualifikationOffen`, `strafdrohung = none`). -/
theorem einfach_offen :
    beurteile .ab2016 {} = .fahrlaessigkeitOffen ∧
    (beurteile .ab2016 {}).strafdrohung = none ∧
    beurteile .ab2016 { einfach with sorgfaltswidrig := .offen } = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 { einfach with vorhersehbar := .offen } = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 { einfach with zurechenbar := .offen } = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 { einfach with befaehigtUndZumutbar := .offen } = .fahrlaessigkeitOffen ∧
    (beurteile .ab2016 { einfach with befaehigtUndZumutbar := .offen }).strafdrohung = none ∧
    beurteile .ab2016 { einfach with befaehigtUndZumutbar := .ja } = .norm .n80Abs1 ∧
    beurteile .ab2016 { einfach with befaehigtUndZumutbar := .nein } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 { grobSv with befaehigtUndZumutbar := .offen } = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 { einfach with rausch := .berauscht } = .rauschQualifikationOffen .n80Abs1 ∧
    (beurteile .ab2016 { einfach with rausch := .berauscht }).strafdrohung = none ∧
    beurteile .ab2016 { einfach with rausch := .berauscht, taetigkeitVorhersehbar := .nein } = .norm .n80Abs1 ∧
    beurteile .ab2016 { einfach with rausch := .berauscht, taetigkeitVorhersehbar := .ja } = .norm .n81Abs2 ∧
    beurteile .ab2016 { einfach with tote := 2, rausch := .berauscht } = .rauschQualifikationOffen .n80Abs2 ∧
    beurteile .bis2015 { einfach with rausch := .berauscht } = .rauschQualifikationOffen .n80Abs1 ∧
    beurteile .bis2015 { einfach with rausch := .berauscht, gefaehrlichesTier := true }
      = .rauschQualifikationOffen .alt81Z3 := by decide

/-- **Satz (bestimmt bleibt bestimmt, AP 177, AP 209c):** Ist `beurteile f s` schon bei offenen Wertungen weder
    `fahrlaessigkeitOffen` noch `rauschQualifikationOffen` noch `grobeFahrlaessigkeitOffen` (`keinTod`,
    `fahrlaessigkeitFehlt`, `vollrauschOffen` oder eine Norm), so bleibt das Ergebnis bei jeder Verfeinerung `s'`
    (`Sachverhalt.Verfeinert`) gleich. -/
theorem beurteile_bestimmt_bleibt (f : Fassung) {s s' : Sachverhalt} (hv : s.Verfeinert s')
    (hb : beurteile f s ≠ .fahrlaessigkeitOffen)
    (hg : beurteile f s ≠ .grobeFahrlaessigkeitOffen)
    (hr : ∀ b, beurteile f s ≠ .rauschQualifikationOffen b) :
    beurteile f s' = beurteile f s := by
  have hm := Sachverhalt.fahrlaessigW_mono hv
  have hrm := Sachverhalt.rauschFall81Abs2_mono hv
  have hgm := Sachverhalt.grobW_mono hv
  rcases hv with ⟨htote, _, _, hrausch, _, hgross, hbes, htier, _, _, _, _, _⟩
  by_cases h0 : s.tote = 0
  · simp [beurteile, ← htote, h0]
  · cases hfw : s.fahrlaessigW with
    | offen =>
      exfalso; apply hb; simp [beurteile, h0, hfw]
    | nein =>
      have hfw' : s'.fahrlaessigW = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hfw] using hm) (by decide)).symm
      simp [beurteile, ← htote, h0, hfw, hfw']
    | ja =>
      have hfw' : s'.fahrlaessigW = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hfw] using hm) (by decide)).symm
      cases f with
      | bis2015 =>
        by_cases hbg : s.besondersGefaehrlich = true
        · simp [beurteile, ← htote, h0, hfw, hfw', ← hbes, hbg]
        · cases hrf : s.rauschFall81Abs2 with
          | offen =>
            exfalso
            cases hgt : s.gefaehrlichesTier with
            | true => apply hr .alt81Z3; simp [beurteile, h0, hfw, hbg, hrf, hgt]
            | false => apply hr .n80Abs1; simp [beurteile, h0, hfw, hbg, hrf, hgt]
          | ja =>
            have hrf' : s'.rauschFall81Abs2 = .ja :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hrf] using hrm) (by decide)).symm
            simp [beurteile, ← htote, h0, hfw, hfw', ← hbes, hbg, hrf, hrf']
          | nein =>
            have hrf' : s'.rauschFall81Abs2 = .nein :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hrf] using hrm) (by decide)).symm
            simp [beurteile, ← htote, h0, hfw, hfw', ← hbes, hbg, hrf, hrf', htier]
      | ab2016 =>
        have hmit : s'.ergebnisGrob2016 = s.ergebnisGrob2016 := by
          simp [Sachverhalt.ergebnisGrob2016, ← hgross, ← htote]
        have hohne : s.rauschFall81Abs2 ≠ .offen → s'.ergebnisOhneGrob2016 = s.ergebnisOhneGrob2016 := by
          intro hrf
          have hrf' : s'.rauschFall81Abs2 = s.rauschFall81Abs2 :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hrm hrf).symm
          simp [Sachverhalt.ergebnisOhneGrob2016, hrf', ← hgross, ← htote, ← hrausch]
        cases hgw : s.grobW with
        | ja =>
          have hgw' : s'.grobW = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hgw] using hgm) (by decide)).symm
          simp [beurteile, ← htote, h0, hfw, hfw', hgw, hgw', hmit]
        | nein =>
          have hgw' : s'.grobW = .nein :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hgw] using hgm) (by decide)).symm
          have hrf : s.rauschFall81Abs2 ≠ .offen := by
            intro hrf
            by_cases hme : 2 ≤ s.tote
            · apply hr .n80Abs2; simp [beurteile, Sachverhalt.ergebnisOhneGrob2016, h0, hfw, hgw, hrf, hme]
            · apply hr .n80Abs1; simp [beurteile, Sachverhalt.ergebnisOhneGrob2016, h0, hfw, hgw, hrf, hme]
          simp [beurteile, ← htote, h0, hfw, hfw', hgw, hgw', hohne hrf]
        | offen =>
          have heq : s.ergebnisGrob2016 = s.ergebnisOhneGrob2016 := by
            apply Decidable.byContradiction
            intro hne
            apply hg
            simp [beurteile, h0, hfw, hgw, hne]
          have hbeu : beurteile .ab2016 s = s.ergebnisGrob2016 := by
            simp [beurteile, h0, hfw, hgw, heq]
          have hrf : s.rauschFall81Abs2 ≠ .offen := by
            intro hrf
            have : s.ergebnisOhneGrob2016 = .rauschQualifikationOffen .n80Abs2 ∨
                s.ergebnisOhneGrob2016 = .rauschQualifikationOffen .n80Abs1 := by
              unfold Sachverhalt.ergebnisOhneGrob2016
              rw [hrf]
              by_cases hme : decide (2 ≤ s.tote) = true <;> simp [hme]
            have hgn : ∀ b, s.ergebnisGrob2016 ≠ .rauschQualifikationOffen b := by
              intro b
              unfold Sachverhalt.ergebnisGrob2016
              dsimp only
              split <;> intro h <;> cases h
            rcases this with h1 | h1 <;> exact hgn _ (heq.trans h1)
          have hoh := hohne hrf
          rw [hbeu]
          cases hgw' : s'.grobW with
          | ja => simp [beurteile, ← htote, h0, hfw', hgw', hmit]
          | nein => simp [beurteile, ← htote, h0, hfw', hgw', hoh, ← heq]
          | offen => simp [beurteile, ← htote, h0, hfw', hgw', hmit, hoh, ← heq]

/-- **Satz (bestimmt bleibt bestimmt, `befaehigtUndZumutbar`, AP 177):** Ist die Wertung `befaehigtUndZumutbar` offen und das Ergebnis dennoch nicht
    `fahrlaessigkeitOffen` (kein Toter, oder ein Element der Fahrlässigkeit fehlt), so bleibt es bei jeder Entscheidung der Wertung
    dabei. Die Befähigung muss dann nicht geklärt werden. -/
theorem beurteile_offen_bleibt (f : Fassung) (s : Sachverhalt) (w : Grundlagen.Wertung.Wertung)
    (h : s.befaehigtUndZumutbar = .offen) (hb : beurteile f s ≠ .fahrlaessigkeitOffen) :
    beurteile f { s with befaehigtUndZumutbar := w } = beurteile f s := by
  have hnotJa : s.fahrlaessigW ≠ .ja := by
    unfold Sachverhalt.fahrlaessigW
    rw [h]
    cases s.sorgfaltswidrig <;> cases s.vorhersehbar <;> cases s.zurechenbar <;> decide
  have hr : ∀ b, beurteile f s ≠ .rauschQualifikationOffen b := by
    intro b
    unfold beurteile
    by_cases h0 : s.tote = 0
    · simp [h0]
    · cases hfw : s.fahrlaessigW with
      | ja => exact absurd hfw hnotJa
      | nein => simp [h0]
      | offen => simp [h0]
  have hgO : beurteile f s ≠ .grobeFahrlaessigkeitOffen := by
    unfold beurteile
    by_cases h0 : s.tote = 0
    · simp [h0]
    · cases hfw : s.fahrlaessigW with
      | ja => exact absurd hfw hnotJa
      | nein => simp [h0]
      | offen => simp [h0]
  exact beurteile_bestimmt_bleibt f
    ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      by rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ hb hgO hr

/-- Anwendung auf konkrete Beispiele (Nicht-Leerheit der Annahmen: offene Wertungen werden echt verfeinert,
    Ergebnis steht schon fest): `beurteile_offen_bleibt`, `beurteile_bestimmt_bleibt`,
    `Sachverhalt.fahrlaessigW_bestimmt_bleibt` und `Sachverhalt.rauschFall81Abs2_bestimmt_bleibt`. -/
example : beurteile .ab2016 { einfach with sorgfaltswidrig := .nein, befaehigtUndZumutbar := .ja } =
    beurteile .ab2016 { einfach with sorgfaltswidrig := .nein, befaehigtUndZumutbar := .offen } :=
  beurteile_offen_bleibt .ab2016 { einfach with sorgfaltswidrig := .nein, befaehigtUndZumutbar := .offen } .ja rfl
    (by decide)

example : beurteile .ab2016 { sorgfaltswidrig := .nein, vorhersehbar := .ja, zurechenbar := .ja,
                              befaehigtUndZumutbar := .ja, taetigkeitVorhersehbar := .ja } =
    beurteile .ab2016 { sorgfaltswidrig := .nein } :=
  beurteile_bestimmt_bleibt .ab2016
    ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
    (by decide) (by decide) (by intro b; simp [beurteile, Sachverhalt.fahrlaessigW, Grundlagen.Wertung.Wertung.und])

example : beurteile .ab2016 { einfach with tote := 0, taetigkeitVorhersehbar := .ja } =
    beurteile .ab2016 { tote := 0 } :=
  beurteile_bestimmt_bleibt .ab2016
    ⟨rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
    (by decide) (by decide) (by intro b; simp [beurteile])

example : ({ sorgfaltswidrig := .nein, vorhersehbar := .ja, zurechenbar := .ja,
             befaehigtUndZumutbar := .ja } : Sachverhalt).fahrlaessigW =
    ({ sorgfaltswidrig := .nein } : Sachverhalt).fahrlaessigW :=
  Sachverhalt.fahrlaessigW_bestimmt_bleibt
    ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide)

example : ({ einfach with taetigkeitVorhersehbar := .ja } : Sachverhalt).rauschFall81Abs2 =
    einfach.rauschFall81Abs2 :=
  Sachverhalt.rauschFall81Abs2_bestimmt_bleibt
    ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
    (by decide)

example : beurteile .ab2016 { grobSv with rausch := .berauscht, taetigkeitVorhersehbar := .ja } =
    beurteile .ab2016 { grobSv with rausch := .berauscht } :=
  beurteile_bestimmt_bleibt .ab2016
    ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
    (by decide) (by decide)
    (by intro b; simp [beurteile, grobSv, einfach, Sachverhalt.fahrlaessigW, Sachverhalt.grobW,
      Sachverhalt.ergebnisGrob2016, Grundlagen.Wertung.Wertung.und])

/-- Der Sachverhalt als Eingabe: `s'` verfeinert `s` im Sinn von `Sachverhalt.Verfeinert`; entschieden heißt: keine der
    sieben Wertungen (`sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`, `befaehigtUndZumutbar`,
    `auffallendSorgfaltswidrig`, `geradezuWahrscheinlich`, `taetigkeitVorhersehbar`) ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Sachverhalt :=
  ⟨Sachverhalt.Verfeinert,
   fun s => s.sorgfaltswidrig ≠ .offen ∧ s.vorhersehbar ≠ .offen ∧ s.zurechenbar ≠ .offen ∧
     s.befaehigtUndZumutbar ≠ .offen ∧ s.auffallendSorgfaltswidrig ≠ .offen ∧ s.geradezuWahrscheinlich ≠ .offen ∧
     s.taetigkeitVorhersehbar ≠ .offen⟩

/-- **Satz (Monotonie, `grobW`, Schnittstelle):** Entscheidet man die Sorgfaltswidrigkeit des § 6 Abs 3, verfeinert sich
    `grobW`. -/
theorem grobW_monoton : Grundlagen.WertungSchnittstelle.Monoton Sachverhalt.grobW := fun _ _ h => Sachverhalt.grobW_mono h

/-- **Satz (Exaktheit, `grobW`, Schnittstelle):** Ist `grobW` offen, gibt es zwei Verfeinerungen, die es zu `ja` und zu `nein`
    entscheiden: Jede offene der beiden Wertungen (`auffallendSorgfaltswidrig`, `geradezuWahrscheinlich`) wird einmal auf `ja`
    und einmal auf `nein` gesetzt (`Grundlagen.WertungSchnittstelle.Exakt.entscheide`). Beide Wertungen kommen in `grobW` genau
    einmal vor (read-once). -/
theorem grobW_exakt : Grundlagen.WertungSchnittstelle.Exakt Sachverhalt.grobW := by
  open Grundlagen.WertungSchnittstelle in
  refine Exakt.entscheide
    (fun pos s => { s with
      auffallendSorgfaltswidrig := entscheideWertung s.auffallendSorgfaltswidrig (Grundlagen.Wertung.Wertung.ofBool pos)
      geradezuWahrscheinlich := entscheideWertung s.geradezuWahrscheinlich (Grundlagen.Wertung.Wertung.ofBool pos) })
    ?_ ?_
  · intro pos s
    exact ⟨rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, rfl, rfl, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
  · intro pos s
    exact (entscheideWertung_und _ _ pos).symm

/-- **Satz (Vollständigkeit, `grobW`, Schnittstelle):** Sind die Wertungen des Sachverhalts entschieden, ist `grobW` entschieden. -/
theorem grobW_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig Sachverhalt.grobW := by
  rintro s ⟨_, _, _, _, ha, hg, _⟩
  show s.grobW ≠ .offen
  unfold Sachverhalt.grobW
  revert ha hg
  cases s.auffallendSorgfaltswidrig <;> cases s.geradezuWahrscheinlich <;> simp [Grundlagen.Wertung.Wertung.und]

/-- **Satz (Monotonie und Exaktheit, `grobW`, Schnittstelle):** `grobW_monoton` und `grobW_exakt`; damit ist `grobW` offen
    genau dann, wenn zwei Verfeinerungen der Sorgfaltswidrigkeit verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem grobW_monoton_exakt : Grundlagen.WertungSchnittstelle.Monoton Sachverhalt.grobW ∧ Grundlagen.WertungSchnittstelle.Exakt Sachverhalt.grobW :=
  ⟨grobW_monoton, grobW_exakt⟩

/-- **Beispiel (offene Sorgfaltswidrigkeit, AP 209c):** Ist „ungewöhnlich und auffallend sorgfaltswidrig“ offen und der
    Erfolgseintritt geradezu wahrscheinlich, hängt der Strafrahmen daran (`grobeFahrlaessigkeitOffen`, `strafdrohung = none`);
    mit `ja` gilt § 81 Abs 1, mit `nein` § 80 Abs 1. Fehlt die Wahrscheinlichkeit, ist die Sache entschieden (`nein`), auch
    bei offener Sorgfaltswidrigkeit. Im Rausch-Fall bleibt es offen, ob § 81 Abs 1 oder Abs 2 gilt (verschiedene Normen mit
    demselben Rahmen); bei einer größeren Zahl von Toten führen beide Wege zu § 81 Abs 3, dann steht das Ergebnis fest.
    Eine „größere Zahl“ ohne mindestens zwei Tote ändert bei grober Fahrlässigkeit nichts (§ 81 Abs 1, nicht Abs 3).
    Die Fassung bis 2015 kennt § 6 Abs 3 an dieser Stelle nicht. -/
theorem grobe_fahrlaessigkeit_offen_beispiele :
    let off : Sachverhalt := { einfach with auffallendSorgfaltswidrig := .offen, geradezuWahrscheinlich := .ja }
    beurteile .ab2016 off = .grobeFahrlaessigkeitOffen ∧ (beurteile .ab2016 off).strafdrohung = none ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .ja } = .norm .n81Abs1 ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .nein } = .norm .n80Abs1 ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .ja, groessereZahl := true } = .norm .n81Abs1 ∧
    beurteile .ab2016 { off with geradezuWahrscheinlich := .nein } = .norm .n80Abs1 ∧
    beurteile .ab2016 { off with geradezuWahrscheinlich := .offen } = .grobeFahrlaessigkeitOffen ∧
    -- ohne Angabe ist die Wahrscheinlichkeit `offen` (Voreinstellung), nicht `nein`
    beurteile .ab2016 { einfach with auffallendSorgfaltswidrig := .ja } = .grobeFahrlaessigkeitOffen ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .ja, geradezuWahrscheinlich := .offen } =
      .grobeFahrlaessigkeitOffen ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .ja, geradezuWahrscheinlich := .nein } = .norm .n80Abs1 ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .offen, geradezuWahrscheinlich := .offen } =
      .grobeFahrlaessigkeitOffen ∧
    beurteile .ab2016 { off with auffallendSorgfaltswidrig := .nein, geradezuWahrscheinlich := .offen } = .norm .n80Abs1 ∧
    beurteile .ab2016 { off with rausch := .berauscht, taetigkeitVorhersehbar := .ja } = .grobeFahrlaessigkeitOffen ∧
    beurteile .ab2016 { off with tote := 12, groessereZahl := true, rausch := .berauscht, taetigkeitVorhersehbar := .ja } =
      .norm .n81Abs3 ∧
    beurteile .bis2015 off = .norm .n80Abs1 := by
  decide

/-- **Beispiel (was bei offenen Wertungen feststeht, AP 177):** Ein einzelnes verneintes Element
    (`sorgfaltswidrig := nein` oder `zurechenbar := nein`) erzwingt `fahrlaessigkeitFehlt`, auch wenn alle
    übrigen Wertungen `offen` sind; bei `tote := 0` steht `keinTod` bei fünfmal `offen` fest; bei grober
    Fahrlässigkeit steht § 81 Abs 1 auch bei offenem `taetigkeitVorhersehbar` fest. -/
theorem offene_befaehigung_feststehend :
    beurteile .ab2016 { sorgfaltswidrig := .nein } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 { zurechenbar := .nein } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 { einfach with sorgfaltswidrig := .nein, befaehigtUndZumutbar := .offen } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 { einfach with sorgfaltswidrig := .nein, befaehigtUndZumutbar := .nein } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 { einfach with sorgfaltswidrig := .nein, befaehigtUndZumutbar := .ja } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 { tote := 0 } = .keinTod ∧
    beurteile .ab2016 { grobSv with rausch := .berauscht } = .norm .n81Abs1 := by decide

/-- Alle Ausgänge und alle Normen der neuen Fassung: kein Tod, fehlende Fahrlässigkeit, Fahrlässigkeit
    offen, Rauschqualifikation offen, grobe Fahrlässigkeit offen, Vollrausch, § 80 Abs 1 und 2, § 81 Abs 1, 2 und 3. In den
    Rausch-Beispielen für § 81 Abs 2 und 3 ist `taetigkeitVorhersehbar := ja` ausdrücklich angenommen. -/
theorem alle_ausgaenge_ab2016 :
    beurteile .ab2016 { einfach with tote := 0 } = .keinTod ∧
    beurteile .ab2016 { einfach with sorgfaltswidrig := .nein } = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 {} = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 { einfach with rausch := .berauscht } = .rauschQualifikationOffen .n80Abs1 ∧
    beurteile .ab2016 { einfach with rausch := .vollrausch } = .vollrauschOffen ∧
    beurteile .ab2016 einfach = .norm .n80Abs1 ∧
    beurteile .ab2016 { einfach with tote := 2 } = .norm .n80Abs2 ∧
    beurteile .ab2016 grobSv = .norm .n81Abs1 ∧
    beurteile .ab2016 { einfach with rausch := .berauscht, taetigkeitVorhersehbar := .ja } = .norm .n81Abs2 ∧
    beurteile .ab2016 { grobSv with tote := 12, groessereZahl := true } = .norm .n81Abs3 ∧
    beurteile .ab2016 { einfach with tote := 12, groessereZahl := true, rausch := .berauscht,
                                     taetigkeitVorhersehbar := .ja } = .norm .n81Abs3 ∧
    beurteile .ab2016 { grobSv with auffallendSorgfaltswidrig := .offen } = .grobeFahrlaessigkeitOffen := by
  decide

/-- Alle Ausgänge der alten Fassung: § 80 mit Rahmen bis 1 Jahr, § 81 Abs 1 Z 1, Z 2 (mit ausdrücklich
    angenommenem `taetigkeitVorhersehbar := ja`), Z 3 mit bis 3 Jahren sowie `rauschQualifikationOffen`. -/
theorem alle_ausgaenge_bis2015 :
    beurteile .bis2015 einfach = .norm .n80Abs1 ∧
    beurteile .bis2015 { einfach with besondersGefaehrlich := true } = .norm .alt81Z1 ∧
    beurteile .bis2015 { einfach with rausch := .berauscht, taetigkeitVorhersehbar := .ja } = .norm .alt81Z2 ∧
    beurteile .bis2015 { einfach with rausch := .berauscht } = .rauschQualifikationOffen .n80Abs1 ∧
    beurteile .bis2015 { einfach with gefaehrlichesTier := true } = .norm .alt81Z3 ∧
    beurteile .bis2015 { einfach with tote := 0 } = .keinTod := by
  decide

/-- Befund: Die Fassungen im Vergleich bei einem Verkehrsunfall mit zwei Toten und leichter Fahrlässigkeit:
    bis 2015 bis 1 Jahr, seit 2016 bis 2 Jahre (§ 80 Abs 2). Für eine Tat vor 2016 würde nach § 61 Satz 2
    das alte Recht gelten, wenn es günstiger war (`fassungNach61`). -/
theorem fassungsvergleich_mehrfachtoetung :
    (beurteile .bis2015 { einfach with tote := 2 }).hoechst = 12 ∧
    (beurteile .ab2016 { einfach with tote := 2 }).hoechst = 24 ∧
    fassungNach61 true true = .bis2015 ∧ fassungNach61 true false = .ab2016 ∧
    fassungNach61 false true = .ab2016 := by
  decide

/-- Befund: Bei grober Fahrlässigkeit mit einem Toten ändert sich der Strafrahmen von 2015 auf 2016 nicht
    (beide bis 3 Jahre), solange der Fall von der alten Z 1 (besonders gefährliche Verhältnisse) erfasst
    war; nur der Weg dorthin ist ein anderer (Wahrscheinlichkeit statt besonders gefährlicher Verhältnisse). -/
theorem grob_gleicher_rahmen_in_beiden_fassungen :
    (beurteile .bis2015 { einfach with besondersGefaehrlich := true }).hoechst = 36 ∧
    (beurteile .ab2016 grobSv).hoechst = 36 := by
  decide

/-- Befund: Mehrere Tote erhöhen die Strafdrohung erst von zwei Toten an (§ 80 Abs 2 „mehrerer Menschen“,
    zumindest zwei laut Materialien); bei einem Toten bleibt es bei § 80 Abs 1, und die „größere Zahl“
    des § 81 Abs 3 setzt wenigstens zwei Tote voraus, auch wenn der Parameter gesetzt ist (im Rausch-Beispiel
    mit ausdrücklich angenommenem `taetigkeitVorhersehbar := ja`). -/
theorem mehrere_tote_hoeher :
    beurteile .ab2016 { einfach with tote := 1 } = .norm .n80Abs1 ∧
    beurteile .ab2016 { einfach with tote := 2 } = .norm .n80Abs2 ∧
    beurteile .ab2016 { einfach with tote := 1, groessereZahl := true, rausch := .berauscht,
                                     taetigkeitVorhersehbar := .ja } = .norm .n81Abs2 := by
  decide

/-- Befund: Rausch ohne Zurechnungsfähigkeit liefert „offen“, nicht Straflosigkeit und nicht § 81 Abs 2;
    mit grober Fahrlässigkeit gilt trotzdem § 81 Abs 1. -/
theorem vollrausch_ist_offen :
    beurteile .ab2016 { einfach with rausch := .vollrausch } = .vollrauschOffen ∧
    (beurteile .ab2016 { einfach with rausch := .vollrausch }).strafdrohung = none ∧
    beurteile .ab2016 { grobSv with rausch := .vollrausch } = .norm .n81Abs1 := by
  decide

/-- Befund (Rechtsprechung, OGH 12 Os 19/25y; im Instanzenzug aufgehoben: OLG Linz 8 Bs 173/24h): Derselbe
    Sachverhalt (155 statt konkret 70 km/h bei Dunkelheit, ein Toter) ist nach dem OGH grob fahrlässig
    (§ 81 Abs 1, bis 3 Jahre); das Berufungsgericht hatte schon den „gesteigerten Handlungsunwert“ (erstes
    Element) verneint und kam so nur zu § 80 Abs 1 (bis 1 Jahr). -/
theorem ogh_gegen_olg_linz :
    let ogh : Sachverhalt := grobSv
    let olg : Sachverhalt := { ogh with auffallendSorgfaltswidrig := .nein }
    beurteile .ab2016 ogh = .norm .n81Abs1 ∧ beurteile .ab2016 olg = .norm .n80Abs1 ∧
    (beurteile .ab2016 ogh).hoechst = 36 ∧ (beurteile .ab2016 olg).hoechst = 12 := by
  decide

end AustrianLawLean.StGB.FahrlaessigeToetung
