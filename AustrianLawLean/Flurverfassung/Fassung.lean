import AustrianLawLean.Grundlagen.Wertung

/-!
# Flurverfassung: Geltung einer Fassung für einen Stichtag (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Die Fassungen der Flurverfassungs-Landesgesetze gelten ab einem Datum (RIS, „ab“ je Bestimmung). Ein Ergebnis, das nur für
die Fassung ab diesem Datum gilt, darf für einen Stichtag davor nicht als „nein“ oder „ja“ erscheinen. Das Modell nennt
dafür `offen` (bzw. `none`), sobald der Stichtag vor dem Fassungsdatum liegt.

Datum als Zahl `JJJJMMTT` (etwa 20140101 für den 1. Jänner 2014). Die Zahl ist nur eine Ordnung; ein Kalender wird nicht
gerechnet.

## Geltungsbeginn

Dieser Baustein hat keinen eigenen Geltungsbeginn; die Fassungsdaten (RIS „ab“) stehen in den Gesetzesmodulen, die ihn nutzen.
Die Funktion mit Stichtag (`ausFassung`) gibt für einen Stichtag vor dem übergebenen Datum `offen`.

## Lesarten

* **Stichtag (Lesart):** Der Stichtag ist der Tag der Handlung, auf die die Regel angewandt wird (etwa Anordnung der
  vorläufigen Übernahme); das Modell nimmt ihn als Eingabe.
* **Fassung am Tag des Inkrafttretens (Lesart):** Am Fassungsdatum selbst gilt die neue Fassung.

## Befunde

* **Vor dem Fassungsdatum offen (`ausFassung_vor`):** Ein Ergebnis `ja` der neuen Fassung wird vor ihrem Datum `offen`.
* **Am Fassungsdatum wie die Fassung (`ausFassung_am`):** Am Tag des Inkrafttretens gilt das Ergebnis der Fassung unverändert.

## Nicht modelliert

* Die frühere Fassung selbst: ihr Wortlaut ist in diesem Modell nicht hinterlegt; ein Ergebnis für einen früheren Stichtag
  bleibt deshalb `offen`.
-/

namespace AustrianLawLean.Flurverfassung.Fassung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung mit dem Datum `ab` (Zahl `JJJJMMTT`) gilt am Stichtag `stichtag`, wenn `ab ≤ stichtag`. -/
def fassungGilt (ab stichtag : Nat) : Bool :=
  decide (ab ≤ stichtag)

/-- Das Ergebnis `w` der Fassung ab `ab` gilt für den Stichtag nur, wenn die Fassung gilt; sonst `offen`. -/
def ausFassung (ab stichtag : Nat) (w : Wertung) : Wertung :=
  if fassungGilt ab stichtag then w else .offen

/-- Vor dem Fassungsdatum ist jedes Ergebnis offen, für jedes Datum und jeden Stichtag davor (Befund `ausFassung_vor`). -/
theorem ausFassung_vor (w : Wertung) {ab stichtag : Nat} (h : stichtag < ab := by decide) : ausFassung ab stichtag w = .offen := by
  unfold ausFassung fassungGilt
  simp [Nat.not_le.mpr h]

/-- Am Fassungsdatum selbst gilt das Ergebnis unverändert, für jedes Datum (Befund `ausFassung_am`). -/
theorem ausFassung_am (w : Wertung) (ab : Nat) : ausFassung ab ab w = w := by
  unfold ausFassung fassungGilt
  simp

/-- Beispiel: ein Ergebnis `ja` der Fassung 2014 gilt für den 31. Dezember 2013 nicht, für den 1. Jänner 2014 schon. -/
example : ausFassung 20140101 20131231 .ja = .offen ∧ ausFassung 20140101 20140101 .ja = .ja := by
  constructor
  · exact ausFassung_vor .ja
  · exact ausFassung_am .ja _

end AustrianLawLean.Flurverfassung.Fassung
