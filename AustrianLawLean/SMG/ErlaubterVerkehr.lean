import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Suchtgift

/-!
# Suchtmittelgesetz: erlaubter Umgang mit Suchtmitteln und Anbauverbot (§§ 5 bis 7 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 5 (`NOR40103052`), § 6 (`NOR40258961`), § 6a (`NOR40103054`), § 7 (`NOR40258962`).

Zitate:
* **§ 5 SMG:**
  * § 5 Abs 1: „Suchtmittel dürfen nur für medizinische, zahnmedizinische, veterinärmedizinische oder wissenschaftliche Zwecke und nur nach Maßgabe dieses Bundesgesetzes erworben, besessen, erzeugt, verarbeitet, befördert, eingeführt, ausgeführt oder einem anderen angeboten, überlassen oder verschafft werden.“
  * § 5 Abs 2 Satz 1: „Suchtgifte gemäß § 2 Abs. 2 und 3, die nicht im Anhang I des Übereinkommens über psychotrope Stoffe enthalten sind, und psychotrope Stoffe dürfen überdies nach Maßgabe des § 6 Abs. 5 auch für die Herstellung von Erzeugnissen, die keine psychotrope Wirkung entfalten, erworben, besessen, erzeugt, verarbeitet, befördert sowie eingeführt werden.“
  * § 5 Abs 2 Satz 2: „Die sonstigen für die Herstellung solcher Erzeugnisse maßgeblichen Vorschriften bleiben unberührt.“
* **§ 6 SMG:**
  * § 6 Abs 1 Satz 1: „Die Erzeugung, Verarbeitung, Umwandlung, der Erwerb und Besitz von Suchtmitteln ist, sofern im folgenden nicht anderes bestimmt ist, nur gestattet“
  * § 6 Abs 1 Z 1: „den Gewerbetreibenden mit einer Berechtigung zur Herstellung von Arzneimitteln und Giften und zum Großhandel mit Arzneimitteln und Giften gemäß § 94 Z 32 der Gewerbeordnung 1994 nach Maßgabe einer Bewilligung des Bundesministers oder der Bundesministerin für Gesundheit; sofern es sich um Suchtgifte handelt, darf die Bewilligung nur unter Festsetzung einer Höchstmenge erteilt werden, den zum Großhandel mit Arzneimitteln Berechtigten überdies nur, wenn sie ein Detailgeschäft überhaupt nicht oder doch räumlich vollkommen getrennt führen;“
  * § 6 Abs 1 Z 2: „wissenschaftlichen Instituten oder öffentlichen Lehr-, Versuchs-, Untersuchungs- oder sonstigen Fachanstalten nach Maßgabe einer Bestätigung der zuständigen Aufsichtsbehörde, daß sie die Suchtmittel zur Erfüllung ihrer Aufgaben benötigen.“
  * § 6 Abs 2 Satz 1: „Der Anbau von Pflanzen zwecks Gewinnung von Suchtgift ist verboten, ausgenommen“
  * § 6 Abs 2 Z 1: „durch die im Abs. 1 Z 2 genannten Institute und Anstalten für wissenschaftliche Zwecke sowie“
  * § 6 Abs 2 Z 2: „durch die im § 6a Abs. 1 genannten Gesellschaften für die Herstellung von Arzneimitteln sowie damit verbundene wissenschaftliche Zwecke.“
  * § 6 Abs 3: „Den Wachkörpern des Bundes und den Behörden, denen die Vollziehung dieses Gesetzes obliegt, ist der Erwerb und Besitz von Suchtmitteln auch ohne Bewilligung insoweit gestattet, als sie diese für Schulungs- oder Ausbildungszwecke benötigen oder ihnen Suchtmittel in Vollziehung dieses Gesetzes zukommen.“
  * § 6 Abs 4: „Dem Bundesministerium für Landesverteidigung und den fachlich befassten Dienststellen des Bundesheeres ist die Verarbeitung, der Erwerb und Besitz von Suchtmitteln auch ohne Bewilligung insoweit gestattet, als sie diese für die ärztliche oder zahnärztliche Versorgung der Angehörigen des Bundesheeres benötigen oder es für die veterinärmedizinische Behandlung sowie für die Ausbildung der im Bundesheer in Verwendung stehenden Tiere notwendig ist.“
  * § 6 Abs 4a: „Den organisierten Notarztdiensten ist die Verarbeitung, der Erwerb und Besitz von Suchtmitteln auch ohne Bewilligung insoweit gestattet, als sie diese für die notärztliche Tätigkeit benötigen.“
  * § 6 Abs 4b: „Den Einrichtungen und Behörden des Strafvollzuges (§ 8 des Strafvollzugsgesetzes – StVG, BGBl. Nr. 144/1969) sowie des Vollzuges der mit Freiheitsentzug verbundenen vorbeugenden Maßnahmen (§§ 158 bis 160 StVG) ist der Erwerb, die Verarbeitung und der Besitz von Suchtmitteln auch ohne Bewilligung insoweit gestattet, als sie diese für die gesetzlich vorgesehene ärztliche Betreuung von angehaltenen Beschuldigten, Strafgefangenen oder Untergebrachten benötigen.“
  * § 6 Abs 4c: „Dem Bundesministerium für Inneres und den ihm nachgeordneten Landespolizeidirektionen ist der Erwerb, die Verarbeitung und der Besitz von Suchtmitteln auch ohne Bewilligung insoweit gestattet, als sie diese für die gesetzlich vorgesehene ärztliche Betreuung von angehaltenen Personen benötigen.“
  * § 6 Abs 4d: „Gebietskörperschaften ist der Erwerb, die Verarbeitung und der Besitz von Suchtmitteln auch ohne Bewilligung insoweit gestattet, als sie diese für die Erfüllung der gesetzlich vorgesehenen Aufgaben der Tierseuchenbekämpfung benötigen.“
  * § 6 Abs 4e: „Einrichtungen stationärer Pflege und Betreuung ist der Erwerb und Besitz von Suchtmitteln nach Maßgabe des Abs. 4f auch ohne Bewilligung gestattet, sofern diese Suchtmittel der Arzneimittelbevorratung gemäß den für Einrichtungen stationärer Pflege und Betreuung geltenden Bestimmungen dienen.“
  * § 6 Abs 4f Satz 1: „Der Erwerb von Suchtmitteln ist Einrichtungen stationärer Pflege und Betreuung nur über eine Anstaltsapotheke erlaubt.“
  * § 6 Abs 4f Satz 2: „Der Erwerb und Besitz von Suchtmitteln ist nur jenen Einrichtungen stationärer Pflege und Betreuung gestattet, die behördlicher Aufsicht oder Kontrolle unterliegen, sofern die gemäß § 36 Abs. 2 des Apothekengesetzes, RGBl. Nr. 5/1907, in der geltenden Fassung, mindestens einmal vierteljährliche Überprüfung des Arzneimittelvorrats auch die Suchtmittelgebarung der Einrichtung umfasst.“
  * § 6 Abs 4f Satz 3: „Wird im Rahmen der behördlichen Aufsicht oder Kontrolle festgestellt, dass diese vierteljährliche Überprüfung der Suchtmittelgebarung nicht erfolgt oder die für die Gebarung mit Suchtmitteln bestehenden Vorschriften nicht eingehalten werden und die Sicherheit oder Kontrolle der Suchtmittelgebarung nicht gewährleistet ist, so ist der Einrichtung der Erwerb und Besitz von Suchtmitteln nicht gestattet.“
  * § 6 Abs 5: „Personen, die zur Herstellung von Erzeugnissen, die keine psychotrope Wirkung entfalten, berechtigt sind und zur Herstellung dieser Erzeugnisse ein Suchtmittel gemäß § 5 Abs. 2 benötigen, ist die Erzeugung, Verarbeitung, der Erwerb, Besitz und die Einfuhr dieses Suchtmittels nur nach Maßgabe einer Bewilligung des Bundesministers oder der Bundesministerin für Gesundheit gestattet.“
  * § 6 Abs 6: „Die nach Abs. 1 Z 1 Berechtigten dürfen Suchtmittel nur an die nach Abs. 1, 3, 4, 4a, 4b, 4c oder 4d Berechtigten sowie an öffentliche Apotheken und Anstaltsapotheken abgeben, Suchtmittel gemäß § 5 Abs. 2 überdies auch an die nach Abs. 5 Berechtigten.“
  * § 6 Abs 7 Satz 1: „Den nach Abs. 5 Berechtigten ist nicht gestattet“
  * § 6 Abs 7 Z 1: „das Inverkehrsetzen von Suchtmitteln gemäß § 5 Abs. 2 und“
  * § 6 Abs 7 Z 2: „das Inverkehrsetzen der unter Verwendung solcher Suchtmittel hergestellten Erzeugnisse, sofern eine Rückgewinnung der Suchtmittel durch leicht anwendbare Mittel möglich ist.“
* **§ 6a SMG:**
  * § 6a Abs 1 Satz 1: „Der Anbau von Pflanzen der Gattung Cannabis zwecks Gewinnung von Suchtgift für die Herstellung von Arzneimitteln sowie damit verbundene wissenschaftliche Zwecke ist nur der Österreichischen Agentur für Gesundheit und Ernährungssicherheit GmbH oder einer zu diesem Zweck gegründeten Tochtergesellschaft, an der die Agentur für Gesundheit und Ernährungssicherheit GmbH mindestens 75 v.H. der Geschäftsanteile halten muss, gestattet.“
  * § 6a Abs 1 Satz 2: „An der Tochtergesellschaft können ferner beteiligt sein“
  * § 6a Abs 1 Z 1: „Universitätsinstitute, die mit der Forschung und Entwicklung auf dem Gebiet der angewandten Botanik befasst sind,“
  * § 6a Abs 1 Z 2: „Gewerbetreibende mit einer Berechtigung zur Herstellung von Arzneimitteln und Giften und zum Großhandel mit Arzneimitteln und Giften gemäß § 94 Z 32 der Gewerbeordnung 1994, sowie“
  * § 6a Abs 1 Z 3: „Chemische Laboratorien mit einer Gewerbeberechtigung gemäß § 94 Z 10 der Gewerbeordnung 1994.“
  * § 6a Abs 2: „Der Österreichischen Agentur für Gesundheit und Ernährungssicherheit GmbH oder ihrer Tochtergesellschaft (Abs. 1) ist ferner der Besitz des im Rahmen des Anbaus der Cannabispflanzen gewonnen Cannabis gestattet.“
  * § 6a Abs 3: „Die Österreichische Agentur für Gesundheit und Ernährungssicherheit GmbH oder ihre Tochtergesellschaft (Abs. 1) darf die Cannabispflanzen nach Ernte und Trocknung oder das daraus gewonnene Cannabis nur an Gewerbetreibende mit einer Berechtigung zur Herstellung von Arzneimitteln und Giften und zum Großhandel mit Arzneimitteln und Giften gemäß § 94 Z 32 der Gewerbeordnung 1994 abgeben.“
  * § 6a Abs 4: „Die Bestimmungen über Sicherungsmaßnahmen gegen unbefugte Entnahme von Suchtmitteln (§ 9) sind auch auf Cannabispflanzen anzuwenden.“
* **§ 7 SMG:**
  * § 7 Abs 1: „Apotheken dürfen Suchtmittel nach Maßgabe der das Apotheken- und Arzneimittelwesen regelnden Vorschriften, hinsichtlich der suchtgifthaltigen Arzneimittel auch unter den Beschränkungen der zu diesem Bundesgesetz erlassenen Durchführungsverordnungen, untereinander, gegen Verschreibung an Krankenanstalten, Ärzte, Zahnärzte, Tierärzte und Dentisten für ihren Berufsbedarf sowie an Personen, denen solche Arzneimittel verschrieben wurden, abgeben.“
  * § 7 Abs 1a: „Apotheken dürfen Präparate gemäß § 3 Z 9 Sterbeverfügungsgesetz (StVfG), BGBl. I Nr. 242/2021 nach Maßgabe des § 11 StVfG abgeben.“
  * § 7 Abs 1b: „Anstaltsapotheken dürfen Suchtmittel gegen Verschreibung und nach Maßgabe des § 6 Abs. 4e und 4f auch an Einrichtungen stationärer Pflege und Betreuung nach den Richtlinien über die ökonomische Abgabe von Heilmitteln gemäß § 30a Abs. 1 Z 39ASVG abgeben.“
  * § 7 Abs 2: „Auf den Erwerb und Besitz von Suchtmitteln durch Personen, an die sie nach Abs. 1 und 1a abgegeben wurden, findet § 6 Abs. 1 keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: Rechtssätze zu §§ 5, 6, 6a und 7 SMG je 0 Treffer. Volltextsuche (Justiz und VwGH, Entscheidungstexte): ‚Suchtmittelgesetz UND Anbau UND Zierpflanze‘ und ‚Cannabispflanzen UND Zierpflanze‘ je 0 Treffer; ‚Cannabispflanzen UND Zierzwecke‘ (Justiz) 0; ‚Hanfpflanzen UND Zierpflanzen‘ (Justiz) 2 Treffer, gelesen: 14Os151/04 (`ECLI:AT:OGH0002:2005:0140OS00151.04.0215.000`, zu einer früheren Fassung; der Einwand, die blütenlosen Hanfpflanzen seien Zierpflanzen gewesen, scheiterte an den Feststellungen, dass die Angeklagten den Anbau zur Cannabisgewinnung durch die Käufer zumindest in Kauf nahmen) und 15Os7/13p (`ECLI:AT:OGH0002:2013:0150OS00007.13P.0320.000`, Verkauf von Stecklingen; die Feststellung, drei Viertel der Käufer hätten zur Suchtgiftgewinnung gekauft, war nicht ausreichend begründet). Beide betreffen das Strafrecht und den Verkauf, nicht unmittelbar § 6 Abs 2. LVwG (Suchworte) ‚Suchtgift Rezept Bescheinigung Reise‘ 1 Treffer, gelesen: LVwG Vorarlberg LVwG-2-2/2026-R10 (`ECLI:AT:LVWGVO:2026:LVwG.2.2.2026.R10`, 6. November 2026): Die Sicherstellung von in Deutschland ärztlich verschriebenem Cannabiskraut war aus der damaligen Sicht rechtmäßig, weil Cannabiskraut nach der Suchtgiftverordnung nicht eingeführt oder mitgeführt werden darf. Sie zeigt, dass Reisen mit Arzneimitteln an der Verordnung hängen, die dieses Modul nicht modelliert.

## Spannungen

* **Art:** Widerspruch innerhalb einer Bestimmung (Lesart).
  **Wortlaut:** § 6 Abs 4f Satz 3 verbietet den Erwerb, wenn festgestellt wird, „dass diese vierteljährliche Überprüfung der Suchtmittelgebarung nicht erfolgt oder die für die Gebarung mit Suchtmitteln bestehenden Vorschriften nicht eingehalten werden und die Sicherheit oder Kontrolle der Suchtmittelgebarung nicht gewährleistet ist“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** ‚und‘ kann sich auf beide Alternativen oder nur auf die zweite beziehen. Wenn die Überprüfung nicht erfolgt, die Sicherheit aber gewährleistet ist, gibt das Modell offen; in allen anderen Fällen führen beide Lesarten zum selben Ergebnis (`smgPflegeLesartStreit`).
* **Art:** Verweis ins Ungefähre.
  **Wortlaut:** § 7 Abs 1b nennt die „Richtlinien über die ökonomische Abgabe von Heilmitteln gemäß § 30a Abs. 1 Z 39ASVG“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** § 30a Abs 1 Z 39 ASVG betrifft Richtlinien über die Abgabe parallel importierter Heilmittel, Z 12 die ökonomische Verschreibweise (abgerufen im RIS am 23. Dezember 2026). Ob der Verweis die parallel importierten meint, lässt sich dem Text nicht sicher entnehmen; das Modell führt die Einhaltung der Richtlinien als Eingabe.

## Befunde

* **Die Liste des § 6 Abs 1 ist abschließend („nur gestattet“):** Wer weder dort noch in den folgenden Absätzen oder §§ 6a, 7 genannt ist, darf Suchtmittel nicht erwerben, besitzen, erzeugen, verarbeiten oder umwandeln (`smgOhneErlaubnisVerboten`).
* **Ein Patient darf, was ihm die Apotheke abgegeben hat, erwerben und besitzen, aber nicht weitergeben (`smgPatientNichtWeitergeben`):** § 7 Abs 2 erfasst nur Erwerb und Besitz.
* **Die Befugnisse der Abs 3 bis 4d gelten nur, soweit die Suchtmittel für den Zweck benötigt werden (`smgSoweitBenoetigt`, `smgInsoweitDeckel`).**
* **§ 6 Abs 6 nennt Einrichtungen stationärer Pflege nicht (`smgGrosshandelNichtAnPflege`):** Sie erwerben nur über die Anstaltsapotheke (Abs 4f Satz 1).
* **Anbauverbot nur beim Zweck der Suchtgiftgewinnung (`smgAnbauZierzweckNichtVomVerbot`):** Fehlt der Zweck, sagt § 6 Abs 2 nichts; daraus folgt keine Erlaubnis (§ 2 Abs 4).
* **Was erlaubt ist, ist nicht „vorschriftswidrig“ nach § 27 (`smgErlaubtNichtStrafbar`).**
* **Ausgang offen oder nicht geregelt:** Einfuhr, Ausfuhr und Beförderung sind in §§ 5 bis 7 nicht für jede Person geregelt; die Verordnungen nach § 10 bestimmen sie. Das Modell antwortet dort mit ‚nicht geregelt‘ und leitet daraus nichts ab.

**Lesart:** § 6 Abs 3 und 4 erlauben Erwerb und Besitz auch für Schulung, Vollziehung und Ausbildung von Tieren, die § 5
Abs 1 nicht als Zweck nennt; das Modell verlangt dort keinen Zweck des § 5 (`smgEigenerZweck`).

**Annahmen:** ‚Zweck‘, ‚benötigt‘ und die Berechtigungen, Bewilligungen, Bestätigungen und die Einhaltung von Verordnungen und Richtlinien sind Eingaben. Die Befugnisse nach Abs 3 bis 4d beziehen sich auf den benötigten Teil.

## Nicht modelliert

* Die Verordnungen nach § 10 (Verschreibung, Bezug, Reise, Verkehr mit dem Ausland), das Apotheken- und Arzneimittelrecht, § 11 StVfG und die Richtlinien nach dem ASVG.
* @nicht-modelliert p5/abs2/satz2: Vorbehalt anderer Vorschriften, keine eigene Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 6a, 7 SMG (wer Suchtmittel erwerben, besitzen, erzeugen, abgeben darf; Anbauverbot) | `smgOhneErlaubnisVerboten`, `smgPatientNichtWeitergeben`, `smgPflegeLesartStreit`, `smgErlaubtNichtStrafbar`

namespace AustrianLawLean.SMG.ErlaubterVerkehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Umgang, den die §§ 5 bis 7 nennen. -/
inductive Akt where
  | erwerben
  | besitzen
  | erzeugen
  | verarbeiten
  | umwandeln
  | befoerdern
  | einfuehren
  | ausfuehren
  | abgeben
  deriving DecidableEq, Repr

/-- Der Zweck (§ 5 Abs 1 und 2). -/
inductive Zweck where
  | medizinisch
  | zahnmedizinisch
  | veterinaermedizinisch
  | wissenschaftlich
  /-- Herstellung von Erzeugnissen, die keine psychotrope Wirkung entfalten (§ 5 Abs 2). -/
  | erzeugnisOhnePsychotropeWirkung
  | anderer
  deriving DecidableEq, Repr

/-- Wer handelt. Die Liste folgt §§ 6, 6a und 7; `sonstige` steht für alle übrigen. -/
inductive Person where
  /-- § 6 Abs 1 Z 1: Gewerbetreibende nach § 94 Z 32 GewO. -/
  | gewerbe
  /-- § 6 Abs 1 Z 2: wissenschaftliches Institut oder öffentliche Lehr-, Versuchs-, Untersuchungs- oder Fachanstalt. -/
  | institut
  /-- § 6 Abs 3: Wachkörper des Bundes und Vollzugsbehörden. -/
  | wachkoerperBehoerde
  /-- § 6 Abs 4: Landesverteidigung und fachlich befasste Dienststellen des Bundesheeres. -/
  | bundesheer
  /-- § 6 Abs 4a. -/
  | notarztdienst
  /-- § 6 Abs 4b: Strafvollzug und Vollzug vorbeugender Maßnahmen. -/
  | strafvollzug
  /-- § 6 Abs 4c. -/
  | innenressort
  /-- § 6 Abs 4d: Gebietskörperschaft bei der Tierseuchenbekämpfung. -/
  | gebietskoerperschaft
  /-- § 6 Abs 4e und 4f. -/
  | pflegeeinrichtung
  /-- § 6 Abs 5: Hersteller von Erzeugnissen ohne psychotrope Wirkung. -/
  | hersteller
  /-- § 6a: AGES GmbH oder ihre Tochtergesellschaft. -/
  | ages
  /-- § 7 Abs 1 und 1a. -/
  | oeffentlicheApotheke
  /-- § 7 Abs 1b. -/
  | anstaltsapotheke
  /-- § 7 Abs 2: Person, der das Arzneimittel nach § 7 Abs 1 oder 1a abgegeben wurde (bei Abs 1a auch die in der
      Sterbeverfügung genannte Hilfe leistende Person). -/
  | patient
  | sonstige
  deriving DecidableEq, Repr

/-- Tatsachen zum Fall. -/
structure Lage where
  person : Person
  zweck : Zweck
  /-- Gewerbeberechtigung, Bestätigung der Aufsichtsbehörde oder Bewilligung des Bundesministers liegt vor (§ 6 Abs 1 Z 1
      und 2, Abs 5). -/
  bewilligtOderBestaetigt : Bool
  /-- Die Suchtmittel werden für den in den Abs 3 bis 4d genannten Zweck benötigt (oder kommen in Vollziehung des Gesetzes zu,
      Abs 3). -/
  benoetigt : Bool
  /-- Stoff nach § 5 Abs 2 (nicht im Anhang I des Übereinkommens 1971 enthaltenes Suchtgift oder psychotroper Stoff). -/
  stoffNachAbs2 : Bool
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Erlaubnis where
  | erlaubt
  | verboten
  /-- §§ 5 bis 7 regeln diesen Umgang für diese Person nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: zulässige Zwecke; der Abs-2-Zweck nur bei Stoffen nach Abs 2 und nur für die dort genannten Handlungen.

    @key p5/abs1
    @key p5/abs2/satz1 -/
def zweckZulaessig (z : Zweck) (a : Akt) (stoffNachAbs2 : Bool) : Bool :=
  match z with
  | .medizinisch | .zahnmedizinisch | .veterinaermedizinisch | .wissenschaftlich => true
  | .erzeugnisOhnePsychotropeWirkung =>
      stoffNachAbs2 && (a == .erwerben || a == .besitzen || a == .erzeugen || a == .verarbeiten
        || a == .befoerdern || a == .einfuehren)
  | .anderer => false

/-- Ab wann die Regel der Person im heutigen Wortlaut gilt (siehe `SMG/Geltung.lean`). -/
def beginn : Person → Datum
  | .bundesheer | .innenressort | .gebietskoerperschaft => Geltung.ab2021
  | .strafvollzug => Geltung.ab2011
  | .pflegeeinrichtung | .anstaltsapotheke => Geltung.ab2024
  | .patient => Geltung.ab2022
  | _ => Geltung.ab2008

/-- Grundentscheidung ohne Zweck und Zeit: Darf die Person die Handlung (ohne Abgabe)?

    @key p6/abs1/satz1
    @key p6/abs1/z1
    @key p6/abs1/z2
    @key p6/abs3
    @key p6/abs4
    @key p6/abs4a
    @key p6/abs4b
    @key p6/abs4c
    @key p6/abs4d
    @key p6/abs5
    @key p6a/abs2
    @key p7/abs2 -/
def befugnis (l : Lage) (a : Akt) : Erlaubnis :=
  match l.person, a with
  | _, .abgeben => .nichtGeregelt
  | .gewerbe, .erzeugen | .gewerbe, .verarbeiten | .gewerbe, .umwandeln | .gewerbe, .erwerben | .gewerbe, .besitzen
  | .institut, .erzeugen | .institut, .verarbeiten | .institut, .umwandeln | .institut, .erwerben | .institut, .besitzen =>
      if l.bewilligtOderBestaetigt then .erlaubt else .verboten
  | .wachkoerperBehoerde, .erwerben | .wachkoerperBehoerde, .besitzen
  | .bundesheer, .verarbeiten | .bundesheer, .erwerben | .bundesheer, .besitzen
  | .notarztdienst, .verarbeiten | .notarztdienst, .erwerben | .notarztdienst, .besitzen
  | .strafvollzug, .erwerben | .strafvollzug, .verarbeiten | .strafvollzug, .besitzen
  | .innenressort, .erwerben | .innenressort, .verarbeiten | .innenressort, .besitzen
  | .gebietskoerperschaft, .erwerben | .gebietskoerperschaft, .verarbeiten | .gebietskoerperschaft, .besitzen =>
      if l.benoetigt then .erlaubt else .verboten
  | .hersteller, .erzeugen | .hersteller, .verarbeiten | .hersteller, .erwerben | .hersteller, .besitzen
  | .hersteller, .einfuehren =>
      if l.bewilligtOderBestaetigt && l.stoffNachAbs2 then .erlaubt else .verboten
  | .ages, .besitzen => .erlaubt
  | .patient, .erwerben | .patient, .besitzen => .erlaubt
  | .pflegeeinrichtung, .erwerben | .pflegeeinrichtung, .besitzen => .nichtGeregelt
  | .oeffentlicheApotheke, _ | .anstaltsapotheke, _ => .nichtGeregelt
  | _, .erzeugen | _, .verarbeiten | _, .umwandeln | _, .erwerben | _, .besitzen => .verboten
  | _, .befoerdern | _, .einfuehren | _, .ausfuehren => .nichtGeregelt

/-- § 6 Abs 3 und 4 nennen eigene Zwecke (Schulung, Vollziehung, Ausbildung von Tieren), die § 5 Abs 1 nicht aufzählt; für sie
    wird der Zweck des § 5 nicht verlangt (Lesart: die besondere Regel geht vor). -/
def eigenerZweck : Person → Bool
  | .wachkoerperBehoerde | .bundesheer => true
  | _ => false

/-- Wer eine Handlung mit Suchtmitteln (nicht die Abgabe) an einem Tag vornehmen darf; `none` vor dem heutigen Wortlaut.
    Ein unzulässiger Zweck schließt jede Erlaubnis aus (§ 5 Abs 1 „nur“), außer bei `eigenerZweck`. -/
def darf (tag : Datum) (l : Lage) (a : Akt) : Option Erlaubnis :=
  Geltung.ab (beginn l.person) tag
    (if eigenerZweck l.person || zweckZulaessig l.zweck a l.stoffNachAbs2 then befugnis l a else .verboten)

/-- § 6 Abs 3 bis 4d: „insoweit“ als benötigt. Von einer Menge ist der Teil erlaubt, der benötigt wird. -/
def insoweit (menge benoetigteMenge : Nat) : Nat := min menge benoetigteMenge

/-- § 6 Abs 1 Z 1: Darf die Bewilligung erteilt werden? Für Suchtgifte nur mit Höchstmenge; wer nur zum Großhandel
    berechtigt ist, bekommt sie nur ohne Detailgeschäft oder bei räumlich vollkommen getrenntem Detailgeschäft. -/
def bewilligungDarfErteiltWerden (suchtgift hoechstmengeFestgesetzt nurGrosshandel detailgeschaeft raeumlichGetrennt : Bool) :
    Bool :=
  (!suchtgift || hoechstmengeFestgesetzt) && (!nurGrosshandel || !detailgeschaeft || raeumlichGetrennt)

/-- Empfänger einer Abgabe. -/
inductive Empfaenger where
  | berechtigte (p : Person)
  /-- § 7 Abs 1: Krankenanstalt, Arzt, Zahnarzt, Tierarzt oder Dentist für den Berufsbedarf. -/
  | berufsbedarf
  | pflegeheim
  /-- Sterbewillige oder in der Sterbeverfügung namentlich genannte Hilfe leistende Person (§ 11 Abs 1 StVfG). -/
  | sterbewilligeOderHilfeLeistende
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen zur Abgabe. -/
structure Abgabe where
  abgeber : Person
  empfaenger : Empfaenger
  /-- Verschreibung liegt vor. -/
  verschreibung : Bool
  /-- Die maßgeblichen Vorschriften (Apotheken- und Arzneimittelrecht, Verordnungen, bei Abs 1a § 11 StVfG, bei Abs 1b die
      Richtlinien) sind eingehalten. -/
  vorschriftenEingehalten : Bool
  /-- Es ist ein Präparat nach § 3 Z 9 StVfG (§ 7 Abs 1a). -/
  sterbeverfuegungsPraeparat : Bool
  /-- Stoff nach § 5 Abs 2. -/
  stoffNachAbs2 : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 6: an wen die Gewerbetreibenden abgeben dürfen. -/
def grosshandelsEmpfaenger (e : Empfaenger) (stoffNachAbs2 : Bool) : Bool :=
  match e with
  | .berechtigte .gewerbe | .berechtigte .institut | .berechtigte .wachkoerperBehoerde | .berechtigte .bundesheer
  | .berechtigte .notarztdienst | .berechtigte .strafvollzug | .berechtigte .innenressort
  | .berechtigte .gebietskoerperschaft | .berechtigte .oeffentlicheApotheke | .berechtigte .anstaltsapotheke => true
  | .berechtigte .hersteller => stoffNachAbs2
  | _ => false

/-- Die Abgabe ohne Zeit. Wer keine Befugnis hat, darf nicht abgeben (§ 5 Abs 1 „nur … nach Maßgabe dieses
    Bundesgesetzes“).

    @key p6/abs6
    @key p6/abs7/satz1
    @key p6/abs7/z1
    @key p6a/abs3
    @key p7/abs1
    @key p7/abs1a
    @key p7/abs1b -/
def abgabeRegel (a : Abgabe) : Bool :=
  match a.abgeber with
  | .gewerbe => grosshandelsEmpfaenger a.empfaenger a.stoffNachAbs2
  | .ages => a.empfaenger == .berechtigte .gewerbe
  | .oeffentlicheApotheke | .anstaltsapotheke =>
      a.vorschriftenEingehalten &&
      (if a.sterbeverfuegungsPraeparat then
         a.abgeber == .oeffentlicheApotheke && a.empfaenger == .sterbewilligeOderHilfeLeistende
       else match a.empfaenger with
        | .berechtigte .oeffentlicheApotheke | .berechtigte .anstaltsapotheke => true
        | .berufsbedarf | .berechtigte .patient => a.verschreibung
        | .pflegeheim => a.abgeber == .anstaltsapotheke && a.verschreibung
        | _ => false)
  | _ => false

/-- Ab wann die Abgaberegel des Abgebers gilt: für den Großhandel § 6 Abs 6 (1. 1. 2021), Anstaltsapotheke an Pflegeheime
    § 7 Abs 1b (1. 1. 2024), Sterbeverfügung § 7 Abs 1a (1. 1. 2022). -/
def abgabeBeginn (a : Abgabe) : Datum :=
  if a.abgeber == .gewerbe then Geltung.ab2021
  else if a.empfaenger == .pflegeheim then Geltung.ab2024
  else if a.sterbeverfuegungsPraeparat then Geltung.ab2022
  else Geltung.ab2008

/-- Darf abgegeben werden? `none` vor dem heutigen Wortlaut. -/
def abgabe (tag : Datum) (a : Abgabe) : Option Bool := Geltung.ab (abgabeBeginn a) tag (abgabeRegel a)

/-- § 6 Abs 7 Z 2: Erzeugnisse, die unter Verwendung der Suchtmittel nach Abs 5 hergestellt sind, darf der Hersteller nicht
    in Verkehr bringen, sofern die Suchtmittel leicht wiedergewinnbar sind.

    @key p6/abs7/z2 -/
def erzeugnisInverkehr (tag : Datum) (leichtWiedergewinnbar : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2008 tag (Wertung.nicht leichtWiedergewinnbar)

/-- Pflegeeinrichtung (§ 6 Abs 4e und 4f). -/
structure Pflege where
  /-- Die Suchtmittel dienen der Arzneimittelbevorratung. -/
  bevorratung : Bool
  /-- Erwerb über eine Anstaltsapotheke (nur beim Erwerb erheblich). -/
  ueberAnstaltsapotheke : Bool
  /-- Die Einrichtung unterliegt behördlicher Aufsicht oder Kontrolle. -/
  beaufsichtigt : Bool
  /-- Die vierteljährliche Überprüfung nach § 36 Abs 2 ApothekenG umfasst auch die Suchtmittelgebarung. -/
  pruefungUmfasstSuchtmittel : Bool
  /-- Bei der Aufsicht festgestellt: Die vierteljährliche Überprüfung erfolgt nicht. -/
  festgestelltKeinePruefung : Bool
  /-- Festgestellt: Vorschriften nicht eingehalten. -/
  festgestelltVorschriftenVerletzt : Bool
  /-- Festgestellt: Sicherheit oder Kontrolle der Gebarung nicht gewährleistet. -/
  festgestelltNichtSicher : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 4f Satz 3, beide Lesarten: `ja` = die Feststellung sperrt, `nein` = sperrt nicht, `offen` = die Lesarten
    gehen auseinander.

    @key p6/abs4f/satz3 -/
def sperre (p : Pflege) : Wertung :=
  let weit := (p.festgestelltKeinePruefung || p.festgestelltVorschriftenVerletzt) && p.festgestelltNichtSicher
  let eng := p.festgestelltKeinePruefung || (p.festgestelltVorschriftenVerletzt && p.festgestelltNichtSicher)
  if weit then .ja else if eng then .offen else .nein

/-- Erwerb (`erwerb := true`) oder Besitz durch eine Pflegeeinrichtung.

    @key p6/abs4e
    @key p6/abs4f/satz1
    @key p6/abs4f/satz2 -/
def pflege (tag : Datum) (p : Pflege) (erwerb : Bool) : Option Wertung :=
  Geltung.ab Geltung.ab2024 tag
    (if p.bevorratung && (!erwerb || p.ueberAnstaltsapotheke) && p.beaufsichtigt && p.pruefungUmfasstSuchtmittel then
      Wertung.nicht (sperre p)
    else .nein)

/-- Ergebnis zum Anbau (§ 6 Abs 2). -/
inductive Anbau where
  | verboten
  /-- Ausgenommen nach Z 1 oder Z 2. -/
  | ausgenommen
  /-- Nicht zum Zweck der Suchtgiftgewinnung: § 6 Abs 2 sagt nichts (keine Erlaubnis nach anderem Recht). -/
  | nichtVomVerbotErfasst
  /-- Ob der Zweck vorliegt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und § 6a Abs 1: Anbau von Pflanzen. `cannabisArzneimittel` = Cannabispflanzen für die Herstellung von
    Arzneimitteln und damit verbundene wissenschaftliche Zwecke; `wissenschaftlich` = für wissenschaftliche Zwecke.

    @key p6/abs2/satz1
    @key p6/abs2/z1
    @key p6/abs2/z2
    @key p6a/abs1/satz1 -/
def anbau (tag : Datum) (p : Person) (zurGewinnung : Wertung) (cannabisArzneimittel wissenschaftlich : Bool) :
    Option Anbau :=
  Geltung.ab Geltung.ab2008 tag
    (match zurGewinnung with
     | .nein => .nichtVomVerbotErfasst
     | .offen => .offen
     | .ja =>
       if (p == .institut && wissenschaftlich) || (p == .ages && cannabisArzneimittel) then .ausgenommen
       else .verboten)

/-- § 6a Abs 1 Satz 1: Eine Tochtergesellschaft darf anbauen, wenn die AGES GmbH mindestens 75 % der Geschäftsanteile hält.
    Die weiteren möglichen Gesellschafter nennt Satz 2 mit „können ferner“.

    @key p6a/abs1/satz2
    @key p6a/abs1/z1
    @key p6a/abs1/z2
    @key p6a/abs1/z3 -/
def tochterZulaessig (tag : Datum) (agesAnteilProzent : Nat) : Option Bool :=
  Geltung.ab Geltung.ab2008 tag (decide (75 ≤ agesAnteilProzent))

/-- Zuordnung zum Tatbestandsmerkmal „vorschriftswidrig“ des § 27 Abs 1 SMG: erlaubt heißt nicht vorschriftswidrig,
    verboten heißt vorschriftswidrig, nicht geregelt entscheidet nichts. -/
def vorschriftswidrig : Erlaubnis → Option Bool
  | .erlaubt => some false
  | .verboten => some true
  | .nichtGeregelt => none

/-- Ausgangspunkt der Beispiele: eine beliebige Person ohne Bewilligung, medizinischer Zweck. -/
def bsp (p : Person) : Lage := ⟨p, .medizinisch, false, false, false⟩

def heute : Datum := ⟨2026, 12, 23⟩

/-- Ohne Befugnis: Erwerb, Besitz, Erzeugung, Verarbeitung und Umwandlung sind verboten, die Einfuhr ist nicht geregelt. -/
theorem smgOhneErlaubnisVerboten :
    ([Akt.erwerben, .besitzen, .erzeugen, .verarbeiten, .umwandeln].map (darf heute (bsp .sonstige))
        = List.replicate 5 (some .verboten))
      ∧ [Akt.befoerdern, .einfuehren, .ausfuehren, .abgeben].map (darf heute (bsp .sonstige))
        = List.replicate 4 (some .nichtGeregelt) := by decide

/-- § 6 Abs 1: Gewerbetreibende und Institute nur mit Bewilligung oder Bestätigung. -/
theorem smgBewilligungNoetig :
    ([Person.gewerbe, .institut].map fun p =>
        [Akt.erwerben, .besitzen, .erzeugen, .verarbeiten, .umwandeln, .einfuehren].map fun a =>
          (darf heute (bsp p) a, darf heute { bsp p with bewilligtOderBestaetigt := true } a))
      = List.replicate 2
          (List.replicate 5 (some .verboten, some .erlaubt) ++ [(some .nichtGeregelt, some .nichtGeregelt)]) := by decide

/-- § 6 Abs 3 bis 4d: Erwerb und Besitz nur, soweit benötigt; Verarbeitung nicht für die Wachkörper; Erzeugung niemandem. -/
theorem smgSoweitBenoetigt :
    ([Person.wachkoerperBehoerde, .bundesheer, .notarztdienst, .strafvollzug, .innenressort, .gebietskoerperschaft].map
        fun p => [Akt.erwerben, .besitzen, .verarbeiten, .erzeugen].map fun a =>
          (darf heute (bsp p) a, darf heute { bsp p with benoetigt := true } a))
      = [(some .verboten, some .erlaubt), (some .verboten, some .erlaubt), (some .verboten, some .verboten),
          (some .verboten, some .verboten)]
        :: List.replicate 5 [(some .verboten, some .erlaubt), (some .verboten, some .erlaubt),
            (some .verboten, some .erlaubt), (some .verboten, some .verboten)] := by decide

/-- Der „insoweit“-Teil ist höchstens die benötigte Menge und höchstens die Menge selbst. -/
theorem smgInsoweitDeckel : insoweit 10 4 = 4 ∧ insoweit 3 4 = 3 := by decide

/-- § 6 Abs 5: nur mit Bewilligung, nur Stoffe nach § 5 Abs 2. -/
theorem smgHersteller :
    let l : Lage := ⟨.hersteller, .erzeugnisOhnePsychotropeWirkung, true, false, true⟩
    [Akt.erwerben, .besitzen, .erzeugen, .verarbeiten, .einfuehren, .ausfuehren].map (darf heute l)
        = List.replicate 5 (some .erlaubt) ++ [some .verboten]
      ∧ darf heute { l with bewilligtOderBestaetigt := false } .erwerben = some .verboten
      ∧ darf heute { l with stoffNachAbs2 := false } .erwerben = some .verboten
      ∧ darf heute { l with zweck := .medizinisch, stoffNachAbs2 := false } .erwerben = some .verboten
      ∧ darf heute { l with zweck := .medizinisch } .erwerben = some .erlaubt := by decide

/-- § 5 Abs 1: Ein anderer Zweck schließt jede Erlaubnis aus; die vier Zwecke reichen; der Abs-2-Zweck gilt nur für
    Stoffe nach Abs 2 und nicht für die Ausfuhr, die Abgabe oder die Umwandlung. -/
theorem smgZweck :
    ([Zweck.medizinisch, .zahnmedizinisch, .veterinaermedizinisch, .wissenschaftlich].map fun z =>
        darf heute { bsp .patient with zweck := z } .besitzen) = List.replicate 4 (some .erlaubt)
      ∧ darf heute { bsp .patient with zweck := .anderer } .besitzen = some .verboten
      ∧ ([Akt.erwerben, .besitzen, .erzeugen, .verarbeiten, .befoerdern, .einfuehren, .ausfuehren, .abgeben, .umwandeln].map
          fun a => zweckZulaessig .erzeugnisOhnePsychotropeWirkung a true)
        = [true, true, true, true, true, true, false, false, false]
      ∧ zweckZulaessig .erzeugnisOhnePsychotropeWirkung .erwerben false = false := by decide

/-- § 6 Abs 3 und 4: Der eigene Zweck (etwa Schulung) schadet Wachkörpern und Bundesheer nicht; anderen schadet ein anderer
    Zweck. -/
theorem smgEigenerZweck :
    ([Person.wachkoerperBehoerde, .bundesheer, .notarztdienst, .strafvollzug].map fun p =>
        darf heute { bsp p with zweck := .anderer, benoetigt := true } .besitzen)
      = [some .erlaubt, some .erlaubt, some .verboten, some .verboten] := by decide

/-- § 7 Abs 2: Der Patient darf erwerben und besitzen; weitergeben darf er nicht. -/
theorem smgPatientNichtWeitergeben :
    darf heute (bsp .patient) .erwerben = some .erlaubt ∧ darf heute (bsp .patient) .besitzen = some .erlaubt
      ∧ darf heute (bsp .patient) .erzeugen = some .verboten
      ∧ abgabe heute ⟨.patient, .andere, true, true, false, false⟩ = some false
      ∧ abgabe heute ⟨.patient, .berechtigte .patient, true, true, false, false⟩ = some false := by decide

/-- § 6a Abs 2: Die AGES darf ihr gewonnenes Cannabis besitzen. -/
theorem smgAgesBesitz :
    darf heute (bsp .ages) .besitzen = some .erlaubt ∧ darf heute (bsp .ages) .erwerben = some .verboten := by decide

/-- § 6 Abs 4e und 4f, § 7: Für Pflegeeinrichtungen und Apotheken gibt `befugnis` keine Antwort (eigene Regeln). -/
theorem smgEigeneRegeln :
    darf heute (bsp .pflegeeinrichtung) .erwerben = some .nichtGeregelt
      ∧ darf heute (bsp .pflegeeinrichtung) .besitzen = some .nichtGeregelt
      ∧ darf heute (bsp .pflegeeinrichtung) .erzeugen = some .verboten
      ∧ darf heute (bsp .oeffentlicheApotheke) .erwerben = some .nichtGeregelt
      ∧ darf heute (bsp .anstaltsapotheke) .besitzen = some .nichtGeregelt := by decide

/-- § 6 Abs 6: die Empfänger des Großhandels. -/
theorem smgGrosshandelEmpfaenger :
    ([Person.gewerbe, .institut, .wachkoerperBehoerde, .bundesheer, .notarztdienst, .strafvollzug, .innenressort,
        .gebietskoerperschaft, .pflegeeinrichtung, .hersteller, .ages, .oeffentlicheApotheke, .anstaltsapotheke,
        .patient, .sonstige].map fun p => grosshandelsEmpfaenger (.berechtigte p) false)
      = [true, true, true, true, true, true, true, true, false, false, false, true, true, false, false]
      ∧ grosshandelsEmpfaenger (.berechtigte .hersteller) true = true
      ∧ grosshandelsEmpfaenger .pflegeheim true = false ∧ grosshandelsEmpfaenger .berufsbedarf true = false
      ∧ grosshandelsEmpfaenger .andere true = false := by decide

/-- § 6 Abs 6 nennt Pflegeeinrichtungen nicht. -/
theorem smgGrosshandelNichtAnPflege :
    abgabe heute ⟨.gewerbe, .pflegeheim, true, true, false, false⟩ = some false
      ∧ abgabe heute ⟨.gewerbe, .berechtigte .oeffentlicheApotheke, false, false, false, false⟩ = some true := by decide

/-- § 7 Abs 1: an Apotheken ohne, an Berufsbedarf und Patienten nur mit Verschreibung; nie an Sonstige; nur bei eingehaltenen
    Vorschriften. -/
theorem smgApothekenAbgabe :
    let a (e : Empfaenger) (v r : Bool) : Abgabe := ⟨.oeffentlicheApotheke, e, v, r, false, false⟩
    ([Empfaenger.berechtigte .oeffentlicheApotheke, .berechtigte .anstaltsapotheke, .berufsbedarf, .berechtigte .patient,
        .pflegeheim, .andere].map fun e => (abgabeRegel (a e false true), abgabeRegel (a e true true),
          abgabeRegel (a e true false)))
      = [(true, true, false), (true, true, false), (false, true, false), (false, true, false), (false, false, false),
         (false, false, false)]
      ∧ abgabeRegel ⟨.anstaltsapotheke, .pflegeheim, true, true, false, false⟩ = true
      ∧ abgabeRegel ⟨.anstaltsapotheke, .pflegeheim, false, true, false, false⟩ = false := by decide

/-- § 7 Abs 1a mit § 11 Abs 1 StVfG: Sterbeverfügungspräparate gibt nur eine öffentliche Apotheke ab, und zwar an die
    sterbewillige oder die genannte Hilfe leistende Person, nach Maßgabe des § 11 StVfG (Eingabe). -/
theorem smgSterbeverfuegung :
    abgabeRegel ⟨.oeffentlicheApotheke, .sterbewilligeOderHilfeLeistende, false, true, true, false⟩ = true
      ∧ abgabeRegel ⟨.anstaltsapotheke, .sterbewilligeOderHilfeLeistende, false, true, true, false⟩ = false
      ∧ abgabeRegel ⟨.oeffentlicheApotheke, .berechtigte .patient, false, true, true, false⟩ = false
      ∧ abgabeRegel ⟨.oeffentlicheApotheke, .berechtigte .oeffentlicheApotheke, false, true, true, false⟩ = false
      ∧ abgabeRegel ⟨.oeffentlicheApotheke, .sterbewilligeOderHilfeLeistende, false, false, true, false⟩ = false := by decide

/-- § 6a Abs 3: Die AGES darf nur an Gewerbetreibende abgeben. -/
theorem smgAgesAbgabe :
    abgabeRegel ⟨.ages, .berechtigte .gewerbe, false, false, false, false⟩ = true
      ∧ abgabeRegel ⟨.ages, .berechtigte .oeffentlicheApotheke, true, true, false, false⟩ = false := by decide

/-- Stichtage der Abgabe und der Befugnisse. -/
theorem smgVerkehrStichtage :
    abgabe ⟨2020, 12, 31⟩ ⟨.gewerbe, .berechtigte .institut, false, false, false, false⟩ = none
      ∧ abgabe ⟨2021, 1, 1⟩ ⟨.gewerbe, .berechtigte .institut, false, false, false, false⟩ = some true
      ∧ abgabe ⟨2023, 12, 31⟩ ⟨.anstaltsapotheke, .pflegeheim, true, true, false, false⟩ = none
      ∧ abgabe ⟨2021, 12, 31⟩ ⟨.oeffentlicheApotheke, .sterbewilligeOderHilfeLeistende, false, true, true, false⟩ = none
      ∧ abgabe ⟨2008, 12, 19⟩ ⟨.oeffentlicheApotheke, .berechtigte .patient, true, true, false, false⟩ = none
      ∧ darf ⟨2008, 12, 19⟩ (bsp .sonstige) .besitzen = none
      ∧ darf ⟨2010, 12, 31⟩ (bsp .strafvollzug) .besitzen = none
      ∧ darf ⟨2011, 1, 1⟩ (bsp .strafvollzug) .besitzen = some .verboten
      ∧ darf ⟨2020, 12, 31⟩ (bsp .bundesheer) .besitzen = none
      ∧ darf ⟨2023, 12, 31⟩ (bsp .pflegeeinrichtung) .erwerben = none
      ∧ darf ⟨2021, 12, 31⟩ (bsp .patient) .besitzen = none
      ∧ darf ⟨2020, 12, 31⟩ (bsp .innenressort) .besitzen = none
      ∧ darf ⟨2020, 12, 31⟩ (bsp .gebietskoerperschaft) .besitzen = none
      ∧ darf ⟨2023, 12, 31⟩ (bsp .anstaltsapotheke) .besitzen = none := by decide

/-- § 6 Abs 1 Z 1: Voraussetzungen der Bewilligung. -/
theorem smgBewilligungsVoraussetzungen :
    bewilligungDarfErteiltWerden true false false false false = false
      ∧ bewilligungDarfErteiltWerden true true false false false = true
      ∧ bewilligungDarfErteiltWerden false false false false false = true
      ∧ bewilligungDarfErteiltWerden false false true true false = false
      ∧ bewilligungDarfErteiltWerden false false true false false = true
      ∧ bewilligungDarfErteiltWerden false false true true true = true := by decide

/-- § 6 Abs 7 Z 2: Sind die Suchtmittel leicht wiedergewinnbar, ist das Inverkehrsetzen nicht erlaubt. -/
theorem smgErzeugnisRueckgewinnung :
    erzeugnisInverkehr heute .ja = some .nein ∧ erzeugnisInverkehr heute .nein = some .ja
      ∧ erzeugnisInverkehr heute .offen = some .offen ∧ erzeugnisInverkehr ⟨2008, 12, 19⟩ .ja = none := by decide

/-- Eine Pflegeeinrichtung, die alle Voraussetzungen erfüllt, ohne Feststellung. -/
def heim : Pflege := ⟨true, true, true, true, false, false, false⟩

/-- § 6 Abs 4e und 4f Satz 1 und 2: jede Voraussetzung einzeln; der Weg über die Anstaltsapotheke nur beim Erwerb. -/
theorem smgPflegeVoraussetzungen :
    pflege heute heim true = some .ja ∧ pflege heute heim false = some .ja
      ∧ pflege heute { heim with bevorratung := false } false = some .nein
      ∧ pflege heute { heim with ueberAnstaltsapotheke := false } true = some .nein
      ∧ pflege heute { heim with ueberAnstaltsapotheke := false } false = some .ja
      ∧ pflege heute { heim with beaufsichtigt := false } false = some .nein
      ∧ pflege heute { heim with pruefungUmfasstSuchtmittel := false } false = some .nein
      ∧ pflege ⟨2023, 12, 31⟩ heim true = none ∧ pflege ⟨2024, 1, 1⟩ heim true = some .ja := by decide

/-- § 6 Abs 4f Satz 3: Beide Lesarten sperren bei Feststellung mit Unsicherheit; nur die fehlende Überprüfung ohne
    Unsicherheit ist offen; Regelverstöße ohne Unsicherheit sperren nicht. -/
theorem smgPflegeLesartStreit :
    pflege heute { heim with festgestelltKeinePruefung := true, festgestelltNichtSicher := true } false = some .nein
      ∧ pflege heute { heim with festgestelltVorschriftenVerletzt := true, festgestelltNichtSicher := true } false = some .nein
      ∧ pflege heute { heim with festgestelltKeinePruefung := true } false = some .offen
      ∧ pflege heute { heim with festgestelltVorschriftenVerletzt := true } false = some .ja
      ∧ pflege heute { heim with festgestelltNichtSicher := true } false = some .ja := by decide

/-- § 6 Abs 2: verboten für alle außer den zwei Ausnahmen mit ihrem Zweck. -/
theorem smgAnbauVerbot :
    anbau heute .patient .ja false false = some .verboten
      ∧ anbau heute .gewerbe .ja true true = some .verboten
      ∧ anbau heute .institut .ja false true = some .ausgenommen
      ∧ anbau heute .institut .ja true false = some .verboten
      ∧ anbau heute .ages .ja true false = some .ausgenommen
      ∧ anbau heute .ages .ja false true = some .verboten
      ∧ anbau ⟨2008, 12, 19⟩ .institut .ja false true = none := by decide

/-- § 6 Abs 2 verbietet nur den Anbau zum Zweck der Suchtgiftgewinnung; ohne diesen Zweck sagt er nichts, mit offenem
    Zweck bleibt das Ergebnis offen. -/
theorem smgAnbauZierzweckNichtVomVerbot :
    anbau heute .sonstige .nein false false = some .nichtVomVerbotErfasst
      ∧ anbau heute .sonstige .offen false false = some .offen := by decide

/-- § 6a Abs 1: Tochtergesellschaft ab 75 %. -/
theorem smgTochter :
    tochterZulaessig heute 74 = some false ∧ tochterZulaessig heute 75 = some true
      ∧ tochterZulaessig ⟨2008, 12, 19⟩ 100 = none := by decide

/-- Wer nach diesen Regeln handeln darf, handelt nicht „vorschriftswidrig“ im Sinn des § 27. -/
theorem smgErlaubtNichtStrafbar (t : Suchtgift.Tat) (e : Erlaubnis) (he : e = .erlaubt)
    (ht : vorschriftswidrig e = some t.vorschriftswidrig) :
    Suchtgift.ergebnis t = .nichtVorschriftswidrig := by
  subst he
  have h : t.vorschriftswidrig = false := by simpa [vorschriftswidrig] using ht.symm
  simp [Suchtgift.ergebnis, h]

/-- Die Zuordnung zu § 27. -/
theorem smgVorschriftswidrigZuordnung :
    [Erlaubnis.erlaubt, .verboten, .nichtGeregelt].map vorschriftswidrig = [some false, some true, none] := by decide

end AustrianLawLean.SMG.ErlaubterVerkehr
