import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Kinder- und Jugendhilfegesetz (K-KJHG): Strafbestimmungen (§ 66)

Fassung: RIS, abgerufen am 28. Dezember 2026. § 66: LKT40020413 (ab 1. 9. 2025). Frühere Fassungen: LKT40011307 (ab
4. 2. 2017 bis 31. 8. 2025, abgerufen zum 31. 8. 2025) und LKT40008952 (davor, abgerufen zum 3. 2. 2017). Gesetzesnummer
20000255. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 66 (Wortlaut):
„§ 66 Strafbestimmungen (1) Eine Verwaltungsübertretung begeht, wer 1. die Verpflichtung zur Geheimhaltung gemäß § 8
verletzt; 2. die Eignungsfeststellung (§ 15) oder -beurteilung (§ 26, § 53 Abs. 3) behindert; 3. unbefugt oder gegen
Entgelt Pflegeplätze vermittelt (§ 25); 4. ein Pflegekind unter 14 Jahren ohne die erforderliche Pflegebewilligung
aufnimmt (§§ 27, 30), oder die Pflege und Erziehung trotz Entzug der Bewilligung fortsetzt (§ 27 Abs. 7, § 30 Abs. 6
iVm § 27 Abs. 7); 5. eine sozialpädagogische Einrichtung ohne die erforderliche Bewilligung betreibt (§ 36); 6.
unbefugt oder gegen Entgelt eine Adoption vermittelt (§ 50); 7. ein Jugenderholungsheim oder Ferienlager ohne Anzeige,
abweichend von der Anzeige oder trotz Untersagung betreibt (§ 38 Abs. 3 und 6) oder Mitarbeiter heranzieht, die die
persönlichen Voraussetzungen nach § 38 Abs. 2 nicht erfüllen; 8. Bescheidauflagen (§ 27 Abs. 3; § 30 Abs. 6 iVm § 27
Abs. 3, § 36 Abs. 6) oder eine Anordnung im Rahmen von Mängelbehebungsbescheiden (§ 17 Abs. 1, § 34 Abs. 3, § 36 Abs.
9 iVm § 17 Abs. 1) nicht erfüllt; 9. die Aufsicht verweigert (§ 17, § 34, § 36 Abs. 8 iVm § 17) oder der Pflicht zur
Ermöglichung der Aufsicht nicht nachkommt (§ 20, § 35, § 36 Abs. 9 iVm § 20). (2) Verwaltungsübertretungen sind,
sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, von der
Bezirksverwaltungsbehörde im Falle des Abs. 1 Z 2, 5 und 6 mit einer Geldstrafe bis zu 10.000 Euro oder im Falle des
Abs. 1 Z 1, 3, 4, 7, 8 und 9 mit einer Geldstrafe bis zu 7500 Euro zu bestrafen. (3) Der Versuch ist strafbar. (4)
Ersatzfreiheitsstrafen werden nicht verhängt. (5) Ein Entgelt, das für eine Übertretung gemäß Abs. 1 Z 3 oder 6
empfangen wurde, ist zugunsten des Landes für verfallen zu erklären. Ist eine Verfallenserklärung nicht möglich, so
ist über den Täter eine Verfallensersatzstrafe in der Höhe des empfangenen Entgelts zu verhängen. Stünde die
Verfallensersatzstrafe zur Bedeutung der Tat oder zu dem den Täter treffenden Vorwurf außer Verhältnis, so ist von
ihrer Verhängung ganz oder teilweise abzusehen.“

## Lesarten

* **Höchstbeträge.** Abs 2 nennt nur Höchstbeträge („bis zu“); eine Mindeststrafe ist nicht genannt. Geld in Cent.
* **Vorrang** (Abs 2): Ist die Tat nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht, ist § 66 nicht
  anzuwenden; `strengereStrafe` ist eine Eingabe.
* **Versuch** (Abs 3): Er ist nach dem Wortlaut strafbar, für jede Übertretung des Abs 1.
* **Verfall** (Abs 5): Ein für eine Übertretung nach Z 3 oder 6 empfangenes Entgelt ist für verfallen zu erklären, sonst eine
  Verfallensersatzstrafe in dessen Höhe zu verhängen; von dieser Ersatzstrafe ist bei Unverhältnismäßigkeit ganz oder teilweise
  abzusehen.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `ris.py judikatur "KJHG Krnt" --gericht Lvwg` (4 Treffer, keiner zu § 66) und `--gericht Vwgh`
(0 Treffer). Keine Rechtsprechung zu § 66 im Modell.

## Geltungsbeginn

Modelliert ab 4. 2. 2017; davor geben die Funktionen `none`. Die Fassung ab 4. 2. 2017 unterscheidet sich in Z 7 von der
älteren; die Höchstbeträge und die Zuordnung der Ziffern sind seit 2017 dieselben. Die Änderung zum 1. 9. 2025 betrifft nur
den Wortlaut der Z 1.

## Nicht modelliert

* Ob eine der Handlungen des Abs 1 vorliegt; Strafbarkeits- und Verfolgungsverjährung (§ 31 VStG), Milderung (§§ 20, 45
  VStG).
* Die Ersatzfreiheitsstrafe: Abs 4 schließt sie aus, obwohl § 16 VStG sie sonst vorsieht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 66 K-KJHG | `zehntausend_nur_z_2_5_6`, `kkjhg_strengere_strafe_geht_vor`

namespace AustrianLawLean.KKJHG.Strafen

open AustrianLawLean.Grundlagen

/-- Beginn der modellierten Fassung. -/
def giltAb : Datum := ⟨2017, 2, 4⟩

/-- Die neun Übertretungen des § 66 Abs 1. -/
inductive Uebertretung where
  | geheimhaltung | behinderungEignung | pflegeplatzVermittlung | pflegekindOhneBewilligung | einrichtungOhneBewilligung
  | adoptionsvermittlung | ferienlager | auflagen | aufsichtVerweigert
  deriving DecidableEq, Repr

/-- Die Ziffer des § 66 Abs 1. -/
def ziffer : Uebertretung → Nat
  | .geheimhaltung => 1
  | .behinderungEignung => 2
  | .pflegeplatzVermittlung => 3
  | .pflegekindOhneBewilligung => 4
  | .einrichtungOhneBewilligung => 5
  | .adoptionsvermittlung => 6
  | .ferienlager => 7
  | .auflagen => 8
  | .aufsichtVerweigert => 9

/-- § 66 Abs 2: der Höchstbetrag in Cent; `none` vor dem 4. 2. 2017 oder bei strengerer Strafdrohung anderswo. -/
def hoechststrafe (u : Uebertretung) (strengereStrafe : Bool) (tattag : Datum) : Option Nat :=
  if tattag.lt giltAb || strengereStrafe then none
  else some (match u with
    | .behinderungEignung | .einrichtungOhneBewilligung | .adoptionsvermittlung => 10000 * 100
    | _ => 7500 * 100)

/-- § 66 Abs 5: die Übertretungen, bei denen ein empfangenes Entgelt verfällt. -/
def entgeltVerfaellt : Uebertretung → Bool
  | .pflegeplatzVermittlung | .adoptionsvermittlung => true
  | _ => false

/-- § 66 Abs 2: 10 000 Euro genau für die Ziffern 2, 5 und 6 (die 7500 Euro der übrigen zeigen die Beispiele). -/
theorem zehntausend_nur_z_2_5_6 (u : Uebertretung) (tattag : Datum) (h : tattag.lt giltAb = false) :
    hoechststrafe u false tattag = some (10000 * 100) ↔ ziffer u = 2 ∨ ziffer u = 5 ∨ ziffer u = 6 := by
  cases u <;> simp [hoechststrafe, h, ziffer]

/-- Bei strengerer Strafdrohung anderswo ist § 66 nicht anzuwenden. -/
theorem kkjhg_strengere_strafe_geht_vor (u : Uebertretung) (tattag : Datum) : hoechststrafe u true tattag = none := by
  simp [hoechststrafe]

/-! ## Beispiele -/

example : hoechststrafe .adoptionsvermittlung false ⟨2027, 1, 4⟩ = some 1000000 := by decide
example : hoechststrafe .pflegekindOhneBewilligung false ⟨2027, 1, 4⟩ = some 750000 := by decide
example : hoechststrafe .ferienlager false ⟨2017, 2, 4⟩ = some 750000 := by decide
example : hoechststrafe .ferienlager false ⟨2017, 2, 3⟩ = none := by decide
example : hoechststrafe .geheimhaltung true ⟨2027, 1, 4⟩ = none := kkjhg_strengere_strafe_geht_vor _ _
example : (hoechststrafe .behinderungEignung false ⟨2027, 1, 4⟩ = some (10000 * 100)) :=
  (zehntausend_nur_z_2_5_6 _ _ (by decide)).mpr (Or.inl rfl)
example : entgeltVerfaellt .pflegeplatzVermittlung = true ∧ entgeltVerfaellt .adoptionsvermittlung = true
    ∧ entgeltVerfaellt .ferienlager = false := by decide

end AustrianLawLean.KKJHG.Strafen
