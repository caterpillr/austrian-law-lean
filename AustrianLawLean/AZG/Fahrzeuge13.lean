import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StVO.Geltungsbereich

/-!
# Welches Regelwerk gilt am Steuer? (§§ 13, 13a, 15e AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 13 (`NOR40280410`),
§ 13a (`NOR40166332`), § 15e (`NOR40166344`).

Die geltende Fassung des § 13 gilt ab 1. Juli 2026 (§ 34 Abs 38: lit a). Zum Vergleich gelesen: die Fassungen vom 1. Juli 2016
und vom 30. Juni 2026; beide kannten die Grenze von 2,5 Tonnen nicht. Vor dem 15. Juni 2016 ist die
Einordnung `offen`, weil die ältere Fassung nicht gelesen ist. Alles hier gilt nur für Arbeitnehmerinnen und Arbeitnehmer ab 18
Jahren (§ 1 AZG, Modul `AZG.Geltungsbereich1`); unter 18 gilt das KJBG.

Zitate:
* **§ 13 AZG:**
  * § 13 Abs 1 Satz 1: „Im Sinne dieses Bundesgesetzes ist“
  * § 13 Abs 1 Z 1: „eine öffentliche Straße eine Straße mit öffentlichem Verkehr im Sinne des § 1 Abs. 1 der Straßenverkehrsordnung 1960, BGBl. Nr. 159;“
  * § 13 Abs 1 Z 2 Satz 1: „ein VO-Fahrzeug ein Kraftfahrzeug, das entweder“
  * § 13 Abs 1 Z 2 lit a Satz 1: „zur Güterbeförderung dient und dessen zulässiges Gesamtgewicht, einschließlich Anhänger oder Sattelanhänger,“
  * § 13 Abs 1 Z 2 lit a lit aa: „3,5 Tonnen übersteigt oder“
  * § 13 Abs 1 Z 2 lit a lit bb: „2,5 Tonnen übersteigt und höchstens 3,5 Tonnen beträgt und das bei grenzüberschreitenden Güterbeförderungen oder bei Kabotagebeförderungen eingesetzt wird, oder“
  * § 13 Abs 1 Z 2 lit b: „zur Personenbeförderung dient und nach seiner Bauart und Ausstattung geeignet und dazu bestimmt ist, mehr als neun Personen einschließlich des Fahrers zu befördern,“
  * § 13 Abs 1 Z 2 Schlussteil: „und das weder unter eine Ausnahme des Artikels 3 der Verordnung (EG) Nr. 561/2006 fällt noch aufgrund einer Verordnung gemäß § 15e Abs. 1 zur Gänze von der Anwendung der Verordnungen (EU) Nr. 165/2014 und (EG) Nr. 561/2006 freigestellt ist;“
  * § 13 Abs 1 Z 3: „ein sonstiges Fahrzeug jedes Kraftfahrzeug, das nicht unter die Z 2 fällt;“
  * § 13 Abs 1 Z 4: „ein analoges Kontrollgerät ein analoger Fahrtenschreiber im Sinne von Art. 2 Abs. 2 lit. g der Verordnung (EU) Nr. 165/2014;“
  * § 13 Abs 1 Z 5: „ein digitales Kontrollgerät ein digitaler Fahrtenschreiber im Sinne von Art. 2 Abs. 2 lit. h der Verordnung (EU) Nr. 165/2014;“
  * § 13 Abs 1 Z 6: „ein regionaler Kraftfahrlinienverkehr ein Kraftfahrlinienverkehr mit einer Linienstrecke von nicht mehr als 50 km.“
  * § 13 Abs 2: „Soweit in diesem Bundesgesetz auf die Verordnung (EG) Nr. 561/2006 verwiesen wird, ist dies ein Verweis auf die Verordnung (EG) Nr. 561/2006 über die Harmonisierung bestimmter Sozialvorschriften im Straßenverkehr, ABl. Nr. L 102 vom 11.04.2006 S. 1, in der jeweils geltenden Fassung.“
  * § 13 Abs 3: „Soweit in diesem Bundesgesetz auf die Verordnung (EU) Nr. 165/2014 verwiesen wird, ist dies ein Verweis auf die Verordnung (EU) Nr. 165/2014 über den Fahrtenschreiber im Straßenverkehr, ABl. Nr. L 60 vom 28.2.2014 S. 1, in der jeweils geltenden Fassung.“
  * § 13 Abs 4: „Soweit in diesem Bundesgesetz auf den Anhang III der Richtlinie 2006/22/EG verwiesen wird, ist dies ein Verweis auf die Richtlinie 2006/22/EG des Europäischen Parlaments und des Rates vom 15. März 2006 über die Mindestbedingungen für die Durchführung der Verordnungen (EWG) Nr. 3820/85 und (EWG) Nr. 3821/85 des Rates über Sozialvorschriften für Tätigkeiten im Kraftverkehr (ABl. Nr. L 102 vom 11.4.2006, S. 35), zuletzt geändert durch die Delegierte Richtlinie (EU) 2024/846, ABl. Nr. L vom 31.5.2024, S. 1.“
* **§ 13a AZG:**
  * § 13a Abs 1: „Für die Beschäftigung von Lenkern von Kraftfahrzeugen auf öffentlichen Straßen gelten die Bestimmungen der Abschnitte 2 bis 3a mit den in den §§ 13b bis 17c genannten Abweichungen.“
  * § 13a Abs 2: „Für das Lenken von VO-Fahrzeugen gelten Vorschriften nach Maßgabe der Verordnung (EG) Nr. 561/2006 auch auf solchen Fahrtstrecken auf öffentlichen Straßen, die nicht unter Art. 2 Abs. 2 dieser Verordnung fallen.“
  * § 13a Abs 3: „Die §§ 14a bis 15d sind nur auf das Lenken sonstiger Fahrzeuge anzuwenden.“
  * § 13a Abs 4: „Für Lenkerinnen und Lenker von Oberleitungsomnibussen gemäß § 5 Eisenbahngesetz ist der Abschnitt 4 nicht anzuwenden, soweit § 18a nichts anderes bestimmt.“
* **§ 15e AZG:**
  * § 15e Abs 1 Satz 1: „Durch Verordnung können Abweichungen von den Bestimmungen der §§ 12, 13b bis 15b, 17 und 17a oder von den Verordnungen (EU) Nr. 165/2014 und (EG) Nr. 561/2006 für die jeweils erfassten Fahrzeuge zugelassen werden.“
  * § 15e Abs 1 Satz 2: „Solche Verordnungen dürfen nur für den innerstaatlichen Straßenverkehr und nur für die in Art. 3 oder Art. 13 der Verordnung (EG) Nr. 561/2006 genannten Kraftfahrzeuge erlassen werden, wenn“
  * § 15e Abs 1 Z 1: „diese Abweichungen wegen der Art der Beförderung notwendig sind, und“
  * § 15e Abs 1 Z 2: „die Erholung der Lenker nicht beeinträchtigt wird.“
  * § 15e Abs 2: „Soweit die Bundesregierung zum Abschluss von Regierungsübereinkommen gemäß Art. 66 Abs. 2 B-VG, ermächtigt ist, können auch für den grenzüberschreitenden Straßenverkehr Abweichungen gemäß Abs. 1 zugelassen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz (Norm ‚AZG §13‘ 1 Treffer, ‚§13a‘ 0, ‚§15e‘ 0), VwGH (‚AZG §13‘ 1 Treffer). Keine Entscheidung zur
Abgrenzung der Fahrzeuge in der geltenden Fassung. Der OGH-Rechtssatz RS0107832 (60-Stunden-Woche als Normalarbeitszeit) betrifft die
Normalarbeitszeit, nicht die Einordnung. Andere Zitierweisen wurden nicht gesucht.

## Spannungen

**Wortlautfragen.**
* § 13 Abs 1 Z 2 lit a lit bb verlangt, dass das Fahrzeug ‚bei grenzüberschreitenden Güterbeförderungen oder bei Kabotagebeförderungen
  eingesetzt wird‘. Ob ein Lieferwagen, der nur manchmal ins Ausland fährt, auch auf Fahrten im Inland ein VO-Fahrzeug ist, sagt der
  Satz nicht; die Eingabe nennt den Einsatz der jeweiligen Beförderung.
* Die Ausnahmen des Art 3 der VO (EG) Nr. 561/2006 werden außer lit a (Linienverkehr bis 50 km) nicht einzeln nachgebildet, sondern als
  eine Eingabe geführt.

## Befunde

* **Befund:** Der Linienverkehr mit höchstens 50 km Linienstrecke ist nie ein VO-Fahrzeug, sondern ein sonstiges
  (`azg_regionallinie_ist_sonstig`).
* **Befund:** Die Grenze von 2,5 Tonnen gilt erst seit 1. Juli 2026 und nur bei grenzüberschreitendem Einsatz oder Kabotage
  (`azg_lieferwagen_grenzen`).
* **Befund:** Die §§ 14a bis 15d gelten nur für sonstige Fahrzeuge, also nicht für große Lkw und Busse (`azg_abschnitte_je_fahrzeug`).

**Annahmen:** Gewicht in Kilogramm (zulässiges Gesamtgewicht samt Anhänger), Plätze einschließlich des Fahrers, Linienstrecke in
Kilometern.

## Nicht modelliert

* @nicht-modelliert p13/abs1/satz1: Einleitungssatz der Begriffe.
* @nicht-modelliert p13/abs1/z4: Begriff des analogen Kontrollgeräts, Verweis auf die VO (EU) Nr. 165/2014.
* @nicht-modelliert p13/abs1/z5: Begriff des digitalen Kontrollgeräts, Verweis auf die VO (EU) Nr. 165/2014.
* @nicht-modelliert p13/abs2: Verweis auf die VO (EG) Nr. 561/2006 in der jeweils geltenden Fassung (Modul `AZG.UnionsLenkzeiten13a`).
* @nicht-modelliert p13/abs3: Verweis auf die VO (EU) Nr. 165/2014.
* @nicht-modelliert p13/abs4: Verweis auf den Anhang III der Richtlinie 2006/22/EG (Strafrahmen, Paket 4).
* Die Verordnungen nach § 15e selbst und die §§ 28 ff (Strafen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 13a, 15e AZG | `azg_lieferwagen_grenzen`, `azg_regionallinie_ist_sonstig`, `azg_abschnitte_je_fahrzeug`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Fahrzeuge13

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## § 13 Abs 1 Z 6: regionaler Kraftfahrlinienverkehr -/

/-- § 13 Abs 1 Z 6: ein Kraftfahrlinienverkehr mit einer Linienstrecke von nicht mehr als 50 km (`linienStrecke = none`: kein
    Linienverkehr).
    @key p13/abs1/z6 -/
def regionalerLinienverkehr (linienStrecke : Option Nat) : Bool :=
  match linienStrecke with
  | some km => decide (km ≤ 50)
  | none => false

/-! ## § 13 Abs 1 Z 2 und 3: VO-Fahrzeug oder sonstiges Fahrzeug -/

/-- Wozu das Fahrzeug dient. -/
inductive Zweck where
  /-- Güterbeförderung: zulässiges Gesamtgewicht samt Anhänger in kg; grenzüberschreitend oder Kabotage. -/
  | gueter (gesamtKg : Nat) (auslandOderKabotage : Bool)
  /-- Personenbeförderung: nach Bauart und Ausstattung für so viele Personen samt Fahrer geeignet und bestimmt. -/
  | personen (plaetze : Nat)
  /-- Weder das eine noch das andere. -/
  | anderes
  deriving DecidableEq, Repr

/-- Eingaben zur Einordnung. -/
structure Fahrzeug where
  /-- Oberleitungsomnibus gemäß § 5 Eisenbahngesetz (§ 13a Abs 4). -/
  oberleitungsbus : Bool
  zweck : Zweck
  /-- Linienstrecke im Kraftfahrlinienverkehr in km; `none`, wenn kein Linienverkehr. -/
  linienStrecke : Option Nat
  /-- Eine Ausnahme nach Art 3 lit aa bis i der VO (EG) Nr. 561/2006 trifft zu. -/
  ausnahmeArt3 : Wertung := .offen
  /-- Eine Verordnung nach § 15e Abs 1 stellt das Fahrzeug zur Gänze von beiden Verordnungen frei. -/
  freigestellt : Bool

/-- Seit 1. Juli 2026 zählt der grenzüberschreitende Einsatz über 2,5 t (§ 34 Abs 38). -/
def abZweieinhalbTonnen : Datum := ⟨2026, 7, 1⟩

/-- Ältester gelesener Stand des § 13 Abs 1 Z 2. -/
def fruehesterStand : Datum := ⟨2016, 6, 15⟩

/-- § 13 Abs 1 Z 2 lit a: Güterbeförderung über 3,5 t, seit 1. Juli 2026 auch über 2,5 bis 3,5 t bei grenzüberschreitenden oder
    Kabotagebeförderungen.
    @key p13/abs1/z2/lita/satz1
    @key p13/abs1/z2/lita/litaa
    @key p13/abs1/z2/lita/litbb -/
def litA (tag : Datum) (kg : Nat) (ausland : Bool) : Bool :=
  decide (3500 < kg) || (!Datum.lt tag abZweieinhalbTonnen && ausland && decide (2500 < kg))

/-- § 13 Abs 1 Z 2 lit b: Personenbeförderung mit mehr als neun Personen einschließlich des Fahrers.
    @key p13/abs1/z2/litb -/
def litB (plaetze : Nat) : Bool := decide (9 < plaetze)

/-- Der Zweck erfüllt lit a oder lit b. -/
def Zweck.erfasst (tag : Datum) : Zweck → Bool
  | .gueter kg ausland => litA tag kg ausland
  | .personen p => litB p
  | .anderes => false

/-- § 13 Abs 1 Z 2 Schlussteil: weder eine Ausnahme des Art 3 der VO (EG) Nr. 561/2006 (lit a: Linienverkehr bis 50 km) noch eine
    Freistellung durch Verordnung nach § 15e Abs 1. `ja` heißt: nichts davon.
    @key p13/abs1/z2/s1 -/
def ohneAusnahme (f : Fahrzeug) : Wertung :=
  .und (.ofBool (!regionalerLinienverkehr f.linienStrecke && !f.freigestellt)) (.nicht f.ausnahmeArt3)

/-- Die Einordnung. -/
inductive Einordnung where
  | voFahrzeug
  | sonstiges
  | oberleitungsbus
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Z 2 und 3, § 13a Abs 4: die Einordnung an einem Tag. Vor dem 15. Juni 2016 `offen`.
    @key p13/abs1/z2/satz1
    @key p13/abs1/z3 -/
def einordnung (tag : Datum) (f : Fahrzeug) : Einordnung :=
  if f.oberleitungsbus then .oberleitungsbus
  else if Datum.lt tag fruehesterStand then .offen
  else if !f.zweck.erfasst tag then .sonstiges
  else match ohneAusnahme f with
    | .ja => .voFahrzeug
    | .nein => .sonstiges
    | .offen => .offen

/-! ## § 13a: Geltungsbereich -/

/-- § 13a Abs 1: Für Lenker auf öffentlichen Straßen (§ 13 Abs 1 Z 1: Straße mit öffentlichem Verkehr, § 1 Abs 1 StVO) gelten die
    Abschnitte 2 bis 3a mit den Abweichungen der §§ 13b bis 17c. Ob die Straße öffentlich ist, entscheidet § 1 Abs 1 StVO
    (`StVO.Geltungsbereich.oeffentlicherVerkehr`). Ohne feststehend öffentliche Straße sagt der Satz nichts.
    @key p13a/abs1
    @key p13/abs1/z1 -/
def abweichungenGelten (freiNachAnschein : Wertung) (merkmale : List StVO.Geltungsbereich.Merkmal) : Wertung :=
  if StVO.Geltungsbereich.oeffentlicherVerkehr freiNachAnschein merkmale = .ja then .ja else .offen

/-- Welche Sonderregel. -/
inductive Teil where
  /-- §§ 13b, 13c, 14: Arbeitszeit, Ruhepausen, Nachtarbeit. -/
  | arbeitszeitPausenNacht
  /-- §§ 14a bis 15d: Lenkzeit, Lenkpausen, Linienverkehr, Fähre, Entgelt, Halteplatz. -/
  | lenkzeit14aBis15d
  /-- § 16: Einsatzzeit. -/
  | einsatzzeit
  /-- §§ 17 bis 17c: Kontrollgerät, Aufzeichnungen, Informationen. -/
  | kontrolle
  deriving DecidableEq, Repr

/-- § 13a Abs 3 und 4: Gilt der Teil für ein so eingeordnetes Fahrzeug? Beim Oberleitungsbus nur die §§ 13c Abs 1 bis 4 und 14
    (§ 18a Abs 2, Paket 3). Bei offener Einordnung sind die §§ 14a bis 15d offen, die übrigen gelten in beiden Fällen.
    @key p13a/abs3
    @key p13a/abs4 -/
def gilt (e : Einordnung) (t : Teil) : Wertung :=
  match e, t with
  | .oberleitungsbus, .arbeitszeitPausenNacht => .ja
  | .oberleitungsbus, _ => .nein
  | .voFahrzeug, .lenkzeit14aBis15d => .nein
  | .sonstiges, .lenkzeit14aBis15d => .ja
  | .offen, .lenkzeit14aBis15d => .offen
  | _, _ => .ja

/-- § 13a Abs 2: Die Vorschriften nach der VO (EG) Nr. 561/2006 gelten für VO-Fahrzeuge auf öffentlichen Straßen auch auf Strecken, die
    nicht unter Art 2 Abs 2 der VO fallen. Sonstige Fahrzeuge und Oberleitungsbusse: nein. Außerhalb öffentlicher Straßen sagt der
    Satz nichts.
    @key p13a/abs2 -/
def voVorschriften (e : Einordnung) (aufOeffentlicherStrasse : Bool) : Wertung :=
  match e with
  | .voFahrzeug => if aufOeffentlicherStrasse then .ja else .offen
  | .offen => .offen
  | _ => .nein

/-! ## § 15e: Ausnahmen durch Verordnung -/

/-- § 15e Abs 1 Satz 1: Von diesen Vorschriften kann eine Verordnung abweichen. -/
inductive Gegenstand where
  | paragraf12
  | paragrafen13bBis15b
  | paragrafen17und17a
  | verordnung165
  | verordnung561
  | anderes
  deriving DecidableEq, Repr

/-- § 15e Abs 1 Satz 1.
    @key p15e/abs1/satz1 -/
def abweichbar : Gegenstand → Bool
  | .anderes => false
  | _ => true

/-- § 15e Abs 1 Satz 2 und Abs 2: Darf so eine Verordnung erlassen werden? Nur für die in Art 3 oder 13 der VO genannten Fahrzeuge,
    wenn die Abweichungen wegen der Art der Beförderung notwendig sind und die Erholung nicht beeinträchtigt wird; nur für den
    innerstaatlichen Verkehr, außer die Bundesregierung ist zu Regierungsübereinkommen nach Art 66 Abs 2 B-VG ermächtigt.
    @key p15e/abs1/satz2
    @key p15e/abs1/z1
    @key p15e/abs1/z2
    @key p15e/abs2 -/
def verordnungErlassbar (gegenstand : Gegenstand) (art3Oder13 innerstaatlich regierungsermaechtigung : Bool)
    (notwendig erholungNichtBeeintraechtigt : Wertung) : Wertung :=
  .und (.ofBool (abweichbar gegenstand && art3Oder13 && (innerstaatlich || regierungsermaechtigung)))
    (.und notwendig erholungNichtBeeintraechtigt)

/-! ## Sätze -/

/-- Muster eines Güterfahrzeugs im Inland ohne Ausnahme. -/
def musterGueter (kg : Nat) (ausland : Bool) : Fahrzeug :=
  { oberleitungsbus := false, zweck := .gueter kg ausland, linienStrecke := none, ausnahmeArt3 := .nein, freigestellt := false }

/-- Befund (§ 13 Abs 1 Z 2 lit a): Gewichts- und Datumsgrenzen. -/
theorem azg_lieferwagen_grenzen :
    einordnung ⟨2026, 7, 1⟩ (musterGueter 3500 false) = .sonstiges ∧ einordnung ⟨2026, 7, 1⟩ (musterGueter 3501 false) = .voFahrzeug ∧
    einordnung ⟨2026, 7, 1⟩ (musterGueter 2500 true) = .sonstiges ∧ einordnung ⟨2026, 7, 1⟩ (musterGueter 2501 true) = .voFahrzeug ∧
    einordnung ⟨2026, 6, 30⟩ (musterGueter 3500 true) = .sonstiges ∧ einordnung ⟨2026, 7, 1⟩ (musterGueter 3500 true) = .voFahrzeug ∧
    einordnung ⟨2016, 6, 14⟩ (musterGueter 5000 false) = .offen ∧ einordnung ⟨2016, 6, 15⟩ (musterGueter 5000 false) = .voFahrzeug := by
  decide

/-- § 13 Abs 1 Z 2 lit b und Schlussteil: Bus mit zehn Plätzen, Ausnahmen und Oberleitungsbus. -/
theorem azg_personen_und_ausnahmen :
    einordnung ⟨2026, 1, 1⟩ ⟨false, .personen 9, none, .nein, false⟩ = .sonstiges ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .personen 10, none, .nein, false⟩ = .voFahrzeug ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .personen 50, some 50, .nein, false⟩ = .sonstiges ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .personen 50, some 51, .nein, false⟩ = .voFahrzeug ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .personen 50, none, .ja, false⟩ = .sonstiges ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .personen 50, none, .offen, false⟩ = .offen ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .gueter 9000 false, none, .nein, true⟩ = .sonstiges ∧
    einordnung ⟨2026, 1, 1⟩ ⟨false, .anderes, none, .offen, false⟩ = .sonstiges ∧
    einordnung ⟨2026, 1, 1⟩ ⟨true, .personen 90, none, .nein, false⟩ = .oberleitungsbus := by
  decide

/-- Befund (§ 13 Abs 1 Z 2 Schlussteil, Z 6): Ein Kraftfahrzeug im regionalen Linienverkehr ist nie ein VO-Fahrzeug. -/
theorem azg_regionallinie_ist_sonstig (tag : Datum) (f : Fahrzeug) (h : regionalerLinienverkehr f.linienStrecke = true) :
    einordnung tag f ≠ .voFahrzeug := by
  unfold einordnung ohneAusnahme
  simp only [h, Bool.not_true, Bool.false_and, Wertung.ofBool]
  split <;> (try split) <;> (try split) <;> simp_all [Wertung.und]

/-- Befund (§ 13a): Welche Sonderregeln für welches Fahrzeug gelten. -/
theorem azg_abschnitte_je_fahrzeug :
    gilt .voFahrzeug .arbeitszeitPausenNacht = .ja ∧ gilt .voFahrzeug .lenkzeit14aBis15d = .nein ∧ gilt .voFahrzeug .einsatzzeit = .ja ∧
    gilt .voFahrzeug .kontrolle = .ja ∧ gilt .sonstiges .lenkzeit14aBis15d = .ja ∧ gilt .offen .lenkzeit14aBis15d = .offen ∧
    gilt .offen .einsatzzeit = .ja ∧ gilt .oberleitungsbus .arbeitszeitPausenNacht = .ja ∧
    gilt .oberleitungsbus .lenkzeit14aBis15d = .nein ∧ gilt .oberleitungsbus .einsatzzeit = .nein ∧ gilt .oberleitungsbus .kontrolle = .nein := by
  decide

/-- § 13a Abs 1 und 2: öffentliche Straße. -/
theorem azg_oeffentliche_strasse :
    abweichungenGelten .ja [.privateigentum] = .ja ∧ abweichungenGelten .ja [.absperrung] = .offen ∧ abweichungenGelten .nein [] = .offen ∧ voVorschriften .voFahrzeug true = .ja ∧
    voVorschriften .voFahrzeug false = .offen ∧ voVorschriften .sonstiges true = .nein ∧ voVorschriften .offen true = .offen ∧
    voVorschriften .oberleitungsbus true = .nein := by
  decide

/-- § 15e: Voraussetzungen der Abweichungsverordnung. -/
theorem azg_verordnung_nur_mit_allen_voraussetzungen :
    verordnungErlassbar .paragraf12 true true false .ja .ja = .ja ∧ verordnungErlassbar .anderes true true false .ja .ja = .nein ∧
    verordnungErlassbar .verordnung561 false true false .ja .ja = .nein ∧
    verordnungErlassbar .paragrafen13bBis15b true false false .ja .ja = .nein ∧
    verordnungErlassbar .paragrafen17und17a true false true .ja .ja = .ja ∧
    verordnungErlassbar .verordnung165 true true false .nein .ja = .nein ∧
    verordnungErlassbar .paragraf12 true true false .ja .offen = .offen := by
  decide

end AustrianLawLean.AZG.Fahrzeuge13
