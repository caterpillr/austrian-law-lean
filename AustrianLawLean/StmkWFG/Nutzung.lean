import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Übertragung und Vermietung geförderter Wohnungen (§ 8)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 28. Dezember 2026. § 8 in der
Fassung ab 1. Jänner 2024 (`LST40031548`, LGBl. Nr. 110/2023). Die Fassung davor (`LST40022856`, mit Stand 31. Dezember 2023 gelesen)
nannte in Abs 3 neben der Gebietskörperschaft auch den Sozialhilfeverband.

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 8 Abs 1** (`LST40031548`): „Geförderte Wohnungen dürfen in das Wohnungseigentum übertragen werden: 1. begünstigten Personen (§ 2 Z 12),
  die österreichische Staatsbürger oder diesen gleichgestellt (§ 7 Abs. 5) sind, 2. Gemeinden und gemeinnützigen Bauvereinigungen gemäß dem
  Wohnungsgemeinnützigkeitsgesetz zur Weitergabe an begünstigte Personen (§ 2 Z 12) in Miete.“
* **§ 8 Abs 3:** „Geförderte Wohnungen dürfen nur an begünstigte Personen (§ 2 Z 12) vermietet werden. Gemeinnützige Bauvereinigungen oder
  Gemeinden dürfen solche Wohnungen überdies natürlichen oder juristischen Personen zur Weitergabe an ihre Dienstnehmer vermieten, sofern es
  sich bei diesen um begünstigte Personen handelt.“
* **§ 8 Abs 3a:** „Von den Vermietungsvoraussetzungen gemäß Abs. 3 ist abzusehen, wenn es sich um eine Wohnung handelt, für die trotz
  mehrfacher nachweislicher Bemühungen seit mindestens 6 Monaten kein Mieter, der den Voraussetzungen des Abs. 3 entspricht, gefunden werden
  konnte. Die Anwendung der Bestimmung des Abs.3a ist mit Zustimmung des Landes pro Wohnung für maximal 2 mal 3 Jahre möglich“
* **§ 8 Abs 5:** „Der Wohnungsbewerber muß zum Zeitpunkt des Abschlusses des ersten Vertrages (Anwartschaftsvertrag, Kaufvertrag,
  Mietvertrag) begünstigte Person (§ 2 Z 12) sein. Bei Kauf einer Mietwohnung durch den bisherigen Mieter gilt der Mietvertrag als erster
  Vertrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Abs 3a ab dem 12. September 2018 (§ 56 Abs 33). Abs 1, 3, 5 und 6 ab dem 1. Jänner 2024 (§ 56 Abs 39 ändert nur Abs 3 Satz 3; für Abs 1, 5 und 6 ist der Tag eine vorsichtige Untergrenze); für frühere
Tage geben die Funktionen `none`. § 55 Abs 4 wendet § 8 sinngemäß auch auf Förderungen nach den früheren Gesetzen an.

## Rechtsprechung

Keine Rechtssätze gefunden. Abgefragt (28. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §8"` bei `Justiz` und `Vwgh` (je 0 Treffer).

## Befunde

* **Ohne Zustimmung des Landes hilft auch eine leerstehende Wohnung nicht** (`ohne_zustimmung_kein_abgehen`): Abs 3a macht seine Anwendung von
  der Zustimmung abhängig.
* **Höchstens zwei Anwendungen je Wohnung** (`dritte_anwendung_nie`).
* **Beim Kauf durch den bisherigen Mieter zählt die Lage beim Mietvertrag** (`kauf_durch_mieter_zaehlt_mietbeginn`, ausgewiesen).

## Nicht modelliert

* @nicht-modelliert 20000948/p8/abs2: Sinngemäße Geltung des Abs 1 für den Zeitraum bis zur Übertragung.
* @nicht-modelliert 20000948/p8/abs4: Bewilligung einer höchstens kostendeckenden Vermietung bei gerechtfertigter Abwesenheit (Befugnis).
* @nicht-modelliert 20000948/p8/abs7: Übergang der Rechte und Pflichten auf den Käufer.
* Wer begünstigte Person ist (`AustrianLawLean.StmkWFG.Beguenstigte`), steht hier als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Stmk WFG 1993 | `ohne_zustimmung_kein_abgehen`, `dritte_anwendung_nie`

namespace AustrianLawLean.StmkWFG.Nutzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der gelesenen Fassung des § 8 Abs 3 (§ 56 Abs 39). -/
def fassung8 : Datum := ⟨2024, 1, 1⟩
/-- Beginn des § 8 Abs 3a (§ 56 Abs 33). -/
def fassung8a : Datum := ⟨2018, 9, 12⟩

/-! ## Übertragung in das Wohnungseigentum -/

/-- Wem übertragen wird. -/
inductive Erwerber where
  /-- Natürliche Person. -/
  | person (beguenstigt staatsbuergerOderGleichgestellt : Bool)
  /-- Gemeinde oder gemeinnützige Bauvereinigung; `zurWeitergabeInMiete`: zur Weitergabe an begünstigte Personen in Miete. -/
  | gemeindeOderGbv (zurWeitergabeInMiete : Bool)
  /-- Sonstige. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 6: Darf die geförderte Wohnung in das Wohnungseigentum dieser Person übertragen werden? Eine natürliche Person muss
    sich außerdem verpflichten, ausschließlich diese Wohnung für ihr dringendes Wohnbedürfnis zu verwenden (`verpflichtet`, Abs 6).
    `beguenstigt` ist nach Abs 5 beim ersten Vertrag zu beurteilen; bei Übertragung an im selben Haushalt lebende nahestehende Personen
    entfällt nach § 53 Abs 2a die Prüfung des Familieneinkommens. `zustimmungGedeckt`: Es ist kein Veräußerungsverbot einverleibt, oder die
    Übertragung braucht nach § 53 Abs 2a keine Zustimmung, oder das Land hat ihr schriftlich zugestimmt (§ 53 Abs 2). `true` heißt nur, dass
    diese Bedingungen nicht entgegenstehen. `none` vor dem 1. Jänner 2024.
    @key p8/abs1
    @key p8/abs6 -/
def uebertragungZulaessig (stichtag : Datum) (e : Erwerber) (verpflichtet zustimmungGedeckt : Bool) : Option Bool :=
  if Datum.lt stichtag fassung8 then none
  else some (zustimmungGedeckt && (match e with
    | .person b s => b && s && verpflichtet
    | .gemeindeOderGbv w => w
    | .sonstige => false))

/-! ## Vermietung -/

/-- Wer vermietet bzw. mietet. -/
inductive Miete where
  /-- An eine Person zum eigenen Wohnen. -/
  | anPerson (beguenstigt : Bool)
  /-- Durch eine Gemeinde oder gemeinnützige Bauvereinigung an jemanden, der an Dienstnehmer weitergibt. -/
  | zurWeitergabeAnDienstnehmer (vermieterGemeindeOderGbv dienstnehmerBeguenstigt : Bool)
  /-- Durch eine Gemeinde oder gemeinnützige Bauvereinigung an eine Gebietskörperschaft oder eine Einrichtung nach § 7 Abs 1 Z 4 lit c: Die
      Beschränkung auf Dienstnehmer gilt nicht. -/
  | anKoerperschaft (vermieterGemeindeOderGbv weitergabeAnBeguenstigte : Bool)
  /-- An eine gemeinnützige juristische Person, die behinderte Menschen betreut, zur Überlassung an sie. -/
  | anBehindertenbetreuung (vermieterGemeindeOderGbv : Bool)
  deriving DecidableEq, Repr

/-- § 8 Abs 3 und 6: Zulässigkeit der Vermietung. Vermietung an eine Person ohne deren Verpflichtung zur ausschließlichen Nutzung
    (`verpflichtet`, Abs 6) ist unzulässig; bei juristischen Mietern ist ohne sie `offen`. `ausnahme`: Von Abs 3 ist nach Abs 3a
    abzusehen oder die Vermietung ist nach Abs 4 bewilligt; dann ist ein Mieter, an dem die Voraussetzungen des Abs 3 sonst scheiterten, nicht
    ausgeschlossen (`offen`; Abs 6 bleibt). Bei `anKoerperschaft` mit Weitergabe an nicht Begünstigte sagt der Text nur, dass die
    Beschränkung auf Dienstnehmer entfällt, und die Bedingung „begünstigte Personen“ steht im Satz über die Dienstnehmer: `offen`.
    `none` vor dem 1. Jänner 2024.
    @key p8/abs3 -/
def vermietungZulaessig (stichtag : Datum) (m : Miete) (verpflichtet ausnahme : Bool) : Option Wertung :=
  if Datum.lt stichtag fassung8 then none
  else
    -- Abs 6 trifft den Mieter; bei juristischen Mietern sagt der Text nicht, wer sich verpflichtet.
    let abs6 : Wertung := if verpflichtet then .ja else .offen
    -- Abs 3a und 4: Die Ausnahme hebt ein Scheitern an Abs 3 auf (offen), nicht die Verpflichtung nach Abs 6.
    let abs3 : Wertung → Wertung := fun w => if ausnahme && decide (w = .nein) then .offen else w
    some (match m with
      | .anPerson b =>
        if !b && ausnahme then .offen else if b && verpflichtet then .ja else .nein
      | .zurWeitergabeAnDienstnehmer v b => Wertung.und (abs3 (if v && b then .ja else .nein)) abs6
      | .anKoerperschaft v b => Wertung.und (abs3 (if !v then .nein else if b then .ja else .offen)) abs6
      | .anBehindertenbetreuung v => Wertung.und (abs3 (if v then .ja else .nein)) abs6)

/-- Ergebnis des Abs 3a. -/
inductive Absehen where
  /-- Von den Voraussetzungen des Abs 3 ist für höchstens drei Jahre abzusehen. -/
  | abzusehen
  /-- Die Voraussetzungen des Abs 3 gelten. -/
  | nein
  deriving DecidableEq, Repr

/-- § 8 Abs 3a: `monateOhneMieter` volle Monate der erfolglosen Suche, `nachweislicheBemuehungen` mehrfach, `fruehereAnwendungen` schon
    verbrauchte Anwendungen je Wohnung. `none` vor dem 12. September 2018.
    @key p8/abs3a -/
def abgehen (stichtag : Datum) (monateOhneMieter : Nat) (nachweislicheBemuehungen zustimmungDesLandes : Bool)
    (fruehereAnwendungen : Nat) : Option Absehen :=
  if Datum.lt stichtag fassung8a then none
  else some (if decide (6 ≤ monateOhneMieter) && nachweislicheBemuehungen && zustimmungDesLandes && decide (fruehereAnwendungen < 2)
    then .abzusehen else .nein)

/-! ## Zeitpunkt der Eigenschaft als begünstigte Person -/

/-- Der erste Vertrag, auf den § 8 Abs 5 abstellt. -/
inductive Erwerbsweg where
  /-- Anwartschafts- oder Kaufvertrag ohne vorherigen Mietvertrag. -/
  | ersterVertragKaufOderAnwartschaft
  /-- Mietvertrag als erster Vertrag. -/
  | miete
  /-- Kauf der Mietwohnung durch den bisherigen Mieter. -/
  | kaufDurchMieter
  deriving DecidableEq, Repr

/-- § 8 Abs 5: Die Person muss beim Abschluss des ersten Vertrages begünstigt sein. `beimMietvertrag`, `beimKauf`: die Lage bei Abschluss des
    Miet- bzw. des Kauf- oder Anwartschaftsvertrages. Kauft der bisherige Mieter, gilt der Mietvertrag als erster Vertrag.
    `none` vor dem 1. Jänner 2024.
    @key p8/abs5 -/
def bewerberEignung (stichtag : Datum) (weg : Erwerbsweg) (beimMietvertrag beimKauf : Bool) : Option Bool :=
  if Datum.lt stichtag fassung8 then none
  else some (match weg with
    | .ersterVertragKaufOderAnwartschaft => beimKauf
    | .miete => beimMietvertrag
    | .kaufDurchMieter => beimMietvertrag)

/-! ## Sätze -/

/-- Ohne Zustimmung des Landes bleibt Abs 3 anwendbar, wie lange auch gesucht wurde. -/
theorem ohne_zustimmung_kein_abgehen (s : Datum) (h : Datum.lt s fassung8a = false) (m n : Nat) (b : Bool) :
    abgehen s m b false n = some .nein := by simp [abgehen, h]

example : abgehen ⟨2026, 1, 1⟩ 48 true false 0 = some .nein := ohne_zustimmung_kein_abgehen _ (by decide) _ _ _

/-- Nach zwei Anwendungen keine dritte. -/
theorem dritte_anwendung_nie (s : Datum) (h : Datum.lt s fassung8a = false) (m n : Nat) (b z : Bool) (hn : 2 ≤ n) :
    abgehen s m b z n = some .nein := by
  have : ¬ n < 2 := by omega
  simp [abgehen, h, this]

example : abgehen ⟨2026, 1, 1⟩ 12 true true 2 = some .nein := dritte_anwendung_nie _ (by decide) _ _ _ _ (by decide)

/-- Beim Kauf durch den bisherigen Mieter ändert die Lage beim Kauf nichts am Ergebnis (ausgewiesen, folgt aus der Definition). -/
theorem kauf_durch_mieter_zaehlt_mietbeginn (s : Datum) (mietbeginn : Bool) :
    bewerberEignung s .kaufDurchMieter mietbeginn true = bewerberEignung s .kaufDurchMieter mietbeginn false := rfl

example : bewerberEignung ⟨2026, 1, 1⟩ .kaufDurchMieter true false = some true := by decide

/-! ## Beispiele -/

example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.person true true) true true = some true := by decide
example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.person true false) true true = some false := by decide
example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.person false true) true true = some false := by decide
example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.gemeindeOderGbv true) true true = some true := by decide
example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.gemeindeOderGbv false) true true = some false := by decide
example : uebertragungZulaessig ⟨2026, 1, 1⟩ .sonstige true true = some false := by decide
example : uebertragungZulaessig ⟨2023, 12, 31⟩ .sonstige true true = none := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anPerson true) true false = some .ja := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anPerson false) true false = some .nein := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.zurWeitergabeAnDienstnehmer true true) true false = some .ja := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.zurWeitergabeAnDienstnehmer false true) true false = some .nein := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.zurWeitergabeAnDienstnehmer true false) true false = some .nein := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anKoerperschaft true true) true false = some .ja := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anKoerperschaft true false) true false = some .offen := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anKoerperschaft false true) true false = some .nein := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anBehindertenbetreuung true) true false = some .ja := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anBehindertenbetreuung false) true false = some .nein := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anPerson false) true true = some .offen := by decide
/-- § 8 Abs 3a: Auch bei Weitergabe an Dienstnehmer ist mit der Ausnahme nicht Begünstigte nicht ausgeschlossen. -/
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.zurWeitergabeAnDienstnehmer true false) true true = some .offen := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anPerson true) false true = some .nein := by decide
/-- § 53 Abs 2: ohne Zustimmung bei einverleibtem Veräußerungsverbot keine Übertragung. -/
example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.person true true) true false = some false := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anBehindertenbetreuung true) false false = some .offen := by decide
example : abgehen ⟨2026, 1, 1⟩ 6 true true 1 = some .abzusehen := by decide
example : abgehen ⟨2026, 1, 1⟩ 5 true true 0 = some .nein := by decide
example : abgehen ⟨2026, 1, 1⟩ 6 false true 0 = some .nein := by decide
example : abgehen ⟨2018, 9, 11⟩ 6 true true 0 = none := by decide
example : bewerberEignung ⟨2026, 1, 1⟩ .miete false true = some false := by decide
example : bewerberEignung ⟨2026, 1, 1⟩ .ersterVertragKaufOderAnwartschaft false true = some true := by decide
example : bewerberEignung ⟨2023, 12, 31⟩ .miete true true = none := by decide
example : uebertragungZulaessig ⟨2026, 1, 1⟩ (.person true true) false true = some false := by decide
example : vermietungZulaessig ⟨2026, 1, 1⟩ (.anPerson true) false false = some .nein := by decide

end AustrianLawLean.StmkWFG.Nutzung
