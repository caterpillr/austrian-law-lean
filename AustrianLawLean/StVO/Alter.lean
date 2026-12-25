import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Ab wann allein Rad, Roller und Rollschuh fahren (§§ 65, 68a, 88a StVO 1960)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. StVO 1960 (Gesetzesnummer `10011336`): § 65 (`NOR40276988`),
§ 68a (`NOR40276991`), § 88a (`NOR40147690`).

* **§ 65 Abs 1:** „Der Lenker eines Fahrrades (Radfahrer) muß mindestens zwölf Jahre alt sein; wer ein Fahrrad schiebt, gilt nicht als
  Radfahrer. Kinder unter zwölf Jahren dürfen ein Fahrrad nur unter Aufsicht einer Person, die das 16. Lebensjahr vollendet hat, oder
  mit behördlicher Bewilligung lenken.“
* **§ 65 Abs 2:** „Die Behörde hat auf Antrag des gesetzlichen Vertreters des Kindes die Bewilligung nach Abs. 1 zu erteilen, wenn das
  Kind 1. das 9. Lebensjahr vollendet hat und die 4. Schulstufe besucht oder 2. das 10. Lebensjahr vollendet hat und anzunehmen ist,
  dass es die erforderliche körperliche und geistige Eignung sowie Kenntnisse der straßenpolizeilichen Vorschriften besitzt.“
* **§ 68a Abs 4:** „Kinder unter 12 Jahren dürfen auf Straßen mit öffentlichem Verkehr nur unter Aufsicht einer Person, die das
  16. Lebensjahr vollendet hat, mit elektrisch betriebenen Klein- und Minirollern fahren, wenn sie nicht Inhaber eines
  Radfahrausweises gemäß § 65 sind.“
* **§ 88a Abs 4:** „Kinder unter zwölf Jahren dürfen auf Straßen mit öffentlichem Verkehr, außer in Wohnstraßen, nur unter Aufsicht
  einer Person, die das 16. Lebensjahr vollendet hat, rollschuhfahren, wenn sie nicht Inhaber eines Radfahrausweises gemäß § 65 sind.“

## Nicht modelliert

Die Helmpflicht, die Personenbeförderung (§ 65 Abs 3), Inhalt und Widerruf der Bewilligung, Wohnstraßen beim Rollschuhfahren.

* @nicht-modelliert 10011336/p65/abs3: Personenbeförderung auf dem Fahrrad
* @nicht-modelliert 10011336/p68a/abs1: Verhaltensregeln für Roller
* @nicht-modelliert 10011336/p68a/abs2: Mitnahme und Güterbeförderung
* @nicht-modelliert 10011336/p68a/abs3: Alkoholgrenze
* @nicht-modelliert 10011336/p68a/abs5: Ausrüstung
* @nicht-modelliert 10011336/p68a/abs6: Verordnungsermächtigung
* @nicht-modelliert 10011336/p68a/abs7: Helmpflicht
* @nicht-modelliert 10011336/p88a/abs1: wo Rollschuhfahren erlaubt ist
* @nicht-modelliert 10011336/p88a/abs2: Radfahranlagen
* @nicht-modelliert 10011336/p88a/abs3: Verhalten beim Rollschuhfahren

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65, 68a, 88a StVO, Alter beim Radfahren | `alleinErlaubt_gdw`, `ausweis_ab`

namespace AustrianLawLean.StVO.Alter

/-- § 65 Abs 2: Voraussetzungen der Bewilligung (Radfahrausweis) nach Alter und Schulstufe; `eignung` ist die Annahme nach Z 2
(Eignung und Kenntnisse). Ab 10 genügt Z 2, mit 9 nur die 4. Schulstufe.
@key 10011336/p65/abs2 -/
def ausweisMoeglich (alter : Nat) (vierteSchulstufe eignung : Bool) : Bool :=
  (decide (9 ≤ alter) && vierteSchulstufe) || (decide (10 ≤ alter) && eignung)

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

/-- Grenzen der Bewilligung: mit 9 nur in der 4. Schulstufe, mit 8 nie, mit 10 ohne Schulstufe bei Eignung. -/
theorem ausweis_grenzen :
    ausweisMoeglich 8 true true = false ∧ ausweisMoeglich 9 true false = true ∧ ausweisMoeglich 9 false true = false ∧
    ausweisMoeglich 10 false true = true := by decide

end AustrianLawLean.StVO.Alter
