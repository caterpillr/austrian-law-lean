import AustrianLawLean.EO.Forderungen289
import AustrianLawLean.EO.Drittschuldner292f
import AustrianLawLean.EO.Pfaendung294
import AustrianLawLean.EO.Umfang299
import AustrianLawLean.EO.Einmalig291d
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Erloes282b
import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Geltendmachung durch den Verwalter und Überweisung (§§ 303 bis 307 EO)

Wer die gepfändete Forderung einzieht, der Verwalter oder der betreibende Gläubiger, dem sie zur Einziehung überwiesen wird, und bis zu welchem Betrag; wann der Verwalter auch den unpfändbaren Teil einzieht und Bezüge zusammenrechnet und bis wann er den unpfändbaren Betrag auszahlt (§ 303); wann im vereinfachten Bewilligungsverfahren an den Gläubiger geleistet werden darf und wie lange der Drittschuldner zuwarten kann (§ 304); wann die Überweisung geschehen ist (§ 305); welche Auskünfte und Urkunden der Verpflichtete schuldet (§ 306); wann der Drittschuldner hinterlegen darf oder muss und wie das Erlegte verteilt wird (§ 307). Die Typen `Art303` und `Einzieher303` verwenden auch die Module zu §§ 300a bis 302, 308 und 308a und zu §§ 309 bis 315.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 303 (`NOR40233824`), § 304 (`NOR40233825`), § 305 (`NOR40233827`), § 306 (`NOR40233828`), § 307 (`NOR40233829`).

Zitierte Normen außerhalb der Fassung: EO § 55 Abs 1 (`NOR40237075`, in `Bewilligungsverfahren54b`, über `Bewilligungsverfahren54b.form55`), § 56 Abs 3 (`NOR40237076`, in `Saeumnis55a`, über `Saeumnis55a.fristEnde56`), §§ 285 und 286 (`NOR40237126`, `NOR40233789`, in `Erloes282b`, über `Erloes282b.ladung285` und `Erloes282b.verteilung286`), § 287 (`NOR40234145`, nur im Normtext von § 307 Abs 2 Satz 2), § 289 Abs 2 (`NOR40233790`, in `Forderungen289`, über `Forderungen289.bestellung289` und `Forderungen289.weg289`), § 290a (`NOR40234147`, in `Forderungen289`, über `Forderungen289.beschraenkt290a`), § 291d (`NOR40234153`, in `Einmalig291d`, über `Einmalig291d.auszahlung291d`), § 292 Abs 2 (`NOR40187912`, in `Zusammenrechnung292`, über `Zusammenrechnung292.voraussetzungAbs2Nach292` und `Zusammenrechnung292.anordnung292`), § 292g (`NOR40233798`, in `Drittschuldner292f`, über `Drittschuldner292f.antrag292g`), § 294 (`NOR40233800`, in `Pfaendung294`, über `Pfaendung294.bewirktAm294` und `Pfaendung294.gepfaendet294`), § 297 (`NOR40233802`, in `Pfaendung294`), § 300 Abs 2 und 3 (`NOR40237129`, in `Umfang299`, über `Umfang299.rangzeit300`), § 300a (`NOR40233807`) und § 301 Abs 1 Z 6 (`NOR40233823`) nur im Normtext und als Eingabe (Modul `Drittschuldnererklaerung300a`); ZPO §§ 125 und 126 (`NOR12020258`, `NOR40138482`, über `Saeumnis55a.fristEnde56`).

Zitate:
* **§ 303 EO:**
  * § 303 Abs 1: „Der Verwalter ist berechtigt, die gepfändete Forderung bis zur Höhe der vollstreckbaren Forderung samt dem vom Gericht zur Deckung der Entlohnung des Verwalters bestimmten Betrag geltend zu machen; ist kein Verwalter bestellt, so ist die gepfändete Geldforderung dem betreibenden Gläubiger nach Maßgabe des für ihn begründeten Pfandrechts bis zur Höhe der vollstreckbaren Forderung zur Einziehung zu überweisen.“
  * § 303 Abs 2 Satz 1: „Der Verwalter ist berechtigt, bei beschränkt pfändbaren Forderungen auch den unpfändbaren Teil des Bezugs geltend zu machen und Bezüge zusammenzurechnen, wenn dies im Interesse der Parteien ist.“
  * § 303 Abs 2 Satz 2: „Der Verwalter hat die Parteien davon zu verständigen und den unpfändbaren Betrag jeweils unverzüglich, längstens innerhalb von drei Tagen ab Einlangen des Betrags, dem Verpflichteten zu zahlen.“
  * § 303 Abs 2 Satz 3: „Der Drittschuldner hat dem Verwalter die zur Berechnung des unpfändbaren Freibetrags erforderlichen Auskünfte zu erteilen.“
  * § 303 Abs 3: „Ein Interesse der Parteien im Sinn des Abs. 2 liegt insbesondere dann nicht vor, wenn der Drittschuldner häufig mit Exekutionen auf die Bezüge seiner Arbeitnehmer befasst ist und die Berechnung durch den Verwalter nicht angeregt hat (§ 301 Abs. 1 Z 6), außer es liegt ein Fall der Zusammenrechnung nach § 292 Abs. 2 vor.“
* **§ 304 EO:**
  * § 304 Satz 1: „Wurde die Forderungsexekution im vereinfachten Bewilligungsverfahren bewilligt, so darf an den betreibenden Gläubiger erst vier Wochen nach Zustellung des Zahlungsverbots an den Drittschuldner geleistet oder der Betrag hinterlegt werden.“
  * § 304 Satz 2: „Dies ist dem Drittschuldner bekanntzugeben.“
  * § 304 Satz 3: „Der Drittschuldner kann mit der Leistung oder Hinterlegung bis zum nächsten Auszahlungstermin zuwarten, nicht jedoch länger als 8 Wochen.“
* **§ 305 EO:**
  * § 305 Abs 1: „Die Überweisung geschieht durch Zustellung des die Überweisung aussprechenden Beschlusses an den Drittschuldner.“
  * § 305 Abs 2: „§§ 297 und 300 Abs. 2 und 3 gelten für die dort genannten Forderungen gegen eine juristische Person des öffentlichen Rechts auch für den Überweisungsbeschluss.“
* **§ 306 EO:**
  * § 306 Abs 1 Satz 1: „Der Verpflichtete hat dem Verwalter oder dem betreibenden Gläubiger, dem die Forderung überwiesen wurde, die zur Geltendmachung der Forderung nötigen Auskünfte zu erteilen und ihm die über die Forderung vorhandenen Urkunden herauszugeben.“
  * § 306 Abs 1 Satz 2: „Wenn sich die Überweisung auf einen Teil der gepfändeten Forderung beschränkt, hat der Gläubiger auf Antrag für die Rückstellung der die ganze Forderung betreffenden Urkunden Sicherheit zu leisten.“
  * § 306 Abs 2: „Die erfolgte Überweisung ist vom Gericht auf den dem Gläubiger ausgefolgten Urkunden ersichtlich zu machen.“
* **§ 307 EO:**
  * § 307 Abs 1 Satz 1: „Wird die Forderung, deren Pfändung und Überweisung, wenn auch vorbehaltlich früher erworbener Rechte Dritter, ausgesprochen wurde, nicht nur vom betreibenden Gläubiger, sondern auch von anderen Personen in Anspruch genommen, so ist bei Vorliegen einer unklaren Sach- oder Rechtslage der Drittschuldner befugt und auf Antrag eines Gläubigers verpflichtet, den Betrag der Forderung samt Nebengebühren nach Maßgabe ihrer Fälligkeit zugunsten aller dieser Personen beim Exekutionsgericht zu hinterlegen.“
  * § 307 Abs 1 Satz 2: „Über einen solchen Antrag ist nach Einvernehmung des Drittschuldners (§ 55 Abs. 1) durch Beschluss zu entscheiden.“
  * § 307 Abs 2 Satz 1: „Die gerichtlich erlegten Beträge sind zu verteilen.“
  * § 307 Abs 2 Satz 2: „Hiefür gelten §§ 285 bis 287 mit der Maßgabe, dass unter Gläubiger nicht nur betreibende Gläubiger, sondern auch solche zu verstehen sind, die in § 300a genannte Rechte an der Forderung haben.“
  * § 307 Abs 3: „Falls wegen Bezahlung der Forderung gegen den Drittschuldner Klagen anhängig gemacht wurden, kann dieser nach Bewirkung des Erlages beim Prozessgericht beantragen, aus dem Rechtsstreite entlassen zu werden.“
  * § 307 Abs 4: „Die Befugnis des Drittschuldners nach Abs. 1 besteht soweit nicht, als ihm ein Antragsrecht nach § 292g zusteht.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 303 (12 Treffer), § 304 (4 Treffer), § 305 (3 Treffer), § 306 (10 Treffer), § 307 (67 Treffer); zu §§ 303 und 307 sind nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: keine. Die Treffer zu §§ 304 und 305 und ein Teil derer zu §§ 303 und 306 betreffen frühere Fassungen mit anderer Gliederung. Rechtssätze im Wortlaut:
* § 303, OGH **RS0003969** (`ECLI:AT:OGH0002:1952:RS0003969`, 2Ob16/52; 3Ob264/55; 2Ob524/37; 3Ob30/52; 3Ob630/54; 8Ob275/64 (8Ob276/64); 5Ob313/66; 1Ob119/71; 3Ob53/74; 2Ob542/83; 7Ob278/99d; 6Ob113/02i; 3Ob295/03h; 6Ob89/03m; 7Ob102/18b; 2019-03-20): »Die Pfändung einer Forderung ohne Überweisung schließt eine Klage des Verpflichteten auf gerichtlichen Erlag nicht aus. Nach Überweisung der Forderung kann der Verpflichtete immer noch den über die einzutreibende Forderung hinausgehenden Teil der gepfändeten Forderung einklagen.« Einordnung: Klage des Verpflichteten auf den Überschuss; begründet hier das ‚bis zur Höhe‘ in `umfang303` (darüber ausgeschlossen für den Einzieher); die Klage selbst in `Verwalter308.klageNach308`.
* § 303, OGH **RS0003833** (`ECLI:AT:OGH0002:1992:RS0003833`, 2Ob38/92; 3Ob204/05d; 2006-06-27): »Bevor eine Einstellung der Exekution erfolgt, gelten die Pfändung und die Überweisung für den Drittschuldner als aufrecht. Solange Zahlungsverbot und Überweisungsbeschluss wirksam bestehen, muss der Drittschuldner dem Überweisungsgläubiger zahlen.« Einordnung: Wirkung der Überweisung bis zur Einstellung (Zahlung an den Überweisungsgläubiger); keine Stelle dieses Moduls: nicht modelliert.
* § 303, OGH **RS0000280** (`ECLI:AT:OGH0002:1969:RS0000280`, 3Ob127/69; 3Ob311/04p (3Ob312/04k); 2005-07-27): »Ist die Verpflichtung zur Leistung der betriebenen Forderung von der Erbringung oder Sicherstellung einer Zug um Zug zu erbringenden Gegenleistung abhängig, so ist zwar die Forderungsexekution mit einem auf die Zug-um-Zug-Leistung hinweisenden Beisatz zu bewilligen, die Bewilligung der Überweisung ist jedoch bis zur Erbringung oder Sicherstellung der Gegenleistung vorzubehalten.« Einordnung: **Einschränkung** (siehe Spannungen): `ueberweisungNach303` mit offener Gegenleistung.
* § 303, OGH **RS0061776** (`ECLI:AT:OGH0002:1994:RS0061776`, 3Ob191/94; 3Ob311/04p (3Ob312/04k); 2005-07-27): »Ein Exekutionsantrag auf Pfändung einer Geldforderung ist nicht deshalb abzuweisen, weil ein Überweisungsantrag nicht gestellt wurde.« Einordnung: Pfändung ohne Überweisungsantrag zulässig; betrifft die Bewilligung der Pfändung (§ 294): nicht modelliert.
* § 303, OGH **RS0116629** (`ECLI:AT:OGH0002:2002:RS0116629`, 3Ob264/01x; 2002-06-26): »Überweisung einer gepfändeten Forderung an nachrangige betreibenden Parteien ist auch im Umfang der bereits erfolgten Überweisung zulässig. Anders als die Überweisung an Zahlungsstatt, die die Wirkung einer Zession hat und damit nachrangige Pfändungspfandrechte in ihrem Umfang zum Erlöschen bringt, stehen dem Fortbestehen von Pfändungspfandrechten und Überweisungen bis zur tatsächlichen Einziehung keine Hindernisse entgegen.« Einordnung: Überweisung an Zahlungs statt nennt der geltende Text nicht: `art303` gibt dafür ‚nicht geregelt‘; mehrfache Überweisung an nachrangige Gläubiger nicht modelliert.
* § 303, OGH **RS0004015** (`ECLI:AT:OGH0002:1984:RS0004015`, 3Ob34/84; 1984-04-25): »Die bisher unterbliebene Zustellung des Zahlungsverbotes hindert jedoch nicht die Entscheidung über den - mit dem Ansuchen um Bewilligung der Pfändung verbundenen - Antrag auf Überweisung, wenn ein Auftrag an den Drittschuldner im Sinne des § 301 EO nicht beantragt wurde (§ 303 Abs 3, Heller-Berger-Stix, 2187). Die Überweisung einer Forderung setzt den Eintritt der Rechtskraft der Pfändungsbewilligung nicht voraus.« Einordnung: Bezieht sich auf § 303 Abs 3 einer früheren Fassung (Einvernehmung, Rechtskraft der Pfändung): nicht modelliert (frühere Fassung).
* § 303, OGH **RS0004009** (`ECLI:AT:OGH0002:1977:RS0004009`, 3Ob73/77; 1Ob558/78; 7Ob696/79; 1979-12-06): »Inländern ist die Übernahme von Geldverpflichtungen aus sonstigen eigenen Schuldverpflichtungen, die nicht zum Zweck von Kapitalsübertragungen übernommen werden, generell bewilligt. Als sonstige Schuldverpflichtungen, sogenannte invisibles, gelten die im Annex A zum Lieberalisierungskodex der OECD für laufende unsichtbare Transaktionen angeführten Zahlungstitel des Dienstleistungsverkehrs wie zB Honorare, Löhne, Gehälter und Pensionen.« Einordnung: Devisenrecht: nicht modelliert.
* § 303, OGH **RS0003961** (`ECLI:AT:OGH0002:1977:RS0003961`, 3Ob73/77; 1977-09-20): »Die Überweisung zur Einziehung als gerichtlicher Akt ist nicht als Verfügung eines Devisenausländers (betreibender Gläubiger) anzusehen.« Einordnung: Devisenrecht: nicht modelliert.
* § 303, OGH **RS0003977** (`ECLI:AT:OGH0002:1976:RS0003977`, 3Ob40/76; 1976-06-01): »1. Die Zulässigkeit der Pfändung und der Überweisung einer gepfändeten (bzw zu pfändenden) Geldforderung sind devisenrechtliche verschieden zu beurteilen. 2. Wegen Nichtbeachtung der Bestimmung des § 22 Abs 2 DevG (vom Gericht vor Fassung des Überweisungsbeschlusses auf Grund des Exekutiongsantrages zu pfrüfende devisenrechtliche Zulässigkeit) kann gegen den Überweisungsbeschluß auch dann Rekurs erhoben werden, wenn dieser mit der Pfändung vollkommen übereinstimmt.« Einordnung: Devisenrecht: nicht modelliert.
* § 303, OGH **RS0001951** (`ECLI:AT:OGH0002:1976:RS0001951`, 3Ob49/76; 1976-05-18): »Das Exekutionsbewilligungsgericht hat grundsätzlich nicht zu prüfen, ob eine Exekution durch Pfändung und Überweisung von Geldforderungen "ins Leere" geht. Es ist vielmehr sogar die Überweisung einer gepfändeten Forderung - allenfalls nach Einvernahme der Beteiligten im Sinne des § 303 Abs 3 EO - zu bewilligen, falls der Drittschuldner in seiner Äußerung behauptet, daß der Verpflichtete ihm gegenüber keine Forderung besitzt, weil der betreibende Partei die Beurteilung vorbehalten bleiben muß, ob die Behauptung des Drittschuldners zutrifft.« Einordnung: Prüfung bei der Bewilligung, § 303 Abs 3 einer früheren Fassung: nicht modelliert (frühere Fassung).
* § 304 und § 306, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Form einer Sicherheit (Bankgarantie); für § 306 Abs 1 Satz 2 (`sicherheit306`) ist die Form keine Eingabe: nicht modelliert. Unter § 304 nach früherer Gliederung.
* § 304, OGH **RS0001483** (`ECLI:AT:OGH0002:1987:RS0001483`, 3Ob33/87; 1987-06-17): »Wurde eine Forderung aus einer Lebensversicherungspolizze gepfändet, kann die Exekution nach § 39 Abs 1 Z 6 EO bei Nichterlag der Sicherheit nach § 304 Abs 1 EO nur eingestellt werden, wenn der betreibende Gläubiger auch dem Auftrag, die Bestellung eines Einziehungskurators nach § 314 Abs 1 EO zu beantragen, nicht nachgekommen ist.« Einordnung: Lebensversicherung, § 304 Abs 1 einer früheren Fassung: nicht modelliert (frühere Fassung).
* § 304, OGH **RS0003912** (`ECLI:AT:OGH0002:1987:RS0003912`, 3Ob33/87; 1987-06-17): »Die Überweisung der Rechte aus der gepfändeten Lebensversicherungspolizze ist nur im Gesamtbetrag der gepfändeten Forderung zulässig. Die Ausstellung einer nur zur Vornahme der Kündigung und Behebung des Rückkaufwertes ermächtigenden Übertragungserklärung ist daher nicht möglich.« Einordnung: Lebensversicherung, Überweisung nur im Gesamtbetrag (frühere Fassung): nicht modelliert (frühere Fassung).
* § 304 und § 305, OGH **RS0004047** (`ECLI:AT:OGH0002:1937:RS0004047`, 1Ob229/37; 1937-03-10): »Wurde eine Forderung des Verpflichteten gegen den Drittschuldner entgegen der Vorschrift des § 305 Abs 3 EO mehreren betreibenden Gläubigern zur Einziehung überwiesen - sei es infolge eines Versehens des bewilligenden Gerichtes, sei es infolge der Verschiedenheit der bewilligenden Gerichte - so ist eine solche Überweisung weder nichtig noch unwirksam. Wird nicht das Verfahren nach § 304 Abs 2 EO eingeleitet und kein Antrag nach § 307 Abs 1 EO gestellt, so kann jeder Überweisungsgläubiger die überwiesene Forderung gegen den Drittschuldner einklagen (§ 308 EO). Reicht die überwiesene Forderung nicht zur Befriedigung aller Überweisungsgläubiger, so ist der beklagte Drittschuldner trotz des Begehrens auf Zahlung zum gerichtlichen Erlage zu verurteilen, welchem Urteil die Bestimmung des § 405 ZPO nicht entgegensteht.« Einordnung: Mehrfache Überweisung entgegen § 305 Abs 3 einer früheren Fassung, Verfahren nach § 304 Abs 2 alt: nicht modelliert (frühere Fassung). Der Hinweis auf § 307 Abs 1 bestätigt die Hinterlegung bei mehreren Ansprechern (`befugnis307`).
* § 305, OGH **RS0003989** (`ECLI:AT:OGH0002:1987:RS0003989`, 9ObA22/87; 1987-09-02): »Solange die Priorität genießende Überweisung der Forderung des Verpflichteten nicht aufgehoben wurde, hat der Drittschuldner ungeachtet eines außergerichtlichen "Pfandrangtausches" der Überweisungsgläubiger an den zuvorkommenen betreibenden Gläubiger zu leisten.« Einordnung: Vorrang der früheren Überweisung (Rang nach dem Zeitpunkt, `Umfang299.rangzeit300` über § 305 Abs 2); ein außergerichtlicher Rangtausch ist keine Eingabe: nicht modelliert.
* § 305, OGH **RS0003885** (`ECLI:AT:OGH0002:1986:RS0003885`, 3Ob133/85; 1986-02-12): »Die Verwertung eines gemäß § 296 EO gepfändeten Sparbuches geschieht entweder dadurch, daß das Exekutionsgericht das Vollstreckungsorgan im Sinne des § 297 Abs 2 EO ermächtigt, die fällige Forderung aus dem Sparbuch einzuziehen (zulässig nur bei Gefahr im Verzuge), oder daß die Forderung im Sinne des § 305 Abs 1 EO der betreibenden Partei durch Übergabe des Sparbuches mit zumindest in der Regel nötigem Anschluß einer Übertragungserklärung überwiesen wird.« Einordnung: Sparbuch, Überweisung durch Übergabe nach § 305 Abs 1 einer früheren Fassung: nicht modelliert (frühere Fassung).
* § 306, OGH **RS0135402** (`ECLI:AT:OGH0002:2025:RS0135402`, 3Ob21/25x; 2025-02-26): »Der Verpflichtete hat dem Verwalter bzw dem Betreibenden sämtliche zur überwiesenen Forderung vorhandenen Urkunden herauszugeben. Eine Prüfung der Notwendigkeit der konkreten Urkunden kann mangels Kenntnis ihres genauen Inhalts höchstens abstrakt erfolgen.« Einordnung: Bestätigt `pflicht306`: jede vorhandene Urkunde ist herauszugeben, ohne Prüfung der Notwendigkeit.
* § 306, OGH **RS0135334** (`ECLI:AT:OGH0002:2025:RS0135334`, 3Ob24/25p; 2025-02-26): »Die Bewilligung der Hilfsexekution im Rahmen des Forderungsexekutionsverfahrens erfordert einen (detaillierten) Antrag des Betreibenden, der allerdings erst dann gestellt werden kann, wenn der Verpflichtete seine Mitwirkungspflicht verletzt hat. Für eine gerichtliche Aufforderung ohne gleichzeitige exekutive Maßnahmen an den Verpflichteten, Auskünfte zu erteilen und Urkunden herauszugeben, fehlt eine gesetzliche Grundlage.« Einordnung: Durchsetzung der Pflichten des § 306 durch Hilfsexekution auf Antrag; eine bloße gerichtliche Aufforderung hat keine Grundlage. Durchsetzung nicht modelliert.
* § 306, OGH **RS0119285** (`ECLI:AT:OGH0002:2004:RS0119285`, 3Ob64/04i; 2004-07-21): »Bei der Exekution auf die Gesamtrechte des verpflichteten Gesellschafters/Geschäftsführers aus seinem Geschäftsanteil an einer Gesellschaft mbH, somit auf andere Vermögenswerte iSd §§ 331 ff EO, und der Weigerung des Verpflichteten, die vor Verwertung durch Verkauf für die Schätzung der gepfändeten Geschäftsanteile erforderlichen Unterlagen zur Bewertung der Geschäftsanteile herauszugeben, ist entgegen der Lehre (Oberhammer in Angst, EO, § 332 Rz 2; Höllwerth in Burgstaller/Deixler-Hübner, EO, § 346 Rz 8) die Erzwingung der Herausgabe der notwendigen Urkunden nicht analog §§ 306, 346 f EO über Antrag, sondern nach vorangehender Beschlussfassung über die Herausgabepflicht von Amts wegen vorzunehmen, ohne dass es einer entsprechenden Antragstellung des Betreibenden bedürfte.« Einordnung: Exekution auf andere Vermögensrechte (§§ 331 ff): nicht modelliert.
* § 306, OGH **RS0004057** (`ECLI:AT:OGH0002:1959:RS0004057`, 3Ob384/59; 8Ob554/83; 1983-12-15): »Exekution gegen Drittschuldner auf Grund eines zwischen Verpflichteten und Drittschuldner abgeschlossenen Vergleiches.« Einordnung: Exekution gegen den Drittschuldner aus einem Vergleich: nicht modelliert.
* § 306, OGH **RS0004053** (`ECLI:AT:OGH0002:1980:RS0004053`, 1Ob654/80; 1980-09-17): »Nach § 306 Abs 1 EO hat der Verpflichtete dem betreibenden Gläubiger, dem die Forderung überwiesen wurde, unter anderem die über die Forderung vorhandenen Urkunden herauszugeben. Gibt er solche Urkunden nicht heraus, kann gegen ihn auf Antrag des betreibenden Gläubigers im Wege der Exekution (§§ 346, 347 EO) die Ausfolgung erwirkt werden; der Antrag ist beim Exekutionsgericht zu stellen (§ 306 Abs 2 EO) und wird im Akt über die Forderungsexekution erledigt (Heller-Berger-Stix 2196).« Einordnung: Durchsetzung der Herausgabe (§§ 346, 347), Antrag nach § 306 Abs 2 einer früheren Fassung: nicht modelliert.
* § 306, OGH **RS0004062** (`ECLI:AT:OGH0002:1976:RS0004062`, 7Ob510/76; 1976-02-12): »Der Verpflichtete haftet für den Schaden, der dem betreibenden Gläubiger durch die Verweigerung der Auskunft nach § 306 Abs 1 EO entsteht.« Einordnung: Schadenersatz für verweigerte Auskunft; § 306 nennt keine Haftung: nicht modelliert.
* § 306, OGH **RS0004031** (`ECLI:AT:OGH0002:1938:RS0004031`, 1Ob561/38; 3Ob123/73; 1973-10-09): »Zur Erklärungspflicht des Drittschuldners.« Einordnung: Erklärungspflicht des Drittschuldners (heute § 301, Modul `Drittschuldnererklaerung300a`); hier nicht modelliert.
* § 306, OGH **RS0004056** (`ECLI:AT:OGH0002:1968:RS0004056`, 3Ob68/68 (3Ob69/68); 1968-06-26): »Im Wege einer Exekution nach § 328 EO kann nicht mit Erfolg die Pfändung und Überweisung eines Anspruchs auf Ausfolgung von Vertragsurkunden beantragt werden.« Einordnung: Exekution nach § 328: nicht modelliert.
* § 306, OGH **RS0000630** (`ECLI:AT:OGH0002:1926:RS0000630`, 3Ob821/26; 1926-10-26): »Die Zuständigkeitsbestimmung des § 17 Abs 2 EO findet keine Anwendung auf Klagen nach § 306 Abs 2 EO gegen den Dritten auf Urkundenausfolgung.« Einordnung: Zuständigkeit für Klagen nach § 306 Abs 2 einer früheren Fassung: nicht modelliert (frühere Fassung).
* § 307, OGH **RS0110882** (`ECLI:AT:OGH0002:1998:RS0110882`, 4Ob218/98g (4Ob219/98d); 2Ob182/99z; 7Ob266/98p; 6Ob94/99p; 5Ob32/00t; 1Ob137/01f; 1Ob322/01m; 1Ob179/02h; 6Ob308/02s; 3Ob255/03a; 9Ob101/06b; 4Ob23/07x; 1Ob78/09s; 8Ob71/09p; 7Ob235/10z; 6Ob71/11a; 4Ob119/11w; 1Ob178/11z; 4Ob206/11i; 7Ob51/14x; 7Ob219/15d; 1Ob125/24z; 7Ob94/25m; 6Ob182/25w; 9Ob7/26h; 9Ob135/25f; 2Ob13/26i; 8Ob33/26z; 2Ob8/26d; 2Ob218/25k; 2Ob212/25b; 7Ob11/26g; 7Ob223/25g (7Ob224/25d); 3Ob106/26y; 10Ob8/26p; 8Ob171/25t (8Ob172/25i); 4Ob1/26i (4Ob2/26m); 8Ob4/26k (8Ob5/26g); 1Ob47/26g; 2026-07-20): »Die Rechtsmittellegitimation und Beschwer des Erlagsgegners ist daher zu bejahen, wenn der Erlag zugunsten mehrerer Erlagsgegner erfolgt. Das gilt umso mehr, wenn der Annahmebeschluss durch Nennung weiterer Erlagsgegner ergänzt wird.« Einordnung: Rechtsmittel des Erlagsgegners: nicht modelliert.
* § 307, OGH **RS0001098** (`ECLI:AT:OGH0002:1987:RS0001098`, 3Ob12/87; 3Ob233/00m; 3Ob96/13h; 3Ob206/15p; 3Ob87/26d; 2026-06-23): »Eine Forderungsexekution ist nicht schon beendet, wenn der Drittschuldner die gepfändete Forderung gemäß den §§ 307 EO, 1425 ABGB gerichtlich erlegt hat, sondern erst dann, wenn dieser Erlagsbetrag der betreibenden Partei ausgefolgt wurde.« Einordnung: Ende der Exekution erst mit Ausfolgung des Erlags; keine Stelle dieses Moduls: nicht modelliert.
* § 307, OGH **RS0003845** (`ECLI:AT:OGH0002:1972:RS0003845`, 6Ob131/71; 1Ob96/72; 1Ob753/76; 6Ob582/77; 3Ob131/85; 4Ob1506/89; 6Ob508/93; 4Ob2328/96y; 7Ob2368/96b; 7Ob315/98v; 7Ob2/99s; 2Ob299/99f; 6Ob26/00t; 7Ob261/00h; 6Ob280/00w; 8Ob48/00t; 1Ob112/01d; 1Ob201/01t; 17Ob4/22w; 2022-03-25): »1.) Die zwangsweise Geldabnahme iS des § 261 EO oder die aus Anlass einer Pfändung geleistete Zahlung des Verpflichteten ist nicht nach § 30 Abs 1 Z 1 KO anfechtbar. 2.) Die bloße Erwerbung eines exekutiven Pfandrechtes oder Befriedigungsrechtes zur Hereinbringung einer Geldforderung ist eine inkongruente Deckung iS des § 30 Abs 1 Z 1 KO. 3.) Die Zuweisung auf Grund eines Verteilungsbeschlusses ist der Zahlung des Verpflichteten gleichzuhalten. Sie ist dann nicht nach § 30 Abs 1 Z 1 KO anfechtbar, wenn der Verteilungsbeschluss vor Eintritt der Rechtswirkungen der Konkurseröffnung gefasst wurde und in der Folge rechtskräftig geworden ist; in diesem Fall gilt die Zahlung auf Grund des in Rechtskraft erwachsenen Verteilungsbeschlusses als mit der Fassung des Verteilungsbeschlusses geleistet.« Einordnung: Insolvenzanfechtung: nicht modelliert.
* § 307, OGH **RS0112383** (`ECLI:AT:OGH0002:1999:RS0112383`, 9ObA105/99b; 4Ob146/18a; 2018-08-23): »Ein gerichtlicher Erlag nach § 1425 ABGB - § 307 EO stellt einen besonderen Anwendungsfall dieser Bestimmung dar, jedoch mit der Ausnahme, daß es einer Gläubigerverständigung nicht bedarf - hat schuldbefreiende Wirkung. Gerade die schuldbefreiende Wirkung bedingt es aber, daß ein Mindestmaß an Formstrenge eingehalten wird, und vom Erlagsantrag daher gefordert werden muß, daß Zweifel über den vom Erleger anzugebenden Erlagszweck möglichst ausgeschlossen werden.« Einordnung: Schuldbefreiende Wirkung des Erlags und Formstrenge des Erlagsantrags: nicht modelliert.
* § 307, OGH **RS0128306** (`ECLI:AT:OGH0002:2012:RS0128306`, 3Ob121/12h; 3Ob3/18i; 2018-04-25): »Es muss also die Prämisse eines gerichtlichen Verteilungsverfahrens nicht mehr unbestritten sein oder aufgrund eines Urteils feststehen, dass die den Erlag verursachende und im Exekutionsverfahren überwiesene Forderung tatsächlich zum Vermögen des Verpflichteten gehört. Die Frage, wer Gläubiger der gepfändeten Forderung ist, muss Gegenstand des Verteilungsverfahrens nach § 307 Abs 2 EO sein. Daher sind - neben dem Verpflichteten - auch alle nach der Aktenlage als Gläubiger in Frage kommende Personen zur von Amts wegen anzuberaumenden (§ 285 Abs 3 EO) Verteilungstagsatzung zu laden; die Aktenlage bildet in diesem Verfahrensstadium vor allem der Erlagsantrag.« Einordnung: Im Verteilungsverfahren ist zu klären, wem die Forderung zusteht; der Verpflichtete ist zu laden: bestätigt `ladung307` (`Beteiligter307.verpflichteter`).
* § 307, OGH **RS0003344** (`ECLI:AT:OGH0002:1980:RS0003344`, 3Ob75/80; 1Ob222/13y; 2014-02-27): »Das Rechtsverhältnis kraft dessen das Gericht (bzw. der Staat durch das Gericht) das Meistbot verwahrt, ist kein privatrechtliches, sondern ein öffentlich-rechtliches. Denn die Verwahrung erfolgt kraft des Gesetzes und nicht kraft eines Privatrechtsgeschäftes und nicht um ihrer selbst, also eines privaten Zweckes willen, sondern nur zum Zwecke der Verteilung an die Anspruchsberechtigten, also behufs Erfüllung einer öffentlich-rechtlichen Pflicht.« Einordnung: Rechtsnatur der Verwahrung: nicht modelliert.
* § 307, OGH **RS0003317** (`ECLI:AT:OGH0002:1974:RS0003317`, 3Ob145/74; 3Ob34/84; 4Ob502/85; 3Ob143/07m; 3Ob156/13g; 2014-02-19): »Bei Pfändung der dem Verpflichteten zustehender Hyperocha kommt dem Exekutionsgericht als zur Durchführung des Verteilungsverfahrens und als für die Verwahrung des Meistbots zuständigem Verwahrschaftsgericht nach § 310 Geo die Stellung eines Drittschuldners zu. Als solches hat es Parteienstellung kraft dieser Bestimmung, obgleich es sonst keine Rechtspersönlichkeit besitzt. In dieser Rechtsstellung stehen ihm alle Rechte und Pflichten eines Drittschuldners zu, wenngleich etwaige Haftungsansprüche bei Pflichtverletzungen nur gegen den Rechtsträger, die Republik Österreich, geltend gemacht werden könnten.« Einordnung: Gericht als Drittschuldner bei Pfändung der Hyperocha: nicht modelliert.
* § 307, OGH **RS0004176** (`ECLI:AT:OGH0002:1988:RS0004176`, 3Ob25/88; 3Ob17/92; 3Ob255/03a; 3Ob168/10t; 3Ob164/11f; 2011-10-12): »Weder der Verpflichtete noch sonst ein Beteiligter können die Annahme des vom Drittschuldner erlegten Betrages zu Gericht mit Rekurs bekämpfen, weil dadurch ihre Rechte nicht berührt werden.« Einordnung: Kein Rekurs gegen die Annahme des Erlags: nicht modelliert.
* § 307, OGH **RS0002281** (`ECLI:AT:OGH0002:1956:RS0002281`, 7Ob72/56; 3Ob168/10t; 3Ob164/11f; 2011-10-12): »Der Entschluss des Drittschuldners zum Erlag nach § 307 EO kann in aller Regel nicht Gegenstand eines Rechtsmittels werden. Nur wenn das Exekutionsgericht seinen Erlag beschlussmäßig zurückwies, könnte im Rekursverfahren geprüft werden, ob der Drittschuldner zum Erlag tatsächlich befugt ist. Auch der Beschluss des Verwahrschaftsgerichtes auf Erlag beim Exekutionsgericht ist im Rechtsmittelverfahren nicht bekämpfbar.« Einordnung: Rechtsmittel gegen den Erlag: nicht modelliert.
* § 307, OGH **RS0002256** (`ECLI:AT:OGH0002:1971:RS0002256`, 3Ob50/71; 3Ob17/92; 3Ob226/08v; 2008-11-19): »Zurückweisung des Rekurses des Verpflichteten gegen den Auftrag des Exekutionsgerichtes an den Drittschuldner, die gepfändete Forderung gemäß § 307 EO wegen Mehrheit der betreibenden Gläubiger zu erlegen, mangels Rechtsschutzinteresses.« Einordnung: Rechtsmittel gegen den Auftrag zum Erlag: nicht modelliert.

## Spannungen

### Überweisung bei Zug-um-Zug-Titel
**Art:** Einschränkung

**Wortlaut:** § 303 Abs 1 EO (`NOR40233824`): „ist kein Verwalter bestellt, so ist die gepfändete Geldforderung dem betreibenden Gläubiger nach Maßgabe des für ihn begründeten Pfandrechts bis zur Höhe der vollstreckbaren Forderung zur Einziehung zu überweisen“

**Rechtsprechung:** OGH RS0000280, 3Ob311/04p, 2005-07-27: »Ist die Verpflichtung zur Leistung der betriebenen Forderung von der Erbringung oder Sicherstellung einer Zug um Zug zu erbringenden Gegenleistung abhängig, so ist zwar die Forderungsexekution mit einem auf die Zug-um-Zug-Leistung hinweisenden Beisatz zu bewilligen, die Bewilligung der Überweisung ist jedoch bis zur Erbringung oder Sicherstellung der Gegenleistung vorzubehalten.«

**Modell:** `ueberweisungNach303` gibt nach dem Wortlaut die Pflicht wie `berechtigt303`, nach der Rechtsprechung bei offener Gegenleistung ausgeschlossen (vorbehalten); `ueberweisung303` gibt dort offen (`ueberweisung303_beispiele`). `berechtigt303` selbst bleibt beim Wortlaut (gemeinsamer Baustein).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚ein Fall der Zusammenrechnung nach § 292 Abs. 2‘ (§ 303 Abs 3):** ob die Voraussetzung des § 292 Abs 2 genügt oder die Pflicht zur Anordnung gemeint ist. Lesart `Lesart303` als Eingabe von `interesseNach303`; `interesse303` gibt offen, wo die Lesarten abweichen (`fall303_beispiele`).
* **‚längstens innerhalb von drei Tagen ab Einlangen‘ (§ 303 Abs 2 Satz 2):** ob der Tag des Einlangens mitzählt. Zählweise `Zaehlung303` als Eingabe von `zahlungsfristEnde303`; ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (materielle Frist, `Fristart78`); `zahlungRechtzeitig303` nimmt beide Zählweisen (`zahlung303_feiertag`).
* **‚nicht jedoch länger als 8 Wochen‘ (§ 304 Satz 3):** ab der Zustellung oder ab dem Ende der vier Wochen. Lesart `Lesart304`; `zuwarten304` gibt offen, wo die Lesarten abweichen (`zuwarten304_feiertag`).
* **‚vier Wochen nach Zustellung des Zahlungsverbots‘ (§ 304 Satz 1), ‚durch Zustellung des … Beschlusses‘ (§ 305 Abs 1):** ob eine Weiterleitung (Konzern, nicht anweisende Stelle) als Zustellung zählt, wie in § 294 (`Pfaendung294.Lesart294`); `sperre304` und `ueberwiesen305` nehmen beide Lesarten.
* **Überweisung an Zahlungs statt:** nennt der geltende Text nicht (OGH RS0116629 spricht von ihr); `art303` gibt ‚nicht geregelt‘. Die Fassungsgeschichte ist nicht gelesen.

## Befunde

* **§ 303 Abs 1 und § 289 (`berechtigt303_weg289`, `berechtigt303_weg289_glaeubiger`):** Für jeden Antrag rechnen § 303 Abs 1 und `Forderungen289.weg289` beide Wege gleich: die Einziehung durch den Verwalter und die Überweisung an den Gläubiger. Ist ein Verwalter zu bestellen, regeln beide die Überweisung nicht; sie geht dann nur auf Antrag nach § 308 Abs 4 (`Verwalter308.ueberweisung308`, `Verwalter308.ueberweisung308_ergaenzt303`). Bis zum Review-Fix gab `weg289` hier ‚besteht‘ und widersprach damit § 308 Abs 4; `weg289` ist berichtigt.
* **§ 303 Abs 1 (`umfang303_hoechstens`):** Für alle Eingaben ist ein Betrag, den der Gläubiger nach `umfang303` einziehen darf, höchstens die vollstreckbare Forderung.
* **§ 303 Abs 3 (`interesse303_abs3`):** Für jede Wertung des Interesses: Ist der Drittschuldner häufig befasst, hat er nicht angeregt und liegt nach keiner Lesart ein Fall des § 292 Abs 2 vor, fehlt das Interesse.
* **Fristen mit Feiertag (`zahlung303_feiertag`, `sperre304_grenzen`, `zuwarten304_feiertag`):** Einlangen am 5. 12. 2026: Ende am 7. 12. (mit erstem Tag) oder 9. 12. (ohne, verschoben vom Feiertag); Zustellung am 10. 11. 2026: Leistung bis 7. 12. gesperrt, am 8. 12. offen; Zustellung am 13. 10. 2026: acht Wochen fallen auf den 8. 12. (Feiertag) und enden am 9. 12.
* **§ 307 Abs 4 und § 292g (`befugnis307_abs4`):** Für jede Frage des § 292g Abs 1 und jede Wertung: Darf der Drittschuldner die Entscheidung nach § 292g Abs 3 beantragen, ist die Hinterlegungsbefugnis ausgeschlossen; die Pflicht auf Antrag eines Gläubigers bleibt.
* **§ 307 Abs 2 (`verteilung307_beispiel`):** Die Verteilung rechnet `Erloes282b.verteilung286`; erlegt 1 000 Euro, 200 Euro in Z 1, zweimal 500 Euro in Z 2: je 400 Euro in der zweiten Stufe.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = ‚besteht‘; ‚nur‘, ‚erst‘, ‚auf Antrag‘ als notwendige Bedingung = ‚ausgeschlossen‘ ohne sie; ‚bis zur Höhe‘ und ‚nicht jedoch länger‘ = ‚ausgeschlossen‘ darüber; Schweigen des Textes = ‚nicht geregelt‘. Bei `berechtigt303` (Verwalter), `befugnis303`, `befugnis307`, `entlassung307` heißt ‚besteht‘ Befugnis, sonst Pflicht.
* Tage als `KalenderTag`, Beträge in Cent. Bestellung des Verwalters, Überweisung, vereinfachtes Verfahren, Zugänge, Termine, Anträge, Klage und Erlag sind Tatsachen; Interesse der Parteien, Unverzüglichkeit, Erforderlichkeit der Auskunft, unklare Sach- oder Rechtslage und offene Gegenleistung sind Wertungen.
* Unmögliche Eingaben ergeben none: Zahlung vor dem Einlangen, Auszahlungstermin nicht nach der Zustellung, Leistung vor der Zustellung, ein Antrag nach § 289 auf nichts.
* Gesetzliche Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`); die Fristen des Verwalters (§ 303 Abs 2) und des Drittschuldners (§ 304 Satz 3) betreffen Zahlungen und sind materiell gerechnet (`Fristart78.Art78.materiell`).

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 136 Mutanten, 113 gültig, 99 getötet, 14 überlebt, 23 ungültig. Gegen die Überlebenden kamen `fall303_beispiele` (Lesarten des Falls nach § 292 Abs 2 einzeln und zusammen, offene Zugehörigkeit zum Katalog des § 290a) und Beispiele in `zuwarten304_feiertag` (Ende nach der Lesart ab der Sperre, Leistung am Tag der Zustellung) und `pflicht306_beispiele` (Urkunden an den Verwalter) dazu. Zweiter voller Lauf: 136 Mutanten, 113 gültig, 110 getötet, 3 überlebt, 23 ungültig. Die drei Überlebenden sind gleichwertig: Tausch der Argumente von `Wertung.und` (Kleene-Konjunktion, symmetrisch) in `interesseNach303`, `befugnis303` und `zahlungRechtzeitig303`. Nachlauf auf die danach ergänzten `ueberweisungNach303` und `ueberweisung303`: 5 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 1 ungültig.

**Review-Fix (Paket 17, Befunde 2, 3 und 7):** `zuwartenNach304` liest jetzt die Sperre des Satzes 1; `rolle303` (beide Rollen zugleich, `pflicht306_beispiele`) und `interesseNach303` (Interesse verneint, Fall der Zusammenrechnung liegt vor, `fall303_beispiele`) haben neue Beispiele. Nachlauf `--def zuwartenNach304 --def rolle303 --def interesseNach303` mit `-j 2`: 25 Mutanten, 20 gültig, 19 getötet, 1 überlebt, 5 ungültig. Überlebt nur der Tausch der Argumente von `Wertung.und` in `interesseNach303` (symmetrisch). Die Mutanten des Reviews (Verwalterrolle nur ohne Überweisung; Interesse übergangen) brechen jetzt `pflicht306_beispiele` bzw. `fall303_beispiele`.

Ohne gültigen Mutanten des Werkzeugs: `ueberwiesen305`, `verweis305`, `verteilung307`. Handmutanten (Kopien unter `~/scratch/eo/tmp-A17/hm`): `verweis305` mit ‚besteht‘ für private Drittschuldner und `ueberwiesen305` mit fest privatem Drittschuldner brechen `ueberwiesen305_beispiele`; `verteilung307` mit vertauschten Rangstufen der Z 1 und Z 2 bricht `verteilung307_beispiel`.

## Nicht modelliert

* ‚nach Maßgabe ihrer Fälligkeit‘ (§ 307 Abs 1 Satz 1): wann welcher Teil zu hinterlegen ist; das Modell fragt nur, ob hinterlegt werden darf oder muss.
* Wirkungen der Überweisung und des Erlags (Schuldbefreiung, Ende der Exekution, Rechtsmittel), Durchsetzung der Pflichten des § 306 und Haftung des Verpflichteten (siehe Rechtsprechung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 303, 304, 305, 306, 307 EO, OGH RS0000280, RS0135402, RS0128306 | `berechtigt303_weg289`, `umfang303_hoechstens`, `interesse303_abs3`, `zuwarten304_feiertag`, `befugnis307_abs4`

namespace AustrianLawLean.EO.Ueberweisung303

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)
open AustrianLawLean.EO.Forderungen289 (Antrag289 bestellung289 weg289 Anspruch290a beschraenkt290a)
open AustrianLawLean.EO.Pfaendung294 (Drittschuldner294 Zugang294 Lesart294 bewirktAm294 gepfaendet294)
open AustrianLawLean.EO.Zusammenrechnung292 (Bezug292 Antrag292)

/-! ## Gemeinsame Typen (auch für §§ 308 bis 315) -/

/-- Art der Überweisung einer gepfändeten Geldforderung: zur Einziehung (§ 303 Abs 1) oder an Zahlungs statt. -/
inductive Art303 where
  /-- Überweisung zur Einziehung (§ 303 Abs 1, § 308 Abs 1 Satz 3). -/
  | zurEinziehung
  /-- Überweisung an Zahlungs statt. -/
  | anZahlungsStatt
  deriving DecidableEq, Repr

/-- Wer die gepfändete Forderung einzieht: der Verwalter (§ 303 Abs 1 erster Halbsatz) oder der betreibende Gläubiger, dem sie überwiesen wurde (§ 303 Abs 1 zweiter Halbsatz, § 306 Abs 1, § 308 Abs 1). -/
inductive Einzieher303 where
  /-- Der Verwalter. -/
  | verwalter
  /-- Der betreibende Gläubiger, dem die Forderung überwiesen wurde. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- Ist die Person in der Rolle des Einziehers (§ 306 Abs 1, § 308 Abs 1 Satz 1)? Der Verwalter, wenn einer bestellt ist; der betreibende Gläubiger, wenn ihm die Forderung überwiesen wurde (Tatsachen). Beide Rollen können zugleich bestehen (§ 308 Abs 4). -/
def rolle303 (verwalterBestellt ueberwiesen : Bool) : Einzieher303 → Bool
  | .verwalter => verwalterBestellt
  | .glaeubiger => ueberwiesen

/-! ## Geltendmachung durch den Verwalter und Überweisung (§ 303 Abs 1) -/

/-- **§ 303 Abs 1:** Wer zieht die gepfändete Forderung ein? Ist ein Verwalter bestellt (Tatsache), ist er ‚berechtigt‘, sie geltend zu machen (Befugnis, `besteht`); ohne Verwalter gibt es keinen, der für ihn einzieht (`ausgeschlossen`, wie `Forderungen289.weg289`). Ist kein Verwalter bestellt, ist die Forderung dem betreibenden Gläubiger zur Einziehung zu überweisen (Pflicht des Gerichts, `besteht`); ist einer bestellt, sagt Abs 1 über eine Überweisung nichts (‚nicht geregelt‘; sie regelt § 308 Abs 4).
    * @key p303/abs1 -/
def berechtigt303 (verwalterBestellt : Bool) : Einzieher303 → Ausgang
  | .verwalter => if verwalterBestellt then .besteht else .ausgeschlossen
  | .glaeubiger => if verwalterBestellt then .nichtGeregelt else .besteht

/-- **§ 303 Abs 1 mit § 289 Abs 2:** `berechtigt303`, wobei der Verwalter bestellt ist, wenn nach dem Antrag einer zu bestellen ist (`Forderungen289.bestellung289`). Ein Antrag auf nichts: `none` wie dort.
    * @key p303/abs1 -/
def berechtigtNach289_303 (a : Antrag289) (e : Einzieher303) : Option Ausgang :=
  (bestellung289 a).map fun v => berechtigt303 (v == .besteht) e

/-- **§ 303 Abs 1 zweiter Halbsatz (je Sicht):** Ist dem betreibenden Gläubiger die Forderung zu überweisen? Nach dem Wortlaut wie `berechtigt303`. Nach der Rechtsprechung (OGH RS0000280) ist die Überweisung vorzubehalten, solange eine Zug um Zug zu erbringende Gegenleistung weder erbracht noch sichergestellt ist (Wertung): dann `ausgeschlossen`.
    * @key p303/abs1 -/
def ueberweisungNach303 (s : Sicht5b) (verwalterBestellt : Bool) (gegenleistungOffen : Wertung) : Ausgang :=
  match s, berechtigt303 verwalterBestellt .glaeubiger with
  | .rechtsprechung, .besteht =>
    match gegenleistungOffen with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  | _, x => x

/-- **§ 303 Abs 1 zweiter Halbsatz (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p303/abs1 -/
def ueberweisung303 (verwalterBestellt : Bool) (gegenleistungOffen : Wertung) : Ausgang :=
  Zustaendigkeit5b.beide5b (ueberweisungNach303 .wortlaut verwalterBestellt gegenleistungOffen)
    (ueberweisungNach303 .rechtsprechung verwalterBestellt gegenleistungOffen)

/-- **§ 303 Abs 1 zweiter Halbsatz (Art):** In welcher Art ist dem betreibenden Gläubiger zu überweisen? ‚zur Einziehung‘ wie `berechtigt303` für den Gläubiger. Eine Überweisung an Zahlungs statt nennt der geltende Text nicht (‚nicht geregelt‘, gleich ob ein Verwalter bestellt ist).
    * @key p303/abs1 -/
def art303 (verwalterBestellt : Bool) : Art303 → Ausgang
  | .zurEinziehung => berechtigt303 verwalterBestellt .glaeubiger
  | .anZahlungsStatt => .nichtGeregelt

/-- **§ 303 Abs 1 (Höchstbetrag, Cent):** Der Verwalter bis zur Höhe der vollstreckbaren Forderung samt dem vom Gericht zur Deckung seiner Entlohnung bestimmten Betrag; der betreibende Gläubiger bis zur Höhe der vollstreckbaren Forderung ‚nach Maßgabe des für ihn begründeten Pfandrechts‘ (Betrag, den sein Pfandrecht deckt): das Kleinere. Der Entlohnungsbetrag zählt nur beim Verwalter, der Pfandrechtsbetrag nur beim Gläubiger (Wortlaut).
    * @key p303/abs1 -/
def hoechstbetrag303 (e : Einzieher303) (vollstreckbar entlohnung pfandrecht : Nat) : Nat :=
  match e with
  | .verwalter => vollstreckbar + entlohnung
  | .glaeubiger => min vollstreckbar pfandrecht

/-- **§ 303 Abs 1 (Umfang):** Darf der Einzieher den Betrag (Cent) geltend machen, bzw. ist er dem Gläubiger zu überweisen? Zuerst die Rolle nach `berechtigt303`; ergibt sie `besteht`, gilt das bis zum Höchstbetrag (`hoechstbetrag303`), darüber ist es `ausgeschlossen` (‚bis zur Höhe‘; den Rest kann der Verpflichtete einklagen, OGH RS0003969).
    * @key p303/abs1 -/
def umfang303 (verwalterBestellt : Bool) (e : Einzieher303) (vollstreckbar entlohnung pfandrecht betrag : Nat) : Ausgang :=
  match berechtigt303 verwalterBestellt e with
  | .besteht => if betrag ≤ hoechstbetrag303 e vollstreckbar entlohnung pfandrecht then .besteht else .ausgeschlossen
  | x => x

/-! ## Unpfändbarer Teil und Zusammenrechnung durch den Verwalter (§ 303 Abs 2 und 3) -/

/-- Was ‚ein Fall der Zusammenrechnung nach § 292 Abs. 2‘ (§ 303 Abs 3) ist (Wortlautfrage). -/
inductive Lesart303 where
  /-- Die Voraussetzung des § 292 Abs 2 liegt vor (Bezüge gegen verschiedene Drittschuldner, `Zusammenrechnung292.voraussetzungAbs2Nach292`). -/
  | voraussetzung
  /-- Das Gericht hat die Zusammenrechnung nach § 292 Abs 2 anzuordnen (`Zusammenrechnung292.anordnung292`). -/
  | anordnung
  deriving DecidableEq, Repr

/-- **§ 303 Abs 3 mit § 292 Abs 2 (eine Lesart):** Liegt ein Fall der Zusammenrechnung nach § 292 Abs 2 vor? Nach `Lesart303.voraussetzung` die Voraussetzung nach Wortlaut und Rechtsprechung des § 292 (gleich, dann diese, sonst `offen`); nach `Lesart303.anordnung` die Pflicht zur Anordnung (`besteht` gibt `ja`, `offen` gibt `offen`, sonst `nein`). -/
def fallNach303 (l : Lesart303) (bs : List Bezug292) (antraege : List Antrag292) : Wertung :=
  match l with
  | .voraussetzung =>
    let a := Zusammenrechnung292.voraussetzungAbs2Nach292 .wortlaut bs
    let b := Zusammenrechnung292.voraussetzungAbs2Nach292 .rechtsprechung bs
    if a = b then a else .offen
  | .anordnung =>
    match Zusammenrechnung292.anordnung292 bs antraege with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein

/-- **§ 303 Abs 2 Satz 1 und Abs 3 (eine Lesart):** Liegt das Interesse der Parteien vor? Ist der Drittschuldner häufig mit Exekutionen auf die Bezüge seiner Arbeitnehmer befasst und hat er die Berechnung durch den Verwalter nicht angeregt (§ 301 Abs 1 Z 6; Tatsachen), liegt es nach Abs 3 nicht vor (`nein`), außer es liegt ein Fall der Zusammenrechnung nach § 292 Abs 2 vor (`fallNach303`; dann die Wertung des Interesses, ist der Fall offen, höchstens `offen`). Sonst die Wertung (‚insbesondere‘ nennt einen Fall, keine abschließende Liste).
    * @key p303/abs3 -/
def interesseNach303 (l : Lesart303) (interesse : Wertung) (haeufig angeregt : Bool) (bs : List Bezug292)
    (antraege : List Antrag292) : Wertung :=
  if haeufig && !angeregt then Wertung.und interesse (fallNach303 l bs antraege) else interesse

/-- **§ 303 Abs 2 Satz 1 und Abs 3 (beide Lesarten):** gleich, dann diese Wertung; sonst `offen`.
    * @key p303/abs3 -/
def interesse303 (interesse : Wertung) (haeufig angeregt : Bool) (bs : List Bezug292) (antraege : List Antrag292) : Wertung :=
  let a := interesseNach303 .voraussetzung interesse haeufig angeregt bs antraege
  let b := interesseNach303 .anordnung interesse haeufig angeregt bs antraege
  if a = b then a else .offen

/-- **§ 303 Abs 2 Satz 1:** Ist der Verwalter befugt, bei der Forderung auch den unpfändbaren Teil des Bezugs geltend zu machen und Bezüge zusammenzurechnen? Ist ein Verwalter bestellt (Tatsache) und die Forderung beschränkt pfändbar (`Forderungen289.beschraenkt290a`; keine Forderung des § 290a: `none` als Eingabe, ‚nicht geregelt‘), wenn es im Interesse der Parteien ist (Wertung, etwa `interesse303`): `besteht`; ‚wenn‘ ohne ‚nur‘: sonst ‚nicht geregelt‘. Beide Befugnisse haben dieselben Voraussetzungen.
    * @key p303/abs2/satz1 -/
def befugnis303 (bestellt : Bool) (anspruch : Option Anspruch290a) (interesse : Wertung) : Ausgang :=
  if !bestellt then .nichtGeregelt
  else match anspruch with
    | none => .nichtGeregelt
    | some x =>
      let b : Wertung := match beschraenkt290a x with
        | .besteht => .ja
        | .offen => .offen
        | _ => .nein
      folgeWenn (Wertung.und b interesse)

/-- Die Pflichten des Verwalters nach § 303 Abs 2 Satz 2. -/
inductive Pflicht303 where
  /-- Die Parteien davon zu verständigen. -/
  | verstaendigung
  /-- Den unpfändbaren Betrag dem Verpflichteten zu zahlen; ob ein Betrag eingelangt ist (Tatsache). -/
  | zahlung (eingelangt : Bool)
  deriving DecidableEq, Repr

/-- **§ 303 Abs 2 Satz 2:** Trifft den Verwalter die Pflicht? Hat er von der Befugnis nach Satz 1 Gebrauch gemacht (Tatsache): die Verständigung `besteht`, die Zahlung des unpfändbaren Betrags, sobald ein Betrag eingelangt ist, `besteht`; sonst ‚nicht geregelt‘. Bis wann zu zahlen ist, rechnet `zahlungRechtzeitig303`.
    * @key p303/abs2/satz2 -/
def pflicht303 (gebrauchtGemacht : Bool) : Pflicht303 → Ausgang
  | .verstaendigung => if gebrauchtGemacht then .besteht else .nichtGeregelt
  | .zahlung e => if gebrauchtGemacht && e then .besteht else .nichtGeregelt

/-- Wie ‚innerhalb von drei Tagen ab Einlangen‘ zu zählen ist (Wortlautfrage). -/
inductive Zaehlung303 where
  /-- Ohne den Tag des Einlangens (wie § 125 Abs 1 ZPO): Ende am dritten Tag danach. -/
  | ohneErstenTag
  /-- Mit dem Tag des Einlangens: Ende am zweiten Tag danach. -/
  | mitErstemTag
  deriving DecidableEq, Repr

/-- **§ 303 Abs 2 Satz 2 (Ende, eine Zählweise):** Das Ende der drei Tage ab Einlangen des Betrags: über `Saeumnis55a.fristEnde56` (Zahlung an den Verpflichteten, materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen), mit drei Tagen nach `Zaehlung303.ohneErstenTag` und zwei nach `Zaehlung303.mitErstemTag`.
    * @key p303/abs2/satz2 -/
def zahlungsfristEnde303 (z : Zaehlung303) (k : Fristkalender) (einlangen : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .materiell k einlangen (match z with
    | .ohneErstenTag => 3
    | .mitErstemTag => 2)

/-- **§ 303 Abs 2 Satz 2 (beide Zählweisen):** Hat der Verwalter den unpfändbaren Betrag rechtzeitig gezahlt? ‚unverzüglich‘ (Wertung) und ‚längstens innerhalb von drei Tagen‘: rechtzeitig nach dem Ende (`zahlungsfristEnde303`, beide Zählweisen; weichen sie ab, `offen`), beides zusammen. Eine Zahlung vor dem Einlangen ist unmöglich: `none`.
    * @key p303/abs2/satz2 -/
def zahlungRechtzeitig303 (k : Fristkalender) (einlangen zahlung : KalenderTag) (unverzueglich : Wertung) : Option Wertung :=
  if zahlung.val.toTag < einlangen.val.toTag then none
  else
    let a := (zahlungsfristEnde303 .ohneErstenTag k einlangen).rechtzeitig zahlung.val.toTag
    let b := (zahlungsfristEnde303 .mitErstemTag k einlangen).rechtzeitig zahlung.val.toTag
    some (Wertung.und unverzueglich (if a = b then a else .offen))

/-- **§ 303 Abs 2 Satz 3:** Hat der Drittschuldner dem Verwalter die Auskunft zu erteilen? Ist ein Verwalter bestellt (Tatsache) und die Auskunft zur Berechnung des unpfändbaren Freibetrags erforderlich (Wertung): `besteht`; sonst ‚nicht geregelt‘.
    * @key p303/abs2/satz3 -/
def auskunft303 (bestellt : Bool) (erforderlich : Wertung) : Ausgang :=
  if bestellt then folgeWenn erforderlich else .nichtGeregelt

/-! ## Vereinfachtes Bewilligungsverfahren (§ 304) -/

/-- **§ 304 Satz 1 (eine Lesart):** Darf am Tag an den betreibenden Gläubiger geleistet oder der Betrag hinterlegt werden? Wurde die Exekution im vereinfachten Bewilligungsverfahren bewilligt (Tatsache), ‚erst vier Wochen nach Zustellung des Zahlungsverbots an den Drittschuldner‘: Tag der Zustellung nach `Pfaendung294.bewirktAm294` (mit der Lesart zur Weiterleitung), die Sperre wie ‚erst nach vier Wochen‘ in § 291d Abs 1 Satz 5 (`Einmalig291d.auszahlung291d`, beide Zählweisen, durch Zeitablauf). Ohne vereinfachtes Verfahren oder ohne Zustellung sagt Satz 1 nichts.
    * @key p304/t1/satz1 -/
def sperreNach304 (l : Lesart294) (d : Drittschuldner294) (zs : List Zugang294) (vereinfacht : Bool) (tag : KalenderTag) : Ausgang :=
  if !vereinfacht then .nichtGeregelt
  else match bewirktAm294 l d zs with
    | none => .nichtGeregelt
    | some z => Einmalig291d.auszahlung291d z tag

/-- **§ 304 Satz 1 (beide Lesarten zur Weiterleitung):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p304/t1/satz1 -/
def sperre304 (d : Drittschuldner294) (zs : List Zugang294) (vereinfacht : Bool) (tag : KalenderTag) : Ausgang :=
  let a := sperreNach304 .nurZustellung d zs vereinfacht tag
  let b := sperreNach304 .auchWeiterleitung d zs vereinfacht tag
  if a = b then a else .offen

/-- **§ 304 Satz 2:** Ist dem Drittschuldner die Sperre bekanntzugeben? Im vereinfachten Bewilligungsverfahren (Tatsache): `besteht`; sonst ‚nicht geregelt‘.
    * @key p304/t1/satz2 -/
def bekanntgabe304 (vereinfacht : Bool) : Ausgang :=
  if vereinfacht then .besteht else .nichtGeregelt

/-- Ab wann die ‚8 Wochen‘ des § 304 Satz 3 laufen (Wortlautfrage). -/
inductive Lesart304 where
  /-- Ab der Zustellung des Zahlungsverbots (wie die vier Wochen des Satzes 1). -/
  | abZustellung
  /-- Ab dem Ende der vier Wochen des Satzes 1 (Zuwarten über die Sperre hinaus). -/
  | nachSperre
  deriving DecidableEq, Repr

/-- **§ 304 Satz 3 (Ende, eine Lesart):** Bis wann darf der Drittschuldner längstens zuwarten? Acht Wochen (56 Tage) ab der Zustellung (`Lesart304.abZustellung`) oder ab dem Ende der vier Wochen (insgesamt 84 Tage, `Lesart304.nachSperre`); Wochen nach § 125 Abs 2 ZPO über § 78 EO (`Saeumnis55a.fristEnde56`). Bis dahin hat der Drittschuldner zu leisten: materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p304/t1/satz3 -/
def zuwartenEnde304 (l : Lesart304) (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .materiell k zustellung (match l with
    | .abZustellung => 56
    | .nachSperre => 84)

/-- **§ 304 Satz 3 (eine Lesart):** Ist die Leistung oder Hinterlegung am Tag von der Befugnis zum Zuwarten gedeckt? Im vereinfachten Verfahren (Tatsache): Eine Leistung, solange die vier Wochen des Satzes 1 noch sperren (dieselbe Sperre wie `sperreNach304`, über `Einmalig291d.auszahlung291d` ab der Zustellung), ist kein Zuwarten: Satz 3 sagt dazu nichts (‚nicht geregelt‘; ob sie erlaubt ist, beantwortet `sperre304`); am Randtag der Sperre `offen`. Danach spätestens am nächsten Auszahlungstermin (Tag, Tatsache) und innerhalb der acht Wochen (`zuwartenEnde304`): `besteht`; nach den acht Wochen ‚nicht jedoch länger‘: `ausgeschlossen`; nach dem Termin, aber innerhalb der acht Wochen: ‚nicht geregelt‘ (die Befugnis reicht nur bis zum Termin); am offenen Rand `offen`. Ohne vereinfachtes Verfahren sagt Satz 3 nichts. Ein Termin nicht nach der Zustellung oder eine Leistung vor ihr: `none`.
    * @key p304/t1/satz3 -/
def zuwartenNach304 (l : Lesart304) (k : Fristkalender) (vereinfacht : Bool) (zustellung termin leistung : KalenderTag) :
    Option Ausgang :=
  if termin.val.toTag ≤ zustellung.val.toTag || leistung.val.toTag < zustellung.val.toTag then none
  else if !vereinfacht then some .nichtGeregelt
  else match Einmalig291d.auszahlung291d zustellung leistung with
  | .ausgeschlossen => some .nichtGeregelt
  | .offen => some .offen
  | _ => match (zuwartenEnde304 l k zustellung).rechtzeitig leistung.val.toTag with
    | .nein => some .ausgeschlossen
    | .offen => some .offen
    | .ja => some (if leistung.val.toTag ≤ termin.val.toTag then .besteht else .nichtGeregelt)

/-- **§ 304 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `zuwartenNach304`.
    * @key p304/t1/satz3 -/
def zuwarten304 (k : Fristkalender) (vereinfacht : Bool) (zustellung termin leistung : KalenderTag) : Option Ausgang :=
  match zuwartenNach304 .abZustellung k vereinfacht zustellung termin leistung,
    zuwartenNach304 .nachSperre k vereinfacht zustellung termin leistung with
  | some a, some b => some (if a = b then a else .offen)
  | _, _ => none

/-! ## Durchführung der Überweisung (§ 305) -/

/-- **§ 305 Abs 1 und Abs 2 mit § 297 Abs 1 Satz 2:** Ist die Überweisung am Tag geschehen? Sie geschieht durch Zustellung des Überweisungsbeschlusses an den Drittschuldner, bei einer juristischen Person des öffentlichen Rechts (Abs 2 mit § 297) an die anweisende Stelle: dieselbe Rechnung wie für das Zahlungsverbot (`Pfaendung294.gepfaendet294`, beide Lesarten zur Weiterleitung), hier für die Zugänge des Überweisungsbeschlusses.
    * @key p305/abs1
    * @key p305/abs2 -/
def ueberwiesen305 (d : Drittschuldner294) (zs : List Zugang294) (tag : KalenderTag) : Wertung :=
  gepfaendet294 d zs tag

/-- **§ 305 Abs 2 (Umfang des Verweises):** Gelten §§ 297 und 300 Abs 2 und 3 für den Überweisungsbeschluss? Für Forderungen gegen eine juristische Person des öffentlichen Rechts: `besteht` (Zustellung an die anweisende Stelle, Rang nach `Umfang299.rangzeit300`); für andere sagt Abs 2 nichts. Umfangssatz des Verweises.
    * @key p305/abs2 -/
def verweis305 : Drittschuldner294 → Ausgang
  | .oeffentlich => .besteht
  | .privat => .nichtGeregelt

/-! ## Auskunft und Urkunden (§ 306) -/

/-- Die Pflichten des Verpflichteten nach § 306 Abs 1 Satz 1. -/
inductive Pflicht306 where
  /-- Die zur Geltendmachung nötigen Auskünfte zu erteilen; ob die Auskunft nötig ist (Wertung). -/
  | auskunft (noetig : Wertung)
  /-- Die über die Forderung vorhandenen Urkunden herauszugeben; ob die Urkunde vorhanden ist (Tatsache). -/
  | urkunden (vorhanden : Bool)
  deriving DecidableEq, Repr

/-- **§ 306 Abs 1 Satz 1:** Trifft den Verpflichteten gegenüber dem Einzieher die Pflicht? Ist der Einzieher in seiner Rolle (`rolle303`: Verwalter bestellt, bzw. Forderung dem Gläubiger überwiesen; Tatsachen): die nötige Auskunft `besteht` (Wertung), jede vorhandene Urkunde `besteht` (‚die … vorhandenen Urkunden‘ ohne Prüfung der Notwendigkeit, OGH RS0135402); sonst ‚nicht geregelt‘.
    * @key p306/abs1/satz1 -/
def pflicht306 (e : Einzieher303) (verwalterBestellt ueberwiesen : Bool) : Pflicht306 → Ausgang
  | .auskunft n => if rolle303 verwalterBestellt ueberwiesen e then folgeWenn n else .nichtGeregelt
  | .urkunden v => if rolle303 verwalterBestellt ueberwiesen e && v then .besteht else .nichtGeregelt

/-- **§ 306 Abs 1 Satz 2:** Hat der Gläubiger für die Rückstellung der Urkunden über die ganze Forderung Sicherheit zu leisten? Beschränkt sich die Überweisung auf einen Teil (Tatsache): ‚auf Antrag‘ (notwendige Bedingung: ohne Antrag `ausgeschlossen`, mit `besteht`); sonst ‚nicht geregelt‘.
    * @key p306/abs1/satz2 -/
def sicherheit306 (teilweise antrag : Bool) : Ausgang :=
  if !teilweise then .nichtGeregelt else if antrag then .besteht else .ausgeschlossen

/-- **§ 306 Abs 2:** Hat das Gericht die Überweisung auf der Urkunde ersichtlich zu machen? Ist sie dem Gläubiger ausgefolgt (Tatsache): `besteht`; sonst ‚nicht geregelt‘.
    * @key p306/abs2 -/
def ersichtlich306 (ausgefolgt : Bool) : Ausgang :=
  if ausgefolgt then .besteht else .nichtGeregelt

/-! ## Hinterlegung bei Gericht (§ 307) -/

/-- **§ 307 Abs 1 Satz 1 und Abs 4 (Befugnis):** Darf der Drittschuldner den Betrag beim Exekutionsgericht hinterlegen? Sind Pfändung und Überweisung ausgesprochen und nehmen auch andere Personen die Forderung in Anspruch (Tatsachen), bei unklarer Sach- oder Rechtslage (Wertung) `besteht`. Abs 4: soweit dem Drittschuldner für die strittige Frage ein Antragsrecht nach § 292g zusteht (`Drittschuldner292f.antrag292g` für den Drittschuldner; keine solche Frage: `none` als Eingabe), besteht die Befugnis nicht (`ausgeschlossen`). Sonst ‚nicht geregelt‘.
    * @key p307/abs1/satz1
    * @key p307/abs4 -/
def befugnis307 (ueberwiesen andere : Bool) (unklar : Wertung) (frage : Option Drittschuldner292f.Antrag292g) : Ausgang :=
  if !(ueberwiesen && andere) then .nichtGeregelt
  else match frage with
    | some x => if Drittschuldner292f.antrag292g .drittschuldner x == .besteht then .ausgeschlossen else folgeWenn unklar
    | none => folgeWenn unklar

/-- **§ 307 Abs 1 Satz 1 (Pflicht):** Ist der Drittschuldner zur Hinterlegung verpflichtet? Unter denselben Voraussetzungen ‚auf Antrag eines Gläubigers‘ (notwendige Bedingung: ohne Antrag `ausgeschlossen`), bei unklarer Lage `besteht`. Abs 4 nimmt nur die Befugnis, nicht die Pflicht auf Antrag (Wortlaut).
    * @key p307/abs1/satz1 -/
def pflicht307 (ueberwiesen andere : Bool) (unklar : Wertung) (antragGlaeubiger : Bool) : Ausgang :=
  if !(ueberwiesen && andere) then .nichtGeregelt
  else if !antragGlaeubiger then .ausgeschlossen
  else folgeWenn unklar

/-- **§ 307 Abs 1 Satz 2 mit § 55 Abs 1:** Ist der Drittschuldner vor der Entscheidung über den Antrag in dieser Form einzuvernehmen? Über einen Antrag (Tatsache) wie eine vom Gesetz angeordnete Einvernehmung (`Bewilligungsverfahren54b.form55`); ohne Antrag sagt Satz 2 nichts.
    * @key p307/abs1/satz2 -/
def einvernehmung307 (antrag : Bool) (f : Bewilligungsverfahren54b.Form55) : Ausgang :=
  Bewilligungsverfahren54b.form55 antrag f

/-- Wer im Verteilungsverfahren nach § 307 Abs 2 als Beteiligter in Betracht kommt. -/
inductive Beteiligter307 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein betreibender Gläubiger: ersichtlich, vollständig befriedigt (Tatsachen), Erlöschen seines Pfandrechts (wie in `Erloes282b.Person285`). -/
  | betreibender (ersichtlich befriedigt : Bool) (erloschen : Ausgang)
  /-- Wer ein in § 300a genanntes Recht an der Forderung hat (Übertragung, Verpfändung): wie ein Gläubiger. -/
  | recht300a (ersichtlich befriedigt : Bool) (erloschen : Ausgang)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 307 Abs 2 Satz 2 mit § 285 Abs 3:** Ist der Beteiligte zur Verteilungstagsatzung zu laden? Wie `Erloes282b.ladung285` auf dem Weg der Verteilung, ‚mit der Maßgabe‘, dass als Gläubiger auch gilt, wer ein Recht nach § 300a an der Forderung hat.
    * @key p307/abs2/satz2 -/
def ladung307 : Beteiligter307 → Ausgang
  | .verpflichteter => Erloes282b.ladung285 .verteilung285 .verpflichteter
  | .betreibender e b x => Erloes282b.ladung285 .verteilung285 (.glaeubiger e b x)
  | .recht300a e b x => Erloes282b.ladung285 .verteilung285 (.glaeubiger e b x)
  | .andere => Erloes282b.ladung285 .verteilung285 .andere

/-- **§ 307 Abs 2 Satz 1 und 2 mit § 286:** Die Verteilung der erlegten Beträge (Cent) nach `Erloes282b.verteilung286` (Rangstufen der Z 1 bis 3, Rest). Verweisfunktion.
    * @key p307/abs2/satz1
    * @key p307/abs2/satz2 -/
def verteilung307 (r : Verteilung122.Rundung125) (erlegt : Nat) (z1 z2 : List Nat) (z3 : List (List Rang215.Anspruch216)) :
    List (List Nat) × Nat :=
  Erloes282b.verteilung286 r erlegt z1 z2 z3

/-- **§ 307 Abs 3:** Kann der Drittschuldner beim Prozessgericht beantragen, aus dem Rechtsstreit entlassen zu werden (Befugnis)? Ist wegen Bezahlung der Forderung eine Klage gegen ihn anhängig und hat er den Erlag bewirkt (Tatsachen): `besteht`; sonst ‚nicht geregelt‘.
    * @key p307/abs3 -/
def entlassung307 (klageAnhaengig erlegt : Bool) : Ausgang :=
  if klageAnhaengig && erlegt then .besteht else .nichtGeregelt


/-! ## Sätze -/

/-- **§ 303 Abs 1 mit § 289 Abs 1 (für alle Anträge):** Ob der Verwalter einzieht, rechnet `berechtigtNach289_303` genau wie die Einziehung durch den Verwalter nach `Forderungen289.weg289`. -/
theorem berechtigt303_weg289 (a : Antrag289) : berechtigtNach289_303 a .verwalter = weg289 a .einziehung := by
  cases a with
  | mk e u s => cases e <;> cases u <;> cases s <;> rfl

/-- **§ 303 Abs 1 und § 289 Abs 1 (für alle Anträge):** Die Überweisung an den Gläubiger rechnet `berechtigtNach289_303` genau wie der Weg der Überweisung nach `Forderungen289.weg289`: ohne Verwalter `besteht`, mit zu bestellendem Verwalter regeln beide sie nicht (sie folgt dann aus § 308 Abs 4 auf Antrag, `Verwalter308.ueberweisung308`), beim leeren Antrag `none`. -/
theorem berechtigt303_weg289_glaeubiger (a : Antrag289) :
    berechtigtNach289_303 a .glaeubiger = weg289 a .ueberweisung := by
  cases a with
  | mk e u s => cases e <;> cases u <;> cases s <;> rfl

/-- **§ 303 Abs 1 und OGH RS0000280 (Beispiele):** Ohne Verwalter und ohne offene Gegenleistung ist zu überweisen; bei offener Zug-um-Zug-Gegenleistung weichen Wortlaut und Rechtsprechung ab (`offen`), ebenso wenn das offen ist; mit Verwalter sagt Abs 1 nichts. -/
theorem ueberweisung303_beispiele :
    ueberweisung303 false .nein = .besteht ∧ ueberweisung303 false .ja = .offen ∧ ueberweisung303 false .offen = .offen ∧
    ueberweisung303 true .ja = .nichtGeregelt ∧ ueberweisungNach303 .rechtsprechung false .ja = .ausgeschlossen ∧
    ueberweisungNach303 .rechtsprechung false .offen = .offen ∧ ueberweisungNach303 .wortlaut false .ja = .besteht := by
  decide

/-- **§ 303 Abs 1 (Beispiele):** Verwalter bestellt: er ist berechtigt, die Überweisung an den Gläubiger regelt Abs 1 nicht. Ohne Verwalter: Überweisung an den Gläubiger zur Einziehung, kein Verwalter, der einzieht; an Zahlungs statt nicht geregelt. -/
theorem berechtigt303_beispiele :
    berechtigt303 true .verwalter = .besteht ∧ berechtigt303 true .glaeubiger = .nichtGeregelt ∧
    berechtigt303 false .verwalter = .ausgeschlossen ∧ berechtigt303 false .glaeubiger = .besteht ∧
    art303 false .zurEinziehung = .besteht ∧ art303 true .zurEinziehung = .nichtGeregelt ∧
    art303 false .anZahlungsStatt = .nichtGeregelt ∧
    berechtigtNach289_303 ⟨false, false, false⟩ .verwalter = none := by
  decide

/-- **§ 303 Abs 1 (Grenzen, Cent):** Vollstreckbare Forderung 1 000 Euro, Entlohnungsbetrag 100 Euro, Pfandrecht 800 Euro. Verwalter: 1 100 Euro geltend zu machen, 1 100,01 Euro nicht. Gläubiger: bis 800 Euro überwiesen, 800,01 Euro nicht; ist das Pfandrecht höher, bis 1 000 Euro. Rolle vor Betrag: ohne Verwalter kein Betrag für ihn. -/
theorem umfang303_grenzen :
    umfang303 true .verwalter 100000 10000 80000 110000 = .besteht ∧
    umfang303 true .verwalter 100000 10000 80000 110001 = .ausgeschlossen ∧
    umfang303 false .glaeubiger 100000 10000 80000 80000 = .besteht ∧
    umfang303 false .glaeubiger 100000 10000 80000 80001 = .ausgeschlossen ∧
    umfang303 false .glaeubiger 100000 10000 150000 100000 = .besteht ∧
    umfang303 false .glaeubiger 100000 10000 150000 100001 = .ausgeschlossen ∧
    umfang303 false .verwalter 100000 10000 80000 1 = .ausgeschlossen ∧
    umfang303 true .glaeubiger 100000 10000 80000 1 = .nichtGeregelt := by
  decide

/-- **§ 303 Abs 1 (für alle Beträge):** Was der Gläubiger zur Einziehung erhält, übersteigt nie die vollstreckbare Forderung, und der Verwalter nie diese samt dem Entlohnungsbetrag. -/
theorem umfang303_hoechstens (b : Bool) (vo en pf betrag : Nat) (h : umfang303 b .glaeubiger vo en pf betrag = .besteht) :
    betrag ≤ vo := by
  cases b
  · have h' : (if betrag ≤ min vo pf then Ausgang.besteht else .ausgeschlossen) = .besteht := h
    by_cases hb : betrag ≤ min vo pf
    · omega
    · simp [hb] at h'
  · simp [umfang303, berechtigt303] at h

/-- **§ 303 Abs 2 und 3 (Beispiele):** Häufig befasster Drittschuldner ohne Anregung, keine Bezüge gegen andere Drittschuldner: kein Interesse, auch wenn es sonst bejaht würde. Mit Anregung: die Wertung. Befugnis nur mit Verwalter, bei beschränkt pfändbarer Forderung und Interesse. -/
theorem interesse303_beispiele :
    interesse303 .ja true false [] [] = .nein ∧
    interesse303 .ja true true [] [] = .ja ∧
    interesse303 .offen false false [] [] = .offen ∧
    befugnis303 true (some (.leistung .z1)) .ja = .besteht ∧
    befugnis303 true (some (.leistung .z1)) .nein = .nichtGeregelt ∧
    befugnis303 false (some (.leistung .z1)) .ja = .nichtGeregelt ∧
    befugnis303 true none .ja = .nichtGeregelt ∧
    befugnis303 true (some (.vorschuss false .z1)) .ja = .nichtGeregelt := by
  decide

/-- **§ 303 Abs 3 mit § 292 Abs 2 (Beispiele):** Zwei beschränkt pfändbare Bezüge gegen verschiedene Drittschuldner: die Voraussetzung liegt vor, angeordnet ist ohne Antrag nichts; daher weichen die Lesarten ab (`offen`), mit Antrag auf Zusammenrechnung liegt der Fall nach beiden vor; dann gilt die Wertung des Interesses, ein verneintes Interesse bleibt verneint (Abs 3 nimmt nur die Vermutung weg). Ist einer nach fremdem Recht unpfändbar, weichen Wortlaut und Rechtsprechung des § 292 ab (`offen`). Eine Forderung mit offener Zugehörigkeit zum Katalog des § 290a gibt eine offene Befugnis. -/
theorem fall303_beispiele :
    fallNach303 .voraussetzung [⟨1, .geld, .ja, false, 100000⟩, ⟨2, .geld, .ja, true, 100000⟩] [] = .offen ∧
    fallNach303 .anordnung [⟨1, .geld, .ja, false, 100000⟩, ⟨2, .geld, .ja, true, 100000⟩]
      [⟨.zusammenrechnung, .betreibenderGlaeubiger⟩] = .offen ∧
    fallNach303 .anordnung [⟨1, .geld, .ja, false, 100000⟩, ⟨2, .geld, .ja, false, 100000⟩]
      [⟨.zusammenrechnung, .betreibenderGlaeubiger⟩] = .ja ∧
    interesse303 .ja true false [⟨1, .geld, .ja, false, 100000⟩, ⟨2, .geld, .ja, false, 100000⟩] [] = .offen ∧
    interesse303 .ja true false [⟨1, .geld, .ja, false, 100000⟩, ⟨2, .geld, .ja, false, 100000⟩]
      [⟨.zusammenrechnung, .betreibenderGlaeubiger⟩] = .ja ∧
    interesse303 .nein true false [⟨1, .geld, .ja, false, 100000⟩, ⟨2, .geld, .ja, false, 100000⟩]
      [⟨.zusammenrechnung, .betreibenderGlaeubiger⟩] = .nein ∧
    befugnis303 true (some (.leistung (.z2 .offen))) .ja = .offen := by
  decide

/-- **§ 303 Abs 3 (für alle Wertungen):** Ist der Drittschuldner häufig befasst und hat er nicht angeregt, und liegt nach keiner Lesart ein Fall des § 292 Abs 2 vor, gibt es kein Interesse, gleich wie die Wertung lautet. -/
theorem interesse303_abs3 (w : Wertung) (bs : List Bezug292) (as : List Antrag292)
    (h1 : fallNach303 .voraussetzung bs as = .nein) (h2 : fallNach303 .anordnung bs as = .nein) :
    interesse303 w true false bs as = .nein := by
  cases w <;> simp [interesse303, interesseNach303, h1, h2, Wertung.und]

/-- **§ 303 Abs 2 Satz 2, Fristende an einem Feiertag:** Einlangen am Samstag, 5. Dezember 2026: ohne den ersten Tag rechnerisch am 8. Dezember (Feiertag), verschoben auf den 9.; mit dem ersten Tag am 7. Zahlung am 7.: rechtzeitig; am 8. und 9.: nach der Zählweise offen; am 10.: verspätet; nicht unverzüglich: verspätet; vor dem Einlangen unmöglich. -/
theorem zahlung303_feiertag :
    zahlungsfristEnde303 .ohneErstenTag (argKalender .offen) (kt 2026 12 5) = .am (tagNr 2026 12 9) ∧
    zahlungsfristEnde303 .mitErstemTag (argKalender .offen) (kt 2026 12 5) = .am (tagNr 2026 12 7) ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 7) .ja = some .ja ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 8) .ja = some .offen ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 9) .ja = some .offen ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 10) .ja = some .nein ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 5) .nein = some .nein ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 4) .ja = none := by
  decide +kernel

/-- **§ 303 Abs 2 Satz 2, Fristende am Werktag und am Karfreitag:** Einlangen am Montag, 14. Dezember 2026: Ende am 17. (ohne den ersten Tag) oder am 16. (mit ihm). Einlangen am Dienstag, 31. März 2026: ohne den ersten Tag rechnerisch am Karfreitag, 3. April, offen bis Dienstag, 7. April; Zahlung am 8. verspätet. -/
theorem zahlung303_werktag_karfreitag :
    zahlungsfristEnde303 .ohneErstenTag (argKalender .offen) (kt 2026 12 14) = .am (tagNr 2026 12 17) ∧
    zahlungsfristEnde303 .mitErstemTag (argKalender .offen) (kt 2026 12 14) = .am (tagNr 2026 12 16) ∧
    zahlungsfristEnde303 .ohneErstenTag (argKalender .offen) (kt 2026 3 31) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    zahlungRechtzeitig303 (argKalender .offen) (kt 2026 3 31) (kt 2026 4 8) .ja = some .nein := by
  decide +kernel

/-- **§ 303 Abs 2 Satz 2 und 3 (Beispiele):** Verständigung und Zahlung nur nach Gebrauch der Befugnis, die Zahlung erst mit Einlangen; Auskunft nur an einen bestellten Verwalter. -/
theorem pflicht303_beispiele :
    pflicht303 true .verstaendigung = .besteht ∧ pflicht303 false .verstaendigung = .nichtGeregelt ∧
    pflicht303 true (.zahlung true) = .besteht ∧ pflicht303 true (.zahlung false) = .nichtGeregelt ∧
    auskunft303 true .ja = .besteht ∧ auskunft303 true .offen = .offen ∧ auskunft303 false .ja = .nichtGeregelt := by
  decide

/-- **§ 304 Satz 1 (Grenzen):** Zustellung am 10. November 2026 im vereinfachten Verfahren: am 7. Dezember gesperrt, am 8. Dezember offen (Zählweise), ab 9. Dezember nicht geregelt. Nur Weiterleitung: offen bis zum Ende nach der Lesart der Weiterleitung. Ohne vereinfachtes Verfahren und ohne Zustellung nicht geregelt. -/
theorem sperre304_grenzen :
    sperre304 .privat [⟨.drittschuldner, .zustellung, kt 2026 11 10⟩] true (kt 2026 12 7) = .ausgeschlossen ∧
    sperre304 .privat [⟨.drittschuldner, .zustellung, kt 2026 11 10⟩] true (kt 2026 12 8) = .offen ∧
    sperre304 .privat [⟨.drittschuldner, .zustellung, kt 2026 11 10⟩] true (kt 2026 12 9) = .nichtGeregelt ∧
    sperre304 .privat [⟨.drittschuldner, .zustellung, kt 2026 11 10⟩] false (kt 2026 12 7) = .nichtGeregelt ∧
    sperre304 .privat [⟨.drittschuldner, .weiterleitung, kt 2026 11 10⟩] true (kt 2026 12 7) = .offen ∧
    sperre304 .privat [⟨.drittschuldner, .weiterleitung, kt 2026 11 10⟩] true (kt 2026 12 9) = .nichtGeregelt ∧
    sperre304 .privat [] true (kt 2026 12 7) = .nichtGeregelt ∧
    bekanntgabe304 true = .besteht ∧ bekanntgabe304 false = .nichtGeregelt := by
  decide +kernel

/-- **§ 304 Satz 3, Fristende an einem Feiertag:** Zustellung am 13. Oktober 2026: acht Wochen fallen auf den 8. Dezember (Feiertag) und enden am 9.; ab dem Ende der Sperre (Lesart) am 5. Jänner 2027. Termin am 20. Dezember 2026: Leistung am 7. und am 9. 12. gedeckt; am 21. 12. nach Lesart nicht geregelt (nach dem Termin) bzw. ausgeschlossen, zusammen offen; Termin am 30. 11.: Leistung am 1. 12. nicht geregelt. Eine Leistung am Tag der Zustellung (13. 10.) oder sonst während der Sperre des Satzes 1 (bis 9. 11., am 10. 11. offen nach Zählweise) ist kein Zuwarten: nicht geregelt, wie `sperre304` sie sperrt; ab 11. 11. gedeckt. Ohne vereinfachtes Verfahren nicht geregelt; Termin am Tag der Zustellung unmöglich. -/
theorem zuwarten304_feiertag :
    zuwartenEnde304 .abZustellung (argKalender .offen) (kt 2026 10 13) = .am (tagNr 2026 12 9) ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 12 7) = some .besteht ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 12 9) = some .besteht ∧
    zuwartenNach304 .abZustellung (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 12 21) = some .ausgeschlossen ∧
    zuwartenNach304 .nachSperre (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 12 21) = some .nichtGeregelt ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 12 21) = some .offen ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 11 30) (kt 2026 12 1) = some .nichtGeregelt ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 11 30) (kt 2026 11 30) = some .besteht ∧
    zuwarten304 (argKalender .offen) false (kt 2026 10 13) (kt 2026 12 20) (kt 2026 12 7) = some .nichtGeregelt ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 10 13) (kt 2026 12 7) = none ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 10 13) = some .nichtGeregelt ∧
    sperre304 .privat [⟨.drittschuldner, .zustellung, kt 2026 10 13⟩] true (kt 2026 10 13) = .ausgeschlossen ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 11 9) = some .nichtGeregelt ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 11 10) = some .offen ∧
    zuwarten304 (argKalender .offen) true (kt 2026 10 13) (kt 2026 12 20) (kt 2026 11 11) = some .besteht ∧
    zuwartenEnde304 .nachSperre (argKalender .offen) (kt 2026 10 13) = .am (tagNr 2027 1 5) := by
  decide +kernel

/-- **§ 304 Satz 3, Fristende am Werktag und am Karfreitag:** Zustellung am 20. Oktober 2026: acht Wochen enden am Dienstag, 15. Dezember. Zustellung am 6. Februar 2026: rechnerisch am Karfreitag, 3. April, offen bis Dienstag, 7. April. -/
theorem zuwarten304_werktag_karfreitag :
    zuwartenEnde304 .abZustellung (argKalender .offen) (kt 2026 10 20) = .am (tagNr 2026 12 15) ∧
    zuwartenEnde304 .abZustellung (argKalender .offen) (kt 2026 2 6) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) := by
  decide +kernel

/-- **§ 305 (Beispiele):** Privater Drittschuldner: überwiesen ab der Zustellung des Beschlusses. Juristische Person des öffentlichen Rechts: Zustellung an das Liquidierungsorgan allein bewirkt die Überweisung nicht, die an die anweisende Stelle schon (§ 297 über Abs 2); Rang nach `Umfang299.rangzeit300` ab diesem Tag. -/
theorem ueberwiesen305_beispiele :
    ueberwiesen305 .privat [⟨.drittschuldner, .zustellung, kt 2026 12 7⟩] (kt 2026 12 6) = .nein ∧
    ueberwiesen305 .privat [⟨.drittschuldner, .zustellung, kt 2026 12 7⟩] (kt 2026 12 7) = .ja ∧
    ueberwiesen305 .oeffentlich [⟨.liquidierungsorgan, .zustellung, kt 2026 12 1⟩] (kt 2026 12 9) = .nein ∧
    ueberwiesen305 .oeffentlich [⟨.liquidierungsorgan, .zustellung, kt 2026 12 1⟩, ⟨.anweisendeStelle, .zustellung, kt 2026 12 4⟩]
      (kt 2026 12 4) = .ja ∧
    Umfang299.rangzeit300 .nurZustellung .oeffentlich [⟨.liquidierungsorgan, .zustellung, kt 2026 12 1⟩,
      ⟨.anweisendeStelle, .zustellung, kt 2026 12 4⟩] = some (tagNr 2026 12 4) ∧
    verweis305 .oeffentlich = .besteht ∧ verweis305 .privat = .nichtGeregelt := by
  decide +kernel

/-- **§ 306 (Beispiele):** Auskunft an den bestellten Verwalter nach Wertung, Urkunden an den Gläubiger nach Überweisung; ist trotz Verwalter überwiesen (§ 308 Abs 4), bestehen beide Rollen zugleich und beide erhalten Auskunft und Urkunden; ohne Rolle nicht geregelt. Sicherheit bei Teilüberweisung nur auf Antrag; Ersichtlichmachung auf ausgefolgten Urkunden. -/
theorem pflicht306_beispiele :
    pflicht306 .verwalter true false (.auskunft .ja) = .besteht ∧
    pflicht306 .verwalter false true (.auskunft .ja) = .nichtGeregelt ∧
    pflicht306 .verwalter true true (.auskunft .ja) = .besteht ∧
    pflicht306 .glaeubiger true true (.auskunft .ja) = .besteht ∧
    pflicht306 .verwalter true true (.urkunden true) = .besteht ∧
    pflicht306 .glaeubiger true true (.urkunden true) = .besteht ∧
    pflicht306 .glaeubiger false true (.urkunden true) = .besteht ∧
    pflicht306 .glaeubiger true false (.urkunden true) = .nichtGeregelt ∧
    pflicht306 .glaeubiger false true (.urkunden false) = .nichtGeregelt ∧
    pflicht306 .glaeubiger false true (.auskunft .offen) = .offen ∧
    pflicht306 .verwalter true false (.urkunden true) = .besteht ∧
    sicherheit306 true true = .besteht ∧ sicherheit306 true false = .ausgeschlossen ∧ sicherheit306 false true = .nichtGeregelt ∧
    ersichtlich306 true = .besteht ∧ ersichtlich306 false = .nichtGeregelt := by
  decide

/-- **§ 307 Abs 1 und 4 (für alle Fragen des § 292g Abs 1 und alle Wertungen):** Geht der Streit um eine Frage, über die der Drittschuldner nach § 292g Abs 3 die Entscheidung beantragen darf, hat er keine Befugnis zur Hinterlegung; zur Hinterlegung auf Antrag eines Gläubigers bleibt er bei unklarer Lage verpflichtet. -/
theorem befugnis307_abs4 (f : Drittschuldner292f.Frage292g) (w : Wertung) :
    befugnis307 true true w (some (.abs1 f)) = .ausgeschlossen ∧ pflicht307 true true .ja true = .besteht := by
  cases f <;> cases w <;> decide

/-- **§ 307 (Beispiele):** Unklare Lage: befugt; klare Lage: nicht geregelt; Zusammenrechnung (keine Frage, die der Drittschuldner beantragen darf): befugt. Pflicht ohne Antrag ausgeschlossen. Einvernehmung schriftlich auf Antrag; Ladung des Verpflichteten, des ersichtlichen Gläubigers und des Inhabers eines Rechts nach § 300a, nicht anderer; Entlassung nach Erlag. -/
theorem hinterlegung307_beispiele :
    befugnis307 true true .ja none = .besteht ∧ befugnis307 true true .nein none = .nichtGeregelt ∧
    befugnis307 true true .ja (some (.nach292 .zusammenrechnung)) = .besteht ∧
    befugnis307 true true .ja (some (.nach292 .aenderung)) = .ausgeschlossen ∧
    befugnis307 true false .ja none = .nichtGeregelt ∧
    pflicht307 true true .ja false = .ausgeschlossen ∧ pflicht307 true true .offen true = .offen ∧
    pflicht307 false true .ja true = .nichtGeregelt ∧
    einvernehmung307 true .schriftlich = .besteht ∧ einvernehmung307 false .schriftlich = .nichtGeregelt ∧
    ladung307 .verpflichteter = .besteht ∧ ladung307 (.recht300a true false .nichtGeregelt) = .besteht ∧
    ladung307 (.betreibender true false .nichtGeregelt) = .besteht ∧
    ladung307 (.recht300a false false .nichtGeregelt) = .nichtGeregelt ∧ ladung307 .andere = .nichtGeregelt ∧
    entlassung307 true true = .besteht ∧ entlassung307 true false = .nichtGeregelt := by
  decide

/-- **§ 307 Abs 2 (Beispiel):** Erlegt 1 000 Euro, Rangstufe der Z 1 mit 200 Euro, Z 2 mit zwei Forderungen von je 500 Euro: die erste Stufe ganz, die zweite je 400 Euro, kein Rest. -/
theorem verteilung307_beispiel :
    verteilung307 .abwaerts 100000 [20000] [50000, 50000] [] = ([[20000], [40000, 40000]], 0) := by
  decide

end AustrianLawLean.EO.Ueberweisung303
