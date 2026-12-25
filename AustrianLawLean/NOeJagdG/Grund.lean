import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# NÖ Jagdgesetz 1974: Eigenjagd, Ruhen der Jagd und Meldefrist für Wild- und Jagdschäden (§§ 6, 17, 107)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 25. Dezember 2026. NÖ Jagdgesetz 1974, Gesetzesnummer 20000559.
Dokumentnummern: § 6 (`LNO40003862`), § 17 (`LNO40085722`), § 107 (`LNO40003975`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 6 Abs 1 (Auszug):** „Die Befugnis zur Eigenjagd steht in der Regel dem Eigentümer einer zusammenhängenden Grundfläche von mindestens 115 Hektar zu,
  […]“
* **§ 17 Abs 2 (Auszug):** „Die Bezirksverwaltungsbehörde hat ferner das Ruhen der Jagd auf die Dauer der nächstfolgenden Jagdperiode über Antrag des
  Jagdausübungsberechtigten oder des Eigentümers für solche Grundstücke zu verfügen, die durch eine schalenwilddichte Umfriedung
  (Gitter, Zaun, Mauer usw.) dauernd derart umschlossen sind, […]“
* **§ 107 Abs 1 (Satz 1):** „Jagd- oder Wildschäden sind vom Geschädigten binnen zwei Wochen, nachdem ihm der Schaden bekannt wurde, bei sonstigem Verlust
  des Anspruches beim Jagdausübungsberechtigten oder dessen Bevollmächtigten geltend zu machen.“
* **§ 107 Abs 2:** „Bei Jagd- oder Wildschäden im Wald tritt an Stelle der zweiwöchigen Frist zur Geltendmachung eine solche von vier Wochen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (Norm „JagdG NÖ 1974 §17“: 9 Rechtssätze des VwGH, 27 Entscheidungen der Landesverwaltungsgerichte; „§107“:
19 Rechtssätze des VwGH, keine der Landesverwaltungsgerichte). Nicht einzeln ausgewertet.
* **VwGH Ra 2018/03/0031** (28. 3. 2018, ECLI:AT:VWGH:2018:RA2018030031.L01): Der VfGH habe in seinem Beschluss über die Ablehnung der
  Beschwerde keine Veranlassung gesehen, die Rechtslage nach dem OÖ Jagdgesetz 1964 anders zu beurteilen als die nach dem NÖ
  Jagdgesetz (VfGH 10. 10. 2017, E 2446/2015 und weitere). Keine eigene Rechtsfolge im Modell.

## Befunde

* **Schalenwilddicht nötig (`ohne_schalenwilddicht_kein_antrag`).**

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 6 Abs 2 (Grenzlage), § 107 Abs 1 Satz 2 (Vergleichsfrist) und die Anmeldung bei der Behörde nach § 110.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 17 und 107 NÖ Jagdgesetz 1974: Eigenjagd ab 115 Hektar, Ruhen der Jagd, Wildschaden binnen zwei Wochen (Wald vier) | `ohne_schalenwilddicht_kein_antrag`

namespace AustrianLawLean.NOeJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 6 Abs 1: Mindestfläche der Eigenjagd in Hektar. -/
def mindestEigenjagdHa : Nat := 115

/-- § 17 Abs 1 bis 3. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten then .vonSelbst
  else if g.fest && g.nurDurchTore && g.schalenwilddicht && !g.nurWeidezaun then .aufAntrag
  else .keines

/-- § 107 Abs 1 und 2: Tage ab Kenntnis, um den Schaden beim Jagdausübungsberechtigten geltend zu machen. -/
def meldefristTage (wald : Bool) : Nat := if wald then 28 else 14

theorem ohne_schalenwilddicht_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (hs : g.schalenwilddicht = false) :
    ruhen g = .keines := by
  simp [ruhen, hh, hs]

end AustrianLawLean.NOeJagdG.Grund
