import AustrianLawLean.BKUVG.NachtraeglicheAnerkennung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergang zum B-KUVG 1967: Weiterversicherung, Altfälle, Unfallfürsorge der Länder (§§ 160 bis 172)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, B-KUVG (Gesetzesnummer `10008215`): § 160 (`NOR12095662`), § 161 (`NOR12095663`), § 162 (`NOR12095664`), § 163 (`NOR12095665`), § 164 (`NOR12095666`), § 165 (`NOR12095667`), § 167 (`NOR12095669`), § 168 (`NOR12095670`), § 169 (`NOR12095671`), § 170 (`NOR12095672`), § 170a (`NOR12095673`), § 171 (`NOR40023308`), § 171a (`NOR40151917`), § 172 (`NOR12095675`). BGBl. I Nr. 145 bis 149/2026 ändern diese Bestimmungen nicht.

Zitate:
* **§ 160 Abs 1 Satz 1:** „Personen, die am 30. Juni 1967 nach den in diesem Zeitpunkt in Geltung gestandenen Bestimmungen über die Krankenversicherung der Bundesangestellten pflichtversichert waren, nach den Vorschriften des Ersten Teiles aber nicht mehr in der Krankenversicherung versichert wären, bleiben versichert, solange die für den Bestand der Pflichtversicherung nach den bisherigen Vorschriften maßgebend gewesenen Voraussetzungen weiterhin erfüllt werden.“
* **§ 160 Abs 1 Satz 2:** „Desgleichen sind Hinterbliebene versichert, die nach solchen Personen eine Pensionsleistung der in § 1 Abs. 1 Z. 8 oder 13 bezeichneten Art erhalten, solange sie ihren Wohnsitz im Inland haben.“
* **§ 164 Abs 1:** „Personen, die vor dem 1. Juli 1967 eine Minderung ihrer Erwerbsfähigkeit erlitten haben und deren Tätigkeit im Zeitpunkt des Eintrittes des schädigenden Ereignisses bei früherem Wirksamkeitsbeginn der Bestimmungen dieses Bundesgesetzes die Unfallversicherung begründet hätte, haben, sofern die Minderung der Erwerbsfähigkeit nach den Vorschriften des Zweiten Teiles als Folge eines Dienstunfalles oder einer Berufskrankheit anzusehen wäre, bei Zutreffen der entsprechenden besonderen Voraussetzungen Anspruch auf die Leistungen der Unfallversicherung nach diesem Bundesgesetz.“
* **§ 164 Abs 2 Satz 1:** „Ist der Tod einer Person vor dem 1. Juli 1967 eingetreten, so haben beim Zutreffen der entsprechenden besonderen Voraussetzungen gemäß den §§ 112 bis 116 die Hinterbliebenen Anspruch auf Hinterbliebenenrente aus der Unfallversicherung nach diesem Bundesgesetz, wenn“
* **§ 164 Abs 2 Z 1:** „die Tätigkeit der verstorbenen Person im Zeitpunkt des Eintrittes des schädigenden Ereignisses bei früherem Wirksamkeitsbeginn dieses Bundesgesetzes die Unfallversicherung begründet hätte und“
* **§ 164 Abs 2 Z 2:** „der Tod nach den Bestimmungen des Zweiten Teiles dieses Bundesgesetzes als Folge eines Dienstunfalles oder einer Berufskrankheit anzusehen wäre.“
* **§ 164 Abs 3 Satz 1:** „Als Bemessungsgrundlage für eine Versehrtenrente nach Abs. 1 gilt das Gehalt (der sonstige monatliche Bezug), einschließlich der ruhegenußfähigen (pensionsfähigen) Zulagen, der Zulagen, die Anspruch auf eine Zulage zum Ruhegenuß (zur Pension) begründen und allfälliger Teuerungszulagen beziehungsweise die Entschädigung, der (die) dem Anspruchsberechtigten unter Bedachtnahme auf seine Dienststellung im Zeitpunkt des Eintrittes des schädigenden Ereignisses am 1. Juli 1967 gebührt hätte.“
* **§ 164 Abs 3 Satz 2:** „Kürzungen des Gehaltes (des sonstigen monatlichen Bezuges) im Einzelfall auf Grund dienstrechtlicher Vorschriften bleiben außer Betracht.“
* **§ 164 Abs 4:** „Als Bemessungsgrundlage für eine Hinterbliebenenrente nach Abs. 2 gelten die in Abs. 3 bezeichneten Bezüge, die dem Verstorbenen unter Bedachtnahme auf seine Dienststellung im Zeitpunkt des Eintrittes des schädigenden Ereignisses am 1. Juli 1967 gebührt hätten. Abs. 3 letzter Satz gilt entsprechend.“
* **§ 164 Abs 5 Satz 1:** „Auf die Leistungen nach Abs. 1 und Abs. 2 sind unbeschadet der Bestimmungen des § 165 jeweils die Leistungen“
* **§ 164 Abs 5 Z 1:** „einer anderen Unfallversicherung aus demselben Versicherungsfall,“
* **§ 164 Abs 5 Z 2:** „des Dienstgebers, die ausschließlich aus dem Grunde des Unfalles (der Berufskrankheit) gebühren, anzurechnen.“
* **§ 165 Abs 1:** „Maßnahmen nach § 9 Abs. 1 bis 3 des Pensionsgesetzes 1965, die wegen einer auf einen Dienstunfall oder eine Berufskrankheit zurückzuführenden Erwerbsunfähigkeit getroffen wurden, werden mit Ablauf des dritten Kalendermonates nach rechtskräftiger Feststellung des Anspruches auf eine Versehrtenrente nach diesem Bundesgesetz wirkungslos.“
* **§ 165 Abs 2:** „Die für die Zeit vom Anfall der Versehrtenrente bis zum Erlöschen der Maßnahmen nach § 9 Abs. 1 bis 3 des Pensionsgesetzes 1965 oder gleichartiger Regelungen durch diese Maßnahmen eingetretene Erhöhung des Ruhegenusses (Sonderzahlung) ist auf die für diese Zeit gebührende Versehrtenrente (Rentensonderzahlung) anzurechnen.“
* **§ 165 Abs 3:** „Maßnahmen nach § 20 Abs. 2 bis 4 des Pensionsgesetzes 1965, die in Fällen, in denen der Tod des Beamten auf einen Dienstunfall oder eine Berufskrankheit zurückzuführen ist, getroffen wurden, werden mit Ablauf des dritten Kalendermonates nach rechtskräftiger Feststellung des Anspruches auf eine Hinterbliebenenrente nach diesem Bundesgesetz wirkungslos.“
* **§ 165 Abs 4:** „Die für die Zeit vom Anfall der Hinterbliebenenrente bis zum Erlöschen der Maßnahmen nach § 20 Abs. 2 bis 4 des Pensionsgesetzes 1965 oder gleichartiger Regelungen durch diese Maßnahmen eingetretene Erhöhung des Versorgungsgenusses (Sonderzahlung) ist auf die für diese Zeit gebührende Hinterbliebenenrente (Rentensonderzahlung) anzurechnen.“
* **§ 167:** „Bescheide über Anträge auf Feststellung von Leistungen nach § 164 Abs. 1 oder 2 sind binnen einem Jahr nach der Einbringung des Antrages zu erlassen.“
* **§ 169:** „Vereinbarungen, wonach die Anwendung der Bestimmungen dieses Bundesgesetzes zum Nachteil der Versicherten (ihrer Angehörigen) im voraus ausgeschlossen oder beschränkt wird, sind ohne rechtliche Wirkung.“
* **§ 172 Abs 2 Satz 1:** „Die Bestimmungen dieses Bundesgesetzes, soweit sie die Unfallversicherung betreffen, werden für die in § 1 Abs. 1 Z. 1 und 2 genannten Dienstnehmer eines Bundeslandes, eines Gemeindeverbandes oder einer Gemeinde beziehungsweise von diesen Körperschaften verwalteten öffentlichen Fonds, Stiftungen, Anstalten und Betrieben sowie für die Mitglieder der Landtage und der Landesregierungen nur wirksam, wenn für sie am 30. Juni 1969 keine landesgesetzliche Regelung über Unfallfürsorge besteht, die rückwirkend auf den 1. Juli 1967 Anspruch auf Leistungen bei einem Dienstunfall oder einer Berufskrankheit gewährleistet.“
* **§ 172 Abs 2 Satz 2:** „In diesem Fall gelten die Bestimmungen dieses Bundesgesetzes über Unfallversicherung für sie rückwirkend ab 1. Juli 1967. Die Leistungen nach § 164 Abs. 1 und 2 fallen mit diesem Tag jedoch nur an, wenn der Antrag bis 30. Juni 1970 gestellt wird, sonst mit dem der Antragstellung folgenden Monatsersten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Übergangs- und Schlussbestimmungen.

## Spannungen

**Reine Wortlautfragen**
* § 172 Abs 2 Satz 1 nennt „Dienstnehmer eines Bundeslandes“ und die von diesen Körperschaften verwalteten Fonds und Betriebe; welche Beschäftigten darunter fallen, entscheidet der Aufrufer mit dem Merkmal des Landeskreises (Parameter der Funktion).
* § 166 und § 172 knüpfen die Anfallsfrist an den Antragstag, das Ende der Antragsfrist 30. Juni 1968 ist ein Sonntag; das Modell lässt den folgenden Montag offen (Verschiebung nach § 33 Abs 2 AVG als Lesart).

## Befunde

* **Für Landes- und Gemeindebedienstete kann der Unfallversicherungsteil ausfallen** (`bkuvg_uv_laender_172`): wenn es am 30. Juni 1969 eine rückwirkende Landesregelung gab.

## Annahmen

* Der Stichtag 30. Juni 1967 der Vorversicherung und die besonderen Voraussetzungen der §§ 112 bis 116 sind Eingaben.

## Nicht modelliert

* @nicht-modelliert p160/abs2: Kammer- und Börsebedienstete gelten ab 1. Juli 1967 als nach § 4 einbezogen; die Folge ist die Versicherung nach § 4, die an der Gruppe und nicht an diesem Absatz hängt
* @nicht-modelliert p161: Aufkündigung privater Kranken- und Unfallversicherungsverträge bis 30. Juni 1968; verbraucht
* @nicht-modelliert p162: Fortbestehen der Anstalt unter neuem Namen 1967; durch § 168a überholt
* @nicht-modelliert p163: Provisorische Personalausschüsse an Stelle der Personalvertretung, solange diese nicht errichtet ist; Organisationsrecht des Übergangs
* @nicht-modelliert p168: Amtsführung der Verwaltungskörper bis 31. Dezember 1968; verbraucht
* @nicht-modelliert p170: Aufhebung alter Vorschriften mit 1. Juli 1967; die aufgehobenen Gesetze sind nicht Gegenstand
* @nicht-modelliert p170a: Verweise auf andere Bundesgesetze gelten in der jeweiligen Fassung, wenn nichts anderes bestimmt ist; welche Fassung ausdrücklich bestimmt ist, hängt am verweisenden Paragrafen und wird dort entschieden
* @nicht-modelliert p171: Vollziehungsklauseln und Zuständigkeit der Ministerien; keine Rechtsfolge für Versicherte
* @nicht-modelliert p171a: Vollziehungsklauseln und Zuständigkeit der Ministerien; keine Rechtsfolge für Versicherte
* @nicht-modelliert p172/abs1: Inkrafttreten des Gesetzes am 1. Juli 1967
* @nicht-modelliert p172/abs3: Inkrafttreten der Organisationsbestimmungen 1967 und Frist der Landesausführungsgesetze zu §§ 68 und 96 Abs 4; verbraucht
* @nicht-modelliert p172/abs4: Inkrafttreten der Organisationsbestimmungen 1967 und Frist der Landesausführungsgesetze zu §§ 68 und 96 Abs 4; verbraucht

Mutationsprüfung (1. Jänner 2027): Drei Überlebende sind gleichwertig: beide Ansprüche des § 164 haben dieselben Bedingungen, der Tag 0 statt 1 ändert das Ende der Maßnahme nicht, und die zwei Merkmale der Landesfürsorge wirken symmetrisch. `bkuvg_bemessung_164_ohne_kuerzung` hat keinen brechenden Mutanten: er zeigt, dass die Kürzung unerheblich ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 160 bis 172 B-KUVG (Altfälle 1967, Vereinbarungen, Unfallfürsorge der Länder) | `bkuvg_uv_laender_172`, `bkuvg_altfall_164`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.UebergangAlt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.NachtraeglicheAnerkennung

/-! ## Weiterbestehende Pflichtversicherung (§ 160 Abs 1) -/

/-- § 160 Abs 1 Satz 1: Bleibt eine Person versichert, die am 30. Juni 1967 in der Krankenversicherung der Bundesangestellten pflichtversichert war und nach dem Ersten Teil nicht mehr versichert wäre?
    Sie bleibt es, solange die bisherigen Voraussetzungen erfüllt sind. Ohne diese zwei Vorbedingungen sagt § 160 nichts (`offen`).
    @key 10008215/p160/abs1/satz1 -/
def versichertNach160 (pflichtversichertAm30Juni1967 nachNeuemRechtNichtVersichert : Bool) (alteVoraussetzungenErfuellt : Wertung) : Wertung :=
  if pflichtversichertAm30Juni1967 && nachNeuemRechtNichtVersichert then alteVoraussetzungenErfuellt else offen

/-- § 160 Abs 1 Satz 2: Sind die Hinterbliebenen einer solchen Person versichert? Nur mit einer Pensionsleistung der in § 1 Abs 1 Z 8 oder 13 bezeichneten Art und solange sie im Inland wohnen; bei
    einer nicht von Satz 1 erfassten Person sagt der Satz nichts (`offen`).
    @key 10008215/p160/abs1/satz2 -/
def hinterbliebeneNach160 (verstorbeneNachSatz1 pensionsleistungZ8oder13 wohnsitzInland : Bool) : Wertung :=
  if verstorbeneNachSatz1 && pensionsleistungZ8oder13 then ofBool wohnsitzInland else offen

theorem bkuvg_fortdauer_160 :
    versichertNach160 true true ja = ja ∧ versichertNach160 true true nein = nein ∧ versichertNach160 true true offen = offen ∧
    versichertNach160 false true ja = offen ∧ versichertNach160 true false ja = offen ∧
    hinterbliebeneNach160 true true true = ja ∧ hinterbliebeneNach160 true true false = nein ∧
    hinterbliebeneNach160 true false true = offen ∧ hinterbliebeneNach160 false true true = offen := by
  decide

/-! ## Unfälle und Todesfälle vor dem 1. Juli 1967 (§§ 164 bis 167, 172) -/

/-- § 164 Abs 1 und 2: Gemeinsame Bedingungen. Das Ereignis (beim Hinterbliebenenanspruch der Tod) liegt vor dem 1. Juli 1967, die Tätigkeit hätte bei früherem Beginn die Unfallversicherung begründet,
    die Folge wäre nach dem Zweiten Teil Folge eines Dienstunfalls oder einer Berufskrankheit und die besonderen Voraussetzungen treffen zu. Liegt das Ereignis nicht vor dem Stichtag, ist § 164 nicht
    der Weg (`offen`); fehlt eine Bedingung, besteht kein Anspruch nach § 164. -/
def anspruch164 (ereignisTag : Datum) (taetigkeitHaetteUvBegruendet : Bool) (folgeDienstunfallOderBk besondereVoraussetzungen : Wertung) : Wertung :=
  if ereignisTag.toTag < (⟨1967, 7, 1⟩ : Datum).toTag then
    und (ofBool taetigkeitHaetteUvBegruendet) (und folgeDienstunfallOderBk besondereVoraussetzungen)
  else offen

/-- § 164 Abs 1: Anspruch der Versehrten (Minderung der Erwerbsfähigkeit aus einem Ereignis vor dem 1. Juli 1967).
    @key 10008215/p164/abs1 -/
def versehrtenAnspruch164 (ereignisTag : Datum) (taetigkeitHaetteUvBegruendet : Bool) (folge besondere : Wertung) : Wertung :=
  anspruch164 ereignisTag taetigkeitHaetteUvBegruendet folge besondere

/-- § 164 Abs 2: Anspruch der Hinterbliebenen auf Hinterbliebenenrente (Tod vor dem 1. Juli 1967, §§ 112 bis 116).
    @key 10008215/p164/abs2/satz1
    @key 10008215/p164/abs2/z1
    @key 10008215/p164/abs2/z2 -/
def hinterbliebenenAnspruch164 (todTag : Datum) (taetigkeitHaetteUvBegruendet : Bool) (folge besondere : Wertung) : Wertung :=
  anspruch164 todTag taetigkeitHaetteUvBegruendet folge besondere

theorem bkuvg_altfall_164 :
    versehrtenAnspruch164 ⟨1967, 6, 30⟩ true ja ja = ja ∧ versehrtenAnspruch164 ⟨1967, 7, 1⟩ true ja ja = offen ∧
    versehrtenAnspruch164 ⟨1967, 6, 30⟩ false ja ja = nein ∧ versehrtenAnspruch164 ⟨1967, 6, 30⟩ true nein ja = nein ∧
    versehrtenAnspruch164 ⟨1967, 6, 30⟩ true ja offen = offen ∧ hinterbliebenenAnspruch164 ⟨1960, 1, 5⟩ true ja ja = ja ∧
    hinterbliebenenAnspruch164 ⟨1960, 1, 5⟩ true ja nein = nein := by
  decide +kernel

/-- § 164 Abs 3 und 4: Bemessungsgrundlage in Cent: das Gehalt (der sonstige monatliche Bezug) samt Zulagen und Teuerungszulagen zum 1. Juli 1967; dienstrechtliche Kürzungen im Einzelfall
    (`kuerzung`) bleiben außer Betracht. Für die Versehrtenrente die Bezüge des Anspruchsberechtigten, für die Hinterbliebenenrente jene des Verstorbenen.
    @key 10008215/p164/abs3/satz1
    @key 10008215/p164/abs3/satz2
    @key 10008215/p164/abs4 -/
def bemessungsgrundlage164 (gehalt zulagen teuerungszulagen _kuerzung : Nat) : Nat := gehalt + zulagen + teuerungszulagen

theorem bkuvg_bemessung_164_ohne_kuerzung (g z t k : Nat) : bemessungsgrundlage164 g z t k = bemessungsgrundlage164 g z t 0 := rfl

/-- § 164 Abs 5: Auf die Leistung (Cent) werden die Leistungen einer anderen Unfallversicherung aus demselben Versicherungsfall und die ausschließlich wegen des Unfalls gebührenden Leistungen des
    Dienstgebers angerechnet; unter 0 sinkt sie nicht.
    @key 10008215/p164/abs5/satz1
    @key 10008215/p164/abs5/z1
    @key 10008215/p164/abs5/z2 -/
def leistung164NachAnrechnung (leistung andereUnfallversicherung dienstgeberWegenUnfall : Nat) : Nat :=
  leistung - (andereUnfallversicherung + dienstgeberWegenUnfall)

theorem bkuvg_anrechnung_164 :
    leistung164NachAnrechnung 100000 30000 20000 = 50000 ∧ leistung164NachAnrechnung 100000 80000 30000 = 0 ∧
    bemessungsgrundlage164 300000 20000 5000 100 = 325000 := by decide

/-- § 165 Abs 1 und 3: Maßnahmen nach § 9 bzw. § 20 Pensionsgesetz 1965 werden mit Ablauf des dritten Kalendermonats nach rechtskräftiger Feststellung der Rente wirkungslos. Ergebnis: letzter Tag
    ihrer Wirkung.
    @key 10008215/p165/abs1
    @key 10008215/p165/abs3 -/
def letzterTagDerMassnahme165 (rechtskraft : Datum) : Datum :=
  (Datum.plusMonate ⟨rechtskraft.jahr, rechtskraft.monat, 1⟩ 4).vortag

/-- § 165 Abs 2 und 4: Die durch die Maßnahmen eingetretene Erhöhung (Cent) wird auf die für dieselbe Zeit gebührende Rente angerechnet.
    @key 10008215/p165/abs2
    @key 10008215/p165/abs4 -/
def renteNachAnrechnung165 (rente erhoehung : Nat) : Nat := rente - erhoehung

theorem bkuvg_massnahme_165 :
    letzterTagDerMassnahme165 ⟨1968, 3, 15⟩ = ⟨1968, 6, 30⟩ ∧ letzterTagDerMassnahme165 ⟨1968, 3, 1⟩ = ⟨1968, 6, 30⟩ ∧
    letzterTagDerMassnahme165 ⟨1968, 11, 30⟩ = ⟨1969, 2, 28⟩ ∧ renteNachAnrechnung165 50000 20000 = 30000 ∧
    renteNachAnrechnung165 10000 20000 = 0 := by decide +kernel

/-- § 167: Über den Antrag auf Feststellung der Leistungen nach § 164 ist binnen einem Jahr nach der Einbringung bescheidmäßig zu entscheiden; Ergebnis: rechnerisch letzter Tag.
    @key 10008215/p167/t1 -/
def bescheidBis167 (einbringung : Datum) : Datum := Datum.plusJahre einbringung 1

theorem bkuvg_bescheid_167 : bescheidBis167 ⟨1967, 9, 4⟩ = ⟨1968, 9, 4⟩ ∧ bescheidBis167 ⟨1968, 2, 29⟩ = ⟨1969, 2, 28⟩ := by decide +kernel

/-! ## Vereinbarungen zum Nachteil der Versicherten (§ 169) -/

/-- § 169: Eine Vereinbarung, die die Anwendung des B-KUVG im Voraus zum Nachteil der Versicherten oder ihrer Angehörigen ausschließt oder beschränkt, ist ohne rechtliche Wirkung. Fehlt eine
    Voraussetzung, sagt § 169 nichts (`offen`).
    @key 10008215/p169/t1 -/
def unwirksamNach169 (imVoraus betrifftVersicherteOderAngehoerige : Bool) (zumNachteil : Wertung) : Wertung :=
  if imVoraus && betrifftVersicherteOderAngehoerige && zumNachteil == ja then ja else offen

theorem bkuvg_vereinbarung_169 :
    unwirksamNach169 true true ja = ja ∧ unwirksamNach169 false true ja = offen ∧ unwirksamNach169 true false ja = offen ∧
    unwirksamNach169 true true nein = offen ∧ unwirksamNach169 true true offen = offen := by decide

/-! ## Unfallversicherung der Landes- und Gemeindebediensteten (§ 172 Abs 2) -/

/-- § 172 Abs 2 Satz 1: Wirkt der Unfallversicherungsteil des B-KUVG für die Person? Für Dienstnehmer eines Landes, eines Gemeindeverbandes oder einer Gemeinde (und der von ihnen verwalteten
    Fonds, Stiftungen, Anstalten und Betriebe) nach § 1 Abs 1 Z 1 und 2 sowie für Mitglieder der Landtage und Landesregierungen (`landesKreis`) nur, wenn am 30. Juni 1969 keine landesgesetzliche
    Unfallfürsorge bestand, die rückwirkend ab 1. Juli 1967 Anspruch gewährleistet. Für andere beschränkt Abs 2 nichts; ob sie sonst unfallversichert sind, ist eine andere Frage
    (Ausnahmen: § 3, darunter Z 2 bei mindestens gleichwertigen Leistungen, etwa nach einer landesgesetzlichen Unfallfürsorge). Besteht keine
    solche Regelung, gilt die Unfallversicherung rückwirkend ab 1. Juli 1967 (Satz 2).
    @key 10008215/p172/abs2/satz1 -/
def uvTeilWirksam172 (landesKreis landesUnfallfuersorgeAm30Juni1969 : Bool) : Bool := !(landesKreis && landesUnfallfuersorgeAm30Juni1969)

/-- § 172 Abs 2 Satz 2 mit §§ 164, 166: Ab wann fallen die Leistungen nach § 164 an? Nur wenn § 172 Abs 2 die Unfallversicherung nicht ausschließt; dann auf Antrag mit den Fristen des
    § 166 (30. Juni 1968) oder, für den Landeskreis, des § 172 (30. Juni 1970), siehe `BKUVG.NachtraeglicheAnerkennung.beginn`.
    @key 10008215/p172/abs2/satz2 -/
def leistungsbeginn172 (landesKreis fuersorge : Bool) (ereignisTag antrag : Datum) (anspruch : Wertung) : Beginn :=
  if uvTeilWirksam172 landesKreis fuersorge then beginn (if landesKreis then .altfallLand else .altfall) ereignisTag anspruch antrag
  else .nichtNachDieserRegel

theorem bkuvg_uv_laender_172 :
    uvTeilWirksam172 true true = false ∧ uvTeilWirksam172 true false = true ∧ uvTeilWirksam172 false true = true ∧
    leistungsbeginn172 true false ⟨1966, 5, 1⟩ ⟨1970, 6, 30⟩ ja = .fruehestens ⟨1967, 7, 1⟩ ∧
    leistungsbeginn172 true true ⟨1966, 5, 1⟩ ⟨1970, 6, 30⟩ ja = .nichtNachDieserRegel ∧
    leistungsbeginn172 false true ⟨1966, 5, 1⟩ ⟨1970, 6, 30⟩ ja = .fruehestens ⟨1970, 7, 1⟩ := by decide +kernel

end AustrianLawLean.BKUVG.UebergangAlt
