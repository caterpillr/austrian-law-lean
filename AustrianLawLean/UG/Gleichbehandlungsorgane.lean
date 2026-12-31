import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitskreis für Gleichbehandlungsfragen, Schiedskommission, B-GlBG (§§ 42, 43, 44 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 42 (`NOR40269696`), § 43 (`NOR40261551`), § 44 (`NOR40168181`).

Zitate:
* **§ 42 UG:**
  * § 42 Abs 1: „An jeder Universität ist vom Senat ein Arbeitskreis für Gleichbehandlungsfragen einzurichten, dessen Aufgabe es ist, Diskriminierungen durch Universitätsorgane auf Grund des Geschlechts sowie auf Grund der ethnischen Zugehörigkeit, der Religion oder Weltanschauung, des Alters oder der sexuellen Orientierung entgegenzuwirken und die Angehörigen und Organe der Universität in diesen Angelegenheiten zu beraten und zu unterstützen.“
  * § 42 Abs 2 Satz 1: „Die Anzahl der Mitglieder des Arbeitskreises für Gleichbehandlungsfragen ist in der Satzung festzulegen.“
  * § 42 Abs 2 Satz 2: „Die im Senat vertretenen Gruppen von Universitätsangehörigen sind berechtigt, Mitglieder in einem in der Satzung festgelegten Verhältnis in den Arbeitskreis zu entsenden.“
  * § 42 Abs 2 Satz 3: „Aus dem Kreis der Mitglieder des Arbeitskreises ist eine Vorsitzende oder ein Vorsitzender sowie zumindest ein Stellvertreter oder eine Stellvertreterin zu wählen.“
  * § 42 Abs 2 Satz 4: „Die Funktionsperiode des Arbeitskreises für Gleichbehandlungsfragen beträgt drei Jahre und beginnt mit dem 1. Oktober des betreffenden Jahres.“
  * § 42 Abs 2 Satz 5: „Die Mitglieder des Arbeitskreises für Gleichbehandlungsfragen dürfen für höchstens vier unmittelbar aufeinanderfolgende Funktionsperioden entsendet werden.“
  * § 42 Abs 2 Satz 6: „Die gleichzeitige Mitgliedschaft im Senat und im Arbeitskreis für Gleichbehandlungsfragen ist unzulässig.“
  * § 42 Abs 2 Satz 7: „Bis zur Konstituierung des Arbeitskreises für Gleichbehandlungsfragen, die längstens bis zu dem auf den Beginn der Funktionsperiode folgenden 1. März zu erfolgen hat, verlängert sich die Funktionsperiode des bis dahin eingerichteten Arbeitskreises für Gleichbehandlungsfragen.“
  * § 42 Abs 3 Satz 1: „Die Mitglieder des Arbeitskreises für Gleichbehandlungsfragen sind bei der Ausübung ihrer Funktion an keine Weisungen oder Aufträge gebunden (Art. 81c B-VG).“
  * § 42 Abs 3 Satz 2: „Sie dürfen bei der Ausübung ihrer Befugnisse nicht behindert und wegen dieser Tätigkeit in ihrem beruflichen Fortkommen nicht benachteiligt werden.“
  * § 42 Abs 4 Satz 1: „Den Mitgliedern des Arbeitskreises ist vom Rektorat in allen inneruniversitären Angelegenheiten Auskunft zu erteilen sowie Einsicht in die Geschäftsstücke, Unterlagen und in die automationsunterstützt verarbeiteten Daten über das Personal der Universität zu geben, deren Kenntnis zur Erfüllung der Aufgaben des Arbeitskreises erforderlich ist.“
  * § 42 Abs 4 Satz 2: „Auf Verlangen ist die Herstellung von Fotokopien dieser Unterlagen zu gestatten.“
  * § 42 Abs 4 Satz 3: „Einsicht in die Personalakten ist nur mit Einwilligung der betroffenen Personen zulässig.“
  * § 42 Abs 5 Satz 1: „Werden vom Arbeitskreis für Gleichbehandlungsfragen zur Vorbereitung seiner Beschlüsse Gutachten und Stellungnahmen facheinschlägiger Expertinnen oder Experten sowie Auskünfte eingeholt, dürfen diesen Expertinnen oder Experten die dafür erforderlichen Unterlagen zur Verfügung gestellt werden.“
  * § 42 Abs 5 Satz 2: „Diese Expertinnen oder Experten sind zur Verschwiegenheit verpflichtet.“
  * § 42 Abs 6 Satz 1: „Dem Arbeitskreis für Gleichbehandlungsfragen sind insbesondere unverzüglich zur Kenntnis zu bringen:“
  * § 42 Abs 6 Z 1 Satz 1: „alle Ausschreibungstexte für die Besetzung von Stellen und Funktionen vor erfolgter Ausschreibung.“
  * § 42 Abs 6 Z 1 Satz 2: „Der Arbeitskreis hat das Recht, innerhalb von zwei Wochen ab Zustellung zur Ausschreibung Stellung zu nehmen;“
  * § 42 Abs 6 Z 2: „die Liste der eingelangten Bewerbungen einschließlich der Bewerbungsunterlagen, sofern der Arbeitskreis für Gleichbehandlungsfragen nicht darauf verzichtet;“
  * § 42 Abs 6 Z 3: „die Liste der zu Aufnahmegesprächen eingeladenen Bewerberinnen und Bewerber.“
  * § 42 Abs 7 Satz 1: „Das Rektorat hat gleichzeitig mit der Information des zuständigen Betriebsrats den Arbeitskreis für Gleichbehandlungsfragen darüber in Kenntnis zu setzen, mit welcher Bewerberin oder mit welchem Bewerber ein Arbeitsvertrag abgeschlossen werden soll.“
  * § 42 Abs 7 Satz 2: „Arbeitsverträge, die ohne vorherige Verständigung des Arbeitskreises oder vor Ablauf der Frist gemäß Abs. 8 abgeschlossen werden, sind unwirksam.“
  * § 42 Abs 8: „Hat der Arbeitskreis für Gleichbehandlungsfragen Grund zur Annahme, dass die Entscheidung eines Universitätsorgans eine Diskriminierung von Personen auf Grund ihres Geschlechts oder auf Grund der ethnischen Zugehörigkeit, der Religion oder Weltanschauung, des Alters oder der sexuellen Orientierung oder einen Verstoß gegen das Frauenförderungsgebot oder gegen den Frauenförderungs- und Gleichstellungsplan der Universität darstellt, ist er berechtigt, innerhalb von drei Wochen die Schiedskommission anzurufen.“
  * § 42 Abs 8a Satz 1: „Das jeweilige Kollegialorgan hat den Arbeitskreis für Gleichbehandlungsfragen unverzüglich über seine Zusammensetzung zu informieren.“
  * § 42 Abs 8a Satz 2: „Ist der Frauenanteil von mindestens 50 vH gemäß § 20a Abs. 2 nicht ausreichend gewahrt, so kann der Arbeitskreis für Gleichbehandlungsfragen binnen vier Wochen die Einrede der unrichtigen Zusammensetzung an die Schiedskommission erheben.“
  * § 42 Abs 8a Satz 3: „Die Einrede der unrichtigen Zusammensetzung hat zu unterbleiben, wenn sachliche Gründe vorliegen.“
  * § 42 Abs 8a Satz 4: „Ist das Kollegialorgan unrichtig zusammengesetzt, und erhebt der Arbeitskreis für Gleichbehandlungsfragen Einrede, sind die Beschlüsse des Kollegialorgans nichtig.“
  * § 42 Abs 8a Satz 5: „Erhebt der Arbeitskreis für Gleichbehandlungsfragen nicht fristgerecht die Einrede der unrichtigen Zusammensetzung, gilt das Kollegialorgan im Hinblick auf § 20a Abs. 2 als richtig zusammengesetzt.“
  * § 42 Abs 8b Satz 1: „Der Senat hat den Arbeitskreis für Gleichbehandlungsfragen unverzüglich über das Ergebnis der Wahl der Mitglieder des Universitätsrats gemäß § 21 Abs. 6 Z 1 zu informieren.“
  * § 42 Abs 8b Satz 2: „Bei Verletzung des § 20a Abs. 3 kann der Arbeitskreis für Gleichbehandlungsfragen binnen vier Wochen die Einrede der unrichtigen Zusammensetzung des Universitätsrats an die Schiedskommission erheben.“
  * § 42 Abs 8b Satz 3: „Die Einrede der unrichtigen Zusammensetzung hat zu unterbleiben, wenn sachliche Gründe vorliegen.“
  * § 42 Abs 8c Satz 1: „Die Findungskommission und der Senat haben dem Arbeitskreis für Gleichbehandlungsfragen ihren jeweiligen Vorschlag für die Bestellung der Rektorin oder des Rektors vorzulegen.“
  * § 42 Abs 8c Satz 2: „Liegt der Verdacht der Diskriminierung auf Grund des Geschlechts einer Bewerberin vor, so hat der Arbeitskreis für Gleichbehandlungsfragen binnen einer Woche Beschwerde an die Schiedskommission zu erheben.“
  * § 42 Abs 8d Satz 1: „Sämtliche von der Wahlkommission zugelassenen Wahlvorschläge für die Wahlen zum Senat einschließlich der Vorschläge für die Ersatzmitglieder sind im Hinblick auf die Einhaltung der Reihung von mindestens 50 vH Frauen an wählbarer Stelle gemäß § 20a Abs. 4 dem Arbeitskreis für Gleichbehandlungsfragen vorzulegen.“
  * § 42 Abs 8d Satz 2: „Dieser hat binnen einer Woche zu entscheiden, ob der Wahlvorschlag § 20a Abs. 4 entspricht.“
  * § 42 Abs 8d Satz 3: „Entscheidet der Arbeitskreis für Gleichbehandlungsfragen, dass nicht ausreichend Frauen auf dem Wahlvorschlag enthalten sind, hat er die Einrede der Mangelhaftigkeit des Wahlvorschlages an die Schiedskommission zu erheben.“
  * § 42 Abs 8d Satz 4: „Die Einrede hat zu unterbleiben, wenn sachliche Gründe vorliegen.“
  * § 42 Abs 8d Satz 5: „Entscheidet die Schiedskommission, dass die Einrede zu Recht erhoben wurde, hat die Wahlkommission den Wahlvorschlag an die wahlwerbende Gruppe zur Verbesserung zurückzuverweisen.“
  * § 42 Abs 8e Satz 1: „Der Arbeitskreis für Gleichbehandlungsfragen hat unverzüglich an die Bundesministerin oder den Bundesminister zu berichten, wenn er“
  * § 42 Abs 8e Z 1: „eine Einrede der unrichtigen Zusammensetzung eines Kollegialorgans an die Schiedskommission gemäß Abs. 8a,“
  * § 42 Abs 8e Z 2: „eine Einrede der unrichtigen Zusammensetzung des Universitätsrats gemäß Abs. 8b,“
  * § 42 Abs 8e Z 3: „eine Beschwerde wegen Diskriminierung im Zusammenhang mit der Wahl der Rektorin oder des Rektors gemäß Abs. 8c oder“
  * § 42 Abs 8e Z 4: „eine Einrede der Mangelhaftigkeit des Wahlvorschlages gemäß Abs. 8d“
  * § 42 Abs 8e Schlussteil: „erhebt.“
  * § 42 Abs 8f: „Die Bundesministerin oder der Bundesminister hat in geeigneter Form auf der Homepage des Bundesministeriums für Frauen, Wissenschaft und Forschung eine auf Grund der Wissensbilanzen der Universitäten gemäß der Wissensbilanz-Verordnung 2016 – WBV 2016, BGBl. II Nr. 97/2016, in der jeweils geltenden Fassung erstellte Darstellung der Umsetzung der geschlechtergerechten Zusammensetzung von Kollegialorganen gemäß § 20a an allen Universitäten zu veröffentlichen.“
  * § 42 Abs 9: „Erhebt der Arbeitskreis für Gleichbehandlungsfragen Beschwerde an die Schiedskommission, ist die Vollziehung der Entscheidung des Universitätsorgans bis zur Entscheidung der Schiedskommission unzulässig.“
  * § 42 Abs 10: „Dem Universitätsrat und dem Rektorat ist jährlich ein Tätigkeitsbericht des Arbeitskreises zu übermitteln.“
  * § 42 Abs 11: „Das Rektorat hat dem Arbeitskreis für Gleichbehandlungsfragen die für die Erfüllung seiner Aufgaben entsprechenden Personal- und Sachressourcen sowie die erforderlichen Räume nach Maßgabe der budgetären Möglichkeiten zur Verfügung zu stellen.“
* **§ 43 UG:**
  * § 43 Abs 1 Satz 1: „An jeder Universität ist eine Schiedskommission einzurichten.“
  * § 43 Abs 1 Satz 2: „Zu ihren Aufgaben zählen:“
  * § 43 Abs 1 Z 1: „die Vermittlung in Streitfällen von Angehörigen der Universität;“
  * § 43 Abs 1 Z 2: „die Entscheidung über Beschwerden des Arbeitskreises für Gleichbehandlungsfragen wegen einer Diskriminierung auf Grund des Geschlechts oder auf Grund der ethnischen Zugehörigkeit, der Religion oder Weltanschauung, des Alters oder der sexuellen Orientierung oder auf Grund eines Verstoßes gegen das Frauenförderungsgebot oder gegen den Frauenförderungs- und Gleichstellungsplan der Universität durch die Entscheidung eines Universitätsorgans;“
  * § 43 Abs 1 Z 3: „Entscheidung über Einreden der unrichtigen Zusammensetzung des Arbeitskreises für Gleichbehandlungsfragen binnen vier Wochen;“
  * § 43 Abs 1 Z 4: „Entscheidung über Einreden der Mangelhaftigkeit des Wahlvorschlages des Arbeitskreises für Gleichbehandlungsfragen binnen 14 Tagen.“
  * § 43 Abs 2: „Angelegenheiten, die einem Rechtszug unterliegen, und Leistungsbeurteilungen sind von der Prüfung durch die Schiedskommission ausgenommen.“
  * § 43 Abs 3: „Die Schiedskommission soll bei der Erfüllung ihrer Aufgaben möglichst auf ein Einvernehmen zwischen den Beteiligten hinwirken.“
  * § 43 Abs 4: „Alle Organe und Angehörigen der Universität sind verpflichtet, den Mitgliedern der Schiedskommission Auskünfte, insbesondere auch über personenbezogene Daten (Art. 4 Nr. 1 DSGVO) und sonstige Informationen, in der Sache zu erteilen und an Kontaktgesprächen teilzunehmen.“
  * § 43 Abs 5 Satz 1: „Die Schiedskommission hat in den Angelegenheiten gemäß Abs. 1 Z 2 innerhalb von drei Monaten mit Bescheid darüber abzusprechen, ob durch die Entscheidung des Universitätsorgans eine Diskriminierung auf Grund eines oder mehrerer der in Abs. 1 Z 2 genannten Gründe vorliegt.“
  * § 43 Abs 5 Satz 2: „Betrifft die Beschwerde den Vorschlag der Findungskommission oder den Vorschlag des Senates zur Bestellung der Rektorin oder des Rektors, so hat die Schiedskommission binnen 14 Tagen zu entscheiden.“
  * § 43 Abs 6 Satz 1: „Bejaht die Schiedskommission in den Fällen des Abs. 1 Z 2 das Vorliegen einer Diskriminierung auf Grund eines oder mehrerer der in Abs. 1 Z 2 genannten Grundes oder Gründe, hat das Universitätsorgan eine neue Personalentscheidung unter Beachtung der Rechtsauffassung der Schiedskommission zu treffen.“
  * § 43 Abs 6 Satz 2: „Betrifft die Diskriminierung den Vorschlag der Findungskommission oder des Senates zur Bestellung der Rektorin oder des Rektors, ist der Vorschlag an die Findungskommission oder den Senat zurückzustellen.“
  * § 43 Abs 6 Satz 3: „Die Findungskommission und der Senat sind in diesem Fall verpflichtet, den der Rechtsanschauung der Schiedskommission entsprechenden Rechtszustand unverzüglich herzustellen.“
  * § 43 Abs 7: „Der Arbeitskreis für Gleichbehandlungsfragen und das betroffene Universitätsorgan haben das Recht, gegen den das Verfahren abschließenden Bescheid vor dem Bundesverwaltungsgericht Beschwerde zu führen.“
  * § 43 Abs 8: „Arbeitsverträge, die von der Rektorin oder vom Rektor während eines anhängigen Verfahrens vor der Schiedskommission oder trotz eines negativen Bescheids der Schiedskommission abgeschlossen werden, sind unwirksam.“
  * § 43 Abs 9 Satz 1: „Die Schiedskommission besteht aus sechs Mitgliedern, die keine Angehörigen der betreffenden Universität sein müssen.“
  * § 43 Abs 9 Satz 2: „Je ein männliches und ein weibliches Mitglied sind vom Senat, vom Universitätsrat und vom Arbeitskreis für Gleichbehandlungsfragen für eine Funktionsperiode von zwei Jahren zu nominieren.“
  * § 43 Abs 9 Satz 3: „Zwei der Mitglieder müssen rechtskundig sein.“
  * § 43 Abs 9 Satz 4: „Vom Senat, vom Universitätsrat und vom Arbeitskreis für Gleichbehandlungsfragen sind jeweils ein weibliches und ein männliches Ersatzmitglied zu nominieren.“
  * § 43 Abs 9 Satz 5: „Personen, die in einer Geschäftsbeziehung mit dem Rektorat, dem Universitätsrat oder dem Senat stehen, dürfen der Schiedskommission nicht angehören.“
  * § 43 Abs 9 Satz 6: „Mögliche Interessenkonflikte haben die Mitglieder der Schiedskommission unverzüglich zu melden.“
  * § 43 Abs 10: „Die Mitglieder der Schiedskommission sind bei der Ausübung dieser Funktion an keine Weisungen oder Aufträge gebunden (Art. 81c B-VG).“
  * § 43 Abs 11 Satz 1: „Die Schiedskommission entscheidet mit einfacher Mehrheit.“
  * § 43 Abs 11 Satz 2: „Bei Stimmengleichheit gibt die Stimme der oder des Vorsitzenden den Ausschlag.“
  * § 43 Abs 12: „Dem Universitätsrat und dem Rektorat ist jährlich ein Tätigkeitsbericht der Schiedskommission zu übermitteln.“
* **§ 44 UG:**
  * § 44 Satz 1: „Auf alle Angehörigen der Universität sowie auf die Bewerberinnen und Bewerber um Aufnahme in ein Arbeitsverhältnis zur Universität oder um Aufnahme als Studierende ist das B-GlBG mit Ausnahme des dritten und vierten Abschnitts des ersten Hauptstücks des zweiten Teils und der §§ 12 und 12a mit der Maßgabe anzuwenden, dass die Universität als Dienststelle und als Zentralstelle (§ 2 Abs. 1 und 2 B-GlBG) gilt und sie die Pflicht zur Leistung von Schadenersatz gemäß §§ 17 bis 19b B-GlBG trifft.“
  * § 44 Satz 2: „Das Recht zur Erstellung eines Vorschlags für den Frauenförderungsplan (§ 11a Abs. 1 B-GlBG) steht dem Arbeitskreis für Gleichbehandlungsfragen zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 42 Abs 2, 6 und 8 und § 43 Abs 9 in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61, 74, 75). Die Funktionen zu § 42 Abs 2, 6 und 8 mit Tag, auch zu den Abs 8b bis 8d, rechnen ab dann; die übrigen beschreiben die Fassung vom 31. Dezember 2026. Ältere Fassungen sind nicht verglichen.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. Justiz mit `UG 2002 §42` bis `§44`; VwGH und VfGH mit `UniversitätsG 2002 §N`.

* VwGH 28. 10. 2015, 2013/10/0104 (Volltext; Fassung BGBl. I Nr. 18/2013, Frist des § 98 Abs 9 damals zwei Wochen): § 98 Abs 9 verdrängt im Berufungsverfahren § 42 Abs 7 und 8; die Mitteilung der Auswahl an den Arbeitskreis löst die Frist aus.
* VwGH 16. 6. 2011, 2009/10/0159 (Volltext; Fassung vor BGBl. I Nr. 81/2009, die noch keine Ersatzmitglieder hatte): Die Schiedskommission fasst Beschlüsse nur, wenn alle Mitglieder anwesend sind. Die Entscheidung verweist selbst auf die neue Fassung mit Ersatzmitgliedern; die heutige Fassung nennt weiter keine Zahl der Anwesenden.
* VwGH Ro 2018/10/0014 (Rechtssatz): Wegen bloßer Benachteiligung von Mitgliedern des Arbeitskreises darf er die Schiedskommission nicht anrufen.
* VwGH 25. 11. 2015, 2013/10/0149 (Rechtssatz): § 42 Abs 8 erlaubt die Anrufung wegen Diskriminierung; das Benachteiligungsverbot des B-GlBG ist davon zu unterscheiden.
* VwGH 27. 3. 2019, Ro 2017/10/0004 (Rechtssatz): Die Satzung darf die Aufgaben der Schiedskommission und des Arbeitskreises erweitern.
* VwGH 30. 9. 2015, 2012/10/0047 (Rechtssatz): Die Beweislastregel des § 20a B-GlBG gilt nicht für den Arbeitskreis.
* VfGH 12. 3. 2014, B803/2013 (Rechtssatz): zur Frauenquote in Kollegialorganen; zu den Funktionen nichts Weiteres.

## Spannungen

### Fristbeginn der Anrufung nach § 42 Abs 8
**Art:** Wortlaut

**Wortlaut:** „ist er berechtigt, innerhalb von drei Wochen die Schiedskommission anzurufen“ ohne Fristbeginn.

**Modell:** Ein Fristbeginn für die Anrufung und für § 42 Abs 7: die Verständigung des Arbeitskreises. Erfährt er erst später davon und ist die Frist ab der Verständigung vorbei, aber ab der Kenntnis noch offen: `offen`.

## Befunde

* **Ohne Verständigung des Arbeitskreises oder vor Ablauf von drei Wochen ist ein Arbeitsvertrag unwirksam (`uni_vertrag_vor_frist`).**

## Annahmen

* Fristen laufen ab dem im Gesetz genannten Ereignis; wo es nicht gesagt ist, ab Zustellung, Verständigung, Information, Vorlage oder Einlangen (je im Docstring genannt). Am Wochenende beide Lesarten.
* Beschlussfähigkeit: Bei weniger als sechs anwesenden Mitgliedern der Schiedskommission bleibt `angenommen` `offen` (Ersatzmitglieder, § 43 Abs 9).
* `bGlbgAnwendbar` trennt nur, welche Teile des B-GlBG gelten; die Ansprüche und Fristen des B-GlBG für Bewerberinnen, Bewerber und Studierende sind im Bestand nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 20002128/p42/abs1: Einrichtung und Aufgabe des Arbeitskreises (Organisation).
* @nicht-modelliert 20002128/p42/abs2/satz1: Zahl der Mitglieder steht in der Satzung.
* @nicht-modelliert 20002128/p42/abs2/satz2: Entsendungsverhältnis steht in der Satzung.
* @nicht-modelliert 20002128/p42/abs2/satz3: Wahl des Vorsitzes (Organisation).
* @nicht-modelliert 20002128/p42/abs3: Weisungsfreiheit und Behinderungs- und Benachteiligungsverbot ohne eigene Rechtsfolge im Gesetz.
* @nicht-modelliert 20002128/p42/abs4/satz2: Kopien auf Verlangen, Nebenfolge der Einsicht.
* @nicht-modelliert 20002128/p42/abs5: Beiziehung von Sachverständigen mit Verschwiegenheit.
* @nicht-modelliert 20002128/p42/abs6/satz1: Vorlagepflichten des Arbeitskreises (Organisation); die Frist zur Stellungnahme ist gerechnet.
* @nicht-modelliert 20002128/p42/abs6/z1/satz1: Vorlagepflichten des Arbeitskreises (Organisation); die Frist zur Stellungnahme ist gerechnet.
* @nicht-modelliert 20002128/p42/abs6/z2: Vorlagepflichten des Arbeitskreises (Organisation); die Frist zur Stellungnahme ist gerechnet.
* @nicht-modelliert 20002128/p42/abs6/z3: Vorlagepflichten des Arbeitskreises (Organisation); die Frist zur Stellungnahme ist gerechnet.
* @nicht-modelliert 20002128/p42/abs7/satz1: Inhalt der Verständigung; Zeitpunkt ist Eingabe von `vertragUnwirksam42`.
* @nicht-modelliert 20002128/p42/abs8a/satz1: Informationspflicht des Kollegialorgans (Tag ist Eingabe).
* @nicht-modelliert 20002128/p42/abs8b/satz1: Informationspflicht des Senats; der Tag der Information ist Eingabe.
* @nicht-modelliert 20002128/p42/abs8c/satz1: Vorlage der Vorschläge (Organisation); der Tag der Vorlage ist Eingabe.
* @nicht-modelliert 20002128/p42/abs8d/satz1: Vorlage der Wahlvorschläge (Organisation).
* @nicht-modelliert 20002128/p42/abs8e: Bericht an das Ministerium.
* @nicht-modelliert 20002128/p42/abs8f: Veröffentlichung durch das Ministerium.
* @nicht-modelliert 20002128/p42/abs10: Tätigkeitsbericht.
* @nicht-modelliert 20002128/p42/abs11: Ressourcen „nach Maßgabe der budgetären Möglichkeiten“.
* @nicht-modelliert 20002128/p43/abs1/satz1: Einrichtung der Schiedskommission.
* @nicht-modelliert 20002128/p43/abs1/satz2: Einleitung der Aufgabenliste.
* @nicht-modelliert 20002128/p43/abs1/z1: Vermittlung ohne Rechtsfolge.
* @nicht-modelliert 20002128/p43/abs1/z2: Zuständigkeit; Frist und Folgen sind bei Abs 5 bis 8 gerechnet.
* @nicht-modelliert 20002128/p43/abs3: Zielvorgabe zum Einvernehmen.
* @nicht-modelliert 20002128/p43/abs4: Auskunfts- und Teilnahmepflicht ohne Rechtsfolge.
* @nicht-modelliert 20002128/p43/abs9/satz1: Zahl der Mitglieder (Organisation).
* @nicht-modelliert 20002128/p43/abs9/satz2: Nominierung (Organisation).
* @nicht-modelliert 20002128/p43/abs9/satz4: Ersatzmitglieder.
* @nicht-modelliert 20002128/p43/abs9/satz6: Meldepflicht für Interessenkonflikte.
* @nicht-modelliert 20002128/p43/abs10: Weisungsfreiheit.
* @nicht-modelliert 20002128/p43/abs12: Tätigkeitsbericht.
* @nicht-modelliert 20002128/p44/t1/satz2: Vorschlagsrecht zum Frauenförderungsplan.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42–44 UG: Fristen und Folgen von Arbeitskreis und Schiedskommission, unwirksame Verträge, B-GlBG | `uni_vertrag_vor_frist`, `uni_arbeitskreis_anrufung`, `uni_kollegialorgan_zusammensetzung`, `uni_schiedskommission_fristen`, `uni_bglbg_anwendbar`

set_option autoImplicit false

namespace AustrianLawLean.UG.Gleichbehandlungsorgane

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 143 Abs 61: § 42 Abs 2, 6 und 8 und § 43 Abs 9 in der heutigen Fassung seit 1. Oktober 2021. Die Funktionen zu
    § 42 Abs 2, 6 und 8, die einen Tag bekommen, rechnen erst ab diesem Tag; die übrigen beschreiben die Fassung vom
    31. Dezember 2026. -/
def ab : Datum := ⟨2021, 10, 1⟩

/-- § 42 Abs 2 Satz 5 und 6: Darf eine Person (wieder) in den Arbeitskreis entsendet werden? `perioden`: unmittelbar
    aufeinanderfolgende Funktionsperioden bisher, ohne vor dem 1. Oktober 2021 abgeschlossene (§ 143 Abs 74); `imSenat`:
    Sie ist Mitglied des Senats.
    * @key 20002128/p42/abs2/satz5
    * @key 20002128/p42/abs2/satz6 -/
def entsendbar (perioden : Nat) (imSenat : Bool) : Bool := decide (perioden < 4) && !imSenat

/-- § 42 Abs 2 Satz 4 und 7: Beginn der neuen Funktionsperiode am 1. Oktober; solange der neue Arbeitskreis nicht
    konstituiert ist, verlängert sich die alte, längstens bis 1. März danach. `konstituiert`: Tag der Konstituierung.
    Ohne Konstituierung nach dem 1. März ist nicht geregelt, was gilt.
    * @key 20002128/p42/abs2/satz4
    * @key 20002128/p42/abs2/satz7 -/
def alterArbeitskreisTaetig (neueBeginntJahr : Nat) (konstituiert : Option Datum) (tag : Datum) : Wertung :=
  if !ab.le tag then .offen
  else if tag.lt ⟨neueBeginntJahr, 10, 1⟩ then .ja
  else match konstituiert with
    | some k => if tag.lt k then (if (⟨neueBeginntJahr + 1, 3, 1⟩ : Datum).le tag then .offen else .ja) else .nein
    | none => if (⟨neueBeginntJahr + 1, 3, 1⟩ : Datum).lt tag then .offen else .ja

/-- § 42 Abs 6 Z 1 Satz 2: Stellungnahme zum Ausschreibungstext binnen zwei Wochen ab Zustellung. Am Wochenende beide
    Lesarten.
    * @key 20002128/p42/abs6/z1/satz2 -/
def stellungnahmeRechtzeitig (zustellung tag : Datum) : Wertung :=
  if !ab.le zustellung || tag.lt zustellung then .offen
  else rechtzeitigMitOderOhneVerschiebung (zustellung.plusTage 14) tag

/-- Für welchen Vertrag § 42 Abs 7 gelesen wird. -/
inductive Vertragsfall where
  /-- Mit einer Bewerberin oder einem Bewerber soll ein Arbeitsvertrag abgeschlossen werden (§ 42 Abs 7 Satz 1). -/
  | bewerbung
  /-- Ergebnis eines Berufungsverfahrens nach § 98: § 98 Abs 9 verdrängt § 42 Abs 7 und 8 (VwGH 2013/10/0104). -/
  | berufungsverfahren
  /-- Ohne Bewerbung, etwa eine Verlängerung; ob Abs 7 gilt, sagt der Wortlaut nicht klar. -/
  | ohneBewerbung
  deriving DecidableEq, Repr

/-- § 42 Abs 7 und 8: Ist der Arbeitsvertrag unwirksam? `verstaendigt`: Tag der Verständigung des Arbeitskreises über die
    Person; `vertrag`: Tag des Abschlusses. Unwirksam ohne vorherige Verständigung oder vor Ablauf der dreiwöchigen Frist
    des Abs 8 (Lesart: Die Frist läuft ab der Verständigung). Danach ist aus Abs 7 allein nichts abzuleiten (`offen`;
    § 43 Abs 8 kann den Vertrag trotzdem unwirksam machen). Außerhalb der Bewerbung `offen`.
    * @key 20002128/p42/abs7/satz2
    * @key 20002128/p42/abs8 -/
def vertragUnwirksam42 (art : Vertragsfall) (verstaendigt : Option Datum) (vertrag : Datum) : Wertung :=
  if !ab.le vertrag || art != .bewerbung then .offen
  else match verstaendigt with
  | none => .ja
  | some v =>
    if vertrag.le v then .ja
    else if rechtzeitigMitOderOhneVerschiebung (v.plusTage 21) vertrag == .nein then .offen
    else rechtzeitigMitOderOhneVerschiebung (v.plusTage 21) vertrag

/-- § 42 Abs 8: Anrufung der Schiedskommission durch den Arbeitskreis binnen drei Wochen bei Grund zur Annahme einer
    Diskriminierung oder eines Verstoßes gegen das Frauenförderungsgebot oder den Frauenförderungsplan. `verstaendigt`:
    Tag der Verständigung (Lesart: Fristbeginn wie bei Abs 7), `kenntnis`: Tag, an dem der Arbeitskreis davon erfuhr, wenn
    später. Ohne diesen Grund folgt aus Abs 8 nichts, und im Berufungsverfahren gilt § 98 Abs 9 (beides `offen`). Die
    Benachteiligung von Mitgliedern allein ist kein Anlass (VwGH Ro 2018/10/0014); die Satzung kann weitere Aufgaben
    vorsehen (VwGH Ro 2017/10/0004).
    * @key 20002128/p42/abs8 -/
def arbeitskreisDarfAnrufen (grundZurAnnahme : Wertung) (berufungsverfahren : Bool) (verstaendigt kenntnis tag : Datum) :
    Wertung :=
  if grundZurAnnahme != .ja || berufungsverfahren || tag.lt verstaendigt then .offen
  else
    let r := rechtzeitigMitOderOhneVerschiebung (verstaendigt.plusTage 21) tag
    if r == .nein && verstaendigt.lt kenntnis && rechtzeitigMitOderOhneVerschiebung (kenntnis.plusTage 21) tag != .nein
    then .offen else r

/-- § 42 Abs 8b Satz 2 und 3: Kann der Arbeitskreis gegen die Zusammensetzung des Universitätsrats die Einrede noch
    wirksam erheben? `verletzt`: § 20a Abs 3 ist verletzt; `information`: Tag der Information über die Wahl (Lesart:
    Fristbeginn).
    * @key 20002128/p42/abs8b/satz2
    * @key 20002128/p42/abs8b/satz3 -/
def einredeUniversitaetsratZulaessig (verletzt sachlicheGruende : Wertung) (information einrede : Datum) : Wertung :=
  if !ab.le information then .offen
  else if sachlicheGruende == .ja then .nein
  else if verletzt != .ja || sachlicheGruende != .nein || einrede.lt information then .offen
  else rechtzeitigMitOderOhneVerschiebung (information.plusTage 28) einrede

/-- § 42 Abs 8c Satz 2: Bei Verdacht der Diskriminierung einer Bewerberin wegen des Geschlechts ist die Beschwerde an die
    Schiedskommission binnen einer Woche zu erheben (Lesart: ab der Vorlage des Vorschlags). Ohne Verdacht `offen`.
    * @key 20002128/p42/abs8c/satz2 -/
def rektorsbeschwerdeRechtzeitig (verdacht : Wertung) (vorlage tag : Datum) : Wertung :=
  if !ab.le vorlage || verdacht != .ja || tag.lt vorlage then .offen
  else rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 7) tag

/-- § 42 Abs 8d Satz 2: Der Arbeitskreis hat binnen einer Woche über den Wahlvorschlag zu entscheiden (Lesart: ab
    Vorlage).
    * @key 20002128/p42/abs8d/satz2 -/
def wahlvorschlagPruefungRechtzeitig (vorlage tag : Datum) : Wertung :=
  if !ab.le vorlage || tag.lt vorlage then .offen else rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 7) tag

/-- § 42 Abs 8a: Kann der Arbeitskreis die Einrede der unrichtigen Zusammensetzung eines Kollegialorgans erheben, und sind
    die Beschlüsse dann nichtig? `frauenanteilGewahrt`, `sachlicheGruende`, `information`: Tag der Information über die
    Zusammensetzung (Lesart: Die vier Wochen laufen ab dann).
    * @key 20002128/p42/abs8a/satz2
    * @key 20002128/p42/abs8a/satz3
    * @key 20002128/p42/abs8a/satz4 -/
def beschluesseNichtig (frauenanteilGewahrt sachlicheGruende : Wertung) (information einrede : Datum) : Wertung :=
  und frauenanteilGewahrt.nicht (und sachlicheGruende.nicht
    (if einrede.lt information then .offen else rechtzeitigMitOderOhneVerschiebung (information.plusTage 28) einrede))

/-- § 42 Abs 8a Satz 5: Ohne fristgerechte Einrede gilt das Kollegialorgan als richtig zusammengesetzt.
    * @key 20002128/p42/abs8a/satz5 -/
def giltAlsRichtigZusammengesetzt (einredeFristgerecht : Wertung) : Wertung :=
  if einredeFristgerecht == .nein then .ja else .offen

/-- § 42 Abs 8d Satz 3 und 4: Stellt der Arbeitskreis fest, dass nicht genug Frauen auf dem Wahlvorschlag zum Senat stehen,
    hat er die Einrede zu erheben; bei sachlichen Gründen hat sie zu unterbleiben. Sind genug Frauen vorhanden, sagt
    Abs 8d darüber nichts (`offen`).
    * @key 20002128/p42/abs8d/satz3
    * @key 20002128/p42/abs8d/satz4 -/
def einredeZuErheben (genugFrauen sachlicheGruende : Wertung) : Wertung :=
  if sachlicheGruende == .ja then .nein else if genugFrauen == .nein && sachlicheGruende == .nein then .ja else .offen

/-- § 42 Abs 8d Satz 5: Gibt die Schiedskommission der Einrede recht, ist der Wahlvorschlag zur Verbesserung
    zurückzuverweisen.
    * @key 20002128/p42/abs8d/satz5 -/
def wahlvorschlagZurueck (schiedskommissionGibtRecht : Wertung) : Wertung :=
  if schiedskommissionGibtRecht == .ja then .ja else .offen

/-- § 42 Abs 9: Solange die Schiedskommission über die Beschwerde des Arbeitskreises nicht entschieden hat, darf die
    Entscheidung des Universitätsorgans nicht vollzogen werden.
    * @key 20002128/p42/abs9 -/
def vollzugVerboten (beschwerdeAnhaengig : Bool) : Wertung := if beschwerdeAnhaengig then .ja else .offen

/-- Worüber die Schiedskommission zu befinden hat. -/
inductive Sache where
  /-- Beschwerde des Arbeitskreises wegen Diskriminierung in einer Personalentscheidung (Abs 1 Z 2). -/
  | diskriminierung
  /-- Beschwerde gegen den Vorschlag der Findungskommission oder des Senats zur Rektorsbestellung. -/
  | rektorsvorschlag
  /-- Einrede der unrichtigen Zusammensetzung (Abs 1 Z 3). -/
  | zusammensetzung
  /-- Einrede der Mangelhaftigkeit eines Wahlvorschlags (Abs 1 Z 4). -/
  | wahlvorschlag
  deriving DecidableEq, Repr

/-- § 43 Abs 1 Z 3 und 4, Abs 5: Entscheidet die Schiedskommission noch in ihrer Frist? Drei Monate, bei
    Rektorsvorschlag und Wahlvorschlag 14 Tage, bei Zusammensetzung vier Wochen, ab `eingang` (Lesart: Fristbeginn mit
    Einlangen).
    * @key 20002128/p43/abs1/z3
    * @key 20002128/p43/abs1/z4
    * @key 20002128/p43/abs5/satz1
    * @key 20002128/p43/abs5/satz2 -/
def entscheidungRechtzeitig43 (s : Sache) (eingang tag : Datum) : Wertung :=
  if tag.lt eingang then .offen
  else
    let ende := match s with
      | .diskriminierung => eingang.plusMonate 3
      | .rektorsvorschlag => eingang.plusTage 14
      | .zusammensetzung => eingang.plusTage 28
      | .wahlvorschlag => eingang.plusTage 14
    rechtzeitigMitOderOhneVerschiebung ende tag

/-- § 43 Abs 2: Darf die Schiedskommission das prüfen? Angelegenheiten mit Rechtszug und Leistungsbeurteilungen sind
    ausgenommen.
    * @key 20002128/p43/abs2 -/
def pruefungAusgeschlossen (rechtszug leistungsbeurteilung : Bool) : Wertung :=
  if rechtszug || leistungsbeurteilung then .ja else .offen

/-- § 43 Abs 6: Nach festgestellter Diskriminierung ist neu zu entscheiden bzw. der Vorschlag zurückzustellen.
    * @key 20002128/p43/abs6/satz1
    * @key 20002128/p43/abs6/satz2
    * @key 20002128/p43/abs6/satz3 -/
def neuEntscheiden (diskriminierungBejaht : Wertung) : Wertung := if diskriminierungBejaht == .ja then .ja else .offen

/-- § 43 Abs 7: Wer darf gegen den abschließenden Bescheid Beschwerde an das Bundesverwaltungsgericht führen? Der
    Arbeitskreis und das betroffene Universitätsorgan; andere (etwa die diskriminierte Person) nennt Abs 7 nicht.
    * @key 20002128/p43/abs7 -/
def beschwerdeBvwg43 (arbeitskreis betroffenesOrgan : Bool) : Wertung :=
  if arbeitskreis || betroffenesOrgan then .ja else .offen

/-- § 43 Abs 8: Ein Arbeitsvertrag, den die Rektorin oder der Rektor während eines anhängigen Verfahrens vor der
    Schiedskommission oder trotz eines negativen Bescheids abschließt, ist unwirksam.
    * @key 20002128/p43/abs8 -/
def vertragUnwirksam43 (verfahrenAnhaengig negativerBescheid : Bool) : Wertung :=
  if verfahrenAnhaengig || negativerBescheid then .ja else .offen

/-- § 43 Abs 9 Satz 3: Zwei der sechs Mitglieder müssen rechtskundig sein.
    * @key 20002128/p43/abs9/satz3 -/
def genugRechtskundige (rechtskundig : Nat) : Bool := decide (2 ≤ rechtskundig)

/-- § 43 Abs 9 Satz 5: Wer in einer Geschäftsbeziehung mit Rektorat, Universitätsrat oder Senat steht, darf der
    Schiedskommission nicht angehören.
    * @key 20002128/p43/abs9/satz5 -/
def angehoerenZulaessig (geschaeftsbeziehung : Bool) : Wertung := if geschaeftsbeziehung then .nein else .offen

/-- § 43 Abs 11: einfache Mehrheit, bei Stimmengleichheit die Stimme der Vorsitzenden. `anwesend`: anwesende Mitglieder
    von sechs (§ 43 Abs 9). Fehlen Mitglieder, ist offen, ob beschlossen werden kann (VwGH 2009/10/0159 zur Fassung ohne
    Ersatzmitglieder verlangte alle); unmögliche Zahlen ergeben `offen`.
    * @key 20002128/p43/abs11/satz1
    * @key 20002128/p43/abs11/satz2 -/
def angenommen (anwesend ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if anwesend != 6 || anwesend < ja + nein then .offen
  else ofBool (decide (nein < ja) || (ja == nein && vorsitzJa))

/-- Wer sich auf das Bundes-Gleichbehandlungsgesetz an der Universität stützen will. -/
inductive Personenkreis where
  | angehoerige
  | bewerberArbeitsverhaeltnis
  | bewerberStudium
  /-- Andere, etwa Besucher. -/
  | andere
  deriving DecidableEq, Repr

/-- Teil des B-GlBG. -/
inductive TeilBGlBG where
  /-- Der dritte oder vierte Abschnitt des ersten Hauptstücks des zweiten Teils oder die §§ 12 und 12a. -/
  | ausgenommen
  /-- Jeder andere Teil, etwa die Schadenersatzregeln der §§ 17 bis 19b. -/
  | uebriger
  deriving DecidableEq, Repr

/-- § 44: Gilt dieser Teil des B-GlBG für die Person? Die Universität gilt als Dienststelle und Zentralstelle und haftet
    für Schadenersatz nach §§ 17 bis 19b B-GlBG. Die Fristen und Ansprüche des B-GlBG selbst rechnet diese Funktion
    nicht.
    * @key 20002128/p44/t1/satz1 -/
def bGlbgAnwendbar (p : Personenkreis) (t : TeilBGlBG) : Wertung :=
  match p, t with
  | .andere, _ => .offen
  | _, .uebriger => .ja
  | _, .ausgenommen => .nein

/-- § 42 Abs 3 bis 5: Einsicht des Arbeitskreises in Personalakten nur mit Einwilligung der Betroffenen; sonstige
    Unterlagen, soweit zur Aufgabe erforderlich.
    * @key 20002128/p42/abs4/satz1
    * @key 20002128/p42/abs4/satz3 -/
def einsichtArbeitskreis (personalakt einwilligung erforderlich : Bool) : Wertung :=
  if personalakt then (if einwilligung then .offen else .nein)
  else if erforderlich then .ja else .offen

/-- **Entsendung:** höchstens vier Perioden in Folge, nicht zugleich im Senat. -/
theorem uni_arbeitskreis_entsendung :
    entsendbar 3 false = true ∧ entsendbar 4 false = false ∧ entsendbar 0 true = false := by decide

/-- **Verlängerung der Funktionsperiode** bis zur Konstituierung, längstens 1. März. -/
theorem uni_arbeitskreis_periode :
    alterArbeitskreisTaetig 2027 none ⟨2027, 9, 30⟩ = .ja ∧
    alterArbeitskreisTaetig 2027 (some ⟨2027, 11, 5⟩) ⟨2027, 11, 4⟩ = .ja ∧
    alterArbeitskreisTaetig 2027 (some ⟨2027, 11, 5⟩) ⟨2027, 11, 5⟩ = .nein ∧
    alterArbeitskreisTaetig 2027 (some ⟨2028, 5, 1⟩) ⟨2028, 3, 1⟩ = .offen ∧
    alterArbeitskreisTaetig 2027 (some ⟨2028, 5, 1⟩) ⟨2028, 2, 29⟩ = .ja ∧
    alterArbeitskreisTaetig 2027 none ⟨2028, 3, 1⟩ = .ja ∧
    alterArbeitskreisTaetig 2027 none ⟨2028, 3, 2⟩ = .offen := by decide

/-- **Stellungnahme** zur Ausschreibung binnen zwei Wochen. -/
theorem uni_arbeitskreis_stellungnahme :
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-- **Vor dem 1. Oktober 2021** rechnen die Funktionen zu § 42 nicht. -/
theorem uni_arbeitskreis_vor_2021 :
    stellungnahmeRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 4⟩ = .offen ∧ stellungnahmeRechtzeitig ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    vertragUnwirksam42 .bewerbung none ⟨2021, 9, 30⟩ = .offen ∧ vertragUnwirksam42 .bewerbung none ⟨2021, 10, 1⟩ = .ja ∧
    alterArbeitskreisTaetig 2021 none ⟨2021, 9, 30⟩ = .offen := by decide +kernel

/-- **Vertrag zu früh:** ohne Verständigung oder vor Ablauf von drei Wochen unwirksam; im Berufungsverfahren und ohne
    Bewerbung sagt § 42 Abs 7 nichts Sicheres. -/
theorem uni_vertrag_vor_frist :
    vertragUnwirksam42 .bewerbung none ⟨2027, 3, 1⟩ = .ja ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 1⟩) ⟨2027, 3, 22⟩ = .ja ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 1⟩) ⟨2027, 3, 23⟩ = .offen ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .ja ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = .ja ∧
    vertragUnwirksam42 .berufungsverfahren none ⟨2027, 3, 1⟩ = .offen ∧
    vertragUnwirksam42 .ohneBewerbung none ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- **Anrufung** binnen drei Wochen ab Verständigung; spätere Kenntnis offen. -/
theorem uni_arbeitskreis_anrufung :
    arbeitskreisDarfAnrufen .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧
    arbeitskreisDarfAnrufen .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein ∧
    arbeitskreisDarfAnrufen .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 23⟩ = .offen ∧
    arbeitskreisDarfAnrufen .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ = .nein ∧
    arbeitskreisDarfAnrufen .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ = .offen ∧
    arbeitskreisDarfAnrufen .ja true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    arbeitskreisDarfAnrufen .nein false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    arbeitskreisDarfAnrufen .offen false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    arbeitskreisDarfAnrufen .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen := by decide +kernel

/-- **Universitätsrat, Rektorsvorschlag, Wahlvorschlag:** vier Wochen, eine Woche, eine Woche. -/
theorem uni_arbeitskreis_weitere_fristen :
    einredeUniversitaetsratZulaessig .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
    einredeUniversitaetsratZulaessig .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    einredeUniversitaetsratZulaessig .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    einredeUniversitaetsratZulaessig .ja .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    einredeUniversitaetsratZulaessig .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    einredeUniversitaetsratZulaessig .ja .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    einredeUniversitaetsratZulaessig .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = .offen ∧
    rektorsbeschwerdeRechtzeitig .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧
    rektorsbeschwerdeRechtzeitig .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    rektorsbeschwerdeRechtzeitig .offen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧
    rektorsbeschwerdeRechtzeitig .ja ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = .offen ∧
    wahlvorschlagPruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧
    wahlvorschlagPruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    wahlvorschlagPruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = .offen ∧
    wahlvorschlagPruefungRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    wahlvorschlagPruefungRechtzeitig ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    rektorsbeschwerdeRechtzeitig .ja ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    rektorsbeschwerdeRechtzeitig .ja ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    einredeUniversitaetsratZulaessig .ja .ja ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    einredeUniversitaetsratZulaessig .ja .ja ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .nein := by decide +kernel

/-- **Unrichtige Zusammensetzung:** nichtig nur bei fristgerechter Einrede ohne sachliche Gründe. -/
theorem uni_kollegialorgan_zusammensetzung :
    beschluesseNichtig .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    beschluesseNichtig .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
    beschluesseNichtig .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    beschluesseNichtig .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    beschluesseNichtig .nein .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    beschluesseNichtig .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = .offen ∧
    giltAlsRichtigZusammengesetzt .nein = .ja ∧ giltAlsRichtigZusammengesetzt .ja = .offen ∧
    einredeZuErheben .nein .nein = .ja ∧ einredeZuErheben .nein .ja = .nein ∧ einredeZuErheben .ja .nein = .offen ∧ einredeZuErheben .nein .offen = .offen ∧
    wahlvorschlagZurueck .ja = .ja ∧ wahlvorschlagZurueck .nein = .offen ∧ wahlvorschlagZurueck .offen = .offen := by decide +kernel

/-- **Schiedskommission:** Fristen je Sache. -/
theorem uni_schiedskommission_fristen :
    entscheidungRechtzeitig43 .diskriminierung ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    entscheidungRechtzeitig43 .diskriminierung ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    entscheidungRechtzeitig43 .rektorsvorschlag ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    entscheidungRechtzeitig43 .zusammensetzung ⟨2027, 3, 1⟩ ⟨2027, 3, 26⟩ = .ja ∧
    entscheidungRechtzeitig43 .wahlvorschlag ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    entscheidungRechtzeitig43 .wahlvorschlag ⟨2027, 3, 1⟩ ⟨2027, 2, 15⟩ = .offen := by decide +kernel

/-- **Zuständigkeit, Folgen und Mehrheit.** -/
theorem uni_schiedskommission_folgen :
    pruefungAusgeschlossen true false = .ja ∧ pruefungAusgeschlossen false true = .ja ∧ pruefungAusgeschlossen false false = .offen ∧
    neuEntscheiden .ja = .ja ∧ neuEntscheiden .nein = .offen ∧ neuEntscheiden .offen = .offen ∧
    beschwerdeBvwg43 true false = .ja ∧ beschwerdeBvwg43 false true = .ja ∧ beschwerdeBvwg43 false false = .offen ∧
    vertragUnwirksam43 true false = .ja ∧ vertragUnwirksam43 false true = .ja ∧ vertragUnwirksam43 false false = .offen ∧
    vollzugVerboten true = .ja ∧ vollzugVerboten false = .offen ∧
    genugRechtskundige 2 = true ∧ genugRechtskundige 1 = false ∧ angehoerenZulaessig true = .nein ∧ angehoerenZulaessig false = .offen ∧
    angenommen 6 4 2 false = .ja ∧ angenommen 6 3 3 true = .ja ∧ angenommen 6 3 3 false = .nein ∧ angenommen 6 2 4 true = .nein ∧
    angenommen 5 4 1 false = .offen ∧ angenommen 2 1 1 true = .offen ∧ angenommen 6 4 3 true = .offen ∧ angenommen 6 1 0 false = .ja := by decide

/-- **B-GlBG** auch für Studienbewerber, ohne die ausgenommenen Teile. -/
theorem uni_bglbg_anwendbar :
    bGlbgAnwendbar .angehoerige .uebriger = .ja ∧ bGlbgAnwendbar .bewerberArbeitsverhaeltnis .uebriger = .ja ∧
    bGlbgAnwendbar .bewerberStudium .uebriger = .ja ∧ bGlbgAnwendbar .bewerberStudium .ausgenommen = .nein ∧
    bGlbgAnwendbar .andere .uebriger = .offen := by decide

/-- **Personalakten** nur mit Einwilligung. -/
theorem uni_arbeitskreis_einsicht :
    einsichtArbeitskreis true false true = .nein ∧ einsichtArbeitskreis true true true = .offen ∧
    einsichtArbeitskreis false false true = .ja ∧ einsichtArbeitskreis false false false = .offen := by decide

/-- **Grenztage** der alten Funktionsperiode und der Drei-Wochen-Frist über ein Wochenende. -/
theorem uni_arbeitskreis_grenztage :
    alterArbeitskreisTaetig 2027 (some ⟨2027, 9, 15⟩) ⟨2027, 9, 30⟩ = .ja ∧
    alterArbeitskreisTaetig 2027 (some ⟨2027, 10, 1⟩) ⟨2027, 10, 1⟩ = .nein ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 1⟩) ⟨2027, 3, 10⟩ = .ja ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 5⟩) ⟨2027, 3, 26⟩ = .ja ∧
    vertragUnwirksam42 .bewerbung (some ⟨2027, 3, 6⟩) ⟨2027, 3, 28⟩ = .offen := by decide +kernel

/-- **Schiedskommission:** der letzte Tag jeder Frist. -/
theorem uni_schiedskommission_letzter_tag :
    entscheidungRechtzeitig43 .rektorsvorschlag ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    entscheidungRechtzeitig43 .zusammensetzung ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ = .ja ∧
    entscheidungRechtzeitig43 .zusammensetzung ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ = .nein ∧
    entscheidungRechtzeitig43 .wahlvorschlag ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.UG.Gleichbehandlungsorgane
