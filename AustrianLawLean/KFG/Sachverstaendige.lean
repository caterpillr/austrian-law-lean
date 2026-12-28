import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sachverständige für Fahrzeuge und Fahrlehrerprüfung (§§ 124, 125, 127 bis 129 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 124 (`NOR40277059`), § 125 (`NOR40251930`), § 127 (`NOR40089399`), § 128 (`NOR12147272`), § 129 (`NOR40026766`). § 126 ist seit 1. November 1997 aufgehoben (§ 135 Abs 6). Was die Sachverständigen begutachten, steht in `KFG.Einzelgenehmigung` und `KFG.Fahrlehrer`.

* **Wer das Auto begutachtet:** Für ganze Typen bestellt der Minister die Sachverständigen, für einzelne Autos der Landeshauptmann. Die Listen darf jeder ansehen.
* **Ausbildung:** Verlangt ist meist ein Studium in Maschinenbau oder Elektrotechnik. Für einzelne Autos kann der Landeshauptmann auch Kfz-Meister mit Matura bestellen.
* **Führerschein:** B seit mindestens drei Jahren und dazu C. Nur die Juristen in der Fahrlehrerprüfung brauchen kein C.
* **Fünf Jahre:** Länger darf eine Bestellung nicht dauern.
* **Beamte:** Für Gutachten in der Dienstzeit bekommen sie im Jahr höchstens 2.725 Euro.
* **Seit wann:** § 124 gilt in dieser Fassung seit 24. April 2026, § 125 seit 21. April 2023, § 127 seit 1. August 2007, § 128 seit 21. Dezember 1977 und § 129 seit 1. Jänner 2002. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §124` 2 Treffer, `§125` 8, `§127` 1, `§128` 2, `§129` 2. OGH `§125` 1. VfGH `§124` 1, `§127` 1, `§129` 11. Alle gelesen.

* **VwGH 90/11/0094, 20. 11. 1990** (`ECLI:AT:VWGH:1990:1990110094.X01`): Das Gesetz nennt nur Voraussetzungen. Einen Anspruch auf Bestellung hat niemand, der nicht im öffentlichen Dienst steht.
* **VwGH 2004/11/0130, 24. 2. 2005** (`ECLI:AT:VWGH:2005:2004110130.X01`): Die Gründe für die Enthebung stehen abschließend in § 128. Fehlende Vertrauenswürdigkeit nennt er nicht. Es ging um einen Arzt nach dem Führerscheingesetz.
* **VfGH A 15/74, A 1/75, 22. 10. 1975** (`ECLI:AT:VFGH:1975:A15.1975`): Der jährliche Höchstbetrag für Beamte ist nicht verfassungswidrig. Gutachten gehören grundsätzlich zu ihrem Dienst.
* **OGH 15 Os 24/89, 13 Os 123/89** (`RS0065566`, 23. 11. 1989): Wer als Sachverständiger ein positives Gutachten ausstellt, obwohl er festgestellt hat, dass das Auto nicht sicher ist, begeht Amtsmissbrauch.

## Zweifel

* **Zu wenige mit Studium:** Die Behörde darf Bachelor und HTL nehmen, wenn die Zahl der übrigen „nicht ausreicht“. Ab wann das so ist, sagt das Gesetz nicht. Eingabe des Modells.
* **Studium an einer Fachhochschule oder im Ausland:** Das Gesetz nennt nur Technische Universitäten in Österreich. Andere Abschlüsse zählen, wenn die Ausbildung gleichwertig ist. Ob sie es ist, ist eine Eingabe.
* **Gleichwertige Ausbildung bei der Fahrlehrerprüfung:** Drei Jahre Erfahrung als Fahrprüfer verlangt das Modell auch dann. Der Text zählt sie in derselben lit auf wie die Ausbildung.
* **Dürfen heißt nicht müssen:** Das Modell sagt nur, wer bestellt werden darf. Einen Anspruch auf Bestellung nennt das Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10011384/p124/abs1/satz1: Der Minister bestellt Sachverständige für Typen.
* @nicht-modelliert 10011384/p124/abs1/satz3: Öffentliche Liste beim Ministerium.
* @nicht-modelliert 10011384/p124/abs1/satz4: Wie viele Bedienstete von Ministerien und Ländern auf der Liste stehen müssen.
* @nicht-modelliert 10011384/p124/abs2/z1/litc/satz2: Pflichten gegenüber der Dienstbehörde bleiben.
* @nicht-modelliert 10011384/p125/abs1/satz1: Der Landeshauptmann bestellt Sachverständige für einzelne Fahrzeuge.
* @nicht-modelliert 10011384/p125/abs1/satz3: Öffentliche Liste beim Landeshauptmann.
* @nicht-modelliert 10011384/p125/abs2/z1/litc/satz2: Pflichten gegenüber der Dienstbehörde bleiben.
* @nicht-modelliert 10011384/p125/abs3/satz2: Die Feststellung gilt in ganz Österreich.
* @nicht-modelliert 10011384/p125/abs4/s1/satz2: Die Feststellung gilt in ganz Österreich.
* @nicht-modelliert 10011384/p127/abs1/satz1: Der Landeshauptmann bestellt Sachverständige für die Lehrbefähigung.
* @nicht-modelliert 10011384/p127/abs1/satz3: Öffentliche Liste beim Landeshauptmann.
* @nicht-modelliert 10011384/p127/abs2/litb/satz2: Pflichten gegenüber der Dienstbehörde bleiben.
* @nicht-modelliert 10011384/p127/abs3/litc/satz2: Pflichten gegenüber der Dienstbehörde bleiben.
* @nicht-modelliert 10011384/p127/abs4/satz2: Die Feststellung gilt in ganz Österreich.
* @nicht-modelliert 10011384/p128/abs1/satz2: Gutachten zum verlangten Zeitpunkt.
* @nicht-modelliert 10011384/p128/abs1/satz3: Bindung an Weisungen der Behörde.
* @nicht-modelliert 10011384/p129/abs1/satz1: Vergütung für Gutachten.
* @nicht-modelliert 10011384/p129/abs1/satz2: Wofür die Vergütung gebührt.
* @nicht-modelliert 10011384/p129/abs1/z1: Vergütung für bestellte Sachverständige.
* @nicht-modelliert 10011384/p129/abs1/z2: Vergütung für ermächtigte Vereine und Betriebe.
* @nicht-modelliert 10011384/p129/abs2: Welche Gebietskörperschaft zahlt.
* @nicht-modelliert 10011384/p129/abs4: Ermächtigung für eine Verordnung über die Höhe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 124, 125, 127 bis 129 KFG: Sachverständige für Typen, einzelne Fahrzeuge und Fahrlehrerprüfung (Ausbildung, Führerschein, höchstens fünf Jahre, Enthebung, Vergütung bis 2.725 Euro) | `sachverstaendige_ausbildung`, `sachverstaendige_kfz_meister`, `sachverstaendige_enthebung`, `sachverstaendige_verguetung`

namespace AustrianLawLean.KFG.Sachverstaendige

open Grundlagen (Datum)

/-! ### Wer bestellt werden darf -/

/-- Wofür die Person bestellt werden soll. -/
inductive Aufgabe where
  /-- § 124: ganze Typen. -/
  | type
  /-- § 125: einzelne Fahrzeuge. -/
  | einzelfahrzeug
  /-- § 127 Abs 2: Lehrbefähigung, rechtlicher Teil. -/
  | lehrbefaehigungRecht
  /-- § 127 Abs 3: Lehrbefähigung, technischer Teil. -/
  | lehrbefaehigungTechnik
  deriving DecidableEq, Repr

/-- Ausbildung der Person. -/
inductive Ausbildung where
  /-- Diplom oder Master in Maschinenbau oder Elektrotechnik an einer österreichischen Technischen Universität. -/
  | studium
  /-- Bachelor in diesen Fächern oder Matura an einer passenden HTL. -/
  | bachelorOderHtl
  /-- Andere Ausbildung, die als gleichwertig festgestellt ist. -/
  | gleichwertig
  /-- Meisterprüfung für Kfz-Technik und dazu Reifeprüfung oder Berufsreifeprüfung. `befaehigt`: Der Landeshauptmann hat die fachliche Befähigung festgestellt. -/
  | meisterMitMatura (befaehigt : Bool)
  /-- Jurist. -/
  | recht
  | andere
  deriving DecidableEq, Repr

/-- Die Person. -/
structure Person where
  /-- Bediensteter von Bund, Land oder Gemeinde, mit Kraftfahrwesen befasst, bei Juristen rechtskundig. -/
  bediensteter : Bool
  /-- Die Dienstbehörde stimmt zu, auch zu Ausmaß und Zeiten. -/
  dienstbehoerdeStimmtZu : Bool
  /-- Österreicher oder Angehöriger eines EWR-Staats. -/
  ewrBuerger : Bool
  ausbildung : Ausbildung
  /-- Volle Jahre Tätigkeit im Kraftfahrwesen. -/
  jahreKraftfahrwesen : Nat
  /-- Volle Jahre seit dem Führerschein B. -/
  jahreKlasseB : Nat
  klasseC : Bool
  /-- Volle Jahre Erfahrung als Fahrprüfer. -/
  jahreFahrpruefer : Nat
  /-- Für diese Begutachtung besonders geeignet. -/
  geeignet : Bool
  deriving DecidableEq, Repr

/-- § 124 Abs 2 und 3, § 125 Abs 2 und 3, § 127 Abs 3 und 4: Reicht die Ausbildung? `zuWenige`: Es gibt nicht genug Personen mit Studium. Bei Typen (§ 124) gilt die Erleichterung nur für Bedienstete und nur für Gutachten zu § 35, bei einzelnen Fahrzeugen für alle.
    * @key 10011384/p124/abs2/z1/lita
    * @key 10011384/p124/abs2/z2/litb
    * @key 10011384/p124/abs3
    * @key 10011384/p125/abs2/z1/lita
    * @key 10011384/p125/abs2/z2/litb
    * @key 10011384/p125/abs3/satz1
    * @key 10011384/p127/abs4/satz1 -/
def ausbildungReicht (a : Aufgabe) (bediensteter zuWenige : Bool) : Ausbildung → Bool
  | .studium | .gleichwertig => a != .lehrbefaehigungRecht
  | .bachelorOderHtl => zuWenige && (match a with
      | .type => bediensteter
      | .einzelfahrzeug | .lehrbefaehigungTechnik => true
      | .lehrbefaehigungRecht => false)
  | .meisterMitMatura befaehigt => a == .einzelfahrzeug && befaehigt
  | .recht => a == .lehrbefaehigungRecht
  | .andere => false

/-- § 124 Abs 2 Z 1 lit b und Z 2 lit d, § 125 ebenso und Abs 4 Z 4, § 127 Abs 2 lit a und Abs 3 lit b: Passt der Führerschein? B seit drei Jahren und C; für Juristen genügt B.
    * @key 10011384/p124/abs2/z1/litb
    * @key 10011384/p124/abs2/z2/litd
    * @key 10011384/p125/abs2/z1/litb
    * @key 10011384/p125/abs2/z2/litd
    * @key 10011384/p125/abs4/z4
    * @key 10011384/p127/abs2/lita
    * @key 10011384/p127/abs3/litb -/
def fuehrerscheinPasst (a : Aufgabe) (p : Person) : Bool := decide (3 ≤ p.jahreKlasseB) && (p.klasseC || a == .lehrbefaehigungRecht)

/-- §§ 124, 125 und 127: Darf die Person bestellt werden? Bedienstete brauchen die Zustimmung ihrer Dienststelle, andere Personen drei Jahre Praxis und die Staatsbürgerschaft eines EWR-Staats. Für die Lehrbefähigung kommen nur Bedienstete in Frage. Kfz-Meister brauchen immer drei Jahre Praxis, für sie gelten die Regeln über Dienststelle und Staatsbürgerschaft nicht.
    * @key 10011384/p124/abs1/satz2
    * @key 10011384/p124/abs2/satz1
    * @key 10011384/p124/abs2/z1/satz1
    * @key 10011384/p124/abs2/z1/litc/satz1
    * @key 10011384/p124/abs2/z2/satz1
    * @key 10011384/p124/abs2/z2/lita
    * @key 10011384/p124/abs2/z2/litc
    * @key 10011384/p125/abs1/satz2
    * @key 10011384/p125/abs2/satz1
    * @key 10011384/p125/abs2/z1/satz1
    * @key 10011384/p125/abs2/z1/litc/satz1
    * @key 10011384/p125/abs2/z2/satz1
    * @key 10011384/p125/abs2/z2/lita
    * @key 10011384/p125/abs2/z2/litc
    * @key 10011384/p125/abs4/satz1
    * @key 10011384/p125/abs4/z1
    * @key 10011384/p125/abs4/z2
    * @key 10011384/p125/abs4/z3
    * @key 10011384/p125/abs4/s1/satz1
    * @key 10011384/p127/abs1/satz2
    * @key 10011384/p127/abs2/satz1
    * @key 10011384/p127/abs2/litb/satz1
    * @key 10011384/p127/abs3/satz1
    * @key 10011384/p127/abs3/lita
    * @key 10011384/p127/abs3/litc/satz1 -/
def darfBestelltWerden (a : Aufgabe) (zuWenige : Bool) (p : Person) : Bool :=
  let praxis := decide (3 ≤ p.jahreKraftfahrwesen)
  p.geeignet && fuehrerscheinPasst a p && ausbildungReicht a p.bediensteter zuWenige p.ausbildung && (match p.ausbildung, a with
    | .meisterMitMatura _, _ => praxis
    | _, .type | _, .einzelfahrzeug => if p.bediensteter then p.dienstbehoerdeStimmtZu else p.ewrBuerger && praxis
    | _, .lehrbefaehigungRecht => p.bediensteter && p.dienstbehoerdeStimmtZu
    | _, .lehrbefaehigungTechnik => p.bediensteter && p.dienstbehoerdeStimmtZu && decide (3 ≤ p.jahreFahrpruefer))

/-! ### Dauer und Enthebung (§ 128) -/

/-- § 128 Abs 1 Satz 1: Bis wann darf die Bestellung höchstens dauern?
    * @key 10011384/p128/abs1/satz1 -/
def bestelltHoechstensBis (bestellt : Datum) : Datum := bestellt.plusJahre 5

/-- Anlass für eine Enthebung. -/
inductive Anlass where
  | eigenerAntrag
  | nichtMehrGeeignet
  | weisungNichtBefolgt
  /-- Die Dienststelle widerruft ihre Zustimmung. -/
  | zustimmungWiderrufen
  /-- Ein Gutachten wurde abgelehnt. `guterGrund`: aus einem berücksichtigungswürdigen Grund. -/
  | gutachtenAbgelehnt (guterGrund : Bool)
  deriving DecidableEq, Repr

/-- Was die Behörde tun muss oder kann. -/
inductive Enthebung where
  | muss
  | kann
  | keine
  deriving DecidableEq, Repr

/-- § 128 Abs 2: Wird der Sachverständige enthoben?
    * @key 10011384/p128/abs2/satz1
    * @key 10011384/p128/abs2/satz2 -/
def enthebung : Anlass → Enthebung
  | .gutachtenAbgelehnt guterGrund => if guterGrund then .keine else .kann
  | _ => .muss

/-! ### Vergütung (§ 129) -/

/-- § 129 Abs 1 Schlussteil Satz 2: Höchste Vergütung im Kalenderjahr in Euro. `none`: keine Grenze. Sie gilt für aktive Bedienstete, die in der Dienstzeit begutachten.
    * @key 10011384/p129/abs1/s1/satz2 -/
def jahresgrenzeEuro (bediensteter ruhestand inDienstzeit : Bool) : Option Nat := if bediensteter && !ruhestand && inDienstzeit then some 2725 else none

/-- § 129 Abs 1 Schlussteil Satz 1: Gibt es Geld für versäumte Zeit? Nicht für aktive Bedienstete.
    * @key 10011384/p129/abs1/s1/satz1 -/
def zeitversaeumnisBezahlt (bediensteter ruhestand : Bool) : Bool := !bediensteter || ruhestand

/-- § 129 Abs 3: Was bekommt der Dienstgeber des Sachverständigen, wenn eine andere Gebietskörperschaft das Gutachten holt? Die Hälfte der Vergütung, in Cent, abgerundet.
    * @key 10011384/p129/abs3 -/
def ersatzAnDienstgeberCent (verguetungCent : Nat) : Nat := verguetungCent / 2

/-! ### Beispiele -/

/-- Beamter der Landesprüfstelle mit Studium. -/
def musterBeamter : Person :=
  { bediensteter := true, dienstbehoerdeStimmtZu := true, ewrBuerger := true, ausbildung := .studium, jahreKraftfahrwesen := 3, jahreKlasseB := 3, klasseC := true, jahreFahrpruefer := 3, geeignet := true }

/-- Freier Ziviltechniker mit Studium. -/
def musterFreier : Person := { musterBeamter with bediensteter := false, dienstbehoerdeStimmtZu := false, jahreFahrpruefer := 0 }

/-- Kfz-Meister mit Matura. -/
def musterMeister : Person := { musterFreier with ausbildung := .meisterMitMatura true }

/-! ### Sätze -/

/-- **Ausbildung:** Mit Studium geht es für Typen und einzelne Autos. Bachelor oder HTL reicht nur, wenn es zu wenige andere gibt, bei Typen nur für Bedienstete. -/
theorem sachverstaendige_ausbildung :
    darfBestelltWerden .type false musterBeamter = true ∧ darfBestelltWerden .type false musterFreier = true ∧ darfBestelltWerden .einzelfahrzeug false musterFreier = true ∧
    darfBestelltWerden .type false { musterBeamter with ausbildung := .bachelorOderHtl } = false ∧ darfBestelltWerden .type true { musterBeamter with ausbildung := .bachelorOderHtl } = true ∧
    darfBestelltWerden .type true { musterFreier with ausbildung := .bachelorOderHtl } = false ∧ darfBestelltWerden .einzelfahrzeug true { musterFreier with ausbildung := .bachelorOderHtl } = true ∧ darfBestelltWerden .einzelfahrzeug false { musterFreier with ausbildung := .bachelorOderHtl } = false ∧
    darfBestelltWerden .type false { musterFreier with ausbildung := .gleichwertig } = true ∧ darfBestelltWerden .type true { musterFreier with ausbildung := .andere } = false := by decide

/-- **Führerschein und Praxis:** B seit drei Jahren und C. Wer nicht beim Staat arbeitet, braucht dazu drei Jahre Praxis und einen Pass aus dem EWR; Bedienstete brauchen die Zustimmung ihrer Dienststelle. -/
theorem sachverstaendige_voraussetzungen :
    darfBestelltWerden .type false { musterBeamter with jahreKlasseB := 2 } = false ∧ darfBestelltWerden .type false { musterBeamter with klasseC := false } = false ∧ darfBestelltWerden .type false { musterBeamter with geeignet := false } = false ∧
    darfBestelltWerden .type false { musterBeamter with dienstbehoerdeStimmtZu := false } = false ∧ darfBestelltWerden .type false { musterBeamter with ewrBuerger := false, jahreKraftfahrwesen := 0 } = true ∧
    darfBestelltWerden .einzelfahrzeug false { musterFreier with jahreKraftfahrwesen := 2 } = false ∧ darfBestelltWerden .einzelfahrzeug false { musterFreier with ewrBuerger := false } = false := by decide

/-- **Kfz-Meister:** mit Matura und drei Jahren Praxis nur für einzelne Autos, nicht für Typen, und nur wenn der Landeshauptmann die Befähigung feststellt. -/
theorem sachverstaendige_kfz_meister :
    darfBestelltWerden .einzelfahrzeug false musterMeister = true ∧ darfBestelltWerden .type true musterMeister = false ∧ darfBestelltWerden .lehrbefaehigungTechnik true { musterMeister with bediensteter := true, dienstbehoerdeStimmtZu := true, jahreFahrpruefer := 3 } = false ∧
    darfBestelltWerden .einzelfahrzeug false { musterMeister with ausbildung := .meisterMitMatura false } = false ∧ darfBestelltWerden .einzelfahrzeug false { musterMeister with jahreKraftfahrwesen := 2 } = false ∧ darfBestelltWerden .einzelfahrzeug false { musterMeister with ewrBuerger := false } = true := by decide

/-- **Fahrlehrerprüfung:** nur Bedienstete. Techniker brauchen drei Jahre Erfahrung als Fahrprüfer, Juristen kommen ohne C aus. -/
theorem sachverstaendige_lehrbefaehigung :
    darfBestelltWerden .lehrbefaehigungTechnik false musterBeamter = true ∧ darfBestelltWerden .lehrbefaehigungTechnik false { musterBeamter with jahreFahrpruefer := 2 } = false ∧ darfBestelltWerden .lehrbefaehigungTechnik false { musterBeamter with bediensteter := false } = false ∧ darfBestelltWerden .lehrbefaehigungTechnik false { musterBeamter with dienstbehoerdeStimmtZu := false } = false ∧ darfBestelltWerden .lehrbefaehigungTechnik true { musterBeamter with ausbildung := .bachelorOderHtl } = true ∧
    darfBestelltWerden .lehrbefaehigungRecht false { musterBeamter with ausbildung := .recht, klasseC := false } = true ∧ darfBestelltWerden .lehrbefaehigungRecht false { musterBeamter with ausbildung := .recht, bediensteter := false } = false ∧ darfBestelltWerden .lehrbefaehigungRecht false { musterBeamter with ausbildung := .recht, dienstbehoerdeStimmtZu := false } = false ∧
    darfBestelltWerden .lehrbefaehigungRecht true musterBeamter = false ∧ darfBestelltWerden .lehrbefaehigungRecht true { musterBeamter with ausbildung := .bachelorOderHtl } = false ∧ darfBestelltWerden .einzelfahrzeug true { musterBeamter with ausbildung := .recht } = false := by decide

/-- **Fünf Jahre und Enthebung:** Wer nicht mehr geeignet ist oder Weisungen missachtet, muss gehen. Wer ein Gutachten ohne guten Grund ablehnt, kann enthoben werden. -/
theorem sachverstaendige_enthebung :
    bestelltHoechstensBis ⟨2027, 3, 1⟩ = ⟨2032, 3, 1⟩ ∧ [Anlass.eigenerAntrag, .nichtMehrGeeignet, .weisungNichtBefolgt, .zustimmungWiderrufen].all (fun a => enthebung a == .muss) = true ∧
    enthebung (.gutachtenAbgelehnt false) = .kann ∧ enthebung (.gutachtenAbgelehnt true) = .keine := by decide +kernel

/-- **Vergütung:** Aktive Beamte bekommen für Gutachten in der Dienstzeit höchstens 2.725 Euro im Jahr und nichts für versäumte Zeit. In der Pension gilt beides nicht. -/
theorem sachverstaendige_verguetung :
    jahresgrenzeEuro true false true = some 2725 ∧ jahresgrenzeEuro true false false = none ∧ jahresgrenzeEuro true true true = none ∧ jahresgrenzeEuro false false true = none ∧
    zeitversaeumnisBezahlt true false = false ∧ zeitversaeumnisBezahlt true true = true ∧ zeitversaeumnisBezahlt false false = true ∧ ersatzAnDienstgeberCent 10000 = 5000 := by decide

end AustrianLawLean.KFG.Sachverstaendige
