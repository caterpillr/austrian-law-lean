import AustrianLawLean.StPO.RechtsmittelGeschworenengericht
import AustrianLawLean.StPO.FragenFestsetzung
import AustrianLawLean.StPO.VortraegeObmannWahl
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Beratung und Abstimmung der Geschworenen: Teilnahme, Belehrung, Zweifel, Wünsche (§§ 324 bis 329 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 324 (`NOR12036960`), § 325 (`NOR12036961`), § 326 (`NOR40093300`), § 327 (`NOR12036963`), § 328 (`NOR12036964`), § 329 (`NOR12036965`).

Das Modul rechnet, **wie die Geschworenen beraten und abstimmen und was der Schwurgerichtshof dabei tun darf** (§ 324: Teilnahme des Schwurgerichtshofs an der Beratung nur bei einstimmiger Ansicht aller drei Richter, nach Anhörung des Obmanns und ohne Gegenmehrheit der Geschworenen, mit Mitteilung, unterfertigter Ausfertigung samt Gründen und ohne Rechtsmittel; § 325: die Belehrung, die der Obmann zu Beginn vorliest, der Beweggrund des Ausspruchs, der Gegenstand der Beratung und der Aushang; § 326: Verbleib im Beratungszimmer, Eintritt, Verkehr mit Dritten, Ordnungsstrafe bis 1 000 Euro; § 327: Zweifel und Wünsche der Geschworenen, das Ersuchen des Obmanns, die Belehrung und ihre Protokollierung; § 328: Wiedereröffnung der Verhandlung und sinngemäße Geltung des § 310 Abs 3 und 4; § 329: Abstimmung nur ohne Anwesende, sonst Nichtigkeit). Die Nichtigkeitsfolge rechnet die Brücke zu `RechtsmittelGeschworenengericht.z4Nichtigkeit345`: Die Klammerliste der Z 4 ist abschließend und nennt von diesen Paragraphen nur § 329. Alle Wertungen und Tatsachen sind Eingaben; die Zahlen (drei Richter, acht Geschworene, mehr als die Hälfte) folgen aus der Besetzung des Schwurgerichts.

Zitate:
* **§ 324 StPO:**
  * § 324 Abs 1: „Ist der Schwurgerichtshof einstimmig der Ansicht, daß seine Anwesenheit während der Beratung der Geschworenen zur besseren Aufklärung schwieriger Tat- oder Rechtsfragen zweckmäßig sei, so beschließt er, ohne einen darauf abzielenden Antrag zuzulassen, dieser Beratung ganz oder teilweise beizuwohnen.“
  * § 324 Abs 2 Satz 1: „Vor dieser Beschlußfassung ist der Obmann der Geschworenen zu hören; dieser hat die Meinung der Geschworenen einzuholen.“
  * § 324 Abs 2 Satz 2: „Spricht sich die Mehrheit der Geschworenen gegen die Teilnahme des Schwurgerichtshofes an der Beratung aus, so kann ein Beschluß im Sinne des Abs. 1 nicht gefaßt werden.“
  * § 324 Abs 3 Satz 1: „Ein Beschluß im Sinne des Abs. 1 ist vom Vorsitzenden den Geschworenen mitzuteilen.“
  * § 324 Abs 3 Satz 2: „Eine schriftliche Ausfertigung dieses Beschlusses samt Gründen ist von den Mitgliedern des Schwurgerichtshofes zu unterfertigen und dem Hauptverhandlungsprotokoll anzuschließen.“
  * § 324 Abs 3 Satz 3: „Ein Rechtsmittel steht gegen den Beschluß nicht offen.“
* **§ 325 StPO:**
  * § 325 Abs 1 Satz 1: „Der Obmann leitet die Beratung der Geschworenen damit ein, daß er ihnen folgende Belehrung vorliest: … Das Gesetz fordert von den Geschworenen nur, daß sie alle für und wider den Angeklagten vorgebrachten Beweismittel sorgfältig und gewissenhaft prüfen und sich dann selbst fragen, welchen Eindruck in der Hauptverhandlung die wider den Angeklagten vorgeführten Beweise und die Gründe seiner Verteidigung auf sie gemacht haben.“
  * § 325 Abs 1 Satz 2: „Nach der durch diese Prüfung der Beweismittel gewonnenen Überzeugung allein haben die Geschworenen ihren Ausspruch über Schuld oder Nichtschuld des Angeklagten zu fällen.“
  * § 325 Abs 1 Satz 3: „Sie dürfen dabei ihrem Eide gemäß der Stimme der Zu- oder Abneigung, der Furcht oder Schadenfreude kein Gehör geben, haben vielmehr mit Unparteilichkeit und Festigkeit so zu entscheiden, wie sie es vor Gott und ihrem Gewissen verantworten können.“
  * § 325 Abs 1 Satz 4: „Die Beratung und Abstimmung hat sich nur auf die den Geschworenen vorgelegten Fragen zu beschränken.“
  * § 325 Abs 1 Satz 5: „Welche gesetzlichen Folgen den Angeklagten treffen, wenn er schuldig gesprochen wird, werden die Geschworenen gemeinsam mit dem Gerichtshof in einer späteren Beratung zu entscheiden haben.“
  * § 325 Abs 1 Satz 6: „Die Geschworenen haben sich bei ihrer Abstimmung ständig ihre beschworene Pflicht vor Augen zu halten, das Gesetz treu zu beobachten und ihm Geltung zu verschaffen.“
  * § 325 Abs 1 Satz 7: „Sie sind dazu berufen, Recht zu sprechen, aber nicht berechtigt, Gnade zu üben.“
  * § 325 Abs 2: „Mehrere Abdrucke dieser Belehrung sowie der Bestimmungen der §§ 326, 329, 330, 331, 332 Abs. 1 bis 3 sowie des § 340 sollen im Beratungszimmer der Geschworenen angeschlagen sein.“
* **§ 326 StPO:**
  * § 326 Satz 1: „Die Geschworenen dürfen ihr Beratungszimmer nicht verlassen, bevor sie ihren Ausspruch über die an sie gerichteten Fragen gefällt haben.“
  * § 326 Satz 2: „Niemand darf während der Beratung und Abstimmung ohne Bewilligung des Vorsitzenden in ihr Beratungszimmer eintreten; auch ist den Geschworenen jeder Verkehr mit dritten Personen untersagt.“
  * § 326 Satz 3: „Gegen Geschworene und dritte Personen, die diesem Verbot zuwiderhandeln, ist vom Schwurgerichtshof eine Ordnungsstrafe bis zu 1 000 Euro zu verhängen.“
* **§ 327 StPO:**
  * § 327 Abs 1 Satz 1: „Entstehen bei den Geschworenen im Zuge der Beratung Zweifel über den Sinn der ihnen gestellten Fragen, über das von ihnen bei der Abstimmung zu beobachtende Verfahren oder über die Fassung einer Antwort, oder äußern die Geschworenen den Wunsch nach einer Ergänzung des Beweisverfahrens zur Aufklärung erheblicher Tatsachen oder nach Änderung oder Ergänzung der an sie gerichteten Fragen, so ersucht der Obmann der Geschworenen, wenn der Schwurgerichtshof nicht an der Beratung teilnimmt, den Vorsitzenden schriftlich, sich in das Beratungszimmer zu begeben.“
  * § 327 Abs 1 Satz 2: „Der Schwurgerichtshof begibt sich hierauf mit dem Schriftführer in das Beratungszimmer.“
  * § 327 Abs 1 Satz 3: „Der Vorsitzende erteilt den Geschworenen die erforderliche Belehrung.“
  * § 327 Abs 2: „Die Belehrung ist zu Protokoll zu nehmen und das Protokoll dem Hauptverhandlungsprotokoll anzuschließen.“
  * § 327 Abs 3: „Im übrigen wird über die Beratung der Geschworenen kein Protokoll geführt.“
* **§ 328 StPO:**
  * § 328: „Äußern die Geschworenen bei der Beratung den Wunsch nach einer Ergänzung des Beweisverfahrens zur Aufklärung erheblicher Tatsachen (§ 309) oder nach Änderung oder Ergänzung der an sie gerichteten Fragen, so ist die Verhandlung wieder zu eröffnen; sofern es sich um eine Ergänzung oder Änderung der Fragen handelt, gelten die Bestimmungen des § 310 Abs. 3 und 4 sinngemäß.“
* **§ 329 StPO:**
  * § 329: „Der Abstimmung der Geschworenen darf bei sonstiger Nichtigkeit niemand beiwohnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 324: 2 Treffer, alle gelesen; § 325: 8 Treffer, alle gelesen; § 326: 0 Treffer; § 327: 8 Treffer, alle gelesen; § 328: 5 Treffer, alle gelesen; § 329: 7 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100727** (`ECLI:AT:OGH0002:1977:RS0100727`, 10Os28/77; 9Os66/84; 13Os64/86; 1986-07-17; zu § 324): »Die Teilnahme des Vorsitzenden an der Beratung der Geschwornen stellt keinen Nichtigkeitsgrund dar.« Gerechnet in `nichtigkeitWegenTeilnahmeAnDerBeratung`.
* **OGH RS0100734** (`ECLI:AT:OGH0002:1970:RS0100734`, 11Os1/70; 9Os127/69; 1970-05-26; zu § 325): »Ein Verstoß gegen die Bestimmungen des § 324 StPO und eine sachlich nicht gebotene Anwesenheit des Schwurgerichtshofes während der Beratung der Geschwornen vermag weder den Nichtigkeitsgrund des § 345 Z 1 StPO noch einen anderen Nichtigkeitsgrund zu verwirklichen.« Gerechnet in `obmannVorBeschlussGehoert` und `nichtigkeitWegenTeilnahmeAnDerBeratung`.
* **OGH RS0100887** (`ECLI:AT:OGH0002:1977:RS0100887`, 12Os16/77; 10Os1/80; 1980-02-19; zu § 325): »Die Bedeutung des Stimmenverhältnisses ist nicht Gegenstand der besonderen (§ 321 StPO), sondern der allgemeinen (§§ 325 Abs 2, 331 Abs 1) Rechtsbelehrung.« Gerechnet in `Belehrungsart` und `stimmenverhaeltnisInDerBelehrung`.
* **OGH RS0113617** (`ECLI:AT:OGH0002:2000:RS0113617`, 14Os30/00; 12Os52/03; 13Os187/08m (13Os155/09g); 2010-01-14; zu § 325): »Einen Auftrag an die Geschworenen, ein in der Hauptverhandlung ordnungsgemäß vorgekommenes Beweismittel (§ 258 Abs 1 StPO) bei ihrem Wahrspruch nicht zu verwerten, kennt die StPO nicht. Das Gesetz fordert von den Geschworenen vielmehr ausdrücklich, alle für und wider den Angeklagten vorgebrachten Beweise sorgfältig und gewissenhaft zu prüfen (§ 325 Abs 1 StPO) und nichts unerwogen zu lassen, was zum Vorteil oder zum Nachteil des Angeklagten gereichen kann (§ 305 Abs 1 StPO).« Gerechnet in `auftragZurNichtverwertung`.
* **OGH RS0127264** (`ECLI:AT:OGH0002:2011:RS0127264`, 13Os117/11x; 15Os14/23g; 12Os144/23b; 14Os98/26g; 2026-09-22; zu § 325): »Nach Ansicht des Beschwerdeführers von gestellten Eventualfragen abweichende, eine andere rechtliche Beurteilung indes nicht indizierende Sachverhaltsannahmen betreffen definitionsgemäß keine entscheidenden Tatsachen und sind daher unter dem Aspekt von Fragen- und Instruktionsrüge ohne Relevanz, stattdessen Gegenstand einer Tatsachenrüge.« Gerechnet in `Ruegeart` und `abweichendeSachverhaltsannahme`.
* **OGH RS0100736** (`ECLI:AT:OGH0002:1977:RS0100736`, 12Os52/77; 12Os97/79; 11Os151/81; 12Os102/83; 13Os148/88; 15Os72/93; 14Os23/05x; 2005-04-05; zu § 327): »Die Nichtprotokollierung einer nachträglichen Belehrung gemäß § 327 Abs 2 StPO stellt keinen Nichtigkeitsgrund dar.« Gerechnet in `nichtigkeitWegenNichtprotokollierung`.
* **OGH RS0100738** (`ECLI:AT:OGH0002:1990:RS0100738`, 12Os3/90; 12Os115/91; 1991-11-19; zu § 327): »Eine den Geschwornen erteilte ergänzende Belehrung ist nur dann (im Sinne § 327 Abs 2 StPO) zu protokollieren, wenn sie den Sinn der ihnen gestellten Fragen, das von ihnen bei der Abstimmung zu beobachtende Verfahren oder die Fassung einer Antwort betrifft (§ 327 Abs 1 StPO). Nur durch das Unterbleiben der Protokollierung einer solchen Ergänzung der Rechtsbelehrung kann unter Umständen (mittelbar) Nichtigkeit nach § 345 Abs 1 Z 8 StPO bewirkt werden (vgl EvBl 1989/106). Stellt sich hingegen die nachträgliche Belehrung als Ergänzung bloß jener Erläuterungen dar, die den Geschwornen oder deren Obmann bei der im Anschluß an die mündliche Rechtsbelehrung (§ 323 Abs 1 StPO) abzuhaltenden Besprechung nach § 323 Abs 2 StPO zu geben sind (hier: über den Umfang der vom Obmann gemäß § 331 Abs 3 StPO zu verfassenden Niederschrift betreffend die von der Mehrheit der Geschwornen im Rahmen des Moniturverfahrens angestellten Erwägungen), so kann das Unterbleiben einer - insoweit gar nicht vorgeschriebenen - Protokollierung unter keinen Umständen zum Gegenstand einer Nichtigkeitsbeschwerde gemacht werden.« Gerechnet in `protokollierungVorgeschrieben` und `nichtigkeitWegenNichtprotokollierung`.
* **OGH RS0100747** (`ECLI:AT:OGH0002:1990:RS0100747`, 16Os13/90; 1990-10-19; zu § 328): »Eine dem § 330 Abs 2 StPO widersprechende Vorgangsweise ("Umfunktionieren" einer Hauptfrage in bezug auf die Täterschaftsform durch unzulässige Streichungen) der Geschwornen hat der Schwurgerichtshof zum Anlaß zu nehmen, die Änderung bzw Ergänzung der an die Geschwornen gerichteten Fragen unter Beachtung der für diesen Fall vorgesehenen Formvorschriften des § 328 StPO in Verbindung mit § 310 Abs 3 und 4 StPO herbeizuführen.« Gerechnet in `aenderungDerFragenWegenWidersprechenderAntwort`.
* **OGH RS0100752** (`ECLI:AT:OGH0002:1990:RS0100752`, 11Os125/90; 1990-12-14; zu § 328): »Es gibt kein unter Nichtigkeitssanktion stehendes Gebot, die Geschwornen über ihre Rechte im Sinn der Bestimmung des § 328 StPO zu belehren.« Gerechnet in `nichtigkeitWegenUnterbliebenerBelehrungUeberRechte`.
* **OGH RS0100754** (`ECLI:AT:OGH0002:1990:RS0100754`, 11Os125/90; 1990-12-14; zu § 328): »Ein Wunsch der Geschwornen nach einer (aus rechtlichen Gründen) verfehlten Fragestellung ist vom Schwurgerichtshof gemäß dem § 310 Abs 3 StPO abzulehnen.« Gerechnet in `stattgabeEinesWunschesNachFragenaenderung`.
* **OGH RS0100755** (`ECLI:AT:OGH0002:1990:RS0100755`, 15Os93/90; 1990-12-03; zu § 329): »Abstimmung im Sinne § 329 StPO ist die mündliche Stimmabgabe durch die Geschwornen; die in § 331 Abs 2 und Abs 3 StPO beschriebenen, der Stimmenzählung nachfolgenden weiteren Prozeduren (Aufzeichnung des Wahrspruchs, Niederschrift über die Erwägungen der Geschwornen) hingegen gehören nicht mehr dazu.« Gerechnet in `Geschworenenvorgang` und `nichtigkeitWegenAnwesenheit`.
* **OGH RS0100757** (`ECLI:AT:OGH0002:1986:RS0100757`, 10Os163/85; 16Os51/89; 13Os81/24x; 2024-11-13; zu § 329): »Mit dem Hinweis, daß im Hauptverhandlungsprotokoll die Entlassung der Ersatzgeschwornen nach Schluß der Verhandlung nicht ausdrücklich festgehalten ist, wird eine Nichtigkeit im Sinn des § 329 StPO nicht dargetan.« Gerechnet in `anwesenheitBeiAbstimmungDargetan`.
* **OGH RS0100759** (`ECLI:AT:OGH0002:1983:RS0100759`, 12Os79/83; 1983-09-15; zu § 329): »Unter "Abstimmung" im Sinne des § 329 StPO ist nur die Abstimmung über die an die Geschwornen gestellten Fragen zu verstehen.« Gerechnet in `Geschworenenvorgang` und `nichtigkeitWegenAnwesenheit`.
* **OGH RS0100989** (`ECLI:AT:OGH0002:1986:RS0100989`, 13Os64/86; 1986-07-17; zu § 329): »Eine gegen § 320 Abs 2 StPO verstoßende bloße Anwesenheit von Ersatzgeschwornen im Beratungszimmer während der Beratung (nicht während der Abstimmung: §§ 329, 345 Abs 1 Z 4 StPO) bewirkt keine Nichtigkeit.« Gerechnet in `nichtigkeitWegenAnwesenheit`.

Gelesen und nicht übernommen:
* RS0100728 (OGH, zu § 324): Der Rechtssatz nennt nur Stichworte („Anwesenheit des Gerichtshofes bei Abstimmung der Geschwornen. Form der Beschlußfassung“) und keine Voraussetzung oder Rechtsfolge.
* RS0036917 (OGH, zu § 325): Der Rechtssatz stellt nur fest, dass die Strafprozessordnung keinen der Zivilprozessordnung (§ 191 ZPO) entsprechenden Unterbrechungsgrund wegen einer präjudiziellen strafbaren Handlung kennt; das ist die Abwesenheit einer Regel und keine Voraussetzung oder Rechtsfolge einer Bestimmung dieses Pakets.
* RS0098345 (OGH, zu § 325): Freie Beweiswürdigung der Geschworenen (auch nur in einzelnen Punkten); gerechnet in `StPO.SchwurgerichtshofBesetzung` (`beschraenkungDerBeweiswuerdigung`, `einzelneAussagepunkteGlaubhaft`), § 325 Abs 1 wird dort mitzitiert.
* RS0098508 (OGH, zu § 325): Die Rechtsbelehrung hat keine Beweisgrundsätze zu enthalten; gerechnet in `StPO.RechtsbelehrungGeschworene` (`beweisgrundsatzInDerBelehrung`).
* RS0100732 (OGH, zu § 325): Der Rechtssatz sagt, die Dauer der Beratung und Abstimmung sei für die Richtigkeit der Rechtsbelehrung ohne Bedeutung; die Dauer ist keine Eingabe einer Rechnung, und die Richtigkeit der Belehrung rechnet `StPO.RechtsbelehrungGeschworene`.
* RS0008854 (OGH, zu § 327): Der Rechtssatz lautet nur „Rechtsbelehrung und Auslegung von Strafgesetzen“ (Stichwort ohne Satzaussage).
* RS0100741 (OGH, zu § 327): Der Rechtssatz begründet die Bedeutung der Protokollierungsvorschrift (Anspruch der Parteien auf Kenntnis der ergänzenden Belehrung, aktenmäßige Grundlage für die Z 8); die Vorschrift selbst rechnet `protokollierungVorgeschrieben`, einen Rechtsfolgensatz enthält der Rechtssatz nicht.
* RS0100750 (OGH, zu § 327): Der Rechtssatz lautet nur „Irrtum und Mißverständnisse bei der Abstimmung der Geschwornen. Verbesserung des Wahrspruches“ (Stichwort); die Verbesserung rechnet das Modul zu § 332.
* RS0100797 (OGH, zu § 327): Der Rechtssatz lautet nur „Zur Frage der Voraussetzungen des Nichtigkeitsgrundes des § 345 Z 8 StPO“ (Stichwort ohne Satzaussage).
* RS0125434 (OGH, zu § 327): Der Gegenstand der Instruktionsrüge (Z 8) ist in `StPO.RechtsbelehrungGeschworene.anfechtungNurFuerGestellteFragen` gerechnet (Paket 12).
* RS0100349 (OGH, zu § 328): Der Rechtssatz zur Beweisaufnahme durch das Geschworenengericht ist in `StPO.BeginnBeweisverfahrenGeschworene.beweisaufnahmeGeboten` gerechnet (Paket 12); § 328 verweist über § 309 darauf.
* RS0100359 (OGH, zu § 328): Der Rechtssatz lautet nur „Zur Frage der Unterlassung einer Beweisaufnahme durch das Geschwornengericht“ (Stichwort ohne Satzaussage).
* RS0100761 (OGH, zu § 329): Der Rechtssatz sagt, § 327 gelte nicht im schöffengerichtlichen Verfahren; das Modul rechnet nur das Geschworenenverfahren (der Schwurgerichtshof und die Geschworenen sind Voraussetzung der Vorschriften), eine Eingabe für das Schöffengericht gibt es nicht.

## Spannungen

### Beratung mit dem Schwurgerichtshof: Verstöße gegen § 324 begründen keine Nichtigkeit (RS0100734, RS0100727)
**Art:** Ergänzung

**Wortlaut:** § 324 Abs 2 Satz 1: „Vor dieser Beschlußfassung ist der Obmann der Geschworenen zu hören; dieser hat die Meinung der Geschworenen einzuholen.“ (NOR12036960)

**Rechtsprechung:** OGH RS0100734 (`ECLI:AT:OGH0002:1970:RS0100734`), zuletzt 1970-05-26: »Ein Verstoß gegen die Bestimmungen des § 324 StPO und eine sachlich nicht gebotene Anwesenheit des Schwurgerichtshofes während der Beratung der Geschwornen vermag weder den Nichtigkeitsgrund des § 345 Z 1 StPO noch einen anderen Nichtigkeitsgrund zu verwirklichen.«

**Modell:** Der Wortlaut nennt keine Rechtsfolge für den Verstoß. Das Modell rechnet `obmannVorBeschlussGehoert` (Pflicht erfüllt oder nicht) und `nichtigkeitWegenTeilnahmeAnDerBeratung`: Hat der Schwurgerichtshof oder sein Vorsitzender an der Beratung teilgenommen, ist die Nichtigkeit ausgeschlossen. Das folgt auch aus der abschließenden Klammerliste der Z 4 (§ 324 steht nicht darin); der Rechtssatz bestätigt das Ergebnis.

### „Abstimmung“ nach § 329: nur die mündliche Stimmabgabe (RS0100755, RS0100759)
**Art:** Einschränkung

**Wortlaut:** § 329: „Der Abstimmung der Geschworenen darf bei sonstiger Nichtigkeit niemand beiwohnen.“ (NOR12036965)

**Rechtsprechung:** OGH RS0100755 (`ECLI:AT:OGH0002:1990:RS0100755`), 1990-12-03: »Abstimmung im Sinne § 329 StPO ist die mündliche Stimmabgabe durch die Geschwornen; die in § 331 Abs 2 und Abs 3 StPO beschriebenen, der Stimmenzählung nachfolgenden weiteren Prozeduren (Aufzeichnung des Wahrspruchs, Niederschrift über die Erwägungen der Geschwornen) hingegen gehören nicht mehr dazu.«

**Modell:** Der Wortlaut nennt „der Abstimmung“ ohne Eingrenzung; die Rechtsprechung beschränkt den Begriff auf die Stimmabgabe über die Fragen. Das Modell nimmt die Vorgänge als Aufzählungstyp (`Geschworenenvorgang`): `nichtigkeitWegenAnwesenheit` rechnet die Nichtigkeit nach Z 4 mit § 329 nur bei der Stimmabgabe; bei Beratung, Stimmenzählung und Niederschrift ist § 329 nicht anzuwenden, die abschließende Klammerliste der Z 4 schließt die Nichtigkeit dort aus (RS0100989 zur bloßen Anwesenheit von Ersatzgeschworenen in der Beratung).

### Protokollierung der Belehrung: nur der Sinn der Fragen, das Abstimmungsverfahren und die Fassung einer Antwort (RS0100738, RS0100736)
**Art:** Einschränkung

**Wortlaut:** § 327 Abs 2: „Die Belehrung ist zu Protokoll zu nehmen und das Protokoll dem Hauptverhandlungsprotokoll anzuschließen.“ (NOR12036963)

**Rechtsprechung:** OGH RS0100738 (`ECLI:AT:OGH0002:1990:RS0100738`), zuletzt 1991-11-19: »Eine den Geschwornen erteilte ergänzende Belehrung ist nur dann (im Sinne § 327 Abs 2 StPO) zu protokollieren, wenn sie den Sinn der ihnen gestellten Fragen, das von ihnen bei der Abstimmung zu beobachtende Verfahren oder die Fassung einer Antwort betrifft (§ 327 Abs 1 StPO).«

**Modell:** Der Wortlaut verlangt die Protokollierung „der Belehrung“; die Rechtsprechung beschränkt das auf die Belehrungen nach Abs 1. Das Modell rechnet `protokollierungVorgeschrieben` über einen Aufzählungstyp (`Beratungsvorgang`): Die drei Belehrungen nach Abs 1 sind zu protokollieren, die Erläuterungen nach § 323 Abs 2 und die übrige Beratung nicht. Ob die Nichtprotokollierung allein ein Nichtigkeitsgrund ist, sagen die beiden Rechtssätze verschieden (RS0100736 verneint ohne Einschränkung, RS0100738 lässt mittelbar die Z 8 zu); `nichtigkeitWegenNichtprotokollierung` nimmt das als Lesart-Eingabe (‚mittelbar nach Z 8 möglich‘) und liefert bei abweichender Lesart `offen`, nicht eine feste Antwort.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Einstimmig“ und „Mehrheit“ in § 324:** Das Modell nimmt die Zahlen aus der Besetzung des Schwurgerichts (`Gerichtsbesetzung`): Einstimmigkeit sind alle drei Richter, die Mehrheit der Geschworenen mehr als vier von acht; bei vier Gegenstimmen sagt der Wortlaut nichts. Mehr Stimmen als Mitglieder sind unmögliche Eingaben (nichtGeregelt).
* **Rechtsfolge des Verstoßes gegen § 326:** Der Wortlaut nennt als Folge nur die Ordnungsstrafe bis 1 000 Euro; Nichtigkeit sieht § 326 nicht vor (er steht nicht in der Klammerliste der Z 4). Das Modell rechnet nur die Ordnungsstrafe (`ordnungsstrafe`).
* **Belehrung nach § 325 Abs 1 Satz 1 bis 7:** Das Modell rechnet die Verlesung zu Beginn der Beratung (`beratungEingeleitet`) und den Inhalt der Belehrung als Pflichten der Geschworenen (`beweggrundDesAusspruchs`, `beratungDerGeschworenenAllein`); ob die Belehrung wörtlich vorgelesen wurde, ist Eingabe.

## Befunde

* **Teilnahme an der Beratung (`teilnahme_324_beispiele`):** Einstimmigkeit aller drei Richter, Gegenmehrheit der Geschworenen (fünf von acht sperren, vier nicht), Anhörung des Obmanns, Mitteilung, Ausfertigung mit drei Unterschriften samt Gründen, kein Rechtsmittel; die Teilnahme begründet keine Nichtigkeit.
* **Belehrung und Gegenstand (`belehrung_325_beispiele`):** Verlesung der Belehrung zu Beginn; zulässiger Beweggrund nur die Überzeugung aus den Beweismitteln; nur die vorgelegten Fragen sind Gegenstand der Beratung der Geschworenen allein; Aushang der genannten Stücke; die Rechtssätze zu Nichtverwertung, Stimmenverhältnis und abweichenden Sachverhaltsannahmen.
* **Beratungszimmer (`beratungszimmer_326_beispiele`):** Verlassen, Eintritt ohne Bewilligung, Verkehr mit Dritten; Ordnungsstrafe an der Obergrenze von 1 000 Euro erlaubt, darüber ausgeschlossen.
* **Zweifel und Wünsche (`zweifel_wuensche_327_328_beispiele`):** Jeder der fünf Anlässe lässt den Obmann ersuchen, wenn der Schwurgerichtshof nicht teilnimmt; Belehrung und Protokoll nur zu den drei Belehrungsgegenständen; die Wiedereröffnung bei Beweiswunsch und Fragenwunsch, die Neufassung und die Ausfertigungen nur bei Fragenänderung; die Rechtssätze zu verfehlten Wünschen und zur Belehrung über die Rechte.
* **Abstimmung (`abstimmung_329_beispiele`):** Anwesende bei der Stimmabgabe bewirken Nichtigkeit nach Z 4; bei Beratung, Stimmenzählung und Niederschrift nicht; fehlende Protokollierung der Entlassung der Ersatzgeschworenen allein genügt nicht.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Zahlen folgen aus der Besetzung des Schwurgerichts (drei Richter, acht Geschworene). Ob der Beschluss nach § 324 Abs 1 „ohne einen darauf abzielenden Antrag zuzulassen“ gefasst wurde, ist keine Eingabe; die Ausfertigung nach Abs 3 Satz 2 rechnet nur mit der Zahl der Unterschriften, den Gründen und dem Anschluss an das Protokoll.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 62 Mutanten, 59 gültig, 58 getötet, 1 überlebt, 3 ungültig. Der eine Überlebende vertauscht in `teilnahmebeschlussMoeglich` die beiden Bool-Eingaben von `obmannVorBeschlussGehoert` (die Bedingung ist ein symmetrisches ‚und‘; gleichwertig). Die früheren drei Überlebenden bei `z4Nichtigkeit345 none` gibt es nicht mehr, weil die Wrapper die Konstante nicht mehr aufrufen. Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `beratungDerGeschworenenAllein`, `beweggrundDesAusspruchs`, `aushangImBeratungszimmer`, `stimmenverhaeltnisInDerBelehrung`, `Ruegeart.grund`, `protokollierungVorgeschrieben`, `verhandlungWiederZuEroeffnen`, `stattgabeEinesWunschesNachFragenaenderung`, `aenderungDerFragenWegenWidersprechenderAntwort`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 324, 325, 326, 327, 328, 329 StPO, OGH RS0100727, RS0100734, RS0100887, RS0113617, RS0100736, RS0100738, RS0100747, RS0100752, RS0100754, RS0100755, RS0100757, RS0100759, RS0100989, RS0127264 | `teilnahme_324_beispiele`, `teilnahme_wie_z4_nicht_genannt`, `belehrung_325_beispiele`, `beratungszimmer_326_beispiele`, `zweifel_wuensche_327_328_beispiele`, `abstimmung_329_beispiele`

namespace AustrianLawLean.StPO.BeratungGeschworene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.Nichtigkeitsgruende (sperrenVerbinden geltendmachungMoeglich)
open AustrianLawLean.StPO.RechtsmittelGeschworenengericht (Nichtigkeitsgrund345 Z4Vorschrift345 z4Nichtigkeit345)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Gerichtsbesetzung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 324: Teilnahme des Schwurgerichtshofs an der Beratung -/

/-- § 324 Abs 1: Ist der Schwurgerichtshof einstimmig der Ansicht, dass seine Anwesenheit während der Beratung der Geschworenen zur besseren Aufklärung schwieriger Tat- oder Rechtsfragen zweckmäßig sei, so beschließt er, ohne einen darauf abzielenden Antrag zuzulassen, dieser Beratung ganz oder teilweise beizuwohnen. Eingabe ist die Zahl der Richter, die diese Ansicht teilen; der Schwurgerichtshof hat drei Richter (`Gerichtsbesetzung.richter` des Schwurgerichts). Einstimmig ist die Ansicht bei allen drei (`besteht`, hinreichende Bedingung); bei weniger sagt der Satz nichts (`nichtGeregelt`); mehr Richter als der Gerichtshof hat sind unmöglich (`nichtGeregelt`).
    * @key p324/abs1 -/
def einstimmigeAnsichtDesSchwurgerichtshofs (richterDerAnsicht : Nat) : Ausgang :=
  if Gerichtsbesetzung.schwurgericht.richter < richterDerAnsicht then .nichtGeregelt
  else if richterDerAnsicht = Gerichtsbesetzung.schwurgericht.richter then .besteht
  else .nichtGeregelt

/-- § 324 Abs 2 Satz 1: Vor dieser Beschlussfassung ist der Obmann der Geschworenen zu hören; dieser hat die Meinung der Geschworenen einzuholen. Ist der Obmann vorher gehört worden und hat er die Meinung eingeholt, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`); eine Rechtsfolge der Verletzung nennt der Text nicht (RS0100734: keine Nichtigkeit).
    * @key p324/abs2/satz1 -/
def obmannVorBeschlussGehoert (obmannVorherGehoert meinungDerGeschworenenEingeholt : Bool) : Ausgang :=
  if obmannVorherGehoert && meinungDerGeschworenenEingeholt then .besteht else .ausgeschlossen

/-- § 324 Abs 2 Satz 2: Spricht sich die Mehrheit der Geschworenen gegen die Teilnahme des Schwurgerichtshofs an der Beratung aus, so kann ein Beschluss im Sinne des Abs 1 nicht gefasst werden. Mehrheit ist mehr als die Hälfte der Geschworenen (acht, `Gerichtsbesetzung.laien` des Schwurgerichts): Bei fünf oder mehr ist der Beschluss `ausgeschlossen`, bei vier Gegenstimmen (Stimmengleichheit) sagt der Satz nichts (`nichtGeregelt`); mehr Gegenstimmen als Geschworene sind unmöglich (`nichtGeregelt`).
    * @key p324/abs2/satz2 -/
def beschlussGesperrtDurchGeschworene (geschworeneGegenDieTeilnahme : Nat) : Ausgang :=
  if Gerichtsbesetzung.schwurgericht.laien < geschworeneGegenDieTeilnahme then .nichtGeregelt
  else if Gerichtsbesetzung.schwurgericht.laien < 2 * geschworeneGegenDieTeilnahme then .ausgeschlossen
  else .nichtGeregelt

/-- § 324 Abs 1 und Abs 2 im Ganzen: Der Beschluss über die Teilnahme kann gefasst werden (`besteht`), wenn der Schwurgerichtshof einstimmig dieser Ansicht ist und keine Sperre besteht; die Sperren sind die Mehrheit der Geschworenen dagegen und der Obmann, der nicht vorher gehört wurde. Eine feststehende Sperre schlägt offene Voraussetzungen (die Rechnung kennt keine offenen Eingaben; die Wertung der Zweckmäßigkeit steckt in der Ansicht der Richter).
    * @key p324/abs1
    * @key p324/abs2/satz1
    * @key p324/abs2/satz2 -/
def teilnahmebeschlussMoeglich (richterDerAnsicht : Nat) (obmannVorherGehoert meinungDerGeschworenenEingeholt : Bool) (geschworeneGegenDieTeilnahme : Nat) : Ausgang :=
  geltendmachungMoeglich
    (sperrenVerbinden (beschlussGesperrtDurchGeschworene geschworeneGegenDieTeilnahme)
      (if obmannVorBeschlussGehoert obmannVorherGehoert meinungDerGeschworenenEingeholt = .besteht then .nichtGeregelt else .ausgeschlossen))
    (einstimmigeAnsichtDesSchwurgerichtshofs richterDerAnsicht)

/-- § 324 Abs 3 Satz 1: Ein Beschluss im Sinne des Abs 1 ist vom Vorsitzenden den Geschworenen mitzuteilen: Die Mitteilung `besteht`, wenn ein Beschluss gefasst wurde; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p324/abs3/satz1 -/
def mitteilungAnDieGeschworenen (beschlussGefasst : Bool) : Ausgang :=
  if beschlussGefasst then .besteht else .nichtGeregelt

/-- § 324 Abs 3 Satz 2: Eine schriftliche Ausfertigung dieses Beschlusses samt Gründen ist von den Mitgliedern des Schwurgerichtshofs zu unterfertigen und dem Hauptverhandlungsprotokoll anzuschließen: Haben alle drei Mitglieder unterfertigt, die Ausfertigung Gründe und ist sie angeschlossen, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`); mehr Unterschriften als Mitglieder sind unmöglich (`nichtGeregelt`).
    * @key p324/abs3/satz2 -/
def ausfertigungErfuellt (unterfertigendeMitglieder : Nat) (mitGruenden demProtokollAngeschlossen : Bool) : Ausgang :=
  if Gerichtsbesetzung.schwurgericht.richter < unterfertigendeMitglieder then .nichtGeregelt
  else if unterfertigendeMitglieder = Gerichtsbesetzung.schwurgericht.richter && mitGruenden && demProtokollAngeschlossen then .besteht
  else .ausgeschlossen

/-- § 324 Abs 3 Satz 3: Ein Rechtsmittel steht gegen den Beschluss nicht offen: gegen einen Beschluss im Sinn des Abs 1 ist es `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p324/abs3/satz3 -/
def rechtsmittelGegenTeilnahmebeschluss (beschlussNachAbs1 : Bool) : Ausgang :=
  if beschlussNachAbs1 then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100727, RS0100734) zu § 324 (Brücke zu § 345 Abs 1 Z 4, `RechtsmittelGeschworenengericht.z4Nichtigkeit345`): Die Teilnahme des Vorsitzenden oder des Schwurgerichtshofs an der Beratung der Geschworenen stellt keinen Nichtigkeitsgrund dar; ein Verstoß gegen § 324 und eine sachlich nicht gebotene Anwesenheit des Schwurgerichtshofs während der Beratung verwirklichen weder die Z 1 noch einen anderen Nichtigkeitsgrund. Das stimmt mit der abschließenden Klammerliste der Z 4 überein, in der § 324 nicht genannt ist: Nahm der Schwurgerichtshof oder sein Vorsitzender an der Beratung teil, ist die Nichtigkeit `ausgeschlossen` (der Rechtssatz sagt „weder … noch einen anderen Nichtigkeitsgrund“); sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Altersvermerk: Entscheidungen von 1970 bis 1986; die Fassung des § 324 vom 1. Jänner 1990 (älteste im RIS abrufbare) stimmt mit der geltenden bis auf die Schreibweise „Geschwornen“ überein, die Klammerliste der Z 4 nannte § 324 auch 1990 und 1996 nicht; für die Zeit vor 1990 ist das Annahme.
    * Rechtsprechung zu § 324. -/
def nichtigkeitWegenTeilnahmeAnDerBeratung (schwurgerichtshofOderVorsitzenderTeilgenommen : Bool) : Ausgang :=
  if schwurgerichtshofOderVorsitzenderTeilgenommen then .ausgeschlossen else .nichtGeregelt

/-- Brücke zu § 345 Abs 1 Z 4: Nahm der Schwurgerichtshof oder sein Vorsitzender an der Beratung teil, stimmt `nichtigkeitWegenTeilnahmeAnDerBeratung` für jede Wertung mit der Rechnung der Z 4 für eine nicht genannte Vorschrift überein (`ausgeschlossen`). -/
theorem teilnahme_wie_z4_nicht_genannt (w : Wertung) :
    nichtigkeitWegenTeilnahmeAnDerBeratung true = z4Nichtigkeit345 none w := by
  cases w <;> decide

/-! ## § 325: Belehrung und Gegenstand der Beratung -/

/-- § 325 Abs 1 Satz 1: Der Obmann leitet die Beratung der Geschworenen damit ein, dass er ihnen die Belehrung (Sätze 1 bis 7 des Textes) vorliest: Hat er sie zu Beginn der Beratung vorgelesen, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p325/abs1/satz1 -/
def beratungEingeleitet (belehrungVomObmannZuBeginnVorgelesen : Bool) : Ausgang :=
  if belehrungVomObmannZuBeginnVorgelesen then .besteht else .ausgeschlossen

/-- Der Gegenstand der Beratung und Abstimmung der Geschworenen allein. -/
inductive Beratungsgegenstand where
  /-- Eine den Geschworenen vorgelegte Frage (Haupt-, Eventual- oder Zusatzfrage). -/
  | vorgelegteFrage
  /-- Die Strafe und die Maßnahmen der Besserung und Sicherung. -/
  | strafeUndMassnahmen
  /-- Die privatrechtlichen Ansprüche und die Kosten des Strafverfahrens. -/
  | privatrechtlicheAnsprueche
  /-- Ein sonstiger Gegenstand. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 325 Abs 1 Satz 4 und 5: Die Beratung und Abstimmung hat sich „nur“ auf die den Geschworenen vorgelegten Fragen zu beschränken (notwendige Bedingung); welche gesetzlichen Folgen den Angeklagten treffen, wenn er schuldig gesprochen wird, werden die Geschworenen gemeinsam mit dem Gerichtshof in einer späteren Beratung zu entscheiden haben. Eine vorgelegte Frage ist Gegenstand der Beratung der Geschworenen allein (`besteht`); Strafe, Maßnahmen, privatrechtliche Ansprüche und Kosten (§ 338) und jeder sonstige Gegenstand sind es nicht (`ausgeschlossen`).
    * @key p325/abs1/satz4
    * @key p325/abs1/satz5 -/
def beratungDerGeschworenenAllein (g : Beratungsgegenstand) : Ausgang :=
  match g with
  | .vorgelegteFrage => .besteht
  | .strafeUndMassnahmen | .privatrechtlicheAnsprueche | .sonstiges => .ausgeschlossen

/-- Worauf die Geschworenen ihren Ausspruch über Schuld oder Nichtschuld gründen können (Inhalt der Belehrung nach § 325 Abs 1 Satz 2, 3, 6 und 7). -/
inductive Beweggrund325 where
  /-- Die durch die Prüfung der Beweismittel gewonnene Überzeugung. -/
  | ueberzeugungAusDenBeweismitteln
  /-- Zu- oder Abneigung gegen den Angeklagten. -/
  | zuOderAbneigung
  /-- Furcht. -/
  | furcht
  /-- Schadenfreude. -/
  | schadenfreude
  /-- Die Absicht, Gnade zu üben. -/
  | gnade
  /-- Die Missachtung des Gesetzes, das treu zu beobachten und dem Geltung zu verschaffen ist. -/
  | missachtungDesGesetzes
  /-- Ein anderer Beweggrund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 325 Abs 1 Satz 2, 3, 6 und 7 (der Inhalt der vorzulesenden Belehrung): Nach der durch die Prüfung der Beweismittel gewonnenen Überzeugung „allein“ haben die Geschworenen ihren Ausspruch über Schuld oder Nichtschuld des Angeklagten zu fällen (Satz 2, notwendige Bedingung); sie dürfen der Stimme der Zu- oder Abneigung, der Furcht oder Schadenfreude kein Gehör geben (Satz 3), das Gesetz treu beobachten und ihm Geltung verschaffen (Satz 6) und sind nicht berechtigt, Gnade zu üben (Satz 7). Die Überzeugung aus den Beweismitteln ist der zulässige Beweggrund (`besteht`); jeder andere Beweggrund ist `ausgeschlossen`.
    * @key p325/abs1/satz2
    * @key p325/abs1/satz3
    * @key p325/abs1/satz6
    * @key p325/abs1/satz7 -/
def beweggrundDesAusspruchs (b : Beweggrund325) : Ausgang :=
  match b with
  | .ueberzeugungAusDenBeweismitteln => .besteht
  | _ => .ausgeschlossen

/-- Die im Beratungszimmer anzuschlagenden Stücke nach § 325 Abs 2. -/
inductive Aushangstueck where
  /-- Die Belehrung nach Abs 1. -/
  | belehrung
  /-- § 326. -/
  | paragraph326
  /-- § 329. -/
  | paragraph329
  /-- § 330. -/
  | paragraph330
  /-- § 331. -/
  | paragraph331
  /-- § 332 Abs 1 bis 3. -/
  | paragraph332Abs1Bis3
  /-- § 340. -/
  | paragraph340
  /-- Ein anderes Stück. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 325 Abs 2: Mehrere Abdrucke dieser Belehrung sowie der Bestimmungen der §§ 326, 329, 330, 331, 332 Abs 1 bis 3 sowie des § 340 sollen im Beratungszimmer der Geschworenen angeschlagen sein: Für die genannten Stücke besteht die Sollvorschrift (`besteht`), für ein anderes Stück sagt sie nichts (`nichtGeregelt`).
    * @key p325/abs2 -/
def aushangImBeratungszimmer (s : Aushangstueck) : Ausgang :=
  match s with
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- Rechtsprechung (RS0113617) zu § 325 Abs 1: Einen Auftrag an die Geschworenen, ein in der Hauptverhandlung ordnungsgemäß vorgekommenes Beweismittel bei ihrem Wahrspruch nicht zu verwerten, kennt die StPO nicht; das Gesetz fordert vielmehr, alle für und wider den Angeklagten vorgebrachten Beweise sorgfältig und gewissenhaft zu prüfen: Für ein ordnungsgemäß vorgekommenes Beweismittel ist ein solcher Auftrag `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 325. -/
def auftragZurNichtverwertung (beweismittelOrdnungsgemaessVorgekommen : Bool) : Ausgang :=
  if beweismittelOrdnungsgemaessVorgekommen then .ausgeschlossen else .nichtGeregelt

/-- Die Art der Belehrung der Geschworenen für RS0100887. -/
inductive Belehrungsart where
  /-- Die besondere Rechtsbelehrung nach § 321. -/
  | besondereRechtsbelehrung
  /-- Die allgemeine Belehrung nach §§ 325 Abs 2 und 331 Abs 1. -/
  | allgemeineBelehrung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100887) zu § 325: Die Bedeutung des Stimmenverhältnisses ist nicht Gegenstand der besonderen Rechtsbelehrung (§ 321), sondern der allgemeinen (§§ 325 Abs 2, 331 Abs 1): Bei der allgemeinen Belehrung gehört sie dazu (`besteht`), bei der besonderen nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 325. -/
def stimmenverhaeltnisInDerBelehrung (a : Belehrungsart) : Ausgang :=
  match a with
  | .allgemeineBelehrung => .besteht
  | .besondereRechtsbelehrung => .ausgeschlossen

/-- Die Rügen, mit denen abweichende Sachverhaltsannahmen vorgebracht werden können (RS0127264). -/
inductive Ruegeart where
  /-- Die Fragenrüge (Z 6). -/
  | fragenruege
  /-- Die Instruktionsrüge (Z 8). -/
  | instruktionsruege
  /-- Die Tatsachenrüge (Z 10a). -/
  | tatsachenruege
  deriving DecidableEq, Repr

/-- Die Nichtigkeitsgründe zu den Rügearten (Brücke zu `RechtsmittelGeschworenengericht.Nichtigkeitsgrund345`). -/
def Ruegeart.grund : Ruegeart → Nichtigkeitsgrund345
  | .fragenruege => .z6
  | .instruktionsruege => .z8
  | .tatsachenruege => .z10a

/-- Rechtsprechung (RS0127264) zu § 325: Nach Ansicht des Beschwerdeführers von gestellten Eventualfragen abweichende, eine andere rechtliche Beurteilung indes nicht indizierende Sachverhaltsannahmen betreffen definitionsgemäß keine entscheidenden Tatsachen und sind daher unter dem Aspekt von Fragen- und Instruktionsrüge ohne Relevanz, stattdessen Gegenstand einer Tatsachenrüge: Indizieren sie keine andere rechtliche Beurteilung, sind Fragen- und Instruktionsrüge `ausgeschlossen`, die Tatsachenrüge ist die Rüge dafür (`nichtGeregelt`: ob sie durchgreift, sagt der Rechtssatz nicht); indizieren sie eine andere Beurteilung, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 325. -/
def abweichendeSachverhaltsannahme (r : Ruegeart) (indiziertAndereRechtlicheBeurteilung : Bool) : Ausgang :=
  match r, indiziertAndereRechtlicheBeurteilung with
  | .fragenruege, false | .instruktionsruege, false => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-! ## § 326: Verbleib im Beratungszimmer -/

/-- § 326 Satz 1: Die Geschworenen dürfen ihr Beratungszimmer nicht verlassen, bevor sie ihren Ausspruch über die an sie gerichteten Fragen gefällt haben: Vor dem Ausspruch ist das Verlassen `ausgeschlossen`, nachher sagt der Satz nichts (`nichtGeregelt`).
    * @key p326/t1/satz1 -/
def verlassenDesBeratungszimmers (ausspruchUeberAlleFragenGefaellt : Bool) : Ausgang :=
  if ausspruchUeberAlleFragenGefaellt then .nichtGeregelt else .ausgeschlossen

/-- § 326 Satz 2, erster Teil: Niemand darf während der Beratung und Abstimmung ohne Bewilligung des Vorsitzenden in ihr Beratungszimmer eintreten: Ohne Bewilligung ist der Eintritt während der Beratung und Abstimmung `ausgeschlossen`; mit Bewilligung oder außerhalb von Beratung und Abstimmung sagt der Satz nichts (`nichtGeregelt`; für die Abstimmung gilt § 329).
    * @key p326/t1/satz2 -/
def eintrittInsBeratungszimmer (bewilligungDesVorsitzenden waehrendBeratungOderAbstimmung : Bool) : Ausgang :=
  if waehrendBeratungOderAbstimmung && !bewilligungDesVorsitzenden then .ausgeschlossen else .nichtGeregelt

/-- § 326 Satz 2, zweiter Teil: Den Geschworenen ist jeder Verkehr mit dritten Personen untersagt: Verkehr mit Dritten ist `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p326/t1/satz2 -/
def verkehrMitDrittenPersonen (verkehrMitDrittenPersonen : Bool) : Ausgang :=
  if verkehrMitDrittenPersonen then .ausgeschlossen else .nichtGeregelt

/-- § 326 Satz 3: Gegen Geschworene und dritte Personen, die diesem Verbot zuwiderhandeln, ist vom Schwurgerichtshof eine Ordnungsstrafe bis zu 1 000 Euro zu verhängen (Betrag in Cent, 100 000 Cent). Die Obergrenze ist eine notwendige Bedingung („bis zu“): Ein höherer Betrag ist `ausgeschlossen`. Bis zur Obergrenze `besteht` die Pflicht zur Verhängung bei Zuwiderhandlung (hinreichende Bedingung); ohne Zuwiderhandlung sagt der Satz nichts (`nichtGeregelt`); ob zuwidergehandelt wurde, ist eine Wertung (`offen` bleibt `offen`).
    * @key p326/t1/satz3 -/
def ordnungsstrafe (zuwiderhandlung : Wertung) (betragInCent : Nat) : Ausgang :=
  if 100000 < betragInCent then .ausgeschlossen else vonWertungHinreichend zuwiderhandlung

/-! ## §§ 327 und 328: Zweifel und Wünsche der Geschworenen -/

/-- Der Anlass der Geschworenen, sich an das Gericht zu wenden (§ 327 Abs 1 Satz 1). -/
inductive Anlass327 where
  /-- Zweifel über den Sinn der gestellten Fragen. -/
  | zweifelUeberSinnDerFragen
  /-- Zweifel über das bei der Abstimmung zu beobachtende Verfahren. -/
  | zweifelUeberAbstimmungsverfahren
  /-- Zweifel über die Fassung einer Antwort. -/
  | zweifelUeberFassungEinerAntwort
  /-- Wunsch nach Ergänzung des Beweisverfahrens zur Aufklärung erheblicher Tatsachen. -/
  | wunschNachBeweisergaenzung
  /-- Wunsch nach Änderung oder Ergänzung der Fragen. -/
  | wunschNachAenderungDerFragen
  deriving DecidableEq, Repr

/-- § 327 Abs 1 Satz 1: Entstehen bei den Geschworenen im Zuge der Beratung Zweifel über den Sinn der Fragen, über das Abstimmungsverfahren oder über die Fassung einer Antwort, oder äußern sie den Wunsch nach Ergänzung des Beweisverfahrens oder nach Änderung oder Ergänzung der Fragen, so ersucht der Obmann, wenn der Schwurgerichtshof nicht an der Beratung teilnimmt, den Vorsitzenden schriftlich, sich in das Beratungszimmer zu begeben. Jeder der fünf Anlässe genügt, wenn der Schwurgerichtshof nicht teilnimmt (`besteht`, hinreichende Bedingung); nimmt er teil oder gibt es keinen Anlass (`none`), sagt der Satz nichts (`nichtGeregelt`).
    * @key p327/abs1/satz1 -/
def ersuchenDesObmanns (anlass : Option Anlass327) (schwurgerichtshofNimmtAnDerBeratungTeil : Bool) : Ausgang :=
  match anlass with
  | none => .nichtGeregelt
  | some _ => if schwurgerichtshofNimmtAnDerBeratungTeil then .nichtGeregelt else .besteht

/-- § 327 Abs 1 Satz 2 und 3: Der Schwurgerichtshof begibt sich hierauf mit dem Schriftführer in das Beratungszimmer, und der Vorsitzende erteilt den Geschworenen die erforderliche Belehrung: Nach dem Ersuchen des Obmanns `besteht` die Pflicht, sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p327/abs1/satz2
    * @key p327/abs1/satz3 -/
def schwurgerichtshofBegibtSichInsBeratungszimmer (obmannHatErsucht : Bool) : Ausgang :=
  if obmannHatErsucht then .besteht else .nichtGeregelt

/-- Die Vorgänge der Geschworenen im Zusammenhang mit der Beratung, soweit § 327 sie behandelt. -/
inductive Beratungsvorgang where
  /-- Ergänzende Belehrung über den Sinn der Fragen. -/
  | belehrungUeberSinnDerFragen
  /-- Ergänzende Belehrung über das Abstimmungsverfahren. -/
  | belehrungUeberAbstimmungsverfahren
  /-- Ergänzende Belehrung über die Fassung einer Antwort. -/
  | belehrungUeberFassungEinerAntwort
  /-- Die Erläuterungen nach der Besprechung nach § 323 Abs 2 (zum Beispiel über die Niederschrift nach § 331 Abs 3). -/
  | erlaeuterungNachParagraph323Abs2
  /-- Die übrige Beratung der Geschworenen. -/
  | uebrigeBeratung
  deriving DecidableEq, Repr

/-- § 327 Abs 2 und 3 mit RS0100738: Die Belehrung ist zu Protokoll zu nehmen und das Protokoll dem Hauptverhandlungsprotokoll anzuschließen; im Übrigen wird über die Beratung der Geschworenen kein Protokoll geführt. Eine ergänzende Belehrung ist „nur dann“ zu protokollieren, wenn sie den Sinn der gestellten Fragen, das bei der Abstimmung zu beobachtende Verfahren oder die Fassung einer Antwort betrifft (notwendige Bedingung): Diese drei Belehrungen sind zu protokollieren (`besteht`, Wortlaut des Abs 2); die Erläuterungen nach § 323 Abs 2 sind gar nicht vorgeschrieben und die übrige Beratung wird nach Abs 3 nicht protokolliert (`ausgeschlossen`).
    * @key p327/abs2
    * @key p327/abs3 -/
def protokollierungVorgeschrieben (v : Beratungsvorgang) : Ausgang :=
  match v with
  | .belehrungUeberSinnDerFragen | .belehrungUeberAbstimmungsverfahren | .belehrungUeberFassungEinerAntwort => .besteht
  | .erlaeuterungNachParagraph323Abs2 | .uebrigeBeratung => .ausgeschlossen

/-- Rechtsprechung (RS0100736) zu § 327 (Brücke zu § 345 Abs 1 Z 4): Die Nichtprotokollierung einer nachträglichen Belehrung gemäß Abs 2 stellt keinen Nichtigkeitsgrund dar. Das entspricht der abschließenden Klammerliste der Z 4, in der § 327 nicht steht: Die beiden Rechtssätze sind in einer Lesart verschieden: RS0100736 (zuletzt 2005) sagt ohne Einschränkung, die Nichtprotokollierung stelle keinen Nichtigkeitsgrund dar; RS0100738 (1991) lässt zu, dass das Unterbleiben der Protokollierung einer Ergänzung der Rechtsbelehrung „unter Umständen (mittelbar)“ Nichtigkeit nach Z 8 bewirkt. Ob eine mittelbare Nichtigkeit nach Z 8 möglich ist, ist die Lesart ‚mittelbar nach Z 8 möglich‘ (Eingabe): Wurde die Belehrung nicht protokolliert, ist die Nichtigkeit bei `nein` `ausgeschlossen` (Lesart RS0100736), bei `ja` sagt die Rechnung nichts (`nichtGeregelt`; die Voraussetzungen der Z 8 rechnet `RechtsmittelGeschworenengericht.z8Nichtigkeit345`), bei `offen` bleibt sie `offen`; wurde protokolliert, sagen die Rechtssätze nichts (`nichtGeregelt`). Die Eingabe ist eine notwendige Bedingung: Ohne Möglichkeit mittelbarer Nichtigkeit gibt es keine.
    * Rechtsprechung zu § 327. -/
def nichtigkeitWegenNichtprotokollierung (belehrungNichtProtokolliert : Bool) (mittelbarNachZ8Moeglich : Wertung) : Ausgang :=
  if belehrungNichtProtokolliert then vonWertungNotwendig mittelbarNachZ8Moeglich else .nichtGeregelt

/-- § 328 Satz 1, erster Teil: Äußern die Geschworenen bei der Beratung den Wunsch nach einer Ergänzung des Beweisverfahrens zur Aufklärung erheblicher Tatsachen (§ 309) oder nach Änderung oder Ergänzung der Fragen, so ist die Verhandlung wieder zu eröffnen: Bei diesen beiden Anlässen `besteht` die Pflicht; bei bloßen Zweifeln sagt der Satz nichts (`nichtGeregelt`; dann gilt § 327).
    * @key p328/t1 -/
def verhandlungWiederZuEroeffnen (a : Anlass327) : Ausgang :=
  match a with
  | .wunschNachBeweisergaenzung | .wunschNachAenderungDerFragen => .besteht
  | _ => .nichtGeregelt

/-- § 328 Satz 1, zweiter Teil (Brücke zu § 310 Abs 3, `FragenFestsetzung.neufassungBeiStattgabe`): Handelt es sich um eine Ergänzung oder Änderung der Fragen, gelten die Bestimmungen des § 310 Abs 3 sinngemäß: Gibt der Schwurgerichtshof dem Wunsch statt, besteht die Pflicht zur Neufassung nach der Rechnung des § 310 Abs 3; bei den anderen Anlässen sagt der Satz nichts (`nichtGeregelt`).
    * @key p328/t1 -/
def neufassungDerFragenNach328 (a : Anlass327) (wunschStattgegeben : Bool) : Ausgang :=
  if a = .wunschNachAenderungDerFragen then AustrianLawLean.StPO.FragenFestsetzung.neufassungBeiStattgabe wunschStattgegeben else .nichtGeregelt

/-- § 328 Satz 1, zweiter Teil (Brücke zu § 310 Abs 4, `FragenFestsetzung.ausfertigungenFuerGeschworene`): Bei der Änderung oder Ergänzung der Fragen gilt § 310 Abs 4 sinngemäß: Der Vorsitzende übergibt mindestens zwei Ausfertigungen der Fragen den Geschworenen; bei den anderen Anlässen sagt der Satz nichts (`nichtGeregelt`).
    * @key p328/t1 -/
def ausfertigungenNach328 (a : Anlass327) (anzahl : Nat) : Ausgang :=
  if a = .wunschNachAenderungDerFragen then AustrianLawLean.StPO.FragenFestsetzung.ausfertigungenFuerGeschworene anzahl else .nichtGeregelt

/-- Rechtsprechung (RS0100754) zu § 328: Ein Wunsch der Geschworenen nach einer aus rechtlichen Gründen verfehlten Fragestellung ist vom Schwurgerichtshof nach § 310 Abs 3 abzulehnen: Ist die gewünschte Fragestellung rechtlich verfehlt (`ja`), ist die Stattgabe `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`), offen bleibt `offen`.
    * Rechtsprechung zu § 328. -/
def stattgabeEinesWunschesNachFragenaenderung (gewuenschteFragestellungRechtlichVerfehlt : Wertung) : Ausgang :=
  vonWertungVerbot gewuenschteFragestellungRechtlichVerfehlt

/-- Rechtsprechung (RS0100752) zu § 328: Es gibt kein unter Nichtigkeitssanktion stehendes Gebot, die Geschworenen über ihre Rechte im Sinn des § 328 zu belehren: Unterblieb eine solche Belehrung, ist die Nichtigkeit `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 328. -/
def nichtigkeitWegenUnterbliebenerBelehrungUeberRechte (belehrungUnterblieben : Bool) : Ausgang :=
  if belehrungUnterblieben then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100747) zu § 328: Eine dem § 330 Abs 2 widersprechende Vorgangsweise der Geschworenen (Umfunktionieren einer Hauptfrage in Bezug auf die Täterschaftsform durch unzulässige Streichungen) hat der Schwurgerichtshof zum Anlass zu nehmen, die Änderung oder Ergänzung der Fragen unter Beachtung der Formvorschriften des § 328 in Verbindung mit § 310 Abs 3 und 4 herbeizuführen: Widerspricht die Antwort dem § 330 Abs 2 (`ja`), `besteht` die Pflicht, nach § 328 vorzugehen; `nein` sagt nichts (`nichtGeregelt`), `offen` bleibt `offen`.
    * Rechtsprechung zu § 328. -/
def aenderungDerFragenWegenWidersprechenderAntwort (antwortWidersprichtParagraph330Abs2 : Wertung) : Ausgang :=
  vonWertungHinreichend antwortWidersprichtParagraph330Abs2

/-! ## § 329: Abstimmung bei sonstiger Nichtigkeit -/

/-- Der Vorgang, bei dem jemand anwesend ist (für § 329 und RS0100755, RS0100759). -/
inductive Geschworenenvorgang where
  /-- Die Beratung der Geschworenen. -/
  | beratung
  /-- Die mündliche Stimmabgabe über die gestellten Fragen (die Abstimmung). -/
  | stimmabgabeUeberDieFragen
  /-- Die Stimmenzählung und die Aufzeichnung des Wahrspruchs (§ 331 Abs 2). -/
  | stimmenzaehlungUndAufzeichnung
  /-- Die Niederschrift der Erwägungen (§ 331 Abs 3). -/
  | niederschriftDerErwaegungen
  deriving DecidableEq, Repr

/-- § 329 mit RS0100755, RS0100759, RS0100989 (Brücke zu § 345 Abs 1 Z 4, `RechtsmittelGeschworenengericht.z4Nichtigkeit345`): Der Abstimmung der Geschworenen darf bei sonstiger Nichtigkeit niemand beiwohnen. Abstimmung ist nur die mündliche Stimmabgabe über die gestellten Fragen; die der Stimmenzählung folgenden Vorgänge (Aufzeichnung des Wahrspruchs, Niederschrift der Erwägungen) gehören nicht dazu. Bei der Stimmabgabe führt die Anwesenheit einer Person zur Nichtigkeit nach Z 4 (`besteht`; ‚nein‘ sagt nichts, `nichtGeregelt`; ‚offen‘ bleibt `offen`); bei den anderen Vorgängen ist § 329 nicht anzuwenden, und weil die Klammerliste der Z 4 abschließend ist, die Nichtigkeit `ausgeschlossen` bei Anwesenheit (‚ja‘; RS0100989 zur Beratung: Anwesenheit von Ersatzgeschworenen allein bewirkt keine Nichtigkeit), ‚nein‘ sagt nichts (`nichtGeregelt`), und bei offener Eingabe bleibt `offen`, weil beide Ausgänge möglich sind. Altersvermerk: Entscheidungen von 1983 bis 1990 (RS0100759, RS0100989, RS0100755); der Wortlaut des § 329 ist seit der RIS-Fassung vom 1. Jänner 1990 unverändert (nur die Schreibweise „Geschwornen“), die Klammerliste der Z 4 nannte § 329 schon 1990; für die Entscheidungen vor 1990 ist das Annahme.
    * @key p329/t1 -/
def nichtigkeitWegenAnwesenheit (v : Geschworenenvorgang) (jemandBeigewohnt : Wertung) : Ausgang :=
  match v with
  | .stimmabgabeUeberDieFragen => z4Nichtigkeit345 (some .p329) jemandBeigewohnt
  | _ =>
    match jemandBeigewohnt with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Rechtsprechung (RS0100757) zu § 329: Mit dem Hinweis, dass im Hauptverhandlungsprotokoll die Entlassung der Ersatzgeschworenen nach Schluss der Verhandlung nicht ausdrücklich festgehalten ist, wird eine Nichtigkeit im Sinn des § 329 nicht dargetan: Stützt sich die Rüge nur darauf, ist sie `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 329. -/
def anwesenheitBeiAbstimmungDargetan (ruegeStuetztSichNurAufFehlendeProtokollierungDerEntlassung : Bool) : Ausgang :=
  if ruegeStuetztSichNurAufFehlendeProtokollierungDerEntlassung then .ausgeschlossen else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 324: einstimmige Ansicht aller drei Richter (zwei von drei genügen nicht, vier gibt es nicht); die Mehrheit der Geschworenen (fünf von acht) sperrt, vier von acht (Gleichheit) nicht, neun gibt es nicht; der Obmann muss vorher gehört werden; im Ganzen: Einstimmigkeit ohne Sperre; die Ausfertigung mit drei Unterschriften; kein Rechtsmittel; keine Nichtigkeit durch die Teilnahme (Klammerliste der Z 4). -/
theorem teilnahme_324_beispiele :
    einstimmigeAnsichtDesSchwurgerichtshofs 3 = .besteht ∧ einstimmigeAnsichtDesSchwurgerichtshofs 2 = .nichtGeregelt ∧
    einstimmigeAnsichtDesSchwurgerichtshofs 0 = .nichtGeregelt ∧ einstimmigeAnsichtDesSchwurgerichtshofs 4 = .nichtGeregelt ∧
    obmannVorBeschlussGehoert true true = .besteht ∧ obmannVorBeschlussGehoert true false = .ausgeschlossen ∧
    obmannVorBeschlussGehoert false true = .ausgeschlossen ∧
    beschlussGesperrtDurchGeschworene 5 = .ausgeschlossen ∧ beschlussGesperrtDurchGeschworene 8 = .ausgeschlossen ∧
    beschlussGesperrtDurchGeschworene 4 = .nichtGeregelt ∧ beschlussGesperrtDurchGeschworene 0 = .nichtGeregelt ∧
    beschlussGesperrtDurchGeschworene 9 = .nichtGeregelt ∧
    teilnahmebeschlussMoeglich 3 true true 4 = .besteht ∧ teilnahmebeschlussMoeglich 3 true true 5 = .ausgeschlossen ∧
    teilnahmebeschlussMoeglich 3 false true 0 = .ausgeschlossen ∧ teilnahmebeschlussMoeglich 3 true false 0 = .ausgeschlossen ∧
    teilnahmebeschlussMoeglich 2 true true 0 = .nichtGeregelt ∧ teilnahmebeschlussMoeglich 2 true true 5 = .ausgeschlossen ∧
    mitteilungAnDieGeschworenen true = .besteht ∧ mitteilungAnDieGeschworenen false = .nichtGeregelt ∧
    ausfertigungErfuellt 3 true true = .besteht ∧ ausfertigungErfuellt 2 true true = .ausgeschlossen ∧
    ausfertigungErfuellt 3 false true = .ausgeschlossen ∧ ausfertigungErfuellt 3 true false = .ausgeschlossen ∧
    ausfertigungErfuellt 4 true true = .nichtGeregelt ∧
    rechtsmittelGegenTeilnahmebeschluss true = .ausgeschlossen ∧ rechtsmittelGegenTeilnahmebeschluss false = .nichtGeregelt ∧
    nichtigkeitWegenTeilnahmeAnDerBeratung true = .ausgeschlossen ∧ nichtigkeitWegenTeilnahmeAnDerBeratung false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 325: Einleitung der Beratung; der zulässige Beweggrund des Ausspruchs; nur die vorgelegten Fragen sind Gegenstand der Beratung der Geschworenen allein, die Folgen (Strafe, Maßnahmen, Ansprüche) nicht; der Aushang der genannten Stücke; die Rechtssätze zu Nichtverwertung, Stimmenverhältnis und abweichenden Sachverhaltsannahmen. -/
theorem belehrung_325_beispiele :
    beratungEingeleitet true = .besteht ∧ beratungEingeleitet false = .ausgeschlossen ∧
    beratungDerGeschworenenAllein .vorgelegteFrage = .besteht ∧ beratungDerGeschworenenAllein .strafeUndMassnahmen = .ausgeschlossen ∧
    beratungDerGeschworenenAllein .privatrechtlicheAnsprueche = .ausgeschlossen ∧ beratungDerGeschworenenAllein .sonstiges = .ausgeschlossen ∧
    aushangImBeratungszimmer .belehrung = .besteht ∧ aushangImBeratungszimmer .paragraph326 = .besteht ∧ aushangImBeratungszimmer .paragraph329 = .besteht ∧
    aushangImBeratungszimmer .paragraph330 = .besteht ∧ aushangImBeratungszimmer .paragraph331 = .besteht ∧
    aushangImBeratungszimmer .paragraph332Abs1Bis3 = .besteht ∧ aushangImBeratungszimmer .paragraph340 = .besteht ∧
    aushangImBeratungszimmer .anderes = .nichtGeregelt ∧
    beweggrundDesAusspruchs .ueberzeugungAusDenBeweismitteln = .besteht ∧ beweggrundDesAusspruchs .zuOderAbneigung = .ausgeschlossen ∧
    beweggrundDesAusspruchs .furcht = .ausgeschlossen ∧ beweggrundDesAusspruchs .schadenfreude = .ausgeschlossen ∧
    beweggrundDesAusspruchs .gnade = .ausgeschlossen ∧ beweggrundDesAusspruchs .missachtungDesGesetzes = .ausgeschlossen ∧
    beweggrundDesAusspruchs .sonstiger = .ausgeschlossen ∧
    auftragZurNichtverwertung true = .ausgeschlossen ∧ auftragZurNichtverwertung false = .nichtGeregelt ∧
    stimmenverhaeltnisInDerBelehrung .allgemeineBelehrung = .besteht ∧ stimmenverhaeltnisInDerBelehrung .besondereRechtsbelehrung = .ausgeschlossen ∧
    abweichendeSachverhaltsannahme .fragenruege false = .ausgeschlossen ∧ abweichendeSachverhaltsannahme .instruktionsruege false = .ausgeschlossen ∧
    abweichendeSachverhaltsannahme .tatsachenruege false = .nichtGeregelt ∧ abweichendeSachverhaltsannahme .fragenruege true = .nichtGeregelt ∧
    Ruegeart.fragenruege.grund = .z6 ∧ Ruegeart.instruktionsruege.grund = .z8 ∧ Ruegeart.tatsachenruege.grund = .z10a := by
  decide

/-- Beispiele zu § 326: das Verbot, das Zimmer zu verlassen, solange kein Ausspruch gefällt ist; der Eintritt ohne Bewilligung während der Beratung; der Verkehr mit Dritten; die Ordnungsstrafe an der Obergrenze von 1 000 Euro (100 000 Cent: erlaubt; 100 001: ausgeschlossen). -/
theorem beratungszimmer_326_beispiele :
    verlassenDesBeratungszimmers false = .ausgeschlossen ∧ verlassenDesBeratungszimmers true = .nichtGeregelt ∧
    eintrittInsBeratungszimmer false true = .ausgeschlossen ∧ eintrittInsBeratungszimmer true true = .nichtGeregelt ∧
    eintrittInsBeratungszimmer false false = .nichtGeregelt ∧
    verkehrMitDrittenPersonen true = .ausgeschlossen ∧ verkehrMitDrittenPersonen false = .nichtGeregelt ∧
    ordnungsstrafe .ja 100000 = .besteht ∧ ordnungsstrafe .ja 100001 = .ausgeschlossen ∧ ordnungsstrafe .ja 0 = .besteht ∧
    ordnungsstrafe .nein 100000 = .nichtGeregelt ∧ ordnungsstrafe .offen 50000 = .offen ∧ ordnungsstrafe .nein 100001 = .ausgeschlossen := by
  decide

/-- Beispiele zu §§ 327 und 328: Das Ersuchen des Obmanns bei jedem Anlass, wenn der Schwurgerichtshof nicht teilnimmt; Begeben in das Beratungszimmer; welche Belehrungen zu protokollieren sind; Wiedereröffnung bei den beiden Wünschen; die Brücken zu § 310 Abs 3 und 4 (Neufassung bei Stattgabe, zwei Ausfertigungen); die Rechtssätze zu § 328. -/
theorem zweifel_wuensche_327_328_beispiele :
    ersuchenDesObmanns (some .zweifelUeberSinnDerFragen) false = .besteht ∧ ersuchenDesObmanns (some .zweifelUeberAbstimmungsverfahren) false = .besteht ∧
    ersuchenDesObmanns (some .zweifelUeberFassungEinerAntwort) false = .besteht ∧ ersuchenDesObmanns (some .wunschNachBeweisergaenzung) false = .besteht ∧
    ersuchenDesObmanns (some .wunschNachAenderungDerFragen) false = .besteht ∧ ersuchenDesObmanns none false = .nichtGeregelt ∧ ersuchenDesObmanns (some .wunschNachAenderungDerFragen) true = .nichtGeregelt ∧
    schwurgerichtshofBegibtSichInsBeratungszimmer true = .besteht ∧ schwurgerichtshofBegibtSichInsBeratungszimmer false = .nichtGeregelt ∧
    protokollierungVorgeschrieben .belehrungUeberSinnDerFragen = .besteht ∧ protokollierungVorgeschrieben .belehrungUeberAbstimmungsverfahren = .besteht ∧
    protokollierungVorgeschrieben .belehrungUeberFassungEinerAntwort = .besteht ∧
    protokollierungVorgeschrieben .erlaeuterungNachParagraph323Abs2 = .ausgeschlossen ∧ protokollierungVorgeschrieben .uebrigeBeratung = .ausgeschlossen ∧
    nichtigkeitWegenNichtprotokollierung true .nein = .ausgeschlossen ∧ nichtigkeitWegenNichtprotokollierung true .ja = .nichtGeregelt ∧
    nichtigkeitWegenNichtprotokollierung true .offen = .offen ∧ nichtigkeitWegenNichtprotokollierung false .nein = .nichtGeregelt ∧
    nichtigkeitWegenNichtprotokollierung false .offen = .nichtGeregelt ∧
    verhandlungWiederZuEroeffnen .wunschNachBeweisergaenzung = .besteht ∧ verhandlungWiederZuEroeffnen .wunschNachAenderungDerFragen = .besteht ∧
    verhandlungWiederZuEroeffnen .zweifelUeberSinnDerFragen = .nichtGeregelt ∧
    neufassungDerFragenNach328 .wunschNachAenderungDerFragen true = .besteht ∧ neufassungDerFragenNach328 .wunschNachAenderungDerFragen false = .nichtGeregelt ∧
    neufassungDerFragenNach328 .wunschNachBeweisergaenzung true = .nichtGeregelt ∧
    ausfertigungenNach328 .wunschNachAenderungDerFragen 2 = .besteht ∧ ausfertigungenNach328 .wunschNachAenderungDerFragen 1 = .ausgeschlossen ∧
    ausfertigungenNach328 .wunschNachBeweisergaenzung 1 = .nichtGeregelt ∧
    stattgabeEinesWunschesNachFragenaenderung .ja = .ausgeschlossen ∧ stattgabeEinesWunschesNachFragenaenderung .nein = .nichtGeregelt ∧
    stattgabeEinesWunschesNachFragenaenderung .offen = .offen ∧
    nichtigkeitWegenUnterbliebenerBelehrungUeberRechte true = .ausgeschlossen ∧ nichtigkeitWegenUnterbliebenerBelehrungUeberRechte false = .nichtGeregelt ∧
    aenderungDerFragenWegenWidersprechenderAntwort .ja = .besteht ∧ aenderungDerFragenWegenWidersprechenderAntwort .nein = .nichtGeregelt ∧
    aenderungDerFragenWegenWidersprechenderAntwort .offen = .offen := by
  decide

/-- Beispiele zu § 329: Bei der Stimmabgabe führt die Anwesenheit zur Nichtigkeit; bei den späteren Vorgängen und bei der Beratung nicht (Klammerliste der Z 4); die Entlassung der Ersatzgeschworenen allein trägt die Rüge nicht. Brücke zu § 320: Die Rechnung für Ersatzgeschworene (`VortraegeObmannWahl.nichtigkeitWegenAnwesenheitDerErsatzleute`) stimmt für die Beratung mit der Rechnung dieses Moduls überein; für die Abstimmung verweist sie auf § 329. -/
theorem abstimmung_329_beispiele :
    nichtigkeitWegenAnwesenheit .stimmabgabeUeberDieFragen .ja = .besteht ∧ nichtigkeitWegenAnwesenheit .stimmabgabeUeberDieFragen .nein = .nichtGeregelt ∧
    nichtigkeitWegenAnwesenheit .stimmabgabeUeberDieFragen .offen = .offen ∧
    nichtigkeitWegenAnwesenheit .beratung .ja = .ausgeschlossen ∧ nichtigkeitWegenAnwesenheit .beratung .nein = .nichtGeregelt ∧
    nichtigkeitWegenAnwesenheit .beratung .offen = .offen ∧ nichtigkeitWegenAnwesenheit .niederschriftDerErwaegungen .offen = .offen ∧
    nichtigkeitWegenAnwesenheit .stimmenzaehlungUndAufzeichnung .ja = .ausgeschlossen ∧ nichtigkeitWegenAnwesenheit .niederschriftDerErwaegungen .ja = .ausgeschlossen ∧
    anwesenheitBeiAbstimmungDargetan true = .ausgeschlossen ∧ anwesenheitBeiAbstimmungDargetan false = .nichtGeregelt ∧
    AustrianLawLean.StPO.VortraegeObmannWahl.nichtigkeitWegenAnwesenheitDerErsatzleute false = nichtigkeitWegenAnwesenheit .beratung .ja ∧
    AustrianLawLean.StPO.VortraegeObmannWahl.nichtigkeitWegenAnwesenheitDerErsatzleute true = .nichtGeregelt ∧
    nichtigkeitWegenAnwesenheit .stimmabgabeUeberDieFragen .ja ≠ AustrianLawLean.StPO.VortraegeObmannWahl.nichtigkeitWegenAnwesenheitDerErsatzleute true := by
  decide

end AustrianLawLean.StPO.BeratungGeschworene
