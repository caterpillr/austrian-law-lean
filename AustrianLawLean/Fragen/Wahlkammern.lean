import AustrianLawLean.NOeLWO.Ermittlung

/-!
# Fragen: Wahlen zur Landwirtschaftskammer in Niederösterreich

Beispielfragen an `NOeLWO/Ermittlung.lean` (NÖ Landwirtschaftskammer-Wahlordnung 2018, §§ 67 und 74). Die Antworten gelten
im Modell (Lesarten im Kopf des Moduls); Angaben zur Zahl der Sitze und zur Summe der Stimmen sind Eingaben. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Wahlkammern

open AustrianLawLean.NOeLWO.Ermittlung

/-- **Frage:** Wir sind eine Partei für die Landes-Landwirtschaftskammer in Niederösterreich und haben 35 von 1 000
    gültigen Stimmen, also 3,5 %. Bekommen wir ein Mandat?
    **Antwort:** Nein. Parteien unter 4 % der abgegebenen gültigen Stimmen haben keinen Anspruch auf Mandate
    (§ 74 Abs 1 NÖ LWO 2018). -/
theorem noe_frage_vier_prozent : sperrklausel 1000 35 = false := by
  decide

/-- **Frage:** Bei der Landes-Wahl der Landwirtschaftskammer in Niederösterreich gibt es drei Sitze (Rechenbeispiel; das Gesetz nennt 36 Mitglieder). Die Parteien haben 70, 25, 4 und 1 gültige Stimmen (zusammen 100).
    Wie viele Sitze bekommt jede Partei?
    **Antwort:** Ja, die erste Partei bekommt zwei Sitze, die zweite einen, die dritte und die vierte keinen. Die vierte Partei
    liegt unter 4 % und ist von vornherein nicht berücksichtigt (§ 74 Abs 1 und 4 NÖ LWO 2018). Die Wahlzahl ist 25, und
    die Mandate sind wie im Modell berechnet; angenommen: die Stimmen sind die gültigen Stimmen der Landes-Wahl. -/
theorem noe_frage_drei_sitze : landesMandate 3 100 [70, 25, 4, 1] = some [2, 1, 0, 0] := by
  decide

/-- **Frage:** Bei einer Bezirkswahl der Landwirtschaftskammer in Niederösterreich gibt es drei Sitze (Rechenbeispiel). Die Listen haben 100, 60 und 30 Stimmen. Wie viele Sitze
    bekommt jede Liste, und wie viele Mandate sind damit vergeben?
    **Antwort:** Ja: zwei, einen und keinen; insgesamt drei (§ 67 Abs 3 und 4 NÖ LWO 2018). Für Bezirks-Wahlen gibt es keine
    4-Prozent-Grenze; angenommen: die Stimmen sind die gültigen Stimmen des Bezirks. -/
theorem noe_frage_bezirk : mandate 3 [100, 60, 30] = some [2, 1, 0] := by
  decide

/-- **Frage:** Bei einer Bezirkswahl der Landwirtschaftskammer in Niederösterreich mit zwei Sitzen haben die Listen 60, 30 und 30 Stimmen. Zwei Listen mit je 30 Stimmen haben
    den gleichen Anspruch auf den zweiten Sitz. Wer bekommt ihn?
    **Antwort:** Offen. Der Gesetzestext entscheidet hier durch das Los, das vom an Jahren jüngsten Mitglied der Wahlbehörde
    zu ziehen ist (§ 67 Abs 4 Satz 2 NÖ LWO 2018). Das Modell gibt darum kein Ergebnis, sondern `none`: der Sitz steht erst
    nach dem Losentscheid fest. -/
theorem noe_frage_los : mandate 2 [60, 30, 30] = none := by
  decide

end AustrianLawLean.Fragen.Wahlkammern
