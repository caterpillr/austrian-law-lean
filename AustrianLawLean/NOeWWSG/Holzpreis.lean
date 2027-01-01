import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Wald- und Weideservituten-Landesgesetz 1980: Preis für entgeltlichen Holz- und Streubezug (§ 9)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Wald- und Weideservituten-Landesgesetz 1980 – NÖ WWSG,
Gesetzesnummer `20000590`: § 9 (`LNO40004349`), seit 1. Jänner 2015 (im RIS keine frühere Fassung).

## Geltungsbeginn

`preisantragZulaessig` gibt vor dem 1. Jänner 2015 `offen`.

Zitat:
* **§ 9 NÖ WWSG:** „Der Preis für den entgeltlichen Bezug von Holz und Streu (§ 8) ist den zur Zeit des Verfahrens bestehenden
  Verhältnissen anzupassen. Wenn sich diese Verhältnisse in der Folge ändern, kann der Preis auf Antrag der Berechtigten oder
  Verpflichteten abgeändert werden. Ein solcher Antrag kann jedoch, wenn nicht außerordentliche Verhältnisse vorliegen, nur jeweils
  nach Ablauf von zehn Jahren gestellt werden.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche nach dem Gesetzestitel „Wald- und Weideservituten-Landesgesetz“ in Vwgh, Lvwg und Vfgh: kein Rechtssatz gefunden (Stand
1. Jänner 2027). Zu § 9 nicht abgefragt, das ist offen.

## Annahmen

* „Nach Ablauf von zehn Jahren“ rechnet das Modell ab dem Tag des letzten Antrags (oder der letzten Preisfestsetzung): zehn Jahre
  später ist der Jahrestag. Welcher Tag als letzter Tag der Frist zählt, sagt der Text nicht.
* Ob sich die Verhältnisse geändert haben und ob außerordentliche Verhältnisse vorliegen, ist eine Wertung (Eingabe).

## Lesarten

1. Die Zehnjahresgrenze ist eine notwendige Bedingung („nur … gestellt werden“). Am Jahrestag selbst ist das Ergebnis `offen`,
   weil die Zählweise nicht geregelt ist; vor dem Jahrestag `nein`; nach dem Jahrestag ist sie erfüllt, und bei geänderten
   Verhältnissen gibt `preisantragZulaessig` dann `ja` (Lesart). Dass Berechtigte oder Verpflichtete den Antrag stellen, setzt das
   Modell voraus.
2. Bei außerordentlichen Verhältnissen entfällt die Grenze; die Grenze steht dann nicht entgegen.
3. Ohne Änderung der Verhältnisse gibt es keinen Anlass zur Preisänderung: `nein`.

## Nicht modelliert

* Die Anpassung des Preises selbst (Abs 1 erster Satz „den … bestehenden Verhältnissen anzupassen“): eine Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 NÖ WWSG (Preis für entgeltlichen Holz- und Streubezug, Antrag nach zehn Jahren) | `preisantrag_zehn_jahre`, `ohne_aenderung_nein`, `ausserordentlich_ohne_grenze`

namespace AustrianLawLean.NOeWWSG.Holzpreis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Zehnjahresgrenze: bei außerordentlichen Verhältnissen (`ausserordentlich = ja`) entfällt sie (`ja`). Sonst: vor dem Jahrestag
    des letzten Antrags `nein`, am Jahrestag `offen`, danach `ja` (Lesart 1). `letzterAntrag` ist der Tag des letzten Antrags oder der
    letzten Festsetzung. -/
def zehnJahreGrenze (ausserordentlich : Wertung) (letzterAntrag antrag : Datum) : Wertung :=
  match ausserordentlich with
  | .ja => .ja
  | .nein =>
      let jahrestag := Datum.plusJahre letzterAntrag 10
      if Datum.lt antrag jahrestag then .nein
      else if Datum.le antrag jahrestag then .offen
      else .ja
  | .offen => .offen

/-- Ist der Antrag auf Preisänderung zulässig? Vor dem 1. Jänner 2015 `offen`. Ohne geänderte Verhältnisse `nein` (Lesart 3), sonst
    die Zehnjahresgrenze. Die Änderung ist notwendig, die Grenze auch: `ja` nur, wenn beide `ja` sind (`und`). @key p9 -/
def preisantragZulaessig (stichtag : Datum) (verhaeltnisseGeaendert ausserordentlich : Wertung) (letzterAntrag antrag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then .offen
  else Wertung.und verhaeltnisseGeaendert (zehnJahreGrenze ausserordentlich letzterAntrag antrag)

/-- Zehn Jahre nach dem letzten Antrag (bei geänderten Verhältnissen): am Jahrestag `offen`, einen Tag vorher `nein`, einen Tag danach `ja`. -/
theorem preisantrag_zehn_jahre :
    preisantragZulaessig ⟨2027, 1, 2⟩ .ja .nein ⟨2016, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein ∧
    preisantragZulaessig ⟨2027, 1, 2⟩ .ja .nein ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    preisantragZulaessig ⟨2027, 1, 2⟩ .ja .nein ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = .ja := by
  decide

/-- Ohne geänderte Verhältnisse ist der Antrag auch nach zehn Jahren `nein`. -/
theorem ohne_aenderung_nein :
    preisantragZulaessig ⟨2027, 1, 2⟩ .nein .nein ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = .nein := by
  decide

/-- Bei außerordentlichen Verhältnissen entfällt die Grenze, auch vor dem Jahrestag. -/
theorem ausserordentlich_ohne_grenze :
    preisantragZulaessig ⟨2027, 1, 2⟩ .ja .ja ⟨2016, 3, 1⟩ ⟨2026, 2, 28⟩ = .ja := by
  decide

/-- Beispiel: Ungeklärte außerordentliche Verhältnisse lassen die Grenze offen. -/
example : preisantragZulaessig ⟨2027, 1, 2⟩ .ja .offen ⟨2016, 3, 1⟩ ⟨2026, 2, 28⟩ = .offen := by decide

end AustrianLawLean.NOeWWSG.Holzpreis
