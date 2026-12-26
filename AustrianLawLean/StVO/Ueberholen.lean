import AustrianLawLean.Grundlagen.Wertung

/-!
# Überholverbote, Vorbeifahren und Hintereinanderfahren (§§ 16, 17, 18 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. Die Abfrage zum 1. Juli 2027 liefert für alle drei Paragraphen
denselben Text; eine künftige Fassung ist nicht bekannt. StVO 1960 (Gesetzesnummer 10011336): § 16 `NOR12155397`, § 17 `NOR40276967`,
§ 18 `NOR12155399`. Das Überholen selbst regelt § 15 StVO (`StVO.Ueberholvorgang`); § 17 heißt „Vorbeifahren“, nicht „Überholen“.

**§ 16 StVO (Überholverbote).**
* **Abs 1:** „Der Lenker eines Fahrzeuges darf nicht überholen: a) wenn andere Straßenbenützer, insbesondere entgegenkommende,
  gefährdet oder behindert werden könnten oder wenn nicht genügend Platz für ein gefahrloses Überholen vorhanden ist, b) wenn der
  Unterschied der Geschwindigkeiten des überholenden und des eingeholten Fahrzeuges unter Bedachtnahme auf allenfalls geltende
  Geschwindigkeitsbeschränkungen für einen kurzen Überholvorgang zu gering ist, c) wenn er nicht einwandfrei erkennen kann, daß er
  sein Fahrzeug nach dem Überholvorgang in den Verkehr einordnen kann, ohne andere Straßenbenützer zu gefährden oder zu behindern,
  d) auf und unmittelbar vor Schutzwegen und Radfahrerüberfahrten, sofern der Verkehr in einem solchen Bereich nicht durch Arm- oder
  Lichtzeichen geregelt wird.“
* **Abs 2:** „Außer in den im Abs. 1 angeführten Fällen darf der Lenker eines Fahrzeuges nicht überholen: a) mehrspurige
  Kraftfahrzeuge auf Straßenstrecken, die durch das Vorschriftszeichen […] gekennzeichnet sind; es darf jedoch überholt werden, wenn
  rechts zu überholen ist“, „b) bei ungenügender Sicht und auf unübersichtlichen Straßenstellen, z. B. vor und in unübersichtlichen
  Kurven und vor Fahrbahnkuppen; es darf jedoch überholt werden, wenn die Fahrbahn durch eine Sperrlinie (§ 55 Abs. 2) geteilt ist und
  diese Linie vom überholenden Fahrzeug nicht überragt wird, c) mehrspurige Fahrzeuge auf Kreuzungen, auf denen der Verkehr nicht durch
  Arm- oder Lichtzeichen (§ 36) geregelt wird; es darf jedoch überholt werden, wenn die Kreuzung auf einer Vorrangstraße durchfahren
  wird oder wenn rechts zu überholen ist (§ 15 Abs. 2), d) überholende mehrspurige Fahrzeuge; es darf jedoch überholt werden 1. auf der
  Autobahn, wenn getrennte Fahrbahnen vorhanden sind, die in der Fahrtrichtung mindestens drei Fahrstreifen aufweisen, 2. auf anderen
  Straßen, wenn die Fahrbahn durch eine Sperrlinie (§ 55 Abs. 2) geteilt ist, in der Fahrtrichtung mindestens drei durch Leitlinien
  (§ 55 Abs. 3) gekennzeichnete Fahrstreifen aufweist und die Sperrlinie vom überholenden Fahrzeug nicht überragt wird.“
* **Abs 3:** „Ob und inwieweit das Überholen im Bereich schienengleicher Eisenbahnübergänge verboten ist, richtet sich nach den
  eisenbahnrechtlichen Vorschriften.“

**§ 17 StVO (Vorbeifahren).**
* **Abs 1:** „Das Vorbeifahren ist nur gestattet, wenn dadurch andere Straßenbenützer, insbesondere entgegenkommende, weder gefährdet
  noch behindert werden. Für die Anzeige des Vorbeifahrens, die Einhaltung eines Sicherheitsabstandes und das Vorbeifahren an
  Schienenfahrzeugen gelten die beim Überholen zu beachtenden Vorschriften (§ 15). An einem entsprechend eingeordneten Fahrzeug,
  dessen Lenker die Absicht nach links einzubiegen anzeigt (§ 13 Abs. 2), ist rechts vorbeizufahren.“
* **Abs 2:** „Der Lenker eines Fahrzeuges darf an einem in eine Haltestelle einfahrenden oder dort stehenden Schienenfahrzeug oder an
  einem Omnibus des Schienenersatzverkehrs oder des Kraftfahrlinienverkehrs auf der Seite, die für das Ein- oder Aussteigen bestimmt
  ist, nicht vorbeifahren. Der Lenker eines Fahrzeugs darf dann vorbeifahren, wenn alle Türen des öffentlichen Verkehrsmittels wieder
  geschlossen sind und er sich vergewissert hat, dass keine Personen mehr zum öffentlichen Verkehrsmittel zulaufen; dabei ist
  Schrittgeschwindigkeit einzuhalten und anzuhalten, wenn es die Sicherheit erfordert.“
* **Abs 2a Satz 1:** „Das Vorbeifahren an einem Fahrzeug, an dem hinten eine gelbrote Tafel mit der bildlichen Darstellung von Kindern
  angebracht ist, und bei dem die Alarmblinkanlage und gelbrote Warnleuchten eingeschaltet sind, ist verboten.“
* **Abs 3:** „Das Vorbeifahren an Fahrzeugen, die vor einem Schutzweg oder einer Radfahrerüberfahrt anhalten, um 1. Fußgängern das
  Überqueren der Fahrbahn, 2. Radfahrern das Benützen der Radfahrerüberfahrt oder 3. Rollschuhfahrern das Benützen des Schutzweges oder
  der Radfahrerüberfahrt zu ermöglichen, ist verboten.“
* **Abs 4:** „An Fahrzeugen, die gemäß § 18 Abs. 3 anhalten, darf nur vorbeigefahren werden, wenn wenigstens zwei Fahrstreifen für die
  betreffende Fahrtrichtung vorhanden sind, auf Fahrbahnen mit Gegenverkehr die Fahrbahnmitte oder eine zur Trennung der Fahrtrichtungen
  angebrachte Sperrlinie nicht überfahren wird und für den weiteren Fahrstreifen nicht auch schon die Voraussetzungen des § 18 Abs. 3
  gegeben sind.“

**§ 18 StVO (Hintereinanderfahren).**
* **Abs 1:** „Der Lenker eines Fahrzeuges hat stets einen solchen Abstand vom nächsten vor ihm fahrenden Fahrzeug einzuhalten, daß ihm
  jederzeit das rechtzeitige Anhalten möglich ist, auch wenn das vordere Fahrzeug plötzlich abgebremst wird.“
* **Abs 2:** „Der Lenker eines Fahrzeuges hat von Schienenfahrzeugen, die er nicht zu überholen beabsichtigt oder wegen der Beschaffenheit
  seines Fahrzeuges nicht überholen kann, einen den jeweiligen Straßen- und Witterungsverhältnissen angemessenen Abstand (mindestens
  etwa 20 m) einzuhalten.“
* **Abs 3:** „Müssen die Lenker hintereinanderfahrender Fahrzeuge anhalten und reicht die Reihe der anhaltenden Fahrzeuge auf dem
  betreffenden Fahrstreifen bis zu einer Querstraße, einem Schutzweg, einer Radfahrerüberfahrt oder einer die Fahrbahn querenden
  Gleisanlage zurück, so haben die Lenker weiterer auf demselben Fahrstreifen herannahender Fahrzeuge so anzuhalten, daß der Verkehr auf
  der Querstraße, dem Schutzweg, der Radfahrerüberfahrt oder Gleisanlage nicht behindert wird.“
* **Abs 4:** „Der Lenker eines Fahrzeuges mit größeren Längsabmessungen (Lastfahrzeuge, Kraftwagenzüge, Omnibusse u. dgl.) hat auf
  Freilandstraßen nach einem solchen Fahrzeug einen Abstand von mindestens 50 m einzuhalten.“

**Anschluss an das Führerscheingesetz (§ 7 Abs 3 Z 3 FSG, Auszug, `NOR40236370`).** „[…] 3. als Lenker eines Kraftfahrzeuges durch
Übertretung von Verkehrsvorschriften ein Verhalten setzt, das an sich geeignet ist, besonders gefährliche Verhältnisse herbeizuführen,
[…]; als Verhalten, das geeignet ist, besonders gefährliche Verhältnisse herbeizuführen, gelten insbesondere […] b. das Nichteinhalten des
zeitlichen Sicherheitsabstandes beim Hintereinanderfahren, sofern der zeitliche Sicherheitsabstand eine Zeitdauer von 0,2 Sekunden
unterschritten hat und diese Übertretungen mit technischen Messgeräten festgestellt wurden, c. das Übertreten von Überholverboten bei
besonders schlechten oder bei weitem nicht ausreichenden Sichtverhältnissen“.

## Rechtsprechung

Abgefragt mit `ris.py judikatur`: OGH (Justiz) „StVO 1960 §16“ (8 Treffer, alle gelesen), „StVO 1960 §18“ (3 Treffer, alle gelesen), „StVO
§18 Abs1“ (28 Treffer, 10 gelesen); VwGH „StVO 1960 §18 Abs1“ (81 Treffer, 10 gelesen). Zu § 17 stehen im RIS unter „StVO 1960 §18“ zwei
Rechtssätze, die § 17 Abs 3 nennen (unten); eine eigene Abfrage „StVO 1960 §17“ wurde nicht gemacht (Rechtssätze zu § 17 nicht vollständig
gelesen). Wortlaut der Rechtssätze:

* **Überholstrecke überblicken, Versuch abbrechen (OGH RS0074083 `ECLI:AT:OGH0002:1964:RS0074083`):** »Der Lenker eines Fahrzeuges darf
  grundsätzlich nur dann überholen, wenn er in der Lage ist, die Überholstrecke zu überblicken und sich von der Möglichkeit eines gefahrlosen
  Überholens zu überzeugen. Er hat den Versuch eines Überholmanövers abzubrechen und sich wieder hinter das vor ihm fahrende Fahrzeug
  einzureihen, sobald er auf der Überholstrecke ein Hindernis oder sonst die Möglichkeit einer Gefährdung erkennt.« (Präzisierung zu Abs 1
  lit a; `ueberholenErgebnis` setzt die Wertung `gefaehrdungOderPlatz` des Aufrufers voraus.)
* **Rücksicht auf Fußgänger am Fahrbahnrand (OGH RS0074075 `ECLI:AT:OGH0002:1964:RS0074075`):** »Beim Überholen ist auch auf Fußgänger, die sich
  am Rande der Fahrbahn oder knapp neben dieser bewegen, Rücksicht zu nehmen.«
* **Zweck des Verbots auf Kreuzungen (OGH RS0074174 `ECLI:AT:OGH0002:1962:RS0074174`):** »Die Vorschrift des § 16 Abs 2 lit c StVO 1960 dient, wie den
  Erläuternden Bemerkungen zu dieser Gesetzesstelle zu entnehmen ist, nur dem Zweck, an nicht geregelten Kreuzungen den Vorrang der von rechts
  kommenden Fahrzeuge wahren zu können, und nicht der Sicherheit des Verkehrs im allgemeinen.« (Auslegung des Zwecks; das Modell trägt sie nicht,
  weil es den Zweck nicht abfragt.)
* **Ungenügende Sicht auch durch andere Verkehrsteilnehmer (OGH RS0074167 `ECLI:AT:OGH0002:1968:RS0074167`):** »Als Grund für ungenügende Sicht
  kommen nicht nur ungünstige Witterungsverhältnisse und Beleuchtungsverhältnisse in Betracht, sondern auch Sichtbehinderung durch andere
  Verkehrsteilnehmer, so daß der Lenker den Verkehrsablauf nicht völlig überblicken kann.« Das ist eine **Präzisierung** der Wertung
  `sichtUngenuegend` (Abs 2 lit b).
* **Abbremsen des Eingeholten als Warnzeichen (OGH RS0074080 `ECLI:AT:OGH0002:1963:RS0074080`):** »Hat ein Kraftfahrer seine Überholabsicht nicht
  angezeigt und bremst dennoch der Lenker des Fahrzeuges, das überholt werden soll, bei Beginn des Überholvorganges plötzlich sein Fahrzeug ab, so
  muß der Überholende dieses Abbremsen in bedenklichem Sinne als Zeichen einer möglicherweise drohende Gefahr auslegen.« Und OGH RS0074127
  (`ECLI:AT:OGH0002:1961:RS0074127`): »Überholen relativ knapp vor einem entgegenkommenden Kraftfahrzeug mit brüskem Zurücklenken unmittelbar nach dem
  Überholen wieder nach rechts wegen der geringen Straßenbreite verstößt gegen die Vorschriften des § 16 Abs 1 lit a - c StVO 1960.« (Einzelfälle.)
* **Verschuldensteilung (OGH RS0058972 `ECLI:AT:OGH0002:1968:RS0058972`):** »Verschuldensteilung bei Verkehrsunfall im Verhältnis 1 : 1 zwischen einem
  das Überholverbot nach § 16 (1) StVO 1960 verletzenden und einem nicht ganz rechts fahrenden Verkehrsteilnehmer.« (Einzelfall der Haftung, nicht
  modelliert.)
* **Abbiegen nach links, Vertrauen auf Rechtsüberholen (OGH RS0079255 `ECLI:AT:OGH0002:1963:RS0079255`):** Wer die Absicht »rechtzeitig angezeigt (§ 11 Abs 2) und
  sich davon überzeugt, dass niemand zum Überholen angesetzt hat (§ 12 Abs 1), dann ist er nicht verpflichtet, unmittelbar vor dem Abbiegen nach
  links noch einmal den nachfolgenden Verkehr zu beobachten. Er darf vielmehr darauf vertrauen (§ 3), dass ein nachfolgender Kraftfahrzeugführer dieses
  Manöver wahrnehmen und sich vorschriftsmäßig verhalten und ihn rechts überholen werde (§ 15 Abs 2 lit a). In diesem Falle braucht er auch an
  Kreuzungen (§ 2 Abs 1 Z 17) nicht damit zu rechnen, links überholt zu werden (§ 16 Abs 2 lit c).« (Vertrauensgrundsatz, siehe `StGB.Verkehrsunfall`.)
* **Vorbeifahren an anhaltenden Fahrzeugen (OGH RS0073366 `ECLI:AT:OGH0002:1968:RS0073366`, RS0059090 `ECLI:AT:OGH0002:1968:RS0059090`):** (`ECLI:AT:OGH0002:1968:RS0073366`) »Das Verbot, an Fahrzeugen vorbeizufahren, die anhalten, um den Verkehr auf einer Querstraße oder Gleisanlage nicht zu behindern, ist nicht auf den Fall der ‚blockierten Straße‘ (§ 18 Abs 3) beschränkt.« Der Rechtssatz spricht von Fahrzeugen, die anhalten, (`ECLI:AT:OGH0002:1968:RS0073366`) »um den Verkehr auf einer Querstraße oder Gleisanlage nicht zu
  behindern«; das geltende § 17 Abs 3 nennt Fahrzeuge, die vor einem Schutzweg anhalten, um Fußgängern das Überqueren zu ermöglichen. Der Rechtssatz
  stammt von 1968 und bezieht sich **vermutlich** auf eine ältere Fassung des § 17 (das RIS hält keine Fassung vor den 1990er Jahren vor, geprüft ist es
  nicht). Das Modell folgt dem geltenden Wortlaut; der Rechtssatz steht nur als Quelle hier (**Vorsicht: vermutlich ältere Fassung**, nicht auf das Modell übertragen). RS0059090: Keine Mithaftung des
  Lenkers, der vor gemäß § 17 Abs 3 anhaltenden Fahrzeugen langsam einbiegt und ein entgegen § 18 Abs 3 vorbeifahrendes Fahrzeug nicht im frühestmöglichen
  Zeitpunkt wahrnimmt (Haftung, nicht modelliert).
* **Zweck des § 18 Abs 1 (OGH RS0132713 `ECLI:AT:OGH0002:2019:RS0132713`, RS0027817 `ECLI:AT:OGH0002:1971:RS0027817`):** (`ECLI:AT:OGH0002:2019:RS0132713`) »Die Schutznorm des § 18 Abs 1 StVO dient der Hintanhaltung aller Gefahren, die aus dem Hintereinanderfahren von Fahrzeugen entstehen.« und (`ECLI:AT:OGH0002:1971:RS0027817`) »Der Schutzzweck der Bestimmung des § 18 Abs 1 StVO beschränkt sich nicht auf
  das vordere Fahrzeug und dessen Insassen.«
* **Wer auffährt, trägt in der Regel den Schaden (OGH RS0074244 `ECLI:AT:OGH0002:1965:RS0074244`):** »Wenn ein Fahrzeug von hinten auf ein anderes auffährt, hat in der Regel der
  Lenker des aufgefahrenen Fahrzeuges den Schaden zu verantworten. Jeder Lenker muß mit einer jähen Bremsung des vor ihm fahrenden Fahrzeuges rechnen,
  insbesondere wenn er sich einer Kreuzung oder einer Straßenbahnhaltestelle nähert.« (Verschuldensverteilung, im Modell nicht abgebildet.)
* **Keine Ausnahme für Motorradlenker (OGH RS0111574 `ECLI:AT:OGH0002:1999:RS0111574`):** »Im Hinblick auf die klare Rechtslage des § 18 Abs 1 StVO - für Motorradlenker sieht
  das Gesetz keine Ausnahme vor - kommt der Frage nach dem erforderlichen Tiefenabstand von im Pulk beziehungsweise im Windschatten hintereinander fahrenden
  Motorradfahrern keine erhebliche Bedeutung im Sinne des § 502 Abs 1 ZPO zu.« (Das Modell kennt keine Ausnahme je nach Fahrzeugart.)
* **Begriff „Hintereinanderfahren“ (OGH RS0074263 `ECLI:AT:OGH0002:1985:RS0074263`):** »Von einem ‚Hintereinanderfahren‘ im Sinne des § 18 Abs 1 StVO ist dann zu sprechen, wenn
  sich zwei oder mehrere Fahrzeuge in gleicher oder annähernd gleicher Spur nacheinander fortbewegen, wobei der Abstand nicht so groß ist, daß das Verhalten
  des Vorausfahrenden unter Berücksichtigung aller in Betracht kommender Umstände keinerlei Einfluß mehr auf das des Nachfahrenden haben kann.« (Tatbestandsvoraussetzung
  von Abs 1: Parameter `hintereinanderfahren` fehlt im Modell; es setzt das Hintereinanderfahren voraus.)
* **Auch der Überholende (OGH RS0074277 `ECLI:AT:OGH0002:1967:RS0074277`):** »Auch im Falle eines beabsichtigten Überholens hat der Überholende die Vorschrift des § 18 Abs 1 StVO zu beachten.«
* **Kein Verschulden bei geringfügiger Überschreitung in Annäherungswerten (OGH RS0059106 `ECLI:AT:OGH0002:1968:RS0059106`):** »Eine nur in Annäherungswerten feststellbare geringfügige
  Überschreitung des Tiefenabstandes während der Fahrt in einer Kolonne begründet kein zivilrechtliches Verschulden, wohl aber Halterhaftung.« Das ist Zivilrecht (EKHG), nicht
  die Verwaltungsübertretung; im Modell steckt es nicht (Wertung `ausreichend`).
* **Blinken allein verlangt keine Bremsbereitschaft (OGH RS0074270 `ECLI:AT:OGH0002:1983:RS0074270`):** »Mit einem Fahrstreifenwechsel eines im benachbarten Fahrstreifen auf gleicher Höhe
  befindlichen Fahrzeuges muß allein deshalb, weil das andere Fahrzeug blinkt, nicht gerechnet werden; ein jähes Bremsen wird in diesem Fall objektiv durch die Verkehrssicherheit nicht
  erfordert (wohl aber Berücksichtigung der Schrecksituation bei der Verschuldensabwägung zwischen dem jäh Bremsenden und dem Auffahrenden).«
* **Zeitlicher Sicherheitsabstand und Verkehrszuverlässigkeit (VwGH Ra 2023/11/0128, 14. 10. 2025, `ECLI:AT:VWGH:2025:RA2023110128.L04`, Dokumentnummer `JWR_2023110128_20251014L03`):** »Gemäß § 7 Abs. 3 Z 3 FSG begründet eine mit technischen Messgeräten festgestellte Unterschreitung des zeitlichen Sicherheitsabstands von 0,2 Sekunden beim Hintereinanderfahren
  jedenfalls, also unabhängig von weiteren Voraussetzungen im Einzelfall, eine bestimmte Tatsache iSd § 7 Abs. 1 FSG. Daraus ist aber - wegen des demonstrativen Charakters der Aufzählung im Gesetz -
  nicht abzuleiten, eine nicht durch technische Messgeräte festgestellte Unterschreitung des gebotenen Sicherheitsabstands könne keine bestimmte Tatsache begründen.« Das bestätigt den Wortlaut des
  FSG und steht nur als Quelle hier (`bestimmteTatsacheAbstand` bildet den Wortlaut ab; die „nicht gemessene“ Unterschreitung bleibt `offen`).
* **Messgenauigkeit ist Tatfrage (VwGH Ra 2018/02/0252, 27. 11. 2018, `ECLI:AT:VWGH:2018:RA2018020252.M01`):** »Die Messgenauigkeit von Abstands- und Geschwindigkeitskontrollsystemen stellt
  keine Rechtsfrage, sondern eine Tatfrage dar (vgl. VwGH 12.6.2017, Ra 2017/02/0009).« (Nicht modelliert.)

## Spannungen

Keine. Die Rechtssätze oben füllen unbestimmte Begriffe („ungenügende Sicht“, „einen solchen Abstand“) und widersprechen dem Wortlaut nicht (AGENTS.md 4.8). Der Rechtssatz RS0073366
bezieht sich vermutlich auf eine ältere Fassung des § 17 und wird nicht übertragen (siehe oben).

## Befunde

* **Überholverbote: jedes Verbot einzeln, Ausnahmen beidseitig (`ueberholen_beispiele`, `abs2d_grenze`, `abs2_ausnahmen`):** Jede der acht Fallgruppen des § 16 Abs 1 und 2 führt für sich zu
  `verboten`; die Ausnahmen (rechts überholen, Sperrlinie nicht überragt, Vorrangstraße durchfahren, drei Fahrstreifen) heben die Verbote nach Abs 2 auf. Beim Überholen eines überholenden
  mehrspurigen Fahrzeugs genügen auf der Autobahn zwei Fahrstreifen je Fahrtrichtung nicht, erst drei; auf anderen Straßen ebenso drei Leitlinien-Fahrstreifen mit Sperrlinie.
* **Kein Verbot heißt nicht „darf überholen“ (`ueberholenErgebnis`, `kein_verbot_alle_nein`):** `keinVerbot` gilt nur, wenn alle Verbote des § 16 `nein` sind; die Regeln des § 15 und andere
  Verbote (zum Beispiel durch Vorschriftszeichen nach § 52, Ortsgebiet) sind nicht geprüft. Offene Wertungen ergeben `offen`, nicht „erlaubt“.
* **Vorbeifahren (`vorbeifahren_beispiele`, `abs4_grenze`):** An Haltestellen, Schulbussen und vor Schutzwegen anhaltenden Fahrzeugen ist das Vorbeifahren verboten; nach Abs 2 Satz 2 nur mit
  geschlossenen Türen, nach Vergewisserung und mit Schrittgeschwindigkeit. An nach § 18 Abs 3 anhaltenden Fahrzeugen nur bei mindestens zwei Fahrstreifen (1 Fahrstreifen: verboten, 2: erlaubt,
  wenn die übrigen Voraussetzungen des Abs 4 vorliegen).
* **Abstand: drei Ausgänge, zwei Grenzen (`abstandsrahmen_beispiele`, `abstandsrahmen_grenzen`):** Der „solche Abstand“ des § 18 Abs 1 ist eine Wertung. Das Modell kann sie aus dem Anhalteweg einrahmen: reicht
  der Abstand sogar für den Fall, dass das vordere Fahrzeug augenblicklich stillsteht, ist er ausreichend (`ja`); reicht er nicht einmal für den Fall, dass das vordere Fahrzeug ebenso stark
  bremst wie das eigene (`vorderBremsweg`), ist er es nicht (`nein`); dazwischen bleibt es `offen`. Der Rahmen ist **Lesart** (Annahme des Modells, kein Rechtssatz und keine Gesetzeszahl);
  die Zahlen liefert der Aufrufer.
* **Mindestabstände (`abs4_abstand_grenze`, `schienenabstand_beispiele`):** Der Abstand von mindestens 50 m nach Abs 4 (Lastfahrzeuge, Kraftwagenzüge, Omnibusse und dergleichen, auf Freilandstraßen,
  hinter einem solchen Fahrzeug) ist genau bei 5 000 cm eingehalten, bei 4 999 cm nicht; der Richtwert „mindestens etwa 20 m“ des Abs 2 ist keine harte Grenze: unter 20 m bleibt es `offen`.
* **Zeitlicher Sicherheitsabstand unter 0,2 Sekunden, technisch gemessen: bestimmte Tatsache (`abstand_zeitgrenze`):** § 7 Abs 3 Z 3 lit b FSG: 199 Millisekunden sind eine bestimmte Tatsache, 200 nicht
  nach lit b; ohne technische Messung bleibt es `offen` (VwGH Ra 2023/11/0128). `nein` heißt nur „nicht nach lit b“: Die Aufzählung in Z 3 ist demonstrativ, ob ein
  größerer Abstand eine bestimmte Tatsache nach dem Grundtatbestand der Z 3 sein kann, prüft das Modul nicht.

**Annahmen:** (1) Die Wertungen `gefaehrdungOderPlatz`, `geschwindigkeitsunterschiedZuGering`, `einordnenNichtEinwandfrei`, `sichtUngenuegend`, `gefaehrdungOderBehinderung` und `ausreichend` entscheidet der Aufrufer;
Voreinstellung ist `offen`. (2) Tatsachen wie Schutzweg, Kreuzung, Vorrangstraße, Autobahn, Zahl der Fahrstreifen und „durch Arm- oder Lichtzeichen geregelt“ sind Eingaben ohne Voreinstellung. (3) Der
Abstandsrahmen von Abs 1 setzt „plötzliches Abbremsen“ als zwei Grenzfälle (Stillstand sofort, Bremsen mit gleicher Verzögerung); was „plötzlich“ im Einzelfall ist, ist Wertung. (4) „Mehrspurig“ und
„Kraftfahrzeug“ beziehen sich im Modell auf das eingeholte Fahrzeug (der Wortlaut nennt als Gegenstand des Verbots mehrspurige Kraftfahrzeuge).

## Nicht modelliert

* @nicht-modelliert 10011336/p16/abs3: An Eisenbahnübergängen entscheiden die eisenbahnrechtlichen Vorschriften; `ueberholenErgebnis` meldet dort `nachEisenbahnrecht`.
* @nicht-modelliert 10011336/p17/abs1/satz2: Verweis auf § 15 für Anzeige, Abstand und Schienenfahrzeuge (`StVO.Ueberholvorgang`).
* @nicht-modelliert 10011336/p17/abs2a/satz2: Verordnung über das Aussehen der Tafel.
* § 15 StVO (Überholen), § 13 Abs 2 (Anzeige des Linkseinbiegens, nur als Tatsache in Abs 1 Satz 3), das Vorbeifahren an Schienenfahrzeugen und die Anzeige des Vorbeifahrens (Verweis auf § 15), Abs 2a Satz 2
  (Verordnung über die Tafel), die Verordnungen zu Überholverboten (Vorschriftszeichen nach § 52), die Strafen (§ 99 StVO, zweiter Lauf von AP 178), Verschulden und Haftung.
* Die Berechnung des Anhaltewegs aus Geschwindigkeit, Reaktionszeit und Verzögerung (Parameter des Aufrufers; kein Gesetz und kein gelesener Rechtssatz nennt Werte), Abstandsmessung und Messtoleranz
  (Tatfrage), der Begriff „Hintereinanderfahren“ (RS0074263) als eigenes Merkmal, „Freilandstraße“, „größere Längsabmessungen“ als Begriffe der StVO (`grosseLaengsabmessung` ist Wertung).
* Die Entziehung der Lenkberechtigung nach § 26 FSG wegen Abstandsunterschreitung und die Prognose nach § 7 Abs 4 FSG (AP 179).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 18 StVO, § 7 Abs 3 Z 3 FSG, OGH RS0074083, RS0074167, RS0132713, RS0074263, VwGH Ra 2023/11/0128 | `ueberholen_beispiele`, `abs2d_grenze`, `kein_verbot_alle_nein`, `vorbeifahren_beispiele`, `abstandsrahmen_grenzen`, `abs4_abstand_grenze`, `abstand_zeitgrenze`

namespace AustrianLawLean.StVO.Ueberholen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 16: Überholverbote -/

/-- Art der Straße für Abs 2 lit d: Autobahn oder andere Straße. -/
inductive Strassenart where
  | autobahn
  | andere
  deriving DecidableEq, Repr

/-- Das eingeholte (überholte) Fahrzeug: Abs 2 lit a verbietet das Überholen mehrspuriger Kraftfahrzeuge, lit c mehrspuriger Fahrzeuge, lit d
    überholender mehrspuriger Fahrzeuge. -/
structure Eingeholt where
  /-- Mehrspurig (kein Einspurfahrzeug). -/
  mehrspurig : Bool
  /-- Kraftfahrzeug. -/
  kraftfahrzeug : Bool
  /-- Es überholt selbst gerade (Abs 2 lit d „überholende mehrspurige Fahrzeuge“). -/
  selbstUeberholend : Bool
  deriving DecidableEq, Repr

/-- Die acht Überholverbote des § 16 Abs 1 und 2.
    * @key 10011336/p16/abs1/satz1
    * @key 10011336/p16/abs1/lita
    * @key 10011336/p16/abs1/litb
    * @key 10011336/p16/abs1/litc
    * @key 10011336/p16/abs1/litd
    * @key 10011336/p16/abs2/satz1
    * @key 10011336/p16/abs2/lita
    * @key 10011336/p16/abs2/litb
    * @key 10011336/p16/abs2/litc
    * @key 10011336/p16/abs2/litd/satz1 -/
inductive Verbot where
  /-- Abs 1 lit a: Gefährdung, Behinderung oder nicht genügend Platz. -/
  | abs1a
  /-- Abs 1 lit b: Geschwindigkeitsunterschied zu gering. -/
  | abs1b
  /-- Abs 1 lit c: Einordnen nach dem Überholen nicht einwandfrei erkennbar. -/
  | abs1c
  /-- Abs 1 lit d: auf und unmittelbar vor Schutzwegen und Radfahrerüberfahrten. -/
  | abs1d
  /-- Abs 2 lit a: mehrspurige Kraftfahrzeuge auf Strecken mit dem Vorschriftszeichen „Überholen verboten“. -/
  | abs2a
  /-- Abs 2 lit b: ungenügende Sicht und unübersichtliche Straßenstellen. -/
  | abs2b
  /-- Abs 2 lit c: mehrspurige Fahrzeuge auf nicht durch Arm- oder Lichtzeichen geregelten Kreuzungen. -/
  | abs2c
  /-- Abs 2 lit d: überholende mehrspurige Fahrzeuge. -/
  | abs2d
  deriving DecidableEq, Repr

/-- Alle acht Verbote in der Reihenfolge des Gesetzes. -/
def alleVerbote : List Verbot := [.abs1a, .abs1b, .abs1c, .abs1d, .abs2a, .abs2b, .abs2c, .abs2d]

/-- Die Lage, in der überholt werden soll (§ 16 Abs 1 bis 3). Wertungen haben die Voreinstellung `offen`; Tatsachen haben keine. -/
structure Lage where
  /-- Abs 1 lit a: andere Straßenbenützer, insbesondere entgegenkommende, könnten gefährdet oder behindert werden, oder es ist nicht genügend
      Platz für ein gefahrloses Überholen vorhanden (`ja` heißt: Das Verbot greift; Wertung). -/
  gefaehrdungOderPlatz : Wertung := .offen
  /-- Abs 1 lit b: Der Unterschied der Geschwindigkeiten ist für einen kurzen Überholvorgang zu gering (Wertung). -/
  geschwindigkeitsunterschiedZuGering : Wertung := .offen
  /-- Abs 1 lit c: Der Lenker kann nicht einwandfrei erkennen, dass er sich nach dem Überholen ohne Gefährdung oder Behinderung einordnen kann (Wertung). -/
  einordnenNichtEinwandfrei : Wertung := .offen
  /-- Abs 1 lit d: Das Überholen findet auf oder unmittelbar vor einem Schutzweg oder einer Radfahrerüberfahrt statt. -/
  schutzwegOderRadfahrerueberfahrt : Bool
  /-- Abs 1 lit d und Abs 2 lit c: Der Verkehr wird durch Arm- oder Lichtzeichen geregelt. -/
  durchArmOderLichtzeichenGeregelt : Bool
  /-- Das eingeholte Fahrzeug. -/
  eingeholt : Eingeholt
  /-- Abs 2 lit a: Die Strecke ist durch das Vorschriftszeichen „Überholen verboten“ gekennzeichnet. -/
  verbotszeichen : Bool
  /-- Abs 2 lit a und c: Es ist rechts zu überholen. -/
  rechtsUeberholen : Bool
  /-- Abs 2 lit b: ungenügende Sicht oder unübersichtliche Straßenstelle (Wertung, OGH RS0074167). -/
  sichtUngenuegend : Wertung := .offen
  /-- Abs 2 lit b und lit d Z 2: Die Fahrbahn ist durch eine Sperrlinie geteilt. -/
  sperrlinie : Bool
  /-- Abs 2 lit b und lit d Z 2: Die Sperrlinie wird vom überholenden Fahrzeug nicht überragt. -/
  sperrlinieNichtUeberragt : Bool
  /-- Abs 2 lit c: Das Überholen findet auf einer Kreuzung statt. -/
  kreuzung : Bool
  /-- Abs 2 lit c: Die Kreuzung wird auf einer Vorrangstraße durchfahren. -/
  vorrangstrasseDurchfahren : Bool
  /-- Abs 2 lit d: Autobahn oder andere Straße. -/
  strasse : Strassenart
  /-- Abs 2 lit d Z 1: Getrennte Fahrbahnen sind vorhanden. -/
  getrennteFahrbahnen : Bool
  /-- Abs 2 lit d Z 1: Zahl der Fahrstreifen in der Fahrtrichtung (Autobahn). -/
  fahrstreifen : Nat
  /-- Abs 2 lit d Z 2: Zahl der durch Leitlinien gekennzeichneten Fahrstreifen in der Fahrtrichtung (andere Straßen). -/
  leitlinienFahrstreifen : Nat
  /-- Abs 3: Das Überholen findet im Bereich eines schienengleichen Eisenbahnübergangs statt. -/
  schienengleicherUebergang : Bool
  deriving Repr

/-- Abs 2 lit d, die Ausnahmen: Auf der Autobahn bei getrennten Fahrbahnen mit mindestens drei Fahrstreifen in der Fahrtrichtung (Z 1); auf
    anderen Straßen bei Sperrlinie, mindestens drei Leitlinien-Fahrstreifen und nicht überragter Sperrlinie (Z 2).
    * @key 10011336/p16/abs2/litd/z1
    * @key 10011336/p16/abs2/litd/z2 -/
def Lage.ausnahmeAbs2d (l : Lage) : Bool :=
  match l.strasse with
  | .autobahn => l.getrennteFahrbahnen && 3 ≤ l.fahrstreifen
  | .andere => l.sperrlinie && 3 ≤ l.leitlinienFahrstreifen && l.sperrlinieNichtUeberragt

/-- Die Wertung zu jedem Verbot: `ja` heißt, das Verbot greift. -/
def Lage.wertung (l : Lage) : Verbot → Wertung
  | .abs1a => l.gefaehrdungOderPlatz
  | .abs1b => l.geschwindigkeitsunterschiedZuGering
  | .abs1c => l.einordnenNichtEinwandfrei
  | .abs1d => ofBool (l.schutzwegOderRadfahrerueberfahrt && !l.durchArmOderLichtzeichenGeregelt)
  | .abs2a => ofBool (l.eingeholt.mehrspurig && l.eingeholt.kraftfahrzeug && l.verbotszeichen && !l.rechtsUeberholen)
  | .abs2b => und l.sichtUngenuegend (ofBool (!(l.sperrlinie && l.sperrlinieNichtUeberragt)))
  | .abs2c =>
    ofBool (l.eingeholt.mehrspurig && l.kreuzung && !l.durchArmOderLichtzeichenGeregelt &&
      !(l.vorrangstrasseDurchfahren || l.rechtsUeberholen))
  | .abs2d => ofBool (l.eingeholt.mehrspurig && l.eingeholt.selbstUeberholend && !l.ausnahmeAbs2d)

/-- Ergebnis der Prüfung der Überholverbote des § 16. -/
inductive Ergebnis where
  /-- Das erste greifende Verbot (in der Reihenfolge des Gesetzes). -/
  | verboten (v : Verbot)
  /-- Keines der acht Verbote des § 16 greift. Das heißt **nicht**, dass das Überholen insgesamt erlaubt ist (§ 15, Vorschriftszeichen, andere Verbote bleiben ungeprüft). -/
  | keinVerbot
  /-- Kein Verbot greift, aber im Bereich eines schienengleichen Eisenbahnübergangs richtet sich das Verbot nach den eisenbahnrechtlichen Vorschriften (Abs 3). -/
  | nachEisenbahnrecht
  /-- Mindestens eine Wertung ist offen und kein Verbot greift fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 1 bis 3: Das erste feststehende Verbot, sonst `offen`, wenn eine Wertung offen ist, sonst `nachEisenbahnrecht` im Bereich eines
    Eisenbahnübergangs, sonst `keinVerbot`. -/
def ueberholenErgebnis (l : Lage) : Ergebnis :=
  match alleVerbote.find? (fun v => l.wertung v == ja) with
  | some v => .verboten v
  | none =>
    if alleVerbote.any (fun v => l.wertung v == offen) then .offen
    else if l.schienengleicherUebergang then .nachEisenbahnrecht
    else .keinVerbot

/-- Eine freie Landstraße (Beispiele): Alle Wertungen `nein`, kein Zeichen, keine Kreuzung, ein Einspurfahrzeug wird eingeholt. -/
def freieStrecke : Lage :=
  { gefaehrdungOderPlatz := .nein, geschwindigkeitsunterschiedZuGering := .nein, einordnenNichtEinwandfrei := .nein,
    sichtUngenuegend := .nein, schutzwegOderRadfahrerueberfahrt := false, durchArmOderLichtzeichenGeregelt := false,
    eingeholt := { mehrspurig := false, kraftfahrzeug := false, selbstUeberholend := false }, verbotszeichen := false,
    rechtsUeberholen := false, sperrlinie := false, sperrlinieNichtUeberragt := false, kreuzung := false,
    vorrangstrasseDurchfahren := false, strasse := .andere, getrennteFahrbahnen := false, fahrstreifen := 1,
    leitlinienFahrstreifen := 0, schienengleicherUebergang := false }

/-- Ein mehrspuriges Kraftfahrzeug wird eingeholt. -/
def kfzEingeholt : Eingeholt := { mehrspurig := true, kraftfahrzeug := true, selbstUeberholend := false }

/-- Ein mehrspuriges Fahrzeug, das kein Kraftfahrzeug ist (Beispiel). -/
def mehrspurigKeinKfz : Eingeholt := { mehrspurig := true, kraftfahrzeug := false, selbstUeberholend := false }

/-- Befund (§ 16): Alle Ausgänge von `ueberholenErgebnis` und alle acht Verbote einzeln. Auf freier Strecke kein Verbot; jedes Verbot greift für sich;
    mit offenen Wertungen offen; im Bereich eines Eisenbahnübergangs eisenbahnrechtlich. -/
theorem ueberholen_beispiele :
    ueberholenErgebnis freieStrecke = .keinVerbot ∧
    ueberholenErgebnis { freieStrecke with gefaehrdungOderPlatz := .ja } = .verboten .abs1a ∧
    ueberholenErgebnis { freieStrecke with geschwindigkeitsunterschiedZuGering := .ja } = .verboten .abs1b ∧
    ueberholenErgebnis { freieStrecke with einordnenNichtEinwandfrei := .ja } = .verboten .abs1c ∧
    ueberholenErgebnis { freieStrecke with schutzwegOderRadfahrerueberfahrt := true } = .verboten .abs1d ∧
    ueberholenErgebnis { freieStrecke with eingeholt := kfzEingeholt, verbotszeichen := true } = .verboten .abs2a ∧
    ueberholenErgebnis { freieStrecke with sichtUngenuegend := .ja } = .verboten .abs2b ∧
    ueberholenErgebnis { freieStrecke with eingeholt := mehrspurigKeinKfz, kreuzung := true } = .verboten .abs2c ∧
    ueberholenErgebnis { freieStrecke with eingeholt := { mehrspurig := true, kraftfahrzeug := true, selbstUeberholend := true } }
      = .verboten .abs2d ∧
    ueberholenErgebnis { freieStrecke with sichtUngenuegend := .offen } = .offen ∧
    ueberholenErgebnis { freieStrecke with schienengleicherUebergang := true } = .nachEisenbahnrecht := by
  decide

/-- Befund (§ 16 Abs 1 lit d): Mit Arm- oder Lichtzeichen geregelt entfällt das Verbot an Schutzwegen und Radfahrerüberfahrten. -/
theorem schutzweg_geregelt :
    ueberholenErgebnis { freieStrecke with schutzwegOderRadfahrerueberfahrt := true, durchArmOderLichtzeichenGeregelt := true }
      = .keinVerbot := by
  decide

/-- Befund (§ 16 Abs 2 lit a bis c, die Ausnahmen): Rechts zu überholen hebt die Verbote nach lit a und c auf; eine nicht überragte Sperrlinie hebt
    lit b auf; Durchfahren der Kreuzung auf einer Vorrangstraße hebt lit c auf. -/
theorem abs2_ausnahmen :
    ueberholenErgebnis { freieStrecke with eingeholt := kfzEingeholt, verbotszeichen := true, rechtsUeberholen := true } = .keinVerbot ∧
    ueberholenErgebnis { freieStrecke with eingeholt := kfzEingeholt, kreuzung := true, rechtsUeberholen := true } = .keinVerbot ∧
    ueberholenErgebnis { freieStrecke with eingeholt := kfzEingeholt, kreuzung := true, vorrangstrasseDurchfahren := true } = .keinVerbot ∧
    ueberholenErgebnis { freieStrecke with sichtUngenuegend := .ja, sperrlinie := true, sperrlinieNichtUeberragt := true } = .keinVerbot ∧
    ueberholenErgebnis { freieStrecke with sichtUngenuegend := .ja, sperrlinie := true, sperrlinieNichtUeberragt := false } = .verboten .abs2b ∧
    ueberholenErgebnis { freieStrecke with eingeholt := kfzEingeholt, kreuzung := true, durchArmOderLichtzeichenGeregelt := true }
      = .keinVerbot := by
  decide

/-- Befund (§ 16 Abs 2 lit d, Grenze beidseitig): Auf der Autobahn mit getrennten Fahrbahnen genügen zwei Fahrstreifen in der Fahrtrichtung nicht
    (Überholen des überholenden mehrspurigen Fahrzeugs verboten), drei genügen; ohne getrennte Fahrbahnen auch drei nicht. Auf anderen Straßen:
    mit Sperrlinie und zwei Leitlinien-Fahrstreifen verboten, mit drei erlaubt, mit drei aber überragter Sperrlinie wieder verboten. -/
theorem abs2d_grenze :
    let basis : Lage := { freieStrecke with eingeholt := { mehrspurig := true, kraftfahrzeug := true, selbstUeberholend := true } }
    ueberholenErgebnis { basis with strasse := .autobahn, getrennteFahrbahnen := true, fahrstreifen := 2 } = .verboten .abs2d ∧
    ueberholenErgebnis { basis with strasse := .autobahn, getrennteFahrbahnen := true, fahrstreifen := 3 } = .keinVerbot ∧
    ueberholenErgebnis { basis with strasse := .autobahn, getrennteFahrbahnen := false, fahrstreifen := 3 } = .verboten .abs2d ∧
    ueberholenErgebnis { basis with strasse := .andere, sperrlinie := true, sperrlinieNichtUeberragt := true, leitlinienFahrstreifen := 2 }
      = .verboten .abs2d ∧
    ueberholenErgebnis { basis with strasse := .andere, sperrlinie := true, sperrlinieNichtUeberragt := true, leitlinienFahrstreifen := 3 }
      = .keinVerbot ∧
    ueberholenErgebnis { basis with strasse := .andere, sperrlinie := true, sperrlinieNichtUeberragt := false, leitlinienFahrstreifen := 3 }
      = .verboten .abs2d := by
  decide

/-- **Satz (kein Verbot heißt alle `nein`):** Liefert die Prüfung `keinVerbot`, so ist jede der acht Wertungen `nein`. Offene Wertungen und
    greifende Verbote schließen `keinVerbot` aus. -/
theorem kein_verbot_alle_nein (l : Lage) (h : ueberholenErgebnis l = .keinVerbot) : ∀ v ∈ alleVerbote, l.wertung v = nein := by
  intro v hv
  unfold ueberholenErgebnis at h
  cases hf : alleVerbote.find? (fun v => l.wertung v == ja) with
  | some x => simp [hf] at h
  | none =>
    simp only [hf] at h
    by_cases ho : alleVerbote.any (fun v => l.wertung v == offen) = true
    · simp [ho] at h
    · have ho' : ∀ w ∈ alleVerbote, ¬ (l.wertung w == offen) = true := by
        intro w hw hwo
        exact ho (List.any_eq_true.mpr ⟨w, hw, hwo⟩)
      have hj : ∀ w ∈ alleVerbote, ¬ (l.wertung w == ja) = true := by
        intro w hw
        exact List.find?_eq_none.mp hf w hw
      have h1 := ho' v hv
      have h2 := hj v hv
      cases hw : l.wertung v <;> simp_all

/-- Nicht-Leerheit von `kein_verbot_alle_nein`: Die Prüfung der freien Strecke liefert `keinVerbot`. -/
example : ueberholenErgebnis freieStrecke = .keinVerbot := by decide

/-- **Satz (Ausnahme „rechts überholen“):** Wer rechts zu überholen hat (Abs 2 lit a und c), unterliegt diesen zwei Verboten nicht, gleich wie die
    übrigen Umstände sind. -/
theorem rechts_ueberholen_hebt_abs2ac_auf (l : Lage) (h : l.rechtsUeberholen = true) :
    l.wertung .abs2a = nein ∧ l.wertung .abs2c = nein := by
  simp [Lage.wertung, h, ofBool]

/-- Nicht-Leerheit von `rechts_ueberholen_hebt_abs2ac_auf`: Die Annahme ist erfüllbar (ein Beispiel für `Lage`, die rechts überholt). -/
example : (({ freieStrecke with rechtsUeberholen := true } : Lage).wertung .abs2a = nein) ∧
    (({ freieStrecke with rechtsUeberholen := true } : Lage).wertung .abs2c = nein) := by decide

/-! ## § 17: Vorbeifahren -/

/-- An welcher Seite vorbeigefahren wird. -/
inductive Seite where
  | links
  | rechts
  deriving DecidableEq, Repr

/-- Die Verbote und Bedingungen des § 17 Abs 1 bis 4.
    * @key 10011336/p17/abs1/satz1
    * @key 10011336/p17/abs1/satz3
    * @key 10011336/p17/abs2/satz1
    * @key 10011336/p17/abs2a/satz1
    * @key 10011336/p17/abs3/satz1
    * @key 10011336/p17/abs3/z1
    * @key 10011336/p17/abs3/z2
    * @key 10011336/p17/abs3/z3
    * @key 10011336/p17/abs3/s1 -/
inductive Verbot17 where
  /-- Abs 1 Satz 1: andere Straßenbenützer werden gefährdet oder behindert. -/
  | abs1Satz1
  /-- Abs 1 Satz 3: An einem entsprechend eingeordneten, links einbiegenden Fahrzeug ist rechts vorbeizufahren. -/
  | abs1Satz3
  /-- Abs 2: an Haltestellen auf der Seite zum Ein- und Aussteigen. -/
  | abs2
  /-- Abs 2a: an Fahrzeugen mit Kindertafel und eingeschalteter Alarmblinkanlage. -/
  | abs2a
  /-- Abs 3: an Fahrzeugen, die vor einem Schutzweg oder einer Radfahrerüberfahrt anhalten. -/
  | abs3
  /-- Abs 4: an Fahrzeugen, die gemäß § 18 Abs 3 anhalten. -/
  | abs4
  deriving DecidableEq, Repr

/-- Alle Verbote des § 17 in der Reihenfolge des Gesetzes. -/
def alleVerbote17 : List Verbot17 := [.abs1Satz1, .abs1Satz3, .abs2, .abs2a, .abs3, .abs4]

/-- Die Lage beim Vorbeifahren (§ 17). Wertungen haben die Voreinstellung `offen`. -/
structure VorbeiLage where
  /-- Abs 1 Satz 1: Andere Straßenbenützer, insbesondere entgegenkommende, werden gefährdet oder behindert (`ja`: Verbot; Wertung). -/
  gefaehrdungOderBehinderung : Wertung := .offen
  /-- Abs 1 Satz 3: Das Fahrzeug ist entsprechend eingeordnet und sein Lenker zeigt die Absicht an, nach links einzubiegen (§ 13 Abs 2). -/
  linksEinbiegenAngezeigt : Bool
  /-- Die Seite, an der vorbeigefahren wird. -/
  seite : Seite
  /-- Abs 2: Ein Schienenfahrzeug fährt in die Haltestelle ein oder steht dort, oder es steht ein Omnibus des Schienenersatzverkehrs oder des
      Kraftfahrlinienverkehrs. -/
  haltestelleMitFahrzeug : Bool
  /-- Abs 2: Vorbeigefahren wird auf der Seite, die für das Ein- oder Aussteigen bestimmt ist. -/
  einAussteigeSeite : Bool
  /-- Abs 2 Satz 2: Alle Türen des öffentlichen Verkehrsmittels sind wieder geschlossen. -/
  tuerenGeschlossen : Bool
  /-- Abs 2 Satz 2: Der Lenker hat sich vergewissert, dass keine Personen mehr zum Verkehrsmittel zulaufen. -/
  vergewissert : Bool
  /-- Abs 2a: Am Fahrzeug ist hinten die gelbrote Kindertafel angebracht, Alarmblinkanlage und gelbrote Warnleuchten sind eingeschaltet. -/
  schulbusSignal : Bool
  /-- Abs 3: Das Fahrzeug hält vor einem Schutzweg oder einer Radfahrerüberfahrt an, um Fußgängern, Radfahrern oder Rollschuhfahrern die Benützung zu ermöglichen. -/
  haltVorSchutzweg : Bool
  /-- Abs 4: Das Fahrzeug hält gemäß § 18 Abs 3 an (Rückstau bis zu einer Querstraße und dergleichen). -/
  haltNachAbs18Abs3 : Bool
  /-- Abs 4: Zahl der Fahrstreifen für die Fahrtrichtung. -/
  fahrstreifen : Nat
  /-- Abs 4: Auf der Fahrbahn herrscht Gegenverkehr. -/
  gegenverkehr : Bool
  /-- Abs 4: Die Fahrbahnmitte oder die zur Trennung der Fahrtrichtungen angebrachte Sperrlinie wird überfahren. -/
  mitteUeberfahren : Bool
  /-- Abs 4: Für den weiteren Fahrstreifen sind auch schon die Voraussetzungen des § 18 Abs 3 gegeben. -/
  weitererStreifenAuchAbs18Abs3 : Bool
  deriving Repr

/-- Abs 4: Das Vorbeifahren an nach § 18 Abs 3 anhaltenden Fahrzeugen ist nur zulässig bei wenigstens zwei Fahrstreifen, ohne Überfahren der Mitte oder
    Sperrlinie bei Gegenverkehr und wenn nicht auch der weitere Fahrstreifen blockiert ist.
    * @key 10011336/p17/abs4 -/
def VorbeiLage.ausnahmeAbs4 (l : VorbeiLage) : Bool :=
  2 ≤ l.fahrstreifen && !(l.gegenverkehr && l.mitteUeberfahren) && !l.weitererStreifenAuchAbs18Abs3

/-- Abs 2 Satz 2: Die Ausnahme von Abs 2 Satz 1: Alle Türen sind geschlossen und der Lenker hat sich vergewissert.
    * @key 10011336/p17/abs2/satz2 -/
def VorbeiLage.ausnahmeAbs2 (l : VorbeiLage) : Bool := l.tuerenGeschlossen && l.vergewissert

/-- Die Wertung zu jedem Verbot des § 17: `ja` heißt, das Verbot greift. -/
def VorbeiLage.wertung (l : VorbeiLage) : Verbot17 → Wertung
  | .abs1Satz1 => l.gefaehrdungOderBehinderung
  | .abs1Satz3 => ofBool (l.linksEinbiegenAngezeigt && l.seite == .links)
  | .abs2 => ofBool (l.haltestelleMitFahrzeug && l.einAussteigeSeite && !l.ausnahmeAbs2)
  | .abs2a => ofBool l.schulbusSignal
  | .abs3 => ofBool l.haltVorSchutzweg
  | .abs4 => ofBool (l.haltNachAbs18Abs3 && !l.ausnahmeAbs4)

/-- Ergebnis des Vorbeifahrens. -/
inductive Ergebnis17 where
  /-- Das erste greifende Verbot. -/
  | verboten (v : Verbot17)
  /-- Kein Verbot des § 17 greift (andere Vorschriften, etwa § 15 und § 13, ungeprüft). -/
  | keinVerbot
  /-- Abs 2 Satz 2: Vorbeifahren nur mit Schrittgeschwindigkeit, und anzuhalten, wenn es die Sicherheit erfordert. -/
  | nurMitSchrittgeschwindigkeit
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 bis 4: Das erste feststehende Verbot, sonst `offen`, sonst `nurMitSchrittgeschwindigkeit` an Haltestellen mit Ausnahme (Abs 2 Satz 2),
    sonst `keinVerbot`. -/
def vorbeifahrenErgebnis (l : VorbeiLage) : Ergebnis17 :=
  match alleVerbote17.find? (fun v => l.wertung v == ja) with
  | some v => .verboten v
  | none =>
    if alleVerbote17.any (fun v => l.wertung v == offen) then .offen
    else if l.haltestelleMitFahrzeug && l.einAussteigeSeite && l.ausnahmeAbs2 then .nurMitSchrittgeschwindigkeit
    else .keinVerbot

/-- Eine freie Vorbeifahrt (Beispiele): Kein Fahrzeug hält an, keine Gefährdung, rechts vorbei. -/
def freieVorbeifahrt : VorbeiLage :=
  { gefaehrdungOderBehinderung := .nein, linksEinbiegenAngezeigt := false, seite := .rechts, haltestelleMitFahrzeug := false,
    einAussteigeSeite := false, tuerenGeschlossen := false, vergewissert := false, schulbusSignal := false, haltVorSchutzweg := false,
    haltNachAbs18Abs3 := false, fahrstreifen := 1, gegenverkehr := false, mitteUeberfahren := false,
    weitererStreifenAuchAbs18Abs3 := false }

/-- Befund (§ 17): Alle Ausgänge und alle sechs Verbote. Haltestelle: verboten; mit geschlossenen Türen und Vergewisserung nur mit Schrittgeschwindigkeit;
    Schulbus, Schutzweg: verboten; links an einem links einbiegenden Fahrzeug: verboten. -/
theorem vorbeifahren_beispiele :
    vorbeifahrenErgebnis freieVorbeifahrt = .keinVerbot ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with gefaehrdungOderBehinderung := .ja } = .verboten .abs1Satz1 ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with linksEinbiegenAngezeigt := true, seite := .links } = .verboten .abs1Satz3 ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with linksEinbiegenAngezeigt := true, seite := .rechts } = .keinVerbot ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with haltestelleMitFahrzeug := true, einAussteigeSeite := true } = .verboten .abs2 ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with haltestelleMitFahrzeug := true, einAussteigeSeite := true, tuerenGeschlossen := true, vergewissert := true }
      = .nurMitSchrittgeschwindigkeit ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with haltestelleMitFahrzeug := true, einAussteigeSeite := false } = .keinVerbot ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with schulbusSignal := true } = .verboten .abs2a ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with haltVorSchutzweg := true } = .verboten .abs3 ∧
    vorbeifahrenErgebnis { freieVorbeifahrt with gefaehrdungOderBehinderung := .offen } = .offen := by
  decide

/-- Befund (§ 17 Abs 4, Grenze beidseitig): An einem nach § 18 Abs 3 anhaltenden Fahrzeug darf mit einem Fahrstreifen nie vorbeigefahren werden (letzter
    Wert, der nicht passt), mit zwei Fahrstreifen und freiem Gegenverkehr schon (erster Wert, der passt); überfährt der Lenker bei Gegenverkehr die Mitte oder
    ist auch der weitere Fahrstreifen blockiert, nicht. -/
theorem abs4_grenze :
    let basis : VorbeiLage := { freieVorbeifahrt with haltNachAbs18Abs3 := true }
    vorbeifahrenErgebnis { basis with fahrstreifen := 1 } = .verboten .abs4 ∧
    vorbeifahrenErgebnis { basis with fahrstreifen := 2 } = .keinVerbot ∧
    vorbeifahrenErgebnis { basis with fahrstreifen := 2, gegenverkehr := true, mitteUeberfahren := true } = .verboten .abs4 ∧
    vorbeifahrenErgebnis { basis with fahrstreifen := 2, gegenverkehr := false, mitteUeberfahren := true } = .keinVerbot ∧
    vorbeifahrenErgebnis { basis with fahrstreifen := 2, weitererStreifenAuchAbs18Abs3 := true } = .verboten .abs4 := by
  decide

/-- **Satz (Haltestelle):** An einem Schienenfahrzeug oder Linienomnibus auf der Seite zum Ein- und Aussteigen darf nicht vorbeigefahren werden, solange nicht
    alle Türen geschlossen sind, gleich wie die übrigen Umstände sind (sofern nicht schon ein früheres Verbot greift, das Ergebnis ist dann `verboten` mit
    diesem früheren Verbot). Mit offenen Türen gilt nie `keinVerbot` oder `nurMitSchrittgeschwindigkeit`. -/
theorem haltestelle_offene_tueren (l : VorbeiLage) (h1 : l.haltestelleMitFahrzeug = true) (h2 : l.einAussteigeSeite = true)
    (h3 : l.tuerenGeschlossen = false) :
    ∃ v, vorbeifahrenErgebnis l = .verboten v := by
  have hw : l.wertung .abs2 = ja := by simp [VorbeiLage.wertung, VorbeiLage.ausnahmeAbs2, h1, h2, h3, ofBool]
  unfold vorbeifahrenErgebnis
  cases hf : alleVerbote17.find? (fun v => l.wertung v == ja) with
  | some x => exact ⟨x, by simp⟩
  | none =>
    exfalso
    have := List.find?_eq_none.mp hf .abs2 (by simp [alleVerbote17])
    simp [hw] at this

/-- Nicht-Leerheit von `haltestelle_offene_tueren`: Ein Linienbus steht in der Haltestelle, die Türen sind offen. -/
example : vorbeifahrenErgebnis { freieVorbeifahrt with haltestelleMitFahrzeug := true, einAussteigeSeite := true } = .verboten .abs2 := by
  decide

/-! ## § 18: Hintereinanderfahren -/

/-- Die Zahlen für den Abstandsrahmen von Abs 1, alle in Zentimetern. **Lesart** des Modells, nicht Gesetz: Das Gesetz nennt keine Zahl für den Abstand nach
    Abs 1 (die Zahlen liefert der Aufrufer, etwa aus Geschwindigkeit, Reaktionszeit und Verzögerung). -/
structure Anhalten where
  /-- Der Abstand zum vorderen Fahrzeug. -/
  abstand : Nat
  /-- Der Anhalteweg des nachfahrenden Fahrzeugs (Reaktionsweg plus Bremsweg). -/
  eigenerAnhalteweg : Nat
  /-- Der Bremsweg des vorderen Fahrzeugs, wenn es ebenso stark bremst wie das eigene (obere Annahme; „plötzlich abgebremst“); sofortiger Stillstand ist die untere Annahme (0). -/
  vorderBremsweg : Nat
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Reicht der Abstand? `ja`, wenn schon bei augenblicklichem Stillstand des vorderen Fahrzeugs rechtzeitig angehalten werden kann (der Abstand
    mindestens so groß wie der eigene Anhalteweg); `nein`, wenn es nicht einmal reicht, wenn das vordere Fahrzeug so stark bremst wie das eigene (Abstand plus
    dessen Bremsweg kleiner als der eigene Anhalteweg); sonst `offen` (Wertung).
    * @key 10011336/p18/abs1 -/
def abstandsrahmen (a : Anhalten) : Wertung :=
  if a.eigenerAnhalteweg ≤ a.abstand then ja
  else if a.abstand + a.vorderBremsweg < a.eigenerAnhalteweg then nein
  else offen

/-- Abs 1: Ein Verstoß liegt vor, wenn der Abstand nicht ausreicht (Verneinung der Wertung, Kleene). `ja` heißt: Verstoß. -/
def abstandVerstoss (ausreichend : Wertung) : Wertung := nicht ausreichend

/-- Befund (§ 18 Abs 1, Rahmen): Alle drei Ausgänge. 30 m Abstand bei 25 m Anhalteweg reicht jedenfalls; 20 m bei 25 m Anhalteweg und 10 m Bremsweg des Vorderen
    ist offen (es käme darauf an, wie stark vorne gebremst wird); 10 m bei 25 m und 10 m reicht nicht. Der Verstoß ist die Verneinung. -/
theorem abstandsrahmen_beispiele :
    abstandsrahmen { abstand := 3000, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = ja ∧
    abstandsrahmen { abstand := 2000, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = offen ∧
    abstandsrahmen { abstand := 1000, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = nein ∧
    abstandVerstoss ja = nein ∧ abstandVerstoss nein = ja ∧ abstandVerstoss offen = offen := by
  decide

/-- Befund (§ 18 Abs 1, Grenzen beidseitig, bezogen auf die Lesart): Genau beim eigenen Anhalteweg ist der Abstand jedenfalls ausreichend (2 500 cm), einen Zentimeter
    weniger nur noch offen; genau bei Abstand plus Bremsweg gleich Anhalteweg (1 500 + 1 000) ist er noch offen, einen Zentimeter weniger reicht nicht mehr. -/
theorem abstandsrahmen_grenzen :
    abstandsrahmen { abstand := 2500, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = ja ∧
    abstandsrahmen { abstand := 2499, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = offen ∧
    abstandsrahmen { abstand := 1500, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = offen ∧
    abstandsrahmen { abstand := 1499, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = nein := by
  decide

/-- **Satz (Monotonie des Abstands):** Ein größerer Abstand macht den Rahmen nie schlechter: War der Rahmen `ja` bei Abstand `x`, ist er `ja` bei jedem größeren Abstand; war er nicht
    `nein` bei `x`, ist er bei jedem größeren Abstand nicht `nein`. -/
theorem abstandsrahmen_monoton (x y e v : Nat) (h : x ≤ y) :
    (abstandsrahmen { abstand := x, eigenerAnhalteweg := e, vorderBremsweg := v } = ja →
      abstandsrahmen { abstand := y, eigenerAnhalteweg := e, vorderBremsweg := v } = ja) ∧
    (abstandsrahmen { abstand := x, eigenerAnhalteweg := e, vorderBremsweg := v } ≠ nein →
      abstandsrahmen { abstand := y, eigenerAnhalteweg := e, vorderBremsweg := v } ≠ nein) := by
  simp only [abstandsrahmen]
  constructor
  · intro h1
    by_cases a : e ≤ x
    · simp [show e ≤ y by omega]
    · by_cases b : x + v < e
      · simp [a, b] at h1
      · simp [a, b] at h1
  · intro h1
    by_cases a : e ≤ y
    · simp [a]
    · by_cases b : y + v < e
      · simp [show ¬ e ≤ x by omega, show x + v < e by omega] at h1
      · simp [a, b]

/-- Nicht-Leerheit von `abstandsrahmen_monoton`: Bei Abstand 2 499 cm offen, bei 2 500 cm `ja` (größerer Abstand). -/
example : abstandsrahmen { abstand := 2499, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = offen ∧
    abstandsrahmen { abstand := 2500, eigenerAnhalteweg := 2500, vorderBremsweg := 1000 } = ja := by decide

/-- Abs 2: Der Richtwert „mindestens etwa 20 m“ in Zentimetern. -/
def schienenRichtwert : Nat := 2000

/-- Ergebnis der Prüfung nach Abs 2 (Abstand zu Schienenfahrzeugen, die der Lenker nicht überholen will oder kann; „mindestens etwa 20 m“). Es gibt vier
    Ausgänge: Abs 2 gilt nicht (`nichtAnwendbar`, das ist nicht „eingehalten“), eingehalten, verletzt, offen. -/
inductive Abs2Ergebnis where
  /-- Abs 2 gilt nicht (kein Schienenfahrzeug, oder der Lenker will überholen und kann es). -/
  | nichtAnwendbar
  /-- Der Abstand ist angemessen (und mindestens etwa 20 m). -/
  | eingehalten
  /-- Der Abstand ist nicht angemessen. -/
  | verletzt
  /-- Der Abstand liegt unter dem Richtwert oder die Wertung `angemessen` ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 18 Abs 2: Der Abstand muss den Straßen- und Witterungsverhältnissen angemessen sein (`angemessen`, Wertung), „mindestens etwa 20 m“:
    Unter dem Richtwert bleibt das Ergebnis `offen` (das Gesetz sagt „etwa“), ab dem Richtwert entscheidet die Wertung. `anwendbar = false`: Abs 2
    gilt nicht (kein Schienenfahrzeug, oder der Lenker will überholen und kann es).
    * @key 10011336/p18/abs2 -/
def schienenabstand (anwendbar : Bool) (abstand : Nat) (angemessen : Wertung) : Abs2Ergebnis :=
  if !anwendbar then .nichtAnwendbar
  else match und (if schienenRichtwert ≤ abstand then ja else offen) angemessen with
    | ja => .eingehalten
    | nein => .verletzt
    | offen => .offen

/-- Befund (§ 18 Abs 2): Alle vier Ausgänge. Ab 20 m und angemessen: eingehalten; unter 20 m bleibt es offen (nicht „verletzt“, weil „etwa“); ist der Abstand nicht
    angemessen, ist er verletzt, gleich wie groß der Zahlenwert ist; ohne Schienenfahrzeug oder bei beabsichtigtem Überholen gilt Abs 2 nicht. Grenze: 2 000 cm
    (`ja`), 1 999 cm (`offen`). -/
theorem schienenabstand_beispiele :
    schienenabstand true 2000 ja = .eingehalten ∧ schienenabstand true 1999 ja = .offen ∧
    schienenabstand true 5000 nein = .verletzt ∧ schienenabstand true 500 nein = .verletzt ∧
    schienenabstand false 100 nein = .nichtAnwendbar ∧ schienenabstand true 3000 offen = .offen := by
  decide

/-- § 18 Abs 3: Reicht die Reihe der anhaltenden Fahrzeuge bis zu einer Querstraße, einem Schutzweg, einer Radfahrerüberfahrt oder einer die Fahrbahn querenden Gleisanlage
    zurück, müssen weitere auf demselben Fahrstreifen herannahende Fahrzeuge so anhalten, dass der Verkehr dort nicht behindert wird (`ja`: die Pflicht trifft den Lenker).
    * @key 10011336/p18/abs3 -/
def freihaltenPflicht (muessenAnhalten reichtBisZurueck selberFahrstreifen : Bool) : Bool :=
  muessenAnhalten && reichtBisZurueck && selberFahrstreifen

/-- Befund (§ 18 Abs 3): Die Pflicht besteht nur, wenn die Fahrzeuge anhalten müssen, die Reihe bis zur Querstraße (und so weiter) zurückreicht und das herannahende Fahrzeug
    auf demselben Fahrstreifen fährt. -/
theorem freihalten_beispiele :
    freihaltenPflicht true true true = true ∧ freihaltenPflicht false true true = false ∧
    freihaltenPflicht true false true = false ∧ freihaltenPflicht true true false = false := by
  decide

/-- Der Mindestabstand nach Abs 4 in Zentimetern (50 m). -/
def abs4Mindestabstand : Nat := 5000

/-- § 18 Abs 4: Wer ein Fahrzeug mit größeren Längsabmessungen (Wertung `grosseLaengsabmessung`: Lastfahrzeuge, Kraftwagenzüge, Omnibusse und dergleichen) lenkt und auf einer
    Freilandstraße einem solchen Fahrzeug (`vorderesAuch`, Wertung) folgt, muss mindestens 50 m Abstand halten. `ja` heißt: Verstoß; `nein`: kein Verstoß (Abs 4 gilt nicht oder
    der Abstand genügt); `offen`: Verstoß hängt an einer offenen Wertung.
    * @key 10011336/p18/abs4 -/
def abs4Verstoss (freiland : Bool) (grosseLaengsabmessung vorderesAuch : Wertung) (abstand : Nat) : Wertung :=
  und (ofBool freiland) (und grosseLaengsabmessung (und vorderesAuch (ofBool (abstand < abs4Mindestabstand))))

/-- Befund (§ 18 Abs 4, Grenze beidseitig): 5 000 cm (50 m) sind noch kein Verstoß, 4 999 cm ein Verstoß; im Ortsgebiet (keine Freilandstraße) nie; folgt das Fahrzeug einem
    kleinen Fahrzeug, nie; ist die Größe offen und der Abstand zu kurz, ist es offen. -/
theorem abs4_abstand_grenze :
    abs4Verstoss true ja ja 5000 = nein ∧ abs4Verstoss true ja ja 4999 = ja ∧
    abs4Verstoss false ja ja 100 = nein ∧ abs4Verstoss true ja nein 100 = nein ∧
    abs4Verstoss true offen ja 4999 = offen ∧ abs4Verstoss true offen ja 5000 = nein := by
  decide

/-! ## Anschluss an § 7 Abs 3 Z 3 lit b und c FSG -/

/-- § 7 Abs 3 Z 3 lit b FSG: Das Nichteinhalten des zeitlichen Sicherheitsabstandes beim Hintereinanderfahren ist eine bestimmte Tatsache, wenn der zeitliche Sicherheitsabstand eine
    Zeitdauer von 0,2 Sekunden unterschritten hat und diese Übertretungen mit technischen Messgeräten festgestellt wurden (Gesetz; VwGH Ra 2023/11/0128 bestätigt „jedenfalls“).
    `abstandMillisekunden`: der gemessene zeitliche Abstand. Ohne technische Messung `offen` (die Aufzählung ist demonstrativ, VwGH Ra 2023/11/0128).
    `nein` bei 200 Millisekunden und mehr heißt nur, dass es nach lit b keine bestimmte Tatsache ist; ob eine andere Tatsache nach dem Grundtatbestand der Z 3
    vorliegt (demonstrative Aufzählung), sagt das Modell nicht. -/
def bestimmteTatsacheAbstand (abstandMillisekunden : Nat) (technischGemessen : Bool) : Wertung :=
  if abstandMillisekunden < 200 then (if technischGemessen then ja else offen) else nein

/-- Befund (§ 7 Abs 3 Z 3 lit b FSG, Grenze beidseitig): 199 Millisekunden technisch gemessen sind eine bestimmte Tatsache, 200 nicht (nach lit b); unter 200 ohne technische Messung bleibt es offen
    (VwGH Ra 2023/11/0128 `.L04`: die Aufzählung ist demonstrativ). -/
theorem abstand_zeitgrenze :
    bestimmteTatsacheAbstand 199 true = ja ∧ bestimmteTatsacheAbstand 200 true = nein ∧
    bestimmteTatsacheAbstand 199 false = offen ∧ bestimmteTatsacheAbstand 200 false = nein := by
  decide

/-- § 7 Abs 3 Z 3 lit c FSG: Das Übertreten von Überholverboten bei besonders schlechten oder bei weitem nicht ausreichenden Sichtverhältnissen ist eine bestimmte Tatsache
    (`sichtBesondersSchlecht`: Wertung). Das Überholverbot ist übertreten, wenn `ueberholenErgebnis` ein Verbot liefert und der Lenker trotzdem überholt hat.
    Liefert die Prüfung kein Verbot (`keinVerbot`, `nachEisenbahnrecht` und so weiter), bleibt es `offen`, solange die Sicht nicht verneint ist: Das Modell kennt nur die
    Verbote des § 16 (andere Überholverbote wie § 15 oder § 52 sind nicht geprüft). Wer nicht überholt hat, hat kein Verbot übertreten (`nein`). -/
def bestimmteTatsacheUeberholverbot (e : Ergebnis) (trotzdemUeberholt : Bool) (sichtBesondersSchlecht : Wertung) : Wertung :=
  if !trotzdemUeberholt then nein
  else match e with
    | .verboten _ => sichtBesondersSchlecht
    | _ => und offen sichtBesondersSchlecht

/-- Befund (§ 7 Abs 3 Z 3 lit c FSG): Ein übertretenes Überholverbot des § 16 bei besonders schlechter Sicht ist die bestimmte Tatsache; ohne Überholen nicht;
    ohne Verbot nach § 16 oder bei offenem Verbot bleibt es offen (andere Überholverbote sind nicht geprüft), außer die Sicht ist nicht besonders schlecht (dann `nein`). -/
theorem tatsache_ueberholverbot_beispiele :
    bestimmteTatsacheUeberholverbot (.verboten .abs2b) true ja = ja ∧
    bestimmteTatsacheUeberholverbot (.verboten .abs2b) false ja = nein ∧
    bestimmteTatsacheUeberholverbot .keinVerbot true ja = offen ∧ bestimmteTatsacheUeberholverbot .keinVerbot true nein = nein ∧
    bestimmteTatsacheUeberholverbot (.verboten .abs2b) true nein = nein ∧
    bestimmteTatsacheUeberholverbot .offen true ja = offen ∧ bestimmteTatsacheUeberholverbot .offen true nein = nein := by
  decide

end AustrianLawLean.StVO.Ueberholen
