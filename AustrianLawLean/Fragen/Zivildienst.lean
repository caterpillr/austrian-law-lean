import AustrianLawLean.ZDG.Zuweisung
import AustrianLawLean.ZDG.Aufschub
import AustrianLawLean.ZDG.Dienstfreistellung
import AustrianLawLean.ZDG.Strafen

/-!
# Fragen: Zivildienst im Dienst

Beispielfragen zu Zuweisung, Aufschub, Dienstfreistellung und Strafen nach dem Zivildienstgesetz. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und für die am 24. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zivildienst

open Grundlagen.Wertung (Wertung)

/-! ## Zuweisung und Aufschub -/

open ZDG.Zuweisung in
/-- **Frage:** Ich soll am 1. März 2027 antreten, der Zuweisungsbescheid wurde erst am 19. Jänner 2027 genehmigt. War das rechtzeitig, wenn
    nichts gegen die Frist spricht? **Antwort:** Nein, sechs Wochen vor dem Antritt ist der 18. Jänner 2027 (§ 8 Abs 2 ZDG); am 19. ist die
    Frist vorbei. Eine spätere Genehmigung bis drei Werktage vorher ist nur mit Zustimmung und Einverständnis mit der Auszahlung zulässig. -/
theorem frage_genehmigung_19_jaenner :
    genehmigungRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2027, 1, 19⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

open ZDG.Zuweisung in
/-- **Frage:** Ich habe bis 1. März 2026 bei einem Verein gearbeitet. Darf ich ihm am 1. März 2027 zum Zivildienst zugewiesen werden?
    **Antwort:** Ja, genau ein Jahr ist nicht „weniger als ein Jahr“ (§ 9 Abs 2 ZDG; Zählung als Lesart). -/
theorem frage_frueherer_arbeitgeber :
    erwerbHindertNicht (.beendet ⟨2026, 3, 1⟩) ⟨2027, 3, 1⟩ = true := by
  decide

open ZDG.Aufschub in
/-- **Frage:** Ich bin am 2. Juni 2004 geboren und studiere. Kann mein Aufschub nach dem 15. September 2032 noch weiterlaufen?
    **Antwort:** Nein, er endet spätestens mit dem 15. September des Jahres, in dem ich 28 werde (§ 14 Abs 1 ZDG), auch wenn das Studium
    erst 2035 endet. -/
theorem frage_aufschub_grenze : aufschubBis ⟨2004, 6, 2⟩ ⟨2035, 7, 1⟩ = ⟨2032, 9, 15⟩ := by
  decide

open ZDG.Aufschub in
/-- **Frage:** Ich habe mein Studium erst nach der Stellung begonnen, bin auch ein Jahr nach meiner Erklärung nicht zugewiesen, und eine Unterbrechung wäre ein bedeutender
    Nachteil. Bekomme ich auf Antrag Aufschub? **Antwort:** Ja, wenn keine Erfordernisse des Zivildienstes entgegenstehen und der Nachteil
    feststeht, längstens bis zum 15. September des Kalenderjahres, in dem man das 28. Lebensjahr vollendet (§ 14 Abs 2 und 3 ZDG); ist der Nachteil noch nicht beurteilt, ist die Antwort offen. -/
theorem frage_aufschub_nachteil :
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .ja, false, .nein⟩ = .ja ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .offen, false, .nein⟩ = .offen := by
  decide +kernel

/-! ## Freistellung und Krankheit -/

open ZDG.Dienstfreistellung in
/-- **Frage:** Ich arbeite fünf Tage in der Woche und leiste neun Monate. Habe ich zehn Arbeitstage Dienstfreistellung? **Antwort:** Ja,
    zehn Arbeitstage; auf fünf davon am Stück habe ich Anspruch (§ 23a Abs 2 und 3 ZDG). -/
theorem frage_zehn_tage : ausmass .fuenfTage false = 10 ∧ ungeteilt .fuenfTage false = some 5 := by
  decide

open ZDG.Dienstfreistellung in
/-- **Frage:** Mein Kind kommt am 1. März 2027 zur Welt. Kann ich die vier Wochen Freistellung erst am 28. April beginnen? **Antwort:** Nein,
    sie müssen bis zum Ablauf der zwölften Woche nach der Geburt liegen (§ 23a Abs 6 ZDG), also spätestens am 27. April beginnen (Zählung als
    Lesart). -/
theorem frage_geburt_28_april :
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 28⟩, true, true, ⟨2027, 4, 1⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 27⟩, true, true, ⟨2027, 4, 1⟩⟩ = some .ja := by
  decide +kernel

open ZDG.Dienstfreistellung in
/-- **Frage:** Ich bin insgesamt 24 Kalendertage aus gesundheitlichen Gründen zu jedem Zivildienst unfähig. Bin ich damit aus dem Zivildienst entlassen? **Antwort:** Ja, mit Ablauf des 24. Tages
    (§ 19a Abs 2 ZDG), außer ein Teil der Dienstunfähigkeit ist nachweislich eine Folge des Zivildienstes und ich bin mit seiner Einrechnung nicht
    einverstanden. -/
theorem frage_24_tage_krank :
    entlassen ⟨2027, 3, 1⟩ [⟨24, false, false⟩] = some true ∧ entlassen ⟨2027, 3, 1⟩ [⟨14, false, false⟩, ⟨10, true, false⟩] = some false := by
  decide +kernel

/-! ## Strafen -/

open ZDG.Strafen in
/-- **Frage:** Ich trete meinen ordentlichen Zivildienst 30 Tage lang nicht an, will mich aber nicht für immer drücken. Ist das schon die Übertretung nach
    § 60 ZDG? **Antwort:** Nein, § 60 verlangt „länger als 30 Tage“; bei Vorsatz greift aber der Auffangtatbestand des § 63 mit niedrigerem
    Rahmen. -/
theorem frage_30_tage_nicht_angetreten : nichtfolge ⟨2027, 3, 1⟩ (musterNichtfolge 30) = some .verwaltung63 := by
  decide

open ZDG.Strafen in
/-- **Frage:** Mein Vorgesetzter gibt mir eine Weisung, die nichts mit dem Zivildienst zu tun hat. Ist es strafbar, wenn ich sie nicht befolge?
    **Antwort:** Nein, eine Weisung ohne Beziehung zum Zivildienst darf straflos unbefolgt bleiben (§ 64 Abs 2 Z 5 ZDG). -/
theorem frage_weisung_ohne_bezug : weisungsVerstoss true { musterWeisung with ohneBezug := true } = .nein := by
  decide

open ZDG.Strafen in
/-- **Frage:** Eine Weisung verletzt die Menschenwürde, verlangt aber nichts Strafbares und kommt vom zuständigen Vorgesetzten. Darf ich sie
    nach § 22 Abs 2 ZDG ablehnen? **Antwort:** Nein, nach dem Wortlaut erlaubt Satz 3 das Ablehnen dafür nicht; das Nichtbefolgen bleibt aber
    nach § 64 Abs 2 Z 1 straflos. -/
theorem frage_weisung_ablehnen :
    ablehnenDarf { musterWeisung with menschenwuerde := .ja } = .nein ∧ straflos { musterWeisung with menschenwuerde := .ja } = .ja := by
  decide

end AustrianLawLean.Fragen.Zivildienst
