import AustrianLawLean.BgldWFG.Foerderungswerber

/-!
# Burgenländisches Wohnbauförderungsgesetz 2018: Übernahme und Sicherstellung von Förderungsdarlehen (§§ 7, 8)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Wohnbauförderungsgesetz 2018 (Gesetzesnummer `20001187`), abgefragt am
28. Dezember 2026. §§ 7 und 8 in der Stammfassung (`LBG40020309`, `LBG40020310`), in Kraft mit 1. September 2018.

* **§ 7 Abs 1** (`LBG40020309`): „Die Übernahme von laufenden Förderungsdarlehen von natürlichen Personen zum aushaftenden
  Betrag ist mit Zustimmung des Landes möglich, wenn es sich bei der Übernehmerin oder dem Übernehmer um eine förderungswürdige
  Person handelt und das höchstzulässige Jahresnettoeinkommen gemäß den geltenden Richtlinien (§ 16) nicht überschritten und
  das monatliche Mindesteinkommen gemäß den geltenden Richtlinien nicht unterschritten wird.“
* **§ 7 Abs 2:** Übernahme „durch Gemeinden oder gemeinnützige Bauvereinigungen ist mit Zustimmung des Landes“ möglich.
  **Abs 3:** ebenso durch natürliche Personen beim Erwerb des Eigentums die Übernahme von Darlehen von Gemeinden oder
  gemeinnützigen Bauvereinigungen. **Abs 4:** Bei Scheidung „verbleibt die oder der die Ehewohnung verlassende Ehegattin oder
  Ehegatte zumindest Ausfallsbürgin oder Ausfallsbürge, sofern nicht einer gänzlichen Haftungsentlassung seitens des Landes
  zugestimmt wird.“ **Abs 6:** Im Todesfall gelten Abs 1 und 5 sinngemäß.
* **§ 8 Abs 1** (`LBG40020310`): Das Förderungsdarlehen muss „grundsätzlich im ersten Rang sichergestellt werden. Bei
  Eigenheimen ist eine Sicherstellung auf allfälligen einzelnen Anteilen jedenfalls nicht ausreichend.“ **Abs 2:** Als
  Zwischensicherung kann eine Treuhanderklärung angenommen werden. **Abs 3:** Die Richtlinien können eine Grenze festlegen,
  bis zu der die Sicherstellung entfällt, „außer es sprechen im Einzelfall besondere Umstände für eine grundbücherliche
  Sicherstellung.“

## Geltungsbeginn

Rückwirkend ab 1. September 2018 (§ 23 Abs 1). Nach § 24 Abs 5 (`LBG40029815`) sind „noch nicht zur Gänze zugezählte
Darlehen“ aus der Zeit davor nach den bisherigen Bestimmungen weiter zu bearbeiten (ebenso § 24 Abs 1 Satz 2): Dafür
(Eingabe `altNichtZugezaehlt`) und vor dem 1. September 2018 antworten die Funktionen `none`. Für zur Gänze zugezählte
alte Darlehen wendet das Modell §§ 7 und 8 an (**Lesart:** § 7 nennt ‚laufende Förderungsdarlehen‘ ohne Einschränkung;
§ 22 Abs 3 lässt alte Förderungsverträge weiter gelten).

## Lesarten

* „Mit Zustimmung möglich“: Fehlt eine Voraussetzung, ist die Übernahme nicht möglich; liegen alle vor, entscheidet das Land.
* § 7 Abs 6 Todesfall: Abs 1 gilt sinngemäß, samt Zustimmung des Landes.
* § 8 Abs 2: Mit Treuhanderklärung statt Einverleibung ist die Sicherstellung `offen` (das Land ‚kann‘ sie annehmen).
* „Erster Rang“ steht unter ‚grundsätzlich‘: Ein anderer Rang ist nicht ausgeschlossen (`offen`).

## Rechtsprechung

* Gesucht am 28. Dezember 2026 (Normsuche in Entscheidungstexten von OGH, VwGH und LVwG): keine Treffer.

## Befunde

* Die Grenze der Richtlinien (§ 8 Abs 3) hilft nicht, wenn besondere Umstände für die Sicherstellung sprechen
  (`umstaende_verlangen_sicherstellung`).

## Nicht modelliert

* § 7 Abs 5 (Eintritt in Zusicherung und Darlehensvertrag): Rechtsfolge ohne Voraussetzung.
* Die Voraussetzungen der Richtlinien (§ 16), die § 8 Abs 1 unberührt lässt (‚Unbeschadet‘): `genuegtNach8` prüft sie nicht.
* § 4 Abs 1 Z 7 und § 16 Abs 4 und 5 (Richtlinienbedingungen und Ausnahmen im Einzelfall): `voraussetzungenFehlen` steht
  unter diesem Vorbehalt.
* § 41 EPG (sinngemäß bei Auflösung der eingetragenen Partnerschaft) und § 98 Ehegesetz.

* @nicht-modelliert 20001187/p7@LBG40020309/abs5: Eintritt in Zusicherung und Darlehensvertrag; deren Inhalt steht nicht im Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 Bgld. WFG 2018 | `umstaende_verlangen_sicherstellung`

namespace AustrianLawLean.BgldWFG.Uebernahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer übernimmt. -/
inductive Uebernehmer where
  | natuerlichePerson
  | gemeindeOderGemeinnuetzigeBauvereinigung
  deriving DecidableEq, Repr

/-- Von wem das Darlehen stammt. -/
inductive Schuldner where
  | natuerlichePerson
  | gemeindeOderGemeinnuetzigeBauvereinigung
  deriving DecidableEq, Repr

/-- Die Angaben zur Übernahme. -/
structure Uebernahme where
  von : Schuldner
  an : Uebernehmer
  /-- § 7 Abs 3: Erwerb des Eigentums oder Wohnungseigentums. -/
  beiEigentumserwerb : Bool
  foerderungswuerdig : Bool
  /-- Jahresnettoeinkommen in Cent und Höchstgrenze der Richtlinien. -/
  jahresEinkommenCent : Nat
  hoechstCent : Nat
  /-- Monatliches Einkommen in Cent und Mindestbetrag der Richtlinien. -/
  monatEinkommenCent : Nat
  mindestCent : Nat
  zustimmungDesLandes : Bool
  /-- § 24 Abs 5: Darlehen aus der Zeit vor dem 1. September 2018, an diesem Tag noch nicht zur Gänze zugezählt. -/
  altNichtZugezaehlt : Bool
  deriving Repr

/-- § 7 Abs 1: förderungswürdig und beide Einkommensgrenzen. -/
def abs1 (u : Uebernahme) : Bool :=
  u.foerderungswuerdig && decide (u.jahresEinkommenCent ≤ u.hoechstCent) && decide (u.mindestCent ≤ u.monatEinkommenCent)

/-- Ausgang der Übernahme; `nichtGeregelt`: eine Kombination, die die Absätze nicht nennen. -/
inductive Uebernahmeausgang where
  | moeglich
  | ohneZustimmung
  | voraussetzungenFehlen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 1 bis 3: Ist die Übernahme möglich?
    @key 20001187/p7@LBG40020309/abs1
    @key 20001187/p7@LBG40020309/abs2
    @key 20001187/p7@LBG40020309/abs3 -/
def ausgang (u : Uebernahme) : Uebernahmeausgang :=
  match u.von, u.an with
  | .natuerlichePerson, .natuerlichePerson =>
    if !abs1 u then .voraussetzungenFehlen else if u.zustimmungDesLandes then .moeglich else .ohneZustimmung
  | .natuerlichePerson, .gemeindeOderGemeinnuetzigeBauvereinigung =>
    if u.zustimmungDesLandes then .moeglich else .ohneZustimmung
  | .gemeindeOderGemeinnuetzigeBauvereinigung, .natuerlichePerson =>
    if !u.beiEigentumserwerb then .nichtGeregelt
    else if u.zustimmungDesLandes then .moeglich else .ohneZustimmung
  | .gemeindeOderGemeinnuetzigeBauvereinigung, .gemeindeOderGemeinnuetzigeBauvereinigung =>
    if u.zustimmungDesLandes then .moeglich else .ohneZustimmung

/-- § 7 Abs 1 bis 3 für eine Übernahme am `stichtag`; `none` vor dem 1. September 2018 und im Fall des § 24 Abs 5. -/
def uebernahme (u : Uebernahme) (stichtag : Datum) : Option Uebernahmeausgang :=
  if Datum.lt stichtag Foerderungswerber.seit || u.altNichtZugezaehlt then none else some (ausgang u)

/-- § 7 Abs 6: Übernahme im Todesfall durch eine natürliche Person: Abs 1 gilt sinngemäß, samt Zustimmung des Landes.
    @key 20001187/p7@LBG40020309/abs6 -/
def imTodesfall (u : Uebernahme) (stichtag : Datum) : Option Uebernahmeausgang :=
  if Datum.lt stichtag Foerderungswerber.seit || u.altNichtZugezaehlt then none
  else some (if !abs1 u then .voraussetzungenFehlen
    else if u.zustimmungDesLandes then .moeglich else .ohneZustimmung)

/-- Stellung des Ehegatten, der die Ehewohnung verlässt (§ 7 Abs 4). -/
inductive Haftung where
  | ausfallsbuerge
  | entlassen
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 1: zumindest Ausfallsbürge (`ausfallsbuerge` ist die Mindesthaftung), wenn das Land der gänzlichen Entlassung nicht zustimmt.
    @key 20001187/p7@LBG40020309/abs4 -/
def haftungNachScheidung (entlassungZugestimmt altNichtZugezaehlt : Bool) (stichtag : Datum) : Option Haftung :=
  if Datum.lt stichtag Foerderungswerber.seit || altNichtZugezaehlt then none
  else some (if entlassungZugestimmt then .entlassen else .ausfallsbuerge)

/-- Die Sicherstellung (§ 8). -/
structure Sicherstellung where
  ersterRang : Bool
  eigenheim : Bool
  nurAufEinzelnenAnteilen : Bool
  grundbuecherlich : Bool
  darlehenCent : Nat
  /-- Grenze der Richtlinien, bis zu der die Sicherstellung entfallen kann; `none`: keine festgelegt. -/
  richtliniengrenzeCent : Option Nat
  besondereUmstaende : Bool
  /-- § 8 Abs 2: Treuhanderklärung als Zwischensicherung. -/
  treuhanderklaerung : Bool
  deriving Repr

/-- Darf die grundbücherliche Sicherstellung entfallen (§ 8 Abs 3)? -/
def entfallZulaessig (s : Sicherstellung) : Bool :=
  match s.richtliniengrenzeCent with
  | some g => decide (s.darlehenCent ≤ g) && !s.besondereUmstaende
  | none => false

/-- § 8 Abs 1 und 3: genügt die Sicherstellung? Die Voraussetzungen der Richtlinien bleiben unberührt (Abs 1: ‚Unbeschadet‘)
    und sind nicht geprüft; `ja` heißt nur, dass § 8 nicht entgegensteht. Ein anderer Rang als der erste ist wegen ‚grundsätzlich‘ `offen`.
    Die Treuhanderklärung nach Abs 2 ist nur eine Zwischensicherung: dann `offen`.
    @key 20001187/p8@LBG40020310/abs1
    @key 20001187/p8@LBG40020310/abs2
    @key 20001187/p8@LBG40020310/abs3 -/
def genuegtNach8 (s : Sicherstellung) : Wertung :=
  if entfallZulaessig s then .ja
  else if !s.grundbuecherlich then (if s.treuhanderklaerung then .offen else .nein)
  else if s.eigenheim && s.nurAufEinzelnenAnteilen then .nein
  else if s.ersterRang then .ja
  else .offen

/-- § 8 für eine Sicherstellung am `stichtag`; `none` vor dem 1. September 2018 und für alte, damals noch nicht zur Gänze
    zugezählte Darlehen (§ 24 Abs 5). -/
def genuegt (s : Sicherstellung) (altNichtZugezaehlt : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag Foerderungswerber.seit || altNichtZugezaehlt then none else some (genuegtNach8 s)

/-! ## Sätze -/

/-- Sprechen besondere Umstände dafür, hilft die Richtliniengrenze nicht. -/
theorem umstaende_verlangen_sicherstellung (s : Sicherstellung) (h : s.besondereUmstaende = true)
    (hg : s.grundbuecherlich = false) (ht : s.treuhanderklaerung = false) : genuegtNach8 s = .nein := by
  have he : entfallZulaessig s = false := by
    unfold entfallZulaessig
    cases s.richtliniengrenzeCent <;> simp [h]
  simp [genuegtNach8, he, hg, ht]

/-! ## Beispiele -/

def muster : Uebernahme := ⟨.natuerlichePerson, .natuerlichePerson, false, true, 500, 500, 100, 100, true, false⟩

example : ausgang muster = .moeglich := by decide
example : ausgang { muster with jahresEinkommenCent := 501 } = .voraussetzungenFehlen := by decide
example : ausgang { muster with monatEinkommenCent := 99 } = .voraussetzungenFehlen := by decide
example : ausgang { muster with foerderungswuerdig := false } = .voraussetzungenFehlen := by decide
example : ausgang { muster with zustimmungDesLandes := false } = .ohneZustimmung := by decide
example : ausgang { muster with an := .gemeindeOderGemeinnuetzigeBauvereinigung, foerderungswuerdig := false }
    = .moeglich := by decide
example : ausgang { muster with von := .gemeindeOderGemeinnuetzigeBauvereinigung } = .nichtGeregelt := by decide
example : ausgang { muster with von := .gemeindeOderGemeinnuetzigeBauvereinigung, beiEigentumserwerb := true }
    = .moeglich := by decide
example : ausgang ⟨.gemeindeOderGemeinnuetzigeBauvereinigung, .gemeindeOderGemeinnuetzigeBauvereinigung, false, false,
    0, 0, 0, 0, false, false⟩ = .ohneZustimmung := by decide
example : imTodesfall muster ⟨2027, 1, 11⟩ = some .moeglich
    ∧ imTodesfall { muster with zustimmungDesLandes := false } ⟨2027, 1, 11⟩ = some .ohneZustimmung
    ∧ imTodesfall { muster with foerderungswuerdig := false } ⟨2027, 1, 11⟩ = some .voraussetzungenFehlen
    ∧ imTodesfall muster ⟨2018, 8, 31⟩ = none := by decide
example : uebernahme { muster with altNichtZugezaehlt := true } ⟨2027, 1, 11⟩ = none := by decide
example : genuegtNach8 ⟨true, true, false, false, 2000, none, false, true⟩ = .offen := by decide
example : haftungNachScheidung false false ⟨2027, 1, 11⟩ = some .ausfallsbuerge
    ∧ haftungNachScheidung true false ⟨2018, 9, 1⟩ = some .entlassen ∧ haftungNachScheidung true false ⟨2018, 8, 31⟩ = none
    ∧ haftungNachScheidung false true ⟨2027, 1, 11⟩ = none := by decide

example : uebernahme muster ⟨2018, 9, 1⟩ = some .moeglich ∧ uebernahme muster ⟨2018, 8, 31⟩ = none := by decide

def mustersicherung : Sicherstellung := ⟨true, true, false, true, 2000, none, false, false⟩

example : genuegtNach8 mustersicherung = .ja := by decide
example : genuegtNach8 { mustersicherung with ersterRang := false } = .offen := by decide
example : genuegtNach8 { mustersicherung with nurAufEinzelnenAnteilen := true } = .nein := by decide
example : genuegtNach8 { mustersicherung with eigenheim := false, nurAufEinzelnenAnteilen := true } = .ja := by decide
example : genuegtNach8 { mustersicherung with grundbuecherlich := false } = .nein := by decide
example : genuegtNach8 { mustersicherung with grundbuecherlich := false, richtliniengrenzeCent := some 2000 } = .ja := by decide
example : genuegtNach8 { mustersicherung with grundbuecherlich := false, richtliniengrenzeCent := some 1999 } = .nein := by
  decide

example : genuegt mustersicherung false ⟨2027, 1, 11⟩ = some .ja ∧ genuegt mustersicherung false ⟨2018, 8, 31⟩ = none
    ∧ genuegt mustersicherung true ⟨2027, 1, 11⟩ = none := by decide

end AustrianLawLean.BgldWFG.Uebernahme
