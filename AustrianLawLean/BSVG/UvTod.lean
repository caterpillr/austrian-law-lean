import AustrianLawLean.BSVG.UvRente
import AustrianLawLean.BSVG.PvAusgleichszulageBetrieb
import AustrianLawLean.ASVG.HinterbliebeneUnfall214
import AustrianLawLean.ASVG.KinderElternUnfall218
import AustrianLawLean.BSVG.PvHinterbliebene

/-!
# BSVG: Leistungen nach einem tödlichen Arbeitsunfall oder einer tödlichen Berufskrankheit (§§ 149n bis 149t)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 149n (`NOR40114628`), § 149o (`NOR40154190`), § 149p (`NOR40006242`), § 149q (`NOR40264425`),
§ 149r (`NOR40006243`), § 149s (`NOR40088310`), § 149t (`NOR40264426`).
Die Fassungen des § 149o gelten seit 1. August 2013, die der §§ 149q und 149t seit 20. Juli 2024; für frühere Tage wird
`offen` bzw. `none` geantwortet. BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen.

Personenkreis: Hinterbliebene von in der bäuerlichen Unfallversicherung Versicherten; kein Geburtsjahrgang.

**Vergleich mit dem ASVG:** § 149o gleicht § 215 ASVG ohne die erhöhte Rente von 40 % (auch nicht bei Alter oder
Erwerbsunfähigkeit); deshalb ist die Rente auch bei Anwendung des Abs 3 bestimmt (20 %). §§ 149p, 149q, 149r und 149t
gleichen §§ 215a, 217, 218 und 216 ASVG. § 149n hat keine Untergrenze nach dem Richtsatz und Abs 5 zusätzlich den
Teilersatz für Ersatzarbeitskräfte. § 149s kürzt auf 80 % (§ 220 ASVG ähnlich, ohne Eltern- und Geschwisterrenten). Die
Witwenbeihilfe (§ 213 ASVG) und die Eltern- und Geschwisterrenten (§ 219) hat das BSVG nicht.

Zitate:
* **§ 149o Abs 1 BSVG:** „so gebührt der Witwe (dem Witwer) bis zu ihrem (seinem) Tod oder ihrer (seiner) Wiederverheiratung
  eine Witwen(Witwer)rente von jährlich 20% der Bemessungsgrundlage.“
* **§ 149r Abs 2 BSVG:** „Die Waisenrente beträgt für jedes einfach verwaiste Kind jährlich 20%, für jedes doppelt verwaiste
  Kind jährlich 30% der Bemessungsgrundlage.“
* **§ 149s BSVG:** „Alle Hinterbliebenenrenten dürfen zusammen 80% der Bemessungsgrundlage nicht übersteigen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §149n`, `§149o`, `§149r` je 0 Treffer; die übrigen nicht abgefragt.
VwGH, VfGH, BVwG nicht abgefragt. Die Rechtsprechung zu §§ 215 bis 218 ASVG ist hier nicht angewandt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 149s Satz 2 „in Fällen des § 148f Abs. 3“: Der höhere bzw. niedrigere Betrag ist der des Abs 3; außerhalb der Fälle des
  Abs 3 gilt die gewöhnliche Grundlage (Lesart).
* § 149q Abs 1 trägt im RIS den Anmerkungssatz über den aufgehobenen Abs 2 unter demselben Schlüssel.

## Befunde

* **Witwen(Witwer)rente (`bsvg_uv_witwenrente`):** 20 % der Bemessungsgrundlage, bis zum Tod oder zur Wiederverheiratung.
* **Höchstausmaß (`bsvg_uv_hoechstausmass`):** Renten zusammen höchstens 80 % der Bemessungsgrundlage; eine Rente an
  Geschiedene zählt nicht mit.

## Annahmen und Lesarten

* Tod „durch“ den Unfall oder die Krankheit ist Eingabe. Beträge in Cent, abgerundet.
* Eingetragene Partner stehen Witwen und Witwern gleich (§ 149t); `schwanger` wirkt nur für die Witwe.
* Die Waisen nach § 119 sind über `BSVG/PvHinterbliebene.lean` gerechnet.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Äquivalent ist die Vertauschung in `gemeinsameMonate` (Summe).

## Nicht modelliert

* @nicht-modelliert p149q/abs1/satz1: Neben der Regel oben steht im RIS unter demselben Schlüssel der Vermerk „Abs. 2 aufgehoben“; er ist kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149n bis 149t BSVG | `bsvg_uv_witwenrente`, `bsvg_uv_hoechstausmass`

namespace AustrianLawLean.BSVG.UvTod

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG (HinterbliebeneUnfall214.Rente)

/-! ## § 149n: Bestattung -/

/-- § 149n Abs 1 und 2 Satz 1: Teilersatz bei Tod durch den Versicherungsfall: ein Fünfzehntel der Grundlage nach § 148f Abs 1
(Cent, abgerundet).
    @key p149n/abs1
    @key p149n/abs2/satz1 -/
def teilersatz (todDurchVersicherungsfall : Wertung) (bglAbs1 : Nat) : Option Nat :=
  match todDurchVersicherungsfall with
  | .ja => some (bglAbs1 / 15)
  | .nein => some 0
  | .offen => none

/-- § 149n Abs 2 Satz 2 und 3 und Abs 3: Wer bekommt den Ersatz? Der Zahler; zahlen Dritte aufgrund einer Pflicht, die
Angehörigen in Hausgemeinschaft in der Reihenfolge des Gesetzes.
    @key p149n/abs2/satz2
    @key p149n/abs3 -/
def empfaenger (fremderVerpflichtet : Bool) (haushalt : List ASVG.HinterbliebeneUnfall214.Angehoeriger) :
    ASVG.HinterbliebeneUnfall214.Empfaenger :=
  ASVG.HinterbliebeneUnfall214.empfaenger fremderVerpflichtet haushalt

/-- § 149n Abs 2 Satz 3 und 4: Überschuss über die getragenen Kosten an die Angehörigen, sonst an den Träger: (Zahler, Rest,
Empfänger des Rests).
    @key p149n/abs2/satz3
    @key p149n/abs2/satz4 -/
def ueberschuss (betrag kosten : Nat) (haushalt : List ASVG.HinterbliebeneUnfall214.Angehoeriger) :
    Nat × Nat × ASVG.HinterbliebeneUnfall214.Empfaenger :=
  ASVG.HinterbliebeneUnfall214.ueberschuss betrag kosten haushalt

/-- § 149n Abs 4: Zuschuss zur Überführung oder volle Übernahme (Ermessen).
    @key p149n/abs4 -/
def ueberfuehrung (todDurchVersicherungsfall : Wertung) : ASVG.HinterbliebeneUnfall214.Befugnis :=
  ASVG.HinterbliebeneUnfall214.ueberfuehrung todDurchVersicherungsfall

/-- § 149n Abs 5: Führen Witwe, Witwer, eingetragene Partner oder Waisen den Betrieb fort, gibt es den Teilersatz nach § 148u
bis zwei Jahre nach dem Todesfall (am Jahrestag offen).
    @key p149n/abs5 -/
def ersatzkraefteNachTod (fortfuehrung : Bool) (tod tag : Datum) : Wertung :=
  if !fortfuehrung then nein
  else if Datum.lt tag (Datum.plusJahre tod 2) then ja
  else if tag = Datum.plusJahre tod 2 then offen
  else nein

/-! ## § 149o: Witwen(Witwer)rente -/

/-- § 149o Abs 1 und § 149t: Witwen(Witwer)rente in Cent je Jahr, 20 % der Grundlage, bis zum Tod oder zur Wiederverheiratung.
`ausschluss`: Ausschluss nach § 149q. Vor dem 1. August 2013 offen.
    @key p149o/abs1
    @key p149t/t1/satz1 -/
def witwenrente (tag : Datum) (todDurchVersicherungsfall ausschluss : Wertung) (wiederverheiratet : Bool) (bgl : Nat) :
    ASVG.HinterbliebeneUnfall214.Rente :=
  if Datum.lt tag ⟨2013, 8, 1⟩ then .offen
  else if wiederverheiratet then .keinAnspruch
  else match und todDurchVersicherungsfall (nicht ausschluss) with
    | .ja => .jahresbetrag (bgl * 20 / 100)
    | .nein => .keinAnspruch
    | .offen => .offen

/-- § 149o Abs 2 und 3: Rente an Geschiedene (Ehe für nichtig erklärt, aufgehoben oder geschieden): braucht eine Unterhaltspflicht
oder -leistung (`grund`; bei lit d regelmäßig im letzten Jahr und mindestens zehn Jahre Ehe), keine neue Ehe; höchstens der
Unterhalt ohne eine zu junge Erhöhung und höchstens 20 %. `unterhaltJahr` ist der Jahresbetrag des Anspruchs, bei lit d der auf das Jahr gerechnete
durchschnittliche Unterhalt der letzten höchstens drei Jahre; `erhoehungJuenger` die nach Satz 3 außer Betracht bleibende
Erhöhung. Greifen die Voraussetzungen des Abs 3 (`abs3`), gelten Deckel und
Erhöhungsregel nicht, die Rente ist 20 %.
    @key p149o/abs2/satz1
    @key p149o/abs2/z1
    @key p149o/abs2/z2/satz1
    @key p149o/abs2/s1
    @key p149o/abs2/z2/lita
    @key p149o/abs2/z2/litb
    @key p149o/abs2/z2/litc
    @key p149o/abs2/z2/litd
    @key p149o/abs2/s2/satz1
    @key p149o/abs2/s2/satz2
    @key p149o/abs2/s2/satz3 -/
def geschiedenenRente (tag : Datum) (todDurchVersicherungsfall : Wertung) (grund : ASVG.HinterbliebeneUnfall214.Unterhalt)
    (unterhaltZuLeisten neueEhe abs3 : Bool) (eheMonate bgl unterhaltJahr erhoehungJuenger : Nat) :
    ASVG.HinterbliebeneUnfall214.Rente :=
  if Datum.lt tag ⟨2013, 8, 1⟩ then .offen
  else
    let grundTraegt := match grund with
      | .urteil | .vergleich | .vertragVorAufloesung => unterhaltZuLeisten
      | .geleistet jahr => jahr && decide (120 ≤ eheMonate)
      | .keiner => false
    if neueEhe || !grundTraegt then .keinAnspruch
    else match todDurchVersicherungsfall with
      | .nein => .keinAnspruch
      | .offen => .offen
      | .ja =>
        if abs3 then .jahresbetrag (bgl * 20 / 100)
        else .jahresbetrag (min (unterhaltJahr - erhoehungJuenger) (bgl * 20 / 100))

/-- § 149o Abs 3 lit a bis d: Deckel und Erhöhungsregel entfallen bei Ausspruch nach § 61 Abs 3 EheG, mindestens fünfzehn Ehejahren,
vierzig Jahren bei Rechtskraft (oder Erwerbsunfähigkeit oder Waisenrente) und schon eingetretenem tödlichen Versicherungsfall.
    @key p149o/abs3/satz1
    @key p149o/abs3/lita
    @key p149o/abs3/litb
    @key p149o/abs3/litc
    @key p149o/abs3/litd/satz1
    @key p149o/abs3/s1
    @key p149o/abs3/litd/litaa
    @key p149o/abs3/litd/litbb/satz1
    @key p149o/abs3/litd/litbb/satz2 -/
def abs3Gilt (ausspruch61 : Bool) (eheMonate : Nat) (vierzig unfallVorRechtskraft erwerbsunfaehig waisenrenteKind : Bool) :
    Bool :=
  ASVG.HinterbliebeneUnfall214.abs4Gilt ausspruch61 eheMonate vierzig unfallVorRechtskraft erwerbsunfaehig waisenrenteKind

/-! ## § 149p: Abfertigung und Wiederaufleben -/

/-- § 149p Abs 1: Bei Wiederverheiratung Abfertigung im 35fachen Monatsbetrag (`rentenJahr`: Jahresrente nach Abs 1 oder Abs 2).
    @key p149p/abs1 -/
def abfertigung (tag : Datum) (rentenJahr : Nat) : Option (Nat × Nat) :=
  if Datum.lt tag ⟨1999, 1, 1⟩ then none else ASVG.HinterbliebeneUnfall214.abfertigung tag rentenJahr

/-- § 149p Abs 2: Wiederaufleben auf Antrag nach Ende der neuen Ehe ohne alleiniges oder überwiegendes Verschulden.
    @key p149p/abs2/satz1
    @key p149p/abs2/lita
    @key p149p/abs2/litb -/
def wiederaufleben (tag : Datum) (antrag : Bool) (a : ASVG.HinterbliebeneUnfall214.Aufloesung) : Wertung :=
  if Datum.lt tag ⟨1999, 1, 1⟩ then offen else ASVG.HinterbliebeneUnfall214.wiederaufleben tag antrag a

/-- § 149p Abs 3: Beginn: Monatserster nach dem Antrag, frühestens zweieinhalb Jahre nach dem Erlöschen.
    @key p149p/abs3 -/
def beginn (erloschen antrag : Datum) : Datum := ASVG.HinterbliebeneUnfall214.beginn erloschen antrag

/-- § 149p Abs 4 Satz 1 und 2: Anrechnung je Monat (Vierzehntel des Unterhalts und Einkünfte, soweit über der
wiederaufgelebten Pension).
    @key p149p/abs4/satz1
    @key p149p/abs4/satz2 -/
def anrechnung (unterhaltJahr einkuenfteMonat pvPension : Nat) : Nat :=
  ASVG.HinterbliebeneUnfall214.anrechnung unterhaltJahr einkuenfteMonat pvPension

/-- § 149p Abs 4 Satz 3: Erwerbseinkommen aus dem Betrieb nach § 140 Abs 5 und 6.
    @key p149p/abs4/satz3 -/
def einkommenHof (jahr einheitswert anteil ganz : Nat) (bereitsBeruecksichtigt : Bool) : Option Nat :=
  BSVG.PvAusgleichszulageBetrieb.betriebsEinkommen jahr einheitswert anteil ganz bereitsBeruecksichtigt

/-- § 149p Abs 4 Satz 4 und 5: Kapitalabfindung statt Unterhalts; ohne Vorsatz untergegangen: keine Anrechnung.
    @key p149p/abs4/satz4
    @key p149p/abs4/satz5 -/
def anrechnungKapital (kapital : Nat) (ohneVorsatzUntergegangen : Bool) : Nat :=
  ASVG.HinterbliebeneUnfall214.anrechnungKapital kapital ohneVorsatzUntergegangen

/-- § 149p Abs 5: Ab wann angerechnet wird.
    @key p149p/abs5 -/
def anrechnungAb (aufleben grundEintritt : Datum) (bezogenBeiAufleben : Bool) : Datum :=
  ASVG.HinterbliebeneUnfall214.anrechnungAb aufleben grundEintritt bezogenBeiAufleben

/-! ## § 149q und § 149t: Ausschluss und Partner -/

/-- § 149q Abs 1: Kein Anspruch, wenn die Ehe nach dem Versicherungsfall geschlossen wurde und der Tod im ersten Ehejahr eintritt,
außer mit Kind oder bei Schwangerschaft der Witwe.
    @key p149q/abs1/z1
    @key p149q/abs1/z2 -/
def ausgeschlossen (tag versFall eheschliessung tod : Datum) (p : ASVG.HinterbliebeneUnfall214.Person) (kind schwanger : Bool) :
    Wertung :=
  ASVG.HinterbliebeneUnfall214.ausgeschlossen217 tag versFall eheschliessung tod p kind schwanger

/-- § 149t Satz 2: Zeiten der eingetragenen Partnerschaft und der Ehe mit derselben Person werden zusammengerechnet.
    @key p149t/t1/satz2 -/
def gemeinsameMonate (eheMonate partnerschaftMonate : Nat) : Nat :=
  ASVG.HinterbliebeneUnfall214.gemeinsameMonate eheMonate partnerschaftMonate

/-! ## § 149r: Waisenrente -/

/-- § 149r Abs 1: Waisenrente für Kinder im Sinne des § 119 Abs 1 Z 1 bis 4 und Abs 2 (Enkel nicht); nach 18 nur auf besonderen
Antrag.
    @key p149r/abs1/satz1
    @key p149r/abs1/satz2 -/
def waisenrente (todDurchVersicherungsfall : Wertung) (v : BSVG.PvKinder.Verhaeltnis)
    (staendigeHausgemeinschaft unterhaltsberechtigt beideImInland : Wertung) (k : ASVG.Kindeseigenschaft.Kind)
    (freiwilligendienst : Wertung) (antrag : Bool) : Wertung :=
  und todDurchVersicherungsfall (BSVG.PvHinterbliebene.waisenAnspruch v staendigeHausgemeinschaft unterhaltsberechtigt
    beideImInland k freiwilligendienst antrag)

/-- § 149r Abs 2: Hundertsatz je Kind: 20 für einfach, 30 für doppelt verwaiste.
    @key p149r/abs2 -/
def waisenSatz (doppeltVerwaist : Bool) : Nat := ASVG.KinderElternUnfall218.waisenSatz doppeltVerwaist

/-! ## § 149s: Höchstausmaß -/

/-- § 149s Satz 1 und 3: Jede Rente in Cent, gekürzt auf zusammen höchstens 80 % (Renten an Geschiedene nach § 149o Abs 2 und 3
zählen nicht mit).
    @key p149s/t1/satz1
    @key p149s/t1/satz3 -/
def renten (bgl : Nat) (anteile : List ASVG.KinderElternUnfall218.Anteil) : List Nat :=
  ASVG.KinderElternUnfall218.renten false bgl anteile

/-- § 149s Satz 2: In den Fällen des § 148f Abs 3 bei beteiligter Witwen(Witwer)rente der höhere, sonst der niedrigere Betrag.
    @key p149s/t1/satz2 -/
def grundlageImAbs3 (jahr : Nat) (witwenrenteBeteiligt : Bool) : Option Nat :=
  (BSVG.UvRente.betraege148f jahr).map (fun b => if witwenrenteBeteiligt then b.2.1 else b.2.2)

/-! ## Sätze -/

theorem bsvg_uv_bestattung :
    teilersatz ja 2776304 = some 185086 ∧ teilersatz nein 2776304 = some 0 ∧ teilersatz offen 2776304 = none ∧
    empfaenger false [.partner] = .zahler ∧ empfaenger true [.elternteil, .leiblichesKind] = .angehoeriger .leiblichesKind ∧
    empfaenger true [] = .zahler ∧ ueberschuss 100 60 [] = (60, 40, .traeger) ∧ ueberschuss 100 60 [.wahlkind] = (60, 40, .angehoeriger .wahlkind) ∧
    ueberfuehrung ja = .kann ∧ ueberfuehrung nein = .ausgeschlossen := by decide

theorem bsvg_uv_ersatz_nach_tod :
    ersatzkraefteNachTod true ⟨2027, 3, 4⟩ ⟨2029, 3, 3⟩ = ja ∧ ersatzkraefteNachTod true ⟨2027, 3, 4⟩ ⟨2029, 3, 4⟩ = offen ∧
    ersatzkraefteNachTod true ⟨2027, 3, 4⟩ ⟨2029, 3, 5⟩ = nein ∧ ersatzkraefteNachTod false ⟨2027, 3, 4⟩ ⟨2027, 3, 5⟩ = nein := by
  decide

theorem bsvg_uv_witwenrente :
    witwenrente ⟨2027, 1, 1⟩ ja nein false 2776304 = .jahresbetrag 555260 ∧
    witwenrente ⟨2027, 1, 1⟩ ja ja false 2776304 = .keinAnspruch ∧
    witwenrente ⟨2027, 1, 1⟩ ja nein true 2776304 = .keinAnspruch ∧
    witwenrente ⟨2027, 1, 1⟩ nein nein false 2776304 = .keinAnspruch ∧
    witwenrente ⟨2027, 1, 1⟩ offen nein false 2776304 = .offen ∧
    witwenrente ⟨2013, 7, 31⟩ ja nein false 2776304 = .offen ∧
    witwenrente ⟨2013, 8, 1⟩ ja nein false 2776304 = .jahresbetrag 555260 := by decide

theorem bsvg_uv_geschiedene :
    geschiedenenRente ⟨2013, 7, 31⟩ ja .urteil true false false 100 2000000 300000 0 = .offen ∧
    geschiedenenRente ⟨2013, 8, 1⟩ ja .urteil true false false 100 2000000 300000 0 = .jahresbetrag 300000 ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .urteil true false false 100 2000000 300000 0 = .jahresbetrag 300000 ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .urteil true false false 100 2000000 500000 0 = .jahresbetrag 400000 ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .vergleich true false false 100 2000000 300000 100000 = .jahresbetrag 200000 ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .urteil true false true 200 2000000 100000 0 = .jahresbetrag 400000 ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .urteil false false false 100 2000000 300000 0 = .keinAnspruch ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .urteil true true false 100 2000000 300000 0 = .keinAnspruch ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja (.geleistet true) false false false 120 2000000 300000 0 = .jahresbetrag 300000 ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja (.geleistet true) false false false 119 2000000 300000 0 = .keinAnspruch ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja (.geleistet false) false false false 200 2000000 300000 0 = .keinAnspruch ∧
    geschiedenenRente ⟨2027, 1, 1⟩ ja .keiner true false false 200 2000000 300000 0 = .keinAnspruch ∧
    geschiedenenRente ⟨2027, 1, 1⟩ offen .urteil true false false 100 2000000 300000 0 = .offen := by decide

theorem bsvg_uv_abs3 :
    abs3Gilt true 180 false true false false = false ∧ abs3Gilt true 180 false true true false = true ∧
    abs3Gilt true 180 true true false false = true ∧ abs3Gilt true 179 true true false false = false ∧
    abs3Gilt false 180 true true false false = false ∧ abs3Gilt true 180 false true false true = true ∧
    abs3Gilt true 180 true false false false = false := by decide

theorem bsvg_uv_wiederaufleben_witwe :
    abfertigung ⟨2027, 1, 1⟩ 555260 = some (1388135, 1388170) ∧ wiederaufleben ⟨2027, 1, 1⟩ true .tod = ja ∧
    wiederaufleben ⟨2027, 1, 1⟩ false .tod = nein ∧ wiederaufleben ⟨1998, 12, 31⟩ true .tod = offen ∧
    abfertigung ⟨1998, 12, 31⟩ 555260 = none ∧
    abfertigung ⟨1999, 1, 1⟩ 555260 = some (1388135, 1388170) ∧ wiederaufleben ⟨1999, 1, 1⟩ true .tod = ja ∧ wiederaufleben ⟨2027, 1, 1⟩ true (.scheidung ja) = nein ∧
    beginn ⟨2027, 1, 15⟩ ⟨2027, 3, 10⟩ = ⟨2029, 8, 1⟩ ∧ beginn ⟨2027, 1, 15⟩ ⟨2030, 3, 10⟩ = ⟨2030, 4, 1⟩ ∧
    anrechnung 140000 5000 3000 = 12000 ∧ anrechnungKapital 1400000 false = 4000 ∧ anrechnungKapital 1400000 true = 0 ∧
    anrechnungAb ⟨2029, 8, 1⟩ ⟨2030, 3, 10⟩ false = ⟨2030, 4, 1⟩ ∧ anrechnungAb ⟨2029, 8, 1⟩ ⟨2030, 3, 10⟩ true = ⟨2029, 8, 1⟩ ∧
    einkommenHof 2027 5000 1 2 false = some 48752 := by decide

theorem bsvg_uv_ausschluss :
    ausgeschlossen ⟨2027, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .frau false false = ja ∧
    ausgeschlossen ⟨2027, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .frau true false = nein ∧
    ausgeschlossen ⟨2027, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .frau false true = nein ∧
    ausgeschlossen ⟨2027, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .mann false true = ja ∧
    gemeinsameMonate 60 60 = 120 := by decide

theorem bsvg_uv_waisen :
    waisenrente ja .stiefkind ja nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    waisenrente ja .stiefkind nein ja ja (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = nein ∧
    waisenrente ja .eigenesOderWahlkind nein nein nein (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = ja ∧
    waisenrente ja .enkel ja ja ja (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = nein ∧
    waisenrente nein .eigenesOderWahlkind ja ja ja (ASVG.Kindeseigenschaft.ohneGrund 17) nein false = nein ∧
    waisenrente ja .eigenesOderWahlkind ja ja ja (ASVG.Kindeseigenschaft.lernend 20) nein false = nein ∧
    waisenrente ja .eigenesOderWahlkind ja ja ja (ASVG.Kindeseigenschaft.lernend 20) nein true = ja ∧
    waisenSatz false = 20 ∧ waisenSatz true = 30 := by decide

/-- § 149s: Zwei Renten unter der Grenze bleiben, darüber wird verhältnismäßig gekürzt; Geschiedene zählen nicht mit. -/
theorem bsvg_uv_hoechstausmass :
    renten 1000000 [⟨20, false, false⟩, ⟨30, false, false⟩] = [200000, 300000] ∧
    renten 1000000 [⟨20, false, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩, ⟨20, false, false⟩] =
      [160000, 240000, 240000, 160000] ∧
    renten 1000000 [⟨20, true, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩] =
      [200000, 266666, 266666, 266666] ∧
    grundlageImAbs3 2027 true = some 1763761 ∧ grundlageImAbs3 2027 false = some 881814 ∧ grundlageImAbs3 2028 true = none := by
  decide

end AustrianLawLean.BSVG.UvTod
