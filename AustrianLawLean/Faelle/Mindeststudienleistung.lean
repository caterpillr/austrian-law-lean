import AustrianLawLean.HG.Fristen
import AustrianLawLean.HG.Zulassung
import AustrianLawLean.HG.Erloeschen
import AustrianLawLean.HG.Anerkennung

/-!
# Fall: Vier Semester, 10 ECTS und die Zulassung an der Pädagogischen Hochschule (fiktiver Fall)

## Sachverhalt

Lena Berger beginnt im Wintersemester 2024/25 das Bachelorstudium für das Lehramt Primarstufe an einer Pädagogischen
Hochschule. Aus ihrer Handelsakademie lässt sie sich im ersten Semester Prüfungen im Umfang von 8 ECTS anerkennen (alle
vor dem Studium abgelegt). In den ersten vier Semestern (Wintersemester 2024/25 bis Sommersemester 2026) legt sie
Prüfungen im Umfang von 10 ECTS ab, die letzte am 15. Juni 2026. Im Herbst 2026 macht sie die Prüfung über 6 ECTS, die ihr
noch fehlen würden, erst am Mittwoch, 4. November 2026. Die Fortsetzung für das Wintersemester 2026/27 meldet sie
am 20. Oktober 2026; die Beiträge für dieses Semester überweist sie so, dass sie bis 31. Oktober 2026 einlangen. Eine Behinderung nach § 3 BGStG hat sie nicht.

Verliert sie die Zulassung? Darf sie sich sofort wieder für dasselbe Studium zulassen lassen? Hätte ihr die Anerkennung
von 60 ECTS aus der Handelsakademie und 40 ECTS aus Berufserfahrung geholfen? (Für die Mindeststudienleistung ohnehin nicht, weil die Handelsakademie-Prüfungen nicht in den Semestern erbracht wurden; zudem überschritte die Summe das Höchstausmaß.)

## Was der Fall zeigt

* **Anerkennung außerhalb der Semester zählt nicht.** Die 8 ECTS aus der Handelsakademie stammen aus der Zeit vor dem
  Studium und zählen für die Mindeststudienleistung nicht (§ 63a Abs 1 Satz 2 HG); die Prüfung vom 4. November 2026
  kommt nach dem 31. Oktober (einem Samstag) und auch nach dem nächsten Werktag (2. November), auf den die Frist nach
  einer offenen Lesart rücken könnte (§ 63a Abs 2 HG): Es bleiben 10 ECTS (`berger_ects`).
* **Die Zulassung erlischt.** Mit 10 statt 16 ECTS nach vier Semestern erlischt die Zulassung (§ 59 Abs 1 Z 2a, § 63a
  Abs 4 HG) mit 1. November 2026 (`berger_erlischt`). Für diesen Fall ordnet § 59 Abs 3 keine schriftliche Mitteilung
  an; der Text schweigt (`berger_mitteilung`). Einen Feststellungsbescheid kann Frau Berger beantragen (Abs 3 Satz 2,
  nicht modelliert).
* **Wiederzulassung.** Für dasselbe Studium an derselben Pädagogischen Hochschule erst nach Ablauf von zwei
  Studienjahren; ein anderes Studium sperrt § 52 Abs 6 nicht (`berger_neuzulassung`).
* **Die Meldung der Fortsetzung war rechtzeitig**, aber ohne Folge für die Mindeststudienleistung (`berger_meldung`).
* **Anerkennung im Höchstausmaß.** Hätte sie 60 ECTS aus der Handelsakademie und 40 aus Berufserfahrung
  beantragt, wäre das Höchstausmaß von 90 überschritten (`berger_hoechstausmass`).

Annahmen: Die Frist des § 63a Abs 2 wird als Frist nach dem vierten zählenden Semester gelesen (Lesart, siehe
`HG/Erloeschen.lean`). Die Beurlaubung kommt nicht vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall (fiktiv): §§ 52, 55, 56, 59, 63a HG | `berger_ects`, `berger_erlischt`, `berger_neuzulassung`

namespace AustrianLawLean.Faelle.Mindeststudienleistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.HG.Erloeschen
open AustrianLawLean.HG.Fristen (Semesterart erloeschenAm)

/-- Die Leistungen von Frau Berger: 10 ECTS am 15. Juni 2026; 8 ECTS anerkannt (vor dem Studium erbracht); 6 ECTS
    am 4. November 2026. -/
def leistungen : List Leistung :=
  [⟨10, ⟨2026, 6, 15⟩, false, true⟩, ⟨8, ⟨2024, 6, 1⟩, true, false⟩, ⟨6, ⟨2026, 11, 4⟩, false, true⟩]

/-- Nur 10 ECTS zählen. -/
theorem berger_ects : anrechenbareEcts .winter 2026 leistungen = 10 := by decide

/-- Mit vier zählenden Semestern, 10 ECTS und ohne Behinderung erlischt die Zulassung am 1. November 2026. -/
theorem berger_erlischt :
    erloeschenMindest (zaehlendeSemester [false, false, false, false]) (anrechenbareEcts .winter 2026 leistungen)
      .nein = .ja ∧
    HG.Fristen.erloeschenAm .winter 2026 = ⟨2026, 11, 1⟩ := by decide

/-- Zum Erlöschen nach Z 2a ordnet § 59 Abs 3 Satz 1 keine Mitteilung an (nicht geregelt). -/
theorem berger_mitteilung : mitteilungspflichtig .mindeststudienleistung = none := by decide

/-- Dasselbe Studium an derselben Hochschule: gesperrt für zwei Studienjahre; anderes Studium: keine Sperre. -/
theorem berger_neuzulassung :
    HG.Zulassung.neuzulassung .mindeststudienleistung ⟨true, false, .nein, true, true⟩ = .gesperrtZweiStudienjahre ∧
    HG.Zulassung.neuzulassung .mindeststudienleistung ⟨true, false, .nein, false, true⟩ = .keineSperre := by decide

/-- Die Meldung der Fortsetzung am 20. Oktober 2026 mit Beiträgen bis 31. Oktober 2026 ist rechtzeitig. -/
theorem berger_meldung :
    fortsetzungRechtzeitig .winter 2026 ⟨2026, 10, 20⟩ ⟨2026, 10, 31⟩ = .ja := by decide +kernel

/-- 60 ECTS aus der Handelsakademie und 40 ECTS aus Berufserfahrung überschreiten das Höchstausmaß von 90. -/
theorem berger_hoechstausmass : HG.Anerkennung.hoechstausmassEingehalten ⟨60, 40⟩ = false := by decide

end AustrianLawLean.Faelle.Mindeststudienleistung
