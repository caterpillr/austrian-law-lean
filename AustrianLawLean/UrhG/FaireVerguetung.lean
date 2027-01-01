import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: faire Vergütung, Nachforderung, Auskunft, Unabdingbarkeit (§§ 37b bis 37g UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 37b (`NOR40241401`), § 37c (`NOR40241402`), § 37d (`NOR40241403`), § 37e (`NOR40241404`), § 37f (`NOR40241405`), § 37g (`NOR40241406`).

Zitate:
* **§ 37b UrhG:**
  * § 37b Abs 1 Satz 1: „Das Urheberrecht schützt den Urheber in seinen geistigen und persönlichen Beziehungen zum Werk und in der Nutzung des Werkes.“
  * § 37b Abs 1 Satz 2: „Es dient zugleich der Sicherung einer angemessenen Vergütung für die Nutzung des Werkes.“
  * § 37b Abs 2 Satz 1: „Der Urheber, der einem anderen das ausschließliche Recht eingeräumt hat, das Werk auf einzelne oder alle nach den §§ 14 bis 18a ihm vorbehaltenen Verwertungsarten zu benutzen, oder der eine solche Nutzung gestattet hat, soll dafür eine angemessene und verhältnismäßige Vergütung erhalten.“
  * § 37b Abs 2 Satz 2: „Dies steht der Vereinbarung von pauschalen Vergütungen nicht entgegen, soweit dabei der wirtschaftliche Wert der betroffenen Rechte, der Beitrag des Urhebers zu dem Werk oder der Verbindung mehrerer Werke und die branchenüblichen und redlichen Marktgegebenheiten berücksichtigt werden.“
  * § 37b Abs 2 Satz 3: „Sofern der Urheber nicht bereits anderweitig über seine Rechte verfügt hat, hindert diese Bestimmung ihn nicht daran zu gestatten, das Werk auf einzelne oder alle nach den §§ 14 bis 18a ihm vorbehaltenen Verwertungsarten unentgeltlich zu benutzen.“
  * § 37b Abs 3: „Eine Vergütung ist angemessen, wenn sie im Zeitpunkt des Vertragsabschlusses dem entspricht, was im Geschäftsverkehr unter Berücksichtigung aller Umstände für die eingeräumten Nutzungsmöglichkeiten üblicher und redlicher Weise zu leisten ist.“
  * § 37b Abs 4 Satz 1: „Entspricht die Vergütung zum Zeitpunkt des Vertragsabschlusses einer Vergütungsregel in einem Kollektivvertrag, so gilt sie für diese Berufsgruppe als angemessen.“
  * § 37b Abs 4 Satz 2: „Dies gilt auch für die Vergütung aufgrund einer Vergütungsregel, auf die sich repräsentative Vereinigungen von Urhebern und Werknutzern geeinigt haben.“
  * § 37b Abs 4 Satz 3: „Regeln in Kollektivverträgen gehen anderen Regeln, insbesondere solchen, auf die sich repräsentative Vereinigungen von Urhebern und Werknutzern geeinigt haben, vor.“
  * § 37b Abs 4 Satz 4: „Eine Vereinigung ist repräsentativ, wenn ihr Wirkungsbereich das gesamte Bundesgebiet umfasst und die Mitgliederzahl der Vereinigung die weitaus überwiegende Mehrheit der Mitglieder der betroffenen Berufsgruppe umfasst.“
  * § 37b Abs 4 Satz 5: „Vereinbarungen über Vergütungsregeln dürfen erst dann getroffen werden, wenn die Repräsentativität einer Vereinigung durch die Aufsichtsbehörde für Verwertungsgesellschaften (§ 83 VerwGesG 2016) rechtskräftig festgestellt wurde. Art. 101 und 102 AEUV sowie § 1 des Kartellgesetzes 2005, BGBl. I Nr. 61/2005, bleiben unberührt.“
  * § 37b Abs 5 Satz 1: „Die Aufsichtsbehörde für Verwertungsgesellschaften (§ 83 VerwGesG 2016) hat die Repräsentativität gemäß Abs. 4 auf Antrag und sofern die Voraussetzungen erfüllt werden, festzustellen.“
  * § 37b Abs 5 Satz 2: „Im Antrag ist jedenfalls darzulegen, für welche Berufsgruppe der Antragsteller Vereinbarungen gemäß Abs. 4 abzuschließen beabsichtigt.“
  * § 37b Abs 5 Satz 3: „Auf das Verfahren ist das Allgemeine Verwaltungsverfahrensgesetz 1991, BGBl. Nr. 51/1991, anzuwenden.“
  * § 37b Abs 5 Satz 4: „Vor der Zuerkennung der Repräsentativität sind betroffene Berufsgruppen zu hören.“
  * § 37b Abs 5 Satz 5: „Die Repräsentativität kann jederzeit aus wichtigem Grund aberkannt werden; ein solcher Grund ist es insbesondere, wenn die Anzahl der vertretenen Mitglieder nicht mehr ausreichend repräsentativ ist oder die Vereinigung die ihr obliegenden Verpflichtungen nicht ausreichend wahrnimmt oder gröblich verletzt.“
  * § 37b Abs 5 Satz 6: „Über Beschwerden gegen Bescheide der Aufsichtsbehörde für Verwertungsgesellschaften (§ 83 VerwGesG 2016) entscheidet das Bundesverwaltungsgericht.“
  * § 37b Abs 6 Satz 1: „Kommt eine Einigung über gemeinsame Vergütungsregeln nicht zustande, so kann jeder der Beteiligten beim Schlichtungsausschuss (§ 82 VerwGesG 2016) Vertragshilfe beantragen.“
  * § 37b Abs 6 Satz 2: „Der Schlichtungsausschuss kann den Parteien Vorschläge unterbreiten.“
* **§ 37c UrhG:**
  * § 37c Abs 1 Satz 1: „Der Urheber hat gegenüber demjenigen, dem er eine Werknutzungsbewilligung erteilt oder ein Werknutzungsrecht eingeräumt hat, Anspruch auf eine zusätzliche, angemessene und faire Vergütung, wenn sich die ursprünglich vereinbarte Vergütung im Vergleich zu sämtlichen späteren einschlägigen Einnahmen aus der Verwertung des Werks als eindeutig unverhältnismäßig niedrig erweist.“
  * § 37c Abs 1 Satz 2: „Wird die Werknutzungsbewilligung oder das Werknutzungsrecht übertragen, haftet der Erwerber dem Urheber nach Maßgabe des vorstehenden Satzes unmittelbar.“
  * § 37c Abs 1 Satz 3: „Die Haftung des Veräußerers entfällt.“
  * § 37c Abs 2: „Der Urheber hat keinen Anspruch nach Abs. 1, soweit die Vergütung nach einer Vergütungsregel nach § 37b Abs. 4 oder einem Kollektivvertrag bestimmt worden ist und diese ausdrücklich eine weitere angemessene Vergütung für den Fall des Abs. 1 vorsieht.“
  * § 37c Abs 3: „§ 34 VerwGesG 2016 bleibt unberührt.“
* **§ 37d UrhG:**
  * § 37d Abs 1 Satz 1: „Wer aufgrund einer Werknutzungsbewilligung oder eines Werknutzungsrechts als Vertragspartner des Urhebers ein Werk entgeltlich nutzt, hat dem Urheber einmal jährlich für das vergangene Jahr und unter Berücksichtigung der branchenspezifischen Besonderheiten aktuelle, einschlägige und umfassende Auskunft über die Verwertung seines Werks, vor allem über die Art der Verwertung, die erzielten Einnahmen und fälligen Forderungen, zu erteilen.“
  * § 37d Abs 1 Satz 2: „Die Auskunft kann auch durch digitale Bereitstellung erfolgen.“
  * § 37d Abs 2 Satz 1: „Diese Verpflichtung besteht nicht, wenn“
  * § 37d Abs 2 Z 1: „der Urheber einen lediglich nachrangigen Beitrag zu einem Werk, einem Produkt oder einer Dienstleistung erbracht hat; nachrangig ist ein Beitrag insbesondere dann, wenn er den Gesamteindruck eines Werkes oder die Beschaffenheit eines Produktes oder einer Dienstleistung wenig prägt, etwa, weil er nicht zum typischen Inhalt eines Werkes, eines Produktes oder einer Dienstleistung gehört, es sei denn, der Urheber macht glaubhaft, dass er die Auskunft zur Ausübung seines Anspruchs nach § 37c benötigt, oder“
  * § 37d Abs 2 Z 2: „die Inanspruchnahme des Vertragspartners aus anderen Gründen unverhältnismäßig ist.“
  * § 37d Abs 3: „Wenn der Verwaltungsaufwand im Verhältnis zu den durch die Verwertung des Werkes erzielten Einnahmen unverhältnismäßig hoch ist, ist der Anspruch auf die Arten und den Umfang der Informationen beschränkt, deren Bereitstellung in derartigen Fällen nach billigem Ermessen erwartet werden kann.“
  * § 37d Abs 4 Satz 1: „Hat der Vertragspartner des Urhebers Werknutzungsrechte übertragen oder anderen Werknutzungsbewilligungen erteilt, so kann der Urheber Auskunft auch von denjenigen Dritten verlangen, die diese Nutzungsrechte ausüben, soweit der Vertragspartner des Urhebers nicht über alle notwendigen Informationen verfügt, um dem Urheber Auskunft zu erteilen.“
  * § 37d Abs 4 Satz 2: „Der Vertragspartner des Urhebers hat diesem gegenüber zu diesem Zweck die Identität des Dritten offen zu legen.“
  * § 37d Abs 5: „Der Urheber und sein Vertragspartner können vereinbaren, dass der Urheber die übermittelten Auskünfte vertraulich behandelt, soweit dies den Urheber nicht daran hindert, die Auskünfte für die Ausübung seiner Rechte nach diesem Gesetz zu nutzen.“
  * § 37d Abs 6: „Für Verwertungsgesellschaften gilt § 41 VerwGesG 2016.“
* **§ 37e UrhG:**
  * § 37e Satz 1: „In Streitigkeiten zwischen Urhebern, ihren Vertragspartnern oder Dritten über die Ansprüche nach den §§ 37c und 37d kann der Schlichtungsausschuss (§ 82 VerwGesG 2016) als Vermittler angerufen werden.“
  * § 37e Satz 2: „Die Streitteile können sich auch durch repräsentative Vereinigungen (§ 37b Abs. 4) vertreten lassen.“
* **§ 37f UrhG:**
  * § 37f Abs 1 Satz 1: „Auf die Ansprüche nach § 37c und § 37d und die Vermittlung nach § 37e oder eine andere Form der alternativen Streitbeilegung kann im Voraus nicht verzichtet werden.“
  * § 37f Abs 1 Satz 2: „Diese Bestimmungen finden zwingend Anwendung, wenn auf den Nutzungsvertrag mangels einer Rechtswahl österreichisches Recht anzuwenden ist.“
  * § 37f Abs 1 Satz 3: „An die Stelle des von den Parteien gewählten anwendbaren Rechts treten die Ansprüche nach § 37c und § 37d und die Vermittlung nach § 37e, wenn das von den Parteien gewählte Recht nicht das Recht eines anderen Mitgliedstaats der Europäischen Union oder eines anderen Vertragsstaats des Übereinkommens über den Europäischen Wirtschaftsraum ist und alle anderen Elemente des vertragsgegenständlichen Sachverhalts zum Zeitpunkt der Rechtswahl in einem solchen Staat gelegen sind.“
  * § 37f Abs 2: „Die Anwartschaft auf den Anspruch nach § 37c unterliegt nicht der Zwangsvollstreckung; eine Verfügung über die Anwartschaft ist unwirksam.“
* **§ 37g UrhG:**
  * § 37g: „Die §§ 24a, 31a, 37b bis 37f gelten nicht für Urheber von Computerprogrammen im Sinn des § 40a.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur`: §§ 37b bis 37g keine Treffer.

## Zeitliche Geltung

§§ 37b bis 37f, 37g gelten seit 1. Jänner 2022, § 37d seit 7. Juni 2022 (§ 116 Abs 13 und 16). § 37b gilt nur für Verträge ab 2022; §§ 37c, 37d, 37f und 37g auch für ältere Verträge bei Nutzungen danach
(§ 116 Abs 16 Satz 2).

## Computerprogramme

§ 37g nimmt die Urheber von Computerprogrammen von §§ 37b bis 37f aus. Die Funktionen führen das als Eingabe `computerprogramm`: Bei Programmen sagt die Regel nichts (`offen`) oder gibt keinen
Anspruch.

## Nicht modelliert

* Wertungen wie angemessen, eindeutig unverhältnismäßig, nachrangig und unverhältnismäßig sind Eingaben.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37b–37g UrhG | `urhg_angemessen_beispiele`, `urhg_nachverguetung_beispiele`, `urhg_auskunft_beispiele_37d`

namespace AustrianLawLean.UrhG.FaireVerguetung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-! ## Angemessene Vergütung (§ 37b) -/

/-- § 37g: Für Urheber von Computerprogrammen gilt die Regel nicht; dann sagt sie nichts (`offen`). -/
def beiProgrammOffen (computerprogramm ergebnis : Wertung) : Wertung :=
  match computerprogramm with
  | .nein => ergebnis
  | _ => offen

/-- § 37b Abs 2 Satz 2: Steht die Regel einer Pauschale entgegen? Nein, soweit wirtschaftlicher Wert, Beitrag des Urhebers und redliche Marktgegebenheiten berücksichtigt sind (`ja`: Pauschale
    zulässig). Sonst sagt der Satz nicht, dass die Pauschale unzulässig wäre (`offen`).
    @nicht-modelliert p37b/abs1/satz1: Zweck des Urheberrechts, ohne eigene Rechtsfolge.
    @nicht-modelliert p37b/abs1/satz2: Zweck des Urheberrechts, ohne eigene Rechtsfolge.
    @nicht-modelliert p37b/abs2/satz1: Programmsatz („soll erhalten“); der Anspruch folgt aus §§ 37c und 37d.
    @key 10001848/p37b/abs2/satz2 -/
def pauschaleSteht (wertBeruecksichtigt beitragBeruecksichtigt marktgegebenheitenBeruecksichtigt computerprogramm : Wertung) : Wertung :=
  beiProgrammOffen computerprogramm (match und wertBeruecksichtigt (und beitragBeruecksichtigt marktgegebenheitenBeruecksichtigt) with
  | .ja => ja
  | _ => offen)

/-- § 37b Abs 2 Satz 3: Darf der Urheber die Nutzung unentgeltlich gestatten? Ja, wenn er noch nicht anderweitig darüber verfügt hat; sonst sagt der Satz nichts.
    @key 10001848/p37b/abs2/satz3 -/
def gratisErlaubt (bereitsVerfuegt computerprogramm : Wertung) : Wertung :=
  beiProgrammOffen computerprogramm (match bereitsVerfuegt with
  | .nein => ja
  | _ => offen)

/-- Was ein Kollektivvertrag zur Vergütung sagt. -/
inductive Kollektivvertrag where
  | keine
  | entsprochen
  | abgewichen
  | offen
  deriving DecidableEq, Repr

/-- § 37b Abs 3 und 4 Satz 1 bis 3: Ist die Vergütung angemessen? Entspricht sie beim Abschluss einer Regel im Kollektivvertrag, gilt sie als angemessen; sonst, ohne Regel im
    Kollektivvertrag, wenn sie einer gemeinsamen Vergütungsregel repräsentativer Vereinigungen entspricht. In allen anderen Fällen zählt, was im Geschäftsverkehr üblich und redlich
    zu leisten ist (Wertung). Gilt für Verträge ab 2022, der Zeitpunkt ist der Vertragsabschluss.
    @key 10001848/p37b/abs3
    @key 10001848/p37b/abs4/satz1
    @key 10001848/p37b/abs4/satz2
    @key 10001848/p37b/abs4/satz3 -/
def angemessen (vertragstag : Datum) (kv : Kollektivvertrag) (entsprichtGemeinsamerRegel ueblichUndRedlich computerprogramm : Wertung) : Wertung :=
  beiProgrammOffen computerprogramm (if (Datum.mk 2022 1 1).toTag ≤ vertragstag.toTag then
    match kv with
    | .entsprochen => ja
    | .keine => if entsprichtGemeinsamerRegel = ja then ja else ueblichUndRedlich
    | .abgewichen => ueblichUndRedlich
    | .offen => if ueblichUndRedlich = ja then ja else offen
  else offen)

theorem urhg_angemessen_beispiele :
    angemessen ⟨2027, 1, 1⟩ .entsprochen nein nein nein = ja ∧ angemessen ⟨2027, 1, 1⟩ .keine ja nein nein = ja ∧ angemessen ⟨2027, 1, 1⟩ .keine nein nein nein = nein ∧
    angemessen ⟨2027, 1, 1⟩ .keine offen ja nein = ja ∧ angemessen ⟨2027, 1, 1⟩ .abgewichen ja nein nein = nein ∧ angemessen ⟨2027, 1, 1⟩ .offen nein nein nein = offen ∧
    angemessen ⟨2027, 1, 1⟩ .offen nein ja nein = ja ∧ angemessen ⟨2022, 1, 1⟩ .entsprochen nein nein nein = ja ∧ angemessen ⟨2021, 12, 31⟩ .entsprochen nein nein nein = offen ∧
    angemessen ⟨2027, 1, 1⟩ .keine nein nein ja = offen ∧ angemessen ⟨2027, 1, 1⟩ .entsprochen nein nein offen = offen ∧
    pauschaleSteht ja ja ja nein = ja ∧ pauschaleSteht nein ja ja nein = offen ∧ pauschaleSteht ja nein ja nein = offen ∧ pauschaleSteht ja ja nein nein = offen ∧
    pauschaleSteht ja ja ja ja = offen ∧ gratisErlaubt nein nein = ja ∧ gratisErlaubt ja nein = offen ∧ gratisErlaubt nein ja = offen := by decide

/-- § 37b Abs 4 Satz 4: Ist eine Vereinigung repräsentativ? Wenn ihr Wirkungsbereich das ganze Bundesgebiet umfasst und ihre Mitglieder die weitaus überwiegende Mehrheit der Berufsgruppe.
    @key 10001848/p37b/abs4/satz4 -/
def repraesentativ (bundesweit weitausUeberwiegendeMehrheit : Wertung) : Wertung := und bundesweit weitausUeberwiegendeMehrheit

/-- § 37b Abs 4 Satz 5: Darf eine Vergütungsregel schon vereinbart werden? Nicht, solange die Aufsichtsbehörde die Repräsentativität nicht rechtskräftig festgestellt hat; die Feststellung
    allein erlaubt noch nichts (Kartellrecht bleibt unberührt).
    @key 10001848/p37b/abs4/satz5
    @nicht-modelliert p37b/abs5/satz1: Verfahren vor der Aufsichtsbehörde für Verwertungsgesellschaften.
    @nicht-modelliert p37b/abs5/satz2: Inhalt des Antrags.
    @nicht-modelliert p37b/abs5/satz3: Verfahrensrecht (AVG).
    @nicht-modelliert p37b/abs5/satz4: Anhörung im Verfahren.
    @nicht-modelliert p37b/abs5/satz5: Aberkennung durch die Behörde.
    @nicht-modelliert p37b/abs5/satz6: Beschwerde an das Bundesverwaltungsgericht.
    @nicht-modelliert p37b/abs6/satz1: Vertragshilfe, wenn sich die Vereinigungen nicht einigen; Verfahren zwischen Verbänden.
    @nicht-modelliert p37b/abs6/satz2: Der Ausschuss kann Vorschläge machen. -/
def abschlussGesperrt (rechtskraeftigFestgestellt : Wertung) : Anspruchsfolge := ausgeschlossenWenn (nicht rechtskraeftigFestgestellt)

theorem urhg_repraesentativ_beispiele :
    repraesentativ ja ja = ja ∧ repraesentativ ja nein = nein ∧ repraesentativ nein ja = nein ∧ abschlussGesperrt nein = .ausgeschlossen ∧ abschlussGesperrt ja = .nichtAusDieser := by decide

/-! ## Nachforderung (§ 37c) -/

/-- § 37c Abs 1 Satz 1 und Abs 2, § 37g, § 116 Abs 16 Satz 2: Kann der Urheber eine zusätzliche Vergütung verlangen? Wenn er eine Bewilligung oder ein Werknutzungsrecht eingeräumt hat und die
    vereinbarte Vergütung im Vergleich zu allen späteren einschlägigen Einnahmen eindeutig unverhältnismäßig niedrig ist. Keinen Anspruch hat er, wenn die Vergütung nach einer Vergütungsregel
    oder einem Kollektivvertrag **bestimmt worden ist**, der für diesen Fall ausdrücklich eine weitere Vergütung vorsieht (`nachRegelMitWeitererVerguetungBestimmt`), und bei Computerprogrammen. Wer nach
    Übertragung schuldet, rechnet `UrhG.Werknutzungsrechte.haftet`. Für Verträge vor 2022 gilt das für Nutzungen ab 2022;
    `nutzungstag` ist der Tag der Nutzung.
    @key 10001848/p37c/abs1/satz1
    @key 10001848/p37c/abs2
    @nicht-modelliert p37c/abs3: § 34 VerwGesG bleibt unberührt; Recht der Verwertungsgesellschaften.
    * @key 10001848/p116/abs16/satz2 -/
def nachverguetung (nutzungstag : Datum) (rechtEingeraeumt eindeutigUnverhaeltnismaessig nachRegelMitWeitererVerguetungBestimmt computerprogramm : Wertung) : Anspruchsfolge :=
  if (Datum.mk 2022 1 1).toTag ≤ nutzungstag.toTag then
    match oder nachRegelMitWeitererVerguetungBestimmt computerprogramm with
    | .ja => .ausgeschlossen
    | x => folgtWenn (und rechtEingeraeumt (und eindeutigUnverhaeltnismaessig (nicht x)))
  else .nichtAusDieser

theorem urhg_nachverguetung_beispiele :
    nachverguetung ⟨2027, 1, 1⟩ ja ja nein nein = .besteht ∧ nachverguetung ⟨2027, 1, 1⟩ ja nein nein nein = .nichtAusDieser ∧ nachverguetung ⟨2027, 1, 1⟩ nein ja nein nein = .nichtAusDieser ∧
    nachverguetung ⟨2027, 1, 1⟩ ja ja ja nein = .ausgeschlossen ∧ nachverguetung ⟨2027, 1, 1⟩ ja ja nein ja = .ausgeschlossen ∧ nachverguetung ⟨2027, 1, 1⟩ ja ja offen nein = .offen ∧
    nachverguetung ⟨2022, 1, 1⟩ ja ja nein nein = .besteht ∧ nachverguetung ⟨2021, 12, 31⟩ ja ja nein nein = .nichtAusDieser := by decide

/-! ## Auskunft (§ 37d) -/

/-- § 37d Abs 1 bis 2, § 37g, § 116 Abs 16 Satz 2 und 3: Schuldet der Vertragspartner dem Urheber am Tag `auskunftstag` die jährliche Auskunft? Wer das Werk aufgrund einer Bewilligung oder eines
    Werknutzungsrechts entgeltlich nutzt, ja. Nicht bei nachrangigem Beitrag (außer der Urheber macht glaubhaft, dass er sie für § 37c braucht), nicht, wenn die Inanspruchnahme sonst
    unverhältnismäßig ist, und nicht bei Computerprogrammen. Ab 7. Juni 2022. Bei Verträgen von vor 2022 zählt zusätzlich der Tag der Nutzung: vor 2022 nichts, ab 7. Juni 2022 ja, dazwischen
    `offen` (Lesart).
    @key 10001848/p37d/abs1/satz1
    @key 10001848/p37d/abs1/satz2
    @key 10001848/p37d/abs2/satz1
    @key 10001848/p37d/abs2/z1
    @key 10001848/p37d/abs2/z2
    * @key 10001848/p116/abs16/satz3 -/
def auskunftGeschuldet (vertragstag nutzungstag auskunftstag : Datum) (entgeltlicheNutzungAlsVertragspartner nachrangigerBeitrag glaubhaftFuer37c sonstUnverhaeltnismaessig computerprogramm : Wertung) : Anspruchsfolge :=
  let inZeit : Wertung :=
    if auskunftstag.toTag < (Datum.mk 2022 6 7).toTag then nein
    else if (Datum.mk 2022 1 1).toTag ≤ vertragstag.toTag then ja
    else if (Datum.mk 2022 6 7).toTag ≤ nutzungstag.toTag then ja
    else if nutzungstag.toTag < (Datum.mk 2022 1 1).toTag then nein
    else offen
  match oder (und nachrangigerBeitrag (nicht glaubhaftFuer37c)) (oder sonstUnverhaeltnismaessig computerprogramm), inZeit with
  | _, .nein => .nichtAusDieser
  | .ja, .ja => .ausgeschlossen
  | x, t => folgtWenn (und t (und entgeltlicheNutzungAlsVertragspartner (nicht x)))

/-- Umfang der Auskunft. -/
inductive Umfang where
  | umfassend
  /-- Nur, was bei unverhältnismäßigem Aufwand nach billigem Ermessen erwartet werden kann. -/
  | beschraenkt
  /-- Es ist keine Auskunft geschuldet. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 37d Abs 3: Umfang der geschuldeten Auskunft (`geschuldet` aus `auskunftGeschuldet`).
    @key 10001848/p37d/abs3 -/
def auskunftsumfang (geschuldet : Anspruchsfolge) (aufwandUnverhaeltnismaessig : Wertung) : Umfang :=
  match geschuldet, aufwandUnverhaeltnismaessig with
  | .besteht, .ja => .beschraenkt
  | .besteht, .nein => .umfassend
  | .ausgeschlossen, _ => .keine
  | .nichtAusDieser, _ => .keine
  | _, _ => .offen

/-- § 37d Abs 4: Kann der Urheber auch von Dritten, die übertragene Rechte oder Bewilligungen ausüben, Auskunft verlangen? Soweit der Vertragspartner nicht alle nötigen Informationen hat; er
    muss dazu die Identität des Dritten offenlegen.
    @key 10001848/p37d/abs4/satz1
    @key 10001848/p37d/abs4/satz2 -/
def auskunftVomDritten (uebertragenOderBewilligt dritterUebtAus partnerHatAlles computerprogramm : Wertung) : Anspruchsfolge :=
  match computerprogramm with
  | .ja => .ausgeschlossen
  | p => folgtWenn (und (nicht p) (und uebertragenOderBewilligt (und dritterUebtAus (nicht partnerHatAlles))))

/-- § 37d Abs 5: Bindet eine Vertraulichkeitsvereinbarung den Urheber? Wenn sie vereinbart ist und ihn nicht hindert, die Auskünfte für seine Rechte nach diesem Gesetz zu nutzen.
    @key 10001848/p37d/abs5
    @nicht-modelliert p37d/abs6: Für Verwertungsgesellschaften gilt § 41 VerwGesG. -/
def vertraulichkeitWirksam (vereinbart hindertRechtsausuebung : Wertung) : Wertung := und vereinbart (nicht hindertRechtsausuebung)

theorem urhg_auskunft_stichtage :
    auskunftGeschuldet ⟨2021, 12, 31⟩ ⟨2021, 12, 31⟩ ⟨2027, 1, 1⟩ ja nein nein nein nein = .nichtAusDieser ∧
    auskunftGeschuldet ⟨2021, 1, 1⟩ ⟨2022, 6, 6⟩ ⟨2027, 1, 1⟩ ja nein nein nein nein = .offen := by decide

theorem urhg_auskunft_beispiele_37d :
    auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja nein nein nein nein = .besteht ∧ auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ nein nein nein nein nein = .nichtAusDieser ∧
    auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja ja nein nein nein = .ausgeschlossen ∧ auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja ja ja nein nein = .besteht ∧
    auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja nein nein ja nein = .ausgeschlossen ∧ auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja nein nein nein ja = .ausgeschlossen ∧
    auskunftGeschuldet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja offen nein nein nein = .offen ∧ auskunftGeschuldet ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2022, 6, 7⟩ ja nein nein nein nein = .besteht ∧
    auskunftGeschuldet ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2022, 6, 6⟩ ja nein nein nein nein = .nichtAusDieser ∧
    auskunftGeschuldet ⟨2010, 1, 1⟩ ⟨2021, 12, 31⟩ ⟨2028, 1, 1⟩ ja nein nein nein nein = .nichtAusDieser ∧
    auskunftGeschuldet ⟨2010, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2028, 1, 1⟩ ja nein nein nein nein = .offen ∧
    auskunftGeschuldet ⟨2010, 1, 1⟩ ⟨2022, 6, 7⟩ ⟨2028, 1, 1⟩ ja nein nein nein nein = .besteht ∧
    auskunftsumfang .besteht ja = .beschraenkt ∧ auskunftsumfang .besteht nein = .umfassend ∧ auskunftsumfang .besteht offen = .offen ∧ auskunftsumfang .ausgeschlossen ja = .keine ∧
    auskunftsumfang .nichtAusDieser nein = .keine ∧ auskunftsumfang .offen nein = .offen ∧
    auskunftVomDritten ja ja nein nein = .besteht ∧ auskunftVomDritten ja ja ja nein = .nichtAusDieser ∧ auskunftVomDritten nein ja nein nein = .nichtAusDieser ∧ auskunftVomDritten ja nein nein nein = .nichtAusDieser ∧
    auskunftVomDritten ja ja nein ja = .ausgeschlossen ∧ auskunftVomDritten ja ja nein offen = .offen ∧
    vertraulichkeitWirksam ja nein = ja ∧ vertraulichkeitWirksam ja ja = nein ∧ vertraulichkeitWirksam nein nein = nein := by decide

/-! ## Unabdingbarkeit und Rechtswahl (§ 37f), Computerprogramme (§ 37g) -/

/-- § 37f Abs 1 Satz 1: Ist ein **im Voraus** erklärter Verzicht auf die Ansprüche nach §§ 37c, 37d oder auf die Vermittlung oder eine andere Streitbeilegung wirksam? Nein; über einen
    nachträglichen Verzicht sagt der Satz nichts.
    @key 10001848/p37f/abs1/satz1
    @nicht-modelliert p37e/t1/satz1: Der Schlichtungsausschuss kann als Vermittler angerufen werden; eine Möglichkeit ohne Rechtsfolge.
    @nicht-modelliert p37e/t1/satz2: Vertretung durch repräsentative Vereinigungen. -/
def verzichtWirksam (imVoraus computerprogramm : Wertung) : Wertung :=
  beiProgrammOffen computerprogramm (match imVoraus with
  | .ja => nein
  | _ => offen)

/-- § 37f Abs 1 Satz 2 und 3: Wenden sich die §§ 37c bis 37e trotz allem an? Bei österreichischem Recht mangels Rechtswahl zwingend; bei Wahl eines Rechts außerhalb von EU und EWR, wenn alle
    anderen Elemente bei der Wahl in einem EU- oder EWR-Staat lagen. Sonst sagt der Absatz nichts.
    @key 10001848/p37f/abs1/satz2
    @key 10001848/p37f/abs1/satz3 -/
def zwingendAnwendbar (rechtswahl oesterreichischesRechtOhneWahl gewaehltesRechtEuEwr alleAnderenElementeEuEwr computerprogramm : Wertung) : Wertung :=
  match computerprogramm with
  | .ja => nein
  | .offen => offen
  | .nein =>
  match rechtswahl with
  | .nein => if oesterreichischesRechtOhneWahl = ja then ja else offen
  | .ja => if und (nicht gewaehltesRechtEuEwr) alleAnderenElementeEuEwr = ja then ja else offen
  | .offen => offen

/-- § 37f Abs 2: Kann die bloße Anwartschaft auf die zusätzliche Vergütung gepfändet oder wirksam übertragen werden? Nein; ein entstandener Anspruch ist davon nicht erfasst (`offen`).
    @key 10001848/p37f/abs2 -/
def anwartschaftVerfuegbar (nurAnwartschaft computerprogramm : Wertung) : Wertung :=
  beiProgrammOffen computerprogramm (match nurAnwartschaft with
  | .ja => nein
  | _ => offen)

/-- Die Paragrafen, die § 37g für Computerprogramme ausschließt. -/
inductive Regel where
  | p24a | p24c | p31a | p37a | p37b | p37c | p37d | p37e | p37f
  deriving DecidableEq, Repr

/-- § 37g: Gilt die Regel für Urheber von Computerprogrammen nicht? Nur §§ 24a, 31a und 37b bis 37f sind genannt.
    @key 10001848/p37g/t1 -/
def ausgenommenNach37g : Regel → Bool
  | .p24c => false
  | .p37a => false
  | _ => true

theorem urhg_zwingend_beispiele :
    verzichtWirksam ja nein = nein ∧ verzichtWirksam nein nein = offen ∧ verzichtWirksam ja ja = offen ∧ zwingendAnwendbar nein ja nein nein nein = ja ∧
    zwingendAnwendbar nein nein nein nein nein = offen ∧ zwingendAnwendbar ja nein nein ja nein = ja ∧ zwingendAnwendbar ja nein ja ja nein = offen ∧
    zwingendAnwendbar ja nein nein nein nein = offen ∧ zwingendAnwendbar offen ja nein ja nein = offen ∧ zwingendAnwendbar nein ja nein nein ja = nein ∧
    zwingendAnwendbar nein ja nein nein offen = offen ∧ anwartschaftVerfuegbar ja nein = nein ∧ anwartschaftVerfuegbar nein nein = offen ∧ anwartschaftVerfuegbar ja ja = offen ∧
    ausgenommenNach37g .p24a = true ∧ ausgenommenNach37g .p31a = true ∧ ausgenommenNach37g .p37b = true ∧ ausgenommenNach37g .p37c = true ∧ ausgenommenNach37g .p37d = true ∧
    ausgenommenNach37g .p37e = true ∧ ausgenommenNach37g .p37f = true ∧ ausgenommenNach37g .p24c = false ∧ ausgenommenNach37g .p37a = false := by decide

end AustrianLawLean.UrhG.FaireVerguetung
