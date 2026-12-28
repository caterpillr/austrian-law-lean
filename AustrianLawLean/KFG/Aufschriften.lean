/-!
# Was am Fahrzeug angeschrieben sein muss (§§ 27, 27a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 27 (`NOR40277005`), § 27a (`NOR40277006`).

* **Jedes Fahrzeug:** Marke oder Name des Erzeugers und die Fahrgestellnummer. Am Motor steht die Motornummer.
* **Moped:** dazu das Zeichen „CM“ und beim Hubkolbenmotor der Hubraum.
* **Lkw, Bus, Traktor, Anhänger:** Außen rechts stehen die Gewichte, beim Lkw und Anhänger auch die Nutzlast. Das gilt nicht für Wohnanhänger.
* **Über 3.500 kg** kommen Fahrgestellnummer, Länge und Breite dazu.
* **Firmenname:** Das KFG verlangt hier keinen Firmennamen an der Seite des Lkw.
* **Neue Fahrzeuge mit EU-Genehmigung** richten sich nach EU-Recht.
* **Seit wann:** Beide Paragraphen gelten in dieser Fassung seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §27` 13 Treffer, `§27a` 1, OGH 0, VfGH 0, alle gelesen.

* **VwGH Ra 2024/02/0181, 31. 7. 2026** (`ECLI:AT:VWGH:2026:RA2024020181.L02`): Fehlen mehrere Gewichtsangaben am Lkw, ist das nur eine Übertretung.
* **VwGH 88/18/0317, 28. 10. 1988** (`ECLI:AT:VWGH:1988:1988180317.X06`): Eine fehlende Firmenaufschrift ist kein Verstoß gegen § 27 Abs 2.

## Zweifel

* **Fahrzeuge nach EU-Recht:** Die Ausnahme in Abs 2 kann sich nach dem Satzbau auf alle genannten Fahrzeuge beziehen oder nur auf die Anhänger. Das Modell bezieht sie auf alle. Welches Fahrzeug den EU-Vorschriften unterliegt, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10011384/p27/abs1/satz2: Der Erzeuger setzt die Fahrgestellnummer fest.
* @nicht-modelliert 10011384/p27/abs1/satz3: Fehlt sie, setzt sie die Behörde im Verfahren fest.
* @nicht-modelliert 10011384/p27/abs2/satz2: Bei Anhängern bis 3.500 kg genügt eine Bandbreite.
* @nicht-modelliert 10011384/p27/abs3/z5/satz2: Ermächtigung für eine Verordnung.
* @nicht-modelliert 10011384/p27/abs4: Alle Angaben dürfen auf einem Schild stehen.
* @nicht-modelliert 10011384/p27/abs5: Ausnahmen durch Verordnung.
* @nicht-modelliert 10011384/p27a: Fahrzeuge mit EU-Genehmigung erfüllen EU-Recht statt der §§ 4 bis 27; welche Vorschriften das sind, steht in EU-Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 27 KFG: Aufschriften am Fahrzeug (Fahrgestellnummer, Zeichen CM am Moped, Gewichte an Lkw, Bus und Anhänger) | `aufschriften_moped`, `aufschriften_lkw`, `aufschriften_wohnwagen`

namespace AustrianLawLean.KFG.Aufschriften

/-- Art des Fahrzeugs. -/
inductive Art where
  | pkw
  | moped (hubkolbenmotor : Bool)
  | omnibus
  | lkw
  | zugmaschine
  | sattelzugfahrzeug
  | wohnanhaenger
  | landwirtschaftlicherAnhaenger
  | andererAnhaenger
  deriving DecidableEq, Repr

/-- Was angeschrieben sein kann. -/
inductive Angabe where
  /-- Name oder Marke des Erzeugers. -/
  | erzeuger
  | fahrgestellnummer
  /-- Am Motor. -/
  | motornummer
  | zeichenCM
  | hubraum
  /-- Eigengewicht, höchstes zulässiges Gesamtgewicht und Achslasten, außen rechts. -/
  | gewichte
  | nutzlast
  /-- Name und Fahrgestellnummer auch außen rechts. -/
  | nameUndNummerAussen
  /-- Länge, Breite und Angaben zur Messung von Zügen, außen rechts. -/
  | laengeUndBreite
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Muss jedes Fahrzeug dieser Art das tragen? Motornummer nur mit Motor.
    * @key 10011384/p27/abs1/satz1 -/
def grundangabe (a : Art) : Angabe → Bool
  | .erzeuger | .fahrgestellnummer => true
  | .motornummer => !(a == .wohnanhaenger || a == .landwirtschaftlicherAnhaenger || a == .andererAnhaenger)
  | .zeichenCM => a == .moped true || a == .moped false
  | .hubraum => a == .moped true
  | _ => false

/-- § 27 Abs 2 Satz 1: Sind Gewichte (und Nutzlast) außen rechts anzuschreiben? Nicht bei Fahrzeugen nach EU-Recht (`euRecht`).
    * @key 10011384/p27/abs2/satz1 -/
def gewichtsangabe (a : Art) (euRecht : Bool) : Angabe → Bool
  | .gewichte => !euRecht && (a == .omnibus || a == .lkw || a == .zugmaschine || a == .landwirtschaftlicherAnhaenger || a == .andererAnhaenger)
  | .nutzlast => !euRecht && (a == .lkw || a == .landwirtschaftlicherAnhaenger || a == .andererAnhaenger)
  | _ => false

/-- § 27 Abs 3: Sind Name, Fahrgestellnummer, Länge und Breite außen rechts anzuschreiben? Bei schweren Fahrzeugen über 3.500 kg höchstem zulässigen Gesamtgewicht.
    * @key 10011384/p27/abs3/satz1
    * @key 10011384/p27/abs3/z1
    * @key 10011384/p27/abs3/z2
    * @key 10011384/p27/abs3/z3
    * @key 10011384/p27/abs3/z4
    * @key 10011384/p27/abs3/z5/satz1 -/
def schwerangabe (a : Art) (kg : Nat) (x : Angabe) : Bool :=
  (x == .nameUndNummerAussen || x == .laengeUndBreite) && decide (3500 < kg) && (a == .omnibus || a == .lkw || a == .sattelzugfahrzeug || a == .andererAnhaenger)

/-- Muss diese Angabe am Fahrzeug stehen? -/
def noetig (a : Art) (euRecht : Bool) (kg : Nat) (x : Angabe) : Bool := grundangabe a x || gewichtsangabe a euRecht x || schwerangabe a kg x

/-! ### Sätze -/

/-- **Moped und Pkw:** Am Moped steht „CM“, mit Hubkolbenmotor auch der Hubraum. Am Pkw genügen Marke, Fahrgestellnummer und Motornummer. -/
theorem aufschriften_moped :
    noetig (.moped true) false 200 .zeichenCM = true ∧ noetig (.moped true) false 200 .hubraum = true ∧ noetig (.moped false) false 200 .zeichenCM = true ∧ noetig (.moped false) false 200 .hubraum = false ∧
    noetig .pkw false 1900 .zeichenCM = false ∧ [Angabe.erzeuger, .fahrgestellnummer, .motornummer].all (noetig .pkw false 1900) = true ∧ [Angabe.gewichte, .nutzlast, .laengeUndBreite, .nameUndNummerAussen, .hubraum].any (noetig .pkw false 3600) = false := by decide

/-- **Lkw:** Gewichte und Nutzlast außen rechts, über 3.500 kg auch Länge und Breite. Nach EU-Recht genehmigt entfällt die Gewichtsangabe des Abs 2. -/
theorem aufschriften_lkw :
    noetig .lkw false 3500 .gewichte = true ∧ noetig .lkw false 3500 .nutzlast = true ∧ noetig .lkw false 3500 .laengeUndBreite = false ∧ noetig .lkw false 3501 .laengeUndBreite = true ∧ noetig .lkw false 3501 .nameUndNummerAussen = true ∧ noetig .lkw true 9000 .gewichte = false ∧ noetig .lkw true 9000 .nutzlast = false ∧
    noetig .omnibus false 9000 .gewichte = true ∧ noetig .omnibus false 9000 .nutzlast = false ∧ noetig .omnibus false 9000 .laengeUndBreite = true ∧ noetig .zugmaschine false 9000 .gewichte = true ∧ noetig .zugmaschine false 9000 .laengeUndBreite = false ∧ noetig .sattelzugfahrzeug false 9000 .gewichte = false ∧ noetig .sattelzugfahrzeug false 9000 .laengeUndBreite = true := by decide

/-- **Wohnwagen:** Er braucht keine Gewichte außen und keine Motornummer. Andere Anhänger schon, landwirtschaftliche aber keine Maße. -/
theorem aufschriften_wohnwagen :
    noetig .wohnanhaenger false 3600 .gewichte = false ∧ noetig .wohnanhaenger false 3600 .laengeUndBreite = false ∧ noetig .wohnanhaenger false 1500 .fahrgestellnummer = true ∧ noetig .wohnanhaenger false 1500 .motornummer = false ∧
    noetig .andererAnhaenger false 750 .gewichte = true ∧ noetig .andererAnhaenger false 750 .nutzlast = true ∧ noetig .andererAnhaenger false 3501 .laengeUndBreite = true ∧ noetig .andererAnhaenger false 750 .motornummer = false ∧ noetig .landwirtschaftlicherAnhaenger false 5000 .gewichte = true ∧ noetig .landwirtschaftlicherAnhaenger false 5000 .nutzlast = true ∧ noetig .landwirtschaftlicherAnhaenger false 5000 .laengeUndBreite = false ∧ noetig .landwirtschaftlicherAnhaenger false 5000 .motornummer = false := by decide

end AustrianLawLean.KFG.Aufschriften
