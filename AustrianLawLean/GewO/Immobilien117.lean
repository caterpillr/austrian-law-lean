import AustrianLawLean.GewO.Handwerk100
import AustrianLawLean.Grundlagen.Fristende

/-!
# Immobilientreuhänder (§ 117 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 117 (`NOR40194286`).

Zitate:
* **§ 117 GewO 1994:**
  * § 117 Abs 1: „Das Gewerbe der Immobilientreuhänder (§ 94 Z 35) umfasst die Tätigkeiten der Immobilienmakler, der Immobilienverwalter und der Bauträger.“
  * § 117 Abs 2 Satz 1: „Der Tätigkeitsbereich des Immobilienmaklers umfasst“
  * § 117 Abs 2 Z 1: „die Vermittlung des Kaufes, Verkaufes und Tausches von unbebauten und bebauten Grundstücken und von Rechten an Immobilien einschließlich der Vermittlung von Nutzungsrechten an Immobilien (wie sie zB durch Timesharing-Verträge erworben werden) und der Vermittlung des Kaufes, Verkaufes und Tausches von Wohnungen, Geschäftsräumen, Fertigteilhäusern und Unternehmen;“
  * § 117 Abs 2 Z 2: „die Vermittlung von Bestandverträgen über Immobilien einschließlich der Vermittlung von Bestandverträgen über Wohnungen, Geschäftsräume und Unternehmen;“
  * § 117 Abs 2 Z 3 Satz 1: „den Handel mit Immobilien einschließlich des Mietkaufes.“
  * § 117 Abs 2 Z 3 Satz 2: „Dazu zählt auch die Errichtung von Bauten, die der Makler als Bauherr durch befugte Gewerbetreibende zum Zweck der Weiterveräußerung als Ganzes ausführen lässt;“
  * § 117 Abs 2 Z 4: „die Vermittlung von Beteiligungen an Immobilienfonds;“
  * § 117 Abs 2 Z 5 Satz 1: „die Beratung und Betreuung für die in Z 1 bis 4 angeführten Geschäfte.“
  * § 117 Abs 2 Z 5 Satz 2: „Gewerbetreibende, die zur Ausübung dieser Tätigkeiten berechtigt sind, sind auch zur Vermittlung von Hypothekarkrediten sowie zur Vermittlung von Privatzimmern an Reisende zu vorübergehendem Aufenthalt sowie zur Führung eines Gästezimmernachweises berechtigt;“
  * § 117 Abs 2 Z 6: „die Durchführung der öffentlichen Versteigerung von Liegenschaften, Superädifikaten und Baurechten nach § 87c NO; § 158 ist anzuwenden.“
  * § 117 Abs 3 Satz 1: „Der Tätigkeitsbereich des Immobilienverwalters umfasst sämtliche Tätigkeiten, die zur Verwaltung von bebauten und unbebauten Liegenschaften, deren Erhaltung, Instandsetzung, Verbesserung und Sanierung notwendig und zweckmäßig sind.“
  * § 117 Abs 3 Satz 2: „Dazu zählt auch das Inkasso von Geldbeträgen sowie die Leistung von Zahlungen, die im Zusammenhang mit der Verwaltungstätigkeit stehen.“
  * § 117 Abs 3 Satz 3: „Immobilienverwalter sind weiters berechtigt,“
  * § 117 Abs 3 Z 1: „im Rahmen des Verwaltungsvertrages Haus- und Wohnungseigentümer in Steuerangelegenheiten zu beraten sowie Schriftstücke und Eingaben zu verfassen;“
  * § 117 Abs 3 Z 2: „Verwaltungstätigkeiten für einzelne Miteigentümer einer Liegenschaft durchzuführen, sofern dadurch kein Interessenkonflikt mit der Eigentümergemeinschaft entsteht, deren Liegenschaft sie verwalten;“
  * § 117 Abs 3 Z 3: „bei den von ihnen verwalteten Objekten einfache Reparatur- und Ausbesserungsarbeiten durchzuführen.“
  * § 117 Abs 4 Satz 1: „Der Tätigkeitsbereich des Bauträgers umfasst die organisatorische und kommerzielle Abwicklung von Bauvorhaben (Neubauten, durchgreifende Sanierungen) auf eigene oder fremde Rechnung sowie die hinsichtlich des Bauaufwandes einem Neubau gleichkommende Sanierung von Gebäuden.“
  * § 117 Abs 4 Satz 2: „Der Bauträger ist auch berechtigt, diese Gebäude zu verwerten.“
  * § 117 Abs 5: „Immobilientreuhänder sind auch berechtigt, im Rahmen ihrer Gewerbeberechtigung und ihres Auftrages ihre Auftraggeber vor Verwaltungsbehörden, Fonds, Förderungsstellen und Körperschaften öffentlichen Rechts sowie bei Gericht zu vertreten, sofern kein Anwaltszwang besteht.“
  * § 117 Abs 6: „Die Vertragserrichtung durch Immobilientreuhänder ist dann zulässig, wenn diese im Ausfüllen formularmäßig gestalteter Verträge besteht.“
  * § 117 Abs 7 Satz 1: „Die zur Ausübung des Gewerbes der Immobilienmakler (§ 94 Z 35) berechtigten Gewerbetreibenden haben für ihre Berufstätigkeit eine Vermögensschadenhaftpflichtversicherung mit einer Versicherungssumme von mindestens 100 000 Euro pro Schadensfall abzuschließen.“
  * § 117 Abs 7 Satz 2: „Für diese Pflichtversicherungssumme darf ein Selbstbehalt von höchstens fünf vH dieser Summe pro Schadensfall vereinbart werden.“
  * § 117 Abs 7 Satz 3: „Es ist zulässig, die Versicherungsleistung pro jährlicher Versicherungsperiode auf 300 000 Euro zu beschränken.“
  * § 117 Abs 7 Satz 4: „Die Vermögensschadenhaftpflichtversicherung muss bei einem Unternehmen erfolgen, das zum Geschäftsbetrieb in Österreich befugt ist.“
  * § 117 Abs 7 Satz 5: „Sofern die Tätigkeit der Vermittlung von Hypothekarkrediten gemäß Abs. 2 Z 5 nicht vom Gewerbewortlaut ausgenommen ist, muss zusätzlich die Berufshaftpflichtversicherung oder gleichwertige Garantie gemäß Art. 1 der Delegierten Verordnung (EU) Nr. 1125/2014 zur Ergänzung der Richtlinie 2014/17/EU des Europäischen Parlaments und des Rates im Hinblick auf technische Regulierungsstandards für die Mindestdeckungssumme der Berufshaftpflichtversicherung oder gleichwertigen Garantie für Kreditvermittler, ABl. Nr. L 305 vom 24.10.2014 S. 1 vorliegen.“
  * § 117 Abs 7 Satz 6: „Die zur Ausübung des Gewerbes der Immobilienverwalter (§ 94 Z 35) berechtigten Gewerbetreibenden haben für ihre Berufstätigkeit eine Vermögensschadenhaftpflichtversicherung mit einer Versicherungssumme von mindestens 400 000 Euro pro Schadensfall abzuschließen.“
  * § 117 Abs 7 Satz 7: „Für diese Pflichtversicherungssumme darf ein Selbstbehalt von höchstens fünf vH dieser Summe pro Schadensfall vereinbart werden.“
  * § 117 Abs 7 Satz 8: „Es ist zulässig, die Versicherungsleistung pro jährlicher Versicherungsperiode auf 1 200 000 Euro zu beschränken.“
  * § 117 Abs 7 Satz 9: „Die Vermögensschadenhaftpflichtversicherung muss bei einem Unternehmen erfolgen, das zum Geschäftsbetrieb in Österreich befugt ist.“
  * § 117 Abs 7 Satz 10: „Die zur Ausübung des Gewerbes der Bauträger (§ 94 Z 35) berechtigten Gewerbetreibenden haben für ihre Berufstätigkeit eine Vermögensschadenhaftpflichtversicherung mit einer Versicherungssumme von mindestens 1 000 000 Euro pro Schadensfall abzuschließen.“
  * § 117 Abs 7 Satz 11: „Für diese Pflichtversicherungssumme darf ein Selbstbehalt von höchstens fünf vH dieser Summe pro Schadensfall vereinbart werden.“
  * § 117 Abs 7 Satz 12: „Es ist zulässig, die Versicherungsleistung pro jährlicher Versicherungsperiode für Unternehmen mit einem jährlichen Umsatz von weniger als 2 000 000 Euro auf 1 500 000 Euro und für andere Unternehmen auf 3 000 000 Euro zu beschränken.“
  * § 117 Abs 7 Satz 13: „Die Vermögensschadenhaftpflichtversicherung muss bei einem Unternehmen erfolgen, das zum Geschäftsbetrieb in Österreich befugt ist.“
  * § 117 Abs 8: „Bei der Anmeldung des Gewerbes der Immobilientreuhänder ist zusätzlich zu den Erfordernissen gemäß § 339 Abs. 3 der Nachweis der Vermögensschadenhaftpflichtversicherung gemäß Abs. 7 zu erbringen.“
  * § 117 Abs 9 Satz 1: „Bei Leistungsfreiheit des Versicherers gegenüber dem Versicherungsnehmer aus der Vermögensschadenhaftpflichtversicherung gelten betreffend die Meldung des Versicherers an die für den Immobilientreuhänder örtlich zuständige Behörde und betreffend die Haftung des Versicherers in Ansehung eines Dritten die Bestimmungen des § 92 GewO 1994 und die Bestimmungen der §§ 158b bis 158i des VersVG, BGBl. Nr. 2/1959, in der geltenden Fassung.“
  * § 117 Abs 9 Satz 2: „§ 158c Abs. 2 VersVG gilt mit der Maßgabe, dass der Umstand, der das Nichtbestehen oder die Beendigung des Versicherungsverhältnisses zur Folge hat, gegenüber dem Dritten erst nach Ablauf von zwei Monaten wirksam wird, nachdem der Versicherer diesen Umstand der Behörde angezeigt hat.“
  * § 117 Abs 10 Satz 1: „Bei Wegfall einer Vermögensschadenhaftpflichtversicherung im Sinne von Abs. 7 hat die Behörde unverzüglich ein Gewerbeentziehungsverfahren einzuleiten und, wenn eine neuerliche Vermögensschadenhaftpflichtversicherung nicht unverzüglich nachgewiesen wird, die Gewerbeberechtigung längstens binnen zwei Monaten zu entziehen.“
  * § 117 Abs 10 Satz 2: „§ 361 Abs. 2 ist in diesem Fall nicht anzuwenden.“
  * § 117 Abs 10 Satz 3: „Beschwerden gegen Entziehungsbescheide kommt keine aufschiebende Wirkung zu.“
  * § 117 Abs 10 Satz 4: „Die Einleitung des Gewerbeentziehungsverfahrens ist im GISA zu vermerken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 117‘ 16 Treffer, Justiz keine Treffer.

* **VwGH Ra 2024/04/0305** (Rechtssatz, 27. Februar 2025): Wird der Versicherungsnachweis erst nach der Gewerbeanmeldung eingebracht, gilt:
  ECLI:AT:VWGH:2025:RA2024040305.L09 »kann erst der Tag des Einlangens dieses Nachweises bei der Behörde (vorausgesetzt, auch die übrigen Nachweise liegen vor) den Tag der Anmeldung begründen«.
* **VwGH Ra 2015/04/0026** (Rechtssatz, 20. Mai 2015): Für den Bauträger genügt der Bezug zu Dritten, wenn er während der Errichtung beabsichtigt ist: ECLI:AT:VWGH:2015:RA2015040026.L02.

## Befunde

* **Immobilientreuhänder dürfen ohne Anwalt vertreten, wo kein Anwaltszwang besteht (`vertretung_und_vertraege`).** Sie dürfen Verträge errichten, indem sie Formularverträge ausfüllen; ob darüber hinaus, sagt die Stelle nicht.
* **Die Pflichtversicherung hängt vom Bereich ab (`makler_und_verwalter_versicherung`, `bautraeger_umsatzgrenze`):** 100 000 Euro (Makler), 400 000 Euro (Verwalter), 1 000 000 Euro (Bauträger) je Schadensfall.
* **Fällt die Versicherung weg, ist die Gewerbeberechtigung binnen zwei Monaten zu entziehen (`entziehung_binnen_zwei_monaten`).**

## Annahmen

* Die zwei Monate des § 117 Abs 10 zählen ab dem Wegfall oder ab der Einleitung des Verfahrens; zwischen beiden Rechnungen ist offen (wie bei § 99 Abs 10). Ob ein freier Tag sie verschiebt, ist offen.
* Die zwei Monate gegenüber Dritten (§ 117 Abs 9) laufen ohne Verschiebung; am Tag des Ablaufs selbst wirkt der Umstand noch nicht.
* Der Selbstbehalt von fünf vH bezieht sich auf die vorgeschriebene Mindestsumme je Schadensfall.

## Nicht modelliert

* @nicht-modelliert 10007517/p117/abs9/satz1: Verweis auf § 92 und §§ 158b bis 158i VersVG.
* @nicht-modelliert 10007517/p117/abs10/satz3: Beschwerden gegen den Entziehungsbescheid haben nie aufschiebende Wirkung; der Satz hat keine Eingabe.
* @nicht-modelliert 10007517/p117/abs10/satz2: Ausschluss des § 361 Abs 2 (Verweis auf das Verfahren).
* @nicht-modelliert 10007517/p117/abs10/satz4: Vermerk im Gewerbeinformationssystem (GISA).

Die unverzügliche Einleitung des Entziehungsverfahrens (§ 117 Abs 10 Satz 1) ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 117 GewO | `bautraeger_umsatzgrenze`, `makler_und_verwalter_versicherung`, `entziehung_binnen_zwei_monaten`, `vertretung_und_vertraege`

namespace AustrianLawLean.GewO.Immobilien117

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Handwerk100 (Berechtigung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

def fassung117 : Datum := ⟨2017, 7, 18⟩

/-- Die drei Tätigkeitsbereiche der Immobilientreuhänder. -/
inductive Sparte where
  | makler
  | verwalter
  | bautraeger
  deriving DecidableEq, Repr

inductive Immobilientaetigkeit where
  /-- Vermittlung von Kauf, Verkauf, Tausch, Nutzungsrechten, Wohnungen, Geschäftsräumen, Unternehmen (Abs 2 Z 1). -/
  | vermittlungKauf
  /-- Vermittlung von Bestandverträgen (Z 2). -/
  | vermittlungBestand
  /-- Handel mit Immobilien, Mietkauf, als Bauherr errichtete Bauten zum Weiterverkauf als Ganzes (Z 3). -/
  | handelMitImmobilien
  | vermittlungImmobilienfonds
  /-- Beratung und Betreuung zu den Geschäften der Z 1 bis 4. -/
  | beratungZuZ1bis4
  | vermittlungHypothekarkredit
  /-- Privatzimmer an Reisende zu vorübergehendem Aufenthalt, Gästezimmernachweis. -/
  | vermittlungPrivatzimmer
  /-- Öffentliche Versteigerung nach § 87c NO. -/
  | versteigerungLiegenschaft
  /-- Verwaltung, Erhaltung, Instandsetzung, Verbesserung, Sanierung; Inkasso und Zahlungen dazu. -/
  | verwaltungSamtZahlungen
  /-- Steuerberatung der Haus- und Wohnungseigentümer im Rahmen des Verwaltungsvertrages, Schriftstücke. -/
  | steuerberatungImVerwaltungsvertrag
  /-- Verwaltung für einzelne Miteigentümer. -/
  | verwaltungEinzelnerMiteigentuemer (keinInteressenkonflikt : Wertung)
  /-- Einfache Reparaturen an verwalteten Objekten. -/
  | einfacheReparatur (verwaltetesObjekt : Bool)
  /-- Organisatorische und kommerzielle Abwicklung von Bauvorhaben und Sanierungen. -/
  | bauvorhabenAbwickeln
  /-- Verwertung dieser Gebäude. -/
  | gebaeudeVerwerten
  deriving Repr

/-- **§ 117 Abs 1 bis 4:** Gehört die Tätigkeit zum Bereich der Sparte (`gehoertZumGewerbe`) oder gibt die Stelle ein zusätzliches Recht
    (‚sind auch berechtigt‘, ‚sind weiters berechtigt‘: `nebenrecht`)? Außerhalb sagt die Stelle nur, dass sie nicht aus diesem Absatz folgt.

    @key 10007517/p117/abs1
    @key 10007517/p117/abs2/satz1
    @key 10007517/p117/abs2/z1
    @key 10007517/p117/abs2/z2
    @key 10007517/p117/abs2/z3/satz1
    @key 10007517/p117/abs2/z3/satz2
    @key 10007517/p117/abs2/z4
    @key 10007517/p117/abs2/z5/satz1
    @key 10007517/p117/abs2/z5/satz2
    @key 10007517/p117/abs2/z6
    @key 10007517/p117/abs3/satz1
    @key 10007517/p117/abs3/satz2
    @key 10007517/p117/abs3/satz3
    @key 10007517/p117/abs3/z1
    @key 10007517/p117/abs3/z2
    @key 10007517/p117/abs3/z3
    @key 10007517/p117/abs4/satz1
    @key 10007517/p117/abs4/satz2 -/
def immobilienBereich (tag : Datum) (s : Sparte) (t : Immobilientaetigkeit) : Option Berechtigung :=
  seit fassung117 tag (match s, t with
    | .makler, .vermittlungKauf => .gehoertZumGewerbe
    | .makler, .vermittlungBestand => .gehoertZumGewerbe
    | .makler, .handelMitImmobilien => .gehoertZumGewerbe
    | .makler, .vermittlungImmobilienfonds => .gehoertZumGewerbe
    | .makler, .beratungZuZ1bis4 => .gehoertZumGewerbe
    | .makler, .vermittlungHypothekarkredit => .nebenrecht
    | .makler, .vermittlungPrivatzimmer => .nebenrecht
    | .makler, .versteigerungLiegenschaft => .gehoertZumGewerbe
    | .verwalter, .verwaltungSamtZahlungen => .gehoertZumGewerbe
    | .verwalter, .steuerberatungImVerwaltungsvertrag => .nebenrecht
    | .verwalter, .verwaltungEinzelnerMiteigentuemer w => .aus w .nebenrecht .ausDieserStelleNicht
    | .verwalter, .einfacheReparatur v => if v then .nebenrecht else .ausDieserStelleNicht
    | .bautraeger, .bauvorhabenAbwickeln => .gehoertZumGewerbe
    | .bautraeger, .gebaeudeVerwerten => .nebenrecht
    | _, _ => .ausDieserStelleNicht)

/-- **§ 117 Abs 5:** Vertretung der Auftraggeber vor Verwaltungsbehörden, Fonds, Förderungsstellen, Körperschaften öffentlichen Rechts und bei Gericht
    im Rahmen der Berechtigung und des Auftrags, sofern kein Anwaltszwang besteht.

    @key 10007517/p117/abs5 -/
def vertretungZulaessig (tag : Datum) (imRahmenBerechtigung imRahmenAuftrag anwaltszwang : Bool) : Option Bool :=
  seit fassung117 tag (imRahmenBerechtigung && imRahmenAuftrag && !anwaltszwang)

/-- **§ 117 Abs 6:** Vertragserrichtung durch Immobilientreuhänder: zulässig, wenn sie im Ausfüllen formularmäßig gestalteter Verträge besteht.
    Für andere Vertragserrichtung sagt der Satz nichts Weiteres (keine Aussage, ob sie verboten ist).

    @key 10007517/p117/abs6 -/
def vertragErrichten (tag : Datum) (nurFormularAusfuellen : Bool) : Option Berechtigung :=
  seit fassung117 tag (if nurFormularAusfuellen then .nebenrecht else .ausDieserStelleNicht)

/-! ## § 117 Abs 7 und 8: Pflichtversicherung -/

/-- Mindestversicherungssumme je Schadensfall in Euro. -/
def mindestsumme : Sparte → Nat
  | .makler => 100000
  | .verwalter => 400000
  | .bautraeger => 1000000

/-- Die niedrigste zulässige Jahresbegrenzung in Euro. Beim Bauträger hängt sie vom Jahresumsatz ab (‚weniger als‘ 2 000 000 Euro). -/
def mindestJahresgrenze (s : Sparte) (jahresumsatz : Nat) : Nat :=
  match s with
  | .makler => 300000
  | .verwalter => 1200000
  | .bautraeger => if jahresumsatz < 2000000 then 1500000 else 3000000

structure Vertrag117 where
  summeJeFall : Nat
  /-- Begrenzung der Leistung je Versicherungsperiode; `none`: keine. -/
  jahresgrenze : Option Nat
  selbstbehalt : Nat
  versichererBefugt : Bool
  /-- Zusätzliche Deckung nach Art 1 der Delegierten Verordnung (EU) Nr 1125/2014 oder gleichwertige Garantie. -/
  hypothekarDeckung : Bool
  deriving DecidableEq, Repr

/-- **§ 117 Abs 7:** Genügt der Vertrag? Der Selbstbehalt darf höchstens fünf vH der Mindestsumme betragen; bei Maklern, deren Gewerbewortlaut die
    Hypothekarkreditvermittlung nicht ausschließt, kommt die Deckung für Kreditvermittler hinzu.

    @key 10007517/p117/abs7/satz1
    @key 10007517/p117/abs7/satz2
    @key 10007517/p117/abs7/satz3
    @key 10007517/p117/abs7/satz4
    @key 10007517/p117/abs7/satz5
    @key 10007517/p117/abs7/satz6
    @key 10007517/p117/abs7/satz7
    @key 10007517/p117/abs7/satz8
    @key 10007517/p117/abs7/satz9
    @key 10007517/p117/abs7/satz10
    @key 10007517/p117/abs7/satz11
    @key 10007517/p117/abs7/satz12
    @key 10007517/p117/abs7/satz13 -/
def versicherungGenuegt (tag : Datum) (s : Sparte) (jahresumsatz : Nat) (hypothekarVermittlungNichtAusgenommen : Bool) (v : Vertrag117) :
    Option Bool :=
  seit fassung117 tag (
    v.versichererBefugt && decide (mindestsumme s ≤ v.summeJeFall) &&
    (v.jahresgrenze.map fun g => decide (mindestJahresgrenze s jahresumsatz ≤ g)).getD true &&
    decide (v.selbstbehalt * 20 ≤ mindestsumme s) &&
    !(s = .makler && hypothekarVermittlungNichtAusgenommen && !v.hypothekarDeckung))

/-- **§ 117 Abs 8:** Bei der Anmeldung sind die Erfordernisse nach § 339 Abs 3 und zusätzlich der Nachweis der Versicherung zu erbringen.

    @key 10007517/p117/abs8 -/
def anmeldungVollstaendig (tag : Datum) (erfordernisseP339Abs3 versicherungsnachweis : Bool) : Option Bool :=
  seit fassung117 tag (erfordernisseP339Abs3 && versicherungsnachweis)

/-- **§ 117 Abs 9 Satz 2:** Wirkt der Umstand (Nichtbestehen, Ende) gegen den Dritten? Erst nach Ablauf von zwei Monaten nach der Anzeige an die
    Behörde. §§ 92 GewO und 158b bis 158i VersVG gelten sonst (nicht modelliert).

    @key 10007517/p117/abs9/satz2 -/
def wirktGegenDritte (tag anzeigeBehoerde : Datum) : Option Bool :=
  seit fassung117 tag (Datum.lt (Datum.plusMonate anzeigeBehoerde 2) tag)

inductive Entzug117 where
  /-- Neue Versicherung unverzüglich nachgewiesen: § 87 Abs 1 Z 4a verlangt die Entziehung beim Wegfall, § 117 Abs 10 nur ohne neuen Nachweis. -/
  | offen
  | entzugInDerFrist (w : Wertung)
  deriving DecidableEq, Repr

/-- **§ 117 Abs 10 Satz 1:** Wird eine neue Versicherung nicht unverzüglich nachgewiesen, ist längstens binnen zwei Monaten zu entziehen. Die Stelle
    sagt nicht, ab wann die zwei Monate laufen (Wegfall oder Einleitung): `ja`, wenn beide Lesarten eingehalten sind, `nein`, wenn keine, sonst
    `offen`. Mit unverzüglich nachgewiesener neuer Versicherung ist offen, ob zu entziehen ist (wie § 99 Abs 10 und § 87 Abs 1 Z 4d). Die
    unverzügliche Einleitung des Verfahrens ist nicht gerechnet.

    @key 10007517/p117/abs10/satz1 -/
def entzug (tag wegfall einleitung bescheid : Datum) (neueUnverzueglichNachgewiesen : Bool) : Option Entzug117 :=
  seit fassung117 tag (
    if neueUnverzueglichNachgewiesen then .offen
    else
      let abWegfall := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wegfall 2) bescheid
      let abEinleitung := rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einleitung 2) bescheid
      .entzugInDerFrist (if abWegfall = .ja then .ja else if abEinleitung = .nein then .nein else .offen))

/-! ## Sätze -/

theorem immobilien_taetigkeiten_je_sparte :
    immobilienBereich ⟨2026, 12, 25⟩ .makler .vermittlungKauf = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .vermittlungBestand = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .handelMitImmobilien = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .vermittlungImmobilienfonds = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .beratungZuZ1bis4 = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .vermittlungHypothekarkredit = some .nebenrecht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .vermittlungPrivatzimmer = some .nebenrecht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .makler .versteigerungLiegenschaft = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter .verwaltungSamtZahlungen = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter .steuerberatungImVerwaltungsvertrag = some .nebenrecht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter (.verwaltungEinzelnerMiteigentuemer .nein) = some .ausDieserStelleNicht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter (.verwaltungEinzelnerMiteigentuemer .ja) = some .nebenrecht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter (.einfacheReparatur true) = some .nebenrecht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter (.einfacheReparatur false) = some .ausDieserStelleNicht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .bautraeger .bauvorhabenAbwickeln = some .gehoertZumGewerbe ∧
    immobilienBereich ⟨2026, 12, 25⟩ .bautraeger .gebaeudeVerwerten = some .nebenrecht ∧
    immobilienBereich ⟨2026, 12, 25⟩ .verwalter .vermittlungKauf = some .ausDieserStelleNicht := by decide

theorem vertretung_und_vertraege :
    vertretungZulaessig ⟨2026, 12, 25⟩ true true false = some true ∧ vertretungZulaessig ⟨2026, 12, 25⟩ true true true = some false ∧
    vertretungZulaessig ⟨2026, 12, 25⟩ false true false = some false ∧ vertretungZulaessig ⟨2026, 12, 25⟩ true false false = some false ∧
    vertragErrichten ⟨2026, 12, 25⟩ true = some .nebenrecht ∧ vertragErrichten ⟨2026, 12, 25⟩ false = some .ausDieserStelleNicht ∧
    anmeldungVollstaendig ⟨2026, 12, 25⟩ true true = some true ∧ anmeldungVollstaendig ⟨2026, 12, 25⟩ true false = some false ∧
    anmeldungVollstaendig ⟨2026, 12, 25⟩ false true = some false := by decide

/-- Bauträger unter 2 000 000 Euro Umsatz dürfen auf 1 500 000 begrenzen, ab 2 000 000 nur auf 3 000 000. -/
theorem bautraeger_umsatzgrenze :
    versicherungGenuegt ⟨2026, 12, 25⟩ .bautraeger 1999999 false ⟨1000000, some 1500000, 50000, true, false⟩ = some true ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .bautraeger 2000000 false ⟨1000000, some 1500000, 50000, true, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .bautraeger 2000000 false ⟨1000000, some 3000000, 50000, true, false⟩ = some true := by decide

theorem makler_und_verwalter_versicherung :
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 false ⟨100000, some 300000, 5000, true, false⟩ = some true ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 false ⟨99999, some 300000, 5000, true, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 false ⟨100000, some 299999, 5000, true, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 false ⟨100000, none, 5001, true, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 false ⟨100000, none, 5000, false, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 true ⟨100000, none, 5000, true, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .makler 0 true ⟨100000, none, 5000, true, true⟩ = some true ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .verwalter 0 true ⟨400000, some 1200000, 20000, true, false⟩ = some true ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .verwalter 0 false ⟨400000, some 1199999, 20000, true, false⟩ = some false := by decide

theorem nachhaftung_zwei_monate :
    wirktGegenDritte ⟨2027, 3, 10⟩ ⟨2027, 1, 10⟩ = some false ∧ wirktGegenDritte ⟨2027, 3, 11⟩ ⟨2027, 1, 10⟩ = some true := by decide +kernel

/-- Wegfall am 4. Jänner 2027, Verfahren am 11. Jänner eingeleitet: Entziehung bis 4. März sicher rechtzeitig, nach dem 11. März sicher zu spät. -/
theorem entziehung_binnen_zwei_monaten :
    entzug ⟨2027, 4, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false = some (.entzugInDerFrist .ja) ∧
    entzug ⟨2027, 4, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 8⟩ false = some (.entzugInDerFrist .offen) ∧
    entzug ⟨2027, 4, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ false = some (.entzugInDerFrist .nein) ∧
    entzug ⟨2027, 4, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ true = some .offen := by decide +kernel

theorem bautraeger_grenzbetraege :
    versicherungGenuegt ⟨2026, 12, 25⟩ .bautraeger 1999999 false ⟨1000000, some 1499999, 50000, true, false⟩ = some false ∧
    versicherungGenuegt ⟨2026, 12, 25⟩ .bautraeger 2000000 false ⟨1000000, some 2999999, 50000, true, false⟩ = some false := by decide

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem immobilien_fassungsgrenzen_gewo5 :
    (immobilienBereich ⟨2017, 7, 17⟩ .makler .vermittlungKauf).isSome = false ∧ (immobilienBereich ⟨2017, 7, 18⟩ .makler .vermittlungKauf).isSome = true ∧
    (vertretungZulaessig ⟨2017, 7, 17⟩ true true false).isSome = false ∧ (vertretungZulaessig ⟨2017, 7, 18⟩ true true false).isSome = true ∧
    (vertragErrichten ⟨2017, 7, 17⟩ true).isSome = false ∧ (vertragErrichten ⟨2017, 7, 18⟩ true).isSome = true ∧
    (versicherungGenuegt ⟨2017, 7, 17⟩ .bautraeger 1999999 false ⟨1000000, some 1500000, 50000, true, false⟩).isSome = false ∧ (versicherungGenuegt ⟨2017, 7, 18⟩ .bautraeger 1999999 false ⟨1000000, some 1500000, 50000, true, false⟩).isSome = true ∧
    (anmeldungVollstaendig ⟨2017, 7, 17⟩ true true).isSome = false ∧ (anmeldungVollstaendig ⟨2017, 7, 18⟩ true true).isSome = true ∧
    (wirktGegenDritte ⟨2017, 7, 17⟩ ⟨2027, 1, 10⟩).isSome = false ∧ (wirktGegenDritte ⟨2017, 7, 18⟩ ⟨2027, 1, 10⟩).isSome = true ∧
    (entzug ⟨2017, 7, 17⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false).isSome = false ∧ (entzug ⟨2017, 7, 18⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Immobilien117
