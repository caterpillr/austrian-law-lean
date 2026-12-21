import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirHPG.Anwendungsbereich

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Begriff des Heims und Anwendungsbereich (§ 1, § 2 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: § 1 `LWI40005154`, § 2 `LWI40013964`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 1 WWPG:** „Heime sind Einrichtungen, in denen mindestens drei Personen dauerhaft oder auf bestimmte Zeit aufgenommen, betreut und bei Bedarf gepflegt und auch fallweise ärztlich betreut werden.“
* **§ 2 Abs 1 WWPG:** „Dieses Gesetz findet Anwendung auf: Wohnheime für alte Menschen mit Betreuungsbedarf; Pflegeheime für Menschen mit Betreuungs- und Pflegebedarf; Pflegestationen.“
* **§ 2 Abs 3 WWPG (Ausnahmen, Auszug):** „Dieses Gesetz findet keine Anwendung auf: die Pflege von Angehörigen im Familienkreis (einschließlich dem Kreis einer eingetragenen Partnerschaft); Einrichtungen, die keine Wohnmöglichkeiten anbieten; Einrichtungen, die nur Wohnmöglichkeiten anbieten; …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Zahl „mindestens drei“ ist eine Tatsache (`aufgenommen`), keine Schätzung. Die Abgrenzung zum THPG („mehr als drei“)
    ist ein Vergleich zweier Landesrechte und keine Auslegung des einen durch das andere.
(2) Die Arten des Abs 1 (Wohnheim für alte Menschen mit Betreuungsbedarf, Pflegeheim, Pflegestation) sind Wertungen und Eingaben.
    Die Ausnahmen des Abs 3 sind Wertungen; die Ausnahmen der Z 4 lit a bis c, der Z 5 und der Z 6 sind nicht modelliert.
(3) Das Modell sagt nichts darüber, ob die Pflege durch Angehörige im Einzelfall vorliegt; das ist eine Eingabe.

## Rechtsprechung

Im RIS zu § 1 und § 2 WWPG nicht abgefragt (die Abfrage des Lesers galt dem Titel und dem Gesetzestext). Offen für die Nacharbeit: Rechtsprechung des Verwaltungsgerichts Wien zu „mindestens drei Personen“ und zu den Ausnahmen des § 2 Abs 3.

## Befunde

* **Ab drei Personen (`heim_ab_drei`):** Zwei Personen genügen nie.
* **Vergleich mit dem THPG (`wien_nicht_tirol_bei_drei`):** Bei drei Personen erfasst das Wiener Gesetz die Einrichtung, das Tiroler nicht (dort „mehr als drei“). Beide Landesrechte sind zitiert, nicht zueinander ausgelegt; der Satz zeigt nur, dass die Zahl den Unterschied macht.
* **Pflege im Familienkreis schließt aus (`wwpg_ausnahme_nein`); Schweigen ist nicht erfasst (`wwpg_schweigen_beispiele`, an Beispielen gezeigt).**

## Nicht modelliert

Die Pflegestationen nach § 2 Abs 2 (Gleichstellung mit Pflegeheimen) sind in `artNachAbs1` als Wertung enthalten, nicht einzeln. Die Ausnahmen des § 2 Abs 3 Z 4 lit a bis c (Wiener Krankenanstaltengesetz, Wiener Jugendwohlfahrtsgesetz, weitere), die Ausnahme Z 5 und die Ausnahme Z 6 sind nicht modelliert. Die übrigen Merkmale des § 1 (betreut, bei Bedarf gepflegt, fallweise ärztlich betreut) stecken als Wertung in `artNachAbs1`; sie sind nicht einzeln modelliert. Die Begriffe „Betreuungsbedarf“ und „Pflegebedarf“ sind Wertungen als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 und § 2 Abs 1 und 3 WWPG (Landesrecht Wien) | `heim_ab_drei`, `wien_nicht_tirol_bei_drei`, `wwpg_ausnahme_nein`, `wwpg_schweigen_beispiele`

namespace AustrianLawLean.WrWWPG.Anwendungsbereich

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Die Merkmale einer Einrichtung nach § 1 und § 2 WWPG (Eingaben, keine Voreinstellung). -/
structure Einrichtung where
  /-- Zahl der Personen, die dauerhaft oder auf bestimmte Zeit aufgenommen werden (§ 1, Annahme 1). -/
  aufgenommen : Nat
  /-- Art des § 2 Abs 1: Wohnheim für alte Menschen mit Betreuungsbedarf, Pflegeheim oder Pflegestation (Wertung, Annahme 2). -/
  artNachAbs1 : Wertung
  /-- Pflege von Angehörigen im Familienkreis (§ 2 Abs 3 Z 1). -/
  angehoerigenpflege : Wertung
  /-- Einrichtung ohne Wohnmöglichkeiten (§ 2 Abs 3 Z 2). -/
  ohneWohnmoeglichkeit : Wertung
  /-- Einrichtung, die nur Wohnmöglichkeiten anbietet (§ 2 Abs 3 Z 3). -/
  nurWohnmoeglichkeiten : Wertung

/-- Das Gesetz gilt für eine Einrichtung, die ein Heim im Sinn des § 1 ist (mindestens drei Personen), von einer der Arten des
    § 2 Abs 1 ist und in keine Ausnahme des Abs 3 fällt. Kleene-Logik: ein `nein` entscheidet. -/
def gilt (e : Einrichtung) : Wertung :=
  und (ofBool (decide (3 ≤ e.aufgenommen)))
    (und e.artNachAbs1 (und (nicht e.angehoerigenpflege) (und (nicht e.ohneWohnmoeglichkeit) (nicht e.nurWohnmoeglichkeiten))))

/-- **Ab drei Personen:** Ein Heim im Sinn des § 1 hat mindestens drei Personen, zwei Personen genügen nie. -/
theorem heim_ab_drei (e : Einrichtung) (h : e.aufgenommen ≤ 2) : gilt e = .nein := by
  unfold gilt
  have hn : ¬ (3 ≤ e.aufgenommen) := by omega
  have h3 : ofBool (decide (3 ≤ e.aufgenommen)) = .nein := by
    rw [decide_eq_false hn]
    rfl
  rw [h3]
  cases e.artNachAbs1 <;> rfl

/-- **Vergleich mit dem THPG:** Bei drei Personen erfasst das Wiener Gesetz die Einrichtung (sonst alles erfüllt), das Tiroler
    nicht, weil dort „mehr als drei“ gilt. Beide Landesrechte sind zitiert, nicht zueinander ausgelegt. -/
theorem wien_nicht_tirol_bei_drei :
    gilt ⟨3, .ja, .nein, .nein, .nein⟩ = .ja ∧
      AustrianLawLean.TirHPG.Anwendungsbereich.gilt ⟨3, .ja, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nein := by
  decide

/-- Ein `nein` links entscheidet „und“. -/
theorem wwpg_und_nein_l (x : Wertung) : und .nein x = .nein := rfl

/-- Ein `nein` rechts entscheidet „und“, auch wenn die linke Seite offen ist. -/
theorem wwpg_und_nein_r (x : Wertung) : und x .nein = .nein := by
  cases x <;> rfl

/-- **Ausnahme entscheidet:** Pflege im Familienkreis schließt das Gesetz aus, gleich was die übrigen Merkmale sagen. -/
theorem wwpg_ausnahme_nein (e : Einrichtung) (h : e.angehoerigenpflege = .ja) : gilt e = .nein := by
  unfold gilt
  rw [h]
  simp [nicht, wwpg_und_nein_l, wwpg_und_nein_r]

/-- **Schweigen ist nicht erfasst:** Offene Merkmale ergeben ein offenes Ergebnis, nie ein `ja`. -/
theorem wwpg_schweigen_beispiele :
    gilt ⟨3, .offen, .nein, .nein, .nein⟩ = .offen ∧
      gilt ⟨3, .ja, .nein, .nein, .nein⟩ = .ja ∧
      gilt ⟨3, .ja, .offen, .nein, .nein⟩ = .offen := by
  decide

end AustrianLawLean.WrWWPG.Anwendungsbereich
