import AustrianLawLean.ZDG.Zuweisung
import AustrianLawLean.ZDG.Aufschub
import AustrianLawLean.ZDG.Dienstfreistellung
import AustrianLawLean.ZDG.Strafen

/-!
# Fragen: Zivildienst im Dienst

Beispielfragen zu Zuweisung, Aufschub, Dienstfreistellung und Strafen nach dem Zivildienstgesetz. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und für die am 30. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zivildienst

open Grundlagen.Wertung (Wertung)

/-! ## Zuweisung und Aufschub -/

open ZDG.Zuweisung in
/-- **Frage:** Sie sollen am 1. März 2027 antreten, der Zuweisungsbescheid wurde erst am 19. Jänner 2027 genehmigt, und nichts spricht
    gegen die Frist. War das rechtzeitig? **Antwort:** Nein, er musste spätestens sechs Wochen vor dem Antritt genehmigt sein, also am
    18. Jänner. Später geht es bis drei Werktage vorher nur mit Ihrer Zustimmung und wenn Sie mit der Auszahlung einverstanden sind.
    (§ 8 Abs 2 ZDG) -/
theorem frage_genehmigung_19_jaenner :
    genehmigungRechtzeitig Grundlagen.Fristende.kalender2026 ⟨2027, 1, 19⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

open ZDG.Zuweisung in
/-- **Frage:** Sie haben bis 1. März 2026 bei einem Verein gearbeitet. Dürfen Sie diesem Verein am 1. März 2027 als Zivildiener
    zugewiesen werden? **Antwort:** Ja, diese Sperre steht nicht im Weg: Genau ein Jahr ist nicht „weniger als ein Jahr“ (die Zählung ist
    eine Lesart). Andere Voraussetzungen sind damit nicht geprüft. (§ 9 Abs 2 ZDG) -/
theorem frage_frueherer_arbeitgeber :
    erwerbHindertNicht (.beendet ⟨2026, 3, 1⟩) ⟨2027, 3, 1⟩ = true := by
  decide

open ZDG.Aufschub in
/-- **Frage:** Sie sind am 2. Juni 2004 geboren und studieren noch bis 2035. Kann Ihr Aufschub nach dem 15. September 2032
    weiterlaufen? **Antwort:** Nein, er endet spätestens am 15. September des Jahres, in dem Sie 28 werden. (§ 14 Abs 1 ZDG) -/
theorem frage_aufschub_grenze : aufschubBis ⟨2004, 6, 2⟩ ⟨2035, 7, 1⟩ = some ⟨2032, 9, 15⟩ := by
  decide

open ZDG.Aufschub in
/-- **Frage:** Sie haben Ihr Studium erst nach der Stellung begonnen, sind ein Jahr nach Ihrer Zivildiensterklärung noch nicht
    zugewiesen, und eine Unterbrechung wäre ein großer Nachteil für Sie. Bekommen Sie auf Antrag Aufschub? **Antwort:** Ja, wenn der
    Zivildienst nichts dagegen erfordert und der Nachteil feststeht. Ist der Nachteil noch nicht beurteilt, ist die Antwort offen. Der
    Aufschub reicht längstens bis zum 15. September des Jahres, in dem Sie 28 werden. (§ 14 Abs 2 und 3 ZDG) -/
theorem frage_aufschub_nachteil :
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .ja, false, .nein⟩ = .ja ∧
    aufschubZwei ⟨2027, 3, 1⟩ ⟨2004, 6, 2⟩ ⟨true, .nein, false, false, true, .offen, false, .nein⟩ = .offen := by
  decide +kernel

/-! ## Freistellung und Krankheit -/

open ZDG.Dienstfreistellung in
/-- **Frage:** Sie arbeiten fünf Tage in der Woche und leisten neun Monate Zivildienst. Haben Sie zehn Arbeitstage frei
    (Dienstfreistellung)? **Antwort:** Ja, zehn Arbeitstage. Auf die Hälfte, also fünf Tage, dürfen Sie ungeteilt bestehen (die Funktion zählt halbe Tage). (§ 23a Abs 2 und 3 ZDG) -/
theorem frage_zehn_tage : ausmass .fuenfTage false = 10 ∧ ungeteiltHalbtage ⟨2027, 3, 1⟩ .fuenfTage false = some 10 := by
  decide

open ZDG.Dienstfreistellung in
/-- **Frage:** Ihr Kind kommt am 1. März 2027 zur Welt, Ihr Dienst läuft bis November. Können Sie die vier Wochen Freistellung erst am
    28. April beginnen? **Antwort:** Nein, sie müssen innerhalb von zwölf Wochen nach der Geburt liegen. Spätester Beginn ist der 27. April
    (die Zählung ist eine Lesart). (§ 23a Abs 6 ZDG) -/
theorem frage_geburt_28_april :
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 28⟩, true, true, ⟨2027, 4, 1⟩, ⟨2027, 11, 30⟩⟩ = some .nein ∧
    geburtsAnspruch ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 27⟩, true, true, ⟨2027, 4, 1⟩, ⟨2027, 11, 30⟩⟩ = some .ja := by
  decide +kernel

open ZDG.Dienstfreistellung in
/-- **Frage:** Sie sind insgesamt 24 Kalendertage aus gesundheitlichen Gründen für jeden Zivildienst unfähig. Sind Sie damit aus dem
    Zivildienst entlassen? **Antwort:** Ja, mit Ablauf des 24. Tages. Anders ist es, wenn ein Teil davon nachweislich vom Zivildienst kommt
    und Sie nicht wollen, dass er mitgezählt wird. (§ 19a Abs 2 und 3 ZDG) -/
theorem frage_24_tage_krank :
    entlassen ⟨2027, 3, 1⟩ [⟨24, false, false⟩] = some true ∧ entlassen ⟨2027, 3, 1⟩ [⟨14, false, false⟩, ⟨10, true, false⟩] = some false := by
  decide +kernel

/-! ## Strafen -/

open ZDG.Strafen in
/-- **Frage:** Sie treten Ihren ordentlichen Zivildienst 2027 genau 30 Tage lang nicht an. Kommen Sie vor Gericht? **Antwort:** Nein,
    vor Gericht kommt es erst bei mehr als 30 Tagen und wenn Sie es absichtlich tun. Bis dahin ist es eine Verwaltungsübertretung; ab mehr
    als 24 Stunden mit Geldstrafe bis 2 180 Euro, darunter bis 1 450 Euro. Wegen derselben Tat kann eine strengere Strafnorm vorgehen.
    (§§ 58 Abs 1, 60, 70 ZDG) -/
theorem frage_30_tage_nicht_angetreten :
    befolgung2026 ⟨2027, 3, 1⟩ .ordentlich (30 * 24) .ja = some .verwaltung60abs2 ∧
    befolgung2026 ⟨2027, 3, 1⟩ .ordentlich (30 * 24 + 1) .ja = some .gericht58 ∧
    befolgung2026 ⟨2027, 3, 1⟩ .ordentlich 24 .ja = some .verwaltung60 ∧
    rahmenAm ⟨2027, 3, 1⟩ .p60abs2 = some ⟨218000, 6, 0⟩ ∧ rahmenAm ⟨2027, 3, 1⟩ .p60 = some ⟨145000, 4, 0⟩ := by
  decide

open ZDG.Strafen in
/-- **Frage:** Ihr Vorgesetzter gibt Ihnen eine Weisung, die nichts mit dem Zivildienst zu tun hat. Werden Sie bestraft, wenn Sie sie nicht
    befolgen? **Antwort:** Nein, eine Weisung ohne Bezug zum Zivildienst dürfen Sie unbefolgt lassen, ohne bestraft zu werden. (§ 64 Abs 2
    Z 5 ZDG) -/
theorem frage_weisung_ohne_bezug : weisungsVerstoss true { musterWeisung with ohneBezug := true } = .nein := by
  decide

open ZDG.Strafen in
/-- **Frage:** Eine Weisung verletzt Ihre Menschenwürde, verlangt aber nichts Verbotenes und kommt vom zuständigen Vorgesetzten. Dürfen Sie
    sie förmlich ablehnen? **Antwort:** Nein, dafür sieht das Gesetz das Ablehnen nicht vor. Wenn Sie sie nicht befolgen, bleiben Sie aber
    straflos. (§§ 22 Abs 2, 64 Abs 2 Z 1 ZDG) -/
theorem frage_zivildienst_weisung_ablehnen :
    ablehnenDarf { musterWeisung with menschenwuerde := .ja } = .nein ∧ straflos { musterWeisung with menschenwuerde := .ja } = .ja := by
  decide

end AustrianLawLean.Fragen.Zivildienst
