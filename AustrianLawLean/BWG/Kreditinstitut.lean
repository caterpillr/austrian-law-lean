import AustrianLawLean.BWG.Bankgeschaefte
import AustrianLawLean.Grundlagen.Wertung

/-!
# Was ist ein Bankgeschäft, ein Kreditinstitut, ein Finanzinstitut? (§§ 1, 1a BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 1 (`NOR40263584`), § 1a (`NOR40249815`).

`Bankgeschaefte` rechnet den Katalog des § 1 Abs 1 und die Konzession je Geschäft. Dieses Modul rechnet, **welche Tätigkeit
überhaupt unter eine Ziffer fällt** (jede Ziffer mit ihren eigenen Ausnahmen), wer Kreditinstitut oder Finanzinstitut ist,
was eine Bank ohne eigene Konzession darf, und die Sonderregeln der Abs 5 und 6 sowie § 1a.

Zitate:
* **§ 1 Abs 1 Z 7 (Schluss):** „sofern der Handel nicht für das Privatvermögen erfolgt“.
* **§ 1 Abs 1 Z 18 lit b:** „Z 3 ausgenommen die im Rahmen der Gewerbe der Immobilienmakler und der Vermittlung von
  Personalkrediten, Hypothekarkrediten und Vermögensberatung vorgenommene Vermittlung von Hypothekar- und Personalkrediten“.
* **§ 1 Abs 1 (Satz nach Z 22):** „Unternehmen, deren Geschäftsgegenstand zur Gänze von § 3 Abs. 2 WAG 2018 abgedeckt ist und
  die keiner Konzession gemäß § 4 Abs. 1 bedürfen, sind keine Kreditinstitute.“
* **§ 1 Abs 2:** „Ein Finanzinstitut ist, wer kein Kreditinstitut im Sinne des Abs. 1 ist und berechtigt ist, eine oder mehrere
  der folgenden Tätigkeiten gewerbsmäßig durchzuführen, sofern er diese als Haupttätigkeit betreibt:“.
* **§ 1 Abs 5:** „Bei der Entscheidung von Rechtsstreitigkeiten aus Bankgeschäften ist der Einwand, daß dem Anspruch ein als
  Spiel oder Wette zu beurteilendes Differenzgeschäft zugrunde liegt, unzulässig, sofern zumindest eine Vertragspartei zur
  gewerblichen Durchführung solcher Bankgeschäfte berechtigt ist.“
* **§ 1 Abs 6:** „§ 1346 Abs. 2 ABGB ist auf Haftungen, die Kreditinstitute im Rahmen ihres Geschäftsbetriebs übernehmen, nicht
  anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 1 gilt in dieser Fassung bis 31. Dezember 2027; ab 1. Jänner 2028 entfällt Z 21
(`Bankgeschaefte.Fassung`). § 1a gilt seit 1. Februar 2023.

## Rechtsprechung

OGH RS0121134 (6Ob110/06d) zur Gewerblichkeit: »Für die Frage, ob ein Bankgeschäft gewerbsmäßig betrieben wird, ist auf den Gewerbebegriff des Umsatzsteuerrechts abzustellen.« Gewerbsmäßig ist danach eine Tätigkeit, die nachhaltig auf Einnahmen gerichtet ist; gelegentliche gleichartige Geschäfte ohne inneren Zusammenhang sind nicht nachhaltig, eine einmalige Tätigkeit aber dann, wenn sie auf Wiederholung ausgelegt ist (`gewerblich`). Die Entscheidung ist zum BWG ergangen.

VwGH 2013/17/0242 (ECLI:AT:VWGH:2013:2013170242.X10) zur Gewerblichkeit: »reicht eine bloß mittelbare Einnahmenerzielung zur
Erfüllung des Gewerblichkeitsbegriffes nach § 1 Abs. 1 BWG aus« (`einnahmenerzielung` meint auch sie). Freundschaftliche
Verbundenheit mit den Organen schließt die Gewerblichkeit von Darlehensaufnahmen nicht aus (ECLI:AT:VWGH:2013:2013170242.X09).
Einmalige oder gelegentliche Kredite innerhalb einer Unternehmensgruppe ohne Geschäfte mit Dritten sind dagegen regelmäßig nicht
gewerblich (VwGH 2008/17/0226, ECLI:AT:VWGH:2012:2008170226.X02); der Abschluss nur eines Geschäftes schließt die
Gewerblichkeit nicht aus. Beim Handel für das Privatvermögen (Z 7) kommt es bei Gesellschaften, deren Rechtsform ein
Privatvermögen nicht zulässt, auf die Abgrenzung zum Erwerb von Beteiligungen an (VwGH 2007/17/0208,
ECLI:AT:VWGH:2010:2007170208.X05); `privatvermoegen` ist Eingabe.

VwGH Ro 2017/02/0025 (ECLI:AT:VWGH:2018:RO2017020025.J05) zum Finanzinstitut: Die „Haupttätigkeit“ kann auch auf die einzelne
Tätigkeit bezogen geprüft werden (wesentliches Merkmal oder bloße Vorbereitung und Nebenleistung), nicht nur mengenmäßig auf das
Unternehmen. Deshalb ist die Haupttätigkeit hier eine Wertung.

VwGH 2014/02/0014 (ECLI:AT:VWGH:2014:2014020014.X01) zum Einlagengeschäft erster Fall: Fremde Gelder sind nur dann „zur
Verwaltung“ entgegengenommen, wenn sie im Interesse des Geldgebers einzusetzen sind und ein Entscheidungsspielraum besteht;
Ro 2022/13/0032 (ECLI:AT:VWGH:2024:RO2022130032.J05) bestätigt das. VwGH Ro 2017/02/0020
(ECLI:AT:VWGH:2018:RO2017020020.J03): Einlagen sind rückzahlbare Gelder des Publikums, die der Anlage dienen und nicht bloß
gelegentlich entgegengenommen werden. `einlagenUmstaende` bildet nur diese Merkmale ab.

Die Verwaltung (erster Fall) setzt keine „Einlage“ und keinen unbedingten Rückzahlungsanspruch voraus; auch Genussscheine, deren Erlös
getrennt verwaltet wird, können darunterfallen (VwGH 2006/17/0006, ECLI:AT:VWGH:2010:2006170006.X01 bis X03, .X08; 2008/17/0034,
ECLI:AT:VWGH:2008:2008170034.X04). Deshalb fragt `zurVerwaltung` nicht nach der Rückzahlbarkeit. Wie die Parteien den Vertrag nennen oder
zivilrechtlich einordnen, entscheidet nicht (2008/17/0034, .X02, .X03). Entgegennehmen heißt, die tatsächliche Verfügungsmacht über
das Geld zu bekommen, auch über ein Anderkonto (2005/17/0195, ECLI:AT:VWGH:2006:2005170195.X05). Das Garantiegeschäft (Z 8) liegt in
der Übernahme der Garantie, nicht in ihrem Weiterbestehen, und auch dann vor, wenn der Auftraggeber sie mit Guthaben besichert
(2000/17/0134, ECLI:AT:VWGH:2001:2000170134.X01, .X05).

Abgefragt: Justiz „BWG §1“ (15 Treffer, erste 10 gelesen: die übrigen betreffen Wertpapier- und Girorecht und tragen hier
nichts), VwGH „BWG §1“ (118 Treffer, die 100 neuesten; die älteren über Abs 1 Z 1, 3, 5, 8, 19 und Abs 2 gelesen), VfGH „BWG §1“ (0 Treffer). VwGH-Treffer zu anderen Fassungen
(alte Z 19, Vorsorgekassen und Wettbewerbsrecht, Genussrechte, Umsatzsteuer) sind nicht übernommen. VwGH Ra 2021/02/0068 zu § 3
siehe `Ausnahmen`.

## Befunde

* Ein und derselbe Handel ist Bankgeschäft oder nicht, je nachdem, ob er für das Privatvermögen erfolgt (`bwg_handel_privat_kein_bankgeschaeft`).
* Das Schriftformgebot des § 1346 Abs 2 ABGB entfällt nur für Haftungen, die ein Kreditinstitut übernimmt; für die Bürgschaft,
  die jemand gegenüber der Bank übernimmt, sagt § 1 Abs 6 nichts (`bwg_schriftform_nur_haftungen_der_bank`).

**Annahmen:** „Gewerbsmäßig“ in § 1 Abs 2 und „gewerblich“ in Abs 1 werden gleich behandelt. Ob eine Tätigkeit überhaupt nach
dem Wortlaut der Ziffer vorliegt, sagt der Aufrufer durch die Wahl des Vorgangs.

## Nicht modelliert

* @nicht-modelliert p1/abs1/z18/litd/satz2: Anmerkungen über aufgehobene Ziffern.
* @nicht-modelliert p1/abs4: Verordnungsermächtigung zur Änderung der Liste der Tätigkeiten.
* @nicht-modelliert p1a/abs1: Bloße Verweise auf die Begriffe der Verordnung (EU) Nr. 575/2013 (CRR-Kreditinstitut usw.); diese Verordnung ist nicht gelesen, die Eigenschaft ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a BWG: Bankgeschäft mit Ausnahmen je Ziffer, Kredit- und Finanzinstitut, Nebentätigkeiten, Spieleinwand, Bürgschaft | `bwg_handel_privat_kein_bankgeschaeft`, `bwg_gewerblich_nachhaltig`, `bwg_wag_unternehmen_kein_kreditinstitut`

namespace AustrianLawLean.BWG.Kreditinstitut

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Bankgeschaefte

/-! ## Gewerblichkeit -/

/-- Merkmale der Gewerbsmäßigkeit nach RS0121134. -/
structure Wiederholung where
  /-- Auf die Erzielung von Einnahmen gerichtet. -/
  einnahmenerzielung : Bool
  /-- Mehrmals gleichartig aufeinanderfolgend tätig. -/
  mehrmals : Bool
  /-- Die mehrmaligen Tätigkeiten stehen in einem inneren Zusammenhang. -/
  innererZusammenhang : Bool
  /-- Eine (einmalige) Tätigkeit ist auf Wiederholung ausgelegt. -/
  aufWiederholungAngelegt : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Satz 2 mit OGH RS0121134: gewerblich ist die nachhaltig auf Einnahmen gerichtete Tätigkeit.
    * @key p1/abs1/satz2 -/
def gewerblich (w : Wiederholung) : Bool :=
  w.einnahmenerzielung && ((w.mehrmals && w.innererZusammenhang) || w.aufWiederholungAngelegt)

/-- **Nachhaltigkeit:** Gelegentliche gleichartige Geschäfte ohne inneren Zusammenhang sind nicht gewerblich, eine auf
    Wiederholung angelegte einmalige Tätigkeit schon; ohne Einnahmenabsicht nie. -/
theorem bwg_gewerblich_nachhaltig :
    gewerblich ⟨true, true, false, false⟩ = false ∧ gewerblich ⟨true, false, false, true⟩ = true ∧
    gewerblich ⟨true, true, true, false⟩ = true ∧ gewerblich ⟨false, true, true, true⟩ = false := by
  decide

/-! ## Die Ziffern mit ihren Ausnahmen -/

/-- Wessen Kredit vermittelt wird und in welchem Rahmen (§ 1 Abs 1 Z 18 lit b). -/
inductive Vermittlungsrahmen where
  /-- Im Gewerbe der Immobilienmakler oder der Vermittlung von Personalkrediten, Hypothekarkrediten und Vermögensberatung. -/
  | maklerOderBeratergewerbe
  /-- In keinem dieser Gewerbe. -/
  | sonst
  deriving DecidableEq, Repr

/-- Ein Vorgang mit den Merkmalen, an denen die Ausnahmen der jeweiligen Ziffer des § 1 Abs 1 hängen. -/
inductive Vorgang where
  /-- Z 1: fremde Gelder entgegennehmen. -/
  | einlagen
  /-- Z 2: bargeldloser Zahlungs- und Abrechnungsverkehr für andere. -/
  | giro
  /-- Z 3: Geldkreditverträge abschließen, Gelddarlehen gewähren. -/
  | kredit
  /-- Z 4: Schecks und Wechsel kaufen. -/
  | diskont
  /-- Z 5: Wertpapiere für andere verwahren und verwalten. -/
  | depot
  /-- Z 6: Zahlungsmittel ausgeben und verwalten. -/
  | zahlungsmittel
  /-- Z 7: Handel mit den in lit a bis f genannten Instrumenten; `privatvermoegen`: für das Privatvermögen. -/
  | handel (privatvermoegen : Bool)
  /-- Z 7a: Handel mit Finanzinstrumenten nach § 1 Z 7 lit e bis g, j und k WAG 2018. -/
  | handelFinanzinstrumente (privatvermoegen : Bool) (personNachWag2Z6_12_13 : Bool)
  /-- Z 8: Bürgschaften, Garantien, sonstige Haftungen für andere. -/
  | haftung (lautetAufGeld : Bool)
  /-- Z 9: gedeckte Schuldverschreibungen ausgeben. -/
  | pfandbriefausgabe
  /-- Z 10: andere festverzinsliche Wertpapiere ausgeben, Erlös für andere Bankgeschäfte. -/
  | andereEmission
  /-- Z 11: Teilnahme an der Emission Dritter; `instrumentZ7bBisF`: eines der in Z 7 lit b bis f genannten Instrumente. -/
  | loroemission (instrumentZ7bBisF : Bool)
  /-- Z 12: Bauspareinlagen und Bauspardarlehen. -/
  | bausparen
  /-- Z 13: Verwaltung von Investmentfonds. -/
  | investmentfonds
  /-- Z 13a: Verwaltung von Immobilienfonds. -/
  | immobilienfonds
  /-- Z 15: Erwerb von Anteilsrechten und Weiterveräußerung. -/
  | anteilsfinanzierung
  /-- Z 16: Forderungsankauf mit Risikoübernahme und Einzug; `kreditversicherung`: die Risikoübernahme ist eine Kreditversicherung. -/
  | factoring (kreditversicherung : Bool)
  /-- Z 17: Geldmaklergeschäfte im Interbankenmarkt. -/
  | geldmaklerei
  /-- Z 18 lit a: Vermittlung von Einlagen; `durchVersicherer`: durch ein Unternehmen der Vertragsversicherung. -/
  | vermittlungEinlagen (durchVersicherer : Bool)
  /-- Z 18 lit b: Vermittlung von Krediten; `hypothekarOderPersonal`: Hypothekar- oder Personalkredit. -/
  | vermittlungKredit (rahmen : Vermittlungsrahmen) (hypothekarOderPersonal : Bool)
  /-- Z 18 lit c: Vermittlung in Devisen und Valuten; `devisengeschaeft`: betrifft das Devisengeschäft. -/
  | vermittlungDevisen (devisengeschaeft : Bool)
  /-- Z 18 lit d: Vermittlung von Haftungen nach Z 8; `lautetAufGeld`: die vermittelte Verpflichtung lautet auf Geld. -/
  | vermittlungHaftung (lautetAufGeld : Bool)
  /-- Z 21: Vorsorgekassengeschäft. -/
  | vorsorgekasse
  /-- Z 22: Ankauf ausländischer Zahlungsmittel und Verkauf ausländischer Geldsorten und Reiseschecks; `amSchalter`. -/
  | wechsel (amSchalter : Bool)
  deriving DecidableEq, Repr

/-- Die Ziffer des Katalogs, unter die der Vorgang nach seinem Gegenstand gehört. -/
def ziffer : Vorgang → Bankgeschaeft
  | .einlagen => .einlagengeschaeft
  | .giro => .girogeschaeft
  | .kredit => .kreditgeschaeft
  | .diskont => .diskontgeschaeft
  | .depot => .depotgeschaeft
  | .zahlungsmittel => .zahlungsmittel
  | .handel _ => .handel
  | .handelFinanzinstrumente _ _ => .handelFinanzinstrumente
  | .haftung _ => .garantiegeschaeft
  | .pfandbriefausgabe => .wertpapieremission
  | .andereEmission => .sonstigeEmission
  | .loroemission _ => .loroemission
  | .bausparen => .bauspargeschaeft
  | .investmentfonds => .investmentgeschaeft
  | .immobilienfonds => .immobilienfondsgeschaeft
  | .anteilsfinanzierung => .kapitalfinanzierung
  | .factoring _ => .factoring
  | .geldmaklerei => .geldmakler
  | .vermittlungEinlagen _ => .vermittlung
  | .vermittlungKredit _ _ => .vermittlung
  | .vermittlungDevisen _ => .vermittlung
  | .vermittlungHaftung _ => .vermittlung
  | .vorsorgekasse => .vorsorgekassengeschaeft
  | .wechsel _ => .wechselstube

/-- Nimmt die Ziffer selbst den Vorgang aus (oder verlangt sie ein Merkmal, das fehlt)? Das Ergebnis gilt nur für diese Ziffer:
    Derselbe Vorgang kann unter eine andere fallen, etwa der Handel mit ausländischen Zahlungsmitteln, der nicht am Schalter
    stattfindet, unter Z 7 lit a.
    * @key p1/abs1/z7/s1
    * @key p1/abs1/z7a
    * @key p1/abs1/z8
    * @key p1/abs1/z11
    * @key p1/abs1/z18/litd/satz1
    * @key p1/abs1/z16
    * @key p1/abs1/z18/lita
    * @key p1/abs1/z18/litb
    * @key p1/abs1/z18/litc
    * @key p1/abs1/z22 -/
def ausgenommen : Vorgang → Bool
  | .einlagen => false
  | .giro => false
  | .kredit => false
  | .diskont => false
  | .depot => false
  | .zahlungsmittel => false
  | .handel privat => privat
  | .handelFinanzinstrumente privat wagPerson => privat || wagPerson
  | .haftung aufGeld => !aufGeld
  | .pfandbriefausgabe => false
  | .andereEmission => false
  | .loroemission instrument => !instrument
  | .bausparen => false
  | .investmentfonds => false
  | .immobilienfonds => false
  | .anteilsfinanzierung => false
  | .factoring versicherung => versicherung
  | .geldmaklerei => false
  | .vermittlungEinlagen versicherer => versicherer
  | .vermittlungKredit rahmen hp => hp && (rahmen == .maklerOderBeratergewerbe)
  | .vermittlungDevisen devisen => !devisen
  | .vermittlungHaftung aufGeld => !aufGeld
  | .vorsorgekasse => false
  | .wechsel amSchalter => !amSchalter

/-- § 1 Abs 1: Bankgeschäft ist ein Vorgang, wenn seine Ziffer in der Fassung im Katalog steht, er nicht ausgenommen ist und er
    gewerblich durchgeführt wird. * @key p1/abs1/satz2 -/
def istBankgeschaeft (f : Fassung) (w : Wiederholung) (v : Vorgang) : Bool :=
  imKatalog f (ziffer v) && !ausgenommen v && gewerblich w

/-- **Privatvermögen:** Der Handel für das Privatvermögen ist auch bei nachhaltiger Tätigkeit kein Bankgeschäft, der Handel
    für andere Rechnung oder ein Betriebsvermögen schon. -/
theorem bwg_handel_privat_kein_bankgeschaeft :
    istBankgeschaeft .stand2026 ⟨true, true, true, false⟩ (.handel true) = false ∧
    istBankgeschaeft .stand2026 ⟨true, true, true, false⟩ (.handel false) = true ∧
    istBankgeschaeft .stand2026 ⟨true, true, true, false⟩ (.handelFinanzinstrumente false true) = false ∧
    istBankgeschaeft .stand2026 ⟨true, true, true, false⟩ (.handelFinanzinstrumente false false) = true := by
  decide

/-- **Ausnahmen der Ziffern 8, 16, 18 und 22:** Haftungen, die nicht auf Geld lauten, Kreditversicherung, Vermittlung von
    Einlagen durch Versicherer, Hypothekarkredite durch Immobilienmakler und Wechselgeschäfte nicht am Schalter sind
    ausgenommen; andere Kredite vermitteln Makler sehr wohl als Bankgeschäft. -/
theorem bwg_ausnahmen_je_ziffer :
    ausgenommen (.haftung false) = true ∧ ausgenommen (.haftung true) = false ∧
    ausgenommen (.factoring true) = true ∧ ausgenommen (.factoring false) = false ∧
    ausgenommen (.vermittlungEinlagen true) = true ∧ ausgenommen (.vermittlungEinlagen false) = false ∧
    ausgenommen (.vermittlungKredit .maklerOderBeratergewerbe true) = true ∧
    ausgenommen (.vermittlungKredit .maklerOderBeratergewerbe false) = false ∧
    ausgenommen (.vermittlungKredit .sonst true) = false ∧
    ausgenommen (.vermittlungDevisen false) = true ∧ ausgenommen (.wechsel false) = true ∧
    ausgenommen (.wechsel true) = false ∧ ausgenommen (.loroemission false) = true ∧ ausgenommen (.loroemission true) = false ∧
    ausgenommen (.vermittlungHaftung false) = true ∧ ausgenommen (.vermittlungHaftung true) = false := by
  decide

/-! ## Einlagengeschäft: was der VwGH verlangt -/

/-- Woran VwGH 2014/02/0014 und Ro 2017/02/0020 das Einlagengeschäft erkennen. -/
inductive Geldannahme where
  /-- Zur Verwaltung: im Interesse des Geldgebers einzusetzen, mit Entscheidungsspielraum oder ohne ihn. -/
  | zurVerwaltung (entscheidungsspielraum : Bool)
  /-- Als Einlage: rückzahlbare Gelder des Publikums zur Anlage; `nichtBlossGelegentlich`. -/
  | alsEinlage (rueckzahlbar publikum anlage nichtBlossGelegentlich : Bool)
  deriving DecidableEq, Repr

/-- Liegt Einlagengeschäft im Sinne der VwGH-Merkmale vor? * @key p1/abs1/z1 -/
def einlagenUmstaende : Geldannahme → Bool
  | .zurVerwaltung spielraum => spielraum
  | .alsEinlage r p a g => r && p && a && g

/-- **Einlagen:** Ohne Entscheidungsspielraum keine Verwaltung; nicht rückzahlbare oder nur gelegentliche Annahmen sind keine
    Einlage. -/
theorem bwg_einlagen_merkmale :
    einlagenUmstaende (.zurVerwaltung false) = false ∧ einlagenUmstaende (.zurVerwaltung true) = true ∧
    einlagenUmstaende (.alsEinlage true true true true) = true ∧ einlagenUmstaende (.alsEinlage false true true true) = false ∧
    einlagenUmstaende (.alsEinlage true false true true) = false ∧ einlagenUmstaende (.alsEinlage true true true false) = false := by
  decide

/-! ## Kreditinstitut und Finanzinstitut -/

/-- Worauf die Berechtigung zum Betrieb von Bankgeschäften beruht (§ 1 Abs 1 Satz 1). -/
inductive Berechtigung where
  /-- Keine Berechtigung. -/
  | keine
  /-- Konzession nach § 4. -/
  | konzession
  /-- Bestandsberechtigung nach § 103 Z 5. -/
  | bestand103
  /-- Besondere bundesgesetzliche Regelung. -/
  | besonderesBundesgesetz
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Ist ein Unternehmen Kreditinstitut? Wer berechtigt ist, außer sein Geschäftsgegenstand ist zur Gänze von § 3 Abs 2
    WAG 2018 abgedeckt und es braucht keine Konzession nach § 4 Abs 1.
    * @key p1/abs1/satz1
    * @key p1/abs1/z22 -/
def istKreditinstitut (b : Berechtigung) (ganzVonWagAbgedeckt brauchtKonzessionNach4 : Bool) : Bool :=
  (b != .keine) && !(ganzVonWagAbgedeckt && !brauchtKonzessionNach4)

/-- **Keine Bank trotz Berechtigung:** Wer ganz unter § 3 Abs 2 WAG fällt und keine Konzession braucht, ist kein Kreditinstitut;
    braucht er doch eine, ist er eines. -/
theorem bwg_wag_unternehmen_kein_kreditinstitut :
    istKreditinstitut .konzession true false = false ∧ istKreditinstitut .konzession true true = true ∧
    istKreditinstitut .konzession false false = true ∧ istKreditinstitut .keine false true = false ∧
    istKreditinstitut .bestand103 false false = true ∧ istKreditinstitut .besonderesBundesgesetz false false = true := by
  decide

/-- Die Tätigkeiten des § 1 Abs 2 (Finanzinstitut). -/
inductive Finanztaetigkeit where
  /-- Z 1: Leasing. -/
  | leasing
  /-- Z 3: Unternehmensberatung zu Kapitalstruktur, Strategie, Zusammenschlüssen und Übernahmen. -/
  | unternehmensberatung
  /-- Z 5: Handelsauskünfte. -/
  | handelsauskuenfte
  /-- Z 6: Schließfachverwaltung. -/
  | schliessfach
  /-- Z 7: Zahlungsdienste nach § 1 Abs 2 ZaDiG 2018. -/
  | zahlungsdienste
  /-- Z 8: Ausgabe von E-Geld. -/
  | egeld
  deriving DecidableEq, Repr

/-- § 1 Abs 2: Finanzinstitut ist, wer kein Kreditinstitut ist, berechtigt ist, mindestens eine der Tätigkeiten gewerbsmäßig
    durchzuführen, und sie als Haupttätigkeit betreibt. Leere Liste: nein.
    * @key p1/abs2/satz1
    * @key p1/abs2/z1
    * @key p1/abs2/z3
    * @key p1/abs2/z5
    * @key p1/abs2/z6
    * @key p1/abs2/z7
    * @key p1/abs2/z8 -/
def istFinanzinstitut (kreditinstitut gewerbsmaessigBerechtigt : Bool) (taetigkeiten : List Finanztaetigkeit)
    (haupttaetigkeit : Wertung) : Wertung :=
  if kreditinstitut || !gewerbsmaessigBerechtigt || taetigkeiten.isEmpty then .nein else haupttaetigkeit

/-- **Finanzinstitut:** Nie ein Kreditinstitut; die Haupttätigkeit entscheidet und kann offen sein. -/
theorem bwg_finanzinstitut :
    istFinanzinstitut true true [.leasing] .ja = .nein ∧ istFinanzinstitut false true [.leasing] .ja = .ja ∧
    istFinanzinstitut false true [.leasing] .offen = .offen ∧ istFinanzinstitut false true [.leasing] .nein = .nein ∧
    istFinanzinstitut false false [.leasing] .ja = .nein ∧ istFinanzinstitut false true [] .ja = .nein := by
  decide

/-! ## Was eine Bank ohne eigene Konzession darf (§ 1 Abs 3) -/

/-- Tätigkeiten, für die § 1 Abs 3 etwas zur Berechtigung eines Kreditinstituts sagt. -/
inductive Zusatzgeschaeft where
  /-- Wechselstubengeschäft (Abs 1 Z 22). -/
  | wechselstube
  /-- Tätigkeit nach Abs 2 Z 1 bis 6 (Leasing bis Schließfachverwaltung). -/
  | finanztaetigkeit
  /-- Finanztransfergeschäft (§ 1 Abs 2 Z 6 ZaDiG 2018). -/
  | finanztransfer
  /-- Tätigkeiten nach § 7 Abs 2 Z 2 ZaDiG 2018. -/
  | zadigNebentaetigkeit
  /-- Sonstige Tätigkeit: unmittelbar mit der Banktätigkeit im Konzessionsumfang zusammenhängend oder Hilfstätigkeit dazu. -/
  | hilfstaetigkeit (zusammenhang : Wertung)
  /-- Handel mit Münzen, Medaillen und Goldbarren; `imDevisenrecht`: im Rahmen der devisenrechtlichen Bestimmungen. -/
  | edelmetallhandel (imDevisenrecht : Bool)
  /-- Vermietung von Safes unter Mitverschluss durch die Vermieter. -/
  | safes
  /-- Wertpapierdienstleistungen nach § 3 Abs 2 Z 1 bis 3 WAG 2018. -/
  | wertpapierdienstleistung
  /-- Datenbereitstellungsdienst; `begrenzteBedeutung`: nur begrenzte Bedeutung für den Binnenmarkt. -/
  | datenbereitstellung (begrenzteBedeutung : Bool)
  /-- Zahlungsdienste nach § 1 Abs 2 Z 1 bis 5, 7 und 8 ZaDiG 2018. -/
  | zahlungsdienste
  /-- Zahlungsdienst nach § 1 Abs 2 Z 5 ZaDiG 2018 (Kartenzahlungen). -/
  | kartenzahlung
  /-- Ausgabe von E-Geld. -/
  | egeld
  /-- Vermittlung eines Bankgeschäfts nach Abs 1 Z 18 lit a bis d; `fuer` ist das vermittelte Geschäft (Z 1, 3, 7 oder 8; bei
      Z 7 nur das Devisengeschäft, Z 18 lit c). -/
  | vermittlungBankgeschaeft (fuer : Bankgeschaeft)
  /-- Vermögenswertereferenzierte Token oder Kryptowerte-Dienstleistungen; `micaVoraussetzungen` erfüllt. -/
  | kryptowerte (micaVoraussetzungen : Bool)
  deriving DecidableEq, Repr

/-- Was § 1 Abs 3 je Tätigkeit für den Konzessionsumfang `u` ergibt. -/
def nachAbs3Gewoehnlich (u : List Bankgeschaeft) : Zusatzgeschaeft → Wertung
  | .wechselstube => .ja
  | .finanztaetigkeit => .ja
  | .finanztransfer => .ja
  | .zadigNebentaetigkeit => .ja
  | .hilfstaetigkeit z => z
  | .edelmetallhandel devisen => ofBool devisen
  | .safes => .ja
  | .wertpapierdienstleistung => .ja
  | .datenbereitstellung begrenzt => ofBool begrenzt
  | .zahlungsdienste => ofBool (zahlungsdienste u)
  | .kartenzahlung => ofBool (zahlungsdienstKarte u)
  | .egeld => ofBool (eGeldBerechtigt u)
  | .vermittlungBankgeschaeft t =>
    ofBool (u.contains t && (t == .einlagengeschaeft || t == .kreditgeschaeft || t == .handel || t == .garantiegeschaeft))
  | .kryptowerte v => ofBool v

/-- Darf ein Kreditinstitut mit dem Konzessionsumfang `u` die Tätigkeit ohne weitere Konzession durchführen? Für Institute,
    die zum Vorsorgekassengeschäft berechtigt sind, gilt § 1 Abs 3 nicht (§ 3 Abs 7 lit c), ebenso nicht für den Betrieb des
    Wechselstubengeschäfts (§ 3 Abs 1 Z 9, hier: wer nur diese Konzession hat), für Investmentfondsverwalter nur, soweit das
    InvFG 2011 es anordnet (§ 3 Abs 4): dann `offen`. Ein leerer Umfang ergibt auch `offen`: § 1 Abs 3 spricht nur über
    Kreditinstitute. -/
def erlaubtNachAbs3 (u : List Bankgeschaeft) (g : Zusatzgeschaeft) : Wertung :=
  if u.contains .vorsorgekassengeschaeft || u.contains .investmentgeschaeft || u.all (· == .wechselstube) then .offen else nachAbs3Gewoehnlich u g

/-- § 1 Abs 3 Satz 6: Ohne diese Konzessionen braucht ein Kreditinstitut für Zahlungsdienste und E-Geld eine eigene Konzession
    der FMA nach den Voraussetzungen des BWG; ebenso die Vermittlung eines fremden Bankgeschäfts (Abs 1 Z 18 mit § 4). Für andere
    Tätigkeiten sagt der Satz nichts: Sind sie nicht schon nach Abs 3 erlaubt, ist das Ergebnis `offen`.
    * @key p1/abs3/satz1
    * @key p1/abs3/satz2
    * @key p1/abs3/satz3
    * @key p1/abs3/satz4
    * @key p1/abs3/satz5
    * @key p1/abs3/satz6
    * @key p1/abs3/satz7
    * @key p1/abs3/satz8 -/
def brauchtZusatzkonzession (u : List Bankgeschaeft) (g : Zusatzgeschaeft) : Wertung :=
  let braucht := (erlaubtNachAbs3 u g).nicht
  match g with
  | .zahlungsdienste | .kartenzahlung | .egeld | .vermittlungBankgeschaeft _ => braucht
  | .wechselstube | .finanztaetigkeit | .finanztransfer | .zadigNebentaetigkeit | .hilfstaetigkeit _ | .edelmetallhandel _ | .safes
  | .wertpapierdienstleistung | .datenbereitstellung _ | .kryptowerte _ => if braucht == .ja then .offen else braucht

/-- **Zahlungsdienste, E-Geld, Vermittlung:** Reine Einlagenbanken brauchen für Überweisungen eine eigene Konzession; mit
    Girokonzession nicht. Die Vermittlungsberechtigung folgt nur dem eigenen Bankgeschäft (Z 1, 3, 7, 8). -/
theorem bwg_nebentaetigkeiten :
    brauchtZusatzkonzession [.einlagengeschaeft] .zahlungsdienste = .ja ∧
    brauchtZusatzkonzession [.girogeschaeft] .zahlungsdienste = .nein ∧
    brauchtZusatzkonzession [.depotgeschaeft] .kartenzahlung = .ja ∧ brauchtZusatzkonzession [.depotgeschaeft] .egeld = .ja ∧
    brauchtZusatzkonzession [.depotgeschaeft] (.vermittlungBankgeschaeft .kreditgeschaeft) = .ja ∧
    brauchtZusatzkonzession [.depotgeschaeft] (.edelmetallhandel false) = .offen ∧ brauchtZusatzkonzession [.depotgeschaeft] .safes = .nein ∧
    erlaubtNachAbs3 [.kreditgeschaeft] (.vermittlungBankgeschaeft .kreditgeschaeft) = .ja ∧
    erlaubtNachAbs3 [.kreditgeschaeft] (.vermittlungBankgeschaeft .einlagengeschaeft) = .nein ∧
    erlaubtNachAbs3 [.depotgeschaeft] (.vermittlungBankgeschaeft .depotgeschaeft) = .nein ∧
    erlaubtNachAbs3 [.depotgeschaeft] (.datenbereitstellung false) = .nein ∧ erlaubtNachAbs3 [.depotgeschaeft] (.edelmetallhandel true) = .ja ∧
    erlaubtNachAbs3 [.depotgeschaeft] (.hilfstaetigkeit .offen) = .offen ∧ erlaubtNachAbs3 [.depotgeschaeft] (.kryptowerte false) = .nein ∧
    erlaubtNachAbs3 [.zahlungsmittel] .kartenzahlung = .ja ∧ erlaubtNachAbs3 [.zahlungsmittel] .egeld = .ja ∧
    erlaubtNachAbs3 [.vorsorgekassengeschaeft] .safes = .offen ∧ erlaubtNachAbs3 [.investmentgeschaeft] .safes = .offen ∧
    erlaubtNachAbs3 [.depotgeschaeft] .safes = .ja ∧
    erlaubtNachAbs3 [.depotgeschaeft] .wechselstube = .ja ∧ erlaubtNachAbs3 [.depotgeschaeft] .finanztaetigkeit = .ja ∧
    erlaubtNachAbs3 [.depotgeschaeft] .finanztransfer = .ja ∧ erlaubtNachAbs3 [.depotgeschaeft] .zadigNebentaetigkeit = .ja ∧
    erlaubtNachAbs3 [.depotgeschaeft] .wertpapierdienstleistung = .ja ∧
    erlaubtNachAbs3 [.einlagengeschaeft] (.vermittlungBankgeschaeft .einlagengeschaeft) = .ja ∧
    erlaubtNachAbs3 [.handel] (.vermittlungBankgeschaeft .handel) = .ja ∧
    erlaubtNachAbs3 [.garantiegeschaeft] (.vermittlungBankgeschaeft .garantiegeschaeft) = .ja ∧
    erlaubtNachAbs3 [.depotgeschaeft] (.vermittlungBankgeschaeft .handel) = .nein ∧
    erlaubtNachAbs3 [] .safes = .offen ∧ erlaubtNachAbs3 [.wechselstube] .safes = .offen ∧
    erlaubtNachAbs3 [.wechselstube, .kreditgeschaeft] .safes = .ja := by
  decide

/-- **Keine Ausnahme:** Bei den Ziffern ohne eigene Ausnahme bleibt jeder gewerbliche Vorgang ein Bankgeschäft, und jeder
    Vorgang gehört zu seiner Ziffer. -/
theorem bwg_ziffern_ohne_ausnahme :
    ([Vorgang.einlagen, .giro, .kredit, .diskont, .depot, .zahlungsmittel, .pfandbriefausgabe, .andereEmission, .bausparen,
      .investmentfonds, .immobilienfonds, .anteilsfinanzierung, .geldmaklerei, .vorsorgekasse].all (fun v => !ausgenommen v)) = true ∧
    ([Vorgang.einlagen, .giro, .kredit, .diskont, .depot, .zahlungsmittel, .loroemission true, .pfandbriefausgabe].map ziffer)
      = [.einlagengeschaeft, .girogeschaeft, .kreditgeschaeft, .diskontgeschaeft, .depotgeschaeft, .zahlungsmittel,
        .loroemission, .wertpapieremission] := by
  decide

/-! ## Spieleinwand und Bürgschaftsform -/

/-- § 1 Abs 5: Ist der Einwand Spiel oder Wette bei einem Differenzgeschäft unzulässig? `ja` (unzulässig) bei einem
    Rechtsstreit aus Bankgeschäften, wenn **eine** Vertragspartei berechtigt ist; sonst schweigt die Bestimmung (`offen`).
    * @key p1/abs5 -/
def spieleinwandUnzulaessig (ausBankgeschaeft eineParteiBerechtigt : Bool) : Wertung :=
  if ausBankgeschaeft && eineParteiBerechtigt then .ja else .offen

/-- **Spieleinwand:** Ist eine Seite berechtigt, ist er ausgeschlossen; sonst sagt § 1 Abs 5 nichts. -/
theorem bwg_spieleinwand :
    spieleinwandUnzulaessig true true = .ja ∧ spieleinwandUnzulaessig true false = .offen ∧
    spieleinwandUnzulaessig false true = .offen := by
  decide

/-- Wer die Haftung übernimmt. -/
inductive Haftender where
  /-- Ein Kreditinstitut im Rahmen seines Geschäftsbetriebs. -/
  | kreditinstitutImGeschaeft
  /-- Ein Kreditinstitut außerhalb seines Geschäftsbetriebs oder ein anderer. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 1 Abs 6: Ist § 1346 Abs 2 ABGB (Schriftform der Bürgschaftserklärung) nach dem BWG ausgeschlossen? Nur für Haftungen,
    die ein Kreditinstitut im Geschäftsbetrieb übernimmt; sonst ändert das BWG nichts.
    * @key p1/abs6 -/
def schriftformEntfaellt : Haftender → Wertung
  | .kreditinstitutImGeschaeft => .ja
  | .sonst => .offen

/-- **Nur Haftungen der Bank:** Für die Bürgschaft gegenüber der Bank ändert § 1 Abs 6 nichts. -/
theorem bwg_schriftform_nur_haftungen_der_bank :
    schriftformEntfaellt .kreditinstitutImGeschaeft = .ja ∧ schriftformEntfaellt .sonst = .offen := by
  decide

/-! ## Verordnung (EU) Nr. 575/2013 für Nicht-CRR-Institute (§ 1a Abs 2) -/

/-- § 1a Abs 2: Sind auf ein Kreditinstitut die Vorgaben der CRR anzuwenden, als wäre es ein CRR-Kreditinstitut? Unbeschadet
    des § 3 (`ausgenommenNach3`); § 3 Abs 6 nimmt Treuhandemissionsinstitute aus.
    * @key p1a/abs2 -/
def crrAnzuwendenWieBeiCrr (istCrrKreditinstitut ausgenommenNach3 : Bool) : Bool :=
  !istCrrKreditinstitut && !ausgenommenNach3

/-- **CRR für alle Banken:** Ein Nicht-CRR-Kreditinstitut wird wie ein CRR-Institut behandelt, außer § 3 nimmt es aus. -/
theorem bwg_crr_fuer_andere_institute :
    crrAnzuwendenWieBeiCrr false false = true ∧ crrAnzuwendenWieBeiCrr false true = false ∧
    crrAnzuwendenWieBeiCrr true false = false := by
  decide

end AustrianLawLean.BWG.Kreditinstitut
