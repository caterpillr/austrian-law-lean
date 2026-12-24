import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.SeeversicherungAnzeige

/-!
# Seeversicherung: Gegenstand, Rechnung, Police und Kenntnis beim Abschluss (§§ 779 bis 781, 783 bis 785 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 779 (`NOR12022316`), § 780 (`NOR12022317`), § 781 (`NOR12022318`), § 783 (`NOR12022320`), § 784 (`NOR12022321`), § 785 (`NOR12022322`).

Weiter zitiert (nicht Gegenstand dieses Moduls): Aufgehoben durch dRGBl. I S 307/1908: § 782 (`NOR12022319`). Versicherbares Interesse: § 778 (`NOR12022315`).

Zum Vergleich und zum Ausschluss zitiert (geltende Fassung vom 24. Dezember 2026), VersVG (Gesetzesnummer `10001979`): § 186 (`NOR12037726`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Erster Titel. Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). § 782 ist aufgehoben.

**Versicherungsvertragsgesetz.** Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG). Seine Regeln werden nicht übernommen.

**Lesarten.** § 785 Abs 1 ist die Grundregel: Der Sachverhalt berührt die Gültigkeit nicht; Abs 2 und 3 sind die einzigen Ausnahmen des Paragraphen. Die übrigen Paare (nur der Versicherer wusste vom Eintritt; nur der Versicherungsnehmer wusste, dass ein Schaden nicht mehr eintreten kann) regelt nur Abs 1, deshalb ‚gueltigNachAbs1‘. § 779 sagt ‚insbesondere‘. Nach § 778 kann aber jedes Interesse versichert werden, das jemand in Geld schätzen kann und das daran hängt, dass Schiff oder Ladung die Gefahren der Seefahrt überstehen: „Jedes in Geld schätzbare Interesse, welches jemand daran hat, daß Schiff oder Ladung die Gefahren der Seeschiffahrt besteht, kann Gegenstand der Seeversicherung sein.“ Ein nicht aufgezählter Gegenstand ist deshalb versicherbar, wenn ein solches Interesse feststeht, sonst ‚offen‘. Bodmereigelder stehen in § 779 noch; neue Bodmereigeschäfte nach dem UGB gibt es nicht mehr (§§ 679 bis 699 mit 31. Dezember 2006 außer Kraft, § 906 Abs 14).

Zitate:
* **§ 779 UGB:**
  * § 779 Abs 1: „Es können insbesondere versichert werden: das Schiff; die Fracht; die Überfahrtsgelder; die Güter; die Bodmereigelder; die Havereigelder; andere Forderungen, zu deren Deckung Schiff, Fracht, Überfahrtsgelder oder Güter dienen; der von der Ankunft der Güter am Bestimmungsort erwartete Gewinn (imaginäre Gewinn); die zu verdienende Provision; die von dem Versicherer übernommene Gefahr (Rückversicherung).“
  * § 779 Abs 2: „In der einen dieser Versicherungen ist die andere nicht enthalten.“
* **§ 780 UGB:**
  * § 780: „Die Heuerforderung des Schiffers und der Schiffsmannschaft kann nicht versichert werden.“
* **§ 781 UGB:**
  * § 781 Abs 1: „Der Versicherungsnehmer kann entweder sein eigenes Interesse (Versicherung für eigene Rechnung) oder das Interesse eines Dritten (Versicherung für fremde Rechnung) und im letzteren Falle mit oder ohne Bezeichnung der Person des Versicherten unter Versicherung bringen.“
  * § 781 Abs 2 Satz 1: „Es kann im Vertrag auch unbestimmt gelassen werden, ob die Versicherung für eigene oder für fremde Rechnung genommen wird (für Rechnung „wen es angeht“).“
  * § 781 Abs 2 Satz 2: „Ergibt sich bei einer Versicherung für Rechnung „wen es angeht“, daß sie für fremde Rechnung genommen ist, so kommen die Vorschriften über die Versicherung für fremde Rechnung zur Anwendung.“
  * § 781 Abs 3: „Die Versicherung gilt als für eigene Rechnung des Versicherungsnehmers geschlossen, wenn der Vertrag nicht ergibt, daß sie für fremde Rechnung oder für Rechnung „wen es angeht“ genommen ist.“
* **§ 783 UGB:**
  * § 783 Abs 1: „Wird die Versicherung von einem Bevollmächtigten, einem Geschäftsführer ohne Auftrag oder einem sonstigen Vertreter des Versicherten in dessen Namen geschlossen, so ist im Sinne dieses Gesetzbuchs weder der Vertreter Versicherungsnehmer noch die Versicherung selbst eine Versicherung für fremde Rechnung.“
  * § 783 Abs 2: „Im Zweifel wird angenommen, daß selbst die auf das Interesse eines benannten Dritten sich beziehende Versicherung eine Versicherung für fremde Rechnung sei.“
* **§ 784 UGB:**
  * § 784: „Der Versicherer ist verpflichtet, eine von ihm unterzeichnete Urkunde (Police) über den Versicherungsvertrag dem Versicherungsnehmer auf dessen Verlangen auszuhändigen.“
* **§ 785 UGB:**
  * § 785 Abs 1: „Auf die Gültigkeit des Versicherungsvertrags hat es keinen Einfluß, daß zur Zeit des Abschlusses die Möglichkeit des Eintritts eines zu ersetzenden Schadens schon ausgeschlossen oder der zu ersetzende Schaden bereits eingetreten ist.“
  * § 785 Abs 2: „Waren jedoch beide Teile von dem Sachverhältnis unterrichtet, so ist der Vertrag als Versicherungsvertrag ungültig.“
  * § 785 Abs 3 Satz 1: „Wußte nur der Versicherer, daß die Möglichkeit des Eintritts eines zu ersetzenden Schadens schon ausgeschlossen war, oder wußte nur der Versicherungsnehmer, daß der zu ersetzende Schaden schon eingetreten war, so ist der Vertrag für den anderen, von dem Sachverhältnisse nicht unterrichteten Teil unverbindlich.“
  * § 785 Abs 3 Satz 2: „Im zweiten Falle kann der Versicherer, auch wenn er die Unverbindlichkeit des Vertrags geltend macht, die volle Prämie beanspruchen.“
  * § 785 Abs 4: „Im Falle, daß der Vertrag für den Versicherungsnehmer durch einen Vertreter abgeschlossen wird, kommt die Vorschrift des § 806, Abs. 2, im Falle der Versicherung für fremde Rechnung die Vorschrift des § 807 und im Falle der Versicherung mehrerer Gegenstände oder einer Gesamtheit von Gegenständen die Vorschrift des § 810 zur Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen dieses Pakets (§§ 779 bis 814): 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz, ‚Transportversicherung‘ 33 und 120 (Justiz; im Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen), VwGH und VfGH zur Seeversicherung 0. Zu §§ 779 bis 785 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 780 verbietet die Versicherung der Heuerforderung; § 796 lässt die Heuer als Kosten des Reeders versichern. Beides ist getrennt modelliert.
* § 783 Abs 2 spricht vom Zweifel, ohne zu sagen, woran er sich bemisst.
* § 785 Abs 3 nennt ‚den anderen, von dem Sachverhältnisse nicht unterrichteten Teil‘; wer die Prämie im ersten Fall schuldet, sagt der Text nicht.

## Befunde

* **Befund:** Die Seeversicherung deckt Gefahren der Seefahrt. Versichert werden kann jedes in Geld schätzbare Interesse daran, dass Schiff oder Ladung sie überstehen, nicht aber der Lohn (Heuer) der Besatzung als deren Forderung; wer nichts anderes vereinbart, versichert das eigene Interesse (‚eigene Rechnung‘) und nicht das eines Dritten (‚fremde Rechnung‘) (`versicherbar_beispiele`, `rechnung_781`).
* **Befund:** Ist der Schaden beim Abschluss schon geschehen oder nicht mehr möglich, gilt der Vertrag trotzdem; wussten beide Seiten davon, ist er ungültig, wusste es nur eine, bindet er die andere in zwei Fällen nicht (`tabelle_785`).

## Nicht modelliert

* @nicht-modelliert 10001702/p779/abs2: Dass die eine Versicherung die andere nicht enthält, ist ein bloßer Gleichheitsvergleich ohne eigene Rechnung; mitversichert wird nur nach besonderer Abrede (§§ 796, 801).
* Die Zweifelsfrage, wann ein Umstand erheblich oder ein Schaden schon eingetreten ist (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 779 bis 781, 783 bis 785 UGB (Seeversicherung: Gegenstand, für wessen Rechnung, Police, Kenntnis beim Abschluss) | `versicherbar_beispiele`, `vertreter_783`, `tabelle_785`, `wirkung_785_beispiele`

namespace AustrianLawLean.UGB.SeeversicherungAbschluss

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungAnzeige (Kenntnisse kenntnisZaehlt musterKenntnisse)

/-! ## Gegenstände (§§ 779, 780) -/

/-- Die Gegenstände. `andereForderung d`: andere Forderung; `d`: zu ihrer Deckung dienen Schiff, Fracht, Überfahrtsgelder oder Güter. `heuerforderung`: die Forderung der Besatzung auf Heuer (§ 780); `heuerkosten`: die Heuer als Kosten des Reeders (§ 796). -/
inductive Gegenstand where
  | schiff
  | fracht
  | ueberfahrtsgelder
  | gueter
  | bodmereigelder
  | havereigelder
  | andereForderung (dientZurDeckung : Wertung)
  | imaginaererGewinn
  | provision
  | rueckversicherung
  | heuerforderung
  | heuerkosten
  /-- Nicht aufgezählt. `geldwertesInteresse`: jemand hat ein in Geld schätzbares Interesse daran, dass Schiff oder Ladung die Gefahren der Seefahrt überstehen (§ 778). -/
  | anderes (geldwertesInteresse : Wertung)
  deriving DecidableEq, Repr

/-- Kann der Gegenstand versichert werden? ‚ja‘: aufgezählt oder nach § 778 ein in Geld schätzbares Interesse; ‚nein‘: Verbot; ‚offen‘: nicht aufgezählt (§ 779 sagt ‚insbesondere‘) und das Interesse steht nicht fest. Einziges Verbot im Titel: § 780.

@key 10001702/p779/abs1
@key 10001702/p780/t1 -/
def versicherbar : Gegenstand → Wertung
  | .heuerforderung => .nein
  | .anderes i => if i = .ja then .ja else .offen
  | .andereForderung d => if d = .ja then .ja else .offen
  | _ => .ja

/-! ## Für wessen Rechnung (§§ 781, 783) -/

/-- Die Rechnung. ‚wenAngeht‘: unbestimmt, ob eigene oder fremde. -/
inductive Rechnung where
  | eigene
  | fremde
  | wenAngeht
  deriving DecidableEq, Repr

/-- Was der Vertrag ergibt. -/
inductive Vertragsangabe where
  /-- Ergibt, dass er für fremde Rechnung genommen ist (mit oder ohne Bezeichnung des Versicherten). -/
  | fremde
  /-- Ergibt, dass er für Rechnung ‚wen es angeht‘ genommen ist. -/
  | wenAngeht
  /-- Ergibt keines von beiden. -/
  | nichtsVonBeidem
  deriving DecidableEq, Repr

/-- § 781: Ohne Angabe gilt eigene Rechnung.

@key 10001702/p781/abs1
@key 10001702/p781/abs2/satz1
@key 10001702/p781/abs3 -/
def rechnung : Vertragsangabe → Rechnung
  | .fremde => .fremde
  | .wenAngeht => .wenAngeht
  | .nichtsVonBeidem => .eigene

/-- § 781 Abs 2 Satz 2: Bei ‚wen es angeht‘ gelten die Vorschriften über die fremde Rechnung, sobald sich ergibt, dass sie für fremde Rechnung genommen ist.

@key 10001702/p781/abs2/satz2 -/
def fremdeVorschriften (r : Rechnung) (ergibtFremd : Wertung) : Wertung :=
  match r with
  | .fremde => .ja
  | .eigene => .nein
  | .wenAngeht => ergibtFremd

/-- Wer bei Abschluss durch einen Vertreter des Versicherten Versicherungsnehmer ist. -/
inductive Person where
  | vertreter
  | versicherter
  deriving DecidableEq, Repr

structure Einordnung783 where
  versicherungsnehmer : Person
  fremdeRechnung : Bool
  deriving DecidableEq, Repr

/-- § 783: Vertrag eines Vertreters über das Interesse eines benannten Dritten. In dessen Namen: Dieser ist Versicherungsnehmer, nicht fremde Rechnung (Abs 1). Sonst oder im Zweifel: fremde Rechnung des Handelnden (Abs 2).

@key 10001702/p783/abs1
@key 10001702/p783/abs2 -/
def einordnung783 (imNamenDesVersicherten : Wertung) : Einordnung783 :=
  match imNamenDesVersicherten with
  | .ja => ⟨.versicherter, false⟩
  | _ => ⟨.vertreter, true⟩

/-! ## Police (§ 784) -/

/-- Stand der Police. -/
inductive Police where
  /-- Nicht verlangt: keine Pflicht. -/
  | nichtVerlangt
  /-- Verlangt, noch nicht als unterzeichnete Urkunde ausgehändigt. -/
  | geschuldet
  | erfuellt
  deriving DecidableEq, Repr

/-- @key 10001702/p784/t1 -/
def police (verlangt unterzeichnetAusgehaendigt : Bool) : Police :=
  if !verlangt then .nichtVerlangt else if unterzeichnetAusgehaendigt then .erfuellt else .geschuldet

/-! ## Kenntnis bei Vertragsabschluss (§ 785) -/

/-- Der bei Abschluss schon bestehende Sachverhalt. -/
inductive Ereignis where
  /-- Ein zu ersetzender Schaden kann nicht mehr eintreten. -/
  | schadenUnmoeglich
  /-- Der zu ersetzende Schaden ist bereits eingetreten. -/
  | schadenEingetreten
  deriving DecidableEq, Repr

/-- Die Wirkung. ‚gueltigNachAbs1‘: Es bleibt bei der Regel, dass der Sachverhalt die Gültigkeit nicht berührt (kein Sonderfall der Abs 2, 3). -/
inductive Wirkung where
  | gueltigNachAbs1
  | ungueltig
  | unverbindlichFuerVersicherungsnehmer
  | unverbindlichFuerVersicherer
  | offen
  deriving DecidableEq, Repr

/-- Die Wirkung bei feststehender Kenntnis. -/
def wirkungBestimmt (e : Ereignis) (versichererWusste vnWusste : Bool) : Wirkung :=
  match versichererWusste, vnWusste, e with
  | true, true, _ => .ungueltig
  | true, false, .schadenUnmoeglich => .unverbindlichFuerVersicherungsnehmer
  | false, true, .schadenEingetreten => .unverbindlichFuerVersicherer
  | _, _, _ => .gueltigNachAbs1

/-- Die möglichen Werte einer Kenntnisfrage. -/
def moeglich : Wertung → List Bool
  | .ja => [true]
  | .nein => [false]
  | .offen => [true, false]

/-- § 785: beide Kenntnisse als Wertung; hängt das Ergebnis an einer offenen, ist es ‚offen‘. Die Kenntnis auf der Seite des Versicherungsnehmers folgt Abs 4 den §§ 806 Abs 2, 807 (`kenntnisZaehlt`).

@key 10001702/p785/abs1
@key 10001702/p785/abs2
@key 10001702/p785/abs3/satz1 -/
def wirkung (e : Ereignis) (versichererWusste : Wertung) (vnSeite : Kenntnisse) : Wirkung :=
  let rs := (moeglich versichererWusste).flatMap fun v =>
    (moeglich (kenntnisZaehlt vnSeite)).map fun n => wirkungBestimmt e v n
  match rs with
  | [] => .offen
  | r :: rest => if rest.all (· == r) then r else .offen

/-- § 785 Abs 3 Satz 2: Im zweiten Fall (Schaden schon eingetreten) kann der Versicherer auch bei Geltendmachung der Unverbindlichkeit die volle Prämie beanspruchen. ‚none‘: Der Text regelt für diese Lage nichts.

@key 10001702/p785/abs3/satz2 -/
def vollePraemieTrotzUnverbindlichkeit (e : Ereignis) (w : Wirkung) : Option Wertung :=
  match e, w with
  | .schadenEingetreten, .unverbindlichFuerVersicherer => some .ja
  | .schadenEingetreten, .offen => some .offen
  | _, _ => none

/-- § 785 Abs 4 mit § 810: Ist der Vertrag nur für einen Teil der Gegenstände unverbindlich oder (Abs 2) ungültig, gilt das für den Rest nur, wenn anzunehmen ist, dass er für diesen allein nicht zu gleichen Bedingungen geschlossen worden wäre.

@key 10001702/p785/abs4 -/
def unverbindlichAuchFuerRest (teil : Wirkung) (restAlleinNichtGeschlossen : Wertung) : Wertung :=
  match teil with
  | .unverbindlichFuerVersicherer | .unverbindlichFuerVersicherungsnehmer | .ungueltig =>
    (AustrianLawLean.UGB.SeeversicherungAnzeige.teilruecktritt .ja restAlleinNichtGeschlossen).rest
  | .offen => .offen
  | .gueltigNachAbs1 => .nein

/-! ## Sätze -/

/-- **Befund (§ 779, § 780):** Die aufgezählten Gegenstände sind versicherbar, die Heuerforderung der Besatzung nicht, die Heuer als Kosten des Reeders schon; anderes mit geldwertem Interesse (§ 778) schon, sonst offen. -/
theorem versicherbar_beispiele :
    versicherbar .schiff = .ja ∧ versicherbar .bodmereigelder = .ja ∧ versicherbar .rueckversicherung = .ja ∧
      versicherbar .heuerforderung = .nein ∧ versicherbar .heuerkosten = .ja ∧ versicherbar (.anderes .ja) = .ja ∧
      versicherbar (.anderes .nein) = .offen ∧ versicherbar (.anderes .offen) = .offen ∧
      versicherbar (.andereForderung .ja) = .ja ∧ versicherbar (.andereForderung .nein) = .offen ∧
      versicherbar (.andereForderung .offen) = .offen := by decide

/-- **Befund (§ 781):** Schweigt der Vertrag, ist es eigene Rechnung; bei ‚wen es angeht‘ entscheidet, was sich ergibt. -/
theorem rechnung_781 :
    rechnung .nichtsVonBeidem = .eigene ∧ rechnung .fremde = .fremde ∧ rechnung .wenAngeht = .wenAngeht ∧
      fremdeVorschriften (rechnung .wenAngeht) .ja = .ja ∧ fremdeVorschriften (rechnung .wenAngeht) .nein = .nein ∧
      fremdeVorschriften (rechnung .wenAngeht) .offen = .offen ∧ fremdeVorschriften .fremde .nein = .ja ∧
      fremdeVorschriften .eigene .ja = .nein := by decide

/-- **Befund (§ 783):** Nur der Vertrag im Namen des Versicherten ist keine Versicherung für fremde Rechnung; im Zweifel ist sie es. -/
theorem vertreter_783 :
    einordnung783 .ja = ⟨.versicherter, false⟩ ∧ einordnung783 .nein = ⟨.vertreter, true⟩ ∧
      einordnung783 .offen = ⟨.vertreter, true⟩ := by decide

/-- **Befund (§ 784):** Ohne Verlangen keine Pflicht. -/
theorem police_784 :
    police false false = .nichtVerlangt ∧ police false true = .nichtVerlangt ∧ police true false = .geschuldet ∧
      police true true = .erfuellt := by decide

/-- **Befund (§ 785), Tabelle:** vier Lagen des Wissens mal zwei Ereignisse. -/
theorem tabelle_785 :
    wirkungBestimmt .schadenUnmoeglich false false = .gueltigNachAbs1 ∧
      wirkungBestimmt .schadenEingetreten false false = .gueltigNachAbs1 ∧
      wirkungBestimmt .schadenUnmoeglich true true = .ungueltig ∧
      wirkungBestimmt .schadenEingetreten true true = .ungueltig ∧
      wirkungBestimmt .schadenUnmoeglich true false = .unverbindlichFuerVersicherungsnehmer ∧
      wirkungBestimmt .schadenEingetreten true false = .gueltigNachAbs1 ∧
      wirkungBestimmt .schadenEingetreten false true = .unverbindlichFuerVersicherer ∧
      wirkungBestimmt .schadenUnmoeglich false true = .gueltigNachAbs1 := by decide

/-- **Befund (§ 785 Abs 1 bis 4):** Die Kenntnis des Vertreters zählt wie die des Versicherungsnehmers; eine offene Kenntnis bleibt nur offen, wenn sie das Ergebnis ändert. -/
theorem wirkung_785_beispiele :
    wirkung .schadenEingetreten .nein { musterKenntnisse with vertreterHandelt := true, vertreterKennt := .ja } =
        .unverbindlichFuerVersicherer ∧
      wirkung .schadenEingetreten .nein { musterKenntnisse with vertreterKennt := .ja } = .gueltigNachAbs1 ∧
      wirkung .schadenEingetreten .offen { musterKenntnisse with vnKennt := .ja } = .offen ∧
      wirkung .schadenUnmoeglich .offen musterKenntnisse = .offen ∧
      wirkung .schadenEingetreten .offen musterKenntnisse = .gueltigNachAbs1 ∧
      wirkung .schadenEingetreten .ja { musterKenntnisse with vnKennt := .ja } = .ungueltig := by decide

/-- **Befund (§ 785 Abs 3 Satz 2):** Die volle Prämie nur, wenn der Schaden schon eingetreten war und der Versicherungsnehmer davon wusste, sonst nicht geregelt. -/
theorem praemie_785 :
    vollePraemieTrotzUnverbindlichkeit .schadenEingetreten .unverbindlichFuerVersicherer = some .ja ∧
      vollePraemieTrotzUnverbindlichkeit .schadenEingetreten .unverbindlichFuerVersicherungsnehmer = none ∧
      vollePraemieTrotzUnverbindlichkeit .schadenEingetreten .ungueltig = none ∧
      vollePraemieTrotzUnverbindlichkeit .schadenEingetreten .gueltigNachAbs1 = none ∧
      vollePraemieTrotzUnverbindlichkeit .schadenEingetreten .offen = some .offen ∧
      vollePraemieTrotzUnverbindlichkeit .schadenUnmoeglich .unverbindlichFuerVersicherer = none ∧
      vollePraemieTrotzUnverbindlichkeit .schadenUnmoeglich .offen = none := by decide

/-- **Befund (§ 785 Abs 4, § 810):** Für den Rest braucht es die Annahme, auch beim ungültigen Vertrag (Abs 2). -/
theorem rest_785 :
    unverbindlichAuchFuerRest .unverbindlichFuerVersicherer .ja = .ja ∧
      unverbindlichAuchFuerRest .unverbindlichFuerVersicherungsnehmer .nein = .nein ∧
      unverbindlichAuchFuerRest .ungueltig .ja = .ja ∧ unverbindlichAuchFuerRest .ungueltig .nein = .nein ∧
      unverbindlichAuchFuerRest .ungueltig .offen = .offen ∧
      unverbindlichAuchFuerRest .gueltigNachAbs1 .ja = .nein ∧ unverbindlichAuchFuerRest .offen .ja = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungAbschluss
