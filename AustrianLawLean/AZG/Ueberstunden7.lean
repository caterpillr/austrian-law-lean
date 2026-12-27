import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Überstunden: Zulässigkeit, Grenzen, Ablehnung, Vergütung (§§ 6, 7, 8, 9, 10, 20 Abs 1 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 6 (`NOR40090336`), § 7
(`NOR40206200`), § 8 (`NOR40206213`), § 9 (`NOR40206201`), § 10 (`NOR40206202`), § 20 (`NOR40243248`).

Zum Vergleich gelesen: § 7 in der Fassung vom
1. August 2018 (10 Stunden täglich, fünf Überstunden je Woche und 60 im Jahr, Abs 6a). Die §§ 7, 8 Abs 2, 9 Abs 1 bis 3 und 10 Abs 4
gelten so ab 1. September 2018 (§ 34 Abs 37, BGBl. I Nr. 53/2018). Die Entscheidungsfunktionen (`ablehnung`, `pflicht`,
`ohneGrundAblehnbareStunden`, `anfechtungRechtzeitig`, `tagHoechst`, `nachParagraf7`, `bewilligungMoeglich`, `ueberZwoelf`,
`tagUeberZwoelfMoeglich`, `wocheUeberSechzigMoeglich`, `wahlRechtzeitig`) geben für frühere Tage keine Antwort; die alten Fassungen
werden nicht nachgerechnet. Die übrigen Funktionen sind Hilfsrechnungen ohne Datum. Von § 20 ist nur Abs 1 modelliert, und nur als
Frage, ob die §§ 7 und 9 dann nicht gelten; die Anzeige nach Abs 2 und die übrigen Folgen kommen mit Paket 3.

Materialien: Die Begründung zum Initiativantrag 303/A XXVI. GP (zu Art 1 Z 8) hatte ein Ablehnungsrecht aus überwiegenden
persönlichen Interessen vorgesehen. Gesetz wurde die Fassung des Abänderungsantrags AA-34 XXVI. GP; dessen Begründung (zu D und E)
spricht von ‚Überstunden über einer Tagesarbeitszeit von zehn bzw. einer Wochenarbeitszeit von 50 Stunden‘, die nur mit Zustimmung
geleistet werden können, und sagt, darunter gelte weiter § 6 Abs 2.

Übergang (§ 32c Abs 10 Satz 2): Günstigere Regelungen in Kollektivverträgen und Betriebsvereinbarungen bleiben unberührt. Sie können
ein Ablehnungsrecht geben, wo das Modell keines sieht; in `pflicht` gehören sie in die Eingabe `vertraglich`.

Zitate:
* **§ 6 AZG:**
  * § 6 Abs 1 Satz 1: „Überstundenarbeit liegt vor, wenn entweder“
  * § 6 Abs 1 Z 1: „die Grenzen der nach den §§ 3 bis 5a zulässigen wöchentlichen Normalarbeitszeit überschritten werden oder“
  * § 6 Abs 1 Z 2: „die tägliche Normalarbeitszeit überschritten wird, die sich auf Grund der Verteilung dieser wöchentlichen Normalarbeitszeit gemäß den §§ 3 bis 5a und 18 Abs. 2 ergibt.“
  * § 6 Abs 1a: „Am Ende einer Gleitzeitperiode bestehende Zeitguthaben, die nach der Gleitzeitvereinbarung in die nächste Gleitzeitperiode übertragen werden können, sowie am Ende eines Durchrechnungszeitraumes bestehende Zeitguthaben, die gemäß § 4 Abs. 7 in den nächsten Durchrechnungszeitraum übertragen werden können, gelten nicht als Überstunden.“
  * § 6 Abs 2: „Arbeitnehmer dürfen zur Überstundenarbeit nur dann herangezogen werden, wenn diese nach den Bestimmungen dieses Bundesgesetzes zugelassen ist und berücksichtigungswürdige Interessen des Arbeitnehmers der Überstundenarbeit nicht entgegenstehen.“
* **§ 7 AZG:**
  * § 7 Abs 1 Satz 1: „Bei Vorliegen eines erhöhten Arbeitsbedarfes darf die durchschnittliche Wochenarbeitszeit unbeschadet der Bestimmungen des § 8 über die nach den §§ 3 bis 5 zulässige Dauer innerhalb eines Durchrechnungszeitraumes von 17 Wochen 48 Stunden nicht überschreiten.“
  * § 7 Abs 1 Satz 2: „Wöchentlich sind jedoch nicht mehr als zwanzig Überstunden zulässig.“
  * § 7 Abs 1 Satz 3: „Die Tagesarbeitszeit darf zwölf Stunden nicht überschreiten.“
  * § 7 Abs 1 Satz 4: „Die Regelungen des § 9 Abs. 4 bleiben unberührt.“
  * § 7 Abs 1 Satz 5: „(Anm.: Abs. 2 aufgehoben durch Art. 1 Z 6, BGBl. I Nr. 53/2018)“
  * § 7 Abs 3 Satz 1: „Unter den Voraussetzungen des § 5 Abs. 1 und 2 kann die Wochenarbeitszeit durch Überstunden bis auf 60 Stunden, die Tagesarbeitszeit bis auf 13 Stunden ausgedehnt werden.“
  * § 7 Abs 3 Satz 2: „Bei Zulassung einer Verlängerung der Arbeitszeit durch das Arbeitsinspektorat gemäß § 5 Abs. 3 sind Überstunden nach Abs. 1 nur bis zu einer Tagesarbeitszeit von 13 Stunden und einer Wochenarbeitszeit von 60 Stunden zulässig.“
  * § 7 Abs 3 Satz 3: „(Anm.: Abs. 4 und 4a aufgehoben durch Art. 1 Z 6, BGBl. I Nr. 53/2018)“
  * § 7 Abs 5 Satz 1: „Darüber hinaus kann das Arbeitsinspektorat bei Nachweis eines dringenden Bedürfnisses auf Antrag des Arbeitgebers nach Anhörung der gesetzlichen Interessenvertretungen der Arbeitgeber und der Arbeitnehmer eine Arbeitszeitverlängerung bewilligen, soweit die Verlängerungsmöglichkeiten gemäß Abs. 1 und 3 ausgeschöpft sind.“
  * § 7 Abs 5 Satz 2: „Eine Tagesarbeitszeit über zwölf Stunden und eine Wochenarbeitszeit über 60 Stunden kann das Arbeitsinspektorat jedoch nur zulassen, wenn dies im öffentlichen Interesse erforderlich ist.“
  * § 7 Abs 6 Satz 1: „Es steht den Arbeitnehmerinnen und Arbeitnehmern frei, Überstunden nach § 7 und § 8 Abs. 1 und 2 ohne Angabe von Gründen abzulehnen, wenn durch diese Überstunden die Tagesarbeitszeit von zehn Stunden oder die Wochenarbeitszeit von 50 Stunden überschritten wird.“
  * § 7 Abs 6 Satz 2: „Sie dürfen deswegen nicht benachteiligt werden, insbesondere hinsichtlich des Entgelts, der Aufstiegsmöglichkeiten und der Versetzung.“
  * § 7 Abs 6 Satz 3: „Werden Arbeitnehmerinnen und Arbeitnehmer deswegen gekündigt, können sie die Kündigung innerhalb einer Frist von zwei Wochen bei Gericht anfechten.“
  * § 7 Abs 6 Satz 4: „§ 105 Abs. 5 des Arbeitsverfassungsgesetzes (ArbVG), BGBl. Nr. 22/1974 gilt sinngemäß.“
* **§ 8 AZG:**
  * § 8 Abs 1 Satz 1: „Die für den Betrieb oder eine Betriebsabteilung zulässige Dauer der Arbeitszeit darf um eine halbe Stunde täglich, jedoch höchstens bis zu zwölf Stunden täglich in folgenden Fällen ausgedehnt werden:“
  * § 8 Abs 1 lit a: „bei Arbeiten zur Reinigung und Instandhaltung, soweit sich diese Arbeiten während des regelmäßigen Betriebes nicht ohne Unterbrechung oder erhebliche Störung ausführen lassen,“
  * § 8 Abs 1 lit b: „bei Arbeiten, von denen die Wiederaufnahme oder Aufrechterhaltung des vollen Betriebes arbeitstechnisch abhängt,“
  * § 8 Abs 1 lit c: „bei Arbeiten zur abschließenden Kundenbedienung einschließlich der damit zusammenhängenden notwendigen Aufräumungsarbeiten.“
  * § 8 Abs 2: „Die Arbeitszeit darf in den Fällen des Abs. 1 über zwölf Stunden täglich verlängert werden, wenn eine Vertretung des Arbeitnehmers durch andere Arbeitnehmer nicht möglich ist und dem Arbeitgeber die Heranziehung betriebsfremder Personen nicht zugemutet werden kann.“
  * § 8 Abs 3: „Durch Kollektivvertrag kann näher bestimmt werden, welche Arbeiten als Vor- und Abschlußarbeiten gelten.“
  * § 8 Abs 4: „Die Arbeitszeit gemäß § 5a Abs. 1 kann um eine halbe Stunde ausgedehnt werden, wenn dies zur Arbeitsübergabe unbedingt erforderlich ist.“
* **§ 9 AZG:**
  * § 9 Abs 1 Satz 1: „Die Tagesarbeitszeit darf zwölf Stunden und die Wochenarbeitszeit 60 Stunden nicht überschreiten, sofern die Abs. 2 bis 4 nicht anderes bestimmen.“
  * § 9 Abs 1 Satz 2: „Diese Höchstgrenzen der Arbeitszeit dürfen auch beim Zusammentreffen einer anderen Verteilung der wöchentlichen Normalarbeitszeit mit Arbeitszeitverlängerungen nicht überschritten werden.“
  * § 9 Abs 2: „Die Tagesarbeitszeit darf im Falle des § 13b Abs. 2 und 3 (Verlängerung der Arbeitszeit für Lenker) und § 18 Abs. 2 (Betriebe des öffentlichen Verkehrs) zwölf Stunden überschreiten und in den Fällen des § 5a (besondere Erholungsmöglichkeiten), § 7 Abs. 3 und 5 (erhöhter Arbeitsbedarf), § 8 Abs. 2 und 4 (Vor- und Abschlussarbeiten), § 18b Abs. 6 (Schiffsdienst von Schifffahrtsunternehmen) und § 19a Abs. 2 (Apotheken) zwölf Stunden insoweit überschreiten, als dies nach diesen Bestimmungen zulässig ist.“
  * § 9 Abs 3: „Die Wochenarbeitszeit darf im Fall des § 4c (Dekadenarbeit) 60 Stunden überschreiten und in den Fällen der §§ 5a (besondere Erholungsmöglichkeiten), 7 Abs. 5 (erhöhter Arbeitsbedarf), 18 Abs. 3 (Betriebe des öffentlichen Verkehrs) und 19a Abs. 2 und 6 (Apotheken) 60 Stunden insoweit überschreiten, als dies nach diesen Bestimmungen zulässig ist.“
  * § 9 Abs 4 Satz 1: „Ist nach den Bestimmungen dieses Bundesgesetzes eine Wochenarbeitszeit von mehr als 48 Stunden zulässig, darf die durchschnittliche Wochenarbeitszeit innerhalb eines Durchrechnungszeitraumes von 17 Wochen 48 Stunden nicht überschreiten.“
  * § 9 Abs 4 Satz 2: „Der Kollektivvertrag kann eine Verlängerung des Durchrechnungszeitraumes bis auf 26 Wochen zulassen.“
  * § 9 Abs 4 Satz 3: „Der Kollektivvertrag kann eine Verlängerung des Durchrechnungszeitraumes bis auf 52 Wochen bei Vorliegen von technischen oder arbeitsorganisatorischen Gründen zulassen.“
  * § 9 Abs 5 Satz 1: „Abs. 4 ist nicht anzuwenden bei“
  * § 9 Abs 5 Z 1: „Verlängerung der Arbeitszeit bei Arbeitsbereitschaft (§§ 5 und 7 Abs. 3),“
  * § 9 Abs 5 Z 2: „Verlängerung der Arbeitszeit bei besonderen Erholungsmöglichkeiten (§§ 5a und 8 Abs. 4),“
  * § 9 Abs 5 Z 3: „Verlängerung der Arbeitszeit gemäß § 13b Abs. 3 und“
  * § 9 Abs 5 Z 4: „Verlängerung der Arbeitszeit gemäß § 19a Abs. 2 Z 4.“
* **§ 10 AZG:**
  * § 10 Abs 3 Satz 1: „Der Berechnung des Zuschlages ist der auf die einzelne Arbeitsstunde entfallende Normallohn zugrunde zu legen.“
  * § 10 Abs 3 Satz 2: „Bei Akkord-, Stück- und Gedinglöhnen ist dieser nach dem Durchschnitt der letzten 13 Wochen zu bemessen.“
  * § 10 Abs 3 Satz 3: „Durch Kollektivvertrag kann auch eine andere Berechnungsart vereinbart werden.“
  * § 10 Abs 4 Satz 1: „Abweichend von Abs. 1 und 2 können Arbeitnehmerinnen und Arbeitnehmer für Überstunden, durch die die Tagesarbeitszeit von zehn Stunden oder die Wochenarbeitszeit von 50 Stunden überschritten wird, bestimmen, ob die Abgeltung in Geld nach Abs. 1 Z 1 oder durch Zeitausgleich nach Abs. 1 Z 2 erfolgt.“
  * § 10 Abs 4 Satz 2: „Dieses Wahlrecht ist möglichst frühzeitig, spätestens jedoch am Ende des jeweiligen Abrechnungszeitraumes auszuüben.“
* **§ 20 AZG:**
  * § 20 Abs 1 Satz 1: „In außergewöhnlichen Fällen finden die Bestimmungen der §§ 3 bis 5a, 7 bis 9, 11, 12, 12a Abs. 4 bis 6, 13b bis 15b, 15e, 16, 18, 18a, 18b Abs. 1 und 3 bis 6, 18c Abs. 1, 18d 18e, 18g bis 18i, 19d Abs. 3 Z 1 und 2, 20a und 20b Abs. 3 bis 5 keine Anwendung auf vorübergehende und unaufschiebbare Arbeiten, die“
  * § 20 Abs 1 lit a: „zur Abwendung einer unmittelbaren Gefahr für die Sicherheit des Lebens oder für die Gesundheit von Menschen oder bei Notstand sofort vorgenommen werden müssen, oder“
  * § 20 Abs 1 lit b: „zur Behebung einer Betriebsstörung oder zur Verhütung des Verderbens von Gütern oder eines sonstigen unverhältnismäßigen wirtschaftlichen Sachschadens erforderlich sind, wenn unvorhergesehene und nicht zu verhindernde Gründe vorliegen und andere zumutbare Maßnahmen zur Erreichung dieses Zweckes nicht getroffen werden können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §6‘ 24 Treffer (alle gelesen), ‚§7‘ 4, ‚§8‘ 0, ‚§9‘ 6 (gelesen), ‚§10‘ nicht neu
abgefragt. VwGH, Norm ‚AZG §7‘ 44 Treffer und ‚§9‘ 103 Treffer (nicht gelesen). Zum Ablehnungsrecht des § 7 Abs 6 fanden die
Suchworte ‚Überstunden ablehnen § 7 Abs 6 AZG‘ und ‚7 Abs 6 Arbeitszeitgesetz Anfechtung Kündigung zwei Wochen‘ in den
Entscheidungstexten (Justiz) 2 und 1 Treffer (9ObA51/26d, 9ObA31/20d, 9ObA159/95); eine Aussage zu § 7 Abs 6 zeigte keiner der
gelesenen Texte (9ObA51/26d, 9ObA31/20d). 9ObA159/95 wurde nicht gelesen; die Entscheidung ist älter als die Fassung des Abs 6 von 2018.

* **RS0051462** (`ECLI:AT:OGH0002:1986:RS0051462`): Die Regeln des AZG zur Verlängerung der Arbeitszeit »regeln grundsätzlich nur die
  öffentlich - rechtliche Seite; sie geben also Aufschluß darüber, in welchem zeitlichem Ausmaß Mehrarbeit überhaupt erlaubt ist, sagen
  aber nichts darüber, unter welchen Voraussetzungen der Arbeitnehmer zur Überstundenleistung verpflichtet ist.«
* **RS0051419** (`ECLI:AT:OGH0002:1985:RS0051419`): »Der Arbeitnehmer kann zu Überstunden im Sinne des § 6 Abs 1 AZG einseitig nur
  ausnahmsweise auf Grund der Treuepflicht, wie etwa im Falle eines Betriebsnotstandes verpflichtet werden.«
* **RS0051486** (`ECLI:AT:OGH0002:1986:RS0051486`, zu § 6 Abs 2): Ob Interessen entgegenstehen, »ist im Wege einer Interessenabwägung zu
  beurteilen«.
* **RS0080816** (`ECLI:AT:OGH0002:1995:RS0080816`): »Eine Interessenabwägung hat nur dann stattzufinden, wenn sich die Pflicht des
  Arbeitnehmers zur Überstundenleistung vorerst schon aus Gesetz, Kollektivvertrag, Betriebsvereinbarung oder Einzelvertrag ableiten
  läßt.«
* **RS0111274** (`ECLI:AT:OGH0002:1998:RS0111274`): »Vereinbarungen und Weisungen, die die Leistung von Überstunden zum Gegenstand haben,
  die gegen das AZG verstoßen, sind nichtig.«
* **RS0102994** (`ECLI:AT:OGH0002:1996:RS0102994`): »Wurde durch einen Auftrag des Arbeitgebers die höchstzulässige Arbeitszeit für einen
  Tag überschritten, rechtfertigt die Weigerung, den Auftrag auszuführen, nicht die Entlassung.«
* **RS0051491** (`ECLI:AT:OGH0002:1995:RS0051491`): »Weigerung, einseitig angeordnete Überstunden zu leisten, ist - abgesehen vom Fall
  eines Betriebsnotstandes - kein Entlassungsgrund der beharrlichen Arbeitsverweigerung.«
* **RS0031711** (`ECLI:AT:OGH0002:1995:RS0031711`): »Dem Arbeitnehmer, der über Anordnungen des Arbeitgebers täglich zwölf Stunden,
  teilweise bis über vierzehn Stunden zu arbeiten hat, steht das Austrittsrecht auch dann zu«, auch ohne dass er sich gegen die
  Anordnungen beschwert hat.
* **RS0051458** (`ECLI:AT:OGH0002:1986:RS0051458`): »Die Überstundenvergütung gebührt dem Arbeitnehmer auch für eine die zulässigen
  Höchstgrenzen der Arbeitszeit überschreitende und deshalb verbotene Arbeitsleistung.«

## Spannungen

### Der 48-Stunden-Schnitt bei Arbeitsbereitschaft
**Art:** Ergänzung

**Wortlaut:** § 9 Abs 5 Z 1 AZG: „Verlängerung der Arbeitszeit bei Arbeitsbereitschaft (§§ 5 und 7 Abs. 3),“ nimmt diese Fälle vom
Schnitt des § 9 Abs 4 aus. § 7 Abs 1 Satz 1 AZG nennt den Schnitt von 48 Stunden in 17 Wochen selbst und verweist auf die nach den §§ 3
bis 5 zulässige Dauer.

**Modell:** Ob § 7 Abs 1 Satz 1 den Schnitt auch bei Arbeitsbereitschaft verlangt, ist nicht entschieden. `nachParagraf7` gibt bei
Arbeitsbereitschaft und einem Schnitt über 48 Stunden `offen` (`azg_bereitschaft_schnitt_offen`).

**Wortlautfragen.**
* § 7 Abs 6 sagt ‚durch diese Überstunden‘ überschritten. Das Modell nimmt wie § 10 Abs 4 nur die Stunden über zehn am Tag oder 50 in
  der Woche als ohne Grund ablehnbar (`ohneGrundAblehnbareStunden`); gelesen werden kann auch, dass dann die ganze verlangte
  Überstundenarbeit abgelehnt werden darf. Die Begründung des Abänderungsantrags spricht von den Stunden über der Schwelle.
* § 7 Abs 6 gibt ein Ablehnungsrecht über zehn Stunden am Tag oder 50 in der Woche; § 6 Abs 2 verbietet schon vorher jede
  Überstunde, der berücksichtigungswürdige Interessen entgegenstehen. Das Modell führt beides nebeneinander.
* § 7 Abs 6 nennt für die Anfechtung eine Frist von zwei Wochen, aber keinen Beginn. Das Modell nimmt den Zugang der Kündigung an;
  nach dieser Frist bleibt das Ergebnis `offen`.
* § 10 Abs 4 Satz 2 sagt nicht, ob sich das Ende des Abrechnungszeitraums am freien Tag verschiebt: zwischen den beiden Tagen `offen`.

## Befunde

* **Ohne Grund ablehnbar sind die Stunden über zehn oder 50 (`azg_ablehnung_schwellen`):** Darunter sagt § 7 Abs 6 nichts; Interessen
  nach § 6 Abs 2 oder ein fehlender Vertrag können trotzdem entlasten.
* **Im außergewöhnlichen Fall gilt das Ablehnungsrecht nicht (`azg_notfall_ohne_ablehnung`):** Unaufschiebbare Arbeiten zur
  Gefahrenabwehr oder gegen eine Betriebsstörung fallen nach § 20 Abs 1 nicht unter die §§ 7 und 9.
* **Verbotene Überstunden muss niemand leisten (`azg_keine_pflicht_wenn_unzulaessig`).**
* **Ohne Vertrag und ohne Notfall keine Pflicht (`azg_ohne_vertrag_keine_pflicht`).**
* **Die Höchstzahl je Woche ist 20 Überstunden (`azg_paragraf7_grenzen`).**

**Annahmen:** Stunden in ganzen Stunden, Vor- und Abschlussarbeiten in Minuten. Der Fristbeginn der Anfechtung ist der Zugang der
Kündigung (Lesart); Fristende nach `Regel.zivilrecht`.

## Nicht modelliert

* Die Berechnung des Zuschlags, der Zeitausgleich und die Wahl stehen in `AZG.Arbeitszeit`.
* @nicht-modelliert p7/abs1/satz5: Anmerkung zur Aufhebung von Abs 2.
* @nicht-modelliert p7/abs3/satz3: Anmerkung zur Aufhebung der Abs 4 und 4a.
* @nicht-modelliert p8/abs3: Ermächtigung an den Kollektivvertrag, die Arbeiten näher zu bestimmen.
* @nicht-modelliert p10/abs3/satz3: Ein Kollektivvertrag kann eine andere Berechnungsart vereinbaren; ihr Inhalt ist offen.
* @nicht-modelliert p20/abs2: Anzeige an das Arbeitsinspektorat; der Rest des § 20 folgt in Paket 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 2, 7, 8, 9, 10 AZG, OGH RS0051419, RS0051486, RS0102994 | `azg_ablehnung_schwellen`, `azg_keine_pflicht_wenn_unzulaessig`, `azg_ohne_vertrag_keine_pflicht`, `azg_paragraf7_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Ueberstunden7

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (argKalender Regel Ende)
open Geltungsbereich1 (reformTag)

/-! ## §§ 6 Abs 2, 7 Abs 6: Pflicht und Ablehnung -/

/-- § 6 Abs 2: Zur Überstundenarbeit darf nur herangezogen werden, wenn das AZG sie zulässt und keine berücksichtigungswürdigen
    Interessen entgegenstehen (Interessenabwägung, RS0051486).
    @key p6/abs2 -/
def heranziehungZulaessig (nachAzgZugelassen interessenEntgegen : Wertung) : Wertung :=
  .und nachAzgZugelassen (.nicht interessenEntgegen)

/-! ## § 20 Abs 1: außergewöhnliche Fälle -/

/-- Die Voraussetzungen des § 20 Abs 1: außergewöhnlicher Fall, vorübergehende und unaufschiebbare Arbeit und lit a oder lit b. -/
structure Notfall where
  aussergewoehnlich : Wertung
  voruebergehend : Wertung
  unaufschiebbar : Wertung
  /-- lit a: sofort nötig gegen unmittelbare Gefahr für Leben oder Gesundheit von Menschen oder bei Notstand. -/
  gefahrOderNotstand : Wertung
  /-- lit b: erforderlich zur Behebung einer Betriebsstörung, gegen das Verderben von Gütern oder sonst unverhältnismäßigen
      Sachschaden. -/
  betriebsstoerungOderSchaden : Wertung
  /-- lit b: unvorhergesehene und nicht zu verhindernde Gründe. -/
  unvorhergesehen : Wertung
  /-- lit b: andere zumutbare Maßnahmen können nicht getroffen werden. -/
  keineAndereMassnahme : Wertung
  deriving DecidableEq, Repr

/-- § 20 Abs 1: Finden die §§ 7 und 9 (und die anderen aufgezählten) keine Anwendung?
    @key p20/abs1/satz1
    @key p20/abs1/lita
    @key p20/abs1/litb -/
def paragraf20 (n : Notfall) : Wertung :=
  .und (.und n.aussergewoehnlich (.und n.voruebergehend n.unaufschiebbar))
    (.oder n.gefahrOderNotstand (.und n.betriebsstoerungOderSchaden (.und n.unvorhergesehen n.keineAndereMassnahme)))

/-- Ausgang des Ablehnungsrechts. -/
inductive Ablehnung where
  /-- § 7 Abs 6: ohne Angabe von Gründen (die Stunden über der Schwelle). -/
  | ohneGrund
  /-- § 7 Abs 6 greift nicht; § 6 Abs 2 oder der Vertrag können trotzdem entlasten. -/
  | nachAbs6Nicht
  /-- § 20 Abs 1: § 7 gilt nicht. -/
  | paragraf20
  /-- Über der Schwelle, aber offen, ob ein Fall des § 20 Abs 1 vorliegt. -/
  | paragraf20Offen
  /-- Vor dem 1. September 2018. -/
  | nichtBeantwortet
  deriving DecidableEq, Repr

/-- § 7 Abs 6 Satz 1: Überstunden nach § 7 und § 8 Abs 1 und 2 darf man ohne Angabe von Gründen ablehnen, wenn durch sie die
    Tagesarbeitszeit zehn oder die Wochenarbeitszeit 50 Stunden überschreitet. `tagNachher` und `wocheNachher` sind die Stunden
    einschließlich der verlangten Überstunden. `p20`: Liegt ein Fall des § 20 Abs 1 vor (`paragraf20`)? Dann gilt § 7 nicht.
    @key p7/abs6/satz1 -/
def ablehnung (tag : Datum) (p20 : Wertung) (nachParagraf7Oder8 : Bool) (tagNachher wocheNachher : Nat) : Ablehnung :=
  if Datum.lt tag reformTag then .nichtBeantwortet
  else match p20 with
    | .ja => .paragraf20
    | _ => if nachParagraf7Oder8 && (decide (10 < tagNachher) || decide (50 < wocheNachher)) then
        (if p20 = .nein then .ohneGrund else .paragraf20Offen)
      else .nachAbs6Nicht

/-- § 7 Abs 6 Satz 1: Wie viele der heute verlangten Stunden darf man ohne Angabe von Gründen ablehnen? Nur die über zehn Stunden am
    Tag oder 50 in der Woche (wie `Arbeitszeit.wahlrechtsStunden`). `tagVorher`, `wocheVorher`: Stunden ohne die verlangten. Vor dem
    1. September 2018 und bei offenem § 20 mit Stunden über der Schwelle `none`; im Fall des § 20 Abs 1 null.
    @key p7/abs6/satz1 -/
def ohneGrundAblehnbareStunden (tag : Datum) (p20 : Wertung) (nachParagraf7Oder8 : Bool)
    (tagVorher tagNachher wocheVorher wocheNachher : Nat) : Option Nat :=
  let ueber := max (tagNachher - max tagVorher 10) (wocheNachher - max wocheVorher 50)
  match ablehnung tag p20 nachParagraf7Oder8 tagNachher wocheNachher with
  | .nichtBeantwortet => none
  | .paragraf20 => some 0
  | .paragraf20Offen => if ueber = 0 then some 0 else none
  | .ohneGrund => some ueber
  | .nachAbs6Nicht => some 0

/-- Muss die Arbeitnehmerin oder der Arbeitnehmer die verlangte Stunde über der Schwelle (oder jede darunter) leisten? Voraussetzung ist
    eine Pflicht aus Vertrag, Kollektivvertrag oder Betriebsvereinbarung oder ausnahmsweise ein Betriebsnotstand (RS0051462,
    RS0051419), die Zulässigkeit nach § 6 Abs 2 und kein Ablehnungsrecht nach § 7 Abs 6. `p20`: § 20 Abs 1 liegt vor (`paragraf20`):
    Dann entfallen die Grenzen und das Ablehnungsrecht; die Interessenabwägung des § 6 Abs 2 und die Grundlage der Pflicht bleiben. Ist
    `p20` offen, ist das Ergebnis nur dann entschieden, wenn beide Wege gleich ausgehen. Vor dem 1. September 2018 `offen`. -/
def pflicht (tag : Datum) (p20 : Wertung) (nachParagraf7Oder8 : Bool) (tagNachher wocheNachher : Nat)
    (nachAzgZugelassen interessenEntgegen vertraglich notstand : Wertung) (abgelehnt : Bool) : Wertung :=
  if Datum.lt tag reformTag then .offen
  else
    let normal : Wertung :=
      if ablehnung tag .nein nachParagraf7Oder8 tagNachher wocheNachher = .ohneGrund && abgelehnt then .nein
      else .und (heranziehungZulaessig nachAzgZugelassen interessenEntgegen) (.oder vertraglich notstand)
    let ausnahme : Wertung := .und (heranziehungZulaessig .ja interessenEntgegen) (.oder vertraglich notstand)
    match p20 with
    | .ja => ausnahme
    | .nein => normal
    | .offen => if normal = ausnahme then normal else .offen

/-- § 7 Abs 6 Satz 2: Wer nach Abs 6 ablehnen durfte, darf deswegen nicht benachteiligt werden (Entgelt, Aufstieg, Versetzung). `ja`,
    wenn das Recht bestand (`ablehnung`) und die Benachteiligung wegen der Ablehnung geschieht; sonst sagt der Satz nichts (`offen`).
    @key p7/abs6/satz2 -/
def benachteiligungVerboten (recht : Ablehnung) (wegenDerAblehnung : Wertung) : Wertung :=
  if recht = .ohneGrund ∧ wegenDerAblehnung = .ja then .ja else .offen

/-- § 7 Abs 6 Satz 4 mit § 105 Abs 5 ArbVG sinngemäß: Der Grund (Ablehnung) ist glaubhaft zu machen; ist ein anderes Motiv
    wahrscheinlicher, ist die Klage abzuweisen. Rechnet wie `ArbVG.Kuendigungsanfechtung.motivErfolgreich`.
    @key p7/abs6/satz4 -/
def anfechtungErfolg (glaubhaft anderesMotivWahrscheinlicher : Wertung) : Wertung :=
  .und glaubhaft (ArbVG.Kuendigungsanfechtung.motivErfolgreich
    { monateImBetrieb := 0, brStellung := .keineStellungnahme, motiv := some .anspruchsgeltendmachung,
      anderesMotivWahrscheinlicher := anderesMotivWahrscheinlicher })

/-- Letzter Tag der Anfechtung: zwei Wochen ab Zugang (Lesart), am freien Tag verschoben. -/
def anfechtungEnde (zugang : Datum) : Ende := Regel.zivilrecht.ende (argKalender .offen) (zugang.toTag + 14)

/-- § 7 Abs 6 Satz 3: Wurde man wegen der Ablehnung gekündigt, ist die Klage binnen zwei Wochen ab Zugang rechtzeitig (`ja`); später
    ist es `offen`, weil das Gesetz den Beginn nicht nennt. Zugang vor dem 1. September 2018: `offen`.
    @key p7/abs6/satz3 -/
def anfechtungRechtzeitig (zugang einbringung : Datum) : Wertung :=
  if Datum.lt zugang reformTag then .offen
  else match (anfechtungEnde zugang).rechtzeitig einbringung.toTag with
    | .ja => .ja
    | _ => .offen

/-! ## § 7 Abs 1, 3, 5: Höchstgrenzen bei erhöhtem Arbeitsbedarf -/

/-- § 7 Abs 1 und 3: höchste Tagesarbeitszeit mit Überstunden: zwölf Stunden, mit Arbeitsbereitschaft (§ 5 Abs 1 bis 3) dreizehn.
    Vor dem 1. September 2018 `none`.
    @key p7/abs1/satz3
    @key p7/abs3/satz1
    @key p7/abs3/satz2 -/
def tagHoechst (tag : Datum) (arbeitsbereitschaftZugelassen : Bool) : Option Nat :=
  if Datum.lt tag reformTag then none else some (if arbeitsbereitschaftZugelassen then 13 else 12)

/-- § 7 Abs 1 Satz 2: höchstens zwanzig Überstunden je Woche.
    @key p7/abs1/satz2 -/
def wochenUeberstundenOk (ueberstunden : Nat) : Bool := decide (ueberstunden ≤ 20)

/-- § 7 Abs 1 Satz 1 und 4: Im Durchrechnungszeitraum von 17 Wochen (nach § 9 Abs 4 durch Kollektivvertrag verlängerbar) im
    Durchschnitt höchstens 48 Stunden; rechnet wie `AZG.Arbeitszeit.durchschnittEingehalten`.
    @key p7/abs1/satz1
    @key p7/abs1/satz4 -/
def paragraf7Durchschnitt (wochen : List Nat) (kv26 kv52MitGruenden : Bool) : Bool :=
  Arbeitszeit.durchschnittEingehalten wochen kv26 kv52MitGruenden

/-- § 7: Sind die Überstunden bei erhöhtem Arbeitsbedarf zulässig? Ohne erhöhten Bedarf nicht nach § 7; sonst Tagesgrenze, 20
    Überstunden je Woche, Wochenhöchstzahl 60 (§ 9 Abs 1) und Durchschnitt. Bei Arbeitsbereitschaft mit einem Schnitt über 48 Stunden
    `offen` (§ 9 Abs 5 Z 1, siehe Spannungen). Unmögliche Eingaben (Tag oder Überstunden größer als die Woche) und Tage vor dem
    1. September 2018: `offen`. -/
def nachParagraf7 (tag : Datum) (bedarf : Wertung) (bereitschaft : Bool) (tagesStunden wochenStunden ueberstunden : Nat)
    (wochen : List Nat) (kv26 kv52 : Bool) : Wertung :=
  match tagHoechst tag bereitschaft with
  | none => .offen
  | some hoechst =>
    if wochenStunden < tagesStunden || wochenStunden < ueberstunden then .offen
    else
      let grenzen := decide (tagesStunden ≤ hoechst) && wochenUeberstundenOk ueberstunden && decide (wochenStunden ≤ 60)
      .und bedarf (if paragraf7Durchschnitt wochen kv26 kv52 then .ofBool grenzen
        else if bereitschaft && grenzen then .offen else .nein)

/-- Voraussetzungen der Bewilligung nach § 7 Abs 5. -/
structure Antrag where
  dringendesBeduerfnisNachgewiesen : Wertung
  antragDesArbeitgebers : Bool
  interessenvertretungenGehoert : Bool
  abs1und3Ausgeschoepft : Bool
  /-- Nur für mehr als zwölf Stunden am Tag oder mehr als 60 in der Woche. -/
  oeffentlichesInteresse : Wertung
  deriving DecidableEq, Repr

/-- § 7 Abs 5: Darf das Arbeitsinspektorat die Verlängerung bewilligen? Die Bewilligung selbst ist Ermessen (‚kann‘); ein `ja` heißt:
    Die Voraussetzungen liegen vor. Vor dem 1. September 2018 `offen`.
    @key p7/abs5/satz1
    @key p7/abs5/satz2 -/
def bewilligungMoeglich (tag : Datum) (a : Antrag) (tagesStunden wochenStunden : Nat) : Wertung :=
  if Datum.lt tag reformTag then .offen
  else .und (.und a.dringendesBeduerfnisNachgewiesen
      (.ofBool (a.antragDesArbeitgebers && a.interessenvertretungenGehoert && a.abs1und3Ausgeschoepft)))
    (if 12 < tagesStunden || 60 < wochenStunden then a.oeffentlichesInteresse else .ja)

/-! ## § 8: Vor- und Abschlussarbeiten -/

/-- § 8 Abs 1 lit a bis c. -/
inductive Arbeit where
  | reinigungUndInstandhaltung (ohneStoerungNichtWaehrendBetrieb : Wertung)
  | wiederaufnahmeDesBetriebes
  | abschliessendeKundenbedienung
  | sonstige
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Fällt die Arbeit darunter?
    @key p8/abs1/lita
    @key p8/abs1/litb
    @key p8/abs1/litc -/
def vorUndAbschlussarbeit : Arbeit → Wertung
  | .reinigungUndInstandhaltung w => w
  | .wiederaufnahmeDesBetriebes => .ja
  | .abschliessendeKundenbedienung => .ja
  | .sonstige => .nein

/-- § 8 Abs 1: Die zulässige Dauer (in Minuten) darf um eine halbe Stunde, höchstens bis zwölf Stunden, verlängert werden.
    @key p8/abs1/satz1 -/
def mitVorarbeit (zulaessigMinuten : Nat) : Nat := max zulaessigMinuten (min (zulaessigMinuten + 30) 720)

/-- § 8 Abs 2: Über zwölf Stunden nur, wenn keine Vertretung möglich UND betriebsfremde Hilfe nicht zumutbar ist, in den Fällen des
    Abs 1. Vor dem 1. September 2018 `offen`.
    @key p8/abs2 -/
def ueberZwoelf (tag : Datum) (fall vertretungUnmoeglich fremdeNichtZumutbar : Wertung) : Wertung :=
  if Datum.lt tag reformTag then .offen else .und fall (.und vertretungUnmoeglich fremdeNichtZumutbar)

/-- § 8 Abs 4: Die Arbeitszeit nach § 5a Abs 1 darf um eine halbe Stunde verlängert werden, wenn das zur Arbeitsübergabe unbedingt
    erforderlich ist.
    @key p8/abs4 -/
def uebergabe (arbeitszeitMinuten : Nat) (unbedingtErforderlich : Wertung) : Option Nat :=
  match unbedingtErforderlich with
  | .ja => some (arbeitszeitMinuten + 30)
  | .nein => some arbeitszeitMinuten
  | .offen => none

/-! ## § 9 Abs 2 und 3: Wann die Höchstgrenzen überschritten werden dürfen -/

/-- Die Fälle, die § 9 Abs 2 und 3 aufzählen; `sonstige` ist jede andere Verlängerung. -/
inductive Ueberschreitung where
  | lenker13b
  | verkehr18Abs2
  | erholung5a
  | bedarf7Abs3
  | bedarf7Abs5
  | vorUndAbschluss8Abs2
  | vorUndAbschluss8Abs4
  | schiffsdienst18bAbs6
  | apotheke19aAbs2
  | dekade4c
  | verkehr18Abs3
  | apotheke19aAbs6
  /-- § 20 Abs 1: § 9 gilt nicht (`paragraf20`). -/
  | ausserordentlich20
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Darf die Tagesarbeitszeit zwölf Stunden überschreiten (‚insoweit, als dies nach diesen Bestimmungen zulässig ist‘; wie
    weit, sagt die jeweilige Bestimmung)? Vor dem 1. September 2018 `none`.
    @key p9/abs2 -/
def tagUeberZwoelfMoeglich (tag : Datum) (u : Ueberschreitung) : Option Bool :=
  if Datum.lt tag reformTag then none else some (match u with
    | .lenker13b | .verkehr18Abs2 | .erholung5a | .bedarf7Abs3 | .bedarf7Abs5 | .vorUndAbschluss8Abs2 | .vorUndAbschluss8Abs4
    | .schiffsdienst18bAbs6 | .apotheke19aAbs2 | .ausserordentlich20 => true
    | .dekade4c | .verkehr18Abs3 | .apotheke19aAbs6 | .sonstige => false)

/-- § 9 Abs 3: Darf die Wochenarbeitszeit 60 Stunden überschreiten? Vor dem 1. September 2018 `none`.
    @key p9/abs3 -/
def wocheUeberSechzigMoeglich (tag : Datum) (u : Ueberschreitung) : Option Bool :=
  if Datum.lt tag reformTag then none else some (match u with
    | .dekade4c | .erholung5a | .bedarf7Abs5 | .verkehr18Abs3 | .apotheke19aAbs2 | .apotheke19aAbs6 | .ausserordentlich20 => true
    | .lenker13b | .verkehr18Abs2 | .bedarf7Abs3 | .vorUndAbschluss8Abs2 | .vorUndAbschluss8Abs4 | .schiffsdienst18bAbs6
    | .sonstige => false)

/-! ## § 9 Abs 5: Wann der 48-Stunden-Schnitt nicht gilt -/

/-- Verlängerungsarten des § 9 Abs 5. -/
inductive Verlaengerung where
  | arbeitsbereitschaft
  | besondereErholung
  | lenker13bAbs3
  | apotheke19aAbs2Z4
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 4 und 5: Gilt der Schnitt von 48 Stunden? Nicht bei Verlängerung wegen Arbeitsbereitschaft (§§ 5, 7 Abs 3), besonderen
    Erholungsmöglichkeiten (§§ 5a, 8 Abs 4), § 13b Abs 3 oder § 19a Abs 2 Z 4.
    @key p9/abs4/satz1
    @key p9/abs5/satz1
    @key p9/abs5/z1
    @key p9/abs5/z2
    @key p9/abs5/z3
    @key p9/abs5/z4 -/
def schnitt48Gilt : Verlaengerung → Bool
  | .sonstige => true
  | _ => false

/-! ## § 10 Abs 3 und 4 -/

/-- § 10 Abs 3 Satz 2: Bei Akkord-, Stück- und Gedinglöhnen Normallohn nach dem Durchschnitt der letzten 13 Wochen: Verdienst (Cent) und
    Stunden je Woche; das Ergebnis ist das Paar (Summe Verdienst, Summe Stunden), Normallohn = Verdienst je Stunde. `none`, wenn nicht
    genau 13 Wochen oder keine Stunde.
    @key p10/abs3/satz2 -/
def akkordNormallohn (wochen : List (Nat × Nat)) : Option (Nat × Nat) :=
  let v := (wochen.map Prod.fst).foldl (· + ·) 0
  let s := (wochen.map Prod.snd).foldl (· + ·) 0
  if wochen.length = 13 && 0 < s then some (v, s) else none

/-- § 10 Abs 4 Satz 2: Ist die Wahl (Geld oder Zeit) noch rechtzeitig? Spätestens am Ende des Abrechnungszeitraums; fällt es auf einen
    freien Tag, ist zwischen diesem und dem nächsten Werktag `offen`. Vor dem 1. September 2018 gab es das Wahlrecht nicht in dieser
    Form: `offen`.
    @key p10/abs4/satz2 -/
def wahlRechtzeitig (tag ende : Datum) : Wertung :=
  if Datum.lt tag reformTag then .offen
  else if Datum.le tag ende then .ja
  else match (Regel.zivilrecht.ende (argKalender .offen) ende.toTag).rechtzeitig tag.toTag with
    | .nein => .nein
    | _ => .offen

/-! ## Sätze -/

/-- Befund (§ 7 Abs 6): Ohne Grund ablehnen kann man die Stunden über zehn am Tag oder 50 in der Woche, bei Überstunden nach § 7 oder
    § 8 Abs 1 und 2. -/
theorem azg_ablehnung_schwellen :
    ablehnung ⟨2026, 1, 1⟩ .nein true 11 40 = .ohneGrund ∧ ablehnung ⟨2026, 1, 1⟩ .nein true 10 40 = .nachAbs6Nicht ∧
    ablehnung ⟨2026, 1, 1⟩ .nein true 10 51 = .ohneGrund ∧ ablehnung ⟨2026, 1, 1⟩ .nein true 10 50 = .nachAbs6Nicht ∧
    ablehnung ⟨2026, 1, 1⟩ .nein false 12 60 = .nachAbs6Nicht ∧ ablehnung ⟨2018, 8, 31⟩ .nein true 12 60 = .nichtBeantwortet ∧
    ablehnung ⟨2018, 9, 1⟩ .nein true 12 60 = .ohneGrund ∧ ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 8 11 40 43 = some 1 ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 8 12 48 52 = some 2 ∧ ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 8 10 40 42 = some 0 ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 10 12 40 42 = some 2 ∧ ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 8 9 50 51 = some 1 ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein true 9 10 49 50 = some 0 ∧ ohneGrundAblehnbareStunden ⟨2018, 8, 31⟩ .nein true 8 11 40 43 = none ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .nein false 8 12 40 44 = some 0 := by
  decide

/-- § 6 Abs 2: Was das Gesetz nicht zulässt, muss niemand leisten (RS0111274), außer in einem Fall des § 20 Abs 1. -/
theorem azg_keine_pflicht_wenn_unzulaessig (p : Bool) (t w : Nat) (i v n : Wertung) (a : Bool) :
    pflicht ⟨2026, 1, 1⟩ .nein p t w .nein i v n a = .nein := by
  unfold pflicht
  rw [ite_eq_right (by decide)]
  simp [heranziehungZulaessig, Wertung.und]

/-- Befund (RS0051419): Ohne Pflicht aus Vertrag, Kollektivvertrag oder Betriebsvereinbarung und ohne Notstand besteht keine. -/
theorem azg_ohne_vertrag_keine_pflicht :
    pflicht ⟨2026, 1, 1⟩ .nein true 10 45 .ja .nein .nein .nein false = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 10 45 .ja .nein .ja .nein false = .ja ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 10 45 .ja .nein .nein .ja false = .ja ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 10 45 .ja .ja .ja .nein false = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 11 45 .ja .nein .ja .nein true = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 11 45 .ja .nein .ja .nein false = .ja ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 10 45 .ja .nein .ja .nein true = .ja ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 10 45 .ja .offen .ja .nein false = .offen ∧
    pflicht ⟨2017, 1, 1⟩ .nein true 10 45 .ja .nein .ja .nein false = .offen ∧
    pflicht ⟨2018, 9, 1⟩ .nein true 10 45 .ja .nein .ja .nein false = .ja := by
  decide

/-- Befund (§ 20 Abs 1): Im außergewöhnlichen Fall gibt es das Ablehnungsrecht über zehn Stunden nicht; ohne Grundlage der Pflicht
    bleibt es beim Nein, und bei offenem Fall ist es offen. -/
theorem azg_notfall_ohne_ablehnung :
    pflicht ⟨2026, 1, 1⟩ .ja true 11 45 .nein .nein .ja .nein true = .ja ∧
    pflicht ⟨2026, 1, 1⟩ .nein true 11 45 .ja .nein .ja .nein true = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .ja true 11 45 .ja .nein .nein .nein true = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .ja true 11 45 .ja .ja .ja .nein false = .nein ∧
    pflicht ⟨2026, 1, 1⟩ .offen true 11 45 .ja .nein .ja .nein true = .offen ∧
    pflicht ⟨2026, 1, 1⟩ .offen true 10 45 .ja .nein .ja .nein true = .ja ∧
    ablehnung ⟨2026, 1, 1⟩ .ja true 11 45 = .paragraf20 ∧ ablehnung ⟨2026, 1, 1⟩ .offen true 11 45 = .paragraf20Offen ∧
    ablehnung ⟨2026, 1, 1⟩ .offen true 10 45 = .nachAbs6Nicht ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .ja true 8 12 40 44 = some 0 ∧ ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .offen true 8 12 40 44 = none ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .offen true 8 9 40 41 = some 0 ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .offen true 11 11 40 40 = some 0 ∧
    ohneGrundAblehnbareStunden ⟨2026, 1, 1⟩ .offen true 10 11 40 40 = none ∧
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .ausserordentlich20 = some true ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .ausserordentlich20 = some true := by
  decide

/-- § 20 Abs 1: lit a oder lit b mit allen Zusätzen, immer außergewöhnlich, vorübergehend und unaufschiebbar. -/
theorem azg_paragraf20_voraussetzungen :
    paragraf20 ⟨.ja, .ja, .ja, .ja, .nein, .nein, .nein⟩ = .ja ∧ paragraf20 ⟨.ja, .ja, .ja, .nein, .ja, .ja, .ja⟩ = .ja ∧
    paragraf20 ⟨.ja, .ja, .ja, .nein, .ja, .nein, .ja⟩ = .nein ∧ paragraf20 ⟨.ja, .ja, .ja, .nein, .ja, .ja, .nein⟩ = .nein ∧
    paragraf20 ⟨.ja, .ja, .ja, .nein, .nein, .ja, .ja⟩ = .nein ∧ paragraf20 ⟨.nein, .ja, .ja, .ja, .ja, .ja, .ja⟩ = .nein ∧
    paragraf20 ⟨.ja, .nein, .ja, .ja, .ja, .ja, .ja⟩ = .nein ∧ paragraf20 ⟨.ja, .ja, .nein, .ja, .ja, .ja, .ja⟩ = .nein ∧
    paragraf20 ⟨.offen, .ja, .ja, .ja, .nein, .nein, .nein⟩ = .offen := by
  decide

/-- Befund (§ 7 Abs 1, 3): 12 Stunden am Tag (13 mit Arbeitsbereitschaft), 20 Überstunden und 60 Stunden je Woche, Schnitt 48. -/
theorem azg_paragraf7_grenzen :
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 60 20 [60, 36] false false = .ja ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 13 60 20 [60, 36] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja true 13 60 20 [60, 36] false false = .ja ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja true 14 60 20 [60, 36] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 61 20 [48] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 60 21 [48] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 60 20 [49] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .nein false 9 41 1 [41] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .offen false 9 41 1 [41] false false = .offen ∧
    nachParagraf7 ⟨2017, 1, 1⟩ .ja false 9 41 1 [41] false false = .offen ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 11 1 [11] false false = .offen ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 9 41 42 [41] false false = .offen ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 12 1 [12] false false = .ja ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 9 9 9 [9] false false = .ja ∧
    tagHoechst ⟨2026, 1, 1⟩ false = some 12 ∧ tagHoechst ⟨2026, 1, 1⟩ true = some 13 ∧ tagHoechst ⟨2018, 8, 31⟩ true = none ∧
    wochenUeberstundenOk 20 = true ∧ wochenUeberstundenOk 21 = false := by
  decide

/-- § 9 Abs 5 Z 1 gegen § 7 Abs 1 Satz 1: Bei Arbeitsbereitschaft und einem Schnitt über 48 Stunden ist es offen; sonst gilt die
    Grenze. -/
theorem azg_bereitschaft_schnitt_offen :
    nachParagraf7 ⟨2026, 1, 1⟩ .ja true 12 60 20 [49] false false = .offen ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja true 12 60 20 [48] false false = .ja ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja true 14 60 20 [49] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .nein true 12 60 20 [49] false false = .nein ∧
    nachParagraf7 ⟨2026, 1, 1⟩ .ja false 12 60 20 [49] false false = .nein := by
  decide

/-- Beispiele zu § 7 Abs 5: Alle Voraussetzungen; über zwölf bzw. 60 Stunden nur im öffentlichen Interesse. -/
theorem azg_bewilligung_beispiele :
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, .nein⟩ 12 60 = .ja ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, .nein⟩ 13 60 = .nein ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, .nein⟩ 12 61 = .nein ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, .ja⟩ 14 70 = .ja ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, false, true, true, .ja⟩ 12 60 = .nein ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, true, false, true, .ja⟩ 12 60 = .nein ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.ja, true, true, false, .ja⟩ 12 60 = .nein ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ ⟨.offen, true, true, true, .ja⟩ 12 60 = .offen ∧
    bewilligungMoeglich ⟨2018, 8, 31⟩ ⟨.ja, true, true, true, .ja⟩ 12 60 = .offen ∧
    bewilligungMoeglich ⟨2018, 9, 1⟩ ⟨.ja, true, true, true, .ja⟩ 12 60 = .ja := by
  decide

/-- Befund (§ 9 Abs 2, 3): Die Listen für Tag und Woche sind verschieden; ohne Fall keine Überschreitung. -/
theorem azg_ueberschreitung_listen :
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .lenker13b = some true ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .lenker13b = some false ∧
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .dekade4c = some false ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .dekade4c = some true ∧
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .bedarf7Abs3 = some true ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .bedarf7Abs3 = some false ∧
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .bedarf7Abs5 = some true ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .bedarf7Abs5 = some true ∧
    tagUeberZwoelfMoeglich ⟨2026, 1, 1⟩ .sonstige = some false ∧ wocheUeberSechzigMoeglich ⟨2026, 1, 1⟩ .sonstige = some false ∧
    tagUeberZwoelfMoeglich ⟨2018, 8, 31⟩ .lenker13b = none ∧ wocheUeberSechzigMoeglich ⟨2018, 8, 31⟩ .dekade4c = none ∧
    tagUeberZwoelfMoeglich ⟨2018, 9, 1⟩ .lenker13b = some true ∧ wocheUeberSechzigMoeglich ⟨2018, 9, 1⟩ .dekade4c = some true := by
  decide

/-- Beispiele zu § 8. -/
theorem azg_vorarbeit_beispiele :
    mitVorarbeit 480 = 510 ∧ mitVorarbeit 690 = 720 ∧ mitVorarbeit 700 = 720 ∧ mitVorarbeit 720 = 720 ∧ mitVorarbeit 740 = 740 ∧
    vorUndAbschlussarbeit .sonstige = .nein ∧ vorUndAbschlussarbeit .abschliessendeKundenbedienung = .ja ∧
    vorUndAbschlussarbeit (.reinigungUndInstandhaltung .offen) = .offen ∧
    ueberZwoelf ⟨2026, 1, 1⟩ .ja .ja .ja = .ja ∧ ueberZwoelf ⟨2026, 1, 1⟩ .ja .ja .nein = .nein ∧ ueberZwoelf ⟨2026, 1, 1⟩ .ja .nein .ja = .nein ∧
    ueberZwoelf ⟨2026, 1, 1⟩ .nein .ja .ja = .nein ∧ ueberZwoelf ⟨2018, 8, 31⟩ .ja .ja .ja = .offen ∧ ueberZwoelf ⟨2018, 9, 1⟩ .ja .ja .ja = .ja ∧
    uebergabe 1440 .ja = some 1470 ∧ uebergabe 1440 .nein = some 1440 ∧ uebergabe 1440 .offen = none ∧
    schnitt48Gilt .sonstige = true ∧ schnitt48Gilt .arbeitsbereitschaft = false ∧ schnitt48Gilt .besondereErholung = false ∧
    schnitt48Gilt .lenker13bAbs3 = false ∧ schnitt48Gilt .apotheke19aAbs2Z4 = false := by
  decide

/-- Beispiele zur Anfechtung: Zugang am Freitag, 2. Jänner 2026; der 14. Tag ist der Freitag, 16. Jänner. Zugang am Samstag, 3. Jänner:
    Der 14. Tag ist Samstag, 17. Jänner, verschoben auf Montag, 19. -/
theorem azg_anfechtung_beispiele :
    anfechtungRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 1, 16⟩ = .ja ∧ anfechtungRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 1, 17⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 19⟩ = .ja ∧ anfechtungRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 20⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = .offen ∧ anfechtungRechtzeitig ⟨2018, 8, 31⟩ ⟨2018, 9, 1⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2018, 9, 1⟩ ⟨2018, 9, 1⟩ = .ja ∧
    anfechtungErfolg .ja .nein = .ja ∧ anfechtungErfolg .ja .ja = .nein ∧ anfechtungErfolg .nein .nein = .nein ∧
    anfechtungErfolg .offen .nein = .offen := by
  decide +kernel

/-- § 7 Abs 6 Satz 2: Das Verbot gilt, wenn das Recht bestand und die Benachteiligung deswegen geschieht. -/
theorem azg_benachteiligung :
    benachteiligungVerboten .ohneGrund .ja = .ja ∧ benachteiligungVerboten .ohneGrund .nein = .offen ∧
    benachteiligungVerboten .ohneGrund .offen = .offen ∧ benachteiligungVerboten .nachAbs6Nicht .ja = .offen ∧
    benachteiligungVerboten .paragraf20 .ja = .offen := by
  decide

/-- Beispiele zu § 10 Abs 3 und 4. -/
theorem azg_abgeltung_beispiele :
    akkordNormallohn (List.replicate 13 (80000, 40)) = some (1040000, 520) ∧
    akkordNormallohn (List.replicate 12 (80000, 40)) = none ∧ akkordNormallohn (List.replicate 13 (0, 0)) = none ∧
    wahlRechtzeitig ⟨2026, 1, 30⟩ ⟨2026, 1, 31⟩ = .ja ∧ wahlRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ = .ja ∧
    wahlRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 1, 31⟩ = .offen ∧ wahlRechtzeitig ⟨2026, 2, 3⟩ ⟨2026, 1, 31⟩ = .nein ∧
    wahlRechtzeitig ⟨2018, 8, 31⟩ ⟨2018, 9, 30⟩ = .offen ∧
    wahlRechtzeitig ⟨2018, 9, 1⟩ ⟨2018, 9, 30⟩ = .ja := by
  decide +kernel

/-- § 7 Abs 1 Satz 4 mit § 9 Abs 4: 17 Wochen, mit Kollektivvertrag 26 oder 52; am Stichtag gilt die neue Fassung; § 8 Abs 1 lit b;
    Akkordnormallohn schon bei einer Stunde. -/
theorem azg_durchrechnung_grenzen :
    paragraf7Durchschnitt (List.replicate 20 48) false false = false ∧ paragraf7Durchschnitt (List.replicate 20 48) true false = true ∧
    paragraf7Durchschnitt (List.replicate 30 48) true false = false ∧ paragraf7Durchschnitt (List.replicate 30 48) false true = true ∧
    nachParagraf7 ⟨2018, 9, 1⟩ .ja false 9 41 1 (List.replicate 20 48) true false = .ja ∧
    nachParagraf7 ⟨2018, 9, 1⟩ .ja false 9 41 1 (List.replicate 20 48) false false = .nein ∧
    nachParagraf7 ⟨2018, 9, 1⟩ .ja false 9 41 1 (List.replicate 30 48) false true = .ja ∧
    vorUndAbschlussarbeit .wiederaufnahmeDesBetriebes = .ja ∧
    akkordNormallohn (List.replicate 12 (0, 0) ++ [(100, 1)]) = some (100, 1) := by
  decide +kernel

end AustrianLawLean.AZG.Ueberstunden7
