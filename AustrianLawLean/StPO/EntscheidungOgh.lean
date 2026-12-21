import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.Rechtsmittelschranken
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Entscheidung des Obersten Gerichtshofs über die Nichtigkeitsbeschwerde (§§ 288, 288a, 289, 290, 292, 293 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 288 (`NOR40093939`), § 288a (`NOR40093285`), § 289 (`NOR12030611`), § 290 (`NOR12030612`), § 292 (`NOR12036899`), § 293 (`NOR12030615`).

Das Modul rechnet, **wie der Oberste Gerichtshof über die Nichtigkeitsbeschwerde erkennt** (§ 288: Verwerfung, neue Hauptverhandlung, Auftrag zur Verhandlung und Urteilsfällung, Verweisung nach dem 11. Hauptstück, Entscheidung in der Sache selbst oder Verweisung wegen fehlender Tatsachen; § 288a: Vernichtung der Hauptverhandlung bei § 281a), **ob er das Urteil nur teilweise aufhebt** (§ 289 samt den mitaufzuhebenden Aussprüchen), **woran er bei der Prüfung gebunden ist und wann er von Amts wegen vorgeht** (§ 290 Abs 1, Verschlechterungsverbot nach Abs 2), **was bei der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes gilt** (§ 292) und **wie das Gericht nach der Verweisung gebunden ist** (§ 293). Brücken: Der Bereich der Nichtigkeitsgründe in § 288 Abs 2 Z 1 und Z 2 folgt der Aufzählung in `Nichtigkeitsgruende.Nichtigkeitsgrund` (`imBereich`), die Beschwerde nach § 281a rechnet über `Nichtigkeitsgruende.nichtigkeitNach281a`, die Strafe über `Rechtsmittelschranken.strafeSchlechter` und `Rechtsmittelschranken.schlechterstellung` (§ 16).

Zitate:
* **§ 288 StPO:**
  * § 288 Abs 1: „Findet der Oberste Gerichtshof die Nichtigkeitsbeschwerde unbegründet, so hat er sie zu verwerfen.“
  * § 288 Abs 2 Satz 1: „Ist die Nichtigkeitsbeschwerde begründet, so ist das Urteil, soweit es angefochten und durch den Nichtigkeitsgrund berührt ist, aufzuheben und nach Verschiedenheit der Nichtigkeitsgründe gemäß den folgenden Vorschriften zu erkennen und weiter zu verfahren:“
  * § 288 Abs 2 Z 1: „Liegt einer der im § 281 Abs. 1 unter Z. 1 bis 5a angeführten Nichtigkeitsgründe vor, so ordnet der Oberste Gerichtshof eine neue Hauptverhandlung an und verweist die Sache nach seinem Ermessen entweder an dasselbe oder an ein anderes Landesgericht.“
  * § 288 Abs 2 Z 2: „Hat das Schöffengericht mit Unrecht seine Unzuständigkeit ausgesprochen oder die Anklage nicht erledigt (§ 281 Abs. 1 Z. 6 und 7), so trägt ihm der Oberste Gerichtshof auf, sich der Verhandlung und Urteilsfällung zu unterziehen, die sich im Falle der Z. 7 auf die unerledigt gebliebenen Anklagepunkte zu beschränken hat.“
  * § 288 Abs 2 Z 2a: „Hat das Schöffengericht das Vorliegen der Voraussetzungen einer Einstellung des Verfahrens nach dem 11. Hauptstück oder § 37 SMG zu Unrecht nicht angenommen, so verweist der Oberste Gerichtshof die Sache an dasselbe oder an ein anderes Landesgericht, erforderlichenfalls auch an das zuständige Bezirksgericht, mit dem Auftrag, nach den Bestimmungen dieses Hauptstückes vorzugehen.“
  * § 288 Abs 2 Z 3 Satz 1: „In allen anderen Fällen erkennt der Oberste Gerichtshof in der Sache selbst, indem er seiner Entscheidung die Tatsachen zugrunde legt, die das Schöffengericht ohne Überschreitung der Anklage (§ 281 Abs. 1 Z. 8) festgestellt hat.“
  * § 288 Abs 2 Z 3 Satz 2: „Findet der Oberste Gerichtshof jedoch im Urteil und dessen Entscheidungsgründen die Tatsachen nicht festgestellt, die bei richtiger Anwendung des Gesetzes dem Erkenntnisse zugrunde zu legen wären, so verweist er die Sache zu neuer Verhandlung und Entscheidung an dasselbe oder an ein anderes Landesgericht, geeignetenfalls auch an das zuständige Bezirksgericht.“
* **§ 288a StPO:**
  * § 288a: „Findet der Oberste Gerichtshof die Nichtigkeitsbeschwerde nach § 281a gegründet, so vernichtet er die Hauptverhandlung, verweist die Sache zur nochmaligen Verhandlung vor das zuständige Landesgericht und verfügt die sonst nötige Verbesserung des Verfahrens.“
* **§ 289 StPO:**
  * § 289 Satz 1: „War die Nichtigkeitsbeschwerde nur gegen einzelne im Urteil enthaltene Verfügungen gerichtet und findet der Oberste Gerichtshof, daß diese vom Inhalte des ganzen Urteiles trennbar seien, so steht ihm auch frei, das angefochtene Urteil nur teilweise aufzuheben.“
  * § 289 Satz 2: „Eben dies ist der Fall, wenn dem angefochtenen Urteile mehrere strafbare Handlungen zugrunde liegen und die Nichtigkeitsbeschwerde sich nur auf das Verfahren oder die Beurteilung hinsichtlich einzelner von ihnen beschränkt, zugleich aber die erforderliche teilweise Wiederholung des Verfahrens oder auch ohne diese ein neuer Ausspruch hinsichtlich dieser einzelnen strafbaren Handlung ausführbar erscheint.“
* **§ 290 StPO:**
  * § 290 Abs 1 Satz 1: „Der Oberste Gerichtshof hat sich auf die vom Beschwerdeführer ausdrücklich oder doch durch deutliche Hinweisung geltend gemachten Nichtigkeitsgründe zu beschränken.“
  * § 290 Abs 1 Satz 2: „Überzeugt er sich jedoch aus Anlaß einer von wem immer ergriffenen Nichtigkeitsbeschwerde, daß zum Nachteile des Angeklagten das Strafgesetz unrichtig angewendet worden sei (§ 281 Abs. 1 Z. 9 bis 11) oder daß dieselben Gründe, auf denen seine Verfügung zugunsten eines Angeklagten beruht, auch einem Mitangeklagten zustatten kommen, der die Nichtigkeitsbeschwerde nicht ergriffen hat, so hat er von Amts wegen so vorzugehen, als wäre der in Frage kommende Nichtigkeitsgrund geltend gemacht worden.“
  * § 290 Abs 1 Satz 3: „Ist der im § 281 Abs. 1 Z. 11 angeführte Nichtigkeitsgrund geltend gemacht worden, so ist so vorzugehen, als wäre auch die Berufung ergriffen worden.“
  * § 290 Abs 2: „Ist die Nichtigkeitsbeschwerde lediglich zugunsten des Angeklagten ergriffen worden, so kann der Oberste Gerichtshof keine strengere Strafe über den Angeklagten verhängen, als das angefochtene Urteil ausgesprochen hatte.“
* **§ 292 StPO:**
  * § 292 Satz 1: „Das Verfahren auf Grund einer zur Wahrung des Gesetzes ergriffenen Nichtigkeitsbeschwerde richtet sich im allgemeinen nach den in den §§ 286 Abs. 1 bis 3 und 287 bis 291 enthaltenen Vorschriften.“
  * § 292 Satz 2: „Dem Angeklagten (Verurteilten) oder seinem Verteidiger ist eine Gleichschrift der Nichtigkeitsbeschwerde mit dem Bedeuten mitzuteilen, daß er sich binnen einer festzusetzenden angemessenen Frist hiezu äußern könne; vom Gerichtstag ist er mit der Bemerkung in Kenntnis zu setzen, daß es ihm freistehe zu erscheinen.“
  * § 292 Satz 3: „Ist der Aufenthaltsort des Angeklagten nicht bekannt und ohne besonderen Verfahrensaufwand nicht feststellbar, so kann die Zustellung an ihn unterbleiben.“
  * § 292 Satz 4: „Das gleiche gilt für den Privatbeteiligten, sofern der Ausspruch über die privatrechtlichen Ansprüche von der Nichtigkeitsbeschwerde betroffen ist, und für die sonst Beteiligten, sofern ihre Rechte betroffen sind.“
  * § 292 Satz 5: „Findet der Oberste Gerichtshof die zur Wahrung des Gesetzes erhobene Beschwerde gegründet, so hat er zu erkennen, daß in der fraglichen Strafsache durch den angefochtenen Beschluß oder Vorgang, durch das gepflogene Verfahren oder durch das erlassene Urteil das Gesetz verletzt worden sei.“
  * § 292 Satz 6: „Dieser Ausspruch ist in der Regel ohne Wirkung auf den Angeklagten.“
  * § 292 Satz 7: „Ist jedoch der Angeklagte durch ein solches nichtiges Urteil zu einer Strafe verurteilt worden, so steht es dem Obersten Gerichtshofe frei, nach seinem Ermessen entweder den Angeklagten freizusprechen oder einen milderen Strafsatz anzuwenden oder nach Umständen eine Erneuerung des gegen diesen gepflogenen Verfahrens anzuordnen.“

* **§ 293 StPO:**
  * § 293 Abs 1: „Das Gericht, an das die Sache nach den §§ 288 und 292 zu neuer Verhandlung verwiesen wird, hat dabei die ursprüngliche Anklage zugrunde zu legen, sofern nicht der Oberste Gerichtshof eine Abweichung angeordnet hat.“
  * § 293 Abs 2: „Es ist an die Rechtsansicht gebunden, von der der Oberste Gerichtshof bei seiner Entscheidung ausgegangen ist.“
  * § 293 Abs 3: „Die Bestimmung des § 290 Abs. 2 ist auch für das auf Grund der neuen Hauptverhandlung ergehende Urteil maßgebend.“
  * § 293 Abs 4: „Gegen dieses Urteil kann die Nichtigkeitsbeschwerde aus allen im § 281 erwähnten Gründen ergriffen werden, soweit diese nicht bereits durch eine in derselben Sache ergangene Entscheidung des Obersten Gerichtshofes beseitigt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 288: 85 Treffer, § 288a: 3, § 289: 74, § 290: 237, § 292: 286, § 293: 77; je 10 bzw. alle gelesen, **die übrigen Treffer nicht abgefragt**). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0118545** (`ECLI:AT:OGH0002:2004:RS0118545`): »Ein erfolgreich geltend gemachter Feststellungsmangel berechtigt den Obersten Gerichtshof zu einer Entscheidung in der Sache selbst (§ 288 Abs 2 Z 3 erster Satz StPO), wenn dieser eine sogenannte prozessuale Tatsache betrifft. Die Frage der Verjährung betrifft kein prozessuales Verfolgungshindernis, vielmehr einen materiellen Strafaufhebungsgrund, sodass eine Entscheidung in der Sache selbst grundsätzlich ausscheidet. Der Oberste Gerichtshof sieht jedoch von einer Verweisung an die erste Instanz - aus prozessökonomischen Gründen - ab, wenn die vermisste Feststellung auch in einem weiteren Rechtsgang nicht zu erwarten ist.« Gerechnet in `tatsachengrundlage` und `erkenntnisNach288` (prozessuale Tatsache: der Oberste Gerichtshof entscheidet in der Sache selbst; Verjährung ist keine prozessuale Tatsache), ebenso RS0100178 (er stellt prozessuale Tatsachen auf Grund der Aktenlage selbst fest).
* **OGH RS0100239** (`ECLI:AT:OGH0002:1958:RS0100239`): »Fehlt es zwar an Tatsachenfeststellungen, die bei richtiger rechtlicher Beurteilung der angeklagten Tat für den vom Erstgericht gefällten Schuldspruch unentbehrlich sind, ist aber nach der Aktenlage keinesfalls zu erwarten, dass solche Feststellungen mit zureichender Begründung auf Grund eines neuen Rechtsganges getroffen werden könnten, so verweist der OGH nach Aufhebung des angefochtenen Urteiles die Sache nicht zu neuer Verhandlung und Entscheidung an das Erstgericht zurück, sondern fällt selbst sogleich einen Freispruch.« Gerechnet in `erkenntnisNach288` (sofortiger Freispruch statt Verweisung, wenn Feststellungen nicht zu erwarten sind).
* **OGH RS0100318** (`ECLI:AT:OGH0002:1979:RS0100318`): »Verweisung der Strafsache an das zuständige Bezirksgericht, wenn der Gerichtshof nur auf ein Vergehen, welches in die Zuständigkeit des Bezirksgerichtes fällt, erkannt hat und dieser Schuldspruch auf Grund einer Nichtigkeitsbeschwerde des Angeklagten aufgehoben wurde.« Gerechnet in `verweisungAnBezirksgericht` (Verweisung an das zuständige Bezirksgericht, wenn nur ein bezirksgerichtliches Vergehen übrig bleibt).
* **OGH RS0126141** (`ECLI:AT:OGH0002:2010:RS0126141`): »Bei Geltendmachung des Nichtigkeitsgrundes des § 281a StPO ist auf die Verdachtsannahmen des Oberlandesgerichts abzustellen.« Gerechnet in `beschwerdeNach281aBegruendet` über `nichtigkeitNach281a` (maßgeblich sind die Verdachtsannahmen des Oberlandesgerichts); RS0099868 (ohne Einspruch gegen die Anklageschrift kann der Grund nicht verwirklicht sein) ist ein Rechtssatz zu früherer Fassung (§ 281a aF) und nur als Lesart in `nichtigkeitNach281a` berücksichtigt.
* **OGH RS0100194** (`ECLI:AT:OGH0002:1988:RS0100194`): »Mit dem Schuldspruch sind auch darauf gegründete Widerrufsbeschlüsse aufzuheben.« Gerechnet in `mitaufzuheben` (Widerrufsbeschlüsse).
* **OGH RS0119278** (`ECLI:AT:OGH0002:2004:RS0119278`): »Erfasst eine Verurteilung ein oder mehrere Verbrechen nach § 28 Abs 2 SMG und ein oder mehrere Vergehen nach § 27 SMG, ist bei Aufhebung des gesamten Schuldspruchs wegen Verbrechens nach § 28 Abs 2 SMG auch jener wegen der oder des bezeichneten Vergehen(s) nach § 289 StPO zu kassieren, um eine (für den Fall der Erledigung des Anklagevorwurfs wegen Verbrechens auf andere Weise als durch Schuldspruch) allfällige gesetzlich gebotene Diversion (§§ 35 Abs 1, 37 SMG in den Fällen des § 27 Abs 1« Gerechnet in `mitaufzuheben` (Vergehen nach § 27 SMG bei Aufhebung des Schuldspruchs wegen Verbrechens nach § 28 Abs 2 SMG).
* **OGH RS0100108** (`ECLI:AT:OGH0002:1979:RS0100108`): »Bei Aufhebung der Anstaltsunterbringung (hier: nach § 21 Abs 2 StGB) ist im Hinblick auf den faktischen Zusammenhang (§ 289 StPO) auch der übrige Strafausspruch aufzuheben.« Gerechnet in `mitaufzuheben` (übriger Strafausspruch bei Aufhebung der Anstaltsunterbringung), ebenso RS0091644 (Vorhaftanrechnung bei Aufhebung des Strafanspruchs).
* **OGH RS0129172** (`ECLI:AT:OGH0002:2013:RS0129172`): »„Dieselben Gründe“ iSd § 290 Abs 1 zweiter Satz zweiter Fall StPO sind bei Vorliegen eines Begründungsmangels nach § 281 Abs 1 Z 5 StPO dann gegeben, wenn konkret der dieselbe Tat betreffende Ausspruch des Gerichts über entscheidende Tatsachen beim Begünstigten in gleicher Weise mangelhaft ist wie beim Nichtigkeitswerber.« Gerechnet in `dieselbenGruendeBeiBegruendungsmangel`.
* **OGH RS0119220** (`ECLI:AT:OGH0002:2004:RS0119220`): »Macht der Angeklagte keine Nichtigkeit nach § 281 Abs 1 Z 11 StPO geltend, bedarf diese keiner amtswegigen Wahrnehmung nach § 290 Abs 1 StPO, wenn zu dessen Vorteil auch die Berufung ergriffen wurde und steht einer Zurückweisung der Nichtigkeitsbeschwerde nicht entgegen. In diesem Fall hat der Gerichtshof zweiter Instanz bei seinem Sanktionsausspruch die vorliegende Nichtigkeit zu berücksichtigen.« Gerechnet in `pruefungVonAmtsWegen` (keine amtswegige Wahrnehmung der Z 11 zum Nachteil, wenn zu Gunsten des Angeklagten auch die Berufung ergriffen wurde; der Anlass des Mitangeklagten bleibt unberührt).
* **OGH RS0100700** (`ECLI:AT:OGH0002:1989:RS0100700`): »Das Verschlimmerungsverbot erstreckt sich seit dem StRÄG 1987 punktuell auf jedes einzelne Übelskriterium einer Sanktion, also auf Strafart, Strafmaß und bedingte Strafnachsicht, in jeweils gesonderter Bewertung, wobei aber dem Angeklagten die Möglichkeit eingeräumt ist, im Interesse einer von ihm angestrebten Milderung der Strafart (Freiheitsstrafe) prozessual ausnahmsweise auch eine teilweise Verschärfung der über ihn verhängten Sanktion (bedingte Freiheitsstrafe), jedoch nur in Bezug auf deren sofortige Vollstreckbarkeit (unbedingte Geldstrafe), zu beantragen oder in Kauf zu nehmen.« Gerechnet in `verschlimmerungsverbot` (jedes Übelskriterium gesondert; Ausnahme bei Milderung der Strafart auf Antrag).
* **OGH RS0100547** (`ECLI:AT:OGH0002:1990:RS0100547`): »Das Verschlimmerungsverbot erstreckt sich auch auf (mit aufgehobene) Beschlüsse nach § 494a StPO.« Gerechnet in `verschlimmerungsverbot` (Beschlüsse nach § 494a), ebenso RS0100493 (nicht auf das Adhäsionserkenntnis) und RS0100540 (bedingte Strafnachsicht samt Probezeit); RS0100510 (eine nicht mehr behebbare Verweisung des Privatbeteiligten auf den Zivilrechtsweg bleibt von der Aufhebung des Schuldspruchs unberührt) ist in `verschlimmerungsverbot` über den Gegenstand `privatrechtlicherAnspruch` gerechnet.
* **OGH RS0100444** (`ECLI:AT:OGH0002:1984:RS0100444`): »Die förmliche Aufhebung der auf dem kassierten Urteilsausspruch beruhenden Anordnungen, Beschlüsse und Verfügungen, insbesonders der Endverfügung, erübrigt sich: Die sich aus einer gänzlichen oder teilweisen Urteilsaufhebung ergebenden rechtslogischen Folgen bedürfen eines, sei es konstitutiven, sei es deklaratorischen Formalakts der Rechtsmittelinstanz nicht.« Gerechnet in `foermlicheAufhebungNoetig`.
* **OGH RS0099646** (`ECLI:AT:OGH0002:1953:RS0099646`): »Die Nichterledigung der Anklage kommt, wenn das Urteil von der Staatsanwaltschaft nicht angefochten wurde, in ihrem Ergebnis einem Freispruch gleich. Durch die Bestimmung des § 293 Abs 1 StPO soll nicht das in der StPO herrschende Prinzip der partiellen Rechtskraft von Strafurteilen durchbrochen werden, sondern es wird dadurch lediglich gesagt, dass das Verfahren im Anklagestadium verbleibt.« Gerechnet in `nichterledigungWieFreispruch`.
* **OGH RS0100287** (`ECLI:AT:OGH0002:1994:RS0100287`): »Der im § 293 Abs 2 StPO ausgesprochene Grundsatz räumt dem OGH nicht die Befugnis ein, bei Aufhebung eines Urteils und Anordnung der Verfahrensneudurchführung auf die Würdigung der weiteren Verfahrensergebnisse Einfluß zu nehmen. Auch für das neu durchzuführende Verfahren gilt die Maxime, daß die Tatrichter nur nach ihrer freien, aus der gewissenhaften Prüfung aller für und wider vorgebrachten Beweismittel gewonnenen Überzeugung zu entscheiden haben, ob eine Tatsache als erwiesen anzunehmen sei (§ 258 Abs 2 StPO).« Gerechnet in `bindungAn293Abs2` (nur an die Rechtsansicht, nicht an die Würdigung der Verfahrensergebnisse; Stetigkeit des Sachverhalts vorausgesetzt), ebenso RS0133990 (volle Kognition der Tatrichter beim aufgehobenen Schuldspruchteil samt Sachverhaltsgrundlage).

Gelesen und nicht übernommen: RS0100279 (auch der Einzelrichter ist gebunden: § 293 Abs 2 knüpft an das Gericht, an das verwiesen wird, ohne Rücksicht auf dessen Art; das Modell hat keinen Parameter dafür, weil das Ergebnis dafür nie anders wäre), RS0100271 (Rückverweisung geeignetenfalls an den Einzelrichter: die Zuständigkeit richtet sich nach den Vorschriften über die sachliche Zuständigkeit, nicht nach § 288), RS0092340 (Verfolgungshindernis des internationalen Strafrechts: Sonderfall des sofortigen Freispruchs), RS0117119 (Qualifikationsumstände im Spruch ersetzen keine Feststellungen: Beweiswürdigung und Urteilsinhalt), RS0091051 (Idealkonkurrenz und Freispruch: Urteilsinhalt), RS0117418 (Berufung gegen Erkenntnisse nach § 473: andere Verfahrensart), RS0088115 (Einziehung von Suchtgift bleibt unberührt: Einziehungsrecht), RS0116734, RS0100041 (Ergänzungsurteil: Urteilsinhalt nach Teilrechtskraft), RS0124712, RS0124509 (Finanzstrafrecht: selbstständige Taten), RS0100058 (zweiter Rechtsgang nach § 362: Wiederaufnahme), RS0091988 (Strafausspruch bei Z 11: Aufhebung des gesamten Ausspruchs; Einzelfall), RS0114927, RS0100259, RS0099767, RS0090897 (Zusammenrechnungsprinzip und Subsumtion bei § 290: Einzelfälle zu § 29 StGB), RS0133675 (Verbandsurteil: Verbandsverantwortlichkeitsgesetz), RS0100036 (Z 11 mit Berufung: der Oberste Gerichtshof leitet den Akt nach § 285i zu; das Ergebnis `pruefungVonAmtsWegen` ist von RS0119220 abgedeckt), RS0117416, RS0108409, RS0092039, RS0117731, RS0116267, RS0102164, RS0096534, RS0124740, RS0126648 (Nichtigkeitsbeschwerde zur Wahrung des Gesetzes: Einzelfälle, Zulässigkeit und Wirkungen; das Modul `Wahrung` rechnet die Befugnis der Generalprokuratur).

## Spannungen

* **Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.** RS0118545 liest § 288 Abs 2 Z 3 Satz 1 und Satz 2 so, dass bei einer prozessualen Tatsache auch ohne Feststellung im Urteil in der Sache selbst entschieden wird; das ist eine Auslegung, die der Wortlaut (‚die Tatsachen nicht festgestellt‘) offen lässt, und ist in `tatsachengrundlage` gerechnet.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bereichsangaben mit eingeschobenen Gründen (§ 288 Abs 2 Z 1 ‚Z 1 bis 5a‘ mit Z 1a, § 290 Abs 1 Satz 2 ‚Z 9 bis 11‘ mit Z 10a):** Das Gesetz sagt nicht, ob ein eingeschobener Grund zwischen den genannten Enden im Bereich liegt. Das Modell rechnet in beiden Fällen dieselbe Lesart (`Nichtigkeitsgrund.imBereichLesart`, Eingabe, bei Divergenz `offen`), nicht in einem Fall nach der Reihenfolge und im anderen als offen (`erkenntnisNach288`, `inZ9Bis11`).
* **§ 288 Abs 2 Satz 1 ‚soweit‘ gegen § 290 Abs 1 Satz 2 und § 289:** ‚Soweit angefochten und durch den Nichtigkeitsgrund berührt‘ ist keine harte Grenze: § 290 Abs 1 Satz 2 lässt den Obersten Gerichtshof von Amts wegen so vorgehen, als wäre der Grund geltend gemacht, und § 289 hebt untrennbar Zusammenhängendes mit auf. Das Modell sagt deshalb bei einem nicht angefochtenen oder nicht berührten Teil nur `nichtGeregelt` (kein Ausschluss) und nimmt das Ergebnis von `pruefungVonAmtsWegen` als Eingabe (`aufzuheben`).
* **§ 292 Satz 4 ‚Das gleiche gilt‘:** Das Modell liest den Verweis auf Satz 3 (die Zustellung kann bei unbekanntem Aufenthalt unterbleiben), nicht auf Satz 2.

## Befunde

* **Entscheidungsfolge je Nichtigkeitsgrund (`erkenntnisNach288`):** Z 1 bis 5a: neue Hauptverhandlung; Z 6 und 7: Auftrag zur Verhandlung und Urteilsfällung; Z 10a: Verweisung nach dem 11. Hauptstück; alle anderen (Z 8, 9, 10, 11): Entscheidung in der Sache selbst, bei fehlenden Tatsachen Verweisung oder (RS0100239) sofortiger Freispruch.
* **Das Verschlechterungsverbot gilt je Übelskriterium (`verschlimmerungsverbot`):** Strafart, Strafmaß, bedingte Nachsicht und Beschlüsse nach § 494a; nicht für das Adhäsionserkenntnis.

**Annahmen:** Wertungen (begründet, trennbar, Tatsachen festgestellt, Feststellung zu erwarten) sind Eingaben. Die Wahl des Gerichts bei der Verweisung (dasselbe oder ein anderes Landesgericht) ist Ermessen und kein Rechenschritt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 111 Mutanten, 100 gültig, 98 getötet, 2 überlebt, 11 ungültig. Beide Überlebenden sind gleichwertig: `ortUnzustaendig` und `feststellungNach215Abs6` stehen in `beschwerdeNach281aBegruendet` nur in einer Konjunktion (symmetrisch), und `Nichtigkeitsgruende.anlaesseVerbinden` ist in den beiden Anlässen symmetrisch (Vertauschung in `pruefungVonAmtsWegen`). Definitionen ohne gültigen Mutanten: `hauptverhandlungVernichten`, `beschraenkungAufGeltendgemachte`, `inZ9Bis11`, `gleichschriftMitteilen`, `gesetzesverletzungAussprechen`.

## Nicht modelliert

Keine Stelle ausgenommen. Teile ohne Rechenschritt: Die Verfügung der ‚sonst nötigen Verbesserung des Verfahrens‘ (§ 288a), die Wahl des Gerichts bei der Verweisung (§ 288 Abs 2 Z 1, 3) und die Entscheidung in der Sache selbst sind Rechtsfolgen ohne Voraussetzung, die rechenbar wäre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 288, 288a, 289, 290, 292, 293 StPO, OGH RS0118545, RS0100239, RS0100318, RS0126141, RS0100194, RS0119278, RS0100108, RS0129172, RS0119220, RS0100700, RS0100547, RS0100444, RS0099646, RS0100287 | `erkenntnis_288_beispiele`, `bezirksgericht_beispiele`, `paragraph288a_beispiele`, `teilaufhebung_289_beispiele`, `mitaufhebung_beispiele`, `amtswegig_290_beispiele`, `verschlimmerung_beispiele`, `wahrung_292_beispiele`, `bindung_293_beispiele`

namespace AustrianLawLean.StPO.EntscheidungOgh

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund nichtigkeitNach281a anlaesseVerbinden)
open AustrianLawLean.StPO.Rechtsmittelschranken (Strafe strafeSchlechter schlechterstellung Gegenstand)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 288: Erkenntnis des Obersten Gerichtshofs -/

/-- Was der Oberste Gerichtshof über die Nichtigkeitsbeschwerde erkennt (§ 288). -/
inductive Erkenntnis288 where
  /-- Abs 1: Verwerfung der unbegründeten Nichtigkeitsbeschwerde. -/
  | verwerfung
  /-- Abs 2 Z 1: Aufhebung, neue Hauptverhandlung, Verweisung an dasselbe oder ein anderes Landesgericht. -/
  | neueHauptverhandlung
  /-- Abs 2 Z 2: Auftrag an das Schöffengericht, sich der Verhandlung und Urteilsfällung zu unterziehen. -/
  | auftragZuVerhandlungUndUrteil
  /-- Abs 2 Z 2a: Verweisung mit dem Auftrag, nach dem 11. Hauptstück vorzugehen. -/
  | verweisungNachElftemHauptstueck
  /-- Abs 2 Z 3 Satz 1: Erkenntnis in der Sache selbst auf Grund der festgestellten Tatsachen. -/
  | entscheidungInDerSache
  /-- Abs 2 Z 3 Satz 2: Verweisung zu neuer Verhandlung wegen nicht festgestellter Tatsachen. -/
  | verweisungWegenFehlenderTatsachen
  /-- Sofortiger Freispruch durch den Obersten Gerichtshof, weil die fehlenden Feststellungen nicht zu erwarten sind (RS0100239). -/
  | freispruchInDerSache
  deriving DecidableEq, Repr

/-- § 288 Abs 2 Satz 1: Ist die Nichtigkeitsbeschwerde begründet, so ist das Urteil, soweit es angefochten und durch den Nichtigkeitsgrund berührt ist, aufzuheben. Die Aufhebung folgt der Begründetheit (hinreichend: `ja` ist `besteht`, `nein` sagt nichts, `offen` bleibt `offen`) für das, was durch den Nichtigkeitsgrund berührt ist; was nicht berührt ist, wird von Abs 2 nicht erfasst (`nichtGeregelt`). Was nicht angefochten ist, wird nach § 288 nicht aufgehoben, aber § 290 Abs 1 Satz 2 lässt den Obersten Gerichtshof von Amts wegen so vorgehen, als wäre der Nichtigkeitsgrund geltend gemacht worden (Eingabe: Ergebnis von `pruefungVonAmtsWegen`): Ist das `besteht`, gilt der Teil als angefochten; ist es `offen`, bleibt es `offen`; sonst sagt § 288 nichts (`nichtGeregelt`). ‚Soweit‘ ist damit keine harte Grenze: Ein Ausschluss folgt aus dem Text nicht, und die Aussprüche, die mit der Aufhebung untrennbar zusammenhängen, hebt § 289 mit auf (`mitaufzuheben`).
    * @key p288/abs2/satz1 -/
def aufzuheben (begruendet : Wertung) (angefochten beruehrt : Bool) (vonAmtsWegenNach290 : Ausgang) : Ausgang :=
  if !beruehrt then .nichtGeregelt
  else if angefochten then vonWertungHinreichend begruendet
  else match vonAmtsWegenNach290 with
    | .besteht => vonWertungHinreichend begruendet
    | .offen => .offen
    | _ => .nichtGeregelt

/-- § 288 Abs 2 Z 3 und RS0118545, RS0100178: Die Tatsachen sind festgestellt (`ja`), wenn das Urteil sie feststellt; fehlt die Feststellung, aber betrifft sie eine prozessuale Tatsache, stellt sie der Oberste Gerichtshof auf Grund der Aktenlage selbst fest (`ja`). Eine materielle Tatsache wie die Verjährung (Strafaufhebungsgrund) ist keine prozessuale Tatsache (`nein`).
    * Rechtsprechung zu § 288. -/
def tatsachengrundlage (imUrteilFestgestellt prozessualeTatsache : Bool) : Wertung :=
  if imUrteilFestgestellt then .ja
  else if prozessualeTatsache then .ja
  else .nein

/-- § 288 Abs 1 und Abs 2 (Z 1, 2, 2a, 3) mit RS0118545 und RS0100239: Ist die Nichtigkeitsbeschwerde unbegründet, wird sie verworfen. Ist sie begründet, ordnet der Oberste Gerichtshof bei Z 1 bis 5a eine neue Hauptverhandlung an (die eingeschobenen Gründe Z 1a und 5a zwischen den genannten Enden folgen der gemeinsamen Lesart `Nichtigkeitsgrund.imBereichLesart`, Eingabe; Z 5a ist selbst ein Ende); bei Z 6 und 7 trägt er dem Schöffengericht die Verhandlung und Urteilsfällung auf; bei Z 10a verweist er mit dem Auftrag, nach dem 11. Hauptstück vorzugehen; in allen anderen Fällen (Z 8, 9, 10, 11) erkennt er in der Sache selbst, sofern die Tatsachen festgestellt sind. Fehlen sie, verweist er die Sache zu neuer Verhandlung, es sei denn, solche Feststellungen sind nach der Aktenlage keinesfalls mehr zu erwarten: dann fällt er selbst den Freispruch. Ist die Begründetheit, die Tatsachengrundlage oder die Erwartung offen, bleibt das Erkenntnis offen (`none`).
    * @key p288/abs1, p288/abs2/z1, p288/abs2/z2, p288/abs2/z2a, p288/abs2/z3/satz1, p288/abs2/z3/satz2 -/
def erkenntnisNach288 (begruendet : Wertung) (g : Nichtigkeitsgrund) (eingeschobeneGruendeGehoeren : Wertung)
    (tatsachenFestgestellt neueFeststellungenZuErwarten : Wertung) : Option Erkenntnis288 :=
  match begruendet with
  | .nein => some .verwerfung
  | .offen => none
  | .ja =>
    match g.imBereichLesart .z1 .z5a eingeschobeneGruendeGehoeren with
    | .ja => some .neueHauptverhandlung
    | .offen => none
    | .nein =>
      if g = .z6 ∨ g = .z7 then some .auftragZuVerhandlungUndUrteil
      else if g = .z10a then some .verweisungNachElftemHauptstueck
      else
        match tatsachenFestgestellt with
        | .ja => some .entscheidungInDerSache
        | .offen => none
        | .nein =>
          match neueFeststellungenZuErwarten with
          | .nein => some .freispruchInDerSache
          | .ja => some .verweisungWegenFehlenderTatsachen
          | .offen => none

/-- § 288 Abs 2 Z 2 Halbsatz 2: Die Verhandlung und Urteilsfällung hat sich im Fall der Z 7 auf die unerledigt gebliebenen Anklagepunkte zu beschränken (`besteht` für einen unerledigten Anklagepunkt bei Z 7; ein erledigter Punkt ist `ausgeschlossen`); bei Z 6 sagt der Halbsatz nichts (`nichtGeregelt`).
    * @key p288/abs2/z2 -/
def verhandlungsumfangZ2 (g : Nichtigkeitsgrund) (anklagepunktUnerledigt : Bool) : Ausgang :=
  if g = .z7 then (if anklagepunktUnerledigt then .besteht else .ausgeschlossen) else .nichtGeregelt

/-- § 288 Abs 2 Z 3 Satz 1: Der Entscheidung sind die Tatsachen zugrunde zu legen, die das Schöffengericht ohne Überschreitung der Anklage (§ 281 Abs 1 Z 8) festgestellt hat (`besteht`); überschreiten sie die Anklage, sind sie nicht zugrunde zu legen (`ausgeschlossen`); sind sie nicht festgestellt, sagt der Satz nichts (`nichtGeregelt`).
    * @key p288/abs2/z3/satz1 -/
def tatsacheZugrundeZulegen (festgestellt anklageUeberschritten : Bool) : Ausgang :=
  if !festgestellt then .nichtGeregelt
  else if anklageUeberschritten then .ausgeschlossen
  else .besteht

/-- § 288 Abs 2 Z 2a und Z 3 Satz 2 mit RS0100318: Bei der Verweisung nach dem 11. Hauptstück (Z 2a: erforderlichenfalls) und bei der Verweisung wegen fehlender Tatsachen (Z 3 Satz 2: geeignetenfalls) kann auch an das zuständige Bezirksgericht verwiesen werden (`besteht`), wenn dieses zuständig ist; sonst sagt das Gesetz nichts (`nichtGeregelt`). Bei Z 1 und bei Z 2 nennt das Gesetz nur das Landesgericht (`nichtGeregelt`).
    * @key p288/abs2/z2a, p288/abs2/z3/satz2 -/
def verweisungAnBezirksgericht (e : Erkenntnis288) (bezirksgerichtZustaendig : Bool) : Ausgang :=
  match e with
  | .verweisungNachElftemHauptstueck | .verweisungWegenFehlenderTatsachen =>
      if bezirksgerichtZustaendig then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Beispiele zu § 288: Verwerfung bei unbegründeter Beschwerde; neue Hauptverhandlung bei Z 1 bis 5a (auch Z 1a); Auftrag bei Z 6 und 7; Verweisung bei Z 10a; Entscheidung in der Sache bei Z 9 mit festgestellten Tatsachen; Verweisung oder Freispruch bei fehlenden Tatsachen; Aufhebung nur soweit berührt, bei nicht angefochtenem Teil über die amtswegige Prüfung (Brücke im Satz zu § 290); prozessuale Tatsache festgestellt; Bezirksgericht. -/
theorem erkenntnis_288_beispiele :
    erkenntnisNach288 .nein .z9b .ja .ja .ja = some .verwerfung ∧
    erkenntnisNach288 .offen .z9b .ja .ja .ja = none ∧
    erkenntnisNach288 .ja .z1 .nein .ja .ja = some .neueHauptverhandlung ∧
    erkenntnisNach288 .ja .z1a .ja .ja .ja = some .neueHauptverhandlung ∧
    erkenntnisNach288 .ja .z1a .offen .ja .ja = none ∧
    erkenntnisNach288 .ja .z1a .nein .ja .ja = some .entscheidungInDerSache ∧
    erkenntnisNach288 .ja .z5a .nein .ja .ja = some .neueHauptverhandlung ∧
    erkenntnisNach288 .ja .z6 .ja .ja .ja = some .auftragZuVerhandlungUndUrteil ∧
    erkenntnisNach288 .ja .z7 .ja .ja .ja = some .auftragZuVerhandlungUndUrteil ∧
    erkenntnisNach288 .ja .z10a .ja .ja .ja = some .verweisungNachElftemHauptstueck ∧
    erkenntnisNach288 .ja .z9b .ja .ja .ja = some .entscheidungInDerSache ∧
    erkenntnisNach288 .ja .z11 .ja .ja .ja = some .entscheidungInDerSache ∧
    erkenntnisNach288 .ja .z8 .ja .ja .ja = some .entscheidungInDerSache ∧
    erkenntnisNach288 .ja .z10 .ja .nein .ja = some .verweisungWegenFehlenderTatsachen ∧
    erkenntnisNach288 .ja .z10 .ja .nein .nein = some .freispruchInDerSache ∧
    erkenntnisNach288 .ja .z10 .ja .nein .offen = none ∧
    erkenntnisNach288 .ja .z10 .ja .offen .ja = none ∧
    aufzuheben .ja true true .nichtGeregelt = .besteht ∧ aufzuheben .ja false true .nichtGeregelt = .nichtGeregelt ∧
    aufzuheben .ja true false .nichtGeregelt = .nichtGeregelt ∧ aufzuheben .ja false true .besteht = .besteht ∧
    aufzuheben .ja false true .offen = .offen ∧ aufzuheben .ja false true .ausgeschlossen = .nichtGeregelt ∧
    aufzuheben .nein true true .nichtGeregelt = .nichtGeregelt ∧ aufzuheben .offen true true .nichtGeregelt = .offen ∧
    aufzuheben .nein false true .besteht = .nichtGeregelt ∧
    tatsachengrundlage true false = .ja ∧ tatsachengrundlage false true = .ja ∧ tatsachengrundlage false false = .nein ∧
    verhandlungsumfangZ2 .z7 true = .besteht ∧ verhandlungsumfangZ2 .z7 false = .ausgeschlossen ∧ verhandlungsumfangZ2 .z6 true = .nichtGeregelt ∧
    tatsacheZugrundeZulegen true false = .besteht ∧ tatsacheZugrundeZulegen true true = .ausgeschlossen ∧ tatsacheZugrundeZulegen false false = .nichtGeregelt := by
  decide

/-- Beispiele zur Verweisung an das Bezirksgericht (RS0100318). -/
theorem bezirksgericht_beispiele :
    verweisungAnBezirksgericht .verweisungWegenFehlenderTatsachen true = .besteht ∧
    verweisungAnBezirksgericht .verweisungNachElftemHauptstueck true = .besteht ∧
    verweisungAnBezirksgericht .verweisungWegenFehlenderTatsachen false = .nichtGeregelt ∧
    verweisungAnBezirksgericht .neueHauptverhandlung true = .nichtGeregelt ∧
    verweisungAnBezirksgericht .auftragZuVerhandlungUndUrteil true = .nichtGeregelt := by
  decide

/-! ## § 288a: Nichtigkeitsbeschwerde nach § 281a -/

/-- Brücke zu `Nichtigkeitsgruende.nichtigkeitNach281a` (RS0126141, RS0125453 und die Lesart zu RS0099868): Die Nichtigkeitsbeschwerde nach § 281a ist begründet (`ja`), wenn der Grund besteht; fehlt eine Voraussetzung oder ist er ausgeschlossen, ist sie nicht begründet (`nein`); ist die Lesart zum Einspruch offen und trägt der Wortlaut, bleibt es `offen`.
    * Rechtsprechung zu § 288a. -/
def beschwerdeNach281aBegruendet (einspruchErhoben : Bool) (einspruchNachFrueheremRechtssatzNotwendig : Wertung) (ortUnzustaendig feststellungNach215Abs6 : Bool) : Wertung :=
  match nichtigkeitNach281a einspruchErhoben einspruchNachFrueheremRechtssatzNotwendig ortUnzustaendig feststellungNach215Abs6 with
  | .besteht => .ja
  | .offen => .offen
  | _ => .nein

/-- § 288a: Findet der Oberste Gerichtshof die Nichtigkeitsbeschwerde nach § 281a gegründet, so vernichtet er die Hauptverhandlung, verweist die Sache zur nochmaligen Verhandlung vor das zuständige Landesgericht und verfügt die sonst nötige Verbesserung des Verfahrens (hinreichende Bedingung: `ja` ist `besteht`, `nein` sagt nichts).
    * @key p288a/t1 -/
def hauptverhandlungVernichten (begruendet : Wertung) : Ausgang := vonWertungHinreichend begruendet

/-- Beispiele zu § 288a: Ohne Einspruch ist die Beschwerde nach der Lesart zum früheren Rechtssatz nicht begründet, nach dem Wortlaut allein schon; mit Einspruch, Unzuständigkeit und Feststellung nach § 215 Abs 6 besteht die Vernichtung. -/
theorem paragraph288a_beispiele :
    hauptverhandlungVernichten (beschwerdeNach281aBegruendet true .ja true true) = .besteht ∧
    hauptverhandlungVernichten (beschwerdeNach281aBegruendet false .ja true true) = .nichtGeregelt ∧
    hauptverhandlungVernichten (beschwerdeNach281aBegruendet false .nein true true) = .besteht ∧
    hauptverhandlungVernichten (beschwerdeNach281aBegruendet false .offen true true) = .offen ∧
    hauptverhandlungVernichten (beschwerdeNach281aBegruendet true .nein false true) = .nichtGeregelt ∧
    hauptverhandlungVernichten .offen = .offen := by
  decide

/-! ## § 289: Teilweise Aufhebung -/

/-- § 289 Satz 1: War die Nichtigkeitsbeschwerde nur gegen einzelne im Urteil enthaltene Verfügungen gerichtet und findet der Oberste Gerichtshof, dass diese vom Inhalt des ganzen Urteils trennbar sind, steht ihm frei, das Urteil nur teilweise aufzuheben (Befugnis; hinreichende Bedingung, sonst `nichtGeregelt`).
    * @key p289/t1/satz1 -/
def teilaufhebung (nurEinzelneVerfuegungenAngefochten : Bool) (trennbar : Wertung) : Ausgang :=
  if nurEinzelneVerfuegungenAngefochten then vonWertungHinreichend trennbar else .nichtGeregelt

/-- § 289 Satz 2: Eben dies ist der Fall, wenn dem Urteil mehrere strafbare Handlungen zugrunde liegen, die Nichtigkeitsbeschwerde sich nur auf einzelne beschränkt und die erforderliche teilweise Wiederholung des Verfahrens oder ohne diese ein neuer Ausspruch hinsichtlich dieser einzelnen Handlung ausführbar erscheint (Befugnis zur Teilaufhebung; sonst `nichtGeregelt`).
    * @key p289/t1/satz2 -/
def teilaufhebungBeiMehrerenHandlungen (mehrereStrafbareHandlungen beschraenktAufEinzelne : Bool) (neuerAusspruchAusfuehrbar : Wertung) : Ausgang :=
  if mehrereStrafbareHandlungen && beschraenktAufEinzelne then vonWertungHinreichend neuerAusspruchAusfuehrbar else .nichtGeregelt

/-- Was bei einer Aufhebung geschehen ist (Eingaben für `mitaufzuheben`). -/
structure Aufhebung where
  /-- Der Schuldspruch ist aufgehoben. -/
  schuldspruch : Bool
  /-- Der Strafanspruch ist aufgehoben. -/
  strafanspruch : Bool
  /-- Die Anstaltsunterbringung ist aufgehoben. -/
  anstaltsunterbringung : Bool
  /-- Der gesamte Schuldspruch wegen Verbrechens nach § 28 Abs 2 SMG ist aufgehoben. -/
  schuldspruchVerbrechenSMG : Bool
  deriving DecidableEq, Repr

/-- Aussprüche, die mit einer Aufhebung zusammenhängen (§ 289, faktischer Zusammenhang). -/
inductive Mitaufhebung where
  /-- Ein auf den Schuldspruch gegründeter Widerrufsbeschluss (RS0100194). -/
  | widerrufsbeschluss
  /-- Der mit dem Strafanspruch untrennbar verbundene Ausspruch über die Vorhaftanrechnung (RS0091644). -/
  | vorhaftanrechnung
  /-- Der übrige Strafausspruch bei Aufhebung der Anstaltsunterbringung (RS0100108). -/
  | uebrigerStrafausspruch
  /-- Ein mitverurteiltes Vergehen nach § 27 SMG bei Aufhebung des Schuldspruchs wegen Verbrechens nach § 28 Abs 2 SMG (RS0119278). -/
  | vergehenNachParagraph27SMG
  deriving DecidableEq, Repr

/-- § 289 mit RS0100194, RS0091644, RS0100108, RS0119278: Mit der Aufhebung sind die untrennbar damit zusammenhängenden Aussprüche mitaufzuheben (`besteht`): der Widerrufsbeschluss mit dem Schuldspruch, die Vorhaftanrechnung mit dem Strafanspruch, der übrige Strafausspruch mit der Anstaltsunterbringung, das Vergehen nach § 27 SMG mit dem gesamten Schuldspruch wegen Verbrechens nach § 28 Abs 2 SMG. Ohne die zugehörige Aufhebung sagt § 289 nichts (`nichtGeregelt`).
    * @key p289/t1/satz1 -/
def mitaufzuheben (a : Aufhebung) : Mitaufhebung → Ausgang
  | .widerrufsbeschluss => if a.schuldspruch then .besteht else .nichtGeregelt
  | .vorhaftanrechnung => if a.strafanspruch then .besteht else .nichtGeregelt
  | .uebrigerStrafausspruch => if a.anstaltsunterbringung then .besteht else .nichtGeregelt
  | .vergehenNachParagraph27SMG => if a.schuldspruchVerbrechenSMG then .besteht else .nichtGeregelt

/-- Beispiele zu § 289: Teilaufhebung bei Trennbarkeit; Teilaufhebung bei mehreren Handlungen; mitaufzuhebende Aussprüche. -/
theorem teilaufhebung_289_beispiele :
    teilaufhebung true .ja = .besteht ∧ teilaufhebung true .nein = .nichtGeregelt ∧ teilaufhebung false .ja = .nichtGeregelt ∧
    teilaufhebung true .offen = .offen ∧
    teilaufhebungBeiMehrerenHandlungen true true .ja = .besteht ∧ teilaufhebungBeiMehrerenHandlungen true false .ja = .nichtGeregelt ∧
    teilaufhebungBeiMehrerenHandlungen false true .ja = .nichtGeregelt ∧ teilaufhebungBeiMehrerenHandlungen true true .nein = .nichtGeregelt := by
  decide

/-- Beispiele zu den mitaufzuhebenden Aussprüchen (RS0100194, RS0091644, RS0100108, RS0119278). -/
theorem mitaufhebung_beispiele :
    mitaufzuheben ⟨true, false, false, false⟩ .widerrufsbeschluss = .besteht ∧
    mitaufzuheben ⟨false, true, false, false⟩ .widerrufsbeschluss = .nichtGeregelt ∧
    mitaufzuheben ⟨false, true, false, false⟩ .vorhaftanrechnung = .besteht ∧
    mitaufzuheben ⟨false, false, true, false⟩ .uebrigerStrafausspruch = .besteht ∧
    mitaufzuheben ⟨false, false, false, true⟩ .vergehenNachParagraph27SMG = .besteht ∧
    mitaufzuheben ⟨true, true, true, false⟩ .vergehenNachParagraph27SMG = .nichtGeregelt := by
  decide

/-! ## § 290: Bindung an die geltend gemachten Gründe, Verschlechterungsverbot -/

/-- § 290 Abs 1 Satz 1: Der Oberste Gerichtshof hat sich auf die vom Beschwerdeführer ausdrücklich oder doch durch deutliche Hinweisung geltend gemachten Nichtigkeitsgründe zu beschränken. Ein nicht geltend gemachter Grund ist nicht zu prüfen (`ausgeschlossen`, vorbehaltlich Satz 2); ein geltend gemachter entscheidet für sich nichts (`nichtGeregelt`).
    * @key p290/abs1/satz1 -/
def beschraenkungAufGeltendgemachte (ausdruecklichOderDeutlichGeltendGemacht : Wertung) : Ausgang :=
  vonWertungNotwendig ausdruecklichOderDeutlichGeltendGemacht

/-- Die Gründe der Z 9 bis 11 des § 281 Abs 1: Z 9 (a bis c), Z 10 und Z 11 sind es (`ja`), die übrigen nicht (`nein`); ob Z 10a dazu zählt, sagt das Gesetz nicht: die gemeinsame Lesart für eingeschobene Gründe (`Nichtigkeitsgrund.imBereichLesart`, Eingabe) entscheidet, bei Divergenz bleibt es `offen`.
    * Rechtsprechung zu § 290. -/
def inZ9Bis11 (g : Nichtigkeitsgrund) (eingeschobeneGruendeGehoeren : Wertung) : Wertung :=
  g.imBereichLesart .z9a .z11 eingeschobeneGruendeGehoeren

/-- RS0129172: „Dieselben Gründe“ im Sinn des § 290 Abs 1 zweiter Satz zweiter Fall sind bei einem Begründungsmangel nach § 281 Abs 1 Z 5 dann gegeben (`ja`), wenn konkret der dieselbe Tat betreffende Ausspruch über entscheidende Tatsachen beim Begünstigten in gleicher Weise mangelhaft ist wie beim Nichtigkeitswerber; sonst bleibt die Frage `offen` (der Rechtssatz sagt nur „dann, wenn“).
    * Rechtsprechung zu § 290. -/
def dieselbenGruendeBeiBegruendungsmangel (dieselbeTat ausspruchGleichMangelhaft : Bool) : Wertung :=
  if dieselbeTat && ausspruchGleichMangelhaft then .ja else .offen

/-- § 290 Abs 1 Satz 2 mit RS0119220: Überzeugt sich der Oberste Gerichtshof aus Anlass einer von wem immer ergriffenen Nichtigkeitsbeschwerde, dass zum Nachteil des Angeklagten das Strafgesetz unrichtig angewendet wurde (§ 281 Abs 1 Z 9 bis 11) oder dass dieselben Gründe, auf denen seine Verfügung zugunsten eines Angeklagten beruht, auch einem Mitangeklagten zustatten kommen, der die Nichtigkeitsbeschwerde nicht ergriffen hat, hat er von Amts wegen so vorzugehen, als wäre der Nichtigkeitsgrund geltend gemacht worden (`besteht`). Beide Anlässe sind hinreichend (`nein` entscheidet nichts) und verbinden sich über `Nichtigkeitsgruende.anlaesseVerbinden`. Ob Z 10a zu ‚Z 9 bis 11‘ zählt, entscheidet die Lesart (Eingabe). Ist der Grund geltend gemacht, gibt es nichts nachzuholen (`nichtGeregelt`). Macht der Angeklagte die Z 11 nicht geltend und wurde zu seinem Vorteil auch die Berufung ergriffen, bedarf sie keiner amtswegigen Wahrnehmung (RS0119220): Das sperrt nur den Anlass zum Nachteil des Angeklagten, nicht den Anlass des Mitangeklagten (`ausgeschlossen` nur, wenn der Mitangeklagte keinen Anlass gibt).
    * @key p290/abs1/satz2 -/
def pruefungVonAmtsWegen (g : Nichtigkeitsgrund) (eingeschobeneGruendeGehoeren : Wertung) (geltendGemacht berufungZumVorteilErgriffen : Bool)
    (zumNachteilUnrichtigAngewendet gleicheGruendeMitangeklagter : Wertung) (mitangeklagterHatBeschwerdeErgriffen : Bool) : Ausgang :=
  if geltendGemacht then .nichtGeregelt
  else
    let nachteil : Ausgang :=
      if g = .z11 && berufungZumVorteilErgriffen then .ausgeschlossen
      else
        match inZ9Bis11 g eingeschobeneGruendeGehoeren with
        | .ja => vonWertungHinreichend zumNachteilUnrichtigAngewendet
        | .offen => .offen
        | .nein => .nichtGeregelt
    let mitangeklagter : Ausgang :=
      if mitangeklagterHatBeschwerdeErgriffen then .nichtGeregelt else vonWertungHinreichend gleicheGruendeMitangeklagter
    match anlaesseVerbinden nachteil mitangeklagter with
    | .nichtGeregelt => if nachteil = .ausgeschlossen then .ausgeschlossen else .nichtGeregelt
    | r => r

/-- § 290 Abs 1 Satz 3: Ist der im § 281 Abs 1 Z 11 angeführte Nichtigkeitsgrund geltend gemacht worden, so ist so vorzugehen, als wäre auch die Berufung ergriffen worden (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p290/abs1/satz3 -/
def berufungMitZuBehandeln (g : Nichtigkeitsgrund) (geltendGemacht : Bool) : Ausgang :=
  if g = .z11 && geltendGemacht then .besteht else .nichtGeregelt

/-- Die Übelskriterien einer Sanktion, auf die sich das Verschlimmerungsverbot jeweils gesondert erstreckt (RS0100700), und was ihm sonst unterliegt oder nicht. -/
inductive Uebelskriterium where
  /-- Die Strafart. -/
  | strafart
  /-- Das Strafmaß. -/
  | strafmass
  /-- Die bedingte Strafnachsicht samt Probezeit (RS0100540). -/
  | bedingteNachsicht
  /-- Ein Beschluss nach § 494a (RS0100547). -/
  | beschlussNach494a
  /-- Ein privatrechtlicher Anspruch, über den im Adhäsionserkenntnis erkannt wurde oder auf den verwiesen wurde (RS0100493, RS0100510). -/
  | privatrechtlicherAnspruch
  deriving DecidableEq, Repr

/-- § 290 Abs 2 und RS0100700, RS0100547, RS0100493, RS0100510, RS0100540: Ist die Nichtigkeitsbeschwerde lediglich zugunsten des Angeklagten ergriffen worden, kann der Oberste Gerichtshof keine strengere Strafe verhängen. Das Verbot erstreckt sich punktuell auf jedes einzelne Übelskriterium in gesonderter Bewertung: Strafart, Strafmaß, bedingte Nachsicht (samt Probezeit) und Beschlüsse nach § 494a (`ausgeschlossen`, wenn verschärft). Es gilt nicht für den privatrechtlichen Anspruch (`nichtGeregelt`). Der Angeklagte kann jedoch im Interesse einer von ihm angestrebten Milderung der Strafart (Freiheitsstrafe) eine Verschärfung nur in Bezug auf die sofortige Vollstreckbarkeit (unbedingte Geldstrafe) beantragen oder in Kauf nehmen: Dann ist die Verschärfung der bedingten Nachsicht nicht ausgeschlossen (`nichtGeregelt`). Ohne Verschärfung oder bei einem auch zu Ungunsten ergriffenen Rechtsmittel sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p290/abs2 -/
def verschlimmerungsverbot (nurZugunstenErgriffen : Bool) (u : Uebelskriterium) (verschaerft zurMilderungDerStrafartBeantragt : Bool) : Ausgang :=
  if !nurZugunstenErgriffen || !verschaerft then .nichtGeregelt
  else
    match u with
    | .strafart | .strafmass | .beschlussNach494a => .ausgeschlossen
    | .bedingteNachsicht => if zurMilderungDerStrafartBeantragt then .nichtGeregelt else .ausgeschlossen
    | .privatrechtlicherAnspruch => .nichtGeregelt

/-- Brücke zu `Rechtsmittelschranken.schlechterstellung` (§ 16): Die strengere Strafe ist bei einer nur zugunsten des Angeklagten ergriffenen Nichtigkeitsbeschwerde ausgeschlossen (`ausgeschlossen`), wenn die neue Strafe die verhängte nach `strafeSchlechter` schlechter stellt; unvergleichbare Strafen bleiben `offen`.
    * @key p290/abs2 -/
def strengereStrafeNachParagraph16 (nurZugunstenErgriffen : Bool) (neu alt : Strafe) : Ausgang :=
  schlechterstellung nurZugunstenErgriffen Gegenstand.strafausspruch (strafeSchlechter neu alt)

/-- Beispiele zu § 290: Beschränkung auf Geltendgemachtes; amtswegiges Vorgehen bei Z 9 bis 11 zum Nachteil und beim Mitangeklagten; Z 11 mit Berufung; Z 10a offen; die Verschlechterung je Übelskriterium und die Ausnahme zur Milderung der Strafart; Strafenvergleich. -/
theorem amtswegig_290_beispiele :
    beschraenkungAufGeltendgemachte .ja = .nichtGeregelt ∧ beschraenkungAufGeltendgemachte .nein = .ausgeschlossen ∧
    beschraenkungAufGeltendgemachte .offen = .offen ∧
    inZ9Bis11 .z9a .nein = .ja ∧ inZ9Bis11 .z11 .nein = .ja ∧ inZ9Bis11 .z10 .nein = .ja ∧ inZ9Bis11 .z10a .ja = .ja ∧
    inZ9Bis11 .z10a .nein = .nein ∧ inZ9Bis11 .z10a .offen = .offen ∧ inZ9Bis11 .z5 .ja = .nein ∧
    dieselbenGruendeBeiBegruendungsmangel true true = .ja ∧ dieselbenGruendeBeiBegruendungsmangel true false = .offen ∧
    dieselbenGruendeBeiBegruendungsmangel false true = .offen ∧
    pruefungVonAmtsWegen .z10 .nein false false .ja .nein false = .besteht ∧
    pruefungVonAmtsWegen .z10 .nein false false .nein .nein false = .nichtGeregelt ∧
    pruefungVonAmtsWegen .z5 .nein false false .ja .nein false = .nichtGeregelt ∧
    pruefungVonAmtsWegen .z5 .nein false false .nein .ja false = .besteht ∧
    pruefungVonAmtsWegen .z5 .nein false false .nein .ja true = .nichtGeregelt ∧
    pruefungVonAmtsWegen .z10 .nein true false .ja .ja false = .nichtGeregelt ∧
    pruefungVonAmtsWegen .z11 .nein false true .ja .nein false = .ausgeschlossen ∧
    pruefungVonAmtsWegen .z11 .nein false true .ja .ja false = .besteht ∧
    pruefungVonAmtsWegen .z11 .nein false true .ja .ja true = .ausgeschlossen ∧
    pruefungVonAmtsWegen .z11 .nein false false .ja .nein false = .besteht ∧
    pruefungVonAmtsWegen .z10a .ja false false .ja .nein false = .besteht ∧
    pruefungVonAmtsWegen .z10a .nein false false .ja .nein false = .nichtGeregelt ∧
    pruefungVonAmtsWegen .z10a .offen false false .ja .nein false = .offen ∧
    pruefungVonAmtsWegen .z10a .nein false false .ja .ja false = .besteht ∧
    aufzuheben .ja false true (pruefungVonAmtsWegen .z10 .nein false false .ja .nein false) = .besteht ∧
    aufzuheben .ja false true (pruefungVonAmtsWegen .z5 .nein false false .nein .nein false) = .nichtGeregelt ∧
    berufungMitZuBehandeln .z11 true = .besteht ∧ berufungMitZuBehandeln .z11 false = .nichtGeregelt ∧ berufungMitZuBehandeln .z10 true = .nichtGeregelt := by
  decide

/-- Beispiele zum Verschlechterungsverbot: Strafart, Strafmaß und Beschluss nach § 494a ausgeschlossen, bedingte Nachsicht nur ohne Antrag, kein Verbot beim Adhäsionserkenntnis und bei auch zu Ungunsten ergriffenem Rechtsmittel; Strafenvergleich über § 16. -/
theorem verschlimmerung_beispiele :
    verschlimmerungsverbot true .strafart true false = .ausgeschlossen ∧ verschlimmerungsverbot true .strafmass true false = .ausgeschlossen ∧
    verschlimmerungsverbot true .beschlussNach494a true false = .ausgeschlossen ∧
    verschlimmerungsverbot true .bedingteNachsicht true false = .ausgeschlossen ∧
    verschlimmerungsverbot true .bedingteNachsicht true true = .nichtGeregelt ∧
    verschlimmerungsverbot true .privatrechtlicherAnspruch true false = .nichtGeregelt ∧
    verschlimmerungsverbot false .strafmass true false = .nichtGeregelt ∧ verschlimmerungsverbot true .strafmass false false = .nichtGeregelt ∧
    strengereStrafeNachParagraph16 true ⟨10, 100⟩ ⟨5, 100⟩ = .ausgeschlossen ∧
    strengereStrafeNachParagraph16 true ⟨4, 50⟩ ⟨5, 100⟩ = .nichtGeregelt ∧
    strengereStrafeNachParagraph16 true ⟨10, 0⟩ ⟨5, 100⟩ = .offen ∧
    strengereStrafeNachParagraph16 false ⟨10, 100⟩ ⟨5, 100⟩ = .nichtGeregelt := by
  decide

/-! ## § 292: Nichtigkeitsbeschwerde zur Wahrung des Gesetzes -/

/-- Wem die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes mitzuteilen ist (§ 292 Satz 2 bis 4). -/
inductive Empfaenger292 where
  /-- Der Angeklagte (Verurteilte) oder sein Verteidiger. -/
  | angeklagter
  /-- Der Privatbeteiligte. -/
  | privatbeteiligter
  /-- Ein sonst Beteiligter. -/
  | sonstBeteiligter
  deriving DecidableEq, Repr

/-- § 292 Satz 1: Das Verfahren richtet sich im Allgemeinen nach den in den §§ 286 Abs 1 bis 3 und 287 bis 291 enthaltenen Vorschriften (`besteht`); andere Vorschriften (§ 286 Abs 4, andere Paragraphen) nennt der Satz nicht (`nichtGeregelt`).
    * @key p292/t1/satz1 -/
def verfahrenNachParagraph (paragraph absatz : Nat) : Ausgang :=
  if (paragraph = 286 ∧ 1 ≤ absatz ∧ absatz ≤ 3) ∨ (287 ≤ paragraph ∧ paragraph ≤ 291) then .besteht else .nichtGeregelt

/-- § 292 Satz 2: Dem Angeklagten (Verurteilten) oder seinem Verteidiger ist eine Gleichschrift der Nichtigkeitsbeschwerde mit dem Bedeuten mitzuteilen, dass er sich binnen einer festzusetzenden angemessenen Frist hierzu äußern könne; vom Gerichtstag ist er mit der Bemerkung in Kenntnis zu setzen, dass es ihm freistehe zu erscheinen (`besteht` für ihn; für andere sagt Satz 2 nichts: `nichtGeregelt`).
    * @key p292/t1/satz2 -/
def gleichschriftMitteilen (e : Empfaenger292) : Ausgang :=
  match e with
  | .angeklagter => .besteht
  | _ => .nichtGeregelt

/-- § 292 Satz 3 und 4: Ist der Aufenthaltsort des Angeklagten nicht bekannt und ohne besonderen Verfahrensaufwand nicht feststellbar, kann die Zustellung unterbleiben (`besteht` die Befugnis); das Gleiche gilt für den Privatbeteiligten, sofern der Ausspruch über die privatrechtlichen Ansprüche betroffen ist, und für die sonst Beteiligten, sofern ihre Rechte betroffen sind. Sonst sagt das Gesetz nichts (`nichtGeregelt`).
    * @key p292/t1/satz3, p292/t1/satz4 -/
def zustellungKannUnterbleiben (e : Empfaenger292) (aufenthaltUnbekanntUndNichtOhneBesondererAufwandFeststellbar betroffen : Bool) : Ausgang :=
  if !aufenthaltUnbekanntUndNichtOhneBesondererAufwandFeststellbar then .nichtGeregelt
  else
    match e with
    | .angeklagter => .besteht
    | .privatbeteiligter | .sonstBeteiligter => if betroffen then .besteht else .nichtGeregelt

/-- § 292 Satz 5: Findet der Oberste Gerichtshof die zur Wahrung des Gesetzes erhobene Beschwerde gegründet, hat er zu erkennen, dass das Gesetz verletzt wurde (hinreichende Bedingung: `ja` ist `besteht`, `nein` sagt nichts).
    * @key p292/t1/satz5 -/
def gesetzesverletzungAussprechen (beschwerdeGegruendet : Wertung) : Ausgang := vonWertungHinreichend beschwerdeGegruendet

/-- § 292 Satz 6 und 7: Der Ausspruch der Gesetzesverletzung ist in der Regel ohne Wirkung auf den Angeklagten (`ausgeschlossen`). Ist der Angeklagte jedoch durch ein solches nichtiges Urteil zu einer Strafe verurteilt worden, steht es dem Obersten Gerichtshof frei, nach seinem Ermessen den Angeklagten freizusprechen, einen milderen Strafsatz anzuwenden oder nach Umständen eine Erneuerung des Verfahrens anzuordnen (`nichtGeregelt`: die Wirkung ist dann Ermessen). Die Wahl unter den drei Folgen ist kein Rechenschritt.
    * @key p292/t1/satz6, p292/t1/satz7 -/
def wirkungAufAngeklagten (gesetzesverletzungFestgestellt verurteiltZuStrafe : Bool) : Ausgang :=
  if !gesetzesverletzungFestgestellt then .nichtGeregelt
  else if verurteiltZuStrafe then .nichtGeregelt else .ausgeschlossen

/-- RS0100444: Die förmliche Aufhebung der auf dem kassierten Urteilsausspruch beruhenden Anordnungen, Beschlüsse und Verfügungen erübrigt sich (`ausgeschlossen` als Erfordernis), soweit sie auf dem kassierten Ausspruch beruhen; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 292. -/
def foermlicheAufhebungNoetig (beruhtAufKassiertemAusspruch : Bool) : Ausgang :=
  if beruhtAufKassiertemAusspruch then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 292: anzuwendende Vorschriften; Mitteilung; Unterbleiben der Zustellung; Ausspruch; Wirkung auf den Angeklagten. -/
theorem wahrung_292_beispiele :
    verfahrenNachParagraph 286 0 = .nichtGeregelt ∧ verfahrenNachParagraph 286 1 = .besteht ∧ verfahrenNachParagraph 286 3 = .besteht ∧ verfahrenNachParagraph 286 4 = .nichtGeregelt ∧
    verfahrenNachParagraph 287 1 = .besteht ∧ verfahrenNachParagraph 291 1 = .besteht ∧ verfahrenNachParagraph 292 1 = .nichtGeregelt ∧
    verfahrenNachParagraph 285 1 = .nichtGeregelt ∧
    gleichschriftMitteilen .angeklagter = .besteht ∧ gleichschriftMitteilen .privatbeteiligter = .nichtGeregelt ∧
    zustellungKannUnterbleiben .angeklagter true false = .besteht ∧ zustellungKannUnterbleiben .angeklagter false true = .nichtGeregelt ∧
    zustellungKannUnterbleiben .privatbeteiligter true true = .besteht ∧ zustellungKannUnterbleiben .privatbeteiligter true false = .nichtGeregelt ∧
    zustellungKannUnterbleiben .sonstBeteiligter true true = .besteht ∧ zustellungKannUnterbleiben .sonstBeteiligter true false = .nichtGeregelt ∧
    gesetzesverletzungAussprechen .ja = .besteht ∧ gesetzesverletzungAussprechen .nein = .nichtGeregelt ∧
    gesetzesverletzungAussprechen .offen = .offen ∧
    wirkungAufAngeklagten true false = .ausgeschlossen ∧ wirkungAufAngeklagten true true = .nichtGeregelt ∧
    wirkungAufAngeklagten false true = .nichtGeregelt ∧
    foermlicheAufhebungNoetig true = .ausgeschlossen ∧ foermlicheAufhebungNoetig false = .nichtGeregelt := by
  decide

/-! ## § 293: Bindung nach der Verweisung -/

/-- § 293 Abs 1: Das Gericht, an das die Sache nach den §§ 288 und 292 zu neuer Verhandlung verwiesen wird, hat dabei die ursprüngliche Anklage zugrunde zu legen (`besteht`), sofern nicht der Oberste Gerichtshof eine Abweichung angeordnet hat (dann `ausgeschlossen`). Ohne Verweisung nach §§ 288 und 292 sagt die Norm nichts (`nichtGeregelt`).
    * @key p293/abs1 -/
def anklageZugrundeZulegen (verwiesenNach288Oder292 abweichungAngeordnet : Bool) : Ausgang :=
  if !verwiesenNach288Oder292 then .nichtGeregelt
  else if abweichungAngeordnet then .ausgeschlossen
  else .besteht

/-- RS0099646: Die Nichterledigung der Anklage kommt, wenn das Urteil von der Staatsanwaltschaft nicht angefochten wurde, in ihrem Ergebnis einem Freispruch gleich (`besteht`); § 293 Abs 1 durchbricht das Prinzip der partiellen Rechtskraft nicht (das Verfahren verbleibt im Anklagestadium). Wurde das Urteil von der Staatsanwaltschaft angefochten, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 293. -/
def nichterledigungWieFreispruch (urteilVonStaatsanwaltschaftAngefochten : Bool) : Ausgang :=
  if urteilVonStaatsanwaltschaftAngefochten then .nichtGeregelt else .besteht

/-- Woran sich ein Gericht nach der Verweisung binden kann (§ 293 Abs 2; RS0100287, RS0133990). -/
inductive Bindungsgegenstand where
  /-- Die Rechtsansicht, von der der Oberste Gerichtshof ausgegangen ist. -/
  | rechtsansicht
  /-- Die Würdigung der weiteren Verfahrensergebnisse (freie Beweiswürdigung). -/
  | wuerdigungWeitererVerfahrensergebnisse
  /-- Die Sachverhaltsgrundlage eines aufgehobenen Schuldspruchteils (volle Kognition der Tatrichter). -/
  | sachverhaltsgrundlageAufgehobenerSchuldspruchteil
  deriving DecidableEq, Repr

/-- § 293 Abs 2 mit RS0100287 und RS0133990: Das Gericht ist an die Rechtsansicht gebunden, von der der Oberste Gerichtshof bei seiner Entscheidung ausgegangen ist (`besteht`, die Stetigkeit des Sachverhalts vorausgesetzt; bei geändertem Sachverhalt `nichtGeregelt`). Eine Bindung an die Würdigung der Verfahrensergebnisse besteht nicht (`ausgeschlossen`), ebenso nicht an die Sachverhaltsgrundlage eines aufgehobenen Schuldspruchteils (`ausgeschlossen`: volle Kognition). Ohne Verweisung nach §§ 288 und 292 sagt die Norm nichts (`nichtGeregelt`).
    * @key p293/abs2 -/
def bindungAn293Abs2 (verwiesenNach288Oder292 sachverhaltStetig : Bool) (g : Bindungsgegenstand) : Ausgang :=
  if !verwiesenNach288Oder292 then .nichtGeregelt
  else
    match g with
    | .rechtsansicht => if sachverhaltStetig then .besteht else .nichtGeregelt
    | .wuerdigungWeitererVerfahrensergebnisse | .sachverhaltsgrundlageAufgehobenerSchuldspruchteil => .ausgeschlossen

/-- § 293 Abs 3: Die Bestimmung des § 290 Abs 2 ist auch für das auf Grund der neuen Hauptverhandlung ergehende Urteil maßgebend (Brücke zu `strengereStrafeNachParagraph16`): War die erste Nichtigkeitsbeschwerde nur zugunsten des Angeklagten ergriffen, darf das neue Urteil keine strengere Strafe aussprechen (`ausgeschlossen`). Ohne Verweisung sagt die Norm nichts (`nichtGeregelt`).
    * @key p293/abs3 -/
def strengereStrafeImNeuenUrteil (verwiesenNach288Oder292 ersteBeschwerdeNurZugunsten : Bool) (neu alt : Strafe) : Ausgang :=
  if verwiesenNach288Oder292 then strengereStrafeNachParagraph16 ersteBeschwerdeNurZugunsten neu alt else .nichtGeregelt

/-- § 293 Abs 4: Gegen das neue Urteil kann die Nichtigkeitsbeschwerde aus allen im § 281 erwähnten Gründen ergriffen werden (`besteht`), soweit diese nicht bereits durch eine in derselben Sache ergangene Entscheidung des Obersten Gerichtshofs beseitigt sind (dann `ausgeschlossen`). Ist das Urteil nicht auf Grund einer Verweisung nach §§ 288 und 292 ergangen, sagt die Norm nichts (`nichtGeregelt`).
    * @key p293/abs4 -/
def beschwerdeGegenNeuesUrteil (verwiesenNach288Oder292 grundBereitsDurchOghBeseitigt : Bool) : Ausgang :=
  if !verwiesenNach288Oder292 then .nichtGeregelt
  else if grundBereitsDurchOghBeseitigt then .ausgeschlossen
  else .besteht

/-- Beispiele zu § 293: ursprüngliche Anklage; Nichterledigung wie Freispruch; Bindung an die Rechtsansicht (nicht an die Beweiswürdigung); strengere Strafe im neuen Urteil; Nichtigkeitsbeschwerde gegen das neue Urteil. -/
theorem bindung_293_beispiele :
    anklageZugrundeZulegen true false = .besteht ∧ anklageZugrundeZulegen true true = .ausgeschlossen ∧
    anklageZugrundeZulegen false false = .nichtGeregelt ∧
    nichterledigungWieFreispruch false = .besteht ∧ nichterledigungWieFreispruch true = .nichtGeregelt ∧
    bindungAn293Abs2 true true .rechtsansicht = .besteht ∧ bindungAn293Abs2 true false .rechtsansicht = .nichtGeregelt ∧
    bindungAn293Abs2 true true .wuerdigungWeitererVerfahrensergebnisse = .ausgeschlossen ∧
    bindungAn293Abs2 true true .sachverhaltsgrundlageAufgehobenerSchuldspruchteil = .ausgeschlossen ∧
    bindungAn293Abs2 false true .rechtsansicht = .nichtGeregelt ∧
    strengereStrafeImNeuenUrteil true true ⟨10, 100⟩ ⟨5, 100⟩ = .ausgeschlossen ∧
    strengereStrafeImNeuenUrteil true false ⟨10, 100⟩ ⟨5, 100⟩ = .nichtGeregelt ∧
    strengereStrafeImNeuenUrteil false true ⟨10, 100⟩ ⟨5, 100⟩ = .nichtGeregelt ∧
    beschwerdeGegenNeuesUrteil true false = .besteht ∧ beschwerdeGegenNeuesUrteil true true = .ausgeschlossen ∧
    beschwerdeGegenNeuesUrteil false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.EntscheidungOgh
