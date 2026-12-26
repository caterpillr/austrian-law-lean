import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Vorarlberger Jagdgesetz: eingefriedete Grundstücke (§§ 6, 28)

Fassung: RIS, Landesrecht Vorarlberg, geltende Fassung am 25. Dezember 2026. Gesetz über das Jagdwesen, Gesetzesnummer 20000567.
Dokumentnummern: § 6 (`LVB40007362`), § 28 (`LVB40007371`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 6 Abs 4 (lit d):** „Grundflächen, die so eingezäunt sind, dass Schalenwild nicht eindringen kann, ausgenommen Waldflächen, die zum Schutz gegen
  Wildschäden vorübergehend eingezäunt sind.“
* **§ 28 Abs 3 (Satz 2, Auszug):** „Gebäude und eingefriedete Grundflächen dürfen nur mit Zustimmung des Grundeigentümers betreten, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH und Landesverwaltungsgerichte, Norm „JagdG Vlbg 1988 §28“): 0 Treffer.

## Befunde

* **Ein Ruhen der Jagd steht nicht im Gesetz (`kein_ruhen`):** Geschützt ist der Eigentümer dadurch, dass Jäger eingefriedete Flächen nur mit
  Zustimmung betreten dürfen und wilddicht eingezäunte Flächen nicht zum Jagdgebiet zählen.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* Verordnungen, die die Jagd auf bestimmten Flächen verbieten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 und 28 Vorarlberger Jagdgesetz: kein Ruhen der Jagd, Betreten eingefriedeter Flächen nur mit Zustimmung | `kein_ruhen`

namespace AustrianLawLean.VbgJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- Das Gesetz kennt kein Ruhen der Jagd auf Grundstücken. -/
def ruhen (_g : Grundstueck) : Ruhen := .keines

/-- § 28 Abs 3 Satz 2: Gebäude und eingefriedete Grundflächen nur mit Zustimmung betreten. -/
def betretenNurMitZustimmung (g : Grundstueck) : Bool := g.hausgarten || g.eingefriedet

/-- § 6 Abs 4 lit d: wilddicht eingezäunte Flächen zählen nicht zur anrechenbaren Jagdfläche (ohne vorübergehend geschützten Wald). -/
def nichtAnrechenbar (g : Grundstueck) : Bool := g.wildKannNichtHinein

theorem kein_ruhen (g : Grundstueck) : ruhen g = .keines := rfl

/-- § 28 Abs 3: Hausgarten oder Einfriedung genügt; sonst nicht. -/
theorem betreten_beispiele :
    betretenNurMitZustimmung nurHausgarten = true ∧ betretenNurMitZustimmung { leer with eingefriedet := true } = true ∧
      betretenNurMitZustimmung { leer with hausgarten := true } = true ∧ betretenNurMitZustimmung leer = false := by decide

/-- § 6 Abs 4 lit d: Es zählt nur, ob Wild hineinkann. -/
theorem anrechenbar_beispiele :
    nichtAnrechenbar { leer with wildKannNichtHinein := true } = true ∧ nichtAnrechenbar { leer with eingefriedet := true } = false := by
  decide

end AustrianLawLean.VbgJagdG.Grund
