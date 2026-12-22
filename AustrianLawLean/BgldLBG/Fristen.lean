import AustrianLawLean.StmkLBG.Fristen

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019 (BgldLBG): Bestattungszeitraum

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, LGBl.Nr. 76/2018, Gesetzesnummer 20001189, Fassung vom
13. Dezember 2026, CC BY 4.0. **§ 19 Abs 1 BgldLBG** (`LBG40020402`, in Kraft seit 1. Jänner 2019): „Jede Leiche muss bestattet
werden, und zwar frühestens 24 Stunden und längstens acht Tage nach der Totenbeschau, wobei die Leiche unverzüglich einer
geeigneten Kühlmöglichkeit zuzuführen ist. Ausnahmen von der Regel sind gegeben, wenn Leichen von der Staatsanwaltschaft oder
von der Bezirksverwaltungsbehörde […] zu einem Zeitpunkt zur Bestattung freigegeben werden, dass die Überschreitung der
angeführten Frist unvermeidlich ist. (2) Weitere Ausnahmen können von der Bürgermeisterin oder vom Bürgermeister […] aus
gewichtigen Gründen bewilligt werden, […]“

## Rechnung (Lesart)

* **Anker ist die Totenbeschau, nicht der Tod (Wortlaut):** „nach der Totenbeschau“ zählt die Stunden ab dem Zeitpunkt der
  Totenbeschau. Das Modell rechnet deshalb mit der Zahl der Stunden zwischen Totenbeschau (`beschau`) und Bestattung
  (`bestattung`) und nicht mit der Zeit seit dem Tod (`erlaubtAbTotenbeschau`). Liegt die Bestattung vor der Totenbeschau, ist
  sie nicht zulässig (Differenz 0).
* **Acht Tage (Lesart und offene Enden):** `erlaubt` liest „längstens acht Tage“ als 192 Stunden; die Stunde 192 ist noch
  zulässig. Die Eingabe sind ganze Stunden; Bruchteile (etwa 192 Stunden 30 Minuten) bildet das Modell nicht ab. Zählt man nach
  § 902 Abs 1 ABGB in Kalendertagen (der Tag der Totenbeschau zählt nicht), ist auch der ganze achte Tag noch gedeckt; ob dann
  ein Ende auf einem Sonntag oder Feiertag nach § 903 Satz 3 ABGB rückt, ist ebenfalls offen. Ungeklärt ist auch, ob Art 5 EuFrÜb gilt, der auch den Samstag erfasst (`Regel.art5`); die Beispiele mit
  § 903 Satz 3 ABGB sagen nichts über ein Ende am Samstag. `obergrenzeAchtTageW` hält das
  fest: `ja` bis zum siebenten Tag, `offen` bis zum (verschobenen) achten, `nein` danach.
* **Ausnahmen (nicht modelliert):** Die Freigabe durch die Staatsanwaltschaft oder die Behörde (Satz 2) und die Bewilligung der
  Bürgermeisterin bzw. des Bürgermeisters (Abs 2) sind Tatsachen beziehungsweise Wertungen; das Modell sagt nur, ob die
  Bestattung **im Regelfall** zulässig ist.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Die Frist läuft ab der Totenbeschau (`anker_totenbeschau`):** Wird der Tote 20 Stunden nach dem Tod untersucht und 30 Stunden
  nach dem Tod bestattet, ist die Bestattung nach 10 Stunden seit der Totenbeschau nicht zulässig; eine Frist ab dem Tod (30 ≥ 24)
  würde sie zulassen.
* **Zwei Grenzen in der Stunden-Lesart (`untergrenze`, `obergrenze`):** Die Stunde 23 nach der Totenbeschau ist zu früh, die Stunde 24 ist
  zulässig; die Stunde 192 ist zulässig, die Stunde 193 nicht mehr.
* **Am achten Kalendertag ist es offen (`achter_tag_offen`).**
* **Für jede Totenbeschau gibt es einen zulässigen Zeitpunkt (`zulaessig_nichtleer`):** Die Bestattung 24 Stunden nach der
  Totenbeschau ist immer im Regelfall zulässig.

## Nicht modelliert

* Die Ausnahmen des § 19 Abs 1 Satz 2 und Abs 2, die Kühlpflicht (eine Pflicht, kein Zeitpunkt).
* Totgeburten und Leichenteile (Abs 3), Verteilung der Bestattungspflicht (Abs 4), Gemeinde als Auffangstelle (Abs 5).
-/

-- Modultabelle: § 19 Abs 1 BgldLBG (Burgenland) | `untergrenze`, `obergrenze`, `anker_totenbeschau`, `achter_tag_offen`

namespace AustrianLawLean.BgldLBG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 19 Abs 1 BgldLBG im Regelfall: 24 bis einschließlich 192 Stunden (acht Tage, Lesart) nach der Totenbeschau. -/
def erlaubt (stunden : Nat) : Bool :=
  decide (24 ≤ stunden) && decide (stunden ≤ 192)

/-- Bestattung zur Stunde `bestattung` seit dem Tod, Totenbeschau zur Stunde `beschau` seit dem Tod:
die Frist des § 19 Abs 1 läuft ab der Totenbeschau. Liegt die Bestattung vor der Totenbeschau, ist sie unzulässig
(Nat-Differenz 0). -/
def erlaubtAbTotenbeschau (beschau bestattung : Nat) : Bool :=
  erlaubt (bestattung - beschau)

/-- § 19 Abs 1 BgldLBG in Kalendertagen, nur die Obergrenze des Regelfalls: `ja` bis zum siebenten Tag nach dem Tag der
Totenbeschau, `offen` bis zum achten Tag, den die Regel `r` verschieben kann, `nein` danach und vor dem Tag der Totenbeschau
(Lesart, siehe Kopf; die 24 Stunden prüft `erlaubt`). -/
def obergrenzeAchtTageW (k : Fristkalender) (r : Regel) (beschau bestattung : Datum) : Wertung :=
  StmkLBG.Fristen.hoechstfristW k r beschau.toTag (beschau.toTag + 7) (beschau.toTag + 8) bestattung.toTag

/-- Totenbeschau am 1. Dezember 2026, ohne Verschiebungsregel: am 8. Dezember `ja`, am 9. (achter Tag) `offen`, am 10. `nein`. -/
theorem achter_tag_offen :
    obergrenzeAchtTageW (argKalender .offen) .keine ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = .ja ∧
    obergrenzeAchtTageW (argKalender .offen) .keine ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = .offen ∧
    obergrenzeAchtTageW (argKalender .offen) .keine ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein := by decide +kernel

/-- Die Grenzen nach der Totenbeschau: die Stunde 23 ist zu früh, die Stunde 24 zulässig. -/
theorem untergrenze : erlaubt 23 = false ∧ erlaubt 24 = true := by decide

/-- Die Grenzen nach der Totenbeschau: die Stunde 192 zulässig, die Stunde 193 nicht mehr. -/
theorem obergrenze : erlaubt 192 = true ∧ erlaubt 193 = false := by decide

/-- Der Anker ist die Totenbeschau: Beschau 20 Stunden nach dem Tod, Bestattung 30 Stunden nach dem Tod, also 10 Stunden
nach der Beschau, ist unzulässig. Eine Frist ab dem Tod würde die Stunde 30 zulassen (`erlaubt 30`). -/
theorem anker_totenbeschau : erlaubtAbTotenbeschau 20 30 = false ∧ erlaubt 30 = true := by
  decide

/-- Liegt die Bestattung vor der Totenbeschau, ist sie unzulässig (für alle Stunden). -/
theorem vor_beschau_nie (beschau bestattung : Nat) (h : bestattung < beschau) :
    erlaubtAbTotenbeschau beschau bestattung = false := by
  unfold erlaubtAbTotenbeschau erlaubt
  have h' : bestattung - beschau = 0 := by omega
  simp [h']

/-- Für jede Totenbeschau gibt es einen zulässigen Zeitpunkt: 24 Stunden danach. -/
theorem zulaessig_nichtleer (beschau : Nat) : erlaubtAbTotenbeschau beschau (beschau + 24) = true := by
  unfold erlaubtAbTotenbeschau erlaubt
  simp only [Nat.add_sub_cancel_left, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiel: Beschau 20 Stunden nach dem Tod, Bestattung 40 Stunden nach der Beschau (60 Stunden nach dem Tod): zulässig. -/
example : erlaubtAbTotenbeschau 20 60 = true := by decide

end AustrianLawLean.BgldLBG.Fristen
