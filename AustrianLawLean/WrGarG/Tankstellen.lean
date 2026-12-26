import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Garagengesetz 2008: Tankstellen, Bewilligung, Überprüfung und Befüllen (§§ 26, 40 bis 47 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026: § 26 `LWI40001296`, § 40 `LWI40001310`, § 41 `LWI40001311`,
§ 42 `LWI40001312`, § 43 `LWI40001313`, § 44 `LWI40001314`, § 45 `LWI40001315`, § 46 `LWI40001316`, § 47 `LWI40001317`
(Fassungsbeginn im RIS 1. Jänner 2014). Stammfassung LGBl. für Wien Nr. 34/2009.

Zitate:
* **§ 26 Abs 2:** „Als wesentlich gelten bauliche Änderungen von Tankstellen, wenn sie von Einfluss auf die Festigkeit, die Feuersicherheit oder die Verkehrsverhältnisse sind oder geeignet sind, Gefährdungen oder unzumutbare Belästigungen im Sinne des § 29 Abs. 2 herbeizuführen.“
* **§ 42 Abs 1:** „Tankstellen sind regelmäßig in Abständen von 6 Jahren auf ihren ordnungsgemäßen Zustand zu überprüfen.“
* **§ 42 Abs 2:** „Für oberirdische Einrichtungen ist die erste regelmäßige Überprüfung zwölf Jahre nach deren Herstellung durchzuführen.“
* **§ 42 Abs 3:** „Die in Abs. 1 und 2 genannten Fristen dürfen um maximal 3 Monate überschritten werden. Der Stichtag für die nächst fällige regelmäßige Überprüfung bleibt dadurch unberührt.“
* **§ 45 Abs 3:** „Bei unterirdischen einwandigen Lagerbehältern ist die Betriebssicherheit insbesondere dann nicht mehr anzunehmen, wenn festgestellt wird, dass die Wanddicke zumindest an einer Stelle durch Korrosion um mehr als 50% geschwächt ist.“
* **§ 46 Abs 2:** „Das Befüllen von Lagerbehältern mit einem Inhalt von mehr als 1.000 Liter muss über Füllstellen und festverlegte Füllleitungen zu den Lagerbehältern erfolgen.“
* **§ 47:** „Während des Abfüllens von Kraftstoffen bei der Zapfsäule müssen der Motor und die Fremdheizung des zu betankenden Kraftfahrzeuges abgestellt sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit `stichtag` geben vor dem 1. Jänner 2014 (Beginn der Fassungen im RIS) `none`. Für bestehende Tankstellen sah
§ 62 Abs 7 eine Überprüfung binnen eines Jahres ab Inkrafttreten vor, wenn der Stichtag nicht feststellbar war oder außerhalb
der Frist des § 42 lag; das Inkrafttreten der Stammfassung LGBl. Nr. 34/2009 ist nicht gelesen und die Regel nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim VwGH und beim LVwG Wien mit der Norm `"GaragenG Wr 2008"`; kein gesehener Treffer betrifft §§ 26 und 40 bis 47.
Die Entscheidungstexte sind nicht durchsucht.

## Befunde

* **Oberirdische Einrichtungen haben 12 Jahre bis zur ersten regelmäßigen Überprüfung, nicht 6 (`erste_oberirdisch_zwoelf`):**
  Unterirdische zählen ab der erstmaligen Überprüfung, oberirdische ab der Herstellung.
* **Genau 50 % Korrosion genügen nicht (`korrosion_haelfte`):** Erst „mehr als 50%“ Schwächung nimmt dem einwandigen
  unterirdischen Behälter die Betriebssicherheit; das Gesetz nennt nur diesen Fall ‚insbesondere‘.

## Nicht modelliert

* § 26 Abs 3: Anschluss des Abnahmebefunds an die Fertigstellungsanzeige nach § 128 BauO: Verweis.
* § 29 (Gefährdung, zumutbare Belästigung) und § 39 (allgemeine Betreiberpflicht).
* Die Befugnisgrenzen der Prüfer nach § 43 (ihre eigenen Berufsvorschriften).
* § 46 Abs 3 Satz 1, Abs 5 und 6 (Druck, Warnhinweise, Verunreinigung), § 46 Abs 4 Satz 2 (Rauch- und
  Feuerverbot während des Befüllens).
* § 45 Abs 2: Bei festgestellter Undichtheit ist der Behälter zu entleeren und erst nach einer Dichtheitsüberprüfung wieder zu
  verwenden. `behaelterUnzulaessig` bildet nur Abs 3 ab; sein `false` heißt nicht, dass der Behälter verwendet werden darf.
-/
-- Modultabelle: §§ 26, 40 bis 47 Wiener Garagengesetz 2008 | `erste_oberirdisch_zwoelf`, `korrosion_haelfte`, `betrieb_nur_nach_behebung`

namespace AustrianLawLean.WrGarG.Tankstellen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassungen im RIS. -/
def abRis (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2014, 1, 1⟩

/-! ## § 26: Bewilligungspflicht -/

/-- Die vier Merkmale der wesentlichen baulichen Änderung (§ 26 Abs 2). -/
structure BaulicheAenderung where
  festigkeit : Wertung
  feuersicherheit : Wertung
  verkehrsverhaeltnisse : Wertung
  /-- Geeignet, Gefährdungen oder unzumutbare Belästigungen nach § 29 Abs 2 herbeizuführen. -/
  gefaehrdungOderBelaestigung : Wertung
  deriving DecidableEq, Repr

/-- § 26 Abs 2: wesentlich, wenn eines der vier Merkmale zutrifft (Kleene-Disjunktion). -/
def wesentlich (a : BaulicheAenderung) : Wertung :=
  Wertung.oder a.festigkeit (Wertung.oder a.feuersicherheit (Wertung.oder a.verkehrsverhaeltnisse a.gefaehrdungOderBelaestigung))

/-- § 26 Abs 1: Errichtung und wesentliche Änderung brauchen eine Bewilligung, sofern nicht § 62 oder § 62a der Bauordnung für
Wien anzuwenden ist (Eingabe `ausnahmeBauO`; diese Bestimmungen sind nicht gelesen). Nach Z 2 zählen wesentliche Abweichungen von
bewilligten Bauplänen wie wesentliche Änderungen; sie sind in `wesentlicheAenderung` enthalten. -/
def bewilligungspflichtig (ausnahmeBauO errichtung : Bool) (wesentlicheAenderung : Wertung) : Wertung :=
  if ausnahmeBauO then .nein else if errichtung then .ja else wesentlicheAenderung

theorem garagen_wesentlich_beispiele :
    wesentlich ⟨.nein, .nein, .nein, .nein⟩ = .nein ∧ wesentlich ⟨.nein, .ja, .offen, .nein⟩ = .ja ∧
    wesentlich ⟨.nein, .offen, .nein, .nein⟩ = .offen ∧ bewilligungspflichtig false true .nein = .ja ∧
    bewilligungspflichtig true true .ja = .nein ∧ bewilligungspflichtig false false .offen = .offen := by decide

/-! ## §§ 41 und 42: Überprüfungen -/

/-- § 41: Überprüfung vor der Inbetriebnahme; bei unterirdischen Lagerbehältern vor dem Zuschütten der Behältergrube. Eine
Überprüfung am selben Tag kann davor oder danach liegen (`offen`). -/
def erstpruefungRechtzeitig (unterirdisch : Bool) (pruefung inbetriebnahme zuschuetten : Datum) : Wertung :=
  let ereignis := if unterirdisch then zuschuetten else inbetriebnahme
  if Datum.lt pruefung ereignis then .ja else if Datum.lt ereignis pruefung then .nein else .offen

/-- § 42 Abs 1 Satz 2: Ausgenommen sind Behälter der Klasse III bis 1.000 Liter samt Betriebseinrichtungen, wenn sie in einem
Lagerraum mit höchstens 1.000 Litern Lagermenge stehen. -/
def ausgenommen (klasseDrei imLagerraum : Bool) (nennL raumMengeL : Nat) : Bool :=
  klasseDrei && decide (nennL ≤ 1000) && imLagerraum && decide (raumMengeL ≤ 1000)

theorem ausnahme_grenzen :
    ausgenommen true true 1000 1000 = true ∧ ausgenommen true true 1001 1000 = false ∧
    ausgenommen true true 1000 1001 = false ∧ ausgenommen false true 500 500 = false ∧
    ausgenommen true false 500 500 = false := by decide

/-- Der n-te Stichtag (n = 1, 2, …) der regelmäßigen Überprüfung. Unterirdisch: 6 · n Jahre nach der erstmaligen Überprüfung.
Oberirdisch: erst 12 Jahre nach der Herstellung, danach alle 6 Jahre (Lesart: Abs 1 gilt ab dem ersten Stichtag weiter).
`n = 0` ist kein Stichtag. -/
def stichtag (oberirdisch : Bool) (erstpruefung herstellung : Datum) (n : Nat) : Datum :=
  if oberirdisch then Datum.plusJahre herstellung (12 + 6 * (n - 1))
  else Datum.plusJahre erstpruefung (6 * n)

/-- § 42 Abs 3: War die Überprüfung am Tag `tag` noch rechtzeitig (bis drei Monate nach dem Stichtag)? Die Verschiebung eines
freien Tages ist eine offene Lesart. Für nach Abs 1 Satz 2 ausgenommene Behälter (`ausgenommenerBehaelter`, siehe
`ausgenommen`) gibt es keine Frist (`none`). Ein Prüftag vor der erstmaligen Überprüfung (oberirdisch: vor der Herstellung)
oder vor dem 1. Jänner 2014 ist keine zulässige Eingabe (`none`). -/
def rechtzeitigGeprueft (stand : Datum) (ausgenommenerBehaelter oberirdisch : Bool) (erstpruefung herstellung : Datum) (n : Nat)
    (tag : Datum) : Option Wertung :=
  if !abRis stand || !abRis tag || ausgenommenerBehaelter || n == 0 ||
      Datum.lt tag (if oberirdisch then herstellung else erstpruefung) then none
  else some (rechtzeitigMitOderOhneVerschiebung
    (Datum.plusMonate (stichtag oberirdisch erstpruefung herstellung n) 3) tag)

/-- Oberirdisch: erster Stichtag zwölf Jahre nach der Herstellung, der zweite sechs Jahre danach; unterirdisch zählt die
erstmalige Überprüfung. -/
theorem erste_oberirdisch_zwoelf :
    stichtag true ⟨2015, 3, 2⟩ ⟨2015, 3, 2⟩ 1 = ⟨2027, 3, 2⟩ ∧ stichtag true ⟨2015, 3, 2⟩ ⟨2015, 3, 2⟩ 2 = ⟨2033, 3, 2⟩ ∧
    stichtag false ⟨2015, 3, 2⟩ ⟨2014, 1, 1⟩ 1 = ⟨2021, 3, 2⟩ ∧ stichtag false ⟨2015, 3, 2⟩ ⟨2014, 1, 1⟩ 2 = ⟨2027, 3, 2⟩ := by
  decide +kernel

/-- Unterirdisch, erstmalig am 2. März 2021 überprüft: Stichtag 2. März 2027, spätestens 2. Juni 2027 (Mittwoch); am 3. Juni zu
spät. Erstmalig am 13. März 2021: Der 13. Juni 2027 ist ein Sonntag, der Montag ist offen. -/
theorem ueberschreitung_drei_monate :
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ false false ⟨2021, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2027, 6, 2⟩ = some .ja ∧
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ false false ⟨2021, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2027, 6, 3⟩ = some .nein ∧
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ false false ⟨2021, 3, 13⟩ ⟨2014, 1, 1⟩ 1 ⟨2027, 6, 14⟩ = some .offen ∧
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ true false ⟨2021, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2027, 6, 3⟩ = none ∧
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ false false ⟨2021, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2021, 3, 1⟩ = none ∧
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ false true ⟨2015, 3, 2⟩ ⟨2015, 3, 2⟩ 1 ⟨2015, 3, 1⟩ = none ∧
    rechtzeitigGeprueft ⟨2027, 1, 1⟩ false false ⟨2015, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2013, 12, 31⟩ = none := by decide +kernel

/-! ## § 43 und § 44: Prüfer und Prüfbescheinigung -/

/-- Wer prüfen darf. -/
inductive Pruefstelle where
  | ziviltechniker
  | akkreditierteStelle
  | technischesBuero
  | lagerGewerbe
  | dichtheitspruefGewerbe
  | sonstige
  deriving DecidableEq, Repr

/-- § 43: Erstmalige Überprüfung: Z 1 bis 4; regelmäßige zusätzlich die zur Abnahme von Dichtheitsprüfungen befugten
Gewerbetreibenden. Die außerordentliche Überprüfung des § 42 Abs 4 führen Berechtigte nach Abs 1 durch. -/
def pruefberechtigt (regelmaessig : Bool) : Pruefstelle → Bool
  | .ziviltechniker | .akkreditierteStelle | .technischesBuero | .lagerGewerbe => true
  | .dichtheitspruefGewerbe => regelmaessig
  | .sonstige => false

theorem dichtheitsgewerbe_nur_regelmaessig (r : Bool) :
    pruefberechtigt r .dichtheitspruefGewerbe = r := rfl

/-- Art der Überprüfung. -/
inductive Art where
  | erstmalig
  | regelmaessig
  | ausserordentlich
  deriving DecidableEq, Repr

/-- § 44 Satz 3: Abschrift an Behörde und Betreiber bei der erstmaligen Überprüfung, oder wenn bei einer regelmäßigen
Überprüfung unzumutbare Belästigungen, eine unmittelbare Gefahr oder ein Mangel nach § 45 Abs 2 (Undichtheit) festgestellt
wird. Die außerordentliche Überprüfung nennt Satz 3 nicht. -/
def abschriftZuUebermitteln (art : Art) (belaestigung unmittelbareGefahr undichtheit : Bool) : Bool :=
  match art with
  | .erstmalig => true
  | .regelmaessig => belaestigung || unmittelbareGefahr || undichtheit
  | .ausserordentlich => false

theorem garagen_abschrift_beispiele :
    abschriftZuUebermitteln .regelmaessig false false false = false ∧ abschriftZuUebermitteln .erstmalig false false false = true ∧
    abschriftZuUebermitteln .regelmaessig false false true = true ∧ abschriftZuUebermitteln .ausserordentlich true true true = false ∧
    pruefberechtigt false .dichtheitspruefGewerbe = false ∧ pruefberechtigt true .dichtheitspruefGewerbe = true ∧
    pruefberechtigt true .sonstige = false ∧
    erstpruefungRechtzeitig true ⟨2015, 3, 1⟩ ⟨2015, 3, 5⟩ ⟨2015, 3, 2⟩ = .ja ∧
    erstpruefungRechtzeitig true ⟨2015, 3, 2⟩ ⟨2015, 3, 5⟩ ⟨2015, 3, 2⟩ = .offen ∧
    erstpruefungRechtzeitig true ⟨2015, 3, 3⟩ ⟨2015, 3, 5⟩ ⟨2015, 3, 2⟩ = .nein ∧
    erstpruefungRechtzeitig false ⟨2015, 3, 4⟩ ⟨2015, 3, 5⟩ ⟨2015, 3, 2⟩ = .ja := by decide +kernel

/-! ## § 45: Mängel -/

/-- Befund über eine Tankstelle. -/
structure Befund where
  /-- Die Betriebssicherheit beeinträchtigende Mängel sind offen. -/
  sicherheitsmaengelOffen : Bool
  unmittelbareGefahr : Bool
  /-- Nach einem Mangel liegt ein Prüfbefund über die Behebung vor (Abs 5). -/
  behebungsBefund : Bool
  deriving DecidableEq, Repr

/-- § 45 Abs 1, 4 und 5: Die Tankstelle darf nur betrieben werden, wenn alle die Betriebssicherheit beeinträchtigenden Mängel
behoben sind; bei unmittelbarer Gefahr nicht weiter; die Wiederaufnahme nach einem Mangel erst nach einem Prüfbefund über die
Behebung. `nachMangelEingestellt`: Der Betrieb war wegen eines Mangels eingestellt und soll wieder beginnen. War er aus anderem
Grund eingestellt (etwa Betriebsurlaub), verlangt § 45 Abs 5 keinen Befund. -/
def betriebNichtGesperrt (b : Befund) (nachMangelEingestellt : Bool) : Bool :=
  !b.sicherheitsmaengelOffen && !b.unmittelbareGefahr && (!nachMangelEingestellt || b.behebungsBefund)

theorem betrieb_nur_nach_behebung :
    betriebNichtGesperrt ⟨true, false, false⟩ false = false ∧ betriebNichtGesperrt ⟨false, true, false⟩ false = false ∧
    betriebNichtGesperrt ⟨false, false, false⟩ true = false ∧ betriebNichtGesperrt ⟨false, false, true⟩ true = true ∧
    betriebNichtGesperrt ⟨false, false, false⟩ false = true := by decide

/-- § 45 Abs 3: Bei nicht mehr gegebener Betriebssicherheit unzulässig bis zur Herstellung; bei unterirdischen einwandigen
Behältern insbesondere bei Korrosion um mehr als 50 vH der Wanddicke an einer Stelle. `schwaechungProzent` ist die größte
festgestellte Schwächung; andere Gründe sind die Eingabe `sonstUnsicher`. `true`: Verwendung unzulässig. -/
def behaelterUnzulaessig (unterirdischEinwandig sonstUnsicher hergestellt : Bool) (schwaechungProzent : Nat) : Bool :=
  !hergestellt && (sonstUnsicher || (unterirdischEinwandig && decide (50 < schwaechungProzent)))

/-- Genau 50 vH Schwächung genügen nicht, 51 vH schon. -/
theorem korrosion_haelfte :
    behaelterUnzulaessig true false false 50 = false ∧ behaelterUnzulaessig true false false 51 = true ∧
    behaelterUnzulaessig false false false 90 = false ∧ behaelterUnzulaessig true false true 90 = false ∧
    behaelterUnzulaessig false true false 0 = true := by decide

/-! ## §§ 46 und 47: Befüllen und Betanken -/

/-- Die Umstände eines Befüllvorgangs. -/
structure Befuellung where
  zugelassenesTankfahrzeug : Bool
  inhaltL : Nat
  ueberFuellstelle : Bool
  klasseEinsOderZwei : Bool
  gaspendelung : Bool
  /-- Die Überfüllsicherung des Behälters hängt von einer Steuereinrichtung am Tankfahrzeug ab. -/
  sicherungBrauchtSteuerung : Bool
  steuerungVerwendet : Bool
  ueberwacht : Bool
  /-- Die Behälter des Tankfahrzeugs wurden vor dem Anschließen der Abfüllschläuche wirksam geerdet. -/
  geerdet : Bool
  deriving DecidableEq, Repr

/-- § 46 Abs 1, 2, 3 Satz 2 und 4 Satz 1: nur aus zugelassenen Tankfahrzeugen; mehr als 1.000 Liter über Füllstelle und
festverlegte Leitung; Tankfahrzeug vorher geerdet; Klassen I und II nur mit Gaspendelleitung; die nötige Steuereinrichtung verwendet; Überwachung während
des ganzen Befüllens. `true` heißt nur: diese Anforderungen sind erfüllt, nicht dass das Befüllen zulässig ist (§ 46 Abs 3 Satz 1,
Abs 4 Satz 2, Abs 5 und 6 sind nicht geprüft). -/
def befuellungAnforderungenErfuellt (b : Befuellung) : Bool :=
  b.zugelassenesTankfahrzeug && (decide (b.inhaltL ≤ 1000) || b.ueberFuellstelle) &&
    (!b.klasseEinsOderZwei || b.gaspendelung) && (!b.sicherungBrauchtSteuerung || b.steuerungVerwendet) && b.ueberwacht && b.geerdet

/-- § 47: Motor und Fremdheizung abgestellt. `true` heißt nur: § 47 ist eingehalten. -/
def betankungAnforderungErfuellt (motorAus fremdheizungAus : Bool) : Bool := motorAus && fremdheizungAus

theorem befuellen_beispiele :
    befuellungAnforderungenErfuellt ⟨true, 1000, false, false, false, false, false, true, true⟩ = true ∧
    befuellungAnforderungenErfuellt ⟨true, 1001, false, false, false, false, false, true, true⟩ = false ∧
    befuellungAnforderungenErfuellt ⟨true, 2000, true, true, false, false, false, true, true⟩ = false ∧
    befuellungAnforderungenErfuellt ⟨true, 2000, true, true, true, true, true, true, true⟩ = true ∧
    befuellungAnforderungenErfuellt ⟨true, 2000, true, true, true, true, false, true, true⟩ = false ∧
    befuellungAnforderungenErfuellt ⟨false, 100, false, false, false, false, false, true, true⟩ = false ∧
    befuellungAnforderungenErfuellt ⟨true, 100, false, false, false, false, false, false, true⟩ = false ∧
    befuellungAnforderungenErfuellt ⟨true, 100, false, false, false, false, false, true, false⟩ = false ∧
    betankungAnforderungErfuellt true false = false ∧ betankungAnforderungErfuellt false true = false ∧ betankungAnforderungErfuellt true true = true := by
  decide

/-! ## § 40: Untersagung -/

/-- § 40: Widerspricht der Betrieb § 29, ist er zu untersagen; die Untersagung ist auf Antrag aufzuheben, wenn ausreichende
Vorkehrungen getroffen sind. `ja`: Der Betrieb ist zu untersagen oder bleibt untersagt. Widerspruch und Genügen der
Vorkehrungen sind Wertungen. -/
def untersagt (widerspruchZuParagraph29 : Wertung) (antragAufAufhebung : Bool) (vorkehrungenGenuegen : Wertung) : Wertung :=
  Wertung.und widerspruchZuParagraph29
    (Wertung.nicht (Wertung.und (Wertung.ofBool antragAufAufhebung) vorkehrungenGenuegen))

theorem garagen_untersagung_beispiele :
    untersagt .ja false .ja = .ja ∧ untersagt .ja true .ja = .nein ∧ untersagt .ja true .nein = .ja ∧
    untersagt .nein false .offen = .nein ∧ untersagt .offen false .nein = .offen := by decide

-- § 42: Am Tag der erstmaligen Überprüfung selbst ist der Prüftag zulässig; ein Stand vor 2014 gibt keine Antwort.
example : rechtzeitigGeprueft ⟨2027, 1, 1⟩ false false ⟨2021, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2021, 3, 2⟩ = some .ja ∧
    rechtzeitigGeprueft ⟨2013, 12, 31⟩ false false ⟨2021, 3, 2⟩ ⟨2014, 1, 1⟩ 1 ⟨2027, 6, 2⟩ = none := by decide +kernel

end AustrianLawLean.WrGarG.Tankstellen
