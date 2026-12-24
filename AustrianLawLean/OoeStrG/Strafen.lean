import AustrianLawLean.Grundlagen.Datum

/-!
# Oberösterreichisches Straßengesetz 1991: Verwaltungsstrafen (§ 39)

Fassung: RIS, Landesrecht Oberösterreich, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000313. Geltendes Dokument: § 39 `LOO40014636`
(gültig ab 1. 1. 2014, LGBl. Nr. 90/2013).
Zitate (RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000313):
* **§ 39 Abs 1:** „Wer 1. eine öffentliche Straße einschließlich ihrer Bestandteile beschädigt, 2. ohne zwingenden Grund eine Straßennamenstafel oder Hausnummerntafel entfernt, beschädigt oder in ihrer Aussage oder in ihrer örtlichen Lage verändert, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde im Fall der Z 1 mit Geldstrafe bis zu 2.200 Euro, im Fall ihrer Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche, im Fall der Z 2 mit Geldstrafe bis zu 360 Euro zu bestrafen.“
* **§ 39 Abs 2:** „Eine Verwaltungsübertretung nach Abs. 1 liegt nicht vor, wenn die Beschädigung fahrlässig erfolgt ist und ohne unnötigen Aufschub der nächsten Polizeidienststelle oder der nächsten Dienststelle der Straßenverwaltung vom Verursacher unter Bekanntgabe seiner Identität gemeldet wurde.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStG OÖ 1991 §39`): 0 Treffer. OGH, VfGH und Entscheidungstexte nicht abgefragt.

## Geltungsbeginn

`rahmen` sagt `none` für eine Tat vor dem 1. 1. 2014: § 39 hatte fünf frühere Fassungen (ab 1. 8. 1991, 24. 7. 1997, 1. 1. 2002, 1. 7. 2005
und 1. 2. 2013); für sie gilt das Modell nicht.

## Befunde

* **Die Tafel kann eine längere Ersatzfreiheitsstrafe nach sich ziehen als der Straßenschaden:** § 39 begrenzt sie nur für Z 1 auf eine Woche; für Z 2 gilt die Grenze von zwei Wochen des § 16 Abs 2 VStG.
* **Selbstanzeige hebt nur die fahrlässige Beschädigung auf (`meldung_hilft_nur_bei_fahrlaessigkeit`):** Bei vorsätzlicher Beschädigung ändert die Meldung nichts.

## Nicht modelliert

* Der Vorrang der Gerichte (§ 22 Abs 1 VStG): Vorausgesetzt ist, dass die Tat keine gerichtlich strafbare Handlung bildet; eine
  vorsätzliche Sachbeschädigung kann nach dem StGB strafbar sein, was die Funktionen nicht prüfen.
* @nicht-modelliert 10000313/p39/abs2/satz2: Vorbehalt des Schadenersatzrechts ohne eigene Rechtsfolge; Schadenersatz wird nicht geprüft
* @nicht-modelliert 10000313/p39/abs2/satz3-4: Novellenvermerk des RIS (‚Anm‘), kein Normtext
* @nicht-modelliert 10000313/p39/abs3: Widmung der Strafgelder ohne Rechtsfolge für den Beschuldigten
* § 39 Abs 3 (Verwendung der Strafgelder); der Verwaltungsstraftatbestand als solcher (Verschulden nach § 5 VStG, Verjährung nach §§ 31 VStG) und der Schadenersatz.
-/

-- Modultabelle: § 39 Oö. Straßengesetz 1991 (Beschädigung der Straße, Straßennamens- und Hausnummerntafeln, Höchststrafen, Ausnahme bei gemeldeter Fahrlässigkeit) | `meldung_hilft_nur_bei_fahrlaessigkeit`, `tafel_hoechststrafe`

namespace AustrianLawLean.OoeStrG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag gilt die modellierte Fassung (1. 1. 2014, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- Die zwei Tatbestände des § 39 Abs 1. -/
inductive Tat where
  /-- Z 1: Beschädigung der Straße einschließlich ihrer Bestandteile; `fahrlaessig` und die unverzügliche Meldung mit Identität. -/
  | strassenschaden (fahrlaessig gemeldet : Bool)
  /-- Z 2: Entfernen, Beschädigen oder Verändern einer Straßennamens- oder Hausnummerntafel; `zwingenderGrund` schließt die Tat aus. `fahrlaessigeBeschaedigung` ist nur bei einer fahrlässigen Beschädigung der Tafel
      wahr, nicht beim Entfernen oder Verändern (§ 39 Abs 2 nennt nur die Beschädigung). -/
  | tafel (fahrlaessigeBeschaedigung gemeldet zwingenderGrund : Bool)
  deriving DecidableEq, Repr

/-- Der Strafrahmen: Geldstrafe bis zu (Cent), Ersatzfreiheitsstrafe bis zu (Tage). -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Höchste Ersatzfreiheitsstrafe in Tagen: nach § 39 (Z 1) oder, wo er keine nennt, nach § 16 Abs 2 VStG (zwei Wochen). -/
  ersatzTage : Nat
  deriving DecidableEq, Repr

/-- **§ 39 Abs 1 und 2**: Der Rahmen der Verwaltungsübertretung; `none`, wenn keine Übertretung vorliegt, und auch für eine Tat vor
    dem Geltungsbeginn der Fassung (siehe `## Geltungsbeginn`). Eine Woche sind sieben Tage (Zählung wie in § 902 ABGB).
    **Lesart zu Abs 2:** „wenn die Beschädigung fahrlässig erfolgt ist“ gilt für die Beschädigung in Z 1 und in Z 2; das Entfernen
    oder Verändern einer Tafel ist keine Beschädigung, `fahrlaessig` steht deshalb dort für eine fahrlässige Beschädigung der Tafel.
    Eine Ersatzfreiheitsstrafe nennt der Satz nur für Z 1 (eine Woche). Für Z 2 gilt § 16 Abs 1 und 2 VStG: Sie ist festzusetzen und darf zwei
    Wochen nicht übersteigen (`NOR12063098`), also 14 Tage.
    @key 10000313/p39/abs1
    @key 10000313/p39/abs2/satz1 -/
def rahmen (tatTag : Datum) (tat : Tat) : Option Rahmen :=
  if tatTag.lt giltAb then none
  else match tat with
    | .strassenschaden fahrlaessig gemeldet =>
      if fahrlaessig && gemeldet then none else some ⟨220000, 7⟩
    | .tafel fahrlaessig gemeldet zwingend =>
      if zwingend || (fahrlaessig && gemeldet) then none else some ⟨36000, 14⟩

/-- **Die Meldung hilft nur bei Fahrlässigkeit.** -/
theorem meldung_hilft_nur_bei_fahrlaessigkeit (d : Datum) (g : Bool) (h : d.lt giltAb = false) :
    rahmen d (.strassenschaden false g) = some ⟨220000, 7⟩ := by
  simp [rahmen, h]

/-- **Fahrlässig und unverzüglich gemeldet ist keine Übertretung**, bei Straße und Tafel. -/
theorem fahrlaessig_gemeldet_straflos (d : Datum) (z : Bool) :
    rahmen d (.strassenschaden true true) = none ∧ rahmen d (.tafel true true z) = none := by
  unfold rahmen; split <;> cases z <;> simp

/-- **Die Tafel-Übertretung hat den niedrigeren Geldrahmen**; die Ersatzfreiheitsstrafe folgt aus § 16 VStG und reicht weiter als bei Z 1. -/
theorem tafel_hoechststrafe (d : Datum) (f g : Bool) (h : d.lt giltAb = false) (hm : (f && g) = false) :
    rahmen d (.tafel f g false) = some ⟨36000, 14⟩ := by
  simp [rahmen, h, hm]

example : rahmen ⟨2025, 1, 1⟩ (.strassenschaden true false) = some ⟨220000, 7⟩ ∧
    rahmen ⟨2025, 1, 1⟩ (.strassenschaden true true) = none ∧ rahmen ⟨2025, 1, 1⟩ (.tafel false false true) = none ∧
    rahmen ⟨2025, 1, 1⟩ (.tafel false true false) = some ⟨36000, 14⟩ ∧
    rahmen ⟨2013, 12, 31⟩ (.strassenschaden false false) = none ∧
    rahmen ⟨2014, 1, 1⟩ (.strassenschaden false false) = some ⟨220000, 7⟩ := by decide
example : rahmen ⟨2025, 1, 1⟩ (.strassenschaden false true) = some ⟨220000, 7⟩ :=
  meldung_hilft_nur_bei_fahrlaessigkeit ⟨2025, 1, 1⟩ true (by decide)
example : rahmen ⟨2025, 1, 1⟩ (.tafel false true false) = some ⟨36000, 14⟩ :=
  tafel_hoechststrafe ⟨2025, 1, 1⟩ false true (by decide) (by decide)

end AustrianLawLean.OoeStrG.Strafen
