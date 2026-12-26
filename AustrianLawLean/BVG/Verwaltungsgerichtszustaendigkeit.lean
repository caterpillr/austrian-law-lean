import AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz

/-!
# Welches Verwaltungsgericht: die Regel des Art 131 Abs 1 bis 3 B-VG

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz (Gesetzesnummer `10000138`): Art. 131 (`NOR40260257`).

Zitate:
* Art 131 Abs 1 B-VG: „Soweit sich aus Abs. 2 und 3 nicht anderes ergibt, erkennen über Beschwerden nach Art. 130 Abs. 1 die Verwaltungsgerichte der Länder.“
* Art 131 Abs 2 B-VG (Auszug): „Soweit sich aus Abs. 3 nicht anderes ergibt, erkennt das Verwaltungsgericht des Bundes über Beschwerden gemäß Art. 130 Abs. 1 in Rechtssachen in den Angelegenheiten der Vollziehung des Bundes, die unmittelbar von Bundesbehörden besorgt werden.“
* Art 131 Abs 3 B-VG (Auszug): „Das Verwaltungsgericht des Bundes für Finanzen erkennt über Beschwerden gemäß Art. 130 Abs. 1 Z 1 bis 3 in Rechtssachen in Angelegenheiten der öffentlichen Abgaben (mit Ausnahme der Verwaltungsabgaben des Bundes, der Länder und Gemeinden) und des Finanzstrafrechts sowie in sonstigen gesetzlich festgelegten Angelegenheiten, soweit die genannten Angelegenheiten unmittelbar von den Abgaben- oder Finanzstrafbehörden des Bundes besorgt werden.“
* Art 11 Abs 1 Z 4 B-VG: Die Straßenpolizei ist in der Vollziehung Landessache.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "B-VG Art131"`, Gericht Justiz, Rechtssätze, drei Treffer: RS0050212, RS0053656, RS0053496). Alle drei nennen den Art 131 in der Fassung vor den Verwaltungsgerichten (Beschwerde an den Verwaltungsgerichtshof) und sind für die heutige Verteilung nicht verwendet. VwGH und VfGH nicht abgefragt.

## Nicht modelliert

Die Funktion gibt nur die Regel der Abs 1 bis 3. Vergaben und Dienstrecht des Bundes (Abs 2 zweiter und dritter Satz) sind nicht modelliert.

* @nicht-modelliert art131/abs4: Zuständigkeiten, die ein Bundesgesetz anders verteilt.
* @nicht-modelliert art131/abs5: Zuständigkeit des Bundes durch Landesgesetz.
* @nicht-modelliert art131/abs6: Beschwerden in Rechtssachen nach Art 130 Abs 2 Z 1 und 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 131 Abs 1 bis 3 B-VG: Landesverwaltungsgericht, Bundesverwaltungsgericht, Bundesfinanzgericht | `finanz_vor_bund`, `land_ist_regel`

namespace AustrianLawLean.BVG.Verwaltungsgerichtszustaendigkeit

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz (Gericht)

/-- Die Rechtssache, soweit Art 131 Abs 1 bis 3 danach fragt. -/
structure Sache where
  /-- Öffentliche Abgaben (ohne Verwaltungsabgaben), Finanzstrafrecht oder eine sonstige gesetzlich festgelegte
      Angelegenheit des Abs 3. -/
  abgabenOderFinanzstrafsache : Bool
  /-- Unmittelbar von den Abgaben- oder Finanzstrafbehörden des Bundes besorgt. -/
  vonFinanzbehoerdenDesBundes : Bool
  /-- Angelegenheit der Vollziehung des Bundes, unmittelbar von Bundesbehörden besorgt. -/
  unmittelbareBundesvollziehung : Bool

/-- Art 131 Abs 1 bis 3: zuerst das Bundesfinanzgericht, dann das Bundesverwaltungsgericht, sonst das Verwaltungsgericht
    des Landes. Welches Land, bestimmt die Funktion nicht, es ist Eingabe.
    @key art131/abs1
    @key art131/abs2
    @key art131/abs3 -/
def verwaltungsgericht (s : Sache) (land : Bundesland) : Gericht :=
  if s.abgabenOderFinanzstrafsache && s.vonFinanzbehoerdenDesBundes then .bundesfinanzgericht
  else if s.unmittelbareBundesvollziehung then .bundesverwaltungsgericht
  else .landesgericht land

/-- **Abs 3 geht Abs 2 vor:** Besorgen Bundesfinanzbehörden eine Abgabensache selbst, ist es das Bundesfinanzgericht,
    auch wenn sie zugleich unmittelbare Bundesvollziehung ist. -/
theorem finanz_vor_bund (u : Bool) (land : Bundesland) :
    verwaltungsgericht ⟨true, true, u⟩ land = .bundesfinanzgericht := by
  cases u <;> rfl

/-- **Das Verwaltungsgericht des Landes ist die Regel:** ohne unmittelbare Bundesvollziehung und ohne eine Abgabensache
    der Bundesfinanzbehörden. -/
theorem land_ist_regel (s : Sache) (land : Bundesland)
    (hf : (s.abgabenOderFinanzstrafsache && s.vonFinanzbehoerdenDesBundes) = false)
    (hb : s.unmittelbareBundesvollziehung = false) : verwaltungsgericht s land = .landesgericht land := by
  simp [verwaltungsgericht, hf, hb]

/-- Eine Abgabe, die nicht von Bundesfinanzbehörden besorgt wird (etwa eine Gemeindeabgabe), geht an das
    Verwaltungsgericht des Landes; eine Bundesbehörde außerhalb der Finanz an das Bundesverwaltungsgericht. -/
theorem art131_beispiele :
    verwaltungsgericht ⟨true, false, false⟩ .tirol = .landesgericht .tirol ∧
    verwaltungsgericht ⟨false, false, true⟩ .wien = .bundesverwaltungsgericht ∧
    verwaltungsgericht ⟨false, true, false⟩ .salzburg = .landesgericht .salzburg ∧
    verwaltungsgericht ⟨true, false, true⟩ .wien = .bundesverwaltungsgericht := by
  decide

end AustrianLawLean.BVG.Verwaltungsgerichtszustaendigkeit
