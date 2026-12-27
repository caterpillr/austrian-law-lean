import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Überstunden: Zulässigkeit, Grenzen, Ablehnung, Vergütung (§§ 6, 7, 8, 9, 10 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 6 (`NOR40090336`), § 7
(`NOR40206200`), § 8 (`NOR40206213`), § 9 (`NOR40206201`), § 10 (`NOR40206202`).

Zum Vergleich gelesen: § 7 in der Fassung vom
1. August 2018 (10 Stunden täglich, fünf Überstunden je Woche und 60 im Jahr, Abs 6a). Die §§ 7, 8, 9 und 10 Abs 4
gelten so ab 1. September 2018 (§ 34 Abs 37, BGBl. I Nr. 53/2018); vorher antwortet dieses Modul nicht.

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

**Wortlautfragen.**
* § 7 Abs 6 gibt ein Ablehnungsrecht über zehn Stunden am Tag oder 50 in der Woche; § 6 Abs 2 verbietet schon vorher jede
  Überstunde, der berücksichtigungswürdige Interessen entgegenstehen. Das Modell führt beides nebeneinander.
* § 7 Abs 6 nennt für die Anfechtung eine Frist von zwei Wochen, aber keinen Beginn. Das Modell nimmt den Zugang der Kündigung an;
  nach dieser Frist bleibt das Ergebnis `offen`.
* § 10 Abs 4 Satz 2 sagt nicht, ob sich das Ende des Abrechnungszeitraums am freien Tag verschiebt: zwischen den beiden Tagen `offen`.

## Befunde

* **Ablehnen ohne Grund erst über zehn oder 50 Stunden (`azg_ablehnung_schwellen`):** Darunter sagt § 7 Abs 6 nichts; Interessen nach
  § 6 Abs 2 oder ein fehlender Vertrag können trotzdem entlasten.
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

/-- Ausgang des Ablehnungsrechts. -/
inductive Ablehnung where
  /-- § 7 Abs 6: ohne Angabe von Gründen. -/
  | ohneGrund
  /-- § 7 Abs 6 greift nicht; § 6 Abs 2 oder der Vertrag können trotzdem entlasten. -/
  | nachAbs6Nicht
  /-- Vor dem 1. September 2018. -/
  | nichtBeantwortet
  deriving DecidableEq, Repr

/-- § 7 Abs 6 Satz 1: Überstunden nach § 7 und § 8 Abs 1 und 2 darf man ohne Angabe von Gründen ablehnen, wenn durch sie die
    Tagesarbeitszeit zehn oder die Wochenarbeitszeit 50 Stunden überschreitet. `tagNachher` und `wocheNachher` sind die Stunden
    einschließlich der verlangten Überstunden.
    @key p7/abs6/satz1 -/
def ablehnung (tag : Datum) (nachParagraf7Oder8 : Bool) (tagNachher wocheNachher : Nat) : Ablehnung :=
  if Datum.lt tag reformTag then .nichtBeantwortet
  else if nachParagraf7Oder8 && (decide (10 < tagNachher) || decide (50 < wocheNachher)) then .ohneGrund
  else .nachAbs6Nicht

/-- Muss die Arbeitnehmerin oder der Arbeitnehmer die Überstunden leisten? Voraussetzung ist eine Pflicht aus Vertrag, Kollektivvertrag
    oder Betriebsvereinbarung oder ausnahmsweise ein Betriebsnotstand (RS0051462, RS0051419), die Zulässigkeit nach § 6 Abs 2 und kein
    Ablehnungsrecht nach § 7 Abs 6. -/
def pflicht (tag : Datum) (nachParagraf7Oder8 : Bool) (tagNachher wocheNachher : Nat)
    (nachAzgZugelassen interessenEntgegen vertraglich notstand : Wertung) (abgelehnt : Bool) : Wertung :=
  match ablehnung tag nachParagraf7Oder8 tagNachher wocheNachher with
  | .nichtBeantwortet => .offen
  | .ohneGrund => if abgelehnt then .nein else
      .und (heranziehungZulaessig nachAzgZugelassen interessenEntgegen) (.oder vertraglich notstand)
  | .nachAbs6Nicht => .und (heranziehungZulaessig nachAzgZugelassen interessenEntgegen) (.oder vertraglich notstand)

/-- § 7 Abs 6 Satz 2: Wer ablehnt, darf deswegen nicht benachteiligt werden (Entgelt, Aufstieg, Versetzung).
    @key p7/abs6/satz2 -/
def benachteiligungVerboten (abgelehntNachAbs6 wegenDerAblehnung : Bool) : Bool := abgelehntNachAbs6 && wegenDerAblehnung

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
    ist es `offen`, weil das Gesetz den Beginn nicht nennt.
    @key p7/abs6/satz3 -/
def anfechtungRechtzeitig (zugang einbringung : Datum) : Wertung :=
  match (anfechtungEnde zugang).rechtzeitig einbringung.toTag with
  | .ja => .ja
  | _ => .offen

/-! ## § 7 Abs 1, 3, 5: Höchstgrenzen bei erhöhtem Arbeitsbedarf -/

/-- § 7 Abs 1 und 3: höchste Tagesarbeitszeit mit Überstunden: zwölf Stunden, mit Arbeitsbereitschaft (§ 5 Abs 1 bis 3) dreizehn.
    @key p7/abs1/satz3
    @key p7/abs3/satz1
    @key p7/abs3/satz2 -/
def tagHoechst (arbeitsbereitschaftZugelassen : Bool) : Nat := if arbeitsbereitschaftZugelassen then 13 else 12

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
    Überstunden je Woche, Wochenhöchstzahl 60 (§ 9 Abs 1) und Durchschnitt; vor dem 1. September 2018 keine Antwort. -/
def nachParagraf7 (tag : Datum) (bedarf : Wertung) (bereitschaft : Bool) (tagesStunden wochenStunden ueberstunden : Nat)
    (wochen : List Nat) (kv26 kv52 : Bool) : Wertung :=
  if Datum.lt tag reformTag then .offen
  else .und bedarf (.ofBool (decide (tagesStunden ≤ tagHoechst bereitschaft) && wochenUeberstundenOk ueberstunden
    && decide (wochenStunden ≤ 60) && paragraf7Durchschnitt wochen kv26 kv52))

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
    Die Voraussetzungen liegen vor.
    @key p7/abs5/satz1
    @key p7/abs5/satz2 -/
def bewilligungMoeglich (a : Antrag) (tagesStunden wochenStunden : Nat) : Wertung :=
  .und (.und a.dringendesBeduerfnisNachgewiesen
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
    Abs 1.
    @key p8/abs2 -/
def ueberZwoelf (fall vertretungUnmoeglich fremdeNichtZumutbar : Wertung) : Wertung :=
  .und fall (.und vertretungUnmoeglich fremdeNichtZumutbar)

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
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Darf die Tagesarbeitszeit zwölf Stunden überschreiten (‚insoweit, als dies nach diesen Bestimmungen zulässig ist‘; wie
    weit, sagt die jeweilige Bestimmung)?
    @key p9/abs2 -/
def tagUeberZwoelfMoeglich : Ueberschreitung → Bool
  | .lenker13b | .verkehr18Abs2 | .erholung5a | .bedarf7Abs3 | .bedarf7Abs5 | .vorUndAbschluss8Abs2 | .vorUndAbschluss8Abs4
  | .schiffsdienst18bAbs6 | .apotheke19aAbs2 => true
  | .dekade4c | .verkehr18Abs3 | .apotheke19aAbs6 | .sonstige => false

/-- § 9 Abs 3: Darf die Wochenarbeitszeit 60 Stunden überschreiten?
    @key p9/abs3 -/
def wocheUeberSechzigMoeglich : Ueberschreitung → Bool
  | .dekade4c | .erholung5a | .bedarf7Abs5 | .verkehr18Abs3 | .apotheke19aAbs2 | .apotheke19aAbs6 => true
  | .lenker13b | .verkehr18Abs2 | .bedarf7Abs3 | .vorUndAbschluss8Abs2 | .vorUndAbschluss8Abs4 | .schiffsdienst18bAbs6
  | .sonstige => false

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
    freien Tag, ist zwischen diesem und dem nächsten Werktag `offen`.
    @key p10/abs4/satz2 -/
def wahlRechtzeitig (tag ende : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else match (Regel.zivilrecht.ende (argKalender .offen) ende.toTag).rechtzeitig tag.toTag with
    | .nein => .nein
    | _ => .offen

/-! ## Sätze -/

/-- Befund (§ 7 Abs 6): Ohne Grund ablehnen kann man genau über zehn Stunden am Tag oder 50 in der Woche, bei Überstunden nach § 7 oder
    § 8 Abs 1 und 2. -/
theorem azg_ablehnung_schwellen :
    ablehnung ⟨2026, 1, 1⟩ true 11 40 = .ohneGrund ∧ ablehnung ⟨2026, 1, 1⟩ true 10 40 = .nachAbs6Nicht ∧
    ablehnung ⟨2026, 1, 1⟩ true 10 51 = .ohneGrund ∧ ablehnung ⟨2026, 1, 1⟩ true 10 50 = .nachAbs6Nicht ∧
    ablehnung ⟨2026, 1, 1⟩ false 12 60 = .nachAbs6Nicht ∧ ablehnung ⟨2018, 8, 31⟩ true 12 60 = .nichtBeantwortet ∧
    ablehnung ⟨2018, 9, 1⟩ true 12 60 = .ohneGrund := by
  decide

/-- Befund (§ 6 Abs 2, RS0111274): Was das Gesetz nicht zulässt, muss niemand leisten. -/
theorem azg_keine_pflicht_wenn_unzulaessig (p : Bool) (t w : Nat) (i v n : Wertung) (a : Bool) :
    pflicht ⟨2026, 1, 1⟩ p t w .nein i v n a = .nein := by
  have h : ablehnung ⟨2026, 1, 1⟩ p t w ≠ .nichtBeantwortet := by
    unfold ablehnung
    rw [ite_eq_right (by decide)]
    split <;> decide
  unfold pflicht
  cases hab : ablehnung ⟨2026, 1, 1⟩ p t w
  · cases a <;> simp [heranziehungZulaessig, Wertung.und]
  · simp [heranziehungZulaessig, Wertung.und]
  · exact absurd hab h

/-- Befund (RS0051419): Ohne Pflicht aus Vertrag, Kollektivvertrag oder Betriebsvereinbarung und ohne Notstand besteht keine. -/
theorem azg_ohne_vertrag_keine_pflicht :
    pflicht ⟨2026, 1, 1⟩ true 10 45 .ja .nein .nein .nein false = .nein ∧
    pflicht ⟨2026, 1, 1⟩ true 10 45 .ja .nein .ja .nein false = .ja ∧
    pflicht ⟨2026, 1, 1⟩ true 10 45 .ja .nein .nein .ja false = .ja ∧
    pflicht ⟨2026, 1, 1⟩ true 10 45 .ja .ja .ja .nein false = .nein ∧
    pflicht ⟨2026, 1, 1⟩ true 11 45 .ja .nein .ja .nein true = .nein ∧
    pflicht ⟨2026, 1, 1⟩ true 11 45 .ja .nein .ja .nein false = .ja ∧
    pflicht ⟨2026, 1, 1⟩ true 10 45 .ja .nein .ja .nein true = .ja ∧
    pflicht ⟨2026, 1, 1⟩ true 10 45 .ja .offen .ja .nein false = .offen ∧
    pflicht ⟨2017, 1, 1⟩ true 10 45 .ja .nein .ja .nein false = .offen := by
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
    wochenUeberstundenOk 20 = true ∧ wochenUeberstundenOk 21 = false := by
  decide

/-- Beispiele zu § 7 Abs 5: Alle Voraussetzungen; über zwölf bzw. 60 Stunden nur im öffentlichen Interesse. -/
theorem azg_bewilligung_beispiele :
    bewilligungMoeglich ⟨.ja, true, true, true, .nein⟩ 12 60 = .ja ∧
    bewilligungMoeglich ⟨.ja, true, true, true, .nein⟩ 13 60 = .nein ∧
    bewilligungMoeglich ⟨.ja, true, true, true, .nein⟩ 12 61 = .nein ∧
    bewilligungMoeglich ⟨.ja, true, true, true, .ja⟩ 14 70 = .ja ∧
    bewilligungMoeglich ⟨.ja, false, true, true, .ja⟩ 12 60 = .nein ∧
    bewilligungMoeglich ⟨.ja, true, false, true, .ja⟩ 12 60 = .nein ∧
    bewilligungMoeglich ⟨.ja, true, true, false, .ja⟩ 12 60 = .nein ∧
    bewilligungMoeglich ⟨.offen, true, true, true, .ja⟩ 12 60 = .offen := by
  decide

/-- Befund (§ 9 Abs 2, 3): Die Listen für Tag und Woche sind verschieden; ohne Fall keine Überschreitung. -/
theorem azg_ueberschreitung_listen :
    tagUeberZwoelfMoeglich .lenker13b = true ∧ wocheUeberSechzigMoeglich .lenker13b = false ∧
    tagUeberZwoelfMoeglich .dekade4c = false ∧ wocheUeberSechzigMoeglich .dekade4c = true ∧
    tagUeberZwoelfMoeglich .bedarf7Abs3 = true ∧ wocheUeberSechzigMoeglich .bedarf7Abs3 = false ∧
    tagUeberZwoelfMoeglich .bedarf7Abs5 = true ∧ wocheUeberSechzigMoeglich .bedarf7Abs5 = true ∧
    tagUeberZwoelfMoeglich .sonstige = false ∧ wocheUeberSechzigMoeglich .sonstige = false := by
  decide

/-- Beispiele zu § 8. -/
theorem azg_vorarbeit_beispiele :
    mitVorarbeit 480 = 510 ∧ mitVorarbeit 690 = 720 ∧ mitVorarbeit 700 = 720 ∧ mitVorarbeit 720 = 720 ∧ mitVorarbeit 740 = 740 ∧
    vorUndAbschlussarbeit .sonstige = .nein ∧ vorUndAbschlussarbeit .abschliessendeKundenbedienung = .ja ∧
    vorUndAbschlussarbeit (.reinigungUndInstandhaltung .offen) = .offen ∧
    ueberZwoelf .ja .ja .ja = .ja ∧ ueberZwoelf .ja .ja .nein = .nein ∧ ueberZwoelf .ja .nein .ja = .nein ∧
    ueberZwoelf .nein .ja .ja = .nein ∧
    uebergabe 1440 .ja = some 1470 ∧ uebergabe 1440 .nein = some 1440 ∧ uebergabe 1440 .offen = none ∧
    schnitt48Gilt .sonstige = true ∧ schnitt48Gilt .arbeitsbereitschaft = false ∧ schnitt48Gilt .besondereErholung = false ∧
    schnitt48Gilt .lenker13bAbs3 = false ∧ schnitt48Gilt .apotheke19aAbs2Z4 = false := by
  decide

/-- Beispiele zur Anfechtung: Zugang am Freitag, 2. Jänner 2026; der 14. Tag ist der Freitag, 16. Jänner. Zugang am Samstag, 3. Jänner:
    Der 14. Tag ist Samstag, 17. Jänner, verschoben auf Montag, 19. -/
theorem azg_anfechtung_beispiele :
    anfechtungRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 1, 16⟩ = .ja ∧ anfechtungRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 1, 17⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 19⟩ = .ja ∧ anfechtungRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 1, 20⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = .offen ∧
    anfechtungErfolg .ja .nein = .ja ∧ anfechtungErfolg .ja .ja = .nein ∧ anfechtungErfolg .nein .nein = .nein ∧
    anfechtungErfolg .offen .nein = .offen ∧
    benachteiligungVerboten true true = true ∧ benachteiligungVerboten true false = false ∧
    benachteiligungVerboten false true = false := by
  decide +kernel

/-- Beispiele zu § 10 Abs 3 und 4. -/
theorem azg_abgeltung_beispiele :
    akkordNormallohn (List.replicate 13 (80000, 40)) = some (1040000, 520) ∧
    akkordNormallohn (List.replicate 12 (80000, 40)) = none ∧ akkordNormallohn (List.replicate 13 (0, 0)) = none ∧
    wahlRechtzeitig ⟨2026, 1, 30⟩ ⟨2026, 1, 31⟩ = .ja ∧ wahlRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ = .ja ∧
    wahlRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 1, 31⟩ = .offen ∧ wahlRechtzeitig ⟨2026, 2, 3⟩ ⟨2026, 1, 31⟩ = .nein := by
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
