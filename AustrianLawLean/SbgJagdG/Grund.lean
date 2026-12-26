import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Salzburger Jagdgesetz 1993: Eigenjagd und Ruhen der Jagd (§§ 10, 11)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026. Salzburger Jagdgesetz 1993, Gesetzesnummer 10000930.
Dokumentnummern: § 10 (`LSB12008335`), § 11 (`LSB40016894`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 11 Abs 1 (Auszug):** „Das Recht zur Eigenjagd steht dem Alleineigentümer oder den Miteigentümern einer zusammenhängenden, räumlich ungeteilten und für
  eine zweckmäßige Ausübung der Jagd entsprechend gestalteten Grundfläche von mindestens 115 ha zu, die von der Jagdbehörde als
  Eigenjagd festgestellt worden ist.“
* **§ 10 Abs 1 (Auszug):** „[…] sowie in der nächsten Umgebung von Ortschaften, von einzelnen bewohnten Häusern und Gehöften sowie
  Betriebsbauten ruht die Jagd.“
* **§ 10 Abs 2 (Satz 1, Auszug):** „Die Jagd ruht ferner auf Grundflächen, die durch eine natürliche oder künstliche ständige Umfriedung (Hecke, Gitter, Mauer u.
  dgl.) vornehmlich gegen den Zutritt fremder Personen auf anderem Weg als durch angebrachte schließbare Türen und Tore umschlossen
  sind.“
* **§ 10 Abs 2 (Satz 3, Auszug):** „Das Ruhen der Jagd tritt mit dem Zeitpunkt der Verständigung des Jagdinhabers durch den Grundbesitzer ein, daß die Ausübung der
  Jagd auf den bezeichneten Grundstücken nicht gestattet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH und Landesverwaltungsgerichte, Norm „JagdG Slbg 1993 §10“): 0 Treffer.

## Befunde

* **Kein Behördenantrag (`verstaendigung_genuegt`):** Der Grundbesitzer verständigt den Jagdinhaber selbst.
* **Nah am Haus ruht die Jagd ohne Zaun (`sbg_nahe_gebaeude_ruht`):** Dort braucht es auch keine Verständigung.
* **Weidezaun nicht (`sbg_weidezaun_ruht_nicht`):** Ein Weidezaun genügt nicht.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 11 Abs 2 und 3 (Grenzlage, Teilung).
* § 10 Abs 2 verlangt eine Umfriedung „vornehmlich gegen den Zutritt fremder Personen“; der Zweck des Zauns ist nicht Teil der
  Eingaben. Ortschaften und Betriebsbauten sind in `naheGebaeude` nur mitgemeint.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 und 11 Salzburger Jagdgesetz 1993: Eigenjagd ab 115 Hektar, Ruhen der Jagd nach Verständigung des Jagdinhabers | `verstaendigung_genuegt`

namespace AustrianLawLean.SbgJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 11 Abs 1: Mindestfläche der Eigenjagd in Hektar. -/
def mindestEigenjagdHa : Nat := 115

/-- § 10 Abs 1 und 2. Die nächste Umgebung bewohnter Häuser ruht von selbst. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten || g.naheGebaeude then .vonSelbst
  else if g.fest && g.nurDurchTore && !g.nurWeidezaun then .nachVerstaendigung
  else .keines

theorem sbg_nahe_gebaeude_ruht (g : Grundstueck) (h : g.naheGebaeude = true) : ruhen g = .vonSelbst := by
  simp [ruhen, h]

theorem sbg_weidezaun_ruht_nicht (g : Grundstueck) (hh : g.hausgarten = false) (hn : g.naheGebaeude = false)
    (hw : g.nurWeidezaun = true) : ruhen g = .keines := by
  simp [ruhen, hh, hn, hw]

theorem verstaendigung_genuegt : ruhen { leer with fest := true, nurDurchTore := true } = .nachVerstaendigung := by decide

/-- § 11 Abs 1: die Eigenjagd ab 115 Hektar (ausgewiesen: entfaltet die Definition). -/
theorem sbg_eigenjagd_ab : mindestEigenjagdHa = 115 := rfl

end AustrianLawLean.SbgJagdG.Grund
