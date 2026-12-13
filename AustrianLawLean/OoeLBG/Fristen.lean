/-!
# Oö. Leichenbestattungsgesetz 1985 (OoeLBG): Bestattungszeitraum

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, LGBl.Nr. 40/1985, Gesetzesnummer 10000224, Fassung vom 13. Dezember 2026,
CC BY 4.0.

**§ 15 Abs 1 OoeLBG** (`LOO40024874`): „Jede Leiche ist nach Ablauf von 48 Stunden und vor Ablauf von 96 Stunden nach dem
Eintritt des Todes zu bestatten. Sind geeignete Kühl- oder Konservierungsmöglichkeiten vorhanden, ist die Leiche vor Ablauf
von zehn Tagen nach Eintritt des Todes zu bestatten. Eine spätere Bestattung darf nur bei Abgabe einer Leiche an ein
anatomisches Universitätsinstitut oder mit Bewilligung der Bürgermeisterin bzw. des Bürgermeisters vorgenommen werden. […]“

## Rechnung (Lesart)

* **Stunden seit dem Tod:** Das Modell zählt ganze Stunden ab dem Eintritt des Todes (`stunden`). „Nach Ablauf von 48 Stunden“
  heißt: die Stunde 48 ist erreicht (`48 ≤ stunden`); „vor Ablauf von 96 Stunden“: die Stunde 96 ist noch nicht erreicht
  (`stunden < 96`). Diese Lesart der Grenzen ist die nächstliegende; der Wortlaut sagt zum Zeitpunkt auf die Minute nichts.
* **Kühlung verlängert die obere Grenze (Lesart):** Der zweite Satz wird als Ersatz der Obergrenze 96 Stunden durch zehn
  Tage (240 Stunden) gelesen, nicht als zusätzliche Möglichkeit neben der 96-Stunden-Regel. Die Untergrenze von 48 Stunden
  gilt in beiden Fällen (`erlaubt`).
* **Ausnahmen (nicht modelliert):** Die Abgabe an ein anatomisches Universitätsinstitut und die Bewilligung der Bürgermeisterin
  bzw. des Bürgermeisters (Wertung, Auflagen) machen eine spätere Bestattung zulässig. Das Modell sagt deshalb nur, ob die
  Bestattung im **Regelfall** zulässig ist; `false` heißt „nicht im Regelfall“, nicht „verboten“.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Vor 48 Stunden nie im Regelfall (`vor_48_nie`, `untergrenze`):** Für jede Kühlung ist jede Stunde unter 48 unzulässig, die Stunde 48 zulässig.
* **Ohne Kühlung endet der Zeitraum mit der Stunde 96 (`obergrenze_ohne_kuehlung`), mit Kühlung mit der Stunde 240
  (`obergrenze_mit_kuehlung`).**
* **Kühlung macht nie weniger zulässig (`kuehlung_verlaengert`):** Jede Stunde, die ohne Kühlung zulässig ist, ist es mit
  Kühlung ebenso.

## Nicht modelliert

* Ausnahmen nach § 15 Abs 1 Satz 3 (Universitätsinstitut, Bewilligung) und die Auflagen der Bewilligung.
* Wer bestattet (§ 15 Abs 2 Satz 1: „die nächsten Angehörigen“) und die Bestattungsart (§ 17): das Gesetz nennt keine
  Rangfolge der Angehörigen, das Modell bildet deshalb keine ab (anders als `StmkLBG/Angehoerige.lean`).
-/

namespace AustrianLawLean.OoeLBG.Fristen

/-- § 15 Abs 1 OoeLBG im Regelfall: mindestens 48 Stunden nach dem Tod, und vor Ablauf von 96 Stunden
bzw. mit geeigneter Kühlung vor Ablauf von zehn Tagen (240 Stunden) (Lesart, siehe Kopf). -/
def erlaubt (kuehlung : Bool) (stunden : Nat) : Bool :=
  decide (48 ≤ stunden) && decide (stunden < (if kuehlung then 240 else 96))

/-- Vor 48 Stunden ist die Bestattung nie im Regelfall zulässig, mit und ohne Kühlung (für alle Stunden unter 48). -/
theorem vor_48_nie (kuehlung : Bool) (stunden : Nat) (h : stunden < 48) :
    erlaubt kuehlung stunden = false := by
  unfold erlaubt
  have h' : ¬ (48 ≤ stunden) := by omega
  simp [h']

/-- Die Stunde 48 ist mit und ohne Kühlung zulässig (Einzelwerte). -/
theorem untergrenze (kuehlung : Bool) :
    erlaubt kuehlung 47 = false ∧ erlaubt kuehlung 48 = true := by
  cases kuehlung <;> decide

/-- Ohne Kühlung: die Stunde 95 ist zulässig, die Stunde 96 nicht mehr. -/
theorem obergrenze_ohne_kuehlung : erlaubt false 95 = true ∧ erlaubt false 96 = false := by
  decide

/-- Mit Kühlung: die Stunde 239 ist zulässig, die Stunde 240 (zehn Tage) nicht mehr. -/
theorem obergrenze_mit_kuehlung : erlaubt true 239 = true ∧ erlaubt true 240 = false := by
  decide

/-- Kühlung macht nie weniger zulässig: jede Stunde ohne Kühlung ist mit Kühlung ebenso zulässig. -/
theorem kuehlung_verlaengert (stunden : Nat) (h : erlaubt false stunden = true) :
    erlaubt true stunden = true := by
  unfold erlaubt at h ⊢
  simp at h ⊢
  omega

/-- Beispiel: Ein Verstorbener, der nach 200 Stunden (rund acht Tage) bestattet wird, ist nur mit Kühlung im Regelfall
zulässig. -/
example : erlaubt true 200 = true ∧ erlaubt false 200 = false := by decide

/-- Beispiel: Nach 30 Stunden ist eine Bestattung auch mit Kühlung nicht im Regelfall zulässig. -/
example : erlaubt true 30 = false := by decide

end AustrianLawLean.OoeLBG.Fristen
