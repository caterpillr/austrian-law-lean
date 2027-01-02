import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Bediensteten-Schutzgesetz 2017: Aufzeichnungen über Unfälle (§ 14) und Unterlagen zu Untersuchungen (§ 32 Abs 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Bediensteten-Schutzgesetz 2017, Gesetzesnummer `20000898`, § 14 (`LOO40017620`),
§ 32 (`LOO40017638`), beide seit 1. März 2017 (die RIS-Tabelle nennt keine ältere Fassung). Abruf am 1. Jänner 2027, gerechnet
für den Stand am 2. Jänner 2027.

Zitate (Wortlaut der Fassung):
* § 14: „Der Dienstgeber hat Aufzeichnungen über alle Arbeitsunfälle, die den Tod oder die Verletzung von Bediensteten mit
  einem Arbeitsausfall von mehr als drei Kalendertagen zur Folge haben, zu führen und mindestens fünf Jahre aufzubewahren“
* § 32 Abs 4 (Schlussteil zu allen Punkten 1 bis 6): „Diese Unterlagen sind nach Ausscheiden der oder des Bediensteten aus
  dem Dienstverhältnis für mindestens 40 Jahre aufzubewahren.“

Annahmen und Lesarten:
* **Geltungsbereich (§ 1 Abs 1, `LOO40017607`)**: Das Gesetz ist nicht anzuwenden auf bestimmte Lehrpersonen und auf „Bedienstete, die in Betrieben tätig sind“.
  Alle Ergebnisse setzen voraus, dass es gilt.
* **Beginn der fünf Jahre (§ 14)**: Der Text sagt nicht, ab wann die Frist läuft. Der Beginn ist deshalb eine Eingabe
  (`beginn` in `unfallAufbewahrungMindestensBis`); die Lesart, ab dem Unfalltag zu rechnen, steht nur im Beispiel. Ein anderer
  Beginn (Abschluss des Verfahrens, Ende einer Nachwirkung) ergibt eine andere Rechnung.
* **Unfall mit Tod (§ 14)**: Der Satz ‚mit einem Arbeitsausfall von mehr als drei Kalendertagen‘ passt auf die Verletzung. Ein
  Todesfall hat keinen Arbeitsausfall. Das Modell nimmt den Todesfall als aufzeichnungspflichtig (Lesart, Eingabe `todesfall`).
* **Beginn der 40 Jahre (§ 32 Abs 4)**: Der Text sagt „nach Ausscheiden“; gerechnet wird ab dem Tag des Ausscheidens.
* **Kalender**: Die Jahresrechnung nutzt `Datum.plusJahre` (Monate mit Klemmung auf den Monatsletzten); der 29. Februar
  wird in einem Schaltjahr übernommen, sonst auf den 28. Februar gekürzt.
* **Dreitagegrenze (§ 14)**: „mehr als drei Kalendertage“ ist eine Tatsache (Zahl der Ausfalltage); das Modell rechnet mit
  ganzen Kalendertagen.

Rechtsprechung: Zum Gesetzestitel gab es nach dem Index keinen Rechtssatz; die RIS-Abfragen sind im Kopf von
`Praeventionszeit.lean` genannt.

Zitierte Nachbarnorm: § 1 (`LOO40017607`).

## Geltungsbeginn

Beide Bestimmungen gelten seit 1. März 2017. Vorher galten das Oö. Landesbediensteten-Schutzgesetz 1998 und das Oö.
Gemeindebediensteten-Schutzgesetz 1999 (§ 59 Abs 2). `unfallAufbewahrungAm` gibt vor dem 1. März 2017 `none`; die übrigen
Funktionen prüfen kein Datum.

## Befunde

* **Das Gesetz nennt für die Personalunterlagen einen Mindestzeitraum von 40 Jahren ab dem Ausscheiden**
  (`personalUnterlagenMindestensBis`; Beispiel `frage_untersuchungsunterlagen_40_jahre`).
* **Ein Unfall mit genau drei Kalendertagen Ausfall ist nicht aufzeichnungspflichtig** (`unfallAufzeichnungspflichtFestgestellt`,
  Beispiel mit 3 und 4 Tagen); erst der vierte Tag macht die Aufzeichnung nötig, ohne Todesfall.

## Nicht modelliert

* § 14 ohne den Tod oder die Verletzung: die Pflicht nennt nur diese beiden Fälle; andere Ereignisse sind nicht geregelt.
* § 14 (Zugänglichkeit für die Präventivfachkräfte) und § 32 Abs 1, 2, 3 und 5 (Zugang, Zeit für Untersuchungen, Bereiche,
  Einsicht): keine Zahl, kein Datum außer der Frist in Abs 4.
* § 32 Abs 4 Z 1 bis 6 (Inhalt der Aufzeichnungen): nur die Aufbewahrungsfrist ist gerechnet.
-/

namespace AustrianLawLean.OoeBSG.Aufbewahrung

open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der gerechneten Fassung (§ 59 Abs 1): 1. März 2017. -/
def fassungBeginn : Datum := ⟨2017, 3, 1⟩

/-- § 14: Aufzeichnungspflicht bei einem Unfall mit Tod oder Verletzung. Bei einem Todesfall (Lesart, `todesfall`) gilt die Pflicht;
sonst nur, wenn der Arbeitsausfall mehr als drei Kalendertage dauert.

@key p14 -/
def unfallAufzeichnungspflichtFestgestellt (todesfall : Bool) (ausfallKalendertage : Nat) : Bool :=
  todesfall || 3 < ausfallKalendertage

/-- § 14 „mindestens fünf Jahre aufzubewahren“. Der Beginn ist eine Eingabe, weil der Text ihn nicht nennt.

@key p14 -/
def unfallAufbewahrungMindestensBis (beginn : Datum) : Datum :=
  beginn.plusJahre 5

/-- Unfall-Aufbewahrung am `stichtag`: vor dem Beginn der Fassung `none`. -/
def unfallAufbewahrungAm (stichtag beginn : Datum) : Option Datum :=
  if Datum.lt stichtag fassungBeginn then none else some (unfallAufbewahrungMindestensBis beginn)

/-- § 32 Abs 4, Schlussteil (gilt für alle Punkte davor): „mindestens 40 Jahre“ nach dem Ausscheiden.

@key p32/abs4/s1
@nicht-modelliert p32/abs4/satz1: Einleitung; Pflicht zu Aufzeichnungen je Person
@nicht-modelliert p32/abs4/z1: Inhalt der Aufzeichnung, keine Rechnung
@nicht-modelliert p32/abs4/z2: Inhalt der Aufzeichnung, keine Rechnung
@nicht-modelliert p32/abs4/z3: Inhalt der Aufzeichnung, keine Rechnung
@nicht-modelliert p32/abs4/z4: Inhalt der Aufzeichnung, keine Rechnung
@nicht-modelliert p32/abs4/z5: Inhalt der Aufzeichnung, keine Rechnung
@nicht-modelliert p32/abs4/z6: Inhalt der Aufzeichnung, keine Rechnung

@nicht-modelliert p32/abs1, p32/abs2, p32/abs3, p32/abs5: Zugang, Zeit für Untersuchungen, Bereiche und Einsicht; keine Zahl und kein Datum außer der Frist in Abs 4 (Schlussteil) -/
def personalUnterlagenMindestensBis (ausscheiden : Datum) : Datum :=
  ausscheiden.plusJahre 40

/-! ## Beispiele und Sätze -/

/-- Beispiel: drei Kalendertage Ausfall sind nicht aufzeichnungspflichtig. -/
example : unfallAufzeichnungspflichtFestgestellt false 3 = false := by decide

/-- Beispiel: der vierte Tag macht die Aufzeichnung nötig. -/
example : unfallAufzeichnungspflichtFestgestellt false 4 = true := by decide

/-- Beispiel (Lesart): ein Todesfall ist aufzeichnungspflichtig, auch ohne Ausfalltage. -/
example : unfallAufzeichnungspflichtFestgestellt true 0 = true := by decide

/-- Beispiel: Ausscheiden am 15. Juni 2020 ergibt den 15. Juni 2060. -/
example : personalUnterlagenMindestensBis ⟨2020, 6, 15⟩ = ⟨2060, 6, 15⟩ := by decide

/-- Beispiel: Schaltjahr: Ausscheiden am 29. Februar 2020 ergibt den 29. Februar 2060 (2060 ist ein Schaltjahr). -/
example : personalUnterlagenMindestensBis ⟨2020, 2, 29⟩ = ⟨2060, 2, 29⟩ := by decide

/-- Beispiel: Unfall am 1. März 2026 ergibt den 1. März 2031 (Beginn am Unfalltag, Lesart). -/
example : unfallAufbewahrungMindestensBis ⟨2026, 3, 1⟩ = ⟨2031, 3, 1⟩ := by decide

/-- Beispiel: vor dem 1. März 2017 keine Antwort. -/
example : unfallAufbewahrungAm ⟨2016, 12, 31⟩ ⟨2016, 12, 31⟩ = none := by decide

end AustrianLawLean.OoeBSG.Aufbewahrung
