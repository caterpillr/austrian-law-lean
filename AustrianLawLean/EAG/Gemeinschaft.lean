import AustrianLawLean.ElWG.Eigenerzeugung

/-!
# Erneuerbare-Energie-Gemeinschaft: Gründung und Förderung (§§ 79, 80 EAG)

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, Gesetzesnummer 20011619): § 79 (`NOR40242346`), § 80 (`NOR40236734`,
bis 31. Dezember 2026; ab 1. Jänner 2027 `NOR40283138`: Abs 1 nennt dann auch § 56b; Abs 2 gleich).

Zitate:
* **§ 79 Abs 1 EAG:** „Eine Erneuerbare-Energie-Gemeinschaft darf Energie aus erneuerbaren Quellen erzeugen, die eigenerzeugte Energie
  verbrauchen, speichern oder verkaufen. Weiters darf sie im Bereich der Aggregierung tätig sein und andere Energiedienstleistungen
  erbringen. Die für die jeweilige Tätigkeit geltenden Bestimmungen sind zu beachten. Die Rechte und Pflichten der teilnehmenden
  Netzbenutzer, insbesondere die freie Lieferantenwahl, bleiben dadurch unberührt.“
* **§ 79 Abs 2 EAG:** „Mitglieder oder Gesellschafter einer Erneuerbare-Energie-Gemeinschaft dürfen natürliche Personen, Gemeinden,
  Rechtsträger von Behörden in Bezug auf lokale Dienststellen und sonstige juristische Personen des öffentlichen Rechts oder kleine und
  mittlere Unternehmen sein. Eine Erneuerbare-Energie-Gemeinschaft hat aus zwei oder mehreren Mitgliedern oder Gesellschaftern zu bestehen
  und ist als Verein, Genossenschaft, Personen- oder Kapitalgesellschaft oder ähnliche Vereinigung mit Rechtspersönlichkeit zu
  organisieren. Ihr Hauptzweck darf nicht im finanziellen Gewinn liegen; dies ist, soweit es sich nicht schon aus der Gesellschaftsform
  ergibt, in der Satzung festzuhalten. Die Erneuerbare-Energie-Gemeinschaft hat ihren Mitgliedern oder den Gebieten, in denen sie tätig
  ist, vorrangig ökologische, wirtschaftliche oder sozialgemeinschaftliche Vorteile zu bringen. Die Teilnahme an einer
  Erneuerbare-Energie-Gemeinschaft ist freiwillig und offen, im Fall von Privatunternehmen darf die Teilnahme nicht deren gewerbliche oder
  berufliche Haupttätigkeit sein.“
* **§ 79 Abs 4 EAG:** „Die Bestimmungen der Gewerbeordnung 1994, BGBl. Nr. 194, sind auf Erneuerbare-Energie-Gemeinschaften nicht
  anzuwenden.“
* **§ 80 Abs 1 EAG:** „Anlagen von Erneuerbare-Energie-Gemeinschaften können unter Beachtung der geltenden Voraussetzungen nach den
  Bestimmungen des 2. Hauptstücks des 2. Teils und dem 3. Teil gefördert werden. Die Erneuerbare-Energie-Gemeinschaft hat für jede von
  ihr betriebene Anlage, gegebenenfalls samt Stromspeicher, jeweils einen Antrag gemäß § 55 in Verbindung mit § 56, § 56a, § 57 oder §
  57a bzw. gemäß § 59 in Verbindung mit § 60, § 61 oder § 62 einzubringen.“
* **§ 80 Abs 2 EAG:** „Innerhalb einer Erneuerbare-Energie-Gemeinschaft erzeugte, jedoch nicht verbrauchte Strommengen können unter
  Beachtung der geltenden Voraussetzungen nach den Bestimmungen des 1. Hauptstücks des 2. Teils bis zu einem Ausmaß von maximal 50% der
  innerhalb einer Erneuerbare-Energie-Gemeinschaft insgesamt erzeugten Strommenge durch Marktprämie gefördert werden. Die Berechnung der
  Marktprämie erfolgt auf Basis der von einer Erneuerbare-Energie-Gemeinschaft vermarkteten und in das öffentliche Elektrizitätsnetz
  eingespeisten Strommenge. Für die von den Mitgliedern oder Gesellschaftern verbrauchten oder diesen zugeordneten Erzeugungsmengen
  gebührt keine Marktprämie.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §79"` und `"EAG §11"` (Justiz, Verwaltungsgerichtshof, Verfassungsgerichtshof, Bundesverwaltungsgericht):
kein Treffer. Keine Rechtsprechung zu den Energiegemeinschaften im EAG; die Aussagen folgen dem Wortlaut.

## Befunde

* **Wer nicht Mitglied sein darf (`pruefe_zulaessig_iff`, `grossunternehmen_nie_zulaessig`):** Die Gemeinschaft ist nur zulässig, wenn
  sie mindestens zwei Mitglieder hat, alle Mitglieder zur Gruppe des § 79 Abs 2 Satz 1 gehören (kleine und mittlere Unternehmen nur,
  wenn die Teilnahme nicht ihre Haupttätigkeit ist), die Rechtsform Rechtspersönlichkeit hat und der Hauptzweck nicht im finanziellen
  Gewinn liegt. Ein großes Unternehmen macht die Gemeinschaft nie zulässig.
* **Verbindung zum ElWG (`pruefe_zulaessig_istEEG`):** Eine nach `pruefe` zulässige Gemeinschaft erfüllt auch die einfachere Prüfung
  `ElWG.Eigenerzeugung.istEEG` des Moduls `ElWG.Eigenerzeugung` (zwei Mitglieder, alle zulässig, Rechtspersönlichkeit, kein
  Gewinnzweck); `pruefe` ist die feinere Prüfung mit einem Grund für jede Verneinung.
* **Die Hälfte der Gemeinschaftserzeugung ist die Obergrenze der Marktprämienmenge (`foerdermenge_hoechstens_haelfte`):** Von der
  innerhalb der Gemeinschaft erzeugten Strommenge kann höchstens die Hälfte durch Marktprämie gefördert werden, und zwar nur von der
  vermarkteten und eingespeisten und nicht verbrauchten Menge (`foerdermenge_hoechstens_eingespeist`, `foerdermenge_hoechstens_unverbraucht`).
* **Ein Beispiel (`beispiel_foerdermenge`):** Erzeugt die Gemeinschaft 10 000 kWh, verbrauchen die Mitglieder 7 000 kWh und werden 3 000 kWh
  vermarktet und eingespeist, sind 3 000 kWh förderfähig; wären es 6 000 kWh vermarktet und eingespeist, bleibt es bei 3 000 kWh, weil
  nur 3 000 kWh unverbraucht sind.

**Annahmen:** (1) Der Satz „Ihr Hauptzweck darf nicht im finanziellen Gewinn liegen; dies ist, soweit es sich nicht schon aus der
Gesellschaftsform ergibt, in der Satzung festzuhalten“ wird so gelesen: Liegt der Hauptzweck im Gewinn, ist die Gemeinschaft nicht
zulässig; liegt er nicht im Gewinn, folgt er aber nicht schon aus der Rechtsform, muss die Satzung ihn festhalten. Welche Rechtsform
den Gewinnzweck ausschließt (etwa der Verein nach dem Vereinsgesetz), sagt das Gesetz nicht; das ist ein Parameter (`formSchliesstGewinnAus`).
(2) Die 50 Prozent in Abs 2 sind eine Obergrenze der förderfähigen Menge; ganze Kilowattstunden; die größte ganze Zahl, die diese Grenze
einhält, ist `erzeugt / 2`. (3) „Erzeugte, jedoch nicht verbrauchte Strommengen“ sind die erzeugte Menge minus der von den
Mitgliedern oder Gesellschaftern verbrauchten oder ihnen zugeordneten Menge (Abs 2 Satz 3).

## Nicht modelliert

* Die Beschränkungen des § 79 Abs 1 (zulässige Tätigkeiten) und Abs 3 (Kosten-Nutzen-Analyse der Regulierungsbehörde) und Abs 4
  (keine Gewerbeordnung): Text ohne Rechenregel.
* Die Voraussetzungen der Marktprämie im Einzelnen (siehe `Marktpraemie`) und der Investitionszuschüsse (siehe
  `Investitionszuschuss`) sowie das Verfahren nach § 55 EAG (nicht gelesen).
* Ob die Teilnahme „freiwillig und offen“ ist und ob die Gemeinschaft „vorrangig“ Vorteile bringt (unbestimmte Rechtsbegriffe; kein
  Parameter, weil sie nicht an Zahlen hängen).
* Der Nahebereich und die Netzebene der Anlagen (§ 66 Abs 1 ElWG, siehe `ElWG.Eigenerzeugung.eegAnlagenOk`) sowie die Befreiung von
  Netzentgelten und Abgaben für Energiegemeinschaften (ElWG, Elektrizitätsabgabegesetz): nicht gelesen.
* Die Bürgerenergiegemeinschaft (§ 67 ElWG): hier nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 80 EAG (Erneuerbare-Energie-Gemeinschaft: Mitglieder, Rechtsform, Gewinnzweck; förderfähige Menge) | `pruefe_zulaessig_iff`, `grossunternehmen_nie_zulaessig`, `pruefe_zulaessig_istEEG`, `foerdermenge_hoechstens_haelfte`, `beispiel_foerdermenge`

namespace AustrianLawLean.EAG.Gemeinschaft

open AustrianLawLean.ElWG.Eigenerzeugung

/-! ## Gründung (§ 79 Abs 2) -/

/-- Die Rechtsform einer Gemeinschaft (§ 79 Abs 2 Satz 2): Verein, Genossenschaft, Personen- oder Kapitalgesellschaft oder ähnliche
    Vereinigung, jeweils mit Rechtspersönlichkeit. -/
inductive Rechtsform where
  /-- Verein. -/
  | verein
  /-- Genossenschaft. -/
  | genossenschaft
  /-- Personengesellschaft mit Rechtspersönlichkeit. -/
  | personengesellschaft
  /-- Kapitalgesellschaft. -/
  | kapitalgesellschaft
  /-- Ähnliche Vereinigung mit Rechtspersönlichkeit. -/
  | aehnlicheVereinigung
  /-- Gesellschaft ohne Rechtspersönlichkeit (etwa eine Gesellschaft bürgerlichen Rechts ohne eigene Rechtspersönlichkeit). -/
  | ohneRechtspersoenlichkeit
  deriving DecidableEq, Repr

/-- Hat die Rechtsform Rechtspersönlichkeit (§ 79 Abs 2 Satz 2)? -/
def Rechtsform.mitRechtspersoenlichkeit : Rechtsform → Bool
  | .ohneRechtspersoenlichkeit => false
  | _ => true

/-- Der Sachverhalt einer Gemeinschaft für § 79 Abs 2. -/
structure Gemeinschaft where
  /-- Mitglieder oder Gesellschafter (§ 79 Abs 2 Satz 1). -/
  mitglieder : List Mitglied
  /-- Rechtsform (Satz 2). -/
  form : Rechtsform
  /-- Liegt der Hauptzweck im finanziellen Gewinn (Satz 3)? -/
  hauptzweckGewinn : Bool
  /-- Schließt die Gesellschaftsform den Gewinnzweck schon aus (Satz 3: „soweit es sich nicht schon aus der Gesellschaftsform
      ergibt“)? -/
  formSchliesstGewinnAus : Bool
  /-- Hält die Satzung fest, dass der Hauptzweck nicht im finanziellen Gewinn liegt? -/
  satzungHaeltFest : Bool
  deriving DecidableEq, Repr

/-- Der Befund der Prüfung nach § 79 Abs 2 (der erste Mangel in der Reihenfolge des Gesetzestexts). -/
inductive Befund where
  /-- Die geprüften Merkmale sind erfüllt. -/
  | zulaessig
  /-- Weniger als zwei Mitglieder oder Gesellschafter (Satz 2). -/
  | zuWenigeMitglieder
  /-- Ein Mitglied gehört nicht zur Gruppe des Satzes 1 oder ist ein Unternehmen, für das die Teilnahme die Haupttätigkeit ist
      (Satz 1 und Satz 5). -/
  | unzulaessigesMitglied
  /-- Keine Rechtspersönlichkeit (Satz 2). -/
  | keineRechtspersoenlichkeit
  /-- Der Hauptzweck liegt im finanziellen Gewinn (Satz 3). -/
  | gewinnHauptzweck
  /-- Der Ausschluss des Gewinnzwecks folgt nicht aus der Gesellschaftsform und steht nicht in der Satzung (Satz 3). -/
  | satzungOhneFestlegung
  deriving DecidableEq, Repr

/-- Prüfung des § 79 Abs 2 Satz 1 bis 3 und 5 (soweit modelliert): mindestens zwei Mitglieder, alle zulässig
    (`ElWG.Eigenerzeugung.zulaessigAlsMitglied`), Rechtspersönlichkeit, Hauptzweck nicht im Gewinn und, wenn die Rechtsform das nicht
    schon sicherstellt, Satzungsfestlegung. -/
def pruefe (g : Gemeinschaft) : Befund :=
  if g.mitglieder.length < 2 then .zuWenigeMitglieder
  else if !(g.mitglieder.all zulaessigAlsMitglied) then .unzulaessigesMitglied
  else if !g.form.mitRechtspersoenlichkeit then .keineRechtspersoenlichkeit
  else if g.hauptzweckGewinn then .gewinnHauptzweck
  else if !g.formSchliesstGewinnAus && !g.satzungHaeltFest then .satzungOhneFestlegung
  else .zulaessig

/-- Die Prüfung ist genau dann `zulaessig`, wenn alle Merkmale erfüllt sind (ausgewiesen: entfaltet die Definition). -/
theorem pruefe_zulaessig_iff (g : Gemeinschaft) :
    pruefe g = .zulaessig ↔
      (2 ≤ g.mitglieder.length ∧ g.mitglieder.all zulaessigAlsMitglied = true ∧
        g.form.mitRechtspersoenlichkeit = true ∧ g.hauptzweckGewinn = false ∧
        (g.formSchliesstGewinnAus = true ∨ g.satzungHaeltFest = true)) := by
  unfold pruefe
  cases h1 : g.mitglieder.all zulaessigAlsMitglied <;> cases h2 : g.form.mitRechtspersoenlichkeit <;>
    cases h3 : g.hauptzweckGewinn <;> cases h4 : g.formSchliesstGewinnAus <;> cases h5 : g.satzungHaeltFest <;>
    by_cases hl : g.mitglieder.length < 2 <;> simp [hl] <;> omega

/-- Ein großes Unternehmen unter den Mitgliedern macht die Gemeinschaft nie zulässig (§ 79 Abs 2 Satz 1: nicht in der Aufzählung). -/
theorem grossunternehmen_nie_zulaessig (g : Gemeinschaft) (h : Mitglied.grossunternehmen ∈ g.mitglieder) :
    pruefe g ≠ .zulaessig := by
  intro hz
  have h1 := ((pruefe_zulaessig_iff g).mp hz).2.1
  have := List.all_eq_true.mp h1 _ h
  simp [zulaessigAlsMitglied] at this

/-- Eine zulässige Gemeinschaft besteht auch die einfachere Prüfung `ElWG.Eigenerzeugung.istEEG`. -/
theorem pruefe_zulaessig_istEEG (g : Gemeinschaft) (h : pruefe g = .zulaessig) :
    istEEG g.mitglieder g.form.mitRechtspersoenlichkeit g.hauptzweckGewinn = true := by
  obtain ⟨h1, h2, h3, h4, _⟩ := (pruefe_zulaessig_iff g).mp h
  simp [istEEG, h1, h2, h3, h4]

/-! ## Förderung der überschüssigen Strommenge (§ 80 Abs 2) -/

/-- Die durch Marktprämie förderfähige Strommenge in kWh (§ 80 Abs 2): höchstens die Hälfte der insgesamt erzeugten Menge, nur
    unverbrauchte (erzeugt minus von den Mitgliedern verbraucht oder zugeordnet) und nur von der vermarkteten und eingespeisten
    Menge. -/
def foerdermenge (erzeugt verbrauchtOderZugeordnet vermarktetEingespeist : Nat) : Nat :=
  min vermarktetEingespeist (min (erzeugt - verbrauchtOderZugeordnet) (erzeugt / 2))

/-- Höchstens die Hälfte der erzeugten Menge ist förderfähig (§ 80 Abs 2 Satz 1: maximal 50 %). -/
theorem foerdermenge_hoechstens_haelfte (e v m : Nat) : 2 * foerdermenge e v m ≤ e := by
  unfold foerdermenge
  omega

/-- Nie mehr als die vermarktete und eingespeiste Menge (Satz 2). -/
theorem foerdermenge_hoechstens_eingespeist (e v m : Nat) : foerdermenge e v m ≤ m := by
  unfold foerdermenge
  omega

/-- Nie mehr als die unverbrauchte Menge (Satz 1 und 3). -/
theorem foerdermenge_hoechstens_unverbraucht (e v m : Nat) : foerdermenge e v m ≤ e - v := by
  unfold foerdermenge
  omega

/-- Mehr Verbrauch durch die Mitglieder macht die förderfähige Menge nie größer. -/
theorem foerdermenge_mono_verbrauch (e v w m : Nat) (h : v ≤ w) : foerdermenge e w m ≤ foerdermenge e v m := by
  unfold foerdermenge
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Zulässige Gemeinschaft: Familie, Gemeinde und Bäckerei (KMU, Teilnahme nicht Haupttätigkeit) als Verein ohne Gewinnzweck. -/
def beispielVerein : Gemeinschaft :=
  { mitglieder := [.natuerlichePerson, .gemeinde, .kmu false], form := .verein, hauptzweckGewinn := false,
    formSchliesstGewinnAus := true, satzungHaeltFest := false }

/-- Jeder Ausgang der Prüfung wird erreicht. -/
example : pruefe beispielVerein = .zulaessig ∧
    pruefe { beispielVerein with mitglieder := [.natuerlichePerson] } = .zuWenigeMitglieder ∧
    pruefe { beispielVerein with mitglieder := [.natuerlichePerson, .grossunternehmen] } = .unzulaessigesMitglied ∧
    pruefe { beispielVerein with mitglieder := [.natuerlichePerson, .kmu true] } = .unzulaessigesMitglied ∧
    pruefe { beispielVerein with form := .ohneRechtspersoenlichkeit } = .keineRechtspersoenlichkeit ∧
    pruefe { beispielVerein with hauptzweckGewinn := true } = .gewinnHauptzweck ∧
    pruefe { beispielVerein with formSchliesstGewinnAus := false } = .satzungOhneFestlegung ∧
    pruefe { beispielVerein with formSchliesstGewinnAus := false, satzungHaeltFest := true } = .zulaessig := by
  decide

/-- Ein Beispiel, das die Annahmen von `pruefe_zulaessig_istEEG` erfüllt. -/
example : pruefe beispielVerein = .zulaessig ∧
    istEEG beispielVerein.mitglieder true false = true := by
  decide

/-- Die Förderung: 10 000 kWh erzeugt, 7 000 kWh verbraucht, 3 000 kWh vermarktet und eingespeist: 3 000 kWh. Bei 6 000 kWh
    vermarktet bleibt es bei 3 000 kWh (unverbrauchter Rest und Hälfte der Erzeugung). Verbrauchen die Mitglieder nur 2 000 kWh,
    begrenzt die Hälfte (5 000 kWh) die Menge bei 8 000 kWh vermarkteter. -/
theorem beispiel_foerdermenge :
    foerdermenge 10000 7000 3000 = 3000 ∧ foerdermenge 10000 7000 6000 = 3000 ∧
    foerdermenge 10000 2000 8000 = 5000 ∧ foerdermenge 10000 10000 3000 = 0 := by
  decide

end AustrianLawLean.EAG.Gemeinschaft
