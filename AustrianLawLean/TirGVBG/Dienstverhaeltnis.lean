import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GemVBG.Frist

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Probezeit, Befristung, Kündigung, Kündigungsfristen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (G-VBG 2012, Gesetzesnummer 20000488), Gesamtfassung vom
21. Dezember 2026. Wortlaut mit Dokumentnummer (`LTI…`) und Inkrafttreten der geltenden Fassung:

**§ 6 Abs 4 und 6 G-VBG (Dienstverhältnis auf bestimmte Zeit, Probezeit; Fassung LGBl. Nr. 89/2024, Dokumentnummer
`LTI40051640`; die Gesamtfassung vom 21. Dezember 2026 enthält denselben Wortlaut):** „Ein Dienstverhältnis, das auf
bestimmte Zeit eingegangen wurde, kann einmal auf bestimmte Zeit verlängert werden. Die Verlängerung darf drei Monate
nicht überschreiten. Wird das Dienstverhältnis darüber hinaus fortgesetzt, so ist es von da ab so anzusehen, als wäre es
von Anfang an auf unbestimmte Zeit eingegangen worden.“ Abs 5: „Abs. 4 gilt nicht, a) wenn der Vertragsbedienstete nur
zur Vertretung aufgenommen wurde oder b) wenn das Dienstverhältnis zu dem Zweck, eine berufliche Ausbildung zu
ermöglichen, eingegangen wurde oder c) wenn das Dienstverhältnis … im Anschluss an ein Dienstverhältnis … zur
Vertretung verlängert wird. In den Fällen der lit. a bis c können Dienstverhältnisse mehrmals auf bestimmte Zeit
verlängert werden.“ Abs 6: „Für den ersten Monat des Dienstverhältnisses kann eine Probezeit vereinbart werden.“

**§ 94 Abs 1 G-VBG (LTI40049691, in Kraft seit 18. November 2023):** „Ein Dienstverhältnis, das ununterbrochen ein Jahr
gedauert hat, kann der Dienstgeber nur schriftlich und mit Angabe des Grundes kündigen. Hat das Dienstverhältnis noch
nicht ununterbrochen ein Jahr gedauert, so kann der Dienstgeber das Dienstverhältnis auch mündlich und ohne Angabe des
Grundes kündigen.“ (Satz 3 zur Darlegung auf Verlangen bei Rechten nach §§ 142f und 142h: nicht modelliert.)

**§ 95 Abs 1 und 2 G-VBG (LTI40032282, in Kraft seit 1. Jänner 2012):** „Die Kündigungsfrist beträgt für beide
Vertragsteile nach einer Dauer des Dienstverhältnisses von weniger als sechs Monaten eine Woche, sechs Monaten zwei
Wochen, einem Jahr einen Monat, zwei Jahren zwei Monate, fünf Jahren drei Monate, zehn Jahren vier Monate, fünfzehn
Jahren fünf Monate.“ Abs 2 (Auszug): „… wenn sie nach Monaten bemessen ist, mit dem Ablauf eines Kalendermonats zu
enden. Für die Berechnung der Kündigungsfrist gilt § 70 Abs. 9 sinngemäß.“

## Lesarten

* **Dauer in vollen Monaten (Lesart):** wie im Modul zu Salzburg: Dauern werden in vollen Monaten gerechnet; die
  Zurechnung früherer Dienstzeiten nach § 70 Abs 9 ist nicht modelliert (die Dauer ist Eingabe).
* **Probezeit als Datum (Anwendung):** ‚ersten Monat des Dienstverhältnisses‘ wird als Datum gerechnet: die Probezeit gilt
  bis einschließlich des Tages `ende`, der vor dem Datum einen Monat nach dem Beginn liegen muss (Lesart wie in SbgGVBG). Am
  geklemmten Tag (Beginn am 31. Jänner, ein Monat danach geklemmt der 28. Februar) gibt das Modell ‚nicht geregelt‘ aus, nie
  ‚unzulässig‘; die offene Zählweise ändert den Ausgang also nicht.
* **Nur der erste Monat (offen, Umkehrschluss):** Abs 6 nennt als Probezeit ausdrücklich nur den ersten Monat („kann“, kein
  „nur“). Dass eine längere Probezeit ausgeschlossen ist, folgt aus dem Wortlaut nur als Umkehrschluss; das Modell
  entscheidet das nicht, sondern gibt für eine Probezeit über den ersten Monat hinaus ‚nicht geregelt‘ aus (`ProbezeitAusgang`).
* **Ausnahmen des Abs 5 (Parameter):** Ob ein Fall der Litera a bis c vorliegt, ist eine Tatsache und geht als Eingabe
  `ausnahme` ein; das Modell rechnet dann nicht weiter (`ausnahmeNichtModelliert`).
* **Mündlich unter einem Jahr (Wortlaut):** Der Text erlaubt die mündliche Kündigung ausdrücklich als Zusatzmöglichkeit;
  das Modell gibt daher ‚darf auch mündlich ohne Grund‘ aus und keine Wertung.

## Rechtsprechung

Abgefragt im RIS (Stand 21. Dezember 2026): Justiz zu ‚G-VBG 2012 Kündigung‘ liefert zwei Rechtssätze; RS0125343 betrifft
§ 70 Abs 8 G-VBG (gesundheitliche Eignung) und nicht die hier modellierten Bestimmungen. Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz
Kündigung‘ liefert nur die allgemeinen Sätze (siehe Modul SbgGVBG). Lvwg Tirol zur Kündigung: keine Treffer. Keine Entscheidung zu
§ 6 Abs 4 bis 6, § 94 oder § 95 G-VBG gefunden. Das Modul folgt dem Wortlaut.

## Befunde

* **Probezeit: Wortlaut nennt nur den ersten Monat (`tir_probezeit_grenze`):** Während in Salzburg und in der Steiermark die
  Höchstdauer drei Monate beträgt, nennt Tirol nur den ersten Monat; was darüber liegt, ist nicht geregelt
  (`AustrianLawLean.GemVBG.Vergleich`).
* **Befristung einmal (`tir_befristung_grenze`):** Eine Verlängerung ist nur einmal und höchstens drei Monate lang zulässig,
  außer in den Fällen des Abs 5.
* **Mündliche Kündigung unter einem Jahr (`tir_form_grenze`):** Im 11. Monat darf der Dienstgeber mündlich ohne Grund
  kündigen, im 12. nur schriftlich mit Grund. Salzburg und die Steiermark kennen diese mündliche Möglichkeit im Wortlaut
  nicht.

## Nicht modelliert

* § 94 Abs 1 Satz 3 (schriftliche Darlegung der Gründe auf Verlangen bei Rechten nach §§ 142f und 142h): nicht modelliert.
* § 94 Abs 2 (Gründe, die zur Kündigung berechtigen): nicht modelliert.
* § 95 Abs 2 (Ablauf der Frist) und der Verweis auf § 70 Abs 9 (Zurechnung früherer Dienstzeiten bei inländischen
  Gebietskörperschaften zur Dauer des Dienstverhältnisses; das Modell nimmt die Dauer als Eingabe): nicht modelliert.
* § 93 Abs 2 (während der Probezeit jederzeit auflösbar) und Abs 3 (Kündigung entgegen § 94 rechtsunwirksam): nicht modelliert;
  `kuendigungsform` sagt nur, was § 94 Abs 1 für die Form vorsieht, nicht die Wirksamkeit.
* § 6 Abs 3 (Begriff der Befristung) und Abs 5 Satz 4 (Fünf-Jahres-Grenze bei Vertretungen, Anrechnung früherer Zeiten
  in Satz 3): nicht modelliert; der Ausnahmefall gibt `ausnahmeNichtModelliert`.
* Entlassung, vorzeitige Auflösung (§ 96), Ausbildungskostenersatz (§ 97): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 4 bis 6, 94 Abs 1, 95 Abs 1 und 2 G-VBG 2012 (Tirol) | `tir_frist_grenzen`, `tir_probezeit_grenze`, `tir_befristung_grenze`, `tir_form_grenze`

namespace AustrianLawLean.TirGVBG.Dienstverhaeltnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.GemVBG

/-- § 95 Abs 1 G-VBG: Kündigungsfrist nach der Dauer des Dienstverhältnisses in vollen Monaten. Staffel: weniger als 6 Monate
1 Woche; 6 Monate 2 Wochen; 1 Jahr 1 Monat; 2 Jahre 2 Monate; 5 Jahre 3 Monate; 10 Jahre 4 Monate; 15 Jahre 5 Monate. -/
def kuendigungsfrist (dauerMonate : Nat) : Frist :=
  if dauerMonate < 6 then .wochen 1
  else if dauerMonate < 12 then .wochen 2
  else if dauerMonate < 24 then .monate 1
  else if dauerMonate < 60 then .monate 2
  else if dauerMonate < 120 then .monate 3
  else if dauerMonate < 180 then .monate 4
  else .monate 5

/-- Ausgang der Kündigungsform nach § 94 Abs 1 G-VBG. -/
inductive Kuendigungsform where
  /-- Unter einem Jahr darf der Dienstgeber auch mündlich und ohne Angabe des Grundes kündigen (Zusatzmöglichkeit). -/
  | muendlichOhneGrund
  /-- Ab einem ununterbrochenen Jahr: schriftlich und mit Angabe des Grundes. -/
  | schriftlichMitGrund
  deriving DecidableEq, Repr

/-- § 94 Abs 1 G-VBG: Form und Begründung der Kündigung durch den Dienstgeber, Dauer in vollen Monaten. -/
def kuendigungsform (dauerMonate : Nat) : Kuendigungsform :=
  if dauerMonate < 12 then .muendlichOhneGrund else .schriftlichMitGrund

/-- § 6 Abs 4 und 5 G-VBG: Eine Verlängerung ist einmal zulässig, höchstens drei Monate lang (Dauer der Verlängerung in vollen
Monaten). Die Ausnahmen des Abs 5 sind Tatsachen (`ausnahme`), die das Modell nicht prüft. -/
def befristungVerlaengerung (ausnahme : Bool) (anzahlVerlaengerungen dauerMonate : Nat) : BefristungAusgang :=
  if ausnahme then .ausnahmeNichtModelliert
  else if anzahlVerlaengerungen ≤ 1 ∧ dauerMonate ≤ 3 then .zulaessig
  else .unzulaessig

/-- Ausgang der Probezeit nach § 6 Abs 6 G-VBG. Über den ersten Monat hinaus sagt der Wortlaut nichts („kann für den ersten Monat“,
kein „nur“); ‚unzulässig‘ wäre ein Umkehrschluss und ist nicht der Ausgang. -/
inductive ProbezeitAusgang where
  /-- Die Probezeit endet im ersten Monat: vom Wortlaut gedeckt. -/
  | imErstenMonat
  /-- Die Probezeit reicht über den ersten Monat hinaus: der Text regelt das nicht ausdrücklich. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6 Abs 6 G-VBG: Probezeit für den ersten Monat des Dienstverhältnisses. Im ersten Monat, wenn der letzte Tag `ende` vor dem
Datum einen Monat nach dem Beginn liegt (Kalender, `Datum.plusMonate`, Lesart: letzter Tag eingeschlossen). -/
def probezeitAusgang (beginn ende : Datum) : ProbezeitAusgang :=
  if Datum.lt ende (Datum.plusMonate beginn 1) then .imErstenMonat else .nichtGeregelt

/-- Die Staffel wird mit der Dauer nie kürzer (Ordnungsschlüssel `Frist.schluessel`). -/
theorem tir_frist_monoton (a b : Nat) (h : a ≤ b) :
    (kuendigungsfrist a).schluessel ≤ (kuendigungsfrist b).schluessel := by
  unfold kuendigungsfrist
  repeat' (first | split)
  all_goals (simp only [Frist.schluessel] <;> omega)

/-- Grenze beidseitig (§ 95 Abs 1): im 5. Monat 1 Woche, im 6. 2 Wochen; im 11. 2 Wochen, im 12. 1 Monat; im 23. 1 Monat,
im 24. 2 Monate. -/
theorem tir_frist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 := by
  decide

/-- Grenze beidseitig (§ 94 Abs 1): im 11. Monat mündlich ohne Grund, im 12. schriftlich mit Grund. -/
theorem tir_form_grenze :
    kuendigungsform 11 = .muendlichOhneGrund ∧ kuendigungsform 12 = .schriftlichMitGrund := by
  decide

/-- Grenze beidseitig (§ 6 Abs 4): eine Verlängerung von drei Monaten zulässig, von vier Monaten nicht; eine zweite
Verlängerung nicht. -/
theorem tir_befristung_grenze :
    befristungVerlaengerung false 1 3 = .zulaessig ∧ befristungVerlaengerung false 1 4 = .unzulaessig ∧
    befristungVerlaengerung false 2 1 = .unzulaessig := by
  decide

/-- Grenze beidseitig (§ 6 Abs 6): Beginn am 1. Jänner 2027: letzter vom Wortlaut gedeckter Tag der Probezeit ist der 31. Jänner 2027, am
1. Februar ist es nicht geregelt. -/
theorem tir_probezeit_grenze :
    probezeitAusgang ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .imErstenMonat ∧
    probezeitAusgang ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nichtGeregelt := by
  decide

/-- Beispiel (Nicht-Leerheit): der Ausnahmefall ist nicht geprüft, sondern als Ausgang sichtbar. -/
example : befristungVerlaengerung true 5 12 = .ausnahmeNichtModelliert := by decide

/-- Beispiel (Nicht-Leerheit): Kündigung nach 30 Monaten, Frist 2 Monate, schriftlich mit Grund. -/
example : kuendigungsfrist 30 = .monate 2 ∧ kuendigungsform 30 = .schriftlichMitGrund := by decide

end AustrianLawLean.TirGVBG.Dienstverhaeltnis
