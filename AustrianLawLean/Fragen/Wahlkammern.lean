import AustrianLawLean.NOeLWO.Ermittlung

/-!
# Fragen: Wahlen zur Landwirtschaftskammer in Niederösterreich

Beispielfragen an `NOeLWO/Ermittlung.lean` (NÖ Landwirtschaftskammer-Wahlordnung 2018, §§ 67 und 74). Die Antworten gelten
im Modell (Lesarten im Kopf des Moduls); Angaben zur Zahl der Sitze und zur Summe der Stimmen sind Eingaben. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Wahlkammern

open AustrianLawLean.NOeLWO.Ermittlung

/-- **Frage:** Ihre Partei hat bei der Wahl zur Landes-Landwirtschaftskammer in Niederösterreich 35 von 1 000
    gültigen Stimmen, also 3,5 %. Bekommt sie ein Mandat?
    **Antwort:** Nein. Parteien unter 4 % der abgegebenen gültigen Stimmen haben keinen Anspruch auf Mandate
    (§ 74 Abs 1 NÖ LWO 2018). -/
theorem noe_frage_vier_prozent : sperrklausel 1000 35 = false := by
  decide

/-- **Frage:** Bei einer Bezirkswahl der Landwirtschaftskammer in Niederösterreich gibt es drei Sitze (Rechenbeispiel). Die Listen haben 100, 60 und 30 Stimmen. Wie viele Sitze
    bekommt jede Liste, und wie viele Mandate sind damit vergeben?
    **Antwort:** Zwei, einen und keinen; insgesamt drei (§ 67 Abs 3 und 4 NÖ LWO 2018). Für Bezirks-Wahlen gibt es keine
    4-Prozent-Grenze; angenommen: die Stimmen sind die gültigen Stimmen des Bezirks. -/
theorem noe_frage_bezirk : mandate 3 [100, 60, 30] = some [2, 1, 0] := by
  decide

end AustrianLawLean.Fragen.Wahlkammern
