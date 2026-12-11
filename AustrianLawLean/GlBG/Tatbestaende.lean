import AustrianLawLean.GlBG.Beendigung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Diskriminierungstatbestände im Arbeitsverhältnis (§§ 3, 5, 5a, 17, 19, 20 GlBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Gleichbehandlungsgesetz (GlBG, Privatwirtschaft, Gesetzesnummer 20003395):
§ 3 (`NOR40151372`, in Kraft seit 1. 8. 2013), § 5 (`NOR40126080`, seit 1. 3. 2011), § 5a (`NOR40255852`, seit 1. 11. 2023), § 17 (`NOR40100140`,
seit 1. 8. 2008), § 19 (`NOR40126086`, seit 1. 3. 2011), § 20 (`NOR40052900`, seit 1. 7. 2004). Eine künftige Fassung ist nicht kundgemacht (Abfrage mit
`--datum 2027-06-01` ergibt dieselbe Dokumentnummer). Nicht gemeint ist das Bundes-Gleichbehandlungsgesetz für den Bundesdienst.

Zitate:
* **§ 3 GlBG:** „Auf Grund des Geschlechtes, insbesondere unter Bezugnahme auf den Familienstand oder den Umstand, ob jemand Kinder hat, darf im Zusammenhang mit einem Arbeitsverhältnis niemand unmittelbar oder mittelbar diskriminiert werden, insbesondere nicht 1. bei der Begründung des Arbeitsverhältnisses, 2. bei der Festsetzung des Entgelts, 3. bei der Gewährung freiwilliger Sozialleistungen, die kein Entgelt darstellen, 4. bei Maßnahmen der Aus- und Weiterbildung und Umschulung, 5. beim beruflichen Aufstieg, insbesondere bei Beförderungen, 6. bei den sonstigen Arbeitsbedingungen, 7. bei der Beendigung des Arbeitsverhältnisses.“
* **§ 17 Abs 1 GlBG:** „Auf Grund der ethnischen Zugehörigkeit, der Religion oder Weltanschauung, des Alters oder der sexuellen Orientierung darf im Zusammenhang mit einem Arbeitsverhältnis niemand unmittelbar oder mittelbar diskriminiert werden, insbesondere nicht 1. bei der Begründung des Arbeitsverhältnisses, 2. bei der Festsetzung des Entgelts, 3. bei der Gewährung freiwilliger Sozialleistungen, die kein Entgelt darstellen, 4. bei Maßnahmen der Aus- und Weiterbildung und Umschulung, 5. beim beruflichen Aufstieg, insbesondere bei Beförderungen, 6. bei den sonstigen Arbeitsbedingungen, 7. bei der Beendigung des Arbeitsverhältnisses.“
* **§ 17 Abs 2 GlBG:** „Abs. 1 berührt nicht die Vorschriften und die Bedingungen für die Einreise von Staatsangehörigen dritter Staaten oder staatenloser Personen oder deren Aufenthalt sowie eine Behandlung, die sich aus der Rechtsstellung von Staatsangehörigen dritter Staaten oder staatenloser Personen ergibt.“
* **§ 5 Abs 1 und 2 GlBG:** „(1) Eine unmittelbare Diskriminierung liegt vor, wenn eine Person auf Grund ihres Geschlechtes in einer vergleichbaren Situation eine weniger günstige Behandlung erfährt, als eine andere Person erfährt, erfahren hat oder erfahren würde. (2) Eine mittelbare Diskriminierung liegt vor, wenn dem Anschein nach neutrale Vorschriften, Kriterien oder Verfahren Personen, die einem Geschlecht angehören, in besonderer Weise gegenüber Personen des anderen Geschlechtes benachteiligen können, es sei denn, die betreffenden Vorschriften, Kriterien oder Verfahren sind durch ein rechtmäßiges Ziel sachlich gerechtfertigt und die Mittel sind zur Erreichung dieses Zieles angemessen und erforderlich.“
* **§ 5 Abs 3 und 4 GlBG:** „(3) Eine Diskriminierung liegt auch bei Anweisung einer Person zur Diskriminierung vor. (4) Eine Diskriminierung liegt auch vor, wenn eine Person auf Grund ihres Naheverhältnisses zu einer Person wegen deren Geschlechts diskriminiert wird.“
* **§ 19 Abs 1 und 2 GlBG:** „(1) Eine unmittelbare Diskriminierung liegt vor, wenn eine Person auf Grund eines in § 17 genannten Grundes in einer vergleichbaren Situation eine weniger günstige Behandlung erfährt, als eine andere Person erfährt, erfahren hat oder erfahren würde. (2) Eine mittelbare Diskriminierung liegt vor, wenn dem Anschein nach neutrale Vorschriften, Kriterien oder Verfahren Personen, die einer ethnischen Gruppe angehören, oder Personen mit einer bestimmten Religion oder Weltanschauung, eines bestimmten Alters oder mit einer bestimmten sexuellen Orientierung gegenüber anderen Personen in besonderer Weise benachteiligen können, es sei denn, die betreffenden Vorschriften, Kriterien oder Verfahren sind durch ein rechtmäßiges Ziel sachlich gerechtfertigt und die Mittel sind zur Erreichung dieses Zieles angemessen und erforderlich.“
* **§ 19 Abs 3 und 4 GlBG:** „(3) Eine Diskriminierung liegt auch bei Anweisung einer Person zur Diskriminierung vor. (4) Eine Diskriminierung liegt auch vor, wenn eine Person auf Grund ihres Naheverhältnisses zu einer Person wegen deren ethnischer Zugehörigkeit, deren Religion oder Weltanschauung, deren Alters oder deren sexueller Orientierung diskriminiert wird.“
* **§ 20 Abs 1 GlBG:** „Bei Ungleichbehandlung wegen eines Merkmals, das im Zusammenhang mit einem der in § 17 genannten Diskriminierungsgründe steht, liegt keine Diskriminierung vor, wenn das betreffende Merkmal auf Grund der Art einer bestimmten beruflichen Tätigkeit oder der Rahmenbedingungen ihrer Ausübung eine wesentliche und entscheidende berufliche Voraussetzung darstellt und sofern es sich um einen rechtmäßigen Zweck und eine angemessene Anforderung handelt.“
* **§ 20 Abs 2 GlBG:** „Eine Diskriminierung auf Grund der Religion oder Weltanschauung liegt in Bezug auf berufliche Tätigkeiten innerhalb von Kirchen oder anderen öffentlichen oder privaten Organisationen, deren Ethos auf religiösen Grundsätzen oder Weltanschauungen beruht, nicht vor, wenn die Religion oder die Weltanschauung dieser Person nach der Art dieser Tätigkeiten oder der Umstände ihrer Ausübung eine wesentliche, rechtmäßige und gerechtfertigte berufliche Anforderung angesichts des Ethos der Organisation darstellt.“
* **§ 20 Abs 3 und 4 GlBG:** „(3) Eine Diskriminierung auf Grund des Alters liegt nicht vor, wenn die Ungleichbehandlung 1. objektiv und angemessen ist, 2. durch ein legitimes Ziel, insbesondere rechtmäßige Ziele aus den Bereichen Beschäftigungspolitik, Arbeitsmarkt und berufliche Bildung, gerechtfertigt ist und 3. die Mittel zur Erreichung dieses Zieles angemessen und erforderlich sind. (4) Ungleichbehandlungen nach Abs. 3 können insbesondere einschließen 1. die Festlegung besonderer Bedingungen für den Zugang zur Beschäftigung und zur beruflichen Bildung sowie besonderer Beschäftigungs- und Arbeitsbedingungen, einschließlich der Bedingungen für Entlassung und Entlohnung, um die berufliche Eingliederung von Jugendlichen, älteren Arbeitnehmer/inne/n und Personen mit Fürsorgepflichten zu fördern oder ihren Schutz sicherzustellen, 2. die Festlegung von Mindestanforderungen an das Alter, die Berufserfahrung oder des Dienstalters für den Zugang zur Beschäftigung oder für bestimmte mit der Beschäftigung verbundenen Vorteile, 3. die Festsetzung eines Höchstalters für die Einstellung auf Grund der spezifischen Ausbildungsanforderungen eines bestimmten Arbeitsplatzes oder auf Grund der Notwendigkeit einer angemessenen Beschäftigungszeit vor dem Eintritt in den Ruhestand.“
* **§ 20 Abs 5 GlBG:** „Eine Diskriminierung auf Grund des Alters liegt auch nicht vor bei den betrieblichen Systemen der sozialen Sicherheit durch Festsetzung von Altersgrenzen als Voraussetzung für die Mitgliedschaft oder den Bezug von Altersrente oder von Leistungen bei Invalidität einschließlich der Festsetzung unterschiedlicher Altersgrenzen im Rahmen dieser Systeme für bestimmte Beschäftigte oder Gruppen oder Kategorien von Beschäftigten und die Verwendung im Rahmen dieser Systeme von Alterskriterien für versicherungsmathematische Berechnungen, sofern dies nicht zu Diskriminierungen auf Grund des Geschlechtes führt.“
* **§ 5a GlBG:** „Wenn eine Person im Zusammenhang mit 1. Elternkarenz, Elternteilzeit sowie Änderung der Lage der Arbeitszeit nach dem Mutterschutzgesetz 1979, BGBl. Nr. 221/1979 oder dem Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989 sowie Vaterschaftsurlaub nach § 1a VKG; 2. Freistellung nach § 8 Abs. 3 des Angestelltengesetzes, BGBl. Nr. 292/1921 oder nach § 1154b Abs. 5 ABGB, JGS Nr. 946/1811 bei dringenden familiären Dienstverhinderungsgründen, wenn eine Erkrankung oder ein Unfall die unmittelbare Anwesenheit erfordern; 3. Pflegefreistellung im Sinne des § 16 Abs. 1 bis 4 des Urlaubsgesetzes, BGBl. Nr. 390/1976; 4. den sich aus §§ 14 Abs. 1 Z 2 bis 14d des Arbeitsvertragsrechts-Anpassungsgesetzes, BGBl. Nr. 459/1993, ergebenden Rechten diskriminiert wird, kommt der I. Teil dieses Bundesgesetzes zur Anwendung, auch wenn der Diskriminierungsgrund Geschlecht nicht vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "GlBG §3"`, `"GlBG §17"`, `"GlBG §19"` (Justiz, alle Treffer gelesen, 7, 14 und 5 Rechtssätze). Wörtlich aus dem Rechtssatz:

* **OGH RS0124661** (ECLI:AT:OGH0002:2009:RS0124661, 8ObA11/09i; 9ObA9/23y): „Die Begründung des Arbeitsverhältnisses im Sinne des § 3 Z 1 GlBG ist ein zeitlich gedehnter Prozess und erfasst nicht nur die abschließende Entscheidung über den Abschluss des Arbeitsvertrags selbst, sondern auch bereits davor das Bewerbungs- und Auswahlverfahren.“ Das Modell hat dafür den Bereich `Bereich.begruendung`; die Bewerbung ist kein eigener Bereich.
* **OGH RS0131195** (ECLI:AT:OGH0002:2016:RS0131195, 9ObA117/15v; zu § 17): „Die Aufzählung in den Z 1 bis 7 des § 17 GlBG ist demonstrativ (arg „insbesondere“), wobei den „sonstigen“ Arbeitsbedingungen der Z 6 wiederum der Charakter eines Auffangtatbestands zukommt.“ Dass dasselbe für § 3 (Geschlecht) gilt, dessen Wortlaut gleich lautet („insbesondere“), ist eine Übertragung des Modells (Analogie, durch den Wortlaut gestützt, aber kein Rechtssatz zu § 3 gelesen). Das Modell kennt daher neben den sieben Ziffern den Bereich `Bereich.ausserhalbDerZiffern`; die Rechtsfolgen der §§ 12 und 26 nennen nur Z 1 bis 7 (siehe `GlBG.Rechtsfolgen`).
* **OGH RS0131188** (ECLI:AT:OGH0002:2016:RS0131188, 9ObA117/15v): „Der in § 17 Abs 1 GlBG normierte Diskriminierungsschutz umfasst auch das Tragen religiöser Kleidungsstücke im Zusammenhang mit einem Arbeitsverhältnis.“
* **OGH RS0131190** (ECLI:AT:OGH0002:2016:RS0131190, 9ObA117/15v): „Die Benachteiligung wegen des Tragens religiöser Kleidungsstücke ist nicht als mittelbare, sondern als unmittelbare Diskriminierung (§ 19 Abs 1 GlBG) aufgrund der Religion anzusehen, weil religiöse Kleidungsstücke gerade keine neutralen Unterscheidungskriterien (§ 19 Abs 2 GlBG) darstellen.“ Das Modell nimmt das als Beispiel dafür, dass die Wertung „neutral“ (`Sachverhalt.neutral`) bei religiöser Kleidung `nein` ist (`religioese_kleidung_unmittelbar`).
* **OGH RS0131192** (ECLI:AT:OGH0002:2016:RS0131192, 9ObA117/15v): Der Gesichtsschleier (Niqab) hindere bei einer Notariatsangestellten an der Erbringung der geschuldeten Leistung, weil er die notwendige Kommunikation und Interaktion erschwere: „Die Nichtverschleierung des Gesichts ist damit aufgrund der Art der beruflichen Tätigkeit als Notariatsangestellte und der Rahmenbedingungen ihrer Ausübung eine wesentliche und entscheidende berufliche Voraussetzung.“ Das ist ein Fall des § 20 Abs 1, der Ausnahme `Ausnahme.berufsanforderung`; **Anwendung auf andere Tätigkeiten ist Analogie**, das Modell trifft sie nicht.
* **OGH RS0131196** (ECLI:AT:OGH0002:2016:RS0131196, 9ObA117/15v; zu § 20 Abs 1; zum islamischen Kopftuch und zur Abaya einer Notariatsangestellten): „Aus „unbestimmten Erwartungen von Klienten“ ist nichts zu gewinnen, zumal das Antidiskriminierungsrecht bezweckt, allfällige Vorurteile zu überwinden. Maßstab nach § 20 Abs 1 GlBG sind nicht diffuse Vorbehalte, sondern dass das Nichttragen des islamischen Kopftuchs und der Abaya eine wesentliche und entscheidende berufliche Voraussetzung einer Notariatsangestellten sein muss.“ Das Modell lässt die Ausnahme beim Kopftuch daher offen (`kopftuch_offen`); es entscheidet nicht, ob die Voraussetzung vorliegt.
* **OGH RS0128533** (ECLI:AT:OGH0002:2013:RS0128533, 9ObA154/12f): „Dass die ausgeschriebene Stelle bisher nicht besetzt wurde, ändert nichts am Vorliegen einer unmittelbaren Diskriminierung, wenn ein Bewerber allein wegen seines (zu hohen) Alters benachteiligt wurde.“
* **OGH RS0128532** (ECLI:AT:OGH0002:2013:RS0128532, 9ObA154/12f): „Die Definition der unmittelbaren Diskriminierung erfordert es, dass jeweils eine Vergleichsperson gefunden wird […]. Dass diese Vergleichsperson dann eine „hypothetische“ sein muss, wenn sich nur eine Person bewirbt („Einpersonenbewerbung“) oder nur eine Person das Anforderungsprofil der ausgeschriebenen Stelle erfüllt, ergibt sich schon aus dem Gesetz („erfahren würde“).“
* **OGH RS0127102** (ECLI:AT:OGH0002:2011:RS0127102, 6Ob246/10k; 1Ob195/14d): „Ein Ausschlusskriterium, wonach eine Bewerbung nicht zu berücksichtigen sei, wenn der Bewerber das 55. Lebensjahr vollendet habe, stellt eine Altersdiskriminierung dar.“ Dazu der Praxisfall `Praxisfaelle.GlBGAlter55`.
* **OGH RS0129463** (ECLI:AT:OGH0002:2014:RS0129463, 8ObA81/13i): „Werden Kriterien für eine weniger günstige Behandlung herangezogen, die nur von einem Geschlecht erfüllt werden können, wie etwa eine Schwangerschaft, stellt dies eine unmittelbare Diskriminierung aufgrund des Geschlechts dar.“
* **OGH RS0123959** und **RS0123176** (§ 17 Abs 1 Z 2): Bei der Ausnahme der „Ferilarbeiter“ (Schreibweise wie im RIS, gemeint Ferialarbeiter) vom Kollektivvertrag „kann dabei keine Unsachlichkeit erkannt werden“ (RS0123959, 9ObA66/07g, auch zu Art 7 B-VG und § 879 ABGB), und die unterschiedliche Überstundenentlohnung von Lehrlingen vor und nach dem 18. Lebensjahr sei sachlich begründet (RS0123176, 9ObA76/07b); das ist Einzelfallrechtsprechung zur Rechtfertigung und im Modell nur die Wertung `Ausnahme.alter`.

## Befunde

* **Eine Stufenprüfung mit Offen-Ausgang (`pruefe`):** Das Modell prüft die Tatbestandsmerkmale der Reihe nach (Zusammenhang mit einem Arbeitsverhältnis, Vergleichbarkeit, weniger günstige Behandlung, „auf Grund“ des Merkmals; bei der mittelbaren Diskriminierung Neutralität und besondere Benachteiligung). Ein verneintes Merkmal ergibt `Ergebnis.nichtErfasst` (das heißt nicht „zulässig“, andere Normen bleiben), ein offenes ergibt `Ergebnis.offen` mit der Stufe.
* **Verboten nur mit allen Merkmalen und ohne Ausnahme (`verboten_voraussetzungen`):** Ein `Ergebnis.verboten` gibt es nur, wenn jede Tatbestandsstufe bejaht ist und keine Ausnahme greift.
* **Eine Ausnahme gehört in ihren Teil (`ausnahme_greift_nur_im_passenden_teil`):** „Unverzichtbares Geschlecht“ gibt es nur im I. Teil, die Ausnahmen des § 20 nur im II. Teil; die Ausnahme des § 20 Abs 2 gilt nur bei der Religion oder Weltanschauung, die des Abs 3 und 5 nur beim Alter.
* **Religiöse Kleidung ist unmittelbar (`religioese_kleidung_unmittelbar`):** Als mittelbare Diskriminierung geprüft, wäre das Ergebnis `nichtErfasst`; als unmittelbare ist es `verboten`, wenn keine Ausnahme greift (RS0131190). Ob § 20 Abs 1 greift, bleibt offen (`kopftuch_offen`).
* **Sieben Ziffern, demonstrativ (`ziffern_vollstaendig`, `ausserhalb_der_ziffern`):** Jede Ziffer 1 bis 7 hat einen Bereich; daneben gibt es das Verbot außerhalb der Ziffern, für das §§ 12 und 26 keine Rechtsfolge nennen.

**Annahmen:** Das Modell prüft nicht, ob Merkmal und Bereich gesetzlich zugeordnet sind (die Zuordnung ist Eingabe), und nicht, ob die Wertungen zutreffend sind; es hält nur fest, was aus einer Antwort folgt. Die Beweislast steht in `GlBG.Rechtsfolgen` (§ 12 Abs 12, § 26 Abs 12).

## Nicht modelliert

* Die Diskriminierung in der sonstigen Arbeitswelt (§ 4 und § 18 GlBG: Berufsberatung, Mitgliedschaft in Organisationen, Gründung eines Unternehmens), der Begriff „Arbeitsverhältnis“ (die Wertung `Sachverhalt.zusammenhang` nimmt ihn als Eingabe), Mehrfachdiskriminierung (§ 12 Abs 13), positive Maßnahmen (§ 8, § 22), das Unionsrecht und die Beweiswürdigung im Einzelnen.
* Der Verweis der Ausnahme des § 20 Abs 4 (Beispiele für Altersgrenzen): Das Modell prüft nur die drei Voraussetzungen des Abs 3, die Beispiele des Abs 4 sind Beispiele für Ungleichbehandlungen „nach Abs. 3“ und ersetzen die Prüfung nicht.
* Welche Gründe genau der Gesetzgeber mit „ethnischer Zugehörigkeit“, „Religion oder Weltanschauung“ meint (die Merkmale sind eine geschlossene Liste, aber ihre Abgrenzung ist offen), und das Verhältnis zu Staatsangehörigkeit (§ 17 Abs 2 klammert Regelungen über Drittstaatsangehörige aus; die Frage, wann die Anknüpfung an die Staatsangehörigkeit mittelbar ethnisch diskriminiert, ist nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.Tatbestaende

open Grundlagen.Wertung

/-- Die geschlossene Liste der Merkmale: § 3 (Geschlecht, auch unter Bezugnahme auf Familienstand und Kinder), § 5a (Rechte aus Karenz, Pflegefreistellung u. a.,
    der I. Teil gilt dort auch ohne den Grund Geschlecht) und § 17 Abs 1 (ethnische Zugehörigkeit, Religion oder Weltanschauung, Alter, sexuelle Orientierung). -/
inductive Merkmal where
  | geschlecht
  | familienrechte
  | ethnischeZugehoerigkeit
  | religionOderWeltanschauung
  | alter
  | sexuelleOrientierung
  deriving DecidableEq, Repr

/-- Zu welchem Teil das Merkmal gehört: I. Teil (§§ 1 bis 15, Geschlecht und § 5a) oder II. Teil (§§ 16 bis 29). Die Teile heißen im Modul `GlBG.Beendigung` Hauptstück. -/
def Merkmal.teil : Merkmal → Beendigung.Hauptstueck
  | .geschlecht | .familienrechte => .geschlecht
  | .ethnischeZugehoerigkeit | .religionOderWeltanschauung | .alter | .sexuelleOrientierung => .andereGruende

/-- Der Verbotsgrund des Moduls `GlBG.Beendigung`, soweit es einen gibt (für die Rechte nach § 5a gibt es dort keinen: `none` heißt „nicht vorgesehen“). -/
def Merkmal.alsGrund : Merkmal → Option Beendigung.Grund
  | .geschlecht => some .geschlecht
  | .familienrechte => none
  | .ethnischeZugehoerigkeit => some .ethnischeZugehoerigkeit
  | .religionOderWeltanschauung => some .religionOderWeltanschauung
  | .alter => some .alter
  | .sexuelleOrientierung => some .sexuelleOrientierung

/-- Die Bereiche des § 3 Z 1 bis 7 und des § 17 Abs 1 Z 1 bis 7 (beide Listen lauten gleich) und die Generalklausel außerhalb der Ziffern („insbesondere“,
    demonstrativ: RS0131195). Die Bewerbung gehört zur Begründung (RS0124661). -/
inductive Bereich where
  /-- Z 1: Begründung des Arbeitsverhältnisses (auch das Bewerbungs- und Auswahlverfahren). -/
  | begruendung
  /-- Z 2: Festsetzung des Entgelts. -/
  | entgelt
  /-- Z 3: Gewährung freiwilliger Sozialleistungen, die kein Entgelt darstellen. -/
  | sozialleistung
  /-- Z 4: Maßnahmen der Aus- und Weiterbildung und Umschulung. -/
  | weiterbildung
  /-- Z 5: beruflicher Aufstieg, insbesondere Beförderungen. -/
  | aufstieg
  /-- Z 6: sonstige Arbeitsbedingungen (Auffangtatbestand: RS0131195). -/
  | arbeitsbedingungen
  /-- Z 7: Beendigung des Arbeitsverhältnisses. -/
  | beendigung
  /-- Eine Diskriminierung im Zusammenhang mit einem Arbeitsverhältnis, die in keiner der sieben Ziffern liegt (die Generalklausel verbietet sie, die Rechtsfolgen der §§ 12 und 26 nennen sie nicht). -/
  | ausserhalbDerZiffern
  deriving DecidableEq, Repr

/-- Die Ziffer des § 3 bzw. § 17 Abs 1 (`none` außerhalb der Ziffern). -/
def Bereich.ziffer : Bereich → Option Nat
  | .begruendung => some 1
  | .entgelt => some 2
  | .sozialleistung => some 3
  | .weiterbildung => some 4
  | .aufstieg => some 5
  | .arbeitsbedingungen => some 6
  | .beendigung => some 7
  | .ausserhalbDerZiffern => none

/-- Die Art der Diskriminierung: unmittelbar (§ 5 Abs 1, § 19 Abs 1), mittelbar (§ 5 Abs 2, § 19 Abs 2), Anweisung (§ 5 Abs 3, § 19 Abs 3), Naheverhältnis
    (§ 5 Abs 4, § 19 Abs 4). -/
inductive Form where
  | unmittelbar
  | mittelbar
  /-- Anweisung zur Diskriminierung: Die Felder des Sachverhalts beschreiben die **angewiesene** Behandlung. -/
  | anweisung
  /-- Diskriminierung wegen des Naheverhältnisses zu einer Person mit dem Merkmal: `Sachverhalt.merkmal` ist das Merkmal der **nahestehenden** Person. -/
  | naheverhaeltnis
  deriving DecidableEq, Repr

/-- Eine Ausnahme oder Rechtfertigung mit ihren Wertungen. -/
inductive Ausnahme where
  /-- Nicht geprüft: Ob eine Ausnahme in Betracht kommt, ist **offen** (die Voreinstellung des Sachverhalts; sie entscheidet nichts). -/
  | nichtGeprueft
  /-- Geprüft: Es gibt keine Ausnahme oder Rechtfertigung (ausdrückliche Entscheidung des Aufrufers). -/
  | keine
  /-- I. Teil: Das andere Geschlecht ist „unverzichtbare Voraussetzung für die auszuübende Tätigkeit“ (Wortlaut des § 12 Abs 12 Satz 2, auch § 9 Abs 1; § 3 selbst enthält keine
      Ausnahme: Lesart der Beweisregel als Ausnahme). -/
  | unverzichtbaresGeschlecht (unverzichtbar : Wertung)
  /-- § 20 Abs 1: wesentliche und entscheidende berufliche Voraussetzung, rechtmäßiger Zweck, angemessene Anforderung. -/
  | berufsanforderung (wesentlich zweck angemessen : Wertung)
  /-- § 20 Abs 2: Religion oder Weltanschauung als wesentliche, rechtmäßige und gerechtfertigte berufliche Anforderung angesichts des Ethos einer Organisation. -/
  | ethos (anforderung : Wertung)
  /-- § 20 Abs 3: Alter; die Ungleichbehandlung ist objektiv und angemessen, durch ein legitimes Ziel gerechtfertigt, die Mittel sind angemessen und erforderlich. -/
  | alter (objektivAngemessen legitimesZiel mittelErforderlich : Wertung)
  /-- § 20 Abs 5: Altersgrenzen in betrieblichen Systemen der sozialen Sicherheit, sofern dies nicht zu einer Diskriminierung auf Grund des Geschlechtes führt. -/
  | sozialeSicherheit (altersgrenzeImSystem ohneGeschlechtsdiskriminierung : Wertung)
  /-- § 17 Abs 2: Einreise- und Aufenthaltsvorschriften sowie die Rechtsstellung von Drittstaatsangehörigen. -/
  | drittstaat (betrifftEinreiseOderRechtsstellung : Wertung)
  deriving DecidableEq, Repr

/-- Welche Ausnahme gegriffen hat (Rückgabe von `Ergebnis.ausnahmeGreift`). -/
inductive Grundlage where
  | unverzichtbaresGeschlecht
  | berufsanforderung
  | ethos
  | alter
  | sozialeSicherheit
  | drittstaat
  /-- Bei der mittelbaren Diskriminierung: rechtmäßiges Ziel, Mittel angemessen und erforderlich (§ 5 Abs 2, § 19 Abs 2). -/
  | mittelbareRechtfertigung
  deriving DecidableEq, Repr

/-- Die Wertung, ob die Ausnahme für das Merkmal `m` greift. Nicht geprüft ist offen; eine Ausnahme, die zum Merkmal oder zum Teil nicht gehört, greift nie (`nein`). -/
def Ausnahme.greift (m : Merkmal) : Ausnahme → Wertung
  | .nichtGeprueft => .offen
  | .keine => .nein
  | .unverzichtbaresGeschlecht w => if m = .geschlecht then w else .nein
  | .berufsanforderung a b c => if m.teil = .andereGruende then Wertung.und (Wertung.und a b) c else .nein
  | .ethos w => if m = .religionOderWeltanschauung then w else .nein
  | .alter a b c => if m = .alter then Wertung.und (Wertung.und a b) c else .nein
  | .sozialeSicherheit a b => if m = .alter then Wertung.und a b else .nein
  | .drittstaat w => if m.teil = .andereGruende then w else .nein

/-- Die Grundlage der Ausnahme (`none` bei `Ausnahme.keine` und `Ausnahme.nichtGeprueft`). -/
def Ausnahme.grundlage : Ausnahme → Option Grundlage
  | .nichtGeprueft => none
  | .keine => none
  | .unverzichtbaresGeschlecht _ => some .unverzichtbaresGeschlecht
  | .berufsanforderung .. => some .berufsanforderung
  | .ethos _ => some .ethos
  | .alter .. => some .alter
  | .sozialeSicherheit .. => some .sozialeSicherheit
  | .drittstaat _ => some .drittstaat

/-- Die Stufen der Prüfung. -/
inductive Stufe where
  | zusammenhang
  | vergleichbarkeit
  | behandlung
  | kausalitaet
  | neutralitaet
  | benachteiligung
  | rechtfertigung
  deriving DecidableEq, Repr

/-- Warum der Tatbestand nicht erfüllt ist. Das ist weder „zulässig“ noch „erlaubt“: Andere Normen (Vertragsrecht, Verfassung) bleiben unberührt. -/
inductive KeinFall where
  /-- Kein Zusammenhang mit einem Arbeitsverhältnis. -/
  | keinZusammenhang
  /-- Die Situationen sind nicht vergleichbar. -/
  | nichtVergleichbar
  /-- Keine weniger günstige Behandlung. -/
  | nichtWenigerGuenstig
  /-- Die Behandlung knüpft nicht an das Merkmal an. -/
  | nichtWegenMerkmal
  /-- Die Vorschrift, das Kriterium oder das Verfahren ist nicht „dem Anschein nach neutral“; dann ist § 5 Abs 2 bzw. § 19 Abs 2 nicht der Maßstab (unmittelbare Diskriminierung prüfen). -/
  | nichtNeutral
  /-- Keine Benachteiligung „in besonderer Weise“. -/
  | keineBesondereBenachteiligung
  deriving DecidableEq, Repr

/-- Ergebnis. `nichtErfasst` und `offen` heißen nie „zulässig“. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (eine Stufe ist verneint). -/
  | nichtErfasst (grund : KeinFall)
  /-- Die Diskriminierung liegt vor, keine Ausnahme greift. -/
  | verboten (form : Form)
  /-- Keine Diskriminierung wegen einer Ausnahme oder Rechtfertigung. -/
  | ausnahmeGreift (grundlage : Grundlage)
  /-- Nicht entschieden: eine Wertung der Stufe ist offen. -/
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. Alle Wertungen haben die Voreinstellung `offen`. Bei `Form.mittelbar` zählen `neutral`, `besondersBenachteiligt`, `rechtmaessigesZiel` und
    `mittelAngemessenErforderlich`; bei den anderen Formen `vergleichbar`, `wenigerGuenstig` und `aufGrundDesMerkmals`. -/
structure Sachverhalt where
  /-- Das Merkmal (bei `Form.naheverhaeltnis` das der nahestehenden Person). -/
  merkmal : Merkmal
  /-- Der Bereich (Ziffer). -/
  bereich : Bereich
  /-- Die Form der Diskriminierung. -/
  form : Form
  /-- „Im Zusammenhang mit einem Arbeitsverhältnis“ (§ 3, § 17 Abs 1) (Wertung). -/
  zusammenhang : Wertung := .offen
  /-- Vergleichbare Situation (§ 5 Abs 1, § 19 Abs 1); die Vergleichsperson darf hypothetisch sein (RS0128532) (Wertung). -/
  vergleichbar : Wertung := .offen
  /-- Weniger günstige Behandlung als eine andere Person erfährt, erfahren hat oder erfahren würde (Wertung). -/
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

/-- Die Tatbestandsstufen in der Reihenfolge der Prüfung, mit dem Grund, der bei `nein` gilt. -/
def stufen (s : Sachverhalt) : List (Stufe × KeinFall × Wertung) :=
  match s.form with
  | .mittelbar =>
    [(.zusammenhang, .keinZusammenhang, s.zusammenhang), (.neutralitaet, .nichtNeutral, s.neutral),
     (.benachteiligung, .keineBesondereBenachteiligung, s.besondersBenachteiligt)]
  | _ =>
    [(.zusammenhang, .keinZusammenhang, s.zusammenhang), (.vergleichbarkeit, .nichtVergleichbar, s.vergleichbar),
     (.behandlung, .nichtWenigerGuenstig, s.wenigerGuenstig), (.kausalitaet, .nichtWegenMerkmal, s.aufGrundDesMerkmals)]

/-- Das erste verneinte, sonst das erste offene Merkmal einer Liste von Stufen (jede mit dem Grund, der bei `nein` gilt); `none`, wenn alle bejaht sind. Die Ergebnisse bei `nein`
    (`n`) und bei `offen` (`o`) bestimmt der Aufrufer; das Modul `GlBG.Belaestigung` verwendet dieselbe Prüfung. -/
def erstesProblem {S K E : Type} (n : K → E) (o : S → E) (l : List (S × K × Wertung)) : Option E :=
  match l.find? (fun x => decide (x.2.2 = .nein)) with
  | some (_, k, _) => some (n k)
  | none =>
    match l.find? (fun x => decide (x.2.2 = .offen)) with
    | some (st, _, _) => some (o st)
    | none => none

/-- Die Rechtfertigung (§ 5 Abs 2 und § 19 Abs 2 bei der mittelbaren Diskriminierung, die Ausnahmen des § 20 und des § 12 Abs 12, § 17 Abs 2): Sie greift, wenn die Wertung der mittelbaren
    Rechtfertigung oder der geltend gemachten Ausnahme `ja` ist; sie ist `nein`, wenn beide `nein` sind, sonst offen. -/
def rechtfertigung (s : Sachverhalt) : Wertung :=
  let mittelbar : Wertung :=
    if s.form = .mittelbar then Wertung.und s.rechtmaessigesZiel s.mittelAngemessenErforderlich else .nein
  Wertung.oder mittelbar (s.ausnahme.greift s.merkmal)

/-- Die Prüfung nach § 3 und § 5, § 17 und § 19 mit den Ausnahmen des § 20. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  match erstesProblem Ergebnis.nichtErfasst Ergebnis.offen (stufen s) with
  | some e => e
  | none =>
    match rechtfertigung s with
    | .nein => .verboten s.form
    | .offen => .offen .rechtfertigung
    | .ja =>
      match s.ausnahme.greift s.merkmal, s.ausnahme.grundlage with
      | .ja, some g => .ausnahmeGreift g
      | _, _ => .ausnahmeGreift .mittelbareRechtfertigung

/-! ## Sätze -/

/-- Ausgewiesen: Jede Ziffer 1 bis 7 des § 3 und des § 17 Abs 1 hat einen Bereich. -/
theorem ziffern_vollstaendig (z : Nat) (h1 : 1 ≤ z) (h7 : z ≤ 7) : ∃ b : Bereich, b.ziffer = some z := by
  have : z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4 ∨ z = 5 ∨ z = 6 ∨ z = 7 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨.begruendung, rfl⟩
  · exact ⟨.entgelt, rfl⟩
  · exact ⟨.sozialleistung, rfl⟩
  · exact ⟨.weiterbildung, rfl⟩
  · exact ⟨.aufstieg, rfl⟩
  · exact ⟨.arbeitsbedingungen, rfl⟩
  · exact ⟨.beendigung, rfl⟩

/-- Außerhalb der Ziffern gibt es keine Ziffer; die Generalklausel erfasst den Bereich trotzdem (RS0131195), die Prüfung `pruefe` kennt ihn wie jeden anderen. -/
theorem ausserhalb_der_ziffern :
    Bereich.ausserhalbDerZiffern.ziffer = none ∧
    pruefe { merkmal := .alter, bereich := .ausserhalbDerZiffern, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .keine } = .verboten .unmittelbar := by
  decide

/-- Das Merkmal und sein Grund im Modul `GlBG.Beendigung` liegen im selben Teil. -/
theorem teil_vertraeglich (m : Merkmal) (g : Beendigung.Grund) (h : m.alsGrund = some g) : g.hauptstueck = m.teil := by
  cases m <;> cases g <;> simp_all [Merkmal.alsGrund, Merkmal.teil, Beendigung.Grund.hauptstueck]

/-- Die erste Stufe, die ein Problem zeigt, ergibt ein Ergebnis der Form `n k` (verneint) oder `o st` (offen). -/
theorem erstesProblem_some {S K E : Type} (n : K → E) (o : S → E) (l : List (S × K × Wertung)) (e : E)
    (h : erstesProblem n o l = some e) : (∃ k, e = n k) ∨ ∃ st, e = o st := by
  unfold erstesProblem at h
  cases hn : l.find? (fun x => decide (x.2.2 = .nein)) with
  | some y => obtain ⟨a, k, w⟩ := y; simp [hn] at h; exact Or.inl ⟨k, h.symm⟩
  | none =>
    cases ho : l.find? (fun x => decide (x.2.2 = .offen)) with
    | some y => obtain ⟨a, k, w⟩ := y; simp [hn, ho] at h; exact Or.inr ⟨a, h.symm⟩
    | none => simp [hn, ho] at h

/-- Ist `erstesProblem` leer, sind alle Stufen bejaht. -/
theorem erstesProblem_none {S K E : Type} (n : K → E) (o : S → E) (l : List (S × K × Wertung)) (h : erstesProblem n o l = none) :
    ∀ x ∈ l, x.2.2 = .ja := by
  intro x hx
  unfold erstesProblem at h
  cases hn : l.find? (fun x => decide (x.2.2 = .nein)) with
  | some y => obtain ⟨a, k, w⟩ := y; simp [hn] at h
  | none =>
    cases ho : l.find? (fun x => decide (x.2.2 = .offen)) with
    | some y => obtain ⟨a, k, w⟩ := y; simp [hn, ho] at h
    | none =>
      rw [List.find?_eq_none] at hn ho
      have h1 := hn x hx
      have h2 := ho x hx
      simp at h1 h2
      generalize x.2.2 = w at h1 h2 ⊢
      cases w <;> simp_all

/-- **Verboten nur mit allen Merkmalen und ohne Ausnahme:** Ergibt die Prüfung `verboten`, ist jede Tatbestandsstufe bejaht, keine Rechtfertigung greift,
    und die Form ist die des Sachverhalts. -/
theorem verboten_voraussetzungen (s : Sachverhalt) (f : Form) (h : pruefe s = .verboten f) :
    (∀ x ∈ stufen s, x.2.2 = .ja) ∧ rechtfertigung s = .nein ∧ f = s.form := by
  unfold pruefe at h
  cases hp : erstesProblem Ergebnis.nichtErfasst Ergebnis.offen (stufen s) with
  | some e =>
    simp only [hp] at h
    rcases erstesProblem_some _ _ _ _ hp with ⟨k, hk⟩ | ⟨st, hs⟩ <;> subst h <;> simp_all
  | none =>
    simp only [hp] at h
    refine ⟨erstesProblem_none _ _ _ hp, ?_⟩
    cases hr : rechtfertigung s <;> simp only [hr] at h
    · cases hg : s.ausnahme.grundlage <;> cases hw : Ausnahme.greift s.merkmal s.ausnahme <;> simp [hg, hw] at h
    · exact ⟨rfl, (Ergebnis.verboten.inj h).symm⟩
    · simp at h

/-- **Eine Ausnahme gehört in ihren Teil:** Das unverzichtbare Geschlecht greift nur beim Geschlecht (I. Teil), die Ausnahmen des § 20 und der Drittstaaten-Vorbehalt
    des § 17 Abs 2 nie im I. Teil, die des Abs 2 nur bei Religion oder Weltanschauung, die der Abs 3 und 5 nur beim Alter. -/
theorem ausnahme_greift_nur_im_passenden_teil (m : Merkmal) (a b c : Wertung) :
    (m.teil = .andereGruende → (Ausnahme.unverzichtbaresGeschlecht a).greift m = .nein) ∧
    (m.teil = .geschlecht → (Ausnahme.berufsanforderung a b c).greift m = .nein ∧ (Ausnahme.alter a b c).greift m = .nein ∧
      (Ausnahme.ethos a).greift m = .nein ∧ (Ausnahme.sozialeSicherheit a b).greift m = .nein ∧ (Ausnahme.drittstaat a).greift m = .nein) ∧
    (m ≠ .religionOderWeltanschauung → (Ausnahme.ethos a).greift m = .nein) ∧
    (m ≠ .alter → (Ausnahme.alter a b c).greift m = .nein ∧ (Ausnahme.sozialeSicherheit a b).greift m = .nein) := by
  cases m <;> simp [Ausnahme.greift, Merkmal.teil]

/-- **Offene Wertungen sind kein Freibrief:** Bleibt eine Wertung der ersten Stufe offen und ist keine verneint, ist das Ergebnis `offen`, nie `verboten` und nie
    `ausnahmeGreift`. Beispiel: ein Sachverhalt, bei dem nur der Zusammenhang mit dem Arbeitsverhältnis fehlt. -/
theorem offene_stufe_bleibt_offen :
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, vergleichbar := .ja, wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja } =
      .offen .zusammenhang := by
  decide

/-- **Religiöse Kleidung (RS0131190):** Als mittelbare Diskriminierung geprüft, wäre die Vorschrift nicht neutral (`nichtErfasst .nichtNeutral`; das heißt nicht „zulässig“,
    es ist nur der falsche Maßstab); als unmittelbare Diskriminierung ist das Ergebnis `verboten`, sofern keine Ausnahme greift. -/
theorem religioese_kleidung_unmittelbar :
    pruefe { merkmal := .religionOderWeltanschauung, bereich := .arbeitsbedingungen, form := .mittelbar, zusammenhang := .ja, neutral := .nein } =
      .nichtErfasst .nichtNeutral ∧
    pruefe { merkmal := .religionOderWeltanschauung, bereich := .arbeitsbedingungen, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja,
             wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja } = .offen .rechtfertigung ∧
    pruefe { merkmal := .religionOderWeltanschauung, bereich := .arbeitsbedingungen, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja,
             wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := .keine } = .verboten .unmittelbar := by
  decide

/-- **Kopftuch, Ausnahme offen:** Bei einem Kopftuchverbot an einem Arbeitsplatz ist die Ausnahme des § 20 Abs 1 eine Wertung. Ist sie nicht entschieden, bleibt das Ergebnis
    `offen`; ist sie bejaht (angenommen, wie bei der Verschleierung nach RS0131192, nicht bei jedem Kopftuch), greift die Ausnahme; ist sie verneint, ist es `verboten`. -/
theorem kopftuch_offen :
    let sv (a : Ausnahme) : Sachverhalt :=
      { merkmal := .religionOderWeltanschauung, bereich := .arbeitsbedingungen, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja,
        wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := a }
    pruefe (sv (.berufsanforderung .offen .ja .ja)) = .offen .rechtfertigung ∧
    pruefe (sv (.berufsanforderung .ja .ja .ja)) = .ausnahmeGreift .berufsanforderung ∧
    pruefe (sv (.berufsanforderung .nein .ja .ja)) = .verboten .unmittelbar ∧
    pruefe (sv (.berufsanforderung .ja .ja .offen)) = .offen .rechtfertigung := by
  decide

/-- Die Ausnahme des § 20 Abs 1 kann im I. Teil nicht gegen eine Geschlechterdiskriminierung geltend gemacht werden; dort gilt nur das „unverzichtbare Geschlecht“. -/
theorem berufsanforderung_nicht_im_teil_eins :
    pruefe { merkmal := .geschlecht, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .berufsanforderung .ja .ja .ja } = .verboten .unmittelbar ∧
    pruefe { merkmal := .geschlecht, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .unverzichtbaresGeschlecht .ja } = .ausnahmeGreift .unverzichtbaresGeschlecht := by
  decide

/-- Alle Ausgänge der Prüfung: `nichtErfasst`, `verboten`, `ausnahmeGreift` (Alter, § 20 Abs 3; mittelbare Rechtfertigung), `offen`. -/
theorem alle_ausgaenge :
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .nein } = .nichtErfasst .nichtVergleichbar ∧
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja } = .offen .rechtfertigung ∧
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .alter .nein .ja .ja } = .verboten .unmittelbar ∧
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .alter .ja .ja .ja } = .ausnahmeGreift .alter ∧
    pruefe { merkmal := .geschlecht, bereich := .entgelt, form := .mittelbar, zusammenhang := .ja, neutral := .ja, besondersBenachteiligt := .ja,
             rechtmaessigesZiel := .ja, mittelAngemessenErforderlich := .ja } = .ausnahmeGreift .mittelbareRechtfertigung ∧
    pruefe { merkmal := .geschlecht, bereich := .entgelt, form := .mittelbar, zusammenhang := .ja, neutral := .ja, besondersBenachteiligt := .ja,
             rechtmaessigesZiel := .ja, mittelAngemessenErforderlich := .nein, ausnahme := .keine } = .verboten .mittelbar ∧
    pruefe { merkmal := .geschlecht, bereich := .entgelt, form := .mittelbar, zusammenhang := .ja, neutral := .ja, besondersBenachteiligt := .nein } =
      .nichtErfasst .keineBesondereBenachteiligung ∧
    pruefe { merkmal := .ethnischeZugehoerigkeit, bereich := .begruendung, form := .naheverhaeltnis, zusammenhang := .ja, vergleichbar := .ja,
             wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := .drittstaat .ja } = .ausnahmeGreift .drittstaat ∧
    pruefe { merkmal := .religionOderWeltanschauung, bereich := .beendigung, form := .anweisung, zusammenhang := .ja, vergleichbar := .ja,
             wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := .ethos .ja } = .ausnahmeGreift .ethos ∧
    pruefe { merkmal := .alter, bereich := .weiterbildung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .nein } =
      .nichtErfasst .nichtWenigerGuenstig ∧
    pruefe { merkmal := .sexuelleOrientierung, bereich := .aufstieg, form := .unmittelbar, zusammenhang := .nein } = .nichtErfasst .keinZusammenhang ∧
    pruefe { merkmal := .familienrechte, bereich := .arbeitsbedingungen, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .nein } = .nichtErfasst .nichtWegenMerkmal ∧
    pruefe { merkmal := .alter, bereich := .aufstieg, form := .mittelbar, zusammenhang := .ja, neutral := .nein } = .nichtErfasst .nichtNeutral := by
  decide

end AustrianLawLean.GlBG.Tatbestaende
