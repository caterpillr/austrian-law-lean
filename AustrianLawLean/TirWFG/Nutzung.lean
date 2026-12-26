import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Wohnbauförderungsgesetz 1991: alte Wohnung aufgeben, Übertragen und Vermieten (§ 18 Abs 3 bis 5 TWFG 1991)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer `20000205`), Fassung vom 26. Dezember 2026:
§ 18 (`LTI40033766`, seit 1. Juli 2012). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 18 Abs 3:** „Natürlichen Personen wird eine Förderung für die Errichtung oder den Erwerb eines Eigenheimes oder einer
  Wohnung nur gewährt, wenn sie sich verpflichten, ihr Eigentums- oder Nutzungsrecht an der bisher zur Befriedigung ihres
  regelmäßigen Wohnbedürfnisses verwendeten Wohnung binnen sechs Monaten nach dem Bezug der geförderten Wohnung aufzugeben.
  Ausnahmen davon sind insbesondere dann zulässig, wenn die Wohnung aus beruflichen Gründen weiterhin dringend benötigt wird oder
  wenn volljährige Verwandte in gerader Linie die Wohnung zur Befriedigung ihres regelmäßigen Wohnbedürfnisses verwenden.“
* **§ 18 Abs 4:** „Geförderte Eigenheime und Wohnungen dürfen nur begünstigten Personen, die österreichische Staatsbürger sind,
  Gemeinden sowie Unternehmungen, an denen Gemeinden oder Gemeindeverbände mit mehr als 50 v. H. des Stamm-, Grund- oder
  Eigenkapitals beteiligt sind, ins Eigentum oder Wohnungseigentum übertragen werden. Geförderte Wohnungen dürfen auch natürlichen
  oder juristischen Personen und eingetragenen Personengesellschaften mit Sitz in Österreich zur Weitergabe an Dienstnehmer –
  unter Zugrundelegung der dafür vorgesehenen Förderung – übertragen werden.“
* **§ 18 Abs 5:** „Geförderte Eigenheime und Wohnungen dürfen nur an begünstigte Personen oder an die im § 17 Abs. 2 lit. e
  genannten Rechtsträger zur Unterbringung begünstigter Personen vermietet werden. Gemeinnützige Bauvereinigungen und Gemeinden
  dürfen geförderte Wohnungen auch an natürliche oder juristische Personen und eingetragene Personengesellschaften zur Weitergabe
  an Dienstnehmer – unter Zugrundelegung der dafür vorgesehenen Förderung – vermieten. Ist der Mieter eine Gebietskörperschaft, so
  gilt die Beschränkung der Weitergabe nur an Dienstnehmer nicht.“

## Geltungsbeginn

`aufgabeEnde`, `aufgabeRechtzeitig`, `erwerberImKreis` und `mieterImKreis` antworten erst ab dem 1. Juli 2012
(Fassung des § 18); vorher `none`. Die früheren Fassungen sind nicht modelliert. Nach § 45 Abs 9 gilt § 18 auch für Vorhaben mit
Förderungen nach den früheren Gesetzen. Den früheren Nachlass (§ 45 Abs 10) prüft `TirWFG.Eigentum.nachlassZuBeruecksichtigen`.

## Rechtsprechung

Abgefragt am 26. 12. 2026 mit `ris.py judikatur`: die Norm ‚TWFG 1991 §18‘ (VwGH und LVwG) ohne Treffer; die Volltextsuche
‚Wohnbauförderungsgesetz‘ (LVwG 48, VwGH 30 Treffer) ergab nach den Normangaben keine Entscheidung zu § 18.

## Befunde

* **Die Ausnahmen von der Aufgabe der alten Wohnung sind nicht abschließend** (`ausnahme_nie_ausgeschlossen`): „insbesondere“.
  Wer keinen der beiden genannten Gründe hat, ist nicht sicher ohne Ausnahme; das Modell antwortet `offen`.
* **Beim Mieterkreis verlangt das Gesetz keine Staatsbürgerschaft, beim Übertragen ins Eigentum schon** (`miete_ohne_staatsbuergerschaft`): Abs 5
  verlangt für den Mieter nur, dass er begünstigt ist; Abs 4 verlangt für den Erwerber begünstigte Personen, „die österreichische
  Staatsbürger sind“ (dazu Gleichgestellte nach § 17a).
* **Gemeindeunternehmen brauchen mehr als die Hälfte** (`unternehmung_mehr_als_haelfte`): genau 50 % genügen nicht.

## Annahmen und Lesarten

* Die Sechsmonatsfrist rechnet nach § 902 Abs 2 ABGB (`plusMonate`), das Ende rückt nach der gewählten Regel (Voreinstellung
  `Regel.zivilrecht`, § 903 Satz 3 ABGB), weil die Frist eine vom Förderungswerber übernommene Verpflichtung ist.
* Ob eine Person begünstigt ist (§ 18 Abs 2), ist eine Wertung des Aufrufers.
* `erwerberImKreis` und `mieterImKreis` setzen voraus, dass das Objekt ein gefördertes ist.
* Ohne Sitz in Österreich ist die Übertragung zur Weitergabe an Dienstnehmer `offen`, weil § 17a Abs 2 und 3 Gesellschaften
  anderer Staaten gleichstellen können.

## Nicht modelliert

* § 18 Abs 1 und 2 (begünstigte Person): siehe `TirWFG.Foerderungswerber`.
* § 18 Abs 6 (Förderung für nahestehende begünstigte Personen), die Auflage zur Aufgabe weiterer Wohnungen (Abs 3 Satz 3) und
  ihre Frist.
* Ob überhaupt vermietet werden darf (etwa § 23 Abs 2 lit a, Zusicherung) und die Folgen eines Verstoßes: siehe
  `TirWFG.Kuendigung`; die Funktionen hier prüfen nur den Personenkreis.
* @nicht-modelliert 20000205/p18/abs1: Begünstigung im Zeitpunkt des Ansuchens; Gegenstand von `Foerderungswerber`.
* @nicht-modelliert 20000205/p18/abs2: Begriff der begünstigten Person; Gegenstand von `Foerderungswerber`.
* @nicht-modelliert 20000205/p18/abs6: Befugnis zur Förderung von Wohnungen für nahestehende Personen nach § 15 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 Abs 3 bis 5 TWFG 1991 | `ausnahme_nie_ausgeschlossen`, `miete_ohne_staatsbuergerschaft`

namespace AustrianLawLean.TirWFG.Nutzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende

/-- Fassung des § 18. -/
def fassung18Ab : Datum := ⟨2012, 7, 1⟩

/-! ## Aufgabe der bisherigen Wohnung (§ 18 Abs 3) -/

/-- Die Gründe für eine Ausnahme: die beiden genannten und jeder andere („insbesondere“). -/
inductive Ausnahmegrund where
  /-- Die Wohnung wird aus beruflichen Gründen weiterhin dringend benötigt. -/
  | beruflich (dringendBenoetigt : Wertung)
  /-- Volljährige Verwandte in gerader Linie verwenden die Wohnung zu ihrem regelmäßigen Wohnbedürfnis. -/
  | verwandteGeradeLinie (volljaehrig : Bool)
  /-- Ein anderer Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 18 Abs 3 Satz 2: Ist eine Ausnahme zulässig? `ja` bei den genannten Gründen (eine Befugnis, kein Anspruch), sonst `offen`,
    weil die Aufzählung nicht abschließend ist.
    @key p18/abs3 -/
def ausnahmeZulaessig : Ausnahmegrund → Wertung
  | .beruflich .ja => .ja
  | .verwandteGeradeLinie true => .ja
  | _ => .offen

/-- § 18 Abs 3 Satz 1: Die Pflicht trifft natürliche Personen bei Errichtung oder Erwerb eines Eigenheimes oder einer Wohnung.
    Nach Satz 4 gelten die Bestimmungen auch für sonstige Nutzungsberechtigte geförderter Wohnungen. -/
def aufgabePflicht (natuerlichePerson errichtungOderErwerb sonstigerNutzungsberechtigter : Bool) : Bool :=
  natuerlichePerson && (errichtungOderErwerb || sonstigerNutzungsberechtigter)

/-- § 18 Abs 3 Satz 1: Ende der sechs Monate nach dem Bezug der geförderten Wohnung; `none` vor dem 1. Juli 2012. -/
def aufgabeEnde (bezug : Datum) (r : Regel := Regel.zivilrecht) (k : Fristkalender := argKalender) : Option Ende :=
  if Datum.lt bezug fassung18Ab then none
  else some (Regel.ende r k (bezug.plusMonate 6).toTag)

/-- Wurde die alte Wohnung am Tag `aufgabe` rechtzeitig aufgegeben? Eine Aufgabe bis zum Bezug ist jedenfalls rechtzeitig. -/
def aufgabeRechtzeitig (bezug aufgabe : Datum) (r : Regel := Regel.zivilrecht) (k : Fristkalender := argKalender) :
    Option Wertung :=
  (aufgabeEnde bezug r k).map fun e => if Datum.le aufgabe bezug then .ja else e.rechtzeitig aufgabe.toTag

/-! ## Übertragen (§ 18 Abs 4) und Vermieten (§ 18 Abs 5) -/

/-- Was übertragen oder vermietet wird. -/
inductive Objekt where
  | eigenheim
  | wohnung
  deriving DecidableEq, Repr

/-- Der Erwerber nach § 18 Abs 4. -/
inductive Erwerber where
  /-- Natürliche Person: begünstigt (§ 18 Abs 2) und österreichischer Staatsbürger oder gleichgestellt (§ 17a). -/
  | person (beguenstigt oesterreicherOderGleichgestellt : Wertung)
  | gemeinde
  /-- Unternehmung mit Beteiligung von Gemeinden oder Gemeindeverbänden in Basispunkten (10 000 = 100 %). -/
  | unternehmung (gemeindeanteilBp : Nat)
  /-- Natürliche oder juristische Person oder eingetragene Personengesellschaft zur Weitergabe an Dienstnehmer. -/
  | weitergabeDienstnehmer (sitzInOesterreich : Bool)
  deriving DecidableEq, Repr

/-- § 18 Abs 4: Gehört der Erwerber zum Kreis, dem übertragen werden darf („nur“, eine notwendige Bedingung)? `none` vor dem 1. Juli 2012. Die Weitergabe an Dienstnehmer gilt nur für Wohnungen.
    @key p18/abs4 -/
def erwerberImKreis (o : Objekt) (e : Erwerber) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag fassung18Ab then none
  else some <|
    match e with
    | .person b s => Wertung.und b s
    | .gemeinde => .ja
    | .unternehmung bp => Wertung.ofBool (decide (bp > 5000))
    | .weitergabeDienstnehmer sitz => if o == .wohnung then (if sitz then .ja else .offen) else .nein

/-- Der Mieter nach § 18 Abs 5. -/
inductive Mieter where
  /-- Begünstigte Person; die Staatsbürgerschaft verlangt Abs 5 nicht. -/
  | person (beguenstigt : Wertung)
  /-- Rechtsträger nach § 17 Abs 2 lit e zur Unterbringung begünstigter Personen. -/
  | rechtstraegerLitE (zurUnterbringungBeguenstigter : Bool)
  /-- Natürliche oder juristische Person oder eingetragene Personengesellschaft zur Weitergabe an Dienstnehmer. -/
  | weitergabe
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 18 Abs 5 Satz 1 und 2: Gehört der Mieter zum Kreis, an den vermietet werden darf (notwendige Bedingung)? Die Vermietung zur Weitergabe an Dienstnehmer steht nur gemeinnützigen
    Bauvereinigungen und Gemeinden und nur für Wohnungen offen. `none` vor dem 1. Juli 2012.
    @key p18/abs5/satz1
    @key p18/abs5/satz2 -/
def mieterImKreis (o : Objekt) (m : Mieter) (vermieterBauvereinigungOderGemeinde : Bool) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag fassung18Ab then none
  else some <|
    match m with
    | .person b => b
    | .rechtstraegerLitE z => Wertung.ofBool z
    | .weitergabe => Wertung.ofBool (vermieterBauvereinigungOderGemeinde && o == .wohnung)
    | .sonstiger => .nein

/-- § 18 Abs 5 Satz 3: Ist die Weitergabe auf Dienstnehmer beschränkt? Nicht, wenn der Mieter eine Gebietskörperschaft ist.
    @key p18/abs5/satz3 -/
def weitergabeNurAnDienstnehmer (mieterGebietskoerperschaft : Bool) : Bool := !mieterGebietskoerperschaft

/-! ## Beispiele -/

theorem ausnahme_nie_ausgeschlossen (g : Ausnahmegrund) : ausnahmeZulaessig g ≠ .nein := by
  cases g with
  | beruflich w => cases w <;> decide
  | verwandteGeradeLinie v => cases v <;> decide
  | sonstiger => decide

example : ausnahmeZulaessig (.beruflich .ja) = .ja ∧ ausnahmeZulaessig (.beruflich .nein) = .offen ∧
    ausnahmeZulaessig (.verwandteGeradeLinie false) = .offen := by decide

example : aufgabePflicht true true false = true ∧ aufgabePflicht true false true = true ∧
    aufgabePflicht false true false = false ∧ aufgabePflicht true false false = false := by decide

/-- Bezug am 1. September 2025: Die sechs Monate enden am Sonntag, dem 1. März 2026, also am Montag, dem 2. März. -/
theorem aufgabe_grenze :
    aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧ aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    aufgabeRechtzeitig ⟨2025, 9, 1⟩ ⟨1999, 1, 1⟩ = some .ja ∧
    aufgabeRechtzeitig ⟨2012, 6, 30⟩ ⟨2012, 12, 30⟩ = none := by decide +kernel

theorem unternehmung_mehr_als_haelfte :
    erwerberImKreis .wohnung (.unternehmung 5000) ⟨2025, 1, 1⟩ = some .nein ∧
    erwerberImKreis .wohnung (.unternehmung 5001) ⟨2025, 1, 1⟩ = some .ja := by decide +kernel

/-- Ein begünstigter Ausländer, der nicht gleichgestellt ist, darf mieten, aber nicht ins Eigentum erwerben. -/
theorem miete_ohne_staatsbuergerschaft :
    mieterImKreis .wohnung (.person .ja) false ⟨2025, 1, 1⟩ = some .ja ∧
    erwerberImKreis .wohnung (.person .ja .nein) ⟨2025, 1, 1⟩ = some .nein := by decide +kernel

example : erwerberImKreis .eigenheim .gemeinde ⟨2025, 1, 1⟩ = some .ja ∧
    erwerberImKreis .wohnung (.weitergabeDienstnehmer true) ⟨2025, 1, 1⟩ = some .ja ∧
    erwerberImKreis .eigenheim (.weitergabeDienstnehmer true) ⟨2025, 1, 1⟩ = some .nein ∧
    erwerberImKreis .wohnung (.weitergabeDienstnehmer false) ⟨2025, 1, 1⟩ = some .offen ∧
    mieterImKreis .wohnung .weitergabe true ⟨2025, 1, 1⟩ = some .ja ∧
    mieterImKreis .wohnung .weitergabe false ⟨2025, 1, 1⟩ = some .nein ∧
    mieterImKreis .eigenheim .weitergabe true ⟨2025, 1, 1⟩ = some .nein ∧
    mieterImKreis .wohnung (.rechtstraegerLitE true) false ⟨2025, 1, 1⟩ = some .ja ∧
    mieterImKreis .wohnung .sonstiger true ⟨2025, 1, 1⟩ = some .nein ∧
    mieterImKreis .wohnung .sonstiger true ⟨2012, 6, 30⟩ = none ∧
    weitergabeNurAnDienstnehmer true = false ∧ weitergabeNurAnDienstnehmer false = true := by decide +kernel

end AustrianLawLean.TirWFG.Nutzung
