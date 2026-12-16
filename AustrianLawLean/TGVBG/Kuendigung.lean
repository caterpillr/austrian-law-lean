import AustrianLawLean.GVBG.Kuendigungsfrist

/-!
# Tiroler Gemeinde-Vertragsbedienstetengesetz 2012: Probezeit, Befristung und Form der Kündigung (§§ 6, 94)

Fassung: RIS (Landesrecht Tirol, Gesetzesnummer 20000488, Gemeinde-Vertragsbedienstetengesetz 2012), geltende Fassung am
16. Dezember 2026. Quellen: § 6 Abs 4 bis 6 (`LTI40051640`), § 94 Abs 1 (`LTI40049691`). Die Kündigungsfrist steht in § 95
(`LTI40032282`, Modul `GVBG.Kuendigungsfrist`). Alle Zitate stammen aus dem Abruf vom 16. 12. 2026, CC BY 4.0.

Zitate:
* **§ 6 Abs 4 Satz 1 und 2 (Befristung):** „Ein Dienstverhältnis, das auf bestimmte Zeit eingegangen wurde, kann einmal auf
  bestimmte Zeit verlängert werden. Die Verlängerung darf drei Monate nicht überschreiten.“
* **§ 6 Abs 5 (Ausnahmen):** „Abs. 4 gilt nicht, a) wenn der Vertragsbedienstete nur zur Vertretung aufgenommen wurde oder
  b) wenn das Dienstverhältnis zu dem Zweck, eine berufliche Ausbildung zu ermöglichen, eingegangen wurde oder c) wenn …“
  (Die lit. c betrifft die Weiterverwendung ausgelernter Lehrlinge; sie wird als Tatsache eingegeben.)
* **§ 6 Abs 6 (Probezeit):** „Für den ersten Monat des Dienstverhältnisses kann eine Probezeit vereinbart werden.“
* **§ 94 Abs 1 Satz 1 und 2:** „Ein Dienstverhältnis, das ununterbrochen ein Jahr gedauert hat, kann der Dienstgeber nur
  schriftlich und mit Angabe des Grundes kündigen. Hat das Dienstverhältnis noch nicht ununterbrochen ein Jahr gedauert, so
  kann der Dienstgeber das Dienstverhältnis auch mündlich und ohne Angabe des Grundes kündigen.“

## Lesarten

* **Dauer in vollen Monaten** (wie im Modul `GVBG.Kuendigungsfrist`); „ununterbrochen ein Jahr“ heißt zwölf volle Monate ohne
  Unterbrechung. Eine Unterbrechung ist eine Tatsache der Eingabe; das Modell rechnet sie nicht selbst aus.
* **Probezeit „für den ersten Monat“:** Die Probezeit darf höchstens einen Monat dauern. Das Gesetz sagt „für den ersten
  Monat“; die Lesart ist, dass die Probezeit nicht länger als dieser Monat sein darf.
* **Verlängerung „einmal“:** als höchstens eine Verlängerung; die Verlängerung zählt in Monaten (höchstens drei).

## Rechtsprechung

Abfrage im RIS am 16. 12. 2026 zu den Gemeinde-Vertragsbedienstetengesetzen: Justiz ((Stichwort Kündigung), „Gemeinde-Vertragsbedienste“), Vwgh und Lvwg („Vertragsbedienstetengesetz“): keine Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **`ab_zwoelf_monaten_nur_mit_grund`:** Mit dem zwölften Monat ist die Kündigung nur schriftlich und mit Grund möglich;
  davor ist sie ohne Grund zulässig, auch mündlich (§ 94 Abs 1 Satz 2).
* **`befristung_einmal_drei_monate`:** Eine befristete Anstellung lässt sich nach dem Grundsatz nur einmal und höchstens um
  drei Monate verlängern. Der Vertretungs- und Ausbildungsfall ist davon ausgenommen (§ 6 Abs 5).
* **`probezeit_hoechstens_ein_monat`:** Die Probezeit ist viel kürzer als in Steiermark und Salzburg (dort drei Monate).

## Nicht modelliert

* § 94 Abs 2 (Gründe der Kündigung, Wertungen) und Abs 1 Satz 3 (Darlegung auf Verlangen bei Ausübung der Rechte nach
  §§ 142f und 142h).
* § 6 Abs 4 (Fortsetzung über die Befristung hinaus gilt als unbefristet) und § 6 Abs 5 (Vertretungsketten, die über
  fünf Jahre hinausgehen, gelten als unbefristet).
* § 93 Abs 2 (während der Probezeit jederzeit auflösbar) und § 96 (vorzeitige Auflösung, Entlassung).
* § 95 Abs 2 (Ende der Frist mit Woche oder Kalendermonat) und § 70 Abs 9 (Anrechnung von Vordienstzeiten).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TGVBG.Kuendigung

/-- § 6 Abs 6: Die Probezeit darf höchstens einen Monat dauern (Lesart, siehe Kopf). -/
def probezeitZulaessig (monate : Nat) : Bool :=
  decide (monate ≤ 1)

/-- Die Grenze der Probezeit: ein Monat noch zulässig, länger nicht. -/
theorem probezeit_hoechstens_ein_monat :
    probezeitZulaessig 1 = true ∧ probezeitZulaessig 2 = false := by
  decide

/-- § 6 Abs 4 und 5: Eine befristete Anstellung kann einmal verlängert werden, die Verlängerung darf drei Monate nicht
überschreiten. Ist eine Ausnahme nach Abs 5 erfüllt (`ausnahme`), gilt Abs 4 nicht. -/
def befristungZulaessig (ausnahme : Bool) (verlaengerungen verlaengerungMonate : Nat) : Bool :=
  ausnahme || decide (verlaengerungen ≤ 1 ∧ verlaengerungMonate ≤ 3)

/-- Eine Verlängerung um drei Monate ist zulässig, um vier nicht; eine zweite Verlängerung ist es auch nicht. -/
theorem befristung_einmal_drei_monate :
    befristungZulaessig false 1 3 = true ∧ befristungZulaessig false 1 4 = false ∧
    befristungZulaessig false 2 1 = false := by
  decide

/-- Beispiel: Die Ausnahme nach Abs 5 lit a (nur zur Vertretung aufgenommen) erlaubt auch mehrere Verlängerungen. -/
example : befristungZulaessig true 5 12 = true := by
  decide

/-- Form und Grund der Kündigung nach § 94 Abs 1 Satz 1 und 2. -/
inductive Kuendigungsform where
  | formfreiOhneGrund
  | schriftlichMitGrund
  deriving DecidableEq, Repr

/-- § 94 Abs 1: Vor Ablauf eines Jahres (zwölf volle Monate) auch mündlich, ohne Grund (formfrei); danach schriftlich mit Grund. -/
def kuendigungsform (monate : Nat) : Kuendigungsform :=
  if monate < 12 then .formfreiOhneGrund else .schriftlichMitGrund

/-- Die Grenze: im elften Monat noch mündlich ohne Grund, im zwölften schon schriftlich mit Grund. -/
theorem kuendigung_grenze_zwoelf_monate :
    kuendigungsform 11 = .formfreiOhneGrund ∧ kuendigungsform 12 = .schriftlichMitGrund := by
  decide

/-- Ab dem zwölften Monat gibt es keine Kündigung mehr ohne Grund und ohne Schriftform. -/
theorem ab_zwoelf_monaten_nur_mit_grund (m : Nat) (h : 12 ≤ m) :
    kuendigungsform m = .schriftlichMitGrund := by
  have hm : ¬ (m < 12) := by omega
  unfold kuendigungsform
  simp only [hm, ite_false]

end AustrianLawLean.TGVBG.Kuendigung
