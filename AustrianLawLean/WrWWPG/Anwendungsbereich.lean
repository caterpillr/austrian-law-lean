import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Begriff des Heims und Anwendungsbereich (§ 1, § 2 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: § 1 `LWI40005154`, § 2 `LWI40013964`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 1 WWPG:** „Heime sind Einrichtungen, in denen mindestens drei Personen dauerhaft oder auf bestimmte Zeit aufgenommen, betreut und bei Bedarf gepflegt und auch fallweise ärztlich betreut werden.“
* **§ 2 Abs 1 WWPG (Z 1 bis 3):** „Dieses Gesetz findet Anwendung auf:“ „Wohnheime für alte Menschen mit Betreuungsbedarf;“ „Pflegeheime für Menschen mit Betreuungs- und Pflegebedarf;“ „Pflegestationen.“
* **§ 2 Abs 3 WWPG (Ausnahmen Z 1 bis 3):** „Dieses Gesetz findet keine Anwendung auf:“ „die Pflege von Angehörigen im Familienkreis (einschließlich dem Kreis einer eingetragenen Partnerschaft);“ „Einrichtungen, die keine Wohnmöglichkeiten anbieten;“ „Einrichtungen, die nur Wohnmöglichkeiten anbieten;“ (Z 4 bis 6 siehe Felder der Struktur).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Zahl „mindestens drei“ ist eine Tatsache (`aufgenommen`): die Zahl der dauerhaft oder auf bestimmte Zeit aufgenommenen Personen.
(2) Die Merkmale des § 1 und die Arten des § 2 Abs 1 (Wohnheim für alte Menschen mit Betreuungsbedarf, Pflegeheim, Pflegestation) sind
    Wertungen und Eingaben; Pflegestationen sind nach § 2 Abs 2 den Pflegeheimen gleichgestellt. § 1 ist als abschließende
    Begriffsbestimmung gelesen.
(3) Jede Ausnahme des § 2 Abs 3 ist eine eigene Wertung; das Modell entscheidet nicht, welches andere Gesetz einen Betrieb regelt.

## Rechtsprechung

Rechtsprechung zu § 1 und § 2 WWPG nicht abgefragt.

## Befunde

* **Ab drei Personen (`heim_ab_drei`):** Zwei Personen genügen nie.
* **Die Ausnahmen entscheiden (`wwpg_ausnahme_nein`, `wwpg_ausnahmen_beispiele`); offene Merkmale geben offen (`wwpg_schweigen_beispiele`,
  an Beispielen gezeigt).**

## Nicht modelliert

Die Begriffe „Betreuungsbedarf“ und „Pflegebedarf“ (Teil der Wertung `artNachAbs1`) und die in § 2 Abs 3 Z 4 und 5 genannten anderen
Landesgesetze selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 und § 2 Abs 1 und 3 WWPG (Landesrecht Wien) | `heim_ab_drei`, `wwpg_ausnahme_nein`, `wwpg_ausnahmen_beispiele`, `wwpg_schweigen_beispiele`

namespace AustrianLawLean.WrWWPG.Anwendungsbereich

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Die Merkmale einer Einrichtung nach § 1 und § 2 WWPG (Eingaben, keine Voreinstellung). -/
structure Einrichtung where
  /-- Zahl der dauerhaft oder auf bestimmte Zeit aufgenommenen Personen (§ 1, Annahme 1). Ob bei einer angeschlossenen Pflegestation
      (§ 2 Abs 2) die Station allein oder das ganze Heim zu zählen ist, sagt der Text nicht; das Modell zählt nicht selbst. -/
  aufgenommen : Nat
  /-- Die Aufgenommenen werden betreut (§ 1). -/
  betreut : Wertung
  /-- Sie werden bei Bedarf gepflegt (§ 1). -/
  gepflegtBeiBedarf : Wertung
  /-- Sie werden auch fallweise ärztlich betreut (§ 1). -/
  aerztlichBetreut : Wertung
  /-- Art des § 2 Abs 1: Wohnheim für alte Menschen mit Betreuungsbedarf, Pflegeheim oder Pflegestation (Annahme 2). -/
  artNachAbs1 : Wertung
  /-- Pflege von Angehörigen im Familienkreis (§ 2 Abs 3 Z 1). -/
  angehoerigenpflege : Wertung
  /-- Einrichtung ohne Wohnmöglichkeiten (Z 2). -/
  ohneWohnmoeglichkeit : Wertung
  /-- Einrichtung, die nur Wohnmöglichkeiten anbietet (Z 3). -/
  nurWohnmoeglichkeiten : Wertung
  /-- Betrieb durch das Wiener Krankenanstaltengesetz geregelt (Z 4 lit a). -/
  krankenanstaltengesetz : Wertung
  /-- Betrieb durch das Wiener Jugendwohlfahrtsgesetz geregelt (Z 4 lit b). -/
  jugendwohlfahrtsgesetz : Wertung
  /-- Betrieb durch das Wiener Behindertengesetz geregelt (Z 4 lit c). -/
  behindertengesetz : Wertung
  /-- Einrichtung nach dem Wiener Sozialhilfegesetz (Z 5). -/
  sozialhilfegesetz : Wertung
  /-- Ersatzbetreuungseinrichtung auf Grund der COVID-19-Krisensituation zur Versorgung der in Z 6 lit a bis c genannten Personen
      für die Dauer der Pandemie (Z 6); ob Zweck und Zeit passen, ist Teil der Wertung. -/
  covidErsatz : Wertung

/-- § 2 Abs 3: Keine der Ausnahmen Z 1 bis 6 trifft zu. -/
def keineAusnahme (e : Einrichtung) : Wertung :=
  und (nicht e.angehoerigenpflege) (und (nicht e.ohneWohnmoeglichkeit) (und (nicht e.nurWohnmoeglichkeiten)
    (und (nicht e.krankenanstaltengesetz) (und (nicht e.jugendwohlfahrtsgesetz) (und (nicht e.behindertengesetz)
      (und (nicht e.sozialhilfegesetz) (nicht e.covidErsatz)))))))

/-- Das Gesetz gilt für eine Einrichtung, die ein Heim im Sinn des § 1 ist, von einer der Arten des § 2 Abs 1 ist und in keine
    Ausnahme des Abs 3 fällt. Kleene-Logik: ein `nein` entscheidet. -/
def gilt (e : Einrichtung) : Wertung :=
  und (ofBool (decide (3 ≤ e.aufgenommen)))
    (und (und e.betreut (und e.gepflegtBeiBedarf e.aerztlichBetreut)) (und e.artNachAbs1 (keineAusnahme e)))

/-- Musterfall für Beispiele: ein Pflegeheim für drei Personen ohne Ausnahme. -/
def musterPflegeheim : Einrichtung :=
  ⟨3, .ja, .ja, .ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- **Ab drei Personen:** Ein Heim im Sinn des § 1 hat mindestens drei Personen, zwei Personen genügen nie. -/
theorem heim_ab_drei (e : Einrichtung) (h : e.aufgenommen ≤ 2) : gilt e = .nein := by
  unfold gilt
  have hn : ¬ (3 ≤ e.aufgenommen) := by omega
  have h3 : ofBool (decide (3 ≤ e.aufgenommen)) = .nein := by
    rw [decide_eq_false hn]
    rfl
  rw [h3]
  exact wwpg_und_nein_l _
where
  wwpg_und_nein_l (x : Wertung) : und .nein x = .nein := rfl

/-- **Ausnahme entscheidet:** Pflege im Familienkreis schließt das Gesetz aus, gleich was die übrigen Merkmale sagen. -/
theorem wwpg_ausnahme_nein (e : Einrichtung) (h : e.angehoerigenpflege = .ja) : gilt e = .nein := by
  have hk : keineAusnahme e = .nein := by
    unfold keineAusnahme
    rw [h]
    rfl
  have r : ∀ x : Wertung, und x .nein = .nein := fun x => by cases x <;> rfl
  unfold gilt
  rw [hk, r, r, r]

/-- **Die übrigen Ausnahmen (Beispiele):** Jede der Z 4 bis 6 nimmt das Pflegeheim aus. -/
theorem wwpg_ausnahmen_beispiele :
    gilt musterPflegeheim = .ja ∧
      gilt { musterPflegeheim with krankenanstaltengesetz := .ja } = .nein ∧
      gilt { musterPflegeheim with jugendwohlfahrtsgesetz := .ja } = .nein ∧
      gilt { musterPflegeheim with behindertengesetz := .ja } = .nein ∧
      gilt { musterPflegeheim with sozialhilfegesetz := .ja } = .nein ∧
      gilt { musterPflegeheim with covidErsatz := .ja } = .nein := by
  decide

/-- **Offene Merkmale (Beispiele):** Ein offenes Merkmal hält das Ergebnis offen. -/
theorem wwpg_schweigen_beispiele :
    gilt { musterPflegeheim with artNachAbs1 := .offen } = .offen ∧
      gilt { musterPflegeheim with aerztlichBetreut := .offen } = .offen ∧
      gilt { musterPflegeheim with angehoerigenpflege := .offen } = .offen := by
  decide

example : gilt { musterPflegeheim with ohneWohnmoeglichkeit := .ja } = .nein ∧
    gilt { musterPflegeheim with nurWohnmoeglichkeiten := .ja } = .nein ∧
    gilt { musterPflegeheim with betreut := .nein } = .nein ∧
    gilt { musterPflegeheim with gepflegtBeiBedarf := .nein } = .nein := by
  decide

end AustrianLawLean.WrWWPG.Anwendungsbereich
