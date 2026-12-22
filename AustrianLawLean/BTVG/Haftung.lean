import AustrianLawLean.ABGB.Verjaehrung
import AustrianLawLean.ABGB.ZessionSchuldner
import AustrianLawLean.BTVG.Ratenplan
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauträgervertrag: Verjährung der Rückforderung, Haftung bei Zahlung an Dritte, Abtretung, Verwaltungsstrafen (§§ 14 bis 17 BTVG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 14 (`NOR40097196`) ab 1. 7. 2008, § 15 (`NOR12039329`), § 16 (`NOR40119942`) ab 1. 8. 2010, § 17 (`NOR40021386`) ab 1. 1. 2002.

Gerechnet wird das Recht für Bauträgerverträge, die nach dem 30. Juni 2008 abgeschlossen werden (`BTVG.Uebergang.regime`), und für
Verwaltungsübertretungen ab dem 1. Jänner 2002 (`BTVG.Uebergang.strafrahmenAm`). Der Zinssatz (§ 14 Abs 1) und die Zinstage (mit
RS0129152) stehen in `BTVG.Ratenplan`.

Zitate:
* **§ 14 Abs 2 Satz 1 BTVG:** „Der Rückforderungsanspruch verjährt in drei Jahren.“
* **§ 14 Abs 2 Satz 2 BTVG:** „Auf ihn kann im voraus nicht wirksam verzichtet werden.“
* **§ 14 Abs 3 BTVG:** „Rückforderungsansprüche nach anderen Vorschriften bleiben unberührt.“
* **§ 15 BTVG:** „Rückforderungsansprüche des Erwerbers nach § 14 und aus anderen Rechtsgründen richten sich auch dann gegen den Bauträger, wenn der Erwerber entsprechend dem Bauträgervertrag Zahlungen an Dritte geleistet hat.“
* **§ 16 Satz 1 BTVG:** „Ist die Durchsetzung von Gewährleistungs- und Schadenersatzansprüchen auf Grund mangelhafter Leistung gegen den Bauträger durch Eröffnung des Insolvenzverfahrens über sein Vermögen oder aus anderen Gründen unmöglich oder erheblich erschwert, so kann der Erwerber die Abtretung der dem Bauträger gegen Dritte zustehenden Gewährleistungs- und Schadenersatzansprüche auf Grund mangelhafter Leistung verlangen.“
* **§ 16 Satz 2 BTVG:** „Der Rechtsübergang tritt mit dem Einlangen des auf die Abtretung gerichteten schriftlichen Verlangens des Erwerbers beim Bauträger ein; für den Dritten gelten die §§ 1395 und 1396 ABGB.“
* **§ 17 Satz 1 BTVG:** „Ein Bauträger, der“
* **§ 17 Z 1 BTVG:** „es unterläßt, einen den § 3 Abs. 1 oder § 4 Abs. 1 entsprechenden Vertrag zu errichten,“
* **§ 17 Z 2 BTVG:** „Zahlungen entgegen den Bestimmungen dieses Bundesgesetzes vereinbart, fordert oder entgegennimmt oder“
* **§ 17 Z 3 BTVG:** „es entgegen dem § 12 unterläßt, von der Vertragsschließung bis zum Ende der Sicherungspflicht (§ 7 Abs. 5) einen Treuhänder beizuziehen,“
* **§ 17 Schlussteil BTVG:** „begeht – sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung erfüllt – eine Verwaltungsübertretung und ist im Fall der Z 1 mit einer Geldstrafe bis zu 14 000 Euro, in den Fällen der Z 2 und 3 mit einer solchen bis zu 28 000 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH (`Justiz`) zu `BTVG §14` (4 Treffer), `§15` (3), `§16` (3) und `§17` (0 Treffer; das heißt nur, dass unter dieser Norm
nichts verzeichnet ist), 22. 12. 2026. VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum Suchwort ‚BTVG‘ und zur
Norm `BTVG §17`; Entscheidungstexte: VfGH 0, VwGH 9 (eine mit BTVG-Normen, Ra 2018/04/0175 zu § 2; die übrigen nicht gelesen).

* **OGH RS0132451** (8 Ob 121/18d, ECLI:AT:OGH0002:2018:RS0132451): »Der Rückforderungsanspruch verjährt gemäß § 14 Abs 2 BTVG in drei
  Jahren. Maßgeblich für den Beginn der Verjährung ist nicht die Kenntnis des Erwerbers vom Rückforderungsanspruch, sondern die objektive
  Möglichkeit zur Geltendmachung. Mangels anderer Regelung beginnt die Verjährung der Rückforderung mit der Zahlung, da jene sofort
  fällig ist.« Das Gesetz nennt den Beginn nicht; das Modell folgt dem Rechtssatz (`rueckforderungRechtzeitig`).
* **OGH RS0132452** (8 Ob 121/18d, ECLI:AT:OGH0002:2018:RS0132452): »Ein Treuhanderlag auf dem Konto des bestellten Treuhänders ist keine
  Zahlung an den Bauträger und daher zulässig. Grundsätzlich gilt der Treuhänder nicht als Dritter iSd § 15 BTVG.«
* **OGH RS0131556** (3 Ob 67/17z, ECLI:AT:OGH0002:2017:RS0131556): »§ 15 BTVG kann angesichts der Wortfolge „entsprechend dem
  Bauträgervertrag“ nur so verstanden werden, dass der Bauträger für Rückforderungsansprüche des Erwerbers aufgrund von Zahlungen an Dritte
  dann nicht haftet, wenn diese Zahlungen infolge einer eigenständigen vertraglichen Vereinbarung – hier also des Maklervertrags –
  geleistet wurden.« (`haftungBeiDrittzahlung`)
* **OGH RS0127865** (3 Ob 227/11w, ECLI:AT:OGH0002:2012:RS0127865): »Beim Forderungsübergang gemäß § 16 BTVG von Gewährleistungs- und
  Schadenersatzansprüchen des Bauträgers gegenüber einem Dritten (dem Werkunternehmer) auf den Erwerber (hier: Wohnungseigentum) behält der
  Dritte alle Einwendungen, die ihm gegen den Bauträger bis zur Verständigung entstanden sind.« (nicht als Funktion modelliert)
* **OGH RS0130784** (2 Ob 187/15m, ECLI:AT:OGH0002:2016:RS0130784): »Jeder konkrete Erwerber, der die Abtretung der Ansprüche nach § 16 BTVG
  verlangt, muss feststehen oder zumindest feststellbar sein« (nicht modelliert).
* **OGH RS0123876** (8 Ob 70/08i, ECLI:AT:OGH0002:2008:RS0123876): »Die Bestimmung des § 16 BTVG ist dahin zu verstehen, dass bloß eine Zession
  zahlungshalber angeordnet ist« (nicht modelliert).

## Befunde

* **Der Rückforderungsanspruch verjährt drei Jahre ab der Zahlung** (RS0132451), das Ende rückt von einem freien Tag auf den nächsten Werktag
  (`verjaehrung_grenze`).
* **Die Haftung für Zahlungen an Dritte setzt eine Zahlung nach dem Bauträgervertrag voraus** (`keine_haftung_eigenstaendig`).
* **Die Abtretung nach § 16 wirkt erst mit dem Einlangen des schriftlichen Verlangens** (`uebergang_mit_einlangen`).
* **Zwei Strafrahmen,** 14 000 Euro (Z 1) und 28 000 Euro (Z 2 und 3), nur subsidiär zum Strafgesetz (`strafrahmen_je_ziffer`).

## Lesarten

* **§ 14 Abs 2:** Als Verjährungsfrist gerechnet nach `ABGB.Verjaehrung.endeNach` (Jahrestag) mit Verschiebung des Endes auf den nächsten
  Werktag (RS0017550, Art 5 Fristenübereinkommen), siehe `Grundlagen.Fristende`.
* **§ 16:** ‚Unmöglich oder erheblich erschwert‘ ist Wertung, auch bei Insolvenzeröffnung; der Wortlaut verlangt die Erschwerung in beiden
  Fällen.

## Nicht modelliert

* § 14 Abs 3 (Rückforderung nach anderen Vorschriften bleibt unberührt): Vorbehalt ohne eigene Rechtsfolge.
* Die Einwendungen des Dritten (RS0127865), die Feststellbarkeit des Erwerbers (RS0130784), die Rechtsnatur der Abtretung (RS0123876).
* Das Verwaltungsstrafverfahren (VStG), die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 Abs 2 und 3, 15, 16, 17 BTVG, OGH RS0132451, RS0131556 | `verjaehrung_grenze`, `keine_haftung_eigenstaendig`, `uebergang_mit_einlangen`, `strafrahmen_je_ziffer`

namespace AustrianLawLean.BTVG.Haftung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## Verjährung und Verzicht (§ 14 Abs 2) -/

/-- § 14 Abs 2 Satz 1 mit RS0132451: Ist die Rückforderung am Tag `geltend` noch nicht verjährt? Die drei Jahre beginnen mit der Zahlung.
    ‚w‘: Wertung zur Notifikation des Karfreitags (Art 5 Fristenübereinkommen).
    @key p14/abs2/satz1
    @nicht-modelliert 10003474/p14/abs3: Vorbehalt anderer Rückforderungsansprüche, ohne eigene Rechtsfolge. -/
def rueckforderungRechtzeitig (w : Wertung) (zahlung geltend : Datum) : Wertung :=
  (Grundlagen.Fristende.Regel.zivilrecht.ende (Grundlagen.Fristende.argKalender w) (ABGB.Verjaehrung.endeNach 3 zahlung)).rechtzeitig
    geltend.toTag

/-- § 14 Abs 2: Zahlung am 3. März 2027: am 4. März 2030 (der 3. März 2030 ist ein Sonntag) noch rechtzeitig, am 5. März nicht. Zahlung am
    5. Mai 2027 (Ende Sonntag, 5. Mai 2030): am Montag, 6. Mai, rechtzeitig, am 7. Mai nicht. -/
theorem verjaehrung_grenze :
    rueckforderungRechtzeitig .offen ⟨2027, 3, 3⟩ ⟨2030, 3, 4⟩ = .ja ∧
    rueckforderungRechtzeitig .offen ⟨2027, 3, 3⟩ ⟨2030, 3, 5⟩ = .nein ∧
    rueckforderungRechtzeitig .offen ⟨2027, 5, 5⟩ ⟨2030, 5, 6⟩ = .ja ∧
    rueckforderungRechtzeitig .offen ⟨2027, 5, 5⟩ ⟨2030, 5, 7⟩ = .nein := by decide

/-- § 14 Abs 2 Satz 2: Auf den Rückforderungsanspruch kann im Voraus nicht wirksam verzichtet werden (`some false`); zum nachträglichen
    Verzicht sagt der Satz nichts (`none`).
    @key p14/abs2/satz2 -/
def verzichtWirksam (imVoraus : Bool) : Option Bool := if imVoraus then some false else none

/-- § 14 Abs 2 Satz 2: nur der Verzicht im Voraus ist geregelt. -/
theorem verzicht_im_voraus : verzichtWirksam true = some false ∧ verzichtWirksam false = none := by decide

/-! ## Zahlung an Dritte (§ 15) -/

/-- Worauf die Zahlung an den Dritten beruht. -/
inductive Zahlungsgrund where
  /-- „entsprechend dem Bauträgervertrag“. -/
  | bautraegervertrag
  /-- Eigenständige vertragliche Vereinbarung (etwa Maklervertrag, RS0131556). -/
  | eigenstaendigeVereinbarung
  deriving DecidableEq, Repr

/-- § 15 mit RS0131556: Richtet sich der Rückforderungsanspruch auch gegen den Bauträger, wenn an Dritte gezahlt wurde?
    @key p15 -/
def haftungBeiDrittzahlung : Zahlungsgrund → Bool
  | .bautraegervertrag => true
  | .eigenstaendigeVereinbarung => false

/-- **Rechtsprechungssatz (OGH RS0131556, ECLI:AT:OGH0002:2017:RS0131556):** Zahlungen auf eine eigenständige Vereinbarung lösen die
    Haftung nach § 15 nicht aus. -/
theorem keine_haftung_eigenstaendig :
    haftungBeiDrittzahlung .bautraegervertrag = true ∧ haftungBeiDrittzahlung .eigenstaendigeVereinbarung = false := by decide

/-! ## Abtretung (§ 16) -/

/-- § 16: Verlangen auf Abtretung. -/
structure Abtretungsverlangen where
  /-- Durchsetzung gegen den Bauträger „unmöglich oder erheblich erschwert“ (Insolvenz oder andere Gründe; Wertung). -/
  erschwert : Wertung
  /-- Das Verlangen ist schriftlich. -/
  schriftlich : Bool
  /-- Tag des Einlangens beim Bauträger; `none`: nicht eingelangt. -/
  eingelangt : Option Nat
  deriving DecidableEq, Repr

/-- § 16 Satz 1 und 2: Sind die Ansprüche am Tag `tag` auf den Erwerber übergegangen? Nur mit schriftlichem Verlangen, das beim
    Bauträger eingelangt ist, ab diesem Tag; dann nach der Wertung zur Erschwerung.
    @key p16/t1/satz1
    @key p16/t1/satz2 -/
def uebergegangen (v : Abtretungsverlangen) (tag : Nat) : Wertung :=
  match v.eingelangt with
  | none => .nein
  | some e => if v.schriftlich && decide (e ≤ tag) then v.erschwert else .nein

/-- Erschwert, schriftlich, Einlangen am Tag 10. -/
def musterVerlangen : Abtretungsverlangen := { erschwert := .ja, schriftlich := true, eingelangt := some 10 }

/-- § 16 Satz 2: Übergang mit dem Einlangen (Tag 10 schon, Tag 9 noch nicht); mündlich nie; offene Erschwerung bleibt offen. -/
theorem uebergang_mit_einlangen :
    uebergegangen musterVerlangen 10 = .ja ∧ uebergegangen musterVerlangen 9 = .nein ∧
    uebergegangen { musterVerlangen with schriftlich := false } 20 = .nein ∧
    uebergegangen { musterVerlangen with eingelangt := none } 20 = .nein ∧
    uebergegangen { musterVerlangen with erschwert := .offen } 20 = .offen := by decide

/-- § 16 Satz 2 mit §§ 1395, 1396 ABGB: Kann der Dritte noch befreiend an den Bauträger leisten? `bekannt`: Ist ihm der Erwerber als
    Übernehmer bekannt? Ein Zessionsverbot spielt für den gesetzlichen Übergang keine Rolle.
    @key p16/t1/satz2 -/
def drittBefreit (l : ABGB.ZessionSchuldner.LesartBekanntmachung) (bekannt : Wertung) : Option Bool :=
  ABGB.ZessionSchuldner.befreiendLeisten l bekannt .nichtVerbindlich .keines

/-- Solange der Dritte den Erwerber nicht kennt, befreit die Leistung an den Bauträger, nach der Bekanntmachung nicht mehr (§§ 1395,
    1396 ABGB). -/
theorem dritter_bis_bekanntmachung (l : ABGB.ZessionSchuldner.LesartBekanntmachung) :
    drittBefreit l .nein = some true ∧ drittBefreit l .ja = some false := by cases l <;> decide

/-! ## Verwaltungsstrafen (§ 17) -/

/-- § 17 Z 1 bis 3. -/
inductive Tatbestand where
  /-- Z 1: kein den § 3 Abs 1 oder § 4 Abs 1 entsprechender Vertrag errichtet. -/
  | keinVertrag
  /-- Z 2: Zahlungen entgegen dem Gesetz vereinbart, gefordert oder entgegengenommen. -/
  | unzulaessigeZahlungen
  /-- Z 3: kein Treuhänder von der Vertragsschließung bis zum Ende der Sicherungspflicht beigezogen. -/
  | keinTreuhaender
  deriving DecidableEq, Repr

/-- § 17 Schlussteil: Höchststrafe in Euro; Z 1 14 000, Z 2 und 3 28 000 (Fassung ab 1. 1. 2002).
    @key p17/z1
    @key p17/z2
    @key p17/z3 -/
def hoechststrafeEuro : Tatbestand → Nat
  | .keinVertrag => 14000
  | _ => 28000

/-- § 17: die beiden Strafrahmen. -/
theorem strafrahmen_je_ziffer :
    hoechststrafeEuro .keinVertrag = 14000 ∧ hoechststrafeEuro .unzulaessigeZahlungen = 28000 ∧
    hoechststrafeEuro .keinTreuhaender = 28000 := by decide

/-- § 17 Schlussteil: „sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung erfüllt“: Verwaltungsübertretung mit
    Höchststrafe, keine bei gerichtlicher Strafbarkeit, offen, solange diese offen ist.
    @key p17/t1/satz1
    @key p17/s1 -/
def verwaltungsstrafeHoechstens (t : Tatbestand) (gerichtlichStrafbar : Wertung) : Option (Option Nat) :=
  match gerichtlichStrafbar with
  | .ja => some none
  | .nein => some (some (hoechststrafeEuro t))
  | .offen => none

/-- § 17: gerichtlich strafbar nimmt die Verwaltungsstrafe weg (`some none`), offen bleibt offen (`none`). -/
theorem subsidiaritaet :
    verwaltungsstrafeHoechstens .keinVertrag .nein = some (some 14000) ∧
    verwaltungsstrafeHoechstens .keinTreuhaender .ja = some none ∧
    verwaltungsstrafeHoechstens .unzulaessigeZahlungen .offen = none := by decide

end AustrianLawLean.BTVG.Haftung
