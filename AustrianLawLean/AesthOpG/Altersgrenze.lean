/-!
# Schönheitsoperationen: Alter (§ 7 ÄsthOpG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesgesetz über die Durchführung von ästhetischen Behandlungen und
Operationen (Gesetzesnummer `20007939`): § 7 (`NOR40205124`).

* **§ 7 Abs 1:** „Eine ästhetische Behandlung oder Operation an Personen, die das 16. Lebensjahr noch nicht vollendet haben, ist
  unzulässig.“
* **§ 7 Abs 2:** „Eine ästhetische Behandlung oder Operation darf an Personen, die das 16. Lebensjahr vollendet und das 18. Lebensjahr
  noch nicht vollendet haben, nur durchgeführt werden, wenn 1. die Einwilligung durch die Erziehungsberechtigten nach entsprechender
  umfassender ärztlicher Aufklärung gemäß § 5 nachweislich und schriftlich gemäß § 6 Abs. 2 erteilt wurde“ und wenn (Z 2) auch die
  Patientin oder der Patient selbst eingewilligt hat.
* **§ 7 Abs 5:** vier Wochen Wartezeit nach den Einwilligungen.

## Nicht modelliert

Die Aufklärung und die Abklärung psychischer Störungen (Abs 2), die Wartezeit (Abs 5), Volljährige mit Vertretung (Abs 3).

* @nicht-modelliert 20007939/p7/abs2/s1: Abklärung psychischer Störungen vor einer Operation
* @nicht-modelliert 20007939/p7/abs3: Volljährige mit eingeschränkter Entscheidungsfähigkeit
* @nicht-modelliert 20007939/p7/abs4: Widerruf und Form der Einwilligung in diesen Fällen (nur zitiert)
* @nicht-modelliert 20007939/p7/abs5: Wartezeit nach den Einwilligungen (keine Altersgrenze)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 ÄsthOpG, Alter bei Schönheitsoperationen | `unter16_nie`, `ab18_ohne_eltern`

namespace AustrianLawLean.AesthOpG.Altersgrenze

/-- § 7 Abs 1 und 2: Ist der Eingriff dem Alter und den Einwilligungen nach zulässig? Unter 16 nie, von 16 bis 17 nur mit den Einwilligungen
der Erziehungsberechtigten und der Person selbst; ab 18 genügt die eigene. Die übrigen Voraussetzungen sind nicht geprüft.
@key 20007939/p7/abs1, 20007939/p7/abs2 -/
def alterUndEinwilligungGenuegen (alter : Nat) (eltern selbst : Bool) : Bool :=
  if alter < 16 then false
  else if alter < 18 then eltern && selbst
  else selbst

theorem unter16_nie (n : Nat) (h : n < 16) (e s : Bool) : alterUndEinwilligungGenuegen n e s = false := by
  simp [alterUndEinwilligungGenuegen, h]

theorem ab18_ohne_eltern (n : Nat) (h : 18 ≤ n) : alterUndEinwilligungGenuegen n false true = true := by
  have h16 : ¬ n < 16 := by omega
  have h18 : ¬ n < 18 := by omega
  simp [alterUndEinwilligungGenuegen, h16, h18]

/-- Zwischen 16 und 18 genügt die eigene Einwilligung nicht. -/
theorem sechzehn_bis_achtzehn :
    alterUndEinwilligungGenuegen 16 false true = false ∧ alterUndEinwilligungGenuegen 17 true true = true := by decide

end AustrianLawLean.AesthOpG.Altersgrenze
