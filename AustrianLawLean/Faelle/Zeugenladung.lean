import AustrianLawLean.GebAG.Zeuge
import AustrianLawLean.GebAG.Frist

/-!
# Fall: Als Zeugin vor Gericht, und was dafür zu bekommen ist (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `GebAG.Zeuge`
(§§ 2, 3, 14, 17, 18 GebAG) und `GebAG.Frist` (§ 19 Abs 1 GebAG) an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen
über die Rechtslage.

## Sachverhalt

Person A, selbständig erwerbstätig, wird im Zivilprozess vor einem Bezirksgericht als Zeugin geladen und am Freitag, 11. Dezember 2026, vernommen. Sie bricht um 6:30 Uhr
von zu Hause auf, kommt um 20:00 Uhr zurück und ist damit 13 Stunden und 30 Minuten (810 Minuten) von Wohnung und Arbeitsstätte weg (Annahme: Sie nimmt die Arbeit am selben Tag nicht mehr auf). Sie hat die Zeitversäumnis als Vermögensnachteil
bescheinigt, und die Reise zwingt sie, auswärts zu essen (§ 13 Z 1, Annahme des Falls). Sie fragt: Habe ich Anspruch, was bekomme ich, und bis wann muss ich das verlangen?

Varianten: (B) A bescheinigt, dass ihr durch den Ausfall ein Einkommen von 300 Euro entgangen ist, und wählt diesen Betrag. (C) A bescheinigt nur 150 Euro Einkommensentgang;
sie wählt die Pauschale. (D) A weigert sich, auszusagen; ob das ungerechtfertigt ist, ist noch nicht entschieden. (E) A ist Privatanklägerin im Strafverfahren. (F) A stellt ihren Antrag
erst am Dienstag, 29. Dezember 2026, bei Gericht (persönlich).

## Was der Fall zeigt

* **Haupt (`haupt`):** Der Anspruch dem Grunde nach besteht (§ 4 Abs 1 Satz 1: geladen und vernommen). Die Zeitversäumnis sind 14 begonnene Stunden zu 20,60 Euro, also 288,40 Euro (§ 18 Abs 1 Z 1);
  die Beträge der Stufe ab 1. 1. 2024 gelten, weil die Tätigkeit nach dem Inkrafttreten der Verordnung begonnen hat (`stufeAm`). Für Verpflegung gebühren Frühstück, Mittag- und Abendessen (Aufbruch vor 7 Uhr,
  Rückkehr nach 19 Uhr), 30,40 Euro (§ 14). Die Frist für den Antrag endet nicht am Freitag, 25. 12. (Feiertag), sondern am Montag, 28. 12. 2026 (`GebAG.Frist`).
* **Konkreter Schaden (`variante_konkret`):** Wählt A den bescheinigten Einkommensentgang von 300 Euro, gebühren 300 Euro statt der Pauschale; der Rechtssatz VwGH Ra 2019/16/0081 setzt dafür den Beleg eines »(höheren)« konkreten
  Schadens voraus. Bescheinigt sie nur 150 Euro (`variante_niedriger`), lässt das Modell offen, ob sie den niedrigeren Betrag verlangen kann; verlangt sie die Pauschale, gebühren 288,40 Euro.
* **Offene Verweigerung (`variante_verweigerung`):** Ob die Verweigerung „ungerechtfertigt“ ist (§ 2 Abs 3 Z 1), ist eine Wertung; solange sie offen ist, bleibt der Anspruch offen. Ist A Privatanklägerin im Strafverfahren, hat sie ohnehin keinen Anspruch (§ 2 Abs 3 Z 2),
  auch wenn die Wertung offen bleibt (`variante_privatklaegerin`).
* **Zu spät (`variante_zu_spaet`):** Überreicht A den Antrag erst am 29. Dezember 2026, ist er nach dem Modell versäumt (hätte sie ihn spätestens am 28. Dezember zur Post gegeben, wäre er nach § 67 rechtzeitig): Der Anspruch geht „bei sonstigem Verlust“ unter, eine Wiedereinsetzung ist nach VwGH Ro 2024/16/0023 ausgeschlossen.

## Verwendete Normen

RIS, 13. Dezember 2026, CC BY 4.0. Wortlaut, Dokumentnummern und Rechtsprechung stehen in den Modulen `GebAG/Zeuge.lean` (§§ 2 bis 4, 14, 17, 18 GebAG) und `GebAG/Frist.lean` (§§ 19, 67 GebAG).

## Nicht modelliert

* Die Reisekosten selbst (Fahrpreis mit der Bahn, § 6 bis 8), die Bestimmung der Gebühr im Justizverwaltungsweg (§ 20), die Beschwerde (§ 22) und ob die Gebühr im Zivilprozess von den Parteien sogleich bezahlt wird.
* Ob die Wertungen (Verweigerung) tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Zeugenladung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.GebAG.Zeuge
open AustrianLawLean.GebAG.Frist (rechtzeitig kal)

/-- Tag der Vernehmung. -/
def tagVernehmung : Nat := tagNr 2026 12 11

/-- Dauer außer Haus in Minuten (6:30 Uhr bis 20:00 Uhr; Abwesenheit nach § 17, Annahme des Falls). -/
def minuten : Nat := 20 * 60 - (6 * 60 + 30)

/-- Die Lage von Person A: als Zeugin geladen, gekommen und vernommen, keine Anklägerin, hat ausgesagt. -/
def lageA : Lage :=
  { rolle := .zeuge, geladen := true, gekommen := true, vernommen := true, unterbliebenOhneVerschulden := false,
    anklaeger := false, aussageVerweigert := false }

/-- Haupt: Anspruch dem Grunde nach, Pauschale für 14 begonnene Stunden, Verpflegung, Frist bis 28. 12. 2026. -/
theorem haupt :
    minuten = 810 ∧
    stufeAm tagVernehmung = some .ab2024 ∧
    anspruch lageA = .ja ∧
    zeit .ab2024 ⟨minuten, true, false, none, .pauschale⟩ = .pauschale 28840 ∧
    verpflegung .ab2024 (6 * 60 + 30) (20 * 60) = 3040 ∧
    rechtzeitig kal tagVernehmung false (.ueberreicht (tagNr 2026 12 28)) = some .ja := by
  decide

/-- Variante B: bescheinigter Einkommensentgang von 300 Euro. -/
theorem variante_konkret :
    zeit .ab2024 ⟨minuten, true, false, some 30000, .konkret⟩ = .konkret 30000 := by decide

/-- Variante C: nur 150 Euro bescheinigt, weniger als die Pauschale von 288,40 Euro: ob sie verlangt werden können, ist offen; die Pauschale steht fest. -/
theorem variante_niedriger :
    zeit .ab2024 ⟨minuten, true, false, some 15000, .konkret⟩ = .offen 15000 28840 ∧
    zeit .ab2024 ⟨minuten, true, false, some 15000, .pauschale⟩ = .pauschale 28840 := by
  decide

/-- Variante D: Verweigerung: offen, solange die Wertung offen ist; ist sie ungerechtfertigt, entfällt der Anspruch, sonst besteht er. -/
theorem variante_verweigerung :
    anspruch { lageA with aussageVerweigert := true } = .offen ∧
    anspruch { lageA with aussageVerweigert := true, verweigerungUngerechtfertigt := .ja } = .nein ∧
    anspruch { lageA with aussageVerweigert := true, verweigerungUngerechtfertigt := .nein } = .ja := by
  decide

/-- Variante E: Privatanklägerin: kein Anspruch, auch bei offener Wertung. -/
theorem variante_privatklaegerin :
    anspruch { lageA with anklaeger := true, aussageVerweigert := true } = .nein := by
  decide

/-- Variante F: persönlich überreicht am 29. 12. 2026: versäumt; am 28. 12. zur Post gegeben: rechtzeitig (§ 67). -/
theorem variante_zu_spaet :
    rechtzeitig kal tagVernehmung false (.ueberreicht (tagNr 2026 12 29)) = some .nein ∧
    rechtzeitig kal tagVernehmung false (.post (tagNr 2026 12 28) (tagNr 2026 12 30)) = some .ja := by
  decide

end AustrianLawLean.Faelle.Zeugenladung
