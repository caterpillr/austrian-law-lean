import AustrianLawLean.Grundlagen.Wertung

/-!
# Europäische Unternehmensgruppe: Pflichten, Begriffe und herrschendes Unternehmen (§§ 173 bis 176 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 173 (`NOR40123111`), § 174 (`NOR40123112`), § 175 (`NOR12112290`), § 176 (`NOR40123113`).

Zitate:
* **§ 173 ArbVG:**
  * § 173 Abs 1: „In den Unternehmen und Unternehmensgruppen, die die Voraussetzungen des § 171 Abs. 1 erfüllen, ist nach Maßgabe der Bestimmungen des V. Teiles ein besonderes Verhandlungsgremium einzusetzen sowie ein Europäischer Betriebsrat zu errichten oder ein Verfahren zur Unterrichtung und Anhörung der Arbeitnehmer zu schaffen.“
  * § 173 Abs 2 Satz 1: „Unter Unterrichtung im Sinne des V. Teiles ist die Übermittlung von Informationen durch den Arbeitgeber an die Arbeitnehmervertreter, um ihnen Gelegenheit zur Kenntnisnahme und Prüfung der behandelten Frage zu geben, zu verstehen.“
  * § 173 Abs 2 Satz 2: „Die Unterrichtung hat zu einem Zeitpunkt, in einer Weise und in einer inhaltlichen Ausgestaltung zu erfolgen, die dem Zweck angemessen sind und es den Arbeitnehmervertretern ermöglichen, die möglichen Auswirkungen eingehend zu bewerten und gegebenenfalls Anhörungen mit dem zuständigen Organ des Unternehmens oder der Unternehmensgruppe vorzubereiten.“
  * § 173 Abs 3: „Unter Anhörung im Sinne des V. Teiles ist die Einrichtung eines Dialogs und der Meinungsaustausch zwischen den Arbeitnehmervertretern und der zentralen Leitung oder einer anderen, geeigneteren Leitungsebene zu einem Zeitpunkt, in einer Weise und in einer inhaltlichen Ausgestaltung zu verstehen, die es den Arbeitnehmervertretern auf der Grundlage der erhaltenen Informationen ermöglichen, unbeschadet der Zuständigkeit der Unternehmensleitung innerhalb einer angemessenen Frist zu den vorgeschlagene Maßnahmen eine Stellungnahme abzugeben, die innerhalb des Unternehmens oder der Unternehmensgruppe berücksichtigt werden kann.“
  * § 173 Abs 4 Satz 1: „Die Unterrichtung und Anhörung der Arbeitnehmer erfolgen auf der je nach behandeltem Thema relevanten Leitungs- und Vertretungsebene.“
  * § 173 Abs 4 Satz 2: „Die Zuständigkeit des Europäischen Betriebsrats und der Geltungsbereich des Verfahrens zur Unterrichtung und Anhörung beschränken sich auf länderübergreifende Angelegenheiten.“
  * § 173 Abs 5 Satz 1: „Länderübergreifende Angelegenheiten sind solche, die das gemeinschaftsweit operierende Unternehmen oder die Unternehmensgruppe insgesamt oder mindestens zwei Betriebe oder Unternehmen der Unternehmensgruppe in mindestens zwei Mitgliedstaaten betreffen.“
  * § 173 Abs 5 Satz 2: „Zur Feststellung des länderübergreifenden Charakters einer Angelegenheit sind sowohl der Umfang ihrer möglichen Auswirkungen als auch die betroffene Leitungs- und Vertretungsebene zu berücksichtigen.“
  * § 173 Abs 5 Satz 3: „Länderübergreifend sind ungeachtet der Zahl der betroffenen Mitgliedstaaten jedenfalls jene Angelegenheiten, die für die europäischen Arbeitnehmer hinsichtlich der Reichweite ihrer möglichen Auswirkungen von Belang sind oder die die Verlagerung von Tätigkeiten zwischen Mitgliedstaaten betreffen.“
* **§ 174 ArbVG:**
  * § 174 Abs 1 Satz 1: „Die zentrale Leitung hat“
  * § 174 Abs 1 Z 1: „die für die Einsetzung eines besonderen Verhandlungsgremiums sowie“
  * § 174 Abs 1 Z 2: „die für die Errichtung eines Europäischen Betriebsrates oder die Schaffung eines Verfahrens zur Unterrichtung und Anhörung der Arbeitnehmer“
  * § 174 Abs 1 Schlussteil: „notwendigen Voraussetzungen zu schaffen und die erforderlichen Mittel bereitzustellen.“
  * § 174 Abs 2 Satz 1: „Jede Leitung eines zu einer Unternehmensgruppe gehörenden Unternehmens sowie die zentrale Leitung sind dafür verantwortlich, die für die Aufnahme von Verhandlungen erforderlichen Informationen zu erheben und an die Parteien, auf die die Richtlinie Anwendung findet, sowie an die übrigen Unternehmensleitungen weiterzuleiten.“
  * § 174 Abs 2 Satz 2: „Dies betrifft insbesondere die Informationen über“
  * § 174 Abs 2 Z 1: „die Struktur des Unternehmens oder der Unternehmensgruppe,“
  * § 174 Abs 2 Z 2: „die Zahl der in den Betrieben des Unternehmens bzw. in den Betrieben und Unternehmen der Unternehmensgruppe jeweils beschäftigten Arbeitnehmer,“
  * § 174 Abs 2 Z 3: „die Zahl der in den einzelnen Mitgliedstaaten beschäftigten Arbeitnehmer,“
  * § 174 Abs 2 Z 4: „die Gesamtzahl der im Unternehmen bzw. in der Unternehmensgruppe beschäftigten Arbeitnehmer,“
  * § 174 Abs 2 Z 5: „die Identität der zur Vertretung der Arbeitnehmer in den Betrieben des Unternehmens bzw. in den Betrieben und Unternehmen der Unternehmensgruppe errichteten Organe und die Zahl der von diesen Organen jeweils vertretenen Arbeitnehmer.“
* **§ 175 ArbVG:**
  * § 175: „Die Organe der Arbeitnehmerschaft (§ 173 Abs. 1) und die zentrale Leitung haben mit dem Willen zur Verständigung unter Beachtung ihrer jeweiligen Rechte und gegenseitigen Verpflichtungen zusammenzuarbeiten.“
* **§ 176 ArbVG:**
  * § 176 Abs 1: „Als Unternehmensgruppe im Sinne des V. Teiles gilt jede Gruppe von Unternehmen, die aus einem herrschenden und den von diesem abhängigen Unternehmen besteht.“
  * § 176 Abs 2: „Als herrschendes Unternehmen gilt ein Unternehmen, das auf Grund von Eigentum, finanzieller Beteiligung oder sonstiger Bestimmungen, die die Tätigkeit des Unternehmens regeln, einen beherrschenden Einfluß auf ein anderes Unternehmen ausüben kann.“
  * § 176 Abs 3 Satz 1: „Die Fähigkeit, einen beherrschenden Einfluß auszuüben, gilt bis zum Beweis des Gegenteils als gegeben, wenn ein Unternehmen in bezug auf ein anderes Unternehmen direkt oder indirekt“
  * § 176 Abs 3 Z 1: „mehr als die Hälfte der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans des anderen Unternehmens bestellen kann oder“
  * § 176 Abs 3 Z 2: „über die Mehrheit der mit den Anteilen am anderen Unternehmen verbundenen Stimmrechte verfügt oder“
  * § 176 Abs 3 Z 3: „die Mehrheit des gezeichneten Kapitals dieses Unternehmens besitzt.“
  * § 176 Abs 4 Satz 1: „Wenn mehrere Unternehmen einer Unternehmensgruppe die in Abs. 3 genannten Kriterien erfüllen, so gilt das Unternehmen, das das in Abs. 3 Z 1 genannte Kriterium erfüllt, als herrschendes Unternehmen.“
  * § 176 Abs 4 Satz 2: „Wenn keines der Unternehmen das in Abs. 3 Z 1 genannte Kriterium erfüllt, so gilt das Unternehmen, das das in Abs. 3 Z 2 genannte Kriterium erfüllt, als herrschendes Unternehmen, wenn auch keines der Unternehmen das in Abs. 3 Z 2 genannte Kriterium erfüllt, so gilt das Unternehmen, das das in Abs. 3 Z 3 genannte Kriterium erfüllt, als herrschendes Unternehmen.“
  * § 176 Abs 5: „Den Stimm- und Ernennungsrechten des herrschenden Unternehmens sind die Rechte aller abhängigen Unternehmen sowie aller natürlichen und juristischen Personen, die zwar in eigenem Namen, aber für Rechnung des herrschenden oder eines anderen abhängigen Unternehmens handeln, hinzuzurechnen.“
  * § 176 Abs 6: „Ein beherrschender Einfluss liegt nicht vor, soweit Kreditinstitute, sonstige Finanzinstitute oder Versicherungs- und Beteiligungsgesellschaften im Sinne des Art. 3 Abs. 5 lit. a oder c der Verordnung (EG) Nr. 139/2004 über die Kontrolle von Unternehmenszusammenschlüssen Anteile an einem anderen Unternehmen halten.“
  * § 176 Abs 7: „Ein beherrschender Einfluss ist nicht allein schon aufgrund der Tatsache gegeben, dass eine beauftragte Person ihre Funktionen gemäß den für die Liquidation, das Insolvenzverfahren oder ein ähnliches Verfahren geltenden Bestimmungen ausübt.“
  * § 176 Abs 8 Satz 1: „Maßgebend für die Feststellung, ob ein Unternehmen ein herrschendes Unternehmen ist, ist das Recht des Mitgliedstaates, in dem das Unternehmen seinen Sitz hat.“
  * § 176 Abs 8 Satz 2: „Wenn das herrschende Unternehmen nicht in einem Mitgliedstaat ansässig ist, so kommt das Recht jenes Mitgliedstaates zur Anwendung, in dem das als Vertreter benannte Unternehmen oder, in Ermangelung eines solchen, in dem das Unternehmen, das die höchste Anzahl von Arbeitnehmern in den Mitgliedstaaten aufweist, liegt.“
  * § 176 Abs 9: „Abs. 2 und 3 sind nicht anzuwenden, wenn ein Unternehmen, das dem Recht eines anderen Mitgliedstaates unterliegt, nach diesem Recht als herrschendes Unternehmen gilt, weil es ein vorrangiges Kriterium im Sinne des Abs. 4 erfüllt oder den Beweis erbringt, daß es in sonstiger Weise einen beherrschenden Einfluß ausüben kann.“
  * § 176 Abs 10: „Wenn eine Unternehmensgruppe andere Unternehmensgruppen im Sinne von § 171 Abs. 1 Z 2 umfaßt, ist der Europäische Betriebsrat auf der Ebene des die übergeordnete Unternehmensgruppe beherrschenden Unternehmens zu errichten.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ob der V. Teil auf ein Unternehmen überhaupt anzuwenden ist (§ 171), ist hier eine Eingabe. § 172 regelt ein
eigenes Modul.

## Rechtsprechung

Abfragen des RIS (Justiz, je Norm ‚ArbVG §173‘ bis ‚ArbVG §176‘) vom 26. Dezember 2026: 0 Treffer. Volltext der
Justiz ‚Europäischer Betriebsrat‘ (Rechtssätze 0 Treffer) und ‚Europäischen Betriebsrat‘ (4 Rechtssätze, keiner
zu §§ 173 bis 176). VwGH und VfGH nicht je Norm abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 176 Abs. 4 regelt nicht, was gilt, wenn zwei Unternehmen dasselbe höchste Kriterium erfüllen. Das Modell
  liefert dann keine Vorrangentscheidung.
* § 176 Abs. 6 sagt „soweit“: Halten Banken oder Versicherer Anteile im Sinne der Fusionskontrollverordnung,
  zählt nur dieser Grund nicht. Andere Gründe für einen beherrschenden Einfluss bleiben möglich.

## Befunde

* **Indirekt gehaltenes Kapital zählt mit (`arbvg_herrschaft_indirektes_kapital`).** Wer über eine beherrschte
  Gesellschaft die Kapitalmehrheit hält, wird vermutet zu herrschen (§ 176 Abs. 3). Für fremde Rechnung
  Handelnde werden nur bei Stimmen und Bestellrecht zugerechnet (Abs. 5).
* **Ohne Antrag oder Vorschlag keine Pflicht (`arbvg_keine_pflicht`).** Dann ist weder ein Gremium einzusetzen noch
  ein Europäischer Betriebsrat zu errichten.

## Annahmen

* „Mehr als die Hälfte“ und „Mehrheit“ werden mit ganzen Zahlen gerechnet (doppelter Anteil größer als das
  Ganze). Die Zahl der bestellbaren Organmitglieder wird für das Organ eingegeben, das am günstigsten ist.
* Ob ein Unternehmen auf sonstige Weise beherrschen kann (Abs. 2), ob die Vermutung widerlegt ist und ob eine
  Unterrichtung oder Anhörung angemessen ist, sind Wertungen.
* Welcher Teil eines Kapitals indirekt gehalten wird (ganz über eine beherrschte Gesellschaft oder anteilig), sagt
  der Text nicht; die Zahl gibt der Aufrufer an (`kapitalMittelbar`).
* Die Pflichten der §§ 173 und 174 setzen voraus, dass die Voraussetzungen des § 171 Abs. 1 vorliegen, ein Antrag
  oder Vorschlag besteht (§ 177 Abs. 1), das Gremium nicht nach § 188 Abs. 1 beschlossen hat und keine
  Altvereinbarung den V. Teil ausschließt (§ 206). Der Europäische Betriebsrat oder das Verfahren ist erst fällig,
  wenn eine Vereinbarung geschlossen ist oder ein Fall des § 191 Abs. 1 vorliegt.

## Nicht modelliert

* @nicht-modelliert p173/abs2/satz1: Begriffsbestimmung der Unterrichtung; die prüfbaren Anforderungen stehen in Satz 2.
* @nicht-modelliert p173/abs5/satz2: Auslegungsvorgabe (Umfang der Auswirkungen und betroffene Ebene sind zu
  berücksichtigen); sie gibt keine prüfbare Regel.
* @nicht-modelliert p173/abs4/satz1: Die maßgebende Leitungs- und Vertretungsebene hängt vom Thema ab; keine prüfbare Regel.
* @nicht-modelliert p175: Programmsatz zur Zusammenarbeit ohne prüfbaren Tatbestand und ohne Rechtsfolge.
* @nicht-modelliert p176/abs10: reine Zuordnung der Ebene (oberste Unternehmensgruppe), nichts zu entscheiden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 173 bis 176 ArbVG | `arbvg_uebergreifend_jedenfalls`, `arbvg_herrschaft_vermutung`, `arbvg_herrschaft_vorrang`, `arbvg_keine_pflicht`

namespace AustrianLawLean.ArbVG.EuropaGruppe176

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 173 und 174: Organe und Pflichten -/

/-- Ergebnis der Prüfung einer Pflicht. -/
inductive Pflicht where
  | erfuellt | nichtErfuellt | keinePflicht | offen
  deriving DecidableEq, Repr

/-- Besteht die Pflicht zur Einsetzung des Verhandlungsgremiums (und später zum Europäischen Betriebsrat)?
Voraussetzungen des § 171 Abs. 1, ein Antrag oder Vorschlag, kein Beschluss nach § 188 Abs. 1, keine
Altvereinbarung nach § 206. -/
def arbvgPflichtBesteht (voraussetzungen171 antragOderVorschlag beschluss188 ausgenommen206 : Wertung) : Wertung :=
  und voraussetzungen171 (und antragOderVorschlag (und (nicht beschluss188) (nicht ausgenommen206)))

/-- Aus dem Bestehen der Pflicht und ihrer Erfüllung das Ergebnis. -/
def arbvgPflichtErgebnis (besteht erfuellt : Wertung) : Pflicht :=
  match besteht with
  | nein => .keinePflicht
  | offen => .offen
  | ja => match erfuellt with
    | ja => .erfuellt
    | nein => .nichtErfuellt
    | offen => .offen

/-- Ist die Pflicht zur Errichtung erfüllt? Nach Maßgabe des V. Teiles braucht es ein besonderes
Verhandlungsgremium und, sobald er fällig ist (`faellig`: Vereinbarung oder Fall des § 191 Abs. 1), einen
Europäischen Betriebsrat oder ein Verfahren zur Unterrichtung und Anhörung.
@key p173/abs1 -/
def arbvgOrganpflichtErfuellt (voraussetzungen171 antragOderVorschlag beschluss188 ausgenommen206
    gremiumEingesetzt faellig betriebsratErrichtet verfahrenGeschaffen : Wertung) : Pflicht :=
  arbvgPflichtErgebnis (arbvgPflichtBesteht voraussetzungen171 antragOderVorschlag beschluss188 ausgenommen206)
    (und gremiumEingesetzt (oder (nicht faellig) (oder betriebsratErrichtet verfahrenGeschaffen)))

/-- Ist eine Unterrichtung ordnungsgemäß? Zeitpunkt, Weise und Inhalt müssen angemessen sein und es den
Vertretern ermöglichen, die Auswirkungen eingehend zu bewerten und Anhörungen vorzubereiten.
@key p173/abs2/satz2 -/
def arbvgUnterrichtungOk (zeitpunkt weise inhalt bewertungUndVorbereitungMoeglich : Wertung) : Wertung :=
  und zeitpunkt (und weise (und inhalt bewertungUndVorbereitungMoeglich))

/-- Ist eine Anhörung ordnungsgemäß? Dialog und Meinungsaustausch mit der zentralen oder einer geeigneteren
Leitungsebene, mit der Möglichkeit, in angemessener Frist Stellung zu nehmen.
@key p173/abs3 -/
def arbvgAnhoerungOk (dialog zeitpunktUndForm stellungnahmeMoeglich : Wertung) : Wertung :=
  und dialog (und zeitpunktUndForm stellungnahmeMoeglich)

/-- Ist eine Angelegenheit länderübergreifend? Sie betrifft das Unternehmen oder die Gruppe insgesamt, oder
mindestens zwei Betriebe oder Unternehmen in mindestens zwei Mitgliedstaaten, oder sie ist für die europäischen
Arbeitnehmer von Belang oder betrifft die Verlagerung von Tätigkeiten zwischen Mitgliedstaaten.
@key p173/abs5/satz1 @key p173/abs5/satz3 @key p173/abs4/satz2 -/
def arbvgLaenderuebergreifend (insgesamt : Bool) (betroffeneBetriebe betroffeneStaaten : Nat)
    (vonBelang : Wertung) (verlagerung : Bool) : Wertung :=
  oder (ofBool (insgesamt || (decide (2 ≤ betroffeneBetriebe) && decide (2 ≤ betroffeneStaaten))
    || verlagerung)) vonBelang

/-- Die fünf Auskünfte, die § 174 Abs. 2 ausdrücklich nennt. -/
structure Auskunft where
  struktur : Bool
  zahlJeBetrieb : Bool
  zahlJeStaat : Bool
  gesamtzahl : Bool
  vertretungsorgane : Bool
  deriving DecidableEq, Repr

/-- Ist die Pflicht zur Auskunft erfüllt? Fehlt eine der fünf genannten Angaben, nein. Die Aufzählung ist
nicht abschließend („insbesondere“): ob weitere Angaben erforderlich waren und vorliegen, ist eine Wertung.
@key p174/abs2/satz1 @key p174/abs2/satz2 @key p174/abs2/z1 @key p174/abs2/z2 @key p174/abs2/z3
@key p174/abs2/z4 @key p174/abs2/z5 -/
def arbvgAuskunftErfuellt (a : Auskunft) (weitereAngaben : Wertung) : Wertung :=
  und (ofBool (a.struktur && a.zahlJeBetrieb && a.zahlJeStaat && a.gesamtzahl && a.vertretungsorgane))
    weitereAngaben

/-- Hat die zentrale Leitung die Voraussetzungen geschaffen und die Mittel bereitgestellt, und zwar für das
besondere Verhandlungsgremium und für den Europäischen Betriebsrat oder das Verfahren? Ohne Pflicht „keine
Pflicht“.
@key p174/abs1/satz1 @key p174/abs1/z1 @key p174/abs1/z2 @key p174/abs1/s1 -/
def arbvgLeitungspflicht (voraussetzungen171 antragOderVorschlag beschluss188 ausgenommen206
    gremiumVorbereitet betriebsratVorbereitet : Wertung) : Pflicht :=
  arbvgPflichtErgebnis (arbvgPflichtBesteht voraussetzungen171 antragOderVorschlag beschluss188 ausgenommen206)
    (und gremiumVorbereitet betriebsratVorbereitet)

/-! ## § 176: Unternehmensgruppe und herrschendes Unternehmen -/

/-- Eine Unternehmensgruppe besteht aus einem herrschenden und mindestens einem abhängigen Unternehmen.
@key p176/abs1 -/
def arbvgIstGruppe (herrschendes : Bool) (abhaengige : Nat) : Bool := herrschendes && decide (1 ≤ abhaengige)

/-- Die Zahlen zu den drei Kriterien des § 176 Abs. 3. „Zugerechnet“ sind die Rechte abhängiger Unternehmen und
für fremde Rechnung Handelnder (Abs. 5). -/
structure Beteiligung where
  organSitze : Nat
  bestellbarEigen : Nat
  bestellbarZugerechnet : Nat
  stimmenGesamt : Nat
  stimmenEigen : Nat
  stimmenZugerechnet : Nat
  kapitalGesamt : Nat
  kapitalEigen : Nat
  /-- Über beherrschte Gesellschaften indirekt gehaltenes Kapital (Abs. 3). -/
  kapitalMittelbar : Nat
  deriving DecidableEq, Repr

/-- Kriterium Z 1: mehr als die Hälfte der Organmitglieder bestellbar (mit Zurechnung).
@key p176/abs3/z1 @key p176/abs5 -/
def arbvgBestellrecht (b : Beteiligung) : Bool :=
  decide (b.organSitze < 2 * (b.bestellbarEigen + b.bestellbarZugerechnet))

/-- Kriterium Z 2: Mehrheit der Stimmrechte (mit Zurechnung).
@key p176/abs3/z2 @key p176/abs5 -/
def arbvgStimmenmehrheit (b : Beteiligung) : Bool :=
  decide (b.stimmenGesamt < 2 * (b.stimmenEigen + b.stimmenZugerechnet))

/-- Kriterium Z 3: Mehrheit des gezeichneten Kapitals, direkt oder indirekt (Abs. 3 Satz 1). Die Zurechnung
fremder Rechnung nach Abs. 5 nennt nur Stimm- und Ernennungsrechte.
@key p176/abs3/z3 -/
def arbvgKapitalmehrheit (b : Beteiligung) : Bool :=
  decide (b.kapitalGesamt < 2 * (b.kapitalEigen + b.kapitalMittelbar))

/-- Ist eines der drei Kriterien erfüllt, wird der beherrschende Einfluss vermutet.
@key p176/abs3/satz1 -/
def arbvgVermutet (b : Beteiligung) : Bool :=
  arbvgBestellrecht b || arbvgStimmenmehrheit b || arbvgKapitalmehrheit b

/-- Besteht ein beherrschender Einfluss? Bei Vermutung bis zum Beweis des Gegenteils; sonst kommt es darauf an,
ob das Unternehmen auf Grund von Eigentum, Beteiligung oder Regeln beherrschen kann (Abs. 2).
Eingaben: `widerlegt` (Gegenbeweis erbracht), `sonst` (Fähigkeit nach Abs. 2), `nurInstitutsanteile` (Grund sind
allein Anteile von Kreditinstituten, Finanzinstituten, Versicherungs- oder Beteiligungsgesellschaften nach Abs. 6),
`nurAbwicklung` (Grund ist allein die Funktion einer für Liquidation oder Insolvenz beauftragten Person, Abs. 7).
@key p176/abs2 @key p176/abs3/satz1 @key p176/abs6 @key p176/abs7 -/
def arbvgBeherrscht (b : Beteiligung) (widerlegt sonst : Wertung) (nurInstitutsanteile nurAbwicklung : Bool) :
    Wertung :=
  if nurInstitutsanteile || nurAbwicklung then nein
  else if arbvgVermutet b then nicht widerlegt else sonst

/-- Ein Unternehmen im Vergleich nach § 176 Abs. 4. `widerlegt`: Gegenbeweis erbracht; die beiden Bool wie in
`arbvgBeherrscht` (Abs. 6 und 7). -/
structure Bewerber where
  beteiligung : Beteiligung
  widerlegt : Wertung
  nurInstitutsanteile : Bool
  nurAbwicklung : Bool
  deriving DecidableEq, Repr

/-- Rang des erfüllten Kriteriums: 1 Bestellrecht, 2 Stimmenmehrheit, 3 Kapitalmehrheit, 4 keines. -/
def arbvgKriteriumRang (b : Beteiligung) : Nat :=
  if arbvgBestellrecht b then 1
  else if arbvgStimmenmehrheit b then 2
  else if arbvgKapitalmehrheit b then 3
  else 4

/-- Bester und schlechtester möglicher Rang. Ein Kriterium, das nach Abs. 6 oder 7 nicht zählt oder widerlegt ist,
gibt Rang 4; ist der Gegenbeweis offen, liegt der Rang zwischen beiden.
@key p176/abs4/satz1 @key p176/abs4/satz2 -/
def arbvgRang (x : Bewerber) : Nat × Nat :=
  if x.nurInstitutsanteile || x.nurAbwicklung || x.widerlegt == ja then (4, 4)
  else (arbvgKriteriumRang x.beteiligung,
    if x.widerlegt == offen then 4 else arbvgKriteriumRang x.beteiligung)

/-- Welches von zwei Unternehmen geht vor? `some true` das erste, `some false` das zweite, `none`: der Rang
entscheidet nicht (gleicher Rang oder offener Gegenbeweis).
@key p176/abs4/satz1 @key p176/abs4/satz2 -/
def arbvgVorrang (a b : Bewerber) : Option Bool :=
  if (arbvgRang a).2 < (arbvgRang b).1 then some true
  else if (arbvgRang b).2 < (arbvgRang a).1 then some false
  else none

/-- Das Recht welches Staates entscheidet, ob ein Unternehmen herrschend ist? Sitzt es in einem Mitgliedstaat,
dessen Recht; sonst das Recht des Staates des benannten Vertreterunternehmens, ohne ein solches das des
Unternehmens mit den meisten Arbeitnehmern in den Mitgliedstaaten. `sitzImMitgliedstaat = none` heißt: kein Sitz
in einem Mitgliedstaat.
@key p176/abs8/satz1 @key p176/abs8/satz2 -/
def arbvgAnwendbaresRecht (sitzImMitgliedstaat vertreter : Option String) (meisteArbeitnehmer : String) : String :=
  sitzImMitgliedstaat.getD (vertreter.getD meisteArbeitnehmer)

/-- Sind Abs. 2 und 3 verdrängt? Ein Unternehmen aus einem anderen Mitgliedstaat gilt dort als herrschend, weil
es ein vorrangiges Kriterium erfüllt oder sonstige Beherrschung beweist.
@key p176/abs9 -/
def arbvgInlandsregelVerdraengt (nachAuslandsrechtHerrschend vorrangigesKriterium sonstBewiesen : Bool) : Bool :=
  nachAuslandsrechtHerrschend && (vorrangigesKriterium || sonstBewiesen)

/-! ## Sätze -/

/-- Verlagerung zwischen Mitgliedstaaten ist jedenfalls länderübergreifend, auch wenn nur ein Staat betroffen
ist; ohne jeden Anknüpfungspunkt ist die Angelegenheit es nicht. -/
theorem arbvg_uebergreifend_jedenfalls (betriebe staaten : Nat) (belang : Wertung) :
    arbvgLaenderuebergreifend false betriebe staaten belang true = ja := by
  cases belang <;> simp [arbvgLaenderuebergreifend, ofBool, oder]

/-- Zwei Betriebe in zwei Staaten genügen, einer von beiden Zahlen allein nicht; „von Belang“ reicht allein. -/
theorem arbvg_uebergreifend_grenzen :
    arbvgLaenderuebergreifend false 2 2 nein false = ja ∧
    arbvgLaenderuebergreifend false 2 1 nein false = nein ∧
    arbvgLaenderuebergreifend false 1 2 nein false = nein ∧
    arbvgLaenderuebergreifend true 1 1 nein false = ja ∧
    arbvgLaenderuebergreifend false 1 1 ja false = ja ∧
    arbvgLaenderuebergreifend false 1 1 offen false = offen := by decide

/-- Die Pflichten nach §§ 173 und 174 hängen an allen ihren Teilen. -/
theorem arbvg_organpflichten :
    arbvgOrganpflichtErfuellt ja ja nein nein ja ja ja nein = .erfuellt ∧
    arbvgOrganpflichtErfuellt ja ja nein nein ja ja nein ja = .erfuellt ∧
    arbvgOrganpflichtErfuellt ja ja nein nein ja ja nein nein = .nichtErfuellt ∧
    arbvgOrganpflichtErfuellt ja ja nein nein nein ja ja ja = .nichtErfuellt ∧
    arbvgOrganpflichtErfuellt ja ja nein nein ja nein nein nein = .erfuellt ∧
    arbvgOrganpflichtErfuellt ja ja nein nein ja offen nein nein = .offen ∧
    arbvgLeitungspflicht ja ja nein nein ja ja = .erfuellt ∧ arbvgLeitungspflicht ja ja nein nein ja nein = .nichtErfuellt ∧
    arbvgLeitungspflicht ja ja nein nein nein ja = .nichtErfuellt ∧ arbvgLeitungspflicht offen ja nein nein ja ja = .offen ∧
    arbvgUnterrichtungOk ja ja ja ja = ja ∧ arbvgUnterrichtungOk nein ja ja ja = nein ∧
    arbvgUnterrichtungOk ja nein ja ja = nein ∧ arbvgUnterrichtungOk ja ja nein ja = nein ∧
    arbvgUnterrichtungOk ja ja ja nein = nein ∧ arbvgUnterrichtungOk ja ja ja offen = offen ∧
    arbvgAnhoerungOk ja ja ja = ja ∧ arbvgAnhoerungOk nein ja ja = nein ∧
    arbvgAnhoerungOk ja nein ja = nein ∧ arbvgAnhoerungOk ja ja nein = nein := by decide

/-- Ohne Antrag oder Vorschlag, nach einem Beschluss gemäß § 188 Abs. 1, bei Altvereinbarung oder ohne die
Voraussetzungen des § 171 Abs. 1 besteht keine Pflicht, auch wenn nichts errichtet ist. -/
theorem arbvg_keine_pflicht :
    arbvgOrganpflichtErfuellt ja nein nein nein nein ja nein nein = .keinePflicht ∧
    arbvgOrganpflichtErfuellt ja ja ja nein nein ja nein nein = .keinePflicht ∧
    arbvgOrganpflichtErfuellt ja ja nein ja nein ja nein nein = .keinePflicht ∧
    arbvgOrganpflichtErfuellt nein ja nein nein nein ja nein nein = .keinePflicht ∧
    arbvgOrganpflichtErfuellt ja offen nein nein nein ja nein nein = .offen ∧
    arbvgLeitungspflicht ja nein nein nein nein nein = .keinePflicht := by decide

/-- Jede der fünf Angaben ist nötig; alle fünf genügen nur, wenn auch keine weitere erforderliche fehlt. -/
theorem arbvg_auskunft_vollstaendig :
    arbvgAuskunftErfuellt ⟨true, true, true, true, true⟩ ja = ja ∧
    arbvgAuskunftErfuellt ⟨true, true, true, true, true⟩ offen = offen ∧
    arbvgAuskunftErfuellt ⟨false, true, true, true, true⟩ ja = nein ∧
    arbvgAuskunftErfuellt ⟨true, false, true, true, true⟩ ja = nein ∧
    arbvgAuskunftErfuellt ⟨true, true, false, true, true⟩ ja = nein ∧
    arbvgAuskunftErfuellt ⟨true, true, true, false, true⟩ ja = nein ∧
    arbvgAuskunftErfuellt ⟨true, true, true, true, false⟩ ja = nein := by decide

/-- Genau die Hälfte reicht bei keinem Kriterium, eine Stimme oder ein Sitz mehr genügt. Zugerechnete Rechte
zählen bei Sitzen und Stimmen. -/
theorem arbvg_herrschaft_kriterien :
    arbvgBestellrecht ⟨10, 5, 0, 0, 0, 0, 0, 0, 0⟩ = false ∧ arbvgBestellrecht ⟨10, 5, 1, 0, 0, 0, 0, 0, 0⟩ = true ∧
    arbvgStimmenmehrheit ⟨0, 0, 0, 100, 50, 0, 0, 0, 0⟩ = false ∧
    arbvgStimmenmehrheit ⟨0, 0, 0, 100, 30, 21, 0, 0, 0⟩ = true ∧
    arbvgKapitalmehrheit ⟨0, 0, 0, 0, 0, 0, 100, 50, 0⟩ = false ∧
    arbvgKapitalmehrheit ⟨0, 0, 0, 0, 0, 0, 100, 51, 0⟩ = true ∧
    arbvgVermutet ⟨10, 6, 0, 100, 0, 0, 100, 0, 0⟩ = true ∧ arbvgVermutet ⟨10, 0, 0, 100, 0, 0, 100, 0, 0⟩ = false ∧
    arbvgIstGruppe true 1 = true ∧ arbvgIstGruppe true 0 = false ∧ arbvgIstGruppe false 3 = false := by decide

/-- Bei einer Mehrheit gilt die Vermutung, sie ist widerlegbar; Bankanteile und bloße Abwicklungsfunktion
begründen keinen beherrschenden Einfluss. -/
theorem arbvg_herrschaft_vermutung :
    let mehrheit : Beteiligung := ⟨10, 0, 0, 100, 51, 0, 100, 0, 0⟩
    let keine : Beteiligung := ⟨10, 0, 0, 100, 50, 0, 100, 50, 0⟩
    arbvgBeherrscht mehrheit nein nein false false = ja ∧
    arbvgBeherrscht mehrheit ja nein false false = nein ∧
    arbvgBeherrscht mehrheit offen ja false false = offen ∧
    arbvgBeherrscht keine nein ja false false = ja ∧
    arbvgBeherrscht keine nein offen false false = offen ∧
    arbvgBeherrscht mehrheit nein ja true false = nein ∧
    arbvgBeherrscht mehrheit nein ja false true = nein := by decide

/-- Das Bestellrecht schlägt die Stimmenmehrheit, diese die Kapitalmehrheit; gleicher Rang entscheidet nichts.
Ein Unternehmen, dessen Grund nach Abs. 6 oder 7 nicht zählt oder widerlegt ist, geht nicht vor; ist der
Gegenbeweis offen, entscheidet der Rang nur, wenn er in beiden Fällen gleich ausfällt. -/
theorem arbvg_herrschaft_vorrang :
    let w (b : Beteiligung) : Bewerber := ⟨b, nein, false, false⟩
    let bestellt : Beteiligung := ⟨3, 2, 0, 100, 0, 0, 100, 0, 0⟩
    let stimmt : Beteiligung := ⟨3, 0, 0, 100, 60, 0, 100, 60, 0⟩
    let besitzt : Beteiligung := ⟨3, 0, 0, 100, 0, 0, 100, 60, 0⟩
    let nichts : Beteiligung := ⟨3, 0, 0, 100, 0, 0, 100, 0, 0⟩
    arbvgVorrang (w bestellt) (w stimmt) = some true ∧ arbvgVorrang (w stimmt) (w bestellt) = some false ∧
    arbvgVorrang (w stimmt) (w besitzt) = some true ∧ arbvgVorrang (w besitzt) (w nichts) = some true ∧
    arbvgVorrang (w stimmt) (w stimmt) = none ∧ arbvgKriteriumRang bestellt = 1 ∧
    arbvgKriteriumRang nichts = 4 ∧
    arbvgVorrang ⟨bestellt, nein, true, false⟩ (w stimmt) = some false ∧
    arbvgVorrang ⟨bestellt, nein, false, true⟩ (w stimmt) = some false ∧
    arbvgVorrang ⟨bestellt, ja, false, false⟩ (w stimmt) = some false ∧
    arbvgVorrang ⟨bestellt, offen, false, false⟩ (w stimmt) = none ∧
    arbvgVorrang ⟨stimmt, offen, false, false⟩ (w nichts) = none ∧
    arbvgVorrang (w bestellt) ⟨stimmt, offen, false, false⟩ = some true ∧
    arbvgVorrang ⟨bestellt, ja, false, false⟩ (w nichts) = none ∧
    arbvgVorrang (w ⟨0, 0, 0, 0, 0, 0, 100, 0, 60⟩) ⟨bestellt, ja, false, false⟩ = some true := by decide

/-- Ein Unternehmen M hält alle Anteile an T, T hält 60 % des Kapitals an E: M wird vermutet zu herrschen. -/
theorem arbvg_herrschaft_indirektes_kapital :
    arbvgVermutet ⟨0, 0, 0, 0, 0, 0, 100, 0, 60⟩ = true ∧ arbvgVermutet ⟨0, 0, 0, 0, 0, 0, 100, 0, 0⟩ = false ∧
    arbvgKapitalmehrheit ⟨0, 0, 0, 0, 0, 0, 100, 30, 21⟩ = true ∧
    arbvgKapitalmehrheit ⟨0, 0, 0, 0, 0, 0, 100, 30, 20⟩ = false := by decide

/-- Sitz im Mitgliedstaat vor Vertreter vor größtem Unternehmen; die Inlandsprüfung wird nur verdrängt, wenn
das ausländische Unternehmen dort aus einem der beiden Gründe herrschend ist. -/
theorem arbvg_herrschaft_recht :
    arbvgAnwendbaresRecht (some "DE") (some "FR") "IT" = "DE" ∧
    arbvgAnwendbaresRecht none (some "FR") "IT" = "FR" ∧
    arbvgAnwendbaresRecht none none "IT" = "IT" ∧
    arbvgInlandsregelVerdraengt true true false = true ∧
    arbvgInlandsregelVerdraengt true false true = true ∧
    arbvgInlandsregelVerdraengt true false false = false ∧
    arbvgInlandsregelVerdraengt false true true = false := by decide

end AustrianLawLean.ArbVG.EuropaGruppe176
