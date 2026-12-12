import AustrianLawLean.HOPFRG.Anspruch
import AustrianLawLean.HOPFRG.Hoehe
import AustrianLawLean.HOPFRG.Verfahren

/-!
# Fall: Das Kinderheim, die Eigenpension und der verspätete Antrag (fiktiver Fall)

## Sachverhalt

Herr Moser, geboren 1957, kam 1965 in ein Kinderheim eines Landes und blieb bis 1971. Dort erlitt er wiederholt Gewalt. Im Jahr
2017 bekam er vom Heimträger eine Entschädigungsleistung. Er arbeitete bis Februar 2022; mit 1. März 2022 wird ihm eine
Eigenpension nach dem ASVG zuerkannt. Er stellt am Samstag, 15. Oktober 2022 beim Pensionsversicherungsträger den Antrag auf
Heimopferrente. Im Jahr 2026 bezieht er außerdem einen Ersatz des Verdienstentganges nach dem Verbrechensopfergesetz von 150 Euro
im Monat; die Zuerkennung wurde ihm am Dienstag, 3. November 2026 zugestellt, er meldet sie dem Pensionsversicherungsträger am
Donnerstag, 3. Dezember 2026.

Was wäre gewesen, wenn er erst am Montag, 6. März 2023 den Antrag gestellt hätte?

## Was der Fall zeigt

* **Der Personenkreis (§ 1 Abs 1).** Die Gewalt lag 1965 bis 1971, also im Zeitraum; die Entschädigung des Heimträgers erspart die
  Prüfung des Opferstatus (RS0133503), die Unterbringung im Kinderheim nimmt der Fall als bejaht an, ebenso wie die
  Eigenpension die Rentenvoraussetzung erfüllt (`moser_anspruch`). Ohne Eigenpension, Regelpensionsalter und Gleichstellung wäre die
  Rentenvoraussetzung nicht erfüllt (`moser_ohne_pension`).
* **Der Beginn (§ 5 Abs 1, Lesart).** Der Anfall der Eigenpension war der 1. März 2022; der Antrag am 15. Oktober 2022 liegt innerhalb
  eines Jahres ab dem Anfall (Fristende 28. Februar 2023). Die Rente gebührt ab 1. März 2022 (`moser_beginn`). Ob die Jahresfrist
  bei später eintretendem Anfall ab diesem Anfall läuft, ist eine Lesart (`HOPFRG/Verfahren.lean`). Ein Antrag erst am 6. März 2023
  hätte die Frist versäumt und die Rente erst ab 1. April 2023 gebracht: Es fehlten 13 Monatsraten (März 2022 bis März 2023;
  `moser_spaeter_antrag`).
* **Die Höhe (§ 2).** 2026 sind es im Modell 410,20 Euro im Monat; mit dem VOG-Ersatz von 150 Euro bleiben 260,20 Euro
  (`moser_hoehe`). Die Beträge sind eine Rechnung aus § 2 Abs 2 und den Faktorenverordnungen (`HOPFRG/Hoehe.lean`).
* **Die Anzeige (§ 8, Lesart).** Die Zuerkennung des VOG-Ersatzes ist anzeigepflichtig; die vier Wochen (28 Tage) ab dem 3. November
  2026 enden am 1. Dezember 2026, die Meldung am 3. Dezember ist verspätet (`moser_anzeige`). Welche Folgen eine verspätete Anzeige hat
  (etwa nach § 9), sagt das Modell nicht; § 9 verlangt bewusst unwahre Angaben oder Erkennenmüssen. Dass die Meldung der
  Zuerkennung nach dem Wortlaut auch die Rentenhöhe ändert, ist hier nicht geprüft.

Alle Namen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Heimopferrente

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HOPFRG

/-- Herr Moser: Gewalt 1968, Weg Entschädigung, Eigenpension; die Unterbringung nimmt der Fall als bejaht an. -/
def moser : Anspruch.Fall :=
  { gewaltAm := ⟨1968, 6, 1⟩, weg := .entschaedigung, alsKindOderJugendlicher := true,
    pension := Anspruch.mitEigenpension, unterbringung := .ja }

/-- Der Anspruch besteht (Annahme: Unterbringung bejaht). Ohne Pension bestünde er noch nicht. -/
theorem moser_anspruch : Anspruch.pruefen moser = .anspruch := by decide

/-- Ohne Eigenpension, Regelpensionsalter und Gleichstellung fehlte die Rentenvoraussetzung. -/
theorem moser_ohne_pension :
    Anspruch.pruefen { moser with pension := Anspruch.ohnePension } = .keineRentenvoraussetzung := by decide

/-- Der Beginn: Anfall 1. März 2022, Antrag am 15. Oktober 2022 (innerhalb der Jahresfrist ab Anfall, Fristende 28. Februar
    2023) → Beginn 1. März 2022. Antrag am 6. März 2023 → Beginn 1. April 2023. -/
theorem moser_beginn :
    Verfahren.beginn ⟨2022, 3, 1⟩ ⟨2022, 3, 1⟩ ⟨2022, 10, 15⟩ = ⟨2022, 3, 1⟩ ∧
    Verfahren.jahresfristEnde ⟨2022, 3, 1⟩ = ⟨2023, 2, 28⟩ := by decide

/-- Der verspätete Antrag: Beginn erst 1. April 2023 statt 1. März 2022. -/
theorem moser_spaeter_antrag :
    Verfahren.beginn ⟨2022, 3, 1⟩ ⟨2022, 3, 1⟩ ⟨2023, 3, 6⟩ = ⟨2023, 4, 1⟩ := by decide

/-- Die Höhe 2026 und mit VOG-Ersatz von 150 Euro. -/
theorem moser_hoehe :
    Hoehe.betragJahr 2026 = some 41020 ∧ (Hoehe.betragJahr 2026).map (fun b => Hoehe.rente b 15000) = some 26020 := by decide

set_option maxRecDepth 100000 in
/-- Die Anzeige: Frist ab 3. November 2026 endet am 1. Dezember 2026; am 3. Dezember zu spät, am 1. Dezember rechtzeitig. -/
theorem moser_anzeige :
    Verfahren.anzeigefristEnde ⟨2026, 11, 3⟩ = ⟨2026, 12, 1⟩ ∧
    Verfahren.anzeigeRechtzeitig ⟨2026, 11, 3⟩ ⟨2026, 12, 3⟩ = false ∧
    Verfahren.anzeigeRechtzeitig ⟨2026, 11, 3⟩ ⟨2026, 12, 1⟩ = true := by decide

end AustrianLawLean.Faelle.Heimopferrente
