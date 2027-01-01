import AustrianLawLean.GSVG.TraegerBeziehungen

/-!
# BSVG: Kompetenzzentrum Begutachtung und Ansprüche zwischen den Trägern (§§ 163a, 169a bis 171)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 163a (`NOR40278492`), § 169a (`NOR40006267`), § 169b (`NOR40006268`), § 169c (`NOR40006269`), § 169d
(`NOR40006270`), § 170 (`NOR40006271`), § 170a (`NOR40178525`), § 171 (`NOR40215210`). § 163a gilt in dieser Fassung seit
1. September 2026. BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht.

Personenkreis: die Sozialversicherungsträger untereinander; die Vertrauensperson bei der Begutachtung betrifft versicherte
Personen. Kein Geburtsjahrgang.

**Vergleich mit dem GSVG:** §§ 163a, 169d, 170 und 171 gleichen §§ 171a, 181, 182 und 183 GSVG. §§ 169a und 169b weichen ab,
weil der Träger nach dem BSVG auch Unfallversicherer ist: die Ansprüche laufen in beide Richtungen. § 169c rechnet nur in
Pauschalbeträgen ab, ohne die Tagessätze des § 180 GSVG. Gerechnetes ist aus `GSVG.TraegerBeziehungen` importiert.

Zitate:
* **§ 163a Abs 3a BSVG:** „die Anwesenheit einer Person ihres Vertrauens zu ermöglichen.“
* **§ 169a Abs 1 BSVG:** „ab dem ersten Tag der fünften Woche nach dem Eintritt des Versicherungsfalles von ihm erbracht worden
  sind“
* **§ 169b Abs 2 BSVG:** „hat gegenüber dem Träger der gesetzlichen Krankenversicherung Anspruch auf den Ersatz des
  Aufwandes für Leistungen, die aus dem Versicherungsfall der Krankheit erbracht worden sind“
* **§ 169c BSVG:** „in Form eines jährlichen Pauschalbetrages abzugelten.“
* **§ 170 BSVG:** „binnen sechs Jahren von dem Tag an“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §163a` und `§169a` bis `§171` je 0 Treffer. Volltext, VwGH, VfGH
und BVwG nicht abgefragt.

## Spannungen

### § 169b Abs 2 ohne Vier-Wochen-Grenze

**Art:** Ergänzung. **Wortlaut:** § 169a Abs 2 verpflichtet den Träger als Unfallversicherer ab der fünften Woche, der
Krankenversicherung den Aufwand zu ersetzen; § 169b Abs 2 gibt ihm dagegen einen Anspruch gegen die Krankenversicherung auf
den Aufwand aus dem Versicherungsfall der Krankheit, ohne jede Zeitgrenze (§ 169b Abs 1 nennt die ersten vier Wochen).
**Rechtsprechung:** keine gefunden. **Modell:** als Lesart „befristet“ trägt ab Tag 29 die Unfallversicherung; als Lesart
„Wortlaut“ widersprechen sich die beiden Absätze und die Antwort ist leer.

**Wortlautfragen ohne eigenen Rechtssatz**
* § 163a Abs 3a nennt Versicherungsfälle der geminderten Arbeitsfähigkeit; das BSVG kennt den Versicherungsfall der
  Erwerbsunfähigkeit. Das Modell lässt Untersuchungen zur Erwerbsunfähigkeit offen.

## Befunde

* **Bei Arbeitsunfall und Berufskrankheit trägt die Krankenversicherung die ersten vier Wochen, dann die
  Unfallversicherung (`bsvg_traeger_wochen`).**

## Annahmen und Lesarten

* Die Wochen zählen ab dem Versicherungsfall, dem Arbeitsunfall oder dem Beginn der Berufskrankheit; Tag 29 ist der erste Tag
  der fünften Woche.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die aus dem GSVG übernommenen Regeln tragen keine eigenen Mutanten.
Überlebende: die Vertauschungen in `ersatzOhneArbeitsunfall` (kleinerer der beiden Beträge) und `ersuchenZuEntsprechen`
(Und-Verknüpfung) sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert p163a/abs1: Einrichtung des Kompetenzzentrums Begutachtung; Organisation.
* @nicht-modelliert p163a/abs2: Standards der Fachgesellschaften bei Gutachten; ohne eigene Rechtsfolge.
* @nicht-modelliert p163a/abs3: Beachtung der Richtlinien bei Gutachten zur beruflichen Rehabilitation; Richtlinien nicht gelesen, keine eigene Rechtsfolge.
* @nicht-modelliert p163a/abs3a/satz3: Informationspflicht über die Vertrauensperson ohne eigene Rechtsfolge.
* @nicht-modelliert p163a/abs4: Einrichtung einer Akademie; Organisation.
* @nicht-modelliert p170a/t1: Verweis auf § 322a ASVG; der Ausgleich läuft zwischen den Krankenversicherungsträgern und trifft keine versicherte Person.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 163a, 169a bis 171 BSVG (Vertrauensperson, Ersatz zwischen Kranken- und Unfallversicherung, Fristen, Verwaltungshilfe) | `bsvg_traeger_wochen`, `bsvg_traeger_fristen`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.TraegerBeziehungen

open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.ErsatzVersicherungstraeger315 (Traeger Zweck)
open AustrianLawLean.GSVG.TraegerBeziehungen (Angelegenheit)

/-! ## § 163a: Vertrauensperson bei der Begutachtung -/

/-- § 163a Abs 3a Sätze 1 und 3: Muss die Anwesenheit einer Vertrauensperson ermöglicht werden? Nur auf Wunsch; bei geminderter
    Arbeitsfähigkeit und zugehöriger beruflicher Rehabilitation ja; bei Erwerbsunfähigkeit und anderem offen. Vor dem 1.
    September 2026 offen.
    @key p163a/abs3a/satz1 -/
def vertrauensperson (untersuchung : Datum) (wunsch : Bool) (art : Angelegenheit) : Wertung :=
  GSVG.TraegerBeziehungen.vertrauensperson untersuchung wunsch art

/-- § 163a Abs 3a Satz 2: Die Kosten der Vertrauensperson werden nicht ersetzt; für die Zeit davor folgt daraus nichts.
    @key p163a/abs3a/satz2 -/
def kostenVertrauenspersonErsetzt (untersuchung : Datum) : Wertung :=
  GSVG.TraegerBeziehungen.kostenVertrauenspersonErsetzt untersuchung

theorem bsvg_traeger_vertrauensperson :
    vertrauensperson ⟨2026, 9, 1⟩ true .rehabilitation = ja ∧ vertrauensperson ⟨2026, 8, 31⟩ true .rehabilitation = offen ∧
    vertrauensperson ⟨2027, 1, 4⟩ false .gemindert = nein ∧ vertrauensperson ⟨2027, 1, 4⟩ true .erwerbsunfaehigkeit = offen ∧
    kostenVertrauenspersonErsetzt ⟨2027, 1, 4⟩ = nein := by decide +kernel

/-! ## §§ 169a und 169b: Kranken- und Unfallversicherung -/

/-- In welcher Eigenschaft der Versicherungsträger nach dem BSVG auftritt. -/
inductive Rolle where
  /-- Als Träger der Krankenversicherung (§ 169a Abs 1, § 169b Abs 1). -/
  | krankenversicherer
  /-- Als Träger der Unfallversicherung (§ 169a Abs 2, § 169b Abs 2). -/
  | unfallversicherer
  deriving DecidableEq, Repr

/-- Lesarten des § 169b Abs 2, der keine Zeitgrenze nennt. -/
inductive Lesart169b where
  /-- Wie § 169a Abs 2: Anspruch nur für die ersten vier Wochen. -/
  | befristet
  /-- Wortlaut: ohne Zeitgrenze; ab der fünften Woche widerspricht das § 169a Abs 2. -/
  | wortlaut
  deriving DecidableEq, Repr

/-- §§ 169a und 169b: Wer trägt die Aufwendungen am Ende, wenn die Krankheit zugleich Arbeitsunfall oder Berufskrankheit ist?
    `tag` zählt ab Versicherungsfall, Arbeitsunfall oder Beginn der Berufskrankheit. `none`: die Regeln greifen nicht oder
    widersprechen sich.
    @key p169a/abs1/satz1
    @key p169a/abs1/satz2
    @key p169a/abs2/satz1
    @key p169a/abs2/satz2
    @key p169b/abs1
    @key p169b/abs2/satz1
    @key p169b/abs2/satz2 -/
def traegtAmEnde (rolle : Rolle) (l : Lesart169b) (arbeitsunfallOderBK : Bool) (tag : Nat) : Option Traeger :=
  match rolle, l with
  | .unfallversicherer, .wortlaut =>
    if 28 < tag then none else GSVG.TraegerBeziehungen.traegtAmEnde arbeitsunfallOderBK tag
  | _, _ => GSVG.TraegerBeziehungen.traegtAmEnde arbeitsunfallOderBK tag

theorem bsvg_traeger_wochen :
    traegtAmEnde .krankenversicherer .befristet true 28 = some .krankenversicherung ∧
    traegtAmEnde .krankenversicherer .wortlaut true 29 = some .unfallversicherung ∧
    traegtAmEnde .unfallversicherer .befristet true 29 = some .unfallversicherung ∧
    traegtAmEnde .unfallversicherer .wortlaut true 28 = some .krankenversicherung ∧
    traegtAmEnde .unfallversicherer .wortlaut true 29 = none ∧
    traegtAmEnde .krankenversicherer .befristet false 40 = none := by decide

/-- § 169b Abs 3: Stellt sich nachträglich heraus, dass es keine Folge eines Arbeitsunfalles ist, ersetzt die Krankenversicherung
    die Aufwendungen höchstens bis zu den eigenen entsprechenden Leistungen (Cent).
    @key p169b/abs3 -/
def ersatzOhneArbeitsunfall (aufwandUV entsprechendKV : Nat) : Nat :=
  GSVG.TraegerBeziehungen.ersatzOhneArbeitsunfall179 aufwandUV entsprechendKV

/-- § 169c Satz 2: Die Pauschalbeträge werden aus den Aufwendungen des zweitvorangegangenen Kalenderjahres bemessen.
    @key p169c/t1/satz1
    @key p169c/t1/satz2 -/
def pauschaleBemessungsjahr (jahr : Nat) : Nat := jahr - 2

/-! ## §§ 169d und 170: Geltendmachung und Frist -/

/-- § 169d: Bei Einzelabrechnung verfällt der Ersatzanspruch ohne Geltendmachung binnen sechs Monaten nach Ende der Leistungen;
    spätere schuldlose Kenntnis gibt zwei Wochen. `none`: keine Einzelabrechnung.
    @key p169d/abs1
    @key p169d/abs2/satz1
    @key p169d/abs2/satz2 -/
def geltendmachung (einzelabrechnung : Bool) (leistungsende geltend : Datum) (kenntnis : Option Datum)
    (ohneVerschulden : Wertung) : Option Wertung :=
  GSVG.TraegerBeziehungen.geltendmachung181 einzelabrechnung leistungsende geltend kenntnis ohneVerschulden

/-- § 170: Sonstige Ansprüche der Träger untereinander verfallen sechs Jahre ab der letzten Leistung, soweit nichts anderes
    bestimmt ist (`sonderregel`: keine Antwort).
    @key p170/t1 -/
def rechtzeitig (sonderregel : Bool) (letzteLeistung geltend : Datum) : Option Wertung :=
  GSVG.TraegerBeziehungen.rechtzeitig182 sonderregel letzteLeistung geltend

theorem bsvg_traeger_fristen :
    ersatzOhneArbeitsunfall 500 300 = 300 ∧ ersatzOhneArbeitsunfall 200 300 = 200 ∧ pauschaleBemessungsjahr 2027 = 2025 ∧
    geltendmachung false ⟨2027, 1, 15⟩ ⟨2028, 1, 1⟩ none nein = none ∧
    geltendmachung true ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ none nein = some ja ∧
    geltendmachung true ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ none nein = some nein ∧
    rechtzeitig false ⟨2021, 7, 15⟩ ⟨2027, 7, 15⟩ = some ja ∧ rechtzeitig false ⟨2021, 7, 15⟩ ⟨2027, 7, 16⟩ = some nein ∧
    rechtzeitig true ⟨2021, 7, 15⟩ ⟨2027, 7, 15⟩ = none := by decide +kernel

/-! ## § 171: Verwaltungshilfe -/

/-- § 171 Abs 1 Satz 1: Unterstützungspflicht der Träger untereinander.
    @key p171/abs1/satz1 -/
def ersuchenZuEntsprechen (zurAufgabenerfuellung inZustaendigkeit : Bool) : Wertung :=
  GSVG.TraegerBeziehungen.ersuchenZuEntsprechen183 zurAufgabenerfuellung inZustaendigkeit

/-- § 171 Abs 1 Satz 2: Die Hilfepflicht umfasst die automationsunterstützte Datenübermittlung.
    @key p171/abs1/satz2 -/
def datenumfasst (z : Zweck) : Wertung := GSVG.TraegerBeziehungen.datenumfasst183 z

/-- § 171 Abs 2: Die Pensionsversicherung ist zu benachrichtigen, wenn die Unfallversicherung einem Pensionsbezieher Rente oder
    Anstaltspflege gewährt oder sich daran etwas ändert.
    @key p171/abs2 -/
def pvZuBenachrichtigen (beziehtPension renteOderAnstaltspflege aenderung : Bool) : Bool :=
  GSVG.TraegerBeziehungen.pvZuBenachrichtigen183 beziehtPension renteOderAnstaltspflege aenderung

theorem bsvg_traeger_verwaltungshilfe :
    ersuchenZuEntsprechen true true = ja ∧ ersuchenZuEntsprechen true false = offen ∧ ersuchenZuEntsprechen false true = offen ∧
    pvZuBenachrichtigen true true false = true ∧ pvZuBenachrichtigen true false true = true ∧
    pvZuBenachrichtigen false true true = false ∧ pvZuBenachrichtigen true false false = false := by decide

end AustrianLawLean.BSVG.TraegerBeziehungen
