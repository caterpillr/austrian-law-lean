import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Wiener Jagdgesetz: Eigenjagd und Ruhen der Jagd (§§ 5, 9)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026. Wiener Jagdgesetz, Gesetzesnummer 20000437.
Dokumentnummern: § 5 (`LWI40008187`), § 9 (`LWI40008191`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 5 (Satz 1, Auszug):** „Unter einem Eigenjagdgebiet versteht dieses Gesetz eine demselben Eigentümer gehörige, innerhalb der für die Jagd in Betracht
  kommenden Gebietsteile der Stadt liegende zusammenhängende Grundfläche von mindestens 115 ha.“
* **§ 9 Abs 2 (lit a):** „durch eine feste Umfriedung (Gitter, Zaun, Mauer usw.) derart umschlossen sind, daß der Zutritt fremden Personen ohne
  Beschädigung oder Übersetzung der Umfriedung auf einem anderen Wege als durch die an der Umfriedung angebrachten schließbaren Türen
  oder Tore unmöglich ist und es sich nicht um Zäune zur Verhinderung des Aus- oder Eintrittes von Weidevieh handelt oder“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH und Landesverwaltungsgerichte, Norm „JagdG Wr §9“): 0 Treffer.

## Befunde

* **Antrag beim Magistrat (`fest_auf_antrag`):** Haus und Garten ruhen von selbst (`wr_hausgarten_ruht`), ein Weidezaun genügt nicht
  (`wr_weidezaun_kein_antrag`).

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 9 Abs 1 lit d bis f und Abs 2 lit b (Erholungsflächen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 und 9 Wiener Jagdgesetz: Eigenjagd ab 115 Hektar, Ruhen der Jagd in Hausgärten und auf Antrag bei fester Umfriedung | `fest_auf_antrag`

namespace AustrianLawLean.WrJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 5: Mindestfläche der Eigenjagd in Hektar. -/
def mindestEigenjagdHa : Nat := 115

/-- § 9 Abs 1 lit c und Abs 2 lit a. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten then .vonSelbst
  else if g.fest && g.nurDurchTore && !g.nurWeidezaun then .aufAntrag
  else .keines

theorem fest_auf_antrag : ruhen { leer with fest := true, nurDurchTore := true } = .aufAntrag := by decide

theorem wr_weidezaun_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (hw : g.nurWeidezaun = true) : ruhen g = .keines := by
  simp [ruhen, hh, hw]

theorem wr_hausgarten_ruht : ruhen nurHausgarten = .vonSelbst := by decide

/-- § 5: die Eigenjagd ab 115 Hektar (ausgewiesen: entfaltet die Definition). -/
theorem wr_eigenjagd_ab : mindestEigenjagdHa = 115 := rfl

end AustrianLawLean.WrJagdG.Grund
