import AustrianLawLean.OoeWBFG.FoerderbarePerson

/-!
# Oö. Wohnbauförderungsgesetz 1993: Fördervoraussetzungen für Errichtung und Sanierung (§ 6 Abs 2, 3, 6; §§ 11 bis 13, 16, 17)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbauförderungsgesetz 1993 (Gesetzesnummer `10000366`), abgefragt am
28. Dezember 2026. § 6 (`LOO40022899`), § 13 (`LOO40022905`) und § 16 (`LOO40022904`) in der Fassung ab 8. September 2021,
§§ 11 und 12 (`LOO12005021`, `LOO12005022`) ab 5. Februar 1993, § 17 (`LOO40004017`) ab 1. Jänner 2003.

* **§ 6 Abs 2** (`LOO40022899`): „Die Errichtung einer Wohnung darf nur gefördert werden, wenn ihre Nutzfläche nicht mehr als
  150 m² beträgt; dies gilt nicht bei der Errichtung von Eigenheimen durch natürliche Personen.“
* **§ 6 Abs 3:** „Eine Förderung darf nur gewährt werden, wenn 1. die Ausführung des Bauvorhabens in normaler Ausstattung
  gewährleistet wird, 2. die Finanzierung des Bauvorhabens gesichert ist“ … „und 3. Energiegewinnungsanlagen bei der
  Errichtung vorgesehen werden, die erneuerbare Energieträger bzw. Fern- oder Nahwärme nutzen.“
* **§ 6 Abs 6:** „Eine Förderung darf weiters nur gewährt werden, wenn das für die Verbauung vorgesehene Grundstück keine
  unmittelbare Belastung durch Lärm oder Schadstoffe und keine die Lebensqualität betreffende Beeinträchtigung aufweist.“
* **§ 11 Abs 1** (`LOO12005021`): „Das Land kann für Familien mit Kindern, für die ein Anspruch auf Familienbeihilfe besteht,
  einen einmaligen, nicht rückzahlbaren Beitrag (Finanzierungsbeitrag) gewähren.“ **Abs 3:** „Ein Finanzierungsbeitrag darf
  nur in Verbindung mit einer Förderung nach § 9 oder § 10 gewährt werden.“
* **§ 12** (`LOO12005022`): Ist neben Förderungsdarlehen oder bezuschusstem Darlehen ein weiteres Darlehen erforderlich, „so
  darf eine Förderung nach § 9 oder § 10 nur dann gewährt werden, wenn das zusätzliche Darlehen als Hypothekardarlehen mit
  mindestens zwanzigjähriger Laufzeit genommen wird; dies gilt jedoch nicht für zusätzliche Darlehen zur Finanzierung von
  Eigenheimen.“
* **§ 13 Abs 1** (`LOO40022905`): „Eine Förderung kann gewährt werden: 1. dem Eigentümer oder Bauberechtigten für die
  Sanierung von Wohnhäusern oder Wohnheimen; 2. der Wohnungseigentümergemeinschaft für die Sanierung von Wohnungen; 3. dem
  Eigentümer oder Bauberechtigten für die Sanierung seines Eigenheimes oder Reihenhauses sowie 4. dem Eigentümer oder Mieter
  einer Wohnung für die Sanierung innerhalb seiner Wohnung.“
* **§ 13 Abs 2:** „Eine Förderung nach Abs. 1 Z 3 und 4 kann nur an im Zeitpunkt der Einbringung ihrer Ansuchen förderbare
  Personen gewährt werden, es sei denn, das Objekt ist als Hauptwohnsitz vermietet.“
* **§ 13 Abs 2a:** „Werden Förderungen nach Abs. 1 beantragt, darf eine Neuvermietung oder Eigentumsübertragung nur an eine
  förderbare Person erfolgen, wobei die Voraussetzungen des § 6 Abs. 9 durch den Besitz des Aufenthaltstitels
  „Daueraufenthalt EU“ als erfüllt gelten. Die Voraussetzungen des § 2 Z 13 lit. a und d gelten nicht für folgende Fälle: 1.
  Neuvermietungen bei Förderungen nach Abs. 1 Z 2, 3 und 4; 2. Eigentumsübertagungen bei Förderungen gemäß Abs. 1 Z 2; 3.
  Eigentumsübertragungen an Verwandte in gerader Linie einschließlich Wahlkinder bei Förderungen gemäß Abs. 1 Z 1, 3 und 4.“
* **§ 13 Abs 3 und 4:** Neuvermietung auch an Träger nach dem Oö. Chancengleichheitsgesetz (Bewohner erfüllen § 2 Z 13
  lit a) bzw. nach § 21 Abs 1 Z 1 Oö. Sozialhilfegesetz 1998 (Bewohner erfüllen § 2 Z 13), wenn „kein höherer Betrag als der
  sich aus dem Hauptmietvertrag ergebende Wohnungsaufwand verrechnet wird“.
* **§ 16 Abs 1** (`LOO40022904`): Zuschüsse zu Sanierungsdarlehen, „deren Laufzeit mindestens zehn Jahre beträgt“.
* **§ 17** (`LOO40004017`): „kann eine Förderung gewährt werden, wenn 1. die Errichtung zum Zeitpunkt der Einbringung des
  Ansuchens vor einem durch die Landesregierung mit Verordnung (§ 33 Abs. 1 Z 6) festzulegenden Zeitraum liegt“ … „3. die
  Kosten für die Erhaltungs- und Verbesserungsarbeiten“ in Mietzinsreserve, Rückstellung oder Rücklage „sowie in einem für
  Erhaltungs- und Verbesserungsarbeiten nicht förderbaren Selbstbehalt (§ 33 Abs. 1 Z 6) keine Deckung finden und 4. diese
  Gebäude nicht im Eigentum des Bundes oder des Landes stehen, es sei denn, der Mieter sucht um die Förderung an.“

## Geltungsbeginn

§§ 6, 13 und 16 in der Fassung ab 8. September 2021, § 17 ab 1. Jänner 2003, §§ 11 und 12 ab 5. Februar 1993. § 34 (gelesen)
regelt nur Altzusicherungen nach den früheren Gesetzen; die Übergangsbestimmungen der Novellen sind nicht gelesen. Für frühere
Ansuchen antworten die Funktionen `none`.

## Lesarten

* Die Funktionen geben die Liste der verletzten notwendigen Voraussetzungen. Eine leere Liste heißt nicht, dass gefördert wird
  (§ 6 Abs 1: kein Rechtsanspruch vor Annahme der Zusicherung).
* § 13 Abs 1 zählt abschließend auf, wer für was gefördert werden kann.
* § 16 Abs 1 und § 12: „mindestens zehn“ bzw. „zwanzig Jahre“ schließen die Grenze ein.

## Rechtsprechung

* Gesucht am 28. Dezember 2026 (Normsuche in Entscheidungstexten von OGH, VwGH und LVwG zum Gesetz und zu § 6): keine Treffer.

## Befunde

* Ein Eigenheim einer natürlichen Person darf auch mit mehr als 150 m² Nutzfläche gefördert werden
  (`eigenheim_ohne_flaechengrenze`).
* Träger nach dem Chancengleichheitsgesetz brauchen Bewohner, die nur die Gleichstellung nach lit a erfüllen, Träger nach
  dem Sozialhilfegesetz Bewohner, die ganz förderbar sind (`beispiel_traeger_unterschied`).

## Nicht modelliert

* Die Verordnungen nach § 33 (Alter des Gebäudes, Selbstbehalt): Eingaben.
* Art und Höhe der Förderung (§§ 8 bis 10a, 14 bis 16a außer § 16 Abs 1), auch die Bedingungen darin (§ 9 Abs 2 Satz 2
  Gleichbehandlung der Mietwohnungen, § 9 Abs 4 und § 15 Abs 3 Änderung der Pläne, § 9 Abs 5 und § 15 Abs 4 Pfandrecht);
  begünstigte Rückzahlung (§§ 31, 31a).
* § 18 (Vorhaben zur Verbesserung der Wohnversorgung: eine Förderung „darf“ nur für die dort genannten Vorhaben gewährt
  werden) und §§ 19 bis 21.
* § 6 Abs 4 (Eigenmittel ‚kann‘ verlangt werden), Abs 5, 7 und 8 (Grundsätze ohne Rechtsfolge).
* Die Übergangsbestimmungen der Novellen (in der konsolidierten Fassung nicht enthalten, nicht gelesen).

* @nicht-modelliert 10000366/p6/abs1: Kein Rechtsanspruch vor Annahme der Zusicherung; keine Fördervoraussetzung.
* @nicht-modelliert 10000366/p6/abs4: Ermessen (‚kann‘): Eigenmittel dürfen verlangt werden.
* @nicht-modelliert 10000366/p6/abs5: Grundsatz für die Vergabe von Leistungen ohne genannte Rechtsfolge.
* @nicht-modelliert 10000366/p6/abs7: Gebot zur besonderen Berücksichtigung ohne genannte Rechtsfolge.
* @nicht-modelliert 10000366/p6/abs8: Gestaltungsspielraum für Art und Ausmaß der Förderung.
* @nicht-modelliert 10000366/p11/abs2: Höhe des Beitrags: Ermessen; die Beträge stehen nicht im Gesetz.
* @nicht-modelliert 10000366/p16/abs2: Art, Höhe und Laufzeit der Zuschüsse: Ermessen; die Werte stehen nicht im Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 2, 3, 6, §§ 11 bis 13, 16 Abs 1, 17 Oö. WBFG 1993 | `eigenheim_ohne_flaechengrenze`, `beispiel_traeger_unterschied`

namespace AustrianLawLean.OoeWBFG.Voraussetzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden §§ 6, 13 und 16 (LGBl. Nr. 91/2021). -/
def seit2021 : Datum := ⟨2021, 9, 8⟩

/-- Verletzte Voraussetzungen der Errichtungsförderung. -/
inductive Mangel where
  | nutzflaecheUeber150
  | keineNormaleAusstattung
  | finanzierungNichtGesichert
  | keineErneuerbarenOderFernwaerme
  | grundstueckBelastet
  | zusatzdarlehenNichtZwanzigJahre
  deriving DecidableEq, Repr

/-- Ein Errichtungsvorhaben (§ 6, § 12). -/
structure Errichtung where
  /-- Nutzfläche der (größten) Wohnung in Quadratdezimetern (150 m² = 15000). -/
  nutzflaecheQdm : Nat
  eigenheim : Bool
  durchNatuerlichePerson : Bool
  normaleAusstattung : Bool
  finanzierungGesichert : Bool
  erneuerbareOderFernwaermeVorgesehen : Bool
  grundstueckUnbelastet : Bool
  /-- § 12: Laufzeit des erforderlichen weiteren Darlehens in Monaten als Hypothekardarlehen; `none`: keines nötig. Ein weiteres
      Darlehen, das kein Hypothekardarlehen ist, hat Laufzeit 0. -/
  zusatzdarlehenMonate : Option Nat
  deriving Repr

def maengelErrichtung (e : Errichtung) : List Mangel :=
  (if decide (15000 < e.nutzflaecheQdm) && !(e.eigenheim && e.durchNatuerlichePerson) then [.nutzflaecheUeber150] else [])
    ++ (if e.normaleAusstattung then [] else [.keineNormaleAusstattung])
    ++ (if e.finanzierungGesichert then [] else [.finanzierungNichtGesichert])
    ++ (if e.erneuerbareOderFernwaermeVorgesehen then [] else [.keineErneuerbarenOderFernwaerme])
    ++ (if e.grundstueckUnbelastet then [] else [.grundstueckBelastet])
    ++ (match e.zusatzdarlehenMonate with
        | some n => if decide (n < 240) && !e.eigenheim then [.zusatzdarlehenNichtZwanzigJahre] else []
        | none => [])

/-- § 6 Abs 2, 3, 6 und § 12 für ein Ansuchen am `stichtag`; `none` vor dem 8. September 2021. § 12 ist unter der Annahme
    geprüft, dass es um eine Förderung nach § 9 oder § 10 geht.
    @key 10000366/p6/abs2
    @key 10000366/p6/abs3
    @key 10000366/p6/abs6
    @key 10000366/p12 -/
def errichtung (e : Errichtung) (stichtag : Datum) : Option (List Mangel) :=
  if Datum.lt stichtag seit2021 then none else some (maengelErrichtung e)

/-- § 11 Abs 1 und 3: Finanzierungsbeitrag nur für Familien mit Kindern mit Anspruch auf Familienbeihilfe und nur zusammen mit
    einer Förderung nach § 9 oder § 10. `true`: beide notwendigen Voraussetzungen liegen vor.
    @key 10000366/p11/abs1
    @key 10000366/p11/abs3 -/
def finanzierungsbeitragMoeglich (kinderMitFamilienbeihilfe : Nat) (foerderungNach9oder10 : Bool) (stichtag : Datum) :
    Option Bool :=
  if Datum.lt stichtag ⟨1993, 2, 5⟩ then none
  else some (decide (0 < kinderMitFamilienbeihilfe) && foerderungNach9oder10)

/-- § 16 Abs 1: Zuschüsse nur zu Sanierungsdarlehen mit mindestens zehn Jahren Laufzeit.
    @key 10000366/p16/abs1 -/
def zuschussLaufzeitReicht (monate : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag seit2021 then none else some (decide (120 ≤ monate))

/-- Wer um die Sanierungsförderung ansucht (§ 13 Abs 1). -/
inductive Antragsteller where
  | eigentuemer
  | bauberechtigter
  | eigentuemergemeinschaft
  | mieterDerWohnung
  | andere
  deriving DecidableEq, Repr

/-- Was saniert wird. -/
inductive Objekt where
  | wohnhaus
  | wohnheim
  | wohnungen
  | eigenesEigenheimOderReihenhaus
  | innerhalbDerWohnung
  deriving DecidableEq, Repr

/-- § 13 Abs 1: die Ziffer, unter der gefördert werden kann; `none`: nicht genannt.
    @key 10000366/p13/abs1 -/
def ziffer : Antragsteller → Objekt → Option Nat
  | .eigentuemer, .wohnhaus | .eigentuemer, .wohnheim | .bauberechtigter, .wohnhaus | .bauberechtigter, .wohnheim => some 1
  | .eigentuemergemeinschaft, .wohnungen => some 2
  | .eigentuemer, .eigenesEigenheimOderReihenhaus | .bauberechtigter, .eigenesEigenheimOderReihenhaus => some 3
  | .eigentuemer, .innerhalbDerWohnung | .mieterDerWohnung, .innerhalbDerWohnung => some 4
  | _, _ => none

/-- § 13 Abs 2: Braucht die Person selbst die Eigenschaft ‚förderbar‘?
    @key 10000366/p13/abs2 -/
def personMussFoerderbarSein (z : Nat) (alsHauptwohnsitzVermietet : Bool) : Bool :=
  (z == 3 || z == 4) && !alsHauptwohnsitzVermietet

/-- Art der neuen Überlassung nach einer Sanierungsförderung. -/
inductive Ueberlassung where
  | neuvermietung
  | eigentumsuebertragung
  deriving DecidableEq, Repr

/-- § 13 Abs 2a Satz 2: Gelten § 2 Z 13 lit a und d? `ziffer` ist die Ziffer der Förderung. -/
def litADGelten (u : Ueberlassung) (z : Nat) (verwandterGeraderLinie : Bool) : Bool :=
  match u with
  | .neuvermietung => !(z == 2 || z == 3 || z == 4)
  | .eigentumsuebertragung => !(z == 2 || (verwandterGeraderLinie && (z == 1 || z == 3 || z == 4)))

/-- Der Empfänger nach § 2 Z 13, lit a bis d einzeln. -/
structure Empfaenger where
  litA : Wertung
  daueraufenthaltEU : Bool
  /-- § 6 Abs 10: Nachweis des rechtmäßigen Aufenthalts aller im Haushalt; der Titel ‚Daueraufenthalt EU‘ ersetzt nur Abs 9. -/
  abs10 : Wertung
  litB : Bool
  litC : Bool
  litD : Wertung
  deriving Repr

/-- § 13 Abs 2a: Darf an diesen Empfänger neu vermietet oder übertragen werden? `none` vor dem 8. September 2021.
    @key 10000366/p13/abs2a -/
def ueberlassungZulaessig (u : Ueberlassung) (z : Nat) (verwandter : Bool) (e : Empfaenger) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag seit2021 then none
  else
    let bc := Wertung.und (Wertung.ofBool e.litB) (Wertung.ofBool e.litC)
    let a := if e.daueraufenthaltEU then e.abs10 else e.litA
    some (if litADGelten u z verwandter then Wertung.und bc (Wertung.und a e.litD) else bc)

/-- Welches Gesetz den Träger erfasst (§ 13 Abs 3 und 4). -/
inductive Traeger where
  | chancengleichheit
  | sozialhilfe
  deriving DecidableEq, Repr

/-- § 13 Abs 3 und 4: Darf an den Träger neu vermietet werden? `bewohner` sind die Bewohner nach § 2 Z 13; `verrechnetCent` der
    den Bewohnern verrechnete Betrag, `hauptmietCent` der Wohnungsaufwand aus dem Hauptmietvertrag.
    @key 10000366/p13/abs3
    @key 10000366/p13/abs4 -/
def traegerZulaessig (t : Traeger) (verrechnetCent hauptmietCent : Nat) (bewohner : Empfaenger) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag seit2021 then none
  else
    let a := if bewohner.daueraufenthaltEU then bewohner.abs10 else bewohner.litA
    let person := match t with
      | .chancengleichheit => a
      | .sozialhilfe =>
        Wertung.und a (Wertung.und (Wertung.ofBool bewohner.litB) (Wertung.und (Wertung.ofBool bewohner.litC) bewohner.litD))
    some (Wertung.und (Wertung.ofBool (decide (verrechnetCent ≤ hauptmietCent))) person)

/-- Verletzte Voraussetzungen der Sanierungsförderung nach § 17. -/
inductive Sanierungsmangel where
  | gebaeudeNichtAltGenug
  | keineGefoerderteMassnahme
  | kostenGedeckt
  | eigentumBundOderLand
  deriving DecidableEq, Repr

/-- § 17 Z 2: die Arten der Arbeiten. -/
inductive Massnahme where
  | erhaltungOderVerbesserung
  | zubauVonWohnraeumen
  | behinderungOderAlter
  | sonstige
  deriving DecidableEq, Repr

/-- Ein Sanierungsvorhaben. -/
structure Sanierung where
  /-- § 17 Z 1: Die Errichtung liegt vor dem Zeitraum der Verordnung. -/
  altGenug : Bool
  massnahme : Massnahme
  kostenCent : Nat
  /-- Mietzinsreserve, Rückstellung oder Rücklage, die die Kosten decken. -/
  ruecklageCent : Nat
  /-- Nicht förderbarer Selbstbehalt (Verordnung). -/
  selbstbehaltCent : Nat
  eigentumBundOderLand : Bool
  mieterSuchtAn : Bool
  deriving Repr

/-- § 17 Z 3: der nicht gedeckte Teil der Kosten. -/
def ungedecktCent (s : Sanierung) : Nat := s.kostenCent - (s.ruecklageCent + s.selbstbehaltCent)

/-- § 17 Z 3 nennt die Deckung nur für Erhaltungs- und Verbesserungsarbeiten. -/
def maengelSanierung (s : Sanierung) : List Sanierungsmangel :=
  (if s.altGenug then [] else [.gebaeudeNichtAltGenug])
    ++ (if s.massnahme == .sonstige then [.keineGefoerderteMassnahme] else [])
    ++ (if s.massnahme == .erhaltungOderVerbesserung && ungedecktCent s == 0 then [.kostenGedeckt] else [])
    ++ (if s.eigentumBundOderLand && !s.mieterSuchtAn then [.eigentumBundOderLand] else [])

/-- § 17 für ein Ansuchen am `stichtag`; `none` vor dem 1. Jänner 2003. Die für jede Förderung geltenden Bedingungen des
    § 6 Abs 3 (normale Ausstattung, gesicherte Finanzierung) sind hier nicht geprüft.
    @key 10000366/p17 -/
def sanierung (s : Sanierung) (stichtag : Datum) : Option (List Sanierungsmangel) :=
  if Datum.lt stichtag ⟨2003, 1, 1⟩ then none else some (maengelSanierung s)

/-! ## Sätze -/

/-- Ein Eigenheim einer natürlichen Person scheitert nie an der Flächengrenze des § 6 Abs 2. -/
theorem eigenheim_ohne_flaechengrenze (e : Errichtung) (h1 : e.eigenheim = true) (h2 : e.durchNatuerlichePerson = true) :
    Mangel.nutzflaecheUeber150 ∉ maengelErrichtung e := by
  obtain ⟨n, eh, np, a, f, w, g, z⟩ := e
  subst h1 h2
  cases z <;> simp [maengelErrichtung]

/-! ## Beispiele -/

def muster : Errichtung := ⟨15000, false, true, true, true, true, true, some 240⟩

example : errichtung muster ⟨2027, 1, 11⟩ = some [] := by decide
example : errichtung { muster with nutzflaecheQdm := 15001 } ⟨2027, 1, 11⟩ = some [.nutzflaecheUeber150] := by decide
example : errichtung { muster with nutzflaecheQdm := 20000, eigenheim := true } ⟨2027, 1, 11⟩ = some [] := by decide
example : errichtung { muster with nutzflaecheQdm := 20000, eigenheim := true, durchNatuerlichePerson := false }
    ⟨2027, 1, 11⟩ = some [.nutzflaecheUeber150] := by decide
example : errichtung { muster with zusatzdarlehenMonate := some 239 } ⟨2027, 1, 11⟩
    = some [.zusatzdarlehenNichtZwanzigJahre] := by decide
example : errichtung { muster with zusatzdarlehenMonate := some 0, eigenheim := true } ⟨2027, 1, 11⟩ = some [] := by
  decide
example : errichtung ⟨15000, false, true, false, false, false, false, none⟩ ⟨2027, 1, 11⟩
    = some [.keineNormaleAusstattung, .finanzierungNichtGesichert, .keineErneuerbarenOderFernwaerme,
      .grundstueckBelastet] := by decide
example : errichtung muster ⟨2021, 9, 7⟩ = none := by decide
example : finanzierungsbeitragMoeglich 1 true ⟨2027, 1, 11⟩ = some true
    ∧ finanzierungsbeitragMoeglich 0 true ⟨2027, 1, 11⟩ = some false
    ∧ finanzierungsbeitragMoeglich 2 false ⟨1993, 2, 5⟩ = some false
    ∧ finanzierungsbeitragMoeglich 2 true ⟨1993, 2, 4⟩ = none := by decide
example : zuschussLaufzeitReicht 120 ⟨2027, 1, 11⟩ = some true ∧ zuschussLaufzeitReicht 119 ⟨2021, 9, 8⟩ = some false
    ∧ zuschussLaufzeitReicht 120 ⟨2021, 9, 7⟩ = none := by decide
example : ziffer .mieterDerWohnung .innerhalbDerWohnung = some 4 ∧ ziffer .mieterDerWohnung .wohnhaus = none
    ∧ ziffer .eigentuemergemeinschaft .wohnungen = some 2
    ∧ ziffer .bauberechtigter .wohnheim = some 1 ∧ ziffer .bauberechtigter .innerhalbDerWohnung = none
    ∧ ziffer .eigentuemer .innerhalbDerWohnung = some 4 := by decide
example : personMussFoerderbarSein 3 false = true ∧ personMussFoerderbarSein 4 true = false
    ∧ personMussFoerderbarSein 1 false = false := by decide

/-- Ein Empfänger, der nur die lit a erfüllt. -/
def nurLitA : Empfaenger := ⟨.ja, false, .ja, false, false, .nein⟩

/-- Ein Empfänger ohne lit a und d, aber mit lit b und c. -/
def ohneAD : Empfaenger := ⟨.nein, false, .ja, true, true, .nein⟩

example : ueberlassungZulaessig .neuvermietung 1 false ohneAD ⟨2027, 1, 11⟩ = some .nein := by decide
example : ueberlassungZulaessig .neuvermietung 2 false ohneAD ⟨2027, 1, 11⟩ = some .ja := by decide
example : ueberlassungZulaessig .eigentumsuebertragung 3 false ohneAD ⟨2027, 1, 11⟩ = some .nein := by decide
example : ueberlassungZulaessig .eigentumsuebertragung 3 true ohneAD ⟨2027, 1, 11⟩ = some .ja := by decide
example : ueberlassungZulaessig .eigentumsuebertragung 2 false ohneAD ⟨2027, 1, 11⟩ = some .ja := by decide
example : ueberlassungZulaessig .neuvermietung 1 false ⟨.nein, true, .ja, true, true, .ja⟩ ⟨2027, 1, 11⟩ = some .ja := by
  decide
example : ueberlassungZulaessig .neuvermietung 1 false ⟨.ja, false, .ja, true, true, .offen⟩ ⟨2027, 1, 11⟩ = some .offen := by
  decide

/-- Derselbe Bewohner genügt beim Träger nach dem Chancengleichheitsgesetz, nicht beim Träger der Sozialhilfe. -/
theorem beispiel_traeger_unterschied :
    traegerZulaessig .chancengleichheit 500 500 nurLitA ⟨2027, 1, 11⟩ = some .ja ∧
    traegerZulaessig .sozialhilfe 500 500 nurLitA ⟨2027, 1, 11⟩ = some .nein := by decide

example : traegerZulaessig .chancengleichheit 501 500 nurLitA ⟨2027, 1, 11⟩ = some .nein := by decide

example : ueberlassungZulaessig .neuvermietung 1 false ⟨.nein, true, .offen, true, true, .ja⟩ ⟨2027, 1, 11⟩ = some .offen := by
  decide

def musterSanierung : Sanierung := ⟨true, .erhaltungOderVerbesserung, 1000, 400, 599, false, false⟩

example : sanierung musterSanierung ⟨2027, 1, 11⟩ = some [] := by decide
example : sanierung { musterSanierung with selbstbehaltCent := 600 } ⟨2027, 1, 11⟩ = some [.kostenGedeckt] := by decide
example : sanierung { musterSanierung with massnahme := .zubauVonWohnraeumen, ruecklageCent := 5000 } ⟨2027, 1, 11⟩
    = some [] := by decide
example : sanierung { musterSanierung with massnahme := .sonstige, altGenug := false, eigentumBundOderLand := true }
    ⟨2027, 1, 11⟩ = some [.gebaeudeNichtAltGenug, .keineGefoerderteMassnahme, .eigentumBundOderLand] := by decide
example : sanierung { musterSanierung with eigentumBundOderLand := true, mieterSuchtAn := true } ⟨2027, 1, 11⟩
    = some [] := by decide
example : sanierung musterSanierung ⟨2002, 12, 31⟩ = none := by decide

end AustrianLawLean.OoeWBFG.Voraussetzungen
