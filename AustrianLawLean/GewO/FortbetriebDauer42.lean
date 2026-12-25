import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Wann ein Fortbetrieb beginnt, endet und wie man ihn führt (§§ 42 bis 45 und 65 GewO 1994)

Stirbt der Inhaber eines Gewerbes oder geht der Betrieb in Insolvenz, darf er unter Umständen auf Grund der alten Berechtigung weiterlaufen (‚Fortbetriebsrecht‘). Wer das darf, regelt § 41
(anderes Paket); hier steht, ab wann und bis wann, wer ihn anzeigen muss, wie man auf ihn verzichtet und unter welchem Namen der Betrieb läuft.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 42 (`NOR40119999`) seit 1. August 2010, § 43 (`NOR40113058`) seit
1. Jänner 2010, § 44 (`NOR40120000`) seit 1. August 2010, § 45 (`NOR12082298`) seit 19. März 1994, § 65 (`NOR40120001`) seit 1. August 2010. Vor dem Beginn der jeweiligen
Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 42 GewO** (`NOR40119999`):
  * § 42 Abs 1 Satz 1: „Das Fortbetriebsrecht der Verlassenschaft entsteht mit dem Ableben des Gewerbeinhabers.“
  * § 42 Abs 1 Satz 2: „Der Vertreter der Verlassenschaft hat jedoch ohne unnötigen Aufschub der Bezirksverwaltungsbehörde den Fortbetrieb anzuzeigen (§ 345 Abs. 1).“
  * § 42 Abs 2 Satz 1: „Das Fortbetriebsrecht der Verlassenschaft endet:“
  * § 42 Abs 2 Z 1: „mit der Beendigung der Verlassenschaftsabhandlung durch Einantwortung;“
  * § 42 Abs 2 Z 2: „mit dem Zeitpunkt der Übernahme des Gewerbebetriebes durch den Vermächtnisnehmer oder durch den auf den Todesfall Beschenkten;“
  * § 42 Abs 2 Z 3: „mit der Verständigung der Erben und Noterben, daß eine Verlassenschaftsabhandlung von Amts wegen nicht eingeleitet wird;“
  * § 42 Abs 2 Z 4: „mit der Überlassung des Nachlasses an Zahlungs Statt;“
  * § 42 Abs 2 Z 5: „mit der Eröffnung des Insolvenzverfahrens über die Verlassenschaft oder“
  * § 42 Abs 2 Z 6: „mit dem Zeitpunkt, in dem der Gewerbebetrieb des Gewerbeinhabers auf Grund einer Verfügung des Verlassenschaftsgerichtes ganz oder teilweise in den rechtlichen Besitz eines Rechtsnachfolgers von Todes wegen übergeht.“
* **§ 43 GewO** (`NOR40113058`):
  * § 43 Abs 1 Satz 1: „Das Fortbetriebsrecht des überlebenden Ehegatten oder eingetragenen Partners und der Kinder, Wahlkinder sowie Kinder der Wahlkinder des Gewerbeinhabers entsteht mit dem Zeitpunkt, in dem das Fortbetriebsrecht der Verlassenschaft gemäß § 42 Abs. 2 endet.“
  * § 43 Abs 1 Satz 2: „Der Fortbetrieb durch den Ehegatten oder eingetragenen Partner ist von diesem, der Fortbetrieb durch die Kinder, Wahlkinder und Kinder der Wahlkinder von ihrem gesetzlichen Vertreter, falls sie aber eigenberechtigt sind, von ihnen selbst ohne unnötigen Aufschub der Bezirksverwaltungsbehörde anzuzeigen (§ 345 Abs. 1).“
  * § 43 Abs 2: „Hinterläßt der Gewerbeinhaber sowohl einen fortbetriebsberechtigten Ehegatten oder eingetragenen Partner als auch fortbetriebsberechtigte Kinder, Wahlkinder und Kinder der Wahlkinder, so steht ihnen das Fortbetriebsrecht gemeinsam zu.“
  * § 43 Abs 3 Satz 1: „Der fortbetriebsberechtigte Ehegatte oder eingetragene Partner und die fortbetriebsberechtigten Kinder, Wahlkinder und Kinder der Wahlkinder können spätestens einen Monat nach der Entstehung ihres Fortbetriebsrechtes auf dieses mit der Wirkung verzichten, daß das Fortbetriebsrecht für ihre Person als überhaupt nicht entstanden gilt.“
  * § 43 Abs 3 Satz 2: „Diese Verzichtserklärung, die bei der Bezirksverwaltungsbehörde zu erstatten ist, ist nach dem Zeitpunkt ihres Einlangens oder ihrer Abgabe bei dieser Behörde unwiderruflich.“
  * § 43 Abs 3 Satz 3: „Ist der Fortbetriebsberechtigte nicht eigenberechtigt, so kann für ihn nur sein gesetzlicher Vertreter mit Zustimmung des Gerichtes rechtswirksam verzichten.“
* **§ 44 GewO** (`NOR40120000`):
  * § 44 Satz 1: „Das Fortbetriebsrecht der Insolvenzmasse entsteht mit der Eröffnung des Insolvenzverfahrens über das Vermögen des Gewerbeinhabers.“
  * § 44 Satz 2: „Der Insolvenzverwalter hat jedoch den Fortbetrieb ohne unnötigen Aufschub der Bezirksverwaltungsbehörde anzuzeigen (§ 345 Abs. 1).“
  * § 44 Satz 3: „Er kann auch nach Maßgabe des § 43 Abs. 3 auf das Fortbetriebsrecht verzichten.“
  * § 44 Satz 4: „Das Fortbetriebsrecht der Insolvenzmasse endet mit der Aufhebung des Insolvenzverfahrens.“
* **§ 45 GewO** (`NOR12082298`):
  * § 45 Satz 1: „Das Fortbetriebsrecht des Zwangsverwalters entsteht mit der Bestellung durch das Gericht, das Fortbetriebsrecht des Zwangspächters mit dem Beginn des Pachverhältnisses“
  * § 45 Satz 2: „Das Gericht hat den Zwangsverwalter oder den Zwangspächter der Bezirksverwaltungsbehörde bekanntzugeben.“
  * § 45 Satz 3: „Das Fortbetriebsrecht des Zwangsverwalters endet mit der Einstellung der Zwangsverwaltung, das Fortbetriebsrecht des Zwangspächters mit der Beendigung des Pachtverhältnisses.“
* **§ 65 GewO** (`NOR40120001`):
  * § 65: „Wenn ein Gewerbebetrieb vom überlebenden Ehegatten oder eingetragenen Partner des Gewerbeinhabers, von den Kindern, Wahlkindern oder Kindern der Wahlkinder oder von einem Zwangsverwalter oder auf Rechnung der Verlassenschaft oder der Insolvenzmasse fortgeführt wird, ist er unbeschadet der Bestimmung des § 63 Abs. 3 vorletzter Satz unter dem bisherigen Namen zu betreiben; ein auf den Fortbetrieb des Gewerbes hinweisender Zusatz ist beizufügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 nach der Norm ‚GewO 1994 § 42‘ und ‚§ 43‘ (VwGH, Rechtssätze): § 42 keine Treffer, § 43 ein Treffer.

* **VwGH 2010/03/0084** (Rechtssatz, 25. August 2010, Konkursmasseverwalter):
  Der Verwalter kann die Gewerbeberechtigung nicht zurücklegen: ECLI:AT:VWGH:2010:2010030084.X01 »Der Konkursmasseverwalter ist nicht berechtigt, die Gewerbeberechtigung des Gemeinschuldners zurückzulegen«. Das Modell rechnet in § 44 nur
  den Verzicht auf das Fortbetriebsrecht der Masse, nicht die Zurücklegung der Berechtigung.

## Befunde

* **Die Verlassenschaft führt fort, bis der erste Endgrund eintritt (`fruehester_entscheidet`).** Sechs Ereignisse beenden ihr Recht, maßgeblich ist das früheste. Auch ein bloß
  teilweiser Übergang des Betriebs auf Grund einer Verfügung des Gerichts beendet es nach dem Wortlaut.
* **Kein Tag ohne Berechtigten und kein Tag mit beiden (`kein_ueberlapp`):** Ehegatte und Kinder folgen genau an dem Tag, an dem das Recht der Verlassenschaft endet.
* **Der Verzicht wirkt zurück (`verzicht_wirkt_zurueck`).** Wer rechtzeitig verzichtet, war nie fortbetriebsberechtigt. Eine Frist, die an einem Wochenende endet, rückt auf den nächsten
  Werktag (`verzicht_wochenende`); am 24. Dezember und am Karfreitag bleibt ein Zwischentag offen.
* **Der Zwangspächter fehlt in § 65 (`zwangspaechter_nicht_genannt`).** Die Namensregel nennt nur den Zwangsverwalter.

## Annahmen

* Gerechnet wird tageweise: Am Tag des Endereignisses endet das eine Recht und beginnt das andere (‚Wechseltag‘); Uhrzeiten sind nicht modelliert.
* Der Monat für den Verzicht läuft ab dem Tag der Entstehung (`Datum.plusMonate`); ein Ende an einem freien Tag rückt, § 33 Abs 2 AVG oder Art 5 des Europäischen Fristenübereinkommens
  (`Grundlagen.Fristende.endeAvgOderArt5`). Ein Verzicht, der erst nach Fristende einlangt, aber davor zur Post gegeben wurde, ist offen (ob § 33 Abs 3 AVG gilt, sagt die Stelle nicht).
* Ob die Voraussetzungen des § 41 (Person, Alter bis 24, Besitzübergang) vorliegen, ist Eingabe.

## Nicht modelliert

* Ob das Unterlassen der Anzeige das Recht berührt: Die Sätze sagen nur, wer anzuzeigen hat; das Entstehen hängt nach dem Wortlaut nicht daran.
* Was gilt, wenn sowohl über die Verlassenschaft ein Insolvenzverfahren eröffnet wird (Z 5) als auch § 44 greift; die Verlassenschaft ist in § 44 nicht genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 45, 65 GewO | `fruehester_entscheidet`, `kein_ueberlapp`, `verzicht_wochenende`, `zwangspaechter_nicht_genannt`

namespace AustrianLawLean.GewO.FortbetriebDauer42

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Die Antwort einer Regel, die erst seit `beginn` gelesen ist: vorher keine Antwort. -/
def seit {α : Type} (beginn tag : Datum) (x : α) : Option α := if Datum.le beginn tag then some x else none

def fassung42 : Datum := ⟨2010, 8, 1⟩
def fassung43 : Datum := ⟨2010, 1, 1⟩
def fassung44 : Datum := ⟨2010, 8, 1⟩
def fassung45 : Datum := ⟨1994, 3, 19⟩
def fassung65 : Datum := ⟨2010, 8, 1⟩

/-- Ob ein Fortbetriebsrecht an einem Tag besteht. -/
inductive Stand where
  /-- Noch nicht entstanden. -/
  | nochNichtEntstanden
  /-- Am Tag des Ereignisses, mit dem es entsteht oder endet. -/
  | wechseltag
  | besteht
  | beendet
  /-- Die Eingaben widersprechen sich (Ende vor Beginn). -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- Stand zwischen Beginn und (möglichem) Ende. -/
def standZwischen (tag beginn : Datum) (ende : Option Datum) : Stand :=
  match ende with
  | some e =>
    if Datum.lt e beginn then .unmoeglich
    else if Datum.lt tag beginn then .nochNichtEntstanden
    else if tag = beginn ∨ tag = e then .wechseltag
    else if Datum.lt tag e then .besteht
    else .beendet
  | none =>
    if Datum.lt tag beginn then .nochNichtEntstanden
    else if tag = beginn then .wechseltag
    else .besteht

/-! ## § 42: die Verlassenschaft -/

/-- Die sechs Endgründe des § 42 Abs 2, je mit dem Tag des Ereignisses (oder `none`, wenn es nicht eingetreten ist). -/
structure Endgruende where
  /-- Z 1: Einantwortung. -/
  einantwortung : Option Datum
  /-- Z 2: Übernahme durch Vermächtnisnehmer oder auf den Todesfall Beschenkten. -/
  uebernahmeVermaechtnisOderSchenkung : Option Datum
  /-- Z 3: Verständigung, dass von Amts wegen keine Abhandlung eingeleitet wird. -/
  verstaendigungKeineAbhandlung : Option Datum
  /-- Z 4: Überlassung an Zahlungs statt. -/
  ueberlassungAnZahlungsStatt : Option Datum
  /-- Z 5: Eröffnung des Insolvenzverfahrens über die Verlassenschaft. -/
  insolvenzeroeffnung : Option Datum
  /-- Z 6: ganz oder teilweiser Übergang in den rechtlichen Besitz eines Rechtsnachfolgers auf Grund einer Verfügung des Gerichts. -/
  besitzuebergangKraftVerfuegung : Option Datum
  deriving Repr

/-- Keiner der sechs Gründe ist eingetreten. -/
def keineEndgruende : Endgruende := ⟨none, none, none, none, none, none⟩

/-- Das frühere von zwei Daten. -/
def frueher (a b : Option Datum) : Option Datum :=
  match a, b with
  | none, x | x, none => x
  | some x, some y => if Datum.le x y then some x else some y

/-- **§ 42 Abs 2 Z 1 bis 6:** Der Tag, an dem das Recht der Verlassenschaft endet: der früheste der sechs Ereignistage.

    @key 10007517/p42/abs2/satz1
    @key 10007517/p42/abs2/z1
    @key 10007517/p42/abs2/z2
    @key 10007517/p42/abs2/z3
    @key 10007517/p42/abs2/z4
    @key 10007517/p42/abs2/z5
    @key 10007517/p42/abs2/z6 -/
def ende42 (g : Endgruende) : Option Datum :=
  [g.einantwortung, g.uebernahmeVermaechtnisOderSchenkung, g.verstaendigungKeineAbhandlung, g.ueberlassungAnZahlungsStatt,
    g.insolvenzeroeffnung, g.besitzuebergangKraftVerfuegung].foldl frueher none

/-- **§ 42 Abs 1 Satz 1, Abs 2:** Das Recht der Verlassenschaft an einem Tag: ab dem Ableben bis zum frühesten Endgrund.

    @key 10007517/p42/abs1/satz1 -/
def verlassenschaft42 (tag ableben : Datum) (g : Endgruende) : Option Stand :=
  seit fassung42 tag (standZwischen tag ableben (ende42 g))

/-! ## §§ 43, 44: Verzicht -/

/-- Wer den Verzicht erklärt. -/
inductive Erklaerender where
  | berechtigter
  | gesetzlicherVertreter
  | anderer
  deriving DecidableEq, Repr

/-- Die Verzichtserklärung. -/
structure Verzicht where
  /-- Tag des Einlangens oder der Abgabe bei der Bezirksverwaltungsbehörde. -/
  einlangen : Datum
  /-- Tag der Übergabe an die Post, falls so geschickt. -/
  postaufgabe : Option Datum
  /-- Bei der Bezirksverwaltungsbehörde erstattet. -/
  beiBehoerde : Bool
  eigenberechtigt : Bool
  wer : Erklaerender
  /-- Zustimmung des Gerichtes (nur bei fehlender Eigenberechtigung verlangt). -/
  zustimmungGericht : Bool
  deriving Repr

/-- **§ 43 Abs 3 Satz 1:** Ist die Erklärung rechtzeitig? Spätestens einen Monat nach der Entstehung; ein Ende an einem freien Tag rückt.
    Vor der Entstehung eingelangt: nicht geregelt (`offen`). Zu spät eingelangt, aber davor zur Post gegeben: `offen`. -/
def rechtzeitigVerzicht (entstehung : Datum) (einlangen : Datum) (postaufgabe : Option Datum) : Wertung :=
  if Datum.lt einlangen entstehung then .offen
  else
    let r := Datum.plusMonate entstehung 1
    match (rechtzeitigAvgOderArt5 r einlangen), postaufgabe with
    | .nein, some p => if rechtzeitigAvgOderArt5 r p = .nein then .nein else .offen
    | w, _ => w

/-- **§ 43 Abs 3 Satz 3:** Wer wirksam verzichten kann. Ohne Eigenberechtigung nur der gesetzliche Vertreter mit Zustimmung des Gerichtes;
    mit Eigenberechtigung der Berechtigte selbst (ob ein anderer für ihn, ist nicht geregelt).

    @key 10007517/p43/abs3/satz3 -/
def befugt43 (v : Verzicht) : Wertung :=
  if v.eigenberechtigt then (if v.wer = .berechtigter then .ja else .offen)
  else if v.wer = .gesetzlicherVertreter ∧ v.zustimmungGericht = true then .ja else .nein

/-- **§ 43 Abs 3:** Ist der Verzicht eines Ehegatten, Partners oder Kindes wirksam (rechtzeitig, befugt, bei der Behörde)?

    @key 10007517/p43/abs3/satz1 -/
def verzicht43 (entstehung : Datum) (v : Verzicht) : Wertung :=
  if v.beiBehoerde = false then .nein
  else Wertung.und (rechtzeitigVerzicht entstehung v.einlangen v.postaufgabe) (befugt43 v)

/-- **§ 43 Abs 3 Satz 2:** Ob ein späterer Widerruf noch wirkt: Nach dem Einlangen ist die Erklärung unwiderruflich. Was davor oder
    am selben Tag einlangt, regelt der Satz nicht (`offen`).

    @key 10007517/p43/abs3/satz2 -/
def widerrufWirksam (verzichtEingelangt widerrufEingelangt : Datum) : Wertung :=
  if Datum.lt verzichtEingelangt widerrufEingelangt then .nein else .offen

/-! ## § 43: Ehegatte, Partner und Kinder -/

/-- **§ 43 Abs 2:** Wem das Recht zusteht, wenn die Berechtigten nach § 41 gegeben sind. -/
inductive Zustehen where
  | gemeinsam
  | ehegatteOderPartner
  | kinder
  | niemand
  deriving DecidableEq, Repr

/-- **§ 43 Abs 2:** Hinterlässt der Inhaber beide, steht es gemeinsam zu.

    @key 10007517/p43/abs2 -/
def zustehen43 (ehegatteBerechtigt kinderBerechtigt : Bool) : Zustehen :=
  match ehegatteBerechtigt, kinderBerechtigt with
  | true, true => .gemeinsam
  | true, false => .ehegatteOderPartner
  | false, true => .kinder
  | false, false => .niemand

/-- Der Stand des Rechts eines Angehörigen. -/
inductive Stand43 where
  /-- Nach § 41 nicht berechtigt. -/
  | nichtBerechtigt
  /-- Die Verlassenschaft führt noch fort. -/
  | nochNichtEntstanden
  | wechseltag
  | besteht
  /-- Der Verzicht wirkt: gilt als überhaupt nicht entstanden. -/
  | nieEntstanden
  /-- Ob der Verzicht wirkt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 43 Abs 1 Satz 1, Abs 3:** Das Recht eines Angehörigen an einem Tag. Es entsteht, wenn das der Verlassenschaft endet (`ende`),
    ein wirksamer Verzicht (`verzicht`, `none`: keiner erklärt) lässt es nie entstanden sein.

    @key 10007517/p43/abs1/satz1 -/
def angehoerige43 (tag : Datum) (ende : Option Datum) (berechtigtNach41 : Bool) (verzicht : Option Verzicht) : Option Stand43 :=
  seit fassung43 tag (
    if berechtigtNach41 = false then .nichtBerechtigt
    else match ende with
      | none => .nochNichtEntstanden
      | some e =>
        let s : Stand43 := if Datum.lt tag e then .nochNichtEntstanden else if tag = e then .wechseltag else .besteht
        match verzicht with
        | none => s
        | some v =>
          match verzicht43 e v with
          | .ja => .nieEntstanden
          | .nein => s
          | .offen => if Datum.lt tag e then .nochNichtEntstanden else .offen)

/-! ## Anzeigen (§§ 42 bis 45) -/

/-- Wessen Fortbetrieb angezeigt wird. -/
inductive Fortbetrieb where
  | verlassenschaft
  | ehegatteOderPartner
  | kinder
  | insolvenzmasse
  | zwangsverwalterOderPaechter
  deriving DecidableEq, Repr

/-- Wer die Anzeige (beim Zwangsverwalter: die Bekanntgabe) vornimmt. -/
inductive Anzeigender where
  | vertreterDerVerlassenschaft
  | berechtigterSelbst
  | gesetzlicherVertreter
  | insolvenzverwalter
  | gericht
  deriving DecidableEq, Repr

/-- **§§ 42 Abs 1 Satz 2, 43 Abs 1 Satz 2, 44 Satz 2, 45 Satz 2:** Wer anzeigen muss.

    @key 10007517/p45/t1/satz2 -/
def anzeigender (f : Fortbetrieb) (eigenberechtigt : Bool) : Anzeigender :=
  match f with
  | .verlassenschaft => .vertreterDerVerlassenschaft
  | .ehegatteOderPartner => .berechtigterSelbst
  | .kinder => if eigenberechtigt then .berechtigterSelbst else .gesetzlicherVertreter
  | .insolvenzmasse => .insolvenzverwalter
  | .zwangsverwalterOderPaechter => .gericht

/-- **§§ 42, 43, 44:** Ist die Anzeige in Ordnung? Vom Richtigen, an die Bezirksverwaltungsbehörde und ohne unnötigen Aufschub (Wertung).
    Die Bekanntgabe durch das Gericht (§ 45) hat keine Frist im Text und ist hier nicht erfasst.

    @key 10007517/p42/abs1/satz2
    @key 10007517/p43/abs1/satz2
    @key 10007517/p44/t1/satz2 -/
def anzeigeInOrdnung (f : Fortbetrieb) (eigenberechtigt : Bool) (vonWem : Anzeigender) (beiBehoerde : Bool)
    (ohneUnnoetigenAufschub : Wertung) : Option Wertung :=
  if f = .zwangsverwalterOderPaechter then none
  else some (if vonWem = anzeigender f eigenberechtigt ∧ beiBehoerde = true then ohneUnnoetigenAufschub else .nein)

/-! ## § 44: Insolvenzmasse -/

/-- **§ 44 Satz 1, 3, 4:** Das Recht der Insolvenzmasse: ab der Eröffnung bis zur Aufhebung, außer der Verwalter verzichtet wirksam
    (nach Maßgabe des § 43 Abs 3: spätestens einen Monat nach der Entstehung, bei der Behörde).

    @key 10007517/p44/t1/satz1
    @key 10007517/p44/t1/satz3
    @key 10007517/p44/t1/satz4 -/
def masse44 (tag eroeffnung : Datum) (aufhebung : Option Datum) (verzicht : Option Verzicht) : Option Stand43 :=
  seit fassung44 tag (
    let s : Stand43 := match standZwischen tag eroeffnung aufhebung with
      | .nochNichtEntstanden => .nochNichtEntstanden
      | .wechseltag => .wechseltag
      | .besteht => .besteht
      | .beendet => .nichtBerechtigt
      | .unmoeglich => .offen
    match verzicht with
    | none => s
    | some v =>
      let w := if v.beiBehoerde then rechtzeitigVerzicht eroeffnung v.einlangen v.postaufgabe else .nein
      match w with
      | .ja => .nieEntstanden
      | .nein => s
      | .offen => if Datum.lt tag eroeffnung then .nochNichtEntstanden else .offen)

/-! ## § 45: Zwangsverwalter und Zwangspächter -/

/-- Die Art des Zwangsrechts. -/
inductive Zwang where
  | verwalter
  | paechter
  deriving DecidableEq, Repr

/-- Die Ereignisse der beiden Zwangsrechte. -/
structure Zwangsdaten where
  bestellungDurchGericht : Option Datum
  einstellungDerZwangsverwaltung : Option Datum
  beginnPachtverhaeltnis : Option Datum
  beendigungPachtverhaeltnis : Option Datum
  deriving Repr

/-- **§ 45 Satz 1 und 3:** Verwalter: von der Bestellung bis zur Einstellung; Pächter: vom Beginn bis zum Ende des Pachtverhältnisses.

    @key 10007517/p45/t1/satz1
    @key 10007517/p45/t1/satz3 -/
def zwang45 (tag : Datum) (z : Zwang) (d : Zwangsdaten) : Option Stand :=
  let beginn := match z with | .verwalter => d.bestellungDurchGericht | .paechter => d.beginnPachtverhaeltnis
  let ende := match z with | .verwalter => d.einstellungDerZwangsverwaltung | .paechter => d.beendigungPachtverhaeltnis
  seit fassung45 tag (match beginn with | none => .nochNichtEntstanden | some b => standZwischen tag b ende)

/-! ## § 65: Name beim Fortbetrieb -/

/-- Wer den Betrieb fortführt. -/
inductive Fortfuehrer where
  | ehegatteOderPartner
  | kinder
  | zwangsverwalter
  | zwangspaechter
  | aufRechnungVerlassenschaft
  | aufRechnungInsolvenzmasse
  deriving DecidableEq, Repr

/-- Was § 65 verlangt. -/
inductive Namenspflicht where
  /-- Unter dem bisherigen Namen mit einem Zusatz, der auf den Fortbetrieb hinweist. -/
  | bisherigerNameMitZusatz
  /-- § 65 nennt diesen Fortführer nicht. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- **§ 65:** Wen die Namensregel erfasst.

    @key 10007517/p65/t1 -/
def namenspflicht65 (tag : Datum) (f : Fortfuehrer) : Option Namenspflicht :=
  seit fassung65 tag (match f with
    | .zwangspaechter => .nichtGenannt
    | _ => .bisherigerNameMitZusatz)

/-- Ob die Führung des Betriebs § 65 entspricht (`none`: § 65 sagt für diesen Fortführer nichts oder gilt noch nicht). Bei Firmenbuch-Unternehmern
    gelten daneben die Regeln des UGB zur Firma (§ 63 Abs 3 Satz 1, `GewO.Bezeichnung63`). -/
def erfuellt65 (tag : Datum) (f : Fortfuehrer) (unterBisherigemNamen mitZusatz : Bool) : Option Bool :=
  match namenspflicht65 tag f with
  | some .bisherigerNameMitZusatz => some (unterBisherigemNamen && mitZusatz)
  | _ => none

/-! ## Sätze und Beispiele -/

/-- Tod am 3. März 2026, Einantwortung am 1. Juli 2026. -/
def beispielTod : Datum := ⟨2026, 3, 3⟩

theorem fruehester_entscheidet :
    ende42 { keineEndgruende with einantwortung := some ⟨2026, 7, 1⟩, insolvenzeroeffnung := some ⟨2026, 5, 2⟩ } = some ⟨2026, 5, 2⟩ ∧
    ende42 { keineEndgruende with einantwortung := some ⟨2026, 7, 1⟩, besitzuebergangKraftVerfuegung := some ⟨2026, 4, 2⟩ } = some ⟨2026, 4, 2⟩ ∧
    ende42 { keineEndgruende with ueberlassungAnZahlungsStatt := some ⟨2026, 6, 2⟩, uebernahmeVermaechtnisOderSchenkung := some ⟨2026, 6, 3⟩ } = some ⟨2026, 6, 2⟩ ∧
    ende42 { keineEndgruende with verstaendigungKeineAbhandlung := some ⟨2026, 6, 2⟩ } = some ⟨2026, 6, 2⟩ ∧
    ende42 keineEndgruende = none := by decide +kernel

theorem verlassenschaft_verlauf :
    let g : Endgruende := { keineEndgruende with einantwortung := some ⟨2026, 7, 1⟩ }
    verlassenschaft42 ⟨2026, 3, 2⟩ beispielTod g = some .nochNichtEntstanden ∧
    verlassenschaft42 beispielTod beispielTod g = some .wechseltag ∧
    verlassenschaft42 ⟨2026, 6, 30⟩ beispielTod g = some .besteht ∧
    verlassenschaft42 ⟨2026, 7, 1⟩ beispielTod g = some .wechseltag ∧
    verlassenschaft42 ⟨2026, 7, 2⟩ beispielTod g = some .beendet ∧
    verlassenschaft42 ⟨2026, 7, 2⟩ beispielTod keineEndgruende = some .besteht ∧
    verlassenschaft42 ⟨2026, 7, 2⟩ beispielTod { keineEndgruende with einantwortung := some ⟨2026, 3, 1⟩ } = some .unmoeglich ∧
    verlassenschaft42 ⟨2010, 7, 31⟩ beispielTod g = none := by decide +kernel

theorem kein_ueberlapp :
    let g : Endgruende := { keineEndgruende with einantwortung := some ⟨2026, 7, 1⟩ }
    angehoerige43 ⟨2026, 6, 30⟩ (ende42 g) true none = some .nochNichtEntstanden ∧
    angehoerige43 ⟨2026, 7, 1⟩ (ende42 g) true none = some .wechseltag ∧
    angehoerige43 ⟨2026, 7, 2⟩ (ende42 g) true none = some .besteht ∧
    angehoerige43 ⟨2026, 7, 2⟩ (ende42 g) false none = some .nichtBerechtigt ∧
    angehoerige43 ⟨2026, 7, 2⟩ (ende42 keineEndgruende) true none = some .nochNichtEntstanden ∧
    angehoerige43 ⟨2009, 12, 31⟩ (ende42 g) true none = none := by decide +kernel

theorem gemeinsam_nur_mit_beiden :
    zustehen43 true true = .gemeinsam ∧ zustehen43 true false = .ehegatteOderPartner ∧
    zustehen43 false true = .kinder ∧ zustehen43 false false = .niemand := by decide

/-- Verzicht eines eigenberechtigten Berechtigten. -/
def beispielVerzicht (tag : Datum) : Verzicht :=
  { einlangen := tag, postaufgabe := none, beiBehoerde := true, eigenberechtigt := true, wer := .berechtigter, zustimmungGericht := false }

theorem verzicht_wirkt_zurueck :
    angehoerige43 ⟨2026, 9, 1⟩ (some ⟨2026, 7, 1⟩) true (some (beispielVerzicht ⟨2026, 7, 31⟩)) = some .nieEntstanden ∧
    angehoerige43 ⟨2026, 9, 1⟩ (some ⟨2026, 7, 1⟩) true (some (beispielVerzicht ⟨2026, 8, 4⟩)) = some .besteht ∧
    angehoerige43 ⟨2026, 7, 1⟩ (some ⟨2026, 7, 1⟩) true (some (beispielVerzicht ⟨2026, 7, 1⟩)) = some .nieEntstanden := by decide +kernel

/-- Die Monatsfrist ab 1. Juli 2026 endet am Samstag, 1. August 2026, und rückt auf Montag, den 3. August. Ab 24. November 2026 endet sie
    am 24. Dezember 2026: ob dieser Tag nach dem AVG oder nach dem Fristenübereinkommen gezählt wird, ändert das Ergebnis (Mo, 28. Dezember). -/
theorem verzicht_wochenende :
    rechtzeitigVerzicht ⟨2026, 7, 1⟩ ⟨2026, 8, 3⟩ none = .ja ∧
    rechtzeitigVerzicht ⟨2026, 7, 1⟩ ⟨2026, 8, 4⟩ none = .nein ∧
    rechtzeitigVerzicht ⟨2026, 7, 1⟩ ⟨2026, 8, 4⟩ (some ⟨2026, 8, 3⟩) = .offen ∧
    rechtzeitigVerzicht ⟨2026, 7, 1⟩ ⟨2026, 8, 4⟩ (some ⟨2026, 8, 4⟩) = .nein ∧
    rechtzeitigVerzicht ⟨2026, 11, 24⟩ ⟨2026, 12, 24⟩ none = .ja ∧
    rechtzeitigVerzicht ⟨2026, 11, 24⟩ ⟨2026, 12, 28⟩ none = .offen ∧
    rechtzeitigVerzicht ⟨2026, 11, 24⟩ ⟨2026, 12, 29⟩ none = .nein ∧
    rechtzeitigVerzicht ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ none = .offen := by decide +kernel

theorem befugnis_ohne_eigenberechtigung :
    let v := beispielVerzicht ⟨2026, 7, 2⟩
    befugt43 v = .ja ∧
    befugt43 { v with wer := .anderer } = .offen ∧
    befugt43 { v with eigenberechtigt := false, wer := .berechtigter, zustimmungGericht := true } = .nein ∧
    befugt43 { v with eigenberechtigt := false, wer := .gesetzlicherVertreter, zustimmungGericht := false } = .nein ∧
    befugt43 { v with eigenberechtigt := false, wer := .gesetzlicherVertreter, zustimmungGericht := true } = .ja := by decide

theorem verzicht_nur_bei_der_behoerde :
    verzicht43 ⟨2026, 7, 1⟩ (beispielVerzicht ⟨2026, 7, 2⟩) = .ja ∧
    verzicht43 ⟨2026, 7, 1⟩ { beispielVerzicht ⟨2026, 7, 2⟩ with beiBehoerde := false } = .nein ∧
    verzicht43 ⟨2026, 7, 1⟩ { beispielVerzicht ⟨2026, 7, 2⟩ with wer := .anderer } = .offen ∧
    verzicht43 ⟨2026, 7, 1⟩ { beispielVerzicht ⟨2026, 9, 2⟩ with wer := .anderer } = .nein := by decide +kernel

theorem widerruf_nach_einlangen :
    widerrufWirksam ⟨2026, 7, 2⟩ ⟨2026, 7, 3⟩ = .nein ∧ widerrufWirksam ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ = .offen ∧
    widerrufWirksam ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ = .offen := by decide

theorem anzeigende_nach_fall :
    anzeigender .verlassenschaft true = .vertreterDerVerlassenschaft ∧ anzeigender .ehegatteOderPartner false = .berechtigterSelbst ∧
    anzeigender .kinder true = .berechtigterSelbst ∧ anzeigender .kinder false = .gesetzlicherVertreter ∧
    anzeigender .insolvenzmasse true = .insolvenzverwalter ∧ anzeigender .zwangsverwalterOderPaechter true = .gericht := by decide

theorem anzeige_vom_richtigen :
    anzeigeInOrdnung .kinder false .gesetzlicherVertreter true .ja = some .ja ∧
    anzeigeInOrdnung .kinder false .berechtigterSelbst true .ja = some .nein ∧
    anzeigeInOrdnung .kinder false .gesetzlicherVertreter false .ja = some .nein ∧
    anzeigeInOrdnung .verlassenschaft true .vertreterDerVerlassenschaft true .offen = some .offen ∧
    anzeigeInOrdnung .zwangsverwalterOderPaechter true .gericht true .ja = none := by decide

theorem masse_von_eroeffnung_bis_aufhebung :
    masse44 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 9, 1⟩) none = some .nochNichtEntstanden ∧
    masse44 ⟨2026, 5, 1⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 9, 1⟩) none = some .besteht ∧
    masse44 ⟨2026, 9, 2⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 9, 1⟩) none = some .nichtBerechtigt ∧
    masse44 ⟨2026, 9, 2⟩ ⟨2026, 3, 2⟩ none none = some .besteht ∧
    masse44 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ none none = some .wechseltag ∧
    masse44 ⟨2026, 5, 1⟩ ⟨2026, 3, 2⟩ none (some (beispielVerzicht ⟨2026, 4, 2⟩)) = some .nieEntstanden ∧
    masse44 ⟨2026, 5, 1⟩ ⟨2026, 3, 2⟩ none (some (beispielVerzicht ⟨2026, 4, 3⟩)) = some .besteht ∧
    masse44 ⟨2026, 5, 1⟩ ⟨2026, 3, 2⟩ none (some { beispielVerzicht ⟨2026, 4, 2⟩ with beiBehoerde := false }) = some .besteht ∧
    masse44 ⟨2010, 7, 31⟩ ⟨2010, 3, 2⟩ none none = none := by decide +kernel

theorem zwang_eigene_daten :
    let d : Zwangsdaten := { bestellungDurchGericht := some ⟨2026, 3, 1⟩, einstellungDerZwangsverwaltung := some ⟨2026, 6, 1⟩,
                              beginnPachtverhaeltnis := some ⟨2026, 8, 1⟩, beendigungPachtverhaeltnis := none }
    zwang45 ⟨2026, 4, 1⟩ .verwalter d = some .besteht ∧
    zwang45 ⟨2026, 4, 1⟩ .paechter d = some .nochNichtEntstanden ∧
    zwang45 ⟨2026, 9, 1⟩ .paechter d = some .besteht ∧
    zwang45 ⟨2026, 9, 1⟩ .verwalter d = some .beendet ∧
    zwang45 ⟨2026, 9, 1⟩ .paechter { d with beginnPachtverhaeltnis := none } = some .nochNichtEntstanden := by decide +kernel

theorem zwangspaechter_nicht_genannt :
    namenspflicht65 ⟨2026, 1, 1⟩ .zwangspaechter = some .nichtGenannt ∧
    erfuellt65 ⟨2026, 1, 1⟩ .zwangspaechter true true = none ∧
    namenspflicht65 ⟨2026, 1, 1⟩ .zwangsverwalter = some .bisherigerNameMitZusatz := by decide +kernel

theorem fortfuehrer_brauchen_beides :
    erfuellt65 ⟨2026, 1, 1⟩ .kinder true true = some true ∧
    erfuellt65 ⟨2026, 1, 1⟩ .aufRechnungVerlassenschaft true false = some false ∧
    erfuellt65 ⟨2026, 1, 1⟩ .aufRechnungInsolvenzmasse false true = some false ∧
    erfuellt65 ⟨2010, 7, 31⟩ .ehegatteOderPartner true true = none := by decide +kernel

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen :
    (verlassenschaft42 ⟨2010, 8, 1⟩ ⟨2010, 8, 1⟩ keineEndgruende).isSome = true ∧
    (verlassenschaft42 ⟨2010, 7, 31⟩ ⟨2010, 7, 31⟩ keineEndgruende).isSome = false ∧
    (angehoerige43 ⟨2010, 1, 1⟩ none true none).isSome = true ∧
    (angehoerige43 ⟨2009, 12, 31⟩ none true none).isSome = false ∧
    (masse44 ⟨2010, 8, 1⟩ ⟨2010, 8, 1⟩ none none).isSome = true ∧
    (masse44 ⟨2010, 7, 31⟩ ⟨2010, 7, 31⟩ none none).isSome = false ∧
    (zwang45 ⟨1994, 3, 19⟩ .verwalter ⟨none, none, none, none⟩).isSome = true ∧
    (zwang45 ⟨1994, 3, 18⟩ .verwalter ⟨none, none, none, none⟩).isSome = false ∧
    (namenspflicht65 ⟨2010, 8, 1⟩ .kinder).isSome = true ∧
    (namenspflicht65 ⟨2010, 7, 31⟩ .kinder).isSome = false := by decide +kernel

theorem reihenfolge_egal :
    ende42 { keineEndgruende with einantwortung := some ⟨2026, 5, 1⟩, insolvenzeroeffnung := some ⟨2026, 7, 1⟩ } = some ⟨2026, 5, 1⟩ ∧
    standZwischen ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 5, 1⟩) = .wechseltag := by decide +kernel

/-- Ein Verzicht, der nach Fristende einlangt, aber vorher aufgegeben wurde, lässt das Recht ab dem Entstehen offen. -/
theorem offener_verzicht :
    let v : Verzicht := { beispielVerzicht ⟨2026, 8, 4⟩ with postaufgabe := some ⟨2026, 8, 3⟩ }
    angehoerige43 ⟨2026, 6, 30⟩ (some ⟨2026, 7, 1⟩) true (some v) = some .nochNichtEntstanden ∧
    angehoerige43 ⟨2026, 7, 1⟩ (some ⟨2026, 7, 1⟩) true (some v) = some .offen ∧
    angehoerige43 ⟨2026, 9, 1⟩ (some ⟨2026, 7, 1⟩) true (some v) = some .offen ∧
    masse44 ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ none (some v) = some .nochNichtEntstanden ∧
    masse44 ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ none (some v) = some .offen ∧
    masse44 ⟨2026, 9, 1⟩ ⟨2026, 7, 1⟩ none (some v) = some .offen := by decide +kernel

end AustrianLawLean.GewO.FortbetriebDauer42
