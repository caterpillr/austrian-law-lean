import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Oö. Jagdgesetz 2024: Eigenjagd, Ruhen der Jagd und Meldefrist für Wild- und Jagdschäden (§§ 7, 9, 67)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 25. Dezember 2026. Oö. Jagdgesetz 2024, Gesetzesnummer 20001285.
Dokumentnummern: § 7 (`LOO40024731`), § 9 (`LOO40024733`), § 67 (`LOO40024791`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 9 Abs 1 (Auszug):** „Das Eigenjagdgebiet ist eine im Alleineigentum oder im gemeinschaftlichen Eigentum (§ 361 ABGB) stehende zusammenhängende,
  jagdlich nutzbare Grundfläche im Ausmaß von mindestens 115 ha, […]“
* **§ 7 Abs 1 (Z 5):** „nicht forstlich genutzte Grundflächen, die durch eine feste natürliche oder künstliche Umfriedung schalenwild- und hasendicht
  dauernd umschlossen sind; landesübliche Weidezäune gelten nicht als Umfriedungen in diesem Sinn;“
* **§ 67 Abs 2 (Satz 1, Auszug):** „Andere Ansprüche auf Ersatz eines Jagd- und/oder Wildschadens sind unverzüglich, jedoch spätestens drei Wochen nach Bekanntwerden
  des Schadens bei sonstigem Verlust des Anspruchs […] geltend zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (Norm „JagdG OÖ §7“): 1 Rechtssatz des VwGH (nicht ausgewertet), keine Entscheidung der
Landesverwaltungsgerichte.
* **VwGH Ra 2018/03/0031** (28. 3. 2018, ECLI:AT:VWGH:2018:RA2018030031.L01, zum OÖ Jagdgesetz 1964): Der VfGH habe »keine
  Veranlassung gesehen«, die Rechtslage anders zu beurteilen als die nach dem NÖ Jagdgesetz.

## Befunde

* **Zaun statt Antrag (`dicht_ruht_von_selbst`):** Ein dichter Zaun um eine nicht forstlich genutzte Fläche lässt die Jagd kraft Gesetzes ruhen.
* **Wald und Weidezaun nicht (`ooe_wald_ruht_nicht`, `ooe_weidezaun_ruht_nicht`):** Forstlich genutzter Grund und bloße Weidezäune lösen
  das nicht aus.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 9 Abs 2 bis 4 (Grenzlage, Zusammenhang), § 67 Abs 1 (Vereinbarungen) und die Meldung beim Bürgermeister nach § 67 Abs 2 Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 9 und 67 Oö. Jagdgesetz 2024: Eigenjagd ab 115 Hektar, Ruhen der Jagd kraft Gesetzes, Wildschaden binnen drei Wochen | `dicht_ruht_von_selbst`

namespace AustrianLawLean.OoeJagdG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 9 Abs 1: Mindestfläche der Eigenjagd in Hektar. -/
def mindestEigenjagdHa : Nat := 115

/-- § 7 Abs 1 Z 4 und 5 (die Falknerei bleibt außer Betracht): kein Antrag, die Jagd ruht kraft Gesetzes. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten then .vonSelbst
  else if g.fest && g.schalenwilddicht && g.hasendicht && !g.forstlich && !g.nurWeidezaun then .vonSelbst
  else .keines

/-- § 67 Abs 2: höchstens so viele Tage ab Bekanntwerden (unverzüglich, spätestens drei Wochen). -/
def meldefristTage : Nat := 21

theorem dicht_ruht_von_selbst : ruhen { leer with fest := true, schalenwilddicht := true, hasendicht := true } = .vonSelbst := by decide

theorem ooe_wald_ruht_nicht (g : Grundstueck) (hh : g.hausgarten = false) (hf : g.forstlich = true) : ruhen g = .keines := by
  simp [ruhen, hh, hf]

theorem ooe_weidezaun_ruht_nicht (g : Grundstueck) (hh : g.hausgarten = false) (hw : g.nurWeidezaun = true) : ruhen g = .keines := by
  simp [ruhen, hh, hw]

/-- § 9 Abs 1: die Eigenjagd ab 115 Hektar (ausgewiesen: entfaltet die Definition). -/
theorem ooe_eigenjagd_ab : mindestEigenjagdHa = 115 := rfl

/-- § 67 Abs 2: höchstens drei Wochen (ausgewiesen: entfaltet die Definition). -/
theorem ooe_meldefrist_wochen : meldefristTage = 3 * 7 := rfl

end AustrianLawLean.OoeJagdG.Grund
