import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Ausschuesse30g
import AustrianLawLean.GmbHG.Aufsichtsrat30h

/-!
# Aktiengesellschaft: Innere Ordnung, Teilnahme und Einberufung des Aufsichtsrats (§§ 92 bis 94 AktG)

Das Modul prüft Vorsitz und Niederschrift, Beschlüsse ohne Sitzung, Beschlussfähigkeit, Ausschüsse samt Prüfungsausschuss, Teilnahme und Vertretung bei
Sitzungen sowie Einberufung und Mindestzahl der Sitzungen. Die Regeln sind großteils wie bei der GmbH gebaut und werden aus `GmbHG.Ausschuesse30g`
und `GmbHG.Aufsichtsrat30h` aufgerufen; die Unterschiede stehen unten. Jede Funktion antwortet nur ab dem Beginn der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 92 (`NOR40275537`), § 93 (`NOR40275538`), § 94 (`NOR40109231`), § 262 (`NOR40279674`).

Abs 1 bis 5 des § 92, Abs 1 Satz 1 und 2 und Abs 2 bis 4 des § 93 lauten unverändert wie in den früheren Fassungen `NOR40181334` und `NOR40109230` (verglichen: Fassungen vom 1. August 2009 und 18. Februar 2026); die Nachhaltigkeitsberichterstattung kam mit dem heutigen Abs 1 Satz 3 dazu.

Zitate:
* **§ 92 AktG:**
  * § 92 Abs 1 Satz 1: „Der Aufsichtsrat hat nach näherer Bestimmung der Satzung aus seiner Mitte einen Vorsitzenden und mindestens einen Stellvertreter zu wählen.“
  * § 92 Abs 1 Satz 2: „Der Vorstand hat zum Firmenbuch anzumelden, wer gewählt ist.“
  * § 92 Abs 1a: „Ein Mitglied des Aufsichtsrats einer börsenotierten Gesellschaft, das in den letzten zwei Jahren Vorstandsmitglied dieser Gesellschaft war, kann nicht zum Vorsitzenden des Aufsichtsrats gewählt werden.“
  * § 92 Abs 2: „Über die Verhandlungen und Beschlüsse des Aufsichtsrats ist eine Niederschrift anzufertigen, die der Vorsitzende oder sein Stellvertreter zu unterzeichnen hat.“
  * § 92 Abs 3 Satz 1: „Beschlußfassungen durch schriftliche Stimmabgabe sind nur zulässig, wenn kein Mitglied diesem Verfahren widerspricht.“
  * § 92 Abs 3 Satz 2: „Dasselbe gilt für fernmündliche oder andere vergleichbare Formen der Beschlussfassung des Aufsichtsrats und seiner Ausschüsse.“
  * § 92 Abs 4 Satz 1: „Der Aufsichtsrat kann aus seiner Mitte einen oder mehrere Ausschüsse bestellen, namentlich zu dem Zweck, seine Verhandlungen und Beschlüsse vorzubereiten oder die Ausführung seiner Beschlüsse zu überwachen.“
  * § 92 Abs 4 Satz 2: „Die gemäß § 110 ArbVG, BGBl. Nr. 22/1974, in der jeweils geltenden Fassung, in den Aufsichtsrat entsandten Mitglieder des Betriebsrats haben Anspruch darauf, daß in jedem Ausschuß des Aufsichtsrats mindestens ein von ihnen namhaft gemachtes Mitglied Sitz und Stimme hat; dies gilt nicht für Sitzungen und Abstimmungen, die die Beziehungen zwischen der Gesellschaft und Mitgliedern des Vorstands betreffen, ausgenommen Beschlüsse auf Bestellung oder Widerruf der Bestellung eines Vorstandsmitglieds sowie auf Einräumung von Optionen auf Aktien der Gesellschaft.“
  * § 92 Abs 4a Satz 1: „In Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB sowie in großen Gesellschaften, bei denen das Fünffache eines der in Euro ausgedrückten Größenmerkmale einer großen Gesellschaft (§ 221 Abs. 3 erster Satz in Verbindung mit Abs. 4 bis 6 UGB) überschritten wird (fünffach große Gesellschaften), ist ein Prüfungsausschuss nach folgenden Bestimmungen zu bestellen:“
  * § 92 Abs 4a Z 1 Satz 1: „Dem Prüfungsausschuss muss eine Person angehören, die über den Anforderungen des Unternehmens entsprechende Kenntnisse und praktische Erfahrung im Finanz- und Rechnungswesen und in der Berichterstattung verfügt (Finanzexperte).“
  * § 92 Abs 4a Z 1 Satz 2: „Vorsitzender des Prüfungsausschusses oder Finanzexperte darf nicht sein, wer in den letzten drei Jahren Vorstandsmitglied, leitender Angestellter (§ 80) oder Abschlussprüfer der Gesellschaft war, den Bestätigungsvermerk oder Zusicherungsvermerk unterfertigt hat oder aus anderen Gründen nicht unabhängig oder unbefangen ist.“
  * § 92 Abs 4a Z 1 Satz 3: „Die Ausschussmitglieder müssen in ihrer Gesamtheit mit dem Sektor, in dem das geprüfte Unternehmen tätig ist, vertraut sein.“
  * § 92 Abs 4a Z 1 Satz 4: „Der Prüfungsausschuss hat zumindest zwei Sitzungen im Geschäftsjahr abzuhalten.“
  * § 92 Abs 4a Z 2 Satz 1: „Der Abschlussprüfer hat spätestens mit dem Bestätigungsvermerk einen zusätzlichen Bericht an den Prüfungsausschuss nach Art. 11 der Verordnung (EU) Nr. 537/2014 über spezifische Anforderungen an die Abschlussprüfung bei Unternehmen von öffentlichem Interesse und zur Aufhebung des Beschlusses 2005/909/EG, ABl. Nr. L 158 vom 27.5.2014, S. 77, in der Fassung der Berichtigung ABl. Nr. L 170 vom 11.6.2014, S. 66, zu erstatten.“
  * § 92 Abs 4a Z 2 Satz 2: „Der Abschlussprüfer ist den Sitzungen des Prüfungsausschusses, die sich mit der Vorbereitung der Feststellung des Jahresabschlusses (Konzernabschlusses) und dessen Prüfung beschäftigen, beizuziehen und hat über die Abschlussprüfung zu berichten.“
  * § 92 Abs 4a Z 2 Satz 3: „Der Prüfer der Nachhaltigkeitsberichterstattung ist den Sitzungen des Prüfungsausschusses, die sich mit der Prüfung der (konsolidierten) Nachhaltigkeitsberichterstattung beschäftigen, beizuziehen und hat darüber zu berichten.“
  * § 92 Abs 4a Z 3 Satz 1: „In Gesellschaften, an denen ein Mutterunternehmen unmittelbar oder mittelbar mehr als 75 Prozent der Anteile hält, muss kein Prüfungsausschuss bestellt werden, sofern im Mutterunternehmen ein solcher oder ein gleichwertiges Gremium dessen Aufgaben und sonstige Pflichten auf Konzernebene erfüllt.“
  * § 92 Abs 4a Z 3 Satz 2: „In diesem Fall ist der zusätzliche Bericht (Z 2 erster Satz) dem Prüfungsausschuss oder dem sonstigen Gremium des Mutterunternehmens sowie zugleich dem Aufsichtsrat des Tochterunternehmens zu erstatten.“
  * § 92 Abs 4a Z 3 Satz 3: „Die Bestellung eines Prüfungsausschusses kann bei fünffach großen Gesellschaften auch unterbleiben, wenn der Aufsichtsrat aus nicht mehr als vier Mitgliedern besteht, wie ein Prüfungsausschuss zusammengesetzt ist und dessen Aufgaben und sonstige Pflichten wahrnimmt; der zusätzliche Bericht ist diesfalls dem Aufsichtsrat zu erstatten.“
  * § 92 Abs 4a Z 4 Satz 1: „Zu den Aufgaben des Prüfungsausschusses gehören:“
  * § 92 Abs 4a Z 4 lit a: „die Überwachung des Rechnungslegungsprozesses und gegebenenfalls des Prozesses zur Nachhaltigkeitsberichterstattung, einschließlich des Prozesses zur elektronischen Berichterstattung nach § 243b Abs. 10 (§ 267a Abs. 11) UGB und des Verfahrens zur Ermittlung der Angaben nach § 243b Abs. 2 zweiter Satz (§ 267a Abs. 2 zweiter Satz) UGB, sowie die Erteilung von Empfehlungen oder Vorschlägen zur Gewährleistung ihrer Zuverlässigkeit;“
  * § 92 Abs 4a Z 4 lit b: „die Überwachung der Wirksamkeit des internen Kontrollsystems, gegebenenfalls des internen Revisionssystems, und des Risikomanagementsystems der Gesellschaft, auch soweit die Nachhaltigkeitsberichterstattung betroffen ist;“
  * § 92 Abs 4a Z 4 lit c: „die Überwachung der Abschlussprüfung, der Konzernabschlussprüfung und der Prüfung der (konsolidierten) Nachhaltigkeitsberichterstattung unter Einbeziehung von Erkenntnissen und Schlussfolgerungen in Berichten, die von der Abschlussprüferaufsichtsbehörde nach § 4 Abs. 2 Z 12 APAG veröffentlicht werden, sowie einer allfälligen Stellungnahme der Belegschaftsvertretung gemäß § 108 Abs. 5 ArbVG;“
  * § 92 Abs 4a Z 4 lit d: „die Prüfung und Überwachung der Unabhängigkeit des Abschlussprüfers (Konzernabschlussprüfers) und des Prüfers der (konsolidierten) Nachhaltigkeitsberichterstattung, insbesondere im Hinblick auf die für die geprüfte Gesellschaft erbrachten zusätzlichen Leistungen; bei Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB gelten in Bezug auf (Konzern-)Abschlussprüfungen Art. 5 der Verordnung (EU) Nr. 537/2014 und § 271a Abs. 6 UGB;“
  * § 92 Abs 4a Z 4 lit e: „die Erstattung des Berichts über das Ergebnis der Abschlussprüfung und der Prüfung der Nachhaltigkeitsberichterstattung an den Aufsichtsrat und die Darlegung, wie die Abschlussprüfung und die Prüfung der Nachhaltigkeitsberichterstattung zur Zuverlässigkeit der Finanzberichterstattung und der Nachhaltigkeitsberichterstattung beigetragen haben, sowie die Rolle des Prüfungsausschusses dabei;“
  * § 92 Abs 4a Z 4 lit f: „die Prüfung des Jahresabschlusses und die Vorbereitung seiner Feststellung, die Prüfung des Vorschlags für die Gewinnverteilung, des Lageberichts und gegebenenfalls des Corporate Governance-Berichts sowie die Erstattung des Berichts über die Prüfungsergebnisse an den Aufsichtsrat;“
  * § 92 Abs 4a Z 4 lit g: „gegebenenfalls die Prüfung des Konzernabschlusses und des Konzernlageberichts, des konsolidierten Corporate Governance-Berichts sowie die Erstattung des Berichts über die Prüfungsergebnisse an den Aufsichtsrat;“
  * § 92 Abs 4a Z 4 lit h Satz 1: „die Durchführung des Verfahrens zur Auswahl des Abschlussprüfers (Konzernabschlussprüfers) und des Prüfers der (konsolidierten) Nachhaltigkeitsberichterstattung unter Bedachtnahme auf die Angemessenheit des Honorars sowie die Empfehlung für seine Bestellung an den Aufsichtsrat.“
  * § 92 Abs 4a Z 4 lit h Satz 2: „Bei Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB gilt in Bezug auf (Konzern-)Abschlussprüfungen Art. 16 der Verordnung (EU) Nr. 537/2014.“
  * § 92 Abs 5 Satz 1: „Der Aufsichtsrat oder sein Ausschuß ist nur dann beschlußfähig, wenn an der Sitzung mindestens drei Mitglieder teilnehmen (§ 95 Abs. 7 Satz 2 zweiter Halbsatz).“
  * § 92 Abs 5 Satz 2: „Die Satzung kann eine höhere Zahl festsetzen.“
  * § 92 Abs 5 Satz 3: „Die Beschlußfähigkeit eines Ausschusses, dem weniger als drei Aufsichtsratsmitglieder angehören, ist bei Anwesenheit seiner sämtlichen Mitglieder gegeben.“
  * § 92 Abs 5 Satz 4: „Die schriftliche, fernmündliche oder eine andere vergleichbare Form der Stimmabgabe einzelner Aufsichtsratsmitglieder ist zulässig, wenn die Satzung oder der Aufsichtsrat dies vorsieht.“
* **§ 93 AktG:**
  * § 93 Abs 1 Satz 1: „An den Sitzungen des Aufsichtsrats und seiner Ausschüsse dürfen Personen, die weder dem Aufsichtsrat noch dem Vorstand angehören, nicht teilnehmen.“
  * § 93 Abs 1 Satz 2: „Sachverständige und Auskunftspersonen können zur Beratung über einzelne Gegenstände zugezogen werden.“
  * § 93 Abs 1 Satz 3: „Den Sitzungen, die sich mit der Feststellung des Jahresabschlusses und deren Vorbereitung sowie mit der Prüfung des Jahresabschlusses (Konzernabschlusses) beschäftigen, sind jedenfalls der Abschlussprüfer (Konzernabschlussprüfer) und der Prüfer der (konsolidierten) Nachhaltigkeitsberichterstattung zuzuziehen.“
  * § 93 Abs 2: „Aufsichtsratsmitglieder, die dem Ausschuß nicht angehören, können an den Ausschußsitzungen teilnehmen, wenn die Satzung oder der Vorsitzende des Aufsichtsrats nichts anderes bestimmt.“
  * § 93 Abs 3 Satz 1: „Die Satzung kann zulassen, daß an den Sitzungen des Aufsichtsrats und seiner Ausschüsse Personen, die dem Aufsichtsrat nicht angehören, an Stelle von Aufsichtsratsmitgliedern teilnehmen können, wenn sie von diesen hiezu schriftlich ermächtigt sind.“
  * § 93 Abs 3 Satz 2: „Sie können auch schriftliche Stimmabgaben der Aufsichtsratsmitglieder überreichen.“
  * § 93 Abs 4: „Abweichende gesetzliche Vorschriften bleiben unberührt.“
* **§ 94 AktG:**
  * § 94 Abs 1 Satz 1: „Jedes Aufsichtsratsmitglied oder der Vorstand kann unter Angabe des Zwecks und der Gründe verlangen, daß der Vorsitzende des Aufsichtsrats unverzüglich den Aufsichtsrat einberuft.“
  * § 94 Abs 1 Satz 2: „Die Sitzung muß binnen zwei Wochen nach der Einberufung stattfinden.“
  * § 94 Abs 2: „Wird einem von mindestens zwei Aufsichtsratsmitgliedern oder vom Vorstand geäußerten Verlangen nicht entsprochen, so können die Antragsteller unter Mitteilung des Sachverhalts selbst den Aufsichtsrat einberufen.“
  * § 94 Abs 3 Satz 1: „Der Aufsichtsrat muß mindestens viermal im Geschäftsjahr eine Sitzung abhalten.“
  * § 94 Abs 3 Satz 2: „Die Sitzungen haben vierteljährlich stattzufinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze je ‚AktG §N‘: § 92 drei Treffer, § 93 einer, § 94 keiner. Suche nach Rechtssätzen zu
‚Beschlussfähigkeit, Aufsichtsrat‘ ein Treffer (RS0049282).

* **OGH RS0130782** (2Ob35/16k, `ECLI:AT:OGH0002:2016:RS0130782`), zu § 92 Abs 3 AktG: »Die Beweislast dafür, dass bei einer Beschlussfassung durch schriftliche Stimmabgabe im Aufsichtsrat einer Aktiengesellschaft gemäß § 92 Abs 3 AktG nicht alle Aufsichtsratsmitglieder von der Abstimmung im schriftlichen Weg Kenntnis hatten, trifft die Aktiengesellschaft.«
  Im Modell: nicht gerechnet (Beweislast); `ohneSitzung92` verlangt, dass alle Mitglieder befasst werden und keines widerspricht.
* **OGH RS0049282** (1Ob514/85, `ECLI:AT:OGH0002:1985:RS0049282`), zu §§ 92 AktG, 30g GmbHG: »Nichtigkeit eines solchen Beschlusses ist gegeben, wenn dem Aufsichtsrat die Beschlußfähigkeit fehlt oder wenn Verfahrensvorschriften verletzt werden, bei deren Einhaltung ein anderes Abstimmungsergebnis möglich gewesen wäre.«
  Im Modell: nicht eigens gerechnet; die Nichtigkeitsfolge nach der Rechtsprechung steht in `GmbHG.Ausschuesse30g.nichtigkeitNachRechtsprechung30g`.
* **OGH RS0049279** (2Ob500/52, `ECLI:AT:OGH0002:1952:RS0049279`), zu § 92 AktG: »Die Bestellung eines Subkommitees (Personalausschusses) des Aufsichtsrates, bestehend aus dem Vorsitzenden des Aufsichtsrates und einem seiner Stellvertreter ist durch § 92 AktG gedeckt.«
  Im Modell: deckt sich mit `ausschussBestellbar92`.
* **OGH RS0049287** (1Ob374/54, `ECLI:AT:OGH0002:1954:RS0049287`) betrifft die Vertretung nach dem früheren § 93 Abs 2 (AktG 1937/1965, alte Fassung); nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 93 Abs 1 Satz 3 nennt die Sitzungen zur Feststellung des Jahresabschlusses, deren Vorbereitung und zur Prüfung; bei der GmbH sind Jahresabschluss, Gewinnverteilung und Lagebericht genannt (`GmbHG.Aufsichtsrat30h.zuziehung30h`).
* § 92 Abs 4: Bei Beziehungen zwischen der Gesellschaft und Vorstandsmitgliedern haben die Betriebsratsvertreter keinen Anspruch, außer bei Beschlüssen über Bestellung, Widerruf und Optionen; bei der GmbH gibt es diese Rückausnahme nicht (`GmbHG.Ausschuesse30g.anspruchArbeitnehmervertreter30g`).

## Befunde

* **Vorsitz (`vorsitz92_beispiele`):** Der Aufsichtsrat wählt aus seiner Mitte den Vorsitz und mindestens eine Stellvertretung. Bei börsennotierten Gesellschaften darf nicht Vorsitzender werden, wer in den letzten zwei Jahren im Vorstand war (Abkühlphase).
* **Ohne Sitzung nur ohne Widerspruch (`beschluss92_beispiele`):** Schriftlich oder telefonisch beschlossen werden darf nur, wenn niemand widerspricht. Beschlussfähig ist der Aufsichtsrat erst mit drei Teilnehmern; vertretene Mitglieder zählen nicht.
* **Prüfungsausschuss (`pruefungsausschuss92_beispiele`):** Pflicht für Unternehmen von öffentlichem Interesse (etwa börsennotierte) und fünffach große; das Fünffache eines Größenmerkmals in Euro genügt. Er braucht einen Finanzexperten (jemand mit Kenntnissen im Rechnungswesen), der nicht in den letzten drei Jahren Vorstand, leitender Angestellter oder Abschlussprüfer war, und tagt mindestens zweimal.
* **Betriebsrat im Ausschuss (`betriebsrat92_beispiele`):** Er ist in jedem Ausschuss vertreten, auch wenn es um die Bestellung oder Optionen eines Vorstands geht, nicht aber bei anderen Fragen zwischen Gesellschaft und Vorstandsmitgliedern.
* **Einberufung (`einberufung94_beispiele`):** Jedes Mitglied oder der Vorstand kann eine Sitzung verlangen; zwei Mitglieder oder der Vorstand dürfen selbst einberufen, wenn nicht entsprochen wird. Die Sitzung muss binnen zwei Wochen stattfinden.
* **Viermal im Jahr (`vierSitzungen94_beispiele`):** Mindestens vier Sitzungen und vierteljährlich; vier Sitzungen im Winter genügen nicht.

**Annahmen:** (1) Die Teilnehmenden beim Quorum zählen ohne Vertretene (§ 95 Abs 7). (2) Zwei Jahre ab dem Ausscheiden aus dem Vorstand: am Grenztag offen.

## Nicht modelliert

* Die Aufgabenliste des Prüfungsausschusses. Der zusätzliche Bericht des Abschlussprüfers und die Beiziehung der Prüfer sind dagegen gerechnet (über `GmbHG.Ausschuesse30g`).
* @nicht-modelliert p92/abs4a/z4/satz1: Aufgabenkatalog des Prüfungsausschusses (lit a bis h); Aufzählung ohne eigene Rechenfrage.
* @nicht-modelliert p92/abs4a/z4/lita: Überwachungsaufgabe (Rechnungslegungs- und Nachhaltigkeitsberichtsprozess); siehe `GmbHG.Ausschuesse30g.aufgaben30g` für die Parallele der GmbH.
* @nicht-modelliert p92/abs4a/z4/litb: Überwachungsaufgabe (Kontroll- und Risikosystem).
* @nicht-modelliert p92/abs4a/z4/litc: Überwachungsaufgabe (Abschlussprüfung).
* @nicht-modelliert p92/abs4a/z4/litd: Prüfung der Unabhängigkeit; die Unabhängigkeitsregeln stehen in `UGB.AbschlusspruefungUnabhaengigkeit`.
* @nicht-modelliert p92/abs4a/z4/lite: Berichtsaufgabe an den Aufsichtsrat.
* @nicht-modelliert p92/abs4a/z4/litf: Prüfungsaufgabe Jahresabschluss.
* @nicht-modelliert p92/abs4a/z4/litg: Prüfungsaufgabe Konzernabschluss.
* @nicht-modelliert p92/abs4a/z4/lith/satz1: Auswahlverfahren; siehe `GmbHG.Ausschuesse30g`.
* @nicht-modelliert p92/abs4a/z4/lith/satz2: Verweis auf Art 16 VO (EU) 537/2014.
* @nicht-modelliert p93/abs4: Vorbehalt abweichender gesetzlicher Vorschriften; ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 92, 93, 94 AktG, OGH RS0130782, RS0049282, RS0049279 | `betriebsrat92_beispiele`, `pruefungsausschuss92_beispiele`, `einberufung94_beispiele`, `zuziehung_anders_als_gmbh`

namespace AustrianLawLean.AktG.AufsichtsratSitzungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.GmbHG.Ausschuesse30g (Vorsitz30g MangelVorsitz30g maengelVorsitz30g zuAnmelden30g Gewaehlter30g Unterzeichner30g
  MangelNiederschrift30g maengelNiederschrift30g Beschlussform30g verfahrenOhneSitzung30g Stimmabgabe30g stimmabgabeEinzelner30g
  ausschussBestellbar30g Gesellschaft30g Ausnahmen30g pruefungsausschussPflicht30g FunktionArt30g Funktion30g Ende30g
  vorsitzOderFinanzexperte30g sitzungenGenuegen30g Gremium30g beschlussfaehig30g Fall30g Empfaenger30g empfaenger30g berichtRechtzeitig30g)
open AustrianLawLean.GmbHG.Aufsichtsrat30h (Sitzung30h Person30h Pruefer30h teilnahme30h zuziehung30h stimmabgabenUeberreichen30h
  Verlangende30i einberufungspflicht30i sitzungRechtzeitig30i selbsteinberufung30i Zusammenkunft30i Art30i mindestensVier30i vierteljaehrlich30i)

/-- Beginn der Fassung, in der § 92 Abs 1 bis 5 mit dem heutigen Wortlaut gelesen wurde (BGBl. I Nr. 43/2016). -/
def beginn92 : Datum := ⟨2016, 6, 17⟩

/-- Beginn der Fassung des § 92 Abs 4a und des § 93 Abs 1 (NaBeG 2026). -/
def beginn92a : Datum := ⟨2026, 2, 19⟩

/-- Beginn der Fassungen des § 93 Abs 2 bis 4 und des § 94. -/
def beginn94 : Datum := ⟨2009, 8, 1⟩

/-! ## Vorsitz und Niederschrift (§ 92 Abs 1 bis 2) -/

/-- **§ 92 Abs 1 Satz 1:** Mängel der Wahl des Vorsitzes (aus der Mitte, mindestens eine Stellvertretung), wie `maengelVorsitz30g`.
    * @key p92/abs1/satz1 -/
def maengelVorsitz92 (tag : Datum) (v : Vorsitz30g) : Option (List MangelVorsitz30g) :=
  if Datum.lt tag beginn92 then none else maengelVorsitz30g v

/-- **§ 92 Abs 1 Satz 2:** Wer zum Firmenbuch anzumelden ist (`zuAnmelden30g`).
    * @key p92/abs1/satz2 -/
def zuAnmelden92 (tag : Datum) (v : Vorsitz30g) : Option (List Gewaehlter30g) :=
  giltAb beginn92 tag (zuAnmelden30g v)

/-- **§ 92 Abs 1a:** Darf ein ehemaliges Vorstandsmitglied zum Vorsitzenden gewählt werden? Bei börsennotierten nicht, wenn es in den letzten zwei
    Jahren Vorstandsmitglied war; am Tag des Ablaufs `offen`.
    * @key p92/abs1a -/
def vorsitzNachVorstand92 (wahltag : Datum) (boersennotiert : Bool) (ausscheidenAusDemVorstand : Option Datum) : Option Ausgang :=
  giltAb beginn92 wahltag
    (match ausscheidenAusDemVorstand with
     | none => .nichtGeregelt
     | some a =>
       let grenze := a.plusJahre 2
       if !boersennotiert then .nichtGeregelt
       else if Datum.lt wahltag grenze then .ausgeschlossen
       else if wahltag == grenze then .offen else .nichtGeregelt)

/-- **§ 92 Abs 2:** Mängel der Niederschrift (`maengelNiederschrift30g`).
    * @key p92/abs2 -/
def maengelNiederschrift92 (tag : Datum) (angefertigt : Bool) (u : Unterzeichner30g) : Option (List MangelNiederschrift30g) :=
  giltAb beginn92 tag (maengelNiederschrift30g angefertigt u)

/-! ## Beschlüsse, Ausschüsse (§ 92 Abs 3 bis 5) -/

/-- **§ 92 Abs 3:** Beschluss ohne Sitzung nur ohne Widerspruch; für Aufsichtsrat und Ausschüsse (`verfahrenOhneSitzung30g`).
    * @key p92/abs3/satz1
    * @key p92/abs3/satz2 -/
def ohneSitzung92 (tag : Datum) (form : Beschlussform30g) (mitglieder widersprechende : Nat) : Option Ausgang :=
  if Datum.lt tag beginn92 then none else verfahrenOhneSitzung30g form mitglieder widersprechende

/-- **§ 92 Abs 4 Satz 1:** Bestellbar ist ein Ausschuss nur aus der Mitte des Aufsichtsrats (`ausschussBestellbar30g`).
    * @key p92/abs4/satz1 -/
def ausschussBestellbar92 (tag : Datum) (mitglieder mitgliederAusDerMitte : Nat) : Option Ausgang :=
  if Datum.lt tag beginn92 then none else ausschussBestellbar30g mitglieder mitgliederAusDerMitte

/-- Worum es in der Sitzung oder Abstimmung des Ausschusses geht. -/
inductive Ausschussthema92 where
  /-- Keine Beziehung zwischen Gesellschaft und Vorstandsmitgliedern. -/
  | sonstiges
  /-- Beziehung zu Vorstandsmitgliedern (außer Bestellung, Widerruf, Optionen). -/
  | beziehungZumVorstand
  /-- Bestellung oder Widerruf der Bestellung eines Vorstandsmitglieds. -/
  | bestellungOderWiderruf
  /-- Einräumung von Optionen auf Aktien. -/
  | optionen
  deriving DecidableEq, Repr

/-- **§ 92 Abs 4 Satz 2:** Anspruch der nach § 110 ArbVG entsandten Betriebsratsmitglieder auf mindestens einen Sitz mit Stimme in jedem Ausschuss;
    nicht bei Beziehungen zwischen Gesellschaft und Vorstandsmitgliedern, außer Bestellung, Widerruf und Optionen.
    * @key p92/abs4/satz2 -/
def betriebsratImAusschuss92 (tag : Datum) (entsandtNach110ArbVG : Bool) (thema : Ausschussthema92) : Option Ausgang :=
  giltAb beginn92 tag
    (if !entsandtNach110ArbVG then .nichtGeregelt
     else match thema with
      | .beziehungZumVorstand => .ausgeschlossen
      | _ => .besteht)

/-- **§ 92 Abs 5 Satz 1 bis 3:** Beschlussfähig mit mindestens drei Teilnehmenden (oder der höheren Zahl der Satzung); ein Ausschuss mit weniger als
    drei Mitgliedern bei Anwesenheit aller. Vertretene zählen nicht (`beschlussfaehig30g`).
    * @key p92/abs5/satz1
    * @key p92/abs5/satz2
    * @key p92/abs5/satz3 -/
def beschlussfaehig92 (tag : Datum) (gremium : Gremium30g) (mitglieder persoenlichTeilnehmende : Nat) (satzungszahl : Option Nat) : Option Ausgang :=
  if Datum.lt tag beginn92 then none else beschlussfaehig30g gremium mitglieder persoenlichTeilnehmende satzungszahl

/-- **§ 92 Abs 5 Satz 4:** Stimmabgabe einzelner Mitglieder ohne Anwesenheit nur, wenn Satzung oder Aufsichtsrat sie vorsehen
    (`stimmabgabeEinzelner30g`).
    * @key p92/abs5/satz4 -/
def stimmabgabeEinzelner92 (tag : Datum) (form : Stimmabgabe30g) (satzungSiehtVor aufsichtsratSiehtVor : Bool) : Option Ausgang :=
  giltAb beginn92 tag (stimmabgabeEinzelner30g form satzungSiehtVor aufsichtsratSiehtVor)

/-! ## Prüfungsausschuss (§ 92 Abs 4a) -/

/-- **§ 92 Abs 4a Satz 1 und Z 3 Satz 1 und 3:** Ist ein Prüfungsausschuss zu bestellen? Für Unternehmen von öffentlichem Interesse (§ 189a Z 1 lit a
    und d UGB) und fünffach große, außer die Ausnahmen der Mutter (mehr als 75 Prozent) oder des kleinen Aufsichtsrats greifen. Gleiche Rechnung wie
    bei der GmbH (`pruefungsausschussPflicht30g`; die dort verlangte Aufsichtsratspflicht ist bei der AG immer erfüllt).
    * @key p92/abs4a/satz1
    * @key p92/abs4a/z3/satz1
    * @key p92/abs4a/z3/satz3 -/
def pruefungsausschussPflicht92 (tag : Datum) (g : Gesellschaft30g) (a : Ausnahmen30g) : Option Ausgang :=
  if Datum.lt tag beginn92a then none else pruefungsausschussPflicht30g { g with aufsichtsratspflichtig := true } a

/-- **§ 92 Abs 4a Z 1 Satz 2:** Darf die Person Vorsitz oder Finanzexperte sein? Nicht, wenn sie in den letzten drei Jahren Vorstandsmitglied,
    leitender Angestellter oder Abschlussprüfer war, einen Bestätigungs- oder Zusicherungsvermerk unterfertigt hat oder aus anderen Gründen nicht
    unabhängig ist (`vorsitzOderFinanzexperte30g`).
    * @key p92/abs4a/z1/satz2 -/
def vorsitzOderFinanzexperte92 (stichtag : Datum) (funktionen : List Funktion30g) (ausAnderenGruendenNichtUnabhaengig : Wertung) : Option Ausgang :=
  if Datum.lt stichtag beginn92a then none
  else vorsitzOderFinanzexperte30g .nein funktionen stichtag ausAnderenGruendenNichtUnabhaengig

/-- Was dem Prüfungsausschuss fehlt. -/
inductive Mangel92 where
  /-- Kein Finanzexperte. -/
  | keinFinanzexperte
  /-- Die Mitglieder sind insgesamt nicht mit dem Sektor vertraut. -/
  | sektorUnbekannt
  /-- Weniger als zwei Sitzungen im Geschäftsjahr. -/
  | zuWenigSitzungen
  deriving DecidableEq, Repr

/-- **§ 92 Abs 4a Z 1 Satz 1, 3 und 4:** Mängel der Zusammensetzung und Sitzungen.
    * @key p92/abs4a/z1/satz1
    * @key p92/abs4a/z1/satz3
    * @key p92/abs4a/z1/satz4 -/
def maengelPruefungsausschuss92 (tag : Datum) (finanzexperte sektorVertraut : Bool) (sitzungenImGeschaeftsjahr : Nat) : Option (List Mangel92) :=
  giltAb beginn92a tag
    ((if finanzexperte then [] else [.keinFinanzexperte]) ++ (if sektorVertraut then [] else [.sektorUnbekannt])
     ++ (if sitzungenGenuegen30g sitzungenImGeschaeftsjahr then [] else [.zuWenigSitzungen]))

/-- **§ 92 Abs 4a Z 2 Satz 1 und Z 3:** Wem der zusätzliche Bericht zu erstatten ist (`empfaenger30g`), und ob er rechtzeitig ist (spätestens mit dem
    Bestätigungsvermerk).
    * @key p92/abs4a/z2/satz1
    * @key p92/abs4a/z3/satz2
    * @key p92/abs4a/z3/satz3 -/
def zusatzbericht92 (bericht vermerk : Datum) (fall : Fall30g) : Option (List Empfaenger30g × Bool) :=
  giltAb beginn92a vermerk (empfaenger30g fall, berichtRechtzeitig30g bericht vermerk)

/-- **§ 92 Abs 4a Z 2 Satz 2 und 3:** Wer beizuziehen ist: der Abschlussprüfer zu Sitzungen über Jahresabschluss und Prüfung, der Prüfer der
    Nachhaltigkeitsberichterstattung zu Sitzungen über deren Prüfung.
    * @key p92/abs4a/z2/satz2
    * @key p92/abs4a/z2/satz3 -/
def beizuziehen92 (tag : Datum) (gegenstaende : List AustrianLawLean.GmbHG.Ausschuesse30g.Gegenstand30g) :
    Option (List AustrianLawLean.GmbHG.Ausschuesse30g.Beizuziehender30g) :=
  giltAb beginn92a tag (AustrianLawLean.GmbHG.Ausschuesse30g.beizuziehen30g gegenstaende)

/-! ## Teilnahme (§ 93) -/

/-- **§ 93 Abs 1 Satz 3:** Muss der Prüfer zugezogen werden? Der Abschlussprüfer zu Sitzungen über Feststellung des Jahresabschlusses, deren
    Vorbereitung und Prüfung; der Prüfer der Nachhaltigkeitsberichterstattung ebenso, wenn es ihn gibt.
    * @key p93/abs1/satz3 -/
def zuziehung93 (tag : Datum) (p : Pruefer30h) (sitzungZumJahresabschluss nachhaltigkeitsprueferBestellt : Bool) : Option Ausgang :=
  giltAb beginn92a tag
    (let je : Bool := match p with | .abschlusspruefer => true | _ => nachhaltigkeitsprueferBestellt
     if sitzungZumJahresabschluss && je then .besteht else .nichtGeregelt)

/-- **§ 93 Abs 1 Satz 1 und 2, Abs 2 und Abs 3 Satz 1:** Wer darf an der Sitzung teilnehmen? (`teilnahme30h`; der Vorstand steht an der Stelle der
    Geschäftsführer.) Außer Aufsichtsrat und Vorstand nur Sachverständige und Auskunftspersonen zu einzelnen Gegenständen, zugezogene Prüfer und,
    wenn die Satzung es zulässt, schriftlich Ermächtigte an Stelle eines Mitglieds. Aufsichtsratsmitglieder außerhalb des Ausschusses dürfen teilnehmen,
    solange Satzung oder Vorsitzender nichts anderes bestimmen.
    * @key p93/abs1/satz1
    * @key p93/abs1/satz2
    * @key p93/abs2
    * @key p93/abs3/satz1 -/
def teilnahme93 (tag : Datum) (s : Sitzung30h) (p : Person30h) (zurBeratungUeberEinzelneGegenstaendeZugezogen : Bool) (zuziehung : Ausgang)
    (satzungLaesstZu schriftlichErmaechtigt teilnahmeAusgeschlossen : Bool) : Option Ausgang :=
  giltAb beginn94 tag
    (teilnahme30h s p zurBeratungUeberEinzelneGegenstaendeZugezogen zuziehung satzungLaesstZu schriftlichErmaechtigt teilnahmeAusgeschlossen)

/-- **§ 93 Abs 3 Satz 2:** Schriftlich Ermächtigte können auch schriftliche Stimmabgaben überreichen (`stimmabgabenUeberreichen30h`).
    * @key p93/abs3/satz2 -/
def stimmabgabenUeberreichen93 (tag : Datum) (satzungLaesstZu schriftlichErmaechtigt : Bool) : Option Ausgang :=
  giltAb beginn94 tag (stimmabgabenUeberreichen30h satzungLaesstZu schriftlichErmaechtigt)

/-! ## Einberufung und Sitzungen (§ 94) -/

/-- Wer die Einberufung verlangt. -/
inductive Verlangende94 where
  /-- `anzahl` Aufsichtsratsmitglieder. -/
  | mitglieder (anzahl : Nat)
  /-- Der Vorstand. -/
  | vorstand
  deriving DecidableEq, Repr

/-- Der Verlangende als Verlangender des § 30i GmbHG: Der Vorstand entspricht sämtlichen Geschäftsführern. -/
def alsVerlangende30i : Verlangende94 → Verlangende30i
  | .mitglieder n => .aufsichtsratsmitglieder n
  | .vorstand => .geschaeftsfuehrer 1

/-- **§ 94 Abs 1 Satz 1:** Muss der Vorsitzende unverzüglich einberufen? Auf Verlangen jedes Mitglieds oder des Vorstands mit Angabe von Zweck und
    Gründen (`einberufungspflicht30i`).
    * @key p94/abs1/satz1 -/
def einberufungspflicht94 (tag : Datum) (v : Verlangende94) (mitglieder : Nat) (zweckUndGruendeAngegeben : Bool) : Option Ausgang :=
  if Datum.lt tag beginn94 then none else einberufungspflicht30i (alsVerlangende30i v) mitglieder 1 zweckUndGruendeAngegeben

/-- **§ 94 Abs 1 Satz 2:** Ist die Sitzung binnen zwei Wochen nach der Einberufung? (`sitzungRechtzeitig30i`, mit dem Rahmen an freien Tagen.)
    * @key p94/abs1/satz2 -/
def sitzungRechtzeitig94 (einberufung sitzung : Datum) : Option Wertung :=
  if Datum.lt einberufung beginn94 then none else sitzungRechtzeitig30i argKalender einberufung.toTag sitzung.toTag

/-- **§ 94 Abs 2:** Selbst einberufen dürfen mindestens zwei Mitglieder oder der Vorstand, wenn dem Verlangen nicht entsprochen wurde, unter Mitteilung
    des Sachverhalts (`selbsteinberufung30i`).
    * @key p94/abs2 -/
def selbsteinberufung94 (tag : Datum) (v : Verlangende94) (mitglieder : Nat) (nichtEntsprochen : Wertung) (sachverhaltMitgeteilt : Bool) : Option Ausgang :=
  if Datum.lt tag beginn94 then none else selbsteinberufung30i (alsVerlangende30i v) mitglieder 1 nichtEntsprochen sachverhaltMitgeteilt

/-- **§ 94 Abs 3:** Mindestens vier Sitzungen im Geschäftsjahr und vierteljährlich (`mindestensVier30i`, `vierteljaehrlich30i`). Ergebnis: ob beides
    erfüllt ist (`offen`, wenn die zwei Lesarten von ‚vierteljährlich‘ auseinandergehen).
    * @key p94/abs3/satz1
    * @key p94/abs3/satz2 -/
def sitzungspflicht94 (geschaeftsjahrBeginn : Datum) (zs : List Zusammenkunft30i) : Option Wertung :=
  if Datum.lt geschaeftsjahrBeginn beginn94 then none
  else (vierteljaehrlich30i geschaeftsjahrBeginn zs).map (fun v => Wertung.und (Wertung.ofBool (mindestensVier30i geschaeftsjahrBeginn zs)) v)

/-! ## Sätze und Beispiele -/

private def heute : Datum := ⟨2026, 12, 24⟩

/-- Die Zuziehung des Prüfers unterscheidet sich von der GmbH: Schon die Sitzung zum Jahresabschluss allein genügt. -/
theorem zuziehung_anders_als_gmbh :
    zuziehung93 heute .abschlusspruefer true false = some .besteht ∧
    zuziehung30h .abschlusspruefer true false false false = .offen := by decide

/-- Vorsitz, Anmeldung, Niederschrift und die Zweijahressperre. -/
theorem vorsitz92_beispiele :
    maengelVorsitz92 heute ⟨.ausDerMitte, 1, 1⟩ = some [] ∧
    maengelVorsitz92 heute ⟨.nichtAusDerMitte, 0, 0⟩ = some [.vorsitzenderNichtAusDerMitte, .keinStellvertreter] ∧
    zuAnmelden92 heute ⟨.ausDerMitte, 1, 1⟩ = some [.vorsitzender, .stellvertreter] ∧
    maengelNiederschrift92 heute true .anderesMitglied = some [.nichtVomVorsitzOderStellvertreterUnterzeichnet] ∧
    vorsitzNachVorstand92 ⟨2026, 3, 1⟩ true (some ⟨2024, 3, 2⟩) = some .ausgeschlossen ∧
    vorsitzNachVorstand92 ⟨2026, 3, 1⟩ true (some ⟨2024, 3, 1⟩) = some .offen ∧
    vorsitzNachVorstand92 ⟨2026, 3, 1⟩ true (some ⟨2024, 2, 28⟩) = some .nichtGeregelt ∧
    vorsitzNachVorstand92 ⟨2026, 3, 1⟩ false (some ⟨2025, 3, 1⟩) = some .nichtGeregelt ∧
    vorsitzNachVorstand92 ⟨2026, 3, 1⟩ true none = some .nichtGeregelt ∧
    maengelVorsitz92 ⟨2016, 6, 16⟩ ⟨.ausDerMitte, 1, 1⟩ = none := by decide

/-- Beschlüsse ohne Sitzung, Quorum, Stimmabgabe, Ausschuss. -/
theorem beschluss92_beispiele :
    ohneSitzung92 heute .schriftlich 5 0 = some .nichtGeregelt ∧
    ohneSitzung92 heute .fernmuendlich 5 1 = some .ausgeschlossen ∧
    beschlussfaehig92 heute .aufsichtsrat 6 3 none = some .nichtGeregelt ∧
    beschlussfaehig92 heute .aufsichtsrat 6 2 none = some .ausgeschlossen ∧
    beschlussfaehig92 heute .aufsichtsrat 6 3 (some 4) = some .ausgeschlossen ∧
    beschlussfaehig92 heute .ausschuss 2 2 none = some .besteht ∧
    beschlussfaehig92 heute .ausschuss 2 1 none = some .ausgeschlossen ∧
    stimmabgabeEinzelner92 heute .schriftlich true false = some .besteht ∧
    stimmabgabeEinzelner92 heute .schriftlich false false = some .nichtGeregelt ∧
    ausschussBestellbar92 heute 2 2 = some .besteht := by decide

/-- Betriebsrat: bei Beziehungen zum Vorstand nicht, bei Bestellung und Optionen schon. -/
theorem betriebsrat92_beispiele :
    betriebsratImAusschuss92 heute true .sonstiges = some .besteht ∧
    betriebsratImAusschuss92 heute true .beziehungZumVorstand = some .ausgeschlossen ∧
    betriebsratImAusschuss92 heute true .bestellungOderWiderruf = some .besteht ∧
    betriebsratImAusschuss92 heute true .optionen = some .besteht ∧
    betriebsratImAusschuss92 heute false .sonstiges = some .nichtGeregelt := by decide

private def nichtGross : AustrianLawLean.UGB.Rechnungslegung.Merkmale := { bilanzsumme := 0, umsatz := 0, arbeitnehmer := 10 }
private def fuenfach : AustrianLawLean.UGB.Rechnungslegung.Merkmale := { bilanzsumme := 126000000, umsatz := 0, arbeitnehmer := 1000 }
private def ausnahmen : Ausnahmen30g := ⟨0, 100, .nein, 6, .nein, .nein⟩

/-- Prüfungsausschuss: börsennotiert und fünffach groß ja, sonst nein; Ausnahmen; Zusammensetzung. -/
theorem pruefungsausschuss92_beispiele :
    pruefungsausschussPflicht92 heute ⟨⟨true, false, false, false, false⟩, false, false, nichtGross, nichtGross⟩ ausnahmen = some .besteht ∧
    pruefungsausschussPflicht92 heute ⟨⟨false, false, false, false, false⟩, false, false, fuenfach, fuenfach⟩ ausnahmen = some .besteht ∧
    pruefungsausschussPflicht92 heute ⟨⟨false, false, false, false, false⟩, false, false, nichtGross, nichtGross⟩ ausnahmen = some .nichtGeregelt ∧
    pruefungsausschussPflicht92 heute ⟨⟨true, false, false, false, false⟩, false, false, nichtGross, nichtGross⟩ ⟨76, 100, .ja, 6, .nein, .nein⟩ = some .ausgeschlossen ∧
    pruefungsausschussPflicht92 heute ⟨⟨true, false, false, false, false⟩, false, false, nichtGross, nichtGross⟩ ⟨75, 100, .ja, 6, .nein, .nein⟩ = some .besteht ∧
    pruefungsausschussPflicht92 heute ⟨⟨false, false, false, false, false⟩, false, false, fuenfach, fuenfach⟩ ⟨0, 100, .nein, 4, .ja, .ja⟩ = some .ausgeschlossen ∧
    pruefungsausschussPflicht92 heute ⟨⟨false, false, false, false, false⟩, false, false, fuenfach, fuenfach⟩ ⟨0, 100, .nein, 5, .ja, .ja⟩ = some .besteht ∧
    pruefungsausschussPflicht92 ⟨2026, 2, 18⟩ ⟨⟨true, false, false, false, false⟩, false, false, nichtGross, nichtGross⟩ ausnahmen = none ∧
    maengelPruefungsausschuss92 heute true true 2 = some [] ∧
    maengelPruefungsausschuss92 heute false false 1 = some [.keinFinanzexperte, .sektorUnbekannt, .zuWenigSitzungen] ∧
    vorsitzOderFinanzexperte92 heute [⟨.vorstandsmitglied, ⟨2018, 1, 1⟩, .endeteAm ⟨2024, 1, 1⟩⟩] .nein = some .ausgeschlossen ∧
    vorsitzOderFinanzexperte92 heute [⟨.vorstandsmitglied, ⟨2018, 1, 1⟩, .endeteAm ⟨2023, 1, 1⟩⟩] .nein = some .nichtGeregelt ∧
    vorsitzOderFinanzexperte92 heute [] .ja = some .ausgeschlossen := by decide

/-- Teilnahme an Sitzungen und Ausschüssen. -/
theorem teilnahme93_beispiele :
    teilnahme93 heute .aufsichtsrat .andere false .nichtGeregelt false false false = some .ausgeschlossen ∧
    teilnahme93 heute .aufsichtsrat .sachverstaendigerOderAuskunftsperson true .nichtGeregelt false false false = some .besteht ∧
    teilnahme93 heute .ausschuss .mitgliedAusserhalbDesAusschusses false .nichtGeregelt false false false = some .besteht ∧
    teilnahme93 heute .ausschuss .mitgliedAusserhalbDesAusschusses false .nichtGeregelt false false true = some .ausgeschlossen ∧
    teilnahme93 heute .aufsichtsrat .anStelleEinesMitglieds false .nichtGeregelt true true false = some .besteht ∧
    teilnahme93 heute .aufsichtsrat .anStelleEinesMitglieds false .nichtGeregelt true false false = some .ausgeschlossen ∧
    stimmabgabenUeberreichen93 heute true true = some .besteht := by decide

/-- Einberufung, Zweiwochenfrist und Selbsteinberufung. -/
theorem einberufung94_beispiele :
    einberufungspflicht94 heute (.mitglieder 1) 5 true = some .besteht ∧
    einberufungspflicht94 heute .vorstand 5 true = some .besteht ∧
    einberufungspflicht94 heute (.mitglieder 1) 5 false = some .nichtGeregelt ∧
    selbsteinberufung94 heute (.mitglieder 1) 5 .ja true = some .ausgeschlossen ∧
    selbsteinberufung94 heute (.mitglieder 2) 5 .ja true = some .besteht ∧
    selbsteinberufung94 heute .vorstand 5 .ja true = some .besteht ∧
    selbsteinberufung94 heute (.mitglieder 2) 5 .ja false = some .nichtGeregelt ∧
    sitzungRechtzeitig94 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    sitzungRechtzeitig94 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by decide

set_option maxRecDepth 40000 in
/-- Vier Sitzungen über das Jahr genügen, vier im ersten Quartal nicht. -/
theorem vierSitzungen94_beispiele :
    sitzungspflicht94 ⟨2026, 1, 1⟩ [⟨⟨2026, 2, 10⟩, .sitzung⟩, ⟨⟨2026, 5, 10⟩, .sitzung⟩, ⟨⟨2026, 8, 10⟩, .sitzung⟩, ⟨⟨2026, 11, 10⟩, .sitzung⟩] = some .ja ∧
    sitzungspflicht94 ⟨2026, 1, 1⟩ [⟨⟨2026, 1, 10⟩, .sitzung⟩, ⟨⟨2026, 1, 20⟩, .sitzung⟩, ⟨⟨2026, 2, 10⟩, .sitzung⟩, ⟨⟨2026, 3, 10⟩, .sitzung⟩] = some .nein ∧
    sitzungspflicht94 ⟨2026, 1, 1⟩ [⟨⟨2026, 2, 10⟩, .sitzung⟩, ⟨⟨2026, 5, 10⟩, .sitzung⟩, ⟨⟨2026, 8, 10⟩, .sitzung⟩, ⟨⟨2026, 11, 10⟩, .blosseInformation⟩] = some .nein := by decide

/-! ## Grenztage und Grenzfälle -/

set_option maxRecDepth 40000 in
/-- Beginn der gelesenen Fassungen der §§ 92 bis 94. -/
theorem grenztage92_bis_94 :
    (ohneSitzung92 ⟨2016, 6, 16⟩ .schriftlich 3 0).isNone ∧
    (ohneSitzung92 ⟨2016, 6, 17⟩ .schriftlich 3 0).isSome ∧
    (ausschussBestellbar92 ⟨2016, 6, 16⟩ 3 3).isNone ∧
    (ausschussBestellbar92 ⟨2016, 6, 17⟩ 3 3).isSome ∧
    (beschlussfaehig92 ⟨2016, 6, 16⟩ .aufsichtsrat 5 3 none).isNone ∧
    (beschlussfaehig92 ⟨2016, 6, 17⟩ .aufsichtsrat 5 3 none).isSome ∧
    (stimmabgabeEinzelner92 ⟨2016, 6, 16⟩ .schriftlich true false).isNone ∧
    (stimmabgabeEinzelner92 ⟨2016, 6, 17⟩ .schriftlich true false).isSome ∧
    (betriebsratImAusschuss92 ⟨2016, 6, 16⟩ true .sonstiges).isNone ∧
    (betriebsratImAusschuss92 ⟨2016, 6, 17⟩ true .sonstiges).isSome ∧
    (maengelNiederschrift92 ⟨2016, 6, 16⟩ true .vorsitzender).isNone ∧
    (maengelNiederschrift92 ⟨2016, 6, 17⟩ true .vorsitzender).isSome ∧
    (vorsitzNachVorstand92 ⟨2016, 6, 16⟩ true none).isNone ∧
    (vorsitzNachVorstand92 ⟨2016, 6, 17⟩ true none).isSome ∧
    (vorsitzOderFinanzexperte92 ⟨2026, 2, 18⟩ [] .nein).isNone ∧
    (vorsitzOderFinanzexperte92 ⟨2026, 2, 19⟩ [] .nein).isSome ∧
    (maengelPruefungsausschuss92 ⟨2026, 2, 18⟩ true true 2).isNone ∧
    (maengelPruefungsausschuss92 ⟨2026, 2, 19⟩ true true 2).isSome ∧
    (beizuziehen92 ⟨2026, 2, 18⟩ []).isNone ∧
    (beizuziehen92 ⟨2026, 2, 19⟩ []).isSome ∧
    (zuziehung93 ⟨2026, 2, 18⟩ .abschlusspruefer true false).isNone ∧
    (zuziehung93 ⟨2026, 2, 19⟩ .abschlusspruefer true false).isSome ∧
    (zusatzbericht92 ⟨2026, 2, 18⟩ ⟨2026, 2, 18⟩ .pruefungsausschuss).isNone ∧
    (zusatzbericht92 ⟨2026, 2, 19⟩ ⟨2026, 2, 19⟩ .pruefungsausschuss).isSome ∧
    (pruefungsausschussPflicht92 ⟨2026, 2, 18⟩ ⟨⟨true, false, false, false, false⟩, true, false, nichtGross, nichtGross⟩ ausnahmen).isNone ∧
    (pruefungsausschussPflicht92 ⟨2026, 2, 19⟩ ⟨⟨true, false, false, false, false⟩, true, false, nichtGross, nichtGross⟩ ausnahmen).isSome ∧
    (einberufungspflicht94 ⟨2009, 7, 31⟩ .vorstand 1 true).isNone ∧
    (einberufungspflicht94 ⟨2009, 8, 1⟩ .vorstand 1 true).isSome ∧
    (selbsteinberufung94 ⟨2009, 7, 31⟩ .vorstand 2 .ja true).isNone ∧
    (selbsteinberufung94 ⟨2009, 8, 1⟩ .vorstand 2 .ja true).isSome ∧
    (sitzungRechtzeitig94 ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩).isNone ∧
    (sitzungRechtzeitig94 ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩).isSome ∧
    (sitzungspflicht94 ⟨2009, 7, 31⟩ []).isNone ∧
    (sitzungspflicht94 ⟨2009, 8, 1⟩ []).isSome := by decide

/-- Der Nachhaltigkeitsprüfer nur, wenn es ihn gibt, und nur zur Jahresabschlusssitzung; ein Ausschuss nur aus der Mitte. -/
theorem zuziehung93_und_ausschuss :
    zuziehung93 heute .prueferDerNachhaltigkeitsberichterstattung true false = some .nichtGeregelt ∧
    zuziehung93 heute .prueferDerNachhaltigkeitsberichterstattung true true = some .besteht ∧
    zuziehung93 heute .abschlusspruefer false true = some .nichtGeregelt ∧
    ausschussBestellbar92 heute 3 2 = some .nichtGeregelt ∧
    vorsitzOderFinanzexperte92 heute [] .nein = some .nichtGeregelt := by decide

/-- Vorsitz und Anmeldung ab dem 17. Juni 2016; einen früheren Geschäftsführer kennt die AG nicht als Ausschlussgrund. -/
theorem vorsitz92_grenztag_und_funktion :
    (maengelVorsitz92 ⟨2016, 6, 16⟩ ⟨.ausDerMitte, 1, 1⟩).isNone ∧ (maengelVorsitz92 ⟨2016, 6, 17⟩ ⟨.ausDerMitte, 1, 1⟩).isSome ∧
    (zuAnmelden92 ⟨2016, 6, 16⟩ ⟨.ausDerMitte, 1, 1⟩).isNone ∧ (zuAnmelden92 ⟨2016, 6, 17⟩ ⟨.ausDerMitte, 1, 1⟩).isSome ∧
    vorsitzOderFinanzexperte92 heute [⟨.geschaeftsfuehrer, ⟨2018, 1, 1⟩, .dauertAn⟩] .nein = some .nichtGeregelt := by decide

end AustrianLawLean.AktG.AufsichtsratSitzungen
