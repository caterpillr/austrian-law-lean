/-!
# Piercen, Tätowieren und Solarium: Alter (GewO-Verordnungen)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Ausübungsregeln für das Piercen und Tätowieren (BGBl. II Nr. 141/2003
idF BGBl. II Nr. 261/2008, Gesetzesnummer `20002568`): § 2 (`NOR40100339`). Verordnung über Maßnahmen bei der Verwendung von Solarien
(BGBl. II Nr. 106/2010, Gesetzesnummer `20006731`): § 1 (`NOR40116925`). Beide gelten für Gewerbetreibende.

* **Piercen/Tätowieren § 2 Abs 1:** „Das Piercen und Tätowieren bedürfen der rechtswirksamen schriftlichen Einwilligung der zu piercenden
  oder der zu tätowierenden Person. Das Piercen von Minderjährigen bedarf zusätzlich der rechtswirksamen schriftlichen Einwilligung der
  mit der Pflege und Erziehung des Minderjährigen betrauten Person. Handelt es sich bei der zu piercenden Person um einen mündigen
  Minderjährigen, entfällt die Einwilligungspflicht, wenn zu erwarten ist, dass die gepiercte Stelle innerhalb von 24 Tagen heilt. Das
  Tätowieren von minderjährigen Personen, die das sechzehnte Lebensjahr vollendet haben, bedarf der rechtswirksamen schriftlichen
  Einwilligung der mit der Pflege und Erziehung des Minderjährigen betrauten Person. Das Tätowieren von minderjährigen Personen vor
  Vollendung des sechzehnten Lebensjahres sowie das Piercen von unmündigen minderjährigen Personen ist verboten.“
* **Solarien § 1:** Gewerbetreibende haben sicherzustellen, „dass Personen vor Vollendung des achtzehnten Lebensjahres diese Solarien
  nicht benützen“.

## Nicht modelliert

Aufklärung und Dokumentation (§§ 2 bis 4 der Piercingverordnung), die Frage, ob eine Einwilligung rechtswirksam ist (ABGB § 173), Piercen
und Tätowieren außerhalb eines Gewerbes.

* @nicht-modelliert 20002568/p2/abs2: Aufklärung vor der Einwilligung und Rat bei Komplikationen
* @nicht-modelliert 20002568/p2/abs3: Inhalt der Aufklärung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Piercen, Tätowieren, Solarium: Alter | `taetowieren_unter16_nie`, `piercen_unter14_nie`

namespace AustrianLawLean.GewO.Koerper

/-- § 2 Abs 1 Satz 5 und 4: Tätowieren. Unter 16 verboten; von 16 bis 17 mit Einwilligung der Eltern und der Person, ab 18 mit der eigenen.
@key 20002568/p2/abs1 -/
def taetowierenZulaessig (alter : Nat) (eltern selbst : Bool) : Bool :=
  if alter < 16 then false
  else if alter < 18 then eltern && selbst
  else selbst

/-- § 2 Abs 1 Satz 2, 3 und 5: Piercen. Unter 14 verboten; von 14 bis 17 die eigene Einwilligung und die der Eltern, außer die Stelle
heilt voraussichtlich in 24 Tagen (`rascheHeilung`); ab 18 die eigene.
@key 20002568/p2/abs1 -/
def piercenZulaessig (alter : Nat) (eltern selbst rascheHeilung : Bool) : Bool :=
  if alter < 14 then false
  else if alter < 18 then selbst && (eltern || rascheHeilung)
  else selbst

/-- § 1 Solarienverordnung 2010: Benützung eines Solariums im Gewerbebetrieb erst ab 18.
@key 20006731/p1 -/
def solariumErlaubt (alter : Nat) : Bool := decide (18 ≤ alter)

theorem taetowieren_unter16_nie (n : Nat) (h : n < 16) (e s : Bool) : taetowierenZulaessig n e s = false := by
  simp [taetowierenZulaessig, h]

theorem piercen_unter14_nie (n : Nat) (h : n < 14) (e s r : Bool) : piercenZulaessig n e s r = false := by
  simp [piercenZulaessig, h]

/-- Die Stufen: Tattoo mit 16 nur mit Eltern, mit 18 ohne; Piercing mit 14 bei rascher Heilung ohne Eltern. -/
theorem stufen :
    taetowierenZulaessig 16 false true = false ∧ taetowierenZulaessig 16 true true = true ∧
    taetowierenZulaessig 18 false true = true ∧ piercenZulaessig 14 false true true = true ∧
    piercenZulaessig 14 false true false = false ∧ piercenZulaessig 14 true true false = true := by decide

theorem solariumErlaubt_gdw (n : Nat) : solariumErlaubt n = true ↔ 18 ≤ n := by simp [solariumErlaubt]

end AustrianLawLean.GewO.Koerper
