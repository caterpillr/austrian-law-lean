import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.RechnungslegungBegriffe
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.GmbHG.Ausschuesse30g
import AustrianLawLean.GmbHG.Haftung25

/-!
# Aufsichtsrat: Mitglieder, Wahl, Entsendung, gerichtliche Ergänzung, Unvereinbarkeit und Firmenbuch (§§ 30a bis 30f GmbHG)

Das Modul erfasst die Regeln über die Mitglieder des Aufsichtsrats der GmbH: persönliche Voraussetzungen und Höchstzahl der Sitze (§ 30a), Wahl, Funktionsperiode, Widerruf und gerichtliche Abberufung (§ 30b), das Entsendungsrecht (§ 30c), die gerichtliche Ergänzung (§ 30d), Unvereinbarkeit und Vertretung behinderter Geschäftsführer (§ 30e) sowie Anmeldung und Haftung (§ 30f). Tochterunternehmen und Beteiligung (§ 189a Z 2 und 7 UGB) rechnet es über `UGB.RechnungslegungBegriffe`; die zur Beschlussfähigkeit nötige Zahl (§ 30d) über `Ausschuesse30g.noetigeZahl30g` (§ 30g Abs 5); das Ende der Verjährung nach § 30f Abs 2 iVm § 26 Abs 2 über `Grundlagen.Fristende`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 30a (`NOR40167760`), § 30b (`NOR40065364`), § 30c (`NOR12039467`), § 30d (`NOR12023021`), § 30e (`NOR40167761`), § 30f (`NOR40078411`).

Zitate:
* **§ 30a GmbHG:**
  * § 30a Abs 1: „Die Mitglieder des Aufsichtsrats müssen natürliche Personen sein.“
  * § 30a Abs 2 Satz 1: „Mitglied des Aufsichtsrats kann nicht sein, wer“
  * § 30a Abs 2 Z 1: „bereits in zehn Kapitalgesellschaften Aufsichtsratsmitglied ist, wobei die Tätigkeit als Vorsitzender doppelt auf diese Höchstzahl anzurechnen ist,“
  * § 30a Abs 2 Z 2: „gesetzlicher Vertreter eines Tochterunternehmens (§ 189a Z 7 UGB) der Gesellschaft ist oder“
  * § 30a Abs 2 Z 3: „gesetzlicher Vertreter einer anderen Kapitalgesellschaft ist, deren Aufsichtsrat ein Geschäftsführer der Gesellschaft angehört, es sei denn, eine der Gesellschaften ist mit der anderen konzernmäßig verbunden oder an ihr unternehmerisch beteiligt (§ 189a Z 2 UGB).“
  * § 30a Abs 3: „Auf die Höchstzahlen nach Abs. 2 Z 1 sind bis zu zehn Sitze in Aufsichtsräten, in die das Mitglied gewählt oder entsandt ist, um die wirtschaftlichen Interessen des Bundes, eines Landes, eines Gemeindeverbandes, einer Gemeinde oder eines mit der Gesellschaft konzernmäßig verbundenen oder an ihr unternehmerisch beteiligten Unternehmens (§ 189a Z 2 UGB) zu wahren, nicht anzurechnen.“
  * § 30a Abs 4: „Der Tätigkeit als Aufsichtsratsmitglied ist die Tätigkeit als Verwaltungsratsmitglied (§§ 38 ff SEG) gleichzuhalten.“
  * § 30a Abs 5: „Hat eine Person bereits so viele oder mehr Sitze in Aufsichtsräten inne, als gesetzlich zulässig ist, so kann sie in den Aufsichtsrat einer Gesellschaft erst berufen werden, sobald hiedurch die gesetzliche Höchstzahl nicht mehr überschritten wird.“
* **§ 30b GmbHG:**
  * § 30b Abs 1 Satz 1: „Die Aufsichtsratsmitglieder werden durch Gesellschafterbeschluß gewählt.“
  * § 30b Abs 1 Satz 2: „Falls wenigstens drei Aufsichtsratsmitglieder von derselben Generalversammlung zu wählen sind, kann von einem Drittel des in der Generalversammlung vertretenen Stammkapitals verlangt werden, daß die Wahl für jedes zu bestellende Mitglied des Aufsichtsrats abgesondert erfolge.“
  * § 30b Abs 1 Satz 3: „Ergibt sich vor der Wahl des letzten zu bestellenden Mitglieds, daß wenigstens der dritte Teil aller abgegebenen Stimmen bei allen vorangegangenen Wahlen zugunsten derselben Person, aber ohne Erfolg abgegeben worden ist, so muß diese Person ohne weitere Abstimmung als für die letzte Stelle gewählt erklärt werden.“
  * § 30b Abs 1 Satz 4: „Diese Vorschrift findet auf Wahlen von Mitgliedern des Aufsichtsrats solange keine Anwendung, als sich im Aufsichtsrat ein Mitglied befindet, welches auf die vorbezeichnete Art durch die Minderheit gewählt wurde.“
  * § 30b Abs 1a: „Vor der Wahl haben die vorgeschlagenen Personen den Gesellschaftern ihre fachliche Qualifikation, ihre beruflichen oder vergleichbare Funktionen sowie alle Umstände darzulegen, die die Besorgnis einer Befangenheit begründen könnten.“
  * § 30b Abs 2: „Kein Aufsichtsratsmitglied kann für längere Zeit als bis zum Gesellschafterbeschluß gewählt werden, der über die Entlastung für das vierte Geschäftsjahr nach der Wahl beschließt; hiebei wird das Geschäftsjahr, in dem das Aufsichtsratsmitglied gewählt wurde, nicht mitgerechnet.“
  * § 30b Abs 3 Satz 1: „Die Bestellung zum Aufsichtsratsmitglied kann vor Ablauf der Funktionsperiode durch Gesellschafterbeschluß widerrufen werden.“
  * § 30b Abs 3 Satz 2: „Der Beschluß bedarf einer Mehrheit, die mindestens drei Viertel der abgegebenen Stimmen umfaßt.“
  * § 30b Abs 3 Satz 3: „Der Gesellschaftsvertrag kann diese Mehrheit durch eine andere ersetzen und noch andere Erfordernisse aufstellen.“
  * § 30b Abs 4 Satz 1: „Die Bestellung des ersten Aufsichtsrats bei Errichtung der Gesellschaft gilt bis zum Gesellschafterbeschluß, der nach Ablauf eines Jahres seit der Eintragung der Gesellschaft in das Firmenbuch zur Beschlußfassung über die Entlastung stattfindet.“
  * § 30b Abs 4 Satz 2: „Sie kann vorher durch Gesellschafterbeschluß mit einfacher Stimmenmehrheit widerrufen werden.“
  * § 30b Abs 5: „Das Gericht hat auf Antrag einer Minderheit, deren Anteile zusammen den zehnten Teil des Stammkapitals erreichen, ein Aufsichtsratsmitglied abzuberufen, wenn hiefür ein wichtiger Grund vorliegt.“
* **§ 30c GmbHG:**
  * § 30c Abs 1: „Der Gesellschaftsvertrag kann bestimmten Gesellschaftern oder den jeweiligen Inhabern bestimmter Geschäftsanteile das Recht einräumen, Mitglieder in den Aufsichtsrat zu entsenden.“
  * § 30c Abs 2: „Das Entsendungsrecht kann nur den Inhabern solcher Geschäftsanteile eingeräumt werden, deren Übertragung an die Zustimmung der Gesellschaft gebunden ist.“
  * § 30c Abs 3: „Die entsandten Aufsichtsratsmitglieder können von den Entsendungsberechtigten jederzeit abberufen und durch andere ersetzt werden.“
  * § 30c Abs 4: „Sind die im Gesellschaftsvertrag bestimmten Voraussetzungen des Entsendungsrechts weggefallen, so kann durch Gesellschafterbeschluß das entsandte Mitglied mit einfacher Stimmenmehrheit abberufen werden.“
* **§ 30d GmbHG:**
  * § 30d Abs 1 Satz 1: „Gehört dem Aufsichtsrat länger als drei Monate weniger als die zur Beschlußfähigkeit nötige Zahl von Mitgliedern an, so hat ihn das Gericht auf Antrag der Geschäftsführer, eines Aufsichtsratsmitglieds oder eines Gesellschafters auf diese Zahl zu ergänzen.“
  * § 30d Abs 1 Satz 2: „Die Geschäftsführer sind verpflichtet, den Antrag zu stellen.“
  * § 30d Abs 2: „Wenn ein Aufsichtsrat nach Gesetz oder Gesellschaftsvertrag bestellt werden muß, hat das Gericht die Bestellung gemäß Abs. 1 von Amts wegen vorzunehmen.“
  * § 30d Abs 3: „Das Gericht hat die von ihm bestellten Mitglieder abzuberufen, wenn die Voraussetzungen weggefallen sind.“
* **§ 30e GmbHG:**
  * § 30e Abs 1 Satz 1: „Die Aufsichtsratsmitglieder können nicht zugleich Geschäftsführer oder dauernd Vertreter von Geschäftsführern der Gesellschaft oder ihrer Tochterunternehmen (§ 189a Z 7 UGB) sein.“
  * § 30e Abs 1 Satz 2: „Sie können auch nicht als Angestellte die Geschäfte der Gesellschaft führen.“
  * § 30e Abs 2 Satz 1: „Nur für einen im voraus begrenzten Zeitraum können durch Gesellschafterbeschluß einzelne Aufsichtsratsmitglieder zu Vertretern von behinderten Geschäftsführern bestellt werden.“
  * § 30e Abs 2 Satz 2: „In dieser Zeit dürfen sie keine Tätigkeit als Aufsichtsratsmitglied ausüben.“
  * § 30e Abs 2 Satz 3: „Das Wettbewerbsverbot für Geschäftsführer gilt für sie nicht.“
* **§ 30f GmbHG:**
  * § 30f Abs 1: „Die Geschäftsführer haben jede Neubestellung und Abberufung von Aufsichtsratsmitgliedern unverzüglich mit Angabe deren Namen und Geburtsdatum zur Eintragung in das Firmenbuch anzumelden.“
  * § 30f Abs 2: „§ 26 Abs. 2 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 30a (0 Treffer), § 30b (4 Treffer), § 30c (2 Treffer), § 30d (1 Treffer), § 30e (1 Treffer), § 30f (0 Treffer); alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 30b, OGH **RS0006938** (`ECLI:AT:OGH0002:1966:RS0006938`, 7Ob183/66; 7Ob228/72; 6Ob18/89; 6Ob19/89; 6Ob8/90; 6Ob14/07p; 6Ob35/07a; 6Ob168/07k; 6Ob167/07p; 6Ob32/15x; 6Ob154/18t; 6Ob102/19x; 6Ob33/20a; 6Ob39/21k; 6Ob38/21p; 6Ob112/21w; 6Ob114/21i; 6Ob73/22m; 6Ob99/23m; 2024-02-21): »Wird einem im Gesellschaftsvertrag zum Geschäftsführer bestellten Gesellschafter, der nach dem Vertrag nur aus wichtigen Gründen abberufen werden darf, die Geschäftsführung entzogen, so kann er die Verfügung des Registergerichtes oder der höheren Instanz, durch die die auf Grund des Beschlusses der Generalversammlung sich ergebende Eintragung angeordnet wird, nicht mit Rekurs anfechten.« Einordnung: Betrifft den Rekurs des abberufenen Geschäftsführers im Firmenbuchverfahren, nicht den Aufsichtsrat (Entscheidungen von 1966 bis 2024); für §§ 30a bis 30f ohne Gehalt, nicht modelliert.
* § 30b und § 30d, OGH **RS0133549** (`ECLI:AT:OGH0002:2021:RS0133549`, 6Ob155/20t; 2021-02-18): »Eine Geschäftsordnung des Aufsichtsrats kann die Funktionsperiode von Aufsichtsratsmitgliedern nicht wirksam verkürzen.« Einordnung: Die Funktionsperiode endet vorzeitig nur auf den Wegen des Gesetzes (Entscheidung von 2021); stimmt mit § 30b Abs 3 und 5 überein, die nur Widerruf und gerichtliche Abberufung nennen; modelliert in `verkuerzungsweg30b` (`hoechstdauer30b_grenze`).
* § 30b und § 30e, OGH **RS0108622** (`ECLI:AT:OGH0002:1997:RS0108622`, 6Ob174/97z; 6Ob27/99k; 6Ob142/05h; 6Ob239/08b; 6Ob35/16i; 6Ob187/17v; 6Ob168/20d; 6Ob167/20g; 6Ob166/20k; 2020-09-29): »Die gegen öffentliches Interesse verstoßende Verletzung zwingender Bestimmungen des GmbHG in einem Gesellschafterbeschluss - hier: § 30e Abs 1 zweiter Satz iVm § 30b GmbHG - kann das Firmenbuchgericht im Rahmen seiner materiellen Prüfungspflicht zum Inhalt der Abweisung eines Eintragungsgesuches machen.« Einordnung: Gibt dem Firmenbuchgericht eine Folge der Wahl entgegen § 30e Abs 1 Satz 2, die der Wortlaut nicht nennt (Entscheidungen von 1997 bis 2020); modelliert in `abweisungDerEintragung30e`, gezeigt in `eintragung30e_rechtsprechung` (siehe Spannungen).
* § 30b, OGH **RS0132800** (`ECLI:AT:OGH0002:2019:RS0132800`, 6Ob1/19v; 2019-05-23): »Nach § 30b GmbHG hat das Gericht auf Antrag einer Minderheit, deren Anteile zusammen den zehnten Teil des Stammkapitals erreichen, ein Aufsichtsratsmitglied abzuberufen, wenn hiefür ein wichtiger Grund vorliegt. Die Unzumutbarkeit der Mandatsfortsetzung bloß für die Minderheitsgesellschafterin reicht allerdings nicht aus. Ein Aufsichtsratsmitglied braucht auch die Verfolgung eigener Interessen nicht schon deswegen zu unterlassen, weil diese sich für das Unternehmen nachteilig auswirken könnten. Gemäß § 30b Abs 1a GmbHG haben die vorgeschlagenen Personen vor der Wahl zum Aufsichtsrat alle Umstände dazulegen, die die Besorgnis der Befangenheit begründen könnten. Dabei sind etwa die Tätigkeit in einem Konkurrenzunternehmen, geschäftliche Beziehungen zu einzelnen Gesellschaftern oder eine regelmäßige Beratungstätigkeit für den Vorstand – zu denken wäre insbesondere an Beratungsmandate von Rechtsanwälten – mitzuteilen. Eine unvollständige, irreführende oder unrichtige Auskunft kann einen wichtigen Grund für die Abberufung des Aufsichtsratsmitglieds bilden. Aufgrund des Umstands, dass mit einer gerichtlichen Abberufung doch erheblich in die Gesellschaft eingegriffen würde, deren Generalversammlung das Aufsichtsratsmitglied gewählt hat, soll die Abberufung – dies im Gegensatz zur Privatstiftung, bei der dem Gericht aufgrund des der Privatstiftung immanenten „Kontrolldefizits“ eine deutlich wichtigere Rolle zukommt – nur ultima ratio sein. Es ist gerade nicht Sinn und Zweck des Antrags nach § 30b Abs 5 GmbHG, sich bloß eines unangenehmen Aufsichtsratsmitglieds zu entledigen.« Einordnung: Maßstab für den wichtigen Grund nach § 30b Abs 5 und Verbindung zu Abs 1a (Entscheidung von 2019); steckt in der Wertung zum wichtigen Grund in `gerichtlicheAbberufung30b`, nicht gerechnet.
* § 30c, OGH **RS0133547** (`ECLI:AT:OGH0002:2021:RS0133547`, 6Ob155/20t; 6Ob192/21k; 2022-04-06): »Ein im Gesellschaftsvertrag namentlich genannten Gesellschaftern eingeräumtes Entsendungsrecht ist höchstpersönlich und damit unübertragbar. Es erlischt mit dem Verlust der Gesellschafterstellung.« Einordnung: Geht über den Wortlaut des § 30c Abs 1 hinaus (Entscheidungen von 2021 und 2022); modelliert in `namentlichesRechtBestehtFort30c`, gezeigt in `entsendung30c_rechtsprechung` (siehe Spannungen).
* § 30c, OGH **RS0133548** (`ECLI:AT:OGH0002:2021:RS0133548`, 6Ob155/20t; 2021-02-18): »§ 30c GmbHG sieht eine zeitlich befristete Entsendung eines entsandten Aufsichtsratsmitglieds nicht vor. Der Entsandte bleibt so lange Aufsichtsratsmitglied, bis er entweder nach § 30c Abs 3 oder 4 GmbHG abberufen wird.« Einordnung: Ergänzt § 30c Abs 3 und 4 um die Dauer des Amtes (Entscheidung von 2021); modelliert in `entsandterBleibt30c`, gezeigt in `entsendung30c_rechtsprechung` (siehe Spannungen).

## Spannungen

### Das namentlich eingeräumte Entsendungsrecht ist höchstpersönlich
**Art:** Ergänzung

**Wortlaut:** § 30c Abs 1 GmbHG: „Der Gesellschaftsvertrag kann bestimmten Gesellschaftern oder den jeweiligen Inhabern bestimmter Geschäftsanteile das Recht einräumen, Mitglieder in den Aufsichtsrat zu entsenden.“ (`NOR12039467`)

**Rechtsprechung:** OGH RS0133547, Entscheidungen von 2021 und 2022: »Ein im Gesellschaftsvertrag namentlich genannten Gesellschaftern eingeräumtes Entsendungsrecht ist höchstpersönlich und damit unübertragbar. Es erlischt mit dem Verlust der Gesellschafterstellung.«

**Modell:** `namentlichesRechtBestehtFort30c` mit der Sicht nach dem Wortlaut (Übertragung und Verlust der Gesellschafterstellung ‚nicht geregelt‘) und nach der Rechtsprechung (beides `ausgeschlossen`); `entsendung30c_rechtsprechung` zeigt den Unterschied.

### Die Entsendung ist nicht befristet
**Art:** Ergänzung

**Wortlaut:** § 30c Abs 3 GmbHG: „Die entsandten Aufsichtsratsmitglieder können von den Entsendungsberechtigten jederzeit abberufen und durch andere ersetzt werden.“ (`NOR12039467`)

**Rechtsprechung:** OGH RS0133548, Entscheidung von 2021: »§ 30c GmbHG sieht eine zeitlich befristete Entsendung eines entsandten Aufsichtsratsmitglieds nicht vor. Der Entsandte bleibt so lange Aufsichtsratsmitglied, bis er entweder nach § 30c Abs 3 oder 4 GmbHG abberufen wird.«

**Modell:** `entsandterBleibt30c` gibt für ein nicht abberufenes Mitglied nach der Rechtsprechung `besteht` (es bleibt im Amt), nach dem Wortlaut ‚nicht geregelt‘; nach einer Abberufung in beiden Sichten `ausgeschlossen` (`entsendung30c_rechtsprechung`).

### Das Firmenbuchgericht darf die Eintragung einer unvereinbaren Wahl abweisen
**Art:** Ergänzung

**Wortlaut:** § 30e Abs 1 Satz 2 GmbHG: „Sie können auch nicht als Angestellte die Geschäfte der Gesellschaft führen.“ (`NOR40167761`)

**Rechtsprechung:** OGH RS0108622, Entscheidungen von 1997 bis 2020: »Die gegen öffentliches Interesse verstoßende Verletzung zwingender Bestimmungen des GmbHG in einem Gesellschafterbeschluss - hier: § 30e Abs 1 zweiter Satz iVm § 30b GmbHG - kann das Firmenbuchgericht im Rahmen seiner materiellen Prüfungspflicht zum Inhalt der Abweisung eines Eintragungsgesuches machen.«

**Modell:** `unvereinbar30e` folgt dem Wortlaut (die Stellung ist ausgeschlossen, zum Firmenbuch sagt der Satz nichts); `abweisungDerEintragung30e` gibt dem Gericht nach dem Rechtssatz die Befugnis zur Abweisung beim geschäftsführenden Angestellten und lässt die Übertragung auf Satz 1 (Geschäftsführer, dauernder Vertreter) `offen`, weil der Rechtssatz nur Satz 2 nennt (`eintragung30e_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Welche Sitze Abs 3 abzieht (§ 30a Abs 3):** ‚bis zu zehn Sitze‘ sagt nicht, welche, wenn es mehr Sitze der Interessenwahrung gibt, und ob ein Vorsitz dabei mit seinem doppelten Gewicht wegfällt; `sitzeAmStichtag30a` rechnet die Spanne, `hoechstzahlErreicht30a` gibt dazwischen `offen` (`interessenwahrung30a_beispiele`).
* **Letzter Tag eines Sitzes (§ 30a Abs 5):** Ob ein Sitz an seinem letzten Tag noch zählt, sagt der Text nicht; an diesem Tag ist das Ergebnis `offen` (`berufung30a_abs5`).
* **‚Ein Drittel‘ je Wahlgang oder in Summe (§ 30b Abs 1 Satz 3):** ‚wenigstens der dritte Teil aller abgegebenen Stimmen bei allen vorangegangenen Wahlen‘ lässt beide Lesarten zu; gehen sie auseinander, ist das Ergebnis `offen` (`letzteStelle30b_grenzen`); die Lesart je Wahlgang ist die strengere (`je_wahlgang_strenger30b`).
* **Bezug von ‚Diese Vorschrift‘ (§ 30b Abs 1 Satz 4):** Ob Satz 4 nur die Erklärung für die letzte Stelle (Satz 3) oder auch das Verlangen der abgesonderten Wahl (Satz 2) sperrt, sagt der Text nicht; Lesart `Bezug30b`, für Satz 2 mit einem Minderheitsmitglied im Aufsichtsrat `offen` (`abgesondert30b_grenzen`), Satz 3 ist nach beiden gesperrt.
* **Jahrestag der Eintragung (§ 30b Abs 4 Satz 1):** Ob ein Entlastungsbeschluss am Jahrestag ‚nach Ablauf eines Jahres‘ stattfindet, sagt der Text nicht; `ersterAufsichtsratEndet30b` gibt `offen` (`ersterAufsichtsrat30b_grenze`).
* **Abweichende Mehrheit beim ersten Aufsichtsrat (§ 30b Abs 3 Satz 3 und Abs 4 Satz 2):** Ob der Gesellschaftsvertrag auch die einfache Mehrheit des Abs 4 Satz 2 ersetzen kann, sagt der Text nicht; das Modell wendet beim ersten Aufsichtsrat nur Abs 4 Satz 2 an.
* **‚länger als drei Monate‘ (§ 30d Abs 1):** Am Tag drei Monate nach Beginn der Unterbesetzung ist das Ergebnis `offen` (`ergaenzung30d_grenze`); am Monatsende rechnet `Datum.plusMonate` mit der Klemmregel (30. November bis 28. Februar, `antrag30d_beispiele`).
* **Anderes Ausscheiden (§ 30f Abs 1):** Der Absatz nennt Neubestellung und Abberufung; Ablauf der Funktionsperiode, Rücktritt und Tod nennt er nicht (‚nicht geregelt‘ in `anmeldepflicht30f`).
* **Verschiebung des Verjährungsendes (§ 30f Abs 2 iVm § 26 Abs 2 Satz 2):** Der Text sagt nicht, ob ein Ende am Samstag, Sonntag oder Feiertag verschoben wird; gerechnet wird wie in § 26 Abs 2 Satz 2 (`GmbHG.Haftung25`): Sonntag und Feiertag verschieben (RS0017550), der Samstag ist zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb `offen` (`verjaehrung30f_feiertag`, `haftung30f_wie_haftung26`).

## Befunde

Das Modul `Aufsichtsrat30a` bildet §§ 30a bis 30f in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Höchstzahl der Sitze (`hoechstzahl30a_grenze`, `interessenwahrung30a_beispiele`, `berufung30a_abs5`, `andere_gremien_unerheblich30a`):** Neun Sitze sind kein Hindernis, zehn schon; acht Sitze und ein Vorsitz zählen zehn; der Verwaltungsrat einer SE zählt, andere Gremien nie; Abs 3 zieht höchstens zehn Sitze ab; endet ein Sitz am 30. Juni, ist die Berufung am 29. Juni ausgeschlossen, am 30. Juni offen, am 1. Juli frei.
* **Persönliche Voraussetzungen (`keine_natuerliche_person30a`, `verflechtung30a_beispiele`):** Wer keine natürliche Person ist, kann nie Mitglied sein; Tochterunternehmen und Beteiligung (Vermutung ab 20 Prozent) sind über § 189a UGB gerechnet.
* **Wahl (`weg30b_beispiele`, `abgesondert30b_grenzen`, `letzteStelle30b_grenzen`, `je_wahlgang_strenger30b`, `darlegung30b_beispiele`):** 300 von 900 vertretenen Kapitalanteilen können die abgesonderte Wahl verlangen, 299 nicht; 30 von 90 Stimmen in jedem Wahlgang genügen für die letzte Stelle, 29 nicht.
* **Dauer und Ende (`hoechstdauer30b_grenze`, `widerruf30b_grenzen`, `dreiviertel_reicht_fuer_einfache30b`, `ersterAufsichtsrat30b_grenze`, `abberufung30b_grenze`):** Wahl im Geschäftsjahr 2026: bis zur Entlastung für 2030 zulässig, für 2031 nicht; 75 von 100 Stimmen widerrufen, 74 nicht; beim ersten Aufsichtsrat 51 von 100; 3 500 Euro Anteile bei 35 000 Euro Stammkapital erreichen das Zehntel, 3 499,99 Euro nicht.
* **Entsendung (`entsendung30c_beispiele`, `entsendung30c_rechtsprechung`):** Einräumung nur bei vinkulierten Anteilen; Abberufung durch den Berechtigten jederzeit, durch Beschluss nur nach Wegfall der Voraussetzungen und mit einfacher Mehrheit.
* **Gerichtliche Ergänzung (`ergaenzung30d_grenze`, `antrag30d_beispiele`, `unterbesetzt_nie_beschlussfaehig30d`):** Unterbesetzt seit 15. Jänner 2026: am 14. April keine Ergänzung, am 15. April offen, am 16. April Pflicht des Gerichts; § 30d und § 30g Abs 5 rechnen mit derselben Zahl.
* **Unvereinbarkeit (`unvereinbar30e_beispiele`, `geschaeftsfuehrer_nie_aufsichtsrat30e`, `vertretung30e_grenzen`, `eintragung30e_rechtsprechung`):** Der Geschäftsführer der Gesellschaft ist nie zugleich Mitglied; das Tätigkeitsverbot des befristeten Vertreters gilt vom ersten bis zum letzten Tag des Zeitraums.
* **Anmeldung und Haftung (`anmeldung30f_beispiele`, `verjaehrung30f_feiertag`):** Anmeldung am 8. Dezember 2021: Ende am 8. Dezember 2026 (Feiertag), verschoben auf den 9. Dezember; Anmeldung am 12. Dezember 2021: Ende am Samstag, nach Art 5 EuFrÜb Montag, 14. Dezember. Ansprüche Dritter verjähren nach § 1489 ABGB (drei Jahre ab Kenntnis), wie in § 26 Abs 2 Satz 2; eine Klage vor der Anmeldung ist unmöglich (`none`). Nach den fünf Jahren ist der Anspruch der Gesellschaft nur dann sicher verjährt, wenn eine Vorsatzstraftat ausscheidet.
* **Vergleich mit älteren Modulen (`vergleich_aktg30e`):** Kein Modul des Projekts bildet §§ 30a bis 30f ab (Suche nach `30a` bis `30f` in `AustrianLawLean`). `AktG.Grundzuege.kannAufsichtsratSein` (§ 90 AktG) ist nur ein Gegenstück für die Aktiengesellschaft; es stimmt mit § 30e Abs 1 Satz 1 für den Geschäftsführer überein.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ und ‚müssen‘ sind notwendige Bedingungen (`notwendigeBedingung`); Ordnungsvorschriften ohne genannte Folge (§ 30b Abs 1a, § 30f Abs 1 Angaben) liefern Listen fehlender Angaben, keinen Ausschluss.
* Sitze der Interessenwahrung (§ 30a Abs 3) fallen ganz weg; Abs 5 wird über den Stichtag der Berufung gerechnet.
* ‚ein Drittel‘ und ‚der dritte Teil‘ sind Mindestanteile (gleich viel genügt); ‚drei Viertel‘ ebenso; einfache Mehrheit heißt mehr als die Hälfte der abgegebenen Stimmen; Geldbeträge in Cent.
* Geschäftsjahre in § 30b Abs 2 sind laufende Nummern; die Höchstdauer ist das Geschäftsjahr der Wahl plus vier.
* Fristen über `Datum.plusJahre` und `Datum.plusMonate` (Klemmregel am Monatsende); Abkühlung, Unterbesetzung und Jahresfrist als bloßer Zeitablauf; nur das Verjährungsende nach § 30f Abs 2 wird verschoben, mit `Haftung25.fuenfJahreAb25` (offen zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb, wie bei § 25 Abs 6 und § 26 Abs 2).
* § 30f Abs 2 wird über § 26 Abs 2 (`NOR12023013`) sinngemäß gelesen: Haftung zur ungeteilten Hand bei Verschulden und Schaden (je Wertung), Verjährung der Ansprüche der Gesellschaft in fünf Jahren nach der Anmeldung (danach bei möglicher Vorsatzstraftat offen, wie § 25 Abs 6), der Ansprüche Dritter nach § 1489 ABGB (`ABGB.VerjaehrungSchadenersatz`, wie `Haftung25.klageRechtzeitig26`). Der Halbsatz zur Anschrift eines Gesellschafters hat in § 30f keinen Gegenstand.
* Ob ein Merkmal vorliegt (Beherrschung, konzernmäßige Verbindung, dauernde Verbindung, wichtiger Grund, Behinderung, Wegfall der Voraussetzungen, Verschulden, Schaden), ist je Merkmal eine Wertung ohne Voreinstellung.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `tag30a`, `einfacheSitze30a`, `keineAnteile30a` und die Musterfälle, Verzeichnis `~/scratch/mut/gmbhg/Aufsichtsrat30a`). Erster Lauf: 322 Mutanten, 284 gültig, 253 getötet, 31 überlebt, 38 ungültig. 24 Überlebende waren nicht gleichwertig und sind mit Sätzen gebunden: elf in `abzug30a` (Grenze zehn, Gewicht zwei, Reihenfolge des Abzugs; `abzug30a_werte`), die übrigen an Grenzen gültiger Eingaben in `letzteStelle30b`, `mehrheitErreicht30b`, `ersterAufsichtsratEndet30b`, `gerichtlicheAbberufung30b`, `laengerAlsDreiMonate30d`, `abberufungGerichtlichBestellter30d` und `taetigkeitImAufsichtsrat30e` (`grenzeingaben30a`). Zweiter Lauf: 322 Mutanten, 284 gültig, 277 getötet, 7 überlebt, 38 ungültig (Fehler in einer Definition).

* **Überlebende (7), alle gleichwertig:** In `abzug30a` steht zweimal `10 - min … 11` statt `10 - min … 10`; die beiden unterscheiden sich nur ab elf, und dann ergeben beide wegen der `Nat`-Subtraktion null. In `vertreterEinerTochter30a`, `ueberkreuz30a`, `mitgliedKannSein30a` und `unvereinbar30e` (zweimal) sind Argumente von `Wertung.und`, `Wertung.oder` bzw. `UGB.RechnungslegungBegriffe.tochterunternehmen` (ein `Wertung.oder`) vertauscht; beide sind kommutativ.
* **Sätze ohne brechenden Werkzeug-Mutanten (2 von 31):** `unterbesetzt_nie_beschlussfaehig30d` ist ein Allsatz über `Ausschuesse30g.beschlussfaehig30g` und `Ausschuesse30g.noetigeZahl30g` aus dem anderen Modul, die hier nicht mutiert werden; deren Mutanten bricht `beschlussfaehig30g_grenzen`. `verjaehrung30f_feiertag` prüft `verjaehrungsendeGesellschaft30f` und `verjaehrt30f`, die keinen gültigen Werkzeug-Mutanten haben; ihre Handmutanten (unten) bricht er.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `verkuerzungsweg30b`, `wettbewerbsverbotGilt30e`, `abweisungDerEintragung30e`, `anmeldepflicht30f`, `verjaehrt30f`; acht Handmutanten (je ein Zweig auf einen anderen Ausgang gesetzt; in `verjaehrt30f` das `Wertung.nicht` weggelassen; in `verjaehrungsendeGesellschaft30f` vier statt fünf Jahre), alle getötet (`hoechstdauer30b_grenze`, `vertretung30e_grenzen`, `eintragung30e_rechtsprechung`, `anmeldung30f_beispiele`, `verjaehrung30f_feiertag`).
* **Definitionen ohne Killer:** keine.
* **Nachlauf nach der Zusammenführung (19. Dezember 2026, `-j 2`, `--def verjaehrungsendeGesellschaft30f --def verjaehrt30f`, Verzeichnis `~/scratch/mut/gmbhg/p2final`):** Beide rechnen jetzt mit `Haftung25.fuenfJahreAb25` (offener Rahmen statt eines Parameters `Regel`). Die zwei Werkzeug-Mutanten sind ungültig (Typfehler). Fünf Handmutanten (fester Rahmen `abgb903`, `art5` oder `keine`, Beginn ein Jahr später, `Wertung.nicht` weggelassen), alle getötet durch `verjaehrung30f_feiertag` (`decide`).
* **Nachlauf nach dem Review (19. Dezember 2026, `-j 2`, `--def abgesonderteWahlNach30b --def abgesonderteWahl30b --def verjaehrt30f`, Verzeichnis `~/scratch/mut/gmbhg/p2review`):** 30 Mutanten, 24 gültig, 23 getötet, 1 überlebt, 6 ungültig. Der Überlebende negiert das Minderheitsmitglied in der Lesart `nurSatz3`; gleichwertig, bewiesen in `abgesondert30b_nurSatz3_ohne_minderheit`. `verjaehrt30f` hat keinen gültigen Werkzeug-Mutanten (reicht an `Haftung25.klageRechtzeitig26` weiter, dessen Mutanten dort getötet sind).

## Nicht modelliert

Nicht abgebildet sind: der Verwaltungsrat nach §§ 38 ff SEG (die Art des Gremiums ist Eingabe in `Sitz30a`); die Frage, welche Sitze der Interessenwahrung dienen (Eingabe); der Inhalt des wichtigen Grundes nach § 30b Abs 5 (Wertung; Maßstab RS0132800); die Verfahren vor dem Firmenbuchgericht und dem Außerstreitgericht (Rekurs, RS0006938); andere allgemeine Verjährungsregeln für Ansprüche Dritter als § 1489 ABGB (§ 26 Abs 2 Satz 2 zweiter Halbsatz; gerechnet ist nur § 1489 ABGB über `ABGB.VerjaehrungSchadenersatz`); das Wettbewerbsverbot selbst (§ 24); der Inhalt der Geschäftsordnung des Aufsichtsrats.

Alle Stellen der §§ 30a bis 30f sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a, 30b, 30c, 30d, 30e, 30f GmbHG, OGH RS0133549, RS0108622, RS0132800, RS0133547, RS0133548 | `hoechstzahl30a_grenze`, `berufung30a_abs5`, `keine_natuerliche_person30a`, `abgesondert30b_grenzen`, `letzteStelle30b_grenzen`, `je_wahlgang_strenger30b`, `widerruf30b_grenzen`, `ersterAufsichtsrat30b_grenze`, `abberufung30b_grenze`, `entsendung30c_rechtsprechung`, `ergaenzung30d_grenze`, `unterbesetzt_nie_beschlussfaehig30d`, `geschaeftsfuehrer_nie_aufsichtsrat30e`, `eintragung30e_rechtsprechung`, `verjaehrung30f_feiertag`

namespace AustrianLawLean.GmbHG.Aufsichtsrat30a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.UGB.RechnungslegungBegriffe (Anteile beteiligung tochterunternehmen)
open AustrianLawLean.GmbHG.Ausschuesse30g (noetigeZahl30g beschlussfaehig30g Gremium30g)

/-! ## Persönliche Voraussetzungen und Höchstzahl der Sitze (§ 30a) -/

/-- In welcher Gesellschaft ein Sitz besteht (§ 30a Abs 2 Z 1 und Abs 4). -/
inductive Gesellschaftsart30a where
  /-- Aufsichtsrat einer Kapitalgesellschaft. -/
  | kapitalgesellschaft
  /-- Verwaltungsrat einer SE (§§ 38 ff SEG; Abs 4: gleichzuhalten). -/
  | verwaltungsratSE
  /-- Ein anderes Gremium (zählt nicht). -/
  | andere
  deriving DecidableEq, Repr

/-- Wie lange ein Sitz dauert. -/
inductive Sitzende30a where
  | dauertAn
  /-- Der Sitz endet mit diesem Tag. -/
  | endetAm (d : Datum)
  deriving DecidableEq, Repr

/-- Ein Sitz, den die Person innehat (Tatsachen ohne Voreinstellung).
    * `vorsitz`: Tätigkeit als Vorsitzender (Abs 2 Z 1: doppelt anzurechnen);
    * `interessenwahrung`: gewählt oder entsandt, um die wirtschaftlichen Interessen des Bundes, eines Landes, eines Gemeindeverbandes, einer Gemeinde oder eines konzernmäßig verbundenen oder beteiligten Unternehmens zu wahren (Abs 3; die Einordnung ist Eingabe). -/
structure Sitz30a where
  art : Gesellschaftsart30a
  vorsitz : Bool
  interessenwahrung : Bool
  ende : Sitzende30a
  deriving DecidableEq, Repr

/-- Gewicht eines Sitzes auf die Höchstzahl: Vorsitz doppelt, sonst einfach; andere Gremien null (Abs 2 Z 1, Abs 4). -/
def gewicht30a (s : Sitz30a) : Nat :=
  match s.art with
  | .andere => 0
  | .kapitalgesellschaft | .verwaltungsratSE => if s.vorsitz then 2 else 1

/-- Ob der Sitz am Stichtag zählt: `mitEndtag` entscheidet, ob ein Sitz an seinem letzten Tag noch zählt (Lesart, siehe `sitzeAmStichtag30a`). -/
def zaehltAm30a (mitEndtag : Bool) (stichtag : Datum) (s : Sitz30a) : Bool :=
  match s.ende with
  | .dauertAn => true
  | .endetAm e => decide (stichtag.toTag < e.toTag) || (mitEndtag && decide (stichtag.toTag = e.toTag))

/-- Die Summe der Gewichte einer Liste von Sitzen. -/
def summe30a (ss : List Sitz30a) : Nat :=
  ss.foldr (fun s n => gewicht30a s + n) 0

/-- **§ 30a Abs 3 (Abzug):** Bis zu zehn Sitze der Interessenwahrung sind nicht anzurechnen. Welche zehn, wenn es mehr sind, und ob ein solcher Sitz als Vorsitz mit seinem doppelten Gewicht wegfällt, sagt der Text nicht; der Abzug ist hier die Spanne zwischen dem kleinsten (`vorsitzZuerst = false`: zuerst einfache Sitze) und dem größten Abzug (`vorsitzZuerst = true`: zuerst Vorsitze). Ein nicht anzurechnender Sitz fällt ganz weg (Annahme). -/
def abzug30a (vorsitzZuerst : Bool) (ss : List Sitz30a) : Nat :=
  let i := ss.filter (fun s => s.interessenwahrung && gewicht30a s != 0)
  let i2 := (i.filter (fun s => gewicht30a s == 2)).length
  let i1 := (i.filter (fun s => gewicht30a s == 1)).length
  if vorsitzZuerst then 2 * min i2 10 + min i1 (10 - min i2 10)
  else min i1 10 + 2 * min i2 (10 - min i1 10)

/-- **§ 30a Abs 2 Z 1, Abs 3 bis 5:** Die anrechenbaren Sitze am Stichtag als Spanne (kleinste, größte Zahl): kleinste mit dem größten Abzug nach Abs 3 und ohne Sitze, die am Stichtag enden; größte mit dem kleinsten Abzug und mit ihnen. Abs 5 (‚erst berufen …, sobald hiedurch die gesetzliche Höchstzahl nicht mehr überschritten wird‘) steckt im Stichtag: Gezählt werden die Sitze, die am Tag der Berufung noch bestehen.
    * @key p30a/abs2/z1
    * @key p30a/abs3
    * @key p30a/abs4
    * @key p30a/abs5 -/
def sitzeAmStichtag30a (ss : List Sitz30a) (stichtag : Datum) : Nat × Nat :=
  let ohne := ss.filter (zaehltAm30a false stichtag)
  let mit := ss.filter (zaehltAm30a true stichtag)
  (summe30a ohne - abzug30a true ohne, summe30a mit - abzug30a false mit)

/-- **§ 30a Abs 2 Z 1 und Abs 5:** Ist die Höchstzahl erreicht (‚bereits in zehn Kapitalgesellschaften‘, Vorsitz doppelt)? `ja`, wenn auch die kleinste Zahl zehn erreicht; `nein`, wenn auch die größte darunter bleibt; sonst `offen` (Lesarten zu Abs 3 und zum letzten Tag eines Sitzes).
    * @key p30a/abs2/z1
    * @key p30a/abs5 -/
def hoechstzahlErreicht30a (ss : List Sitz30a) (stichtag : Datum) : Wertung :=
  let p := sitzeAmStichtag30a ss stichtag
  if 10 ≤ p.1 then .ja else if p.2 < 10 then .nein else .offen

/-- **§ 30a Abs 2 Z 2:** gesetzlicher Vertreter eines Tochterunternehmens (§ 189a Z 7 UGB) der Gesellschaft: Ob das Unternehmen Tochterunternehmen ist, rechnet `UGB.RechnungslegungBegriffe.tochterunternehmen` aus den Wertungen zur unmittelbaren und mittelbaren Beherrschung.
    * @key p30a/abs2/z2 -/
def vertreterEinerTochter30a (gesetzlicherVertreter : Bool) (unmittelbarBeherrscht mittelbarBeherrscht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gesetzlicherVertreter) (tochterunternehmen unmittelbarBeherrscht mittelbarBeherrscht)

/-- **§ 30a Abs 2 Z 3:** gesetzlicher Vertreter einer anderen Kapitalgesellschaft, deren Aufsichtsrat ein Geschäftsführer der Gesellschaft angehört (Überkreuzverflechtung), ‚es sei denn‘, eine der Gesellschaften ist mit der anderen konzernmäßig verbunden (Wertung) oder an ihr unternehmerisch beteiligt (§ 189a Z 2 UGB, in beide Richtungen über `UGB.RechnungslegungBegriffe.beteiligung` gerechnet).
    * @key p30a/abs2/z3 -/
def ueberkreuz30a (vertreterDerAnderen geschaeftsfuehrerImAufsichtsratDerAnderen : Bool) (konzernmaessigVerbunden : Wertung)
    (gesellschaftAnAnderer andereAnGesellschaft : Anteile) : Wertung :=
  Wertung.und (Wertung.ofBool (vertreterDerAnderen && geschaeftsfuehrerImAufsichtsratDerAnderen))
    (Wertung.nicht (Wertung.oder konzernmaessigVerbunden (Wertung.oder (beteiligung gesellschaftAnAnderer) (beteiligung andereAnGesellschaft))))

/-- **§ 30a Abs 1 und Abs 2:** Kann die Person Mitglied des Aufsichtsrats sein? Abs 1: ‚müssen natürliche Personen sein‘ (notwendige Bedingung); Abs 2 Satz 1: ‚kann nicht sein, wer‘ einen der Gründe der Z 1 bis 3 erfüllt (Ausschluss). Feststehend ausgeschlossen schlägt offen; ohne Hindernis ‚nicht geregelt‘ (der Paragraph nennt nur Hindernisse).
    * @key p30a/abs1
    * @key p30a/abs2/satz1 -/
def mitgliedKannSein30a (natuerlichePerson : Bool) (ss : List Sitz30a) (stichtag : Datum) (z2 z3 : Wertung) : Ausgang :=
  kombiniere (notwendigeBedingung (Wertung.ofBool natuerlichePerson))
    (ausschlussWenn (Wertung.oder (hoechstzahlErreicht30a ss stichtag) (Wertung.oder z2 z3)))

/-! ## Wahl, Funktionsperiode, Widerruf und gerichtliche Abberufung (§ 30b) -/

/-- Wie ein Aufsichtsratsmitglied in sein Amt kommt. -/
inductive Weg30b where
  /-- Wahl durch Gesellschafterbeschluss (§ 30b Abs 1 Satz 1). -/
  | wahl
  /-- Entsendung (§ 30c). -/
  | entsendung
  /-- Bestellung durch das Gericht (§ 30d). -/
  | gericht
  | anderer
  deriving DecidableEq, Repr

/-- **§ 30b Abs 1 Satz 1 und § 30c Abs 1:** Die Aufsichtsratsmitglieder ‚werden durch Gesellschafterbeschluß gewählt‘ (`besteht`); die Entsendung ist ein Weg nur, wenn der Gesellschaftsvertrag das Recht einräumt (§ 30c Abs 1); die gerichtliche Bestellung regelt § 30d (`ergaenzung30d`); andere Wege regeln die Paragraphen nicht.
    * @key p30b/abs1/satz1
    * @key p30c/abs1 -/
def weg30b (w : Weg30b) (entsendungsrechtImVertrag : Bool) : Ausgang :=
  match w with
  | .wahl => .besteht
  | .entsendung => if entsendungsrechtImVertrag then .besteht else .nichtGeregelt
  | .gericht | .anderer => .nichtGeregelt

/-- Worauf sich ‚Diese Vorschrift‘ in § 30b Abs 1 Satz 4 bezieht; der Text sagt es nicht. -/
inductive Bezug30b where
  /-- Nur auf Satz 3 (die Erklärung für die letzte Stelle). -/
  | nurSatz3
  /-- Auf Satz 2 und 3 (die abgesonderte Wahl insgesamt). -/
  | satz2und3
  deriving DecidableEq, Repr

/-- **§ 30b Abs 1 Satz 2 und 4 (eine Lesart des Bezugs):** Sind wenigstens drei Mitglieder von derselben Generalversammlung zu wählen, ‚kann von einem Drittel des in der Generalversammlung vertretenen Stammkapitals verlangt werden‘, dass die Wahl für jedes Mitglied abgesondert erfolgt: `besteht` (Recht), wenn das verlangende Kapital mindestens ein Drittel des vertretenen ist (Kreuzmultiplikation; ‚ein Drittel‘ als Mindestanteil gelesen, Annahme); sonst ‚nicht geregelt‘. Satz 4: Solange ein auf diese Art durch die Minderheit gewähltes Mitglied im Aufsichtsrat ist, findet ‚diese Vorschrift‘ keine Anwendung; bezieht sie sich auf Satz 2 und 3 (`satz2und3`), ist das Verlangen dann ‚nicht geregelt‘, bezieht sie sich nur auf Satz 3 (`nurSatz3`), bleibt Satz 2 anwendbar. Kein vertretenes Kapital oder mehr verlangendes als vertretenes ist eine unmögliche Eingabe: `none`.
    * @key p30b/abs1/satz2
    * @key p30b/abs1/satz4 -/
def abgesonderteWahlNach30b (l : Bezug30b) (zuWaehlen verlangendesKapital vertretenesKapital : Nat) (minderheitsmitgliedImAufsichtsrat : Bool) : Option Ausgang :=
  if vertretenesKapital = 0 || vertretenesKapital < verlangendesKapital then none
  else if (minderheitsmitgliedImAufsichtsrat && l == .satz2und3) || zuWaehlen < 3 then some .nichtGeregelt
  else if vertretenesKapital ≤ 3 * verlangendesKapital then some .besteht
  else some .nichtGeregelt

/-- **§ 30b Abs 1 Satz 2 und 4 (beide Lesarten des Bezugs):** Gleich, so das Ergebnis; verschieden (ein Minderheitsmitglied sitzt im Aufsichtsrat und das Drittel verlangt die abgesonderte Wahl), so `offen`.
    * @key p30b/abs1/satz2
    * @key p30b/abs1/satz4 -/
def abgesonderteWahl30b (zuWaehlen verlangendesKapital vertretenesKapital : Nat) (minderheitsmitgliedImAufsichtsrat : Bool) : Option Ausgang :=
  let a := abgesonderteWahlNach30b .nurSatz3 zuWaehlen verlangendesKapital vertretenesKapital minderheitsmitgliedImAufsichtsrat
  let b := abgesonderteWahlNach30b .satz2und3 zuWaehlen verlangendesKapital vertretenesKapital minderheitsmitgliedImAufsichtsrat
  if a = b then a else some .offen

/-- Ein vorangegangener Wahlgang der abgesonderten Wahl (Tatsachen): die Stimmen für die Person, alle abgegebenen Stimmen und ob die Person gewählt wurde. -/
structure Wahlgang30b where
  stimmenFuerPerson : Nat
  abgegebeneStimmen : Nat
  personGewaehlt : Bool
  deriving DecidableEq, Repr

/-- Lesart ‚je Wahlgang‘: In jedem vorangegangenen Wahlgang erhielt die Person wenigstens ein Drittel der abgegebenen Stimmen, ohne gewählt zu werden. -/
def drittelJeWahlgang30b (ws : List Wahlgang30b) : Bool :=
  ws.all (fun w => decide (w.abgegebeneStimmen ≤ 3 * w.stimmenFuerPerson) && !w.personGewaehlt)

/-- Lesart ‚in Summe‘: Über alle vorangegangenen Wahlgänge erhielt die Person wenigstens ein Drittel aller abgegebenen Stimmen und wurde in keinem gewählt. -/
def drittelInSumme30b (ws : List Wahlgang30b) : Bool :=
  let fuer : Nat := ws.foldr (fun w n => w.stimmenFuerPerson + n) 0
  let alle : Nat := ws.foldr (fun w n => w.abgegebeneStimmen + n) 0
  decide (alle ≤ 3 * fuer) && ws.all (fun w => !w.personGewaehlt)

/-- **§ 30b Abs 1 Satz 3 und 4:** Ergibt sich vor der Wahl des letzten Mitglieds, dass ‚wenigstens der dritte Teil aller abgegebenen Stimmen bei allen vorangegangenen Wahlen zugunsten derselben Person, aber ohne Erfolg abgegeben worden ist‘, so ‚muß‘ diese Person ohne weitere Abstimmung als für die letzte Stelle gewählt erklärt werden (`besteht`). Ob das Drittel je Wahlgang oder über alle Wahlgänge zusammen gemeint ist, sagt der Satz nicht: Gehen die Lesarten auseinander, `offen` (`drittelJeWahlgang30b`, `drittelInSumme30b`). Nur im Verfahren der abgesonderten Wahl (Satz 2) und nicht, solange ein Minderheitsmitglied im Aufsichtsrat ist (Satz 4; Satz 3 ist nach beiden Lesarten des Bezugs von ‚Diese Vorschrift‘ erfasst, `Bezug30b`): sonst ‚nicht geregelt‘. Unmögliche Eingaben (`none`): mehr Stimmen für die Person als abgegeben, ein Wahlgang ohne Stimmen, nicht genau so viele vorangegangene Wahlgänge wie Stellen vor der letzten.
    * @key p30b/abs1/satz3
    * @key p30b/abs1/satz4 -/
def letzteStelle30b (zuWaehlen : Nat) (abgesondertVerlangt minderheitsmitgliedImAufsichtsrat : Bool) (ws : List Wahlgang30b) : Option Ausgang :=
  if ws.any (fun w => decide (w.abgegebeneStimmen < w.stimmenFuerPerson) || w.abgegebeneStimmen == 0) || ws.length + 1 != zuWaehlen then none
  else if !abgesondertVerlangt || minderheitsmitgliedImAufsichtsrat || zuWaehlen < 3 then some .nichtGeregelt
  else
    let je := drittelJeWahlgang30b ws
    let summe := drittelInSumme30b ws
    some (folgeWenn (if je && summe then .ja else if !je && !summe then .nein else .offen))

/-- Was vor der Wahl darzulegen ist (§ 30b Abs 1a). -/
inductive Darlegung30b where
  | fachlicheQualifikation
  | beruflicheOderVergleichbareFunktionen
  | umstaendeDerBefangenheit
  deriving DecidableEq, Repr

/-- **§ 30b Abs 1a:** Vor der Wahl haben die vorgeschlagenen Personen ihre fachliche Qualifikation, ihre beruflichen oder vergleichbaren Funktionen und alle Umstände darzulegen, die die Besorgnis einer Befangenheit begründen könnten: die fehlenden Darlegungen. Eine Ordnungsvorschrift ohne genannte Folge: Die Wahl hängt im Modell nicht davon ab. Nach OGH RS0132800 ‚kann‘ eine unvollständige Auskunft einen wichtigen Grund für die Abberufung nach Abs 5 bilden; das steckt in der Wertung zum wichtigen Grund (`gerichtlicheAbberufung30b`).
    * @key p30b/abs1a -/
def fehlendeDarlegungen30b (qualifikation funktionen befangenheitsumstaende : Bool) : List Darlegung30b :=
  (if qualifikation then [] else [.fachlicheQualifikation]) ++
  (if funktionen then [] else [.beruflicheOderVergleichbareFunktionen]) ++
  (if befangenheitsumstaende then [] else [.umstaendeDerBefangenheit])

/-- **§ 30b Abs 2:** Kein Aufsichtsratsmitglied kann für längere Zeit gewählt werden als bis zum Gesellschafterbeschluss über die Entlastung für das vierte Geschäftsjahr nach der Wahl; das Geschäftsjahr der Wahl zählt nicht mit. Geschäftsjahre als laufende Nummern: Wahl im Geschäftsjahr `g`, letztes zulässiges Geschäftsjahr der Entlastung `g + 4`. Hält die gewählte Dauer (bis zur Entlastung für das Geschäftsjahr `bis`) die Höchstdauer ein? Ein Ende vor dem Geschäftsjahr der Wahl ist eine unmögliche Eingabe: `none`.
    * @key p30b/abs2 -/
def haeltHoechstdauer30b (gjDerWahl bisEntlastungFuerGj : Nat) : Option Bool :=
  if bisEntlastungFuerGj < gjDerWahl then none else some (decide (bisEntlastungFuerGj ≤ gjDerWahl + 4))

/-- Wodurch die Funktionsperiode vor ihrem Ablauf enden soll. -/
inductive Verkuerzung30b where
  /-- Widerruf durch Gesellschafterbeschluss (Abs 3). -/
  | widerruf
  /-- Abberufung durch das Gericht (Abs 5). -/
  | gericht
  /-- Bestimmung der Geschäftsordnung des Aufsichtsrats. -/
  | geschaeftsordnung
  deriving DecidableEq, Repr

/-- **§ 30b Abs 3 und 5 mit OGH RS0133549:** »Eine Geschäftsordnung des Aufsichtsrats kann die Funktionsperiode von Aufsichtsratsmitgliedern nicht wirksam verkürzen.« Der Weg über die Geschäftsordnung ist `ausgeschlossen`; Widerruf und gerichtliche Abberufung `besteht`en als Wege (ihre Voraussetzungen prüfen `widerruf30b` und `gerichtlicheAbberufung30b`).
    * @key p30b/abs3/satz1
    * @key p30b/abs5 -/
def verkuerzungsweg30b (v : Verkuerzung30b) : Ausgang :=
  match v with
  | .widerruf | .gericht => .besteht
  | .geschaeftsordnung => .ausgeschlossen

/-- Die nötige Mehrheit eines Beschlusses. -/
inductive Mehrheit30b where
  /-- Mindestens drei Viertel der abgegebenen Stimmen (§ 30b Abs 3 Satz 2). -/
  | dreiViertel
  /-- Einfache Stimmenmehrheit: mehr als die Hälfte der abgegebenen Stimmen (§ 30b Abs 4 Satz 2, § 30c Abs 4). -/
  | einfache
  /-- Eine vom Gesellschaftsvertrag gesetzte Mehrheit: mindestens `zaehler / nenner` der abgegebenen Stimmen (§ 30b Abs 3 Satz 3). -/
  | mindestens (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- Ist die Mehrheit erreicht? Ja-Stimmen und abgegebene Stimmen; ohne Ja-Stimme nie. Unmögliche Eingaben (`none`): mehr Ja-Stimmen als abgegebene, eine Quote mit Nenner null oder über eins.
    * @key p30b/abs3/satz2
    * @key p30b/abs4/satz2 -/
def mehrheitErreicht30b (m : Mehrheit30b) (ja abgegeben : Nat) : Option Bool :=
  if abgegeben < ja then none
  else match m with
    | .dreiViertel => some (decide (0 < ja) && decide (3 * abgegeben ≤ 4 * ja))
    | .einfache => some (decide (abgegeben < 2 * ja))
    | .mindestens z n => if n = 0 || n < z then none else some (decide (0 < ja) && decide (z * abgegeben ≤ n * ja))

/-- **§ 30b Abs 3 und Abs 4 Satz 2:** Ist der Widerruf der Bestellung vor Ablauf der Funktionsperiode beschlossen? Erster Aufsichtsrat vor Ablauf seiner Bestellung nach Abs 4 Satz 1: einfache Stimmenmehrheit (Abs 4 Satz 2). Sonst drei Viertel der abgegebenen Stimmen (Abs 3 Satz 2), außer der Gesellschaftsvertrag setzt eine andere Mehrheit (`vertraglicheMehrheit`, `none`: keine) und andere Erfordernisse (Abs 3 Satz 3; Wertung, ob sie erfüllt sind, `ja`, wenn der Vertrag keine aufstellt). Mehrheit verfehlt oder Erfordernis feststehend nicht erfüllt: `ausgeschlossen`; erfüllt: `besteht`; offen bei offener Wertung. Ob der Gesellschaftsvertrag auch beim ersten Aufsichtsrat abweichen kann, ist nicht modelliert (Annahme: Abs 4 Satz 2 allein).
    * @key p30b/abs3/satz1
    * @key p30b/abs3/satz2
    * @key p30b/abs3/satz3
    * @key p30b/abs4/satz2 -/
def widerruf30b (ersterAufsichtsrat : Bool) (vertraglicheMehrheit : Option Mehrheit30b) (andereErfordernisseErfuellt : Wertung)
    (ja abgegeben : Nat) : Option Ausgang :=
  let m : Mehrheit30b := if ersterAufsichtsrat then .einfache else vertraglicheMehrheit.getD .dreiViertel
  match mehrheitErreicht30b m ja abgegeben with
  | none => none
  | some false => some .ausgeschlossen
  | some true =>
    if ersterAufsichtsrat then some .besteht
    else match andereErfordernisseErfuellt with
      | .ja => some .besteht
      | .nein => some .ausgeschlossen
      | .offen => some .offen

/-- **§ 30b Abs 4 Satz 1:** Die Bestellung des ersten Aufsichtsrats gilt bis zum Gesellschafterbeschluss, der nach Ablauf eines Jahres seit der Eintragung zur Beschlussfassung über die Entlastung stattfindet. Endet die Bestellung mit diesem Beschluss? Ein Beschluss nicht über die Entlastung: `nein`. Über die Entlastung: vor dem Jahrestag der Eintragung `nein`, danach `ja`, am Jahrestag selbst `offen` (ob das Jahr mit dem Beginn oder dem Ablauf dieses Tages abgelaufen ist, sagt der Text nicht; `Datum.plusJahre`, Klemmregel am 29. Februar, Annahme). Ein Beschluss vor der Eintragung ist eine unmögliche Eingabe: `none`.
    * @key p30b/abs4/satz1 -/
def ersterAufsichtsratEndet30b (eintragung beschlusstag : Datum) (ueberEntlastung : Bool) : Option Wertung :=
  if beschlusstag.toTag < eintragung.toTag then none
  else if !ueberEntlastung then some .nein
  else
    let j := (Datum.plusJahre eintragung 1).toTag
    if beschlusstag.toTag < j then some .nein else if beschlusstag.toTag = j then some .offen else some .ja

/-- **§ 30b Abs 5:** Das Gericht ‚hat‘ auf Antrag einer Minderheit, deren Anteile zusammen den zehnten Teil des Stammkapitals erreichen, ein Aufsichtsratsmitglied abzuberufen, wenn ein wichtiger Grund vorliegt (Pflicht des Gerichts: `besteht` bei wichtigem Grund, `offen` bei offener Wertung). Erreichen die Anteile ein Zehntel nicht, regelt Abs 5 den Antrag nicht (‚nicht geregelt‘). Ob ein wichtiger Grund vorliegt, ist eine Wertung; OGH RS0132800 gibt den Maßstab (Unzumutbarkeit bloß für die Minderheit reicht nicht; eine unvollständige Darlegung nach Abs 1a kann genügen; ultima ratio). Kein Stammkapital oder Anteile über dem Stammkapital: `none`.
    * @key p30b/abs5 -/
def gerichtlicheAbberufung30b (anteileDerAntragsteller stammkapital : Nat) (wichtigerGrund : Wertung) : Option Ausgang :=
  if stammkapital = 0 || stammkapital < anteileDerAntragsteller then none
  else if stammkapital ≤ 10 * anteileDerAntragsteller then some (folgeWenn wichtigerGrund)
  else some .nichtGeregelt

/-! ## Entsendungsrecht (§ 30c) -/

/-- **§ 30c Abs 1 und 2:** Der Gesellschaftsvertrag ‚kann‘ bestimmten Gesellschaftern oder den jeweiligen Inhabern bestimmter Geschäftsanteile das Recht einräumen, Mitglieder in den Aufsichtsrat zu entsenden (Befugnis); das Recht ‚kann nur‘ den Inhabern solcher Geschäftsanteile eingeräumt werden, deren Übertragung an die Zustimmung der Gesellschaft gebunden ist (notwendige Bedingung, für beide Arten der Berechtigten gelesen, Annahme). Nicht vinkuliert: `ausgeschlossen`; vinkuliert und im Gesellschaftsvertrag: `besteht`; nicht im Gesellschaftsvertrag: ‚nicht geregelt‘.
    * @key p30c/abs1
    * @key p30c/abs2 -/
def entsendungsrechtEinraeumbar30c (imGesellschaftsvertrag anteileVinkuliert : Bool) : Ausgang :=
  if !anteileVinkuliert then .ausgeschlossen
  else if imGesellschaftsvertrag then .besteht else .nichtGeregelt

/-- Was mit dem Entsendungsrecht eines namentlich genannten Gesellschafters geschieht. -/
inductive Ereignis30c where
  | keines
  /-- Der Berechtigte verliert seine Gesellschafterstellung. -/
  | gesellschafterstellungVerloren
  /-- Der Berechtigte überträgt das Recht auf einen anderen. -/
  | rechtUebertragen
  deriving DecidableEq, Repr

/-- **§ 30c Abs 1 mit OGH RS0133547:** »Ein im Gesellschaftsvertrag namentlich genannten Gesellschaftern eingeräumtes Entsendungsrecht ist höchstpersönlich und damit unübertragbar. Es erlischt mit dem Verlust der Gesellschafterstellung.« Besteht das Recht nach dem Ereignis (beim Berechtigten bzw. beim Erwerber) fort? Nach dem Wortlaut regelt § 30c weder Übertragung noch Verlust (‚nicht geregelt‘); nach der Rechtsprechung (`nachRechtsprechung`) ist beides `ausgeschlossen`. Ohne Ereignis regelt keine der beiden Sichten etwas Weiteres.
    * @key p30c/abs1 -/
def namentlichesRechtBestehtFort30c (nachRechtsprechung : Bool) (e : Ereignis30c) : Ausgang :=
  match e with
  | .keines => .nichtGeregelt
  | .gesellschafterstellungVerloren | .rechtUebertragen => if nachRechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- Wer ein entsandtes Mitglied abberuft. -/
inductive Abberufender30c where
  /-- Der Entsendungsberechtigte (Abs 3). -/
  | entsendungsberechtigter
  /-- Die Gesellschafter durch Beschluss (Abs 4). -/
  | gesellschafterbeschluss
  | anderer
  deriving DecidableEq, Repr

/-- **§ 30c Abs 3 und 4:** Die entsandten Mitglieder ‚können von den Entsendungsberechtigten jederzeit abberufen und durch andere ersetzt werden‘ (`besteht`). Sind die im Gesellschaftsvertrag bestimmten Voraussetzungen des Entsendungsrechts weggefallen, kann das entsandte Mitglied durch Gesellschafterbeschluss mit einfacher Stimmenmehrheit abberufen werden: mit Mehrheit `besteht`, ohne `ausgeschlossen`; ohne Wegfall regelt Abs 4 den Beschluss nicht. Unmögliche Stimmen: `none`.
    * @key p30c/abs3
    * @key p30c/abs4 -/
def abberufungEntsandter30c (wer : Abberufender30c) (voraussetzungenWeggefallen : Bool) (ja abgegeben : Nat) : Option Ausgang :=
  match mehrheitErreicht30b .einfache ja abgegeben with
  | none => none
  | some mehrheit =>
    match wer with
    | .entsendungsberechtigter => some .besteht
    | .gesellschafterbeschluss =>
      if !voraussetzungenWeggefallen then some .nichtGeregelt
      else if mehrheit then some .besteht else some .ausgeschlossen
    | .anderer => some .nichtGeregelt

/-- **§ 30c Abs 3 und 4 mit OGH RS0133548:** »§ 30c GmbHG sieht eine zeitlich befristete Entsendung eines entsandten Aufsichtsratsmitglieds nicht vor. Der Entsandte bleibt so lange Aufsichtsratsmitglied, bis er entweder nach § 30c Abs 3 oder 4 GmbHG abberufen wird.« Bleibt das entsandte Mitglied im Amt? Abberufen: `ausgeschlossen`. Nicht abberufen: nach der Rechtsprechung `besteht` (auch wenn eine Befristung abgelaufen ist); nach dem Wortlaut sagt § 30c zur Dauer nichts (‚nicht geregelt‘).
    * @key p30c/abs3
    * @key p30c/abs4 -/
def entsandterBleibt30c (nachRechtsprechung abberufen : Bool) : Ausgang :=
  if abberufen then .ausgeschlossen else if nachRechtsprechung then .besteht else .nichtGeregelt

/-! ## Gerichtliche Ergänzung (§ 30d) -/

/-- **§ 30d Abs 1 Satz 1 (‚länger als drei Monate‘):** Dauert die Unterbesetzung seit `seit` am Stichtag länger als drei Monate? Vor dem Tag drei Monate nach `seit` (`Datum.plusMonate`, Klemmregel am Monatsende, Annahme) `nein`, an diesem Tag `offen` (Zählweise des Endtags nicht entschieden), danach `ja`. Ein Stichtag vor dem Beginn ist eine unmögliche Eingabe: `none`. Bloßer Zeitablauf, keine Verschiebung auf einen Werktag.
    * @key p30d/abs1/satz1 -/
def laengerAlsDreiMonate30d (seit stichtag : Datum) : Option Wertung :=
  if stichtag.toTag < seit.toTag then none
  else
    let g := (Datum.plusMonate seit 3).toTag
    if stichtag.toTag < g then some .nein else if stichtag.toTag = g then some .offen else some .ja

/-- Wer die Ergänzung beantragt. -/
inductive Antragsteller30d where
  | geschaeftsfuehrer
  | aufsichtsratsmitglied
  | gesellschafter
  | anderer
  deriving DecidableEq, Repr

/-- **§ 30d Abs 1 Satz 1 und Abs 2:** Gehört dem Aufsichtsrat länger als drei Monate weniger als die zur Beschlussfähigkeit nötige Zahl von Mitgliedern an (`Ausschuesse30g.noetigeZahl30g`, § 30g Abs 5 Satz 1 und 2), ‚hat‘ ihn das Gericht auf Antrag der Geschäftsführer, eines Aufsichtsratsmitglieds oder eines Gesellschafters auf diese Zahl zu ergänzen (Pflicht: `besteht`); muss ein Aufsichtsrat nach Gesetz oder Gesellschaftsvertrag bestellt werden, ‚von Amts wegen‘ (Abs 2: ohne Antrag, unter denselben Voraussetzungen ‚gemäß Abs. 1‘, Annahme). Ohne Unterbesetzung, ohne berechtigten Antrag und ohne Pflicht zum Aufsichtsrat: ‚nicht geregelt‘. Unmöglicher Stichtag: `none`.
    * @key p30d/abs1/satz1
    * @key p30d/abs2 -/
def ergaenzung30d (mitglieder : Nat) (vertraglicheZahl : Option Nat) (seit stichtag : Datum) (antrag : Option Antragsteller30d)
    (aufsichtsratMussBestelltWerden : Bool) : Option Ausgang :=
  match laengerAlsDreiMonate30d seit stichtag with
  | none => none
  | some dauer =>
    if noetigeZahl30g vertraglicheZahl ≤ mitglieder then some .nichtGeregelt
    else
      let berechtigt : Bool :=
        match antrag with
        | some .geschaeftsfuehrer | some .aufsichtsratsmitglied | some .gesellschafter => true
        | some .anderer | none => false
      if berechtigt || aufsichtsratMussBestelltWerden then some (folgeWenn dauer) else some .nichtGeregelt

/-- **§ 30d Abs 1 Satz 2:** Die Geschäftsführer sind verpflichtet, den Antrag zu stellen: unter den Voraussetzungen des Satzes 1 (Unterbesetzung länger als drei Monate) `besteht` die Pflicht. Unmöglicher Stichtag: `none`.
    * @key p30d/abs1/satz2 -/
def antragspflicht30d (mitglieder : Nat) (vertraglicheZahl : Option Nat) (seit stichtag : Datum) : Option Ausgang :=
  (laengerAlsDreiMonate30d seit stichtag).map fun dauer =>
    if noetigeZahl30g vertraglicheZahl ≤ mitglieder then .nichtGeregelt else folgeWenn dauer

/-- **§ 30d Abs 3:** Das Gericht ‚hat‘ die von ihm bestellten Mitglieder abzuberufen, wenn die Voraussetzungen weggefallen sind. Gerechnet: Die übrigen Mitglieder erreichen die nötige Zahl wieder (Wegfall der Unterbesetzung); andere Gründe des Wegfalls sind eine Wertung (`sonstWeggefallen`). Ohne gerichtlich bestellte Mitglieder ‚nicht geregelt‘. Mehr gerichtlich bestellte als Mitglieder: `none`.
    * @key p30d/abs3 -/
def abberufungGerichtlichBestellter30d (mitglieder gerichtlichBestellte : Nat) (vertraglicheZahl : Option Nat) (sonstWeggefallen : Wertung) : Option Ausgang :=
  if mitglieder < gerichtlichBestellte then none
  else if gerichtlichBestellte = 0 then some .nichtGeregelt
  else some (folgeWenn (Wertung.oder (Wertung.ofBool (decide (noetigeZahl30g vertraglicheZahl ≤ mitglieder - gerichtlichBestellte))) sonstWeggefallen))

/-! ## Unvereinbarkeit und Vertretung behinderter Geschäftsführer (§ 30e) -/

/-- Welche Stellung ein Aufsichtsratsmitglied in einem Unternehmen hat. -/
inductive Stellung30e where
  | keine
  | geschaeftsfuehrer
  /-- Dauernd Vertreter von Geschäftsführern (Abs 1 Satz 1). -/
  | dauernderVertreter
  /-- Für einen im Voraus begrenzten Zeitraum zum Vertreter eines behinderten Geschäftsführers bestellt (Abs 2). -/
  | befristeterVertreter
  /-- Führt als Angestellter die Geschäfte (Abs 1 Satz 2). -/
  | angestellterGeschaeftsfuehrend
  deriving DecidableEq, Repr

/-- **§ 30e Abs 1 Satz 1 und 2:** Die Aufsichtsratsmitglieder ‚können nicht zugleich‘ Geschäftsführer oder dauernd Vertreter von Geschäftsführern der Gesellschaft oder ihrer Tochterunternehmen (§ 189a Z 7 UGB) sein (Satz 1), auch nicht als Angestellte die Geschäfte der Gesellschaft führen (Satz 2, nur die Gesellschaft selbst). Ob das andere Unternehmen ein Tochterunternehmen ist, rechnet `UGB.RechnungslegungBegriffe.tochterunternehmen`. Der befristete Vertreter nach Abs 2 fällt nicht unter Abs 1. Ergebnis über `ausschlussWenn`: Grund feststehend `ausgeschlossen`, offen `offen`, sonst ‚nicht geregelt‘.
    * @key p30e/abs1/satz1
    * @key p30e/abs1/satz2 -/
def unvereinbar30e (beiDerGesellschaft beiAnderemUnternehmen : Stellung30e) (unmittelbarBeherrscht mittelbarBeherrscht : Wertung) : Ausgang :=
  let eigen : Wertung :=
    match beiDerGesellschaft with
    | .geschaeftsfuehrer | .dauernderVertreter | .angestellterGeschaeftsfuehrend => .ja
    | .keine | .befristeterVertreter => .nein
  let tochter : Wertung :=
    match beiAnderemUnternehmen with
    | .geschaeftsfuehrer | .dauernderVertreter => tochterunternehmen unmittelbarBeherrscht mittelbarBeherrscht
    | .keine | .befristeterVertreter | .angestellterGeschaeftsfuehrend => .nein
  ausschlussWenn (Wertung.oder eigen tochter)

/-- **§ 30e Abs 2 Satz 1:** ‚Nur für einen im voraus begrenzten Zeitraum können durch Gesellschafterbeschluß einzelne Aufsichtsratsmitglieder zu Vertretern von behinderten Geschäftsführern bestellt werden.‘ Ohne Begrenzung im Voraus: `ausgeschlossen` (‚nur‘). Mit Begrenzung und Gesellschafterbeschluss: `besteht` die Befugnis, wenn der Geschäftsführer behindert ist (Wertung); ohne Gesellschafterbeschluss deckt der Satz die Bestellung nicht (‚nicht geregelt‘).
    * @key p30e/abs2/satz1 -/
def vertretungBehinderter30e (imVorausBegrenzt durchGesellschafterbeschluss : Bool) (geschaeftsfuehrerBehindert : Wertung) : Ausgang :=
  if !imVorausBegrenzt then .ausgeschlossen
  else if durchGesellschafterbeschluss then folgeWenn geschaeftsfuehrerBehindert
  else .nichtGeregelt

/-- **§ 30e Abs 2 Satz 2:** ‚In dieser Zeit dürfen sie keine Tätigkeit als Aufsichtsratsmitglied ausüben‘: Vom ersten bis zum letzten Tag des Zeitraums (beide eingeschlossen, Annahme) ist die Tätigkeit `ausgeschlossen`; außerhalb regelt der Satz nichts. Ein Ende vor dem Beginn ist eine unmögliche Eingabe: `none`.
    * @key p30e/abs2/satz2 -/
def taetigkeitImAufsichtsrat30e (beginn ende tag : Datum) : Option Ausgang :=
  if ende.toTag < beginn.toTag then none
  else if beginn.toTag ≤ tag.toTag && tag.toTag ≤ ende.toTag then some .ausgeschlossen
  else some .nichtGeregelt

/-- **§ 30e Abs 2 Satz 3:** ‚Das Wettbewerbsverbot für Geschäftsführer gilt für sie nicht‘: Für den befristeten Vertreter ist die Geltung `ausgeschlossen`; für andere Stellungen sagt der Satz nichts (‚nicht geregelt‘; das Wettbewerbsverbot selbst steht in § 24, nicht in diesem Modul).
    * @key p30e/abs2/satz3 -/
def wettbewerbsverbotGilt30e (s : Stellung30e) : Ausgang :=
  match s with
  | .befristeterVertreter => .ausgeschlossen
  | .keine | .geschaeftsfuehrer | .dauernderVertreter | .angestellterGeschaeftsfuehrend => .nichtGeregelt

/-- **OGH RS0108622 (zu § 30e Abs 1 Satz 2 iVm § 30b):** »Die gegen öffentliches Interesse verstoßende Verletzung zwingender Bestimmungen des GmbHG in einem Gesellschafterbeschluss - hier: § 30e Abs 1 zweiter Satz iVm § 30b GmbHG - kann das Firmenbuchgericht im Rahmen seiner materiellen Prüfungspflicht zum Inhalt der Abweisung eines Eintragungsgesuches machen.« Darf das Firmenbuchgericht das Eintragungsgesuch über die Wahl abweisen? Wahl eines Angestellten, der die Geschäfte führt (der entschiedene Fall): `besteht` (Befugnis). Wahl eines Geschäftsführers oder dauernden Vertreters (Abs 1 Satz 1): `offen`, denn der Rechtssatz nennt nur Satz 2 (die Übertragung wäre **Analogie**). Sonst ‚nicht geregelt‘. Der Wortlaut des § 30e sagt zum Firmenbuch nichts.
    * @key p30e/abs1/satz2 -/
def abweisungDerEintragung30e (gewaehlterIstBeiDerGesellschaft : Stellung30e) : Ausgang :=
  match gewaehlterIstBeiDerGesellschaft with
  | .angestellterGeschaeftsfuehrend => .besteht
  | .geschaeftsfuehrer | .dauernderVertreter => .offen
  | .keine | .befristeterVertreter => .nichtGeregelt

/-! ## Anmeldung zum Firmenbuch und Haftung (§ 30f) -/

/-- Was mit einem Aufsichtsratsmitglied geschieht. -/
inductive Ereignis30f where
  | neubestellung
  | abberufung
  /-- Ausscheiden auf andere Weise (Ablauf der Funktionsperiode, Rücktritt, Tod). -/
  | anderesAusscheiden
  deriving DecidableEq, Repr

/-- **§ 30f Abs 1:** Die Geschäftsführer haben ‚jede Neubestellung und Abberufung‘ unverzüglich zur Eintragung anzumelden (Pflicht: `besteht`). Anderes Ausscheiden nennt der Absatz nicht (‚nicht geregelt‘; kein Umkehrschluss).
    * @key p30f/abs1 -/
def anmeldepflicht30f (e : Ereignis30f) : Ausgang :=
  match e with
  | .neubestellung | .abberufung => .besteht
  | .anderesAusscheiden => .nichtGeregelt

/-- Eine Angabe der Anmeldung nach § 30f Abs 1. -/
inductive Angabe30f where
  | name
  | geburtsdatum
  deriving DecidableEq, Repr

/-- **§ 30f Abs 1:** ‚mit Angabe deren Namen und Geburtsdatum‘: die fehlenden Angaben.
    * @key p30f/abs1 -/
def fehlendeAngaben30f (name geburtsdatum : Bool) : List Angabe30f :=
  (if name then [] else [.name]) ++ (if geburtsdatum then [] else [.geburtsdatum])

/-- **§ 30f Abs 2 iVm § 26 Abs 2 Satz 1 (sinngemäß):** Die Geschäftsführer haften zur ungeteilten Hand für einen Schaden, der durch schuldhaft falsche Angaben nach § 30f Abs 1 oder eine schuldhaft verzögerte Einreichung verursacht wurde: Haftung `besteht`, wenn eine falsche Angabe oder eine verzögerte Einreichung vorliegt und Verschulden und Verursachung des Schadens (je Wertung) bejaht sind. Der zweite Halbsatz des § 26 Abs 2 Satz 1 (Anschrift eines Gesellschafters, nur grobes Verschulden) hat in § 30f keinen Gegenstand, denn § 30f Abs 1 verlangt keine Anschrift.
    * @key p30f/abs2 -/
def haftung30f (falscheAngabe verzoegerteEinreichung : Bool) (verschulden schadenVerursacht : Wertung) : Ausgang :=
  if falscheAngabe || verzoegerteEinreichung then folgeWenn (Wertung.und verschulden schadenVerursacht) else .nichtGeregelt

/-- **§ 30f Abs 2 iVm § 26 Abs 2 Satz 2 (sinngemäß):** Ersatzansprüche der Gesellschaft verjähren in fünf Jahren nach Anmeldung der Angaben zum
    Firmenbuch. Gerechnet mit dem Baustein des § 26 Abs 2 Satz 2 aus `GmbHG.Haftung25` (`Haftung25.fuenfJahreAb25`): rechnerisches Ende fünf Jahre
    nach der Anmeldung (Klemmregel am 29. Februar), ein Ende am Sonntag oder Feiertag rückt auf den nächsten Werktag, ob auch ein Samstag, ist offen
    (`offen` zwischen den Rahmen).
    * @key p30f/abs2 -/
def verjaehrungsendeGesellschaft30f (k : Fristkalender) (anmeldung : Datum) : Ende :=
  Haftung25.fuenfJahreAb25 k anmeldung

/-- **§ 30f Abs 2 iVm § 26 Abs 2 Satz 2:** Ist der Ersatzanspruch bei Klage am Tag `klage` verjährt? ‚sinngemäß‘ übernimmt beide Halbsätze des § 26 Abs 2 Satz 2: Ansprüche der Gesellschaft verjähren in fünf Jahren nach der Anmeldung (`nein` bis zum frühesten Ende, dazwischen `offen`, nach dem spätesten `ja` nur, wenn eine Straftat nach § 1489 Satz 2 ABGB ausscheidet, sonst `offen`), Ansprüche Dritter nach den allgemeinen Verjährungsregeln (§ 1489 ABGB über `ABGB.VerjaehrungSchadenersatz`, Sachverhalt `f`). Gerechnet mit `Haftung25.klageRechtzeitig26`; eine Klage vor der Anmeldung (Gesellschaft) oder vor der schädigenden Handlung (Dritter) ist eine unmögliche Eingabe: `none`. Hemmung und Unterbrechung sind nicht gerechnet.
    * @key p30f/abs2 -/
def verjaehrt30f (k : Fristkalender) (g : Haftung25.Glaeubiger26) (anmeldung : Datum) (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : Datum) : Option Wertung :=
  (Haftung25.klageRechtzeitig26 k g anmeldung f klage).map Wertung.nicht

/-! ## Sätze -/

/-- Beispieldatum. -/
def tag30a (j m t : Nat) : Datum := ⟨j, m, t⟩

/-- `n` einfache, andauernde Sitze in Kapitalgesellschaften. -/
def einfacheSitze30a (n : Nat) : List Sitz30a :=
  List.replicate n ⟨.kapitalgesellschaft, false, false, .dauertAn⟩

/-- Keine Anteile (für die Beteiligung nach § 189a Z 2 UGB). -/
def keineAnteile30a : Anteile := { kapitalPromille := 0, dauerndeVerbindung := .nein, unbeschraenktHaftenderGesellschafter := false }

/-- **Grenze zehn Sitze (§ 30a Abs 2 Z 1):** neun Sitze: kein Hindernis (‚nicht geregelt‘), zehn: ausgeschlossen; acht Sitze und ein Vorsitz zählen zehn: ausgeschlossen; acht und ein einfacher Sitz nicht. Sitze in anderen Gremien zählen nicht, der Verwaltungsrat einer SE zählt (Abs 4). Eine juristische Person kann nie Mitglied sein (Abs 1). -/
theorem hoechstzahl30a_grenze :
    mitgliedKannSein30a true (einfacheSitze30a 9) (tag30a 2026 7 1) .nein .nein = .nichtGeregelt ∧
    mitgliedKannSein30a true (einfacheSitze30a 10) (tag30a 2026 7 1) .nein .nein = .ausgeschlossen ∧
    mitgliedKannSein30a true (⟨.kapitalgesellschaft, true, false, .dauertAn⟩ :: einfacheSitze30a 8) (tag30a 2026 7 1) .nein .nein = .ausgeschlossen ∧
    mitgliedKannSein30a true (⟨.kapitalgesellschaft, false, false, .dauertAn⟩ :: einfacheSitze30a 8) (tag30a 2026 7 1) .nein .nein = .nichtGeregelt ∧
    mitgliedKannSein30a true (⟨.andere, true, false, .dauertAn⟩ :: einfacheSitze30a 9) (tag30a 2026 7 1) .nein .nein = .nichtGeregelt ∧
    mitgliedKannSein30a true (⟨.verwaltungsratSE, false, false, .dauertAn⟩ :: einfacheSitze30a 9) (tag30a 2026 7 1) .nein .nein = .ausgeschlossen ∧
    mitgliedKannSein30a false [] (tag30a 2026 7 1) .nein .nein = .ausgeschlossen ∧
    mitgliedKannSein30a true [] (tag30a 2026 7 1) .offen .nein = .offen := by decide

/-- **§ 30a Abs 3 (bis zu zehn Sitze nicht anzurechnen):** Zehn einfache Sitze, davon einer der Interessenwahrung: neun zählen, kein Hindernis. Zwanzig Sitze, davon zehn der Interessenwahrung: zehn zählen, ausgeschlossen. Elf Interessensitze und neun andere: nur zehn fallen weg, zehn zählen. Ein Interessensitz als Vorsitz, zehn einfache Interessensitze und acht andere Sitze (zusammen zwanzig): Trifft der Abzug zuerst den Vorsitz, zählen neun, sonst zehn; offen. -/
theorem interessenwahrung30a_beispiele :
    hoechstzahlErreicht30a (⟨.kapitalgesellschaft, false, true, .dauertAn⟩ :: einfacheSitze30a 9) (tag30a 2026 7 1) = .nein ∧
    hoechstzahlErreicht30a (List.replicate 10 ⟨.kapitalgesellschaft, false, true, .dauertAn⟩ ++ einfacheSitze30a 10) (tag30a 2026 7 1) = .ja ∧
    hoechstzahlErreicht30a (List.replicate 11 ⟨.kapitalgesellschaft, false, true, .dauertAn⟩ ++ einfacheSitze30a 9) (tag30a 2026 7 1) = .ja ∧
    hoechstzahlErreicht30a (List.replicate 10 ⟨.kapitalgesellschaft, false, true, .dauertAn⟩ ++ einfacheSitze30a 9) (tag30a 2026 7 1) = .nein ∧
    sitzeAmStichtag30a (⟨.kapitalgesellschaft, true, true, .dauertAn⟩ :: List.replicate 10 ⟨.kapitalgesellschaft, false, true, .dauertAn⟩ ++ einfacheSitze30a 8) (tag30a 2026 7 1) = (9, 10) ∧
    hoechstzahlErreicht30a (⟨.kapitalgesellschaft, true, true, .dauertAn⟩ :: List.replicate 10 ⟨.kapitalgesellschaft, false, true, .dauertAn⟩ ++ einfacheSitze30a 8) (tag30a 2026 7 1) = .offen := by
  decide

/-- **§ 30a Abs 5 (erst berufen, sobald die Höchstzahl nicht mehr überschritten wird):** Zehn Sitze, einer endet am 30. Juni 2026. Berufung am 29. Juni: ausgeschlossen; am 30. Juni (letzter Tag des Sitzes): offen; am 1. Juli: kein Hindernis. -/
theorem berufung30a_abs5 :
    mitgliedKannSein30a true (⟨.kapitalgesellschaft, false, false, .endetAm (tag30a 2026 6 30)⟩ :: einfacheSitze30a 9) (tag30a 2026 6 29) .nein .nein = .ausgeschlossen ∧
    mitgliedKannSein30a true (⟨.kapitalgesellschaft, false, false, .endetAm (tag30a 2026 6 30)⟩ :: einfacheSitze30a 9) (tag30a 2026 6 30) .nein .nein = .offen ∧
    mitgliedKannSein30a true (⟨.kapitalgesellschaft, false, false, .endetAm (tag30a 2026 6 30)⟩ :: einfacheSitze30a 9) (tag30a 2026 7 1) .nein .nein = .nichtGeregelt := by
  decide

/-- **Satz (Sitze in anderen Gremien sind unerheblich, für alle Listen und Stichtage):** Ein zusätzlicher Sitz in einem anderen Gremium ändert die Zählung nicht (Abs 2 Z 1 zählt nur Kapitalgesellschaften, Abs 4 die SE). -/
theorem andere_gremien_unerheblich30a (v i : Bool) (e : Sitzende30a) (ss : List Sitz30a) (s : Datum) :
    hoechstzahlErreicht30a (⟨.andere, v, i, e⟩ :: ss) s = hoechstzahlErreicht30a ss s := by
  simp only [hoechstzahlErreicht30a, sitzeAmStichtag30a, abzug30a, List.filter_cons, summe30a, gewicht30a]
  cases zaehltAm30a false s ⟨.andere, v, i, e⟩ <;> cases zaehltAm30a true s ⟨.andere, v, i, e⟩ <;> simp

/-- § 30a Abs 2 Z 2 und 3: Vertreter einer Tochter (§ 189a Z 7 UGB); Überkreuzverflechtung mit der Ausnahme der Konzernverbindung oder Beteiligung (§ 189a Z 2 UGB, Vermutung ab 20 Prozent). -/
theorem verflechtung30a_beispiele :
    vertreterEinerTochter30a true .ja .nein = .ja ∧ vertreterEinerTochter30a true .nein .nein = .nein ∧
    vertreterEinerTochter30a false .ja .ja = .nein ∧ vertreterEinerTochter30a true .nein .offen = .offen ∧
    ueberkreuz30a true true .nein keineAnteile30a keineAnteile30a = .ja ∧
    ueberkreuz30a true true .ja keineAnteile30a keineAnteile30a = .nein ∧
    ueberkreuz30a true true .nein { keineAnteile30a with kapitalPromille := 200, dauerndeVerbindung := .offen } keineAnteile30a = .nein ∧
    ueberkreuz30a true true .nein { keineAnteile30a with kapitalPromille := 199, dauerndeVerbindung := .offen } keineAnteile30a = .offen ∧
    ueberkreuz30a true false .nein keineAnteile30a keineAnteile30a = .nein ∧
    mitgliedKannSein30a true [] (tag30a 2026 7 1) (vertreterEinerTochter30a true .ja .nein) .nein = .ausgeschlossen ∧
    mitgliedKannSein30a true [] (tag30a 2026 7 1) .nein (ueberkreuz30a true true .nein keineAnteile30a keineAnteile30a) = .ausgeschlossen := by
  decide

/-- **Satz (Abs 1 ist notwendig, für alle Eingaben):** Eine Person, die keine natürliche Person ist, kann nie Mitglied sein. -/
theorem keine_natuerliche_person30a (ss : List Sitz30a) (s : Datum) (z2 z3 : Wertung) :
    mitgliedKannSein30a false ss s z2 z3 = .ausgeschlossen := by
  simp [mitgliedKannSein30a, kombiniere, notwendigeBedingung, Wertung.ofBool]

/-- § 30b Abs 1 Satz 1, § 30c Abs 1: Wege in den Aufsichtsrat. -/
theorem weg30b_beispiele :
    weg30b .wahl false = .besteht ∧ weg30b .entsendung true = .besteht ∧ weg30b .entsendung false = .nichtGeregelt ∧
    weg30b .gericht true = .nichtGeregelt ∧ weg30b .anderer true = .nichtGeregelt := by decide

/-- **Grenzen der abgesonderten Wahl (§ 30b Abs 1 Satz 2 und 4):** Drei Stellen, ein Drittel des vertretenen Kapitals (300 von 900) kann sie verlangen, 299 nicht; bei zwei Stellen nicht. Mit einem Minderheitsmitglied im Aufsichtsrat hängt es am Bezug von ‚Diese Vorschrift‘ (Satz 4): nur Satz 3, dann bleibt das Recht; Satz 2 und 3, dann nicht; zusammen `offen`. Ohne ausreichendes Drittel bleibt es auch dann ‚nicht geregelt‘. Unmögliches Kapital: `none`. -/
theorem abgesondert30b_grenzen :
    abgesonderteWahl30b 3 300 900 false = some .besteht ∧
    abgesonderteWahl30b 3 299 900 false = some .nichtGeregelt ∧
    abgesonderteWahl30b 2 900 900 false = some .nichtGeregelt ∧
    abgesonderteWahlNach30b .nurSatz3 3 900 900 true = some .besteht ∧
    abgesonderteWahlNach30b .satz2und3 3 900 900 true = some .nichtGeregelt ∧
    abgesonderteWahl30b 3 900 900 true = some .offen ∧
    abgesonderteWahl30b 3 299 900 true = some .nichtGeregelt ∧
    abgesonderteWahl30b 3 901 900 false = none ∧
    abgesonderteWahl30b 3 0 0 false = none := by decide

/-- **§ 30b Abs 1 Satz 4, Lesart ‚nur Satz 3‘, für alle Eingaben:** Bezieht sich ‚Diese Vorschrift‘ nur auf Satz 3, hängt das Verlangen der abgesonderten Wahl nach Satz 2 nicht davon ab, ob ein Minderheitsmitglied im Aufsichtsrat sitzt. -/
theorem abgesondert30b_nurSatz3_ohne_minderheit (z v w : Nat) (m : Bool) :
    abgesonderteWahlNach30b .nurSatz3 z v w m = abgesonderteWahlNach30b .nurSatz3 z v w false := by
  cases m <;> rfl

/-- **Grenze ein Drittel bei der letzten Stelle (§ 30b Abs 1 Satz 3):** Drei Stellen, zwei vorangegangene Wahlgänge mit je 90 Stimmen; die Person erhielt je 30 Stimmen ohne Erfolg: als gewählt zu erklären; je 29: nicht; einmal gewählt: nicht. Lesarten: 40 und 20 Stimmen (in Summe 60 von 180, im zweiten Wahlgang aber unter einem Drittel): offen. Ohne Verlangen nach Satz 2 oder mit Minderheitsmitglied: nicht geregelt. Unmögliche Eingaben: `none`. -/
theorem letzteStelle30b_grenzen :
    letzteStelle30b 3 true false [⟨30, 90, false⟩, ⟨30, 90, false⟩] = some .besteht ∧
    letzteStelle30b 3 true false [⟨29, 90, false⟩, ⟨29, 90, false⟩] = some .nichtGeregelt ∧
    letzteStelle30b 3 true false [⟨30, 90, true⟩, ⟨30, 90, false⟩] = some .nichtGeregelt ∧
    letzteStelle30b 3 true false [⟨40, 90, false⟩, ⟨20, 90, false⟩] = some .offen ∧
    letzteStelle30b 3 false false [⟨30, 90, false⟩, ⟨30, 90, false⟩] = some .nichtGeregelt ∧
    letzteStelle30b 3 true true [⟨30, 90, false⟩, ⟨30, 90, false⟩] = some .nichtGeregelt ∧
    letzteStelle30b 3 true false [⟨91, 90, false⟩, ⟨30, 90, false⟩] = none ∧
    letzteStelle30b 3 true false [⟨30, 90, false⟩] = none ∧
    letzteStelle30b 3 true false [⟨0, 0, false⟩, ⟨30, 90, false⟩] = none := by decide

/-- **Satz (die Lesart ‚je Wahlgang‘ ist die strengere, für alle Wahlgänge):** Erhielt die Person in jedem Wahlgang ein Drittel, dann auch in Summe; die Lesarten gehen nur auseinander, wenn die Summe reicht, ein einzelner Wahlgang aber nicht. -/
theorem je_wahlgang_strenger30b (ws : List Wahlgang30b) (h : drittelJeWahlgang30b ws = true) : drittelInSumme30b ws = true := by
  have hs : ∀ l : List Wahlgang30b, drittelJeWahlgang30b l = true →
      l.foldr (fun w n => w.abgegebeneStimmen + n) 0 ≤ 3 * l.foldr (fun w n => w.stimmenFuerPerson + n) 0 ∧
      l.all (fun w => !w.personGewaehlt) = true := by
    intro l
    induction l with
    | nil => simp
    | cons w l ih =>
      intro hl
      simp only [drittelJeWahlgang30b, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hl
      have r := ih hl.2
      simp only [List.foldr_cons, List.all_cons, Bool.and_eq_true]
      exact ⟨by omega, hl.1.2, r.2⟩
  have r := hs ws h
  simp only [drittelInSumme30b, Bool.and_eq_true, decide_eq_true_eq]
  exact r

/-- § 30b Abs 1a: fehlende Darlegungen (Ordnungsvorschrift). -/
theorem darlegung30b_beispiele :
    fehlendeDarlegungen30b true true true = [] ∧
    fehlendeDarlegungen30b false true false = [.fachlicheQualifikation, .umstaendeDerBefangenheit] ∧
    fehlendeDarlegungen30b true false true = [.beruflicheOderVergleichbareFunktionen] := by decide

/-- **Grenze vier Geschäftsjahre (§ 30b Abs 2):** Wahl im Geschäftsjahr 2026: bis zur Entlastung für 2030 zulässig, für 2031 nicht. Ende vor der Wahl: `none`. RS0133549: Die Geschäftsordnung verkürzt nicht. -/
theorem hoechstdauer30b_grenze :
    haeltHoechstdauer30b 2026 2030 = some true ∧ haeltHoechstdauer30b 2026 2031 = some false ∧
    haeltHoechstdauer30b 2026 2026 = some true ∧ haeltHoechstdauer30b 2026 2025 = none ∧
    verkuerzungsweg30b .geschaeftsordnung = .ausgeschlossen ∧ verkuerzungsweg30b .widerruf = .besteht ∧
    verkuerzungsweg30b .gericht = .besteht := by decide

/-- **Grenzen der Mehrheiten (§ 30b Abs 3 und 4):** 75 von 100 Stimmen genügen für den Widerruf, 74 nicht. Der Vertrag setzt zwei Drittel: 67 von 100 genügen, 66 nicht; ein unerfülltes anderes Erfordernis schließt aus, ein offenes lässt offen. Erster Aufsichtsrat: 51 von 100 genügen, 50 nicht. Unmögliche Eingaben: `none`. -/
theorem widerruf30b_grenzen :
    widerruf30b false none .ja 75 100 = some .besteht ∧
    widerruf30b false none .ja 74 100 = some .ausgeschlossen ∧
    widerruf30b false (some (.mindestens 2 3)) .ja 67 100 = some .besteht ∧
    widerruf30b false (some (.mindestens 2 3)) .ja 66 100 = some .ausgeschlossen ∧
    widerruf30b false none .nein 100 100 = some .ausgeschlossen ∧
    widerruf30b false none .offen 100 100 = some .offen ∧
    widerruf30b true none .nein 51 100 = some .besteht ∧
    widerruf30b true none .ja 50 100 = some .ausgeschlossen ∧
    widerruf30b false none .ja 0 0 = some .ausgeschlossen ∧
    widerruf30b false none .ja 101 100 = none ∧
    widerruf30b false (some (.mindestens 4 3)) .ja 10 10 = none ∧
    widerruf30b false (some (.mindestens 1 0)) .ja 10 10 = none := by decide

/-- **Satz (drei Viertel sind nie weniger als eine einfache Mehrheit, für alle Stimmen):** Wer drei Viertel erreicht, erreicht auch die einfache Mehrheit. -/
theorem dreiviertel_reicht_fuer_einfache30b (ja abgegeben : Nat) (h : mehrheitErreicht30b .dreiViertel ja abgegeben = some true) :
    mehrheitErreicht30b .einfache ja abgegeben = some true := by
  by_cases hj : abgegeben < ja
  · simp [mehrheitErreicht30b, hj] at h
  · simp [mehrheitErreicht30b, hj] at h ⊢
    omega

/-- **Grenze ein Jahr (§ 30b Abs 4 Satz 1):** Eintragung am 10. März 2026. Entlastungsbeschluss am 9. März 2027: die Bestellung endet nicht; am 10. März 2027: offen; am 11. März 2027: sie endet. Ein Beschluss über anderes beendet nicht; ein Beschluss vor der Eintragung: `none`. -/
theorem ersterAufsichtsrat30b_grenze :
    ersterAufsichtsratEndet30b (tag30a 2026 3 10) (tag30a 2027 3 9) true = some .nein ∧
    ersterAufsichtsratEndet30b (tag30a 2026 3 10) (tag30a 2027 3 10) true = some .offen ∧
    ersterAufsichtsratEndet30b (tag30a 2026 3 10) (tag30a 2027 3 11) true = some .ja ∧
    ersterAufsichtsratEndet30b (tag30a 2026 3 10) (tag30a 2027 6 1) false = some .nein ∧
    ersterAufsichtsratEndet30b (tag30a 2026 3 10) (tag30a 2026 3 9) true = none := by decide

/-- **Grenze ein Zehntel (§ 30b Abs 5):** Stammkapital 35 000 Euro (in Cent): 3 500 Euro Anteile erreichen den zehnten Teil, 3 499,99 Euro nicht. Wichtiger Grund offen: offen. Unmögliche Anteile: `none`. -/
theorem abberufung30b_grenze :
    gerichtlicheAbberufung30b 350000 3500000 .ja = some .besteht ∧
    gerichtlicheAbberufung30b 349999 3500000 .ja = some .nichtGeregelt ∧
    gerichtlicheAbberufung30b 350000 3500000 .offen = some .offen ∧
    gerichtlicheAbberufung30b 350000 3500000 .nein = some .nichtGeregelt ∧
    gerichtlicheAbberufung30b 3500001 3500000 .ja = none ∧
    gerichtlicheAbberufung30b 0 0 .ja = none := by decide

/-- § 30c: Einräumung nur bei vinkulierten Anteilen; Abberufung durch den Berechtigten jederzeit, durch Beschluss nur bei Wegfall und mit einfacher Mehrheit. -/
theorem entsendung30c_beispiele :
    entsendungsrechtEinraeumbar30c true true = .besteht ∧ entsendungsrechtEinraeumbar30c true false = .ausgeschlossen ∧
    entsendungsrechtEinraeumbar30c false true = .nichtGeregelt ∧ entsendungsrechtEinraeumbar30c false false = .ausgeschlossen ∧
    abberufungEntsandter30c .entsendungsberechtigter false 0 0 = some .besteht ∧
    abberufungEntsandter30c .gesellschafterbeschluss true 51 100 = some .besteht ∧
    abberufungEntsandter30c .gesellschafterbeschluss true 50 100 = some .ausgeschlossen ∧
    abberufungEntsandter30c .gesellschafterbeschluss false 100 100 = some .nichtGeregelt ∧
    abberufungEntsandter30c .anderer true 100 100 = some .nichtGeregelt ∧
    abberufungEntsandter30c .gesellschafterbeschluss true 101 100 = none := by decide

/-- **Wortlaut und Rechtsprechung (§ 30c, RS0133547 und RS0133548):** Verliert ein namentlich berechtigter Gesellschafter seine Stellung, erlischt das Recht nach der Rechtsprechung, nach dem Wortlaut ist es nicht geregelt; ebenso bei der Übertragung. Ein nicht abberufenes entsandtes Mitglied bleibt nach der Rechtsprechung im Amt, der Wortlaut sagt zur Dauer nichts. -/
theorem entsendung30c_rechtsprechung :
    namentlichesRechtBestehtFort30c false .gesellschafterstellungVerloren = .nichtGeregelt ∧
    namentlichesRechtBestehtFort30c true .gesellschafterstellungVerloren = .ausgeschlossen ∧
    namentlichesRechtBestehtFort30c true .rechtUebertragen = .ausgeschlossen ∧
    namentlichesRechtBestehtFort30c false .rechtUebertragen = .nichtGeregelt ∧
    namentlichesRechtBestehtFort30c true .keines = .nichtGeregelt ∧
    entsandterBleibt30c true false = .besteht ∧ entsandterBleibt30c false false = .nichtGeregelt ∧
    entsandterBleibt30c true true = .ausgeschlossen ∧ entsandterBleibt30c false true = .ausgeschlossen := by decide

/-- **Grenze drei Monate (§ 30d Abs 1):** Unterbesetzt seit 15. Jänner 2026 (zwei von drei Mitgliedern): am 14. April keine Ergänzung (nicht geregelt), am 15. April offen, am 16. April Pflicht des Gerichts auf Antrag eines Gesellschafters; ohne Antrag nicht geregelt, außer der Aufsichtsrat ist Pflicht (Abs 2, von Amts wegen); ein anderer Antragsteller genügt nicht. Bei drei Mitgliedern keine Unterbesetzung; die vertragliche Zahl fünf macht vier Mitglieder zur Unterbesetzung. Stichtag vor dem Beginn: `none`. -/
theorem ergaenzung30d_grenze :
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 14) (some .gesellschafter) false = some .nichtGeregelt ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 15) (some .gesellschafter) false = some .offen ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) (some .gesellschafter) false = some .besteht ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) none false = some .nichtGeregelt ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) none true = some .besteht ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) (some .anderer) false = some .nichtGeregelt ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) (some .aufsichtsratsmitglied) false = some .besteht ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) (some .geschaeftsfuehrer) false = some .besteht ∧
    ergaenzung30d 3 none (tag30a 2026 1 15) (tag30a 2026 4 16) (some .gesellschafter) false = some .nichtGeregelt ∧
    ergaenzung30d 4 (some 5) (tag30a 2026 1 15) (tag30a 2026 4 16) (some .gesellschafter) false = some .besteht ∧
    ergaenzung30d 2 none (tag30a 2026 1 15) (tag30a 2026 1 14) (some .gesellschafter) false = none := by decide

/-- § 30d Abs 1 Satz 2 und Abs 3: Antragspflicht der Geschäftsführer; Abberufung der gerichtlich bestellten Mitglieder, wenn die übrigen die nötige Zahl wieder erreichen. Monatsende: unterbesetzt seit 30. November 2025, Grenztag 28. Februar 2026 (Klemmregel). -/
theorem antrag30d_beispiele :
    antragspflicht30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 16) = some .besteht ∧
    antragspflicht30d 2 none (tag30a 2026 1 15) (tag30a 2026 4 14) = some .nichtGeregelt ∧
    antragspflicht30d 3 none (tag30a 2026 1 15) (tag30a 2026 4 16) = some .nichtGeregelt ∧
    laengerAlsDreiMonate30d (tag30a 2025 11 30) (tag30a 2026 2 28) = some .offen ∧
    laengerAlsDreiMonate30d (tag30a 2025 11 30) (tag30a 2026 3 1) = some .ja ∧
    abberufungGerichtlichBestellter30d 4 1 none .nein = some .besteht ∧
    abberufungGerichtlichBestellter30d 3 1 none .nein = some .nichtGeregelt ∧
    abberufungGerichtlichBestellter30d 3 1 none .offen = some .offen ∧
    abberufungGerichtlichBestellter30d 3 1 none .ja = some .besteht ∧
    abberufungGerichtlichBestellter30d 3 0 none .ja = some .nichtGeregelt ∧
    abberufungGerichtlichBestellter30d 1 2 none .ja = none := by decide

/-- **Satz (§ 30d und § 30g Abs 5 rechnen mit derselben Zahl):** Fehlt dem Aufsichtsrat die nötige Zahl von Mitgliedern, kann auch eine Sitzung mit allen Mitgliedern nicht beschlussfähig sein; das ist die Lage, die § 30d behebt (für alle Mitgliederzahlen und vertraglichen Zahlen). -/
theorem unterbesetzt_nie_beschlussfaehig30d (m : Nat) (v : Option Nat) (h : m < noetigeZahl30g v) :
    beschlussfaehig30g .aufsichtsrat m m v = some .ausgeschlossen := by
  have h2 : ¬ noetigeZahl30g v ≤ m := by omega
  simp [beschlussfaehig30g, h2, AustrianLawLean.ZPO.Revisionszulaessigkeit502.notwendigeBedingung, Wertung.ofBool]

/-- § 30e Abs 1: Geschäftsführer, dauernder Vertreter, geschäftsführender Angestellter sind unvereinbar; Geschäftsführer einer Tochter nur, soweit sie Tochter ist (Wertung); der befristete Vertreter nach Abs 2 nicht. -/
theorem unvereinbar30e_beispiele :
    unvereinbar30e .geschaeftsfuehrer .keine .nein .nein = .ausgeschlossen ∧
    unvereinbar30e .dauernderVertreter .keine .nein .nein = .ausgeschlossen ∧
    unvereinbar30e .angestellterGeschaeftsfuehrend .keine .nein .nein = .ausgeschlossen ∧
    unvereinbar30e .befristeterVertreter .keine .nein .nein = .nichtGeregelt ∧
    unvereinbar30e .keine .geschaeftsfuehrer .ja .nein = .ausgeschlossen ∧
    unvereinbar30e .keine .geschaeftsfuehrer .nein .nein = .nichtGeregelt ∧
    unvereinbar30e .keine .dauernderVertreter .nein .offen = .offen ∧
    unvereinbar30e .keine .angestellterGeschaeftsfuehrend .ja .ja = .nichtGeregelt ∧
    unvereinbar30e .keine .keine .ja .ja = .nichtGeregelt := by decide

/-- **Satz (Geschäftsführer der Gesellschaft ist nie zugleich Aufsichtsratsmitglied, für alle Eingaben):** -/
theorem geschaeftsfuehrer_nie_aufsichtsrat30e (s : Stellung30e) (u m : Wertung) :
    unvereinbar30e .geschaeftsfuehrer s u m = .ausgeschlossen := by
  cases s <;> cases u <;> cases m <;> decide

/-- **Grenzen des § 30e Abs 2:** Vertretung nur befristet; Tätigkeitsverbot vom 1. bis 31. Juli 2026: am 30. Juni und 1. August nicht geregelt, am 1. und 31. Juli ausgeschlossen. Wettbewerbsverbot gilt für den befristeten Vertreter nicht. Ende vor Beginn: `none`. -/
theorem vertretung30e_grenzen :
    vertretungBehinderter30e false true .ja = .ausgeschlossen ∧
    vertretungBehinderter30e true true .ja = .besteht ∧
    vertretungBehinderter30e true true .offen = .offen ∧
    vertretungBehinderter30e true true .nein = .nichtGeregelt ∧
    vertretungBehinderter30e true false .ja = .nichtGeregelt ∧
    taetigkeitImAufsichtsrat30e (tag30a 2026 7 1) (tag30a 2026 7 31) (tag30a 2026 6 30) = some .nichtGeregelt ∧
    taetigkeitImAufsichtsrat30e (tag30a 2026 7 1) (tag30a 2026 7 31) (tag30a 2026 7 1) = some .ausgeschlossen ∧
    taetigkeitImAufsichtsrat30e (tag30a 2026 7 1) (tag30a 2026 7 31) (tag30a 2026 7 31) = some .ausgeschlossen ∧
    taetigkeitImAufsichtsrat30e (tag30a 2026 7 1) (tag30a 2026 7 31) (tag30a 2026 8 1) = some .nichtGeregelt ∧
    taetigkeitImAufsichtsrat30e (tag30a 2026 7 31) (tag30a 2026 7 1) (tag30a 2026 7 15) = none ∧
    wettbewerbsverbotGilt30e .befristeterVertreter = .ausgeschlossen ∧
    wettbewerbsverbotGilt30e .geschaeftsfuehrer = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (§ 30e Abs 1 Satz 2, RS0108622):** Der Wortlaut sagt nicht, was das Firmenbuchgericht mit einer Wahl entgegen § 30e tut; nach der Rechtsprechung darf es die Eintragung bei einem geschäftsführenden Angestellten abweisen; beim Geschäftsführer (Satz 1) ist die Übertragung offen. -/
theorem eintragung30e_rechtsprechung :
    unvereinbar30e .angestellterGeschaeftsfuehrend .keine .nein .nein = .ausgeschlossen ∧
    abweisungDerEintragung30e .angestellterGeschaeftsfuehrend = .besteht ∧
    abweisungDerEintragung30e .geschaeftsfuehrer = .offen ∧
    abweisungDerEintragung30e .keine = .nichtGeregelt ∧
    abweisungDerEintragung30e .befristeterVertreter = .nichtGeregelt := by decide

/-- **Vergleich mit dem AktG (Analogie, kein Abgleich derselben Norm):** § 90 Abs 1 AktG (`AktG.Grundzuege.kannAufsichtsratSein`) und § 30e Abs 1 Satz 1 schließen beide die Organstellung im Leitungsorgan aus. -/
theorem vergleich_aktg30e :
    AustrianLawLean.AktG.Grundzuege.kannAufsichtsratSein true = false ∧
    unvereinbar30e .geschaeftsfuehrer .keine .nein .nein = .ausgeschlossen ∧
    AustrianLawLean.AktG.Grundzuege.kannAufsichtsratSein false = true ∧
    unvereinbar30e .keine .keine .nein .nein = .nichtGeregelt := by decide

/-- § 30f Abs 1 und 2: Anmeldepflicht, Angaben, Haftung. -/
theorem anmeldung30f_beispiele :
    anmeldepflicht30f .neubestellung = .besteht ∧ anmeldepflicht30f .abberufung = .besteht ∧
    anmeldepflicht30f .anderesAusscheiden = .nichtGeregelt ∧
    fehlendeAngaben30f true true = [] ∧ fehlendeAngaben30f false true = [.name] ∧
    fehlendeAngaben30f true false = [.geburtsdatum] ∧
    haftung30f true false .ja .ja = .besteht ∧ haftung30f false true .ja .ja = .besteht ∧
    haftung30f true false .nein .ja = .nichtGeregelt ∧ haftung30f true false .ja .offen = .offen ∧
    haftung30f false false .ja .ja = .nichtGeregelt := by decide

/-- **Fristende auf einem Feiertag und am Samstag (§ 30f Abs 2 iVm § 26 Abs 2 Satz 2):** Anmeldung am 8. Dezember 2021: rechnerisches Ende am
    Dienstag, 8. Dezember 2026 (Mariä Empfängnis); es rückt in beiden Rahmen auf Mittwoch, 9. Dezember 2026. Klage am 9. Dezember: nicht verjährt;
    am 10. Dezember: verjährt. Ohne jede Verschiebung wäre das Ende der 8. Dezember. Anmeldung am 12. Dezember 2021: Ende am Samstag, 12. Dezember
    2026; nach § 903 Satz 3 ABGB bleibt es dort, nach Art 5 EuFrÜb rückt es auf Montag, 14. Dezember: Klage am 12. nicht verjährt, am 14. `offen`,
    am 15. verjährt. Ansprüche Dritter (Sachverhalt `Haftung25.musterFall25`, Kenntnis am 2. März 2026): drei Jahre nach § 1489 ABGB, am 2. März 2029
    nicht verjährt, am 3. März 2029 verjährt, während die Gesellschaft bei Anmeldung am 2. März 2026 noch bis 3. März 2031 klagen kann. Nach den fünf Jahren ist es bei möglicher Straftat auch für die Gesellschaft `offen`. Klage vor der
    Anmeldung: `none`. -/
theorem verjaehrung30f_feiertag :
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2021 12 8) Haftung25.musterFall25 (tag30a 2026 12 9) = some .nein ∧
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2021 12 8) Haftung25.musterFall25 (tag30a 2026 12 10) = some .ja ∧
    Haftung25.fuenfJahreAbNach25 .keine kalender2026 (tag30a 2021 12 8) = .am (tagNr 2026 12 8) ∧
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2021 12 12) Haftung25.musterFall25 (tag30a 2026 12 12) = some .nein ∧
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2021 12 12) Haftung25.musterFall25 (tag30a 2026 12 14) = some .offen ∧
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2021 12 12) Haftung25.musterFall25 (tag30a 2026 12 15) = some .ja ∧
    verjaehrt30f kalender2026 .dritter (tag30a 2026 3 2) Haftung25.musterFall25 (tag30a 2029 3 2) = some .nein ∧
    verjaehrt30f kalender2026 .dritter (tag30a 2026 3 2) Haftung25.musterFall25 (tag30a 2029 3 3) = some .ja ∧
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2026 3 2) Haftung25.musterFall25 (tag30a 2029 3 3) = some .nein ∧
    verjaehrt30f kalender2026 (.gesellschaft .nein) (tag30a 2021 12 12) Haftung25.musterFall25 (tag30a 2021 12 11) = none ∧
    verjaehrt30f kalender2026 (.gesellschaft .ja) (tag30a 2021 12 8) Haftung25.musterFall25 (tag30a 2026 12 10) = some .offen ∧
    verjaehrt30f kalender2026 (.gesellschaft .offen) (tag30a 2021 12 8) Haftung25.musterFall25 (tag30a 2026 12 10) = some .offen := by decide +kernel

/-- **§ 30f Abs 2 und § 26 Abs 2 (`GmbHG.Haftung25`), für alle Eingaben:** Die Haftung für falsche oder verzögerte Angaben über die
    Aufsichtsratsmitglieder rechnet wie die Haftung des § 26 Abs 2 Satz 1 für eine Angabe außerhalb der Anschrift eines Gesellschafters (dort
    `stammeinlage` als Vertreter; der Halbsatz zum groben Verschulden hat in § 30f keinen Gegenstand), und die Verjährung ist dieselbe wie
    nach § 26 Abs 2 Satz 2, für die Gesellschaft und für Dritte (der zweite Teil gilt nach der Definition, `rfl`; er hält fest, dass § 30f
    keine eigene Rechnung hat). -/
theorem haftung30f_wie_haftung26 (a b : Bool) (v g s : Wertung) (k : Fristkalender) (gl : Haftung25.Glaeubiger26) (anmeldung klage : Datum)
    (f : ABGB.VerjaehrungSchadenersatz.Fall) :
    haftung30f a b v s = Haftung25.haftung26 .stammeinlage (a || b) v g s ∧
    verjaehrt30f k gl anmeldung f klage = (Haftung25.klageRechtzeitig26 k gl anmeldung f klage).map Wertung.nicht := by
  refine ⟨?_, rfl⟩
  cases a <;> cases b <;> rfl

/-- Musterliste: `v` Vorsitze und `e` einfache Sitze, alle der Interessenwahrung (§ 30a Abs 3). -/
def musterInteressensitze30a (v e : Nat) : List Sitz30a :=
  List.replicate v ⟨.kapitalgesellschaft, true, true, .dauertAn⟩ ++ List.replicate e ⟨.kapitalgesellschaft, false, true, .dauertAn⟩

/-- **Abzug nach § 30a Abs 3 (bis zu zehn Sitze), gerechnet:** elf Vorsitze: zehn fallen weg (Gewicht 20) in beiden Reihenfolgen; zehn Vorsitze und fünf einfache Sitze: Vorsitze zuerst 20; elf einfache Sitze: einfache zuerst 10; zwei Vorsitze und ein einfacher Sitz: alle drei fallen weg (Gewicht 5); null einfache Sitze und zehn Vorsitze: 20. -/
theorem abzug30a_werte :
    abzug30a true (musterInteressensitze30a 11 0) = 20 ∧ abzug30a false (musterInteressensitze30a 11 0) = 20 ∧
    abzug30a true (musterInteressensitze30a 10 5) = 20 ∧ abzug30a false (musterInteressensitze30a 10 5) = 15 ∧
    abzug30a false (musterInteressensitze30a 0 11) = 10 ∧ abzug30a true (musterInteressensitze30a 0 11) = 10 ∧
    abzug30a true (musterInteressensitze30a 2 1) = 5 ∧ abzug30a false (musterInteressensitze30a 2 1) = 5 ∧
    abzug30a false (musterInteressensitze30a 10 0) = 20 := by decide

/-- **Grenzfälle der Eingaben (gültig, nicht `none`):** Alle Stimmen für die Person; zwei Stellen; Mehrheit mit einer einzigen Stimme; Quote genau erreicht (66 von 99 sind zwei Drittel); Quote eins; Beschluss am Tag der Eintragung; Anteile gleich dem Stammkapital; Stichtag am Beginn der Unterbesetzung; nur gerichtlich bestellte Mitglieder; Vertretung für einen einzigen Tag. -/
theorem grenzeingaben30a :
    letzteStelle30b 3 true false [⟨90, 90, false⟩, ⟨90, 90, false⟩] = some .besteht ∧
    letzteStelle30b 2 true false [⟨90, 90, false⟩] = some .nichtGeregelt ∧
    mehrheitErreicht30b .dreiViertel 1 1 = some true ∧
    mehrheitErreicht30b (.mindestens 1 1) 1 1 = some true ∧
    mehrheitErreicht30b (.mindestens 2 3) 66 99 = some true ∧
    mehrheitErreicht30b (.mindestens 2 3) 65 99 = some false ∧
    mehrheitErreicht30b (.mindestens 1 2) 0 0 = some false ∧
    ersterAufsichtsratEndet30b (tag30a 2026 3 10) (tag30a 2026 3 10) true = some .nein ∧
    gerichtlicheAbberufung30b 3500000 3500000 .ja = some .besteht ∧
    laengerAlsDreiMonate30d (tag30a 2026 1 15) (tag30a 2026 1 15) = some .nein ∧
    abberufungGerichtlichBestellter30d 3 3 none .nein = some .nichtGeregelt ∧
    taetigkeitImAufsichtsrat30e (tag30a 2026 7 1) (tag30a 2026 7 1) (tag30a 2026 7 1) = some .ausgeschlossen := by decide

end AustrianLawLean.GmbHG.Aufsichtsrat30a
