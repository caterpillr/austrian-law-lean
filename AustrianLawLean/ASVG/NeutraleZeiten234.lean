import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Neutrale Zeiten und Wartezeit als Voraussetzung (§§ 234 und 235 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 234 (`NOR40178780`), § 235
(`NOR40110542`).

Zitate:
* **§ 234 Abs 1 Z 1 ASVG:** „die Zeit zwischen dem Eintritt des Versicherungsfalles, wenn jedoch der Antrag auf eine Leistung
  nach § 223 Abs. 1 Z. 1 oder 2 erst nach Eintritt des Versicherungsfalles gestellt wird, zwischen dem Zeitpunkt der
  Antragstellung und dem Stichtag (§ 223 Abs. 2);“
* **§ 234 Abs 2 ASVG:** „Nach dem 31. Dezember 1970 gelegene Zeiten der im Abs. 1 Z. 6 lit. b bezeichneten Art sind nur bis zum
  Höchstausmaß von 60 Monaten als neutrale Zeiten anzusehen.“
* **§ 234 Abs 3 Satz 2 ASVG:** „Neutraler Monat ist jeder Kalendermonat, in dem mindestens 15 Tage neutraler Zeiten liegen und
  der nicht Versicherungsmonat ist.“
* **§ 235 Abs 1 ASVG:** „Der Anspruch auf jede der im § 222 Abs. 1 und 2 angeführten Leistungen mit Ausnahme der Abfindung nach
  § 269 Abs. 1 Z 1 ist – abgesehen von den in den Abschnitten II bis IV festgesetzten besonderen Voraussetzungen – an die
  allgemeine Voraussetzung geknüpft, daß die Wartezeit durch Versicherungsmonate im Sinne des Abs. 2 erfüllt ist (§ 236).“
* **§ 235 Abs 2 ASVG:** „Für die Wartezeit sind die Versicherungsmonate aller Zweige der Pensionsversicherung, ausgenommen Zeiten
  einer Selbstversicherung nach § 16a, soweit sie zwölf Versicherungsmonate überschreiten, bei der Knappschaftspension und dem
  Knappschaftssold jedoch nur die Versicherungsmonate der knappschaftlichen Pensionsversicherung zu berücksichtigen.“
* **§ 235 Abs 3 lit a ASVG:** „der Versicherungsfall die Folge eines Arbeitsunfalles (§§ 175 und 176 dieses Bundesgesetzes,
  §§ 148c und 148d BSVG, §§ 90 und 91 B-KUVG) oder einer Berufskrankheit (§ 177 dieses Bundesgesetzes, § 148e BSVG,
  § 92 B-KUVG) ist, der (die) bei einem in der Pensionsversicherung nach diesem oder einem anderen Bundesgesetz
  Pflichtversicherten oder bei einem nach § 19a Selbstversicherten eingetreten ist, oder (Anm.: lit. b aufgehoben durch BGBl. I
  Nr. 138/1998)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §234‘: 14, ‚ASVG §235‘: 18 Treffer, je zehn gelesen). VwGH und VfGH nicht
abgefragt.
* **OGH RS0109687** (`ECLI:AT:OGH0002:1998:RS0109687`): »Nur die in § 234 ASVG angeführten Zeiten sind als neutral zu werten; es
  handelt sich dabei um eine taxative Aufzählung«.
* **OGH RS0085530** (`ECLI:AT:OGH0002:1992:RS0085530`): »§ 234 Abs 1 ASVG bezieht sich - wenn der Antrag auf eine Leistung nach
  § 223 Abs 1 Z 1 oder 2 erst nach Eintritt des Versicherungsfalles gestellt wurde - nur auf die Zeit zwischen dem Zeitpunkt der
  Antragstellung und dem Stichtag.«
* **OGH RS0128755** (`ECLI:AT:OGH0002:2013:RS0128755`): Zeiten der Urlaubsersatzleistung sind nicht neutral.
* **OGH RS0107670** (`ECLI:AT:OGH0002:1997:RS0107670`): Eine deutsche Unfallrente ist nicht die Versehrtenrente der Z 2 lit b.
* **OGH RS0119269** (`ECLI:AT:OGH0002:2004:RS0119269`): Ausländische Beschäftigungszeiten sind nur bei zwischenstaatlicher Regelung
  neutral.
* **OGH RS0084836** (`ECLI:AT:OGH0002:1993:RS0084836`): »Voraussetzung für den Entfall der Wartezeit gemäß § 235 Abs 3 lit a ASVG
  ist, daß die Invalidität, wenn schon nicht die ausschließliche, so doch die wesentliche Folge des Arbeitsunfalles ist.«
* **OGH RS0126135** (`ECLI:AT:OGH0002:2010:RS0126135`): »Voraussetzung für die Anwendung dieser Bestimmung ist jedoch nach dem
  völlig eindeutigen Gesetzeswortlaut, dass der Leistungswerber im Zeitpunkt des Arbeitsunfalls oder der Berufskrankheit in der
  Pensionsversicherung pflicht- oder selbstversichert war.«
* **OGH RS0126136** (`ECLI:AT:OGH0002:2010:RS0126136`): Arbeitsunfälle von Strafgefangenen nach § 76 StVG fallen nicht darunter.

## Befunde

* Nach einem Arbeitsunfall braucht es für Invalidität, Berufsunfähigkeit oder Tod keine Wartezeit, wenn man damals in der
  Pensionsversicherung pflichtversichert (oder nach § 19a selbstversichert) war und der Unfall wesentliche Ursache ist. Das gilt
  nicht für die Alterspension (`asvg_wartezeit_entfaellt_unfall`).

## Annahmen

* § 234 für Stichtage ab 1. Jänner 2016, § 235 ab 1. August 2009; davor `offen`.
* ‚Folge‘ des Arbeitsunfalls meint die wesentliche Folge (RS0084836); ob sie vorliegt, ist eine Wertung.

## Nicht modelliert

@nicht-modelliert p234/abs1/z8: rentenversicherungsfreie Beschäftigungen 1939 bis 1955 (alte Zeiten)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 234, 235 ASVG (neutrale Zeiten, Wartezeit), OGH RS0109687, RS0126135 | `asvg_wartezeit_entfaellt_unfall`, `asvg_neutraler_monat`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.NeutraleZeiten234

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)

/-! ## § 234: neutrale Zeiten -/

/-- § 234 Abs 1 Z 1: von welchem Tag bis zum Stichtag die Zeit neutral ist. Ist der Antrag (bei Alter oder geminderter
Arbeitsfähigkeit) erst nach dem Versicherungsfall gestellt, ab dem Antrag, sonst ab dem Versicherungsfall.

    @key p234/abs1/z1 -/
def neutralNachFall (antragsleistung : Bool) (versicherungsfall antrag stichtag : Datum) : Datum × Datum :=
  if antragsleistung && versicherungsfall.lt antrag then (antrag, stichtag) else (versicherungsfall, stichtag)

/-- § 234 Abs 1 Z 2 lit a bis c: welcher bescheidmäßige Anspruch. -/
inductive Anspruch234 where
  /-- lit a: Alterspension oder Pension wegen geminderter Arbeitsfähigkeit oder Erwerbsunfähigkeit. -/
  | pension
  /-- lit b: Versehrtenrente mit dieser Erwerbsfähigkeitseinbuße in Prozent. -/
  | versehrtenrente (prozent : Nat)
  /-- lit c: Beschädigtenrente nach Kriegsopfer-, Heeresversorgungs- oder Opferfürsorgerecht. -/
  | beschaedigtenrente (prozent : Nat)

/-- § 234 Abs 1 Z 2: Macht der zuerkannte Anspruch die Zeit neutral? Der Ausschluss bei Ruhen wegen Haft trifft nur lit a und b.

    @key p234/abs1/z2 -/
def anspruchNeutralisiert : Anspruch234 → Bool → Bool
  | .pension, ruhteWegenHaft => !ruhteWegenHaft
  | .versehrtenrente p, ruhteWegenHaft => decide (50 ≤ p) && !ruhteWegenHaft
  | .beschaedigtenrente p, _ => decide (70 ≤ p)

/-- § 234 Abs 1 Z 6 lit b: Grund, aus dem keine Geldleistung bezogen wurde. -/
inductive AusschlussGrund where
  | arbeitsunwilligkeit
  | aufloesungDurchEigenesVerschulden
  | freiwilligeLoesungOhneGrund
  | kontrollmeldungUnterlassen
  | anderer
  deriving DecidableEq

/-- Die übrigen Arten neutraler Zeiten des § 234 Abs 1 (Z 3 bis 6, 9 bis 11). -/
inductive NeutralArt where
  /-- Z 3: zwischen Erfüllung der Voraussetzungen für die Alterspension und dem Antrag. -/
  | wartenMitAntrag
  /-- Z 4: Dienst nach § 228 Abs 1 Z 1 lit a und b, nur für österreichische Staatsbürger am Stichtag. -/
  | dienst228 (staatsbuergerAmStichtag : Bool)
  /-- Z 5: Krankengeld, Wochengeld, Rehabilitationsgeld, Anstaltspflege, Kur, Arbeitsunfähigkeit Arbeitsloser. -/
  | krankengeldUndCo
  /-- Z 6 lit a: Geldleistung aus der Arbeitslosenversicherung wegen Arbeitslosigkeit. -/
  | arbeitslosengeld
  /-- Z 6 lit b: als arbeitslos gemeldet, vom Bezug aus `grund` ausgeschlossen. -/
  | arbeitslosGemeldet (grund : AusschlussGrund)
  /-- Z 9: Haft nach Einstellung, Freispruch oder weggefallener Strafbarkeit (Voraussetzungen der Ziffer). -/
  | haft (voraussetzungenZ9 : Wertung)
  /-- Z 10: Urlaub gegen Entfall des Entgelts nach Mutterschutzrecht. -/
  | mutterschutzUrlaub
  /-- Z 11: Zeiten, in denen § 18a Abs 1 zur Selbstversicherung berechtigt hätte. -/
  | pflege18a (berechtigt : Wertung)

/-- § 234 Abs 1: Ist die Art eine der neutralen? Die Aufzählung ist abschließend (RS0109687). -/
def artNeutral : NeutralArt → Wertung
  | .wartenMitAntrag => ja
  | .dienst228 sb => ofBool sb
  | .krankengeldUndCo => ja
  | .arbeitslosengeld => ja
  | .arbeitslosGemeldet g => ofBool (g == .anderer)
  | .haft w => w
  | .mutterschutzUrlaub => ja
  | .pflege18a w => w

/-- § 234 Abs 1 Einleitung: neutral ist eine solche Zeit nur, wenn sie nicht Versicherungszeit ist.

    @key p234/abs1/satz1
    @key p234/abs1/z3
    @key p234/abs1/z4
    @key p234/abs1/z5
    @key p234/abs1/z6
    @key p234/abs1/z9
    @key p234/abs1/z10
    @key p234/abs1/z11 -/
def neutral (stichtag : Datum) (art : NeutralArt) (versicherungszeit : Bool) : Wertung :=
  seit ⟨2016, 1, 1⟩ stichtag (und (ofBool (!versicherungszeit)) (artNeutral art))

/-- § 234 Abs 2: Monate der Arbeitslosmeldung ohne Geldleistung nach 1970 zählen höchstens 60 Monate.

    @key p234/abs2 -/
def arbeitslosMonateHoechstens (monate : Nat) : Nat := min monate 60

/-- § 234 Abs 3: neutraler Monat: mindestens 15 Tage neutraler Zeiten (deckende einfach) und kein Versicherungsmonat.

    @key p234/abs3/satz1
    @key p234/abs3/satz2
    @key p234/abs3/satz3 -/
def neutralerMonat (tageNeutralOhneDoppelte : Nat) (versicherungsmonat : Bool) : Bool :=
  decide (15 ≤ tageNeutralOhneDoppelte) && !versicherungsmonat

/-! ## § 235: die Wartezeit als Voraussetzung -/

/-- Die Leistung, um die es geht. -/
inductive Leistung where
  | alterspension
  | geminderteArbeitsfaehigkeit
  | hinterbliebene
  /-- Abfindung nach § 269 Abs 1 Z 1. -/
  | abfindung269Z1
  | knappschaftssold
  | knappschaftspension
  deriving DecidableEq

/-- § 235 Abs 1: Braucht die Leistung die Wartezeit?

    @key p235/abs1 -/
def brauchtWartezeit (l : Leistung) : Bool := l != .abfindung269Z1

/-- § 235 Abs 2: die für die Wartezeit zu berücksichtigenden Versicherungsmonate. `alle`: aller Zweige; `davonSelbst16a`: darin
Monate der Selbstversicherung nach § 16a; `knappschaftlich`: Monate der knappschaftlichen Versicherung.

    @key p235/abs2 -/
def monateFuerWartezeit (l : Leistung) (alle davonSelbst16a knappschaftlich : Nat) : Nat :=
  if l = .knappschaftssold ∨ l = .knappschaftspension then knappschaftlich
  else alle - (davonSelbst16a - 12)

/-- § 235 Abs 3: Entfällt die Wartezeit? Nur bei geminderter Arbeitsfähigkeit oder Tod, als wesentliche Folge eines
Arbeitsunfalls oder einer Berufskrankheit, die eine Pflichtversicherte (oder nach § 19a Selbstversicherte) traf, oder einer
anerkannten Dienstbeschädigung Präsenz- oder Ausbildungsdienst Leistender. Die Knappschaftspension fällt unter die geminderte
Arbeitsfähigkeit.

    @key p235/abs3/satz1
    @key p235/abs3/lita
    @key p235/abs3/litc -/
def wartezeitEntfaellt (stichtag : Datum) (l : Leistung) (folgeUnfallOderBK versichertBeimUnfall dienstbeschaedigung : Wertung) : Wertung :=
  seit ⟨2009, 8, 1⟩ stichtag
    (if l = .geminderteArbeitsfaehigkeit ∨ l = .hinterbliebene ∨ l = .knappschaftspension then
      oder (und folgeUnfallOderBK versichertBeimUnfall) dienstbeschaedigung
     else nein)

/-! ## Sätze -/

/-- Antrag nach Eintritt: neutral ab dem Antrag; sonst ab dem Versicherungsfall. -/
theorem asvg_neutral_nach_fall :
    neutralNachFall true ⟨2025, 1, 10⟩ ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ = (⟨2026, 3, 5⟩, ⟨2026, 4, 1⟩) ∧
    neutralNachFall false ⟨2026, 3, 5⟩ ⟨2026, 3, 20⟩ ⟨2026, 4, 1⟩ = (⟨2026, 3, 5⟩, ⟨2026, 4, 1⟩) ∧
    neutralNachFall true ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ ⟨2026, 4, 1⟩ = (⟨2026, 3, 5⟩, ⟨2026, 4, 1⟩) := by decide

/-- Versehrtenrente ab 50, Beschädigtenrente ab 70 Prozent; Ruhen wegen Haft nimmt die Neutralität, nicht bei lit c. -/
theorem asvg_neutral_anspruch :
    anspruchNeutralisiert .pension false = true ∧ anspruchNeutralisiert .pension true = false ∧
    anspruchNeutralisiert (.versehrtenrente 50) false = true ∧ anspruchNeutralisiert (.versehrtenrente 49) false = false ∧
    anspruchNeutralisiert (.versehrtenrente 80) true = false ∧
    anspruchNeutralisiert (.beschaedigtenrente 70) true = true ∧ anspruchNeutralisiert (.beschaedigtenrente 69) false = false := by
  decide

/-- Versicherungszeiten sind nie neutral; Ausschluss vom Bezug wegen Arbeitsunwilligkeit macht nicht neutral. -/
theorem asvg_neutrale_arten :
    neutral ⟨2027, 1, 1⟩ .krankengeldUndCo false = ja ∧ neutral ⟨2027, 1, 1⟩ .krankengeldUndCo true = nein ∧
    neutral ⟨2027, 1, 1⟩ .arbeitslosengeld false = ja ∧ neutral ⟨2027, 1, 1⟩ (.arbeitslosGemeldet .anderer) false = ja ∧
    neutral ⟨2027, 1, 1⟩ (.arbeitslosGemeldet .arbeitsunwilligkeit) false = nein ∧
    neutral ⟨2027, 1, 1⟩ (.arbeitslosGemeldet .kontrollmeldungUnterlassen) false = nein ∧
    neutral ⟨2027, 1, 1⟩ (.dienst228 false) false = nein ∧ neutral ⟨2027, 1, 1⟩ (.dienst228 true) false = ja ∧
    neutral ⟨2027, 1, 1⟩ (.haft offen) false = offen ∧ neutral ⟨2027, 1, 1⟩ (.pflege18a nein) false = nein ∧
    neutral ⟨2027, 1, 1⟩ .wartenMitAntrag false = ja ∧ neutral ⟨2027, 1, 1⟩ .mutterschutzUrlaub false = ja ∧
    neutral ⟨2015, 12, 31⟩ .krankengeldUndCo false = offen := by decide

theorem asvg_neutraler_monat :
    neutralerMonat 15 false = true ∧ neutralerMonat 14 false = false ∧ neutralerMonat 31 true = false ∧
    arbeitslosMonateHoechstens 75 = 60 ∧ arbeitslosMonateHoechstens 59 = 59 := by decide

/-- Selbstversicherung nach § 16a zählt höchstens zwölf Monate; Knappschaftsleistungen nur knappschaftliche Monate. -/
theorem asvg_wartezeit_monate :
    monateFuerWartezeit .alterspension 100 12 7 = 100 ∧ monateFuerWartezeit .alterspension 100 20 7 = 92 ∧
    monateFuerWartezeit .hinterbliebene 100 0 7 = 100 ∧ monateFuerWartezeit .knappschaftssold 100 20 7 = 7 ∧
    monateFuerWartezeit .knappschaftspension 100 20 7 = 7 ∧ brauchtWartezeit .alterspension = true ∧
    brauchtWartezeit .abfindung269Z1 = false := by decide

/-- Nach Arbeitsunfall entfällt die Wartezeit für Invalidität und Tod, wenn man damals versichert war, nie für die Alterspension. -/
theorem asvg_wartezeit_entfaellt_unfall :
    wartezeitEntfaellt ⟨2027, 1, 1⟩ .geminderteArbeitsfaehigkeit ja ja nein = ja ∧
    wartezeitEntfaellt ⟨2027, 1, 1⟩ .geminderteArbeitsfaehigkeit ja nein nein = nein ∧
    wartezeitEntfaellt ⟨2027, 1, 1⟩ .geminderteArbeitsfaehigkeit offen ja nein = offen ∧
    wartezeitEntfaellt ⟨2027, 1, 1⟩ .hinterbliebene nein nein ja = ja ∧
    wartezeitEntfaellt ⟨2027, 1, 1⟩ .knappschaftspension ja ja nein = ja ∧
    wartezeitEntfaellt ⟨2027, 1, 1⟩ .alterspension ja ja ja = nein ∧
    wartezeitEntfaellt ⟨2009, 7, 31⟩ .hinterbliebene ja ja ja = offen := by decide

/-- § 234 wird ab Stichtag 1. Jänner 2016, der Entfall der Wartezeit ab 1. August 2009 gerechnet. -/
theorem asvg_neutral_fassungen :
    neutral ⟨2016, 1, 1⟩ .krankengeldUndCo false = ja ∧ neutral ⟨2015, 12, 31⟩ .krankengeldUndCo false = offen ∧
    wartezeitEntfaellt ⟨2009, 8, 1⟩ .hinterbliebene ja ja ja = ja ∧
    wartezeitEntfaellt ⟨2009, 7, 31⟩ .hinterbliebene ja ja ja = offen := by decide

end AustrianLawLean.ASVG.NeutraleZeiten234
