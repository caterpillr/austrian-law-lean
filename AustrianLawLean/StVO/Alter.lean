import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Ab wann allein Rad, Roller und Rollschuh fahren; Helm und Mitführen (§§ 65, 68, 68a, 88a StVO 1960)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. StVO 1960 (Gesetzesnummer `10011336`): § 65 (`NOR40276988`),
§ 68 (`NOR40276989`), § 68a (`NOR40276991`), § 88a (`NOR40147690`).

* **§ 65 Abs 1:** „Der Lenker eines Fahrrades (Radfahrer) muß mindestens zwölf Jahre alt sein; wer ein Fahrrad schiebt, gilt nicht als
  Radfahrer. Kinder unter zwölf Jahren dürfen ein Fahrrad nur unter Aufsicht einer Person, die das 16. Lebensjahr vollendet hat, oder
  mit behördlicher Bewilligung lenken.“
* **§ 65 Abs 2:** „Die Behörde hat auf Antrag des gesetzlichen Vertreters des Kindes die Bewilligung nach Abs. 1 zu erteilen, wenn das
  Kind 1. das 9. Lebensjahr vollendet hat und die 4. Schulstufe besucht oder 2. das 10. Lebensjahr vollendet hat“
* **§ 65 Abs 2, Schlussteil nach beiden Ziffern:** „und anzunehmen ist, dass es die erforderliche körperliche und geistige Eignung sowie
  Kenntnisse der straßenpolizeilichen Vorschriften besitzt.“ Der Schlussteil gilt für beide Ziffern, also auch mit 9.
* **§ 65 Abs 3:** „Radfahrer, die auf dem Fahrrad Personen mitführen, müssen das 16. Lebensjahr vollendet haben.“
* **§ 68 Abs 6:** „Bei der Benutzung von Fahrrädern gemäß § 2 Abs. 1 Z 22 lit. b sind Personen unter 14 Jahren zum
  bestimmungsgemäßen Gebrauch eines Sturzhelms verpflichtet. Kinder unter 12 Jahren müssen bei der Benutzung von jedem Fahrrad, beim
  Transport in einem Fahrradanhänger und, wenn sie auf einem Fahrrad mitgeführt werden, einen Sturzhelm in bestimmungsgemäßer Weise
  gebrauchen. Dies gilt nicht, wenn der Gebrauch des Helms wegen der körperlichen Beschaffenheit des Radfahrers oder des Kindes nicht
  möglich ist.“ (§ 2 Abs 1 Z 22 lit b ist das Elektrofahrrad.)
* **§ 68a Abs 7:** „Personen unter 16 Jahren sind bei der Benutzung eines elektrisch betriebenen Klein- und Minirollers zum
  bestimmungsgemäßen Gebrauch eines Sturzhelms verpflichtet. Dies gilt nicht, wenn der Gebrauch des Helms wegen der körperlichen
  Beschaffenheit des Rollerfahrers nicht möglich ist.“
* **§ 68a Abs 4:** „Kinder unter 12 Jahren dürfen auf Straßen mit öffentlichem Verkehr nur unter Aufsicht einer Person, die das
  16. Lebensjahr vollendet hat, mit elektrisch betriebenen Klein- und Minirollern fahren, wenn sie nicht Inhaber eines
  Radfahrausweises gemäß § 65 sind.“
* **§ 88a Abs 4:** „Kinder unter zwölf Jahren dürfen auf Straßen mit öffentlichem Verkehr, außer in Wohnstraßen, nur unter Aufsicht
  einer Person, die das 16. Lebensjahr vollendet hat, rollschuhfahren, wenn sie nicht Inhaber eines Radfahrausweises gemäß § 65 sind.“

## Befunde

* **Radfahrausweis mit 9 verlangt auch die Eignung (`ausweis_grenzen`):** Die vierte Schulstufe allein genügt nicht, weil der
  Schlussteil des § 65 Abs 2 für beide Ziffern gilt.
* **Helm je nach Fahrzeug (`helm_grenzen`):** Am Rad bis 12, am E-Bike bis 14, am E-Scooter bis 16.

## Nicht modelliert

Wohnstraßen beim Rollschuhfahren, Inhalt und Widerruf der Bewilligung. Das Verhalten beim Radfahren und am E-Scooter, der Kindersitz und die Pflichten der Aufsichtsperson beim Helm stehen in `StVO.Radverkehr`.

* @nicht-modelliert 10011336/p65/abs3/satz2-3: siehe `StVO.Radverkehr`; Kindersitz und Rad für mehrere Personen
* @nicht-modelliert 10011336/p68/abs1: siehe `StVO.Radverkehr`; Radfahranlage und Gehsteig
* @nicht-modelliert 10011336/p68/abs1a: siehe `StVO.Radverkehr`; freigestellte Radfahranlagen
* @nicht-modelliert 10011336/p68/abs2: siehe `StVO.Radverkehr`; Nebeneinanderfahren
* @nicht-modelliert 10011336/p68/abs3: siehe `StVO.Radverkehr`; verbotenes Verhalten
* @nicht-modelliert 10011336/p68/abs3a: siehe `StVO.Radverkehr`; Annäherung an die Radfahrerüberfahrt
* @nicht-modelliert 10011336/p68/abs4: siehe `StVO.Radverkehr`; Abstellen
* @nicht-modelliert 10011336/p68/abs5: siehe `StVO.Radverkehr`; Gegenstände am Rad
* @nicht-modelliert 10011336/p68/abs6/satz4: siehe `StVO.Radverkehr`; Pflicht der Aufsichtsperson beim Helm
* @nicht-modelliert 10011336/p68a/abs7/satz3: siehe `StVO.Radverkehr`; Pflicht der Aufsichtsperson beim Helm
* @nicht-modelliert 10011336/p68a/abs1: siehe `StVO.Radverkehr`; Verhaltensregeln
* @nicht-modelliert 10011336/p68a/abs2: siehe `StVO.Radverkehr`; Mitnahme und Güterbeförderung
* @nicht-modelliert 10011336/p68a/abs3: siehe `StVO.Radverkehr`; Alkoholgrenze
* @nicht-modelliert 10011336/p68a/abs5: siehe `StVO.Radverkehr`; Ausrüstung
* @nicht-modelliert 10011336/p68a/abs6: Verordnungsermächtigung
* @nicht-modelliert 10011336/p88a/abs1: wo Rollschuhfahren erlaubt ist
* @nicht-modelliert 10011336/p88a/abs2: Radfahranlagen
* @nicht-modelliert 10011336/p88a/abs3: Verhalten beim Rollschuhfahren

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65, 68, 68a, 88a StVO, Alter beim Radfahren | `alleinErlaubt_gdw`, `ausweis_grenzen`, `helm_grenzen`

namespace AustrianLawLean.StVO.Alter

/-- § 65 Abs 2: Voraussetzungen der Bewilligung (Radfahrausweis) nach Alter und Schulstufe; `eignung` ist die Annahme nach Z 2
(Eignung und Kenntnisse, Schlussteil). Die Eignung braucht es in beiden Fällen; ab 9 nur in der 4. Schulstufe, ab 10 ohne sie.
@key 10011336/p65/abs2 -/
def ausweisMoeglich (alter : Nat) (vierteSchulstufe eignung : Bool) : Bool :=
  ((decide (9 ≤ alter) && vierteSchulstufe) || decide (10 ≤ alter)) && eignung

/-- § 65 Abs 1, § 68a Abs 4, § 88a Abs 4 (außerhalb von Wohnstraßen): Darf ein Kind ohne Aufsicht auf der Straße fahren? Ab 12 ja, darunter nur mit Radfahrausweis.
@key 10011336/p65/abs1, 10011336/p68a/abs4, 10011336/p88a/abs4 -/
def alleinErlaubt (alter : Nat) (radfahrausweis : Bool) : Bool :=
  decide (12 ≤ alter) || radfahrausweis

/-- Ohne Ausweis genau ab 12, mit Ausweis immer. -/
theorem alleinErlaubt_gdw (n : Nat) (a : Bool) : alleinErlaubt n a = true ↔ 12 ≤ n ∨ a = true := by
  simp [alleinErlaubt]

/-- Ein Ausweis kommt frühestens mit 9 in Betracht. -/
theorem ausweis_ab (n : Nat) (v e : Bool) (h : ausweisMoeglich n v e = true) : 9 ≤ n := by
  simp [ausweisMoeglich] at h
  omega

/-- Die Bewilligung genau: Eignung, und entweder 10 Jahre oder 9 Jahre in der 4. Schulstufe. -/
theorem ausweis_grenzen (n : Nat) (v e : Bool) :
    ausweisMoeglich n v e = true ↔ (10 ≤ n ∨ (9 ≤ n ∧ v = true)) ∧ e = true := by
  cases v <;> cases e <;> simp [ausweisMoeglich] <;> omega

/-- § 65 Abs 1, § 68a Abs 4: Wer ein Kind unter 12 beaufsichtigt, muss das 16. Lebensjahr vollendet haben. -/
def aufsichtGenuegt (aufsichtAlter : Nat) : Bool := decide (16 ≤ aufsichtAlter)

/-- § 65 Abs 3 Satz 1: Personen am Fahrrad mitführen darf, wer 16 ist (Kindersitz und Bauart sind nicht geprüft).
@key 10011336/p65/abs3/satz1 -/
def mitfuehrenErlaubt (lenkerAlter : Nat) : Bool := decide (16 ≤ lenkerAlter)

/-- § 68 Abs 6 Satz 2 und 3: Helmpflicht eines Kindes beim Radfahren, im Anhänger und als Mitgeführtes; `koerperlichUnmoeglich`
ist die Ausnahme des Satzes 3.
@key 10011336/p68/abs6/satz2-3 -/
def helmPflichtRad (alter : Nat) (koerperlichUnmoeglich : Bool) : Bool := decide (alter < 12) && !koerperlichUnmoeglich

/-- § 68 Abs 6 Satz 1 und 3: Helmpflicht auf dem Elektrofahrrad.
@key 10011336/p68/abs6/satz1 -/
def helmPflichtEbike (alter : Nat) (koerperlichUnmoeglich : Bool) : Bool := decide (alter < 14) && !koerperlichUnmoeglich

/-- § 68a Abs 7 Satz 1 und 2: Helmpflicht auf dem E-Scooter.
@key 10011336/p68a/abs7/satz1-2 -/
def helmPflichtRoller (alter : Nat) (koerperlichUnmoeglich : Bool) : Bool := decide (alter < 16) && !koerperlichUnmoeglich

/-- Die drei Helmgrenzen, je genau, mit der Ausnahme aus körperlichen Gründen. -/
theorem helm_grenzen (n : Nat) (u : Bool) :
    (helmPflichtRad n u = true ↔ n < 12 ∧ u = false) ∧ (helmPflichtEbike n u = true ↔ n < 14 ∧ u = false) ∧
    (helmPflichtRoller n u = true ↔ n < 16 ∧ u = false) := by
  cases u <;> simp [helmPflichtRad, helmPflichtEbike, helmPflichtRoller]

/-- Aufsicht führen und ein Kind am Rad mitführen darf genau, wer 16 ist. -/
theorem aufsicht_grenzen (n : Nat) :
    (aufsichtGenuegt n = true ↔ 16 ≤ n) ∧ (mitfuehrenErlaubt n = true ↔ 16 ≤ n) := by
  simp [aufsichtGenuegt, mitfuehrenErlaubt]

end AustrianLawLean.StVO.Alter
