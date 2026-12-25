import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.FortbetriebDauer42
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Name, Bezeichnung der Betriebsstätte und Staatswappen (§§ 63, 64 und 66 bis 68 GewO 1994)

Ein Gewerbetreibender muss seinen Namen führen, Betriebsstätten außen kennzeichnen und darf das Bundeswappen nur mit Auszeichnung verwenden. Die Regel für den Fortführer eines Betriebs (§ 65) steht in
`GewO.FortbetriebDauer42`.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 63 (`NOR40168088`) seit 27. März 2015, § 64 (`NOR40084836`) seit 1. Jänner 2007,
§ 66 (`NOR12082321`) seit 19. März 1994, § 68 (`NOR12088823`) seit 1. Juli 1996. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 63 GewO** (`NOR40168088`):
  * § 63 Abs 1 Satz 1: „Gewerbetreibende, die natürliche Personen und keine im Firmenbuch eingetragene Unternehmer sind, haben sich bei der äußeren Bezeichnung der Betriebsstätten und bei der Abgabe der Unterschrift ihres Namens zu bedienen.“
  * § 63 Abs 1 Satz 2: „Auf Geschäftsbriefen und Bestellscheinen, die auf Papier oder in sonstiger Weise an einen bestimmten Empfänger gerichtet sind, sowie auf einer Website haben sie ihren Namen und den Standort der Gewerbeberechtigung anzugeben.“
  * § 63 Abs 1 Satz 3: „Im übrigen Geschäftsverkehr, insbesondere in Ankündigungen, dürfen Abkürzungen des Namens oder andere Bezeichnungen verwendet werden, wenn die verwendeten Ausdrücke zur Kennzeichnung des Unternehmens geeignet sind und Unterscheidungskraft besitzen.“
  * § 63 Abs 1 Satz 4: „Die Ausdrücke dürfen keine Angaben enthalten, die geeignet sind, über geschäftliche Verhältnisse, die für die angesprochenen Verkehrskreise wesentlich sind, irrezuführen.“
  * § 63 Abs 1 Satz 5: „Die sich aus den §§ 5 und 6 ECG, BGBl. I Nr. 152/2001 ergebenden Verpflichtungen werden durch diese Bestimmungen nicht berührt.“
  * § 63 Abs 1 Satz 6: „Nicht zur Kennzeichnung des Unternehmens geeignet ist die bloße Angabe einer Telefonnummer, eines Postfaches oder die Angabe von E-Mail-Adressen, die keine kennzeichnungskräftigen Ausdrücke enthalten.“
  * § 63 Abs 2 Satz 1: „Gewerbetreibende, die juristische Personen und nicht in das Firmenbuch eingetragen sind, haben sich zur äußeren Bezeichnung der Betriebsstätten und bei Abgabe der Unterschrift im Geschäftsverkehr ihres gesetzlichen oder in den Statuten festgelegten Namens zu bedienen.“
  * § 63 Abs 2 Satz 2: „Im Übrigen gilt Abs. 1 sinngemäß.“
  * § 63 Abs 3 Satz 1: „Für Gewerbetreibende, die in das Firmenbuch eingetragene Unternehmer sind, gelten §§ 14 und 17 bis 37 sowie 907 Abs. 3 des Unternehmensgesetzbuches – UGB, BGBl. I Nr. 120/2005.“
  * § 63 Abs 3 Satz 2: „Absatz 1 vorletzter und letzter Satz ist auch auf diese Gewerbetreibenden anzuwenden.“
  * § 63 Abs 4: „Änderungen des Namens durch die in Abs. 1 genannten Gewerbetreibenden sind innerhalb von vier Wochen der Behörde anzuzeigen, sofern die Namensänderung weder im Zentralen Personenstandsregister noch im Zentralen Melderegister verzeichnet wird.“
* **§ 64 GewO** (`NOR40084836`):
  * § 64: „Dem Namen dürfen nach Maßgabe des § 63 Abs. 1 zweiter und dritter Satz Zusätze beigefügt werden.“
* **§ 66 GewO** (`NOR12082321`):
  * § 66 Abs 1 Satz 1: „Die Gewerbetreibenden sind verpflichtet, ihre Betriebsstätten mit einer äußeren Geschäftsbezeichnung zu versehen.“
  * § 66 Abs 1 Satz 2: „Diese Verpflichtung gilt auch für Betriebsstätten, die einer nur vorübergehenden Ausübung eines Gewerbes dienen, ferner für Magazine und dgl., für Gewinnungsstätten und für Baustellen.“
  * § 66 Abs 2: „Die äußere Geschäftsbezeichnung hat zumindest den Namen des Gewerbetreibenden (§ 63) und einen im Rahmen der Gewerbeberechtigung gehaltenen unmißverständlichen Hinweis auf den Gegenstand des Gewerbes in gut sichtbarer Schrift zu enthalten.“
  * § 66 Abs 3: „Für Automaten, die nicht in unmittelbarem örtlichem Zusammenhang mit einer Betriebsstätte betrieben werden, gilt Abs. 2 mit der Maßgabe, daß auch der Standort des Gewerbetreibenden anzugeben ist.“
  * § 66 Abs 4 Satz 1: „Wird die Tätigkeit eines Gewerbetreibenden in der Stätte einer anderen wenn auch nicht den Bestimmungen dieses Bundesgesetzes unterliegenden regelmäßigen Tätigkeit ausgeübt und ist diese Tätigkeit des Gewerbetreibenden ihrer Art oder ihrem Umfang nach im Verhältnis zu der anderen Tätigkeit von untergeordneter Bedeutung, so ist die Verpflichtung zur äußeren Bezeichnung der Betriebsstätte erfüllt, wenn der Gewerbetreibende eine solche Betriebsstätte mit einer Aufschrift kennzeichnet, die zumindest seinen Namen (§ 63) und einen im Rahmen der Gewerbeberechtigung gehaltenen unmißverständlichen Hinweis auf den Gegenstand des Gewerbes in gut sichtbarer Schrift enthält.“
  * § 66 Abs 4 Satz 2: „Die Kennzeichnung hat so zu erfolgen, daß einer Irreführung über die Person des Gewerbetreibenden und den Gegenstand des Gewerbes vorgebeugt wird.“
* **§ 68 GewO** (`NOR12088823`):
  * § 68 Abs 1 Satz 2: „Dieses Recht wird durch eine Änderung der Rechtsform sowie durch einen Wechsel in der Person des Inhabers des ausgezeichneten Unternehmens nicht berührt.“
  * § 68 Abs 2 Satz 1: „Die Auszeichnung gemäß Abs. 1 darf nur verliehen werden, wenn das Unternehmen“
  * § 68 Abs 2 Z 1: „im Firmenbuch eingetragen ist,“
  * § 68 Abs 2 Z 2: „sich durch außergewöhnliche Leistungen um die österreichische Wirtschaft Verdienste erworben hat und“
  * § 68 Abs 2 Z 3: „in dem betreffenden Wirtschaftszweig eine führende und allgemein geachtete Stellung einnimmt.“
  * § 68 Abs 3: „Vor der Verleihung der Auszeichnung gemäß Abs. 1 hat der Bundesminister für wirtschaftliche Angelegenheiten die Bundeskammer der gewerblichen Wirtschaft und die Bundeskammer für Arbeiter und Angestellte aufzufordern, innerhalb einer Frist von zwei Monaten ein Gutachten abzugeben.“
  * § 68 Abs 4: „Der Bundesminister für wirtschaftliche Angelegenheiten hat die Auszeichnung zu widerrufen, wenn das Bundeswappen trotz Abmahnung nicht der Vorschrift des Abs. 1 entsprechend geführt wird oder wenn die Voraussetzungen für die Verleihung der Auszeichnung nach Abs. 2 nicht mehr gegeben sind.“
  * § 68 Abs 5: „Gewerbliche Unternehmen, denen die Auszeichnung gemäß Abs. 1 nicht verliehen worden ist, dürfen das Bundeswappen im geschäftlichen Verkehr nicht führen.“
* **§ 376 Z 10 GewO** (`NOR40281316`):
  * § 376 Z 10: „§ 68 Abs. 1 gilt sinngemäß auch für Unternehmen, denen die Auszeichnung, im geschäftlichen Verkehr das Bundeswappen der Republik Österreich zu führen, vor dem Inkrafttreten der Gewerbeordnung 1973 verliehen wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 63‘ 1, ‚§ 66‘ keine, ‚§ 68‘ 1 Treffer; Justiz ‚§ 63‘ keine.

* **VwGH 2000/04/0147** (Rechtssatz, 8. November 2000, § 63 Abs 1 einer Vorfassung):
  Bloß ein Postfach oder eine Telefonnummer reicht nicht: ECLI:AT:VWGH:2000:2000040147.X01 »Die bloße Angabe eines Postfaches oder einer Telefonnummer kann jedenfalls nicht als "andere Bezeichnung"«.
* **VwGH 96/04/0111** (Rechtssatz, 18. Juni 1996, § 68):
  Die Auszeichnung ist ein persönliches Recht und gehört nicht zur Konkursmasse: ECLI:AT:VWGH:1996:1996040111.X01 »um ein persönliches Recht, das ebenso wie die Gewerbeberechtigung«.

## Befunde

* **Ein Einzelunternehmer ohne Firmenbucheintrag muss auf der Website Namen und Standort angeben (`website_name_und_standort`).**
* **Nur eine Telefonnummer, ein Postfach oder eine E-Mail-Adresse ohne Namensteil kennzeichnet ein Unternehmen nicht (`nur_kontakt`).**
* **Das Bundeswappen darf ohne Auszeichnung nicht im Geschäft verwendet werden (`wappen_ohne_auszeichnung`).** Eine vor 1973 verliehene Auszeichnung zählt.
* **Wer die Auszeichnung hat, verliert sie durch eine neue Rechtsform oder einen neuen Inhaber nicht (`recht_bleibt_beim_wechsel`).**

## Annahmen

* ‚Nach Maßgabe des § 63 Abs. 1 zweiter und dritter Satz‘ (§ 64): Satz 4 (Irreführung) ist nicht genannt; bei einem irreführenden Zusatz antwortet das Modell `offen`.
* § 376 Z 9b (Übergang zu § 63 Abs 1 bis 1. Jänner 2010) ist durch Zeitablauf erledigt und nicht gerechnet.
* Die Frist des § 63 Abs 4 rechnet das Modell mit `Grundlagen.Fristende` (Karfreitag und Verschiebung nach AVG oder Fristenübereinkommen offen, wo sie auseinanderfallen). Wird die Anzeige in der Frist
  zur Post gegeben und langt sie später ein, ist es `offen`.

## Nicht modelliert

* @nicht-modelliert 10007517/p67/t1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p68/abs1/satz1: Ermessen des Bundesministers (‚kann‘); die Voraussetzungen der Verleihung stehen in Abs 2.
* @nicht-modelliert 10007517/p63/abs1/satz5: Die §§ 5 und 6 ECG gelten daneben; eigene Pflichten nach `ECG.Informationspflichten`, hier knüpft keine Folge daran.
* Die Firmenregeln der §§ 14 und 17 bis 37 UGB und § 907 Abs 3 UGB (`UGB.Firma`, `UGB.Geschaeftsbriefe`); Informationspflichten nach §§ 5 und 6 ECG (`ECG.Informationspflichten`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63, 64, 66 bis 68 GewO | `website_name_und_standort`, `nur_kontakt`, `wappen_ohne_auszeichnung`, `recht_bleibt_beim_wechsel`

namespace AustrianLawLean.GewO.Bezeichnung63

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.FortbetriebDauer42 (mitPostaufgabe)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

def fassung63 : Datum := ⟨2015, 3, 27⟩
def fassung64 : Datum := ⟨2007, 1, 1⟩
def fassung66 : Datum := ⟨1994, 3, 19⟩
def fassung68 : Datum := ⟨1996, 7, 1⟩

/-- Die Person des Gewerbetreibenden. -/
inductive Person where
  | natuerlicheOhneFirmenbuch
  | juristischeOhneFirmenbuch
  | imFirmenbuch
  deriving DecidableEq, Repr

/-- Welchen Namen man nach außen und bei der Unterschrift führt. -/
inductive Namensregel where
  | eigenerName
  | gesetzlicherOderStatutarischerName
  /-- §§ 14, 17 bis 37 und 907 Abs 3 UGB. -/
  | ugb
  deriving DecidableEq, Repr

/-- **§ 63 Abs 1 Satz 1, Abs 2 Satz 1 und Abs 3 Satz 1:** die Namensregel für Außenbezeichnung und Unterschrift.

    @key 10007517/p63/abs1/satz1
    @key 10007517/p63/abs2/satz1
    @key 10007517/p63/abs3/satz1 -/
def namensregel (tag : Datum) (p : Person) : Option Namensregel :=
  seit fassung63 tag (match p with
    | .natuerlicheOhneFirmenbuch => .eigenerName
    | .juristischeOhneFirmenbuch => .gesetzlicherOderStatutarischerName
    | .imFirmenbuch => .ugb)

/-- Wo der Name steht. -/
inductive Medium where
  /-- Geschäftsbrief an einen bestimmten Empfänger. -/
  | geschaeftsbriefAnEmpfaenger
  | bestellscheinAnEmpfaenger
  | website
  | sonstiges
  deriving DecidableEq, Repr

/-- Was anzugeben ist. -/
inductive Angaben where
  | nameUndStandort
  | ugb
  /-- § 63 Abs 1 Satz 2 verlangt dort nichts. -/
  | keineNachSatz2
  deriving DecidableEq, Repr

/-- **§ 63 Abs 1 Satz 2 und Abs 2 Satz 2:** Angaben auf Geschäftsbriefen, Bestellscheinen und Website.

    @key 10007517/p63/abs1/satz2
    @key 10007517/p63/abs2/satz2 -/
def angaben (tag : Datum) (p : Person) (m : Medium) : Option Angaben :=
  seit fassung63 tag (match p with
    | .imFirmenbuch => .ugb
    | _ => match m with | .sonstiges => .keineNachSatz2 | _ => .nameUndStandort)

/-- Ein Ausdruck, der anstelle des Namens verwendet wird. -/
structure Ausdruck where
  /-- Nur eine Telefonnummer, ein Postfach oder eine E-Mail-Adresse ohne kennzeichnungskräftigen Ausdruck. -/
  nurKontaktangabe : Bool
  geeignetZurKennzeichnung : Wertung
  unterscheidungskraft : Wertung
  /-- Geeignet, über für die Verkehrskreise wesentliche geschäftliche Verhältnisse irrezuführen. -/
  irrefuehrungsgeeignet : Wertung
  deriving Repr

/-- **§ 63 Abs 1 Satz 6:** Kennzeichnet der Ausdruck das Unternehmen? Bloße Kontaktangaben nicht.

    @key 10007517/p63/abs1/satz6 -/
def kennzeichnet (tag : Datum) (a : Ausdruck) : Option Wertung :=
  seit fassung63 tag (if a.nurKontaktangabe then .nein else a.geeignetZurKennzeichnung)

/-- **§ 63 Abs 1 Satz 3, 4 und 6 und Abs 3 Satz 2:** Darf der Ausdruck im übrigen Geschäftsverkehr verwendet werden? Für Firmenbuch-Unternehmer
    nennt Abs 3 nur den vorletzten und letzten Satz (ECG und Kontaktangaben); sonst gelten für sie die Firmenregeln des UGB.

    @key 10007517/p63/abs1/satz3
    @key 10007517/p63/abs1/satz4
    @key 10007517/p63/abs3/satz2 -/
def ausdruckZulaessig (tag : Datum) (p : Person) (a : Ausdruck) : Option Wertung :=
  seit fassung63 tag (
    let geeignet := if a.nurKontaktangabe then .nein else a.geeignetZurKennzeichnung
    match p with
    | .imFirmenbuch => if a.nurKontaktangabe then .nein else .offen
    | _ => Wertung.und geeignet (Wertung.und a.unterscheidungskraft (Wertung.nicht a.irrefuehrungsgeeignet)))

/-- **§ 64:** Darf dem Namen ein Zusatz beigefügt werden? Nach den Maßstäben des § 63 Abs 1 Satz 2 und 3 (geeignet, unterscheidungskräftig);
    bei Irreführungsgefahr offen.

    @key 10007517/p64/t1 -/
def zusatzZulaessig (tag : Datum) (a : Ausdruck) : Option Wertung :=
  seit fassung64 tag (
    let grund := Wertung.und (if a.nurKontaktangabe then .nein else a.geeignetZurKennzeichnung) a.unterscheidungskraft
    match grund, a.irrefuehrungsgeeignet with
    | .nein, _ => .nein
    | g, .nein => g
    | _, _ => .offen)

/-- **§ 63 Abs 4:** Ist die Namensänderung anzuzeigen und ist sie rechtzeitig? Nur Personen des Abs 1, nur wenn weder das Zentrale Personenstandsregister
    noch das Melderegister sie verzeichnet; binnen vier Wochen. -/
def namensaenderungAnzeigepflichtig (tag : Datum) (p : Person) (imZprOderZmrVerzeichnet : Bool) : Option Bool :=
  seit fassung63 tag (decide (p = .natuerlicheOhneFirmenbuch) && !imZprOderZmrVerzeichnet)

/-- **§ 63 Abs 4:** Ist eine Anzeige an diesem Tag noch rechtzeitig?

    @key 10007517/p63/abs4 -/
def namensaenderungRechtzeitig (aenderung einlangen : Datum) (postaufgabe : Option Datum) : Option Wertung :=
  seit fassung63 aenderung (mitPostaufgabe (rechtzeitigMitOderOhneVerschiebung (aenderung.plusTage 28)) einlangen postaufgabe)

/-! ## § 66: Bezeichnung der Betriebsstätten -/

/-- Wo die Bezeichnung anzubringen ist. -/
inductive Stelle66 where
  /-- Betriebsstätte, auch vorübergehend, Magazin, Gewinnungsstätte oder Baustelle. -/
  | betriebsstaette
  /-- Automat ohne unmittelbaren örtlichen Zusammenhang mit einer Betriebsstätte. -/
  | automatOhneZusammenhang
  /-- In der Stätte einer anderen regelmäßigen Tätigkeit mit untergeordneter Bedeutung der eigenen. -/
  | nebenAndererTaetigkeit
  deriving DecidableEq, Repr

/-- Was die Aufschrift enthält. -/
structure Aufschrift where
  nameDesGewerbetreibenden : Bool
  hinweisAufGegenstand : Bool
  gutSichtbar : Bool
  standortAngegeben : Bool
  beugtIrrefuehrungVor : Wertung
  deriving Repr

/-- **§ 66 Abs 1 bis 4:** Erfüllt die Aufschrift die Pflicht? Name, unmissverständlicher Hinweis und gut sichtbar; beim Automaten auch der Standort;
    neben anderer Tätigkeit zusätzlich ohne Irreführung.

    @key 10007517/p66/abs1/satz1
    @key 10007517/p66/abs1/satz2
    @key 10007517/p66/abs2
    @key 10007517/p66/abs3
    @key 10007517/p66/abs4/satz1
    @key 10007517/p66/abs4/satz2 -/
def bezeichnungErfuellt (tag : Datum) (s : Stelle66) (a : Aufschrift) : Option Wertung :=
  seit fassung66 tag (
    let grund := a.nameDesGewerbetreibenden && a.hinweisAufGegenstand && a.gutSichtbar
    match s with
    | .betriebsstaette => Wertung.ofBool grund
    | .automatOhneZusammenhang => Wertung.ofBool (grund && a.standortAngegeben)
    | .nebenAndererTaetigkeit => Wertung.und (Wertung.ofBool grund) a.beugtIrrefuehrungVor)

/-! ## § 68: Bundeswappen -/

/-- Die Voraussetzungen der Verleihung. -/
structure Unternehmen where
  imFirmenbuch : Bool
  verdienste : Wertung
  fuehrendeStellung : Wertung
  deriving Repr

/-- **§ 68 Abs 2:** Darf die Auszeichnung verliehen werden? Nur bei allen drei Voraussetzungen.

    @key 10007517/p68/abs2/satz1
    @key 10007517/p68/abs2/z1
    @key 10007517/p68/abs2/z2
    @key 10007517/p68/abs2/z3 -/
def darfVerliehenWerden (tag : Datum) (u : Unternehmen) : Option Wertung :=
  seit fassung68 tag (Wertung.und (Wertung.ofBool u.imFirmenbuch) (Wertung.und u.verdienste u.fuehrendeStellung))

/-- Woher die Auszeichnung stammt. -/
inductive Verleihung where
  | nachDiesemGesetz
  /-- Vor dem Inkrafttreten der Gewerbeordnung 1973 verliehen (§ 376 Z 10). -/
  | vorGewO1973
  | keine
  deriving DecidableEq, Repr

/-- **§ 68 Abs 5 und § 376 Z 10:** Darf das Unternehmen das Bundeswappen im Geschäftsverkehr führen? Ohne Auszeichnung nicht.

    @key 10007517/p68/abs5 -/
def darfWappenFuehren (tag : Datum) (v : Verleihung) : Option Bool :=
  seit fassung68 tag (decide (v ≠ .keine))

/-- Was sich am ausgezeichneten Unternehmen ändert. -/
inductive Aenderung68 where
  | rechtsform
  | inhaber
  | anderes
  deriving DecidableEq, Repr

/-- Ob das Recht durch die Änderung berührt wird. -/
inductive Recht68 where
  | unberuehrt
  /-- Ohne Auszeichnung gibt es kein Recht, das berührt werden könnte. -/
  | nichtVerliehen
  /-- § 68 Abs 1 Satz 2 nennt diese Änderung nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 Satz 2 und § 376 Z 10:** Berührt die Änderung das Recht?

    @key 10007517/p68/abs1/satz2 -/
def rechtBleibt (tag : Datum) (v : Verleihung) (a : Aenderung68) : Option Recht68 :=
  seit fassung68 tag (
    if v = .keine then .nichtVerliehen
    else match a with
    | .rechtsform | .inhaber => .unberuehrt
    | .anderes => .nichtGeregelt)

/-- **§ 68 Abs 3:** Langt das Gutachten der Kammer innerhalb der zwei Monate ab der Aufforderung ein?

    @key 10007517/p68/abs3 -/
def gutachtenFristgerecht68 (aufforderung einlangen : Datum) : Option Wertung :=
  seit fassung68 aufforderung (rechtzeitigMitOderOhneVerschiebung (aufforderung.plusMonate 2) einlangen)

/-- **§ 68 Abs 4:** Ist die Auszeichnung zu widerrufen? Bei vorschriftswidriger Führung trotz Abmahnung oder wenn die Voraussetzungen wegfallen.

    @key 10007517/p68/abs4 -/
def zuWiderrufen (tag : Datum) (nichtVorschriftsgemaessTrotzAbmahnung voraussetzungenWeggefallen : Wertung) : Option Wertung :=
  seit fassung68 tag (Wertung.oder nichtVorschriftsgemaessTrotzAbmahnung voraussetzungenWeggefallen)

/-! ## Sätze und Beispiele -/

def tag0 : Datum := ⟨2026, 3, 1⟩

theorem namensfuehrung :
    namensregel tag0 .natuerlicheOhneFirmenbuch = some .eigenerName ∧
    namensregel tag0 .juristischeOhneFirmenbuch = some .gesetzlicherOderStatutarischerName ∧
    namensregel tag0 .imFirmenbuch = some .ugb ∧ namensregel ⟨2015, 3, 26⟩ .imFirmenbuch = none := by decide +kernel

theorem website_name_und_standort :
    angaben tag0 .natuerlicheOhneFirmenbuch .website = some .nameUndStandort ∧
    angaben tag0 .natuerlicheOhneFirmenbuch .geschaeftsbriefAnEmpfaenger = some .nameUndStandort ∧
    angaben tag0 .natuerlicheOhneFirmenbuch .bestellscheinAnEmpfaenger = some .nameUndStandort ∧
    angaben tag0 .juristischeOhneFirmenbuch .website = some .nameUndStandort ∧
    angaben tag0 .natuerlicheOhneFirmenbuch .sonstiges = some .keineNachSatz2 ∧
    angaben tag0 .imFirmenbuch .website = some .ugb := by decide +kernel

def beispielAusdruck : Ausdruck :=
  { nurKontaktangabe := false, geeignetZurKennzeichnung := .ja, unterscheidungskraft := .ja, irrefuehrungsgeeignet := .nein }

theorem nur_kontakt :
    kennzeichnet tag0 { beispielAusdruck with nurKontaktangabe := true } = some .nein ∧
    ausdruckZulaessig tag0 .natuerlicheOhneFirmenbuch { beispielAusdruck with nurKontaktangabe := true } = some .nein ∧
    ausdruckZulaessig tag0 .imFirmenbuch { beispielAusdruck with nurKontaktangabe := true } = some .nein ∧
    ausdruckZulaessig tag0 .imFirmenbuch beispielAusdruck = some .offen ∧
    zusatzZulaessig tag0 { beispielAusdruck with nurKontaktangabe := true } = some .nein := by decide +kernel

theorem ausdruecke :
    kennzeichnet tag0 beispielAusdruck = some .ja ∧
    ausdruckZulaessig tag0 .natuerlicheOhneFirmenbuch beispielAusdruck = some .ja ∧
    ausdruckZulaessig tag0 .natuerlicheOhneFirmenbuch { beispielAusdruck with unterscheidungskraft := .nein } = some .nein ∧
    ausdruckZulaessig tag0 .natuerlicheOhneFirmenbuch { beispielAusdruck with irrefuehrungsgeeignet := .ja } = some .nein ∧
    ausdruckZulaessig tag0 .natuerlicheOhneFirmenbuch { beispielAusdruck with geeignetZurKennzeichnung := .offen } = some .offen ∧
    zusatzZulaessig tag0 beispielAusdruck = some .ja ∧
    zusatzZulaessig tag0 { beispielAusdruck with irrefuehrungsgeeignet := .ja } = some .offen ∧
    zusatzZulaessig tag0 { beispielAusdruck with unterscheidungskraft := .nein } = some .nein := by decide +kernel

/-- Änderung Mo, 2. März 2026: vier Wochen bis Mo, 30. März. -/
theorem namensaenderung :
    namensaenderungAnzeigepflichtig tag0 .natuerlicheOhneFirmenbuch false = some true ∧
    namensaenderungAnzeigepflichtig tag0 .natuerlicheOhneFirmenbuch true = some false ∧
    namensaenderungAnzeigepflichtig tag0 .juristischeOhneFirmenbuch false = some false ∧
    namensaenderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none = some .ja ∧
    namensaenderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none = some .nein ∧
    namensaenderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ (some ⟨2026, 3, 30⟩) = some .offen ∧
    namensaenderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (some ⟨2026, 3, 31⟩) = some .nein := by decide +kernel

def beispielAufschrift : Aufschrift :=
  { nameDesGewerbetreibenden := true, hinweisAufGegenstand := true, gutSichtbar := true, standortAngegeben := false, beugtIrrefuehrungVor := .ja }

theorem aufschrift :
    bezeichnungErfuellt tag0 .betriebsstaette beispielAufschrift = some .ja ∧
    bezeichnungErfuellt tag0 .betriebsstaette { beispielAufschrift with nameDesGewerbetreibenden := false } = some .nein ∧
    bezeichnungErfuellt tag0 .betriebsstaette { beispielAufschrift with hinweisAufGegenstand := false } = some .nein ∧
    bezeichnungErfuellt tag0 .betriebsstaette { beispielAufschrift with gutSichtbar := false } = some .nein ∧
    bezeichnungErfuellt tag0 .automatOhneZusammenhang beispielAufschrift = some .nein ∧
    bezeichnungErfuellt tag0 .automatOhneZusammenhang { beispielAufschrift with standortAngegeben := true } = some .ja ∧
    bezeichnungErfuellt tag0 .nebenAndererTaetigkeit beispielAufschrift = some .ja ∧
    bezeichnungErfuellt tag0 .nebenAndererTaetigkeit { beispielAufschrift with beugtIrrefuehrungVor := .nein } = some .nein := by
  decide +kernel

theorem wappen_ohne_auszeichnung :
    darfWappenFuehren tag0 .keine = some false ∧ darfWappenFuehren tag0 .nachDiesemGesetz = some true ∧
    darfWappenFuehren tag0 .vorGewO1973 = some true ∧ darfWappenFuehren ⟨1996, 6, 30⟩ .keine = none ∧
    darfVerliehenWerden tag0 ⟨true, .ja, .ja⟩ = some .ja ∧ darfVerliehenWerden tag0 ⟨false, .ja, .ja⟩ = some .nein ∧
    darfVerliehenWerden tag0 ⟨true, .nein, .ja⟩ = some .nein ∧ darfVerliehenWerden tag0 ⟨true, .ja, .offen⟩ = some .offen ∧
    zuWiderrufen tag0 .ja .nein = some .ja ∧ zuWiderrufen tag0 .nein .ja = some .ja ∧ zuWiderrufen tag0 .nein .nein = some .nein := by
  decide +kernel

theorem recht_bleibt_beim_wechsel :
    rechtBleibt tag0 .nachDiesemGesetz .rechtsform = some .unberuehrt ∧ rechtBleibt tag0 .vorGewO1973 .inhaber = some .unberuehrt ∧
    rechtBleibt tag0 .nachDiesemGesetz .anderes = some .nichtGeregelt ∧ rechtBleibt tag0 .keine .inhaber = some .nichtVerliehen := by
  decide +kernel

/-- Aufforderung Mo, 2. März 2026: zwei Monate bis Sa, 2. Mai, also bis Mo, 4. Mai. -/
theorem gutachten_zwei_monate :
    gutachtenFristgerecht68 ⟨2026, 3, 2⟩ ⟨2026, 4, 30⟩ = some .ja ∧
    gutachtenFristgerecht68 ⟨2026, 3, 2⟩ ⟨2026, 5, 6⟩ = some .nein ∧
    gutachtenFristgerecht68 ⟨1996, 6, 30⟩ ⟨1996, 7, 1⟩ = none := by decide +kernel

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen63 :
    (namensregel ⟨2015, 3, 27⟩ .imFirmenbuch).isSome = true ∧
    (namensregel ⟨2015, 3, 26⟩ .imFirmenbuch).isSome = false ∧
    (angaben ⟨2015, 3, 27⟩ .imFirmenbuch .website).isSome = true ∧
    (angaben ⟨2015, 3, 26⟩ .imFirmenbuch .website).isSome = false ∧
    (kennzeichnet ⟨2015, 3, 27⟩ beispielAusdruck).isSome = true ∧
    (kennzeichnet ⟨2015, 3, 26⟩ beispielAusdruck).isSome = false ∧
    (ausdruckZulaessig ⟨2015, 3, 27⟩ .imFirmenbuch beispielAusdruck).isSome = true ∧
    (ausdruckZulaessig ⟨2015, 3, 26⟩ .imFirmenbuch beispielAusdruck).isSome = false ∧
    (zusatzZulaessig ⟨2007, 1, 1⟩ beispielAusdruck).isSome = true ∧
    (zusatzZulaessig ⟨2006, 12, 31⟩ beispielAusdruck).isSome = false ∧
    (namensaenderungAnzeigepflichtig ⟨2015, 3, 27⟩ .natuerlicheOhneFirmenbuch false).isSome = true ∧
    (namensaenderungAnzeigepflichtig ⟨2015, 3, 26⟩ .natuerlicheOhneFirmenbuch false).isSome = false ∧
    (namensaenderungRechtzeitig ⟨2015, 3, 27⟩ ⟨2015, 3, 27⟩ none).isSome = true ∧
    (namensaenderungRechtzeitig ⟨2015, 3, 26⟩ ⟨2015, 3, 26⟩ none).isSome = false ∧
    (bezeichnungErfuellt ⟨1994, 3, 19⟩ .betriebsstaette beispielAufschrift).isSome = true ∧
    (bezeichnungErfuellt ⟨1994, 3, 18⟩ .betriebsstaette beispielAufschrift).isSome = false ∧
    (darfVerliehenWerden ⟨1996, 7, 1⟩ ⟨true, .ja, .ja⟩).isSome = true ∧
    (darfVerliehenWerden ⟨1996, 6, 30⟩ ⟨true, .ja, .ja⟩).isSome = false ∧
    (darfWappenFuehren ⟨1996, 7, 1⟩ .keine).isSome = true ∧
    (darfWappenFuehren ⟨1996, 6, 30⟩ .keine).isSome = false ∧
    (rechtBleibt ⟨1996, 7, 1⟩ .keine .inhaber).isSome = true ∧
    (rechtBleibt ⟨1996, 6, 30⟩ .keine .inhaber).isSome = false ∧
    (gutachtenFristgerecht68 ⟨1996, 7, 1⟩ ⟨1996, 7, 2⟩).isSome = true ∧
    (gutachtenFristgerecht68 ⟨1996, 6, 30⟩ ⟨1996, 7, 2⟩).isSome = false ∧
    (zuWiderrufen ⟨1996, 7, 1⟩ .ja .ja).isSome = true ∧
    (zuWiderrufen ⟨1996, 6, 30⟩ .ja .ja).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Bezeichnung63
