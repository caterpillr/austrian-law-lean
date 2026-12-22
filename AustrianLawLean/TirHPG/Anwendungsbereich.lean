import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Begriff des Heims und Ausnahmen (§ 2 Abs 1 und 2 THPG)

Fassung: RIS, Landesrecht Tirol, Gesamte Rechtsvorschrift für Heim- und Pflegeleistungsgesetz, Tiroler, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000318`, StF LGBl Nr 23/2005 (Langtitel: ‚Gesetz über Heime für hilfs-, betreuungs- oder pflegebedürftige, insbesondere ältere, Menschen und über die Hilfe zur Betreuung und die Hilfe zur Pflege (Tiroler Heim- und Pflegeleistungsgesetz - THPG)‘; Kurzbezeichnung im Langtitel: THPG).
Dokumentnummer des § 2: `LTI40051083`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 2 Abs 1 THPG:** „Dieses Hauptstück gilt für entgeltlich betriebene stationäre Einrichtungen, die für die Betreuung von mehr als drei hilfs-, betreuungs- oder pflegebedürftigen, insbesondere älteren, Menschen bestimmt sind (im Folgenden kurz „Heime“ genannt).“
* **§ 2 Abs 2 THPG:** „Dieses Hauptstück gilt nicht für Einrichtungen, die nur Wohnmöglichkeiten anbieten, sowie für Einrichtungen, die dem Tiroler Krankenanstaltengesetz, LGBl. Nr. 5/1958, dem Tiroler Teilhabegesetz, LGBl. Nr. 32/2018, dem Tiroler Heilvorkommen- und Kurortegesetz 2004, LGBl. Nr. 24/2004, oder dem Tiroler Kinder- und Jugendhilfegesetz, LGBl. Nr. 150/2013, in den jeweils geltenden Fassungen, unterliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Das Hauptstück (§§ 1 bis 16 THPG, das erste Hauptstück) ist der Teil, auf den § 2 verweist; die Hilfeleistungen (§§ 17 ff.) sind nicht Gegenstand dieses Moduls.
(2) „Mehr als drei“ ist eine Zahl: Die Bestimmung für die Betreuung von mehr als drei Personen ist eine Tatsache, die die Eingabe nennt
    (`bestimmtFuer`), keine Schätzung. Das Modell prüft nur, ob die Zahl über drei liegt.
(3) Die Merkmale „entgeltlich“, „stationär“, die Zielgruppe, „nur Wohnmöglichkeit“ und die Zugehörigkeit zu einem der vier genannten Landesgesetze sind
    Wertungen und Eingaben. Ob eine Einrichtung einem anderen Landesgesetz unterliegt, ist eine Rechtsfrage, die das Modell nicht entscheidet.

## Rechtsprechung

Abgefragt im RIS (Stichwort „Heimgesetz“, Stand 21. Dezember 2026). Einschlägig: LVwG Tirol, LVwG-2019/41/1610-20 vom 27. Januar 2020, ECLI:AT:LVWGTI:2020:LVwG.2019.41.1610.20. Die Entscheidung wendet § 2 Abs 1 des Tiroler Heimgesetzes 2005 an und stellt fest, dass mehr als drei Personen betreut werden. Sie zitiert die Fassung 2018 und das Gesetz unter dem alten Namen. Sie ist eine Quelle, kein Rechtssatz.

## Befunde

* **„Mehr als drei“ (`thpg_heim_grenze_drei`, `heim_nie_bei_drei`):** Bei drei Personen gilt das Hauptstück nie, bei vier schon (sonst gleiche Merkmale). Das Wiener Gesetz setzt dagegen „mindestens drei“ an (`WrWWPG/Anwendungsbereich`).
* **Die Ausnahme nach dem Krankenanstaltengesetz entscheidet (`thpg_ausnahme_nein`).**
* **Schweigen ist nicht Heim (`thpg_schweigen_beispiele`):** an Beispielen gezeigt: offene Merkmale ergeben offen (kein Allsatz).

## Nicht modelliert

Die Pflichten nach §§ 3 bis 16 THPG (Bautechnik, Betriebsleitbild, Personal, Rechte der Bewohner), die Hilfeleistungen nach §§ 17 ff. (nicht Gegenstand des Heimrechts) und die Abgrenzung zu den anderen Landesgesetzen (als Eingabe geführt, nicht entschieden).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 und 2 THPG (Landesrecht Tirol) | `thpg_heim_grenze_drei`, `heim_nie_bei_drei`, `thpg_ausnahme_nein`, `thpg_schweigen_beispiele`

namespace AustrianLawLean.TirHPG.Anwendungsbereich

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Die Merkmale des § 2 THPG für eine Einrichtung. `bestimmtFuer`: Zahl der Personen, für die sie bestimmt ist (Tatsache). Keine Voreinstellung. -/
structure Einrichtung where
  /-- Zahl der Personen, für deren Betreuung die Einrichtung bestimmt ist (Annahme 2). -/
  bestimmtFuer : Nat
  /-- Für „hilfs-, betreuungs- oder pflegebedürftige“ Menschen bestimmt (Abs 1). -/
  zielgruppe : Wertung
  /-- Entgeltlich betrieben (Abs 1). -/
  entgeltlich : Wertung
  /-- Stationär (Abs 1). -/
  stationaer : Wertung
  /-- Die Einrichtung bietet nur Wohnmöglichkeiten an (Abs 2 erster Teilsatz). -/
  nurWohnmoeglichkeiten : Wertung
  /-- Unterliegt dem Tiroler Krankenanstaltengesetz (Abs 2). -/
  krankenanstaltengesetz : Wertung
  /-- Unterliegt dem Tiroler Teilhabegesetz (Abs 2). -/
  teilhabegesetz : Wertung
  /-- Unterliegt dem Tiroler Heilvorkommen- und Kurortegesetz 2004 (Abs 2). -/
  heilvorkommenGesetz : Wertung
  /-- Unterliegt dem Tiroler Kinder- und Jugendhilfegesetz (Abs 2). -/
  kinderUndJugendhilfe : Wertung

/-- Das Hauptstück gilt für die Einrichtung: entgeltlich, stationär, bestimmt für mehr als drei Personen, und keine der Ausnahmen
    des Abs 2 trifft zu. Kleene-Logik, ein `nein` entscheidet. -/
def gilt (e : Einrichtung) : Wertung :=
  und (und e.entgeltlich (und e.stationaer e.zielgruppe))
    (und (ofBool (decide (3 < e.bestimmtFuer)))
      (und (nicht e.nurWohnmoeglichkeiten)
        (und (nicht e.krankenanstaltengesetz)
          (und (nicht e.teilhabegesetz) (und (nicht e.heilvorkommenGesetz) (nicht e.kinderUndJugendhilfe))))))

/-- **Grenze drei:** Für drei Personen ist es kein Heim, für vier schon (sonst alles gleich, Merkmale ja). -/
theorem thpg_heim_grenze_drei (e : Einrichtung) (h : e.entgeltlich = .ja) (h2 : e.stationaer = .ja) (hz : e.zielgruppe = .ja)
    (h3 : e.nurWohnmoeglichkeiten = .nein) (h4 : e.krankenanstaltengesetz = .nein)
    (h5 : e.teilhabegesetz = .nein) (h6 : e.heilvorkommenGesetz = .nein) (h7 : e.kinderUndJugendhilfe = .nein) :
    gilt { e with bestimmtFuer := 3 } = .nein ∧ gilt { e with bestimmtFuer := 4 } = .ja := by
  unfold gilt
  simp [h, h2, hz, h3, h4, h5, h6, h7, und, nicht, ofBool]

/-- **Nie für drei:** Bei drei oder weniger Personen gilt das Hauptstück nie, gleich welche Wertungen die übrigen Merkmale haben. -/
theorem heim_nie_bei_drei (e : Einrichtung) (h : e.bestimmtFuer ≤ 3) : gilt e = .nein := by
  unfold gilt
  have hn : ¬ (3 < e.bestimmtFuer) := by omega
  have h3 : ofBool (decide (3 < e.bestimmtFuer)) = .nein := by
    rw [decide_eq_false hn]
    rfl
  rw [h3]
  cases e.entgeltlich <;> cases e.stationaer <;> cases e.zielgruppe <;> rfl

/-- Ein `nein` rechts entscheidet „und“ (Kleene), auch wenn die linke Seite offen ist. -/
theorem thpg_und_nein_r (x : Wertung) : und x .nein = .nein := by
  cases x <;> rfl

/-- Ein `nein` links entscheidet „und“ ebenfalls. -/
theorem thpg_und_nein_l (x : Wertung) : und .nein x = .nein := rfl

/-- **Ausnahme entscheidet:** Unterliegt die Einrichtung festgestellt dem Krankenanstaltengesetz, gilt das Hauptstück nicht. -/
theorem thpg_ausnahme_nein (e : Einrichtung) (h : e.krankenanstaltengesetz = .ja) : gilt e = .nein := by
  unfold gilt
  rw [h]
  simp [nicht, thpg_und_nein_l, thpg_und_nein_r]

/-- **Schweigen ist nicht Heim:** Sind die Merkmale offen, bleibt das Ergebnis offen; es wird nicht `ja` aus offenen Wertungen. -/
theorem thpg_schweigen_beispiele :
    gilt ⟨4, .ja, .offen, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .offen ∧
      gilt ⟨4, .ja, .ja, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .ja ∧
      gilt ⟨4, .nein, .ja, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nein := by
  decide

example : gilt ⟨4, .ja, .ja, .ja, .ja, .nein, .nein, .nein, .nein⟩ = .nein ∧
    gilt ⟨4, .ja, .ja, .ja, .nein, .nein, .ja, .nein, .nein⟩ = .nein ∧
    gilt ⟨4, .ja, .ja, .ja, .nein, .nein, .nein, .ja, .nein⟩ = .nein ∧
    gilt ⟨4, .ja, .ja, .ja, .nein, .nein, .nein, .nein, .ja⟩ = .nein := by
  decide

end AustrianLawLean.TirHPG.Anwendungsbereich
