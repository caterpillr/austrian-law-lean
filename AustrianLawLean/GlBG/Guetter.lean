import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gleichbehandlung beim Zugang zu Gütern und Dienstleistungen, einschließlich Wohnraum: Geltungsbereich, Gebot, Ausnahmen (§§ 30 bis 34 GlBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Gleichbehandlungsgesetz (GlBG, Gesetzesnummer 20003395), III. Teil, 1. Abschnitt:
§ 30 (`NOR40168772`, in Kraft seit 1. 1. 2016), § 31 (`NOR40151383`, seit 1. 8. 2013), § 32 (`NOR40126093`, seit 1. 3. 2011), § 33 (`NOR40126094`, seit 1. 3. 2011),
§ 34 (`NOR40126095`, seit 1. 3. 2011). Eine künftige Fassung ist nicht kundgemacht (Abfrage mit `--datum 2027-06-01` ergibt dieselben Dokumentnummern). Die Rechtsfolgen,
die Belästigung und das Inserieren von Wohnraum (§§ 35 bis 38) stehen in `GlBG.GueterRechtsfolgen`; der 2. Abschnitt (§§ 40a bis 40c, Grundsätze für die Länder) ist nicht modelliert.

Zitate:
* **§ 30 Abs 1 GlBG:** „Für das Merkmal des Geschlechts gelten die Bestimmungen dieses Abschnittes für Rechtsverhältnisse einschließlich deren Anbahnung und Begründung und für die Inanspruchnahme oder Geltendmachung von Leistungen außerhalb eines Rechtsverhältnisses beim Zugang zu und bei der Versorgung mit Gütern und Dienstleistungen, die der Öffentlichkeit zur Verfügung stehen, einschließlich Wohnraum, sofern dies in die unmittelbare Regelungskompetenz des Bundes fällt.“
* **§ 30 Abs 2 GlBG:** „Für das Merkmal der ethnischen Zugehörigkeit gelten die Bestimmungen dieses Abschnittes für Rechtsverhältnisse einschließlich deren Anbahnung und Begründung und für die Inanspruchnahme oder Geltendmachung von Leistungen außerhalb eines Rechtsverhältnisses beim Zugang zu und bei der Versorgung mit Gütern und Dienstleistungen, die der Öffentlichkeit zur Verfügung stehen, einschließlich Wohnraum, sowie für Rechtsverhältnisse einschließlich deren Anbahnung und Begründung und für die Inanspruchnahme oder Geltendmachung von Leistungen außerhalb eines Rechtsverhältnisses 1. beim Sozialschutz, einschließlich der sozialen Sicherheit und der Gesundheitsdienste, 2. bei sozialen Vergünstigungen, 3. bei der Bildung, sofern dies in die unmittelbare Regelungskompetenz des Bundes fällt.“
* **§ 30 Abs 3 und 4 GlBG:** „(3) Die Bestimmungen dieses Abschnittes gelten nicht für Rechtsverhältnisse einschließlich deren Anbahnung und Begründung oder für die Inanspruchnahme oder Geltendmachung von Leistungen im Sinne des Abs. 1, die 1. in den Bereich des Privat- und Familienlebens fallen, 2. den Inhalt von Medien und Werbung betreffen. (4) Soweit für Versicherungsverträge das Versicherungsvertragsgesetz, BGBl. Nr. 2/1959, und das Versicherungsaufsichtsgesetz 2016, BGBl. I Nr. 34/2015, besondere Regelungen enthalten, sind diese anzuwenden.“
* **§ 31 Abs 1 GlBG:** „Auf Grund des Geschlechts, insbesondere unter Bezugnahme auf den Familienstand oder den Umstand, ob jemand Kinder hat, oder der ethnischen Zugehörigkeit darf niemand unmittelbar oder mittelbar beim Zugang zu und bei der Versorgung mit Gütern und Dienstleistungen, die der Öffentlichkeit zur Verfügung stehen, einschließlich Wohnraum, diskriminiert werden. Diskriminierungen von Frauen auf Grund von Schwangerschaft oder Mutterschaft sind unmittelbare Diskriminierungen auf Grund des Geschlechts.“
* **§ 31 Abs 3 und 4 GlBG:** „(3) Auf Grund der ethnischen Zugehörigkeit darf darüber hinaus niemand unmittelbar oder mittelbar diskriminiert werden 1. beim Sozialschutz, einschließlich der sozialen Sicherheit und der Gesundheitsdienste, 2. bei sozialen Vergünstigungen, 3. bei der Bildung. (4) Abs. 1 und 3 berühren nicht die Vorschriften und die Bedingungen für die Einreise von Staatsangehörigen dritter Staaten oder staatenloser Personen oder deren Aufenthalt sowie eine Behandlung, die sich aus der Rechtsstellung von Staatsangehörigen dritter Staaten oder staatenloser Personen ergibt.“
* **§ 32 GlBG:** „(1) Eine unmittelbare Diskriminierung liegt vor, wenn eine Person auf Grund eines in § 31 genannten Grundes in einer vergleichbaren Situation eine weniger günstige Behandlung erfährt, als eine andere Person erfährt, erfahren hat oder erfahren würde. (2) Eine mittelbare Diskriminierung liegt vor, wenn dem Anschein nach neutrale Vorschriften, Kriterien oder Verfahren Personen eines Geschlechts oder Personen, die einer ethnischen Gruppe angehören, in besonderer Weise benachteiligen können, es sei denn, die betreffenden Vorschriften, Kriterien oder Verfahren sind durch ein rechtmäßiges Ziel sachlich gerechtfertigt und die Mittel sind zur Erreichung dieses Zieles angemessen und erforderlich. (3) Eine Diskriminierung liegt auch bei Anweisung einer Person zur Diskriminierung vor. (4) Eine Diskriminierung liegt auch vor, wenn eine Person auf Grund ihres Naheverhältnisses zu einer Person wegen deren Geschlechts oder deren ethnischer Zugehörigkeit diskriminiert wird.“
* **§ 33 GlBG:** „Die Bereitstellung von Gütern oder Dienstleistungen, einschließlich Wohnraum, ausschließlich oder überwiegend für Personen eines Geschlechts ist keine Diskriminierung, wenn dies dem Grundsatz der Verhältnismäßigkeit entspricht, also durch ein rechtmäßiges Ziel gerechtfertigt ist und die Mittel zur Erreichung dieses Ziels angemessen und erforderlich sind.“
* **§ 34 GlBG:** „Die in Gesetzen, in Verordnungen oder auf andere Weise getroffenen Maßnahmen zur Förderung der Gleichstellung, mit denen Benachteiligungen auf Grund eines in § 31 genannten Grundes verhindert oder ausgeglichen werden, gelten nicht als Diskriminierung im Sinne dieses Gesetzes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "GlBG §n"` für die §§ 30, 31, 32, 33 (Justiz: 0, 1, 0, 0 Treffer; VfGH und VwGH zu §§ 31, 36, 38: je 0 Treffer; Landesverwaltungsgerichte zu § 31: 3 Treffer, zu § 36: 3 Treffer). Zum III. Teil gibt es im RIS **keinen Rechtssatz eines Höchstgerichts**; die gelesenen Entscheidungen stammen von Instanzgerichten und binden nicht. Gelesen sind (Wortlaut nach dem RIS):

* **LG für ZRS Wien als Berufungsgericht, 36R45/22t** (30. 8. 2022, ECLI:AT:LG00003:2022:03600R00045.22T.0830.000; Rechtssatz RWZ0000227 zu § 31 Abs 1 und § 38 Abs 1; die Revision war jedenfalls unzulässig; **die beiden späteren Entscheidungen, die das RIS unter demselben Rechtssatz führt (36R238/23a, 5. 12. 2024, und 34R217/23y, 18. 3. 2025), entscheiden den GlBG-Anspruch gegenteilig**, siehe die Spannung zum Hauptwohnsitz unten): „Eine nur durch den Hauptwohnsitz der Kunden bestimmte unterschiedliche Preisgestaltung für öffentliche Verkehrsmittel widerspricht dem Gleichbehandlungsgebot.“ Aus der Entscheidung: Ein Semesterticket kostete für Studierende mit Hauptwohnsitz in Wien 75 Euro, für alle anderen 150 Euro; das Kriterium wurde als mittelbare Diskriminierung wegen der ethnischen Zugehörigkeit nach § 32 GlBG beurteilt (28 % der Studierenden österreichischer Universitäten waren ausländischer Herkunft, 84 % der Personen mit nur einem Nebenwohnsitz in Österreich sind keine österreichischen Staatsangehörigen). Zur Frage, worauf es ankommt: „Auf welchen Erwägungen die Tarifgestaltung der beklagten Partei beruht, ist für die Entscheidung im gegenständlichen Verfahren vollkommen irrelevant, da es hier nur darauf, ob sie zu einer mittelbaren Diskriminierung aufgrund ethnischer Zugehörigkeit führt, somit auf die Außenwirkung, ankommt.“ Das Gericht hält (im Entscheidungstext, nicht im Rechtssatz) die Ansprüche nach § 38 GlBG nicht für höchstpersönlich und deshalb für abtretbar, und es bestätigt das Urteil der ersten Instanz, das die geforderten 1 875 Euro samt der geltend gemachten Entschädigung zusprach. Der Entscheidungstext sagt außerdem zur ethnischen Zugehörigkeit: „Trotz dieser sprachlichen Veränderung ist der im GlBG verwendete Begriff „ethnische Zugehörigkeit“ iSd AntirassismusRL und der oa internationalen Übereinkommen weit auszulegen, sodass sämtliche Bereiche dessen, was unter „Rasse“ und/oder „ethnischer Herkunft“ verstanden wird, vom GlBG erfasst werden.“ (nach der Wiedergabe der Ersetzung von „Rasse und ethnische Herkunft“ im Gesetzgebungsverfahren). Zu § 31 Abs 4 gibt das Gericht Literatur wieder (Hopf/Mayr/Eichinger/Erler, GlBG², 2021, § 31 Rz 13): die Regelung stelle „keinen Rechtfertigungsgrund für ethnische Diskriminierungen in den im § 31 Abs 1 und 3 aufgezählten Bereichen“ dar, und „niemand“ dürfe „unter Hinweis auf eine andere Staatsbürgerschaft aus dem Grund der ethnischen Zugehörigkeit diskriminiert werden“. Den Rechtssatz RWZ0000235 zu Art 7 B-VG führt das RIS nicht unter dieser Entscheidung, sondern unter 34R217/23y und drei weiteren Entscheidungen von 2025 (siehe `GlBG.Verfassung`).
* **LVwG Vorarlberg LVwG-1-388/R4-2014** (14. 7. 2014, ECLI:AT:LVWGVO:2014:LVwG.1.388.R4.2014, Rechtssatz zu § 36, § 37 Abs 1, § 31 Abs 1): „Unter Bedachtnahme auf den inkriminierten Text des geschalteten Inserates „bevorzugt an Inländer“ ist neben einer Diskriminierung aufgrund der ethnischen Zugehörigkeit auch eine solche aufgrund des Geschlechts zu erblicken, da mit der Formulierung „Inländer“ nach dem allgemeinen Sprachverständnis nur männliche Personen angesprochen sind.“ Das Gericht bestätigt die Ermahnung nach § 37 Abs 1 und ändert die Tatumschreibung.
* **LVwG Wien VGW-001/010/12949/2015** (9. 3. 2016, ECLI:AT:LVWGWI:2016:VGW.001.010.12949.2015): Ein Inserat mit den Hinweisen „an österreichischen Staatsbürgern“ und „Studenten und österreichische Staatsbürger“. „Dass durch die im Inserat gewählten Formulierungen „an österreichischen Staatsbürgern“ sowie „nur österreichische Staatsbürger“ eine Diskriminierung auf Grund ethnischer Zugehörigkeit vorliegt, liegt auf der Hand und blieb dieser Tatvorwurf sowohl vom Beschuldigten als auch von der Gleichbehandlungsanwaltschaft Österreich unbestritten.“ Außerdem: „Diese Formulierungen sind nach dem allgemeinen Sprachgebrauch männlichen Geschlechts“; das Gericht ermahnte nach § 37 Abs 1 (erster Verstoß, keine Vormerkungen). Die erste Instanz hatte den Vorwurf der Geschlechterdiskriminierung abgelehnt; das Gericht gab insoweit der Beschwerde der Gleichbehandlungsanwaltschaft statt.
* **LG für ZRS Wien als Berufungsgericht, 34R217/23y** (18. 3. 2025, ECLI:AT:LG00003:2025:03400R00217.23Y.0318.000, Rechtssatz RWZ0000235 zu Art 7 B-VG, siehe `GlBG.Verfassung`) und **36R238/23a** (5. 12. 2024; Berufung der Verkehrsbetriebe berechtigt, Begehren auf 1 200 Euro Entschädigung, vier Mal 300 Euro, abgewiesen; nur der Spruch gelesen): Dieselbe Preisgestaltung (Hauptwohnsitz in Wien) wird nach Art 7 B-VG als gleichheitswidrig beurteilt (die Verkehrsbetriebe stehen im Eigentum der Stadt: „Fiskalgeltung der Grundrechte“), die Entschädigung nach den §§ 31 ff GlBG aber **verneint**: „Ein einzelnes geografisches Kriterium (hier: Einwohnerin Niederösterreichs) ist nicht geeignet, für sich allein eine ethnische Herkunft zu begründen.“ Und: „Wird nach dem Wohnort oder dem Geburtsort oder der Staatsangehörigkeit differenziert, was allein noch keine ethnische Herkunft begründen kann (siehe oben ErwG 7.1), stellt sich die Frage, ob damit nicht potenziell jede ethnische Gruppe, die die Kriterien nicht erfüllt, diskriminiert sein kann“; „eine Verletzung des Gleichbehandlungsgebotes aufgrund der ethnischen Zugehörigkeit kann daher durch die Ungleichbehandlung nicht erkannt werden; der auf §§ 31 ff GlBG gestützte Anspruch auf immateriellen Schadenersatz ist daher nicht berechtigt (ebenso: LGZ Wien vom 5.12.2024, 36 R 238/23a, veröffentlicht zu: RWZ0000227)“, mit dem Hinweis „(ggt: LGZ Wien 36 R 45/22t = RWZ0000227)“. Das Gericht beruft sich auf den EuGH (C-83/14 CHEZ, C-668/15 Jyske Finans: ethnische Herkunft beruhe auf einem „Bündel von Indizien“); nach 36R238/23a hat der EuGH das Vorabentscheidungsersuchen des Gerichts mit Beschluss vom 10. 9. 2024 (C-65/24) für offensichtlich unzulässig erklärt (der EuGH-Text ist nicht gelesen). Instanzgericht, nicht bindend.

## Spannungen

### Die Staatsangehörigkeit („nur Inländer“) wird als ethnische Zugehörigkeit gewertet, obwohl sie im Wortlaut nicht steht
**Art:** Ergänzung

**Wortlaut:** § 31 Abs 1 GlBG nennt „des Geschlechts“ und „der ethnischen Zugehörigkeit“ (`NOR40151383`); die Staatsangehörigkeit steht nicht dort. § 31 Abs 4 lässt „die Vorschriften und die Bedingungen für die Einreise von Staatsangehörigen dritter Staaten oder staatenloser Personen oder deren Aufenthalt“ unberührt.

**Rechtsprechung:** LVwG Wien VGW-001/010/12949/2015, 9. 3. 2016: „Dass durch die im Inserat gewählten Formulierungen „an österreichischen Staatsbürgern“ sowie „nur österreichische Staatsbürger“ eine Diskriminierung auf Grund ethnischer Zugehörigkeit vorliegt, liegt auf der Hand“; LVwG Vorarlberg LVwG-1-388/R4-2014, 14. 7. 2014: Das Inserat „bevorzugt an Inländer“ als „Diskriminierung aufgrund der ethnischen Zugehörigkeit“ (und des Geschlechts). Beides sind Entscheidungen von Landesverwaltungsgerichten über Verwaltungsstrafen, keine Entscheidung eines Höchstgerichts (VwGH und OGH: im RIS nicht gefunden); die Frage war in beiden Fällen nicht bestritten oder nicht Gegenstand der Beschwerde. Zurückhaltender ist das LG für ZRS Wien 34R217/23y (18. 3. 2025, zur Hauptwohnsitz-Preisgestaltung, nicht zu Inseraten): „Wird nach dem Wohnort oder dem Geburtsort oder der Staatsangehörigkeit differenziert, was allein noch keine ethnische Herkunft begründen kann (siehe oben ErwG 7.1) […]“. In 36R45/22t (2022) gibt dasselbe Gericht dagegen Literatur wieder, wonach „niemand unter Hinweis auf eine andere Staatsbürgerschaft aus dem Grund der ethnischen Zugehörigkeit diskriminiert werden“ darf. Auch das sind Instanzgerichte; sie widersprechen einander im Ansatz (siehe die folgende Spannung).

**Modell:** Die Anknüpfung `Anknuepfung.staatsangehoerigkeit` trägt eine Wertung, ob die Staatsangehörigkeit hier als ethnische Zugehörigkeit gilt; die Voreinstellung ist offen, das Ergebnis dann `Ergebnis.offen` (`inlaender_inserat_ausgaenge`). Wer der Linie der Landesverwaltungsgerichte folgt, setzt `ja`.

### Hauptwohnsitz als Anknüpfung an die ethnische Zugehörigkeit: eine Berufungskammer bejaht die mittelbare Diskriminierung, spätere Entscheidungen verneinen sie
**Art:** Gerichte

**Wortlaut:** § 32 Abs 2 GlBG: Eine mittelbare Diskriminierung liegt vor, wenn dem Anschein nach neutrale Vorschriften, Kriterien oder Verfahren „Personen, die einer ethnischen Gruppe angehören, in besonderer Weise benachteiligen können“, es sei denn, sie sind „durch ein rechtmäßiges Ziel sachlich gerechtfertigt“ und die Mittel „angemessen und erforderlich“ (`NOR40126093`). Ein Anhaltspunkt, wann ein Kriterium wie der Wohnsitz eine „ethnische Gruppe“ trifft, steht im Wortlaut nicht.

**Rechtsprechung:** LG für ZRS Wien 36R45/22t (30. 8. 2022): mittelbare Diskriminierung wegen der ethnischen Zugehörigkeit, Entschädigung zugesprochen („die Außenwirkung“ zählt, nicht die Erwägungen der Tarifgestaltung). Dagegen 34R217/23y (18. 3. 2025): „eine Verletzung des Gleichbehandlungsgebotes aufgrund der ethnischen Zugehörigkeit kann daher durch die Ungleichbehandlung nicht erkannt werden; der auf §§ 31 ff GlBG gestützte Anspruch auf immateriellen Schadenersatz ist daher nicht berechtigt“, mit dem Hinweis „(ggt: LGZ Wien 36 R 45/22t = RWZ0000227)“; ebenso 36R238/23a (5. 12. 2024, nach dem Spruch: Entschädigung abgewiesen). Dasselbe Verhalten verletzt nach 34R217/23y (und RWZ0000235) Art 7 B-VG. Ein Höchstgericht hat nicht entschieden (zu § 31: Justiz außer diesem Landesgericht, VfGH und VwGH je 0 Treffer); der RIS führt alle drei Entscheidungen unter dem einen Rechtssatz RWZ0000227.

**Modell:** Das Modell entscheidet nicht: `Guetter.Sachverhalt.neutral` und `Guetter.Sachverhalt.besondersBenachteiligt` sind Wertungen mit der Voreinstellung offen; die Ergebnisse `verboten .mittelbar` und `nichtErfasst .keineBesondereBenachteiligung` stehen in `guetter_alle_ausgaenge`. Der Rechtssatz RWZ0000227 allein ist kein Beleg für `verboten`.

## Befunde

* **Geschlecht gilt nur beim Zugang zu Gütern und Dienstleistungen, die ethnische Zugehörigkeit auch bei Sozialschutz, Vergünstigungen und Bildung (`bereiche_je_merkmal`):** Bei Bildung, Sozialschutz und sozialen Vergünstigungen schützt der III. Teil nur vor der Diskriminierung wegen der ethnischen Zugehörigkeit (§ 30 Abs 1 und 2, § 31 Abs 3); wegen des Geschlechts nicht. Das Ergebnis `nichtErfasst` heißt dort nicht „erlaubt“ (`geschlecht_nicht_bei_bildung`).
* **Jede Stufe muss bejaht sein, damit etwas verboten ist (`guetter_verboten_voraussetzungen`):** Geltungsbereich, Merkmal, Vergleichbarkeit, weniger günstige Behandlung, Kausalität (bei mittelbarer Diskriminierung: Neutralität und besondere Benachteiligung) und das Fehlen jeder Rechtfertigung. Eine offene Wertung ergibt `Ergebnis.offen`, nie „verboten“ und nie „erlaubt“ (`inlaender_inserat_ausgaenge`).
* **Die Ausnahme des § 33 gibt es nur für das Geschlecht (`ausnahme33_nur_geschlecht`):** Wohnraum oder Leistungen ausschließlich oder überwiegend für ein Geschlecht (etwa Frauenfitness) sind keine Diskriminierung, wenn Ziel, Angemessenheit und Erforderlichkeit stimmen; für die ethnische Zugehörigkeit gibt es diese Ausnahme nicht. Die Rechtfertigung der mittelbaren Diskriminierung (§ 32 Abs 2) gilt für beide Merkmale.
* **Fehlt die Zuständigkeit des Bundes, ist das nicht „erlaubt“ (`landesrecht_nicht_erlaubt`):** Der Geltungsbereich verlangt, dass es „in die unmittelbare Regelungskompetenz des Bundes fällt“; sonst gelten die Ausführungsgesetze der Länder (§§ 40a bis 40c), die nicht modelliert sind.

**Annahmen:** Alle Wertungen sind Eingaben des Aufrufers (Voreinstellung offen). Das Modell entscheidet nicht, was Güter und Dienstleistungen sind, „die der Öffentlichkeit zur Verfügung stehen“, was in den Bereich „des Privat- und Familienlebens“ fällt oder wann ein Merkmal „in besonderer Weise“ benachteiligt wird. Die Reichweite von § 31 Abs 4 (nach dem Wortlaut für Abs 1 und 3, also für beide Merkmale) wird wörtlich genommen. Der Bezug von § 30 Abs 2 Z 3 („sofern dies in die unmittelbare Regelungskompetenz des Bundes fällt“) auf den ganzen Absatz ist eine **Lesart** des Modells: Der Zusatz steht grammatisch nach Z 3; das Modell verlangt die Bundeskompetenz bei jedem Bereich. Ebenso **Lesart**: § 30 Abs 3 schließt Leistungen „im Sinne des Abs. 1“ aus (Privat- und Familienleben, Medien und Werbung); das Modell wendet die Stufen `privatleben` und `medien` auch bei Sozialschutz, Vergünstigungen und Bildung an (konservativ: die Voreinstellung offen macht das Ergebnis dort offen, nie „verboten“, bis der Aufrufer sie verneint). § 31 Abs 4 führt das Modell als Ausnahme mit der Wertung „betroffen“ (Wortlaut: „berühren nicht“); das LG für ZRS Wien liest ihn nach der Literatur nur als Klarstellung, nicht als „Rechtfertigungsgrund für ethnische Diskriminierungen“ (36R45/22t, Instanzgericht): Die Wertung `betroffen` bleibt eine Eingabe; ohne Eingabe ist die Ausnahme `Ausnahme.nichtGeprueft`, das heißt offen.

## Nicht modelliert

* Die Rechtsfolgen, die Belästigung, das Inserieren von Wohnraum und die Beweislast: `GlBG.GueterRechtsfolgen`. Das Verhältnis zur Verfassung: `GlBG.Verfassung`.
* Die Abgrenzung der Zuständigkeit von Bund und Ländern im Einzelnen, die Ausführungsgesetze der Länder, das Verhältnis zu den Sonderregeln für Versicherungsverträge (§ 30 Abs 4: eine Wertung, nicht der Inhalt) und das Verhältnis zu den Gleichbehandlungsregeln des Behindertengleichstellungsrechts (AP 187).
* Merkmale außerhalb von Geschlecht und ethnischer Zugehörigkeit (Religion, Alter, sexuelle Orientierung, Behinderung) beim Zugang zu Gütern: Der III. Teil nennt sie nicht (anders als der II. Teil für das Arbeitsleben: `GlBG.Tatbestaende`); das heißt nicht, dass sie erlaubt wären, andere Normen können sie erfassen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.Guetter

open Grundlagen.Wertung
open Tatbestaende (erstesProblem erstesProblem_none erstesProblem_some Form)

/-- Die Merkmale des III. Teils: Geschlecht (auch unter Bezugnahme auf Familienstand und Kinder, Schwangerschaft und Mutterschaft) und ethnische Zugehörigkeit (§ 30, § 31 Abs 1). -/
inductive Merkmal where
  | geschlecht
  | ethnischeZugehoerigkeit
  deriving DecidableEq, Repr

/-- Das Merkmal im Modul `GlBG.Tatbestaende` (dort steht die Liste für den I. und II. Teil). -/
def Merkmal.alsTatbestandsmerkmal : Merkmal → Tatbestaende.Merkmal
  | .geschlecht => .geschlecht
  | .ethnischeZugehoerigkeit => .ethnischeZugehoerigkeit

/-- Die Bereiche: Güter und Dienstleistungen, die der Öffentlichkeit zur Verfügung stehen, einschließlich Wohnraum (§ 30 Abs 1 und 2, § 31 Abs 1); Sozialschutz, soziale Vergünstigungen und
    Bildung (§ 30 Abs 2 Z 1 bis 3, § 31 Abs 3). -/
inductive Bereich where
  | gueterDienstleistungenWohnraum
  | sozialschutz
  | sozialeVerguenstigungen
  | bildung
  deriving DecidableEq, Repr

/-- Erfasst der Geltungsbereich das Merkmal in diesem Bereich? Das Geschlecht nur bei Gütern, Dienstleistungen und Wohnraum (§ 30 Abs 1), die ethnische Zugehörigkeit in allen vier Bereichen (§ 30 Abs 2). -/
def Bereich.erfasst (b : Bereich) (m : Merkmal) : Bool :=
  match m, b with
  | .geschlecht, .gueterDienstleistungenWohnraum => true
  | .geschlecht, _ => false
  | .ethnischeZugehoerigkeit, _ => true

/-- Woran die Behandlung anknüpft: unmittelbar an ein Merkmal des § 31, an die Staatsangehörigkeit (nicht genannt; ob sie als ethnische Zugehörigkeit gilt, ist eine Wertung, siehe Spannungen) oder an die
    Sprachform (etwa „Inländer“: ob nur ein Geschlecht angesprochen wird, ist eine Wertung, siehe LVwG Vorarlberg und LVwG Wien im Kopf). -/
inductive Anknuepfung where
  | direkt (m : Merkmal)
  | staatsangehoerigkeit (alsEthnischeZugehoerigkeit : Wertung)
  | sprachform (sprichtNurEinGeschlechtAn : Wertung)
  deriving DecidableEq, Repr

/-- Das Merkmal, an das die Anknüpfung gegebenenfalls anknüpft. -/
def Anknuepfung.dasMerkmal : Anknuepfung → Merkmal
  | .direkt m => m
  | .staatsangehoerigkeit _ => .ethnischeZugehoerigkeit
  | .sprachform _ => .geschlecht

/-- Ob die Anknüpfung ein Merkmal des § 31 ist: bei `direkt` ja, sonst die Wertung. -/
def Anknuepfung.vorliegt : Anknuepfung → Wertung
  | .direkt _ => .ja
  | .staatsangehoerigkeit w => w
  | .sprachform w => w

/-- Eine Ausnahme oder Rechtfertigung. -/
inductive Ausnahme where
  /-- Nicht geprüft: Ob eine Ausnahme in Betracht kommt, ist **offen** (die Voreinstellung des Sachverhalts; sie entscheidet nichts). -/
  | nichtGeprueft
  /-- Geprüft: Es gibt keine Ausnahme (ausdrückliche Entscheidung des Aufrufers). -/
  | keine
  /-- § 33: Bereitstellung ausschließlich oder überwiegend für ein Geschlecht; verhältnismäßig, wenn das Ziel rechtmäßig ist und die Mittel angemessen und erforderlich sind (nur Güter, Dienstleistungen, Wohnraum). -/
  | geschlechtergebunden (rechtmaessigesZiel mittelAngemessenErforderlich : Wertung)
  /-- § 34: Maßnahme zur Förderung der Gleichstellung, die Benachteiligungen verhindert oder ausgleicht. -/
  | positiveMassnahme (verhindertOderGleichtAus : Wertung)
  /-- § 31 Abs 4: Betroffen sind Vorschriften und Bedingungen für Einreise und Aufenthalt von Drittstaatsangehörigen und Staatenlosen oder eine Behandlung aus ihrer Rechtsstellung. -/
  | einreiseOderRechtsstellung (betroffen : Wertung)
  deriving DecidableEq, Repr

/-- Welche Ausnahme gegriffen hat. -/
inductive Grundlage where
  | geschlechtergebunden
  | positiveMassnahme
  | einreiseOderRechtsstellung
  /-- Bei der mittelbaren Diskriminierung: rechtmäßiges Ziel, Mittel angemessen und erforderlich (§ 32 Abs 2). -/
  | mittelbareRechtfertigung
  deriving DecidableEq, Repr

/-- Die Wertung, ob die Ausnahme für Merkmal und Bereich greift. Nicht geprüft ist offen; eine Ausnahme, die zum Merkmal oder zum Bereich nicht gehört, greift nie (`nein`): § 33 gilt nur für das Geschlecht
    und nur bei Gütern, Dienstleistungen und Wohnraum. -/
def Ausnahme.greift (m : Merkmal) (b : Bereich) : Ausnahme → Wertung
  | .nichtGeprueft => .offen
  | .keine => .nein
  | .geschlechtergebunden z mi =>
    if m = .geschlecht && b = .gueterDienstleistungenWohnraum then Wertung.und z mi else .nein
  | .positiveMassnahme w => w
  | .einreiseOderRechtsstellung w => w

/-- Die Grundlage der Ausnahme (`none` bei `Ausnahme.keine` und `Ausnahme.nichtGeprueft`). -/
def Ausnahme.grundlage : Ausnahme → Option Grundlage
  | .nichtGeprueft => none
  | .keine => none
  | .geschlechtergebunden .. => some .geschlechtergebunden
  | .positiveMassnahme _ => some .positiveMassnahme
  | .einreiseOderRechtsstellung _ => some .einreiseOderRechtsstellung

/-- Die Stufen der Prüfung. -/
inductive Stufe where
  | rechtsverhaeltnis
  | oeffentlichkeit
  | privatleben
  | medien
  | kompetenz
  | versicherung
  | anknuepfung
  | vergleichbarkeit
  | behandlung
  | kausalitaet
  | neutralitaet
  | benachteiligung
  | rechtfertigung
  deriving DecidableEq, Repr

/-- Warum der Tatbestand nicht erfüllt ist. Das ist weder „zulässig“ noch „erlaubt“: Andere Normen (Landesrecht, Vertragsrecht, Verfassung) bleiben unberührt. -/
inductive KeinFall where
  /-- Das Merkmal ist in diesem Bereich nicht geschützt (etwa Geschlecht bei Bildung). -/
  | bereichNichtErfasst
  /-- Weder Rechtsverhältnis noch Inanspruchnahme einer Leistung. -/
  | keinRechtsverhaeltnisOderLeistung
  /-- Das Gut oder die Dienstleistung steht der Öffentlichkeit nicht zur Verfügung. -/
  | nichtOeffentlich
  /-- Privat- und Familienleben (§ 30 Abs 3 Z 1). -/
  | privatOderFamilienleben
  /-- Inhalt von Medien und Werbung (§ 30 Abs 3 Z 2). -/
  | medienOderWerbung
  /-- Keine unmittelbare Regelungskompetenz des Bundes: Es gilt das Landesrecht (§§ 40a bis 40c), das nicht geprüft ist. -/
  | landesrecht
  /-- Besondere Regelungen für Versicherungsverträge gehen vor (§ 30 Abs 4). -/
  | vorrangSpezialregel
  /-- Die Behandlung knüpft nicht an ein Merkmal des § 31 an. -/
  | keinMerkmal
  /-- Die Situationen sind nicht vergleichbar. -/
  | nichtVergleichbar
  /-- Keine weniger günstige Behandlung. -/
  | nichtWenigerGuenstig
  /-- Die Behandlung erfolgt nicht auf Grund des Merkmals. -/
  | nichtWegenMerkmal
  /-- Nicht „dem Anschein nach neutral“: Dann ist § 32 Abs 2 nicht der Maßstab (unmittelbare Diskriminierung prüfen). -/
  | nichtNeutral
  /-- Keine Benachteiligung „in besonderer Weise“. -/
  | keineBesondereBenachteiligung
  deriving DecidableEq, Repr

/-- Ergebnis. `nichtErfasst` und `offen` heißen nie „zulässig“. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (eine Stufe ist verneint). -/
  | nichtErfasst (grund : KeinFall)
  /-- Die Diskriminierung liegt vor, keine Rechtfertigung greift. -/
  | verboten (form : Form)
  /-- Keine Diskriminierung wegen einer Ausnahme oder Rechtfertigung. -/
  | ausnahmeGreift (grundlage : Grundlage)
  /-- Nicht entschieden: Eine Wertung der Stufe ist offen. -/
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. Alle Wertungen haben die Voreinstellung `offen`. Bei `Form.mittelbar` zählen `neutral`, `besondersBenachteiligt`, `rechtmaessigesZiel` und `mittelAngemessenErforderlich`; bei den
    anderen Formen `vergleichbar`, `wenigerGuenstig` und `aufGrundDesMerkmals`. Bei `Form.naheverhaeltnis` (§ 32 Abs 4) ist das Merkmal das der nahestehenden Person, bei `Form.anweisung` (§ 32 Abs 3)
    beschreiben die Felder die angewiesene Behandlung. -/
structure Sachverhalt where
  /-- Woran die Behandlung anknüpft. -/
  anknuepfung : Anknuepfung
  /-- Der Bereich. -/
  bereich : Bereich
  /-- Die Form der Diskriminierung. -/
  form : Form
  /-- Rechtsverhältnis einschließlich Anbahnung und Begründung oder Inanspruchnahme einer Leistung außerhalb eines Rechtsverhältnisses (§ 30 Abs 1 und 2) (Wertung). -/
  rechtsverhaeltnis : Wertung := .offen
  /-- Das Gut oder die Dienstleistung steht der Öffentlichkeit zur Verfügung (§ 30 Abs 1 und 2; nur beim Bereich Güter, Dienstleistungen, Wohnraum) (Wertung). -/
  oeffentlichVerfuegbar : Wertung := .offen
  /-- Die Sache fällt in den Bereich des Privat- und Familienlebens (§ 30 Abs 3 Z 1) (Wertung). -/
  privatOderFamilienleben : Wertung := .offen
  /-- Die Sache betrifft den Inhalt von Medien und Werbung (§ 30 Abs 3 Z 2) (Wertung). -/
  medienOderWerbung : Wertung := .offen
  /-- Es fällt in die unmittelbare Regelungskompetenz des Bundes (§ 30 Abs 1 und 2) (Wertung). -/
  bundeskompetenz : Wertung := .offen
  /-- Für Versicherungsverträge enthalten das Versicherungsvertragsgesetz oder das Versicherungsaufsichtsgesetz besondere Regelungen (§ 30 Abs 4) (Wertung). -/
  besondereVersicherungsregel : Wertung := .offen
  /-- Vergleichbare Situation (§ 32 Abs 1); die Vergleichsperson darf hypothetisch sein („erfahren würde“) (Wertung). -/
  vergleichbar : Wertung := .offen
  /-- Weniger günstige Behandlung (Wertung). -/
  wenigerGuenstig : Wertung := .offen
  /-- Die weniger günstige Behandlung erfolgt „auf Grund“ des Merkmals (Wertung). -/
  aufGrundDesMerkmals : Wertung := .offen
  /-- Mittelbar: Vorschrift, Kriterium oder Verfahren „dem Anschein nach neutral“ (Wertung). -/
  neutral : Wertung := .offen
  /-- Mittelbar: kann Personen mit dem Merkmal „in besonderer Weise“ benachteiligen (Wertung). -/
  besondersBenachteiligt : Wertung := .offen
  /-- Mittelbar: durch ein rechtmäßiges Ziel sachlich gerechtfertigt (Wertung). -/
  rechtmaessigesZiel : Wertung := .offen
  /-- Mittelbar: die Mittel sind zur Erreichung des Ziels angemessen und erforderlich (Wertung). -/
  mittelAngemessenErforderlich : Wertung := .offen
  /-- Die geltend gemachte Ausnahme (Voreinstellung: nicht geprüft, das heißt offen). -/
  ausnahme : Ausnahme := .nichtGeprueft
  deriving DecidableEq, Repr

/-- Die Stufen in der Reihenfolge der Prüfung, mit dem Grund, der bei `nein` gilt: zuerst der Geltungsbereich (§ 30; die Ausschlüsse des Abs 3 und der Vorrang des Abs 4 sind als verneinte Wertung
    zu lesen), dann die Anknüpfung, dann die Tatbestandsstufen des § 32. -/
def stufen (s : Sachverhalt) : List (Stufe × KeinFall × Wertung) :=
  [(.rechtsverhaeltnis, .keinRechtsverhaeltnisOderLeistung, s.rechtsverhaeltnis),
   (.oeffentlichkeit, .nichtOeffentlich, if s.bereich = .gueterDienstleistungenWohnraum then s.oeffentlichVerfuegbar else .ja),
   (.privatleben, .privatOderFamilienleben, Wertung.nicht s.privatOderFamilienleben),
   (.medien, .medienOderWerbung, Wertung.nicht s.medienOderWerbung),
   (.kompetenz, .landesrecht, s.bundeskompetenz),
   (.versicherung, .vorrangSpezialregel, Wertung.nicht s.besondereVersicherungsregel),
   (.anknuepfung, .keinMerkmal, s.anknuepfung.vorliegt)] ++
  (match s.form with
   | .mittelbar =>
     [(.neutralitaet, .nichtNeutral, s.neutral), (.benachteiligung, .keineBesondereBenachteiligung, s.besondersBenachteiligt)]
   | _ =>
     [(.vergleichbarkeit, .nichtVergleichbar, s.vergleichbar), (.behandlung, .nichtWenigerGuenstig, s.wenigerGuenstig),
      (.kausalitaet, .nichtWegenMerkmal, s.aufGrundDesMerkmals)])

/-- Die Rechtfertigung (§ 32 Abs 2 bei der mittelbaren Diskriminierung, die Ausnahmen der §§ 33 und 34, § 31 Abs 4): Sie greift, wenn die Wertung der mittelbaren Rechtfertigung oder der geltend gemachten
    Ausnahme `ja` ist; sie ist `nein`, wenn beide `nein` sind, sonst offen. -/
def rechtfertigung (s : Sachverhalt) : Wertung :=
  let mittelbar : Wertung :=
    if s.form = .mittelbar then Wertung.und s.rechtmaessigesZiel s.mittelAngemessenErforderlich else .nein
  Wertung.oder mittelbar (s.ausnahme.greift s.anknuepfung.dasMerkmal s.bereich)

/-- Die Prüfung nach §§ 30 bis 34: Bereich, Geltungsbereich, Anknüpfung, Tatbestand (§ 32), Rechtfertigung. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.bereich.erfasst s.anknuepfung.dasMerkmal = false then .nichtErfasst .bereichNichtErfasst
  else
    match erstesProblem Ergebnis.nichtErfasst Ergebnis.offen (stufen s) with
    | some e => e
    | none =>
      match rechtfertigung s with
      | .nein => .verboten s.form
      | .offen => .offen .rechtfertigung
      | .ja =>
        match s.ausnahme.greift s.anknuepfung.dasMerkmal s.bereich, s.ausnahme.grundlage with
        | .ja, some g => .ausnahmeGreift g
        | _, _ => .ausnahmeGreift .mittelbareRechtfertigung

/-- Ergebnis als Wertung: „Diskriminierung liegt vor und ist nicht gerechtfertigt“ ist `ja`, jede verneinte Stufe oder greifende Ausnahme `nein`, ein offenes Ergebnis `offen`. -/
def Ergebnis.alsWertung : Ergebnis → Wertung
  | .verboten _ => .ja
  | .offen _ => .offen
  | .nichtErfasst _ => .nein
  | .ausnahmeGreift _ => .nein

/-- Ein Sachverhalt, in dem alle Stufen des Geltungsbereichs und des Tatbestands bejaht sind und keine Rechtfertigung geprüft ist (Ausgangspunkt der Beispiele): öffentlich verfügbar, Bundeskompetenz,
    keine Ausschlüsse, unmittelbare Diskriminierung. Die Rechtfertigung bleibt offen. -/
def grundfall (a : Anknuepfung) (b : Bereich) : Sachverhalt :=
  { anknuepfung := a, bereich := b, form := .unmittelbar, rechtsverhaeltnis := .ja, oeffentlichVerfuegbar := .ja, privatOderFamilienleben := .nein,
    medienOderWerbung := .nein, bundeskompetenz := .ja, besondereVersicherungsregel := .nein, vergleichbar := .ja, wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja }

/-! ## Sätze -/

/-- **Die Bereiche je Merkmal:** Das Geschlecht ist nur beim Zugang zu Gütern und Dienstleistungen geschützt, die ethnische Zugehörigkeit in allen vier Bereichen. -/
theorem bereiche_je_merkmal :
    Bereich.erfasst .gueterDienstleistungenWohnraum .geschlecht = true ∧ Bereich.erfasst .sozialschutz .geschlecht = false ∧
    Bereich.erfasst .sozialeVerguenstigungen .geschlecht = false ∧ Bereich.erfasst .bildung .geschlecht = false ∧
    Bereich.erfasst .gueterDienstleistungenWohnraum .ethnischeZugehoerigkeit = true ∧ Bereich.erfasst .sozialschutz .ethnischeZugehoerigkeit = true ∧
    Bereich.erfasst .sozialeVerguenstigungen .ethnischeZugehoerigkeit = true ∧ Bereich.erfasst .bildung .ethnischeZugehoerigkeit = true := by
  decide

/-- **Verboten nur mit allen Stufen und ohne Rechtfertigung:** Ergibt die Prüfung `verboten`, ist das Merkmal im Bereich erfasst, jede Stufe bejaht, keine Rechtfertigung greift, und die Form ist die des Sachverhalts. -/
theorem guetter_verboten_voraussetzungen (s : Sachverhalt) (f : Form) (h : pruefe s = .verboten f) :
    s.bereich.erfasst s.anknuepfung.dasMerkmal = true ∧ (∀ x ∈ stufen s, x.2.2 = .ja) ∧ rechtfertigung s = .nein ∧ f = s.form := by
  unfold pruefe at h
  by_cases hb : s.bereich.erfasst s.anknuepfung.dasMerkmal = false
  · simp [hb] at h
  · have hb' : s.bereich.erfasst s.anknuepfung.dasMerkmal = true := by simpa using hb
    simp only [hb] at h
    refine ⟨hb', ?_⟩
    cases hp : erstesProblem Ergebnis.nichtErfasst Ergebnis.offen (stufen s) with
    | some e =>
      simp only [hp] at h
      rcases erstesProblem_some _ _ _ _ hp with ⟨k, hk⟩ | ⟨st, hs⟩ <;> subst h <;> simp_all
    | none =>
      simp only [hp] at h
      refine ⟨erstesProblem_none _ _ _ hp, ?_⟩
      cases hr : rechtfertigung s <;> simp only [hr] at h
      · cases hg : s.ausnahme.grundlage <;> cases hw : Ausnahme.greift s.anknuepfung.dasMerkmal s.bereich s.ausnahme <;> simp [hg, hw] at h
      · exact ⟨rfl, (Ergebnis.verboten.inj h).symm⟩
      · simp at h

/-- **Das Geschlecht ist bei Bildung nicht erfasst:** Wegen des Geschlechts schützt der III. Teil nicht bei Bildung, Sozialschutz und sozialen Vergünstigungen (`nichtErfasst`, das heißt nicht „erlaubt“); wegen der ethnischen
    Zugehörigkeit ist dort `verboten`, wenn keine Rechtfertigung greift. -/
theorem geschlecht_nicht_bei_bildung :
    pruefe { grundfall (.direkt .geschlecht) .bildung with ausnahme := .keine } = .nichtErfasst .bereichNichtErfasst ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .bildung with ausnahme := .keine } = .verboten .unmittelbar ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .keine } = .verboten .unmittelbar := by
  decide

/-- **Die Ausnahme des § 33 gibt es nur beim Geschlecht und nur bei Gütern, Dienstleistungen und Wohnraum:** Bei der ethnischen Zugehörigkeit bleibt es `verboten`, auch wenn Ziel, Angemessenheit
    und Erforderlichkeit „bejaht“ werden; beim Geschlecht greift sie, ist aber verneint `verboten` und offen `offen`. -/
theorem ausnahme33_nur_geschlecht :
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .ja } = .verboten .unmittelbar ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .ja } = .ausnahmeGreift .geschlechtergebunden ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .nein } = .verboten .unmittelbar ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .offen } = .offen .rechtfertigung ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .nein .offen } = .verboten .unmittelbar := by
  decide

/-- **Ohne Bundeskompetenz kein Ergebnis aus diesem Abschnitt, aber auch kein „erlaubt“:** Verneint der Aufrufer die unmittelbare Regelungskompetenz des Bundes, ist das Ergebnis `nichtErfasst .landesrecht`;
    bleibt sie offen, ist es `offen .kompetenz`. -/
theorem landesrecht_nicht_erlaubt :
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with bundeskompetenz := .nein, ausnahme := .keine } = .nichtErfasst .landesrecht ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with bundeskompetenz := .offen, ausnahme := .keine } = .offen .kompetenz := by
  decide

/-- **„Nur Inländer“:** Knüpft das Angebot an die Staatsangehörigkeit an, hängt das Ergebnis an der Wertung, ob sie hier als ethnische Zugehörigkeit gilt: `offen` (Voreinstellung), `verboten` (folgt man den
    Landesverwaltungsgerichten, ohne Rechtfertigung) oder `nichtErfasst` (verneint). Wird dagegen nur die männliche Sprachform („Inländer“) als Anknüpfung gewertet, geht es um das Geschlecht. -/
theorem inlaender_inserat_ausgaenge :
    pruefe { grundfall (.staatsangehoerigkeit .offen) .gueterDienstleistungenWohnraum with ausnahme := .keine } = .offen .anknuepfung ∧
    pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .keine } = .verboten .unmittelbar ∧
    pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .nichtGeprueft } = .offen .rechtfertigung ∧
    pruefe { grundfall (.staatsangehoerigkeit .nein) .gueterDienstleistungenWohnraum with ausnahme := .keine } = .nichtErfasst .keinMerkmal ∧
    pruefe { grundfall (.sprachform .ja) .gueterDienstleistungenWohnraum with ausnahme := .keine } = .verboten .unmittelbar ∧
    (Anknuepfung.sprachform .ja).dasMerkmal = .geschlecht ∧ (Anknuepfung.staatsangehoerigkeit .ja).dasMerkmal = .ethnischeZugehoerigkeit := by
  decide

/-- **Drittstaatsangehörige:** Betrifft die Behandlung Einreise, Aufenthalt oder die Rechtsstellung (§ 31 Abs 4), greift diese Grenze; ist sie offen, bleibt das Ergebnis offen. -/
theorem einreise_ausnahme :
    pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .einreiseOderRechtsstellung .ja } = .ausnahmeGreift .einreiseOderRechtsstellung ∧
    pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .einreiseOderRechtsstellung .nein } = .verboten .unmittelbar ∧
    pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .einreiseOderRechtsstellung .offen } = .offen .rechtfertigung := by
  decide

/-- **Alle Ausgänge der Prüfung:** `nichtErfasst` (mit je einem Grund aus Bereich, Geltungsbereich und Tatbestand), `verboten` (unmittelbar und mittelbar), `ausnahmeGreift` (positive Maßnahme, mittelbare
    Rechtfertigung) und `offen`. -/
theorem guetter_alle_ausgaenge :
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with rechtsverhaeltnis := .nein } = .nichtErfasst .keinRechtsverhaeltnisOderLeistung ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with oeffentlichVerfuegbar := .nein } = .nichtErfasst .nichtOeffentlich ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with privatOderFamilienleben := .ja } = .nichtErfasst .privatOderFamilienleben ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with medienOderWerbung := .ja } = .nichtErfasst .medienOderWerbung ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with besondereVersicherungsregel := .ja } = .nichtErfasst .vorrangSpezialregel ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with vergleichbar := .nein } = .nichtErfasst .nichtVergleichbar ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with wenigerGuenstig := .nein } = .nichtErfasst .nichtWenigerGuenstig ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with aufGrundDesMerkmals := .nein } = .nichtErfasst .nichtWegenMerkmal ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with form := .mittelbar, neutral := .nein } = .nichtErfasst .nichtNeutral ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with form := .mittelbar, neutral := .ja, besondersBenachteiligt := .nein } =
      .nichtErfasst .keineBesondereBenachteiligung ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with form := .mittelbar, neutral := .ja, besondersBenachteiligt := .ja, rechtmaessigesZiel := .ja, mittelAngemessenErforderlich := .nein, ausnahme := .keine } = .verboten .mittelbar ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with form := .mittelbar, neutral := .ja, besondersBenachteiligt := .ja, rechtmaessigesZiel := .ja, mittelAngemessenErforderlich := .ja } = .ausnahmeGreift .mittelbareRechtfertigung ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .positiveMassnahme .ja } = .ausnahmeGreift .positiveMassnahme ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with form := .naheverhaeltnis, ausnahme := .keine } = .verboten .naheverhaeltnis ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with form := .anweisung, ausnahme := .keine } = .verboten .anweisung ∧
    pruefe (grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum) = .offen .rechtfertigung := by
  decide

/-- **Eine offene Wertung ist kein Freibrief:** Bleibt eine Wertung der Geltungs- oder Tatbestandsstufen offen und ist keine verneint, ist das Ergebnis `offen`, nie `verboten` und nie `ausnahmeGreift`. -/
theorem guetter_offene_stufe_bleibt_offen :
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with oeffentlichVerfuegbar := .offen, ausnahme := .keine } = .offen .oeffentlichkeit ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with vergleichbar := .offen, ausnahme := .keine } = .offen .vergleichbarkeit := by
  decide

/-- **Ein verneinter Geltungsbereich setzt sich gegen offene Wertungen durch:** Ist eine Stufe `nein`, kommt es auf offene andere Stufen nicht an (das erste verneinte Merkmal entscheidet). -/
theorem nein_geht_vor_offen :
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with privatOderFamilienleben := .ja, wenigerGuenstig := .offen } =
      .nichtErfasst .privatOderFamilienleben := by
  decide

end AustrianLawLean.GlBG.Guetter
