import AustrianLawLean.StmkLBG.Fristen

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
  gilt in beiden Fällen (`erlaubt`). Nach dem Wortlaut kommt es darauf an, ob geeignete Kühl- oder
  Konservierungsmöglichkeiten „vorhanden“ sind, nicht darauf, ob sie benützt wurden; die Eingabe `kuehlung` meint das.
* **Zehn Tage (Lesart und offene Enden):** `erlaubt` liest „zehn Tage“ als 240 Stunden. Zählt man nach § 902 Abs 1 ABGB in
  Kalendertagen (der Todestag zählt nicht), ist auch der ganze zehnte Tag noch gedeckt; ob dann ein Ende auf einem Sonntag oder
  Feiertag nach § 903 Satz 3 ABGB rückt, ist ebenfalls offen. Ungeklärt ist auch, ob Art 5 EuFrÜb gilt, der auch den Samstag erfasst (`Regel.art5`); die Beispiele mit
  § 903 Satz 3 ABGB sagen nichts über ein Ende am Samstag. `obergrenzeMitKuehlungW` hält das fest: `ja` bis zum neunten Tag,
  `offen` bis zum (verschobenen) zehnten, `nein` danach (nur die Obergrenze des Regelfalls).
* **Ausnahmen (nicht modelliert):** Die Abgabe an ein anatomisches Universitätsinstitut und die Bewilligung der Bürgermeisterin
  bzw. des Bürgermeisters (Wertung, Auflagen) machen eine spätere Bestattung zulässig. Das Modell sagt deshalb nur, ob die
  Bestattung im **Regelfall** zulässig ist; `false` heißt „nicht im Regelfall“. Die Ausnahmen des Satzes 3 betreffen nur eine
  „spätere“ Bestattung, nicht die Untergrenze von 48 Stunden.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Vor 48 Stunden nie im Regelfall (`vor_48_nie`, `untergrenze`):** Für jede Kühlung ist jede Stunde unter 48 unzulässig, die Stunde 48 zulässig.
* **Ohne Kühlung endet der Zeitraum mit der Stunde 96 (`obergrenze_ohne_kuehlung`, für alle Stunden `ab_96_ohne_kuehlung_nie`), mit
  Kühlung mit der Stunde 240 (`obergrenze_mit_kuehlung`, `ab_240_nie`).** „Kühlung“ steht im Modell für vorhandene Kühl- oder Konservierungsmöglichkeiten.
* **Am zehnten Kalendertag ist es offen (`zehnter_tag_offen`).**
* **Kühlung macht nie weniger zulässig (`kuehlung_verlaengert`):** Jede Stunde, die ohne Kühlung zulässig ist, ist es mit
  Kühlung ebenso.

## Nicht modelliert

* Ausnahmen nach § 15 Abs 1 Satz 3 (Universitätsinstitut, Bewilligung) und die Auflagen der Bewilligung.
* Wer für die Bestattung sorgt (§ 15 Abs 2 Satz 1: „die nächsten Angehörigen“, sonst die Gemeinde) und in welcher
  Reihenfolge: Nach § 15 Abs 4 gelten als nächste Angehörige die Personen nach § 10 Abs 5, und die Verpflichtung obliegt
  ihnen „in der im § 10 Abs. 5 angeführten Reihenfolge“. Diese Rangfolge bildet das Modell nicht ab (anders als
  `StmkLBG/Angehoerige.lean` und `KtnBStG/Angehoerige.lean`). Ebenso nicht die Bestattungsart (§ 17).
-/

-- Modultabelle: § 15 Abs 1 OoeLBG (Oberösterreich) | `untergrenze`, `obergrenze_mit_kuehlung`, `kuehlung_verlaengert`, `zehnter_tag_offen`

namespace AustrianLawLean.OoeLBG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 15 Abs 1 OoeLBG im Regelfall: mindestens 48 Stunden nach dem Tod, und vor Ablauf von 96 Stunden
bzw. mit geeigneter Kühlung (der Wortlaut nennt „Kühl- oder Konservierungsmöglichkeiten“; `kuehlung` steht für beide)
vor Ablauf von zehn Tagen (240 Stunden) (Lesart, siehe Kopf). -/
def erlaubt (kuehlung : Bool) (stunden : Nat) : Bool :=
  decide (48 ≤ stunden) && decide (stunden < (if kuehlung then 240 else 96))

/-- § 15 Abs 1 Satz 2 OoeLBG in Kalendertagen, wenn Kühl- oder Konservierungsmöglichkeiten vorhanden sind, nur die
Obergrenze: `ja` bis zum neunten Tag nach dem Todestag, `offen` bis zum zehnten Tag, den die Regel `r` verschieben kann,
`nein` danach und vor dem Todestag (Lesart, siehe Kopf; die 48 Stunden prüft `erlaubt`). -/
def obergrenzeMitKuehlungW (k : Fristkalender) (r : Regel) (tod bestattung : Datum) : Wertung :=
  StmkLBG.Fristen.hoechstfristW k r tod.toTag (tod.toTag + 9) (tod.toTag + 10) bestattung.toTag

/-- Tod am 1. Dezember 2026, ohne Verschiebungsregel: am 10. Dezember `ja`, am 11. (zehnter Tag) `offen`, am 12. `nein`. -/
theorem zehnter_tag_offen :
    obergrenzeMitKuehlungW (argKalender .offen) .keine ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .ja ∧
    obergrenzeMitKuehlungW (argKalender .offen) .keine ⟨2026, 12, 1⟩ ⟨2026, 12, 11⟩ = .offen ∧
    obergrenzeMitKuehlungW (argKalender .offen) .keine ⟨2026, 12, 1⟩ ⟨2026, 12, 12⟩ = .nein := by decide +kernel

/-- Tod am 17. Dezember 2026, der zehnte Tag ist Sonntag, der 27.: mit der Regel des § 903 Satz 3 ABGB ist auch der Montag
noch `offen`, erst der Dienstag `nein`. -/
example : obergrenzeMitKuehlungW (argKalender .offen) .abgb903 ⟨2026, 12, 17⟩ ⟨2026, 12, 28⟩ = .offen ∧
    obergrenzeMitKuehlungW (argKalender .offen) .abgb903 ⟨2026, 12, 17⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Vor 48 Stunden ist die Bestattung nie im Regelfall zulässig, mit und ohne Kühlung (für alle Stunden unter 48;
ausgewiesen: Entfaltung der Definition `erlaubt`). -/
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

/-- Ab der Stunde 96 ist die Bestattung ohne Kühlung nie im Regelfall zulässig (für alle Stunden). -/
theorem ab_96_ohne_kuehlung_nie (stunden : Nat) (h : 96 ≤ stunden) : erlaubt false stunden = false := by
  unfold erlaubt
  have h' : ¬ (stunden < 96) := by omega
  simp [h']

/-- Ab der Stunde 240 ist die Bestattung auch mit Kühlung nie im Regelfall zulässig (für alle Stunden). -/
theorem ab_240_nie (stunden : Nat) (h : 240 ≤ stunden) : erlaubt true stunden = false := by
  unfold erlaubt
  have h' : ¬ (stunden < 240) := by omega
  simp [h']

/-- Beispiel: Ein Verstorbener, der nach 200 Stunden (rund acht Tage) bestattet wird, ist nur mit Kühlung im Regelfall
zulässig. -/
example : erlaubt true 200 = true ∧ erlaubt false 200 = false := by decide

/-- Beispiel: Nach 30 Stunden ist eine Bestattung auch mit Kühlung nicht im Regelfall zulässig. -/
example : erlaubt true 30 = false := by decide

end AustrianLawLean.OoeLBG.Fristen
