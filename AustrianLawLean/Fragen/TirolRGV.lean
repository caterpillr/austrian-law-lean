import AustrianLawLean.TirolRGV.Reisegebuehr

/-!
# Fragen: Reisegebühren der Tiroler Landesbediensteten

Beispielfragen an das Modul `TirolRGV.Reisegebuehr` (Tiroler Reisegebührenvorschrift, Fassung ab 1. Jänner 2012, § 8 in der
Fassung seit 19. August 2023). Die Antworten gelten im Modell für die dort genannten Bestimmungen und unter den dort genannten
Voraussetzungen (Dienstreise nach § 3, keine kostenlose Verpflegung, keine Pauschale). Die Beispielzahlen sind ausgedacht. Die
Höhe der Tages- und Nächtigungsgebühr steht in einer Verordnung und ist hier nicht genannt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirolRGV

open AustrianLawLean.TirolRGV.Reisegebuehr

/-- **Frage:** Sie sind als Landesbedienstete des Landes Tirol auf einer Dienstreise, die Verpflegung wird nicht gestellt, und die
Reise dauert neun Stunden und 30 Minuten. Bekommen Sie eine ganze Tagesgebühr? **Antwort:** Nein. Nach § 8 Abs 1 bekommen Sie
zwei Drittel der Tagesgebühr: Der Rest von 9 Stunden und 30 Minuten liegt über sieben, aber nicht über zehn Stunden. -/
theorem frage_tirol_neun_stunden :
    tagesgebuehrGesamt true false (9 * 60 + 30) = 2 := by
  decide

/-- **Frage:** Ihre Dienstreise für das Land Tirol dauert einen Tag, dazu zehn Stunden und eine Minute. Wie viele Tagesgebühren
gibt es? **Antwort:** Zwei volle Tagesgebühren, wenn die Reise nach § 3 eine Dienstreise ist und die Verpflegung nicht kostenlos
ist. Nach § 8 Abs 1 werden Bruchteile von mehr als zehn Stunden als volle 24 Stunden gerechnet. Bei genau zehn Stunden wären es
nur zwei Drittel. -/
theorem frage_tirol_zehn_stunden_eine_minute :
    tagesgebuehrGesamt true false (1440 + 601) = 6 ∧ tagesgebuehrGesamt true false (1440 + 600) = 5 := by
  decide

/-- **Frage:** Ihr Reiseort in Tirol liegt von Ihrem Wohnort aus 90 Minuten mit dem öffentlichen Verkehr entfernt, und die
Unterkunft wird Ihnen nicht kostenlos gestellt. Bekommen Sie eine Nächtigungsgebühr? **Antwort:** Nein. Nach § 8 Abs 3 entfällt
sie, wenn der Reiseort von Dienstort oder Wohnort aus in höchstens eineinhalb Stunden mit einem Massenbeförderungsmittel
erreichbar ist. Sind es 91 Minuten sowohl vom Wohnort als auch vom Dienstort aus, gibt es sie (sofern keine Schlafstelle im Massenbeförderungsmittel ersetzt wird). -/
theorem frage_tirol_nachtigung_90_minuten :
    nachtigungsgebuehrEntfaellt false false 90 = true ∧ nachtigungsgebuehrEntfaellt false false 91 = false := by
  decide

/-- **Frage:** Ihre Dienstreise für das Land Tirol endet im März 2027. Bis wann müssen Sie die Reiserechnung abgeben? **Antwort:**
Bis zum Ende des Juni 2027, nach § 16 Abs 1 am Ende des dritten Kalendermonats nach dem Monat der Beendigung. Ist der 30. Juni 2027
ein Werktag (das ist ein Mittwoch), ist eine Rechnung im Juli 2027 zu spät. Wäre er ein Samstag, Sonntag oder Feiertag, ist das
offen, denn das Gesetz sagt nichts zu einer Verschiebung. -/
theorem frage_tirol_reiserechnung_maerz_2027 :
    fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 6) true = .rechtzeitig ∧
      fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 7) true = .verspaetet ∧
      fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 7) false = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.TirolRGV
